---
value: true
status: lean
lean: instance
---
We show by induction that each stage $X_n$ is compact and Hausdorff. The initial space $X_0 = I$ is compact and Hausdorff. Given that $X_n$ is compact and Hausdorff, for each $a \in D_n$ the set
$$F_a = \{(x, u) \in X_n \times [-1, 1]^{D_n} : x = a \text{ or } u(a) = \sin(1/d_n(x, a))\}$$
is closed in $X_n \times [-1, 1]^{D_n}$: its complement consists of the pairs $(x, u)$ with $x \ne a$ and $u(a) \ne \sin(1/d_n(x, a))$, which is open because $X_n \setminus \{a\}$ is open in the Hausdorff space $X_n$ and $(x, u) \mapsto u(a) - \sin(1/d_n(x, a))$ is continuous on $(X_n \setminus \{a\}) \times [-1, 1]^{D_n}$. Thus $X_{n+1} = \bigcap_{a \in D_n} F_a$ is a closed subset of the compact Hausdorff product $X_n \times [-1, 1]^{D_n}$, so $X_{n+1}$ is compact and Hausdorff.

Since every stage $X_n$ is compact and Hausdorff, $M$ is compact because the [inverse limit of compact Hausdorff spaces is compact](../../theorems/sequential-inverse-limit-compact.md). $\blacksquare$
