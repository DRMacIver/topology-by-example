---
name: Pointed contractions survive branch attachments
kind: general
concerns: {properties: [pointed-contractions, contractible]}
status: lean
lean: TopologyByExample.Branches.pointed_iff
---
## Statement

Give $E$ the [branch attachment topology](artinian-branches.md) over
$X$, allowing arbitrary spaces $X,T$ and any family of marks.
Then $E$ admits [pointed contractions](../properties/pointed-contractions.md)
at all points if and only if $X$ does.

## Proof

For two continuous maps ordered pointwise by specialisation, a
homotopy from the lower to the upper map uses the lower one until
the last instant and the upper one then. It fixes any point fixed
by both maps.

Collapse all branches first to their joining points and then to their
marks, fixing $X$. The first collapse is pointwise below both the
identity and the second collapse. These maps are continuous by the
description of the open sets. Thus the projection onto $X$ is a
deformation retraction. Contractions in $E$ restrict and project to
contractions in $X$. In the other direction, contractions to points
of $X$ follow by first deforming $E$ onto $X$.

For $z\in T_i\cup\{c_i\}$, leave this branch fixed and collapse
the others as before. Contract $X$ to $a_i$, fixing $a_i$, making
each collapsed branch follow its mark. This homotopy is continuous.
Indeed, as a map to the space of paths it is continuous on each
closed piece, and the path of each joining point is either the
path of its mark or the constant path at $c_i$. These paths lie
below the paths of the corresponding marks and branch points, as
required by the attachment topology.

The remaining image is $\{a_i,c_i\}\cup T_i$, in which $c_i$ is
generic. Send points of $\overline{\{z\}}$ there to $z$ and all
others to $c_i$. This continuous map fixes $z$ and lies below both
the identity and the constant map at $z$, giving the last step.
