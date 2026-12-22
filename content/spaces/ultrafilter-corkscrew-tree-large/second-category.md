---
value: false
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.uct_not_secondCategory
---
Let $D_k$ be the set of all points of depth at most $k$. The preimage of $D_k$ under $\iota$ is $B$. The preimage under $c_w$ is $H_{\mathcal U}$ if $d(w)<k$, it is $\{a^-\}\cup R_0$ if $d(w)=k$, and it is $R_0$ if $d(w)>k$. All these sets are closed, so $D_k$ is closed.

Let $U$ be a nonempty open set and $w\in U$. The set $c_w^{-1}(U)$ is a neighbourhood of $a^-$, so it contains some $q\in H_{\mathcal U}^\circ$. Then $(w,q)\in U$ has depth $d(w)+1$. Repeating this we find points of $U$ of arbitrarily large depth, so $U\not\subseteq D_k$. Hence $X=\bigcup_kD_k$ is a countable union of closed sets with empty interior. $\blacksquare$
