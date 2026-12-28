/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import Mathlib.Tactic
import TopologyByExample.Operators.WedgeRigidity
import TopologyByExample.Spaces.KnasterKuratowskiFan
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.OpenProblems.Resolved.GrpSqueeze

/-!
# The homeomorphism groups of the Knaster–Kuratowski fan and the punctured fan

The homeomorphism group of the Knaster–Kuratowski fan is a topological group in the compact-open
topology, and so is the homeomorphism group of the fan without its apex.

We use the coordinates `(c, y)` for the points of the punctured fan, where `c` is a point of the
Cantor set and `y` is the height. The proof uses compact sets which meet every leg of the fan in one
point. There are such sets between any two heights, since a homeomorphism of the line carries a
countable dense set which meets the Cantor set in the endpoints of the deleted intervals onto the
rational numbers.

By the lemma of Knaster and Kuratowski a homeomorphism `g` of the punctured fan permutes the legs.
The same lemma, applied to parts of the legs, shows the following for a compact section `S`: the
part of a leg above `S` is mapped to one side of `g(S)`, and so is the part below `S`. If two
sections `S` and `T` with `S` below `T` are mapped close to themselves, then `T` shows that the part
above `S` is mapped to the part above `g(S)`, and so on. So a point between `S` and `T` is mapped to
a point between `g(S)` and `g(T)`, and conversely. This controls the homeomorphism and its inverse
near a given point.

The apex is fixed by every homeomorphism, since it is the only point whose complement in the
connected fan is totally disconnected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.KnasterFan

open TopologyByExample.KnasterKuratowski

/-- The point of the Cantor set below a point of the punctured fan. -/
def foot (z : params) : cantorSet := ⟨z.val.1, z.property.1⟩

theorem continuous_foot : Continuous foot :=
  (continuous_fst.comp continuous_subtypeVal).subtype_mk _

theorem continuous_height : Continuous fun z : params ↦ z.val.2 :=
  continuous_snd.comp continuous_subtypeVal

theorem ext_params {a b : params} (h : foot a = foot b) (h' : a.val.2 = b.val.2) : a = b :=
  Subtype.ext (Prod.ext (congrArg Subtype.val h) h')

/-! ### Sections -/

/-- There are compact sections between any two heights. -/
theorem exists_section {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1 / 2) :
    ∃ s : cantorSet → params, Continuous s ∧ (∀ c, foot (s c) = c) ∧
      ∀ c, a < (s c).val.2 ∧ (s c).val.2 < b := by
  have h1 : (endpoints ∪ range ((↑) : ℚ → ℝ) \ cantorSet).Countable :=
    countable_endpoints.union ((countable_range _).mono sdiff_subset)
  have h2 : Dense (endpoints ∪ range ((↑) : ℚ → ℝ) \ cantorSet) := by
    refine dense_of_exists_between fun u v huv ↦ ?_
    obtain ⟨w, hw, hwC⟩ := not_subset.1 (not_Icc_subset_cantorSet
      (a := u + (v - u) / 3) (b := u + 2 * (v - u) / 3) (by linarith))
    obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open
      (isOpen_Ioo.inter isClosed_cantorSet.isOpen_compl)
      ⟨w, ⟨(by linarith [hw.1] : u < w), (by linarith [hw.2] : w < v)⟩, hwC⟩
    exact ⟨r, .inr ⟨⟨r, rfl⟩, hr.2⟩, hr.1⟩
  obtain ⟨h, hh⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out _ _ h1 h2
    (countable_range ((↑) : ℚ → ℝ)) Rat.denseRange_cast
  have h3 (c : cantorSet) : c.val ∈ endpoints ↔ h c ∈ range ((↑) : ℚ → ℝ) := by
    rw [← hh, h.injective.mem_set_image]
    exact ⟨.inl, fun h4 ↦ h4.elim id fun h5 ↦ absurd c.property h5.2⟩
  obtain ⟨M, hM⟩ := (isCompact_cantorSet.image h.continuous).isBounded.exists_norm_le
  obtain ⟨n, hn⟩ := exists_nat_gt (max M 0)
  have hn0 : (0 : ℝ) < n := (le_max_right _ _).trans_lt hn
  have h4 (c : cantorSet) : |h c| < n :=
    (hM _ (mem_image_of_mem _ c.property)).trans_lt ((le_max_left _ _).trans_lt hn)
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn hab
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (div_pos (lt_min (sub_pos.2 hp1) (sub_pos.2 hp2)) hn0)
  rw [lt_div_iff₀ hn0, lt_min_iff] at hq2
  have h5 (c : cantorSet) : a < p + q * h c ∧ p + q * h c < b := by
    have h6 := abs_lt.1 (h4 c)
    constructor <;> nlinarith
  refine ⟨fun c ↦ ⟨(c, p + q * h c), c.property, ⟨ha.trans (h5 c).1.le, (h5 c).2.trans_le hb⟩, ?_⟩,
    ?_, fun c ↦ rfl, h5⟩
  · rw [h3]
    constructor
    · rintro ⟨r, hr⟩
      exact ⟨p + q * r, by push_cast; rw [hr]⟩
    · rintro ⟨r, hr⟩
      refine ⟨(r - p) / q, ?_⟩
      push_cast
      rw [hr, add_sub_cancel_left, mul_div_cancel_left₀ _ hq1.ne']
  · refine Continuous.subtype_mk ?_ _
    exact continuous_subtypeVal.prodMk
      (continuous_const.add (continuous_const.mul (h.continuous.comp continuous_subtypeVal)))

/-! ### The lemma of Knaster and Kuratowski for parts of the legs -/

/-- Two points on the same leg are mapped to the same leg. -/
theorem foot_eq (g : params ≃ₜ params) {a b : params} (h : foot a = foot b) :
    foot (g a) = foot (g b) := by
  by_contra h1
  obtain ⟨N, hN, h2, h3⟩ := exists_isClopen_of_totally_separated h1
  exact h3 (mem_of_isClopen (hN.preimage (continuous_foot.comp g.continuous))
    (congrArg Subtype.val h) h2)

/-- A version for the part of the legs between two rational heights. -/
theorem mem_of_cover {A B : Set params} (hA : IsOpen A) (hB : IsOpen B) (hAB : Disjoint A B)
    {p q : ℚ} (hp : (0 : ℝ) ≤ p) (hq : (0 : ℝ) < q) (hpq : (p : ℝ) + q / 2 ≤ 1 / 2)
    {N : Set cantorSet} (hN : IsClopen N)
    (h : ∀ z, foot z ∈ N → (p : ℝ) ≤ z.val.2 → z.val.2 < p + q / 2 → z ∈ A ∪ B) {a b : params}
    (hab : foot a = foot b) (ha : foot a ∈ N) (ha1 : (p : ℝ) ≤ a.val.2) (ha2 : a.val.2 < p + q / 2)
    (hb1 : (p : ℝ) ≤ b.val.2) (hb2 : b.val.2 < p + q / 2) (haA : a ∈ A) : b ∈ A := by
  have hr (y : ℝ) : p + q * y ∈ range ((↑) : ℚ → ℝ) ↔ y ∈ range ((↑) : ℚ → ℝ) := by
    constructor
    · rintro ⟨r, hr⟩
      refine ⟨(r - p) / q, ?_⟩
      push_cast
      rw [hr, add_sub_cancel_left, mul_div_cancel_left₀ _ hq.ne']
    · rintro ⟨r, rfl⟩
      exact ⟨p + q * r, by push_cast; rfl⟩
  have h1 (z : params) : (p : ℝ) ≤ p + q * z.val.2 ∧ p + q * z.val.2 < p + q / 2 := by
    have h2 := z.property.2.1
    constructor
    · nlinarith [h2.1]
    · nlinarith [h2.2]
  let φ (z : params) : params := ⟨(z.val.1, p + q * z.val.2), z.property.1,
    ⟨hp.trans (h1 z).1, (h1 z).2.trans_le hpq⟩, z.property.2.2.trans (hr _).symm⟩
  have hφ : Continuous φ := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_fst.comp continuous_subtypeVal).prodMk
      (continuous_const.add (continuous_const.mul continuous_height))
  have h2 (z : params) (hz1 : (p : ℝ) ≤ z.val.2) (hz2 : z.val.2 < p + q / 2) :
      ∃ w, φ w = z := by
    have h3 : p + q * ((z.val.2 - p) / q) = z.val.2 := by
      rw [mul_div_cancel₀ _ hq.ne', add_sub_cancel]
    refine ⟨⟨(z.val.1, (z.val.2 - p) / q), z.property.1,
      ⟨div_nonneg (sub_nonneg.2 hz1) hq.le, ?_⟩, ?_⟩, Subtype.ext (Prod.ext rfl h3)⟩
    · rw [div_lt_iff₀ hq]
      linarith
    · rw [← hr, h3]
      exact z.property.2.2
  obtain ⟨a', rfl⟩ := h2 a ha1 ha2
  obtain ⟨b', rfl⟩ := h2 b hb1 hb2
  have h3 : IsClopen (foot ⁻¹' N ∩ φ ⁻¹' A) := by
    refine ⟨isOpen_compl_iff.1 ?_, (hN.isOpen.preimage continuous_foot).inter (hA.preimage hφ)⟩
    have h4 : (foot ⁻¹' N ∩ φ ⁻¹' A)ᶜ = foot ⁻¹' Nᶜ ∪ φ ⁻¹' B := by
      ext z
      constructor
      · intro hz
        by_cases h5 : foot z ∈ N
        · rcases h (φ z) h5 (h1 z).1 (h1 z).2 with h6 | h6
          · exact absurd ⟨h5, h6⟩ hz
          · exact .inr h6
        · exact .inl h5
      · rintro (hz | hz) ⟨h5, h6⟩
        · exact hz h5
        · exact disjoint_left.1 hAB h6 hz
    rw [h4]
    exact (hN.compl.isOpen.preimage continuous_foot).union (hB.preimage hφ)
  exact (mem_of_isClopen h3 (congrArg Subtype.val hab : a'.val.1 = b'.val.1) ⟨ha, haA⟩).2

section Sides

variable {A B : Set params} (hA : IsOpen A) (hB : IsOpen B) (hAB : Disjoint A B)
  {s : cantorSet → params} (hs : Continuous s) (h : ∀ z, z.val.2 ≠ (s (foot z)).val.2 → z ∈ A ∪ B)
  {a b : params} (hab : foot a = foot b)

include hA hB hAB hs h hab

/-- The part of a leg above a section lies in one of two disjoint open sets which cover the
complement of the section. -/
theorem mem_of_above (ha : (s (foot a)).val.2 < a.val.2) (hb : (s (foot b)).val.2 < b.val.2)
    (haA : a ∈ A) : b ∈ A := by
  rw [← hab] at hb
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (lt_min ha hb)
  rw [lt_min_iff] at hr2
  obtain ⟨N, hN, haN, hNr⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_lt (continuous_height.comp hs) (continuous_const (y := (r : ℝ)))) hr1
  have h0 := (s (foot a)).property.2.1.1
  have h1 := a.property.2.1.2
  have h2 : ((1 - 2 * r : ℚ) : ℝ) = 1 - 2 * r := by push_cast; ring
  have h3 : (r : ℝ) + (1 - 2 * r : ℚ) / 2 = 1 / 2 := by rw [h2]; ring
  refine mem_of_cover hA hB hAB (p := r) (q := 1 - 2 * r) (by linarith) (by linarith) h3.le hN
    (fun z hz hz1 _ ↦ h z ((hNr hz).trans_le hz1).ne') hab haN hr2.1.le ?_ hr2.2.le ?_ haA
  · rw [h3]
    exact h1
  · rw [h3]
    exact b.property.2.1.2

/-- The part of a leg below a section lies in one of two disjoint open sets which cover the
complement of the section. -/
theorem mem_of_below (ha : a.val.2 < (s (foot a)).val.2) (hb : b.val.2 < (s (foot b)).val.2)
    (haA : a ∈ A) : b ∈ A := by
  rw [← hab] at hb
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (max_lt ha hb)
  rw [max_lt_iff] at hr1
  obtain ⟨N, hN, haN, hNr⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_lt (continuous_const (y := (r : ℝ))) (continuous_height.comp hs)) hr2
  have h0 := a.property.2.1.1
  have h1 := (s (foot a)).property.2.1.2
  have h2 : ((2 * r : ℚ) : ℝ) = 2 * r := by push_cast; ring
  have h3 : ((0 : ℚ) : ℝ) + (2 * r : ℚ) / 2 = r := by rw [h2]; push_cast; ring
  refine mem_of_cover hA hB hAB (p := 0) (q := 2 * r) (by simp) (by linarith) (by linarith) hN
    (fun z hz _ hz1 ↦ h z ((h3 ▸ hz1).trans (hNr hz)).ne) hab haN ?_ ?_ ?_ ?_ haA
  · simpa using h0
  · rw [h3]
    exact hr1.1
  · simpa using b.property.2.1.1
  · rw [h3]
    exact hr1.2

end Sides

/-! ### Homeomorphisms which move two sections little -/

section Order

variable (g : params ≃ₜ params) {s t : cantorSet → params}

/-- The points which are mapped above the image of a section. -/
def above (s : cantorSet → params) : Set params := {z | (g (s (foot z))).val.2 < (g z).val.2}

/-- The points which are mapped below the image of a section. -/
def below (s : cantorSet → params) : Set params := {z | (g z).val.2 < (g (s (foot z))).val.2}

theorem isOpen_above (hs : Continuous s) : IsOpen (above g s) :=
  isOpen_lt (continuous_height.comp (g.continuous.comp (hs.comp continuous_foot)))
    (continuous_height.comp g.continuous)

theorem isOpen_below (hs : Continuous s) : IsOpen (below g s) :=
  isOpen_lt (continuous_height.comp g.continuous)
    (continuous_height.comp (g.continuous.comp (hs.comp continuous_foot)))

theorem disjoint_above_below : Disjoint (above g s) (below g s) :=
  disjoint_left.2 fun z (h : _ < (g z).val.2) (h' : (g z).val.2 < _) ↦ lt_asymm h h'

theorem mem_above_or_below (hs : ∀ c, foot (s c) = c) (z : params)
    (hz : z.val.2 ≠ (s (foot z)).val.2) : z ∈ above g s ∪ below g s := by
  rcases lt_trichotomy (g (s (foot z))).val.2 (g z).val.2 with h | h | h
  · exact .inl h
  · have h1 := g.injective (ext_params (foot_eq g (hs (foot z))) h)
    exact absurd (congrArg (fun w : params ↦ w.val.2) h1).symm hz
  · exact .inr h

variable (hs : Continuous s) (hs' : ∀ c, foot (s c) = c) (ht : Continuous t)
  (ht' : ∀ c, foot (t c) = c) (hst : ∀ c, (s c).val.2 < (t c).val.2)
  (h0 : ∀ c, 0 < (g (s c)).val.2) (hg : ∀ c, (g (s c)).val.2 < (g (t c)).val.2)

include hs hs' ht ht' hst hg

omit ht in
theorem above_left {z : params} (hz : (s (foot z)).val.2 < z.val.2) : z ∈ above g s := by
  have h1 : foot (t (foot z)) = foot z := ht' _
  refine mem_of_above (isOpen_above g hs) (isOpen_below g hs) (disjoint_above_below g) hs
    (mem_above_or_below g hs') h1 ?_ hz ?_
  · rw [h1]
    exact hst _
  · change (g (s (foot (t (foot z))))).val.2 < _
    rw [h1]
    exact hg _

omit hs in
theorem below_right {z : params} (hz : z.val.2 < (t (foot z)).val.2) : z ∈ below g t := by
  have h1 : foot (s (foot z)) = foot z := hs' _
  refine mem_of_below (isOpen_below g ht) (isOpen_above g ht) (disjoint_above_below g).symm ht
    (fun z hz ↦ (mem_above_or_below g ht' z hz).symm) h1 ?_ hz ?_
  · rw [h1]
    exact hst _
  · change _ < (g (t (foot (s (foot z))))).val.2
    rw [h1]
    exact hg _

omit ht in
include h0 in
theorem below_left {z : params} (hz : z.val.2 < (s (foot z)).val.2) : z ∈ below g s := by
  refine (mem_above_or_below g hs' z hz.ne).resolve_left fun h1 ↦ ?_
  set e := foot z
  obtain ⟨y, hy, hy0, hy1, hy2⟩ := exists_height_gt ((g (s e)).val.1 ∈ endpoints)
    (y := 0) (by norm_num) (h0 e)
  let d : params := ⟨((g (s e)).val.1, y), (g (s e)).property.1, ⟨hy0.le, hy1⟩, hy.symm⟩
  have h2 : foot (g.symm d) = e := by
    have h3 : foot (g.symm d) = foot (g.symm (g (s e))) := foot_eq g.symm rfl
    rw [h3, g.symm_apply_apply, hs']
  have h3 : (g (g.symm d)).val.2 < (g (s e)).val.2 := by
    rw [g.apply_symm_apply]
    linarith
  rcases lt_trichotomy (g.symm d).val.2 (s e).val.2 with h4 | h4 | h4
  · have h5 : g.symm d ∈ above g s := mem_of_below (isOpen_above g hs) (isOpen_below g hs)
      (disjoint_above_below g) hs (mem_above_or_below g hs') (h2.symm : foot z = _) hz
      (by rw [h2]; exact h4) h1
    have h6 : (g (s (foot (g.symm d)))).val.2 < (g (g.symm d)).val.2 := h5
    rw [h2] at h6
    exact lt_asymm h6 h3
  · rw [ext_params (h2.trans (hs' e).symm) h4] at h3
    exact lt_irrefl _ h3
  · have h5 : (g (s (foot (g.symm d)))).val.2 < (g (g.symm d)).val.2 :=
      above_left g hs hs' ht' hst hg (by rw [h2]; exact h4)
    rw [h2] at h5
    exact lt_asymm h5 h3

omit hs in
theorem above_right {z : params} (hz : (t (foot z)).val.2 < z.val.2) : z ∈ above g t := by
  refine (mem_above_or_below g ht' z hz.ne').resolve_right fun h1 ↦ ?_
  set e := foot z
  obtain ⟨y, hy, hy0, hy1, -⟩ := exists_height_gt ((g (t e)).val.1 ∈ endpoints)
    (snd_lt_of_mem_params (g (t e)).property) one_pos
  let d : params := ⟨((g (t e)).val.1, y), (g (t e)).property.1,
    ⟨(g (t e)).property.2.1.1.trans hy0.le, hy1⟩, hy.symm⟩
  have h2 : foot (g.symm d) = e := by
    have h3 : foot (g.symm d) = foot (g.symm (g (t e))) := foot_eq g.symm rfl
    rw [h3, g.symm_apply_apply, ht']
  have h3 : (g (t e)).val.2 < (g (g.symm d)).val.2 := by
    rw [g.apply_symm_apply]
    exact hy0
  rcases lt_trichotomy (g.symm d).val.2 (t e).val.2 with h4 | h4 | h4
  · have h5 : (g (g.symm d)).val.2 < (g (t (foot (g.symm d)))).val.2 :=
      below_right g hs' ht ht' hst hg (by rw [h2]; exact h4)
    rw [h2] at h5
    exact lt_asymm h5 h3
  · rw [ext_params (h2.trans (ht' e).symm) h4] at h3
    exact lt_irrefl _ h3
  · have h5 : g.symm d ∈ below g t := mem_of_above (isOpen_below g ht) (isOpen_above g ht)
      (disjoint_above_below g).symm ht (fun z hz ↦ (mem_above_or_below g ht' z hz).symm)
      (h2.symm : foot z = _) hz (by rw [h2]; exact h4) h1
    have h6 : (g (g.symm d)).val.2 < (g (t (foot (g.symm d)))).val.2 := h5
    rw [h2] at h6
    exact lt_asymm h6 h3

end Order

theorem lt_iff_of (g : params ≃ₜ params) {s : cantorSet → params} (hs : ∀ c, foot (s c) = c)
    {z : params} (h1 : z.val.2 < (s (foot z)).val.2 → z ∈ below g s)
    (h2 : (s (foot z)).val.2 < z.val.2 → z ∈ above g s) :
    ((g z).val.2 < (g (s (foot z))).val.2 ↔ z.val.2 < (s (foot z)).val.2) ∧
      ((g (s (foot z))).val.2 < (g z).val.2 ↔ (s (foot z)).val.2 < z.val.2) := by
  rcases lt_trichotomy z.val.2 (s (foot z)).val.2 with h | h | h
  · have h3 : (g z).val.2 < (g (s (foot z))).val.2 := h1 h
    exact ⟨iff_of_true h3 h, iff_of_false h3.not_gt h.not_gt⟩
  · have h3 : g z = g (s (foot z)) := congrArg g (ext_params (hs _).symm h)
    rw [h3]
    exact ⟨iff_of_false (lt_irrefl _) (h ▸ lt_irrefl _),
      iff_of_false (lt_irrefl _) (h ▸ lt_irrefl _)⟩
  · have h3 : (g (s (foot z))).val.2 < (g z).val.2 := h2 h
    exact ⟨iff_of_false h3.not_gt h.not_gt, iff_of_true h3 h⟩

/-- Homeomorphisms close to the identity respect a clopen set of legs and two disjoint ranges of
heights. -/
theorem window {Y : Type*} [TopologicalSpace Y] {j : params → Y} (hj : IsOpenEmbedding j)
    {a₁ b₁ a₂ b₂ : ℝ} (h0 : 0 ≤ a₁) (h1 : a₁ < b₁) (h12 : b₁ ≤ a₂) (h2 : a₂ < b₂) (h3 : b₂ ≤ 1 / 2)
    {N : Set cantorSet} (hN : IsClopen N) :
    ∀ᶠ h : Y ≃ₜ Y in Squeeze.idNhds Y, ∀ g : params ≃ₜ params, (∀ q, j (g q) = h (j q)) → ∀ z,
      (foot (g z) ∈ N ↔ foot z ∈ N) ∧
      ((z.val.2 ≤ a₁ → (g z).val.2 < b₁) ∧ ((g z).val.2 ≤ a₁ → z.val.2 < b₁)) ∧
      ((b₁ ≤ z.val.2 → a₁ < (g z).val.2) ∧ (b₁ ≤ (g z).val.2 → a₁ < z.val.2)) ∧
      ((z.val.2 ≤ a₂ → (g z).val.2 < b₂) ∧ ((g z).val.2 ≤ a₂ → z.val.2 < b₂)) ∧
      ((b₂ ≤ z.val.2 → a₂ < (g z).val.2) ∧ (b₂ ≤ (g z).val.2 → a₂ < z.val.2)) := by
  obtain ⟨s, hs, hs', hs1⟩ := exists_section h0 h1 (h12.trans (h2.le.trans h3))
  obtain ⟨t, ht, ht', ht1⟩ := exists_section (h0.trans (h1.le.trans h12)) h2 h3
  have key {O : Set params} (hO : IsOpen O) {r : cantorSet → params} (hr : Continuous r)
      {M : Set cantorSet} (hM : IsClopen M) (h4 : ∀ c ∈ M, r c ∈ O) :
      ∀ᶠ h : Y ≃ₜ Y in Squeeze.idNhds Y, ∀ g : params ≃ₜ params, (∀ q, j (g q) = h (j q)) →
        ∀ c ∈ M, g (r c) ∈ O := by
    have h5 : (fun c ↦ j (r c)) '' M ⊆ j '' O :=
      image_subset_iff.2 fun c hc ↦ mem_image_of_mem j (h4 c hc)
    filter_upwards [Squeeze.eventually_mapsTo
      (hM.isClosed.isCompact.image (hj.continuous.comp hr)) (hj.isOpenMap O hO) h5]
      with h h6 g hg c hc
    have h7 : h (j (r c)) ∈ j '' O := h6 (mem_image_of_mem _ hc)
    rw [← hg] at h7
    exact (hj.injective.mem_set_image).1 h7
  have hO (a b : ℝ) : IsOpen {z : params | a < z.val.2 ∧ z.val.2 < b} :=
    (isOpen_lt continuous_const continuous_height).inter
      (isOpen_lt continuous_height continuous_const)
  filter_upwards [key (hO a₁ b₁) hs isClopen_univ fun c _ ↦ hs1 c,
    key (hO a₂ b₂) ht isClopen_univ fun c _ ↦ ht1 c,
    key (hN.isOpen.preimage continuous_foot) ht hN fun c hc ↦ by
      rw [mem_preimage, ht']
      exact hc,
    key (hN.compl.isOpen.preimage continuous_foot) ht hN.compl fun c hc ↦ by
      rw [mem_preimage, ht']
      exact hc] with h k1 k2 k3 k4 g hg z
  have m1 (c : cantorSet) : a₁ < (g (s c)).val.2 ∧ (g (s c)).val.2 < b₁ := k1 g hg c trivial
  have m2 (c : cantorSet) : a₂ < (g (t c)).val.2 ∧ (g (t c)).val.2 < b₂ := k2 g hg c trivial
  have hst (c : cantorSet) : (s c).val.2 < (t c).val.2 :=
    (hs1 c).2.trans_le (h12.trans (ht1 c).1.le)
  have hgst (c : cantorSet) : (g (s c)).val.2 < (g (t c)).val.2 :=
    (m1 c).2.trans_le (h12.trans (m2 c).1.le)
  have n1 := lt_iff_of g hs'
    (below_left g hs hs' ht' hst (fun c ↦ h0.trans_lt (m1 c).1) hgst (z := z))
    (above_left g hs hs' ht' hst hgst)
  have n2 := lt_iff_of g ht' (below_right g hs' ht ht' hst hgst (z := z))
    (above_right g hs' ht ht' hst hgst)
  have p1 := m1 (foot z)
  have p2 := m2 (foot z)
  have p3 := hs1 (foot z)
  have p4 := ht1 (foot z)
  have h5 : foot (g z) = foot (g (t (foot z))) := foot_eq g (ht' _).symm
  refine ⟨?_, ⟨fun h ↦ ?_, fun h ↦ ?_⟩, ⟨fun h ↦ ?_, fun h ↦ ?_⟩, ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun h ↦ ?_, fun h ↦ ?_⟩
  · rw [h5]
    constructor
    · intro h6
      by_contra h7
      exact k4 g hg _ h7 h6
    · exact k3 g hg _
  · exact (n1.1.2 (h.trans_lt p3.1)).trans p1.2
  · exact (n1.1.1 (h.trans_lt p1.1)).trans p3.2
  · exact p1.1.trans (n1.2.2 (p3.2.trans_le h))
  · exact p3.1.trans (n1.2.1 (p1.2.trans_le h))
  · exact (n2.1.2 (h.trans_lt p4.1)).trans p2.2
  · exact (n2.1.1 (h.trans_lt p2.1)).trans p4.2
  · exact p2.1.trans (n2.2.2 (p4.2.trans_le h))
  · exact p4.1.trans (n2.2.1 (p2.2.trans_le h))

/-- Homeomorphisms close to the identity and their inverses are controlled near the points of the
punctured fan. -/
theorem control {Y : Type*} [TopologicalSpace Y] {j : params → Y} (hj : IsOpenEmbedding j)
    (x : params) {U : Set Y} (hU : IsOpen U) (hx : j x ∈ U) :
    ∃ W ∈ 𝓝 (j x), ∀ᶠ h : Y ≃ₜ Y in Squeeze.idNhds Y, ∀ g : params ≃ₜ params,
      (∀ q, j (g q) = h (j q)) → MapsTo h W U ∧ MapsTo h.symm W U := by
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 (hU.preimage hj.continuous)
  have hxV : x.val ∈ V := by
    have h1 : x ∈ (↑) ⁻¹' V := hVU ▸ hx
    exact h1
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV _ hxV
  obtain ⟨N, hN, hxN, hNε⟩ := exists_isClopen_mem_of_isOpen
    (Metric.isOpen_ball (x := foot x) (ε := ε)) (Metric.mem_ball_self hε)
  have h1 (z : params) (hz : foot z ∈ N) (hz1 : x.val.2 - ε < z.val.2)
      (hz2 : z.val.2 < x.val.2 + ε) : j z ∈ U := by
    have h2 : z.val ∈ Metric.ball x.val ε := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      refine ⟨hNε hz, ?_⟩
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    have h3 : z ∈ (↑) ⁻¹' V := hball h2
    rw [hVU] at h3
    exact h3
  have hx0 := x.property.2.1.1
  have hx1 := x.property.2.1.2
  have hu1 : x.val.2 < min (x.val.2 + ε) (1 / 2) := lt_min (by linarith) hx1
  have hu2 := min_le_left (x.val.2 + ε) (1 / 2)
  have hu3 := min_le_right (x.val.2 + ε) (1 / 2)
  set u := min (x.val.2 + ε) (1 / 2)
  have hW (W : Set params) (hW : IsOpen W) (hxW : x ∈ W)
      (h : ∀ᶠ h : Y ≃ₜ Y in Squeeze.idNhds Y, ∀ g : params ≃ₜ params, (∀ q, j (g q) = h (j q)) →
        ∀ z, (z ∈ W → j (g z) ∈ U) ∧ (g z ∈ W → j z ∈ U)) :
      ∃ W ∈ 𝓝 (j x), ∀ᶠ h : Y ≃ₜ Y in Squeeze.idNhds Y, ∀ g : params ≃ₜ params,
        (∀ q, j (g q) = h (j q)) → MapsTo h W U ∧ MapsTo h.symm W U := by
    refine ⟨j '' W, (hj.isOpenMap W hW).mem_nhds (mem_image_of_mem j hxW), h.mono ?_⟩
    rintro h h2 g hg
    constructor
    · rintro _ ⟨z, hz, rfl⟩
      rw [← hg]
      exact (h2 g hg z).1 hz
    · rintro _ ⟨z, hz, rfl⟩
      have h3 : h.symm (j z) = j (g.symm z) := by
        rw [h.symm_apply_eq, ← hg, g.apply_symm_apply]
      rw [h3]
      exact (h2 g hg _).2 (by rwa [g.apply_symm_apply])
  rcases hx0.eq_or_lt with h2 | h2
  · refine hW (foot ⁻¹' N ∩ {z | z.val.2 < u / 4}) ((hN.isOpen.preimage continuous_foot).inter
      (isOpen_lt continuous_height continuous_const)) ⟨hxN, ?_⟩ ?_
    · change x.val.2 < u / 4
      linarith
    filter_upwards [window hj (a₁ := u / 4) (b₁ := u / 3) (a₂ := u / 2) (b₂ := u)
      (by linarith) (by linarith) (by linarith) (by linarith) hu3 hN] with h h3 g hg z
    obtain ⟨h4, h5, -⟩ := h3 g hg z
    have h6 := z.property.2.1.1
    have h7 := (g z).property.2.1.1
    constructor
    · rintro ⟨hz, hz1⟩
      have h8 := h5.1 (le_of_lt hz1)
      exact h1 _ (h4.2 hz) (by linarith) (by linarith)
    · rintro ⟨hz, hz1⟩
      have h8 := h5.2 (le_of_lt hz1)
      exact h1 _ (h4.1 hz) (by linarith) (by linarith)
  · have hl1 : max (x.val.2 - ε) 0 < x.val.2 := max_lt (by linarith) h2
    have hl2 := le_max_left (x.val.2 - ε) 0
    have hl3 := le_max_right (x.val.2 - ε) 0
    set l := max (x.val.2 - ε) 0
    refine hW (foot ⁻¹' N ∩ {z | (l + x.val.2) / 2 < z.val.2 ∧ z.val.2 < (x.val.2 + u) / 2})
      ((hN.isOpen.preimage continuous_foot).inter
        ((isOpen_lt continuous_const continuous_height).inter
          (isOpen_lt continuous_height continuous_const))) ⟨hxN, ?_, ?_⟩ ?_
    · linarith
    · linarith
    filter_upwards [window hj (a₁ := l) (b₁ := (l + x.val.2) / 2) (a₂ := (x.val.2 + u) / 2)
      (b₂ := u) hl3 (by linarith) (by linarith) (by linarith) hu3 hN] with h h3 g hg z
    obtain ⟨h4, -, h5, h6, -⟩ := h3 g hg z
    constructor
    · rintro ⟨hz, hz1, hz2⟩
      exact h1 _ (h4.2 hz) (hl2.trans_lt (h5.1 hz1.le)) ((h6.1 hz2.le).trans_le hu2)
    · rintro ⟨hz, hz1, hz2⟩
      exact h1 _ (h4.1 hz) (hl2.trans_lt (h5.2 hz1.le)) ((h6.2 hz2.le).trans_le hu2)

/-- A homeomorphism which preserves the punctured fan gives a homeomorphism of the set of
coordinates. -/
theorem exists_restrict {Y : Type*} [TopologicalSpace Y] {j : params → Y} (hj : IsEmbedding j)
    (h : Y ≃ₜ Y) (hr : ∀ y, y ∈ range j ↔ h y ∈ range j) :
    ∃ g : params ≃ₜ params, ∀ q, j (g q) = h (j q) := by
  refine ⟨hj.toHomeomorph.trans ((h.subtype hr).trans hj.toHomeomorph.symm), fun q ↦ ?_⟩
  exact congrArg Subtype.val (hj.toHomeomorph.apply_symm_apply (h.subtype hr (hj.toHomeomorph q)))

/-- The homeomorphism group of the Knaster–Kuratowski fan without its apex is a topological group in
the compact-open topology. -/
public theorem op6003 : CompactOpenQuestions.CompactOpenGroupPuncturedKnasterKuratowskiFan := by
  have hj := paramsHomeomorph.symm.isOpenEmbedding
  have h1 (h : PuncturedKnasterKuratowskiFan ≃ₜ PuncturedKnasterKuratowskiFan) :=
    exists_restrict hj.isEmbedding h fun y ↦ by
      rw [paramsHomeomorph.symm.surjective.range_eq]
      exact iff_of_true trivial trivial
  refine Squeeze.compactOpenHomeoGroup_of_control (fun x U hU hx ↦ ?_) fun x U hU hx ↦ ?_
  all_goals
    obtain ⟨x, rfl⟩ := paramsHomeomorph.symm.surjective x
    obtain ⟨W, hW, h2⟩ := control hj x hU hx
    refine ⟨W, hW, h2.mono fun h h3 ↦ ?_⟩
    obtain ⟨g, hg⟩ := h1 h
  · exact (h3 g hg).1
  · exact (h3 g hg).2

/-- The homeomorphism group of the Knaster–Kuratowski fan is a topological group in the compact-open
topology. -/
public theorem op5991 : CompactOpenQuestions.CompactOpenGroupKnasterKuratowskiFan := by
  have hj : IsOpenEmbedding toFan := ⟨isEmbedding_toFan, isOpen_range_toFan⟩
  have : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have hp (h : KnasterKuratowskiFan ≃ₜ KnasterKuratowskiFan) : h apexPt = apexPt :=
    ClosedPointWedge.homeomorph_apply_eq_of_isTotallyDisconnected_compl
      isTotallyDisconnected_compl_apexPt h
  have h1 (h : KnasterKuratowskiFan ≃ₜ KnasterKuratowskiFan) :=
    exists_restrict hj.isEmbedding h fun y ↦ by
      rw [range_toFan, mem_compl_singleton_iff, mem_compl_singleton_iff, not_iff_not]
      exact ⟨fun h2 ↦ h2 ▸ hp h, fun h2 ↦ h.injective (h2.trans (hp h).symm)⟩
  have h2 (x : KnasterKuratowskiFan) (U : Set KnasterKuratowskiFan) (hU : IsOpen U) (hx : x ∈ U) :
      ∃ W ∈ 𝓝 x, ∀ᶠ h : KnasterKuratowskiFan ≃ₜ KnasterKuratowskiFan in
        Squeeze.idNhds KnasterKuratowskiFan, ∀ g : params ≃ₜ params,
          (∀ q, toFan (g q) = h (toFan q)) → MapsTo h W U ∧ MapsTo h.symm W U := by
    by_cases hx1 : x = apexPt
    · subst hx1
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hx
      have h3 (q : params) (hq : 1 / 2 - min ε (1 / 2) < q.val.2) : toFan q ∈ U := by
        refine hball ?_
        rw [Metric.mem_ball, Subtype.dist_eq]
        refine (dist_legPoint_apex_le (cantorSet_subset_unitInterval q.property.1)
          (snd_lt_of_mem_params q.property).le).trans_lt ?_
        linarith [min_le_left ε (1 / 2)]
      have h4 : 0 < min ε (1 / 2) := lt_min hε (by norm_num)
      have h5 := min_le_right ε (1 / 2)
      set δ := min ε (1 / 2)
      have h6 : IsOpen {z : KnasterKuratowskiFan | 1 / 2 - δ / 4 < z.val.2} :=
        isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)
      refine ⟨_, h6.mem_nhds (show 1 / 2 - δ / 4 < (1 / 2 : ℝ) by linarith), ?_⟩
      filter_upwards [window hj (a₁ := 1 / 2 - δ) (b₁ := 1 / 2 - δ / 2) (a₂ := 1 / 2 - δ / 2)
        (b₂ := 1 / 2 - δ / 4) (by linarith) (by linarith) le_rfl (by linarith) (by linarith)
        isClopen_univ] with h h7 g hg
      constructor
      · intro z hz
        by_cases hz1 : z = apexPt
        · rw [hz1, hp]
          exact hx
        obtain ⟨q, rfl⟩ : z ∈ range toFan := by
          rw [range_toFan]
          exact hz1
        rw [← hg]
        have h8 := (h7 g hg q).2.2.2.2.1 (le_of_lt hz)
        exact h3 _ (by linarith)
      · intro z hz
        by_cases hz1 : z = apexPt
        · rw [hz1, hp]
          exact hx
        obtain ⟨q, rfl⟩ : z ∈ range toFan := by
          rw [range_toFan]
          exact hz1
        obtain ⟨q, rfl⟩ := g.surjective q
        have h8 := (h7 g hg q).2.2.2.2.2 (le_of_lt hz)
        rw [hg, h.symm_apply_apply]
        exact h3 _ (by linarith)
    · obtain ⟨q, rfl⟩ : x ∈ range toFan := by
        rw [range_toFan]
        exact hx1
      exact control hj q hU hx
  refine Squeeze.compactOpenHomeoGroup_of_control (fun x U hU hx ↦ ?_) fun x U hU hx ↦ ?_
  all_goals
    obtain ⟨W, hW, h3⟩ := h2 x U hU hx
    refine ⟨W, hW, h3.mono fun h h4 ↦ ?_⟩
    obtain ⟨g, hg⟩ := h1 h
  · exact (h4 g hg).1
  · exact (h4 g hg).2

end TopologyByExample.OpenProblems.Resolved.KnasterFan
