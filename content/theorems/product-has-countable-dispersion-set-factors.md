---
name: Products of nonempty spaces reflect having a countable dispersion set
kind: transfer
operator: product
clauses:
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg2.has-countable-dispersion-set]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then both $X$ and $Y$ have countable dispersion sets.

## Proof

Let $D \subseteq X \times Y$ be a countable set whose complement is totally disconnected. Since $Y$ is nonempty, choose $y_0 \in Y$ and set $D_X = \{x \in X : (x, y_0) \in D\}$. Because $x \mapsto (x, y_0)$ is injective, $D_X$ is countable. For any connected subset $C \subseteq X \setminus D_X$, the image $C \times \{y_0\}$ is a connected subset of $(X \times Y) \setminus D$, hence has at most one point, and therefore $C$ has at most one point. Thus $D_X$ is a countable dispersion set of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$
