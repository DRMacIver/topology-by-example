---
name: Lindelöf subspaces of finite products of completely regular functionally countable spaces are functionally countable
kind: general
concerns: {properties: [functionally-countable, completely-regular, lindelof]}
status: lean
lean: TopologyByExample.FunctionallyCountable.lindelof_induced
---
## Statement

Let $I$ be a finite set and let $Y_i$ for $i\in I$ be
[completely regular](../properties/completely-regular.md)
[functionally countable](../properties/functionally-countable.md) spaces.
If $X$ is a [Lindelöf](../properties/lindelof.md) space whose topology is
induced by a map $f:X\to\prod_{i\in I}Y_i$, then $X$ is functionally
countable. In particular, every Lindelöf subspace of
$\prod_{i\in I}Y_i$ is functionally countable.

## Proof

Let $g:X\to\mathbb R$ be continuous. If $X$ is empty, so is the
range of $g$. Otherwise argue as follows.
For every $x\in X$ and positive integer $n$, choose a basic
open rectangle about $f(x)$ whose preimage lies in
$\{y:|g(y)-g(x)|<1/(2n)\}$. On each factor choose a continuous
function $h_{n,x,i}:Y_i\to[0,1]$ equal to zero at $f(x)_i$
and one off the corresponding open set. The conditions
$h_{n,x,i}(f(y)_i)\ne1$ for all $i$ define an open neighbourhood
of $x$ inside the preimage.

For each $n$ choose countably many such neighbourhoods
covering $X$. In each factor the list of the chosen test
functions gives a continuous map to a countable product of
intervals. Its range is [countable](functionally-countable-metrizable-images.md).
There are only finitely many factors, so the combined list
has countable range.

If two points have identical lists of test values, then for
each $n$ they lie together in one of the chosen neighbourhoods.
Their $g$-values differ by less than $1/n$ for every $n$ and
hence are equal. Thus $g$ has countable range. $\blacksquare$
