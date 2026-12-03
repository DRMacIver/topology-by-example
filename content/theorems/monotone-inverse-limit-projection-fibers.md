---
name: Connected fibres of monotone inverse-limit projections
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
references:
  - {source: nadler-continuum-theory, locator: "8.46–8.47, p. 137"}
---
## Statement

Let $(X_n, f_n)$ be an inverse sequence of compact Hausdorff spaces with surjective bonding maps whose fibres are connected. Then every coordinate projection of the inverse limit has connected fibres (the empty set counts as connected).

## Proof

Write $L$ for the inverse limit and $\pi_n : L \to X_n$ for the $n$-th coordinate projection, and fix $n \in \mathbb{N}$ and $z \in X_n$. If $\pi_n^{-1}(\{z\})$ is empty, it is connected. Otherwise choose $x \in \pi_n^{-1}(\{z\})$, and write $x_m = \pi_m(x)$.

Define subsets $K_m \subseteq X_m$ recursively by $K_m = \{x_m\}$ for $m \le n$ and $K_{m+1} = f_m^{-1}(K_m)$ for $m \ge n$. For every $m \in \mathbb{N}$, we have $f_m(K_{m+1}) \subseteq K_m$: for $m < n$ this holds because $f_m(x_{m+1}) = x_m$, and for $m \ge n$ by definition. Moreover, every point $y \in L$ with $\pi_n(y) = z = x_n$ satisfies $\pi_m(y) = x_m$ for all $m \le n$ by downward induction using $\pi_m(y) = f_m(\pi_{m+1}(y))$, and $\pi_m(y) \in K_m$ for all $m > n$ by upward induction. Conversely, any $y \in L$ with $\pi_m(y) \in K_m$ for all $m$ has $\pi_n(y) \in K_n = \{z\}$. Hence $\pi_n^{-1}(\{z\}) = \{y \in L : \pi_m(y) \in K_m \text{ for all } m \in \mathbb{N}\}$, which is the inverse limit of the restricted sequence $(K_m, f_m|_{K_{m+1}})$.

Each $K_m$ is compact, nonempty and connected: for $m \le n$ it is a singleton, and for $m \ge n$ each $f_m$ is continuous (hence closed, between compact Hausdorff spaces), surjective, and has connected fibres, so $K_{m+1} = f_m^{-1}(K_m)$ is compact, nonempty and (by the [connected-preimage theorem](closed-monotone-map-connected-preimages.md)) connected. By the [connectedness of sequential inverse limits](sequential-inverse-limit-connected.md), the inverse limit $\pi_n^{-1}(\{z\})$ is connected. $\blacksquare$
