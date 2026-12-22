---
name: First-point retractions onto nested targets commute
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.gateMap_comp_of_subset
references:
- source: nadler-continuum-theory
  locator: 10.33, p. 179
---
## Statement

Let $X$ be a [locally path connected](../properties/locally-path-connected.md) Hausdorff [injectively path connected](../properties/injectively-path-connected.md) space containing no [simple closed curve](no-circle-unique-arcs.md), and let $K \subseteq L$ be nonempty closed connected subsets of $X$. Then the [first-point retractions](dendrite-first-point-map-continuous.md) $r_K$ and $r_L$ satisfy
$$r_K(r_L(x)) = r_K(x) \qquad (x \in X).$$

## Proof

Fix $x \in X$, and set $p = r_K(x)$ and $z = r_L(x)$. By definition of $r_K$, we have $p \in K \subseteq L$ and $[x, p] \cap K = \{p\}$.

We first show that $z \in [x, p]$. If $x \in L$, then $z = x \in [x, p]$. Otherwise $x \ne p$, and the unique arc $\gamma : I \to X$ from $x$ to $p$ has $\gamma(1) = p \in L$; since $L$ is closed, $\gamma^{-1}(L)$ is a nonempty closed subset of $I$ with a least element $t_0 \in (0, 1]$. Put $w = \gamma(t_0) \in [x, p] \cap L$. The subarc $\gamma([0, t_0]) = [x, w]$ meets $L$ only at $w$, so by uniqueness of the first point of $x$ in $L$ we have $z = w \in [x, p]$.

Since $z \in [x, p]$, the subarc $[z, p]$ of $[x, p]$ (or $\{p\}$ if $z = p$) satisfies $p \in [z, p] \cap K \subseteq [x, p] \cap K = \{p\}$, so $[z, p] \cap K = \{p\}$. By uniqueness of the first point of $z$ in $K$, it follows that $r_K(z) = p = r_K(x)$. $\blacksquare$
