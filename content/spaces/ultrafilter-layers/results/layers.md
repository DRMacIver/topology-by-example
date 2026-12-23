---
name: Two disjoint countably compact sets of ultrafilters
status: lean
lean: TopologyByExample.ThreeLayers.exists_sets
order: 1
---
## Statement

There are countably compact sets $T,S\subseteq\beta\mathbb N$ with $|T|\le\mathfrak c$ and $|S|\le\mathfrak c$ such that $D\subseteq T$, $T\cap S=\varnothing$ and $T\cap\overline S\ne\varnothing$.

## Proof

Let $P$ be the set of nonprincipal ultrafilters in [Novák's space](../../novak-space/index.md), and let $f$ be the involution of $\beta\mathbb N$ from its definition. The set $D\cup P$ is Novák's space, which is [countably compact](../../novak-space/countably-compact.md). Its image $D\cup f(P)$ under the homeomorphism $f$ is countably compact, too. By the [construction of $P$](../../novak-space/index.md), the sets $D$, $P$ and $f(P)$ are pairwise disjoint. The set $D$ is open. So $f(P)$ is a closed subset of $D\cup f(P)$, and it is countably compact.

The set $f(P)$ is infinite. Choose a countably infinite set $C\subseteq f(P)$. There is a [countably compact set $S$](../../../theorems/small-countably-compact-sets.md) with $C\subseteq S\subseteq f(P)$ and $|S|\le\mathfrak c$. By the construction of $P$ there is a point $t\in P$ in the closure of $C$. In the same way there is a countably compact set $T$ with $D\cup\{t\}\subseteq T\subseteq D\cup P$ and $|T|\le\mathfrak c$. We have $T\cap S\subseteq(D\cup P)\cap f(P)=\varnothing$ and $t\in T\cap\overline S$. $\blacksquare$
