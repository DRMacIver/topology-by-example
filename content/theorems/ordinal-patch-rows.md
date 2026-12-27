---
name: 'Matching labels to ladders'
kind: general
status: lean
lean: TopologyByExample.OrdinalPatches.Construction.rows
---
## Statement

Let $D_\alpha\subseteq\Omega=\omega_1$ for each $\alpha<\omega_1$.
There is a [table of labels](../families/ordinal-patches/index.md)
$f_i(\alpha)$ with the following matching property.

Call $\alpha$ *eligible* if there is a
[ladder](../families/ordinal-patches/results/extent.md)
$s_j$ below $\alpha$ in $D_\alpha$ and an infinite
$I\subseteq\mathbb N$ such that for each $i\in I$,
$f_i(s_j)=s_j$ for all sufficiently large $j$.
At every eligible $\alpha$ some ladder $s_j$ in $D_\alpha$
has limits $t_i=\lim_j f_i(s_j)\le\alpha$ for all $i$
in the ordinary ordinal topology, with
$$
\begin{aligned}
 t_i<\alpha&\ \Longrightarrow\ f_i(\alpha)=t_i,\\
 t_i=\alpha,\quad i\le j+1&\ \Longrightarrow\ f_i(s_{j+1})>s_j.
\end{aligned}
$$

## Proof

Construct the rows in increasing order of $\alpha$. Eligibility
uses only earlier rows. At an ineligible stage choose any listing
of $[0,\alpha]$ with infinitely many occurrences of $\alpha$.
Such a listing exists by [countability](../spaces/omega-one/results/initial-segments-countable.md).

*Simultaneous limits.* At an eligible stage take a witnessing
ladder. Its rows lie in $[0,\alpha]^{\mathbb N}$, compact by
compactness of the ordinal interval and the product theorem.
It is first countable, so the sequence has a convergent subsequence.
Keep this subsequence and write $t_i$ for its limits. For each
$i\in I$ the entries eventually equal the ladder points, so
$t_i=\alpha$.

*Completing the row.* Put $f_i(\alpha)=t_i$ whenever $t_i<\alpha$.
The remaining positions include the infinite set $I$, so they
can list every predecessor and still repeat $\alpha$ infinitely often.

*Spacing the ladder.* After keeping $s_j$, choose the next term
far enough out that all coordinates $i\le j+1$ with $t_i=\alpha$
exceed $s_j$. There are finitely many such requirements, all
eventually satisfied by convergence. This thinning leaves the
limits unchanged. $\blacksquare$
