---
name: Ultrafilter refinement of the Cantor set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.UltrafilterRows.nonempty}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.UltrafilterRows.nontrivial}
lean:
  type: TopologyByExample.UltrafilterRows.Refinement
  module: TopologyByExample.Spaces.UltrafilterRows.Independence
forms:
  subject: the ultrafilter refinement of the Cantor set
---
## Definition

Start with the [Cantor set](../cantor-set/index.md) $C=2^{\mathbb N}$
and a countable dense subset $D$. Use the ordinary topology of $C$
for all closures in this construction. Well-order $C$ in type
$\mathfrak c$, writing $r(x)$ for the rank of $x$. Give each sequence
$s:\mathbb N\to C$ a distinct code $j(s)<\mathfrak c$.

Consider all arrays $q:\mathbb N^2\to C$ for which
$$
K_q=\bigcap_i\overline{\{q(i,n):n\in\mathbb N\}}
$$
is uncountable. [Assign distinct points](results/witnesses.md)
$x_q\in K_q\setminus D$ with $r(x_q)>r(q(i,n))$ for all $i,n$.

At each $x$ make a list $(A_i(x))_{i\in\mathbb N}$ of subsets of $C$,
repeating entries as needed. At $x\in D$ use only $\{x\}$. At every
other $x$ list exactly the following sets.

* Include $D$.
* At $x=x_q$ include the range of each row of $q$.
* If $r(x)$ is countable, include the range of every sequence $s$
  with $j(s)<r(x)$ and $r(s(n))<r(x)$ for all $n$, provided $x$ is
  in the closure of this range.

Each list is countable and $x\in\overline{A_i(x)}$ for every $i$.
Choose $a_x(i,n)\in A_i(x)$ so that the array converges to $x$
off finite sets of entries. For instance, use the ball of radius
$1/(1+i+n)$ for a compatible metric.

Let $p$ be the free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ supplied by the theorem on
[ultrafilter limits of rows](../../theorems/ultrafilter-rows.md).
Give $C$ the topology defined there by these arrays.
Thus $U$ is open precisely when for every $x\in U$
and every $i$ we have $\{n:a_x(i,n)\in U\}\in p$.

## Description

This [locally countable](locally-countable.md) space has a
[countable dense set](separable.md) of
[isolated points](dense-isolated-points.md). Every
convergent sequence is [eventually constant](sequentially-discrete.md).
The designated rows nevertheless guarantee
[simultaneous closure points](results/common-closure.md), giving
[ultranormality](ultranormal.md) and
[countable paracompactness](countably-paracompact.md).
The space is neither [$\sigma$-discrete](sigma-discrete.md) nor a
[$\Delta$-space](delta-set-space.md).

[Shrinking](shrinking.md) is equivalent to the
[continuum hypothesis](../../axioms/ch.md). Under that assumption
the extra rows ensure [hereditary separability](results/separability.md)
and even [shrinking of all subspaces](results/subspaces.md).
