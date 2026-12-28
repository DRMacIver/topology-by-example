# Two orbits on an indecomposable circle-like continuum

The positive answer to 1634 is recorded by P. Pyrih and B. Vejnar,
[Topology Appl. 160 (2013), 56–58](https://doi.org/10.1016/j.topol.2012.09.015).
See also the account of the two solutions on
[page 3 of Boroński, Gruenhage and Kozlowski](https://arxiv.org/abs/1412.8508).
I checked the bibliographic record and the latter discussion. The original
articles were unavailable. The construction below uses the earlier
[fibre interpolation argument](fibre-interpolation.md).

## An interval of terminal pseudo-arcs

Take the inverse limit $M$ of intervals $I=[0,1]$ under surjections $f_n$.
Write $p_{kn}$ for the map from stage $n$ to $k\le n$. Start with $d_0=1/4$.
Given $d=d_n$, take $0<r=d_{n+1}<d/8$ so small that points at distance
at most $16r$ map under every $p_{kn}$ to points less than $1/(n+1)$
apart. Set

$$
f_n(s) = \max(0,\min(1,s+d(2C(T(s))-1))).
$$

Here $T$ is an $r/2$-periodic cosine wave onto $I$ and $C$ is an
$r$-crooked surjection of $I$ onto itself. On every interval $[s,t]$,
a crooked map approaches $C(t)$ and then $C(s)$ to within $r$.
For $C$ use a normalised crooked walk of height $N$ with $4/N<r$.
Round each input down to a vertex, take the two return vertices of
the walk, and move the returned parameters into $[s,t]$ if necessary.
The return levels err by at most $2/N$ and rounding at each end costs
at most $1/N$. Crookedness survives precomposition with a continuous
interval map by the intermediate value theorem, reversing the traversal
when necessary.

The map $f_n$ moves points by at most $d$. For any $t$ it sends the
closed $r/2$-neighbourhood of $t$ onto a set containing the closed
$d/2$-neighbourhood of $t$, relative to $I$. Indeed $C\circ T$ takes all
values there. Given $a$, choose $b$ within $r/2$ of $t$ with $T(b)=T(a)$.
Then $|f_n(b)-f_n(a)|\le |a-t|+r/2$. On any interval of length at most
$4r$ the crooked return pair for $C\circ T$ works for $f_n$ to within
$6r$. After projection to any coordinate $k\le n$ the errors are less
than $1/(n+1)$.

Write $q(x)=\lim x_n$. Convergence is uniform and $|q(x)-x_n|\le 2d_n$.
All values within $d_n/2$ of $t$ occur as $x_n$ for some $x$ with
$q(x)=t$, by lifting successively within the corresponding half radius.
In particular the fibres are nondegenerate. Also $q$ is open. In a given
neighbourhood of $x$ prescribe just one coordinate $x_k$ to a small
tolerance. Choose $n\ge k$ with $1/(n+1)$ smaller than the tolerance.
When $|t-q(x)|<r$ choose $b$ as above for $a=x_{n+1}$. Lift $b$ to $y$
in the fibre at $t$. Then $|x_n-y_n|<4r$ and the $k$-th coordinates are
as close as required.

Each fibre is connected. Given $x,y$ in it and $z$ between $x_k$ and
$y_k$, lift $z$ at each later stage $n$ between $x_n$ and $y_n$ by the
intermediate value theorem. Extend these points to full threads. A
cluster point projects to $z$ at $k$ and has limit $t$. Thus every
coordinate image of the fibre is an interval, giving connectedness by
compactness. Projection to a sufficiently late coordinate gives fine
chains on $M$ and hence on its fibres.

The fibres are hereditarily indecomposable. Suppose two intersecting
subcontinua of one fibre have exclusive points $a,b$. At a fixed
coordinate $k$ we can separate each point from the opposite subcontinuum
by a positive gap, using compactness and increasing $k$ if necessary.
Choose $n\ge k$ with $1/(n+1)$ smaller than the gaps. The projections at
$n+1$ are overlapping intervals contained within $2r$ of $t$. Between
$a_{n+1}$ and $b_{n+1}$ find the two returns for $f_n$. The first lies
in the first interval or the second in the second interval, contradicting
the gaps at $k$.

Each fibre is terminal. A continuum crossing levels contains every
fibre at an interior level of its image. All sufficiently late coordinate
projections of the continuum contain the corresponding coordinates of
any point of that fibre, by uniform convergence and the intermediate
value theorem. Compactness gives membership. The end levels follow
by openness of $q$.

## Lifting interval homeomorphisms

Use two continuous partitions into nondegenerate terminal hereditarily
indecomposable fibres $F_b$ and $G_b$ on the same chainable compactum.
For $M$ take $F_b=q^{-1}(b)$ and $G_b=q^{-1}(g(b))$ for an increasing
homeomorphism $g$ of $I$. Corresponding fibres admit a homeomorphism
taking any given point to any other, by applying the prescribed chain
argument to the two spaces. We can prescribe one such homeomorphism on
a single fibre.

Here are the modifications to the interpolation proof. The neighbourhood
argument for chains works on pairs of compacta. In the switching argument
the smaller source continuum $K$ persists even though $M$ itself need
not be hereditarily indecomposable. On nearby source fibres choose
continua of the same Whitney value through nearby points, using the
intermediate continuum theorem. Compactness gives convergence to $K$
by nesting in the original fibre and uniqueness. The separating cut
requires only terminality. Keep the prescribed graph throughout by
choosing neighbourhoods of the union of each local graph with the
prescribed graph, using the prescribed map itself at the specified base
point. Each union is a continuous graph on a compact set, so admits
arbitrarily narrow neighbourhoods. Every join still contains the prescribed
graph. Apply the same procedure with both systems and the graphs reversed.
The limiting relation is single valued in both directions. It matches
corresponding parts since each section hits the right compact part at
every stage.

## The solenoidal construction

Take the dyadic solenoid $S$, written multiplicatively with coordinates
$s_n$ in the unit circle. Write $e(t)$ for the exponential of angle $2\pi t$
and $\rho(t)$ for the solenoid point with coordinates $e(t/2^n)$.
Take the compact space of pairs $(s,x)$ with $s_0=e(q(x))$. At each
$s$ with $s_0=1$ collapse the entire fibre to a point. Call the set of
these points the seam. Use the image in $S\times\mathbb R^{\mathbb N}$
under

$$
(s,x)\longmapsto (s,(t(1-t)x_n)_n),\qquad t=q(x).
$$

This realises the quotient as a compact metrizable space $X$.
Projection $p:X\to S$ has connected fibres, hence $X$ is connected.
Off the seam the second factor $x$ is recovered continuously, by
compactness on each closed band away from the seam.

The nondegenerate fibres remain terminal. Take a continuum $K$ meeting
one at a point $z$ and projecting to more than one point. Restrict $K$
around $z$ to a closed band $a\le t\le b$ inside $(0,1)$ with $z$ in
its interior. If $K$ extends outside the band, the component through
$z$ in the restriction reaches the boundary by boundary bumping.
Otherwise use $K$ itself. A connected subset of $S$ whose zeroth
projection misses a point maps injectively under that projection, by
the two branches of squaring. The subcontinuum in the band therefore
varies in height, and its projection into $M$ contains the whole fibre
through the given point. Injectivity on the solenoid image puts all
these points above the original solenoid point. Thus every continuum
projecting onto $S$ is $X$. Indecomposability follows from that of $S$.

A point off the seam belongs to a nondegenerate hereditarily
indecomposable continuum, its fibre. A seam point cannot. Otherwise
such a continuum would project to a nondegenerate subcontinuum of $S$.
This image contains an arc, since each nondegenerate proper subcontinuum
of $S$ is an arc and $S$ contains arcs. Its two halves lift to overlapping
incomparable subcontinua by connected fibres and terminality.

Translations by elements of $\ker(s\mapsto s_0)$ act transitively on
the seam. Given two points off the seam, choose a lifted homeomorphism
$h$ of $M$ with increasing base change $g$ taking the first
$M$-coordinate to the second. The map
$(s,x)\mapsto(s\,\rho(g(t)-t),h(x))$ descends to the quotient.
Compose with a kernel translation matching the first coordinates.
This gives exactly two orbits.

Finally for $n\ge1$ take $a_n(x)$ to be $x_n$ rescaled linearly from
$[2d_n,1-2d_n]$ to $[0,1]$ and clamped at the endpoints. This fixes the
two end levels of $q$, is surjective by connectedness, and converges
uniformly to $q$. Use the circle map

$$
(s,x)\longmapsto s_n e((a_n(x)-t)/2^n).
$$

It descends through the seam collapses. For a desired value $w$, take
$x$ with $e(a_n(x))=w^{2^n}$, then take $s$ with
$s_n=w/e((a_n(x)-t)/2^n)$. Its zeroth coordinate is as required.
For the mesh, pass to convergent subsequences of pairs with equal images
at levels tending to infinity. Raising the equal values to $2^{n-k}$
shows equality of the limiting solenoid coordinates at every fixed $k$.
At the seam this suffices. Otherwise both limiting heights agree and are
interior, so the values $a_n$ eventually agree since their exponentials
agree. The original coordinates $x_n$ then agree by strict increase on
the central interval, hence all earlier coordinates agree and the limits
coincide. Compactness gives uniformly shrinking fibres, proving
circle-likeness.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
