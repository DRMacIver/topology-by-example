Take two topological groups $G$ and $H$. Suppose every positive
finite power of either group has the same tightness. What can happen
when we take a product involving both?

The two groups can be chosen so that **one copy of each does more
than any finite number of copies of either alone**. All positive
finite pure powers have tightness $\mathfrak c^{++}$, while all finite
products involving both groups have tightness $\mathfrak c^{+++}$.
Both groups are Hausdorff and Boolean. Even the closure of every
countable set is compact.

## A whole list of thresholds

Tightness measures how many points of a set one might need to keep
to preserve a particular point of its closure. Adding another nonempty factor
to a product cannot lower its tightness. Fix a point in the extra
factor and the old space is still there as a subspace.

For a finite family of groups, record how many copies of each group
occur in a product. We can specify an arbitrary collection of nonzero
multiplicity vectors as long as increasing any entry keeps a vector
in the collection. There is a single family of groups for which the
finite products in this collection have the higher tightness and all
other finite products with at least one factor have the lower tightness.

With one group we recover the answer to TBE-OP-11254, raised
by Topology by Example in [the paper on tightness of squares](https://topologybyexample.com/journal/00046/).
We can set the first increase at the third power or at any other
prescribed power above the first. With several groups there can be
many incomparable minimal ways to reach the higher tightness.

## How the groups share information

Think of a letter as a table of bits. A copy of a group can report
one bit obtained by an additive rule from its own part of the table.
The goal is to distinguish every allowed letter from zero. Two
different letters are welcome to give identical reports.

Give each minimal multiplicity vector a block in the table. In the
part seen by group $i$, the block has as many bits as the vector
asks for copies of that group. A letter is allowed exactly when
each block contains a one somewhere across the groups.

* When we have enough copies to meet one of the minimal vectors,
  read its whole block. Some bit must be one.
* Otherwise, for each block there is a group with too few copies.
  In that part of the block some nonzero setting of the bits gives
  zero in every report of the group. Put those settings together
  and set all remaining bits to zero. Additivity ensures that the
  reports all stay zero.

This finite test determines tightness because of a
[strong colouring](https://topologybyexample.com/journal/00027/)
used to place letters in a matrix. When a letter can go undetected,
we use it to fill an entire tail of a column without altering the
reports of a prescribed point. The colouring then makes two points
agree on the columns tested by a neighbourhood. When every allowed
letter is detected, the rows themselves witness a closure that no
small subset preserves. To get the lower value exactly, we include
a Boolean cube of weight $\mathfrak c^{++}$ in each group. The cube
supplies the matching lower bound when a letter goes undetected.

For infinite products of these groups the number of coordinates contributes one
further lower bound. The exact answer is the larger of that number
and the supremum of the tightnesses of the finite subproducts.

## Counting overlaps between topologies

There is another way to count copies. Put several Hausdorff group
topologies on the same Boolean group. For each nonempty subset of the labels,
take the join of the selected topologies, meaning the coarsest topology
containing all of them. For the empty subset keep a common
first-countable group topology.

Now take a finite product of copies of the group, giving each copy
a join chosen from a nonempty subset of the labels. The multiplicity
of a label is the number of chosen subsets containing it. The same
upper set controls these products too.

The construction uses [eventually constant sequences](https://topologybyexample.com/journal/00090/).
Every topology sees all the terms, with each term treated as discrete.
It also observes specified coordinates of the eventual value. Finite
inspection of the terms leaves that value completely free. This makes
the map onto the selected coordinates open and gives an exact transfer
of tightness.
