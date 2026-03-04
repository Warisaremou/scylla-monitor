-- Create a keyspace for the message store
CREATE KEYSPACE message_store
WITH REPLICATION = {
  'class' : 'NetworkTopologyStrategy',
  'replication_factor' : 1
};

USE message_store;

-- Create a table to store messages
CREATE TABLE messages (
  message_id UUID,
  content TEXT,
  PRIMARY KEY (message_id)
);

-- Insert sample data into the messages table
INSERT INTO messages(message_id, content)
  VALUES (70f6d200-e9fb-4765-af05-f5ef668e82ee, 'Hello John');
  INSERT INTO messages(message_id, content)
  VALUES (9a0807eb-05df-47dc-9081-095f7881b470, 'Welcome back');

-- Query the messages table to retrieve all messages
SELECT * FROM messages;