const request = require('supertest');
const app = require('../app');

describe('API Tests', () => {
  it('should return health status', (done) => {
    request(app)
      .get('/health')
      .expect(200)
      .expect('Content-Type', /json/)
      .end((err, res) => {
        if (err) return done(err);
        if (res.body.status === 'OK') {
          done();
        } else {
          done(new Error('Health check failed'));
        }
      });
  });

  it('should return welcome message', (done) => {
    request(app)
      .get('/')
      .expect(200)
      .expect('Content-Type', /json/)
      .end((err, res) => {
        if (err) return done(err);
        if (res.body.message) {
          done();
        } else {
          done(new Error('Welcome message missing'));
        }
      });
  });
});