---
value: false
status: lean
lean: TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
---
Because the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/t2.md) $T$ is Hausdorff, choose disjoint open neighbourhoods $A^-$ of $a^-$ and $A^+$ of $a^+$ in $T$. For any subset $V \subseteq B$, let $W(V) \subseteq X$ be the smallest set containing $\iota(V)$ and closed under the rule: for every $i \in \Lambda$ and $e \in \{a^-, a^+\}$, if $c_i(e) \in W(V)$ and $t \in A^e \setminus \{a^-, a^+\}$, then $c_i(t) \in W(V)$. Then $\iota^{-1}(W(V)) = V$, and for each $i \in \Lambda$,
$$
c_i^{-1}(W(V)) = \bigcup_{\substack{e \in \{a^-, a^+\} \\ c_i(e) \in W(V)}} A^e,
$$
so $W(V)$ is open in $X$ whenever $V$ is open in $B$.

*Existence of a continuous retraction.* For any open set $O \subseteq B$, we have $W(O) = \bigcup_{b \in O} W(\{b\})$, and the sets $W(\{b\})$ ($b \in B$) are pairwise disjoint: by induction on the derivation of $x \in W(\{b_1\})$, if $x = \iota(b)$ then $b_1 = b$ and any derivation of $x \in W(\{b_2\})$ gives $b_2 = b$; if $x = c_i(t)$ with $t \in A^e \setminus \{a^-, a^+\}$ and $c_i(e) \in W(\{b_1\})$, then disjointness of $A^-$ and $A^+$ uniquely determines $e$, so any derivation of $x \in W(\{b_2\})$ passes through $c_i(e) \in W(\{b_2\})$ and the induction hypothesis gives $b_1 = b_2$. Define $\pi : W(O) \to O$ by sending each $x \in W(\{b\})$ to $b$. Then $\pi(\iota(b)) = b$ for all $b \in O$, and for every open set $V \subseteq O$ we have $\pi^{-1}(V) = W(V)$, which is open in $W(O)$, so $\pi$ is continuous.

*Failure of local path connectedness.* Suppose for a contradiction that $X$ is locally path connected. Let $b \in B$ and let $N$ be a neighbourhood of $b$ in $B$; choose an open set $O \subseteq B$ with $b \in O \subseteq N$. Then $W(O)$ is an open neighbourhood of $\iota(b)$ in $X$, so there is a path-connected neighbourhood $C$ of $\iota(b)$ in $X$ with $C \subseteq W(O)$. Its image $D = \pi(C) \subseteq O \subseteq N$ is path connected because $\pi$ is continuous, and $\iota^{-1}(C) \subseteq D$ is a neighbourhood of $b$ in $B$ because $\pi(\iota(b')) = b'$ for all $b' \in O$ and $\iota$ is continuous. Thus $B$ is locally path connected.

Since [local path connectedness of a uniform-height cone passes back to the starting space](../../theorems/uniform-cone-locally-path-connected-reflection.md), $A$ is locally path connected. Being also [connected](../bernstein-connected-set/connected.md), $A$ is path connected (by [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)). Because $A$ is [totally path-disconnected](../bernstein-connected-set/totally-path-disconnected.md), it follows that $A$ has at most one point (by [path connected totally path-disconnected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), contradicting that $A$ has [cardinality $\mathfrak{c}$](../bernstein-connected-set/cardinality-c.md). $\blacksquare$
