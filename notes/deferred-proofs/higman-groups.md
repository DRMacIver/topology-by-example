# One fundamental group calculation for forty contractions

Use the [same orders and quotient maps](higman-fixed.md) as for the
fixed-point theorem. Label every strict comparison x < y by a group
element L(x,y). Require the label one on tree edges, and
L(x,y)L(y,z) = L(x,z) for x < y < z. The edge presentation gives
a universal such labelling. Each labelling in any group induces a
homomorphism out of the fundamental group at the root.

## Effect of a contraction

Project the original tree into the contracted order and give the
new minimum m the first wedge vertex as parent. A decreasing
depth along each parent edge leads to the common root.

The minimum lies below both vertices of one graph circle and
their two common upper edges. The incidences of the wedge vertex
with both edges are tree edges. The label from m to either edge
is therefore one. Factoring through the opposite vertex, first
using its tree incidence, gives the label one on the fourth
incidence too. The same calculation makes any old tree arrows
lost in passing to the projected tree trivial on pullback.

## Reading the four generators

Pull the labelling back to the original first wing. Use the
inverses of the four distinguished incidence labels as generators.
For each other edge the two remaining edges of a triangle give
its label. The edges used in this calculation have smaller rank,
so induction determines every label. The four final triangles
give the equations

$$a^{-1} = aba^{-1}b^{-1}, \qquad bab^{-1} = a^2,$$

where a and b run through cyclically consecutive generators.
The two displayed forms are equivalent. The calculation at m
has made one of the generators trivial. The relations now
make all four trivial. Every comparison of the contracted
wing lifts, so its labels are all one.

The second region contains the other wing, the tori, the attaching
circles and the upper closure of the first attaching loop.
The overlap has trivial labels. Starting with these and the
tree labels, the triangle calculation gives all labels from
four generators in the second wing. The remaining relations
are again precisely Higman's.

## The two maps

In the reverse direction, for any four elements satisfying
Higman's relations the prescribed words fulfil all the triangle
equations in the second region. Extend by one on the modified
wing. Both regions are upper sets covering the order, so every
triangle is accounted for. Reading back the four generators
and recovering every edge prove that the two homomorphisms are
inverse. Change of base point gives the result everywhere.
In particular each of these fundamental groups is infinite,
nonabelian and torsion-free.

The finite checks compare every triangle against the tables of
short words. A rank and a third vertex justify each elimination.
This verifies the group calculation for these forty orders without
a separate Tietze certificate for each. The five unnamed historical
codes are not identified with members of the family.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
