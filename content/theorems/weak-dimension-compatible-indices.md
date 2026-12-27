---
name: Compatible indices in weakly infinite dimension
kind: general
concerns:
  properties: [weakly-infinite-dimensional, paracompact, normal]
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.hasCompatibleIndices
---
## Statement

Say that a space $X$ **admits compatible indices** if for every
sequence of increasing open covers $(E_{ij})_{j\in\mathbb N}$,
one for each $i\in\mathbb N$, there are continuous
$u_i:X\to[0,1]$ satisfying

* for every $x\in X$ there are arbitrarily large $i$ with $u_i(x)=1$,
* if $i<j$ and $u_i(x),u_j(x)>0$, then $x\in E_{ij}$.

Every [paracompact](../properties/paracompact.md)
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
space admits compatible indices.

## Proof

Put $D_{ij}=\bigcap_{k\le i} E_{kj}$. For fixed $i$ these sets form
an increasing open cover, by finiteness of the intersection.
Apply the first step of the [property $C$ argument](haver-compatible-indices.md)
with $D$ in place of $E$. This step uses only paracompactness.
The resulting locally finite open covers $(U_{ni})_i$
satisfy $x\in U_{ni}\Rightarrow i\ge n$ and
$$
n<m,\quad x\in U_{ni}\cap U_{mj}
\quad\Longrightarrow\quad i<j\ \text{ and }\ x\in D_{ij}.
$$

Take [disjoint choices of intermediate indices](weak-dimension-intermediate-choices.md)
$W_{ni}$ and let $V_i=\bigcup_n W_{ni}$. Each point belongs to
$V_i$ for arbitrarily large $i$, since $x\in W_{ni}$ still implies
$i\ge n$. Suppose $x\in W_{ni}\cap W_{mj}$ with $n<m$. There are
$k\ge i$ and $\ell\le j$ with $x\in U_{nk}\cap U_{m\ell}$. Thus
$$
i\le k<\ell\le j,\qquad x\in D_{k\ell}\subseteq E_{i\ell}
\subseteq E_{ij}.
$$
Together with disjointness at a single stage this gives
$V_i\cap V_j\subseteq E_{ij}$ whenever $i<j$.

The space is [normal](weakly-infinite-dimensional-implies-normal.md).
For each $m$ [shrink](normal-paracompact-implies-shrinking.md) the
cover $(V_i)_{i\ge m}$ to a closed cover. For a fixed $i$ take the
union $K_i$ of the finitely many closed sets so obtained inside $V_i$.
Every point lies in $K_i$ for arbitrarily large $i$. Urysohn's lemma
gives $u_i$ equal to one on $K_i$ and zero outside $V_i$. $\blacksquare$
