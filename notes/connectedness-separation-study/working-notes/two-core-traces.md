# Splitting individual traces and exhausting both sides of a cut

This informal argument continues the [diagonal proof](two-core-diagonal.md).
It applies in the remaining case of the two-core problem. The distinction
between a one-sided trace and a common boundary is essential.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point. Let $D$ be a closed countable dispersion set and $T=X\setminus D$.
For a nonempty clopen $H$ of $T$ write
$$
L(H)=D\cap\overline H^X.
$$
For a partition $T=H\sqcup K$ into two nonempty clopens, put
$S(H,K)=L(H)\cap L(K)$. This is a closed separator. Every $L(H)$ is
infinite by finite removal (for $H=T$ use that $D$ itself disperses $X$).

We may first [remove at most one point](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReduction.lean)
to eliminate compact countable separators. Use $X,D$ for the residual space
and core. In particular every $L(H)$ is now noncompact. The residual cores
of a two-core candidate are still closed, disjoint and countable.

## A countable family inside the traces

There are countably many infinite closed discrete sets $E_j\subseteq D$
such that each $L(H)$ contains at least one $E_j$.

Use codes for nonempty clopens of $T$ recording both sides by unions of
basic opens, as in the diagonal proof, allowing an empty complement.
Denote the clopen at code $p$ by $H_p$. For each nonempty member
$V$ of a countable base of the code space put
$$
I_V=\bigcap_{p\in V} L(H_p).
$$
These sets are closed in $X$. We show that every code $p$ has a basic
neighbourhood with noncompact $I_V$.

Otherwise take a decreasing basic neighbourhood base $V_j$ at $p$ with
all $I_{V_j}$ compact, fixing a common nonempty basic open on the chosen
side already at $V_0$. Write $I_j=I_{V_j}$. For each $j$ and each
$d\in I_{j+1}\setminus I_j$ there is a code in $V_j$ whose trace
misses $d$. We cannot simply choose infinitely many codes at a fixed
stage, since they need not converge to $p$. Instead use the following
compact exhaustion argument.

Fix a complete metric on $X$ and enumerate $D$ by $d_j$. Start with
$R_0=L(H_p)$. At stage $j$ let $C_j=R_j\cap I_j$, which is compact.
Inside the compact set $R_j\cap I_{j+1}$, the part outside the open
$2^{-j}$-neighbourhood of $C_j$ misses $I_j$. Cover that part by
complements of traces of codes in $V_j$ and take a finite subcover.
If $d_j\notin I_j$, also take a code in $V_j$ missing $d_j$ in its trace.
Intersect $R_j$ with the finitely many selected traces to form $R_{j+1}$.
Thus $C_{j+1}$ lies within $2^{-j}$ of $C_j$, with the neighbourhood of
the empty set taken to be empty.

The union of the $C_j$ is totally bounded. Indeed, its tail from $m$
onwards lies within $\sum_{j\ge m}2^{-j}$ of the compact $C_m$, and
each initial segment is a finite union of compact sets. By the extra
test at $d_j$, every point of $\bigcap_j R_j$ belongs to some $C_j$.
The intersection is closed, so it is compact by completeness.

Intersect $H_p$ with the chosen clopens. The result contains the fixed
basic open and is clopen in $T$ by joint continuity, since only finitely
many codes were used at each stage and they converge to $p$. Its trace
is contained in $\bigcap_j R_j$, contrary to noncompactness.

For each noncompact $I_V$ take an infinite uniformly separated subset,
possible since it is closed in a complete metric. These are the promised
$E_j$. The proof also works for a countable family of designated cores
by pooling their lists.

## Two kinds of constraints on a colouring

Now code two disjoint nonempty **ambient open** sides $H,K$ with
$X\setminus(H\cup K)\subseteq D$, again by lists of basic opens.
Use $S(H,K)=\overline H^X\cap\overline K^X$. This extends the earlier
notation since $T$ is open. For each nonempty basic set $V$ of codes form
$$
J_V=\bigcap_{p\in V}S(H_p,K_p).
$$
Colour $D$ with countably many colours, giving every $E_j$ and every
infinite $J_V$ infinitely many points of every colour. A countable
schedule using fresh points suffices. For two disjoint cores we may
use these requirements simultaneously for each core and their union.

Each $L(H)$ now meets every colour in an infinite closed discrete
subset of $X$. In particular, for any nonempty selection of colours,
restore just the points of $D$ of those colours to $T$. Every nonempty
clopen of the restoration meets each restored colour in an infinite
closed discrete set. Indeed its trace on $T$ is nonempty and clopen
by density, and all the restored points in the closure of that trace
belong to the clopen.

Now suppose $S(H,K)$ misses even one colour. Every basic neighbourhood
of this code has finite $J_V$. The elementary diagonal from the
[ultrafilter lemma](two-core-diagonal.md#a-lemma-about-bases-of-free-ultrafilters)
uses only this finiteness once the code is chosen. It yields pairs
$H_i,K_i$ converging in code to $H,K$ with
$$
S(H,K)\cap\bigcap_i S(H_i,K_i)\quad\text{finite}.
$$
For $m\in\mathbb N$ put
$$
H^m=H\cap\bigcap_{i\ge m}H_i,\qquad K^m=K\cap\bigcap_{i\ge m}K_i.
$$
These are increasing open exhaustions of $H,K$. At any point of $H$
a basic open witnessing membership occurs in all sufficiently late
codes. Only finitely many further open conditions remain to check for
membership in any $H^m$. The same holds on the other side. Each stage
has boundary contained in $D$, since on $T$ it is an intersection of
relatively closed sets as well as being open.
To ensure finite common trace at **every** stage, use the particular
diagonal construction. Each $d_i$ outside the initial finite $J_{V_0}$
is excluded at its assigned index $i$, so removing the first $m$ tests
loses at most $m$ exclusions. Consequently
$$
\overline{H^m}^{\,X}\cap\overline{K^n}^{\,X}
\quad\text{is finite for every }m,n.
$$
Indeed take the tail starting at $\max(m,n)$. One can keep both
exhaustions nonempty from the start by fixing basic opens on each side
at the initial neighbourhood.

## A restriction on connected subsets

At least one of the two exhaustions has no nondegenerate connected
subset without a dispersion point in any stage closure. Otherwise take
one such set on each side. Their intersection is finite. Removing it
from one set preserves nondegenerate connectedness by finite removal,
contradicting biconnectedness of $X$.

On that side, deleting at most one point makes every stage closure
totally disconnected. Indeed each stage has at most one nondegenerate
component, and the existing ones are nested. A dispersion point of a
larger component must belong to every smaller nondegenerate component
and disperse it, so uniqueness gives one common point.

This gives a consequence in the original space or a **single puncture**.
Take the first nonempty stage on that side after the possible deletion.
In the punctured space its closure is totally disconnected, is proper
because it misses the opposite open side, and still has boundary in
the residual core. By [splitting that closure](two-core-separators.md#splitting-inside-the-closure)
we obtain infinitely many pairwise disjoint separators in the residual
core. The punctured space is still a candidate by finite removal.

In particular, if retaining one colour gives a disconnected restoration,
take the two ambient open sides obtained by removing each side's
closure from $X$. They cover the restoration by relative closedness
of its sides, and have common boundary missing the retained colour.
Thus the exhaustions include the restored points themselves.
Consequently, if neither $X$ nor any of its single punctures admits
two disjoint separators in the residual core, every single colour gives
a connected restoration. No claim about its finite punctures is needed.

The argument does not give a dispersion point for the closure of the
union of the stages on the selected side. Taking the
closure after the increasing union can add points of $D$ that occur
in no stage closure. Even the union of increasing totally disconnected
spaces need not be totally disconnected.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
