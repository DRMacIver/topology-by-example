---
name: Necessary hypotheses for boundedness of sequences converging to every point
kind: general
concerns:
  properties: [first-countable, countable-pi-weight, locally-compact, scott, d-space, t0]
status: lean
lean: TopologyByExample.ScottSequences.sharpness
references:
  - {source: he-2026-locally-compact-dcpo, locator: "Section 3", note: "The locally compact Scott dcpo used in the first example."}
---
## Statement

In a [first-countable locally compact Scott dcpo](first-countable-locally-compact-scott-d-space-implies-sober.md),
every sequence converging to every point has an upper bound.
Each of the four hypotheses is necessary. Given any one of
[first countability](../properties/first-countable.md),
[local compactness](../properties/locally-compact.md),
[the Scott topology](../properties/scott.md) and
[the $d$-space property](../properties/d-space.md), there is a
[$T_0$ space](../properties/t0.md) satisfying the other three with
an unbounded sequence $(s_i)$ converging to every point. When dropping
first countability we can retain
[countable $\pi$-weight](../properties/countable-pi-weight.md).

In each example we can require all the following at once. Write
$\le$ for the [specialisation order](../glossary/specialisation-preorder.md).
Open sets *test the order* on $M$ if for each $a,b\in M$ with
$a\not\le b$ one of those opens contains $a$ and misses $b$.

* The terms are pairwise incomparable and each point dominates only
  finitely many of them.
* There is a common lower bound $x$ such that no countable family
  of opens tests the order on $\downarrow x$.
* Each finite set of terms has a decreasing sequence of upper
  bounds. No lower bound of that decreasing sequence dominates
  two distinct terms of $(s_i)$.
* There are fixed compact antichains $C_i\subseteq\downarrow s_i$
  of cardinality $\mathfrak c$ without countable order tests.
  Each $C_i$ has a countable subset that is not a relative $G_\delta$
  and contains an injective sequence converging to every point
  of $C_i$. Every nonempty open set contains all of $C_i$ for
  every sufficiently large $i$.

## Proof

*Pairing sequences.* Use the [bounded example](scott-bounded-sequence-antichains.md)
as a first factor $X$, with terms $p_i$, common lower bound $b$
and compact antichains $A_i$. For the second factor $Y$ we need
a sequence $(q_i)$ satisfying three requirements.

1. It converges to every point of $Y$.
2. It has a common lower bound $c$.
3. Every finite set of terms has an upper bound, but the sequence
   as a whole has none.

In $X\times Y$ put
$$
s_i=(p_i,q_i),\qquad x=(b,c),\qquad C_i=A_i\times\{q_i\}.
$$
The sequence converges to every point, is unbounded by the second
coordinate and has incomparable terms by the first. Each point
dominates only finitely many terms since the complement of its
principal ideal is nonempty and open. The map $t\mapsto(t,c)$
would pull countable order tests on $\downarrow x$ back to
countable order tests on $\downarrow b$.

For a finite index set $F$, take the decreasing sequence of upper
bounds of the $p_i$ for $i\in F$ in the first factor. Pair every
one of these bounds with the same upper bound of the corresponding
$q_i$. A lower bound dominating two terms would project onto
such a lower bound in the first factor.

Each $C_i$ is homeomorphic and order-isomorphic to $A_i$. If $U\times V$
is a nonempty open rectangle then eventually $A_i\subseteq U$
and $q_i\in V$. Thus $C_i\subseteq U\times V$ eventually, which
gives the assertion for arbitrary nonempty open sets.

Products preserve [first countability](product-first-countable.md),
[local compactness](product-locally-compact.md),
[the $d$-space property](product-d-space.md) and [$T_0$](product-t0.md).
Here they preserve [the Scott topology](product-scott-core-compact.md)
as well, since $X$ is [core-compact](locally-compact-implies-core-compact.md).
It therefore suffices in each case to supply a second factor with
the other three properties and a sequence as above. The omitted
hypothesis must fail in the product by the boundedness theorem.

*Without first countability.* Take
[He's locally compact dcpo](../spaces/he-dcpo/index.md).
The sequence of [maximal points of height $j$](../spaces/he-dcpo/results/universal-sequence.md)
converges to every point. Every subsequence does too. Successively
pass to infinite subsequences. At step $i$ we can arrange that the
new subsequence has a lower bound $y_i$ with $h(y_i)>i$. Indeed,
choose a compact neighbourhood inside the nonempty open set of points
of height greater than $i$. A tail of the current subsequence lies
there. Apply the
[subsequence lower bound](scott-branching-lower-bound.md) with this
compact set and the given open set.

Every finite collection of $y_i$ has a common upper bound, since any
term of the last corresponding subsequence suffices. The heights tend
to infinity, giving convergence to every point and unboundedness.
Apply the subsequence lower bound once more to a tail of $(y_i)$, using a
compact neighbourhood and the whole space as open set. The resulting
subsequence has all three required properties.

The second factor has a [countable $\pi$-base](../spaces/he-dcpo/countable-pi-weight.md).
So does the first, since a countable open local base at its greatest
point refines every nonempty open set. This gives
[countable $\pi$-weight of the product](product-countable-pi-weight.md).

*Without local compactness.* The [space of trees with nested supports](../spaces/support-scott/index.md)
is a [second-countable](../spaces/support-scott/second-countable.md)
[Scott](../spaces/support-scott/scott.md) [$d$-space](../spaces/support-scott/d-space.md).
It has a [sequence with the three requirements](../spaces/support-scott/results/unbounded-sequence.md).

*Without the Scott topology.* Use a partially ordered set with a
point $c$, incomparable points $q_i$ above $c$, and for each $n$
a decreasing column $a_{n,0}>a_{n,1}>\cdots$ lying above precisely
the $q_i$ with $i\le n$. Points of different columns are incomparable.
Also put a family of incomparable points below $c$, one for each
subset of $\mathcal P(\mathbb N)$. Take as opens the empty set
and the upper sets containing a tail of $(q_i)$.

Every point dominates only finitely many $q_i$, so the complement
of each principal ideal is open. Thus the specified order is the
specialisation order. The sequence converges to every point, has
lower bound $c$ and has the required finite upper bounds.
At $y$ a countable base consists of the upper closures of
$\{y\}\cup\{q_i:i\ge n\}$. A convergent sequence together with its
limit is compact, and taking the upper closure preserves compactness
because open sets are upper. Every nonempty subset has a maximal
element, taking the highest occupied position in any occupied
column if there is one. Thus every nonempty directed set has a
greatest element, proving the $d$-space property.
The points below $c$ ensure that even in this factor countably many
opens cannot test the order on $\downarrow c$. Such tests would
give an injection of $\mathcal P(\mathcal P(\mathbb N))$ into
$\mathcal P(\mathbb N)$.

*Without directed completeness.* Use the [upper-set topology on the natural numbers](../spaces/nat-upper-alexandrov/index.md).
This is a [$T_0$](../spaces/nat-upper-alexandrov/t0.md)
[Scott space](../spaces/nat-upper-alexandrov/scott.md).
Each point has a least open neighbourhood, its compact upper cone.
The sequence $q_i=i$ does the job. $\blacksquare$
