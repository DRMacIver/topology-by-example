---
name: Compatible evaluations on countable sets of colourings
order: 1
status: lean
lean: TopologyByExample.CompatibleColours.compatible
---
## Statement

Let $I=\mathcal P(\mathbb R)$. For each $i\in I$ take a countable
set $T_i$ of functions $I\to\mathbb N$. There is a countably
infinite $M\subseteq I$ such that
$$
c(i)=c(j)\qquad (i,j\in M,\ c\in T_i\cap T_j).
$$

## Proof

Let $p_i(c)$ equal $c(i)$ for $c\in T_i$ and a symbol $*$ otherwise.
For each nonempty countable $S\subseteq I$ put
$D_S=\bigcup_{i\in S}T_i$. For every function
$v:D_S\to\mathbb N\cup\{*\}$ choose an $i\in I\setminus S$ with
$p_i|_{D_S}=v$ if one exists.

There is a nonempty $H\subseteq I$ of size at most $\mathfrak c$
containing every index so chosen for $S\subseteq H$. Indeed, start
with a singleton, add the choices for all nonempty countable subsets
of the current set at successor stages, and take unions at limits.
At any stage of size at most $\mathfrak c$ there are at most
$\mathfrak c$ choices to add, since
$\mathfrak c^{\aleph_0}=\mathfrak c$. Stop at $\omega_1$. The size
bound persists since $\aleph_1\le\mathfrak c$, and every countable
subset of the union was already present at an earlier stage.

Fix $a\in I\setminus H$, possible by Cantor's theorem. Put
$R=T_a\cap\bigcup_{i\in H}T_i$. Take a nonempty countable
$S_0\subseteq H$ with $R\subseteq D_{S_0}$, using one witness
per colouring in $R$. Choose $i_n\in H$ successively. At step $n$
use $S=S_0\cup\{i_j:j<n\}$ and take the index chosen for
$v=p_a|_{D_S}$. Such a choice exists because $a$ itself qualifies.
The $i_n$ are distinct and all agree with $a$ on $R$.

If $j<n$ and $c\in T_{i_j}\cap T_{i_n}$, then $c\in D_S$ at step
$n$. Thus $p_a(c)=p_{i_n}(c)\ne *$, so $c\in R$. The two indices
therefore agree at $c$. Taking $M=\{i_n:n\in\mathbb N\}$ proves
the assertion. $\blacksquare$
