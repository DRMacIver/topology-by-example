---
name: 'A $k_2$-Hausdorff space with a basis of compact open sets and one point removed Hausdorff is Hausdorff'
kind: general
status: lean
lean: TopologyByExample.SatP.t2_of_kTwoHausdorff_prespectral
concerns:
  properties:
  - k2-hausdorff
  - compact-open-basis
  - t2
---
## Statement

Let $X$ be a [$k_2$-Hausdorff](../properties/k2-hausdorff.md) space with a [basis of compact open sets](../properties/compact-open-basis.md), and suppose that $X \setminus \{p\}$ is [Hausdorff](../properties/t2.md) for some point $p \in X$. Then $X$ is Hausdorff.

## Proof

The proof rests on a construction that shows that a point $p$ cannot be inseparable from a point $q$ in this situation. Throughout, a pair of points is *inseparable* when every neighbourhood of one meets every neighbourhood of the other.

**Setup.** A $k_2$-Hausdorff space has unique sequential limits, so it is T₁; hence $H = X \setminus \{p\}$ is open. Two distinct points of $H$ have disjoint neighbourhoods in $H$, which are open in $X$. So any two distinct points that cannot be separated in $X$ include $p$, and it suffices to show that $p$ is not inseparable from any $q \neq p$.

Suppose $q \neq p$ is inseparable from $p$. Since $X$ has a basis of compact open sets, $q$ has a compact open neighbourhood $C \subseteq H$. As a subspace of the Hausdorff space $H$, $C$ is compact Hausdorff. Let $\mathcal{O}$ be the family of sets $V \setminus \{p\}$ with $V$ a compact open neighbourhood of $p$. Then:

- Each $\{p\} \cup O$ ($O \in \mathcal{O}$) is a neighbourhood of $p$, and these sets form a neighbourhood base at $p$, since compact open sets form a basis.
- $\mathcal{O}$ is a filter base: the intersection $V_1 \cap V_2$ of two compact open neighbourhoods of $p$ contains a compact open neighbourhood of $p$.
- If $O' = V' \setminus \{p\} \subseteq O = V \setminus \{p\}$, then $V' \subseteq V$ and $O \setminus O' = V \setminus V'$ is a closed subset of the compact set $V$, hence compact, and it lies in $H$. A compact subset of the Hausdorff space $H$ is closed in $H$. So $O \setminus O'$ is closed in $H$.
- Because $X$ is T₁, no point of $H$ lies in every member of $\mathcal{O}$.

**The two maps.** Let $\{0,1\}^{\mathcal{O}}$ have the product topology, and consider $d : C \to \{0,1\}^{\mathcal{O}}$, $d(w)(O) = 1$ exactly when $w \in O$. Let $M$ be the closure of the graph $\{(w, d(w)) : w \in C\}$ in the compact Hausdorff space $C \times \{0,1\}^{\mathcal{O}}$. Then $M$ is compact Hausdorff. Let $g : M \to X$ be the projection to $C \subseteq X$, and let $Z \subseteq M$ be the closed set of points whose second coordinate is identically $1$. Define $f : M \to X$ by $f = g$ off $Z$ and $f \equiv p$ on $Z$.

- The point $(q, \mathbf{1})$ lies in $Z \cap M$. A basic neighbourhood of it constrains $w$ to a neighbourhood of $q$ and constrains finitely many coordinates $O_1, \dots, O_k$ to equal $1$. The set $(\{p\} \cup O_1) \cap \dots \cap (\{p\} \cup O_k)$ is a neighbourhood of $p$, so by inseparability it meets the given neighbourhood of $q$ inside $C$. A point $w$ in the intersection, which is not $p$, lies in each $O_i$, and $(w, d(w))$ lies in the basic neighbourhood.
- No point of the graph lies in $Z$, since no point of $H$ lies in every member of $\mathcal{O}$.
- $f$ is continuous. At points off $Z$ it agrees with $g$ near the point, since $Z$ is closed. Let $z = (w, t) \in Z$, so $f(z) = p$, and let $O \in \mathcal{O}$. The set $\{t(O) = 1\}$ is a neighbourhood of $z$ in $M$. Take a point $(w', t')$ of it outside $Z$; then $t'(O'') = 0$ for some $O'' \in \mathcal{O}$, and since $\mathcal{O}$ is a filter base there is $O''' \in \mathcal{O}$ inside $O \cap O''$. On the graph the condition "$t(O''') = 1$ implies $t(O'') = 1$" holds, and it is closed, so it holds on $M$; hence $t'(O''') = 0$. So $(w', t')$ lies in the closure of graph points with $w \in O \setminus O'''$. Thus $w'$ lies in the closure of $O \setminus O'''$ and, being in $H$, in that set because it is closed in $H$. So $w' \in O$ and $f(w', t') = w' \in O$. Therefore $f$ maps $\{t(O) = 1\}$ into $\{p\} \cup O$, which gives continuity at $z$, since these sets form a neighbourhood base at $p$.

**Conclusion.** The maps $f$ and $g$ from the compact Hausdorff space $M$ agree exactly off $Z$ (on $Z$, $f = p \notin C$ differs from $g$). As $X$ is $k_2$-Hausdorff, the coincidence set $M \setminus Z$ is closed, so $Z$ is open in $M$. But $Z$ contains $(q, \mathbf{1}) \in M$, and $M$ is the closure of the graph, so the open set $Z$ would contain a graph point, contradicting the second bullet. Hence $p$ is separated from every other point, and $X$ is Hausdorff. $\blacksquare$
