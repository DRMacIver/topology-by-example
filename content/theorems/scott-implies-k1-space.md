---
name: 'Scott-topologised spaces are $k_1$-spaces'
kind: implication
hypotheses: [scott]
conclusion: k1-space
status: lean
lean: TopologyByExample.SatM.compactlyCoherentSpace_of_scott
---
## Statement

Every space carrying the [Scott topology](../properties/scott.md) of its specialisation preorder is a
[$k_1$-space](../properties/k1-space.md): a set which meets every compact set in a relatively closed set is closed.

## Proof

Write $x \le y$ for $x \in \overline{\{y\}}$; the open sets are up-sets for this preorder, and a set is closed
exactly when it is a down-set closed under suprema of directed subsets. A set with a least element $m$ is compact,
because an open set containing $m$ contains the whole set.

Let $A$ meet every compact set $K$ in a relatively closed set. In particular, if $K$ is compact and
$z \in K$ lies in the closure of $A \cap K$, then $z \in A$.

*$A$ is a down-set.* Let $y \in A$ and $x \le y$. The finite set $K = \{x, y\}$ is compact, and
$x \in \overline{\{y\}}$, so $x$ lies in the closure of $A \cap K$. Hence $x \in A$.

*$A$ is closed under directed suprema.* Let $D \subseteq A$ be a nonempty directed set with supremum $s$, and
fix $d_0 \in D$. The set $D' = \{d \in D : d_0 \le d\}$ is again directed, since an upper bound in $D$ of two
of its members is above $d_0$, and it is nonempty. It has the same supremum $s$: if $u$ bounds $D'$ and
$d \in D$, choose $z \in D$ above $d$ and $d_0$; then $z \in D'$ and $d \le z \le u$, so $u$ bounds $D$. The
set $K = D' \cup \{s\}$ has least element $d_0$ and is therefore compact. Every open set containing $s$ is
Scott open and so meets $D'$. Thus $s$ lies in the closure of $D' \subseteq A \cap K$, and $s \in A$.

Hence $A$ is a down-set closed under directed suprema, that is, closed. $\blacksquare$
