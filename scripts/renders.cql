CREATE (cappy:OC { name: 'Cappy' })
CREATE (pippy:OC { name: 'Pippy' })
CREATE (scratchy:OC { name: 'Scratchy' })
CREATE (cora:OC { name: 'Cora' })
CREATE (lukas:OC { name: 'Lukas' })
CREATE (issy:OC { name: 'Issy' })

CREATE (belonging:Work { name: 'belonging', pubDate: '2023-03-02' })
CREATE (cappy)-[:IS_IN]->(w1)

CREATE (learning:Work { name: 'Learning the ropes', pubDate: '2024-11-25' })
CREATE (cappy)-[:IS_IN]->(learning)

CREATE (childhood:Work { name: 'What was your childhood like?', pubDate: '2025-01-18' })
CREATE (cappy)-[:IS_IN]->(childhood)
CREATE (pippy)-[:IS_IN]->(childhood)

CREATE (inconsolable:Work { name: 'Inconsolable', pubDate: '2025-01-21' })
CREATE (cappy)-[:IS_IN]->(inconsolable)
CREATE (pippy)-[:IS_IN]->(inconsolable)

CREATE (unstoppable:Work { name: 'These three are unstoppable', pubDate: '2025-01-19'})
CREATE (cappy)-[:IS_IN]->(unstoppable)
CREATE (scratchy)-[:IS_IN]->(unstoppable)
CREATE (pippy)-[:IS_IN]->(unstoppable)

CREATE (newday:Work { name: 'Sleeping Beauty', pubDate: '2025-01-20' })
CREATE (cappy)-[:IS_IN]->(newday)
CREATE (scratchy)-[:IS_IN]->(newday)

CREATE (mesmerized:Work { name: 'Mesmerized', pubDate: '2025-01-29'})
CREATE (cappy)-[:IS_IN]->(mesmerized)
CREATE (scratchy)-[:IS_IN]->(mesmerized)

CREATE (twoyears:Work { name: 'Second Birthday', pubDate: '2025-02-08' })
CREATE (cappy)-[:IS_IN]->(twoyears)
CREATE (scratchy)-[:IS_IN]->(twoyears)

CREATE (adventure:Work
  { name: 'Adventure Together', pubDate: '2025-03-23' })
CREATE (cappy)-[:IS_IN]->(adventure)
CREATE (pippy)-[:IS_IN]->(adventure)
CREATE (scratchy)-[:IS_IN]->(adventure)
CREATE (cora)-[:IS_IN]->(adventure)
CREATE (lukas)-[:IS_IN]->(adventure)
CREATE (issy)-[:IS_IN]->(adventure)

CREATE (stargazing:Work { name: 'Stargazing', pubDate: '2025-05-16' })
CREATE (cappy)-[:IS_IN]->(stargazing)
CREATE (scratchy)-[:IS_IN]->(stargazing)

CREATE (itsnotthem:Work { name: 'its-not-them', pubDate: '2025-05-22' })
CREATE (cappy)-[:IS_IN]->(w2)

CREATE (itsnotthem)-[:RELATES_TO]->(belonging)

CREATE (learning)
  -[:PRECEDES]->(childhood)
  -[:PRECEDES]->(inconsolable)
  -[:PRECEDES]->(unstoppable)
  -[:PRECEDES]->(newday)
  -[:PRECEDES]->(mesmerized)
  -[:PRECEDES]->(twoyears)
  -[:PRECEDES]->(adventure)
  -[:PRECEDES]->(stargazing)

// CREATE (newday)-[:PRECEDES]->(mesmerized)
// CREATE (mesmerized)-[:PRECEDES]->(twoyears)
// CREATE (twoyears)-[:PRECEDES]->(adventure)
