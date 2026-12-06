import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_4

open Set Topology

namespace Engelking

/-- Engelking 2.3.27. If the Cartesian product `∏_{s∈S} f_s` of a family of mappings
`f_s : X_s → Y_s`, with every `X_s` nonempty, is a closed mapping, then each `f_s` is a closed
mapping. -/
theorem isClosedMapping_of_isClosedMapping_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (hX : ∀ s, Nonempty (X s)) {f : ∀ s, X s → Y s}
    (hf : IsClosedMapping (productMap f)) :
    ∀ s, IsClosedMapping (f s) := by
  classical
  intro s0
  unfold IsClosedMapping at hf ⊢
  -- continuity of the factor `f s0`, read off from the continuous product map
  have hcont : Continuous (f s0) := by
    let c : ∀ s, X s := fun s => (hX s).some
    have h1 : Continuous fun x : X s0 => productMap f (Function.update c s0 x) :=
      hf.1.comp (continuous_const.update s0 continuous_id)
    have h2 : (fun x : X s0 => productMap f (Function.update c s0 x) s0) = f s0 :=
      funext fun x => by simp [productMap]
    rw [← h2]
    exact (continuous_apply s0).comp h1
  refine ⟨hcont, fun F hFc => ?_⟩
  by_cases hF : F = ∅
  · subst hF
    simp
  -- the closed box which is `F` in the coordinate `s0` and the whole space elsewhere
  set D : ∀ s, Set (X s) := Function.update (fun s => (univ : Set (X s))) s0 F with hDdef
  have hD0 : D s0 = F := by simp [hDdef]
  have hDne : ∀ s, (D s).Nonempty := by
    intro s
    by_cases h : s = s0
    · rw [h, hD0]
      exact Set.ne_empty_iff_nonempty.1 hF
    · rw [hDdef, Function.update_of_ne h]
      exact ⟨(hX s).some, mem_univ _⟩
  have hDc : ∀ s, IsClosed (D s) := by
    intro s
    by_cases h : s = s0
    · rw [h, hD0]
      exact hFc
    · rw [hDdef, Function.update_of_ne h]
      exact isClosed_univ
  -- the image of the box under the product map is the box of images
  have himg : productMap f '' (univ.pi D) = univ.pi (fun s => f s '' D s) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ s _
      exact ⟨x s, hx s (mem_univ s), rfl⟩
    · intro hy
      choose g hgD hgy using fun s => hy s (mem_univ s)
      exact ⟨g, fun s _ => hgD s, funext fun s => hgy s⟩
  have hclosed : IsClosed (univ.pi (fun s => f s '' D s)) := by
    rw [← himg]
    exact hf.2 _ (isClosed_set_pi fun s _ => hDc s)
  have hA : ∀ s, f s '' D s ≠ ∅ := fun s => ((hDne s).image (f s)).ne_empty
  have key := (isClosed_pi_iff_forall_isClosed _ hA).1 hclosed s0
  rwa [hD0] at key

end Engelking
