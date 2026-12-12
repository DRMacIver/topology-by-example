---
name: Countable nonsober Scott lattice
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableScottLattice.Space
  module: TopologyByExample.Spaces.CountableScottLattice
forms:
  subject: the countable nonsober Scott lattice
references:
  - {source: miao-xi-li-zhao-2023-countable-lattice, locator: "Preprint, Example 4.1 and Lemmas 4.3–4.4", note: "A variant with recursively indexed rows for every ordered pair and the Dedekind–MacNeille completion."}
---
## Definition

We first define a poset $P$. Its rows are indexed by finite expressions
formed from a base symbol $r_0$ and the following operation. Given rows
$r,s$ and a nonempty finite word $w$ over $\mathbb N$, form a new row
$G(r,s,w)$. Distinct expressions name distinct rows. Write
$G(r,s,\varnothing)=s$ for the empty word.

Each row $r$ consists of three parts.

* A chain $c_r(0)<c_r(1)<\cdots$.
* A tree of nodes $t_r(w)$ for nonempty finite words, ordered by the
  prefix relation.
* A greatest element $p_r$ above the chain and tree.

The chain and tree within a row are incomparable. For a word $wa$
obtained by appending a letter $a$ to $w$, put
$$
t_r(wa)\leq p_{G(r,s,wa)},\qquad
c_{G(r,s,w)}(a)\leq p_{G(r,s,wa)}.
$$
These relations and those within the rows generate the order on $P$.

Let $X$ be the Dedekind–MacNeille completion of $P$. Its elements are
the lower sets that are intersections of principal ideals, allowing
the empty intersection $P$. They are ordered by inclusion. Arbitrary
meets are intersections, and joins are obtained by intersecting all
principal ideals containing the union. In particular $X$ is a complete
lattice, and we identify each $z\in P$ with its principal ideal $\downarrow z$.

Give $X$ the [Scott topology](../../properties/scott.md). The open sets
are the upper sets $U$ such that every nonempty directed family whose
join belongs to $U$ has a member in $U$.

## Description

This [countable](countable.md) space is [compact](compact.md),
[coherent](coherent.md) and [well-filtered](well-filtered.md), yet
[not sober](sober.md). The proper cuts form a closed irreducible set
with no generic point. Consequently the space is
[not first countable](../../theorems/first-countable-well-filtered-t0-implies-sober.md)
and [not core-compact](../../theorems/well-filtered-core-compact-t0-implies-sober.md).
