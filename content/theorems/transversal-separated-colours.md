---
name: 'Countable separation of two families by accumulation points in Cantor space'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.separated_iff_colours
---
## Statement

Let $\mathcal I,\mathcal J$ be families of subsets of a set $D$.
For a map $p\colon D\to 2^{\mathbb N}$ into
[Cantor space](../spaces/cantor-set/index.md) and $A\subseteq D$,
write $\operatorname{Acc}_p(A)$ for the set of points $z$ such that
$$
 A\cap p^{-1}[V]\ \text{is infinite for every neighbourhood }V
 \text{ of }z.
$$
This counts distinct points of $A$. For instance, an infinite
fibre over $z$ already puts $z$ in $\operatorname{Acc}_p(D)$.
The *colour* of a family $\mathcal I$ under $p$ is
$$
 C_p(\mathcal I)=\bigcup_{A\in\mathcal I}\operatorname{Acc}_p(A).
$$

The families $\mathcal I,\mathcal J$ are
[countably separated](transversal-separated-pair.md) if and only
if some map $p\colon D\to 2^{\mathbb N}$ gives them disjoint colours.

## Proof

*Separators give disjoint colours.* List the separators as
$W_0,W_1,\ldots$, padding with empty sets if necessary. Put
$p(d)_n=1$ for $d\in W_n$ and $p(d)_n=0$ otherwise.

For $A\in\mathcal I$ and $B\in\mathcal J$, choose $W_n$ with
$A\setminus W_n$ and $B\cap W_n$ finite. Every point of
$\operatorname{Acc}_p(A)$ has $n$th digit $1$, since the open
set where this digit is $0$ has only finitely many preimages in
$A$. Every point of $\operatorname{Acc}_p(B)$ has $n$th digit
$0$ by the corresponding test on $B$. Hence the colours are disjoint.

*Disjoint colours give separators.* Use the countable base of
sets in Cantor space obtained by fixing an initial segment.
For any infinite $S\subseteq D$, the set
$\operatorname{Acc}_p(S)$ is nonempty. Otherwise every point of
Cantor space would have an open neighbourhood with just finitely
many preimages in $S$. By compactness finitely many of these
neighbourhoods cover Cantor space, making $S$ finite.

Fix $A\in\mathcal I$ and $B\in\mathcal J$. For any infinite
$S\subseteq B$ choose $z\in\operatorname{Acc}_p(S)$. Then
$z\in C_p(\mathcal J)$, so $z\notin\operatorname{Acc}_p(A)$.
Some basic neighbourhood of $z$ therefore has inverse image
meeting $A$ finitely and $S$ infinitely.

Among the inverse images of basic open sets, keep those meeting
$A$ finitely. By the [finite union lemma](transversal-infinite-hits.md)
a finite union of them covers all but finitely many points of
$B$. This union still meets $A$ finitely, so its complement
separates $A$ from $B$. The complements of all finite unions of
basic inverse images form a single countable family. $\blacksquare$
