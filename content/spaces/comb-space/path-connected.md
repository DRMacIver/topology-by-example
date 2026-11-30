---
value: true
status: lean
lean: TopologyByExample.CombSpace.joined
lean_proof: "⟨TopologyByExample.CombSpace.joined⟩"
---
We show that every point $(x, y) \in C$ is joined to the origin by a path in $C$;
then any two points are joined through the origin. If $y > 0$, then $x \in T$,
and the tooth $\{x\} \times [0, 1]$ is a convex subset of $C$ containing $(x, y)$
and $(x, 0)$. The base is a convex subset of $C$ containing $(x, 0)$ and
$(0, 0)$. By the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md),
there are paths in $C$ from $(x, y)$ to $(x, 0)$ and from $(x, 0)$ to $(0, 0)$;
following the first by the second joins $(x, y)$ to the origin. If $y = 0$, the
second path alone does. $\blacksquare$
