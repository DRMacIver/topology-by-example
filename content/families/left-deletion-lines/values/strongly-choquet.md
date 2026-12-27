---
property: strongly-choquet
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.strong
lean_proof: 'TopologyByExample.LeftDeletion.Line.strong I'
---
The coordinate is a continuous injection into the locally compact
Hausdorff ordinary line. A basic neighbourhood $U\setminus F$ of
$x$ has image
$$
\bigl(U\setminus(F\cup\{x\})\bigr)\cup\{x\}.
$$
This is the union of an ordinary open set and a singleton, hence a
$G_\delta$ set in the ordinary line. Apply the
[criterion using $G_\delta$ images](../../../theorems/gdelta-images-strongly-choquet.md). $\blacksquare$
