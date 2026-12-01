/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Spaces.CountableComplementExtension

/-!
# Countable metacompactness fails for the countable complement extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.CountableComplementExtension

/-- A rational tail after removing finitely many encoded rationals. -/
def rationalTail (n : ℕ) : Set CountableComplementExtension :=
  (fun q : ℚ ↦ toReal.symm (q : ℝ)) '' {q | n ≤ Encodable.encode q}

/-- Every tail is closed in the countable complement extension. -/
theorem isClosed_rationalTail (n : ℕ) : IsClosed (rationalTail n) := by
  have he : rationalTail n = toReal ⁻¹' (((↑) : ℚ → ℝ) ''
      {q | n ≤ Encodable.encode q}) := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨q, hq, by simp⟩
    · rintro ⟨q, hq, hx⟩
      exact ⟨q, hq, toReal.injective (by simpa using hx)⟩
  rw [he]
  exact isClosed_preimage_of_countable ((Set.to_countable _).image _)

/-- The rational tails decrease. -/
theorem antitone_rationalTail : Antitone rationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The rational tails have empty intersection. -/
theorem iInter_rationalTail : ⋂ n, rationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (toReal.symm.injective (hrx.trans hqx.symm))
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- Each rational tail is dense in the ordinary real line. -/
theorem dense_image_rationalTail (n : ℕ) : Dense (toReal '' rationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨toReal.symm (q : ℝ), ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The countable complement extension is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace CountableComplementExtension := by
  let : BaireSpace CountableComplementExtension := baireSpace
  apply not_countablyMetacompactSpace_of_dense_traces id continuous_id rationalTail
    isClosed_rationalTail antitone_rationalTail iInter_rationalTail
  intro n W hW hFW
  change Dense W
  obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.mp hW
  have hUd : Dense U := (dense_image_rationalTail n).mono (by
    rintro y ⟨x, hx, rfl⟩
    exact (hFW hx).1)
  refine dense_iff_inter_open.mpr fun V hV ⟨x, hx⟩ ↦ ?_
  obtain ⟨Z, hZ, D, hD, rfl⟩ := isOpen_iff.mp hV
  obtain ⟨y, hyZ, hyU⟩ := hUd.inter_open_nonempty Z hZ ⟨toReal x, hx.1⟩
  obtain ⟨z, ⟨hzU, hzZ⟩, hzCD⟩ := ((hC.union hD).dense_compl ℝ).inter_open_nonempty
    (U ∩ Z) (hU.inter hZ) ⟨y, hyU, hyZ⟩
  refine ⟨toReal.symm z, ?_, ?_⟩ <;> simp only [mem_preimage, Equiv.apply_symm_apply]
  · exact ⟨hzZ, fun h ↦ hzCD (.inr h)⟩
  · exact ⟨hzU, fun h ↦ hzCD (.inl h)⟩

end TopologyByExample.CountableComplementExtension
