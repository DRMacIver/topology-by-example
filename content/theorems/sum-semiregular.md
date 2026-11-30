---
name: A disjoint sum is semiregular iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: semiregular
status: lean
lean: TopologyByExample.semiregularSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [semiregular](../properties/semiregular.md) if and only if $X$ and $Y$ are both semiregular.

## Proof

A set is *regular open* if it is the interior of its closure. Since $X$ is closed in $X \sqcup Y$, the closure in $X \sqcup Y$ of a set $A \subseteq X$ lies in $X$ and equals its closure in $X$. Since $X$ is open, a subset of $X$ has the same interior in $X$ as in $X \sqcup Y$. So a subset of $X$ is regular open in $X$ exactly when it is regular open in $X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are semiregular.* Let $W$ be open in $X \sqcup Y$ and $z \in W$; say $z \in X$, and exchange the roles of $X$ and $Y$ otherwise. The set $W \cap X$ is open in $X$, so there is a regular open set $V$ of $X$ with $z \in V \subseteq W \cap X$. Then $V$ is regular open in $X \sqcup Y$, and $z \in V \subseteq W$. So the regular open sets form a base of $X \sqcup Y$.

*If $X \sqcup Y$ is semiregular.* Let $U$ be open in $X$ and $x \in U$. Then $U$ is open in $X \sqcup Y$, so there is a regular open set $V$ of $X \sqcup Y$ with $x \in V \subseteq U$. As a subset of $X$, the set $V$ is regular open in $X$. So the regular open sets form a base of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
