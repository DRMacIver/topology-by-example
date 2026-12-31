# Lipschitz self-maps of nonseparating plane continua

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Two partial obstructions.** This is an informal note.

Suppose K is a nonempty compact connected subset of the Euclidean plane and the complement of K in the plane is connected. Must every Lipschitz map from K into itself have a fixed point?

The metric is the ordinary Euclidean distance restricted to K. Lipschitz means that for some finite constant L we have d(f(x),f(y)) ≤ L d(x,y) for all x,y in K. There is no requirement that L be at most one.

## Review of the argument

The compactum carries the Euclidean metric. The Lipschitz constant can exceed one. This is a restricted version of [the plane fixed-point problem](../../../notes/open-problems-survey/catalogue.json) (TBE-OP-0004).

Both arguments use winding number. The first obtains a lower bound on the area of an outer neighbourhood by estimating detours of an enclosing polygon. The second studies successive failures of chain connectivity around nearby image points. An unresolved issue is whether the detours can be assigned to disjoint pieces of one approximating boundary. They might repeatedly use the same part of the boundary.

## Area of outer neighbourhoods

I cannot settle the question for arbitrary $K$. I obtain a quantitative necessary condition for a counterexample. Write $U_r=\{z:\operatorname{dist}(z,K)<r\}$ and let $|\cdot|$ denote planar area. My condition is

$$
\liminf_{r\downarrow0}\frac{|U_r\setminus K|}{r\log(1/r)}>0.
$$

In particular, if this lower limit is zero, every Lipschitz self-map has a fixed point. The argument uses the Lipschitz constant to control how far from $K$ an enclosing polygon needs to go to save a definite amount of length.

##### Enclosing polygons

Let $s(r)$ be the infimum of lengths of simple closed polygons $J\subset U_r$ containing $K$ in their bounded complementary component. Denote the closed disk bounded by such a polygon by $D_J$. Two preliminary facts will be useful.

1. For a universal constant $C$,

$$
s(r)\le C|U_r\setminus K|/r.
$$

Indeed, take every closed square of a grid of mesh $h=r/10$ meeting $K$, and enlarge each concentrically to side $4h/3$. The original squares form a connected union since each meets the connected set $K$ and together they cover it. Thus the enlarged squares have connected union of interiors. Their union lies in $U_r$ and contains $K$ in its interior. Its outer boundary is a simple polygon. To see why there are no pinches, opposite-facing parallel sides cannot lie on the same line since the center coordinates differ by integer multiples of $h$. Thus at any boundary vertex the occupied quadrants cannot be precisely two diagonally opposite quadrants. The boundary is consequently a disjoint union of simple polygons, with one outer polygon by connectedness.

For each enlarged square contributing to that polygon choose one boundary point on it. Every such point is at distance at least $h/6$ from $K$, because the union contains the open $h/6$-neighborhood of every original square used. The disks of radius $h/12$ about the chosen points lie in $U_r\setminus K$ and have bounded overlap, since each disk lies within distance $2h$ of its corresponding grid center. Hence at most $C_1|U_r\setminus K|/h^2$ enlarged squares contribute, each contributing length at most $16h/3$. This proves the estimate.

2. The disks $D_J$ are uniformly close to $K$ as $r\downarrow0$. Otherwise there are $r_n\to0$ and points $z_n\in D_{J_n}$ a fixed positive distance from $K$. The disks are bounded uniformly by a large ball containing all the polygons. Pass to a subsequence with $z_n\to z\notin K$. The open connected complement of $K$ contains a path from $z$ to outside that ball. This compact path stays a positive distance from $K$, so for large $n$ it and the short segment from $z_n$ to $z$ miss $J_n$, a contradiction.

##### A definite saving in length

Suppose $f$ is fixed-point-free. Extend it to an $M$-Lipschitz planar map $F$, with $M\ge1$, for example by extending the two coordinates separately by the McShane formula. Set $d=\min_{x\in K}|f(x)-x|>0$. By the second fact and continuity, for all sufficiently small $r$, every admissible polygon satisfies

$$
|F(z)-z|>d/2\quad(z\in D_J).
$$

Fix such an $r$, also small enough that $(2M+3)r<d/8$, and put $A=2M+3$. I claim

$$
s(Ar)\le s(r)-d/8.
$$

Fix an admissible $J$, write $D=D_J$, and consider any simple polygonal arc in $U_{Ar}$ of length at most $(2M+1)r$ with distinct endpoints on $J$ and all other points outside $D$. It gives a larger Jordan disk containing $D$ by replacing one of the two boundary subarcs between its endpoints. Indeed the arc cuts the exterior on the sphere into two disks, and the one containing infinity has the new polygon as boundary. If the removed subarc has length at least $d/4$, this saves at least $d/8$ and gives an admissible polygon at scale $Ar$.

Assume for contradiction that every such arc removes a subarc of length less than $d/4$. Parametrize $J$ once counterclockwise by $j:S^1\to J$, and set $p=F\circ j$. Since $F$K$\subset K$, each $p(t)$ lies within $Mr$ of $K$. Partition the circle into finitely many intervals on each of which the oscillation of $p$ is less than $r$. At each division point $t_i$, put $p_i=p(t_i)$. If $p_i\in D$, put $q_i=p_i$. Otherwise let $q_i$ be the first point of $D$ on a segment from $p_i$ to a nearest point of $K$.

Join $q_i,p_i,p_{i+1},q_{i+1}$ in order by segments. The path has length at most $(2M+1)r$ and lies in $U_{Ar}$. Replace every excursion outside $D$ by a path on $J$ of length less than $d/4$. This is possible because there are only finitely many excursions, and each with distinct endpoints contains a simple polygonal arc between them after loops are erased. Apply the assumption to that arc. For equal endpoints use a constant path.

Parametrizing the resulting paths on the respective intervals gives a continuous $g:S^1\to D$. Every original path point is within $(2M+1)r$ of $p_i$, and each replacement stays within $d/4$ of its starting point. Consequently

$$
|g(t)-p(t)|\le (2M+2)r+d/4 < d/2 .
$$

Thus $g-j$ and $p-j$ have the same winding number about zero by straight-line homotopy. The latter has winding number zero, because $F-\mathrm{id}$ avoids zero on $D$. The former has winding number one, because $g$ can be contracted to a constant in $D$ through maps into its interior at all positive homotopy times, using a homeomorphism with the closed unit disk. This contradiction proves that a saving exists for every $J$. Taking infima proves the claim.

Iterating until the radius reaches a fixed small threshold gives

$$
s(r)\ge \frac{d}{8\log A}\log(1/r)-O(1).
$$

Combining with the first estimate proves the necessary condition.

##### Scope and gap

For example, take the graph joining successive points $(e^{-n^2},(-1)^n)$, $n\ge1$, by segments and include its limit segment $\{0\}\times[-1,1]$. This continuum has connected complement since points off the graph can escape vertically, and it is not locally connected along the interior of the limit segment. Taking $N=\lceil\sqrt{\log(1/r)}\rceil$, the first $N$ segments have combined length $O(N)$, while the tail lies in a strip of width $r$ and height two. Its whole neighborhood has area $O(rN)$, so the criterion applies.

The unresolved issue is that simple connectedness of the enclosing disks and connectedness of the complement give no comparable upper bound on their required perimeters. For instance, in the same graph construction with abscissas $1/n$, there are of order $r^{-1/2}$ segments with disjoint horizontal ranges separated by more than $2r$ if one selects alternate segments up to a sufficiently small multiple of $r^{-1/2}$. Their neighborhoods already occupy area of order at least $\sqrt r$. The logarithmic estimate therefore leaves many continua untreated. I have neither a general contradiction nor a fixed-point-free example.

## A condition on chains

I have a necessary condition for a counterexample, but I do not settle the question. The condition concerns sequences of local failures of chain connectivity. The Lipschitz bound places a lower bound on their length.

Write an $s$-chain for a finite sequence of points of $K$ with successive distances strictly less than $s$. Suppose $f$ has no fixed point, let $m=\min_{x\in K}|f(x)-x|>0$, and put $a=m/8$. Fix any $q>\max(1,L)$. There is an $R>0$ such that for **every** $0<r<R$ one can find points $x_i,y_i\in K$ and radii $t_i$, with $0\le i<n$ for the points and $0\le i\le n$ for the radii, satisfying

* $t_0=r$, $r\le t_i\le R$ for $i<n$, and $t_n>R$.
* $|x_i-y_i|<2t_i$ and $t_{i+1}=\alpha |f(x_i)-f(y_i)|/2\le q t_i$ for a fixed $\alpha>1$ independent of $r$.
* $x_{i+1}$ is one of $f(x_i),f(y_i)$ whenever $i+1<n$.
* There is no $r$-chain from $f(x_i)$ to $f(y_i)$ in $K\cap B(f(x_i),a)$, nor in $K\cap B(f(y_i),a)$.

In particular $n>\log(R/r)/\log q$. Neither an isolated pair at a narrow gap nor an arbitrary long orbit of distinct points suffices for this condition. Each successive pair must begin at an image of the preceding pair, and each image pair is close in Euclidean distance but requires a detour of fixed minimum size when using steps of length less than $r$.

##### Proof

Extend $f$ continuously to a map $F$ of the plane to the plane, for instance by extending the two coordinates separately. There is an open neighborhood $V$ of $K$ on which $|F(z)-z|>m/2$. Choose $R>0$ so small that

1. the closed $R$-neighborhood of $K$, with all its bounded complementary components filled in, lies in $V$,
2. $|F(z)-f(x)|<a$ whenever $x\in K$ and $|z-x|\le R$,
3. $2LR<a$.

For the first choice, take a large closed disk containing the closed unit neighborhood of $K$ in its interior. Every point of that disk outside $V$ can be joined to the exterior of the disk by a path avoiding $K$, since its complement is open and connected. Each such compact path stays a positive distance from $K$, and the same escape is available for all sufficiently nearby starting points by adding a short segment. A finite subcover of the compact set outside $V$ in the disk gives a uniform positive distance. The second choice follows from compactness and continuity.

Choose $1<\alpha<2$ with $\alpha L<q$ and choose $\beta$ with $1/\alpha<\beta<1$. Start with all balls of radius $r$ centered in $K$. In successive rounds keep all old balls and apply the following rule to all pairs of old open balls $B(x,t),B(y,u)$ that intersect. If the image points can be connected by an $r$-chain in either of the two indicated $a$-balls, do nothing. Otherwise add balls at both $f(x)$ and $f(y)$ of radius
$$
v=\alpha |f(x)-f(y)|/2.
$$
All added radii are at least $r$ by convention if necessary, taking $\max(r,v)$ in this rule. An addition of radius $r$ merely repeats an initial ball.

I claim a radius exceeding $R$ must occur in a finite round. Suppose otherwise. Let $U$ be the union of all the balls over all finite rounds, and let $W$ be the union of the same balls after multiplying each radius by $\beta$. For every pair of intersecting original balls in this collection, their center images can be joined in $W$ by a path staying within distance $a$ of at least one of the two images. Indeed, an available chain gives the polygonal path along its successive segments, each covered by the initial shrunken balls since $\beta>1/2$. If no chain exists, the two added shrunken balls cover the segment between the images since $\alpha\beta>1$. That segment has length at most $2LR<a$. Both original balls occur together in some finite round, so this assertion applies to every such pair.

There exists a closed Jordan disk $D$ containing $W$ in its interior with $\partial D\subset U$ and $D\subset V$. Here are details of this approximation. Every point of $W$ has distance at least $(1-\beta)r$ from the complement of $U$, so $\overline W$ is compact in $U$. Cover it by finitely many of the original balls, keeping only balls meeting $\overline W$. The union is connected since $W$ is connected (all shrunken balls meet the connected set $K$ of their centers). Shrink these finitely many radii slightly while retaining the cover and connectedness, and choose them in general position so that no two circles are tangent and no three have a common point, discarding duplicate centers except for the largest ball. This is possible by compactness, preservation of finitely many strict overlaps, and successively avoiding finitely many forbidden radii. The outer boundary of this connected finite union is a Jordan curve, since at any boundary intersection of two circles just two exterior boundary arcs meet, and elsewhere the boundary consists of single arcs or circles. The simple closed boundary curves are disjoint and connectedness of the union gives just one outermost one. Take the disk bounded by it. Its boundary is in $U$ by strict shrinking, and it lies in $V$ by choice 1.

Subdivide $\partial D$ into finitely many successive arcs each contained in an original ball and label each arc by that ball's center. At each vertex the two corresponding original balls intersect, so the two center images are joined by the path in $W$ just constructed. Make a continuous map $g:\partial D\to W$ equal to the center image on the middle of each arc and traversing the indicated path in a sufficiently short interval around each vertex. Take these intervals disjoint and inside the intersections of the corresponding two balls. Then $|g(z)-F(z)|<2a$ throughout $\partial D$, by choice 2 and the path bound.

Now $F(z)-z$ on $\partial D$ has winding number zero about the origin since it extends without zeros over $D$. The straight homotopy of $F$ to $g$ on the boundary preserves this winding number since $2a<m/2$. But $g$ maps into the interior of $D$, where it is homotopic to a constant, so $g(z)-z$ has winding number one for the positive boundary orientation. This contradiction proves the claim.

Stop at the first round with a radius exceeding $R$. Trace that ball back to its generating pair, choosing the larger-radius parent as the predecessor, with ties arbitrary. Repeat backwards until reaching radius $r$, always using the first round of appearance of a ball so that the argument terminates. In forward order call the predecessor at each step $B(x_i,t_i)$ and the other parent $B(y_i,u_i)$, where $u_i\le t_i$. The balls intersect, giving $|x_i-y_i|<2t_i$. Each child has radius strictly above $r$ so its radius is precisely $\alpha |f(x_i)-f(y_i)|/2\le q t_i$. The chosen chain of parents gives exactly the other conditions asserted.

##### Consequences and limitation

For example, the argument excludes fixed-point-free maps if every forward orbit meets a point where $K$ is locally connected. Indeed take $R$ tending to zero and $r$ tending to zero sufficiently faster that $n$ tends to infinity. Pass to a subsequence with $x_0$ tending to $p\in K$. For each fixed $i$, the two input points tend to $f^i(p)$ by induction, since their mutual distances are at most $2R$ and the next center is one of their images. Thus both output points tend to $f^{i+1}(p)$. A connected neighborhood of this limit of diameter less than $a$ would contain both output points eventually and admits chains at every positive scale between any two of its points, a contradiction. Hence the entire forward orbit of $f(p)$ consists of points of failure of local connectedness.

The last consequence alone gives no contradiction for a continuum that is nowhere locally connected. The quantitative condition permits growth of widths by a bounded factor over arbitrarily many steps, and the preceding argument supplies no upper bound on how many such steps a nonseparating plane continuum can support. I have neither ruled out that behavior nor constructed a fixed-point-free map satisfying the question.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
