---
name: Finite images on a countably infinite set
kind: general
status: lean
lean: TopologyByExample.FiniteColour.diagonal
---
## Statement

For each $n\in\mathbb N$ and $i\in\mathbb R$, let $F_{n,i}$ be a finite
set of functions from $\mathbb R$ to $\mathbb N$. There is a countably
infinite set $M\subseteq\mathbb R$ such that for each $n$ there are
infinitely many $i\in M$ for which every function in $F_{n,i}$ has
finite image on $M$.

## Proof

Start with $P_0=\mathbb R$. Given an uncountable set $P_k$, choose
$i_k\in P_k$. On $P_k\setminus\{i_k\}$ consider the joint values of
the functions in
$$
F_{0,i_k}\cup F_{1,i_k}\cup\cdots\cup F_{k,i_k}.
$$
Since this family is finite, there are only countably many possible
tuples of values. Some uncountable subset $P_{k+1}$ has a constant
tuple.

The $i_k$ are distinct because all later choices lie in $P_{k+1}$.
Take $M=\{i_k:k\in\mathbb N\}$. For any $n$ and any $k\ge n$, each
function in $F_{n,i_k}$ is constant on the tail $\{i_j:j>k\}$.
Thus its image on $M$ is finite, as required. $\blacksquare$
