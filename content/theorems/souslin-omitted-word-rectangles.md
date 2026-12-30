---
name: Open covers of finite powers of a sum of binary projections contain products of cones
kind: general
concerns: {properties: [lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectivePowers.Family.attain
---
## Statement

Let $X_I$ be a [sum of binary projections](diamond-souslin-omitted-word.md),
with the projections $p_i$ defined there. Let $S\subseteq X_I$, let $m>0$ be
finite, and let $\mathcal U$ be a family of open subsets of $X_I^m$ covering
$S^m$. Fix $\sigma:m\to I$ which is not onto.

Let $\alpha<\omega_1$ and $\pi:m\to\omega$, and let $x\in S^m$ be such that
each $x_k$ belongs to the cone above $p_{\sigma(k)}(\alpha,\pi(k))$ in
$X_{\sigma(k)}$. Then there are names $q_k$ for $k<m$, each naming an
extension of the node $(\alpha,\pi(k))$, with $q_k=q_l$ whenever
$\pi(k)=\pi(l)$, such that a single member of $\mathcal U$ contains the
product of the cones above $p_{\sigma(k)}(q_k)$ in $X_{\sigma(k)}$.
Extensions may be the nodes themselves.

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
