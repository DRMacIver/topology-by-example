---
name: Protecting convergent sets while adding a character
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.prevent
order: 1
---
## Statement

Let $\mathcal A$ be a family of fewer than
[$\mathfrak p$](../../../axioms/pseudo-intersection-number-continuum.md)
[coordinate null sets](../index.md). Call $T\subseteq V$ *controlled*
by $\mathcal A$ if there is a finite union $H$ of members of $\mathcal A$
and a finite set $E\subseteq V$ such that every mask killing $H\cup E$
also kills $T$.

If $T$ is uncontrolled, there is a character vanishing cofinitely on
each member of $\mathcal A$ and taking value one at infinitely many
points of $T$.

## Proof

There are only countably many masks. For each finite set of coordinates
there are only finitely many functions of those coordinates. Use as
candidates the masks taking value one somewhere on $T$. Require the mask
to kill each member of $\mathcal A$ and each singleton of $V$. Every
finite list of these requirements can be met since $T$ is uncontrolled.

On the countable set of pairs of a candidate and a natural number,
the sets given by these fewer than $\mathfrak p$ requirements have
infinite finite intersections. Take an infinite pseudo-intersection,
enumerate it without repetition and project to get masks $d_m$.
For each requirement, all sufficiently late masks satisfy it.

Put $H_n=\bigcap_{m\ge n}\ker d_m$. These increasing sets exhaust
$V$ and contain each member of $\mathcal A$ eventually. Begin with
the zero mask $c_0$. At stage $n$ put
$$
P_n=H_n\cup\{v_i:i<n\},
$$
where the $v_i$ are the earlier choices. For some $m\ge n$, the mask
$d=d_m$ kills all these earlier choices and hence $P_n$. It takes
value one at some $v_n\in T$.
In particular $v_n$ is new. If $c_n(v_n)=1$, take $c_{n+1}=c_n$.
Otherwise take $c_{n+1}=c_n-d$.

All subsequent masks agree with $c_n$ on $P_n$. In particular the
values stabilise at every vector. Their pointwise limit $\chi$ is
additive by considering three vectors $v,w,v+w$ simultaneously.
It has $\chi(v_n)=1$ for all $n$. Each member of $\mathcal A$ is
contained in some $H_n$, where $\chi$ agrees with the finite mask
$c_n$. Each of its finitely many coordinates vanishes cofinitely
on that member, so $\chi$ does too. $\blacksquare$
