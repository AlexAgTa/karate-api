Feature: Pet Store API Tests
    Background:
        * url baseUrl
        * def testData = read('classpath:pets/helpers/test-data.json')
        * def pet = testData.pet
        * def updatedPet = testData.updatedPet
        * def sleep = function(ms){ java.lang.Thread.sleep(ms) }

    Scenario: End-to-end pet store test flow
        # Paso 1: Añadir una nueva mascota
        * print 'Datos de la mascota a crear:', pet
        Given path '/pet'
        And request pet
        And header accept = 'application/json'
        And header Content-Type = 'application/json'
        When method post
        Then status 200
        * print 'Respuesta de creación:', response
        And match response.id == pet.id
        * def createdPetId = response.id
        * print 'Mascota creada con ID:', createdPetId
        * eval sleep(3000)

        # Paso 2: Verificar que la mascota se añadió correctamente
        * print 'Verificando mascota con ID:', createdPetId
        Given path '/pet'
        And path createdPetId
        And header accept = 'application/json'
        And retry until response.status == 'available'
        When method get
        Then status 200
        * def petResponse = response
        * print 'Datos de la mascota recuperada:', petResponse
        And match petResponse.id == pet.id
        And match petResponse.status == 'available'
        * print 'Mascota verificada correctamente'
        * eval sleep(3000)

        # Paso 3: Actualizar nombre y estado de la mascota
        * def updatedPetData = { id: '#(createdPetId)', name: '#(updatedPet.name)', status: '#(updatedPet.status)', category: '#(pet.category)', photoUrls: '#(pet.photoUrls)', tags: '#(pet.tags)' }
        * print 'Datos de actualización:', updatedPetData
        Given path '/pet'
        And header accept = 'application/json'
        And header Content-Type = 'application/json'
        And request updatedPetData
        When method put
        Then status 200
        * def updateResponse = response
        * print 'Respuesta de actualización:', updateResponse
        And match updateResponse.name == updatedPet.name
        And match updateResponse.status == updatedPet.status
        * print 'Mascota actualizada correctamente'
        * eval sleep(5000)

        # Paso 4: Buscar mascota por estado
        * print 'Buscando mascota con estado:', updatedPet.status
        Given path '/pet/findByStatus'
        And param status = updatedPet.status
        And header accept = 'application/json'
        When method get
        Then status 200
        * def pets = response
        * print 'Mascotas encontradas por estado:', pets
        * def found = karate.filter(pets, function(x){ return x.id == createdPetId })
        * print 'Mascota filtrada:', found
        * match found != []
        And match found[0].status == updatedPet.status
        * print 'Mascota encontrada por estado correctamente'