---
name: Strict Fréchet–Urysohn selection in induced topologies
kind: general
concerns: {properties: [frechet-urysohn, strictly-frechet-urysohn]}
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.inducing
---
## Statement

A space is *strictly Fréchet–Urysohn* if whenever $x\in\overline{A_n}$
for all $n\in\mathbb N$, there are $a_n\in A_n$ with $a_n\to x$.
Taking $A_n=A$ gives the [Fréchet–Urysohn](../properties/frechet-urysohn.md)
property. If $Y$ is strictly Fréchet–Urysohn and $X$ has the topology
induced by a map $f:X\to Y$, then $X$ is strictly Fréchet–Urysohn.

## Proof

Continuity gives $f(x)\in\overline{f(A_n)}$ for every $n$.
Choose $b_n\in f(A_n)$ converging to $f(x)$ and lift each $b_n$ to
$a_n\in A_n$. Since the topology on $X$ is induced by $f$, convergence of
$f(a_n)$ to $f(x)$ gives convergence of $a_n$ to $x$. $\blacksquare$
