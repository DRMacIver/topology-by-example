---
name: Torsion in groups acting on acyclic covering spaces
kind: general
concerns:
  properties: [acyclic, finite-dimensional]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.no_finite_deck
---
## Statement

Let $p:E\to X$ be a covering obtained as the quotient by a free,
properly discontinuous action of a group $\Gamma$. Suppose $E$ is
[acyclic](../properties/acyclic.md), $X$ is
[finite-dimensional](../properties/finite-dimensional.md) and the image
of every singular simplex in $X$ has compact closure. Then $\Gamma$ is
torsion-free.

## Proof

Suppose $g\in\Gamma$ generates a finite cyclic subgroup $H$ of order
$m>1$. On integral chains and on $\mathbb Z[H]$ write
$$
D_j=\begin{cases}
g-1 & j\text{ even},\\
1+g+\cdots+g^{m-1} & j\text{ odd}.
\end{cases}
$$
Consecutive operators compose to zero. On $\mathbb Z[H]$ the image of
each is the kernel of the next. Indeed, the norm sends a vector to
the constant vector with value its coefficient sum. The difference
operator kills precisely the constant vectors and its image consists
of the vectors of sum zero, since differences of successive basis
vectors generate all differences.

Start with a vertex $z_0$ of $E$. Inductively choose singular chains
with $\partial z_{j+1}=D_j z_j$. For the first step take a path from
the vertex to its translate. In higher degrees $D_j z_j$ is a cycle,
since the action commutes with the boundary, so acyclicity supplies
the next chain.

Let $\dim X\le n$. The closures of the projections of all simplices
in these chains through degree $n+1$ have compact closed union $K$.
Cover $K$ by finitely many covering charts. Add $X\setminus K$, shrink
the cover to multiplicity at most $n+1$, then discard the member
belonging to $X\setminus K$. Pull back the remaining open sets to
$E$, obtaining $H$-invariant sets $U_i$.

Each $U_i$ admits a locally constant $H$-equivariant labelling by
$H$. Indeed, over a chart choose a section and label its translates
by $\Gamma$. Choose a representative $r$ of each orbit of left
multiplication by $H$ on $\Gamma$ and replace the label $hr$ by $h$.

Call a simplex small if its image lies in some $U_i$. Apply the same
number of barycentric subdivisions to all the chains so that through
degree $n+1$ every term is small. This is possible by the Lebesgue
number lemma on each of the finitely many simplex domains. Subdivision
commutes with the action and boundary and fixes the initial vertex.
Continue to write $z_j$ for the subdivided chains.

For a small simplex $s$ let $I(s)$ consist of all indices of sets
containing its image. Take its colour $a(s)$ from the first such set.
The label is constant along $s$ by connectedness. A face can only gain
indices, and if it gains none its colour stays the same.

Define equivariant linear maps $T_j$ from the small chains to $\mathbb Z[H]$,
taking a vertex to the basis vector at its colour. For a small
$(j+1)$-simplex $s$ choose $T_{j+1}(s)$ so that
$$
D_j T_{j+1}(s)=T_j(\partial s).
$$
The right side lies in $\ker D_{j+1}$. For an edge this follows since
the norm kills differences of basis vectors. In higher degrees use
$D_{j+1}=D_{j-1}$, the preceding identity and $\partial^2=0$.
Exactness gives a solution. For even $j$ require its coefficient at
$a(s)$ to be zero, and for odd $j$ require it to be supported at
$a(s)$. In the first case subtract a constant vector, and in the
second put the common coefficient of $T_j(\partial s)$ at $a(s)$
and zero elsewhere. These choices are
unique, so translation preserves the rule.

We claim that $T_j(s)=0$ if $|I(s)|+j>n+1$. This is vacuous for
vertices. Suppose it holds in degree $j$ and take $s$ satisfying the
inequality in degree $j+1$. Every face gaining an index maps to zero
by induction. All other faces have colour $a(s)$, so their images
satisfy the same normalisation at $a(s)$ for the operator $D_{j+1}$.
This holds for vertices too, since they map to single basis vectors.
Consequently $T_j(\partial s)$ is a normalised element of
$\ker D_{j+1}$ and must vanish. The unique normalised lift of zero
is zero, proving the claim.

Now $w_j=T_j(z_j)$ starts at a basis vector and ends at $w_{n+1}=0$.
Equivariance gives $D_j(w_j-w_{j+1})=0$ for $0\le j\le n$. Each
difference is therefore in the image of the difference operator or
the norm. Its coefficient sum is divisible by $m$. Adding these
differences gives $w_0$, whose coefficient sum is one. $\blacksquare$
