---
name: 'Collapsing one convergent sequence can change $\alpha_1$ to failure of $\alpha_4$'
kind: general
concerns:
  properties: [alpha-1, alpha-4, compact, t2, frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Psi.sharp_deletion
---
## Statement

There are almost disjoint families $\mathcal B\subseteq\mathcal A$
of infinite subsets of $\mathbb N$, each family of size
[$\mathfrak a$](alpha-4-psi-mad-number.md), with $\mathcal A$
maximal and $\mathcal A\setminus\mathcal B$ countably infinite.
Their compactified
[Ψ-spaces](../families/psi-spaces/index.md) satisfy
$$
 K(\mathcal A)\text{ has }\alpha_1,\qquad
 K(\mathcal B)\text{ fails }\alpha_4.
$$
There is a continuous closed surjection
$q:K(\mathcal A)\to K(\mathcal B)$ with $q(\infty)=\infty$.
The fibre over infinity is a copy of a convergent sequence with its
limit. All other fibres are singletons.

## Proof

Take any infinite maximal almost disjoint family $\mathcal A$
and let $\mathcal B$ be obtained by deleting a countably infinite
subfamily. At infinity in $K(\mathcal A)$ the
[integer test](compact-psi-alpha-correspondence.md) asks for sets
meeting each member of $\mathcal A$ finitely. Maximality leaves no
infinite such set, so all five properties hold.

Write $\mathcal D=\mathcal A\setminus\mathcal B$. If $K(\mathcal B)$
had $\alpha_4$, apply the [extension criterion](alpha-4-psi-extensions.md)
to the extension by $\mathcal D$. It gives an infinite subset of
$\bigcup\mathcal D$ orthogonal to $\mathcal A$, a contradiction.

The smaller Ψ-space embeds as an open subspace by keeping every
natural point and the tips belonging to $\mathcal B$. Extend the
identity on this subspace by sending the remaining tips and the old
infinity to the new infinity. The map is continuous because open
sets off infinity lift to open sets and compact subsets of the
smaller Ψ-space remain closed in the larger compactification. The
map is closed by compactness and Hausdorffness. The deleted tips
are closed discrete in the larger punctured space, so on adjoining
infinity their subspace is a convergent sequence with its limit.

Take $|\mathcal A|=\mathfrak a$. The
[lower bound for failure of $\alpha_4$](alpha-4-psi-mad-number.md)
forces $|\mathcal B|=\mathfrak a$ as well. $\blacksquare$

The proof works for every infinite maximal almost disjoint family
and every countably infinite deletion if the size requirement is
omitted. The domain cannot be Fréchet–Urysohn by the
[deletion test](alpha-4-psi-deletions.md).

Under $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
a [branch example](alpha-branch-tower.md) with strong Fréchet
selection on both sides changes the second gap to the third.
