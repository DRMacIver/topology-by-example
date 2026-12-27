---
name: 'Countable tests for one diagonal neighbourhood'
order: 10
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.SmallColumns.support
---
## Statement

Suppose each test has countable range. For every open neighbourhood
$U$ of the diagonal in the square there is a countable set $L$ of
tests such that $(x,y)\in\overline U$ whenever the tips $x,y$
agree on $L$.

## Proof

At each tip $t$ choose a basic neighbourhood $B_t=V(t,J_t,k_t)$
whose square lies in $U$. Apply the [sampling lemma](samples.md)
with $A=Y$ to obtain $L$.

Suppose $x,y$ agree on $L$. Take any two basic neighbourhoods at
$x,y$ with test sets $J,K$. Put $H=(J\cup K)\cap L$. The tip $x$
agrees with itself on $H\cap J_x$, so there is a $t$ with
$J_t\subseteq L$ agreeing with $x$ on $H\cap J_t$. It also agrees
there with $y$. By the [conflict test](conflicts.md), $B_t$ meets
both prescribed neighbourhoods. Their product therefore meets $U$. $\blacksquare$
