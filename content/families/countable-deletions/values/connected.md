---
property: connected
value: true
when: [connected, t1, baire, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.connected
---
Every countable subset of $X$ is meagre, so the Baire property precludes
a nonempty countable open set. Suppose that two disjoint nonempty open
sets cover $X'$. At each point choose an open neighbourhood in $X$
contained in its part except for a countable set. Neighbourhoods chosen
for opposite parts cannot meet, since their intersection would be a
countable open subset of $X$. Taking their unions separately for the two
parts therefore disconnects $X$. $\blacksquare$
