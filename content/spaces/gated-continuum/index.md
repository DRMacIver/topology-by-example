---
name: Gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Gated.Space
  module: TopologyByExample.Spaces.GatedContinuum
forms:
  subject: the gated continuum
references:
  - source: hart-van-mill-2025
    locator: Section 6, Question 42, p. 13
    note: The question about copies of βℕ in nondegenerate proper subcontinua.
---
## Definition

We choose a compact, connected, locally connected subspace of a cube of
weight at most continuum with three features. Its projection onto an
initial block is onto, it has a parametrisation by the cube reaching
every nonempty open set on a set with nonempty interior, and each
injective sequence has a subsequence on which every binary colouring
extends to a continuous interval-valued function.

Here is a construction giving such a space. Start with $I^{\mathbb R}$, where $I=[0,1]$. At each countable ordinal
adjoin a block of coordinates as described below. At limit ordinals take
the inverse limit under the coordinate projections. Take the final inverse limit at $\omega_1$.

### The tests

Let $X$ be the space obtained so far. Index its coordinates by the reals,
allowing repetitions. The next space consists of triples
$(x,s,z)\in X\times I^{\mathbb N}\times I^{\mathbb R}$. The auxiliary
coordinates $s$ are free. Each coordinate $z_j$ is subject to a test.

List all the following data, indexed by $j\in\mathbb R$.

* A projection $p:X\to I^{\mathbb N}$ given by a sequence of coordinates.
* Continuous functions $b_n:I^{\mathbb N}\to I$ with $b_n+b_m\le 1$
  whenever $n\ne m$.
* A sequence $s_n\to u$ in $I^{\mathbb N}$.

This list suffices because each continuous function is determined by
its values on a countable dense set. For the test at $j$, impose
$$
 z_j\ge b_n(p(x))g_{jn}(s)\quad(n\text{ even}),\qquad
 z_j\le 1-b_n(p(x))g_{jn}(s)\quad(n\text{ odd}).
$$
The continuous functions $g_{jn}$ take values in $I$ and satisfy
$g_{jn}(s_n)=1$. Thus a test can prescribe zeros and ones along a
sequence. The following choice of these functions preserves local
connectedness.

### The gates

Choose infinite sets $A_j\subseteq\mathbb N$ with pairwise finite
intersections, for example by coding the finite prefixes of distinct
binary sequences. For each test and each $i\in A_j$, choose the endpoint
$e_i$ of $I$ farther from $u_i$, taking $0$ in a tie. Put
$d_i(t)=|t-e_i|$ and let $h_i(t)$ be $6d_i(t)-1$ truncated to $I$.
Define $g_{jn}(s)$ as the minimum of $h_i(s_i)$ over
$i\in A_j$ with $i<n$ and $d_i((s_n)_i)>1/3$, taking the empty minimum
to be $1$.

For finitely many tests, one can choose one index from each $A_j$
outside all the others in this finite list, avoiding any prescribed
finite set of auxiliary coordinates. Moving those coordinates towards
their chosen endpoints can only decrease the listed gates. Moreover,
each chosen index occurs in every sufficiently late minimum for its
test, by convergence to $u$. Near the endpoints all these late gates
vanish.
