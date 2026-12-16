---
name: Quasi-sober Alexandrov spaces have the Scott topology
kind: implication
hypotheses: [alexandrov, quasi-sober]
conclusion: scott
status: lean
lean: TopologyByExample.scott_of_alexandrov_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) [Alexandrov](../properties/alexandrov.md)
space has the [Scott topology](../properties/scott.md).

## Proof

Use the specialisation preorder. Every open set is an upper set. Let $D$ be a
nonempty directed set with supremum $s$. Two open sets meeting $D$ contain a
common point of $D$, by directedness. Hence $\overline D$ is irreducible and has
a generic point $p$. Every $d\in D$ belongs to $\overline{\{p\}}$, so $p$ is an
upper bound of $D$ and $s\le p$. Every open neighbourhood of $s$ thus contains
$p$ and meets $D$. This proves Scott openness.

Conversely, every upper set is open. It is the union of its principal upper sets,
and each of these is the intersection of all open neighbourhoods of its least
element. $\blacksquare$
