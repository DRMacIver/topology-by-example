---
name: A product of two nonempty spaces is semiregular iff both factors are
kind: transfer
operator: product
rule: iff-all
property: semiregular
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
axioms: []
status: lean
lean: TopologyByExample.CoreProductTransfers.semiregularSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [semiregular](../properties/semiregular.md) if and only if $X$ and $Y$ are both semiregular.

## Proof

*If $X$ and $Y$ are semiregular.* A set is *regular open* if it is the interior of its closure. For $A \subseteq X$ and $B \subseteq Y$, the closure of $A \times B$ is $\overline{A} \times \overline{B}$, and its interior is the product of the interiors of $A$ and $B$. So if $U$ is regular open in $X$ and $V$ is regular open in $Y$, then the interior of the closure of $U \times V$ is the product of the interiors of $\overline{U}$ and $\overline{V}$, which is $U \times V$; so $U \times V$ is regular open.

Let $W$ be open in $X \times Y$ and $(x, y) \in W$. Then $W$ contains an open box $A \times B$ with $x \in A$ and $y \in B$. Choose regular open sets $U$ of $X$ and $V$ of $Y$ with $x \in U \subseteq A$ and $y \in V \subseteq B$. Then $U \times V$ is regular open and $(x, y) \in U \times V \subseteq W$. So the regular open sets form a base of $X \times Y$.

*If $X \times Y$ is semiregular.* Since $Y$ is nonempty, choose $y_0 \in Y$. Let $U \subseteq X$ be open and $x \in U$. Then $U \times Y$ is open in $X \times Y$ and contains $(x, y_0)$, so there is a regular open set $W$ of $X \times Y$ with $(x, y_0) \in W \subseteq U \times Y$. Choose open sets $A \subseteq X$ and $B \subseteq Y$ with $(x, y_0) \in A \times B \subseteq W$. Set $V = \operatorname{int}(\overline{A})$ in $X$. Then $V$ is regular open and $x \in A \subseteq V$. Moreover,
$$
V \times \operatorname{int}(\overline{B}) = \operatorname{int}(\overline{A} \times \overline{B}) = \operatorname{int}(\overline{A \times B}) \subseteq \operatorname{int}(\overline{W}) = W \subseteq U \times Y.
$$
Since $y_0 \in B \subseteq \operatorname{int}(\overline{B})$, every $x' \in V$ satisfies $(x', y_0) \in U \times Y$, so $V \subseteq U$. Thus the regular open sets form a base of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty and therefore semiregular, whatever $X$ is.
