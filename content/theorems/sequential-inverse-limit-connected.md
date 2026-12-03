---
name: Connectedness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isConnected_carrier
concerns:
  properties: [compact, connected, t2]
references:
  - {source: nadler-continuum-theory, locator: "2.2–2.4, pp. 18–19"}
---
## Statement

Let $(X_n)_{n \ge 0}$ be a sequence of nonempty, compact, [connected](../properties/connected.md), Hausdorff spaces with continuous bonding maps $f_n : X_{n+1} \to X_n$. Then their *inverse limit*, the subspace
$$L = \left\{x \in \prod_{n \ge 0} X_n : f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\}$$
of the product $\prod_{n \ge 0} X_n$, is nonempty and connected.

## Proof

Let $P = \prod_{n \ge 0} X_n$. As a product of nonempty, compact, connected, Hausdorff spaces, $P$ is nonempty, compact (by Tychonoff's theorem), connected and Hausdorff, and therefore [normal](compact-t2-implies-normal.md).

For each $m \in \mathbb{N}$, let
$$K_m = \{x \in P : f_i(x_{i+1}) = x_i \text{ for all } i < m\}.$$
The sets $K_m$ form a decreasing sequence with intersection $L = \bigcap_{m \ge 0} K_m$. For each $i < m$, the maps $x \mapsto f_i(x_{i+1})$ and $x \mapsto x_i$ into the Hausdorff space $X_i$ are continuous, so each $K_m$ is closed in $P$, and hence compact.

Moreover, $K_m$ is the image of $P$ under the backward-filling map $\phi_m : P \to P$ that leaves coordinates $m, m+1, \dots$ unchanged and defines coordinates $m-1, \dots, 0$ recursively by $(\phi_m(x))_i = f_i((\phi_m(x))_{i+1})$. Since each bonding map $f_i$ is continuous, $\phi_m$ is continuous; its image lies in $K_m$, and every point of $K_m$ is fixed by $\phi_m$, so $\phi_m(P) = K_m$. As the continuous image of the nonempty connected space $P$, each $K_m$ is nonempty and connected.

By the theorem on [decreasing intersections of compact connected sets](decreasing-compact-connected-intersection.md) in the normal space $P$, the intersection $L = \bigcap_{m \ge 0} K_m$ is nonempty and connected. $\blacksquare$
