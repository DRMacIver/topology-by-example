---
value: true
status: lean
lean: TopologyByExample.PuncturedSigmaCube.pseudocompactSpace
---
We first show that every sequence $(U_n)_{n \in \mathbb{N}}$ of nonempty open subsets of $X$ meets a common compact subset $K \subseteq X$. For each $n$, pick $x_n \in U_n$ and a finite set $F_n \subseteq \Lambda$ such that every point of $X$ agreeing with $x_n$ on $F_n$ lies in $U_n$. The union $C = \bigcup_{n \in \mathbb{N}} (\operatorname{supp}(x_n) \cup F_n)$ is countable, so we may pick $j \in \Lambda \setminus C$. The face
$$
K = \{y \in X : y(j) = 1 \text{ and } \forall i \notin C \cup \{j\},\, y(i) = 0\}
$$
coincides with a closed subset of the compact cube $Q$ whose elements are all countably supported and nonzero (since $y(j) = 1$), so $K$ is compact in $X$. Modifying $x_n$ by setting coordinate $j$ to $1$ yields a point of $K \cap U_n$ for every $n$.

Now let $f : X \to \mathbb{R}$ be continuous. If $|f|$ were unbounded, the nonempty open sets $U_n = \{x \in X : |f(x)| > n\}$ ($n \in \mathbb{N}$) would all meet a single compact set $K \subseteq X$, contradicting that $|f|$ is bounded on $K$. Hence $f$ is bounded. $\blacksquare$
