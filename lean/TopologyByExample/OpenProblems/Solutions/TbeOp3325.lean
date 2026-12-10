/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# TBE-OP-3325: Non-compact, non-(connected locally connected) space with all `τ_f = t`

We prove `Opit2Ch01To17.GutevNoguraNonCompactNonLocConnAllSelectionTopologiesCoincide`
(Gutev–Nogura, Open Problems in Topology II, Ch. 17, Question 8, p. 165): there exists an infinite
Hausdorff space `(X, t)` with a continuous weak selection that is neither compact nor (connected
and locally connected), yet `selectionTopology f = t` for every continuous weak selection `f` on
`X`.

## Witness

Take `X := Bool × ℝ` (two disjoint copies of the real line) with the standard product topology `t`.
- `X` is infinite, Hausdorff, non-compact (continuous surjection `Prod.snd` onto `ℝ`), disconnected
  (`{false} × ℝ` is proper nonempty clopen), and admits the continuous lexicographic-minimum weak
  selection.
- For any continuous weak selection `f : X × X → X`, the strict relation
  `P = {(p, q) | p ≠ q ∧ f(p, q) = p}` is open in `X × X`, giving `t ≤ selectionTopology f`.
- Connectedness of `{(r, s) ∈ ℝ² | r < s}` and `ℝ²` forces `f` to agree with `min` or `max` on
  each copy `{b} × ℝ` and to have a constant winner between `{false} × ℝ` and `{true} × ℝ`. Thus
  every basic open set `{b} × (u, v)` is the intersection of two subbasic `selectionTopology f`-open
  rays, giving `selectionTopology f ≤ t` and hence `selectionTopology f = t`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3325

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology Filter

/-- The witness space: two disjoint copies of the real line. -/
abbrev TwoLines := Bool × ℝ

/-- The lexicographic-minimum weak selection on `Bool × ℝ`. -/
def lexSel (p : TwoLines × TwoLines) : TwoLines :=
  if p.1.1 = p.2.1 then (p.1.1, min p.1.2 p.2.2)
  else if p.1.1 = false then p.1
  else p.2

lemma lexSel_comm (x y : TwoLines) : lexSel (x, y) = lexSel (y, x) := by
  rcases x with ⟨b₁, r₁⟩
  rcases y with ⟨b₂, r₂⟩
  cases b₁ <;> cases b₂ <;> simp [lexSel, min_comm]

lemma lexSel_mem (x y : TwoLines) : lexSel (x, y) = x ∨ lexSel (x, y) = y := by
  rcases x with ⟨b₁, r₁⟩
  rcases y with ⟨b₂, r₂⟩
  cases b₁ <;> cases b₂ <;> simp only [lexSel, ↓reduceIte, Bool.false_eq_true, Prod.mk.injEq,
    true_and]
  · exact min_choice r₁ r₂
  · exact Or.inl trivial
  · exact Or.inr (by simp)
  · exact min_choice r₁ r₂

lemma continuous_lexSel : Continuous lexSel := by
  rw [continuous_iff_continuousAt]
  rintro ⟨⟨b₁, r₁⟩, ⟨b₂, r₂⟩⟩
  let S : Set (TwoLines × TwoLines) := {p | p.1.1 = b₁ ∧ p.2.1 = b₂}
  have hSo : IsOpen S :=
    (isOpen_discrete {b₁} |>.preimage (continuous_fst.comp continuous_fst)).inter
      (isOpen_discrete {b₂} |>.preimage (continuous_fst.comp continuous_snd))
  have hSmem : ((b₁, r₁), (b₂, r₂)) ∈ S := ⟨rfl, rfl⟩
  cases b₁ <;> cases b₂
  · refine ContinuousAt.congr (f := fun p : TwoLines × TwoLines ↦ (false, min p.1.2 p.2.2)) ?_ ?_
    · exact continuousAt_const.prodMk
        ((continuous_snd.comp continuous_fst).continuousAt.min
          (continuous_snd.comp continuous_snd).continuousAt)
    · refine mem_of_superset (hSo.mem_nhds hSmem) ?_
      rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
      change c₁ = false at h1; change c₂ = false at h2
      subst h1; subst h2; simp [lexSel]
  · refine ContinuousAt.congr (f := Prod.fst) continuous_fst.continuousAt ?_
    refine mem_of_superset (hSo.mem_nhds hSmem) ?_
    rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
    change c₁ = false at h1; change c₂ = true at h2
    subst h1; subst h2; simp [lexSel]
  · refine ContinuousAt.congr (f := Prod.snd) continuous_snd.continuousAt ?_
    refine mem_of_superset (hSo.mem_nhds hSmem) ?_
    rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
    change c₁ = true at h1; change c₂ = false at h2
    subst h1; subst h2; simp [lexSel]
  · refine ContinuousAt.congr (f := fun p : TwoLines × TwoLines ↦ (true, min p.1.2 p.2.2)) ?_ ?_
    · exact continuousAt_const.prodMk
        ((continuous_snd.comp continuous_fst).continuousAt.min
          (continuous_snd.comp continuous_snd).continuousAt)
    · refine mem_of_superset (hSo.mem_nhds hSmem) ?_
      rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
      change c₁ = true at h1; change c₂ = true at h2
      subst h1; subst h2; simp [lexSel]

lemma hasWeakSelection_twoLines : HasWeakSelection TwoLines :=
  ⟨lexSel, continuous_lexSel, lexSel_comm, lexSel_mem⟩

lemma not_compactSpace_twoLines : ¬ CompactSpace TwoLines := by
  intro hcomp
  have huniv : IsCompact (univ : Set ℝ) := by
    have himg : Prod.snd '' (univ : Set TwoLines) = (univ : Set ℝ) := by
      ext r; simp only [mem_image, mem_univ, true_and, iff_true]
      exact ⟨(false, r), rfl⟩
    rw [← himg]
    exact isCompact_univ.image continuous_snd
  exact NoncompactSpace.noncompact_univ huniv

lemma not_connectedSpace_twoLines : ¬ ConnectedSpace TwoLines := by
  intro hconn
  let A : Set TwoLines := {p | p.1 = false}
  have hAcl : IsClopen A := (isClopen_discrete {false}).preimage continuous_fst
  rcases isClopen_iff.mp hAcl with hempty | huniv
  · have hmem : (false, (0 : ℝ)) ∈ (∅ : Set TwoLines) := hempty ▸ rfl
    exact hmem
  · have hmem : (true, (0 : ℝ)) ∈ A := huniv.symm ▸ trivial
    exact Bool.noConfusion hmem

/-- For any continuous weak selection `f` on a Hausdorff space, the strict selection relation
`{(p, q) | p ≠ q ∧ f(p, q) = p}` is open in `X × X`. -/
lemma isOpen_strictSel {X : Type} [TopologicalSpace X] [T2Space X] (f : X × X → X)
    (hf : Continuous f) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    IsOpen {p : X × X | p.1 ≠ p.2 ∧ f p = p.1} := by
  rw [isOpen_prod_iff]
  rintro x y ⟨hne, hfx⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
  have hpre : IsOpen (f ⁻¹' U) := hUo.preimage hf
  have hxy : (x, y) ∈ f ⁻¹' U := by
    change f (x, y) ∈ U
    rw [hfx]
    exact hxU
  obtain ⟨U', V', hU'o, hV'o, hxU', hyV', hsub⟩ := isOpen_prod_iff.mp hpre x y hxy
  refine ⟨U ∩ U', V ∩ V', hUo.inter hU'o, hVo.inter hV'o, ⟨hxU, hxU'⟩, ⟨hyV, hyV'⟩, ?_⟩
  rintro ⟨u, v⟩ ⟨⟨huU, huU'⟩, ⟨hvV, hvV'⟩⟩
  have hne' : u ≠ v := fun heq ↦ Set.disjoint_left.mp hdisj huU (heq ▸ hvV)
  have hfU : f (u, v) ∈ U := hsub ⟨huU', hvV'⟩
  refine ⟨hne', ?_⟩
  rcases hmem u v with h | h
  · exact h
  · exact False.elim (Set.disjoint_left.mp hdisj (h ▸ hfU) hvV)

/-- On each copy `{b} × ℝ`, a continuous weak selection `f` agrees with either `<` or `>`. -/
lemma line_dichotomy (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y)
    (b : Bool) :
    (∀ r s : ℝ, r < s → f ((b, r), (b, s)) = (b, r)) ∨
    (∀ r s : ℝ, r < s → f ((b, r), (b, s)) = (b, s)) := by
  let P : Set (TwoLines × TwoLines) := {p | p.1 ≠ p.2 ∧ f p = p.1}
  have hPo : IsOpen P := isOpen_strictSel f hf hmem
  let g₁ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((b, p.1), (b, p.2))
  let g₂ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((b, p.2), (b, p.1))
  have hg₁ : Continuous g₁ :=
    (continuous_const.prodMk continuous_fst).prodMk (continuous_const.prodMk continuous_snd)
  have hg₂ : Continuous g₂ :=
    (continuous_const.prodMk continuous_snd).prodMk (continuous_const.prodMk continuous_fst)
  let U₁ : Set (ℝ × ℝ) := g₁ ⁻¹' P
  let U₂ : Set (ℝ × ℝ) := g₂ ⁻¹' P
  have hU₁ : IsOpen U₁ := hPo.preimage hg₁
  have hU₂ : IsOpen U₂ := hPo.preimage hg₂
  let D : Set (ℝ × ℝ) := {p | p.1 < p.2}
  have hDconv : Convex ℝ D := by
    intro p hp q hq a b ha hb hab
    change a * p.1 + b * q.1 < a * p.2 + b * q.2
    rcases eq_or_lt_of_le ha with rfl | hap
    · simp only [zero_mul, zero_add] at hab ⊢
      rw [hab, one_mul, one_mul]; exact hq
    · have h1 : a * p.1 < a * p.2 := mul_lt_mul_of_pos_left hp hap
      have h2 : b * q.1 ≤ b * q.2 := mul_le_mul_of_nonneg_left (le_of_lt hq) hb
      linarith
  have hDconn : IsPreconnected D := hDconv.isPreconnected
  have hcov : D ⊆ U₁ ∪ U₂ := by
    rintro ⟨r, s⟩ hrs
    have hne : (b, r) ≠ (b, s) := fun h ↦ ne_of_lt hrs (congrArg Prod.snd h)
    rcases hmem (b, r) (b, s) with h | h
    · exact Or.inl ⟨hne, h⟩
    · exact Or.inr ⟨hne.symm, (hcomm (b, s) (b, r)).trans h⟩
  have hdisj : Disjoint U₁ U₂ := by
    rw [Set.disjoint_left]
    rintro ⟨r, s⟩ ⟨hne, h1⟩ ⟨_, h2⟩
    exact hne (h1.symm.trans ((hcomm (b, r) (b, s)).trans h2))
  rcases hDconn.subset_or_subset hU₁ hU₂ hdisj hcov with hsub1 | hsub2
  · exact Or.inl fun r s hrs ↦ (hsub1 (a := (r, s)) hrs).2
  · exact Or.inr fun r s hrs ↦ (hcomm (b, r) (b, s)).trans (hsub2 (a := (r, s)) hrs).2

/-- Between `{false} × ℝ` and `{true} × ℝ`, one component beats the other uniformly. -/
lemma cross_dichotomy (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    (∀ r s : ℝ, f ((false, r), (true, s)) = (false, r)) ∨
    (∀ r s : ℝ, f ((false, r), (true, s)) = (true, s)) := by
  let P : Set (TwoLines × TwoLines) := {p | p.1 ≠ p.2 ∧ f p = p.1}
  have hPo : IsOpen P := isOpen_strictSel f hf hmem
  let g₁ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((false, p.1), (true, p.2))
  let g₂ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((true, p.2), (false, p.1))
  have hg₁ : Continuous g₁ :=
    (continuous_const.prodMk continuous_fst).prodMk (continuous_const.prodMk continuous_snd)
  have hg₂ : Continuous g₂ :=
    (continuous_const.prodMk continuous_snd).prodMk (continuous_const.prodMk continuous_fst)
  let U₁ : Set (ℝ × ℝ) := g₁ ⁻¹' P
  let U₂ : Set (ℝ × ℝ) := g₂ ⁻¹' P
  have hU₁ : IsOpen U₁ := hPo.preimage hg₁
  have hU₂ : IsOpen U₂ := hPo.preimage hg₂
  have hcov : (univ : Set (ℝ × ℝ)) ⊆ U₁ ∪ U₂ := by
    rintro ⟨r, s⟩ _
    have hne : (false, r) ≠ (true, s) := fun h ↦ Bool.false_ne_true (congrArg Prod.fst h)
    rcases hmem (false, r) (true, s) with h | h
    · exact Or.inl ⟨hne, h⟩
    · exact Or.inr ⟨hne.symm, (hcomm (true, s) (false, r)).trans h⟩
  have hdisj : Disjoint U₁ U₂ := by
    rw [Set.disjoint_left]
    rintro ⟨r, s⟩ ⟨hne, h1⟩ ⟨_, h2⟩
    exact hne (h1.symm.trans ((hcomm (false, r) (true, s)).trans h2))
  rcases isPreconnected_univ.subset_or_subset hU₁ hU₂ hdisj hcov with hsub1 | hsub2
  · exact Or.inl fun r s ↦ (hsub1 (mem_univ (r, s))).2
  · exact Or.inr fun r s ↦ (hcomm (false, r) (true, s)).trans (hsub2 (mem_univ (r, s))).2

/-- Every basic open rectangle `{b} × (u, v)` is open in `selectionTopology f`. -/
lemma isOpen_selTop_slice (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y)
    (b : Bool) (u v : ℝ) :
    @IsOpen TwoLines (selectionTopology f) ({p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v}) := by
  have hS1 : ∀ x : TwoLines,
      @IsOpen TwoLines (selectionTopology f) {y : TwoLines | y ≠ x ∧ f (y, x) = y} :=
    fun x ↦ TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)
  have hS2 : ∀ x : TwoLines,
      @IsOpen TwoLines (selectionTopology f) {y : TwoLines | y ≠ x ∧ f (x, y) = x} :=
    fun x ↦ TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨x, rfl⟩)
  have hcross :
      (∀ r s : ℝ, f ((b, r), (!b, s)) = (b, r)) ∨
      (∀ r s : ℝ, f ((b, r), (!b, s)) = (!b, s)) := by
    rcases cross_dichotomy f hf hcomm hmem with hc | hc
    · cases b
      · exact Or.inl hc
      · exact Or.inr fun r s ↦ (hcomm (true, r) (false, s)).trans (hc s r)
    · cases b
      · exact Or.inr hc
      · exact Or.inl fun r s ↦ (hcomm (true, r) (false, s)).trans (hc s r)
  rcases line_dichotomy f hf hcomm hmem b with hmin | hmax
  · have heq : {p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v} =
        {y : TwoLines | y ≠ (b, u) ∧ f ((b, u), y) = (b, u)} ∩
        {y : TwoLines | y ≠ (b, v) ∧ f (y, (b, v)) = y} := by
      ext ⟨c, r⟩
      simp only [mem_ofPred_eq, mem_inter_iff]
      constructor
      · rintro ⟨rfl, hur, hrv⟩
        refine ⟨⟨fun h ↦ ne_of_gt hur (congrArg Prod.snd h), hmin u r hur⟩,
          ⟨fun h ↦ ne_of_lt hrv (congrArg Prod.snd h), hmin r v hrv⟩⟩
      · rintro ⟨⟨hne1, hf1⟩, ⟨hne2, hf2⟩⟩
        by_cases hcb : c = b
        · subst hcb
          refine ⟨rfl, ?_, ?_⟩
          · rcases lt_trichotomy u r with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne1 rfl)
            · have h1 := (hcomm (c, u) (c, r)).trans (hmin r u hgt)
              exact False.elim (ne_of_lt hgt (congrArg Prod.snd (h1.symm.trans hf1)))
          · rcases lt_trichotomy r v with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne2 rfl)
            · have h2 := (hcomm (c, r) (c, v)).trans (hmin v r hgt)
              exact False.elim (ne_of_lt hgt (congrArg Prod.snd (h2.symm.trans hf2)))
        · have hce : c = !b := by cases b <;> cases c <;> first | rfl | exact False.elim (hcb rfl)
          subst hce
          rcases hcross with hb | hnb
          · have h2 := (hcomm (!b, r) (b, v)).trans (hb v r)
            have heq' := h2.symm.trans hf2
            exact False.elim (hcb (congrArg Prod.fst heq').symm)
          · have h1 := hnb u r
            have heq' := h1.symm.trans hf1
            exact False.elim (hcb (congrArg Prod.fst heq'))
    rw [heq]
    exact @IsOpen.inter TwoLines (selectionTopology f) _ _ (hS2 (b, u)) (hS1 (b, v))
  · have heq : {p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v} =
        {y : TwoLines | y ≠ (b, v) ∧ f ((b, v), y) = (b, v)} ∩
        {y : TwoLines | y ≠ (b, u) ∧ f (y, (b, u)) = y} := by
      ext ⟨c, r⟩
      simp only [mem_ofPred_eq, mem_inter_iff]
      constructor
      · rintro ⟨rfl, hur, hrv⟩
        refine ⟨⟨fun h ↦ ne_of_lt hrv (congrArg Prod.snd h),
            (hcomm (c, v) (c, r)).trans (hmax r v hrv)⟩,
          ⟨fun h ↦ ne_of_gt hur (congrArg Prod.snd h),
            (hcomm (c, r) (c, u)).trans (hmax u r hur)⟩⟩
      · rintro ⟨⟨hne1, hf1⟩, ⟨hne2, hf2⟩⟩
        by_cases hcb : c = b
        · subst hcb
          refine ⟨rfl, ?_, ?_⟩
          · rcases lt_trichotomy u r with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne2 rfl)
            · have h2 := hmax r u hgt
              exact False.elim (ne_of_gt hgt (congrArg Prod.snd (h2.symm.trans hf2)))
          · rcases lt_trichotomy r v with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne1 rfl)
            · have h1 := hmax v r hgt
              exact False.elim (ne_of_gt hgt (congrArg Prod.snd (h1.symm.trans hf1)))
        · have hce : c = !b := by cases b <;> cases c <;> first | rfl | exact False.elim (hcb rfl)
          subst hce
          rcases hcross with hb | hnb
          · have h2 := (hcomm (!b, r) (b, u)).trans (hb u r)
            have heq' := h2.symm.trans hf2
            exact False.elim (hcb (congrArg Prod.fst heq').symm)
          · have h1 := hnb v r
            have heq' := h1.symm.trans hf1
            exact False.elim (hcb (congrArg Prod.fst heq'))
    rw [heq]
    exact @IsOpen.inter TwoLines (selectionTopology f) _ _ (hS2 (b, v)) (hS1 (b, u))

lemma selectionTopology_eq (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    selectionTopology f = (inferInstance : TopologicalSpace TwoLines) := by
  apply le_antisymm
  · intro W hWo
    let : TopologicalSpace TwoLines := selectionTopology f
    rw [isOpen_iff_forall_mem_open]
    rintro ⟨b, r⟩ hbrW
    obtain ⟨U, V, _, hVo, hbU, hrV, hUVsub⟩ := isOpen_prod_iff.mp hWo b r hbrW
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hVo r hrV
    refine ⟨{p : TwoLines | p.1 = b ∧ r - ε < p.2 ∧ p.2 < r + ε}, ?_,
      isOpen_selTop_slice f hf hcomm hmem b (r - ε) (r + ε),
      ⟨rfl, by linarith, by linarith⟩⟩
    rintro ⟨c, s⟩ ⟨rfl, hs1, hs2⟩
    apply hUVsub ⟨hbU, hεsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · refine TopologicalSpace.le_generateFrom_iff_subset_isOpen.mpr ?_
    have hPo : IsOpen {p : TwoLines × TwoLines | p.1 ≠ p.2 ∧ f p = p.1} :=
      isOpen_strictSel f hf hmem
    rintro S (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · exact hPo.preimage (continuous_id.prodMk continuous_const)
    · have heq : {y : TwoLines | y ≠ x ∧ f (x, y) = x} =
          (fun y : TwoLines ↦ (x, y)) ⁻¹' {p : TwoLines × TwoLines | p.1 ≠ p.2 ∧ f p = p.1} := by
        ext y; simp [ne_comm]
      rw [heq]
      exact hPo.preimage (continuous_const.prodMk continuous_id)

/-- **TBE-OP-3325** is true: `Bool × ℝ` is an infinite Hausdorff space with a continuous weak
selection that is neither compact nor (connected and locally connected), yet `τ_f = t` for every
continuous weak selection `f`. -/
theorem proved : Opit2Ch01To17.GutevNoguraNonCompactNonLocConnAllSelectionTopologiesCoincide := by
  refine ⟨TwoLines, inferInstance, inferInstance, inferInstance, hasWeakSelection_twoLines,
    not_compactSpace_twoLines, fun h ↦ not_connectedSpace_twoLines h.1, ?_⟩
  exact fun f hf hcomm hmem ↦ selectionTopology_eq f hf hcomm hmem

end TopologyByExample.OpenProblems.Solutions.TbeOp3325
