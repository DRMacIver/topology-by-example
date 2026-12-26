---
name: Compact Hausdorff first countable locally orderable weakly locally simply connected spaces are second countable
kind: implication
hypotheses:
  - compact
  - t2
  - first-countable
  - locally-orderable
  - weakly-locally-simply-connected
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_compact_t2_firstCountable_locallyOrderable_wlsc
---
## Statement

Every [compact](../properties/compact.md), [Hausdorff](../properties/t2.md), [first countable](../properties/first-countable.md), [locally orderable](../properties/locally-orderable.md), [weakly locally simply connected](../properties/weakly-locally-simply-connected.md) space is [second countable](../properties/second-countable.md).

## Proof

Let $X$ be such a space. Since [weakly locally simply connected spaces have open path components](weakly-locally-simply-connected-implies-open-path-components.md), every path component $C$ of $X$ is open, and hence also closed (as the complement of the union of all other path components). Thus each path component $C$ is compact, Hausdorff, first countable, and path connected.

We first show that every compact subspace $Y$ of $X$ is locally orderable. For each $y \in Y$, choose a linearly orderable neighbourhood $W$ of $y$ in $X$. Because $Y$ is compact Hausdorff (hence regular), there is a closed neighbourhood $K$ of $y$ in $Y$ with $K \subseteq W$. Then $K$ is compact and injects continuously into the linearly ordered space $W$, so the identity map from $K$ to $K$ equipped with the order topology of the induced linear order is a continuous bijection from a compact space to a [Hausdorff space](linearly-orderable-implies-t2.md), hence a homeomorphism. Hence $Y$ is locally orderable.

In particular, every path component $C$ of $X$ is compact, Hausdorff, first countable, path connected, and locally orderable. We show that every point $x_0 \in C$ has an open second countable neighbourhood $W$ in $C$.

Fix $x_0 \in C$. Because $C$ is compact Hausdorff, it is regular; as a connected regular locally orderable space, $C$ is [locally connected](locally-orderable-regular-connected-implies-locally-connected.md). Choose a linearly orderable neighbourhood $U$ of $x_0$ in $C$, a closed neighbourhood $F$ of $x_0$ in $C$ with $F \subseteq U$, and a connected open neighbourhood $W$ of $x_0$ in $C$ with $W \subseteq F$. Put $K = \overline{W} \subseteq F \subseteq U$. Then $K$ is compact, connected, first countable, and injects continuously into $U$, so $K$ carries the order topology of a linear order $<$.

Because $K$ is compact, connected, and nonempty, $(K, <)$ is densely ordered and has a least element $m$ and a greatest element $M$. Every $z \in (m, M)$ lies in $W$: density of $W$ in $K$ yields $w_1 \in W$ with $w_1 < z$ and $w_2 \in W$ with $z < w_2$, and connectedness of $W$ forces $z \in [w_1, w_2] \subseteq W$. Consequently $(m, M)$ is open in $C$, because $(m, M) = V \cap W$ for any open set $V \subseteq C$ with $V \cap K = (m, M)$.

Define
$$A = \{z \in (m, M) : \text{some continuous } f : I \to K \text{ satisfies } [m, z] \subseteq f(I)\},$$
$$B = \{z \in (m, M) : \text{some continuous } f : I \to K \text{ satisfies } [z, M] \subseteq f(I)\}.$$

*Claim: $(m, M) = A \cup B$.* Fix $z \in (m, M)$. Since $C$ is path connected, there is a path $p : I \to C$ with $p(0) = z$ and $p(1) = m$. The closed set $S = \{t \in I : p(t) \notin (m, M)\}$ contains $1$ and misses $0$, so it has a least element $t_0 > 0$. For all $t < t_0$ we have $p(t) \in (m, M) \subseteq K$; by continuity and closedness of $K$, $p(t_0) \in K \setminus (m, M) = \{m, M\}$. Rescaling $p$ to $[0, t_0]$ produces a continuous map $f : I \to K$ with $f(0) = z$ and $f(1) \in \{m, M\}$. Since $f(I)$ is connected in the ordered space $K$, it contains $[m, z]$ if $f(1) = m$ and $[z, M]$ if $f(1) = M$.

Set $L = \{m\} \cup A$. By compactness of $\overline{L}$ in $K$, $\overline{L}$ has a greatest element $c$. If $z \in (m, c)$, then the open ray $(z, \infty)$ meets $L$ at some $a > z$; necessarily $a \in A$, so $z \in A$. If $z \in (c, M)$, then $z \notin A$ by maximality of $c$, so $z \in B$ by the claim.

Every $z \in A$ has $[m, z]$ separable (being contained in the continuous image of the separable space $I$), and every $z \in B$ has $[z, M]$ separable. If $m < c$, then $c \in \overline{(m, c)}$ because $(K, <)$ is densely ordered; by first countability of $K$, a sequence $(u_n)_{n \in \mathbb{N}}$ in $(m, c)$ converges to $c$, so $[m, c) \subseteq \bigcup_{n=0}^\infty [m, u_n]$ is separable (and if $m = c$ then $[m, c) = \emptyset$ is separable). By the same argument applied to the reversed order on $K$, $(c, M]$ is separable. Hence $K = [m, c) \cup \{c\} \cup (c, M]$ is separable.

A [connected separable linearly orderable space is second countable](linearly-orderable-connected-separable-implies-second-countable.md), so $K$ is second countable, and its subspace $W$ is an open second countable neighbourhood of $x_0$ in $C$. Because $C$ is open in $X$, $W$ is also open in $X$.

Thus every point of $X$ has an open second countable neighbourhood. By compactness, $X$ is covered by finitely many such open sets, and the union of their countable bases is a countable base for $X$. $\blacksquare$
