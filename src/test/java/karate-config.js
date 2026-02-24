function fn() {

    var env = karate.env || 'dev';
    karate.log('Running tests in environment:', env);

    var config = {
        env: env,
        authToken: karate.properties['AUTH_TOKEN'] || null,
        apiKey: karate.properties['API_KEY'] || 'special-key'
    };

    if (env === 'dev') {
        karate.log('Using DEV configuration');
        config.baseUrl = karate.properties['BASE_URL'] || 'https://petstore.swagger.io/v2';
    }
    if (env === 'e2e') {
        karate.log('Using E2E configuration');
        config.baseUrl = karate.properties['BASE_URL'] || 'https://petstore.swagger.io/v2';
    }
    if (env === 'prod') {
        karate.log('Using PROD configuration');
        config.baseUrl = karate.properties['BASE_URL'] || 'https://petstore.swagger.io/v2';
    }
    karate.configure('headers', {
        Accept: 'application/json'
    });

    return config;
}