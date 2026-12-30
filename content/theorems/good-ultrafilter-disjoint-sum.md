---
name: Good ultrafilters on disjoint supports
kind: general
concerns: {properties: [countable-sets-closed, star-compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.sum_good
---
## Statement

Let $p$ be an ultrafilter on $I$ and $q_i$ ultrafilters on $A$. Suppose
they are all [good for the same set](good-ultrafilter-countable-avoidance.md)
$L$. Call the members of an ultrafilter its *supports*. If the $q_i$ have
pairwise disjoint supports $S_i\in q_i$, then the ultrafilter $q$ on $A$
defined by
$$
B\in q\quad\Longleftrightarrow\quad\{i:B\in q_i\}\in p
$$
is also good for $L$. We call $q$ the *sum* of the $q_i$ along $p$.

## Proof

Given $B_s\in q$ for finite $s\subseteq L$, use goodness of $p$ to refine
$\{i:B_s\in q_i\}$ by intersections of $D_a\in p$, $a\in L$.
At each $i$ use goodness of $q_i$ to refine the sets $B_s$ that belong
to $q_i$, replacing the other requirements by $A$. Denote the resulting
members of $q_i$ by $E_{i,a}$.

Put $V_a=\bigcup_{i\in D_a}(S_i\cap E_{i,a})$. The definition of the sum
gives $V_a\in q$. If $x$ belongs to each $V_a$ for $a$ in a nonempty
finite set $s$, disjointness gives **one** $i$ witnessing all those
memberships. Then $i\in\bigcap_{a\in s}D_a$, so $B_s\in q_i$.
The second refinement now gives $x\in B_s$. $\blacksquare$
