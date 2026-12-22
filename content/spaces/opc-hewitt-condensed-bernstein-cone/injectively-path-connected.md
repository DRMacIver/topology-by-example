---
value: true
status: lean
lean: TopologyByExample.OpcHewittCondensedBernsteinCone.injectivelyPathConnectedSpace
---
## Proof

Any two distinct points of $Y$ are joined by an injective path in $Y$ (since $Y$ is regular, T₁, and [path connected](../hewitt-condensed-bernstein-cone/path-connected.md)), which remains an injective path in $X$.

For any $a \in Y$, some corkscrew copy $c_i : T \to Y$ attaches its upper end $a^+$ to $a$. Choosing an open injectively path connected neighbourhood $V \subseteq T$ of $a^+$ on which $c_i$ is injective, taking a level $\chi_M(N) \subseteq V$ and its closed embedded horizontal ray $R = \{\chi_M(r, 1) : r \ge 0\}$, running an injective path in $V$ from $a^+$ to its first intersection $\chi_M(r_0, 1)$ with $R$, and then traversing $R$ out to $\infty$ produces an injective continuous path in $X$ from $a$ to $\infty$ (continuity at $\infty$ follows because the ray is a closed embedding of $[0, \infty)$ into $Y$, so its preimage of any compact closed subset of $Y$ is bounded). Exchanging the roles of $a$ and $\infty$ reverses the path. Hence $X$ is injectively path connected. $\blacksquare$
