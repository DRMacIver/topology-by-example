---
name: A disjoint sum is functionally Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: functionally-hausdorff
status: lean
lean: TopologyByExample.functionallyHausdorffSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ and $Y$ are both functionally Hausdorff.

## Proof

Since $X$ and $Y$ are open in $X \sqcup Y$, a function on $X \sqcup Y$ is continuous exactly when its restrictions to $X$ and to $Y$ are continuous.

*If $X$ and $Y$ are functionally Hausdorff.* Let $a \ne b$ in $X \sqcup Y$. If both lie in $X$, choose a continuous $f : X \to [0, 1]$ with $f(a) = 0$ and $f(b) = 1$, and extend it by $0$ on $Y$; the extension is continuous and takes the values $0$ at $a$ and $1$ at $b$. The case that both lie in $Y$ is the same. If $a$ and $b$ lie in different summands, the function that is $0$ on the summand of $a$ and $1$ on the other is continuous, with value $0$ at $a$ and $1$ at $b$.

*If $X \sqcup Y$ is functionally Hausdorff.* Let $a \ne b$ in $X$, and let $f : X \sqcup Y \to [0, 1]$ be continuous with $f(a) = 0$ and $f(b) = 1$. Its restriction to $X$ is continuous and takes the same values at $a$ and $b$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
