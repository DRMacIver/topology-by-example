---
value: true
status: lean
lean: instance
---
[The T₀ quotient of a regular space is regular](../../theorems/kolmogorov-quotient-regular.md), so we show that $S$ is regular. Let $W\subseteq S$ be open, let $x\in W$ and let $s=s(x)$. There are open sets $O_i\ni x_i$ for $i\ge s$ with $\operatorname{Box}_s(O)\subseteq W$. The space $Z$ [is regular](../seq-compact-tychonoff-corkscrew/regular.md) and T₁, and $x_i\ne b$ for $i>s$. So $x_i$ has a closed neighbourhood $C_i\subseteq O_i$ with $b\notin C_i$ for $i>s$. The set $\operatorname{Box}_s(C)$ [is closed](results/closed-boxes.md). It contains the set $\operatorname{Box}_s(\operatorname{int}C)\ni x$, [which is open](results/open-boxes.md). So it is a closed neighbourhood of $x$, and it is contained in $W$. $\blacksquare$
