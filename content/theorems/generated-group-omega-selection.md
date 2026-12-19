---
name: The ω-Menger and ω-Rothberger properties pass to generated groups
kind: general
concerns:
  properties: [admits-topological-group-structure, omega-menger, omega-rothberger]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.omega_selection_of_omega
---
## Statement

Let $\iota\colon X\to G$ be continuous into a topological group
generated algebraically by $\iota(X)$. If $X$ is
[$\omega$-Menger](../properties/omega-menger.md), so is $G$.
The same holds for the
[$\omega$-Rothberger property](../properties/omega-rothberger.md).

## Proof

As in the [finite-power argument](generated-group-selection-powers.md),
group the words by their lists of signs. Given a sequence of $\omega$-covers of $G$, partition its indices into
infinite blocks, one for each finite tuple of
[signed word maps](topological-group-word-images.md). There are only
countably many tuples, since each word map is specified by a finite
list of signs.

Fix a block, with maps $W_j\colon X^{n_j}\to G$ for $1\le j\le m$.
For each cover $\mathcal U$ in the block take the open sets $V\subseteq X$
for which some $U\in\mathcal U$ satisfies
$$
\bigcup_{j=1}^m W_j(V^{n_j})\subseteq U.
$$
Every finite $S\subseteq X$ lies in such a $V$. Indeed, choose a single
$U$ containing the finitely many images of the tuples from $S$.
Around each tuple take a basic open rectangle mapped into $U$. For each
$x\in S$ intersect the factors chosen at all occurrences of $x$, and
take the union $V$ of these neighbourhoods. Each tuple from $V$ then
lies in the rectangle for some tuple from $S$. The empty word, if
present, has constant value the identity.

If $X$ itself qualifies as $V$ at some index, select the witnessing
$U$ there and choose arbitrarily at the remaining indices of this
block. Otherwise the families of $V$ are $\omega$-covers of $X$.
Apply the hypothesis on $X$ and replace each selected $V$ by one
witnessing $U$. In either case every finite set of letters lies in
a $V$ whose witness was selected.

Finally, express the elements of a finite subset of $G$ as a tuple
of words. In the block for these word maps, take a selected witness
for a $V$ containing all the letters used. This one member contains
the whole finite subset of $G$. $\blacksquare$
