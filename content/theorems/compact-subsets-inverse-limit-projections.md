---
name: Compact subsets of inverse limits are determined by projections
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.mem_compact_iff_projections
references:
- source: nadler-continuum-theory
  locator: 2.6, pp. 20–21
---
## Statement

Let $L$ be the inverse limit of Hausdorff spaces $X_n$ with continuous
bonding maps $f_n:X_{n+1}\to X_n$, and let $\pi_n:L\to X_n$ be its
coordinate projections. For a compact subset $A\subseteq L$ and $x\in L$,
$$x\in A\quad\Longleftrightarrow\quad
  \pi_n(x)\in\pi_n(A)\text{ for every }n.$$
Consequently, two compact subsets with the same coordinate images are equal.

## Proof

The forward implication follows from the definition of image. For the
reverse implication, put
$$F_n=\{y\in A:\pi_n(y)=\pi_n(x)\}.$$
Each $F_n$ is nonempty and compact. Agreement in coordinate $n+1$ implies
agreement in coordinate $n$ by applying $f_n$, so $F_{n+1}\subseteq F_n$.
Compactness gives a point $y\in\bigcap_nF_n$. All coordinates of $y$ and
$x$ agree, hence $y=x$ and $x\in A$. Applying the equivalence to both
compact sets proves the final assertion. $\blacksquare$
