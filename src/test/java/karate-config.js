function fn() {
  var config = {
    env: karate.env || 'local'
  };
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);
  return config;
}
