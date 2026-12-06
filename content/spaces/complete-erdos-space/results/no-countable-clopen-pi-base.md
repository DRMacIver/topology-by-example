---
name: No countable clopen refinement family
status: lean
lean: TopologyByExample.CompleteErdosSpace.no_countable_clopen_pi_base
---
## Statement

For every sequence $(H_n)$ of nonempty clopen subsets of $E_d$, there is
a nonempty clopen $U\subseteq E_d$ such that $H_n\not\subseteq U$ for
every $n$.

## Proof

Every nonempty clopen subset of $E_d$ is
[unbounded in the Hilbert norm](clopen-unbounded.md).
For each $n$, choose $x_n\in H_n$ with $\|x_n\|_2>n$.
Some finite set of coordinates already contributes squared norm greater
than $n^2$. On the finite product of the permitted rational coordinate
values, this strict inequality is open and has a clopen neighbourhood of
the corresponding coordinate vector. Its inverse image, intersected with
$H_n$, gives a nonempty clopen $W_n\subseteq H_n$ all of whose points
have norm greater than $n$.

The family $(W_n)$ is locally finite, because a neighbourhood with bounded
norm meets only finitely many of its members. Hence $\bigcup_n W_n$ is
both open and closed. Its complement $U$ contains zero, and each $H_n$
meets $W_n$, so no $H_n$ is contained in $U$. $\blacksquare$
