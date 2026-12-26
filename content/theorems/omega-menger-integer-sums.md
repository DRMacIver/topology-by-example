---
name: Full sumsets obstruct the ω-Menger property
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.MichaelModification.not_omegaMenger_of_sum
---
## Statement

Suppose $f:X\to\mathbb Z^{\mathbb N}$ is continuous for the product
of discrete topologies and $f[X]+f[X]=\mathbb Z^{\mathbb N}$. Then
$X$ is not [$\omega$-Menger](../properties/omega-menger.md).

## Proof

At turn $n$ use the open sets
$$
U_{n,k}=\{x:f(x)(n)<k\},\qquad k\in\mathbb Z.
$$
Each finite set lies in some $U_{n,k}$, by taking a strict upper
bound on the finitely many coordinates. Each $U_{n,k}$ is proper,
since a sum with $n$th coordinate $2k$ requires at least one summand
with $n$th coordinate at least $k$.

Given finite selections, bound the chosen thresholds on each turn
by $b(n)$, using zero on an empty turn. Take $x,y\in X$ with
$f(x)+f(y)=2b$. At every $n$ at least one of $f(x)(n),f(y)(n)$
is at least $b(n)$. No selected set contains $\{x,y\}$. $\blacksquare$
