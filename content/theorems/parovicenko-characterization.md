---
name: Parovičenko's characterization under CH
kind: general
status: lean
lean: TopologyByExample.ClopenPatterns.parovicenko_iff
axioms: [ch]
references:
- source: parovicenko-1963
  locator: Theorem 1, p. 37; the continuum hypothesis is assumed on p. 36
- source: handbook-set-theoretic-topology
  locator: Chapter 11, §1.1–§1.2, especially Corollary 1.2.4, p. 512
concerns:
  spaces:
  - stone-cech-remainder
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). The *weight* of a space is the least cardinality of a base, and a compact Hausdorff space is an *F-space* if any two disjoint open $F_\sigma$ sets have disjoint closures. A compact Hausdorff [zero-dimensional](../properties/zero-dimensional.md) space $X$ without isolated points is homeomorphic to the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb{N}^*$ if and only if:

- $X$ has weight $\mathfrak{c}$;
- $X$ is an F-space;
- every nonempty $G_\delta$ subset of $X$ has nonempty interior.

## Proof

Because a compact Hausdorff space with no isolated points has no finite nonempty open subsets, every nonempty open subset of such a space is infinite; hence requiring every nonempty $G_\delta$ subset to have nonempty interior is equivalent to requiring it to have infinite interior. We show first that any two spaces $X$ and $Y$ satisfying the hypotheses and the three listed conditions are homeomorphic under the continuum hypothesis, and then verify that $\mathbb{N}^*$ satisfies the hypotheses and all three conditions.

*Countable extension step.* Let $X$ and $Y$ be nonempty compact Hausdorff zero-dimensional F-spaces without isolated points in which every nonempty $G_\delta$ subset has nonempty (hence infinite) interior. Suppose $(A_i)_{i \in C}$ and $(B_i)_{i \in C}$ are countable families of clopen subsets of $X$ and $Y$ respectively that realise the same finite Boolean patterns: for every finite $F \subseteq C$ and every sign function $\varepsilon : F \to \{0, 1\}$, the finite intersection
$$A_\varepsilon = \bigcap_{i \in F} A_i^{\varepsilon(i)} \qquad \text{is nonempty if and only if} \qquad B_\varepsilon = \bigcap_{i \in F} B_i^{\varepsilon(i)} \text{ is nonempty},$$
where $S^1 = S$ and $S^0$ denotes the complement of $S$. By compactness of $Y$, every complete membership pattern $\tau : C \to \{0, 1\}$ realised in $X$ (that is, with $\bigcap_{i \in C} A_i^{\tau(i)} \ne \emptyset$) is also realised in $Y$, since all finite sub-intersections of $\{B_i^{\tau(i)} : i \in C\}$ are nonempty.

For each realised complete pattern $\tau : C \to \{0, 1\}$, the fibre $Y_\tau = \bigcap_{i \in C} B_i^{\tau(i)}$ is a nonempty $G_\delta$ subset of $Y$, so it has infinite interior. Picking two distinct points in $\operatorname{int}(Y_\tau)$ and separating them inside $\operatorname{int}(Y_\tau)$ by clopen sets in the zero-dimensional Hausdorff space $Y$ yields two disjoint nonempty clopen subsets $D_\tau, E_\tau \subseteq Y_\tau$. Fibres for distinct complete patterns are disjoint, so $D_\tau \cap E_\sigma = \emptyset$ for all realised patterns $\tau, \sigma$.

Now let $U \subseteq X$ be any clopen subset. For each finite pattern $\varepsilon$ with $A_\varepsilon \cap U \ne \emptyset$, pick a point $x \in A_\varepsilon \cap U$, let $\tau(\varepsilon)$ be its complete membership pattern, and take the clopen set $D_{\tau(\varepsilon)}$; similarly, for each finite pattern $\varepsilon$ with $A_\varepsilon \setminus U \ne \emptyset$, pick $x' \in A_\varepsilon \setminus U$ with complete pattern $\sigma(\varepsilon)$ and take $E_{\sigma(\varepsilon)}$. Define two subsets of $Y$:
$$L = \bigcup_{\substack{\varepsilon \\ A_\varepsilon \subseteq U}} B_\varepsilon \;\cup\; \bigcup_{\substack{\varepsilon \\ A_\varepsilon \cap U \ne \emptyset}} D_{\tau(\varepsilon)}, \qquad R = \bigcup_{\substack{\varepsilon \\ A_\varepsilon \subseteq X \setminus U}} B_\varepsilon \;\cup\; \bigcup_{\substack{\varepsilon \\ A_\varepsilon \setminus U \ne \emptyset}} E_{\sigma(\varepsilon)}.$$

Because there are only countably many finite patterns $\varepsilon$, both $L$ and $R$ are countable unions of clopen sets, hence open $F_\sigma$ sets. Moreover, $L$ and $R$ are disjoint: if $A_\varepsilon \subseteq U$ and $A_{\varepsilon'} \subseteq X \setminus U$, then $A_\varepsilon \cap A_{\varepsilon'} = \emptyset$, so $B_\varepsilon \cap B_{\varepsilon'} = \emptyset$; if $A_\varepsilon \subseteq U$ and $E_{\sigma(\varepsilon')} \subseteq Y_{\sigma(\varepsilon')}$, then the chosen point $x' \in X \setminus U$ cannot lie in $A_\varepsilon$, so $B_\varepsilon \cap Y_{\sigma(\varepsilon')} = \emptyset$ (and symmetrically for $B_{\varepsilon'}$ with $A_{\varepsilon'} \subseteq X \setminus U$ and $D_{\tau(\varepsilon)}$); and $D_\tau \cap E_\sigma = \emptyset$ for all $\tau, \sigma$.

Because $Y$ is an F-space, $\overline{L}$ and $\overline{R}$ are disjoint closed subsets of the compact zero-dimensional Hausdorff space $Y$. Covering $\overline{L}$ by finitely many clopen sets disjoint from $\overline{R}$ and taking their union yields a clopen set $V \subseteq Y$ with $L \subseteq V$ and $V \cap R = \emptyset$. For every finite pattern $\varepsilon$: if $A_\varepsilon \cap U \ne \emptyset$, then $\emptyset \ne D_{\tau(\varepsilon)} \subseteq B_\varepsilon \cap V$, while if $A_\varepsilon \cap U = \emptyset$, then $A_\varepsilon \subseteq X \setminus U$, so $B_\varepsilon \subseteq R \subseteq Y \setminus V$ and hence $B_\varepsilon \cap V = \emptyset$. Symmetrically, $B_\varepsilon \setminus V \ne \emptyset$ if and only if $A_\varepsilon \setminus U \ne \emptyset$. Thus adjoining the pair $(U, V)$ preserves all finite Boolean patterns.

*Back-and-forth construction under the continuum hypothesis.* A compact space of weight at most $\mathfrak{c}$ has at most $\mathfrak{c}$ clopen subsets, because every clopen set is a finite union of members of a fixed base of size at most $\mathfrak{c}$. Assuming the continuum hypothesis ($\mathfrak{c} = \aleph_1$), enumerate the clopen subsets of $X$ and of $Y$ as $(U_\alpha)_{\alpha < \omega_1}$ and $(V_\alpha)_{\alpha < \omega_1}$ respectively. Construct by transfinite recursion for $\alpha < \omega_1$ an increasing chain of countable matched families of clopen sets in $X$ and $Y$ realising the same finite Boolean patterns: at step $\alpha$, apply the extension step first to include $U_\alpha$ (getting a matching clopen in $Y$) and then in reverse to include $V_\alpha$ (getting a matching clopen in $X$); at limit ordinals, take the union of earlier stages, which remains countable and preserves all finite patterns because each finite pattern involves only finitely many indices.

The union over all $\alpha < \omega_1$ yields a bijection $\Phi$ between the clopen algebras of $X$ and $Y$ preserving all finite intersections and complements. For each $x \in X$, the family $\{\Phi(U) : U \text{ clopen in } X,\ x \in U\}$ has the finite intersection property, so by compactness of $Y$ its intersection is nonempty; because $Y$ is Hausdorff and zero-dimensional, clopen sets separate points, so this intersection is a unique point $\{h(x)\}$. The inverse bijection $\Phi^{-1}$ defines a map $h^{-1} : Y \to X$ inverse to $h$. Since $h^{-1}(\Phi(U)) = U$ for every clopen $U \subseteq X$, both $h$ and $h^{-1}$ are continuous, so $h : X \to Y$ is a homeomorphism.

*Verification for $\mathbb{N}^*$.* The space $\mathbb{N}^*$ is compact, Hausdorff and zero-dimensional; its [clopen subsets](../spaces/stone-cech-remainder/results/clopen-subsets.md) are the sets $A^*$ ($A \subseteq \mathbb{N}$), with $A^* \subseteq B^*$ if and only if $A \setminus B$ is [finite](../spaces/stone-cech-remainder/results/clopen-inclusion.md).

- *No isolated points:* every nonempty basic clopen $A^*$ has $A \subseteq \mathbb{N}$ infinite; partitioning $A$ into two disjoint infinite subsets splits $A^*$ into two disjoint nonempty clopen sets, so no singleton is open.

- *Weight $\mathfrak{c}$:* the family $\{A^* : A \subseteq \mathbb{N}\}$ is a base of size $2^{\aleph_0} = \mathfrak{c}$. Conversely, identifying $\mathbb{N}$ with the finite binary sequences $\{0, 1\}^{<\omega}$, the branches $\{f|_n : n \in \mathbb{N}\}$ ($f \in \{0, 1\}^{\mathbb{N}}$) form $\mathfrak{c}$ infinite subsets of $\mathbb{N}$ with pairwise finite intersections, yielding $\mathfrak{c}$ pairwise disjoint nonempty open subsets of $\mathbb{N}^*$, so every base has cardinality at least $\mathfrak{c}$.

- *F-space:* every open $F_\sigma$ subset of the compact zero-dimensional space $\mathbb{N}^*$ is a countable union of clopen sets $A_n^*$, because each closed subset contained in an open set is covered by finitely many clopen sets inside it. If $U = \bigcup_{n \in \mathbb{N}} A_n^*$ and $V = \bigcup_{n \in \mathbb{N}} B_n^*$ are disjoint, then $A_m \cap B_n$ is finite for all $m, n$. Putting $C = \bigcup_{n \in \mathbb{N}} \bigl(A_n \setminus \bigcup_{k \le n} B_k\bigr)$ gives that each $A_m \setminus C \subseteq \bigcup_{k \le m} (A_m \cap B_k)$ and each $B_m \cap C \subseteq \bigcup_{n < m} (A_n \cap B_m)$ is finite. Hence $U \subseteq C^*$ and $V \subseteq \mathbb{N}^* \setminus C^*$; since $C^*$ is clopen, $\overline{U}$ and $\overline{V}$ are disjoint.

- *Nonempty $G_\delta$ subsets have nonempty interior:* let $u \in \bigcap_{n \in \mathbb{N}} O_n$ with each $O_n$ open in $\mathbb{N}^*$. Choose clopen neighbourhoods $A_n^*$ of $u$ with $A_n^* \subseteq O_n$ and $A_{n+1} \subseteq A_n$. Since $u$ is a free ultrafilter, every $A_n$ is infinite; choosing pairwise distinct $a_n \in A_n$ recursively gives an infinite set $A = \{a_n : n \in \mathbb{N}\}$ with $A \setminus A_n$ finite for every $n$. Then $\emptyset \ne A^* \subseteq \bigcap_{n \in \mathbb{N}} A_n^* \subseteq \bigcap_{n \in \mathbb{N}} O_n$, so $\bigcap_{n \in \mathbb{N}} O_n$ has nonempty interior.

Because all three conditions are topological invariants, any space homeomorphic to $\mathbb{N}^*$ satisfies them. Conversely, any compact Hausdorff zero-dimensional space $X$ without isolated points satisfying them is nonempty (since the empty space has the empty family as a base, and therefore has weight $0 < \mathfrak{c}$) and is therefore homeomorphic to $\mathbb{N}^*$ by the back-and-forth construction. $\blacksquare$
