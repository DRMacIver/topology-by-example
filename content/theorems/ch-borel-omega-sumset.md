---
name: Two subspaces with single Borel ω-selection whose sum is the full group
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.LuzinPair.exists_borel_pair
references:
  - source: just-miller-scheepers-szeptycki-1995
    locator: 'Lemmas 2.5 and 2.6, pp. 11–12'
    note: 'The prescribed sums in the construction of a Luzin set in the group of integer sequences.'
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Give
$G=\mathbb Z^{\mathbb N}$ coordinatewise addition and the product
topology of discrete copies of $\mathbb Z$. There are subspaces
$A,B\subseteq G$ satisfying
[$S_1(\mathcal B_\Omega,\mathcal B_\Omega)$](tail-generic-borel-omega.md)
for countable Borel $\omega$-covers, with
$$
 A+B=\{x+y:x\in A,\ y\in B\}=G.
$$

## Proof

We construct sequences $(x_\alpha)_{\alpha<\omega_1}$ and
$(y_\alpha)_{\alpha<\omega_1}$ whose corresponding sums exhaust $G$.
Each sequence will meet every residual set of each finite power on
all sufficiently late increasing tuples of indices.

The cylinders specifying finitely many coordinates form a countable
base of $G$. The space is [Baire](../properties/baire.md). Indeed,
inside any nonempty cylinder one can successively choose smaller
nonempty cylinders inside the successive members of a given sequence
of dense open sets. Their coordinate prescriptions are compatible,
so some point belongs to all of them.

*Residual sections.* For a residual set $R\subseteq G^{m+1}$, call a
point $u\in G$ *admissible* if the section
$$
 R_u=\{t\in G^m:(u,t)\in R\}
$$
is residual in $G^m$. We show that the admissible points form a
residual set in $G$.

First let $R$ be dense and open. For each nonempty basic open set
$V$ in a countable base of $G^m$, the projection of $R\cap(G\times V)$
onto $G$ is open and dense. It meets every nonempty open set $W$
because $R$ meets $W\times V$. Thus outside a meagre set of $u$ the
open section $R_u$ meets every such $V$, so is dense. In general,
$R$ contains a countable intersection of dense open sets, obtained by
covering its complement by closed nowhere dense sets and taking
complements. Intersecting the corresponding residual sets of first
coordinates proves the assertion.

*Choosing a pair at each stage.* Enumerate $G$ as
$(z_\alpha)_{\alpha<\omega_1}$. For every $m\in\mathbb N$ list all
closed nowhere dense subsets of $G^m$ as
$(F_{m,\alpha})_{\alpha<\omega_1}$, allowing repetitions. These lists
exist under the continuum hypothesis since $G$ has cardinality
$\mathfrak c$ and each [finite power is second countable](product-second-countable.md),
so has at most $\mathfrak c$ closed sets.

At each stage we record countably many residual sets in finite powers
of $G$, keeping track of the power for each set. At stage $\alpha$,
let $D$ consist of the points admissible for every residual set
recorded at an earlier stage in a power $G^m$ with $m>0$. There are
only countably many earlier stages, so $D$ is residual in $G$.
The map $u\mapsto z_\alpha-u$ is a homeomorphism of $G$. Hence
$D\cap(z_\alpha-D)$ is residual and by the Baire property nonempty.
Choose $x_\alpha$ there and put $y_\alpha=z_\alpha-x_\alpha$.
Both points belong to $D$.

For every earlier record $R$ in a positive power, record the two
residual sections $R_{x_\alpha}$ and $R_{y_\alpha}$ at this stage.
Also record $G^m\setminus F_{m,\alpha}$ for every $m$. This adds only
countably many sets and completes the recursion.

*Verifying the two sequences.* Fix either sequence, denoting it by
$(u_\alpha)$. If $R\subseteq G^m$ was recorded at stage $\beta$,
then
$$
 (u_{\alpha_0},\ldots,u_{\alpha_{m-1}})\in R
 \qquad\text{for }\beta<\alpha_0<\cdots<\alpha_{m-1}.
$$
Indeed, at $\alpha_0$ the section $R_{u_{\alpha_0}}$ was recorded.
Continuing through the tuple leaves a residual subset of the one-point
space $G^0$, which must contain the empty tuple. This also gives the
assertion for $m=0$.

Every residual subset of $G^m$ contains a countable intersection of
the recorded complements $G^m\setminus F_{m,\beta}$. The countably
many stages involved have a strict upper bound below $\omega_1$.
Hence every increasing tuple starting at or beyond this bound belongs
to the given residual set. By the
[selection theorem for such sequences](tail-generic-borel-omega.md)
both ranges $A=\{x_\alpha:\alpha<\omega_1\}$ and
$B=\{y_\alpha:\alpha<\omega_1\}$ satisfy the required selection
principle. The identities $x_\alpha+y_\alpha=z_\alpha$ give
$A+B=G$. $\blacksquare$
