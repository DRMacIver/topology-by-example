---
name: Conjugating tests of the eventual value
kind: general
concerns:
  properties: [admits-topological-group-structure, frechet-urysohn]
status: lean
lean: TopologyByExample.FrechetJoin.conjugate
---
## Statement

Take the [homomorphisms $h_A$ on $L$](independent-group-tests.md)
for a topological abelian group $G$. On $E(L)$ give $\tau_A$ by the
[observation](eventual-sequence-frechet.md) $(\ell,s)\mapsto(h_A(\ell),s)$.
For any $A,B$ an automorphism carries $\tau_A$ to $\tau_B$.

## Proof

Write $h_A(g,v)=g+r_A(v)$. The map
$(g,v)\mapsto(g+r_A(v)-r_B(v),v)$ has inverse obtained by interchanging
$A$ and $B$. Applying it to the eventual letter and all terms preserves
eventual constancy. The new $h_B$ value is the old $h_A$ value, and
the sequence entries change by a permutation of the discrete group.
The induced automorphism and its inverse are therefore continuous
between the two indicated topologies. $\blacksquare$
