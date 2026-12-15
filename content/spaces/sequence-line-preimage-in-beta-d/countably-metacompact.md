---
value: false
status: lean
lean: TopologyByExample.SequenceLinePreimageInBetaD.not_countablyMetacompactSpace
---
Write $\varphi \colon E \to X$ for the closed continuous surjection onto the diagonal sequence line, and let $F_n \subseteq X$ be the decreasing closed sets, with empty intersection, that witness the failure of countable metacompactness of $X$. Suppose $E$ were countably metacompact. The sets $\varphi^{-1}(F_n)$ are decreasing, closed, and have empty intersection, so there are open sets $G_n \supseteq \varphi^{-1}(F_n)$ with empty intersection. Put $H_n = X \setminus \varphi(E \setminus G_n)$, which is open since $\varphi$ is closed. Then $H_n \supseteq F_n$, and $\bigcap_n H_n = \emptyset$: a point $x$ in every $H_n$ is $\varphi(e)$ for some $e$, and $e$ would lie in every $G_n$. This contradicts the choice of the $F_n$. $\blacksquare$
