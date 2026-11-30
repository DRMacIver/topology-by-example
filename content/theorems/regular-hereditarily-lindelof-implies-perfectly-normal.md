---
name: Regular hereditarily Lindelöf spaces are perfectly normal
kind: implication
hypotheses: [regular, hereditarily-lindelof]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
cross_ids:
  pi-base: [T000258]
---
## Statement

Every [regular](../properties/regular.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Let $X$ be regular and hereditarily Lindelöf.

*Normal.* [Hereditarily Lindelöf spaces are Lindelöf](hereditarily-lindelof-implies-lindelof.md),
and [regular Lindelöf spaces are normal](regular-lindelof-implies-normal.md).

*Closed sets are $G_\delta$.* Let $F$ be closed. By the [equivalent form of regularity](../properties/regular.md), each $x \notin F$ has an
open neighbourhood $O_x$ with $\overline{O_x} \cap F = \emptyset$. The $O_x$ have
union $X \setminus F$, so, by the
[equivalent form of hereditary Lindelöfness](../properties/hereditarily-lindelof.md),
there is a countable set $T \subseteq X \setminus F$ with
$\bigcup_{x \in T} O_x = X \setminus F$. Then
$$F = \bigcap_{x \in T} \bigl(X \setminus \overline{O_x}\bigr),$$
a countable intersection of open sets: a point of $F$ lies in no
$\overline{O_x}$, and a point outside $F$ lies in some $O_x$ with $x \in T$.
(If $T$ is empty, both sides are $X$.) $\blacksquare$
