---
name: 'Baire spaces of finite cellularity are compact-bounded'
kind: implication
hypotheses: [baire, countably-many-regular-open-sets]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_baire
---
## Statement

Every [Baire](../properties/baire.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [compact-bounded](../properties/compact-bounded.md).

## Proof

Let $(U_n)$ be nonempty open sets. There are
[finitely many irreducible components](finite-regular-open-algebra.md).
For a component $Z$, the complement $G$ of the union of the other
components is a nonempty open subset of $Z$. Indeed, if they covered
$Z$, one of these finitely many closed sets would contain $Z$,
contrary to maximality.

Whenever $U_n$ meets $Z$, its intersection with $Z$ is dense in $Z$.
Thus $U_n\cup(X\setminus Z)$ is dense and open in $X$. Intersect these
dense open sets over the indicated indices. By the Baire property their
intersection meets $G$, giving a point of $Z$ in every $U_n$ meeting
$Z$. Choosing one such point for each component gives a finite, hence
compact, set meeting every $U_n$. $\blacksquare$
