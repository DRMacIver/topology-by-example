---
name: Continuous maps to Sierpiński space are open sets
status: lean
lean: continuous_Prop
order: 1
---
## Statement

Let $Y$ be a topological space and $f : Y \to \{0, 1\}$ a map. Then $f$ is
continuous, as a map to Sierpiński space, if and only if the set
$f^{-1}(1) = \{y : f(y) = 1\}$ is open in $Y$.

## Proof

*If $f$ is continuous.* The set $\{1\}$ is open in Sierpiński space, so its
preimage $f^{-1}(1)$ is open.

*If $f^{-1}(1)$ is open.* The open sets of Sierpiński space are $\emptyset$,
$\{1\}$ and $\{0, 1\}$, and their preimages are $\emptyset$, $f^{-1}(1)$ and $Y$,
which are all open. So $f$ is continuous. $\blacksquare$

Hence the continuous maps from $Y$ to Sierpiński space correspond one to one to
the open subsets of $Y$: the map $f$ corresponds to $f^{-1}(1)$, and an open set
$U$ to the map that is $1$ on $U$ and $0$ elsewhere.
