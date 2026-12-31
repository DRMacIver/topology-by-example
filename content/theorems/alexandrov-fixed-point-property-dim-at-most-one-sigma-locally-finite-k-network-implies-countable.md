---
name: Alexandrov spaces of covering dimension at most 1 with the fixed-point property and a σ-locally finite k-network are countable
kind: implication
hypotheses:
  - alexandrov
  - fixed-point-property
  - dim-at-most-one
  - sigma-locally-finite-k-network
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_alexandrov_fpp_dimAtMostOne_sigmaLocallyFiniteKNetwork
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space of [covering dimension at most $1$](../properties/dim-at-most-one.md) with the [fixed-point property](../properties/fixed-point-property.md) and a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) is [countable](../properties/countable.md).

## Proof

Applying the fixed-point property to the identity map shows that $X$ is nonempty; fix $x_0 \in X$. Moreover, $X$ is T₀: if two distinct points $x \ne y$ were topologically indistinguishable, sending $x$ to $y$ and every other point to $x$ would define a continuous self-map with no fixed point. Thus the specialisation preorder $a \le b$ (defined by $a \in \overline{\{b\}}$, equivalently that every open set containing $a$ contains $b$) is a partial order. Because $X$ is Alexandrov, the open sets are precisely the upward-closed sets, and every order-preserving self-map of $(X, \le)$ is continuous. For each $y \in X$, write $\uparrow y = \{z \in X : y \le z\}$ for the smallest open neighbourhood of $y$.

First, every $x \in X$ lies above a minimal element of $(X, \le)$. Call a subset $W \subseteq X$ well-descending below $x$ if $x \in W$, every $w \in W$ satisfies $w \le x$, and every nonempty subset of $W$ has a greatest element under $\le$. Every such $W$ has a lower bound in $X$: otherwise, for each $z \in X$, the set $\{w \in W : z \not\le w\}$ is nonempty and thus has a greatest element $f(z) \in W$; the map $f : X \to X$ is order-preserving (hence continuous) and satisfies $f(z) \ne z$ for all $z$, contradicting the fixed-point property. Order the family of well-descending subsets below $x$ by setting $A \preceq B$ when $A \subseteq B$ and every $b \in B \setminus A$ lies strictly below every $a \in A$. Chains have upper bounds given by unions (and $\{x\}$ bounds the empty chain), so Zorn's lemma yields a maximal element $M$. A lower bound $m$ of $M$ lies below $x$ and must be minimal (if $y < m$, then $M \cup \{y\}$ would strictly extend $M$).

Second, no $x \in X$ lies above three distinct minimal elements $m_0, m_1, m_2$. For any minimal $m$, the complement $X \setminus \{m\}$ is upward-closed and hence open. Thus $\{X \setminus \{m_1, m_2\},\, X \setminus \{m_0, m_2\},\, X \setminus \{m_0, m_1\}\}$ is a three-element open cover of $X$. Since $X$ has covering dimension at most $1$, it admits an open shrinking $V_0, V_1, V_2$ of order at most $2$ (meaning $V_0 \cap V_1 \cap V_2 = \emptyset$). Each $m_i$ belongs to only one member of the original cover, so $m_i \in V_i$; since $m_i \le x$ and $V_i$ is upward-closed, $x \in V_0 \cap V_1 \cap V_2$, a contradiction.

Third, every principal open set $\uparrow y$ is countable. Write the σ-locally finite $k$-network as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ with each $\mathcal{B}_n$ locally finite. For each $x \in X$, the singleton $\{x\}$ is compact and lies in the open set $\uparrow x$, so by the $k$-network property there exist $n(x) \in \mathbb{N}$ and a finite union of members of the $k$-network containing $x$ inside $\uparrow x$; in particular some $S_x \in \mathcal{B}_{n(x)}$ satisfies $x \in S_x \subseteq \uparrow x$. By T₀, the map $x \mapsto S_x$ is injective (if $S_x = S_z$, then $x \le z$ and $z \le x$, so $x = z$). For each $n$, local finiteness of $\mathcal{B}_n$ at $y$ gives a neighbourhood $W$ of $y$ meeting only finitely many members of $\mathcal{B}_n$; since $\uparrow y \subseteq W$, every $S_x$ with $x \in \uparrow y$ and $n(x) = n$ meets $W$. Hence $\{x \in \uparrow y : n(x) = n\}$ is finite for each $n$, so $\uparrow y$ is countable.

Finally, let $\mathcal{M}$ be the set of minimal elements of $X$. Pick a minimal element $m_0 \le x_0$ and define inductively $L_0 = \{m_0\}$ and
$$L_{k+1} = \{m \in \mathcal{M} : \exists m' \in L_k,\; \exists x \in X,\; m' \le x \text{ and } m \le x\}.$$
By the second and third steps, for each $m' \in L_k$, the set $\uparrow m'$ is countable and each $x \in \uparrow m'$ lies above at most two minimal elements, so each $L_k$ is countable, and thus $C = \bigcup_{k \in \mathbb{N}} L_k$ is countable. Set $A = \bigcup_{m \in C} \uparrow m$ and $B = \bigcup_{m \in \mathcal{M} \setminus C} \uparrow m$. Both $A$ and $B$ are open, $A \cup B = X$ (since every point lies above a minimal element), and $A \cap B = \emptyset$ (by closure of $C$ under passing to $L_{k+1}$). Because $x_0 \in A$, if some $y \in B$ existed, mapping $A$ to $y$ and $B$ to $x_0$ would define a continuous self-map with no fixed point. Hence $B = \emptyset$, and $X = A = \bigcup_{m \in C} \uparrow m$ is a countable union of countable sets, so $X$ is countable. $\blacksquare$
