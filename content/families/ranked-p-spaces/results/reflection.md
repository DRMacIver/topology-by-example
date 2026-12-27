---
name: 'Refining a cover by tests on a common set of labels'
order: 6
status: lean
lean: TopologyByExample.RankedP.reflected_cylinders
---
## Statement

Let $\mathcal U$ be an open cover of $X_s$. There is a set $M$
of at most $\mathfrak c$ labels such that every admitted $a$
satisfies a test of the form
$$
r(a)\le r,\qquad P\subseteq S(a),\qquad N\cap S(a)=\varnothing,
$$
where $r$ is the rank of some label in $M$ or $\infty$, and
$P,N$ are countable subsets of $M$. All admitted labels passing
this test have their supports in a single member of $\mathcal U$.

## Proof

*Choosing the labels.* For each triple $(r,P,N)$ consider the
family $T$ of sequences of admitted labels of ranks below $r$
such that adding all entries to the negative test $N$ suffices
to obtain the asserted refinement. Include in $M$ the labels
given by [avoidance](avoidance.md) for this $T$.

The [closure lemma](hull.md) gives $M$ satisfying all these
requirements. On a countable set $K$ use all triples drawn
from $K$, including the unrestricted rank bound. There are
at most $\mathfrak c$ such triples. Every triple from $M$
arises on some countable $K\subseteq M$.

*Changing the negative tests.* Given $a$, choose the least
available $r\ge r(a)$. At the [truncation](admission.md)
$S(a)\cap M$, take a basic neighbourhood inside a cover
member. Its positive tests $P$ already lie in $M$. Discard
all negative tests on labels which are unadmitted or whose
rank is at least $r$. No such label can occur in the support
of an admitted label of rank at most $r$.

Let $N$ be the remaining negative tests inside $M$. They miss
$S(a)$. If no others remain we have the required refinement.
Otherwise enumerate the remaining external tests in a sequence,
repeating entries if necessary. It belongs to $T$ and avoids
the chosen labels for this triple. Every chosen rank below $r$
is below $r(a)$ by minimality. Thus avoidance gives a sequence
in $T$ inside $M$ missing $S(a)$. Add its entries to $N$. The
resulting test covers $S(a)$ and refines the cover as required. $\blacksquare$
