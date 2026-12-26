---
name: 'A closed discrete diagonal of cardinality $\aleph_1$ in the mixed product'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.mixed_diagonal
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  operators: [product]
  properties: [discrete, countable-spread, countable-extent]
---
## Statement

Let $X$ and $Y$ be the [left](../spaces/todorcevic-left/index.md) and [right](../spaces/todorcevic-right/index.md) factors of Todorčević’s pair, respectively. In $X\times Y$ the set
$$
 D=\{(\alpha,\alpha):\alpha<\omega_1\}
$$
has cardinality $\aleph_1$, is closed and is [discrete](../properties/discrete.md) in the subspace topology.

## Proof

The indicated parametrisation is a bijection from $\omega_1$ to $D$. We use the common injection $c$ to prove closedness and the opposite orders to prove discreteness.

*Closedness.* If $\alpha\ne\beta$, choose $j$ with $c(\alpha)(j)\ne c(\beta)(j)$. The open rectangle
$$
 \{u:c(u)(j)=c(\alpha)(j)\}\times\{v:c(v)(j)=c(\beta)(j)\}
$$
contains $(\alpha,\beta)$ and misses $D$.

*Discreteness.* At $(\alpha,\alpha)$ take the open rectangle
$$
 \{\beta:\beta\preccurlyeq_L\alpha\}
 \times
 \{\beta:\beta\preccurlyeq_R\alpha\}.
$$
If $(\beta,\beta)$ lies in this rectangle, then $\beta\preccurlyeq_L\alpha$ and $\alpha\preccurlyeq_L\beta$. For distinct ordinals these would impose opposite strict inequalities at the first difference. Thus $\beta=\alpha$, and the rectangle isolates $(\alpha,\alpha)$ in $D$. $\blacksquare$
