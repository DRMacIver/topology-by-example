---
property: locally-compact
value: true
status: lean
lean: TopologyByExample.FamilyMainClosures.rightOrder_locallyCompactSpace
---
Let $x \in X$ and let $U$ be a neighbourhood of $x$. Either $U = X$ or there exists $a < x$ with
$(a, \to) \subseteq U$. In the first case, if $x$ is the least element of $X$ then $[x, \to) = X$
is a compact neighbourhood of $x$ inside $U$, and otherwise any $a < x$ gives the compact
neighbourhood $[a, \to) \subseteq U$. In the second case, if there exists $b$ with $a < b < x$ then
$[b, \to)$ is a compact neighbourhood of $x$ inside $(a, \to) \subseteq U$; otherwise
$(a, \to) = [x, \to)$ is itself a compact open neighbourhood of $x$ inside $U$. $\blacksquare$
