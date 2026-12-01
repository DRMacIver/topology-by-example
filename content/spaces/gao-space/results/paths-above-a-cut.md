---
name: Paths above a fixed length
order: 30
status: lean
lean: TopologyByExample.Gao.label_eq_endpoints
references:
  - {source: gao-2024, locator: 'Lemma 2', note: 'Closed partition argument for paths of bounded-below length.'}
---
## Statement

Fix an integer $k$. Along a path of words of length at least $k$, the
set of occupied indices strictly below $k$ is constant.

## Proof

Let $U_k$ be the words of length at least $k$. For each finite subset
$F$ of the integers below $k$, let $A_F$ be the words in $U_k$ whose
support below $k$ is $F$. Each $A_F$ is finite. Indeed, choose an
integer $a\le k$ at most every member of $F$. Every occupied index of
a word in $A_F$ is at least $a$. If its support is nonempty, its length
is at most the negative of its least occupied index, hence at most
$-a$. A word of empty support has length at most zero. Thus all lengths
lie between $k$ and $\max(0,-a)$, and every support lies in the finite
integer interval $[a,\max(0,-a)]$.

Truncating a word to length at least $k$ preserves its support below $k$.
It follows that $A_F$ is the intersection of $U_k$ with the union
of the [point closures](point-closures.md) of its finitely many members.
In particular $A_F$ is closed in $U_k$. The inverse images of these
pieces under a path form a countable partition of $[0,1]$ into closed
sets, allowing empty pieces. By
[Sierpiński's theorem](../../../theorems/sierpinski-theorem.md), at most
one of these inverse images is nonempty. $\blacksquare$
