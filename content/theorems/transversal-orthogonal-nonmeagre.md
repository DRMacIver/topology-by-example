---
name: 'Relative nonmeagreness of a dense parametrised colour disjoint from its opposite'
kind: general
concerns:
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Mixed.not_isMeagre_colour
---
## Statement

Let $a\mapsto A_a$ map
[Baire space](../spaces/baire-space/index.md) $P=\mathbb N^{\mathbb N}$
onto a [Fréchet ideal](transversal-orthogonal-ideal.md) $\mathcal I$
on a set $D$. Assume $\{a\in P:d\in A_a\}$ is closed for each $d\in D$.
Suppose $p\colon D\to 2^{\mathbb N}$ gives $\mathcal I$ and
$\mathcal I^\perp$ disjoint [colours](transversal-separated-colours.md).
Here
$$
 C_p(\mathcal I)=\bigcup_{A\in\mathcal I}\operatorname{Acc}_p(A),
$$
where every neighbourhood of a point of $\operatorname{Acc}_p(A)$
has infinitely many preimages in $A$.

Let $F$ be a nonempty closed subset of
[Cantor space](../spaces/cantor-set/index.md).
If $F\cap C_p(\mathcal I)$ is dense in $F$, then it is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) in $F$.

## Proof

Suppose $F\cap C_p(\mathcal I)$ is meagre in $F$. Choose ambient
open sets $G_n$ with $F\cap G_n$ dense in $F$ and
$$
 \bigcap_n G_n\subseteq F\setminus C_p(\mathcal I).
$$
Indeed, cover the trace of the colour by countably many relatively
closed nowhere dense sets. Their complements in $F$ are traces
of ambient open sets. To keep the intersection inside $F$,
intersect the $n$th open set with the union of all cylinders
of length $n$ meeting $F$. These unions decrease to $F$ by
closedness.

*Keeping a supply of codes.* We shall find a single $A_a$
accumulating at a point of every $G_n$. Keep an open set $V$
meeting $F$, a finite set $L\subseteq D$ and a set of codes
$W\subseteq P$ with the following property.
$$
 B\in\mathcal I,\quad B\subseteq p^{-1}[V]
 \quad\Longrightarrow\quad
 L\cup B\subseteq A_b\text{ for some }b\in W.
$$
Initially use the whole cube, $L=\emptyset$ and $W=P$.

At stage $n$, the nonempty relatively open set $F\cap V$ meets
$G_n$. By density of the colour, choose
$q\in F\cap V\cap G_n\cap C_p(\mathcal I)$.
Some member of $\mathcal I$ accumulates at $q$, so there is
$d_n\in p^{-1}[V]\setminus L$. Take a decreasing base of clopen
neighbourhoods $V_m$ of $q$ all contained in $V\cap G_n$.

*Matching a digit to a neighbourhood.* For some $m$ we can replace
$V,L,W$ respectively by
$$
 V_m,\qquad L\cup\{d_n\},\qquad \{b\in W:b(n)=m\}
$$
and retain the covering property. Otherwise for every $m$ choose
a counterexample $B_m\in\mathcal I$ contained in $p^{-1}[V_m]$.
Since $q$ is outside $C_p(\mathcal I^\perp)$, the
[union over shrinking neighbourhoods](transversal-orthogonal-neighbourhoods.md)
satisfies
$$
 \{d_n\}\cup\bigcup_m B_m\in\mathcal I^{\perp\perp}=\mathcal I.
$$
This set lies in $p^{-1}[V]$, so together with $L$ it is covered
by $A_b$ for some $b\in W$. Taking $m=b(n)$ contradicts the choice
of $B_m$.

*Passing to the limit.* Make this replacement at every stage.
After each step choose a code from the new $W$ covering the new
$L$ by applying the property to the empty set. These codes converge
to a code $a$ because each digit is eventually fixed. Each $d_n$
belongs to the sets coded by all subsequent choices. The membership
tests are closed, so $\{d_n:n\in\mathbb N\}\subseteq A_a$.

The $d_n$ are distinct. Hence their set has an accumulation point
under $p$ by compactness. Otherwise finitely many open sets each
with only finitely many preimages in this set would cover the cube.
Such an accumulation point belongs to $C_p(\mathcal I)$ and lies
in each $G_n$, since the tail after step $n$ maps into a closed
subset of $G_n$. This contradicts the choice of the $G_n$.
$\blacksquare$
