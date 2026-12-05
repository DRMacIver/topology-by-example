import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Preimages of functionally closed sets under a homeomorphism are functionally closed.
(The witness function is composed with the homeomorphism.) -/
private theorem dimHomeo_isFunctionallyClosed_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {B : Set Y} (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (e ⁻¹' B) := by
  obtain ⟨f, hf, rfl⟩ := hB
  exact ⟨f ∘ e, hf.comp e.continuous, by ext x; simp⟩

/-- Preimages of functionally open sets under a homeomorphism are functionally open. -/
private theorem dimHomeo_isFunctionallyOpen_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {B : Set Y} (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (e ⁻¹' B) := by
  unfold IsFunctionallyOpen at hB ⊢
  rw [← Set.preimage_compl]
  exact dimHomeo_isFunctionallyClosed_preimage e hB

/-- If `DimLE n X` holds and `e : X ≃ₜ Y`, then `DimLE n Y` holds: a functionally open cover
of `Y` pulls back to one of `X`, is refined there, and the refinement is pushed back to `Y`. -/
private theorem dimHomeo_dimLE_transfer {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {n : ℤ} (h : DimLE n X) : DimLE n Y := by
  intro k U hU
  have hcov : ⋃ i, U i = univ := hU.1
  have hcov' : ⋃ i, e ⁻¹' (U i) = univ := by
    rw [← Set.preimage_iUnion, hcov, Set.preimage_univ]
  obtain ⟨m, V', hV', href, hord⟩ :=
    h k (fun i => e ⁻¹' (U i)) ⟨hcov', fun i => dimHomeo_isFunctionallyOpen_preimage e (hU.2 i)⟩
  refine ⟨m, fun j => e.symm ⁻¹' (V' j), ?_, ?_, ?_⟩
  · refine ⟨?_, fun j => dimHomeo_isFunctionallyOpen_preimage e.symm (hV'.2 j)⟩
    have hV'cov : ⋃ j, V' j = univ := hV'.1
    show ⋃ j, e.symm ⁻¹' (V' j) = univ
    rw [← Set.preimage_iUnion, hV'cov, Set.preimage_univ]
  · intro j
    obtain ⟨s, hs⟩ := href j
    refine ⟨s, fun y hy => ?_⟩
    have hy' : e.symm y ∈ V' j := hy
    have := hs hy'
    simpa using this
  · intro F hF
    ext y
    simp only [Set.mem_empty_iff_false, iff_false]
    intro hy
    have hx : e.symm y ∈ ⋂ s ∈ F, V' s :=
      Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hy s hs
    rw [hord F hF] at hx
    simp at hx

/-- Engelking 7.1.D.dim-homeo. If Tychonoff spaces `X` and `Y` are homeomorphic, then the
Čech-Lebesgue dimension `dim` takes the same value on `X` and on `Y`. -/
theorem dim_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (hXY : Homeomorphic X Y) : dim X = dim Y := by
  -- The Tychonoff hypotheses are not needed: `dim` is defined by the same recipe on every space.
  have _hXY' : IsTychonoff X ∧ IsTychonoff Y := ⟨hX, hY⟩
  obtain ⟨f, hf⟩ := hXY
  obtain ⟨e, _⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have hP : (fun k : ℕ => DimLE ((k : ℤ) - 1) X) = (fun k : ℕ => DimLE ((k : ℤ) - 1) Y) :=
    funext fun k => propext ⟨dimHomeo_dimLE_transfer e, dimHomeo_dimLE_transfer e.symm⟩
  unfold dim
  rw [hP]
