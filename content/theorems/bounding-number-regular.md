---
name: Regularity of the bounding number
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.isRegular_boundingNumber
---
## Statement

The [bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$ is regular: $\operatorname{cf}(\mathfrak b)=\mathfrak b$.

## Proof

Take a [$\mathfrak b$-scale](bounding-scales.md) $(f_\alpha)_{\alpha<\mathfrak b}$ and a cofinal subset $C$ of its index ordinal with $|C|=\operatorname{cf}(\mathfrak b)$.
The functions with indices in $C$ remain unbounded.
Indeed, an eventual bound for them bounds every $f_\alpha$, by choosing $\beta\in C$ with $\alpha\leq\beta$ and using $f_\alpha\leq^*f_\beta$.
The definition of $\mathfrak b$ therefore gives $\mathfrak b\leq|C|$.
Together with $\operatorname{cf}(\mathfrak b)\leq\mathfrak b$ and the uncountability of $\mathfrak b$, this proves regularity. $\blacksquare$
