---
name: Proper subcontinua of indecomposable continua are nowhere dense
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.isNowhereDense
references:
- source: nadler-continuum-theory
  locator: 6.3, p. 88; 6.18–6.19, pp. 96–97
---
## Statement

A *continuum* is a nonempty compact connected Hausdorff space. A continuum
is *indecomposable* if it cannot be expressed as the union of two proper
subcontinua. Every proper subcontinuum of an indecomposable continuum is
nowhere dense.

## Proof

We first show that if two closed sets $M$ and $N$ cover a connected space $X$
and $M \cap N$ is connected, then $M$ and $N$ are connected. If $N$ is empty,
then $M = X$ is connected. Otherwise, suppose $M$ splits into disjoint closed
sets $A$ and $B$. The connected set $M \cap N$ lies wholly in one of them, say
$A$. Then $B$ and $N \cup A$ are disjoint closed subsets covering $X$, with
$N \cup A$ nonempty, so connectedness of $X$ forces $B = \emptyset$. Thus $M$
is connected; exchanging the roles of $M$ and $N$ gives the same for $N$.

Let $C$ be a proper subcontinuum of an indecomposable continuum $X$. We show
that $X \setminus C$ is connected. Suppose $X \setminus C$ splits into disjoint
nonempty relatively open sets, written as $U \cap (X \setminus C)$ and
$V \cap (X \setminus C)$ for open sets $U, V \subseteq X$, so that
$X \setminus C \subseteq U \cup V$ and $U \cap V \subseteq C$. Then the closed
sets $M = C \cup (X \setminus U)$ and $N = C \cup (X \setminus V)$ satisfy
$M \cup N = X$ and $M \cap N = C$. By the first paragraph, both $M$ and $N$
are connected (and compact, being closed in $X$). Since $U \cap (X \setminus C)$
is nonempty, $M$ misses some point of $U \setminus C$, so $M$ is proper;
similarly $N$ is proper. This contradicts indecomposability of $X$.

Therefore $X \setminus C$ is connected, so $\overline{X \setminus C}$ is a
nonempty compact connected subset of $X$ (nonempty because $C$ is proper).
Since $C$ and $\overline{X \setminus C}$ cover $X$ and $C$ is proper,
indecomposability forces $\overline{X \setminus C} = X$. Thus $C$ has empty
interior; being closed (compact in a Hausdorff space), $C$ is nowhere dense.
$\blacksquare$
