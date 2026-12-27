---
name: 'One choice per cover on finite powers'
order: 13
status: lean
lean: TopologyByExample.Leptin.strategic
---
## Statement

For finite $J$ the second player has a winning strategy using
one choice per inning in all three games with targets respectively
points, finite sets and compact sets. Each cover must include a
member containing each target. The chosen sets over the course
of play must do the same.

## Proof

Every target is finite by the [P-space property](p-space.md).
For each legal cover $\mathcal U$ and target $T$ fix a member
$V(\mathcal U,T)$ containing $T$. Choose a countable set of columns
$L(\mathcal U,T)$ such that agreement there in every row with any
point of $T$ suffices for membership in $V(\mathcal U,T)$.
Take the union of tests for basic neighbourhoods of points in $T$.
For any other finite $T$ choose an arbitrary cover member and put
$L(\mathcal U,T)=\varnothing$.

Before inning $n$ keep a countable record $A_n$ of columns, starting
empty. After seeing cover $\mathcal U_n$, form $A_{n+1}$ by adding
all $L(\mathcal U_n,T)$ for finite sets $T$ of arrays supported on
$A_n$. There are only countably many such sets since $J$ is finite.

Fix a pairing of natural numbers with $\langle m,l\rangle\ge m$.
Number all the finite sets available over each $A_m$ by natural
numbers, allowing repetitions. At inning $n=\langle m,l\rangle$
respond with $V(\mathcal U_n,T)$ for the $l$-th set over $A_m$.
Only the history through inning $n$ is used.

Given a target $D$, truncate it pointwise to the columns
$A=\bigcup_n A_n$, obtaining a target $T$. This finite set uses
only finitely many columns, so occurs over some $A_m$.
At the inning $n$ answering this request, the test
$L(\mathcal U_n,T)$ lies in $A_{n+1}$. Every point of $D$ agrees
there with its truncation, so the selected member covers $D$. $\blacksquare$
