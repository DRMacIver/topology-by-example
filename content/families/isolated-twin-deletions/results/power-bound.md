---
name: 'Counting coordinates that detect twins'
order: 11
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.power_bound
---
## Statement

Let $K$ be selective, $I$ infinite and $Z$ a second countable
Urysohn space. A continuous injection $K\to Z^I$ requires
$|A|\leq |I|$.

## Proof

By the [coincidence theorem](collapse.md), each coordinate
separates only countably many pairs of twins. Every pair must
be separated somewhere, so $|A|\leq |I|\cdot\aleph_0=|I|$. $\blacksquare$
