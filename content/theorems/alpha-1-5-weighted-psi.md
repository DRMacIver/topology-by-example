---
name: 'The transition from $\alpha_{1.5}$ to $\alpha_1$ under finite replication in a Ψ-space'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Copies.weighted_half
---
## Statement

Let $K$ be the [one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of an almost
disjoint family $\mathcal A$ on $\mathbb N$. Replace each isolated
$n$ by $r(n)+1$ isolated points, putting all its copies into every
trace that contained $n$. Write $K_r$ for the resulting compactum.

For nondecreasing $r:\mathbb N\to\mathbb N$,
$$
\alpha_{1.5}(K_r)\quad\Longleftrightarrow\quad
\alpha_1(K)\ \lor\
\bigl(r\text{ is bounded and }\alpha_{1.5}(K)\bigr).
$$

## Proof

*Projection for arbitrary weights.* Even without monotonicity,
$\alpha_1,\alpha_2,\alpha_3,\alpha_4$ agree on $K_r$ and $K$.
Indeed projection $q$ to the original points extends to a continuous
surjection $K_r\to K$ acting identically on the tips and infinity.
At each tip it pulls back finite exceptions to finite exceptions.
At infinity use the description of compact sets in the punctured
Ψ-space. Each is closed and covered by finitely many traces with
their tips and finitely many further isolated points. Its inverse
image is therefore closed in a compact set of the same form.
The extended map is closed by compactness. Apply the
[finite-to-one theorem](alpha-closed-map-fibres.md) to the other
four properties and the [bounded version](alpha-bounded-fibres.md)
to $\alpha_{1.5}$ when $r$ is bounded.

*Unbounded weights.* Suppose now $r(n)\to\infty$. On the original ground set, call a set
admissible if it meets every trace finitely. This is precisely the
[convergence test at infinity](compact-psi-convergence.md).
A set of copies is admissible exactly when its projection is.
By the [ground set criterion](compact-psi-alpha-correspondence.md)
and the [multiplicity test](alpha-1-5-fibre-incidence.md),
$\alpha_{1.5}(K_r)$ tests admissible rows with each $n$ occurring
in at most $r(n)+1$ rows.

Given arbitrary countably infinite admissible sets $S_i$, put
$$
T_j=\{n:r(n)\ge j\}\cap\bigcup_{i\le j}S_i.
$$
Each $T_j$ is admissible and contains all but finitely many points
of every $S_i$ with $i\le j$. Each $n$ can occur only for
$j\le r(n)$. Thus $\alpha_{1.5}(K_r)$ supplies an admissible set
almost containing infinitely many $T_j$. This same set almost
contains every $S_i$, proving $\alpha_1(K)$. Conversely
$\alpha_1(K)$ gives $\alpha_1(K_r)$ and consequently
$\alpha_{1.5}(K_r)$. For nondecreasing $r$ the two cases exhaust
the possibilities. $\blacksquare$
