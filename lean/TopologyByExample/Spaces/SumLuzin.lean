/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CondensedLuzin
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CountableDeletionGames
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.OmegaSelectionPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# A Luzin set with prescribed sums

Assume the continuum hypothesis. A recursion of length `ω₁` adjoins pairs of reals `x a` and `c a
- x a`, where `c` runs through the interval `[0, 5]`. The resulting Luzin set is Rothberger, and
its square maps continuously onto a set containing `[0, 5]` by addition, so the set is not
ω-Rothberger.

It is ω-Menger. Call a family of open sets good for a finite set `A` if one of its members
contains `A` even after finitely many further pairs have been adjoined, one at a time, with
arbitrary sums in `[0, 5]` and generic first points in prescribed intervals. By compactness of the
interval of sums each open ω-cover has finite subfamilies which are good for one set `A` and one
list of intervals. So there is a choice of finite subfamilies whose union is good for all finite
subsets of a countable stage, and the recursion preserves this.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SumLuzin

/-- The possible sums. -/
abbrev Sums : Set ℝ := Icc 0 5

/-- A family of sets is good for a set and a list of intervals if one can adjoin small intervals
inside the given ones and their reflections in any sums, and still stay inside a member of the
family. -/
def Good (𝓤 : Set (Set ℝ)) : List (Set ℝ) → Set ℝ → Prop
  | [], W => ∃ u ∈ 𝓤, W ⊆ u
  | s :: l, W => ∀ c ∈ Sums, ∃ t ⊆ s, IsOpen t ∧ t.Nonempty ∧ Good 𝓤 l (W ∪ (t ∪ (c - ·) ⁻¹' t))

theorem Good.mono {𝓤 𝓥 : Set (Set ℝ)} (h : 𝓤 ⊆ 𝓥) {l : List (Set ℝ)} {W W' : Set ℝ} (hw : W' ⊆ W)
    (hg : Good 𝓤 l W) : Good 𝓥 l W' := by
  induction l generalizing W W' with
  | nil =>
    obtain ⟨u, hu, hs⟩ := hg
    exact ⟨u, h hu, hw.trans hs⟩
  | cons s l ih =>
    intro c hc
    obtain ⟨t, hts, ho, hn, hg⟩ := hg c hc
    exact ⟨t, hts, ho, hn, ih (union_subset_union_left _ hw) hg⟩

/-- The rational intervals used in lists. -/
abbrev Basic : Set (Set ℝ) := countableBasis ℝ

/-- Finite sets are good for all lists. -/
def Persist (𝓤 : Set (Set ℝ)) (S : Set ℝ) : Prop :=
  ∀ A ⊆ S, A.Finite → ∀ l : List Basic, Good 𝓤 (l.map Subtype.val) A

/-- By compactness of the set of sums, each open ω-cover has a good finite subfamily. -/
theorem exists_finite_good {L : Set ℝ} (hL : ∀ c ∈ Sums, ∀ s : Basic, ∃ a ∈ L ∩ s, c - a ∈ L)
    {𝓤 : Set (Set ℝ)} (ho : ∀ u ∈ 𝓤, IsOpen u) (hc : ∀ A ⊆ L, A.Finite → ∃ u ∈ 𝓤, A ⊆ u)
    (l : List Basic) {A : Set ℝ} (hA : A ⊆ L) (hf : A.Finite) :
    ∃ 𝓕 ⊆ 𝓤, 𝓕.Finite ∧ ∃ W, IsOpen W ∧ A ⊆ W ∧ Good 𝓕 (l.map Subtype.val) W := by
  induction l generalizing A with
  | nil =>
    obtain ⟨u, hu, hs⟩ := hc A hA hf
    exact ⟨{u}, by simpa, finite_singleton u, u, ho u hu, hs, u, rfl, subset_rfl⟩
  | cons s l ih =>
    have key : ∀ c ∈ Sums, ∃ 𝓕 ⊆ 𝓤, 𝓕.Finite ∧ ∃ W, IsOpen W ∧ A ⊆ W ∧ ∃ t ⊆ s.val,
        IsOpen t ∧ t.Nonempty ∧ ∃ N ∈ 𝓝 c, ∀ c' ∈ N,
          Good 𝓕 (l.map Subtype.val) (W ∪ (t ∪ (c' - ·) ⁻¹' t)) := by
      intro c hc
      obtain ⟨a, ⟨ha, has⟩, hb⟩ := hL c hc s
      obtain ⟨𝓕, h𝓕, hfin, W, hW, hAW, hg⟩ := ih (A := insert a (insert (c - a) A))
        (insert_subset ha (insert_subset hb hA)) ((hf.insert _).insert _)
      have hso : IsOpen s.val := isOpen_of_mem_countableBasis s.property
      have haW : a ∈ W := hAW (by simp)
      have hbW : c - a ∈ W := hAW (by simp)
      obtain ⟨ε, hε, hεW⟩ := Metric.isOpen_iff.mp hW _ hbW
      have hn : s.val ∩ W ∩ Metric.ball a (ε / 2) ∈ 𝓝 a :=
        inter_mem ((hso.inter hW).mem_nhds ⟨has, haW⟩) (Metric.ball_mem_nhds a (half_pos hε))
      refine ⟨𝓕, h𝓕, hfin, W, hW, ((subset_insert _ _).trans (subset_insert _ _)).trans hAW,
        s.val ∩ W ∩ Metric.ball a (ε / 2), fun x hx ↦ hx.1.1,
        (hso.inter hW).inter Metric.isOpen_ball, ⟨a, mem_of_mem_nhds hn⟩,
        Metric.ball c (ε / 2), Metric.ball_mem_nhds c (half_pos hε), fun c' hc' ↦ ?_⟩
      refine hg.mono subset_rfl (union_subset subset_rfl (union_subset (fun x hx ↦ hx.1.2) ?_))
      intro x hx
      refine hεW ?_
      have h1 : |c' - x - a| < ε / 2 := by
        have : c' - x ∈ Metric.ball a (ε / 2) := hx.2
        rwa [Metric.mem_ball, Real.dist_eq] at this
      have h2 : |c' - c| < ε / 2 := by rwa [Metric.mem_ball, Real.dist_eq] at hc'
      rw [Metric.mem_ball, Real.dist_eq]
      rw [abs_lt] at *
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    choose! 𝓕 h𝓕 hfin W hW hAW t hts hto htn N hN hg using key
    obtain ⟨F, hF, hcov⟩ := isCompact_Icc.elim_nhds_subcover N hN
    refine ⟨⋃ c ∈ F, 𝓕 c, iUnion₂_subset fun c hc ↦ h𝓕 c (hF c hc),
      F.finite_toSet.biUnion fun c hc ↦ hfin c (hF c hc), ⋂ c ∈ F, W c,
      isOpen_biInter_finset fun c hc ↦ hW c (hF c hc),
      subset_iInter₂ fun c hc ↦ hAW c (hF c hc), fun c' hc' ↦ ?_⟩
    obtain ⟨c, hc, hcN⟩ := mem_iUnion₂.mp (hcov hc')
    exact ⟨t c, hts c (hF c hc), hto c (hF c hc), htn c (hF c hc),
      (hg c (hF c hc) c' hcN).mono (subset_biUnion_of_mem (u := 𝓕) hc)
        (union_subset_union_left _ (biInter_subset_of_mem hc))⟩

/-- Reflection preserves meagre sets. -/
private theorem isMeagre_reflect {M : Set ℝ} (hM : IsMeagre M) (c : ℝ) :
    IsMeagre ((c - ·) ⁻¹' M) :=
  hM.preimage_of_isOpenMap (continuous_const.sub continuous_id) (Homeomorph.subLeft c).isOpenMap

/-- A generic point can be adjoined together with its reflection. -/
theorem exists_point {S : Set ℝ} (hS : S.Countable) {ι : Type*} [Countable ι]
    (𝓤 : ι → Set (Set ℝ)) {M : Set ℝ} (hM : IsMeagre M) {c : ℝ} (hc : c ∈ Sums) (s : Basic) :
    ∃ x ∈ s.val, x ∉ M ∧ c - x ∉ M ∧
      ∀ i, Persist (𝓤 i) S → Persist (𝓤 i) (S ∪ {x, c - x}) := by
  let T : Set (Set ℝ) := {A | A.Finite ∧ A ⊆ S}
  have : Countable T := (countable_ofPred_finite_subset hS).to_subtype
  have : Countable Basic := (countable_countableBasis ℝ).to_subtype
  let J := {j : ι × T × List Basic // Persist (𝓤 j.1) S}
  let D (j : J) : Set ℝ := ⋃₀ {t | IsOpen t ∧
    Good (𝓤 j.val.1) (j.val.2.2.map Subtype.val) (j.val.2.1.val ∪ (t ∪ (c - ·) ⁻¹' t))}
  have hDo (j : J) : IsOpen (D j) := isOpen_sUnion fun t ht ↦ ht.1
  have hDd (j : J) : Dense (D j) := (isBasis_countableBasis ℝ).dense_iff.mpr fun u hu _ ↦ by
    obtain ⟨t, htu, hto, ⟨x, hx⟩, hg⟩ :=
      j.property _ j.val.2.1.property.2 j.val.2.1.property.1 (⟨u, hu⟩ :: j.val.2.2) c hc
    exact ⟨x, htu hx, t, ⟨hto, hg⟩, hx⟩
  have hm : IsMeagre (M ∪ (c - ·) ⁻¹' M ∪ ⋃ j, (D j)ᶜ) :=
    (hM.union (isMeagre_reflect hM c)).union (isMeagre_iUnion fun j ↦
      (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hDo j, hDd j⟩).2.isMeagre)
  have hne : ¬s.val ⊆ M ∪ (c - ·) ⁻¹' M ∪ ⋃ j, (D j)ᶜ := fun h ↦
    not_isMeagre_of_isOpen (isOpen_of_mem_countableBasis s.property)
      (nonempty_of_mem_countableBasis s.property) (hm.mono h)
  obtain ⟨x, hxs, hx⟩ := not_subset.mp hne
  simp only [mem_union, not_or, mem_iUnion, not_exists, mem_compl_iff, not_not] at hx
  refine ⟨x, hxs, hx.1.1, hx.1.2, fun i hi A hA hf l ↦ ?_⟩
  obtain ⟨t, ⟨-, hg⟩, hxt⟩ :=
    hx.2 ⟨(i, ⟨A ∩ S, hf.subset inter_subset_left, inter_subset_right⟩, l), hi⟩
  refine hg.mono subset_rfl fun y hy ↦ ?_
  rcases hA hy with h | rfl | rfl
  · exact Or.inl ⟨hy, h⟩
  · exact Or.inr (Or.inl hxt)
  · refine Or.inr (Or.inr ?_)
    simpa using hxt

/-- The parameters of the recursion. -/
structure Data where
  /-- The closed nowhere dense sets to avoid. -/
  avoid : OmegaOne → ClosedNowhereDense ℝ
  /-- The sequences of open covers. -/
  cover : OmegaOne → LuzinGeneric.OpenSequences ℝ
  /-- The sums and the intervals. -/
  target : OmegaOne → Sums × Basic

variable (P : Data)

/-- The points which a partial recursion adjoins before a stage. -/
def before (x : OmegaOne → ℝ) (a : OmegaOne) : Set ℝ :=
  ⋃ b ∈ Iio a, {x b, (P.target b).1 - x b}

/-- The union of the first members of the covers up to given bounds. -/
def chosen (V : LuzinGeneric.OpenSequences ℝ) (k : ℕ → ℕ) : Set (Set ℝ) :=
  {u | ∃ n, ∃ j ≤ k n, u = V n j}

open scoped Classical in
/-- Bounds for the covers whose first members are good for a set, when possible. -/
def bounds (V : LuzinGeneric.OpenSequences ℝ) (S : Set ℝ) : ℕ → ℕ :=
  if h : ∃ k, Persist (chosen V k) S then h.choose else 0

/-- The family chosen at a stage. -/
def family (x : OmegaOne → ℝ) (a : OmegaOne) : Set (Set ℝ) :=
  chosen (P.cover a) (bounds (P.cover a) (before P x a))

/-- The property required of the point adjoined at a stage. -/
def Spec (x : OmegaOne → ℝ) (a : OmegaOne) (y : ℝ) : Prop :=
  y ∈ (P.target a).2.val ∧
    (∀ z ∈ ({y, (P.target a).1 - y} : Set ℝ), z ∉ before P x a ∧ ∀ b ≤ a, z ∉ (P.avoid b).val) ∧
    ∀ b ≤ a, Persist (family P x b) (before P x a) →
      Persist (family P x b) (before P x a ∪ {y, (P.target a).1 - y})

theorem countable_before (x : OmegaOne → ℝ) (a : OmegaOne) : (before P x a).Countable :=
  (OmegaOne.countable_Iio a).biUnion fun _ _ ↦ (countable_singleton _).insert _

theorem exists_spec (x : OmegaOne → ℝ) (a : OmegaOne) : ∃ y, Spec P x a y := by
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  obtain ⟨y, hy, h1, h2, h3⟩ := exists_point (countable_before P x a)
    (fun b : Iic a ↦ family P x b)
    ((LuzinCH.isMeagre_of_countable (countable_before P x a)).union
      (isMeagre_iUnion fun b : Iic a ↦ (P.avoid b).property.2.isMeagre))
    (P.target a).1.property (P.target a).2
  simp only [mem_union, not_or, mem_iUnion, not_exists] at h1 h2
  refine ⟨y, hy, ?_, fun b hb ↦ h3 ⟨b, hb⟩⟩
  rintro z (rfl | rfl)
  · exact ⟨h1.1, fun b hb ↦ h1.2 ⟨b, hb⟩⟩
  · exact ⟨h2.1, fun b hb ↦ h2.2 ⟨b, hb⟩⟩

theorem before_congr {x y : OmegaOne → ℝ} {a : OmegaOne} (h : ∀ b < a, x b = y b) :
    before P x a = before P y a :=
  iUnion₂_congr fun b hb ↦ by rw [h b hb]

theorem spec_congr {x y : OmegaOne → ℝ} {a : OmegaOne} (h : ∀ b < a, x b = y b) (z : ℝ) :
    Spec P x a z ↔ Spec P y a z := by
  have hf (b : OmegaOne) (hb : b ≤ a) : family P x b = family P y b := by
    rw [family, family, before_congr P fun d hd ↦ h d (hd.trans_le hb)]
  simp only [Spec, before_congr P h]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun b hb ↦ ?_
  rw [hf b hb]

open scoped Classical in
/-- The recursively chosen points. -/
def point : OmegaOne → ℝ :=
  wellFounded_lt.fix fun a old ↦
    (exists_spec P (fun b ↦ if h : b < a then old b h else 0) a).choose

theorem point_spec (a : OmegaOne) : Spec P (point P) a (point P a) := by
  classical
  have h := (exists_spec P (fun b ↦ if _ : b < a then point P b else 0) a).choose_spec
  rw [spec_congr P (y := point P) fun b hb ↦ dite_eq_left hb] at h
  convert h using 1
  rw [point, WellFounded.fix_eq]

/-- The set of all adjoined points. -/
def carrier : Set ℝ := ⋃ a, {point P a, (P.target a).1 - point P a}

theorem before_subset (a : OmegaOne) : before P (point P) a ⊆ carrier P :=
  iUnion₂_subset fun b _ ↦ subset_iUnion (fun b ↦ {point P b, (P.target b).1 - point P b}) b

/-- A family which is good at the stage where it is chosen remains good. -/
theorem persist_before {b : OmegaOne}
    (hb : Persist (family P (point P) b) (before P (point P) b)) (a : OmegaOne) (hba : b ≤ a) :
    Persist (family P (point P) b) (before P (point P) a) := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    intro A hA hf l
    -- a finite set was already present after an earlier stage
    have : A ⊆ before P (point P) b ∨ ∃ d < a, b ≤ d ∧
        A ⊆ before P (point P) d ∪ {point P d, (P.target d).1 - point P d} := by
      induction A, hf using Set.Finite.induction_on with
      | empty => exact Or.inl (empty_subset _)
      | @insert y A _ _ ihA =>
        obtain ⟨e, he, hye⟩ := mem_iUnion₂.mp (hA (mem_insert _ _))
        have hstep {d d' : OmegaOne} (h : d < d') :
            before P (point P) d ∪ {point P d, (P.target d).1 - point P d} ⊆
              before P (point P) d' :=
          union_subset (biUnion_subset_biUnion_left (Iio_subset_Iio h.le))
            (subset_biUnion_of_mem (u := fun d ↦ {point P d, (P.target d).1 - point P d}) h)
        have hmono {d d' : OmegaOne} (h : d ≤ d') :
            before P (point P) d ⊆ before P (point P) d' :=
          biUnion_subset_biUnion_left (Iio_subset_Iio h)
        rcases lt_or_ge e b with heb | heb
        · rcases ihA ((subset_insert _ _).trans hA) with h | ⟨d, hd, hbd, h⟩
          · exact Or.inl (insert_subset (mem_iUnion₂.mpr ⟨e, heb, hye⟩) h)
          · exact Or.inr ⟨d, hd, hbd,
              insert_subset (Or.inl (mem_iUnion₂.mpr ⟨e, heb.trans_le hbd, hye⟩)) h⟩
        · right
          rcases ihA ((subset_insert _ _).trans hA) with h | ⟨d, hd, hbd, h⟩
          · exact ⟨e, he, heb, insert_subset (Or.inr hye) fun z hz ↦ Or.inl (hmono heb (h hz))⟩
          · rcases lt_trichotomy d e with hde | rfl | hde
            · exact ⟨e, he, heb,
                insert_subset (Or.inr hye) fun z hz ↦ Or.inl (hstep hde (h hz))⟩
            · exact ⟨d, hd, hbd, insert_subset (Or.inr hye) h⟩
            · exact ⟨d, hd, hbd, insert_subset (Or.inl (mem_iUnion₂.mpr ⟨e, hde, hye⟩)) h⟩
    rcases this with h | ⟨d, hd, hbd, h⟩
    · exact hb A h hf l
    · exact (point_spec P d).2.2 b hbd (ih d hd hbd) A h hf l

theorem persist_carrier {b : OmegaOne}
    (hb : Persist (family P (point P) b) (before P (point P) b)) {A : Set ℝ}
    (hA : A ⊆ carrier P) (hf : A.Finite) : ∃ u ∈ family P (point P) b, A ⊆ u := by
  have : ∃ a, b ≤ a ∧ A ⊆ before P (point P) a := by
    induction A, hf using Set.Finite.induction_on with
    | empty => exact ⟨b, le_rfl, empty_subset _⟩
    | @insert y A _ _ ih =>
      obtain ⟨a, hba, ha⟩ := ih ((subset_insert _ _).trans hA)
      obtain ⟨e, he⟩ := mem_iUnion.mp (hA (mem_insert _ _))
      obtain ⟨d, hd⟩ := exists_gt (max a e)
      exact ⟨d, hba.trans ((le_max_left _ _).trans hd.le),
        insert_subset (mem_iUnion₂.mpr ⟨e, (le_max_right _ _).trans_lt hd, he⟩)
          (ha.trans (biUnion_subset_biUnion_left
            (Iio_subset_Iio ((le_max_left _ _).trans hd.le))))⟩
  obtain ⟨a, hba, ha⟩ := this
  exact persist_before P hb a hba A ha hf []

/-- All parameters occur. -/
structure Full (P : Data) : Prop where
  /-- All closed nowhere dense sets occur. -/
  avoid : Function.Surjective P.avoid
  /-- All sequences of open families occur. -/
  cover : Function.Surjective P.cover
  /-- All sums and intervals occur. -/
  target : Function.Surjective P.target

theorem exists_full (hCH : continuum.{0} = aleph 1) : ∃ P, Full P := by
  obtain ⟨F, hF⟩ := LuzinCH.exists_enumeration (X := ℝ) hCH
  obtain ⟨V, hV⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := ℝ) hCH
  have : Countable Basic := (countable_countableBasis ℝ).to_subtype
  have hs : (0 : ℝ) ∈ Sums := ⟨le_rfl, by norm_num⟩
  have : Nonempty (Sums × Basic) := by
    obtain ⟨u, hu, -⟩ :=
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open (mem_univ 0) isOpen_univ
    exact ⟨⟨0, hs⟩, u, hu⟩
  have hc : #(Sums × Basic) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH, mk_prod, lift_id, lift_id]
    calc #Sums * #Basic ≤ 𝔠 * 𝔠 := mul_le_mul' ((mk_set_le _).trans mk_real.le)
          (mk_le_aleph0.trans aleph0_le_continuum)
      _ = 𝔠 := continuum_mul_self
  obtain ⟨e⟩ := hc
  exact ⟨⟨F, V, Function.invFun e⟩, hF, hV,
    (Function.leftInverse_invFun e.injective).surjective⟩

variable {P} (hP : Full P)

theorem mem_before {a b : OmegaOne} (h : b < a) {z : ℝ}
    (hz : z ∈ ({point P b, (P.target b).1 - point P b} : Set ℝ)) : z ∈ before P (point P) a :=
  mem_iUnion₂.mpr ⟨b, h, hz⟩

theorem point_injective : Function.Injective (point P) := by
  have (a b : OmegaOne) (h : b < a) : point P a ≠ point P b := fun he ↦
    ((point_spec P a).2.1 _ (Or.inl rfl)).1 (he ▸ mem_before h (Or.inl rfl))
  intro a b h
  rcases lt_trichotomy a b with hab | hab | hab
  · exact (this b a hab h.symm).elim
  · exact hab
  · exact (this a b hab h).elim

include hP

/-- The set contains a point of each interval together with its reflection in each sum. -/
theorem exists_pair (c : ℝ) (hc : c ∈ Sums) (s : Basic) :
    ∃ a ∈ carrier P ∩ s, c - a ∈ carrier P := by
  obtain ⟨a, ha⟩ := hP.target (⟨c, hc⟩, s)
  have hs := (point_spec P a).1
  rw [ha] at hs
  refine ⟨point P a, ⟨mem_iUnion.mpr ⟨a, Or.inl rfl⟩, hs⟩, mem_iUnion.mpr ⟨a, Or.inr ?_⟩⟩
  rw [ha]
  rfl

/-- The set meets each interval in an uncountable set. -/
theorem not_countable_inter (s : Basic) : ¬(carrier P ∩ s).Countable := by
  intro h
  choose a ha using fun c : Sums ↦ hP.target (c, s)
  have hi : Function.Injective fun c ↦ point P (a c) := fun c d hcd ↦ by
    have := congrArg P.target (point_injective hcd)
    rw [ha, ha] at this
    exact congrArg Prod.fst this
  have hr : range (fun c ↦ point P (a c)) ⊆ carrier P ∩ s := by
    rintro _ ⟨c, rfl⟩
    refine ⟨mem_iUnion.mpr ⟨a c, Or.inl rfl⟩, ?_⟩
    have := (point_spec P (a c)).1
    rwa [ha] at this
  have : (Sums).Countable := by
    have := (h.mono hr).preimage_of_injOn (f := fun c ↦ point P (a c)) hi.injOn
    rwa [preimage_range, countable_univ_iff] at this
  exact (Cardinal.Real.Icc_countable_iff.mp this).not_gt (by norm_num)

/-- The set is a Luzin set. -/
theorem isLuzinSet : IsLuzinSet (carrier P) := by
  refine ⟨fun h ↦ ?_, fun M hM ↦ ?_⟩
  · obtain ⟨u, hu, -⟩ :=
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open (mem_univ 0) isOpen_univ
    exact not_countable_inter hP ⟨u, hu⟩ (h.mono inter_subset_left)
  have key (N : ClosedNowhereDense ℝ) : (carrier P ∩ N.val).Countable := by
    obtain ⟨b, rfl⟩ := hP.avoid N
    refine (countable_before P (point P) b).mono fun z ⟨hz, hzN⟩ ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp hz
    exact mem_before (lt_of_not_ge fun hba ↦ ((point_spec P a).2.1 z ha).2 b hba hzN) ha
  obtain ⟨S, hS, hSc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  refine (hSc.biUnion fun N hN ↦ key ⟨closure N, isClosed_closure, (hS N hN).closure⟩).mono ?_
  rintro z ⟨hz, hzM⟩
  obtain ⟨N, hNS, hzN⟩ := hcover hzM
  exact mem_iUnion₂.mpr ⟨N, hNS, hz, subset_closure hzN⟩

/-- Every point is a condensation point. -/
theorem condensedPart_carrier : condensedPart (carrier P) = carrier P := by
  refine condensedPart_subset.antisymm fun x hx ↦ ⟨hx, fun U hU h ↦ ?_⟩
  obtain ⟨s, hs, -, hsU⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.mp hU
  exact not_countable_inter hP ⟨s, hs⟩ (h.mono (inter_subset_inter_right _ hsU))

open CoverGames SelectionPrinciples

/-- The set is ω-Menger. -/
theorem omegaMenger : Wins .omega .fin .sequence (carrier P) := by
  have main (U : ℕ → Set (Set (carrier P))) (hU : ∀ n, Legal .omega (U n)) :
      ∃ F : ℕ → Set (Set (carrier P)), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧
        Covers .omega (⋃ n, F n) := by
    choose W hW hWc using fun n ↦ exists_omegaCover_enumeration (legal_omega (hU n)).1
      (legal_omega (hU n)).2
    choose V hV hVW using fun n j ↦ isOpen_induced_iff.mp ((hU n).2.1 _ (hW n j))
    obtain ⟨b, hb⟩ := hP.cover fun n j ↦ ⟨V n j, hV n j⟩
    have hcov (n : ℕ) (A : Set ℝ) (hA : A ⊆ carrier P) (hf : A.Finite) :
        ∃ u ∈ range (V n), A ⊆ u := by
      have hf' : (Subtype.val ⁻¹' A : Set (carrier P)).Finite :=
        hf.preimage Subtype.val_injective.injOn
      obtain ⟨j, hj⟩ := hWc n hf'.toFinset
      refine ⟨V n j, mem_range_self j, fun x hx ↦ ?_⟩
      have : (⟨x, hA hx⟩ : carrier P) ∈ W n j := hj (by simpa using hx)
      rwa [← hVW n j] at this
    let S := before P (point P) b
    have : Countable {A : Set ℝ | A.Finite ∧ A ⊆ S} :=
      (countable_ofPred_finite_subset (countable_before P (point P) b)).to_subtype
    have : Countable Basic := (countable_countableBasis ℝ).to_subtype
    have : Nonempty ({A : Set ℝ | A.Finite ∧ A ⊆ S} × List Basic) :=
      ⟨⟨∅, finite_empty, empty_subset _⟩, []⟩
    obtain ⟨e, he⟩ := exists_surjective_nat ({A : Set ℝ | A.Finite ∧ A ⊆ S} × List Basic)
    have hk (n : ℕ) : ∃ k, Good (V n '' Iic k) ((e n).2.map Subtype.val) (e n).1.val := by
      obtain ⟨𝓕, h𝓕, hf, w, -, hAw, hg⟩ := exists_finite_good (exists_pair hP)
        (forall_mem_range.mpr (hV n)) (hcov n) (e n).2
        ((e n).1.property.2.trans (before_subset P b)) (e n).1.property.1
      have : Finite 𝓕 := hf.to_subtype
      choose g hg' using fun u : 𝓕 ↦ h𝓕 u.property
      obtain ⟨k, hk⟩ := (finite_range g).bddAbove
      have hsub : 𝓕 ⊆ V n '' Iic k := fun u hu ↦
        ⟨g ⟨u, hu⟩, hk (mem_range_self _), hg' ⟨u, hu⟩⟩
      exact ⟨k, hg.mono hsub hAw⟩
    choose k hk using hk
    have hex : ∃ k, Persist (chosen (P.cover b) k) S := by
      refine ⟨k, fun A hA hf l ↦ ?_⟩
      obtain ⟨n, hn⟩ := he (⟨A, hf, hA⟩, l)
      have := hk n
      rw [hn] at this
      refine this.mono ?_ subset_rfl
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨n, j, hj, by rw [hb]; rfl⟩
    have hp : Persist (family P (point P) b) S := by
      rw [family, bounds, dite_eq_left hex]
      exact hex.choose_spec
    refine ⟨fun n ↦ W n '' Iic (bounds (P.cover b) S n), fun n ↦
      ⟨image_subset_iff.mpr fun j _ ↦ hW n j, (finite_Iic _).image _⟩, fun A hA ↦ ?_⟩
    obtain ⟨u, ⟨n, j, hj, rfl⟩, hu⟩ := persist_carrier P hp
      (A := Subtype.val '' A) (by rintro _ ⟨x, -, rfl⟩; exact x.property) (hA.image _)
    refine ⟨W n j, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hj⟩, fun x hx ↦ ?_⟩
    have := hu (mem_image_of_mem _ hx)
    rw [hb] at this
    rw [← hVW n j]
    exact this
  choose! F hF using main
  refine ⟨F, fun U V n h ↦ ?_, hF⟩
  exact congrArg (fun Z ↦ F Z n) (funext fun i ↦ h i trivial)

/-- No space with a continuous map onto the set is ω-Rothberger. -/
theorem not_omegaRothberger {X : Type*} [TopologicalSpace X] {g : X → carrier P}
    (hg : Continuous g) (hs : Function.Surjective g) : ¬Wins .omega .one .sequence X := by
  intro h
  refine not_rothberger_of_interval (X := Fin 2 → X) (f := fun v ↦ (g (v 0)).val + (g (v 1)).val)
    (by fun_prop) (fun c hc ↦ ?_) (rothberger_of_omega (h.omega_power (Fin 2)))
  obtain ⟨u, hu, -⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (mem_univ 0) isOpen_univ
  obtain ⟨a, ha, hb⟩ := exists_pair hP c hc ⟨u, hu⟩
  obtain ⟨x, hx⟩ := hs ⟨a, ha.1⟩
  obtain ⟨y, hy⟩ := hs ⟨c - a, hb⟩
  exact ⟨![x, y], by simp [hx, hy]⟩

omit hP in
/-- Luzin sets of reals are Rothberger. -/
theorem _root_.TopologyByExample.IsLuzinSet.rothberger {L : Set ℝ} (hL : IsLuzinSet L) :
    Wins .point .one .sequence L := by
  classical
  have : Nonempty L := by
    by_contra h
    have := not_nonempty_iff.mp h
    exact hL.not_countable_type inferInstance
  apply of_choices
  intro U hu
  obtain ⟨d, hd⟩ := exists_dense_seq L
  choose f hf hmem using fun n x ↦ pick x _ (hu n)
  let V := ⋃ n, f (2 * n) (d n)
  have ho : IsOpen V := isOpen_iUnion fun n ↦ (hu _).2.1 _ (hf _ _)
  have hv : Dense V := (show Dense (range d) from hd).mono <| by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, hmem _ _⟩
  have hc := hL.countable_of_isMeagre
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hv⟩).2.isMeagre
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hc
  refine ⟨fun n ↦ f n (if n % 2 = 0 then d (n / 2) else g (n / 2)), fun n ↦ hf n _, fun x ↦ ?_⟩
  by_cases hx : x ∈ V
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨2 * n, by simpa using hn⟩
  · obtain ⟨n, rfl⟩ := hg hx
    refine ⟨2 * n + 1, ?_⟩
    dsimp only
    rw [ite_eq_right (by omega), show (2 * n + 1) / 2 = n by omega]
    exact hmem _ _

end TopologyByExample.SumLuzin

namespace TopologyByExample

open CoverGames SelectionPrinciples

open scoped Classical in
/-- The Luzin set of the recursion, or the empty set if the continuum hypothesis fails. -/
def sumLuzinSet : Set ℝ :=
  if h : continuum.{0} = aleph 1 then SumLuzin.carrier (SumLuzin.exists_full h).choose else ∅

/-- The Luzin set with prescribed sums. -/
abbrev SumLuzinSpace : Type := sumLuzinSet

/-- The Luzin set with prescribed sums, with countable sets deleted from its open sets. -/
abbrev SumLuzinDeletion : Type := CountableDeletion SumLuzinSpace

namespace SumLuzinSpace

variable (hCH : continuum.{0} = aleph 1)
include hCH

private theorem exists_eq : ∃ P, SumLuzin.Full P ∧ sumLuzinSet = SumLuzin.carrier P :=
  ⟨_, (SumLuzin.exists_full hCH).choose_spec, dite_eq_left hCH⟩

/-- The set is a Luzin set. -/
theorem isLuzinSet : IsLuzinSet sumLuzinSet := by
  obtain ⟨P, hP, he⟩ := exists_eq hCH
  exact he ▸ SumLuzin.isLuzinSet hP

/-- Every point is a condensation point. -/
theorem condensedPart_eq : condensedPart sumLuzinSet = sumLuzinSet := by
  obtain ⟨P, hP, he⟩ := exists_eq hCH
  rw [he]
  exact SumLuzin.condensedPart_carrier hP

/-- The set is nontrivial. -/
theorem nontrivial : Nontrivial SumLuzinSpace := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact (isLuzinSet hCH).not_countable_type inferInstance

/-- The set is nonempty. -/
theorem nonempty : Nonempty SumLuzinSpace :=
  have := nontrivial hCH
  inferInstance

/-- The set is a Baire space. -/
theorem baireSpace : BaireSpace SumLuzinSpace := by
  have := (isLuzinSet hCH).baireSpace_condensedPart
  rwa [condensedPart_eq hCH] at this

/-- The set is Rothberger. -/
theorem rothberger : Wins .point .one .sequence SumLuzinSpace := (isLuzinSet hCH).rothberger

/-- The set is ω-Menger. -/
theorem omegaMenger : Wins .omega .fin .sequence SumLuzinSpace := by
  obtain ⟨P, hP, he⟩ := exists_eq hCH
  have := SumLuzin.omegaMenger hP
  rwa [← he] at this

/-- No space with a continuous map onto the set is ω-Rothberger. -/
theorem not_omegaRothberger_of_surjective {X : Type*} [TopologicalSpace X] {g : X → SumLuzinSpace}
    (hg : Continuous g) (hs : Function.Surjective g) : ¬Wins .omega .one .sequence X := by
  obtain ⟨P, hP, he⟩ := exists_eq hCH
  have main (L : Set ℝ) (hL : L = SumLuzin.carrier P) (g : X → L) (hg : Continuous g)
      (hs : Function.Surjective g) : ¬Wins .omega .one .sequence X := by
    subst hL
    exact SumLuzin.not_omegaRothberger hP hg hs
  exact main _ he g hg hs

/-- The set is not ω-Rothberger. -/
theorem not_omegaRothberger : ¬Wins .omega .one .sequence SumLuzinSpace :=
  not_omegaRothberger_of_surjective hCH continuous_id Function.surjective_id

/-- The set does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable SumLuzinSpace :=
  not_omegaChooseGroupable_of_isLuzinSet (isLuzinSet hCH) (omegaMenger hCH)

/-- The set is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace SumLuzinSpace :=
  LuzinRealSubsets.zeroDimensionalSpace (isLuzinSet hCH)

/-- The set has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum SumLuzinSpace :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- Nonempty open sets are uncountable. -/
theorem not_countable_of_isOpen {V : Set SumLuzinSpace} (hV : IsOpen V) (hn : V.Nonempty) :
    ¬V.Countable := by
  intro h
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨x, hx⟩ := hn
  have hc : x.val ∈ condensedPart sumLuzinSet := (condensedPart_eq hCH).symm.subset x.property
  refine hc.2 U (hU.mem_nhds hx) ((h.image Subtype.val).mono ?_)
  rintro y ⟨hy, hyU⟩
  exact ⟨⟨y, hy⟩, hyU, rfl⟩

end SumLuzinSpace

namespace SumLuzinDeletion

/-- The space is Hausdorff. -/
theorem t2Space : T2Space SumLuzinDeletion :=
  .of_injective_continuous (f := CountableDeletion.out) (fun _ _ h ↦ h)
    CountableDeletion.continuousOut

/-- Countable sets are closed. -/
theorem countableSetsClosed : CountableSetsClosed SumLuzinDeletion :=
  ⟨fun _ h ↦ CountableDeletion.isClosedOfCountable h⟩

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- The space is nontrivial. -/
theorem nontrivial : Nontrivial SumLuzinDeletion := SumLuzinSpace.nontrivial hCH

/-- The space is nonempty. -/
theorem nonempty : Nonempty SumLuzinDeletion := SumLuzinSpace.nonempty hCH

/-- The space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum SumLuzinDeletion :=
  SumLuzinSpace.cardinalityContinuum hCH

/-- The space is Rothberger. -/
theorem rothberger : Wins .point .one .sequence SumLuzinDeletion :=
  CountableDeletion.rothberger (SumLuzinSpace.rothberger hCH)

/-- The space is ω-Menger. -/
theorem omegaMenger : Wins .omega .fin .sequence SumLuzinDeletion :=
  CountableDeletion.omega_selection (SumLuzinSpace.omegaMenger hCH)

/-- The space is not ω-Rothberger. -/
theorem not_omegaRothberger : ¬Wins .omega .one .sequence SumLuzinDeletion :=
  SumLuzinSpace.not_omegaRothberger_of_surjective hCH CountableDeletion.continuousOut
    fun x ↦ ⟨CountableDeletion.mk x, rfl⟩

/-- The space does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable SumLuzinDeletion := fun h ↦
  SumLuzinSpace.not_omegaChooseGroupable hCH
    (h.image CountableDeletion.continuousOut fun x ↦ ⟨CountableDeletion.mk x, rfl⟩)

/-- The space is a Baire space. -/
theorem baireSpace : BaireSpace SumLuzinDeletion :=
  CountableDeletion.baireSpace (fun _ ↦ SumLuzinSpace.not_countable_of_isOpen hCH)
    fun _ ↦ (SumLuzinSpace.isLuzinSet hCH).countable_of_isMeagre

end SumLuzinDeletion
end TopologyByExample
