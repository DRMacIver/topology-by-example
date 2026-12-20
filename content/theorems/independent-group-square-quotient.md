---
name: An open square quotient throughout an interval of topologies
kind: general
concerns:
  properties: [admits-topological-group-structure, countable-tightness]
status: lean
lean: TopologyByExample.FrechetJoin.pair_quotient
---
## Statement

For an abelian group $G$ equipped with a topology take the
[topologies $\tau_A$ on $E(L)$](independent-group-conjugate.md).
If $A\ne B$ and a topology lies between $\tau_A\vee\tau_B$ and
the join of all $\tau_C$, inclusive, then
$$
(\ell,s)\mapsto(h_A(\ell),h_B(\ell))
$$
is a continuous open surjection onto $G\times G$.

## Proof

Both tests are continuous and [finite interpolation](independent-group-tests.md)
gives surjectivity. Any open set is open in the full join. Around
each of its points take a basic neighbourhood inside the set.
This restricts only finitely many test values and finitely many terms.
Vary the two specified tests over their open conditions, using all
of $G$ for any absent condition. Interpolate keeping the other restricted
values fixed, retain the prescribed terms and fill the rest with the
new eventual letter. The image contains the resulting product
neighbourhood. $\blacksquare$
