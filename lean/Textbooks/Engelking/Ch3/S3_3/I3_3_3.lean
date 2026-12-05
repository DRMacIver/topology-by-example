import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_2
import Engelking.Ch3.S3_1.I3_1_7
import Engelking.Ch3.S3_3.I3_3_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.3. Corollary of 3.3.2. For a compact subspace `A` of a locally compact space `X`
and an open `V ⊇ A`, there is a continuous `f : X → I` with `f = 0` on `A`, `f = 1` off `V`, and
each sublevel set `f⁻¹([0, a])` compact for every `a < 1`. -/
theorem exists_continuous_unitInterval_zero_one_compact_preimage_Icc
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsLocallyCompactSpace X)
    {A V : Set X} (hA : Engelking.IsCompactSpace ↥A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ A, f x = 0) ∧
      (∀ x, x ∉ V → f x = 1) ∧
      ∀ a : ℝ, a < 1 → Engelking.IsCompactSpace ↥{x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} := by
  classical
  -- A locally compact space is Tychonoff (3.3.1), hence Hausdorff and regular, and then
  -- Mathlib's locally compact notion applies.
  obtain ⟨hT1, hCR⟩ := isTychonoff_iff.1 (isTychonoff_of_isLocallyCompactSpace hX)
  have : RegularSpace X := inferInstance
  have : T2Space X := inferInstance
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hAc : IsCompact A := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hA).2
  -- A compact set `k` with `A ⊆ int k` and `k ⊆ V`.
  obtain ⟨k, -, -, hAk, hkV⟩ := exists_compact_closed_between hAc hV hAV
  -- Urysohn bump `g`: equal to `1` on `A`, `0` off `int k`, with compact support.
  have hdisj : Disjoint A (interior k)ᶜ :=
    Set.disjoint_left.2 fun x hxA hxn => hxn (hAk hxA)
  obtain ⟨g, hgA, hgt, hgc, hgI⟩ :=
    exists_continuous_one_zero_of_isCompact hAc isOpen_interior.isClosed_compl hdisj
  -- The function `f = 1 - g`.
  let f : X → unitInterval := fun x => ⟨1 - g x, ⟨sub_nonneg.2 (hgI x).2, by linarith [(hgI x).1]⟩⟩
  have hfc : Continuous f := Continuous.subtype_mk (continuous_const.sub g.continuous) _
  refine ⟨f, hfc, ?_, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    have h1 : g x = 1 := by simpa using hgA hx
    show 1 - g x = 0
    rw [h1]; norm_num
  · intro x hx
    apply Subtype.ext
    have hxn : x ∈ (interior k)ᶜ := fun h => hx (hkV (interior_subset h))
    have h1 : g x = 0 := by simpa using hgt hxn
    show 1 - g x = 1
    rw [h1]; norm_num
  · intro a ha
    have hclosed : IsClosed {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} :=
      isClosed_Icc.preimage (continuous_subtype_val.comp hfc)
    have hsub : {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} ⊆ tsupport g := by
      intro x hx
      have h2 : 1 - g x ≤ a := hx.2
      have hpos : g x ≠ 0 := by
        intro h0
        rw [h0] at h2
        linarith
      exact subset_tsupport _ (Function.mem_support.2 hpos)
    have hcpt : IsCompact {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} :=
      IsCompact.of_isClosed_subset hgc.isCompact hclosed hsub
    exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt⟩

end Engelking
