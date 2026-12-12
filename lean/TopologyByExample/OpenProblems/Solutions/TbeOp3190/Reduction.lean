/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Code
public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Network
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# From a condensation to a good code

Let `f : C_p(X) → Y` be a continuous bijection onto a Hausdorff `σ`-compact space, `ℚ ⊆ X ⊆ ℝ`.

* Using the countable network of `C_p(X)`, `Y` has a countable family `O` of open sets separating
  its points in the Hausdorff sense (`exists_separating`).
* Each compact subset of `Y` is second countable: it embeds into the countable power of the
  Sierpiński space by `y ↦ (y ∈ O k)ₖ` (`secondCountable_of_isCompact`). Hence it is Polish, and
  by the Lusin–Souslin theorem the injective Borel map `y ↦ (y ∈ O k)ₖ` into the Cantor space
  sends `Y` onto a Borel set (`measurableSet_range_encode`).
* Each `f⁻¹(O k)` is a countable union of rational boxes; the countably many points involved
  together with the rationals are enumerated by `d`, and the boxes are rewritten as rational
  boxes of `ℝ^ℕ`. This gives a good code for `X` (`exists_good_code`).

These steps replace the paper's reduction to a second-countable target, its Borel injection of a
countable union of metrizable compacta onto a `σ`-compact metrizable space, and its use of
Kuratowski's extension theorem for Borel maps.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

section Separating

variable {Y : Type*} [TopologicalSpace Y]

/-- A family of sets separates the points of `Y` in the Hausdorff sense. -/
def Separating (O : ℕ → Set Y) : Prop :=
  ∀ y y', y ≠ y' → ∃ k k', y ∈ O k ∧ y' ∈ O k' ∧ Disjoint (O k) (O k')

/-- A Hausdorff continuous image of `C_p(X)` has a countable family of open sets separating its
points. -/
theorem exists_separating [T2Space Y] {X : Set ℝ} {f : CpSpace X → Y} (hf : Continuous f)
    (hs : Surjective f) : ∃ O : ℕ → Set Y, (∀ k, IsOpen (O k)) ∧ Separating O := by
  let J := Finset (ℚ × ℚ × ℚ × ℚ) × Finset (ℚ × ℚ × ℚ × ℚ)
  have key : ∀ j : J, ∃ V : Set Y × Set Y, IsOpen V.1 ∧ IsOpen V.2 ∧
      ((∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W') →
        Disjoint V.1 V.2 ∧ f '' net X j.1 ⊆ V.1 ∧ f '' net X j.2 ⊆ V.2) := by
    intro j
    by_cases h : ∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W'
    · obtain ⟨W, W', hW, hW', hd, h1, h2⟩ := h
      exact ⟨(W, W'), hW, hW', fun _ ↦ ⟨hd, h1, h2⟩⟩
    · exact ⟨(univ, univ), isOpen_univ, isOpen_univ, fun h' ↦ (h h').elim⟩
  choose V hV using key
  let Fam : J × Bool → Set Y := fun p ↦ if p.2 then (V p.1).1 else (V p.1).2
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (J × Bool)
  refine ⟨Fam ∘ φ, fun k ↦ ?_, fun y y' hne ↦ ?_⟩
  · simp only [comp_apply, Fam]
    split_ifs
    · exact (hV _).1
    · exact (hV _).2.1
  obtain ⟨W, W', hW, hW', hyW, hyW', hd⟩ := t2_separation hne
  obtain ⟨s, hys, hsW⟩ := exists_net_image hf hs hW hyW
  obtain ⟨s', hys', hsW'⟩ := exists_net_image hf hs hW' hyW'
  have hP := (hV (s, s')).2.2 ⟨W, W', hW, hW', hd, hsW, hsW'⟩
  obtain ⟨k, hk⟩ := hφ ((s, s'), true)
  obtain ⟨k', hk'⟩ := hφ ((s, s'), false)
  refine ⟨k, k', ?_, ?_, ?_⟩
  · simp only [comp_apply, hk, Fam, ite_true]
    exact hP.2.1 hys
  · simp only [comp_apply, hk', Fam, Bool.false_eq_true, ite_false]
    exact hP.2.2 hys'
  · simp only [comp_apply, hk, hk', Fam, ite_true, Bool.false_eq_true, ite_false]
    exact hP.1

/-- A compact subset of a space with a countable separating family of open sets is second
countable. -/
theorem secondCountable_of_isCompact {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) : SecondCountableTopology L := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  let Ψ : L → (ℕ → Prop) := fun y k ↦ (y : Y) ∈ O k
  have hΨ : Continuous Ψ := continuous_pi fun k ↦
    isOpen_iff_continuous_mem.mp ((hO k).preimage continuous_subtypeVal)
  have hinj : Injective Ψ := by
    intro y y' he
    by_contra hne
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' fun h ↦ hne (Subtype.ext h)
    have : (y' : Y) ∈ O k := by
      have := congrFun he k
      simp only [Ψ] at this
      exact this ▸ hk
    exact disjoint_left.mp hd this hk'
  have hopen (k : ℕ) : IsOpen {p : ℕ → Prop | p k} :=
    isOpen_iff_continuous_mem.mpr (continuous_apply k)
  have : T2Space (range Ψ) := by
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨_, y, rfl⟩ := a
    obtain ⟨_, y', rfl⟩ := b
    have hne : (y : Y) ≠ y' := fun h ↦ hab (by rw [Subtype.ext h])
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
    refine ⟨Subtype.val ⁻¹' {p | p k}, Subtype.val ⁻¹' {p | p k'},
      (hopen k).preimage continuous_subtypeVal, (hopen k').preimage continuous_subtypeVal,
      hk, hk', ?_⟩
    rw [disjoint_left]
    rintro ⟨_, z, rfl⟩ h1 h2
    exact disjoint_left.mp hd h1 h2
  have hemb : IsClosedEmbedding (rangeFactorization Ψ) :=
    (hΨ.subtype_mk _).isClosedEmbedding fun y y' he ↦ hinj (congrArg Subtype.val he)
  exact hemb.isEmbedding.secondCountableTopology

open Classical in
/-- The encoding of a point by its membership pattern in a sequence of sets. -/
def encode (O : ℕ → Set Y) (y : Y) : ℕ → Bool := fun k ↦ decide (y ∈ O k)

omit [TopologicalSpace Y] in
/-- The encoding by a separating family is injective. -/
theorem encode_injective {O : ℕ → Set Y} (hsep : Separating O) : Injective (encode O) := by
  intro y y' he
  by_contra hne
  obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
  classical
  have := congrFun he k
  simp only [encode, hk, decide_true] at this
  exact disjoint_left.mp hd (of_decide_eq_true this.symm) hk'

/-- The encoding of a compact set by a countable separating family of open sets is Borel. -/
theorem measurableSet_image_encode [T2Space Y] {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) :
    MeasurableSet (encode O '' L) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  have : SecondCountableTopology L := secondCountable_of_isCompact hO hsep hL
  have := TopologicalSpace.metrizableSpace_of_t3_secondCountable L
  let := TopologicalSpace.metrizableSpaceMetric L
  let : MeasurableSpace L := borel L
  have : BorelSpace L := ⟨rfl⟩
  have hmeas : Measurable (encode O ∘ Subtype.val : L → ℕ → Bool) := by
    refine measurable_pi_iff.mpr fun k ↦ measurable_to_countable' fun b ↦ ?_
    have ho : IsOpen (Subtype.val ⁻¹' O k : Set L) := (hO k).preimage continuous_subtypeVal
    cases b
    · convert ho.measurableSet.compl using 1
      ext y; simp [encode]
    · convert ho.measurableSet using 1
      ext y; simp [encode]
  have h := MeasurableSet.image_of_measurable_injOn MeasurableSet.univ hmeas
    ((encode_injective hsep).comp Subtype.val_injective).injOn
  rwa [image_univ, range_comp, Subtype.range_coe] at h

/-- The encoding of a `σ`-compact Hausdorff space by a countable separating family of open sets
has Borel range. -/
theorem measurableSet_range_encode [T2Space Y] [SigmaCompactSpace Y] {O : ℕ → Set Y}
    (hO : ∀ k, IsOpen (O k)) (hsep : Separating O) : MeasurableSet (range (encode O)) := by
  rw [← image_univ, ← iUnion_compactCovering, image_iUnion]
  exact MeasurableSet.iUnion fun n ↦
    measurableSet_image_encode hO hsep (isCompact_compactCovering Y n)

end Separating

section Code

variable {X : Set ℝ}

open Classical in
/-- The extension by zero of a continuous function on `X` to a function on `ℝ`. -/
def extend (h : CpSpace X) : ℝ → ℝ := fun t ↦ if ht : t ∈ X then h.val ⟨t, ht⟩ else 0

/-- The extension by zero is continuous on `X`. -/
theorem continuousOn_extend (h : CpSpace X) : ContinuousOn (extend h) X := by
  rw [continuousOn_iff_continuous_domRestrict]
  convert h.property using 1
  funext t
  simp [extend, t.property]

/-- The extension by zero agrees with the function on `X`. -/
theorem extend_of_mem (h : CpSpace X) {t : ℝ} (ht : t ∈ X) : extend h t = h.val ⟨t, ht⟩ := by
  simp [extend, ht]

/-- Every trace of `X` on points of `X` comes from a continuous function on `X`. -/
theorem exists_of_mem_traces {d : ℕ → ℝ} (hd : range d ⊆ X) {z : ℕ → ℝ}
    (hz : z ∈ traces X d) : ∃ h : CpSpace X, extend h ∘ d = z := by
  obtain ⟨g, hg, rfl⟩ := hz
  refine ⟨⟨X.domRestrict g, continuousOn_iff_continuous_domRestrict.mp hg⟩, ?_⟩
  funext n
  exact extend_of_mem (X := X) _ (hd ⟨n, rfl⟩)

/-- A condensation of `C_p(X)` onto a Hausdorff `σ`-compact space gives a good code `c` for `X`
with `ℚ ⊆ range c.d ⊆ X`. -/
theorem exists_good_code (hQX : range ((↑) : ℚ → ℝ) ⊆ X) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] [SigmaCompactSpace Y] {f : CpSpace X → Y} (hf : Continuous f)
    (hb : Bijective f) :
    ∃ c : Code, range c.d ⊆ X ∧ range ((↑) : ℚ → ℝ) ⊆ range c.d ∧ Good c X := by
  classical
  obtain ⟨O, hO, hsep⟩ := exists_separating hf hb.2
  have hcov (k : ℕ) := exists_countable_cbox_cover ((hO k).preimage hf)
  choose F hFc hF using hcov
  let D : Set ℝ := range ((↑) : ℚ → ℝ) ∪
    ⋃ k, ⋃ b ∈ F k, (fun t : X × ℚ × ℚ ↦ (t.1 : ℝ)) '' (b : Set (X × ℚ × ℚ))
  have hDc : D.Countable := (countable_range _).union (countable_iUnion fun k ↦
    (hFc k).biUnion fun b _ ↦ (b.finite_toSet.image _).countable)
  have hDX : D ⊆ X := by
    rintro x (hx | hx)
    · exact hQX hx
    · simp only [mem_iUnion, mem_image] at hx
      obtain ⟨_, _, _, t, _, rfl⟩ := hx
      exact t.1.property
  have hDne : D.Nonempty := ⟨0, Or.inl ⟨0, by simp⟩⟩
  obtain ⟨d, hd⟩ := hDc.exists_eq_range hDne
  let idx : ℝ → ℕ := invFun d
  have hidx {x : ℝ} (hx : x ∈ D) : d (idx x) = x := by
    rw [hd] at hx; exact invFun_eq hx
  have hpt {k : ℕ} {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
      (t.1 : ℝ) ∈ D :=
    Or.inr (mem_iUnion.mpr ⟨k, mem_biUnion hb ⟨t, ht, rfl⟩⟩)
  let tr : Finset (X × ℚ × ℚ) → Finset (ℕ × ℚ × ℚ) :=
    fun b ↦ b.image fun t ↦ (idx t.1, t.2.1, t.2.2)
  let c : Code := ⟨d, fun k ↦ tr '' F k, range (encode O), measurableSet_range_encode hO hsep⟩
  have hdX : range d ⊆ X := hd ▸ hDX
  -- Membership of a trace in the `k`-th set of the code.
  have hkey (h : CpSpace X) (k : ℕ) : extend h ∘ d ∈ c.set k ↔ f h ∈ O k := by
    have hval {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
        (extend h ∘ d) (idx t.1) = h.val t.1 := by
      simp only [comp_apply, hidx (hpt hb ht), extend_of_mem h t.1.property]
    change extend h ∘ d ∈ ⋃ b' ∈ tr '' F k, ratBox b' ↔ h ∈ f ⁻¹' O k
    rw [hF k]
    simp only [mem_iUnion, exists_prop, mem_image]
    constructor
    · rintro ⟨_, ⟨b, hb, rfl⟩, hz⟩
      refine ⟨b, hb, fun t ht ↦ ?_⟩
      have := hz _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
      rwa [hval hb ht] at this
    · rintro ⟨b, hb, hh⟩
      refine ⟨tr b, ⟨b, hb, rfl⟩, fun t' ht' ↦ ?_⟩
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp ht'
      rw [hval hb ht]
      exact hh t ht
  have henc (h : CpSpace X) : c.enc (extend h ∘ d) = encode O (f h) := by
    funext k
    simp only [Code.enc, encode, hkey h k]
  refine ⟨c, hdX, hd ▸ subset_union_left, ?_, ?_⟩
  · intro z₁ hz₁ z₂ hz₂ he
    obtain ⟨h₁, rfl⟩ := exists_of_mem_traces hdX hz₁
    obtain ⟨h₂, rfl⟩ := exists_of_mem_traces hdX hz₂
    rw [henc, henc] at he
    rw [hb.1 (encode_injective hsep he)]
  · apply subset_antisymm
    · rintro _ ⟨z, hz, rfl⟩
      obtain ⟨h, rfl⟩ := exists_of_mem_traces hdX hz
      exact ⟨f h, (henc h).symm⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨h, rfl⟩ := hb.2 y
      exact ⟨extend h ∘ d, ⟨extend h, continuousOn_extend h, rfl⟩, henc h⟩

end Code

end TopologyByExample.OpenProblems.Solutions.TbeOp3190
