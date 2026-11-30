---
name: Weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional
kind: implication
hypotheses: [t2, totally-disconnected, weakly-locally-compact]
conclusion: zero-dimensional
status: lean
lean: instance
references:
  - {source: willard, locator: "29.6, 29.7", note: "the locally compact Hausdorff case, by way of compact Hausdorff spaces"}
---
## Statement

Every Hausdorff, [totally disconnected](../properties/totally-disconnected.md),
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $X$ be Hausdorff, totally disconnected and weakly locally compact, let $W$ be
open and $x \in W$. Choose a compact neighbourhood $K$ of $x$; it is closed, since
$X$ is Hausdorff. Let $O$ be the intersection of $W$ with the interior of $K$, an
open set containing $x$, and $F = K \setminus O$, a closed subset of $K$ and so
compact.

The subspace $K$ is compact, Hausdorff and totally disconnected, since a connected
subset of $K$ is a connected subset of $X$. So the component of $x$ in $K$ is
$\{x\}$, and by the theorem that
[in a compact Hausdorff space the component of a point is the intersection of the clopen sets containing it](compact-t2-component-quasi-component.md),
$\{x\}$ is the intersection of the sets open and closed in $K$ that contain $x$.
So for every $p \in F$ some set $C_p$, open and closed in $K$, contains $x$ but not
$p$. The sets $K \setminus C_p$ are open in $K$ and cover the compact set $F$, so
finitely many of them do; the intersection $C$ of the corresponding sets $C_p$
($C = K$ if $F$ is empty) is open and closed in $K$, contains $x$ and misses $F$,
so $C \subseteq O$.

The set $C$ is closed in $K$, which is closed in $X$, so $C$ is closed in $X$. It
is open in $K$ and lies in the interior of $K$, an open set of $X$, so it is open
in $X$. So $C$ is open and closed in $X$, and $x \in C \subseteq W$.
$\blacksquare$
