import unittest

import server


class TestServer(unittest.TestCase):
    def test_version_set(self):
        self.assertTrue(server.VERSION)

    def test_port(self):
        self.assertEqual(server.PORT, 8101)


if __name__ == "__main__":
    unittest.main()
