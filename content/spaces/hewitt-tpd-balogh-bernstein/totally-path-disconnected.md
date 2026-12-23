---
value: true
status: lean
lean: TopologyByExample.HewittTPDCondensation.totallyPathDisconnectedSpace
---
The inclusion $\iota$ is a [closed embedding](countably-metacompact.md). The space $B$ is [Hausdorff](../balogh-bernstein-space/t2.md), and so is $T$, as shown in the proof that [Hewitt's condensed Bernstein TPD corkscrew is regular](../hewitt-bernstein-tpd/regular.md). A finite subset of $X$ has finite preimages under $\iota$, and its preimage under each $c_i$ has at most two points more than the set itself. So finite subsets of $X$ are closed, and $X$ is T₁.

Each $c_i$ is a closed map. Indeed, let $F\subseteq T$ be closed. The set $\iota^{-1}(c_i(F))$ has at most two points. For $j\ne i$ the set $c_j^{-1}(c_i(F))$ has at most four points, and $c_i^{-1}(c_i(F))$ is the union of $F$ and a finite set. So $c_i(F)$ is closed.

Moreover, any subset $A \subseteq X \setminus \iota(B)$ containing at most one ordinary point per copy index $i \in I$ is closed in $X$ (its preimage in $B$ is empty, and its preimage in each $T$ has at most three points). Consequently, every compact subset $K \subseteq X$ meets the ordinary points of only finitely many copies $i \in I$; otherwise selecting one ordinary point per copy index produces a countably infinite closed discrete subset of $K$.

Let $\gamma : [0, 1] \to X$ be a continuous path. Its compact image meets the ordinary points of only a finite set $F \subseteq I$ of corkscrew copies. Let
$$E = \bigcup_{j \in F} \{c_j(a^-), c_j(a^+)\},$$
a finite closed subset of $X$.

If $\gamma([0, 1]) \subseteq E$, then $\gamma$ maps the connected interval $[0, 1]$ into a finite T₁ (hence discrete) subspace, so $\gamma$ is constant.

Otherwise choose $t_0 \in [0, 1]$ with $\gamma(t_0) \notin E$, and let $S = \{t \in [0, 1] : \gamma(t) = \gamma(t_0)\}$. Because $X$ is T₁, $S$ is closed. To see that $S$ is open, take $t \in S$; since $\gamma(t) \notin E$ and $E$ is closed, there exists $\varepsilon > 0$ such that every $s \in [0, 1]$ with $|s - t| < \varepsilon$ satisfies $\gamma(s) \notin E$. For any such $s$, consider the path $g(u) = \gamma((1 - u)t + us)$ ($u \in [0, 1]$), whose image lies in $\gamma([0, 1]) \setminus E$. Because $g$ avoids $E$, the finite family of closed sets $\{\iota(B)\} \cup \{c_j(T) : j \in F\}$ covers $g([0, 1])$ and is pairwise disjoint along $g([0, 1])$. Connectedness of $[0, 1]$ therefore forces $g([0, 1])$ to lie entirely in $\iota(B)$ or entirely in $c_i(T) \setminus E$ for a single $i \in F$.
* If $g([0, 1]) \subseteq \iota(B)$, then $g$ lifts continuously through the closed embedding $\iota$ to a path in the [totally path disconnected](../balogh-bernstein-space/totally-path-disconnected.md) space $B$, forcing $g$ constant and hence $\gamma(s) = \gamma(t) = \gamma(t_0)$.
* If $g([0, 1]) \subseteq c_i(T) \setminus E$, then $g$ lifts continuously through the closed map $c_i$ (which is injective on $T \setminus \{a^-, a^+\}$) to a path in $T$, which is totally path disconnected, as shown in the proof that [Hewitt's condensed Bernstein TPD corkscrew is totally path disconnected](../hewitt-bernstein-tpd/totally-path-disconnected.md), again forcing $\gamma(s) = \gamma(t) = \gamma(t_0)$.

Thus $S$ is clopen and nonempty in $[0, 1]$, so $S = [0, 1]$ and $\gamma$ is constant. Hence $X$ is totally path disconnected. $\blacksquare$
