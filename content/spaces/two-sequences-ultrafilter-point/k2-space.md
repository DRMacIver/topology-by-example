---
value: false
status: lean
lean: TopologyByExample.UltrafilterCollapse.not_compactlyGeneratedSpace
---
*Compact sets omitting $q$.* Let $K\subseteq X$ be compact with $q\notin K$. We show that $K\cap A$ is finite. Otherwise
there is $G\in\mathcal U$ such that $a_n\in K$ for infinitely many $n\notin G$. The open set
$\{p\}\cup B\cup\{a_n:n\in G\}$ and the singletons of the isolated points cover $K$, but no finite subfamily does.

*A test set.* The set $C=A\cup\{q\}$ is not closed, since every open set containing $p$ meets $A$. Let $f:K\to X$ be a
continuous map from a compact Hausdorff space. We show that $f^{-1}(C)$ is closed. Let $f(t)\notin C$. If $f(t)=b_n$,
then $f^{-1}(\{b_n\})$ is a neighbourhood of $t$ that misses $f^{-1}(C)$. Let $f(t)=p$. As $K$ is regular, $t$ has a
closed neighbourhood $N$ with $f(N)\subseteq X\setminus\{q\}$. The set $f(N)$ is compact, so $f(N)\cap A$ is finite,
and hence closed as [$X$ is T₁](t1.md). So $N\setminus f^{-1}(f(N)\cap A)$ is a neighbourhood of $t$ that misses
$f^{-1}(C)$.

Thus $C$ passes every test but is not closed. $\blacksquare$
