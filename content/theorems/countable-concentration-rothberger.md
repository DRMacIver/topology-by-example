---
name: Concentration on a countable set gives Rothberger selections
kind: general
concerns:
  properties: [rothberger, lindelof]
status: lean
lean: TopologyByExample.MichaelModification.rothberger_of_concentrated
---
## Statement

Let $D$ be a countable subset of $X$. If every open neighbourhood of
$D$ has countable complement, then $X$ is
[Rothberger](../properties/rothberger.md).

## Proof

Given a sequence of open covers, assign distinct even turns to
the points of $D$ and choose a member covering the assigned point.
Choose any member on each unused even turn. Their union is an open
neighbourhood of $D$, so at most countably many points remain.
Assign them distinct odd turns and choose a member covering each
assigned point, making arbitrary choices on the unused turns.
The covers are nonempty even when $X$ is empty. $\blacksquare$
