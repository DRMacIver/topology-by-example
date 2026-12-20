---
name: A lower-ray strip with intact cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CylinderHeights.Space
  module: TopologyByExample.Spaces.CylinderSelections
forms:
  subject: the lower-ray strip with intact cylinders
---
## Definition

Give $D=\mathbb R$ the discrete topology. In its Stone–Čech compactification
$\beta D$ take the subspace $S$ of ultrafilters containing some countable
subset of $D$. This is the union of the clopen sets
$$
[A]=\{u\in\beta D:A\in u\}
$$
over countable $A\subseteq D$. Let $H$ be the one-point compactification
of $S$, with added point $\infty$. Put $M=D\cup\{\infty\}\subseteq H$,
identifying $D$ with the principal ultrafilters.

Put $B=H\times\beta\mathbb N$ and give $J=(0,1)$ the lower-ray topology,
whose open sets are the initial intervals $(0,a)$ for $0\le a\le1$.
Start with $B\times J$. Call $\{x\}\times\beta\mathbb N\times J$
the cylinder at $x\in H$ and $\{b\}\times J$ the column at $b\in B$.

For each family $E=(E_q)_{q\in\mathbb Q}$ of closed subsets of $B$
such that $E_0\setminus(M\times\beta\mathbb N)$ is infinite,
[choose a point](results/representatives.md)
$b_E\in E_0\setminus(M\times\beta\mathbb N)$, distinct for distinct
families. Remove $(b_E,t)$ if
$$
b_E\in E_q\quad\Longleftrightarrow\quad q\le t
\qquad(q\in\mathbb Q).
$$
Use the subspace topology on the remaining points. At most one point
is removed from each column and the cylinders at $x\in M$ stay intact.

## Description

The strip is [core-compact](core-compact.md). Each compact subset meets
[only finitely many columns outside the intact cylinders](results/projection.md).
Since neighbourhoods of $\infty$ [omit only countably many labels
in $M$](results/concentration.md), a sequence of $k$-covers admits
[finite selections forming a $k$-cover](k-menger.md). Yet
[no Markov rule](markov-k-menger.md) suffices.
