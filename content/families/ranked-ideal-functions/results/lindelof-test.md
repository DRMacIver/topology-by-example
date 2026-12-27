---
name: 'A binary test for Lindelöfness'
order: 2
status: lean
lean: TopologyByExample.IdealPoint.System.lindelof_iff
---
## Statement

Let $X_{\mathcal I}=D\cup\{p\}$ be the
[one-point space](../../ideal-point-spaces/index.md) of an ideal
of countable sets. For a second countable Hausdorff space $Y$
with at least two points,
$$
 C_p(X_{\mathcal I},Y)\text{ is Lindelöf}
 \quad\Longleftrightarrow\quad
 \mathcal I\text{ is Lindelöf in }2^D.
$$
The implication from right to left holds for every second
countable target.

## Proof

*Necessity.* The ideal is a [closed subspace](binary.md).

*Sufficiency.* Suppose $\mathcal I$ is Lindelöf. Fix an open cover
of the function space and a countable base for $Y$.

For a finite list $P$ of basic conditions on labels and a basic
open set $V$ in $Y$, call a finite set $S\subseteq D$ admissible
if the cylinder given by $P$ and
$f(\{p\}\cup S)\subseteq V$ refines a cover member. Either some
$A\in\mathcal I$ meets every admissible $S$, or the clopen sets
$$
  \{A\in\mathcal I:A\cap S=\varnothing\}
$$
for admissible $S$ cover the ideal. In the latter case take a
countable subcover.

Starting with an empty set of labels, include for each $P,V$ either
the chosen $A$ or all the finite sets of the chosen subcover. Use
only lists $P$ supported on labels present at the start of the step.
There are countably many choices at each step. After countably many
steps the union $M$ is countable and contains the selections for
every finite list on $M$.

Given $f$, replace its values off $M\cup\{p\}$ by $f(p)$.
This leaves a continuous function, since exceptional sets only
shrink. Around it take a basic cylinder refining a member of the
cover. Keep the restrictions on $M$ as $P$. For the other finitely
many restrictions, including the one at $p$, use a single basic
neighbourhood $V$ of $f(p)$. There is thus an admissible set
disjoint from $M$, which rules out the first alternative above.

The small set $\{d:f(d)\notin V\}$ misses some selected admissible
$S\subseteq M$. The corresponding cylinder contains $f$ and uses
only labels in $M$. There are countably many such cylinders, so
choosing a cover member for each suffices. $\blacksquare$
