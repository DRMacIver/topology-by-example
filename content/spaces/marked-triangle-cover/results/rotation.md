---
name: Detecting a rotation by the degree of a chain map
order: 7
status: lean
lean: TopologyByExample.TriangleGroups.Marked.rotation_congruence
---
## Statement

Let $v$ be vertex $2$ of the identity triangle and let
$Q=\{h\in H:\lambda(h)\in\langle\lambda(c)\rangle\}$.
Write $\theta:Q\to\mathbb Z/55$ for the homomorphism given by
$\lambda(h)=\lambda(c)^{\theta(h)}$. Let $\beta$ be an
automorphism of $Q$ such that $\theta\beta=j\theta$.

On the [integral triangle complex](../../../theorems/triangle-product-homology.md)
of the first plane, let $F$ be a chain map satisfying
$F(hx)=\beta(h)F(x)$ for $h\in Q$. Assume that $F_0$ is induced
by a permutation of vertices fixing $v$. Then $j\equiv\pm1\pmod{55}$.

## Proof

*The degree.* The complex on $Q$-orbits has finitely many
chambers since $Q$ has finite index in $D$. Its top cycles are
exactly the multiples of the signed chamber sum $Z$, with
even chambers positive and odd chambers negative. Indeed
each edge has two incident chambers of opposite parity and
the adjacency graph is connected. Write $F_2 Z=\delta Z$ on
orbit chains.

Extend the inverse vertex permutation to a chain map $T$
twisted by $\beta^{-1}$. Choose one edge per $Q$-orbit and
join the images of its ends by an edge chain. Extend by the
twisted action, then fill the image of each representative
chamber boundary by a two-chain and extend again. Exactness
upstairs and freeness of the edge and chamber actions justify
these choices. Likewise fill $T_1F_1-1$ on each representative
edge, obtaining a $Q$-equivariant map $S$ into two-chains.
Then $T_2F_2-1=S\partial$, since their boundaries agree and the
chamber boundary is injective upstairs. Thus $T_2F_2Z=Z$ on
orbit chains, forcing $\delta=\pm1$.

*The residue.* Let $V$ be the indicator of the orbit $Qv$.
For an edge $e_i(d)$, with $d$ the even incident chamber,
give it weight $b(e_i(d))=0$ if $d\notin Q$. Otherwise assign
the three weights
$$
 b(e_0(d))=\theta(d),\qquad b(e_1(d))=-\theta(d),\qquad b(e_2(d))=0.
$$
The vertex $v_2(d)$ lies in $Qv$ exactly when $d\in Q$, since
its original stabiliser $\langle c\rangle$ lies in $Q$.
Using $\partial e_i=v_{i+2}-v_{i+1}$ gives
$$
 b(he)=b(e)+\theta(h)V(\partial e)\qquad(h\in Q).
$$

The value of $b\partial$ is zero on even chambers. On the
odd chamber $ds_0$ the even neighbours at walls $0,1$ are
$d,dc$, so the value is $-1$ if $d\in Q$ and zero otherwise.
Thus $b\partial$ descends to orbit chains and takes value $1$
on $Z$.

Since $F_0$ permutes the vertices of $Qv$ and their complement,
$VF_0=V$. The transformation law above makes $bF_1-jb$
invariant, so its value on the boundary of a lift of $Z$ is
zero. Hence
$$
 j=j b\partial Z=b\partial F_2Z=\delta
 \quad\text{in }\mathbb Z/55,
$$
as claimed. $\blacksquare$
