---
name: 'Making a word vary on the hyperplane'
order: 16
status: lean
lean: TopologyByExample.VerticalBernstein.varies_dense
---
## Statement

Fix an admissible group $G$ and either
[choice of allowed motions](interpolation.md). Take a
[reduced word](words.md) with at least one variable step. In the
restricted case require also that its initial old motion $a$ is not
vertical. In every open restriction on the variable that permits a
given finite table, some allowed motion fitting the table makes the
first coordinate of the word nonconstant on $B$.

## Proof

First force the final coordinate to avoid one specified value $\beta$.
Start at a point of $B$ whose image under $a$ is fresh for the first
variable step and has an [acceptable coordinate](acceptable.md).
The freshness condition excludes only finitely many points. In the
restricted case $z\circ a$ varies on $B$ by admissibility and thus
avoids any countably many forbidden values on a residual set.

At a free step interpolate a nearby output $y$ satisfying the tests
for acceptability. Also avoid the finitely many used vertices and
their preimages under the following old motion $g$. Record the new
pair. For the next step to be free, $g(y)$ must avoid the used
vertices on the appropriate side of the enlarged table. For equal
signs the new forbidden vertex is the previous input, avoided by
excluding its preimage as well. For opposite signs it is $y$ itself,
and $g(y)\ne y$ by reduction and the test for acceptability.

This fixes a whole trajectory with final coordinate different from
$\beta$. Retain its pairs and repeat the argument using that final
coordinate as the new forbidden value. The two trajectories now
witness variation. $\blacksquare$
