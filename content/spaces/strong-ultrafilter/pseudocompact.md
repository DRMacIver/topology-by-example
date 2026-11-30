---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.pseudocompactSpace
---
Let $f : X \to \mathbb{R}$ be continuous, and write $g(n) = |f(n)|$ for $n \in \mathbb{N}$.

*$g$ is bounded.* Suppose not. For $K \in \mathbb{R}$ let $E_K = \{n : g(n) > K\}$; each $E_K$ is
nonempty, and $E_K \supseteq E_{K'}$ for $K \le K'$. The sets $E_K$ together with the subsets of
$\mathbb{N}$ with finite complement have nonempty finite intersections: a finite set
$C \subseteq \mathbb{N}$ has $g \le K_0$ on $C$ for some $K_0$, so
$E_K \setminus C \supseteq E_{\max(K, K_0)} \ne \emptyset$. By Zorn's lemma they lie in an
ultrafilter $G$, which is free. By continuity of $f$ at $G$ the set
$\{x : |f(x) - f(G)| < 1\}$ is an open neighbourhood of $G$, so its trace
$A = \{n : |f(n) - f(G)| < 1\}$ lies in $G$. So does $E_{|f(G)| + 1}$, and so their intersection
is nonempty. For $n$ in it, $|f(n)| > |f(G)| + 1$ and $|f(n)| < |f(G)| + 1$, a contradiction.

*$f$ is bounded.* Let $|f(n)| \le K$ for all $n \in \mathbb{N}$. If $|f(F)| > K$ for some
$F \in M$, the open set $\{x : |f(x)| > K\}$ contains $F$, so its trace on $\mathbb{N}$ lies in
$F$; but this trace is empty, which is impossible. So $|f| \le K$ on $X$. $\blacksquare$
