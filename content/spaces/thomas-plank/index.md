---
name: "Thomas plank"
aliases: ["Thomas's plank"]
cross_ids:
  steen-seebach: [93]
  pi-base: S000091
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThomasPlank"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
forms:
  subject: the Thomas plank
---
## Definition

Let $S = \mathbb{R} \cup \{\infty\}$ be the [Fort space](../../families/fort-spaces/index.md) on the
real numbers: every real number is isolated, and the neighbourhoods of $\infty$ are the sets
containing $\infty$ whose complement is finite. Let $[0, \omega] = \mathbb{N} \cup \{\omega\}$, in
which every natural number is isolated and the neighbourhoods of $\omega$ are the sets containing
$\omega$ and all but finitely many natural numbers. The product $T = S \times [0, \omega]$ is
compact and Hausdorff, and its *corner* is the point $(\infty, \omega)$. The **Thomas plank** is
the subspace
$$D = T \setminus \{(\infty, \omega)\}.$$

For a natural number $n$ the *row* of $n$ is $S \times \{n\}$, and for a real number $x$ the
*column* of $x$ is $\{x\} \times [0, \omega]$. The *right edge* is $\{\infty\} \times \mathbb{N}$
and the *top edge* is $\mathbb{R} \times \{\omega\}$.

Equivalently, $D$ is the following space of points in the plane. Let
$L_0 = \{(t, 0) : 0 < t < 1\}$ and, for $i \ge 1$, $L_i = \{(t, 1/i) : 0 \le t < 1\}$, and let
$X = \bigcup_{i \ge 0} L_i$. For $i \ge 1$ every point of $L_i$ other than $(0, 1/i)$ is isolated,
and the neighbourhoods of $(0, 1/i)$ are the subsets of $L_i$ containing it with finite complement
in $L_i$; the sets $\{(t, 0)\} \cup \{(t, 1/i) : i \ge m\}$, for $m \ge 1$, form a neighbourhood base
at $(t, 0)$. Indeed, choose a bijection $\varphi$ from $\mathbb{R}$ onto the interval $(0, 1)$, and
send $(x, n)$ to $(\varphi(x), 1/(n + 1))$, $(\infty, n)$ to $(0, 1/(n + 1))$ and $(x, \omega)$ to
$(\varphi(x), 0)$. This is a bijection from $D$ onto $X$. In $D$ the points $(x, n)$ are isolated,
being products of isolated points; a basic neighbourhood of $(\infty, n)$ is $N \times \{n\}$ with
$N$ a cofinite subset of $S$ containing $\infty$; and a basic neighbourhood of $(x, \omega)$ is
$\{x\} \times M$ with $M$ a neighbourhood of $\omega$. These correspond exactly to the
neighbourhoods just described in $X$.

## Description

The plank $T$ is compact, Hausdorff, zero-dimensional and scattered, and $D$ is an open subspace of
it, so $D$ is [weakly locally compact](weakly-locally-compact.md),
[totally separated](totally-separated.md) and [scattered](scattered.md). Each row is an open copy
of the Fort space on $\mathbb{R}$, and each column an open copy of $[0, \omega]$; both are
Fréchet–Urysohn, so $D$ is [Fréchet–Urysohn](frechet-urysohn.md), but the rows make it
[not first countable](first-countable.md). Its uncountably many isolated points mean that it does
[not satisfy the countable chain condition](countable-chain-condition.md).

The right edge and the top edge are disjoint closed sets without disjoint neighbourhoods, so $D$ is
[not normal](normal.md), and the tails of the right edge show that it is
[not countably paracompact](countably-paracompact.md); both follow from the theorem on
[products with one point removed](../../theorems/deleted-product-not-normal.md), since countably many
neighbourhoods of $\infty$ in $S$ have a common real point. For distinct real numbers
$x_0, x_1, x_2, \dots$, the function equal to $m$ at $(x_m, m)$ for each $m$, and to $0$ elsewhere,
is continuous and unbounded, so $D$ is [not pseudocompact](pseudocompact.md).
