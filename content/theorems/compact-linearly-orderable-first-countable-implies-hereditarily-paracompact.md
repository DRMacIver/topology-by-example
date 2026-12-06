---
name: First-countable compact linearly orderable spaces are hereditarily paracompact
kind: implication
hypotheses:
- compact
- linearly-orderable
- first-countable
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact
---
## Statement

Every [first-countable](../properties/first-countable.md) [compact](../properties/compact.md) [linearly orderable](../properties/linearly-orderable.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Fix a linear order on $X$ generating its topology, let $Y \subseteq X$ be any subspace, and let $\mathcal{U}$ be an open cover of $Y$. Define an equivalence relation $\sim$ on $Y$ by declaring $y \sim z$ whenever the closed interval $[\min(y, z), \max(y, z)] \cap Y$ can be covered by finitely many members of $\mathcal{U}$. Each equivalence class $C$ is order-convex and open in $Y$: if $y \in C$ lies in $U \in \mathcal{U}$, then $U$ contains a basic open interval of $X$ around $y$ whose intersection with $Y$ is contained in $C$. Thus the equivalence classes form a pairwise disjoint open partition of $Y$, and it suffices to construct a locally finite open refinement of $\mathcal{U}$ on a single equivalence class $C$.

Fix $c_0 \in C$ and consider the upper half $C^+ = \{y \in C : c_0 \le y\}$. If $C^+$ has a greatest element $m$, then $[c_0, m] \cap Y$ is covered by finitely many members of $\mathcal{U}$, which already form a finite (hence locally finite) refinement on $C^+$. Otherwise, because $X$ is compact and linearly ordered, $C^+$ has a least upper bound $s = \sup_X C^+ \in X \setminus C^+$. First countability of $X$ at $s$ yields a strictly increasing sequence $c_0 < c_1 < c_2 < \cdots$ in $C^+$ cofinal in $C^+$. For each $n \in \mathbb{N}$, choose a finite subfamily $\mathcal{F}_n \subseteq \mathcal{U}$ covering $[c_n, c_{n+1}] \cap Y$, and intersect each member of $\mathcal{F}_n$ with the open interval $(c_{n-1}, c_{n+2})$ (or $(-\infty, c_2)$ when $n = 0$). Each point of $C^+$ lies in some interval $(c_{n-1}, c_{n+1})$ meeting only finitely many sets from $\mathcal{F}_{n-1} \cup \mathcal{F}_n \cup \mathcal{F}_{n+1}$, so this yields a locally finite open refinement on $C^+$. Applying the symmetric construction to $C^- = \{y \in C : y \le c_0\}$ and combining the two locally finite refinements completes the proof. $\blacksquare$
