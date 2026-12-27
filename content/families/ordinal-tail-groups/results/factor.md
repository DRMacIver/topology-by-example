---
name: 'Real factorisation'
order: 6
status: lean
lean: TopologyByExample.OrdinalTail.real_profile
---
## Statement

The group $G$ is
[$\mathbb R$-factorizable](../../../theorems/real-factorization-narrow.md)
if and only if $\operatorname{cf} I\ne\aleph_1$. Equivalently,
every locally finite family of nonempty open sets is countable.

## Proof

*From the cofinality condition to factorisation.* Every continuous
$f:G\to\mathbb R$ is locally constant by the
[P-space property](../values/p-space.md). If $G$ is Lindelöf,
a countable cover by basic sets of constancy gives a single
countable test controlling $f$. This applies when
$\operatorname{cf} I\le\aleph_0$ by the [covering criterion](covers.md).

If $\operatorname{cf} I>\aleph_1$, use [clipping](clipping.md)
to get $f=f\circ r_b$. The level $G_b$ is Lindelöf, so one
countable test suffices there. Retain its coordinates below
$b$ and add $\infty$ to control $f$ on $G$.

In either case restriction to the test gives a continuous
homomorphism onto the [countable group of patterns](tests.md)
with the discrete topology. The function factors through this
homomorphism.

*From factorisation to the cofinality condition.* A continuous
homomorphism to a second countable Hausdorff group has open
kernel by the P-space property. Its kernel contains $[0,K]$
for some countable test $K$. Thus any function factoring
through it depends only on $K$.

Suppose $\operatorname{cf} I=\aleph_1$. Choose cofinal sequences
$(a_i)$ and $(b_i)$ such that $a_i<b_i<a_j$ for $i<j<\omega_1$,
by taking pairs successively above earlier terms and above a
prescribed cofinal sequence. Give $x$ value $1$ if $x(\infty)=1$
and there is an $i$ with $x(a_i)=1$ and $x(b_j)=0$ for all $j<i$.
Give all other points value $0$. This function is continuous.
When $x(\infty)=1$ there is a first $i$ with $x(b_i)=1$ and it
suffices to test the endpoint and both sequences through $i$.

The tails $t_{a_i}$ and $t_{b_i}$ have opposite values. For any
countable test, sufficiently late pairs agree on it. This rules
out factorisation. The [locally finite family criterion](extent.md)
now gives the last equivalence. $\blacksquare$
