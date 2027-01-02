---
name: Partial lifts of fundamental groups
role: secondary
counted: false
lean: TopologyByExample.LiftedGroups (X)
lean_invariant: TopologyByExample.LiftedGroups.congr
forms:
  noun: partial lifts of fundamental groups
  predicate: admits partial lifts of its fundamental groups
  negation: does not admit partial lifts of its fundamental groups
  plural: admit partial lifts of their fundamental groups
  plural_negation: do not admit partial lifts of their fundamental groups
---
## Definition

For a group $G$ let $F(G)$ be the free group on its underlying set and
let $q:F(G)\to G$ send the generator labelled by $g$ to $g$.

A space $X$ admits **partial lifts of its fundamental groups** if for
every $x\in X$, writing $G=\pi_1(X,x)$, and every finite $S\subseteq G$
there is a function $\ell:G\to F(G)$ satisfying
$$
q(\ell(a))=a\quad(a\in S),\qquad
\ell(ab)=\ell(a)\ell(b)\quad(a,b,ab\in S).
$$
The function $\ell$ may depend on $S$.

## Motivation

A finite set can record all the powers in a torsion relation. Lifting
this relation to a free group shows that the
[fundamental groups are torsion-free](../theorems/partial-lifts-torsion-free-fundamental-group.md).
The property is [equivalent to local freeness](../theorems/partial-lifts-locally-free.md).
In particular, a [finitely generated fundamental group with partial lifts is free](../theorems/partial-lifts-free-fundamental-groups.md).
For [aspherical](aspherical.md) spaces, partial lifts also give
[torsion-free integral homology](../theorems/partial-lifts-torsion-free-homology.md).
