---
name: Selection principles and cover games on the Kolmogorov quotient
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [menger, rothberger, omega-menger, omega-rothberger, k-menger, k-rothberger, strategically-menger, strategically-rothberger, strategically-k-menger, strategically-k-rothberger, markov-menger, markov-rothberger, markov-k-menger, markov-k-rothberger, 2-markov-menger]
status: lean
lean: TopologyByExample.QuotientCoverTests.wins_iff
---
## Statement

Choose a class of covers of a space $X$ from the following list.

* Nonempty open covers.
* Families of proper open sets such that every finite subset of $X$
  lies in one member.
* Families of proper open sets such that every compact subset of $X$
  lies in one member.

At each turn $n\in\mathbb N$ the first player gives such a cover.
The second player selects either one member on each turn or finitely
many on each turn, according to a rule fixed in advance. The aim is
for every point, finite set or compact set respectively to lie in a
single selected member at some turn.

Suppose the choice may depend on the turn number and the current cover.
One may also allow the preceding cover, the whole history, or the
entire sequence of covers including future ones. For each such choice
of rules, the second player can achieve the aim on $X$ if and only
if the same is true on its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to Q$ be the quotient map and choose a section $s:Q\to X$.
Every open set of $X$ is a union of fibres of $q$, so taking inverse
images under $q$ and $s$ gives mutually inverse bijections between
the two collections of open sets. In particular both maps are
continuous and proper open sets correspond.

Pulling back a cover along either map preserves its class. Indeed,
the image of a singleton, a finite set or a compact set under a
continuous map is again of the same kind. A cover member containing
the image therefore pulls back to a member containing the original set.

Given a successful rule on one space, pull the covers on the other
space back to it, apply the rule, and pull the selections back along
the opposite map. This recovers members of the proposed covers and
preserves both the allowed sizes of selections and the covering
condition. Since each cover is translated independently, the new
rule uses only the allowed information. $\blacksquare$
