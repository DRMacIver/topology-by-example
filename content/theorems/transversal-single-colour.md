---
name: 'A single colour characterises the countably separated Fréchet ideals'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.bipolar_single_iff_model
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: '§6.2, p. 11, and Question 9.23, p. 21'
    note: 'Definition of countable separation and the question for Fréchet ideals.'
---
## Statement

Let $\mathcal I$ be any family of subsets of a countable set $D$.
Then $\mathcal I$ is a
[countably separated Fréchet ideal](transversal-single-ideal.md)
if and only if there are a map $p\colon D\to 2^{\mathbb N}$ and
a set $C\subseteq 2^{\mathbb N}$ such that, for every $A\subseteq D$,
$$
 A\in\mathcal I
 \quad\Longleftrightarrow\quad
 \operatorname{Acc}_p(A)\subseteq C.
$$
Here $\operatorname{Acc}_p(A)$ consists of the points of
[Cantor space](../spaces/cantor-set/index.md) each of whose
neighbourhoods has infinitely many preimages in $A$. The map $p$
may repeat values and $C$ may be any subset of Cantor space.

## Proof

*From the ideal to a colour.* Use the
[two-colour description](transversal-two-colours.md) and take
$C$ to be the colour of $\mathcal I$.

*From a colour to the ideal.* Suppose the displayed test holds.
We first show that the complement of $C$ tests the orthogonal,
$$
 B\in\mathcal I^\perp
 \quad\Longleftrightarrow\quad
 \operatorname{Acc}_p(B)\subseteq 2^{\mathbb N}\setminus C.
$$
Indeed, if the inclusion holds and $A\in\mathcal I$, an infinite
intersection $A\cap B$ would have
[an accumulation point under $p$](transversal-separated-colours.md)
by compactness. That point would have to lie both in $C$ and
in its complement.

Conversely, suppose $z\in\operatorname{Acc}_p(B)\cap C$.
Choose distinct $b_n\in B$ with $p(b_n)$ agreeing with $z$ on the
first $n$ coordinates. Each choice excludes only finitely many of
the infinitely many possibilities. For $S=\{b_n\mid n\in\mathbb N\}$
we have $\operatorname{Acc}_p(S)=\{z\}$. Every neighbourhood of $z$
contains all but finitely many terms of $(p(b_n))$. At any other
point, fixing a digit on which it differs from $z$ gives a
neighbourhood containing only finitely many terms. Thus $S\in\mathcal I$. Its infinite
intersection with $B$ rules out $B\in\mathcal I^\perp$.

Applying the complementary test again gives
$\mathcal I^{\perp\perp}=\mathcal I$. The
[colours of the two families](transversal-separated-colours.md)
are contained in $C$ and its complement respectively, so they are
disjoint. This gives [separation of the pair](transversal-separated-colours.md)
and hence [countable separation of the Fréchet ideal](transversal-single-ideal.md).
$\blacksquare$

## An example with repeated values

Let $D=\mathbb N^2$ and put $p(i,j)=e_i$, where $e_i$ has a
single $1$ in coordinate $i$. Take $C=\{0\}$, with $0$ the
constant zero sequence.

A point with at least two digits equal to $1$ has a neighbourhood
missing the whole image of $p$, obtained by fixing two such digits.
The point $e_i$ belongs to $\operatorname{Acc}_p(A)$ exactly when
$A$ has infinitely many points in row $\{i\}\times\mathbb N$.
Indeed all these points map to $e_i$, and fixing digit $i$ at $1$
excludes every other row. Thus the single colour $C$ describes the
[direct sum of the finite-set ideals](transversal-generated-separation.md),
the sets finite in every row. $\blacksquare$
