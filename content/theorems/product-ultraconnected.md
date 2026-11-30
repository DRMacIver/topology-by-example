---
name: A product of two nonempty spaces is ultraconnected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: ultraconnected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.ultraconnectedSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [ultraconnected](../properties/ultraconnected.md) if and only if $X$ and $Y$ are both ultraconnected.

## Proof

*If $X$ and $Y$ are ultraconnected.* Let $(x, y)$ and $(x', y')$ be points of $X \times Y$. Choose $z$ in the closures of $\{x\}$ and of $\{x'\}$, and $w$ in the closures of $\{y\}$ and of $\{y'\}$. The closure of $\{(x, y)\}$ is $\overline{\{x\}} \times \overline{\{y\}}$, which contains $(z, w)$, and likewise the closure of $\{(x', y')\}$ contains $(z, w)$.

*If $X \times Y$ is ultraconnected.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. Let $x, x' \in X$. The closures of $\{(x, y_0)\}$ and of $\{(x', y_0)\}$ have a common point $(z, w)$. The projection $\pi : X \times Y \to X$ is continuous, so it maps the closure of $\{(x, y_0)\}$ into the closure of $\{x\}$, and likewise for $x'$. So $z$ lies in the closures of $\{x\}$ and of $\{x'\}$. Exchanging the roles of $X$ and $Y$, with a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so ultraconnected, whatever $X$ is.
