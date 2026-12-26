---
name: Replacing a map across a contractible overlap
kind: general
status: lean
lean: TopologyByExample.ContractibleAttachmentPiOne.replaceMap
concerns:
  properties: [contractible, normal]
---
## Statement

Let $A,B$ be open sets covering $Y$ with
[contractible](../properties/contractible.md) intersection.
If $Z$ is [normal](../properties/normal.md), $S\subseteq Z$ is closed
and $f:Z\to Y$ is continuous with $f(S)\subseteq A$, then some continuous
$g:Z\to A$ agrees with $f$ on $S$.

## Proof

The closed set $C=S\cup f^{-1}(Y\setminus B)$ lies in $f^{-1}(A)$.
By normality choose open sets $L,R$ such that
$$
C\subseteq L\subseteq\overline L\subseteq R
  \subseteq\overline R\subseteq f^{-1}(A).
$$
By [Urysohn's lemma](urysohns-lemma.md) choose $u:Z\to[0,1]$ continuous,
zero on $\overline L$ and one outside $R$. Let
$H:[0,1]\times(A\cap B)\to A\cap B$ contract the overlap to $c$,
starting with the identity.

Use $f$ on $L$, the map $z\mapsto H(u(z),f(z))$ on $f^{-1}(A\cap B)$
and the constant $c$ outside $\overline R$. These open sets cover $Z$
because a point of $\overline R$ outside $L$ maps into both $A$ and $B$.
The prescriptions agree on overlaps by the endpoint conditions on $H$.
They define a continuous map into $A$ agreeing with $f$ on $S$.
$\blacksquare$
