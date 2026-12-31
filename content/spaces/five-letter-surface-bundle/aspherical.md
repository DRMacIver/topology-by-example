---
value: true
status: lean
lean: TopologyByExample.FiveLetters.aspherical
---
We describe the universal cover and its group of deck
transformations. The [octagon and the surface](../octagon-of-pages/aspherical.md)
are aspherical. Their universal covers therefore have trivial
higher homotopy groups, since covering maps induce isomorphisms
on these groups by lifting spheres and homotopies.

For each triple $A$ let $V_A$ be the universal path cover of
$F_A$ based at $o$, and $N_A$ its group of deck transformations
acting by prepending loops. Put $V=\prod_A V_A$ and $N=\prod_A N_A$.
The relabellings between surface factors take $o$ to $o$. Applying
them to paths lifts the action of $\Gamma$ to $V$. Applying them
to loops gives an action of $\Gamma$ on $N$ by automorphisms.
These actions satisfy $g(nv)=(gn)(gv)$ for $g\in\Gamma$, $n\in N$
and $v\in V$, because mapping a path respects concatenation.

The semidirect product $G=N\rtimes\Gamma$ acts on $U\times V$ by
$$
 (n,g)(u,v)=(gu,n(gv)).
$$
Its orbits are precisely the fibres of the open surjection
$U\times V\to U\times Y\to E$. Indeed, the second projection
identifies pairs differing by some $g\in\Gamma$, and after
applying this $g$ the remaining choices of lifts in $V$ differ
by elements of $N$. Take a product neighbourhood with the first
factor disjoint from its nonidentity $\Gamma$-translates and each
other factor disjoint from its nonidentity $N_A$-translates.
A translate meeting this product must have $g=1$, then $n=1$.
Thus the orbit projection is a covering.

The product $U\times V$ is simply connected and has trivial higher
homotopy groups, as maps and homotopies into a product are given
coordinatewise. Hence $E$ is aspherical, with universal cover
$U\times V$ and fundamental group isomorphic to $G$. Indeed,
lifting loops from one chosen point identifies their classes with
the deck transformations taking that point to the lifted endpoints,
using inversion to pass between opposite multiplication conventions.
$\blacksquare$
