---
value: false
status: lean
lean: TopologyByExample.ErdosNormSplit.Space.not_totallySeparatedSpace
---
## Proof

By compactness of $(\{0, 1\}^{\mathbb{R}})^{\omega_1}$ and the finite intersection property, there is a fibre coordinate $z_0 \in (\{0, 1\}^{\mathbb{R}})^{\omega_1}$ such that for every finite $F \subseteq \omega_1 \times \mathbb{R}$, every $N \in \mathbb{N}$, every $\delta > 0$, every open neighbourhood $Q$ of $0$ in $\mathbb{Q}$, and every countable $T \subseteq C^{\mathbb{N}} \times \mathbb{Q}$, there exist $x \in E_d$ and $q \in Q$ with $f(g(x), q) \notin T$ and outside all recipe centres in $F$, $x_k = 0$ for $k < N$, $\lVert x \rVert < \delta$, and $\Phi_\alpha(g(x), q)(t) = z_0(\alpha, t)$ on $F$.

This puts $((g(0), 0), z_0)$ directly in $X$. Because finite dyadic padding of a prefix of $x$ can adjust the $\ell^2$ norm arbitrarily close to $1$ without changing the first $M$ coordinates, $((p, 0), z_0)$ also lies in $X$.

Suppose a clopen set $A \subseteq X$ contains $((p, 0), z_0)$ and misses $((g(0), 0), z_0)$. Since $X$ is Lindelöf, $A$ factors through $B$ outside $f^{-1}(T)$ for a countable set $T$, giving a clopen set $W_A \subseteq B \setminus f^{-1}(T)$. Fixing $x_1$ and $q_1$ from the property of $z_0$ so that $\Phi$ is locally constant on the finite set $F_0$ of coordinates defining basic neighbourhoods of the two points, splice a dyadic even tail avoiding $T$ and all recipe centres of $F_0$ with an arbitrary odd tail $z \in E_d$. The resulting isometric embedding $\varphi : E_d \to E_d$ pulls back $\{z \in E_d : \lVert \varphi(z) \rVert < 1\} \cap (g \circ \varphi, q_1)^{-1}(W_A^c)$ to a bounded clopen neighbourhood of $0$ in complete Erdős space (since norm $1$ points land in $A$), contradicting the absence of nonempty bounded clopen subsets of complete Erdős space. $\blacksquare$
