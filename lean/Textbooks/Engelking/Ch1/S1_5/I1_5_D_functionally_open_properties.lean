import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_D_functionally_closed_union_intersection
import Engelking.Ch1.S1_5.I1_5_D_functionally_closed_countable_intersection
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-open-properties. A functionally open set is open. -/
theorem isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsFunctionallyOpen A) :
    IsOpen A := by
  -- The complement of `A` is the zero set of some `f`, hence closed, so `A` is open.
  obtain ⟨f, hf, hA⟩ : IsFunctionallyClosed Aᶜ := h
  have hAeq : A = (f ⁻¹' {0})ᶜ := by rw [← hA, compl_compl]
  rw [hAeq]
  exact (isClosed_singleton.preimage hf).isOpen_compl

/-- Engelking 1.5.D.functionally-open-properties. A countable union of functionally open sets
is functionally open. -/
theorem isFunctionallyOpen_iUnion {X : Type u} [TopologicalSpace X] {ι : Type*} [Countable ι]
    (A : ι → Set X) (h : ∀ i, IsFunctionallyOpen (A i)) :
    IsFunctionallyOpen (⋃ i, A i) := by
  -- The complement of the union is the intersection of the complements, which is functionally
  -- closed by the countable-intersection result (after indexing by `ℕ`).
  show IsFunctionallyClosed (⋃ i, A i)ᶜ
  rw [compl_iUnion]
  have hc : ∀ i, IsFunctionallyClosed (A i)ᶜ := h
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [iInter_of_empty]
    exact ⟨fun _ => 0, continuous_const, by ext; simp⟩
  · obtain ⟨s, hs⟩ := exists_surjective_nat ι
    have key : (⋂ i, (A i)ᶜ) = ⋂ n, (A (s n))ᶜ :=
      (Function.Surjective.iInter_comp hs (fun i => (A i)ᶜ)).symm
    rw [key]
    exact isFunctionallyClosed_iInter_nat X (fun n => (A (s n))ᶜ) (fun n => hc (s n))

/-- Engelking 1.5.D.functionally-open-properties. A finite intersection of functionally open sets
is functionally open. -/
theorem isFunctionallyOpen_biInter_finset {X : Type u} [TopologicalSpace X] {ι : Type*}
    (s : Finset ι) (A : ι → Set X) (h : ∀ i ∈ s, IsFunctionallyOpen (A i)) :
    IsFunctionallyOpen (⋂ i ∈ s, A i) := by
  -- Same argument as for the union, using De Morgan and the finite-union result.
  show IsFunctionallyClosed (⋂ i ∈ s, A i)ᶜ
  rw [compl_iInter₂]
  exact isFunctionallyClosed_biUnion_finset s (fun i => (A i)ᶜ) (fun i hi => h i hi)

/-- Engelking 1.5.D.functionally-open-properties. A closed-and-open set is functionally closed. -/
theorem isFunctionallyClosed_of_isClopen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsClopen A) :
    IsFunctionallyClosed A := by
  -- `f` is `0` on `A` and `1` off `A`; it is continuous because the frontier of a clopen set
  -- is empty.
  classical
  have hfr : ∀ a ∈ frontier A, (fun _ : X => (0 : unitInterval)) a = (fun _ => (1 : unitInterval)) a := by
    intro a ha
    exfalso
    simp [isClopen_iff_frontier_eq_empty.mp h] at ha
  refine ⟨A.piecewise (fun _ => 0) (fun _ => 1),
    Continuous.piecewise hfr continuous_const continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ A <;> simp [Set.piecewise, hx]

/-- Engelking 1.5.D.functionally-open-properties. A closed-and-open set is functionally open. -/
theorem isFunctionallyOpen_of_isClopen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsClopen A) :
    IsFunctionallyOpen A := by
  -- The complement of a clopen set is clopen, so the previous result applies to it.
  exact isFunctionallyClosed_of_isClopen Aᶜ h.compl

/-- Engelking 1.5.D.functionally-open-properties. The inverse image of a functionally closed set
under a continuous map is functionally closed. -/
theorem isFunctionallyClosed_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (A : Set Y) (h : IsFunctionallyClosed A) :
    IsFunctionallyClosed (f ⁻¹' A) := by
  -- Compose the defining map with `f`.
  obtain ⟨g, hg, rfl⟩ := h
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- Engelking 1.5.D.functionally-open-properties. The inverse image of a functionally open set
under a continuous map is functionally open. -/
theorem isFunctionallyOpen_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (A : Set Y) (h : IsFunctionallyOpen A) :
    IsFunctionallyOpen (f ⁻¹' A) := by
  -- Pull back the complement, using that preimages commute with complements.
  have h' : IsFunctionallyClosed Aᶜ := h
  have hpre := isFunctionallyClosed_preimage f hf Aᶜ h'
  show IsFunctionallyClosed (f ⁻¹' A)ᶜ
  rw [← Set.preimage_compl]
  exact hpre

end Engelking
