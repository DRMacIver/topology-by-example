---
name: Every punctured remainder is nonnormal under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.not_normalSpace_puncture_of_ch
references:
  - {source: van-mill-1986-puncture, locator: 'Theorem and proof, pp. 81–83'}
concerns:
  spaces: [stone-cech-remainder, weak-p-point-deletion, deleted-ordinal-square]
  properties: [normal]
---
## Statement

Assume the continuum hypothesis. For every $p\in\mathbb N^*$, the
punctured remainder $\mathbb N^*\setminus\{p\}$ is not normal.

## Proof

We first construct a [P-point](ch-p-point-homogeneity.md) with a nonnormal
puncture. Let
$$K=[0,\omega_1]\times[0,\omega_1],\qquad q=(\omega_1,\omega_1).$$
The space $K$ is compact Hausdorff and zero-dimensional, and its weight
is at most $\mathfrak c$. The point $q$ is a nonisolated P-point:
countably many tail bounds in either coordinate have a common countable
bound. The [deleted ordinal square](../spaces/deleted-ordinal-square/index.md)
$K\setminus\{q\}$ is not normal.

We construct a continuous surjection $f:\mathbb N^*\to K$ whose fibre
over $q$ has empty interior. Under CH, enumerate all clopens of both
spaces in order type $\omega_1$. Recursively match countably many clopen
pairs while preserving exactly which finite Boolean combinations are
nonempty. At each stage include the next clopen of $K$, using the
countable clopen extension argument from the
[Parovičenko characterization](parovicenko-characterization.md).
Also require the next nonempty clopen $B$ of $\mathbb N^*$ to meet a
matched clopen whose partner in $K$ excludes $q$.

To satisfy this extra requirement, choose $y\in B$. Compactness supplies
a point $x\in K$ with the same old membership pattern. We can take
$x\ne q$: if the first choice is $q$, its countable membership fibre
is a neighbourhood of the nonisolated P-point $q$ and contains another
point. Choose a clopen $U$ containing $x$ and excluding $q$.

The old membership fibre of $y$, intersected with $B$, is a nonempty
G-delta in $\mathbb N^*$. Choose $z$ in its interior. An ordinary matching
clopen $V$ for $U$ can be adjusted to contain $z$. If it misses $z$,
choose a small clopen neighbourhood $D$ of $z$ inside that membership
fibre and outside $V$, leaving another point of the fibre outside $D$.
Replace $V$ by $V\cup D$. Every finite pattern meeting $D$ is realized
by $x\in U$, so no forbidden positive pattern is introduced. The retained
point supplies a negative witness whenever one was removed by adding $D$.
Thus the enlarged correspondence still preserves every finite pattern,
and the matched target clopen meets $B$.

At limit stages take unions. Every proper initial segment of $\omega_1$
is countable, so the extension steps remain applicable. The final
correspondence contains every clopen of $K$. Compactness realizes each
complete membership pattern, and clopens distinguish points of $K$;
this defines the continuous surjection $f$. Each nonempty clopen of
$\mathbb N^*$ meets the complement of $f^{-1}\{q\}$, by the extra
requirements.

Put $F=f^{-1}\{q\}$. It is nonempty, closed and nowhere dense.
It is a P-set: the inverse image under the closed continuous map $f$
identifies the neighbourhood filter of $q$ with that of $F$.
By the [P-set collapse theorem](ch-p-set-collapse.md), collapsing $F$
gives a copy $Q$ of $\mathbb N^*$ whose collapsed point is a P-point.
Its puncture is homeomorphic to $\mathbb N^*\setminus F$.

The restriction
$$\mathbb N^*\setminus F\longrightarrow K\setminus\{q\}$$
is a continuous closed surjection with compact fibres. Closedness follows
by restricting the closed map $f$ to the inverse image of the target
subspace; its fibres remain compact. A closed continuous image of a
normal space is normal: separate the inverse images of disjoint closed
sets, then take the target neighbourhoods whose entire fibres lie in the
respective separating open sets. Since the deleted square is not normal,
neither is $\mathbb N^*\setminus F$.

We have therefore obtained a P-point of $\mathbb N^*$ with a nonnormal
puncture. [P-point homogeneity](ch-p-point-homogeneity.md) makes the
puncture at every P-point nonnormal under CH.

Finally take an arbitrary $p\in\mathbb N^*$. The
[closed-copy theorem](ch-closed-p-point-copy.md) gives a closed
$L\subseteq\mathbb N^*$ containing $p$, homeomorphic to $\mathbb N^*$,
such that $p$ is a P-point of $L$. Thus $L\setminus\{p\}$ is nonnormal.
It is closed in $\mathbb N^*\setminus\{p\}$, so the ambient puncture
cannot be normal.
$\blacksquare$
