import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_4.I4_4_15
import Engelking.Ch4.S4_4.I4_4_16
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.17. Hanai-Morita-Stone theorem. For a closed mapping `f` of a metrizable
space `X` onto a space `Y`, the following are equivalent: `Y` is metrizable; `Y` is first
countable; for every `y ∈ Y` the frontier of the fibre `f⁻¹ {y}` is compact. The statement is
recorded as a list of three propositions that are pairwise equivalent (`List.TFAE`). -/
theorem tfae_metrizable_firstCountable_compact_frontier_fiber
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f) :
    List.TFAE
      [IsMetrizable Y,
       FirstCountable Y,
       ∀ y : Y, IsCompact (frontier (f ⁻¹' {y}))] := by
  classical
  have hXm : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hcont : Continuous f := hf.1
  have hclos : ∀ S : Set X, IsClosed S → IsClosed (f '' S) := hf.2
  -- Points of `Y` are closed, since each is the image of a closed point of `X`.
  have hyc : ∀ y : Y, IsClosed ({y} : Set Y) := by
    intro y
    obtain ⟨x0, hx0⟩ := hsurj y
    have h := hclos {x0} isClosed_singleton
    rwa [Set.image_singleton, hx0] at h
  have hS : ∀ y : Y, IsClosed (f ⁻¹' {y}) := fun y => (hyc y).preimage hcont
  have hfrsub : ∀ y : Y, frontier (f ⁻¹' {y}) ⊆ f ⁻¹' {y} := by
    intro y x hx
    have h := frontier_subset_closure hx
    rwa [(hS y).closure_eq] at h
  tfae_have 1 → 2 := by
    intro hY
    have hYm : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
    exact firstCountable_iff.2 inferInstance
  tfae_have 2 → 3 := by
    intro hfc y
    have hfc' : character Y ≤ Cardinal.aleph0 := hfc
    exact isCompact_frontier_preimage_singleton_of_charAt_le_aleph0 hX hf hsurj y
      ((charAt_le_character y).trans hfc')
  tfae_have 3 → 1 := by
    intro hcomp
    -- A choice of a preimage point over each `y`.
    set g : Y → X := Function.surjInv hsurj with hgdef
    have hfg : ∀ y, f (g y) = y := fun y => Function.surjInv_eq hsurj y
    -- The set `A`: the frontier of each fibre, together with one chosen point of each fibre.
    set A : Set X := {x | x ∈ frontier (f ⁻¹' {f x}) ∨ x = g (f x)} with hAdef
    have hmemA : ∀ x, x ∈ A ↔ (x ∈ frontier (f ⁻¹' {f x}) ∨ x = g (f x)) := fun x => Iff.rfl
    -- `A` is closed: its complement is open, since near a point outside `A` it is the
    -- interior of the fibre with at most one point removed.
    have hAc : IsClosed A := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      have hxA : x ∉ A := hx
      rw [hmemA, not_or] at hxA
      obtain ⟨hxF, hxg⟩ := hxA
      have hxint : x ∈ interior (f ⁻¹' {f x}) := by
        by_contra hc
        exact hxF ⟨subset_closure (show x ∈ f ⁻¹' {f x} from rfl), hc⟩
      refine ⟨interior (f ⁻¹' {f x}) \ {g (f x)}, ?_, ?_, ⟨hxint, hxg⟩⟩
      · rintro z ⟨hzint, hzg⟩ hzA
        have hfz : f z = f x := interior_subset hzint
        rw [hmemA] at hzA
        rcases hzA with h | h
        · rw [hfz] at h
          exact h.2 hzint
        · rw [hfz] at h
          exact hzg h
      · exact isOpen_interior.sdiff isClosed_singleton
    -- The fibres of `f ∘ val : A → Y` are the preimages of `Fr f⁻¹(y) ∪ {g y}`.
    have hfib : ∀ y : Y, ((f ∘ Subtype.val : A → Y) ⁻¹' {y}) =
        Subtype.val ⁻¹' (frontier (f ⁻¹' {y}) ∪ {g y}) := by
      intro y
      ext a
      have ha : (a : X) ∈ A := a.2
      rw [hmemA] at ha
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Function.comp_apply, Set.mem_union]
      constructor
      · intro h
        rcases ha with h1 | h1
        · exact Or.inl (by rw [h] at h1; exact h1)
        · exact Or.inr (h1.trans (congrArg g h))
      · intro h
        rcases h with h1 | h1
        · exact hfrsub y h1
        · rw [h1]
          exact hfg y
    have hcptfib : ∀ y : Y, IsCompact ((f ∘ Subtype.val : A → Y) ⁻¹' {y}) := by
      intro y
      rw [hfib y]
      exact hAc.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage
        ((hcomp y).union isCompact_singleton)
    have hAm : IsMetrizable A := isMetrizable_iff_metrizableSpace.2 inferInstance
    have hpm : IsPerfectMapping (f ∘ Subtype.val : A → Y) := by
      refine ⟨inferInstance, ⟨hcont.comp continuous_subtype_val, fun C hC => ?_⟩, hcptfib⟩
      rw [Set.image_comp]
      exact hclos _ (hAc.isClosedEmbedding_subtypeVal.isClosedMap C hC)
    have hsurjA : Function.Surjective (f ∘ Subtype.val : A → Y) := by
      intro y
      exact ⟨⟨g y, (hmemA _).2 (Or.inr (by rw [hfg y]))⟩, hfg y⟩
    exact isMetrizable_of_isPerfectMapping _ hpm hsurjA hAm
  tfae_finish

end Engelking
