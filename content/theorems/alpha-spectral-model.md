---
name: 'Realising a compact space as the maximal points of a spectral $B$-space with the same $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, b-space, scott, t0, compact, coherent, has-focal-point, d-space, well-filtered, sober, spectral]
status: lean
lean: TopologyByExample.Alpha.SpectralModel.compact_model
---
## Statement

Let $K$ be a nonempty [compact](../properties/compact.md) space
with a family of [clopen sets](../glossary/clopen-set.md)
$(T_i)_{i<\omega_1}$ separating points. Repetitions are allowed.

The construction below gives an embedding $f:K\to Y$ into a
[spectral](../properties/spectral.md)
[T₀](../properties/t0.md) [$B$-space](../properties/b-space.md) with
a [focal point](../properties/has-focal-point.md) and the
[Scott topology](../properties/scott.md).
In particular $Y$ is compact, [coherent](../properties/coherent.md),
[sober](../properties/sober.md), [well-filtered](../properties/well-filtered.md)
and a [$d$-space](../properties/d-space.md).
The embedding has the following properties.

* The image consists exactly of the maximal points of $Y$ in the
  [specialisation order](../glossary/specialisation-preorder.md).
* Every other point has a countable neighbourhood base.
* For every countable $A\subseteq Y$ there is an open set $U$
  containing $f(K)$ with $A\cap U\subseteq f(K)$.
* The selection conditions for [$\alpha_1$](../properties/alpha-1.md),
  [$\alpha_{1.5}$](../properties/alpha-1-5.md),
  [$\alpha_2$](../properties/alpha-2.md),
  [$\alpha_3$](../properties/alpha-3.md) and
  [$\alpha_4$](../properties/alpha-4.md) hold at $f(x)$ precisely
  when they hold at $x$. In particular $K$ and $Y$ have the same
  properties among these five.

## Proof

We shall use finite lists of tests, together with their answers.
The order on lists needs two features. Two lists should have a least
common extension before we assign answers. Also, when a directed
family of lists uses uncountably many indices it should eventually
include every given finite list. The second feature will let us
separate the image from a countable set outside it.

*Finite approximations of countable ordinals.* For each $i<\omega_1$
construct increasing finite sets $E_n(i)$ containing $i$, with
$$
 \bigcup_n E_n(i)=i+1,\qquad
 j\in E_n(i)\ \Longrightarrow\ E_n(j)\subseteq E_n(i),
 \qquad |E_n(i)|=o(n).
$$
Proceed by transfinite recursion on $i$.
Write $i$ as the union of increasing finite sets $H_k$.
For fixed $k$ put
$$
 S_k(n)=\{i\}\cup\bigcup_{j\in H_k}E_n(j).
$$
Then $|S_k(n)|=o(n)$ by induction.
Let $r(n)$ be the greatest $k\le n$ for which
$k|S_k(m)|\le m$ for all $m\ge n$. The choice $k=0$ is available.
This function is nondecreasing and tends to infinity, since each
fixed $k$ is eventually available. Set $E_n(i)=S_{r(n)}(n)$.
These sets increase, exhaust $i+1$ and have sublinear size.
If $j\ne i$ belongs to $E_n(i)$ it belongs to some $E_n(l)$
in the union, so $E_n(j)\subseteq E_n(l)$ by induction.

*Finite lists.* A list is a pair $(F,n)$ with $F\subseteq\omega_1$
finite, $|F|\le n$, and $E_n(i)\subseteq F$ for every $i\in F$.
Order lists by inclusion of sets and increase of level $n$,
allowing equality in either coordinate. For any finite $G$ the set
$$
 G_n=\bigcup_{i\in G} E_n(i)
$$
contains $G$ and is closed under $E_n$. It has size at most $n$
for all large $n$. Thus every label occurs in some list.
Given two lists, let $G$ be the union of their sets. Choose the
least $n$ at least both levels with $|G_n|\le n$. Then $(G_n,n)$
is a least common extension. Every common extension has at least
that level and must contain $G_n$ by monotonicity.

*Observations.* For a list $(F,n)$ partition $K$ by membership in
the $T_i$ for $i\in F$. An observation $a$ consists of this list
and one nonempty cell $B_a$ of the partition.
Put $a\le b$ when the list of $b$ extends that of $a$ and
$B_b\subseteq B_a$. The empty list at level zero gives a least
observation. For any two observations $a,b$ there is a finite
family of common upper bounds such that every common upper bound
lies above a member of the family. Indeed, restrict any common
upper bound to the least joint list. Only finitely many cells
are possible on this list.

*The space.* Take $Y$ to consist of all ideals of observations,
meaning nonempty [directed](../glossary/dcpo.md) lower sets.
Use as a base the cones $C_a=\{I:a\in I\}$. These form a base by
directedness. The order is inclusion, so $Y$ is T₀. Each cone is
the principal upper set of $\downarrow a$, giving the $B$-space
property. The least ideal is focal, hence $Y$ is
[compact](has-focal-point-implies-compact.md).

Directed unions give suprema, with every cone containing the union
already containing a member of the family. Thus $Y$ is a $d$-space.
As [every $B$-space is a $C$-space](b-space-implies-c-space.md),
this gives the [Scott topology](c-space-d-space-implies-scott.md)
and [sobriety](c-space-d-space-implies-sober.md), hence
[well-filteredness](sober-implies-well-filtered.md).

Each cone is compact because it has a least point.
The intersection of two cones is a finite union of cones, by
the finite family of common upper bounds above and directedness.
Thus compact opens, being finite unions of cones, are closed under
finite intersections. This proves spectrality and hence
[coherence](spectral-implies-coherent.md).

*Maximal points.* Define $f(x)=\{a:x\in B_a\}$.
This is an ideal since one can read the answers at $x$ on the
least joint list. Every ideal $I$ is contained in some $f(x)$.
Indeed, the cells of its observations are nonempty closed sets,
directed downwards, so compactness gives a point $x$ common to
all of them. If $f(x)\subseteq f(y)$ then $x$ and $y$ agree on
every test, so $x=y$. This proves injectivity and identifies the
image with the maximal points.

Each $f^{-1}(C_a)=B_a$ is open. For an open neighbourhood $V$
of $x$, the complements of $B_a$ for $a\in f(x)$ cover
$K\setminus V$ by separation. By compactness and directedness
a single complement suffices. Thus some $B_a$ contains $x$ and
lies inside $V$, proving that $f$ is an embedding.

*The remaining points.* Let $D_I$ be the union of the finite sets
of indices in the observations of $I$. Each finite subset of $D_I$
occurs together in a single observation, by directedness.
If $D_I$ is uncountable then levels in $I$ are unbounded, since
a list at level $n$ uses at most $n$ indices. For each $i\in D_I$
there are therefore observations of arbitrarily high level including
$i$. Their lists must eventually include each $j<i$, by the rule
for $E_n$. Thus $D_I=\omega_1$.

Choose $x$ with $I\subseteq f(x)$. If $D_I=\omega_1$, each list
is extended by a list in $I$, by directedness and the unbounded
levels. The answers there agree with $x$. Thus $I=f(x)$ by
downward closure. Outside the image $D_I$ is therefore countable.
Such an ideal has countably many possible lists with only finitely
many cells each, giving a countable base at $I$.

Given countable $A\subseteq Y$, choose $i$ outside the countable
union of $D_I$ for $I\in A\setminus f(K)$. The set of ideals with
$i\in D_I$ is a union of cones, contains the entire image and
meets $A$ only there. This gives the required open set.

*Selection.* Every countable set converging to $f(x)$ lies almost
entirely in the image, by the preceding open set. Intersecting
each row with $f(K)$ therefore removes only finitely many points.
Pull the remaining rows back to $K$ and apply the local condition
at $x$. Taking the image of the answer works for the original
rows, including the disjoint case. Conversely, apply the condition
at $f(x)$ to rows in the image and pull the answer back.
At every point outside the image the
[countable base argument](first-countable-implies-alpha-1.md)
gives all five properties. This proves the global equivalence.
$\blacksquare$
