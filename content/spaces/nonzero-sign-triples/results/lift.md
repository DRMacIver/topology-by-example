---
name: Lifting a continuous family of sign triples to the two-sphere
status: lean
lean: TopologyByExample.SignTriples.lift
order: 1
---
## Statement

Let $q$ send a point of the [unit two-sphere](../../sphere/index.md) to
the [triple of signs](../index.md) of its coordinates. Let $A$ be a
metric space and $D$ a nonempty closed subset. Given a continuous
map $u$ from $A$ to the sign triples and a continuous lift of $u|_D$
through $q$, there is a continuous lift of $u$ extending it.

## Proof

The map $q$ is continuous. The inverse image of a principal upper set
is given by strict inequalities on the coordinates where a nonzero sign
is prescribed, and these upper sets form a basis.

For each coordinate construct its positive and negative parts separately.
For the positive part, let $P$ be the open set where $u$ prescribes a
positive sign in that coordinate. On $D$ prescribe the positive part
of the corresponding coordinate of the given lift. Prescribe zero
on $A\setminus P$. These prescriptions agree on the intersection,
so they give a continuous function on the closed set
$K=D\cup(A\setminus P)$. By the Tietze extension theorem, extend it
to a continuous real-valued function $F$ on $A$. Then
$$
a\longmapsto |F(a)|+d(a,K)
$$
agrees with the prescription on $K$ and is strictly positive off $K$.
Thus it is positive precisely on $P$.

Repeat the construction for the negative part, using the magnitude
of the negative coordinate. Subtract the two parts to obtain a
continuous function with the required sign and the prescribed values
on $D$. Doing this for all three coordinates gives a continuous vector
which never vanishes, since a sign triple always has a nonzero entry.
Dividing by its norm gives a lift to the sphere and leaves its values
on $D$ unchanged. $\blacksquare$
