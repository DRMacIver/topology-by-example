---
name: 'Realising countably many ultrafilter limits in a pseudocompact space'
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.realize
---
## Statement

Let $X$ be [pseudocompact](../properties/pseudocompact.md) and let
$(f_i)_{i\in I}$ be a countable family of continuous real functions on
$X$. For each sequence $(a_n)$ in $X$ and ultrafilter $u$ on
$\mathbb N$ there is $x\in X$ with
$$
\lim_{n\to u}f_i(a_n)=f_i(x)
$$
for every $i\in I$.

## Proof

The joint image under $x\mapsto(f_i(x))_{i\in I}$ is pseudocompact
as a continuous image. As a subspace of a countable product of real lines it
is metrizable, hence [compact](completely-regular-pseudocompact-submetrizable-implies-compact.md). The image sequence has
a limit along $u$ in this image. Any preimage of the limit works.
$\blacksquare$
