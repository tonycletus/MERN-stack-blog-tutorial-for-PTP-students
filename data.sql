

--
-- Database: `blog`
--

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `content`, `author`, `created_at`, `updated_at`) VALUES
(1, 'Hello World!', 'This is my first blog post.', 'John Doe', '2025-08-21 17:00:22', '2025-08-21 17:00:22'),
(2, 'Getting Started with Node.js', 'This is a tutorial on how to get started with Node.js.', 'Jane Doe', '2025-08-21 17:00:22', '2025-08-21 17:00:22'),
(3, 'Introduction to Express.js', 'This is a tutorial on how to get started with Express.js.', 'John Doe', '2025-08-21 17:00:22', '2025-08-21 17:00:22'),
(4, 'Using MySQL with Node.js', 'This is a tutorial on how to use MySQL with Node.js.', 'Jane Doe', '2025-08-21 17:00:22', '2025-08-21 17:00:22'),
(5, 'Building a RESTful API with Node.js', 'This is a tutorial on how to build a RESTful API with Node.js.', 'John Doe', '2025-08-21 17:00:22', '2025-08-21 17:00:22');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;