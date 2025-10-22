function fn() {
    var env = karate.env; // get system property 'karate.env'
    karate.log('karate.env system property was:', env);

    var config = {
        baseUrl: 'https://petstore.swagger.io/v2'
    };

    // Configuración específica por ambiente si se necesita
    if (env == 'dev') {
        // customize
    } else if (env == 'qa') {
        // customize
    }
    return config;
}