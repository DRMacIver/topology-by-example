---
name: Multiplying a point in a space with a continuous injection into the line obstructs injective path connectedness
kind: general
concerns: {properties: [injectively-path-connected, t1]}
status: lean
lean: TopologyByExample.WithOrigins.not_injectivelyPathConnectedSpace
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space, let $p \in X$, and let $f : X \to \mathbb{R}$ be continuous and injective. Form the quotient $Q$ of a disjoint sum of at least two copies of $X$ by identifying the copies of each point $x \ne p$. Then $Q$ is not [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $I_0$ be the index set of copies of $X$, with distinct $i, j \in I_0$, and write $p_k \in Q$ for the image of $p$ from the $k$-th copy and $\pi : Q \to X$ for the natural continuous projection collapsing all copies of $p$ back to $p$. Suppose for a contradiction that there is an injective path $q : I \to Q$ from $p_i$ to $p_j$.

Consider the continuous real-valued map $g = f \circ \pi \circ q : I \to \mathbb{R}$, which satisfies $g(0) = g(1) = f(p)$. If $g(t) \ne f(p)$ for some $t \in (0, 1)$, let $m = (f(p) + g(t)) / 2$. By the intermediate value theorem applied on $[0, t]$ and on $[t, 1]$, there exist $s_1 \in (0, t)$ and $s_2 \in (t, 1)$ with $g(s_1) = g(s_2) = m \ne f(p)$. Because $f$ is injective, $\pi(q(s_1)) = \pi(q(s_2)) \ne p$; since the copies of every point other than $p$ are identified in $Q$, it follows that $q(s_1) = q(s_2)$, contradicting the injectivity of $q$.

Hence $g(t) = f(p)$ for all $t \in I$, and by injectivity of $f$ we have $\pi(q(t)) = p$ for all $t \in I$; that is, $q(I) \subseteq \{p_k : k \in I_0\}$. For each $k \in I_0$, let $S_k \subseteq Q$ be the image of the $k$-th copy of $X$. The preimage of $S_k$ in the disjoint sum consists of the entire $k$-th copy of $X$ together with $X \setminus \{p\}$ in every other copy, which is open because $X$ is T₁; thus $S_k$ is open in $Q$. Since $S_k \cap \{p_\ell : \ell \in I_0\} = \{p_k\}$, the sets $q^{-1}(S_i) = q^{-1}(\{p_i\})$ and $\bigcup_{k \ne i} q^{-1}(S_k) = I \setminus q^{-1}(\{p_i\})$ partition $I$ into two disjoint nonempty open sets (containing $0$ and $1$ respectively), contradicting the connectedness of $I$. $\blacksquare$
