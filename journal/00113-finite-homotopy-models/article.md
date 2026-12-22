Place two incomparable points $a$ and $b$ above the chain of natural numbers. Let the open sets be the lower sets, those closed under moving downwards. How small a space can we retract onto while keeping $a$ and $b$ in place?

A continuous map fixing both marks must send $0$ to a common lower bound, so we need at least a third point. Sending every natural number to $0$ works. We can even deform the identity to this retraction while fixing all three points. Use the identity at time zero and the retraction at every positive time. This is continuous at zero because points move only downwards.

### Keeping the marks

An **Artinian space** is one in which every descending sequence of open sets stabilises. In any such space $X$, mark a finite set $D$. We can deform the identity to a retraction onto a finite subspace $S$ containing $D$. The marks stay fixed throughout. The extra points of $S$ may move during the homotopy.

For any mark $d$ we can now test on $S$ whether $X$ contracts to $d$ with $d$ held fixed. Follow the deformation by a contraction of $S$. In the other direction, restrict a contraction of $X$ to $S$ and follow it by the retraction. The same finite model preserves covering dimension.

The model keeps even marks with identical open neighbourhoods. If the opens distinguish every pair of marks, we can take a finite $T_0$ model. This includes the case of no marks.

### How the homotopy works

Use the convention that $x\leq y$ if every open neighbourhood of $y$ contains $x$. In an Artinian space each point has a least open neighbourhood, and the opens are precisely the lower sets. In the example the least neighbourhoods of $a$ and $b$ overlap on the whole chain. The overlap has no greatest point, but it is **directed**. Every finite subset has an upper bound there.

First identify points with the same open neighbourhoods. This gives a $T_0$ space in which $\leq$ is a partial order. Start with the least open neighbourhoods of the marks. We can add finitely many directed open sets so that each point $x$ belongs to a least member of the family.

Choose representatives in order of increasing inclusion. In each member choose a point dominating the marks it contains and the representatives of smaller members. Directedness lets us choose it outside those smaller members. Sending $x$ to the representative of its least member gives a retraction fixing the marks.

Refine the family repeatedly. Between successive retractions insert a third whose representatives dominate both sets of image points in each member of the earlier family. This makes neighbouring maps comparable pointwise.

After using an image point $y$, we refine the family so that every $x$ with $y\nleq x$ lies in a member missing $y$. At each $x$ the chosen least neighbourhoods decrease, so they eventually stabilise. Every later image of $x$ lies in that stable neighbourhood. It must therefore be below or equal to $x$, or a subsequent refinement would remove it. Even though the stage can vary with $x$, [Kukieła’s interpolation argument](https://arxiv.org/pdf/0901.2621#page=10) gives a homotopy to the identity.

Finally lift the homotopy to the original space, keeping each original mark fixed even if several merged in the first step. Continuity can be checked after identifying indistinguishable points in the target.

### The question about finite retracts

Schröder asked whether every finite subset of a poset lies in a finite order retract. [Kukieła and Schröder](https://link.springer.com/content/pdf/10.1007/s00012-012-0169-0.pdf#page=3) gave a counterexample with just two marks. They singled out posets without infinite antichains for further study. The homotopy theorem gives a positive answer when the poset is also well-founded. Such a poset is called a **well-partial-order**. Reversing all comparisons preserves order retractions, so the dual case follows too.

Now partition a poset into $A$ and $B$, where $A$ and the reverse of $B$ are well-partial-orders. How can retractions chosen separately on the two parts respect comparisons across the partition?

In the product of $A$ and the reverse of $B$, moving upwards means increasing $a$ and decreasing $b$ in the original order. Both $b\leq a$ and $a\nleq b$ persist under such a move. The product is itself a well-partial-order, so each condition is determined by finitely many pairs generating the corresponding upper set. We mark their coordinates and arrange that the retractions preserve and reflect comparisons from those marks. A comparison between points in opposite parts then holds exactly when it holds between their images.

This last conclusion concerns finite order retracts. The general question for posets without infinite antichains and the separate question about the fixed-point property both go beyond the argument.
