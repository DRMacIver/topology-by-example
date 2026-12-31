---
name: 'Uncountably many sites in a bounded interval from a Luzin set'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [second-countable]
  spaces: [baire-space, real-line]
status: lean
lean: TopologyByExample.LuzinResolution.thin_uncountable
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
There is an uncountable $E\subseteq[-1,1]$ such that

$$
S\setminus\operatorname{int}_{\mathbb R}\overline S
\text{ is countable for every }S\subseteq E.
$$

Equivalently, $E$ meets each nowhere dense subset of $\mathbb R$ in
a countable set. Call this the **Luzin condition** on the sites.

## Proof

Take a Luzin set $L$ in [Baire space](../spaces/baire-space/index.md).
Identify Baire space with the irrationals by a homeomorphism and
let $i$ be the resulting embedding in the line. Let $j$ be a
homeomorphism of the line onto $(-1,1)$, considered as a map to
$\mathbb R$. Put $E=(j\circ i)[L]$.

If $F$ is closed and nowhere dense then $j^{-1}(F)$ is closed and
nowhere dense, since $j$ is open. Its inverse image under $i$ also
has empty interior. Indeed, if $i^{-1}(U)$ were a nonempty open
set in that inverse image, with $U$ open in $\mathbb R$, then
$U\cap i[\mathbb N^{\mathbb N}]$ would lie in $j^{-1}(F)$.
Density and closedness would put all of $U$ there.

Thus $E\cap F$ is countable by the choice of $L$. Taking closures
handles arbitrary nowhere dense sets. For each $S\subseteq E$,
the boundary of $\overline S$ is closed and nowhere dense and
contains $S\setminus\operatorname{int}\overline S$. Conversely,
apply the displayed condition to the intersection of $E$ with a
nowhere dense set. $\blacksquare$
