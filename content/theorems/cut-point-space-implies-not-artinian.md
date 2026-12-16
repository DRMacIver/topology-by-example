---
name: 'No cut-point space is Artinian'
kind: implication
hypotheses: [cut-point-space]
conclusion: ~artinian
status: lean
lean: TopologyByExample.CutPointSpace.not_artinian
---
## Statement

No [cut-point space](../properties/cut-point-space.md) is
[Artinian](../properties/artinian.md).

## Proof

Fix $b\in X$. At each $p\in X$, choose a separation $A_p,B_p$ of the
punctured space with $b\notin A_p$. Each side misses the closure of the
other, so $\overline{A_p}\subseteq A_p\cup\{p\}$.

The set $B_p\cup\{p\}$ is connected. Indeed, if it had a separation
$C,D$ with $p\in C$, then $D\subseteq B_p$ would be separated both
from $A_p$ and from $C$. Thus $A_p\cup C,D$ would separate $X$.

For $q\in A_p$, the connected set $B_p\cup\{p\}$ avoids $q$ and
contains $b$. It must lie in $B_q$, so $A_q\cup\{q\}\subseteq A_p$.

Every $A_p$ has nonempty interior. For $q\in A_p$, the open set
$X\setminus\overline{B_q}$ contains $A_q$ and lies in
$A_q\cup\{q\}\subseteq A_p$. Choosing $q$ in the interior of $A_p$
now gives $\operatorname{int}A_q\subsetneq\operatorname{int}A_p$,
since $q\notin A_q$. These interiors form a nonempty family of open
sets without a minimal member. $\blacksquare$
