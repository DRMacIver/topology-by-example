---
name: An open extension has countable tightness iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.OpenExtension.countablyTightSpace_iff
---
## Statement

$X^{\triangledown}$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

Write $p$ for the added point of $X^{\triangledown}$.

*If $X$ has countable tightness.* Let $A \subseteq X^{\triangledown}$ and $z \in \overline{A}$. If $z = p$, then $A$ is nonempty, so choosing any $a \in A$ gives a countable subset $\{a\} \subseteq A$ with $p \in \overline{\{a\}}$, because every nonempty subset of $X^{\triangledown}$ has $p$ in its closure. If $z \in X$, then since $X$ is open in $X^{\triangledown}$, $z$ lies in the closure of $A \cap X$ in $X$. By countable tightness of $X$, there is a countable subset $C \subseteq A \cap X$ with $z \in \overline{C}$ in $X$, and hence also in $X^{\triangledown}$.

*If $X^{\triangledown}$ has countable tightness.* Let $A \subseteq X$ and $x \in \overline{A}$ in $X$. Then $x \in \overline{A}$ in $X^{\triangledown}$, so there is a countable subset $C \subseteq A$ with $x \in \overline{C}$ in $X^{\triangledown}$. Because $X$ is open in $X^{\triangledown}$, $x \in \overline{C}$ in $X$. $\blacksquare$
