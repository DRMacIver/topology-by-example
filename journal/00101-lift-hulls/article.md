Suppose an open neighborhood $U$ of a point $x$ contains a compact
neighborhood $K$. If the opens in a family cover $U$, finitely many
already cover the interior of $K$.

**Can the finite subcover property itself force a compact neighborhood?**
In a core-compact space every open $U$ containing $x$ has a smaller
open neighborhood $V$ such that each open cover of $U$ has a finite
subfamily covering $V$. A possible reason for expecting a positive
answer is coherence. In a $T_1$ space it means that compact sets are
closed under binary intersection. For a countable or first-countable
coherent $T_1$ space, core-compactness does give local compactness.

The general answer is **no**. In our example every nonempty open set
is uncountable. Every compact set is countable, and even its arbitrary
subsets are compact. Coherence follows immediately.

### Lifting to a higher level

Think of a point as a tree. At its root it has a rational height
between zero and one. It can be a leaf, or it can have a sequence of
children with an ultrafilter on the indices. We can put a new root
above any such sequence of trees. This lets us build points to
serve as limits of ultrafilters.

To control where a limit can occur, take a countably infinite set
$A$ of points of height $q$. Start its hull with $A$ itself. Add a tree
with pairwise distinct children and a free root ultrafilter whenever,
on a set of indices in that ultrafilter, its children already belong to
the hull and have heights below a common bound strictly below the root
height. Continue until the hull is closed under this operation. The points added to $A$ have height strictly
greater than $q$.

We select countably infinite sets called generators and make their
hulls closed. They include all countably infinite sets of constant
height. In particular the hull of **each subset** of $A$ is closed.
Disjoint parts of $A$ have disjoint hulls. If a compact set contains
$A$, each ultrafilter on $A$ must have a limit there. Distinct
ultrafilters differ on some partition, so they force distinct limits.
There must be uncountably many points at higher levels. Applying
this argument also to sets approaching a supremum of heights rules
out even one infinite level in a compact set.

### Why maximality matters

The hard part is to make all subsets of a compact set compact.
Imagine a sequence in a compact set, none of whose terms is a
cluster point. First pass to a convergent subsequence whose heights
approach a level strictly from above. Call a generator active when
this subsequence visits its hull infinitely often. Partitions of the
generators allow a further subsequence which eventually lies in every
active hull.

Its range is precisely the kind of set we can add as another
generator. Choosing a maximal family at the outset shows that the
range must already belong to the chosen family, which is impossible inside a
compact set. Thus every sequence in a compact set clusters at one
of its own terms.

### The compact example

Adjoin a point with cofinite neighborhoods and keep the old space
open. Every set containing the extra point is compact. The intersection
of two compact sets either contains that point or lies in an old
compact set. This is where hereditary compactness pays off.

The article also varies the Baire property independently of
compactness. It answers the four $T_1$ questions TBE-OP-6162 through
TBE-OP-6165 from Topology by Example’s study of non-Hausdorff domain
theory and gives the corresponding examples with weaker separation.

