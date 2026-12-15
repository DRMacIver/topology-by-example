---
value: true
status: lean
lean: TopologyByExample.LongRationalRay.instHomogeneousSpace
---
Let $u_n = \sqrt{2} / (n + 2)$ for $n \in \mathbb{N}$, a strictly decreasing sequence of irrationals in $(0, 1)$ tending to $0$.

*Step 1: $Q$ is homeomorphic to $\mathbb{Q}$.* Partition $Q \setminus \{0\}$ into the open intervals $I_0 = \{q \in Q : q > u_0\}$ and $I_{n+1} = \{q \in Q : u_{n+1} < q < u_n\}$, and partition $\mathbb{Q} \setminus \{0\}$ into $J_0 = (u_0, \infty)$, $J_1 = (-\infty, -u_0)$, and for $k \ge 1$ the positive intervals $J_{2k} = (u_k, u_{k-1})$ and negative intervals $J_{2k+1} = (-u_{k-1}, -u_k)$. Each $I_n$ and each $J_n$ is a countable, nonempty, densely ordered linear order without endpoints whose subspace topology is its order topology, so by Cantor's back-and-forth theorem there is an order-isomorphism, hence a homeomorphism, $e_n : I_n \to J_n$. Combining $0 \mapsto 0$ with the maps $e_n$ yields a bijection $f : Q \to \mathbb{Q}$ that is a homeomorphism on each open piece $I_n$ and maps the neighbourhoods $\{q \in Q : q < u_{2k+2}\}$ of $0$ into $(-u_k, u_k)$ and conversely, so $f$ is a homeomorphism.

*Step 2: clopen initial segments of $L$ are homeomorphic to $\mathbb{Q}$.* For each $\alpha \in \omega_1$, let $U_\alpha = \{(\beta, q) \in L : \beta < \alpha \text{ or } (\beta = \alpha \text{ and } q < u_0)\}$. Since $u_0$ is irrational, $U_\alpha$ has no greatest element and its complement has no least element, so $U_\alpha$ is clopen in $L$. Because $U_\alpha$ is a lower set, its subspace topology is its order topology. Removing its least point $(0, 0)$ leaves a countable, nonempty, densely ordered linear order without endpoints, which is order-isomorphic to $Q \setminus \{0\}$ by Cantor's back-and-forth theorem. Extending by $(0, 0) \mapsto 0$ gives an order-isomorphism $U_\alpha \cong Q$, hence a homeomorphism $U_\alpha \cong \mathbb{Q}$.

*Step 3: homogeneity.* Given any $x, y \in L$, choose $\alpha \in \omega_1$ strictly above the first coordinates of $x$ and $y$, so $x, y \in U_\alpha$. Since $\mathbb{Q}$ is homogeneous by translation, there is an autohomeomorphism of $U_\alpha$ sending $x$ to $y$. Extending it by the identity on the clopen complement $L \setminus U_\alpha$ produces an autohomeomorphism of $L$ taking $x$ to $y$. $\blacksquare$
