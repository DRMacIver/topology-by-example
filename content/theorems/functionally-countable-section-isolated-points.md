---
name: A section consisting of closed isolated points
kind: general
concerns: {properties: [functionally-countable, countable-extent]}
status: lean
lean: TopologyByExample.FunctionallyCountable.countable_discrete_section
---
## Statement

Let $p\colon E\to X$ be a continuous surjection from a [functionally countable](../properties/functionally-countable.md) space.
Suppose it has a section $s$ with each $s(x)$ both closed and isolated.
Then $X$ has [countable extent](../properties/countable-extent.md).
The section need not be continuous.

## Proof

Let $A\subseteq X$ be closed and discrete. We show that $s[A]$ is closed
in $E$. Given $y\notin s[A]$, if $p(y)\notin A$, the preimage of $X\setminus A$
separates $y$ from $s[A]$. Otherwise take an open neighbourhood $U$ of $p(y)$
meeting $A$ only there. The open set $p^{-1}(U)\setminus\{s(p(y))\}$ contains
$y$ and misses $s[A]$. Thus $s[A]$ is a
[closed set of isolated points](functionally-countable-isolated-closed.md)
and is countable. As $s$ is injective, so is $A$. $\blacksquare$
