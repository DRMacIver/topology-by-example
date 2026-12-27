---
name: Strong Fréchet–Urysohn selection in induced topologies
kind: general
concerns: {properties: [strongly-frechet-urysohn]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.inducing
---
## Statement

If $Y$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
and $X$ has the topology induced by a map $f:X\to Y$, then $X$ is strongly
Fréchet–Urysohn. In particular the property passes to subspaces.

## Proof

Suppose $A_n$ decrease and $x\in\bigcap_n\overline{A_n}$. Then $f(A_n)$
decrease and their closures contain $f(x)$ by continuity.
Select $b_n\in f(A_n)$ converging to $f(x)$ and lift each $b_n$ to
$a_n\in A_n$. Since $f$ induces the topology, $a_n\to x$. $\blacksquare$
