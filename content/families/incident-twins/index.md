---
name: Incidence spaces over isolated Cantor twins
parameters: 'an ordered graph on the codes of the surviving pairs in a Cantor patch subspace with isolated twins'
conditions:
  - id: selective
    statement: '$K$ admits exact selections'
    lean: 'G.base.Selective'
  - id: many-isolated
    statement: '$K$ has $\mathfrak c$ isolated points'
    lean: 'G.base.ManyIsolated'
  - id: large-sample
    statement: 'some separable subspace of $K$ contains a discrete set of size $\mathfrak c$'
    lean: 'G.base.LargeSample'
  - id: few-edges
    statement: 'there are countably many edges or fewer'
    lean: 'Countable G.Edge'
  - id: many-edges
    statement: 'there are uncountably many edges'
    lean: '¬Countable G.Edge'
  - id: full
    statement: 'every ordered pair of distinct codes gives an edge'
    lean: 'G.Full'
  - id: star
    statement: 'the graph is a star directed from its centre'
    lean: 'G.IsStar'
  - id: sample
    statement: 'the edges are exactly those within a countable sample'
    lean: 'G.OnSample'
    implies: [few-edges]
    implies_proof: TopologyByExample.IncidentTwins.Graph.sample_edges G h_sample
  - id: few
    statement: '$A$ is countable'
    lean: 'G.base.extra.Countable'
    implies: [few-edges]
    implies_proof: TopologyByExample.IncidentTwins.Graph.small_edges G h_few
  - id: many
    statement: '$A$ is uncountable'
    lean: '¬G.base.extra.Countable'
  - id: countable
    statement: '$|A|=\aleph_0$'
    lean: '#G.base.extra = Cardinal.aleph0'
    implies: [few]
    implies_proof: TopologyByExample.IsolatedTwins.countable_of_size h_countable
  - id: first
    statement: '$|A|=\aleph_1$'
    lean: '#G.base.extra = Cardinal.aleph 1'
    implies: [many]
    implies_proof: TopologyByExample.IsolatedTwins.uncountable_of_first h_first
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: '#G.base.extra = 𝔠'
    implies: [many]
    implies_proof: TopologyByExample.IsolatedTwins.uncountable_of_full h_continuum
lean:
  binders: '(G : TopologyByExample.IncidentTwins.Graph)'
  space: TopologyByExample.IncidentTwins.Graph.Space G
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: an incidence space over isolated Cantor twins
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, §4 and Question 4.3, author copy p. 7'
    note: 'Definitions and the question about continuous Urysohn separation. The incidence construction addresses that question.'
---
## Definition

Start with a [Cantor patch subspace with isolated twins](../isolated-twin-deletions/index.md)
$K$. Its projection $p$ takes values in Cantor space $C=2^{\mathbb N}$.
Over $a\in A\subseteq C$ there are two isolated points $a_0,a_1$,
called *anchors*. Over each other code there is just its lower point.
Call $K$ *selective* if for each sequence $F_n\subseteq K$ with
$\bigcap_n\overline{p[F_n]}$ uncountable there are $x_n\in F_n$
converging in $K$ to a point $x$ with $p(x_n)\ne p(x)$ for all $n$.

Choose a relation on $A$ and take as edges $E$ its ordered pairs
$e=(a,b)$ with $a\ne b$. Both orientations may occur. The *level*
$\ell(e)$ is the first index at which $a$ and $b$ differ, starting
at zero. Adjoin to $K$ two isolated vertices $v(e,0),v(e,1)$ for
each edge. At $a_i$ use the tails
$$
 V(a,i,n)=\{a_i\}\cup
 \{v(e,i)\mid a\text{ is an endpoint of }e,\ \ell(e)\ge n\}.
$$
A set in the resulting space $X$ is open if its trace on $K$ is
open and for every anchor it contains, it contains a tail there.
Call an anchor *active* if every tail there contains a vertex.

In the *complete graph* both orientations of every pair occur.
In a *star* the relation consists of all pairs $(a,b)$ for one
fixed centre $a$ and $b\in A$. In a *sample graph* it is
$S\times S$ for a countable $S\subseteq A$ with no isolated points
and with uncountable closure in $C$.

## Description

Every $X$ has a [zero-set diagonal](results/zero-set.md) and is
[weakly continuously Urysohn](results/weak.md). A choice of
[cutoffs](results/cutoffs.md) on the graph gives continuous Urysohn
separation. For selective $K$ the condition is also necessary.
The [complete graph on continuum many codes](../../spaces/incident-twin-complete-large/index.md)
therefore separates the two notions.

Two [sequential closures](results/two-closures.md) suffice for
ordinary closure. Just one suffices precisely when
[the active anchors are closed in $K$](results/active.md).
Over a selective $K$ it is the [number of edges](results/extent.md)
that decides countable extent and the [number of anchor pairs](results/metrics.md)
that decides submetrizability.
