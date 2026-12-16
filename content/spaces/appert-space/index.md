---
name: "Appert space"
aliases: []
cross_ids:
  steen-seebach: [98]
  pi-base: S000096
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)"}
lean:
  type: TopologyByExample.Appert
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
references:
  - {source: steen-seebach-2e, locator: "Example 98, pp. 117–118", note: "on the positive integers, with $1$ as the special point"}
forms:
  subject: Appert space
---
## Definition

For $A \subseteq \mathbb{N}$ and $n \in \mathbb{N}$ let
$N(n, A) = |A \cap \{0, 1, \dots, n - 1\}|$ be the number of elements of $A$
below $n$. The set $A$ has *density zero* if $N(n, A)/n \to 0$ as $n \to \infty$,
and *density one* if its complement $\mathbb{N} \setminus A$ has density zero.

Let $X = \mathbb{N}$ and $p = 0$. A set $U \subseteq X$ is open if $p \notin U$,
or if $p \in U$ and $U$ has density one.

This is a topology. A subset of a set of density zero has density zero, since
$N(n, \cdot)$ is monotone; and the union of two sets of density zero has density
zero, since $N(n, A \cup B) \le N(n, A) + N(n, B)$. So the sets of density one
are closed under supersets and finite intersections, and $\mathbb{N}$ has
density one since $\emptyset$ has density zero. The condition on open sets
containing $p$ is therefore preserved by arbitrary unions and finite
intersections.

Every point other than $p$ is isolated. A set $C$ not containing $p$ is closed
exactly when it has density zero, and every set containing $p$ is closed, since
its complement does not contain $p$.

Every finite set has density zero, since $N(n, A) \le |A|$. A set $A$ and its
complement do not both have density zero, since
$N(n, A)/n + N(n, \mathbb{N} \setminus A)/n = 1$ for $n \ge 1$.

## Description

The space is [countable](countable.md) and [almost discrete](almost-discrete.md),
with $p$ its only non-isolated point. It is [totally separated](totally-separated.md),
since the points other than $p$ are clopen, but
[not extremally disconnected](extremally-disconnected.md). Every infinite set of
points other than $p$ has an infinite subset of density zero, which is closed and
discrete, so [every compact subset is finite](anticompact.md). Every point is closed
(a set containing $p$ is closed, and the other points are clopen), so the space is
T₁, and since
[anticompact T₁ spaces are sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md),
no sequence of points other than $p$ converges to $p$, although $p$ lies in the
closure of the other points.
