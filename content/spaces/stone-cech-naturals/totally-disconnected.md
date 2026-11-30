---
value: true
status: lean
lean: instTotallyDisconnectedSpaceUltrafilter
---
We show that every connected subset of $\beta\mathbb{N}$ has at most one point.
Let $C \subseteq \beta\mathbb{N}$ contain two ultrafilters $u \ne v$. Some set
$A \subseteq \mathbb{N}$ lies in one of them but not in the other, say
$A \in u$ and $A \notin v$. The set $\widehat{A}$ is open and closed, and it
contains $u$ but not $v$. If $C$ were connected, then, since it meets
$\widehat{A}$, it would lie in $\widehat{A}$, by the theorem that
[a preconnected set meeting a clopen set lies in it](../../theorems/preconnected-subset-clopen.md);
but $v \in C$. So $C$ is not connected. $\blacksquare$

Being compact and Hausdorff, the space is therefore zero-dimensional, by the theorem
that
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
