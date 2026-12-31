---
name: Selection principles for finite intersections and Schreier sets
lean: TopologyByExample.LaverMasks.Principles
consistency: Both principles hold in the extension by the countable support iteration of Laver forcing of length $\omega_2$ over a model of CH.
references:
  - source: repovs-zdomskyy-productively-hurewicz
    locator: '§2'
    note: 'consistency via the Laver model. Section 2 treats Hurewicz products using finite sets of limits. The proof for the selection principle here is given in Finite intersections after iterating Laver forcing.'
---
## Statement

Consider a family $\mathcal H$ of subsets of $\mathbb N$. Suppose
that for every sequence $(A_i)$ of subsets of $\mathbb N$ there is
a function $f\colon\mathbb N\to\mathbb N$ satisfying the following
two conditions.

* Whenever $f(i)=0$, some member of $\mathcal H$ is contained in $A_i$.
* For each $x\in\mathcal H$ and all sufficiently large $i$, either
  $f(i)=0$ or some $j<f(i)$ belongs to $x\setminus A_i$.

Suppose also that $D_n\subseteq\mathbb N$ meets every finite
intersection of members of $\mathcal H$ for each $n\in\mathbb N$.
The empty intersection means $\mathbb N$.

The **selection principle for finite intersections** says that under
these hypotheses there is a function $d\colon\mathbb N\to\mathbb N$
such that each finite intersection meets
$D_n\cap\{j:j<d(n)\}$ for all sufficiently large $n$.

The axiom is the conjunction of this principle and the
[selection principles for Schreier sets](schreier-principles.md).
Both hold in the [Laver model](../theorems/laver-intersections-model.md).
The principles for Schreier sets fail under [CH](ch.md).

## Motivation

For a countable family of open sets take the sets of indices covering
the individual points of the space. Finite intersections then record the
indices of opens containing a given finite set. This gives a way to pass
from [Hurewicz selection](../properties/hurewicz.md) on the space
to [Hurewicz selection on finite powers](../theorems/laver-hurewicz-powers.md)
when the space is [ω-Lindelöf](../properties/omega-lindelof.md).
