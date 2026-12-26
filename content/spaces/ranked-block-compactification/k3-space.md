---
value: false
status: lean
lean: TopologyByExample.RelabelledBlocks.not_kThree
lean_proof: "TopologyByExample.RelabelledBlocks.not_kThree TopologyByExample.RankedBlocks.labels"
---
The subspace $X$ is uncountable and [every compact subset of $X$
is countable](strategically-rothberger.md). Thus $X$ is not compact
and cannot be closed in the compactification.

First consider a closed subset $F$ of $X$ in which every point
has a compact neighbourhood. We claim that $F$ is compact. Otherwise
[infinitely many blocks meet $F$ infinitely](countable-tightness.md).
Call them supporting blocks. Their labels form an infinite subset
$L$ of $F$, so some block $A$ meets $L$ infinitely. Hence
$\ell(A)\in F$. Choose a compact neighbourhood $K$ of $\ell(A)$
in $F$. Its relative interior contains all but finitely many points
of $A\cap L$, hence infinitely many supporting labels. For each such
label $\ell(B)$ in that interior, $K$ contains all but finitely many
points of $B\cap F$. Thus infinitely many blocks support $K$,
[contradicting compactness](countable-tightness.md).

Now take a compact Hausdorff subspace $H$ of the compactification.
It is [closed](kc-space.md), so $H\cap X$ is closed in $X$. It is
also open in $H$, hence locally compact. By the claim it is compact
and therefore closed in $H$. This proves that all the compact Hausdorff
tests miss the failure of closedness of $X$. $\blacksquare$
