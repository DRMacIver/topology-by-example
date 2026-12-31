---
name: 'Bisequential labels give a bisequential group'
order: 5
when: [bisequential]
status: lean
lean: TopologyByExample.Alpha.Leading.bisequential
---
## Statement

If $X$ is [bisequential](../../../theorems/bisequential-frechet-urysohn.md)
then so is $G$.

## Proof

Let an ultrafilter $\mathcal U$ on $G$ converge to $a$. Let $f$
read the label of each step above $a$ and give $r$ elsewhere.
For every neighbourhood $U$ of $r$, its inverse image contains
$N(a,U)$. Thus the image ultrafilter converges to $r$.

Choose decreasing sets $B_n$ in the image ultrafilter such that
every neighbourhood of $r$ contains one. Use the same formula for $N(a,B)$
even when $r\notin B$. Each $N(a,B_n)$ contains
$N(a,X)\cap f^{-1}(B_n)$, so belongs to $\mathcal U$. These sets
decrease, and for each neighbourhood $N(a,U)$ some $B_n\subseteq U$
gives $N(a,B_n)\subseteq N(a,U)$. $\blacksquare$
