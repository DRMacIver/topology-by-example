---
name: The space is totally disconnected
status: lean
lean: instTotallyDisconnectedSpaceUltrafilter
order: 2
---
## Statement

Every connected subset of $\beta\mathbb{N}$ has at most one point. (The empty set
counts as connected.)

## Proof

Let $C \subseteq \beta\mathbb{N}$ contain two ultrafilters $u \ne v$. Some set
$A \subseteq \mathbb{N}$ lies in one of them but not in the other, say
$A \in u$ and $A \notin v$. The set $\widehat{A}$ is open and closed, so
$C \cap \widehat{A}$ and $C \setminus \widehat{A}$ are disjoint sets, both open in
$C$, whose union is $C$. The first contains $u$ and the second contains $v$, so
$C$ is not connected. $\blacksquare$
