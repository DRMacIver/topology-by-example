---
name: 'Compact point closures bound the multiplicity of open refinements over compact images'
kind: general
concerns: {properties: [finite-dimensional, meta-lindelof, second-countable, compact]}
status: lean
lean: TopologyByExample.Escape.compact_image_of_compact_points
---
## Statement

Let $X$ be a [meta-Lindelöf](../properties/meta-lindelof.md) space with
compact point closures and [covering dimension](../properties/finite-dimensional.md)
at most $d$. Suppose $f:M\to X$ is continuous and $M$ is
[compact](../properties/compact.md) and
[second countable](../properties/second-countable.md).
Given an open neighbourhood $W_x$ of each $x\in X$, there is a finite
open cover of $f(M)$ by subsets of $X$, each contained in some $W_x$,
such that no point of $X$ belongs to more than $(d+1)(d+2)$ members.

## Proof

Take a point-countable open refinement of the cover by the $W_x$.
Each member meeting $\overline{f(M)}$ meets the image of a fixed
countable dense subset of $M$. Hence there are only countably many
such members. Choosing a $W_x$ containing each gives a countable cover
of $\overline{f(M)}$ from the assignment.

Write $D_n$ for the closed part of $\overline{f(M)}$ left uncovered
by the first $n$ choices, taking all of them if the list is exhausted.
These sets decrease to the empty set. Since each point closure is
compact, it misses some $D_n$.

This is precisely the condition on point closures used in the
[bounded multiplicity argument](finite-dimension-compact-images.md).
Starting at $M$, retain at each step only points for which the image
of every relative neighbourhood has closure meeting every $D_n$.
The disjoint closed sets argument there gives the empty set after
$d+2$ steps. Covering the successive layers in reverse order costs
at most $d+1$ in multiplicity per step. $\blacksquare$
