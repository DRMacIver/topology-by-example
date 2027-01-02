---
name: 'Each increasing enumeration in a family omitting intervals occurs at most countably often'
kind: general
status: lean
lean: TopologyByExample.Alpha.OmitsIntervals.countable_fibre
---
## Statement

Let $(x_i)_{i\in I}$ be strictly increasing functions
$\mathbb N\to\mathbb N$ forming a family that
[omits intervals](alpha-interval-lower.md).
For every $i\in I$ the set $\{j\in I\mid x_j=x_i\}$ is countable.

## Proof

Use $z=x_i$ in the [lower bound theorem](alpha-interval-lower.md).
The resulting $t$ exceeds $x_i$ infinitely often, yet
$t\le^*x_j$ for all but countably many $j$. Every $j$ with
$x_j=x_i$ must be among those exceptions. $\blacksquare$

## Passing to distinct functions

If $|I|=\aleph_2$ there are $\aleph_2$ distinct functions, since
$\aleph_1$ countable fibres could cover at most $\aleph_1$ indices.
Whenever the set of distinct functions is uncountable it is an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Indeed, for each sequence of intervals retain the same selected
intervals and take as exceptions the functions indexed by the
countable exceptional set. Every other function occurs at a
nonexceptional index. $\blacksquare$
