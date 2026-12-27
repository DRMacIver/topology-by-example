---
name: 'Choosing traces and almost disjoint sets together under CH'
kind: general
concerns:
  properties: [weight-at-most-c]
axioms: [ch]
status: lean
lean: TopologyByExample.EscapingTraces.code_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Let $\mathcal B$ be an open base of size at most $\aleph_1$ for
a nonempty space $X$. There is a
[trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md)
using $\mathcal B$.

## Proof

List the members of $\mathcal B$ and the subsets of $\mathbb N$
in parallel as $B_i,S_i$ for $i<\omega_1$, filling unused positions
with empty sets. At step $i$ choose a trace $A_i$ for $B_i$, then
$F_i\subseteq\mathbb N$ and an ultrafilter $p_i$ on $X$.

Maintain pairwise almost disjointness of the sets $F_j$ and the
equivalences
$$
 n\in A_l\iff B_l\in p_j
$$
for each assigned pair $j,l$ and all sufficiently large $n\in F_j$.
For a finite list of the assigned $B_l$, a *pattern* gives membership
or nonmembership in each of them. Its occurrence at an integer refers
to membership in the corresponding traces. Maintain two further conditions.

* For each finite list, the patterns at all sufficiently large integers
  occur at points of $X$.
* Every pattern realised in $X$ occurs at arbitrarily large integers
  outside any prescribed finite union of assigned $F_j$.

*Adding a trace.* The earlier indices form a countable set.
Exhaust it by increasing finite sets $L_k$. For fixed $k$ and every
large enough $n$, choose a point realising the pattern at $n$ on $L_k$.
Require also that if $n\in F_j$ for $j\in L_k$ the point belongs
to $B_i$ exactly when $B_i\in p_j$. At most one such $j$ occurs for
large $n$. When it does, $p_j$ decides the old pattern as at $n$,
and it also decides $B_i$. The intersection of these finitely many
choices in $p_j$ is nonempty.

At $n$ take a point $g(n)$ meeting these requirements for the largest
feasible $k\le n$, or any point if none is feasible. Each fixed
requirement is eventually satisfied.
List witnesses $w_k\in X$ for every realised pattern on every finite
list including the new coordinate, repeating each infinitely often.
By the second condition choose strictly increasing $r_k$ outside
$\bigcup_{j\in L_k}F_j$ realising the pattern of $w_k$ on $L_k$.
Replace $g(r_k)$ by $w_k$. These changes respect both eventual
requirements since the $L_k$ exhaust the old indices.
Set $A_i=\{n:g(n)\in B_i\}$. The function $g$ now witnesses
the first condition on enlarged lists, and the $r_k$ witness the second.

*Meeting an infinite set.* If $S_i$ is finite or already meets some
$F_j$ infinitely, take $F_i=\varnothing$ and any $p_i$.
Otherwise take a free ultrafilter $q$ on $\mathbb N$ containing $S_i$
and let $p_i$ be its image under $g$.
For every assigned $l$, the set of $n$ satisfying
$n\in A_l\iff B_l\in p_i$ belongs to $q$.
Exhaust the assigned coordinates by increasing finite sets and take
strictly increasing $s_k\in S_i$ satisfying the first $k$ finite
sets of requirements, possible by freeness.

Take $F_i=\{s_{2k}:k\in\mathbb N\}$. Its intersections with
earlier $F_j$ are finite. To check the second pattern condition,
fix a finite list and finitely many old sets $F_j$ to avoid.
A sufficiently late witness outside these sets which lies in $F_i$
can be replaced by the following $s_{2k+1}$. Both integers have
the same pattern on the list, and the replacement misses the
prescribed sets and $F_i$.

*Conclusion.* At limits all the requirements persist because
each uses only finitely many coordinates. Every infinite $S_i$
meets some $F_j$ infinitely. A nonempty basic open has infinite
trace by the second pattern condition. A violation of disjointness
or of a finite cover gives a pattern impossible in $X$, so by
the first condition only finitely many integers can violate the
corresponding trace requirement. $\blacksquare$
