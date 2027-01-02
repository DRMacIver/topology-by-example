---
value: false
status: lean
lean: TopologyByExample.Alpha.TransversalStars.not_kLindelof
---
Mark the words whose last letter is $0$. For a compact $K$, let $D_K$
consist of the marked words outside $K$ with no shorter marked ancestor
outside $K$. Distinct words of $D_K$ are incomparable, and they have
distinct parents since their last letters agree. Each star or branch
therefore meets $D_K$ at most once, so $U_K=T\setminus D_K$ is open.

*The sets $U_K$ form a [$k$-cover](../../properties/k-lindelof.md).*
For each word $v$ some $vk0$ lies outside $K$. Indeed, as $k$ varies
these words have the same length and different parents. The
[compact set criterion](results/compact-sets.md) shows that $K$
contains only finitely many of them. The shortest marked ancestor
outside $K$ of such a word lies in $D_K$. Thus $U_K$ is proper,
and it contains $K$.

*No countable subfamily is a $k$-cover.* For a nonempty countable
subfamily list its members as $U_{K_n}$, repeating if necessary.
Starting with the root, extend the current word $v$ at step $n$
to a word $vk0$ outside $K_n$. The resulting branch contains a
first marked word outside $K_n$ for every $n$. Thus the branch
meets every $D_{K_n}$. Together with the root it is compact and
lies in none of the chosen open sets. $\blacksquare$

Consequently the space has [no countable $k$-network](../../theorems/countable-k-network-implies-k-lindelof.md).
