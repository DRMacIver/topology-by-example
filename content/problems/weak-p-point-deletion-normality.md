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

Is the
[Stone–Čech remainder with a weak non-P-point removed](../spaces/weak-p-point-deletion/index.md)
[normal](../properties/normal.md) in ZFC?

## What is known

In a topological space, a point $p$ is a *weak P-point* if it does not lie in the
closure of any countable set omitting $p$, and a *P-point* if every countable
intersection of neighbourhoods of $p$ is again a neighbourhood of $p$. The
[punctured remainder](../spaces/weak-p-point-deletion/index.md) is
$\mathbb{N}^* \setminus \{p\}$, where $\mathbb{N}^*$ is the
[Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) and $p$ is a
[weak P-point of $\mathbb{N}^*$ that is not a P-point](../theorems/weak-p-not-p-existence.md).

Under the [continuum hypothesis](../axioms/ch.md),
[every punctured remainder $\mathbb{N}^* \setminus \{q\}$ is not normal](../theorems/ch-puncture-nonnormality.md),
so in particular this space is not normal. Whether it is provably not normal in
ZFC, or whether it can be normal in some model where the continuum hypothesis
fails, is unknown. More generally, it is a known question in the literature which
points $q \in \mathbb{N}^*$ (and in particular which weak P-points that are not
P-points) have a normal punctured remainder $\mathbb{N}^* \setminus \{q\}$; that
general question does not by itself determine the status of this particular
choice of $p$.

Unconditionally in ZFC, the punctured remainder is
[Hausdorff](../spaces/weak-p-point-deletion/t2.md),
[weakly locally compact](../spaces/weak-p-point-deletion/weakly-locally-compact.md)
(hence locally compact), and
[ω-bounded](../spaces/weak-p-point-deletion/omega-bounded.md). It is
[not completely normal](../spaces/weak-p-point-deletion/completely-normal.md),
because it contains a
[clopen copy of $\mathbb{N}^*$](../spaces/weak-p-point-deletion/results/remainder-copy.md),
the remainder $\mathbb{N}^*$ is
[not completely normal](../spaces/stone-cech-remainder/completely-normal.md), and
[subspaces of completely normal spaces are completely normal](../theorems/subspace-completely-normal.md).
Neither local compactness, ω-boundedness, nor the failure of complete normality
settles normality.

## Why it matters here

This question concerns only whether the
[Stone–Čech remainder with a weak non-P-point removed](../spaces/weak-p-point-deletion/index.md)
is [normal](../properties/normal.md).
