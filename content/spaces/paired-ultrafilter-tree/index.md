---
name: Space of pairs of an ultrafilter tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedTree.Space
  module: TopologyByExample.Spaces.PairedTree
forms:
  subject: the space of pairs of an ultrafilter tree
---
## Definition

Let $T$ be the set of all finite sequences of natural numbers, and let $p$ be a [free ultrafilter](../../glossary/filter-and-ultrafilter.md) on $\mathbb N$. Write $|s|$ for the length of $s$, $s^\frown n$ for the sequence $s$ followed by the term $n$, and $s^\frown w$ for the sequence $s$ followed by the terms of $w$. A set $U\subseteq T$ is open if for every $s\in U$ the set of all $n$ with $s^\frown n\in U$ belongs to $p$. This is a topology, since $p$ is closed under finite intersections and supersets.

*The pairs.* There are only countably many ordered pairs $(s,t)$ of points of $T$ with $s\ne t$. We go through them one after another and choose for each a number $L(s,t)$ such that the two numbers $|s|+L(s,t)$ and $|t|+L(s,t)$ are different from those of all earlier pairs. This is possible because only finitely many values are excluded at each step. We pair $s^\frown w$ with $t^\frown w$ whenever $s\ne t$ and $w$ is a sequence of length $L(s,t)$. The length of a sequence determines the only $(s,t)$ from which a pair containing it can arise, and then $w$ consists of the last $L(s,t)$ terms of the sequence. So each point of $T$ is in at most one pair. Let $\sigma(z)$ be the partner of $z$ if $z$ is in a pair, and $\sigma(z)=z$ otherwise.

The points of the space $X$ are the sets $\{z,\sigma(z)\}$ with $z\in T$. For open $U\subseteq T$ let $U^*$ be the set of all points of $X$ that are contained in $U$. Since $U^*\cap V^*=(U\cap V)^*$, these sets are a base of a topology on $X$.

## Description

The [pairs are dense](results/pairs-dense.md): for nonempty open sets $U,V\subseteq T$ there is a $z\in U$ with $\sigma(z)\in V$. It follows that the closures of any two nonempty open subsets of $X$ meet. So $X$ is [strongly connected](strongly-connected.md) and [not Urysohn](urysohn.md), but it is [Hausdorff](t2.md) and even [semiregular](semiregular.md). It is also [locally connected](locally-connected.md).

The space is [countable](countable.md), and its convergent sequences are [eventually constant](sequentially-discrete.md). Since [countable spaces are hereditarily Lindelöf](../../theorems/countable-implies-hereditarily-lindelof.md), it is also [anticompact](../../theorems/sequentially-discrete-hereditarily-lindelof-implies-anticompact.md).
