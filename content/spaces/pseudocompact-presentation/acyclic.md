---
value: true
status: lean
lean: TopologyByExample.PseudoPresentation.acyclic
---
## Proof

Let $X$ be the extension and give the same set the finer topology
$X'$ obtained by dropping condition 3 in the [definition](index.md).
The map $r:X'\to P$ sending $D$ to $o$ and fixing $P$ is a continuous
retraction. To deform $X'$ onto $P$, leave points fixed until time
$1$ and apply $r$ at that time. This is continuous since every open
set containing $r(x)$ contains $x$. Since $P$ is
[acyclic](../five-sheet-presentation/acyclic.md), so is $X'$.

Every continuous map $f:S\to X$ from a separable space remains
continuous into $X'$. Indeed, for each point of $D$ in the image
its open inverse image meets a fixed countable dense subset of $S$.
Thus $D\cap f(S)$ is countable. For each open subset of $X'$,
adjoining $D\setminus f(S)$ gives an open subset of $X$ with the
same inverse image.

The standard simplices are separable, so $X'$ and $X$ have the same
singular chain complex. The continuous surjection $X'\to X$ preserves
path connectedness. $\blacksquare$
