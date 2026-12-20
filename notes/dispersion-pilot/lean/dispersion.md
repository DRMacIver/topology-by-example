# A family with a countable dispersion set

This informal family gives 3,392 assignments in ZFC. All have $D$ true and both arc signs $A,l$ false. Here are [the coordinate names](properties.json). The procedure below gives a recipe for each, including the combinations with fixed points.

## Combining the pieces

Always include the Sierpiński space. When a cut point is requested, join the finitely many factors to a new hub by individual intervals at closed points. Otherwise use a disjoint sum with two extra unit intervals, and in this case request $F$ false. The [bridge and sum arguments](bridges.md) show that the thirteen underlying coordinates are conjunctions of the signs on the factors. For bridges the same holds for $A,F$. The Sierpiński factor forces both negative arc signs via its comparable points. For sums the extra components force all three controls false.

All the pieces below have $D$. The columns give every failure among the thirteen underlying coordinates and $F$. The other two controls $A,C$ are handled by the assembly. The disconnected factor, the discrete naturals, is used only for sums. All connected pieces have closed points. Choose any such point, for instance a minimal element in an upper-set poset or the new point of an open extension.

| When to include | Piece | Failures |
|---|---|---|
| Always | Sierpiński space | $l$ |
| $\neg a$ | Countable weak star | $a$ |
| $\neg b$ | Open extension of the rationals | $b,l$ |
| $\neg p$ | Open extension of a discrete set of size $\aleph_1$ | $p,l$ |
| $\neg z$ | Open extension of the RSW space | $z,l$ |
| $\neg w$ | Open extension of the strong ultrafilter space | $w,l$ |
| $\neg s$ | Closed extension of the discrete naturals | $s,c,l$ |
| $\neg c$ | Two incomparable minima under a common maximum | $c,l$ |
| $\neg t$ | Face poset of a triangulated five-sheet presentation complex | $t,c,l$ |
| $\neg F$ | Closed half-line | $F$ |
| $\neg h\land F$ | Disc face space | $h,c,l$ |
| $\neg h\land\neg F$ | Circle | $h,F$ |

Use the next table to obtain the indicated homology and semilocal signs.

| Request | Additional piece | Failures |
|---|---|---|
| $m,g$ | None | |
| $\neg m,g$ | Closed topologist's sine curve | $m,l$ |
| $\neg m,\neg g$ | Shrinking bouquet of closed sine curves | $m,g,l$ |
| $m,\neg g,\neg F,C,\neg c$ | Double suspension poset | $g,c,l,F$ |
| $m,\neg g,\neg F,C,c,\neg h$ | Locally finite chain of circles | $g,h,F$ |
| $m,\neg g,\neg F,\neg C$ | Discrete naturals | $g,F$ |

Skip any unavailable choice and any choice whose failures contradict a requested positive. Equivalently, in addition to $D,\neg A,\neg l$ impose the following **recipe conditions**, with no claim of necessity for actual spaces.

* $F\Rightarrow C$.
* $c\Rightarrow s\land t\land (h\lor\neg F)$.
* $m\land\neg g\Rightarrow\neg F\land\neg(c\land C\land h)$.

To count by hand, $a,b,p,z,w$ give a factor of 32. For $\neg c$ there are eight choices of $s,t,h$. The pairs $(F,C)=(0,0),(0,1),(1,1)$ give respectively 4, 4 and 3 choices of $m,g$. This contributes $32\cdot 8\cdot 11=2,816$. For $c$ fix $s,t$ true. The same three pairs give 8, 7 and 3 choices of $h,m,g$, respectively. This contributes 576 more.

## Why the signs hold

The half-line and circle are ordinary one-dimensional metric examples. Translation and rotation witness $\neg F$. The countable weak star has a countable dispersion set by removing the vertex and a countable dense subset in each arm. It contracts by scaling, is regular Lindelöf and has a base of size at most the continuum by independent choices at the vertex. It fails $a$ by one sequence per arm and has the fixed-point property by projection onto the arm containing the image of the vertex if that vertex moves. The open arms give the Baire and countable $\pi$-base tests. The same elementary sign checks for the interval, discrete naturals and Sierpiński space use the definitions.

### Open and closed extensions

An [open extension](https://github.com/DRMacIver/topology-by-example/blob/a179c3cefc23640f03abccffb0443e9448580255/content/operators/open-extension.md) adds a bottom point whose only neighbourhood is the whole space. It contracts by jumping to that point at the end, and every cover contains the whole space. A continuous self-map preserves the specialization order. If the bottom is moved to an old point, this point must itself be fixed since the old points form a $T_1$ antichain. All the inputs used here are totally disconnected, so deletion of the bottom suffices. They form dense open subspaces, giving the Baire and $\pi$-base tests. Adding the bottom preserves $a$ since any countably infinite set converges there. Countable dimension and the weight bound are tested on the old part by adding a singleton or a single extra open.

* The rationals are countable, crowded and meagre. The discrete uncountable example needs one $\pi$-basic set per point.
* The [Rubin–Schori–Walsh space](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255/content/spaces/rsw-space) used by the project is totally separated, Polish and fails weak infinite dimensionality. By the project's [countable dimension implication](https://github.com/DRMacIver/topology-by-example/blob/a179c3cefc23640f03abccffb0443e9448580255/content/theorems/countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md) it fails $z$.
* In the [strong ultrafilter space](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255/content/spaces/strong-ultrafilter), isolated naturals are open dense. The remaining points are all free ultrafilters $u$ on the naturals with basic neighbourhoods $\{u\}\cup B$ for $B\in u$. They constitute a discrete subspace of size $2^{\mathfrak c}$. For the cardinality, on the countable set of pairs $(n,E)$ with $E\subseteq 2^n$ take the continuum many sets indexed by binary reals $r$, defined by $r|_n\in E$. All finite Boolean patterns on distinct indices occur infinitely often. Each complete choice of signs extends, together with the cofinite filter, to a different free ultrafilter. This proves the failure of $w$. There are no countably infinite converging sets, since a proposed infinite trace on the naturals can be split into two infinite pieces and an ultrafilter neighbourhood avoids one of them. The space is a union of two discrete subspaces and is totally separated by the usual clopens $B\cup\{u:B\in u\}$.
* A **closed extension of discrete naturals** adds instead a common top point belonging to every nonempty open set, itself open. It contracts and has the fixed-point property by the dual order argument. It is countable and first countable, with a dense open singleton. The cover by the pairs consisting of one natural and the top has no finite subcover. All nonempty opens intersect at the top, so star-finiteness would force finiteness. The top can never be covered uniquely by a refinement. The finite three-point upper fork has the same subparacompactness obstruction and is compact. Both have closed minimal points.

### Face posets

Give posets the upper-set topology. We use the standard McCord weak homotopy equivalence between an Alexandrov $T_0$ space and the realization of its order complex, including its consequence for singular homology. In the face-poset case the order complex is the barycentric subdivision. These posets are locally contractible by the least elements of principal opens. Countable posets here are countable-dimensional, have countable bases, have $D$ and satisfy $a$ by first countability. Maximal elements form a dense open discrete subset in the bounded-height examples, giving Baireness. Two incomparable minima with a common upper bound obstruct subparacompactness. Use the cover by principal opens of all minima. Every refinement needs distinct opens covering the two minima, hence double coverage at that upper bound. Finitely many minima give compactness.

For $\neg t$ take the nonempty faces of a finite triangulation of the [acyclic five-sheet presentation complex](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255/content/spaces/five-sheet-presentation). Equivalently use a finite simplicial complex of its homotopy type via simplicial approximation of the attaching map and a mapping cylinder. The group has a nontrivial element of finite order while all positive integral homology vanishes. Any monotone self-map acts on the finite order complex. Its realization has Lefschetz number one, so fixes a point. The support chain of that point is mapped onto itself. An order-preserving surjection of a finite chain fixes all its elements. Thus the poset has the fixed-point property. This simultaneously realizes $D,F,h,\neg t$.

For $\neg h,F$ use the project's [disc face space](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255/content/spaces/disc-face-space), including its fixed-point proof and fundamental group calculation $\mathbb Z$. Finite total homology follows from its finite order complex.

For the **double suspension poset** start with a countably infinite antichain. Twice successively put two new incomparable elements below all existing points. The order complex is the double suspension of the discrete set. It is simply connected with infinite-rank second homology by van Kampen and the suspension isomorphism. Swapping the two points at each added level and permuting the original antichain without fixed points gives the negative fixed-point sign.

### Sine curves and the infinite graph

Use the [closed topologist's sine curve](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255/content/spaces/closed-topologists-sine-curve) and its recorded fixed-point property. Its limit segment and graph are the two path components. Take the bouquet at a point in the limit segment, with compatible metrics of diameters tending to zero and distance through the common vertex between petals. The bouquet is compact metric. It has the fixed-point property by projecting to the petal containing the image of the vertex if the vertex moves. Each graph remains a separate path component by the individual retractions. The remaining component is a shrinking star of intervals, contractible by scaling. Thus all path components are contractible, and $H_0$ distinguishes one curve from the bouquet. Neighbourhoods at a limit-segment point meet both path components in that curve, ruling out semilocal contractibility. Each curve has $D$ by deleting graph points over rational abscissas and a countable dense subset of the vertical segment. Project a connected subset to the horizontal axis to see this. Include the bouquet vertex in the deletions. Countable dimension follows from planar charts and countable unions.

For the chain of circles use a ray with one circle attached at each positive integer. It is a locally finite countable graph, locally compact, second countable and metrizable. Its fundamental group is free of countably infinite rank. A circle retract rules out $F$, and the vertices and a countable dense set per edge give $D$. It is strongly paracompact by regular Lindelöfness, and subparacompact by metrizability.

This exploratory note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
