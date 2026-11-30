---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.pseudocompactSpace
---
Let $f : X \to \mathbb{R}$ be continuous, and write $g(n) = |f(n)|$ for $n \in \mathbb{N}$.

*$g$ is bounded.* Suppose not. For $M \in \mathbb{R}$ let $E_M = \{n : g(n) > M\}$; each $E_M$ is
nonempty, and $E_M \supseteq E_{M'}$ for $M \le M'$. The sets $E_M$ together with the subsets of
$\mathbb{N}$ with finite complement have nonempty finite intersections: a finite set
$C \subseteq \mathbb{N}$ has $g \le M_0$ on $C$ for some $M_0$, so
$E_M \setminus C \supseteq E_{\max(M, M_0)} \ne \emptyset$. By Zorn's lemma they lie in an
ultrafilter $G$, which is free. By continuity of $f$ at $G$ the set
$\{x : |f(x) - f(G)| < 1\}$ is an open neighbourhood of $G$, so its trace
$A = \{n : |f(n) - f(G)| < 1\}$ lies in $G$. So does $E_{|f(G)| + 1}$, and so their intersection
is nonempty. For $n$ in it, $|f(n)| > |f(G)| + 1$ and $|f(n)| < |f(G)| + 1$, a contradiction.

*$f$ is bounded.* Let $|f(n)| \le M$ for all $n \in \mathbb{N}$. If $|f(F)| > M$ for some
$F \in M$, the open set $\{x : |f(x)| > M\}$ contains $F$, so its trace on $\mathbb{N}$ lies in
$F$ and is nonempty, which is impossible. So $|f| \le M$ on $X$. $\blacksquare$
