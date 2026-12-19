---
name: Real homomorphisms on a Lindelöf group detect ω-covers
kind: general
concerns:
  properties: [completely-regular, lindelof, omega-lindelof]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.omega_of_lindelof
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md),
and let $G$ be a group equipped with a [Lindelöf](../properties/lindelof.md)
topology. Suppose the image of $\iota\colon X\to G$ generates $G$
algebraically and every continuous $f\colon X\to\mathbb R$ is of the
form $h\circ\iota$ for a continuous homomorphism
$h\colon G\to(\mathbb R,+)$. Then $X$ is
[$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Let $\mathcal U$ be an $\omega$-cover of $X$. For each $V\in\mathcal U$
take all continuous homomorphisms $h\colon G\to\mathbb R$ satisfying
$$
h(\iota(x))\ge0\quad(x\in X),\qquad h(\iota(x))=1\quad(x\notin V).
$$
The open sets $\{g:h(g)<1\}$ indexed by these pairs $(V,h)$ cover $G$.
Indeed, express $g$ as a word in finitely many letters and choose a
member $V$ containing them all. Complete regularity gives a continuous
function to $[0,1]$ vanishing on those letters and equal to one off $V$.
Take the product of one separating function per letter, with empty
product one. A corresponding homomorphism vanishes at $g$.

Choose countably many pairs whose open sets still cover $G$. For a
finite $S\subseteq X$ multiply the $\iota(x)$ for $x\in S$ in any
order, without inverses. Some chosen $h$ takes this product to a number
less than one. That number is the sum of the nonnegative $h(\iota(x))$
for $x\in S$. A single letter outside the corresponding $V$ would
contribute one, so $S\subseteq V$. Thus the chosen members form a
countable $\omega$-subcover. $\blacksquare$
