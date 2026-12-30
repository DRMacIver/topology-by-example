---
name: 'A subspace of a cofinite mapping torus with densely many full sections is paracompact exactly when it is a union of sections'
kind: general
concerns:
  properties: [countable-closed-pseudocharacter, countably-paracompact, paracompact, hereditarily-paracompact]
status: lean
lean: TopologyByExample.CofiniteTorus.paracompact_criterion
---
## Statement

In the [cofinite mapping torus](cofinite-mapping-torus.md)
$T(g,C)$ assume $X$ is
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
and has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).
For a subspace $S$ put
$$
A=\{x:L_x\subseteq S\}.
$$
If $A$ is dense in $X$, the following are equivalent.

1. $S$ is [countably paracompact](../properties/countably-paracompact.md).
2. $S$ is [paracompact](../properties/paracompact.md).
3. Every vertical section meeting $S$ is contained in $S$.

## Proof

Suppose 3 holds. Then $q^{-1}S=A\times C$ and $A$ is invariant
under $g$ and $g^{-1}$, since adjacent vertical sections share a
vertex. The restricted quotient is again closed with finite
fibres. Apply the [same three maps](cofinite-mapping-torus.md)
on $A\times C$ to obtain paracompactness. Clearly 2 implies 1.

Suppose 1 holds. For any countable open cover, each point of $S$
has a neighbourhood whose closure is covered by finitely many
members. Indeed, take a locally finite open refinement and choose
a neighbourhood meeting only finitely many members of the
refinement. Any refinement member containing a point in its
closure meets that neighbourhood.

Now suppose $q(x,t)\in S$ but $q(x,s)\notin S$. Choose countably
many open neighbourhoods $U_i$ of $x$ with
$\bigcap_i\overline{U_i}=\{x\}$, including $X$ among them.
The sets
$$
S\setminus q(\overline{U_i}\times\{s\})
$$
form a countable open cover since the slice at $s$ embeds $X$ as a
closed subspace. Take an open neighbourhood $N$ of $q(x,t)$ in $S$
whose relative closure lies in finitely many of these sets.

Write $N=S\cap O$ with $O$ open in the torus. Choose $z\in A$ in
all the finitely many $U_i$ and so close to $x$ that $q(z,t)\in O$.
Then $N$ meets $L_z$, which is contained in $S$. Hyperconnectedness
of $L_z$ puts $q(z,s)$ in the relative closure of $N$, but every
selected cover member misses it. This contradiction proves 3. $\blacksquare$

The implication from 1 to 3 does not require hereditary paracompactness.
