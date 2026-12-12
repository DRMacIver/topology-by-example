# A common closed set when no further closed core is available

This informal argument addresses the accumulation of the countable
levels in the [real-function argument](two-core-levels.md). It also
works with deletions unrelated to any real function.

A candidate is a nontrivial Polish biconnected space without a
dispersion point. A subcandidate need only be Polish in its own
topology. A core is a **closed countable** set whose complement is
totally disconnected. Call a set large if it contains a nondegenerate
connected subset without a dispersion point.

Suppose a candidate $X$ has pairwise disjoint cores $A_1,\ldots,A_m$,
where $2\le m<\infty$. Put $D=\bigcup_i A_i$. Either a subcandidate
has an additional core disjoint from all the inherited ones, or the
following conclusions hold.

1. There is a nonempty closed set $K$ contained in one class of the
   real-function argument. **Every subcandidate** meets $K$ in an
   uncountable set or meets $K\cap D$ in an infinite set.
2. After at most one puncture, the union of the perfect part of $K$
   and $K\cap D$ is a dispersion set, restricted to the punctured space.
   In particular if $K$ is countable, $K\cap D$ itself gives a core
   after this puncture.
3. For every closed countable $S$ missing $D$, the space $X\setminus S$
   has a unique nondegenerate component $C_S$. After at most one
   puncture per original core, **simultaneously for all $S$**, each
   $A_i\cap C_S$ still gives a core, restricted to the punctured space.

In particular the assumption for the second outcome holds if $m$ is
the largest number of disjoint cores attained on any subcandidate
and $X$ realizes this number. It is not assumed that such a finite
maximum always exists.

## The intersection and the closed deletion

First work just in $X$. Suppose $X\setminus S$ is large for every
closed countable $S$ disjoint from $D$, including the empty set.
Its unique nondegenerate component $C_S$ contains a witness to
largeness, so cannot have a dispersion point. It is closed in the
open Polish space $X\setminus S$, hence a subcandidate. Write
$$
F_S=\overline{C_S}^{\,X},\qquad
K=\bigcap_S F_S.
$$
Thus $F_S\setminus S=C_S$. Increasing $S$ shrinks both $C_S$ and
$F_S$, by inclusion of connected sets in components.

Choose an increasing sequence $S_n$ with $\bigcap_n F_{S_n}=K$.
Indeed the open complements of the $F_S$ cover $X\setminus K$,
so use a countable subcover and take successive finite unions of
the deletions. Start with $S_0=\varnothing$ and abbreviate
$F_n=F_{S_n}$. Put
$$
E=\bigcup_{n\ge0}(F_n\cap S_{n+1}).
$$
Then $E$ is countable, misses $D$, and **$E\cup K$ is closed and
disperses $X$**.

For closedness, outside $K$ some open neighbourhood misses $F_n$
and hence every later term. Only finitely many closed sets remain
to be considered there. For dispersion, every nondegenerate
connected set avoiding $E$ lies in every $C_{S_n}$. This holds at
stage zero. Once it lies in $F_n$ it misses $S_{n+1}$ because of the
term actually retained in $E$. It must then lie in $C_{S_{n+1}}$.
It follows that it lies in $K$.

In particular $K$ cannot be empty, or even countable and disjoint
from $D$. Otherwise $E\cup K$ would be one of the allowed deletions.
This argument does not require the intersection of nested connected
sets to be connected. Keeping just the part of each deletion inside
the **preceding** closure is what gives local finiteness off $K$.

## Why the hypothesis persists in subspaces

Now exclude an additional disjoint core on any subcandidate.
In every subcandidate $Y$, deletion of any relatively closed countable
$T$ missing $D$ leaves a large set. Otherwise there is at most one
nondegenerate component left, and if present it has a dispersion
point. Puncture $Y$ there if needed. This preserves the candidate
property by [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
Then $T$ is the additional core, a contradiction.

Define $K(Y)$ by the same intersection using $D\cap Y$. For each
ambient deletion $S$, the nondegenerate component of $Y\setminus S$
is contained in $C_S$. Taking relative closures and intersecting
gives
$$
\varnothing\ne K(Y)\subseteq Y\cap K.
$$
This applies also to subcandidates not closed in $X$. If $Y\cap K$
is countable and $Y\cap K\cap D$ finite, puncture $Y$ at that finite
set. The resulting subcandidate would have countable intersection
set of its own missing $D$, impossible by the closed deletion proof.
This proves assertion 1 apart from the real-function statement.

For the particular subcandidates $C_S$ there is equality
$K(C_S)=C_S\cap K$. Indeed if $T$ is relatively closed countable in
$C_S$ and misses $D$, then $T\cup S$ is closed in $X$ because $C_S$
is closed in $X\setminus S$. The component $C_{T\cup S}$ lies in
$C_S$ and equals the nondegenerate component of $C_S\setminus T$.
Its relative closure contains $C_S\cap K$.

## Location in the real-function representation

For any continuous $f:X\to[0,1]$ with at most countably many
uncountable fibres, $f$ is constant on $K$. Otherwise choose a level
strictly between two of its values there, avoiding the exceptional
values and $f(D)$. Its preimage $S$ is an allowed deletion. The
connected set $C_S$ stays on one side, so its closure cannot contain
both points. This proves the remaining statement of assertion 1.

In fact let $H$ be the simultaneous representation and let $a$ be
its common value on $K$. Every neighbourhood of $a$ in
the image contains $H(C_S)$ for some allowed deletion. Use a smaller
ball about $a$ whose sphere has countable preimage missing $D$, by
the [sphere calculation](two-core-levels.md#simultaneous-coordinates)
and avoidance of countably many more radii. The component after
deleting that preimage must be inside the ball because its closure
contains $K$. Thus $a$ belongs to the closure of the image of every
nondegenerate connected subset by biconnectedness. The argument also
works with a constant representation, taking the empty deletion.

Consequently $a$ is the **unique** point common to the closures of
the images of all subcandidates. Any other point is excluded by a
small enough closed ball about $a$, since $C_S$ is itself a subcandidate
whose image can be confined to that ball.

For the representation constructed to avoid $D$, more is true.
Every finite list of the coordinates $h_n$ is simultaneously constant
on some $C_S$, with values $a_n$. Indeed, write $h_n$ as the distribution
function applied to $f_n$ as in the construction there. The common
value of $f_n$ on $K$ cannot lie in $P_n$. Its fibre would then be
countable and disjoint from $D$, which is impossible for a set
containing $K$. Around this value take an open interval missing
$P_n$ with endpoints avoiding the exceptional values and $f_n(D)$.
Its two endpoint fibres are allowed deletions. Use their union over
the finite list for $S$. Connectedness and $K\subseteq F_S$ force
each $f_n(C_S)$ into the corresponding interval. In particular
every $a_n$ is dyadic.

## Restricting the original cores

Let $P$ be the perfect part of $K$, obtained by discarding the union
of the relatively open countable subsets. Only countably many points
are discarded by second countability. The closed set
$L=P\cup(K\cap D)$ meets every subcandidate by assertion 1.
Hence $X\setminus L$ is not large. Otherwise the closure of a witness
in this open Polish space would be a subcandidate, since any
dispersion point of the closure would have to belong to and disperse
the witness. Puncturing at the dispersion point of the possible
nondegenerate component of $X\setminus L$ gives assertion 2.
In particular, after this puncture the image of every nondegenerate
connected subset contains $a$ itself.

For assertion 3, fix $i$ and set $B_S=A_i\cap C_S=A_i\cap F_S$.
This is closed countable. If $X\setminus B_S$ were large, take a
subcandidate there as above. Deleting $S$ from this subcandidate
leaves a nondegenerate component by the persistence argument. It
must lie in $C_S$, and thus misses all of $A_i$, a contradiction.

The spaces $X\setminus B_S$ are directed by inclusion since
$B_{S\cup T}\subseteq B_S\cap B_T$. Any nondegenerate component in
one has a dispersion point. Two such components lie in the unique
nondegenerate component of a common larger member. Its dispersion
point belongs to and disperses both smaller components. By
[uniqueness](two-core-restoration.md#testing-one-core) a single
puncture suffices for the whole family. Do this for each $i$.
Further punctures preserve total disconnectedness of the respective
complements. In particular every nondegenerate connected subset after
these punctures meets each original core at a point agreeing with
$a$ on any prescribed finite list of coordinates, by choosing the
corresponding $C_S$ above. The point may depend on the list.

The same argument works for any other core $B$ of $X$, with one
possible puncture for that core. Use $B\cap F_S$ in place of $B_S$
to keep it closed even when $B$ meets $S$. The subcandidate left
after deleting $S$ still lies in $C_S\subseteq F_S$, so the proof
of nonlargeness is unchanged.

## Remaining issue

If $K$ is uncountable, the closed dispersion set $E\cup K$ can be
uncountable. Even if $K$ is countable, it must then meet the original
cores, and the argument does not make it disjoint from them. The
alternative of adding a core on a subcandidate also remains possible.
Neither case decides existence.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
