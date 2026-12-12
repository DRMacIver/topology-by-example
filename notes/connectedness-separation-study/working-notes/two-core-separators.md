# Splitting closed separators inside two dispersion sets

This is an informal argument for the [two-core question](research-account.md#what-remains-plausible-and-what-would-count-as-progress).
It does not settle existence and has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion point.
Call $S$ a separator if it is closed and $X\setminus S$ is disconnected.
A dispersion set has totally disconnected complement. We use biconnectedness
in the form that any two nondegenerate connected subsets intersect.

**Claim.** For any countable $D\subset X$, the maximum number of pairwise
disjoint separators contained in $D$ is zero, one, or countably infinite.
In the last case we can choose the separators to be noncompact boundaries
of pairwise disjoint open sets with pairwise disjoint totally disconnected
closures.

In particular, if $A,B$ are disjoint closed countable dispersion sets, the
last case holds for $D=A\cup B$. Indeed, $X$ is crowded and Baire, so the
complement of any countable set is dense and has more than one point.
Thus $A$ and $B$ themselves are separators. The argument below needs only
two disjoint countable separators to get started.

## Finding a totally disconnected closed set with interior

Take disjoint separators $S,T\subset D$. Write their complements as
disjoint unions of nonempty open sides $U_0,U_1$ and $V_0,V_1$ respectively.
For each nonempty cell $W_{ij}=U_i\cap V_j$, put $F_{ij}=\overline{W_{ij}}$.
Its boundary lies in $S\cup T$. Opposite cells have disjoint closures,
since an intersection point would belong to both
$\overline{U_0}\cap\overline{U_1}\subset S$ and
$\overline{V_0}\cap\overline{V_1}\subset T$.

Every row and column has a nonempty cell by density of the two complements.
Consequently there is a nonempty opposite pair. If both closures contained
nondegenerate connected sets, these would be disjoint. Choose a member
$W$ of the pair whose closure $F$ is totally disconnected.

## Splitting inside the closure

Put $L=F\setminus W$. This is a closed countable set contained in $D$.
For any nonempty relatively clopen $C\subset F$, write $O_C=C\cap W$.
This is open in $X$, dense in $C$, and has closure $C$ in $X$.
Its boundary is exactly $L\cap C$. Removing this boundary separates
$O_C$ from $X\setminus C$, which contains the opposite cell.

Thus $L$ meets every nonempty clopen subset of $F$. In fact every trace
$L\cap C$ is noncompact. Otherwise it would be a compact countable set
meeting every nonempty clopen of the normal totally disconnected space $C$,
and the [compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean)
would give $C=L\cap C$, contradicting $O_C\ne\varnothing$.

Every nonempty clopen $C$ has more than one point since it contains a
nonempty open subset of the crowded space $X$. Total disconnectedness
therefore splits $C$ into two nonempty clopens. At each split the two
boundary traces partition the old trace exactly. Retain one child and
split the other repeatedly to obtain the claimed sequence. This uses no
assertion about the intersection along an infinite branch.

## The case where both original sets resist splitting

Suppose neither $A$ nor $B$ contains two disjoint separators. Then for
*every* choice of the two separations above with $S=A,T=B$, all four
individual side closures $\overline{U_i},\overline{V_j}$ are connected.
Indeed a clopen split of one such closure would give two disjoint
separators in its own boundary by the preceding boundary argument, which
does not require total disconnectedness.

Each row closure now meets each column closure by biconnectedness. Every
cell is nonempty. At a meeting point outside $A$ the row is open around
the point, so it meets the column. At a point in $A$ the column is open
around the point since $A$ misses $B$, giving the same conclusion.
Hence each diagonal gives a totally disconnected cell closure.

There is a stronger constraint on each such $F=\overline{U_i\cap V_j}$.
**Both** $A\cap F$ and $B\cap F$ meet every nonempty clopen of $F$.
For example, if $C$ missed $A$, then $C\subset U_i$. Inside
$\overline{V_j}$ the set $C$ is closed and also open, since
$U_i\cap\overline{V_j}=U_i\cap F$ is open there. It misses the
nonempty opposite row in the same column, contradicting connectedness.
Interchange rows and columns for $B$. Applying the compact countable
transversal theorem separately shows that every separator constructed
by splitting $F$ has noncompact traces on **both** original cores.

## Widely connected spaces

If every nondegenerate connected subset of $X$ is dense, start with
*one* countable separator $S$. The closure of either open side is proper,
so it is totally disconnected. Apply the splitting argument directly
to that side. Every separator obtained disperses $X$, since any connected
subset of its complement misses a nonempty open side. Thus **every**
closed countable dispersion set in this case contains countably infinitely
many pairwise disjoint closed countable dispersion sets.

## What remains

For general $X$ a nondegenerate connected set avoiding $L\cap C$ must
lie in $X\setminus C$, since the other side is totally disconnected.
Controlling these connected sets in the exterior is the missing step.
Even in the wide case the construction splits a chosen separator, whereas
a [paired Bernstein argument](../conjecture-5-impossibility-route.md#6-the-separator-transversal-route)
would need two disjoint small sets each meeting *every* countable separator.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
