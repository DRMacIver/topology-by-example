---
name: Translations on a chart
order: 4
status: lean
lean: TopologyByExample.PeriodicMotion.Space.exists_translations
---
## Statement

There are a nontrivial commutative group $A$, written additively, an injective map $e:A\to X$ and
motions $s_v$, for $v\in A$, such that $s_v(e(w))=e(v+w)$ for all $v,w\in A$ and
$s_v(x)=x$ for all $x\in X\setminus e(A)$.

## Proof

*The affine case.* Take $A=V$, let $e$ be the identity and let $s_v$ be the
translation $x\mapsto v+x$.

*The projective case.* Let $A$ be the group of vectors $v\in V$ with
$\mu_0(v)=0$. Here $\mu_0(x)$ is the coordinate of $x$ on the axis $t_0$. The group $A$ is nontrivial,
since it contains $t_1$. Put
$e(v)=[t_0+v]$ and let $s_v$ be the motion given by the shear
$x\mapsto x+\mu_0(x)v$, which [belongs to $G$](double-transitivity.md) since $\mu_0(v)=0$.

A line in $e(A)$ contains exactly one vector with $\mu_0$ equal to $1$, so $e$
is injective. The shear takes $t_0+w$ to $t_0+w+v$, as required. A line outside
$e(A)$ consists of vectors with $\mu_0$ equal to $0$, since otherwise a multiple of one of them
would have the form $t_0+v$. Such vectors are fixed by the shear. $\blacksquare$
