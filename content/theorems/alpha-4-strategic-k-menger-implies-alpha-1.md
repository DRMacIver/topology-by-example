---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game'
kind: implication
hypotheses: [alpha-4, strategically-k-menger, countable-closed-pseudocharacter]
conclusion: alpha-1
status: lean
lean: TopologyByExample.CoverGames.alphaOne
lean_proof: "@TopologyByExample.CoverGames.alphaOne X t h1 h2 h3"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$\alpha_4$](../properties/alpha-4.md) space of
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

At $x$ take the [relatively compact set $V$ absorbing convergence](alpha-4-strategic-k-menger-absorption.md).
Choose decreasing open neighbourhoods $P_n$ of $x$ with
$\bigcap_n\overline{P_n}=\{x\}$, taking successive finite intersections
if necessary. Put $B_n(x)=V\cap P_n$. These sets contain $x$ and
almost all of every set converging to $x$.

Every open neighbourhood $U$ of $x$ contains some $B_n(x)$. Indeed,
the increasing open sets $U\cup(X\setminus\overline{P_n})$ cover $X$.
Finitely many cover $V$, so one of them covers $V$. For this $n$ we
have $B_n(x)\subseteq U$.

Given countably infinite sets $S_n$ converging to $x$, put
$$A=\bigcup_n(S_n\cap B_n(x)).$$
This countably infinite set contains almost all of each $S_n$. For an
open neighbourhood $U$ choose $m$ with $B_m(x)\subseteq U$. Only the
first $m$ terms can contribute points outside $U$, and each contributes
only finitely many. Thus $A$ converges to $x$. $\blacksquare$
