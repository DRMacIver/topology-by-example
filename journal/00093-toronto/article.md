## What can be lost by taking a subset?

Start with the natural numbers and declare every tail open, along with
the empty set. Choose any infinite subset and list its points in
increasing order as $a_0,a_1,\ldots$. Its nonempty open sets are
exactly the tails of this list, so $n\mapsto a_n$ is a homeomorphism
onto the subset.

A space with this property at its own cardinality is called **Toronto**.
A space is **weakly quasi-minimal** if each subset of the same size
contains some copy of the space. Now the copy may leave points over.
P. T. Matthews and T. B. M. McMaster asked in 1994 whether this extra
freedom makes a difference.

## Five choices become three

On a countably infinite set the answer is no. Ginsburg and Sands
showed that every infinite space contains a copy of at least one of
five spaces on the natural numbers. There are the discrete and
indiscrete topologies, the cofinite topology, the topology of tails
and the topology of initial segments. All five are Toronto. If the
original space is countably infinite and weakly quasi-minimal, it
embeds back into the selected copy. Its image must be homeomorphic to
the copy, which proves the classification.

Brian showed that at **every** infinite cardinal $\kappa$ there are
exactly three Toronto spaces failing $T_1$, up to homeomorphism.
Besides the indiscrete space there are the topologies of upper sets
and of lower sets on the least ordinal of size $\kappa$. One subtlety
arises at limit ordinals. How can we tell whether a tail beginning at
a limit is open? In the upper case, once we have identified the
specialization order with $\kappa$, restrict attention to the successor
ordinals. Every tail of this subspace is open. The tail starting at
$a+1$ is cut out by the complement of the closure of $\{a\}$ in
the whole space. There are still $\kappa$ points. The Toronto property transfers the answer
back to the whole order.

## Leaving points over

Now take a singular cardinal $\kappa$, for example $\aleph_\omega$,
the supremum of the first countably many infinite cardinals.
Partition a set of size $\kappa$ into infinite blocks of smaller sizes.
Use exactly $\operatorname{cf}(\kappa)$ blocks, the least number of
ordinals below $\kappa$ needed to have supremum $\kappa$. Give each
block the cofinite topology and make the blocks open.

No point is isolated. But keep just one point from the first block
and keep all the other blocks intact. The retained point is isolated,
and there are still $\kappa$ points. This space fails the Toronto test.

Why can we always fit a copy into a subset of size $\kappa$? Fix any
one source block. There are as many target blocks with enough retained
points for it as there were blocks to begin with. Otherwise those
large intersections together would be too small, by cofinality. The
remaining intersections would have a uniform bound below $\kappa$ on
their sizes, so their union would be too small as well. We can
therefore assign a different target to each block in turn.
Any injection within a block is an embedding for the cofinite
topologies. The resulting space is weakly quasi-minimal and $T_1$.

This answers the existence part of Matthews and McMaster’s question.
If we ask for examples failing $T_0$, the paper shows that the
singular cardinals are exactly the possible sizes. The questions of
Juris Steprāns in *Open Problems in Topology* about nondiscrete
Hausdorff Toronto spaces, at $\aleph_1$ (TBE-OP-0035) and in general
(TBE-OP-0359), remain outside this argument.
