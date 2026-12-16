---
name: Coherence and sequences in a product with a Hausdorff factor
kind: transfer
operator: product
clauses:
  - [~arg1.t1, ~arg2.t2, ~arg2.has-nontrivial-convergent-sequence, ~result.coherent, arg1.unique-sequential-limits]
  - [~arg1.t2, ~arg1.has-nontrivial-convergent-sequence, ~arg2.t1, ~result.coherent, arg2.unique-sequential-limits]
status: lean
lean: TopologyByExample.EmbeddedArcs.coherent_us
lean_proof: "⟨fun h₁ h₂ h₃ h₄ ↦ @TopologyByExample.EmbeddedArcs.coherent_us X Y _ _ h₁ h₂ h₃ h₄, fun h₁ h₂ h₃ h₄ ↦ @TopologyByExample.EmbeddedArcs.coherent_us_right X Y _ _ h₁ h₂ h₃ h₄⟩"
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md) and $Y$ be
[Hausdorff](../properties/t2.md) with a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
If $X\times Y$ is [coherent](../properties/coherent.md), then $X$ has
[unique sequential limits](../properties/unique-sequential-limits.md).
The same holds with the two factors interchanged.

## Proof

Suppose $u_n\to a$ and $u_n\to b$ in $X$ with $a\ne b$.
In $Y$ take an injective sequence $v_n\to z$, discarding an initial
segment if necessary so that no term equals $z$.

The range of $(u_n,v_n)$ together with either $(a,z)$ or $(b,z)$
is compact and saturated, since the product is $T_1$. The intersection
of these two compact sets is just the range of the sequence. If it
were compact, its projection to $Y$ would be closed. But this
projection omits its limit point $z$. $\blacksquare$
