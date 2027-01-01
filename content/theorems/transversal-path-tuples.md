---
name: 'Finite deletions that block partial transversals of tuples'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  spaces: [height-bound-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.thin_tuples
---
## Statement

Let $J$ be finite. Use the grid $D$ with the
[second test on binary words](transversal-path-tests.md) for any
positive scale as specified there.
Call $A\subseteq D^J$ *admissible* if each coordinate image passes
the second test and the restriction of each coordinate projection
to $A$ has finite fibres.

Let $(S_r)_{r\in\mathbb N}$ be admissible sets, possibly finite
and possibly overlapping. Suppose no admissible set meets infinitely
many $S_r$ in infinite sets. Then there are $T_r\subseteq S_r$ with
$S_r\setminus T_r$ finite such that every admissible set meets only
finitely many $T_r$.

## Proof

For a word $p$ write $\widehat p$ for its extension by zeroes.
Label a point $v=((p_j,m_j))_{j\in J}$ by
$\lambda(v)=(\widehat p_j)_{j\in J}$. The label space
$(2^{\mathbb N})^J$ is compact metrizable. We use the countable
base of boxes obtained by prescribing a common finite prefix length
in every coordinate.

If the labels of points of one admissible set tend to $z$, every
$z_j$ lies in $R\cup L$. Indeed, at a path of infinite support such
convergence puts the actual words eventually in every cone at the
path. To force the word to have length at least $k$, prescribe a
prefix including a one beyond position $k$. This excludes every path
outside $R\cup L$ by the avoidance test. It also shows that where
$z_j=b_i$, the bound $m_j\le f_i(|p_j|)$ holds eventually along the
sequence.

### Centres

An assignment $a$ prescribes an index $i$ on each of some coordinates
$j$. A label *matches* $a$ when $z_j=b_i$ at each prescription.
A point is *low* for $a$ if $m_j\le f_i(|p_j|)$ at these coordinates.
Let $K_a$ consist of matching labels $z$ such that, for every box $V$
about $z$, the low points labelled in $V$ meet infinitely many rows
in infinite sets. The matching equations are closed and the failure
of the box condition is open, so $K_a$ is compact.

Every $z\in K_a$ has some unassigned coordinate of infinite support.
Suppose instead that all unassigned coordinates have finite support.
For each $n$ in turn, take a fresh row with infinitely many low
points labelled in the box of depth $n$ about $z$. Fix an enumeration
of $D$ and, in that row, keep all these points except tuples with
some entry among the first $n$ grid points. Only finitely many
tuples are discarded, by the finite fibre condition.

The union of the retained sets has finite fibres in every coordinate.
At a tested path $w\ne z_j$, choose a prefix separating $w$ and
$z_j$. In coordinate $j$ all sufficiently late rows avoid that cone.
The finitely many earlier rows obey the test there on a common
deeper cone. This handles all tests except at $z_j$ itself.
At an unassigned coordinate there is no test at $z_j$. An assigned
one has the required height bound everywhere by construction.
The union is therefore admissible and gives the forbidden infinite
capture.

### An early index

There is a bound $\beta_a<\mathfrak b$ such that every
$z\in K_a\cap(R\cup L)^J$ has an unassigned coordinate equal to
$b_i$ for some $i<\beta_a$. To see this, use compactness, for each
$n$, to find $g(n)$ such that for every $z\in K_a$ some unassigned
coordinate has more than $n$ ones among the first $g(n)$ bits.
These requirements form an increasing open cover as the prefix
length grows.

Choose $\beta_a$ with $f_{\beta_a}(n)>g(n)$ infinitely often.
If all unassigned coordinates of some such $z$ were of finite
support or had indices at least $\beta_a$, take a sufficiently
large such $n$. The finitely supported coordinates have at most
$n$ ones. For every other unassigned coordinate, the $(n+1)$st one
is at position $f_i(n)\ge f_{\beta_a}(n)$, counting positions from
zero. Here we used finiteness of $J$ to make all comparisons hold
at once. This contradicts the choice of $g(n)$.

### Simultaneous cutoffs

Fix an injection $u:D^J\to\mathbb N$. For each assignment $a$ choose
a function $h_a$ by induction on the number of unassigned coordinates.
Require it to eventually dominate the following functions.

* For each basic box $V$ let $P_{a,V}$ consist of tuples low for $a$
  with label in $V$. If $S_r\cap P_{a,V}$ is infinite for only
  finitely many $r$, take the function $g_{a,V}$ whose value at $r$
  is the maximum of $u$ on $S_r\cap P_{a,V}$ when the intersection
  is finite and nonempty, and zero otherwise.
* Take also the functions $h_{a'}$ for the assignments extending
  $a$ by one free coordinate with index less than $\beta_a$.

This is a countable list together with finitely many lists of size
less than $\mathfrak b$. A common eventual bound exists by definition
of the [bounding number](bounding-dominating-splitting-numbers.md).

Keep $T_r=\{v\in S_r:u(v)>h_{\varnothing}(r)\}$. Each deletion is
finite. Suppose an admissible set meets infinitely many $T_r$.
Choose hits in strictly increasing row indices and pass to a
subsequence whose labels tend to $z\in(R\cup L)^J$.

Start with the empty assignment. At any assignment $a$ reached,
$z$ matches $a$, and the chosen hits are eventually above the
cutoff $h_a$ for their rows. They are eventually low for $a$ and
lie eventually in every box about $z$. Hence $z\in K_a$. Indeed, if
a box $V$ witnessed failure, the hits $v_r$ would eventually belong
to finite intersections $S_r\cap P_{a,V}$. In all sufficiently late
chosen rows we would have $u(v_r)\le g_{a,V}(r)\le h_a(r)$, a
contradiction.

The early index result supplies an extension from the second list,
preserving both assertions. Each extension leaves one fewer free
coordinate. After $|J|$ extensions membership in $K_a$ contradicts
the need for a free coordinate. $\blacksquare$

## Tuples with coloured paths

In the [construction for higher finite powers](transversal-cutoff-centres.md)
a colouring supplies a countable set of possible coordinate values
covering the centres. This lets the argument work with additional
tests for individual coordinates.
