---
name: Rothberger and $k$-Rothberger imply $\omega$-Rothberger
kind: implication
hypotheses: [rothberger, k-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_rothberger_kRothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) space that is
[$k$-Rothberger](../properties/k-rothberger.md) is
[$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $(\mathcal U_j)_{j\in\mathbb N}$ be a sequence of $\omega$-covers
of $X$. First fix a natural number $r$. We shall make one choice per
index so that every $r$-tuple of points of $X$ lies in a single chosen
member.

Partition the indices into infinitely many infinite sets $B_n$. Let
$\mathcal V_n$ consist of the open sets $V\subseteq X$ for which one
can make a choice at each index in $B_n$ so that every $r$-tuple from
$V$ lies in a single chosen member.

Every compact $K\subseteq X$ lies in some member of $\mathcal V_n$.
Indeed, by the [compact tuple theorem](rothberger-compact-tuples.md)
with $E=\varnothing$, there are choices on $B_n$ of which finitely
many already suffice for all $r$-tuples in $K$. For each $x\in K$
let $W_x$ be the intersection of those among these finitely many
sets that contain $x$, taking $X$ for an empty intersection. The
same choices work on $V=\bigcup_{x\in K}W_x$. For each entry of a
tuple from $V$, take a point $x$ of $K$ whose $W_x$ contains that
entry. A chosen set among the finitely many containing all these
points of $K$ contains the original entries as well.

If some $\mathcal V_n$ contains $X$, its witnessing choices suffice.
Otherwise the $\mathcal V_n$ are $k$-covers. Choose $V_n\in\mathcal V_n$
forming a $k$-cover and combine their witnessing choices on the disjoint
sets $B_n$. Every tuple lies in one $V_n$ since its set of entries is
finite and hence compact.

Finally partition the original indices into infinitely many infinite
sets, one for each $r$, and apply the preceding argument separately
on each. Each finite subset of $X$ can be listed as a tuple, so the
selections form an $\omega$-cover. $\blacksquare$
