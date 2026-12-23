---
value: true
status: lean
lean: instance
---
*The space $Z$ is regular and T₁.* In $Y$ the points are closed. Each natural number $n$ has the open and closed neighbourhood $\{n\}$. The sets $\{\alpha_F\}\cup(A_F\setminus E)$ with $E$ finite form a neighbourhood base at $\alpha_F$. They are also closed, because $A_F$ has a finite intersection with every other set of the family. The same holds for $\beta_F$. So $Y$ is regular, and [so is its Jones chain $Z$](../../theorems/jones-chain-regular.md). Since $Y$ is T₁, [so is $Z$](../../glossary/jones-chain.md).

*The space $X$ is regular.* We follow [the proof for corkscrew sequences](../corkscrew-sequences/regular.md). Let $x\in W$ with $W$ open, let $s=s(x)$, and let $(O_i)$ be a uniform sequence of open sets with $x_i\in O_i$ for $i\ge s$ such that $W$ contains all $y$ with $y_i\in O_i$ for $i\ge s$. For almost all $i$ we have $x_i=a$, and $O_i$ is a fixed set $U$. Choose closed neighbourhoods $C_i\subseteq O_i$ of $x_i$ with $b\notin C_i$ for $i>s$, and the same set for all $i$ with $x_i=a$, $O_i=U$ and $i>s$. The set of all $y$ with $y_i\in C_i$ for $i\ge s$ is a neighbourhood of $x$ contained in $W$. It is closed: [the proof that boxes with closed sides are closed](../corkscrew-sequences/results/closed-boxes.md) uses only neighbourhoods that restrict a single coordinate, and these are given by uniform sequences. $\blacksquare$
