---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_starLindelof
---
For each $a\in A$ let $w_a$ be the word all of whose letters are $a$,
and put $B_a = \widehat{[w_a]_1}$. Cover $X$ by the sets $B_a$ together
with one enlarged tail of each row $r\in M$, choosing the cutoff so
the tail contains no constant word. This is possible because the label
forces any such word to be $w_{\ell_r}$, and the distinct splitting
letters let it belong to at most one cell.

For any cover member $U$ let $L(U)$ be the set of first letters of
words in $U$. This set is countable, since each tail is a countable
union of cylinders of positive length. Also, if $U$ meets $B_a$ then
$a\in L(U)$, since their intersection is open and hence
[contains a word](results/dense-product.md).

Select countably many members $U$ and take $a$ outside the union of
their sets $L(U)$. The only cover member containing $w_a$ is $B_a$,
which meets none of the selected sets. Thus the star of their union
misses $w_a$. $\blacksquare$

In particular $X$ is
[not weakly Lindelöf](../../theorems/weakly-lindelof-implies-star-lindelof.md).
It also fails countable pracompactness. Together with the
[meta-Lindelöf property](point-countable-base.md), that would imply
[quasi-H-closedness](../../theorems/countably-pracompact-meta-lindelof-imply-quasi-h-closed.md),
then [almost Lindelöfness](../../theorems/quasi-h-closed-implies-almost-lindelof.md)
and [weak Lindelöfness](../../theorems/almost-lindelof-implies-weakly-lindelof.md).
