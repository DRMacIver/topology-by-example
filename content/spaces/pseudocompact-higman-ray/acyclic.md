---
value: true
status: lean
lean: TopologyByExample.PseudoRay.acyclic
---
## Proof

Write $X'$ for the finer space obtained by dropping the third condition
in the [definition](index.md). The map $r:X'\to Y$ fixing $Y$ and
sending $D$ to $o$ is a continuous retraction. It is a homotopy inverse
to the inclusion. Indeed, keep each point fixed until time $1$ and
then send it to its image under $r$. This is continuous since any open
set containing $r(x)$ also contains $x$.

Every continuous map $f:S\to X$ from a separable space remains continuous
as a map into $X'$. A countable dense subset of $S$ meets each nonempty
inverse image of a singleton in $D$, so $f(S)$ meets $D$ in a countable
set. For any open set of $X'$, adjoining $D\setminus f(S)$ gives an open
set of $X$ with the same inverse image.

In particular, the identity $X'\to X$ induces an isomorphism of singular
chain complexes since every standard simplex is separable. It also
preserves path connectedness by continuity and surjectivity. The result
follows from the [acyclicity of the ray](../../families/attached-rays/values/acyclic.md).
$\blacksquare$
