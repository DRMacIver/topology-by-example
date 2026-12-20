An ultrafilter can converge to two different points. Sometimes the
useful question is whether it also converges to a point **above both**,
in the sense of belonging to every open neighborhood of either one.

This matters for compactness. Suppose an ultrafilter contains two compact
sets. It has a limit in each. If the sets are saturated, meaning that
they contain everything above their points, a common upper limit lies in
both. Finding one for every such ultrafilter proves that the intersection
is compact. Spaces with this intersection property are called coherent.

### Testing a relation on the square

Fix a closed set $C$. Consider the pairs $(x,y)$ with a common upper
bound in $C$. Suppose that this relation is closed for every closed $C$.
Then it records a useful separation property. If every common upper bound
of $x,y$ lies in an open $O$, the two points admit open neighborhoods
whose intersection lies inside $O$. This is the weak Hausdorff condition
of Keimel and Lawson.

How can we verify closedness? For coherent well-filtered spaces, every
continuous map from a locally compact space into the square pulls this
relation back to a closed set. The proof intersects the saturations of
two images of the same compact neighborhood. It adapts an argument of
Zhengmao He using tails of sequences. Consequently, if maps from compact
Hausdorff spaces detect the closed sets of the square, every nonempty
ultrafilter limit set is directed. Under $T_0$ the space is then sober.

### Why a third coordinate helps

There is another way to use coherence when the ultrafilter omits its own
set of limits. Imagine an array of points in which **every row converges
to both $x$ and $y$**. Each new row can be made to miss neighborhoods of
a growing finite list of earlier entries. We need a sequence that passes
through rows with indices tending to infinity while retaining both limits.

The first two coordinates of a triple record the same entry of the
array. The third records a point chosen according to the row. When no
entry is above both limits, a subsequence of the first row provides
these extra points, converging to one of the two limits while staying
outside its upper set. Convergence in this third coordinate forces the
sequence to leave every bounded set of row numbers. The Fréchet–Urysohn
property of the cube supplies the sequence.

This gives local compactness for coherent core-compact $d$-spaces with
Fréchet–Urysohn cube, extending the first-countable argument of
[TBE-J-00068](https://topologybyexample.com/journal/00068/). It also gives Hausdorff separation for
semiregular coherent $T_1$ spaces with such a cube. Both conclusions apply
to $W$-spaces, where the neighborhood player in Gruenhage's game can
force convergence.

The exception for ultrafilters containing their limit sets is real.
In the [cofinite reals](../../content/spaces/cofinite-reals/index.md) a free ultrafilter
converges to every point. No two distinct points have a common upper
bound, although the space is coherent and the neighborhood player wins.
