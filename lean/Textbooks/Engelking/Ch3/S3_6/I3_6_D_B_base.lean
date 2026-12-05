import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.B-base. Under the standing assumption of 3.6.D.D(X) that `X` is a `T₁`-space, the
family `𝓑` of all sets `U*`, with `U` open in `X`, satisfies the base axioms (B1)–(B2) of Section 1.1
(in Lean, `BaseAxioms`), so it is a base for the Wallman topology on `wX`. -/
theorem wallmanBase_satisfies_B1_B2 (X : Type u) [TopologicalSpace X] [T1Space X] :
    BaseAxioms (wallmanBase X) :=
  -- (B1) follows from the intersection identity (U₁ ∩ U₂)* = U₁* ∩ U₂*, and (B2) from univ* = wX.
  wallmanBase_baseAxioms X

end Engelking
