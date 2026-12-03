---
value: true
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.exists_closed_discrete_continuum_le
---
Restrict the [Engel series](results/engel-series.md) $e : \mathbb{N}^{\mathbb{N}} \to \mathbb{R}$
to the closed subset $C = \{0, 3\}^{\mathbb{N}}$ of sequences taking only the values $0$ and $3$,
and let $G = \{(e(f), f) : f \in C\} \subseteq M \times \mathbb{N}^{\mathbb{N}}$.

*Closedness.* Because every Euclidean open set is open in $M$, the identity map $M \to \mathbb{R}$
into the Euclidean real line is continuous, and $e$ is continuous into the Euclidean real line.
Hence the map $(x, f) \mapsto x - e(f)$ from $M \times \mathbb{N}^{\mathbb{N}}$ to $\mathbb{R}$
(with the Euclidean topology) is continuous, so $\{(x, f) : x = e(f)\}$ is closed in
$M \times \mathbb{N}^{\mathbb{N}}$. Intersecting with the closed set $M \times C$ shows that $G$
is closed in $M \times \mathbb{N}^{\mathbb{N}}$.

*Injectivity of $e$ on $C$.* For $f \in C$, let $t_n(f)$ be the tails defined in
[the Engel series result](results/engel-series.md), which satisfy $t_0(f) = e(f)$,
$0 < t_{n+1}(f) \le 1/2$, and
$$t_n(f) = \frac{1 + t_{n+1}(f)}{(n + 1)(f(n) + 3)}.$$
Multiplying by $n + 1$ gives $(n + 1) t_n(f) = (1 + t_{n+1}(f))/(f(n) + 3)$. If $f(n) = 0$, this
exceeds $1/3$; if $f(n) = 3$, it is at most $(3/2)/6 = 1/4$. Since $1/4 < 1/3$, knowing $t_n(f)$
uniquely determines $f(n)$ and therefore also $t_{n+1}(f) = (n + 1)(f(n) + 3) t_n(f) - 1$. By
induction starting from $t_0(f) = e(f)$, the value $e(f)$ determines every entry of $f$, so $e$ is
injective on $C$.

*Discreteness and cardinality.* Every value $e(f)$ is irrational and hence isolated in $M$. By
injectivity of $e$ on $C$, the open set $\{e(f)\} \times \mathbb{N}^{\mathbb{N}}$ meets $G$ only
at $(e(f), f)$, so $G$ is discrete. Finally, $|G| = |C| = 2^{\aleph_0} = \mathfrak{c}$.
$\blacksquare$
