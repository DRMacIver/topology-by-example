import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_6

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.7. Regrouping the coordinates of a Cartesian product along a partition of the
index set gives a homeomorphic space: the product over `S` is homeomorphic to the product over the
blocks `t ∈ T` of the products over each block. In other words, the Cartesian product is
associative. -/
theorem nonempty_homeomorph_pi_pi_of_partition {S T : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (St : T → Set S)
    (hdisj : ∀ t t' : T, t ≠ t' → St t ∩ St t' = ∅)
    (hcover : ⋃ t : T, St t = univ) :
    Nonempty ((∀ s, X s) ≃ₜ (∀ t : T, ∀ s : ↥(St t), X s)) := by
  -- every coordinate `s` lies in exactly one block; `τ s` names that block
  have hmem : ∀ s, ∃ t, s ∈ St t := fun s => by
    have hs : s ∈ ⋃ t : T, St t := by rw [hcover]; trivial
    exact Set.mem_iUnion.mp hs
  choose τ hτ using hmem
  have huniq : ∀ s t, s ∈ St t → τ s = t := by
    intro s t h
    by_contra hne
    have hinter : s ∈ St t ∩ St (τ s) := ⟨h, hτ s⟩
    rw [hdisj t (τ s) (fun h' => hne h'.symm)] at hinter
    exact hinter
  let e : (∀ s, X s) ≃ (∀ t : T, ∀ s : ↥(St t), X s) :=
    { toFun := fun x t s => x s.1
      invFun := fun y s => y (τ s) ⟨s, hτ s⟩
      left_inv := fun x => by
        funext s
        rfl
      right_inv := fun y => by
        funext t s
        obtain ⟨s, hs⟩ := s
        have hτt : τ s = t := huniq s t hs
        subst hτt
        rfl }
  refine ⟨{ toEquiv := e
            continuous_toFun := ?_
            continuous_invFun := ?_ }⟩
  · exact continuous_pi fun t => continuous_pi fun s => continuous_apply s.1
  · exact continuous_pi fun s =>
      (continuous_apply (⟨s, hτ s⟩ : ↥(St (τ s)))).comp (continuous_apply (τ s))

end Engelking
