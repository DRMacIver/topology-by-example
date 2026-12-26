---
name: Selecting from ω-covers on the Michael line
kind: general
concerns:
  spaces: [michael-line]
  properties: [omega-rothberger]
status: lean
lean: TopologyByExample.MichaelLine.withRationals.omegaRothberger
---
## Statement

Let $(x_\alpha)_{\alpha<\omega_1}$ be a sequence of real numbers such
that, for every $m\in\mathbb N$ and every residual subset $R$ of
$\mathbb R^m$, there is a $\delta<\omega_1$ for which
$$
(x_{\alpha_0},\ldots,x_{\alpha_{m-1}})\in R
\qquad\text{whenever}\qquad
\delta\le\alpha_0<\cdots<\alpha_{m-1}<\omega_1.
$$
Here a set is residual if its complement is
[meagre](../properties/second-category.md).
Then $S=\mathbb Q\cup\{x_\alpha:\alpha<\omega_1\}$, as a subspace of the
[Michael line](../spaces/michael-line/index.md), is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

We prove the following by induction on $m\ge 0$. For every finite set
$F\subseteq S$ and every sequence of ω-covers of $S$, one can select a
member from each cover so that, for every increasing $m$-tuple of
indices, some selection contains $F$ and all the corresponding terms
of the sequence. For $m=0$, choose sets containing $F$.

For $m>0$, fix $F$ and partition the covers into countably many infinite blocks.
In the first block enumerate all rational $m$-tuples, one per cover.
From each cover select a set $U$ containing $F$ and the coordinates
of its tuple. Write $V_U$ for the union of all ordinary open intervals
whose intersection with $S$ is contained in $U$. At a rational point
the Michael line has the ordinary neighbourhoods, so $V_U$ contains
all the coordinates of the assigned tuple.

The union of these $V_U^m$ is open and contains $\mathbb Q^m$, hence
is dense and residual in $\mathbb R^m$. The first block therefore
handles all tuples whose first index is at least some $\delta<\omega_1$.
For each $\alpha<\delta$ use a separate remaining block and apply the
induction hypothesis with $F\cup\{x_\alpha\}$ and $m-1$. This handles
all tuples starting at $\alpha$. Make arbitrary choices in unused blocks.

Finally partition the original sequence into infinite subsequences,
one for each pair $(F,m)$ with $F$ a finite subset of $\mathbb Q$.
Apply the result just proved to each subsequence. Every finite subset
of $S$ consists of finitely many rationals and terms from some finite
increasing list of indices, so these selections form an ω-cover.
$\blacksquare$

The same hypothesis on a sequence in a second countable space gives
[single selection from countable Borel ω-covers](tail-generic-borel-omega.md)
of its range.
