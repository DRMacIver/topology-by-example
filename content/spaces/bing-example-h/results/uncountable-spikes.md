---
name: Uncountably many assigned spikes have a common point
status: lean
lean: TopologyByExample.BingExampleH.uncountable_spikes
---
## Statement

For each $p\in\mathbb R$ choose a finite $F_p\subseteq Q$ and
$n_p\in\mathbb N$. Some point of [Bing's Example H](../index.md)
belongs to uncountably many of the spikes $N(p,F_p,n_p)$.

## Proof

Apply the $\Delta$-system lemma
with $\kappa=\aleph_1$ to obtain an uncountable set of indices
on which $F_p\cap F_{p'}=R$ for every pair $p\ne p'$.
Since there are only countably many choices for the height and the
binary values on $R$, retain an uncountable set $A$ of indices with
common height $n$ and the same values $x_p(q)$ for $q\in R$.

For $q\in F_p$ with $p\in A$ put $y(q)=2(n+2)+x_p(q)$.
These prescriptions agree wherever they overlap. Set $y(q)=2(n+2)$
at all remaining coordinates. Then every entry exceeds $n+1$,
and for each $p\in A$ the entries on $F_p$ have the required
parities. Thus $y$ belongs to every retained spike. $\blacksquare$
