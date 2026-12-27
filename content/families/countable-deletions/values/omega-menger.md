---
property: omega-menger
value: true
when: [sigma-compact, t1, second-countable]
status: lean
lean: TopologyByExample.CountableDeletion.omegaMenger
---
Write $X$ as an increasing union of compact sets $K_n$. For each $n\ge1$
the $n$th $\omega$-cover gives a cover of $K_n^n$ by sets $U^n$. Choose
a finite subcover and select the corresponding sets $U$. Every nonempty
finite subset of $X$ lies in some $K_n$ with $n$ at least its size. It is
the range of a tuple in $K_n^n$, so one selected set contains it.
The resulting $\omega$-Menger property of $X$ passes to $X'$ by the
[countable-deletion theorem for $\omega$-covers](../../../theorems/countable-deletions-omega-selections.md). $\blacksquare$
