---
name: 'Čech-complete $k$-Menger spaces are weakly locally compact'
kind: implication
hypotheses: [cech-complete, k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.weaklyLocallyCompact_of_cechComplete
---
## Statement

Every [Čech-complete](../properties/cech-complete.md)
[$k$-Menger](../properties/k-menger.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Represent $X$ as $\bigcap_n G_n$ in a compact Hausdorff space $Y$,
where each $G_n$ is open in $Y$. Fix $x\in X$. By regularity of $Y$
choose open neighbourhoods $V_n$ of $x$ in $Y$ with
$\overline{V_n}\subseteq G_n$ and
$\overline{V_{n+1}}\subseteq V_n$ for every $n$.

The intersection $C=\bigcap_n\overline{V_n}$ is a compact subset of
$X$ containing $x$. Every open set in $X$ containing $C$ has the form
$O\cap X$ for some open $O$ in $Y$. The decreasing compact sets
$\overline{V_n}\setminus O$ have empty intersection, so one of them
is empty. Thus $V_n\cap X\subseteq O\cap X$ for all sufficiently
large $n$.

By the [compact bound lemma](compact-bound-eventual-k-menger.md),
some $V_n\cap X$ lies in a compact subset of $X$. That compact set
is a neighbourhood of $x$. $\blacksquare$
