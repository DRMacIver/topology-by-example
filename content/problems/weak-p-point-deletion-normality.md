---
name: Normality after deleting a weak non-P-point
origin: here
status: open
literature_search: >-
  We checked Hart and van Mill’s updated Question 13 and its discussion of special
  points, and van Mill’s proof of nonnormality under CH, without finding an
  unconditional normality decision for this linked-family choice; the survey’s
  general question does not establish that this particular case is open or independent.
properties:
- normal
cells:
- space: weak-p-point-deletion
  property: normal
references:
- source: hart-van-mill-2025
  locator: Question 13, p. 5
- source: van-mill-1986-puncture
  locator: Theorem and proof, pp. 81–83
---
## Statement

Is the [remainder with a weak non-P-point removed](../spaces/weak-p-point-deletion/index.md) normal? More generally, which weak P-points $p$ that are not P-points have a normal punctured remainder $\mathbb N^*\setminus\{p\}$?

## Context

Under the continuum hypothesis, [every punctured remainder is nonnormal](../theorems/ch-puncture-nonnormality.md), including this one. The question here asks for a decision without that additional assumption.

The updated survey asks which points yield nonnormal punctured remainders. This general question does not establish that the particular choice in this construction is unresolved or independent; determining its normality requires a further argument.

The punctured space is locally compact and ω-bounded. It is not completely normal, since it contains a clopen copy of $\mathbb N^*$. Neither fact settles normality.
