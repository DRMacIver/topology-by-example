---
name: Two prescribed covers suffice in the Rothberger game on finite Fortissimo powers
kind: general
status: lean
lean: TopologyByExample.Fortissimo.power_pairSchedule
concerns:
  properties: [strategically-rothberger, strategically-k-rothberger, omega-rothberger]
---
## Statement

Let $L$ be the [Fortissimo space on the countable ordinals](../spaces/fortissimo-aleph-one/index.md).
There is a fixed pairing of the natural numbers with
$\langle i,j\rangle\ge i$ such that in the
[Rothberger game](../properties/strategically-rothberger.md) on
each finite power $L^d$ the second player wins using just the inning
number $n=\langle i,j\rangle$ and the covers at $i$ and $n$.

The same schedule suffices with single choices from
[$\omega$-covers](../properties/omega-rothberger.md) or
[$k$-covers](../properties/strategically-k-rothberger.md), aiming
to have the selected members form a cover of the same kind.

## Proof

Every compact subset of $L$ is finite. Otherwise countably many
distinct isolated points in it, covered by their singletons and
the complement of this countable set, would preclude a finite
subcover. The same conclusion holds in finite powers by projection.
Thus in the three games the targets to be contained in one member
are respectively singletons, finite sets and compact sets, all finite.

Every legal cover has a countable subfamily still covering its targets.
For singletons repeat the cover against the
[finite product strategy](strategic-rothberger-cocountable-finite-products.md).
For the other two games set $X=L^d$. From the given family
$\mathcal U$ form the ordinary open cover $\{U^m:U\in\mathcal U\}$
of $X^m$ for each positive integer $m$. Take a countable subcover
by the same argument and retain the corresponding members $U$ for
all $m$. Each nonempty finite target is the range of a tuple, hence
lies in a retained member.

Write $B_a(y)$ for the tuples obtained by replacing any of the
$\infty$ entries of $y$ by ordinals at least $a$, including the unchanged tuple.
For each legal cover fix one countable ordinal $a$ such that for
every target $T$ some cover member contains $\bigcup_{y\in T} B_a(y)$.
To find it, form the family of open sets $V$ for which some cover
member contains $\bigcup_{y\in V} B_b(y)$ for some countable $b$.
This family covers the targets. Indeed, take boxes about the points
of a target inside a common cover member. Bound strictly the ordinals
omitted by any box factor containing $\infty$. One bound works for the
union of the finitely many boxes. The open sets $V$ refine the cover
and hence are proper when required. Pass to a countable subfamily
still covering the targets and bound its witnessing ordinals by $a$.

Fix a bijection $(i,j)\mapsto\langle i,j\rangle$ with
$\langle i,j\rangle\ge i$. For each $a$ list the finite subsets of
$(a\cup\{\infty\})^d$, with repetitions if needed. Let $a_i$ be the
ordinal assigned to cover $i$. In inning $n=\langle i,j\rangle$
look up the $j$th set $T$ on the list for $a_i$. If it is a target,
choose a member of cover $n$ containing $\bigcup_{y\in T}B_{a_n}(y)$.
Otherwise choose any member.

Fix a target $D$. Choose $i$ maximizing the number of positions
$(x,r)$ with $x\in D$ and $x_r$ an ordinal below $a_i$.
These sets of positions are nested and finite, so every ordinal
entry of a tuple of $D$ at least $a_i$ is at least every $a_n$. Replace all such entries
in $D$ by $\infty$. The resulting target occurs at some index $j$
on the list for $a_i$. At inning $\langle i,j\rangle$ the selection
therefore contains all of $D$.
$\blacksquare$
