import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_1
import Engelking.Ch1.S1_3.I1_3_5
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.6. If a set `A` is dense in a space `X`, then for every open set `U` of `X`
the closure of `U` equals the closure of `U ∩ A`. -/
theorem closure_eq_closure_inter_of_dense {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : Dense A) {U : Set X} (hU : IsOpen U) :
    closure U = closure (U ∩ A) := by
  apply Set.Subset.antisymm
  · -- Take `x` in `closure U` and an open `W ∋ x`. Then `W ∩ U` is open and non-empty,
    -- so by 1.3.5 (density) it meets `A`, which gives `W ∩ (U ∩ A) ≠ ∅`.
    intro x hx
    rw [mem_closure_iff]
    intro W hW hxW
    have hopen : IsOpen (W ∩ U) := hW.inter hU
    have hne : (W ∩ U).Nonempty := mem_closure_iff.1 hx W hW hxW
    obtain ⟨z, hzWU, hzA⟩ :=
      (dense_iff_forall_isOpen_nonempty_exists_mem_mem A).1 hA (W ∩ U) hopen hne
    exact ⟨z, hzWU.1, hzWU.2, hzA⟩
  · -- The reverse inclusion is monotonicity of closure, since `U ∩ A ⊆ U`.
    exact closure_mono Set.inter_subset_left

end Engelking
