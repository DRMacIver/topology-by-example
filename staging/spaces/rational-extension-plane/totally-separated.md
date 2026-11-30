---
value: false
status: lean
lean: TopologyByExample.RationalExtensionPlane.not_totallySeparatedSpace
references:
  - {source: steen-seebach-2e, locator: "Example 72, item 5, p. 92", note: "a different argument, with a supremum along the vertical line"}
---
We show that every set $A$ that is open and closed in $X$ and contains $(\sqrt{2}, 0)$ also
contains $(\sqrt{2}, 1)$. So these distinct points are not separated by a clopen set, and $X$ is
not totally separated.

Let $T = \{t \in \mathbb{R} : (\sqrt{2}, t) \in A\}$. The points $(\sqrt{2}, t)$ are not in $D$,
since $\sqrt{2}$ is irrational.

*$T$ is open in $\mathbb{R}$.* Let $t \in T$. Since $A$ is open, it is a neighbourhood of
$(\sqrt{2}, t)$, so it contains $D \cap U$ for some Euclidean open set $U$ containing
$(\sqrt{2}, t)$. For $t'$ close enough to $t$, the point $(\sqrt{2}, t')$ is in $U$, so by the
result that
[the closure of $D \cap U$ contains the Euclidean interior of $U$](results/closure-of-rational-points.md)
it lies in the closure of $D \cap U \subseteq A$, which is $A$ itself since $A$ is closed. So
$t' \in T$.

*$T$ is closed in $\mathbb{R}$.* The complement of $A$ is also open and closed, so the same
argument shows that $\mathbb{R} \setminus T = \{t : (\sqrt{2}, t) \notin A\}$ is open.

Since $\mathbb{R}$ is connected and $0 \in T$, we get $T = \mathbb{R}$, so $1 \in T$ and
$(\sqrt{2}, 1) \in A$. $\blacksquare$
