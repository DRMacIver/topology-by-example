Place two incomparable points $a$ and $b$ above the chain of natural numbers, with the lower sets (those closed under moving downwards) as open sets. Any continuous retraction of this space that fixes both $a$ and $b$ must preserve the order, so it must send $0$ to a common lower bound and therefore cannot have image $\{a, b\}$ alone. Adjoining the single point $0$ suffices: sending every natural number to $0$ while fixing $a$ and $b$ defines a continuous retraction, and applying the identity at time $0$ and this retraction at every positive time gives a continuous homotopy fixing $\{0, a, b\}$ throughout, because points move only downwards.

### Keeping the marks

An **Artinian space** is one in which every descending sequence of open sets stabilises. In any such space $X$, any finite subset $D$ of marked points can be kept fixed while deforming the identity map into a retraction onto a finite subspace $S$ containing $D$; the extra points of $S$ may move during the homotopy, while every mark stays fixed throughout.

For any mark $d$, one can therefore test on the finite model $S$ whether $X$ contracts to $d$ with $d$ held fixed, either by following the deformation with a contraction of $S$ or by restricting a contraction of $X$ to $S$ and composing with the retraction. The same finite model preserves covering dimension, retains marks even when distinct marks share all open neighbourhoods, and can be taken to be $T_0$ whenever the open sets distinguish every pair of marks (including when $D$ is empty).

### How the homotopy works

Using the convention that $x\leq y$ if every open neighbourhood of $y$ contains $x$, every point in an Artinian space has a least open neighbourhood, and the open sets are precisely the lower sets. In the opening example, the least neighbourhoods of $a$ and $b$ overlap along the whole chain; although this overlap has no greatest element, it is **directed** in the sense that every finite subset has an upper bound inside it.

We first identify points sharing the same open neighbourhoods to obtain a $T_0$ space in which $\leq$ is a partial order. Starting from the least open neighbourhoods of the marks, we adjoin finitely many directed open sets so that every point $x$ belongs to a least member of the resulting family.

Next, we choose representatives in order of increasing inclusion: in each member we pick a point dominating both the marks it contains and the representatives of strictly smaller members, using directedness to avoid those smaller members. Sending each $x$ to the representative of its least member then defines a retraction fixing every mark.

To pass from a single retraction to a homotopy, we refine the family repeatedly. Between successive retractions we insert an intermediate retraction whose representatives dominate both earlier image points inside each member of the earlier family, making neighbouring maps comparable pointwise.

After using an image point $y$, we also refine the family so that every $x$ with $y\nleq x$ lies in a member missing $y$. At each $x$, the chosen least neighbourhoods shrink and eventually stabilise, trapping all later images of $x$ inside that stable neighbourhood and therefore below or equal to $x$, since any strict failure would have been removed by a subsequent refinement. Even though the stabilisation stage depends on $x$, [Kukieła’s interpolation argument](https://arxiv.org/pdf/0901.2621#page=10) yields a continuous homotopy to the identity.

Finally, lifting the retraction and homotopy back to the original space preserves all marks—even when distinct marks were merged in the $T_0$ quotient—with continuity verified in the quotient target.

### The question about finite retracts

Schröder asked whether every finite subset of a poset lies in a finite order retract, and [Kukieła and Schröder](https://link.springer.com/content/pdf/10.1007/s00012-012-0169-0.pdf#page=3) gave a counterexample with two marks while singling out posets without infinite antichains for further study. The homotopy theorem gives an affirmative answer whenever the poset is also well-founded—that is, a **well-partial-order**—and reversing the order establishes the dual case as well.

When a poset partitions into a well-partial-order $A$ and the dual $B$ of a well-partial-order, coordinating retractions chosen separately on the two parts requires controlling comparisons across the partition.

In the product of $A$ with the dual of $B$, moving upwards increases the $A$-coordinate and decreases the $B$-coordinate in the original order, preserving both $b\leq a$ and $a\nleq b$. Since that product is again a well-partial-order, each condition is determined by finitely many minimal pairs generating the corresponding upper set; marking their coordinates ensures that the two retractions preserve and reflect cross-comparisons and therefore assemble into a single finite order retract.

This last conclusion addresses finite order retracts, whereas both the full problem for posets without infinite antichains and the separate fixed-point question lie beyond the present argument.
