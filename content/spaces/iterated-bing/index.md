---
name: Iterated Bing space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IteratedBing.Space
  module: TopologyByExample.Spaces.IteratedBing
forms:
  subject: the iterated Bing space
---
## Definition

Start with $X_0=\mathbb R$ as a set. For $n\ge 0$ let
$Q_n=\mathbb N\times\mathcal P(X_n)$ and let $X_{n+1}$ be the set
of all finite subsets of $Q_n$, including the empty set. Take $X$
to be the disjoint union of these levels $X_n$.

At $x\in X_n$, a coordinate $(k,A)\in Q_n$ records whether $x\in A$.
The integer $k$ gives us infinitely many copies of each coordinate.
Say that $y\in X_{n+1}$ *agrees* with $x$ on $D\subseteq Q_n$ if
$$
(k,A)\in y\quad\Longleftrightarrow\quad x\in A
\qquad\text{for every }(k,A)\in D.
$$
A set $U\subseteq X$ is open if for every $n$ and every $x\in U\cap X_n$
there is a finite $D\subseteq Q_n$ such that $U$ contains all points
of $X_{n+1}$ agreeing with $x$ on $D$.

These sets include $\emptyset$ and $X$ and are closed under arbitrary
unions. For the intersection of two open sets, take the union of the
two finite coordinate sets at each point of the intersection.

## Description

The space is [$T_1$](t1.md) and [perfectly normal](perfectly-normal.md).
Although it satisfies the [countable chain condition](countable-chain-condition.md),
its first level is [closed and discrete of cardinality
$\mathfrak c$](closed-discrete-continuum.md). In particular the space
[fails to be collectionwise Hausdorff](../../theorems/collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md).
Nevertheless, any two disjoint closed sets admit a
[clopen separator](ultranormal.md).
