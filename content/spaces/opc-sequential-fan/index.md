---
name: "One-point compactification of the sequential fan"
aliases: ['maximal compact topology', 'one-point compactification of the metric fan']
cross_ids:
  steen-seebach: [99]
  pi-base: S000097
construction:
  operator: one-point-compactification
  args: [sequential-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "OnePoint TopologyByExample.SequentialFan"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: the one-point compactification of the sequential fan
references:
  - {source: steen-seebach-2e, locator: "Example 99, pp. 118–119", note: 'as the lattice points with two ideal points $x$ and $y$; the book also says that neither ideal point has a countable neighbourhood base, but the point at infinity has one; its charts mark the space not semiregular in the book''s sense, which includes Hausdorff'}
---
## Definition

Let $X$ be the [sequential fan](../sequential-fan/index.md): the vertex $v$ together
with the points $(m, n) \in \mathbb{N} \times \mathbb{N}$, where the $m$-th spine is
$S_m = \{m\} \times \mathbb{N}$, every point $(m, n)$ is isolated, and a set containing
$v$ is open when it contains all but finitely many points of every spine. The space is
its [one-point compactification](../../operators/one-point-compactification.md)
$X^* = X \cup \{\infty\}$: a set $W \subseteq X^*$ is open when $W \cap X$ is open in
$X$ and, in case $\infty \in W$, the set $X \setminus W$ is compact.

Since [a compact subset of $X$ meets only finitely many spines](../sequential-fan/results/compact-sets.md),
and $\{v\} \cup S_0 \cup \dots \cup S_{N-1}$ is compact for every $N$, the sets
$$\{\infty\} \cup \bigcup_{m \ge N} S_m, \qquad N \in \mathbb{N},$$
form a neighbourhood base at $\infty$. So the two non-isolated points play opposite
roles: a neighbourhood of $v$ contains all but finitely many points of every spine, a
neighbourhood of $\infty$ contains all but finitely many whole spines.

## Description

The space $X^*$ is [compact](../../theorems/one-point-compactification-compact.md),
[countable](../../theorems/one-point-compactification-countable.md) and
[T₁](../../theorems/one-point-compactification-t1.md), and it is
[semiregular](semiregular.md). It is not Hausdorff, since
[a one-point compactification is Hausdorff exactly when the space is Hausdorff and weakly locally compact](../../theorems/one-point-compactification-t2.md),
and no neighbourhood of $v$ in $X$ is compact: a neighbourhood of $v$ meets every spine,
while [a compact subset of $X$ meets only finitely many spines](../sequential-fan/results/compact-sets.md).
Concretely, every neighbourhood of $\infty$ contains whole spines, which meet every
neighbourhood of $v$. Being compact and
countable, it is sequentially compact, by the theorem that
[compact countable spaces are sequentially compact](../../theorems/compact-countable-implies-sequentially-compact.md).
The point $\infty$ has a countable neighbourhood base, but $v$ does not, since the
sequential fan is [not first countable](../sequential-fan/first-countable.md) and $X$ is
open in $X^*$.

The same space is
[the one-point compactification of the metric fan](results/metric-fan.md): there the
point at infinity has the neighbourhoods that $v$ has here, and the vertex of the metric
fan those of $\infty$. So the two fans, which are not homeomorphic (the metric fan is first countable, since
[metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md),
and the sequential fan is not), have homeomorphic one-point compactifications.
