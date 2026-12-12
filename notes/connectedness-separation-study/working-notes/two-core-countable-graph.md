# A Polish refinement making any countable set closed discrete

The construction and the annulus argument are informal.
[PolishGraph](../../../lean/TopologyByExample/Theorems/PolishGraph.lean)
verifies the coordinate criterion for Polishness and the transfer
of total disconnectedness assuming connected Polish subspaces lift.
It removes the scatteredness assumption from the
[earlier refinement](two-core-scattered.md) when the connected
subsets to be preserved are Polish in the original topology.

**Theorem.** For any Polish space $Y$ and countable $T\subseteq Y$
there is a finer Polish topology on the same points in which $T$
is closed discrete and every originally connected Polish subspace
is still connected. All connected sets for the finer topology
are connected in the original one by continuity of the identity.

In particular this preserves connectedness after every prescribed
countable deletion that leaves a connected space, simultaneously
for all such deletions. It preserves biconnectedness, and preserves
absence of a dispersion point in the biconnected case by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
for a nontrivial Polish biconnected space without a dispersion
point. Every original dispersion set remains a dispersion set.

## The construction

Assume $T$ nonempty. Use a compatible metric on $Y$ and in
$\ell^2(T)$ use the closed set
$$
J=\{s e_t: t\in T,\ 0\le s\le1\},
$$
where $e_t$ are the standard unit vectors. We construct continuous
$g_j:Y\to J$ starting with $g_0=0$. At step $j\ge1$ the centre is
$t_j\in T$, with each point scheduled infinitely often.

Put the entire modification inside a closed ball about $t_j$ of
radius less than $2^{-j}$ on which $g_{j-1}$ has oscillation less
than $2^{-j}$ in norm. Avoid all previously protected spheres.
At each step we protect only finitely many closed spheres, each
missing $T$, so such a ball exists.

Use five strictly increasing positive radii inside the ball,
all missing the distances from $t_j$ to $T$. In order call them
$a,b,c,d,e$. For distance $u$ from $t_j$ define the continuous
multiplier $m_j$ to be one outside $[a,e]$, zero on $[b,d]$,
and linear on $[a,b]$ and $[d,e]$. Let $v_j$ be zero outside
$[b,d]$, rising linearly from zero to one at $c$ and then falling
linearly to zero. Put
$$
g_j=m_j g_{j-1}+v_j e_{t_j}.
$$
Only one summand can be nonzero. Protect the five spheres at
$a,b,c,d,e$. In addition choose a finite $2^{-j}$-net of numbers
$r\in(0,1)$ avoiding $m_j(T)$ and protect both spheres where
$m_j=r$ for every chosen $r$. These choices are possible by
countability. On all protected spheres the value at this step
is final.

For $t\in T$ write $h_{j,t}$ for coordinate $t$ of $g_j$.
At any $x\ne t$, on a neighbourhood of $x$ the functions
$h_{j,t}$ are eventually nonincreasing in $j$. Indeed all late
modifications centred at $t$ miss the neighbourhood, and other
steps can only multiply this coordinate by numbers in $[0,1]$.
For $x\notin T$ take all the coordinate limits as $g(x)$. They
give a point of $J$, since no two limits can be positive. On
$T$ set $g(t)=e_t$. We do not require norm convergence of $g_j$.

Transfer the topology of the graph of $g$ to $Y$. Over $Y\setminus T$
the graph is $G_\delta$. Failure of equality in coordinate $t$
is the union over positive integers $k,N$ of the closed conditions
$$
|w_t-h_{j,t}(x)|\ge 1/k\quad\text{for all }j\ge N
$$
in $(Y\setminus T)\times J$. Use all countably many coordinates.
The graph over $T$ is closed discrete in the whole product by
uniform separation. Thus the full graph is $G_\delta$ in a Polish
space and is Polish. Its projection to $Y$ is continuous.

## The interface of a proposed separation

Fix an originally connected Polish subspace $M$ with at least
two points. Suppose a continuous binary colouring of its graph
takes both values. Write $f$ for its pullback and $S$ for the
intersection of the two colour closures in the original $M$.
It is nonempty closed, and $f$ is locally constant off it.

Each $t\in T\cap M$ is approached by unmarked points of $M$ of
its colour. Indeed the middle spheres at radius $c$ for $t$
shrink to it and have graph height $e_t$. All sufficiently late
ones meet $M$ by connectedness and the distance function. Thus
either colour accumulating at any point can be witnessed by
unmarked points if needed.

No marked point is isolated in $S$. Otherwise take a neighbourhood
in $M$ on whose puncture at that point $t$ the colouring is
continuous. Take a late middle sphere for $t$ with its closed ball
inside the neighbourhood relative to $M$. Choose an opposite point
inside the ball, then a later middle sphere with the opposite point
strictly outside its ball. Both spheres can be required to have
colour $f(t)$ throughout $M$ by graph continuity. The opposite
colour in the open annulus is nonempty and clopen in $M$, since
its closure misses $t$ and both spheres. This is impossible.

Consequently $S\setminus T$ is dense in $S$. A nonempty open
part of $S$ contained in $T$ would be countable Polish and have
an isolated point by Baire.

## There must be a mixed point at height zero

Suppose instead that $g$ is nonzero on $S\setminus T$. This
subspace is nonempty Polish. Each coordinate $h_t$ of $g$ is
upper semicontinuous on $Y\setminus T$ by local eventual
monotonicity. Choose $x\in S\setminus T$ at which all coordinates
restricted to $S\setminus T$ are continuous. Indeed remove the
relative boundaries of the open sublevel sets at rational thresholds
and use Baire. Write $g(x)=s e_t$ with $s>0$.

Take $0<\eta<s/5$ sufficiently small and a neighbourhood of $x$
in which all points of $M$ with $|h_t-s|<4\eta$ have colour
$f(x)$. This uses graph continuity, since a positive $t$ coordinate
specifies the entire height in $J$. Shrink so every point of
$S\setminus T$ there has $h_t>s-\eta/4$. Work away from $t$.
Choose $N$ so large that throughout a smaller neighbourhood no
step after $N$ centred at $t$ acts, and
$$
s-\eta/4<h_{N,t}<s+\eta/4.
$$
This follows from convergence at $x$ and continuity at the finite
stage. All later coordinate values there are nonincreasing.

Choose unmarked opposite points $y\in M$ tending to $x$.
They satisfy $h_t(y)\le s-4\eta$. Let $j>N$ be the first
step with $h_{j,t}(y)\le R=s-2\eta$. These first indices tend
to infinity by continuity of every finite stage and
$h_{i,t}(x)\ge s$ for $i\ge N$. At a sufficiently late choice
the whole modification ball at step $j$ is in the chosen
neighbourhood, since it contains $y$ and its diameter tends to
zero. At that step the coordinate was multiplied, with
$$
m_j(y)\le R/h_{j-1,t}(y),\qquad R<h_{j-1,t}(y)\le s+\eta/4.
$$

Choose a protected multiplier $r$ strictly above
$R/h_{j-1,t}(y)$ and within $2^{1-j}$ of it, including one as
an option. This is possible by the net and the protection at
$a,e$. Let $L$ be the closed annulus between the two corresponding
radii, using $[a,e]$ for one. It contains $y$ in its interior.
On it $m_j\le r$, and uniformly on it
$$
s-3\eta<r h_{j-1,t}<s-\eta
$$
for late enough $j$, by the oscillation bound and the choice of
$r$. On its boundary the final $t$ coordinate equals this product
by protection, so the colour there in $M$ is $f(x)$. Throughout
$L\setminus T$ the final coordinate is at most the product, so
$L$ misses $S\setminus T$. Its interior therefore misses $S$
by density, and its boundary misses $S$ since it is unmarked.
Thus the opposite colour in $L\cap M$ is closed in $M$ by local
constancy on $L\cap M$ and open since it avoids the boundary.
It contains $y$ and misses $x$, a contradiction.

## Excluding a mixed point at height zero

Take $x\in S\setminus T$ at height zero. In a neighbourhood $V$
of $x$ all points of $M$ with height of norm less than some
$\epsilon>0$ have colour $f(x)$. Take unmarked opposite points
$y$ approaching $x$. Their heights have the form $u e_t$ with
$u\ge\epsilon$. Their indices $t$ eventually avoid every fixed
finite list, by upper semicontinuity at $x$ off $T$.

For each such $y$ some step centred at its $t$ has $v_j(y)>0$,
since this is the only way to give the coordinate positive value.
The corresponding indices $j$ tend to infinity. Choose one so
late that the closed annulus with radii $b,d$ is contained in
$V$. Its boundary has final height zero by protection. In the
graph on $M$ take the subset with base point in the open annulus,
opposite colour to $f(x)$, and positive $t$ coordinate. This is
open and contains $y$. It is closed too. The coordinate there
is at least $\epsilon$ by the colour condition and the form of
$J$, so limits in the graph retain this bound and cannot be on
the boundary spheres. This subset misses $x$.

Its indicator is now another nonconstant continuous binary
colouring of the graph on $M$. Every unmarked point of its mixed
interface has $t$ coordinate at least $\epsilon$, by approaching
from the indicator-one side through unmarked points as above and
using upper semicontinuity. This contradicts the preceding section
applied to this indicator. Thus there is no separation.

The Polish hypothesis on $M$ was used for Baire on its interface.
The proof makes no claim of preserving all non-Polish connected
subsets. It does not itself construct a biconnected space without
a dispersion point.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
