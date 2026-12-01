---
name: Hausdorff–Alexandroff theorem
kind: general
status: lean
lean: TopologyByExample.Peano.exists_cantor_surjection
references:
- source: nadler-continuum-theory
  locator: 7.5–7.7, pp. 105–107
---
## Statement

Every nonempty compact metric space is a continuous image of the
ternary Cantor set.

## Proof

Let $X$ be the compact metric space and $C$ the Cantor set. Cover $X$
by finitely many nonempty compact sets of diameter less than $1$.
Partition $C$ into the same number of nonempty clopen sets and assign
one compact set to each part. Such finite partitions exist: sufficiently
long binary cylinders give at least the required number of pieces,
and any excess pieces can be combined.

Refine each assigned compact set by a finite cover of nonempty compact
subsets of diameter less than $1/2$, and partition its clopen domain
part accordingly. Continue with diameters less than $1/(n+1)$. Each
nonempty clopen subset of $C$ can again be partitioned into any prescribed
finite number of nonempty clopen pieces, by refining its finitely many
cylinders.

For $c\in C$, its nested assigned compact sets have a unique common
point; define $f(c)$ to be this point. A sufficiently late clopen part
around $c$ has image of arbitrarily small diameter, so $f$ is continuous.
Given $x\in X$, choose at each stage an assigned compact set containing
$x$ inside the previously chosen one. The corresponding nested nonempty
compact domain parts have a common point $c$, and $f(c)=x$. Thus $f$
is onto. $\blacksquare$
