---
name: Countable deletions preserve the Rothberger property
kind: general
concerns:
  properties:
  - rothberger
status: lean
lean: TopologyByExample.CountableDeletion.rothberger_of_rothberger
---
## Statement

Let $X$ be [Rothberger](../properties/rothberger.md). Refine its topology
by allowing countably many points to be deleted from open sets. The
refinement is Rothberger.

## Proof

Take a sequence of open covers of the refinement. If $X$ is empty,
choose arbitrarily. Otherwise, for each even turn and each $x\in X$,
choose a cover member $W$ containing $x$ and an original open
neighbourhood $V$ of $x$ with $V\setminus W$ countable. On the even
turns use the original Rothberger property to choose one such $V$ per
turn so as to cover $X$. The corresponding cover members $W$ miss at
most countably many points in all. Use the odd turns to cover those
points, choosing arbitrarily on any unused turns. $\blacksquare$
