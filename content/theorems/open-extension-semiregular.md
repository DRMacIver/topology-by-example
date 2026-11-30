---
name: The open extension of a regular space that is not hyperconnected is semiregular
kind: transfer
operator: open-extension
clauses:
  - [~arg1.regular, arg1.hyperconnected, result.semiregular]
status: lean
lean: TopologyByExample.OpenExtension.semiregularSpace_of_not_preirreducibleSpace
lean_proof: "fun _ ↦ or_iff_not_imp_left.2 TopologyByExample.OpenExtension.semiregularSpace_of_not_preirreducibleSpace"
---
## Statement

If $X$ is [regular](../properties/regular.md) and not [hyperconnected](../properties/hyperconnected.md), then $X^{\triangledown}$ is [semiregular](../properties/semiregular.md).

## Proof

The only neighbourhood of $p$ is $X^{\triangledown}$, which is regular open. Every open set of $X^{\triangledown}$ containing a point $x \in X$ contains its intersection with $X$, an open set of $X$ containing $x$. So it remains to find, for $x \in X$ and an open set $U \subseteq X$ containing $x$, a regular open set of $X^{\triangledown}$ between them.

First, $x$ has an open neighbourhood $W \ne X$ in $X$. Suppose not. Let $U$ be a nonempty open set of $X$, and $y \in U$. If $x \notin U$, then $U$ misses the closure of $\{x\}$, so $y$ does not lie in that closed set, and by regularity some open set containing the closure of $\{x\}$ misses a neighbourhood of $y$. That open set contains $x$, so it is $X$, which is impossible. So every nonempty open set of $X$ contains $x$, any two of them meet, and $X$ is hyperconnected, contrary to the hypothesis.

By regularity there is an open set $V$ containing $x$ with $\overline{V} \subseteq U \cap W$ (closure in $X$). Let $R = \operatorname{int} \overline{V}$ in $X$; it is regular open in $X$, contains $x$, and $\overline{R} \subseteq \overline{V} \subseteq W \ne X$. So $R$ is not dense in $X$.

Finally $R$ is regular open in $X^{\triangledown}$. Since $R$ is nonempty, its closure in $X^{\triangledown}$ is $\overline{R} \cup \{p\}$. An open set of $X^{\triangledown}$ inside this set that contains $p$ would be $X^{\triangledown}$, which would force $\overline{R} = X$. So the interior of the closure is an open set of $X$ inside $\overline{R}$, hence inside $\operatorname{int} \overline{R} = R$, and it contains $R$. Thus $R$ is the interior of its closure in $X^{\triangledown}$, and $x \in R \subseteq U$. $\blacksquare$
