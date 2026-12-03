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

Let $X$ be a nonempty compact metric space and let $C$ be the ternary Cantor
set (homeomorphic to $\{0, 1\}^{\mathbb{N}}$). Cover $X$ by finitely many
closed balls of radius $1/3$, each nonempty and compact with diameter less
than $1$. Partition $C$ into the same number of nonempty clopen sets and assign
one compact set to each part; such a partition exists because sufficiently long
binary cylinders split $C$ into at least the required number of nonempty clopen
pieces, and any excess pieces can be combined.

Recursively, at stage $n \ge 1$, cover each compact set assigned at stage
$n - 1$ by finitely many nonempty compact subsets of diameter less than
$1/(n + 1)$, and partition its corresponding clopen part of $C$ into the same
number of nonempty clopen pieces (again by refining its finitely many basic
cylinders), assigning one compact subset to each piece.

For each $c \in C$, the nested sequence of nonempty compact sets assigned to
the clopen parts containing $c$ has diameters tending to $0$, so in the compact
metric space $X$ its intersection consists of a unique point $f(c) \in X$. At
stage $n$, the clopen part containing $c$ maps into the assigned compact set of
diameter less than $1/(n + 1)$, so $f$ is continuous. Given $x \in X$, choose
recursively at each stage an assigned compact set containing $x$ inside the
previously chosen one. The corresponding nested nonempty compact clopen parts
of $C$ have a common point $c \in C$; for every $n$, both $f(c)$ and $x$ lie
in the stage-$n$ assigned compact set of diameter less than $1/(n + 1)$, so
$f(c) = x$. Thus $f : C \to X$ is surjective. $\blacksquare$
