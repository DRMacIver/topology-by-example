---
name: The two kinds of closed sets
status: lean
lean: TopologyByExample.Ostaszewski.closed_dichotomy
---
## Statement

Every closed set in $O$ is either countable and compact or has
countable complement.

## Proof

An uncountable closed set [contains a tail](tail.md), so its
complement is countable. A countable closed set $F$ lies in some
$B_\beta$. Choose $\gamma>\beta$ where diamond guesses $F$, so
$D_\gamma=F$. If $F$ were noncompact, its closure in $B_\gamma$
would be $F$ itself and the construction would put every point of
$L_\gamma$ in its closure in $O$. This contradicts closedness. $\blacksquare$
