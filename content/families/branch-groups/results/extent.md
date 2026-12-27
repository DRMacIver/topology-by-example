---
name: 'Extent and cellularity'
order: 9
status: lean
lean: TopologyByExample.ThinBranch.degree_profile
---
## Statement

Writing $L$ for the Lindelöf degree of $G$, the extent of $G$ is
$L$ and its cellularity is $\max(\aleph_1,L)$.

## Proof

Extent is bounded by $L$ by covering a closed discrete set one
point at a time and adjoining its complement. For any countable $S$,
partition by agreement on $T_S$. The paths of branches in
$B\cap S^{\mathbb N}$ occupy distinct clopen cells, so form a
closed discrete set. By the [degree formula](degree.md), this
gives the reverse bound and shows that cellularity is at least
$L$. A further cellular family of size $\aleph_1$ is obtained
by fixing $\omega_1$ distinct nodes in order and prescribing the
first occupied node in this order. All these conditions are open
and [singleton supports](supports.md) realise them.

Set $\kappa=\max(\aleph_1,L)$. Inside each member of a cellular
family choose a point $x_j$ and a basic test $K_j$ at that point
refining the member, closing the test under prefixes. Distinct
centres must disagree on the intersection of their tests. Otherwise
one could patch $x_i$ on $K_i$ into $x_j$ by replacing $x_j$ with
$x_j\mathbin\triangle(x_j\cap K_i)\mathbin\triangle(x_i\cap K_i)$.
[Restriction](centres.md) keeps this in $G$, so the two open sets
would meet.

We bound any family of tests and centres with this disagreement
property by $\kappa$, first assuming every centre is a sum of $n$
generators. Induct on $n$, the zero case allowing at most one index.

Build an increasing continuous chain of countable alphabets
$S_\alpha$ for $\alpha<\omega_1$, starting with the empty set.
At stage $\alpha$ choose one representative index for each finite
trace $x_j\cap T_{S_\alpha}$ that occurs. Adjoin to $S_{\alpha+1}$
all letters of the tests of these countably many representatives.
Write $S$ for the union. Any index with finite trace on $T_S$ is
one of the representatives. Indeed, at some stage $T_{S_\alpha}$
already contains $K_j\cap T_S$. Its representative agrees with it
on the intersection of their tests since the representative's test
lies in $T_S$. This forces the same index.

An infinite trace requires a path summand entirely over $S$, since
all other summands have finite trace there. Each such path lies
over some $S_\alpha$, so by the [degree formula](degree.md) there
are at most $\aleph_1\cdot L=\kappa$ choices. Group the remaining
indices by a choice of this summand. Removing the common summand
preserves disagreements and reduces $n$, so induction bounds each
group by $\kappa$. Finally take the union over $n$. $\blacksquare$
