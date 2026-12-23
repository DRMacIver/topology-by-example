---
name: "Deleted sequence of intervals topology"
aliases: [deleted sequence of intervals]
cross_ids:
  pi-base: S000206
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace)"}
lean:
  type: "TopologyByExample.DeletedSequenceOfIntervals"
  module: TopologyByExample.Spaces.DeletedSequenceOfIntervals
forms:
  subject: the deleted sequence of intervals topology
---
## Definition

Let
$$A = \bigcup_{n \ge 1} \left[\frac{1}{2n+1}, \frac{1}{2n}\right] = \left[\tfrac13, \tfrac12\right] \cup \left[\tfrac15, \tfrac14\right] \cup \dots,$$
a union of disjoint closed intervals accumulating only at $0$. The **deleted sequence of
intervals topology** on $\mathbb{R}$ is the coarsest topology in which every Euclidean open set
and the set $\mathbb{R} \setminus A$ are open. Its open sets are the unions of Euclidean open
sets and sets $U \setminus A$ with $U$ Euclidean open.

Between consecutive intervals of $A$ lie the *gaps* $\left(\frac{1}{2n}, \frac{1}{2n-1}\right)$,
$n \ge 1$, which miss $A$; the gap $(\frac12, 1)$ comes first.

The set $A \cup \{0\}$ is closed in the Euclidean topology. So
[away from $0$ the topology agrees with the Euclidean topology](results/euclidean-away-from-zero.md),
while a set is a neighbourhood of $0$ exactly when it contains $(-\varepsilon, \varepsilon) \setminus A$
for some $\varepsilon > 0$.

## Description

The topology is finer than the Euclidean one, so the space is
[submetrizable](submetrizable.md); the Euclidean open intervals with rational endpoints and the sets
$(p, q) \setminus A$ with $p < q$ rational form a countable base, so it is [second countable](second-countable.md). It
is [σ-compact](sigma-compact.md) and a [Baire space](baire.md).

The sets $(-\delta, \delta) \setminus A$, which form a neighbourhood base at $0$, are
[regular open](results/regular-open-neighbourhoods-of-zero.md), and so are the small open
intervals away from $0$, so the space is [semiregular](semiregular.md). It is nevertheless
[not countably paracompact](countably-paracompact.md). It is
[Lindelöf](../../theorems/second-countable-implies-lindelof.md), being second countable, so,
since [regular Lindelöf spaces are paracompact](../../theorems/regular-lindelof-implies-paracompact.md)
and [paracompact spaces are countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md),
it is not regular: a semiregular, second countable, submetrizable space need not be regular.

The space is [connected](connected.md) but [not path connected](path-connected.md): a path that
reaches $0$ cannot leave it to the right, since every interval $[0, p]$ with $p > 0$ meets $A$.
For the same reason it is [not locally connected](locally-connected.md) at $0$.
