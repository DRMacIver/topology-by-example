---
name: Homogeneous spaces with countable homeomorphism group and the homeomorphism fixed-point property are connected
kind: implication
hypotheses: [homogeneous, countable-homeomorphism-group, homeomorphism-fixed-point-property]
conclusion: connected
status: lean
lean: TopologyByExample.HomeoGroups.connected_of_countableHomeo_homogeneous_hfpp
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is [connected](../properties/connected.md).

## Proof

First we show that any choice of a clopen neighbourhood $B_x$ at each
point $x$ has a finite subcover. Suppose otherwise. The space is nonempty
and countable, since the orbit of any one point is the whole space.
Enumerate its points as $z_n$ and its homeomorphisms as $g_n$, allowing
repetitions.

Starting from $W_0=\varnothing$, construct an increasing sequence of
finite unions of the chosen neighbourhoods. Take $x$ outside $W_n$ and
$y$ outside $W_n\cup B_x$, and put
$$
W_{n+1}=W_n\cup B_x\cup B_y\cup B_{z_n}.
$$
The clopen difference $U_n=W_{n+1}\setminus W_n$ contains both $x$ and
$y$, separated by $B_x$. Choose a homeomorphism $e$ carrying $x$ to $y$.
For $A=U_n\cap B_x\cap e^{-1}(U_n\setminus B_x)$, the sets $A,e[A]$
are disjoint clopen subsets of $U_n$. Interchanging them by $e$ and its
inverse and fixing all other points gives a homeomorphism moving $x$ to $y$.

Use this swap on $U_n$ if $g_n$ fixes $x$, and the identity otherwise.
These choices fit together to form a homeomorphism. Indeed, the pieces
are disjoint and clopen, they cover the space since $z_n\in W_{n+1}$,
and each chosen map preserves its piece. The resulting homeomorphism
differs from every $g_n$, a contradiction.

Now suppose a nontrivial clopen partition exists. At each $x$ let $V$
be its side of the partition and choose a homeomorphism $g$ taking $x$
to the other side. The clopen neighbourhood $B_x=V\cap g^{-1}(X\setminus V)$
is disjoint from its image. Select finitely many such neighbourhoods
covering $X$.

Starting with the identity $f$, process these neighbourhoods one by one.
For the current $B_x$ put $A=B_x\cap\operatorname{Fix}(f)$. Precompose
$f$ with the swap of $A$ and $g[A]$. Each point of $A$ moves, since
$f$ is injective and fixes that point. Each point of $g[A]$ moves into
$A$, and elsewhere the map is unchanged. Thus the fixed set stays clopen
and loses all its points in $B_x$. After the final step no fixed point
remains, a contradiction. $\blacksquare$
