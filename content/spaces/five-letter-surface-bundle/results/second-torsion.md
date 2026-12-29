---
name: An element of order two in second homology
order: 2
status: lean
lean: TopologyByExample.FiveLetters.second_torsion
---
## Statement

The [integral singular homology](../../../glossary/singular-homology.md)
group $H_2(E;\mathbb Z)$ contains an element of order two.

## Proof

We construct a commuting pair of loops interchanged by conjugation
in the [fundamental group $G=N\rtimes\Gamma$](../aspherical.md).
To detect their alternating cycle we count annular crossings
modulo two.

*The crossing vector.* On $N_A$ take the
[degree-one Hurewicz map](../../../theorems/degree-one-hurewicz.md)
followed by the [Mayer–Vietoris boundary for the surface](../../octagon-of-pages/results/boundary-isomorphism.md).
The result is a vector of three integers, one for each component
of the overlap. Assign its entries to the three letters in $A$,
extend by zero to $L$ and reduce modulo two. Crossing the annulus
labelled $a$ at angle zero and returning by the one labelled $b$
gives the characteristic vector of $\{a,b\}$ for $a\ne b$.

Sum these homomorphisms over the factors to obtain
$w\colon N\to\mathbb F_2^L$. Relabellings take the overlap
components to the components with the corresponding letters.
Thus $w(gn)=\rho(g)w(n)$ for the action of $g\in\Gamma$ on $n\in N$,
by naturality of both maps. Put
$$
 v(n,g)=w(n),\qquad \sigma_{(n,g)}=\rho(g).
$$
The semidirect product law gives
$v(zz')=v(z)+\sigma_z v(z')$.

*The pair.* In the factor $A=\{4,0,2\}$ take the crossing loop for
$4$ and $0$. Let $x$ be this element of $N$ with all other entries
trivial. Choose $t\in\Gamma$ acting by $h=(0\,1)(2\,3)$, using the
[monodromy calculation](monodromy.md), and put $y=txt^{-1}$.
This element is supported on $\{4,1,3\}$, a different factor,
so $x$ and $y$ commute. Conjugation by $t$ takes $y$ back to $x$
since $h^2=1$. The vectors $v(x),v(y)$ are the characteristic
vectors of $\{4,0\}$ and $\{4,1\}$.

*Detection.* Apply the [permutation sign cocycle](../../../theorems/permutation-sign-cocycle.md)
to $\sigma$ and $v$. It vanishes when the second argument is the
identity, since $v(1)=0$. Both $\sigma_x$ and $\sigma_y$ are the
identity, so its two orders on the pair are
$$
 c(x,y)=\sum_{i<j}v(x)_i v(y)_j,\qquad
 c(y,x)=\sum_{i<j}v(y)_i v(x)_j.
$$
Their sum counts pairs of unequal letters in
$\{4,0\}\times\{4,1\}$ modulo two. There are three such pairs,
hence the values differ. Since $E$ is [path connected](../path-connected.md)
and [aspherical](../aspherical.md), the
[swapped pair theorem](../../../theorems/aspherical-swapped-pair-torsion.md)
gives the required class. $\blacksquare$
