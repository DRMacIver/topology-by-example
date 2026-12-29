---
name: Integrating weights on the chamber graph of a triangle group
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Dual.Weight.integrate
---
## Statement

Let $n_0,n_1,n_2\ge 2$ be pairwise coprime integers with
$n_1,n_2\ge 7$. Use indices modulo three. Let
$$
W=\langle s_0,s_1,s_2\mid s_i^2=1,\ (s_{i+1}s_{i+2})^{n_i}=1\rangle.
$$
The chamber graph has vertices $w\in W$ and edges joining $w$ to
$ws_i$. Call $w$ even if its word length is even, a well-defined
condition since all the relators have even length.

Assign weights $U_i(w)$ in an abelian group $A$ to the directed
edges from $w$ to $ws_i$, with $U_i(ws_i)=-U_i(w)$.
Suppose that for each $i$ and each even starting chamber the weights
sum to zero on the closed walk alternating between steps $i+1$
and $i+2$, in that order, for $n_i$ pairs of steps.
Then there is a function $p\colon W\to A$ with $p(1)=0$ and
$$
p(w)-p(ws_i)=U_i(w).
$$

## Proof

On $W\times A$ take the involutions
$T_i(w,a)=(ws_i,a-U_i(w))$. By the sum condition
$(T_{i+2}T_{i+1})^{n_i}$ fixes every pair with even first component.
Conjugation by $T_{i+1}$ takes this permutation to its inverse and
interchanges the parities. Thus it fixes every pair.

By the presentation there is a homomorphism $F$ from $W$ to the
permutation group of $W\times A$ taking $s_i$ to $T_i$.
Induction on a word for $w$ shows that the first component of
$F(w^{-1})(1,0)$ is $w$. Define $p(w)$ to be its second component.
Since $F((ws_i)^{-1})=T_iF(w^{-1})$, this gives the desired
differences. $\blacksquare$
