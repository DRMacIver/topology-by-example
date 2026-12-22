---
name: Construction of the generators
order: 1
status: lean
lean: TopologyByExample.TraceFan.exists_good
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there is a
family $(A_\alpha)_{\alpha<\omega_1}$ satisfying the four
[requirements in the definition](../index.md).

## Proof

List all pairs $(g_\alpha,E^\alpha)$ of a function
$\mathbb N\to\mathbb N$ and a sequence of subsets of $Y$ in order
type $\omega_1$. This is possible since the set of pairs has cardinality
$\mathfrak c$. Put $B_\alpha=E^\alpha_0$, so every subset of $Y$
also occurs as a $B_\alpha$. Write
$\operatorname{supp}(D)=\{n:D\cap R_n\ne\emptyset\}$.

At stage $\alpha$ we choose an infinite set of row indices $H_\alpha$
and then choose $A_\alpha$ in those rows. We require
$H_\alpha\setminus H_\xi$ to be finite for every $\xi<\alpha$.

*Choosing the rows.* Start with an infinite $H\subseteq\mathbb N$
such that $H\setminus H_\xi$ is finite for each $\xi<\alpha$.
Indeed, exhaust the countable set of earlier indices by increasing
finite sets. At each step take a fresh element of the intersection of
the corresponding $H_\xi$. The empty intersection is $\mathbb N$,
and any nonempty finite intersection contains all but finitely many
elements of the set with largest index.

Suppose $B_\alpha\setminus A(s)$ is infinite for each finite
$s\subseteq\alpha$. Along the same exhaustion choose distinct points
of $B_\alpha$ outside the corresponding finite unions of earlier
generators. Their set $D$ meets each earlier generator finitely.
Keep an infinite subset $D_\alpha$ of $D$ and an infinite subset
$H_\alpha$ of $H$ with $H_\alpha\cap\operatorname{supp}(D_\alpha)$
empty. To do this, split $H$ into two disjoint infinite sets. At
least one half $H_\alpha$ leaves infinitely many points of $D$
outside $H_\alpha\times\mathbb N$, since otherwise $D$ would be
finite. Take those points as $D_\alpha$.
If the supposition fails, take $H_\alpha=H$.

*Choosing the points.* If $H_\alpha\cap\operatorname{supp}(B_\alpha)$
is infinite, take this intersection as $L$. Otherwise put $L=H_\alpha$.
For each $n\in L$ prescribe the point $(n,g_\alpha(n))$ and also
one point of $B_\alpha\cap R_n$ if possible.

Consider all triples $(\xi,s,F)$ with $\xi<\alpha$, $s\subseteq\alpha$
finite and $F\subseteq Y$ finite for which

* $E^\xi$ avoids $A(s)$, and
* $H_\alpha\cap\operatorname{supp}(E^\xi_j)$ is finite for every $j$.

There are at most countably many triples. Select an increasing sequence
of rows from $L$, taking all prescribed points on each selected row.
Process one triple after each row until the list is exhausted, continuing
the sequence even if the list ends. For the current triple choose
$E^\xi_j$ disjoint from $A(s)\cup F$ and all points selected so far.
This is possible by avoidance. Take the next row above all indices in
$H_\alpha\cap\operatorname{supp}(E^\xi_j)$. Thus every later choice
also misses $E^\xi_j$. The selected points form $A_\alpha$.

*Verification.* Every generator meets each row in at most two points
and attains its assigned height on infinitely many rows. If $B_\alpha$
is not small in the final family, $D_\alpha$ was chosen. It meets
each earlier generator finitely and misses $A_\alpha$. For
$\eta>\alpha$, $A_\eta$ can meet $D_\alpha$ only in rows with indices
in the finite set $H_\eta\setminus H_\alpha$. Thus $D_\alpha$ is
orthogonal.

Finally suppose $E^\xi$ consists of orthogonal sets. For each $j$
take $\eta_j$ with $B_{\eta_j}=E^\xi_j$. Then
$H_{\eta_j}\cap\operatorname{supp}(E^\xi_j)$ is finite, since
otherwise the construction would put infinitely many points of
$E^\xi_j$ in $A_{\eta_j}$. Choose a countable ordinal $\beta$
strictly above $\xi$ and all the $\eta_j$. For $\alpha\ge\beta$,
$H_\alpha\cap\operatorname{supp}(E^\xi_j)$ is finite for each $j$.
Thus whenever $s\subseteq\alpha$ is finite and $E^\xi$ avoids $A(s)$,
the triples $(\xi,s,F)$ for all finite $F$ were processed at stage
$\alpha$. This gives avoidance of $A(s)\cup A_\alpha$.
$\blacksquare$
