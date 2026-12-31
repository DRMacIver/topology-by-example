---
name: Smallest clopen neighbourhoods in σ-discrete pseudonormal F-spaces
kind: general
concerns:
  properties: [pseudonormal, sigma-discrete, f-space, compact]
status: lean
lean: TopologyByExample.PseudonormalSpace.isOpen_iInter_clopen_nhds
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[σ-discrete](../properties/sigma-discrete.md) and an
[$F$-space](../properties/f-space.md). If $x\in X$ has a
[compact](../properties/compact.md) clopen neighbourhood, the
intersection of all clopen neighbourhoods of $x$ is open.

## Proof

Fix a compact clopen neighbourhood $H$ of $x$. Being closed in $X$,
it is pseudonormal, and it is σ-discrete by restriction. It follows
that $H$ is [normal](compact-pseudonormal-sigma-discrete-implies-normal.md).

Retract $X$ onto $H$ by sending its complement to $x$. The inverse
images of two disjoint cozero sets in $H$ are disjoint cozero sets
in $X$, so their closures are disjoint. Taking traces on $H$ shows
that the original cozero sets have disjoint closures in $H$.
Thus $H$ is an $F$-space and, by normality, an
[$F$-space in the zero-set sense](normal-f-space-implies-zero-set-f-space.md).

Now $H$ is a compact clopen neighbourhood of $x$ in itself, so $x$
has a [smallest clopen neighbourhood](least-clopen-neighbourhood-sigma-discrete-zero-set-f-space.md)
in $H$. It is clopen in $X$ and contained in the trace of every
clopen neighbourhood of $x$ in $X$. $\blacksquare$
