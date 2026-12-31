---
name: 'Countable bases on traces from fan tightness'
kind: general
concerns:
  properties: [weakly-first-countable, countable-fan-tightness]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_fan_trace
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md).
Fix $x\in X$ and $C\subseteq X$, and write $s(C)$ for the limits of
sequences from $C$. If there are neighbourhoods $V_n$ of $x$ such
that $s(C)\cap\bigcap_n\overline{V_n}$ contains only countably many
nonisolated points of $X$, then the neighbourhood filter of $x$
restricted to $C$ has a countable base.

## Proof

Take the [countable family of witnesses](weak-base-sequential-closure-witnesses.md)
$\mathcal L$ for $C$ and the $V_n$. Write $\uparrow\{x\}$ for the
intersection of the open neighbourhoods of $x$. Consider the sets
$$T(F)=C\cap\left({\uparrow\{x\}}\cup\bigcup F\right),$$
where $F$ is any finite subfamily of $\mathcal L$. Keep the ones that
contain a neighbourhood of $x$ relative to $C$, meaning a set $W\cap C$
with $W$ a neighbourhood of $x$.

Given an open neighbourhood $U$ of $x$, let $F_n$ consist of the first
$n$ members of $\mathcal L$ contained in $U$, taking them all if fewer
exist. Each $T(F_n)$ lies in $U\cap C$. If none is kept, then
$$x\in\overline{\left(C\cap\bigcap_{i\le n}V_i\right)\setminus T(F_n)}$$
for each $n$. Choose finite subsets $P_n$ of the displayed differences
with $x\in\overline S$ for $S=\bigcup_n P_n$, using fan tightness.

Now $S$ avoids $\uparrow\{x\}$ and $S\setminus V_i$ is contained in the
finite union of $P_n$ for $n<i$. A witness $L\in\mathcal L$ contained
in $U$ must meet $S$ infinitely often. Yet $L\in F_n$ eventually, so
$L$ misses all sufficiently late $P_n$. This contradiction proves the
base assertion. $\blacksquare$
