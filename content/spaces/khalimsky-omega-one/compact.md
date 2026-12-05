---
value: true
status: lean
lean: TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
---
## Proof

Let $Y = \omega_1 + 1$ carry the order topology, that is, the [closed long ordinal space](../omega-one-plus-one/index.md), which is compact. We show that the identity map $\mathrm{id} : Y \to X$ is continuous, so that $X$ is compact as a [continuous image of a compact space](../../theorems/continuous-image-compact.md).

Let $U \subseteq X$ be open in $X$, and let $x \in U$.

- *Case $x = \omega_1$.* By openness of $U$ in $X$, there exists $\beta \in \omega_1$ such that $\{\gamma \in \omega_1 : \beta < \gamma\} \subseteq U$. Thus $\{\gamma \in Y : \beta < \gamma\} \subseteq U$, which is an open neighbourhood of $\omega_1$ in the order topology on $Y$.
- *Case $x = 0$.* The singleton $\{0\} = \{\gamma \in Y : \gamma < 1\}$ is an open neighbourhood of $0$ in the order topology on $Y$ contained in $U$.
- *Case $x = \beta + 1$ for some $\beta \in \omega_1$.* The singleton $\{\beta + 1\} = \{\gamma \in Y : \beta < \gamma < \beta + 2\}$ is an open neighbourhood of $x$ in the order topology on $Y$ contained in $U$.
- *Case $x = \alpha \in \omega_1$ is a nonzero limit ordinal.* Then $\alpha$ is even, so by openness of $U$ in $X$ there exists $\beta < \alpha$ such that $\{\gamma \in \omega_1 : \beta < \gamma < \alpha\} \subseteq U$. Together with $\alpha \in U$, this gives $\{\gamma \in Y : \beta < \gamma < \alpha + 1\} \subseteq U$, which is an open neighbourhood of $\alpha$ in the order topology on $Y$.

Hence $U$ is open in $Y$, so $\mathrm{id} : Y \to X$ is continuous and surjective, and therefore $X$ is compact. $\blacksquare$
