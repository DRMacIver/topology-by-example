---
value: false
status: lean
lean: TopologyByExample.UltrafilterTopology.not_compactOpenHomeoGroup_hyperfilter
---
## Proof

We show that composition $(f, g) \mapsto g \circ f$ is not continuous at the pair
$(\mathrm{id}, \mathrm{id})$.

Since [every compact subset is finite](anticompact.md), a basic neighbourhood $N$ of the identity
in the compact-open topology is an intersection of finitely many sets $S(K_i, U_i)$ with $K_i$
finite, $U_i$ open, and $K_i \subseteq U_i$. Every neighbourhood of $(\mathrm{id}, \mathrm{id})$ in
$\mathrm{Homeo}(X) \times \mathrm{Homeo}(X)$ contains $N \times N$ for such an $N$: it contains
$N_1 \times N_2$ for basic neighbourhoods $N_1$, $N_2$ of the identity, and $N = N_1 \cap N_2$ is
again basic.

Every transposition $\sigma$ of two points of $\mathbb{N}$ is a homeomorphism. Indeed, $\sigma(S)$
differs from $S$ in at most two points, and a free ultrafilter contains a set exactly when it
contains every set differing from it in finitely many points, since it contains every set with
finite complement and is closed under intersections and supersets. So $\sigma$ maps open sets to
open sets, and $\sigma^{-1} = \sigma$.

Fix distinct points $x, c \in \mathbb{N}$ and the open set $W = \mathbb{N} \setminus \{c\}$, which
contains $x$. Then $S(\{x\}, W)$ is a neighbourhood of $\mathrm{id}$. Let
$N = \bigcap_i S(K_i, U_i)$ be a basic neighbourhood of the identity as above. Each $U_i$ whose
$K_i$ contains $x$ or $c$ is nonempty and open, so it belongs to $F$. So does the set of points
outside $\{x, c\}$ and outside every $K_i$, which has finite complement. Their intersection belongs
to $F$, so it contains a point $y$. Let $g$ be the transposition of $x$ and $y$, and $f$ the
transposition of $y$ and $c$. For each $i$, $g(K_i)$ is $K_i$ if $x \notin K_i$, and is $K_i$ with
$x$ replaced by $y \in U_i$ if $x \in K_i$; so $g(K_i) \subseteq U_i$, and in the same way
$f(K_i) \subseteq U_i$. Thus $f, g \in N$, while $f(g(x)) = f(y) = c \notin W$. So no
neighbourhood $N \times N$ of $(\mathrm{id}, \mathrm{id})$ is mapped by
$(g, f) \mapsto f \circ g$ into $S(\{x\}, W)$, and composition is not continuous. $\blacksquare$
