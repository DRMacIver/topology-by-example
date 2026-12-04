---
value: true
status: lean
lean: TopologyByExample.KnasterDeletedPlankBouquet.completelyRegularSpace
---
## Proof

We separate any point $u \in B(D)$ from any closed set $F \subseteq B(D)$ with $u \notin F$ by a continuous function $g : B(D) \to [0, 1]$ with $g(u) = 0$ and $g(F) \subseteq \{1\}$.

*Case 1: $u = a$.* Since $F$ is closed, there exists $r > 0$ with $A(r) \cap F = \emptyset$. Set $r' = \min(r, d_0 / 2)$, and define $g(a) = 0$, $g(\beta(x)) = 1$, and $g(\pi(x, z)) = \min(1, d(z, p) / r')$. Then $g$ is continuous at $a$, constant equal to $1$ on the open neighbourhood $N(D, d_0 - r')$ of every $\beta(x)$, and continuous on every open fibre $\pi(x, K^{\circ})$. Moreover $g(a) = 0$ and $g = 1$ on $F$.

*Case 2: $u = \beta(x_0)$.* Choose an open neighbourhood $V \subseteq D$ of $x_0$ and $\varepsilon > 0$ with $N(V, \varepsilon) \cap F = \emptyset$. Because the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md) is Hausdorff and [weakly locally compact](../deleted-tychonoff-plank/weakly-locally-compact.md), hence regular and [completely regular](../../theorems/regular-weakly-locally-compact-implies-completely-regular.md), there is a continuous function $f : D \to [0, 1]$ with $f(x_0) = 0$ and $f(D \setminus V) \subseteq \{1\}$. Set $\varepsilon' = \min(\varepsilon, d_0 / 2)$ and define
$$
g(a) = 1, \qquad g(\beta(x)) = f(x), \qquad g(\pi(x, z)) = \max\bigl(f(x),\; \min(1, d(z, b_0) / \varepsilon')\bigr).
$$
Then $g$ is constant equal to $1$ on $A(d_0 - \varepsilon')$, continuous on each open fibre, and continuous at every $\beta(x)$: for any $\eta > 0$, if $|f(y) - f(x)| < \eta$ and $d(z, b_0) < \min(\varepsilon', \eta \varepsilon')$, then $f(x) - \eta < f(y) \le g(\pi(y, z)) < f(x) + \eta$ because $f(x) \ge 0$. Furthermore $g(\beta(x_0)) = 0$ and $g = 1$ on $F$.

*Case 3: $u = \pi(x_0, z_0)$.* Choose $\delta > 0$ with $\pi(x_0, B(z_0, \delta)) \cap F = \emptyset$, and set $\delta' = \min(\delta, d(z_0, p) / 2, d(z_0, b_0) / 2)$. Define $g(\pi(x_0, w)) = \min(1, d(w, z_0) / \delta')$ and $g = 1$ everywhere else. Then $g$ is constant equal to $1$ on $A(d(z_0, p) - \delta')$ and $N(D, d(z_0, b_0) - \delta')$, continuous on every fibre, $g(\pi(x_0, z_0)) = 0$, and $g = 1$ on $F$. $\blacksquare$
