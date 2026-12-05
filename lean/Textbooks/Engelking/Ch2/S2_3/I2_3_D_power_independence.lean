import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.D.power-independence. For sets `S` and `T` of the same cardinality, the
Cartesian powers `X^S` and `X^T` of a space `X` are homeomorphic. So the power depends only on
the cardinality of the index set, not on the set itself. -/
theorem homeomorphic_pi_of_mk_eq {X : Type u} [TopologicalSpace X] {S T : Type v}
    (h : Cardinal.mk S = Cardinal.mk T) : Homeomorphic (S → X) (T → X) := by
  -- A bijection between the index sets permutes coordinates, which is a homeomorphism.
  obtain ⟨e⟩ := Cardinal.eq.1 h
  exact homeomorphic_iff_nonempty.2 ⟨Homeomorph.piCongrLeft (Y := fun _ : T => X) e⟩

/-- Engelking 2.3.D.power-independence. For a set `S`, the Cartesian power `X^S` of a space `X`
is homeomorphic to the power `X^m` where `m` is the cardinality of `S`, so `X^S` depends on `S`
only through `m`. -/
theorem homeomorphic_pi_power_mk {X : Type u} [TopologicalSpace X] {S : Type u} :
    Homeomorphic (S → X) (Power X (Cardinal.mk S)) := by
  -- Use the glossary bridge `power_homeomorph`: `Power X (mk S)` is `(mk S).out → X`, and the
  -- index sets `S` and `(mk S).out` have the same cardinality.
  obtain ⟨e⟩ := power_homeomorph (X := X) (S := S) (m := Cardinal.mk S) rfl
  exact homeomorphic_iff_nonempty.2 ⟨e.symm⟩

end Engelking
