SELECT submitted_by.realname AS submitter, subject.realname AS peer, SUM(vote) AS total, COUNT(*) AS num_votes,
FROM nega_votes
JOIN seen_idents AS subject ON subject.id = nega_votes.subject
JOIN seen_idents AS submitted_by ON submitted_by.id = nega_votes.submitted_by
WHERE nega_votes.submitted_by != nega_votes.subject
GROUP BY subject.realname, submitted_by.realname
ORDER BY submitter, peer
