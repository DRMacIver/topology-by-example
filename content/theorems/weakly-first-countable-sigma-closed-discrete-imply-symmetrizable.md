---
name: 'Symmetric balls from weak first countability on σ-closed-discrete spaces'
kind: implication
hypotheses: [weakly-first-countable, sigma-closed-discrete]
conclusion: symmetrizable
status: lean
lean: TopologyByExample.Develop.symm_of_closed_layers
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md)
space $X$ is [symmetrizable](../properties/symmetrizable.md).

## Proof

Take decreasing weak bases $B_n(x)$ and closed discrete sets $D_j$
covering $X$. Put
$$
P_n(x)=B_n(x)\setminus\bigcup_{j\le n}(D_j\setminus\{x\}),
\qquad
C_n(x)=P_n(x)\cup\{y:x\in P_n(y)\}.
$$
The sets $C_n(x)$ decrease, contain $x$ and satisfy symmetry. Each
$P_n(x)$ contains a later weak basic set at $x$, since the removed
set is closed and misses $x$. Moreover, as soon as $x\in D_j$ and
$n\ge j$, the only $y$ with $x\in P_n(y)$ is $x$. Thus
$C_n(x)=P_n(x)\subseteq B_n(x)$ for all such $n$.

The families $C_n(x)$ consequently give the same test for openness
as the original weak bases. For $y\ne x$, once the layer containing
$y$ is also among the first $n+1$ layers, $y\notin C_n(x)$. Hence
the intersection at each centre is just its singleton. $\blacksquare$
