---
name: Omega-bounded B-spaces are compact
kind: implication
hypotheses:
  - omega-bounded
  - b-space
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_omegaBounded_of_bSpace
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) [$B$-space](../properties/b-space.md) is [compact](../properties/compact.md).

## Proof

Write $x \le y$ for the specialisation preorder ($x \in \overline{\{y\}}$), and denote the upward closure $\{z \in X : y \le z\}$ of a point $y$ by $\uparrow y$. By the $B$-space property, every point lies in some open upward closure $\uparrow y$. Moreover, every upward closure $\uparrow y$ is compact: any open cover of $\uparrow y$ contains a member $U$ with $y \in U$, and because $\uparrow y$ is the intersection of all open sets containing $y$, we have $\uparrow y \subseteq U$.

Suppose for a contradiction that $X$ is not compact (in particular, $X$ is nonempty). For any finite prefix $p_0, \dots, p_n \in X$, the set $\{p_0, \dots, p_n\}$ is finite (hence countable), so its closure $\overline{\{p_0, \dots, p_n\}}$ is compact by ω-boundedness and is therefore covered by finitely many open upward closures $\uparrow y$ with $y \in F(p_0, \dots, p_n)$ for some finite set $F(p_0, \dots, p_n) \subseteq X$. Because each $\uparrow y$ is compact, the union $\bigcup_{y \in F(p_0, \dots, p_n)} \uparrow y$ is compact and cannot equal $X$. Thus we may recursively define a sequence $(x_k)_{k \in \mathbb{N}}$ in $X$ by picking $x_0 \in X$ arbitrarily and choosing
$$x_{n+1} \notin \bigcup_{y \in F(x_0, \dots, x_n)} \uparrow y$$
for each $n \in \mathbb{N}$.

By ω-boundedness, the closure of $S = \{x_k : k \in \mathbb{N}\}$ is compact, so it is covered by finitely many open upward closures $\uparrow g_1, \dots, \uparrow g_m$. Choose $N \in \mathbb{N}$ such that whenever $S \cap \uparrow g_j$ is nonempty, some $x_k$ with $k \le N$ belongs to $\uparrow g_j$ (taking $N = 0$ if none is nonempty).

Since $x_{N+1} \in \overline{S}$, we have $x_{N+1} \in \uparrow g_j$ for some $j$. Then $S \cap \uparrow g_j$ is nonempty, so there exists $k \le N$ with $x_k \in \uparrow g_j$, meaning $g_j \le x_k$. Hence $g_j \in \overline{\{x_k\}} \subseteq \overline{\{x_0, \dots, x_N\}}$, so $g_j \in \uparrow f$ for some $f \in F(x_0, \dots, x_N)$. By transitivity of the specialisation preorder, $f \le g_j \le x_{N+1}$, so $x_{N+1} \in \uparrow f$, contradicting the choice of $x_{N+1}$. $\blacksquare$
