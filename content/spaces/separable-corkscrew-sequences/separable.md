---
value: true
status: lean
lean: instance
---
The natural numbers are dense in $Y$, because the sets $A_F$ and $B_F$ are infinite. So $Y$ is separable, and [so is its Jones chain $Z$](../../theorems/jones-chain-separable.md). [The product $Z^{\mathbb N}$ is separable](../../theorems/countable-power-separable.md) too.

For $k\in\mathbb N$ let $T_k$ be the set of all $x\in X$ with $x_i=a$ for all $i\ge k$. The map $Z^{\mathbb N}\to X$ that replaces all coordinates from the index $k$ on by $a$ is continuous. Indeed, let a basic neighbourhood of a point $x$ of $T_k$ be given by open sets $O_i\ni x_i$, $i\ge s(x)$. The image of $v$ equals $a=x_i\in O_i$ at each index $i\ge k$ with $i\ge s(x)$. So it lies in the neighbourhood if $v_i\in O_i$ for the finitely many $i$ with $s(x)\le i<k$. The image of this map is $T_k$. So [$T_k$ is separable](../../theorems/continuous-image-separable.md), and $X=\bigcup_kT_k$ is separable as well. $\blacksquare$
