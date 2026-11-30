---
name: The one-point compactification of a well-ordered space is the order with a greatest element added
kind: general
status: lean
lean: TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
concerns:
  properties: [linearly-orderable]
  operators: [one-point-compactification]
---
## Statement

Let $W$ be a well-ordered set with its order topology, and let $W^\top = W \cup \{\top\}$
be $W$ with a new greatest element $\top$ added, also with its order topology. Then there
is a homeomorphism from the [one-point compactification](../operators/one-point-compactification.md)
$W^*$ onto $W^\top$ that is the identity on $W$ and sends $\infty$ to $\top$.

## Proof

*$W^\top$ is compact and Hausdorff.* It is Hausdorff, as is
[every linearly orderable space](linearly-orderable-implies-t2.md). The order of $W^\top$
is a well-order, since $W$ is well ordered and $\top$ is above all of $W$. So every nonempty
subset $S$ of $W^\top$ has a least element, which is its greatest lower bound, and a least
upper bound: the least element of the set of upper bounds of $S$, which contains $\top$. In
particular $W^\top$ satisfies the hypothesis of the theorem that
[closed intervals of a conditionally complete linear order are compact](conditionally-complete-order-compact-intervals.md).
The whole space $W^\top$ is such an interval, from its least element (which is $\top$ if
$W$ is empty) to $\top$, so it is compact.

*$W$ is a subspace of $W^\top$.* For $\beta \in W$ the traces on $W$ of the rays
$\{s : s < \beta\}$ and $\{s : s > \beta\}$ of $W^\top$ are the corresponding rays of $W$;
the trace of $\{s : s < \top\}$ is $W$ and that of $\{s : s > \top\}$ is empty. Conversely
every ray of $W$ is such a trace. So the order topology of $W$ is the topology it inherits
from $W^\top$, and $W$ is the complement of the point $\top$.

*The homeomorphism.* Let $f \colon W^* \to W^\top$ be the identity on $W$ with
$f(\infty) = \top$, a bijection. It is continuous at each point of $W$, since $W$ is open in
$W^*$ and $f$ restricts there to the inclusion of a subspace. At $\infty$, let $V$ be an
open set containing $\top$. Its complement is closed in the compact space $W^\top$, hence
compact, and lies in $W$, so it is a compact subset $K$ of $W$, closed in $W$; and
$f^{-1}(V) = \{\infty\} \cup (W \setminus K)$ is open in $W^*$. So $f$ is a continuous
bijection from a compact space onto a Hausdorff space, and therefore a homeomorphism.
$\blacksquare$

For example, the one-point compactification of the space $\omega_1$ of countable ordinals
is the space $[0, \omega_1]$ of ordinals at most $\omega_1$, and that of the discrete space
$\mathbb{N}$ is the ordinal space $[0, \omega]$, since the order topology of $\mathbb{N}$
is discrete: $\{0\} = \{s : s < 1\}$ and $\{n\} = \{s : n - 1 < s < n + 1\}$ for
$n \ge 1$.
