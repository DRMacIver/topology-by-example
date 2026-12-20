---
name: In the absence of measurable cardinals every space has cardinality below every measurable cardinal
kind: implication
hypotheses: [~below-measurable]
conclusion: false
axioms: [no-measurable-cardinals]
status: lean
lean: absurd
lean_proof: absurd (a1 X) h1
---
## Statement

If [there are no measurable cardinals](../axioms/no-measurable-cardinals.md),
every space $X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Apply the hypothesis to the underlying set of $X$. Every countably complete
ultrafilter on that set is principal. $\blacksquare$
