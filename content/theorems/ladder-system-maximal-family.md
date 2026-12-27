---
name: 'Existence of maximal ladder systems'
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.LadderSystems.maximal_sequences
---
## Statement

On any set $N$ of nodes there exists a family of injections
$s_i:\mathbb N\to N$ with pairwise almost disjoint ranges such
that every infinite subset of $N$ meets some range infinitely often.

## Proof

Order by inclusion the families of injections whose distinct
members have almost disjoint ranges. The union of a chain retains
the property, since any two injections in it occur together in some
member of the chain. By Zorn's lemma there is a maximal family.
If some infinite subset met all of its ranges only finitely often,
we could add an injection taking values in that subset. $\blacksquare$
