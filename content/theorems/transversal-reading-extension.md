---
name: 'Domination, localisation, readings and a small splitting family in one random extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.extensions_read
---
## Statement

There exist countable transitive models $M\subseteq N$ of ZFC
with the following properties. Compute cardinalities in $N$.

* Every function $\mathbb N\to\mathbb N$ in $N$ is eventually
  dominated by one in $M$.
* For each family in $N$ of at most $\aleph_1$ such functions
  from $M$ there is a [slalom](transversal-directed-localisation.md)
  in $M$ of width at most $n+1$ at position $n$ eventually
  capturing every member of the family.
* The [continuum](../axioms/continuum-aleph-two.md),
  [bounding and splitting numbers](bounding-dominating-splitting-numbers.md)
  and [uniformity number of the null ideal](transversal-directed-ideals.md)
  satisfy
  $$
   \mathfrak c=\aleph_2,\qquad \aleph_1<\mathfrak b,\qquad
   \operatorname{non}(\mathcal N)=\mathfrak s=\aleph_1.
  $$
* $\mathcal P(\omega)^M$ [reads](transversal-reading-codes.md)
  $\mathcal P(\omega)^N$.

## Proof

Use the ground model $M$ prepared in the
[construction adding $\aleph_1$ random reals](transversal-directed-random.md).
There $\mathfrak c=\aleph_2$ and
[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
holds for posets of size at most $\aleph_1$. In $M$ fix a
bijection between $\omega_1$ and $\omega_1\times\omega$ to
arrange the random bits in rows.

Take $N=M[G]$ using the
[generic filter giving readings](transversal-reading-generic.md).
The arguments in the construction for domination, localisation,
the continuum, the bounding number and the uniformity number apply
to every generic filter for this random forcing, hence to this
one. In particular the binary expansions along the rows give
$\aleph_1$ distinct reals meeting each null set in only countably
many points.

It remains to compute $\mathfrak s$ in $N$. For each row take
the set of positions of its ones. Fix an infinite
$A\subseteq\mathbb N$. A row fails to split $A$ exactly when
its digits on $A$ are eventually constant. The real numbers
with such an expansion form a null set. Indeed, fix a constant
digit and a starting position. Requiring this digit at the
next $k$ positions of $A$ covers the possible reals by binary
intervals of total length $2^{-k}$, for every $k$. Take the
countable union over starting positions and digits.

Thus at most countably many rows fail to split $A$. The family
of row sets is a splitting family of size at most $\aleph_1$.
The [lower bound for the splitting number](bounding-dominating-splitting-numbers.md)
gives equality. $\blacksquare$
