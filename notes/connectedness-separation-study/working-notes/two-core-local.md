# Disjoint closures in prescribed clopen sets

This informal argument strengthens the [diagonal argument](two-core-diagonal.md).
It does not settle existence. Let $X$ be a nontrivial Polish biconnected
space without a dispersion point, $D$ any countable dispersion set and
$T=X\setminus D$. Write $F(P)=\overline P^X$. The totally disconnected
space $T$ is dense and crowded by the Baire theorem. All clopens below
are clopen in $T$ unless specified otherwise.

**Claim.** There is a set $E\subset D$ of size at most one such that
for every two disjoint nonempty clopens $U,V$ there are nonempty clopens
$P\subseteq U$, $Q\subseteq V$ with
$$
F(P)\cap F(Q)\subseteq E.
$$
In fact if $E$ is needed, there is a nonempty clopen $H$ such that
$R\cup E$ is connected for every nonempty clopen $R\subseteq H$.

## Finite intersection first

Fix $U,V$. Suppose every such pair $P,Q$ has infinite
$S(P,Q)=F(P)\cap F(Q)$. This intersection lies in $D$ by relative
closedness. Code each pair by four binary sequences selecting basic
opens of $T$ whose unions are $P,T\setminus P,Q,T\setminus Q$.
Use the subspace of valid codes, with a countable base of cylinders.
Membership in either chosen set is jointly clopen in the code and
the point of $T$, since each membership or nonmembership is witnessed
by a selected basic open.

For a nonempty basic neighbourhood $W$ put
$I_W=\bigcap_{s\in W}S(P_s,Q_s)$. Each code $s$ has some basic
neighbourhood with infinite $I_W$. Indeed, otherwise take a decreasing
basic neighbourhood base $W_j$ at $s$, fixing already in $W_0$ one
nonempty selected open in each of $P_s,Q_s$. Enumerate
$D\setminus I_{W_0}$ without repetition as $d_n$. Take the largest
$j\le n$ with $d_n\notin I_{W_j}$. These indices tend to infinity
because each $I_{W_k}$ is finite. Choose $s_n\in W_j$ whose common
trace misses $d_n$. Then $s_n\to s$.

Intersect $P_s$ with all $P_{s_n}$ and likewise on the $Q$ side.
The two intersections are nonempty by the fixed opens and clopen
by joint evaluation. At a point of either intersection, one neighbourhood
works for the limit and all sufficiently late codes, leaving only
finitely many open conditions. Their closures meet only in $I_{W_0}$,
contrary to the assumption.

Colour $D$ with two colours so that each infinite $I_W$ meets both,
choosing two fresh points at each step of a countable list. Now every
$S(P,Q)$ meets both colours. Split $U$ and $V$ separately into two
nonempty clopens $U_i,V_i$ for $i=0,1$. Put $H_i=U_i\cup V_i$ and
$$
C_i=H_i\cup(F(H_i)\cap D_i)
$$
where $D_i$ is colour $i$. Each $C_i$ is connected. A separation would
partition the dense $H_i$ into two nonempty clopens. Some piece of
$U_i$ and some piece of $V_i$ would be on opposite sides, since otherwise
every point in one would have the same side as every point in the other.
These two clopen pieces have a common closure point of colour $i$,
belonging to $C_i$ and hence impossible. Thus $C_0,C_1$ are disjoint
nondegenerate connected sets, contradicting biconnectedness.

## The exceptional point

Choose $P,Q$ with the least finite intersection size. If it is positive,
every nonempty clopen refinement on either side still has the entire
same intersection with the opposite closure. For $p$ in that intersection
and any nonempty clopen $R\subseteq P$ or $R\subseteq Q$, the space
$R\cup\{p\}$ is connected. A separation would split off a nonempty
clopen of $R$ whose closure misses $p$.

Any two points obtained this way, even from different initial pairs,
are equal. Indeed, from any two nonempty clopens supporting such points
one can select disjoint nonempty subclopens. If they overlap, split
their intersection using crowdedness and total disconnectedness.
Adding distinct points of $D$ would now give disjoint nondegenerate
connected sets. This proves the claim, including uniformity of $E$.

## Totally disconnected closures and separators

Write $Y=X\setminus E$. It is again a candidate by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508),
since all its finite punctures are connected. Inside **every** nonempty
clopen $H$ take a nontrivial clopen partition and apply the claim to
the two parts. The resulting closures in $Y$ are disjoint, so at least
one is totally disconnected by biconnectedness. Write $P$ for its
clopen and $F=\overline P^Y$. The open set
$$
O=Y\setminus\overline{T\setminus P}^{\,Y}
$$
has trace $P$ on the dense $T$, so its closure is $F$ and its boundary
lies in $D\setminus E$. The opposite clopen misses $F$.
[Splitting inside this closure](two-core-separators.md#splitting-inside-the-closure)
gives infinitely many pairwise disjoint noncompact closed separators
in $D\setminus E$, all boundaries of open sets with traces inside $H$.

In particular for two disjoint closed countable cores, apply the claim
separately in the original space to each. Deleting at most one point
of each gives infinitely many pairwise disjoint separators inside each
remaining core simultaneously. The separators constructed for one
core survive the other deletion unchanged, since their open sides
survive and the other point lies outside that core. The prescribed
clopens here are those of the original complements.

There is a stronger conclusion if $D$ originally contains no two
disjoint separators. Then every nonempty proper clopen has connected
closure by the [side closure argument](two-core-restoration.md#two-facts-about-separators).
Thus $E=\{p\}$ is necessary. Take $H$ as in the claim. Every nonempty
clopen $R$ accumulates at $p$. This follows from the claim if $R$
meets $H$, and otherwise $F(R)$ must meet $H\cup\{p\}$, which it can
do only at $p$. Consequently $R\cup\{p\}$ is connected for every
nonempty clopen $R$. For proper $R$, the closure of $R$ in $Y$ is
totally disconnected since it misses $(T\setminus R)\cup\{p\}$.
Every separator inside $D\setminus E$ in $Y$ now disperses $Y$.
Indeed each of its two open sides lies in the closure in $Y$ of its
own trace on $T$, a proper clopen. In this case the infinitely many
disjoint separators obtained after one deletion are dispersion sets.

In general the refinements can lose almost all of the original clopens.
In particular this argument does not control connected sets in the
exterior of a totally disconnected closure.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
