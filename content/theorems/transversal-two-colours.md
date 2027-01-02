---
name: 'Two colours determine a countably separated Fréchet ideal and its orthogonal'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.single_iff_model
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Question 9.23, p. 21'
    note: 'The criterion sought for countable separation of Fréchet ideals.'
---
## Statement

Let $\mathcal I$ be a [Fréchet ideal](transversal-single-ideal.md)
on a countable set $D$. For a map $p\colon D\to 2^{\mathbb N}$
write $\operatorname{Acc}_p(A)$ for the points of
[Cantor space](../spaces/cantor-set/index.md) each of whose
neighbourhoods has infinitely many preimages in $A$. Use the
[colours](transversal-separated-colours.md)
$$
 C_p(\mathcal H)=\bigcup_{A\in\mathcal H}\operatorname{Acc}_p(A).
$$

The ideal $\mathcal I$ is [countably separated](transversal-single-ideal.md)
if and only if there is a map $p$ with the following properties.

* The colours $C_p(\mathcal I)$ and $C_p(\mathcal I^\perp)$ are
  disjoint and together cover $\operatorname{Acc}_p(D)$.
* For each $\mathcal H\in\{\mathcal I,\mathcal I^\perp\}$ and
  each $A\subseteq D$,
  $$
   A\in\mathcal H
   \quad\Longleftrightarrow\quad
   \operatorname{Acc}_p(A)\subseteq C_p(\mathcal H).
  $$

## Proof

*From separation to the two tests.* The ideal and its orthogonal
are [countably separated as a pair](transversal-single-ideal.md).
Choose $p$ giving them [disjoint colours](transversal-separated-colours.md).

To see that the two colours cover $\operatorname{Acc}_p(D)$, fix a
point $z$ there. Choose distinct $d_n\in D$ so that $p(d_n)$ agrees
with $z$ on the first $n$ coordinates. Infinitely many choices are
available at each step. For $S=\{d_n\mid n\in\mathbb N\}$, every
infinite subset of $S$ accumulates at $z$ under $p$. If $S\in\mathcal I$
then $z\in C_p(\mathcal I)$. Otherwise $\mathcal I=\mathcal I^{\perp\perp}$
gives some $B\in\mathcal I^\perp$ with $S\cap B$ infinite. Hence
$z\in C_p(\mathcal I^\perp)$.

For the membership test, take either family $\mathcal H$ and let
$\mathcal K$ be the other. We have $\mathcal H=\mathcal K^\perp$.
Every member of $\mathcal H$ contributes its accumulation points to
$C_p(\mathcal H)$ by definition. If $A\notin\mathcal H$, then
$A\cap B$ is infinite for some $B\in\mathcal K$. By compactness,
[this intersection has an accumulation point under $p$](transversal-separated-colours.md).
It belongs to $\operatorname{Acc}_p(A)$ and to $C_p(\mathcal K)$,
so it lies outside $C_p(\mathcal H)$.

*From the tests to separation.* Disjointness alone gives
[separation of the pair](transversal-separated-colours.md).
By [the single-ideal criterion](transversal-single-ideal.md)
this gives countable separation of $\mathcal I$. $\blacksquare$
