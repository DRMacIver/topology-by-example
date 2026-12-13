---
name: 'First countable spaces are weakly first countable'
kind: implication
hypotheses: [first-countable]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.RadialMore.weak_first
---
## Statement

First countable spaces are weakly first countable.

## Proof

At each point take the successive finite intersections of an
enumerated neighbourhood base. A set is open precisely when it
contains one of these intersections around each of its points. $\blacksquare$
