---
name: Countable metacompactness for attachments with a countably incomplete ultrafilter
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.countablyMetacompact_iff
concerns:
  operators: [ultrafilter-attachment]
  properties: [countably-metacompact]
---
## Statement

Let $\mathcal F$ be an ultrafilter on $A$ and $g\colon A\to\mathbb N$
a function such that $T_n=\{a:g(a)\ge n\}$ belongs to $\mathcal F$ for
every $n$. For every $K\subseteq X$ the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is [countably metacompact](../properties/countably-metacompact.md)
if and only if $X$ is countably metacompact.

## Proof

The forward implication follows because
[$X$ is closed in the attachment](ultrafilter-attachment-closed-base.md)
and [countable metacompactness passes to closed subspaces](closed-subspace-countably-metacompact.md).

Conversely, suppose $X$ is countably metacompact. Let $(C_n)$ be a
decreasing sequence of closed sets in the attachment with empty
intersection. In $X$ choose
[open supersets](countably-metacompact-decreasing-closed-sets.md)
$V_n\supseteq C_n\cap X$ with empty intersection. Put
$$
W_n=V_n\cup(C_n\cap A)\cup T_n.
$$
Then $W_n$ contains $C_n$ and is open since its trace on $X$ is $V_n$
and its trace on $A$ contains $T_n$. No point of $X$ lies in every
$W_n$. Each $a\in A$ eventually leaves $C_n$ and lies outside $T_n$
for $n>g(a)$. Thus the $W_n$ have empty intersection.
The [open superset criterion](countably-metacompact-open-envelopes-converse.md)
gives countable metacompactness. $\blacksquare$
