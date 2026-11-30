---
name: A closed extension is second countable iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.ClosedExtension.secondCountableTopology_iff
---
## Statement

$X^+$ is [second countable](../properties/second-countable.md) if and only if $X$
is second countable.

## Proof

*If $X$ is second countable.* Let $\mathcal{B}$ be a countable base of $X$. The
family consisting of $\{p\}$ and the sets $B \cup \{p\}$, $B \in \mathcal{B}$, is
countable and consists of open sets of $X^+$. It is a base: let $W$ be open in
$X^+$ and $z \in W$. Then $W = U \cup \{p\}$ with $U$ open in $X$. If $z = p$,
then $z \in \{p\} \subseteq W$. Otherwise $z \in U$, and some $B \in \mathcal{B}$
has $z \in B \subseteq U$, so $z \in B \cup \{p\} \subseteq W$.

*If $X^+$ is second countable.* By the theorem that
[a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md), $X$ is a subspace of $X^+$, and
[subspaces of second countable spaces are second countable](subspace-second-countable.md).
$\blacksquare$
