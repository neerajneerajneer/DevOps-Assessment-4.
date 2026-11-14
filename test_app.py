
import unittest
from app import app


class TestFlaskApplication(unittest.TestCase):

    def setUp(self):
        self.client = app.test_client()

    def test_health_endpoint(self):
        response = self.client.get("/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.get_json()["status"], "healthy")

    def test_calculation_endpoint(self):
        response = self.client.get("/calculate?a=10&b=20")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.get_json()["result"], 30)

    def test_invalid_calculation(self):
        response = self.client.get("/calculate?a=abc&b=20")
        self.assertEqual(response.status_code, 400)


if __name__ == "__main__":
    unittest.main()
