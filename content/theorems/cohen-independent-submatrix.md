---
name: Independent rows in a Cohen extension
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenSymmetry.independent_submatrix
---
## Statement

Let $M$ be a countable transitive model of ZFC satisfying the continuum
hypothesis. Put $\kappa=\omega_2^M$ and let $C\in M$ be countable in $M$.
Let $G$ be generic over $M$ for the forcing adding $\kappa$ Cohen reals.

Let $X\in M[G]$ be a matrix $(X_{ic})_{i<\kappa,c\in C}$ of subsets of
$\omega$. Suppose $\mathcal L$ is a nonempty family of sets meeting
$\omega$, directed downwards under inclusion. Assume that for every
$E\subseteq\omega$ in $M[G]$,
$$
\bigl(\forall\gamma<\kappa\;\exists i\in\kappa\setminus(\gamma+1)\;\exists c\in C\;
X_{ic}\subseteq E\bigr)\quad\Longrightarrow\quad E\in\mathcal L.
$$
There is a set $J\subseteq\kappa$ in $M$ of cardinality $\aleph_2$ in
$M$ such that for any finite $F\subseteq J$ and any $f:F\to C$ some
integer belongs to every $X_{i,f(i)}$ for $i\in F$.

## Proof

Choose a nice name for the matrix. Work first in $M$. Each row has
[countable support](cohen-countable-support.md), since it codes a subset
of $C\times\omega$. Thin the supports to a
[$\Delta$-system](countable-delta-system-ch.md) of size $\aleph_2$ with
root $R$. In each row number the support coordinates and the conditions
of the nice name by integers, using separate injections. Record the
numbers used, the number of each root coordinate, the finite assignments
of each numbered condition in numbered coordinates and the pairs
$(c,n)$ to which it belongs as a witness. The record is coded by a
subset of a fixed countable set. By the continuum hypothesis and the
regularity of $\omega_2$ there is a set $J$ of size $\aleph_2$ with
identical records. Equal numbers now identify the supports and the
witnesses of any two of these rows, fixing the root pointwise.

For $i\in J$, $c\in C$ and $p\in G$ let $E(i,c,p)$ consist of the
integers having a witness in row $i$, column $c$ compatible with $p$
and agreeing with the generic bits on the root. This set is in $M[G]$.
For any cutoff $\gamma$, it is dense below $p$ to copy the part of $p$
on the support of $i$ to the corresponding coordinates of some
$j\in J$ above $\gamma$. Indeed, any extension of $p$ uses only finitely
many coordinates, so choose $j$ whose support outside $R$ avoids them.
The root assignments are already in place. For such a copy in the
generic bits, every witness in $G$ for $X_{jc}$ transports back to one
compatible with $p$ and correct on $R$. Thus $X_{jc}\subseteq E(i,c,p)$
for cofinally many $j$, proving $E(i,c,p)\in\mathcal L$.

Fix $F$ and $f$ as in the statement. Both belong to $M$ by finiteness.
For every $p\in G$ some integer lies in all the $E(i,f(i),p)$, by
directedness and the assumption that every member meets $\omega$.
Choose witnesses for this integer. They agree on every overlap, which
lies in $R$, and are compatible with $p$. Their union with $p$ is a
condition extending a witness for each of the required entries.

The set of conditions extending witnesses for a common integer belongs
to $M$. It meets the cone below every $p\in G$, so it meets $G$ itself.
Indeed, adjoining all conditions with no extension in this set gives a
dense set in $M$, and $G$ avoids the added conditions. $\blacksquare$
