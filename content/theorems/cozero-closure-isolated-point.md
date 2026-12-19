---
name: Countable unions of cozero sets missing an isolated point
kind: general
concerns:
  properties: [cozero-complemented, has-isolated-point]
status: lean
lean: TopologyByExample.CozeroIsolation.closure_countable
---
## Statement

Let $x$ be an isolated point of a
[cozero complemented](../properties/cozero-complemented.md) space $X$.
Write $D$ for the union of all cozero sets missing $x$. Then the
closure of every countable subset of $D$ is contained in $D$.

## Proof

A point $y$ lies outside $D$ exactly when $f(y)=f(x)$ for every
continuous real-valued $f$. Indeed a function distinguishing $y$ from
$x$ gives the cozero set $\{z:f(z)\ne f(x)\}$.

For a cozero set $U$ missing $x$, take a disjoint cozero set $V$ with
$U\cup V$ dense. Since $x$ is isolated, $x\in V$. The description of
$X\setminus D$ shows that $V$ contains all of $X\setminus D$.
Consequently $\overline U\subseteq D$.

For a countable subset of $D$, choose one such $U$ per point.
The union of these sets is itself a cozero set missing $x$, by summing
nonnegative defining functions bounded by $2^{-n}$ for the $n$th set.
Its closure is contained in $D$. $\blacksquare$
