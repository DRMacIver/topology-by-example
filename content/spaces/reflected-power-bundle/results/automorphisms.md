---
name: Rigidity of the covering group
order: 7
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.automorphism_inner
---
## Statement

Every automorphism of $T=\Gamma^L\rtimes\Pi$ is inner.

## Proof

**The fibre subgroup.** Write $N=\Gamma^L$ and let $F$ be an
automorphism of $T$. Project $F(N)$ to either triangle group
through the quotient $\Pi$. The images of the individual
$\Gamma$ factors commute pairwise. They are normal in the
image of $N$, which is [perfect](fundamental-group.md). Thus
[at most one is nontrivial](../../../theorems/triangle-group-commuting.md).
The factors are conjugate in $T$ since $\rho$ is onto
$A_{17}$. Hence all project trivially, so $F(N)\subseteq N$.
The inverse automorphism gives equality.

Let $f$ denote the resulting automorphism of $\Pi$. An element
$g$ of $\Pi$ belongs to $\ker\rho$ exactly when it has a lift
to $T$ centralising $N$. If $\rho(g)=1$, take $(1,g)$.
Otherwise every lift carries some factor to a different factor
by conjugation. This characterisation shows that $f$ preserves
$\ker\rho$.

**The two labels.** The two projection kernels in $\Pi$ are
commuting normal subgroups. As in the
[separation of the triangle factors](../../../theorems/triangle-fibre-product-endomorphisms.md),
each component of $f$ factors through one projection. Maps
between the two different triangle groups are trivial by the
coprimality of the two triples. Thus
$$
f(a,b)=(p(a),q(b))
$$
for surjective endomorphisms $p,q$ of $D,D'$.
Considering $(a,1)$ shows that $p$ preserves $\ker\lambda$.
For any $b\in\ker\lambda'$, choose $a$ with
$\lambda(a)=\sigma(b)$. Then $(a,b)\in\ker\rho$, so
$q(b)\in\ker\lambda'$.

The [permutation tests](../../../theorems/triangle-fibre-product-endomorphisms.md)
on the original two labels now give $p,q$ as conjugations
by some $u,v$ respectively. Since $f$ takes values in $\Pi$,
conjugation by $\lambda(u)$ agrees with conjugation by
$\sigma(v)$ throughout $A_{17}$. Its centre is trivial, so
$(u,v)\in\Pi$. Composing $F$ with an inner automorphism, we
may assume $f$ is the identity.

**The fibre coordinates.** In each output coordinate $j$, the
restriction of $F$ to an input factor $i$ is an
[endomorphism of $\Gamma$](../../../theorems/triangle-fibre-product-endomorphisms.md),
hence trivial or inner. Surjectivity requires at least one
nontrivial input for $j$. Two such inputs would give commuting
copies of the whole nonabelian group $\Gamma$. Conjugating
by a lift of $g\in\Pi$ permutes the factors by $\rho(g)$, as
does conjugating by its image under $F$. Thus the unique input
for $j$ is fixed by every even permutation fixing $j$, so it
must be $j$ itself. Another inner change, by an element of
$N$, makes $F$ the identity on $N$.

For each $z\in T$, the element $z^{-1}F(z)$ now belongs to
$N$ and centralises $N$, since $F$ fixes every $zaz^{-1}$
with $a\in N$. The group $\Gamma$ has trivial centre because
it projects onto both perfect triangle groups, each with
[trivial centre](../../../theorems/triangle-group-commuting.md).
Hence $N$ also has trivial centre and $F(z)=z$. $\blacksquare$
