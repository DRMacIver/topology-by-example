---
name: Refining a finite-power cover with repeated components
kind: general
concerns: {properties: [lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectivePowers.Family.attain
---
## Statement

Let $X_I$ be a [sum of binary projections](diamond-souslin-omitted-word.md),
$S\subseteq X_I$, and $\mathcal U$ a family of open sets
covering $S^m$ in $X_I^m$, where $m>0$. Fix summand indices
$\sigma(k)\in I$ for $k<m$ which miss some element of $I$.

Suppose $x\in S^m$ and $x_k$ extends the projection onto
$X_{\sigma(k)}$ of the row named by $(\alpha,\pi(k))$.
There exist extensions $q_k$ of these rows, identical whenever
$\pi(k)=\pi(l)$, such that a single member of $\mathcal U$
contains the product of the cones above
$p_{\sigma(k)}(q_k)$.

## Proof

Group the coordinates according to $(\pi(k),\sigma(k))$.
In each group replace all $x_k$ by one representative of
that group. The resulting tuple $y$ still belongs to $S^m$.
Choose a member of $\mathcal U$ containing $y$. Matching the
summands and finitely many bits in each coordinate suffices
to stay inside it.

For each distinct row number, start at the corresponding
integer row at height $\alpha$. All tested bits below $\alpha$
already agree with the relevant entries of $y$. At a later
tested position prescribe the values of the codes of $y$
on the summands required for this row. Equal summands with
the same row require the same value because of the replacement.
Since some summand is missing, one integer letter can realize
all these values. Process the finite list in increasing order,
extending to each required level before setting its next letter.

Use the resulting extension of each row at all occurrences
of its number. The product of the projected cones satisfies
every test for the chosen neighbourhood of $y$. $\blacksquare$
