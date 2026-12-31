---
name: 'A point witnessing copies of $\beta\mathbb N$ in clopen neighbourhoods'
kind: general
concerns:
  properties: [contains-beta-nat]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.beta_at_clopen
---
## Statement

If $X$ [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
there is a point $x\in X$ such that each clopen neighbourhood of $x$
contains a copy of $\beta\mathbb N$.

## Proof

Take an embedding $f:\beta\mathbb N\to X$ and a free ultrafilter $p$.
Set $x=f(p)$. If $V$ is a clopen neighbourhood of $x$ then
$S=\{n\in\mathbb N:f(n)\in V\}$ belongs to $p$, since the principal
ultrafilters converge to $p$ along $p$. Thus $S$ is infinite.

Choose an injection $e:\mathbb N\to S$ and regard its values as
natural numbers. The induced map on ultrafilters is continuous,
since the preimage of the basic clopen set for $A$ is the one for
$e^{-1}(A)$. It is injective, since the image ultrafilter determines
membership of each $B$ by testing $e(B)$. It is therefore an embedding
by compactness and Hausdorffness. Composing with $f$ sends all principal
ultrafilters into $V$, hence the entire space by density and closedness.
$\blacksquare$
