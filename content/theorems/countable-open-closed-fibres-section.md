---
name: Sections of open and closed maps with first-countable fibres
kind: general
concerns:
  properties: [first-countable, countable, t1, regular]
status: lean
lean: TopologyByExample.DispersionCosets.extend_section_of_closed
---
## Statement

Let $f:X\to Y$ be a continuous, open and closed surjection from a
[regular](../properties/regular.md) [$T_1$](../properties/t1.md)
space onto a [countable](../properties/countable.md) space.
If every fibre is [first countable](../properties/first-countable.md),
then any continuous section over a closed subset of $Y$ extends to
all of $Y$.

## Proof

Singletons in $Y$ are closed as images of singletons. For $y=f(x)$
and a neighbourhood $V$ of $y$, take a closed neighbourhood of $x$
in $f^{-1}(V)$. Its image is a closed neighbourhood of $y$ in $V$.
Hence $Y$ is regular. As a countable regular $T_1$ space it is
[normal](regular-lindelof-implies-normal.md), hence
[completely regular](normal-r0-implies-completely-regular.md) and
[zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).

Fix $x$ and choose a countable neighbourhood base at $x$ in the
fibre over $f(x)$. For each member choose a closed neighbourhood
$B_i$ of $x$ in $X$ whose trace on the fibre lies in that member.
This is possible by regularity. For any open neighbourhood $W$ of
$x$ some $B_i$ meets the fibre only in $W$. The set
$V=Y\setminus f(B_i\setminus W)$ is an open neighbourhood of $f(x)$
and $B_i\cap f^{-1}(V)\subseteq W$. Apply the
[extension theorem for open surjections](countable-open-surjection-extend-section.md). $\blacksquare$
