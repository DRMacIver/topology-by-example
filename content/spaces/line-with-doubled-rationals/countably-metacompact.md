---
value: false
status: lean
lean: TopologyByExample.LineWithDoubledRationals.not_countablyMetacompactSpace
---
Enumerate the rationals without repetition as $q_0,q_1,\dots$ and put $F_n=\{q_k':k\ge n\}$. The set of doubled points is closed and discrete, so each $F_n$ is closed; the sets decrease and have empty intersection. Suppose $X$ were countably metacompact. By the [decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md) there would be open sets $G_n\supseteq F_n$ with empty intersection. Let $U_n=\{x\in\mathbb{R}:x\in G_n\}$; it is open in $\mathbb{R}$. For $k\ge n$ the set $G_n$ contains a punctured interval about $q_k$, so $q_k$ is in the closure of $U_n$. Only finitely many rationals are missing from $\{q_k:k\ge n\}$, so this set is dense and $U_n$ is dense. By the Baire category theorem some real $x$ lies in every $U_n$, hence in $\bigcap_n G_n=\varnothing$, a contradiction. $\blacksquare$
