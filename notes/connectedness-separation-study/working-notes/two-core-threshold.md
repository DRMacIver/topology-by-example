# A continuous threshold across the quasicomponents of a band

This is an informal restriction on the [real-function alternative](two-core-levels.md).
It has not been formalized in Lean.

Let $X$ be connected Polish. Let $f:X\to\mathbb R$ be continuous
with only countably many uncountable fibres. Fix $a<b$ in $f(X)$
and write $Y=f^{-1}((a,b))$. Use quasicomponents in $Y$, so two
points are equivalent if no clopen of $Y$ separates them. Define
$$
\mathcal E=\{Q: Q\text{ is a quasicomponent of }Y,\quad
                     \operatorname{int} f(Q)\ne\varnothing\}.
$$

* $\mathcal E$ is countable, and the interiors in this definition
  have dense union in $(a,b)$.
* For each $Q\in\mathcal E$ choose an arbitrary dense
  $D_Q\subset(a,b)$ consisting of heights with countable fibres.
  Inside **any** open subinterval there is a closed countable
  separator between the two ends of the band, supported on these
  quasicomponents alone. In each $Q$ it uses at most one horizontal
  slice, at a height in $D_Q$. All the heights used can be distinct.
* For any clopen $H$ of $Y$ and $x\in H$, the union of the interiors
  for $Q\subseteq H$ is dense throughout at least one of
  $(a,f(x))$ and $(f(x),b)$.

For a candidate, meaning a nontrivial Polish biconnected space
without a dispersion point, one can always choose a band that is
totally disconnected if any nonconstant $f$ as above exists.
Take two disjoint closed bands of positive length inside the
image. Their inverse images cannot both contain nondegenerate
connected sets. Thus even in a totally disconnected band there
must be a quasicomponent projecting onto a whole subinterval.
The assertion concerns containment of an interval in its image,
without a connectedness claim for the quasicomponent.

## The selection argument

Here is the main lemma. Let $Z$ be Polish, let $q:Z\to C$ be
continuous into Cantor space, and let $f$ on $Z$ satisfy the
countability assumption above. Fix a nonempty bounded open
interval $J$. Call a label $c$ exceptional if
$f(q^{-1}(c))$ contains a nonempty open subinterval of $J$.
Only countably many labels qualify. Take a countable dense subset
of $J$ avoiding heights with uncountable fibres, and use all labels
on those countably many countable fibres.

Give each exceptional label a prescribed dense subset of $J$.
There exists a continuous $g:C\to J$ such that
$$
 f(z)=g(q(z))\quad\Longrightarrow\quad
 q(z)\text{ is exceptional and }g(q(z))\text{ belongs to its prescribed set}.
$$
Moreover the heights giving equalities at different labels can
be made distinct.

Remove from $J$ all heights with uncountable fibres. Use the
[Luzin–Novikov theorem, Theorem 13.6 in Tserunyan's notes](https://sites.math.rutgers.edu/~ds2005/Anush%20DST%20lecture%20notes.pdf#page=49)
on the Borel relation $f(z)=t$ on this remaining Polish domain
times $Z$. Compose the resulting partial Borel enumerations with
$q$. Fill undefined values with a symbol outside $C$, taken
isolated. We get countably many functions $r_n$ listing every
label present at each remaining height. On a common dense
$G_\delta$ set $G\subseteq J$ all the functions are continuous
in the relative topology. Indeed replace inverse images of
basic opens by opens modulo meagre sets and remove a meagre
$F_\sigma$ covering all errors and the originally omitted heights.
Write $G=\bigcap_n V_n$ with the $V_n$ decreasing open in $J$.

We construct $g$ by successive clopen subdivisions. A current
piece $P$ carries a bounded open interval $I$ with closure in
$J$, initially the same such interval on all of $C$. At step $n$
consider $r_n$ on $G\cap I$.

If $r_n$ is constantly a label $d\in P$ on $G\cap I$, set $g(d)$
now. If $d$ is exceptional choose a prescribed height inside
$I$. Otherwise choose a height in $I\setminus f(q^{-1}(d))$,
possible by nonexceptionality. To guarantee distinctness across
all pieces and steps, in advance replace each exceptional
label's dense set by a dense subset disjoint from those for the
other exceptional labels, by scheduling all label and interval
requirements and choosing fresh points. Only equalities at
exceptional labels require distinctness, so no other exclusions
of previously assigned heights are needed.

Split $P\setminus\{d\}$ into clopen rings approaching $d$, using
a decreasing cylinder base there starting at $P$. Give each
nonempty ring a new open interval with closure in $I\cap V_n$,
of diameter at most $2^{-n}$, tending to $g(d)$ along the rings.
This is possible by density, even if $g(d)$ is outside $G$.
On each ring $r_n$ at every height of $G$ in the new closed
interval misses that ring.

In all other cases, for every $c\in P$ some $t\in G\cap I$ has
$r_n(t)\ne c$. Choose a clopen neighbourhood of $c$ in $P$ and
an open interval about $t$ of diameter at most $2^{-n}$ with
closure inside $I\cap V_n$ such that $r_n$ on $G$ in this
closed interval avoids that neighbourhood. This uses relative
continuity and the Hausdorff target. Take a finite subcover of
$P$ and disjointify, retaining the associated intervals.

All new pieces are clopen in $C$. A point never assigned a value
gets the unique height in its nested closed intervals, which lies
in $G$. Its label $c$ differs from each
$r_n(g(c))$. The function is continuous there by the diameter
bounds and clopen pieces. At assigned points continuity follows
from the choice on the surrounding rings. An assigned point with
a nonexceptional label cannot give an equality by construction.
This proves the lemma.

## Applying the threshold

There is a continuous $q:Y\to C$ whose fibres are exactly the
quasicomponents. In $Y^2$ take the union of all rectangles
$H\times(Y\setminus H)$ for clopen $H$. This open union has a
countable subcover by such rectangles, and the corresponding
indicator functions supply $q$.

Apply the lemma on $Y$ with $J$ having closure inside the desired
open subinterval. On $Y$ use the sign of $f-g\circ q$, assigning
the lower side below the band and the upper side above it,
including the two endpoints respectively. The strict sides
extended this way are open in $X$ since $J$ stays away from both
endpoints. Their remainder is closed, countable and separates the
ends. It cannot be empty. This proves the first two conclusions.

For the third, if both density assertions failed, take open
intervals with closures strictly below and above $f(x)$ in the
band, missing all the specified interiors for $Q\subseteq H$.
Apply the lemma twice on $H$, with $q$ restricted to $H$.
No labels are exceptional for either interval, since $H$ is a
union of whole quasicomponents. The part of $H$ strictly between
the two resulting graphs is clopen in $H$ and contains $x$.
It is clopen in $Y$ and its heights stay away from $a,b$, so it
is clopen in $X$. This contradicts connectedness.

## The unfinished application to arbitrary connected subsets

The following consequence was the last step under consideration.
It uses the selection lemma on the ambient Polish band, so the
connected subset itself need not be Polish.

Suppose a connected $M$ meets both $\{f\le a\}$ and $\{f\ge b\}$.
In every open subinterval of $(a,b)$ there must be a smaller
open interval contained in $f(M\cap Q)$ for a single quasicomponent
$Q$ of $Y$. Otherwise in the offending subinterval $J$ prescribe
$J\setminus f(M\cap Q)$ for each exceptional label. Each of
these sets is dense by the failure assumption. The resulting
threshold has no equality on $M$. Its two strict sides, extended
past the endpoints as above, separate $M$.

This argument only gives an interval in the image. In particular
$M\cap Q$ can be disconnected. Repeating the argument inside
that intersection would require a further justification. No
contradiction to total disconnectedness has been obtained.

## Consequences for the two-core problem

In a candidate every separator constructed above is infinite by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
In particular, if only finitely many quasicomponents have image
containing an interval in a given open strip of heights, one
of them has **infinite** fibres within that quasicomponent at
every height of some smaller open interval. Otherwise for each
of the finitely many labels the heights where its own slice is
finite are dense in the strip. The lemma would give a finite
separator. This use of the lemma only needs finite slices within
each exceptional label, irrespective of the other labels at that
height.

For the [single-height case](two-core-single-height.md), every
nondegenerate connected set has nondegenerate interval image, and
the closures of those intervals have a common point $s$. Choose
countably many disjoint open bands with closures in the interior
of $f(X)$ tending to $s$ from each available side. All those
bands have totally disconnected preimages since their closures
avoid $s$. A separator as above in each band gives a countable
dispersion set by taking the union. Indeed every nondegenerate
interval in question crosses some whole band. One can avoid any
prescribed countable set by excluding its heights. Even countably
many such dispersion sets can be constructed with disjoint sets
of heights by repeating the choice.

This localizes which quasicomponents are needed for the countable
cuts. It leaves open how to rule out interval images on these
totally disconnected quasicomponents, as well as the case when
all the real functions under consideration are constant. It does
not settle existence.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
