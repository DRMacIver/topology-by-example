## A countable set of meeting points

Take two connected subsets of a space, each with at least two points. Suppose
that they always meet, and that one can always find a point of intersection
on the same countable list. Can we choose the same entry for every pair?

Such an entry would be a *dispersion point*. Removing it would leave
no connected set with two or more points. In the complete metric space
constructed here, every finite deletion leaves the space connected.
The list itself is a closed discrete set. Its points are a unit apart,
yet every nondegenerate connected set meets it.

The intersection property makes this connected space *biconnected*. It
cannot be partitioned into two nondegenerate connected sets. In his 2016
dissertation David Lipham asked whether a completely metrizable biconnected
space could lack a dispersion point (TBE-OP-1186). The construction answers
yes in ZFC.

## Counting the cost of a separator

The main difficulty occurs before we choose a complete metric. We first
need a planar set with a countable dense subset $D$. Any two nondegenerate
connected subsets must meet in $D$. To achieve this we prescribe a separator
for each red and blue colouring of $D$. It will meet the planar set only
in points of one colour. If two nondegenerate connected sets missed each
other on $D$, we could give their traces opposite colours. Each is dense
in the surrounding continuum and hence has to cross the separator,
making the prescribed colour impossible for one of them.

To keep the planar set connected, whenever both colours occur we also
need a common limit of the two colours. It may already be in $D$. If it
lies outside $D$ it must avoid all earlier separators. How can we be sure
that the points still available contain a common limit? We first prove that the available set is connected.
Since the surviving points of $D$ are dense there, the closures of the
two colours cover this set and must meet in it.

To prove this connectedness it suffices to meet each continuum that
separates the surrounding space. In the
[earlier construction](https://topologybyexample.com/journal/00002/)
the continuum hypothesis made avoidance of earlier choices a countable
problem. Without it there might already be uncountably many such choices.

Our separating graphs come from branches of one countable tree of compact
sets. Away from $D$ a point on a branch has a code, the list of tree nodes
containing it. Within the window of a given graph, this code identifies
membership in the graph. In the key case, a piece of the separating
continuum extends across a range of longitudes. We choose continuum many
longitudes and a point over each, arranging that each earlier graph
contains at most one of these points. Each earlier stage used two graphs
and also excluded one *composant* outside $D$. Two points are in the
same composant if some proper compact connected subset of the ambient
continuum contains them both. Our candidates are in distinct composants.
An earlier stage therefore rules out at most three of them. Some candidate
survives because there have been fewer than continuum many stages.

## Where separability is lost

The planar set remains connected after every finite deletion. It is
separable and admits no compatible complete metric. We use its Cantor
subsets to attach complete pieces along a common copy of $D$, now discrete.
Each piece is totally disconnected. Together the pieces prevent every
nonconstant continuous two-colouring of the resulting space, even after
finitely many points are removed.

A separable subspace meets only countably many pieces off the common set.
Its image in the plane therefore lies in a countable union of compact sets
inside the planar example. The paper proves a general criterion that turns
this observation into a sharp restriction on the example. Every separable
subspace is totally disconnected.

In §7 of his [2018 paper](https://arxiv.org/abs/1608.00292), Lipham asks
whether every **separable** completely metrizable biconnected space has a
dispersion point. A negative answer would give a nondegenerate Polish
counterexample (TBE-OP-0169). This remains open in ZFC.
