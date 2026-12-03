---
name: A universality criterion for dendrites
kind: general
status: lean
lean: TopologyByExample.DendriteSpace.exists_embedding_into_branching
references:
- source: nadler-continuum-theory
  locator: 10.37, pp. 183–185; 6.22(e), pp. 97–98
---
## Statement

Let $X$ and $Y$ be [dendrites](dendrite-hereditary-unicoherence.md). Suppose $Y$ has a nonempty countable subset $P$ meeting every nondegenerate subcontinuum of $Y$, such that $Y \setminus \{p\}$ has infinitely many connected components for every $p \in P$. Then $X$ admits a closed topological embedding into $Y$.

## Proof

Fix $a \in X$ and a sequence $(x_n)_{n \in \mathbb{N}}$ with dense range in $X$. Let $H_n \subseteq X$ be the union of $\{a\}$ and the unique arcs in $X$ from $a$ to $x_0, \dots, x_{n-1}$ (with $H_0 = \{a\}$). Passing from $H_n$ to $H_{n+1}$ either leaves $H_n$ unchanged (when $x_n \in H_n$) or adjoins the unique arc from $x_n$ to its first point $g_n \in H_n$, which meets $H_n$ only at this attachment point $g_n$. Call the countable set consisting of $a$, every $x_n$, and every attachment point $g_n$ the *marked points* of $X$. By the argument of [finite-hull approximation](finite-arc-hull-approximation.md), the [first-point retractions](dendrite-first-point-map-continuous.md) $r_n : X \to H_n$ converge uniformly to the identity on $X$.

We construct recursively embeddings $e_n : H_n \to Y$ extending one another, sending every marked point in $H_n$ into $P$, and making each newly adjoined arc in $Y$ have diameter smaller than any prescribed $\delta > 0$. Start by mapping $a$ to a point of $P$. Suppose $e_n : H_n \to Y$ has been defined and $x_n \notin H_n$, with attachment point $g_n \in H_n$ and image $q = e_n(g_n) \in P$. Since $e_n(H_n)$ is a finite union of arcs, it meets only [finitely many connected components of $Y \setminus \{q\}$](finite-arc-cover-puncture-components.md). Because $Y \setminus \{q\}$ has infinitely many components, choose a component $C$ disjoint from $e_n(H_n)$. Since $Y$ is locally connected, $C$ is open in $Y$; as $C$ is closed in $Y \setminus \{q\}$ and $Y$ is connected, we must have $q \in \overline{C}$.

Given any $\delta > 0$, choose a connected open neighbourhood $W$ of $q$ in $Y$ of diameter less than $\delta$. Then $W$ meets $C$, and the unique arc in $Y$ from $q$ to a point of $W \cap C$ lies in $\overline{W}$ (by hereditary unicoherence) and in $C \cup \{q\}$, hence meets $e_n(H_n)$ only at $q$. Picking a point of $P$ in a nondegenerate closed subarc of this arc not containing $q$ produces a target arc in $Y$ from $q$ to a point of $P$ of diameter at most $\delta$ meeting $e_n(H_n)$ only at $q$.

Parametrising both the newly adjoined source arc in $X$ and this target arc in $Y$ by $I = [0, 1]$, the preimage of $P$ in $(0, 1)$ is countable and dense (since every nondegenerate closed subarc meets $P$). Enlarging the countable set of interior marked points of the source arc to a countable dense subset of $(0, 1)$ and applying [countable dense-set matching](countable-dense-interval-matching.md) yields a homeomorphism between the two arcs that agrees with $e_n$ at $g_n$ and sends all marked points into $P$. Gluing this homeomorphism to $e_n$ along $g_n$ extends the embedding to $H_{n+1}$.

Composing each hull embedding with its retraction gives a continuous map $e_n \circ r_n : X \to Y$. Extending from $H_n$ to any later hull $H_m$ moves each point of $X$ by at most the sum of the diameters of the finitely many arcs adjoined between stages $n$ and $m$, which can be made smaller than any prescribed tolerance. Since the retractions $r_n$ have arbitrarily small fibres (as $r_n \to \mathrm{id}_X$ uniformly) and each $e_n$ is injective, the family of maps $e_n \circ r_n$ satisfies the [small-fibre embedding criterion](small-fiber-embedding-criterion.md), producing the required closed topological embedding $X \to Y$. $\blacksquare$
