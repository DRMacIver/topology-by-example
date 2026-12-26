# Homogeneous contractible curves

The negative resolution of TBE-OP-5499 and its stronger form are verified in
[HomogeneousCurves](../../../lean/TopologyByExample/Theorems/HomogeneousCurves.lean)
and its imports. The exact catalogue statement is discharged
[separately](../../../lean/TopologyByExample/OpenProblems/Resolved/HomogeneousCurvesLine.lean).
This note records the original metric argument and the refinements used in the
formal proof.

Let $X$ be a nondegenerate homogeneous separable metrizable Baire space with a
contraction $H$ to a point. Suppose the intersection of any two subcontinua is
connected whenever nonempty. This holds in covering dimension at most one by
the circle-valued extension argument in ContractibleCurveFixedPoints. Here a
subcontinuum may be a singleton. In particular every two points have a unique
arc $[x,y]$, obtained by extracting an arc from a path. It lies in every
subcontinuum containing the two points, by intersecting with that subcontinuum.
Use compact connected sets here. An arbitrary connected set need not contain
the arc. We have $[x,z]\subseteq[x,y]\cup[y,z]$, and if $t\in[x,y]$, then
$[x,t]\cap[t,y]=\{t\}$.

## Detecting detours

Write $K(x)=H(I\times\{x\})$. It is compact and varies upper semicontinuously
by the tube lemma. In particular $[x,y]\subseteq K(x)\cup K(y)$.

The arcs vary lower semicontinuously as a function of both endpoints.
Indeed, if $[x,y]$ meets an open set $U$ but neither endpoint belongs to $U$,
then $x,y$ lie in different components of
$(K(x)\cup K(y))\setminus U$. Otherwise the component would contain the arc.
In this compact space distinct components can be separated by a clopen
partition. Enlarge the two compact parts to disjoint open sets in $X$. For
all sufficiently small changes of the endpoints, the two tracks lie in the union
of these open sets and $U$, and the endpoints stay on opposite sides. Every
arc between them therefore meets $U$. The case of an endpoint in $U$ is direct.

Put
$$D(x)=\bigcap_{V\ni x}\overline{\bigcup_{y\in V}[x,y]}.$$
This set is invariant under homeomorphisms and lies in $K(x)$. If $D(x)=\{x\}$,
then all arcs from $x$ to sufficiently close points stay in any prescribed
neighbourhood of $x$. Otherwise the compact set $K(x)$ outside a smaller open
neighbourhood can be covered by finitely many open sets avoided by all such
arcs. The upper bound by tracks gives the contradiction. If this holds for all
$x$, the unions of these arcs give a basis of connected neighbourhoods.

Fix $o\in X$. There is a point $p$ with $D(p)\subseteq[p,o]$. For each set
$U$ in a countable base the set of $x$ such that $[x,o]$ meets $U$ is open.
Choose $p$ off all their boundaries, by the Baire theorem. If $z$ is outside
$[p,o]$, choose a basic neighbourhood $U$ of $z$ disjoint from that compact
arc. For $y$ near $p$, the arc $[y,o]$ still misses $U$, hence so does $[p,y]$.
Homogeneity now gives for every $x$ a point $b$ with $D(x)\subseteq[x,b]$.
We can take $b$ in $D(x)$ by taking its last point along the arc. This exists
by compactness of the closed subset of the parameter interval containing zero.

## The direction cannot reverse

If $z\in D(x)$ and $t\in(x,z)$, then $z\in D(t)$. Given neighbourhoods $U$
of $t$ and $V$ of $z$, take them open with $t\notin V$. By lower semicontinuity
all arcs joining points close to $x,z$ meet $U$. Choose $y$ close to $x$ and
$w\in[x,y]\cap V$ close to $z$. Both $[x,w]$ and $[y,w]$ meet $U$. For
$a=x$ or $a=y$ we have $w\in[t,a]$ by the triangle inclusion. Take $s\in[a,w]\cap U$.
Then $w\in[t,s]$ by the ordering along $[t,a]$.

Consequently for $u\in D(z)$, the arcs $[z,u]$ and $[x,z]$ meet only at $z$.
If another point were in this intersection, take $t$ strictly between that
point and $z$. Propagation in both directions puts both $u$ and $z$ in
$D(t)$. This is impossible since $D(t)$ lies on an arc with initial point
$t$, whereas $t$ is strictly between $u$ and $z$.

## Two open sets witnessing a cut

Suppose that some $D(p)$ is nondegenerate, hence all are. Choose the last
point $z$ of $D(p)$, then $x\in D(z)\setminus\{z\}$ and
$q\in D(x)\setminus\{x\}$. By no reversal, the segments $[p,z],[z,x],[x,q]$
concatenate without backtracking. In particular $x\notin D(p)$, $x\notin D(q)$,
and $x\in[p,q]$. There are neighbourhoods of $p,q$ such that all arcs from
their centres to points in the respective neighbourhoods omit $x$. The triangle
inclusion puts $x$ on every arc from the first neighbourhood to the second.

Homogeneity gives such a pair of open sets for every $x$. Taking endpoints in
a fixed countable dense subset now covers $X$ by countably many compact arcs.
One has nonempty interior by Baire. An interior point has arbitrarily small
connected neighbourhoods by the interval parametrisation. By homogeneity $X$
is locally connected. This already suffices, as did the case of singleton
$D(x)$.

For Polish $X$ we can finish by the countable dispersion set for locally
connected uniquely arcwise connected Polish spaces, followed by recognition
of the real line from homogeneity, contractibility and countable dispersion.
The one-point case embeds immediately.

## The stronger statement

The whole argument works in a second-countable Hausdorff Baire space without
an embedded circle. Keep contractibility and homogeneity. Use the intersection
of all path connected subsets containing the endpoints as the arc. Erasing
loops and uniqueness identify this intersection with the ordinary arc.
An arc misses an open set exactly when its endpoints can be joined in the
closed complement. The closed path relation in PolishTreesClosed therefore
gives joint lower semicontinuity. For the small arc assertion use a homotopy
to the constant map at $x$. If $F$ is the closure of the graph of
$y\mapsto [x,y]$, then $D(x)$ is its fibre at $x$. For open $U$ containing
$D(x)$, the condition $H(t,y)\in U$ or $(y,H(t,y))\notin F$ holds on an open
neighbourhood of $I\times\{x\}$. By the tube lemma all nearby arcs lie in $U$.

The proof above gives local path connectedness, since both kinds of
neighbourhoods used are path connected. An interior point of any nondegenerate
arc now disconnects $X$. Otherwise its open complement would be path connected,
contradicting uniqueness. Homogeneity and Baire category turn one such cut
point into line charts everywhere by PeanoRecognitionBranch. The connected
one-manifold classification and exclusion of circles give the real line.
For the dimension version, normality is used to rule out an embedded circle.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
