/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Space
public import Mathlib.Topology.GDelta.Basic

/-!
# Limits along the levels of the space of a splitting system

A branch is a limit of a set `Y` at `a` if its restriction to `a` is a limit of the restrictions
of the other members of `Y`. If the real of this restriction splits the set of levels of `Y`,
then both extensions to `a + 1` are limits again. So a limit at one ordinal beyond all exceptional
nodes is a limit of the set in the whole space. For a countable ordinal `a`, every set of branches
has a countable subset with the same limits at `a`, and closed sets determined by the
restrictions to `a` are `G_δ` sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SplittingCompacta.System

open OrdinalCombinatorics

variable {S : System} {Y D : Set Branch} {x y z : Branch} {a b δ : OmegaOne}

/-- The restriction of `y` to `a` is a limit of the restrictions of other members of `Y`. -/
@[expose] def IsLimitAt (S : System) (Y : Set Branch) (y : Branch) (a : OmegaOne) : Prop :=
  ∀ t : Finset OmegaOne, (∀ b ∈ t, b < a) → ∃ z ∈ Y, ¬ AgreeBelow y z a ∧ ∀ b ∈ t, z ∈ nb S y b

theorem nb_congr (h : AgreeBelow x y a) (hb : b < a) : nb S x b = nb S y b := by
  ext z
  rw [mem_nb, mem_nb, h b hb]
  exact Eq.congr_left (side_congr_left (h.mono hb.le) z)

theorem IsLimitAt.congr (h : S.IsLimitAt Y x a) (hxy : AgreeBelow x y a) : S.IsLimitAt Y y a := by
  intro t ht
  obtain ⟨z, hz, hne, hzt⟩ := h t ht
  exact ⟨z, hz, fun h ↦ hne (hxy.trans h), fun b hb ↦ nb_congr hxy (ht b hb) ▸ hzt b hb⟩

theorem IsLimitAt.mono (h : S.IsLimitAt D x a) (hD : D ⊆ Y) : S.IsLimitAt Y x a := fun t ht ↦
  let ⟨z, hz, h⟩ := h t ht
  ⟨z, hD hz, h⟩

/-- The levels of a set with limit `y` are unbounded. -/
theorem IsLimitAt.infinite_levels (h : S.IsLimitAt Y y a) (hδ : ∀ z ∈ Y, ¬ AgreeBelow y z δ)
    (hδa : δ ≤ a) : (S.levels Y δ y a).Infinite := by
  refine infinite_of_forall_exists_gt fun n ↦ ?_
  obtain ⟨z, hz, -, hzn⟩ := h (finite_index_le S a n).toFinset fun b hb ↦
    ((finite_index_le S a n).mem_toFinset.mp hb).1
  obtain ⟨d, hd, hdz⟩ := not_agreeBelow_iff.mp (hδ z hz)
  refine ⟨_, ⟨z, hz, d, hd, hdz, rfl⟩, not_le.mp fun hle ↦ ?_⟩
  obtain ⟨b, hb, hbi, hne⟩ := exists_index_eq_level (S := S) hdz (hd.trans_le hδa)
  exact hne (hzn b ((finite_index_le S a n).mem_toFinset.mpr ⟨hb, hbi.trans_le hle⟩))

/-- A split limit remains a limit at the next ordinal. -/
theorem IsLimitAt.step (h : S.IsLimitAt Y y a) (hδ : ∀ z ∈ Y, ¬ AgreeBelow y z δ)
    (hg : S.GoodAt Y δ y a) (hδa : δ ≤ a) (t : Finset OmegaOne) (ht : ∀ b ∈ t, b ≤ a) :
    ∃ z ∈ Y, ∀ b ∈ t, z ∈ nb S y b := by
  classical
  have hinf := h.infinite_levels hδ hδa
  obtain ⟨n, ⟨⟨z, hz, d, hd, hdz, rfl⟩, hn⟩, hlt⟩ :=
    (hg hinf (y a)).exists_gt (t.sup (S.index a))
  refine ⟨z, hz, fun b hb ↦ ?_⟩
  rcases (ht b hb).eq_or_lt with rfl | hba
  · exact (side_of_isDiff hdz (hd.trans_le hδa)).trans hn
  · exact side_eq_of_index_lt hdz hba ((Finset.le_sup hb).trans_lt hlt)

/-- If no node from `a` on is exceptional, limits at `a` are limits at all later ordinals. -/
theorem IsLimitAt.of_good (h : S.IsLimitAt Y y a) (hδ : ∀ z ∈ Y, ¬ AgreeBelow y z δ)
    (hδa : δ ≤ a) (hg : ∀ b, a ≤ b → S.GoodAt Y δ y b) (b : OmegaOne) (hab : a ≤ b) :
    S.IsLimitAt Y y b := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    intro t ht
    have hex : ∃ z ∈ Y, ∀ c ∈ t, z ∈ nb S y c := by
      by_cases hta : ∀ c ∈ t, c < a
      · obtain ⟨z, hz, -, h⟩ := h t hta
        exact ⟨z, hz, h⟩
      push Not at hta
      obtain ⟨c, hc, hac⟩ := hta
      have hne : t.Nonempty := ⟨c, hc⟩
      have hm := hac.trans (t.le_max' c hc)
      exact (ih _ (ht _ (t.max'_mem hne)) hm).step hδ (hg _ hm) (hδa.trans hm) t
        fun c hc ↦ t.le_max' c hc
    obtain ⟨z, hz, h⟩ := hex
    exact ⟨z, hz, fun hz' ↦ hδ z hz (hz'.mono (hδa.trans hab)), h⟩

/-- A limit at all large ordinals belongs to the closure. -/
theorem mem_closure_of_isLimitAt {Y : Set S.Space} {y : S.Space}
    (h : ∀ b, a ≤ b → S.IsLimitAt Y y b) : y ∈ closure Y := by
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨t, ht⟩ := exists_finset_of_mem_nhds hU
  obtain ⟨b, hb⟩ := exists_forall_lt (t.countable_toSet.insert a)
  obtain ⟨z, hz, -, hzt⟩ := h b (hb a (mem_insert _ _)).le t fun c hc ↦
    hb c (mem_insert_of_mem _ hc)
  exact ⟨z, ht z hzt, hz⟩

/-- If at most one member of a set has the restriction of `y`, a limit `y` of the set is a limit of
the other members. -/
theorem IsLimitAt.sep (h : S.IsLimitAt Y y a)
    (hs : ∀ z ∈ Y, ∀ z' ∈ Y, AgreeBelow y z δ → AgreeBelow y z' δ → z = z') :
    S.IsLimitAt {z ∈ Y | ¬ AgreeBelow y z δ} y a := by
  classical
  intro t ht
  by_cases hz₀ : ∃ z₀ ∈ Y, AgreeBelow y z₀ δ ∧ ¬ AgreeBelow y z₀ a
  · obtain ⟨z₀, hz₀, h₀, hne₀⟩ := hz₀
    obtain ⟨d, hd, hdz⟩ := not_agreeBelow_iff.mp hne₀
    obtain ⟨z, hz, hne, hzt⟩ := h (insert d t) fun b hb ↦
      (Finset.mem_insert.mp hb).elim (fun h ↦ h ▸ hd) (ht b)
    refine ⟨z, ⟨hz, fun hzδ ↦ ?_⟩, hne, fun b hb ↦ hzt b (Finset.mem_insert_of_mem hb)⟩
    obtain rfl := hs z hz z₀ hz₀ hzδ h₀
    exact side_ne_of_isDiff (S := S) hdz (hzt d (Finset.mem_insert_self _ _))
  · obtain ⟨z, hz, hne, hzt⟩ := h t ht
    exact ⟨z, ⟨hz, fun hzδ ↦ hz₀ ⟨z, hz, hzδ, hne⟩⟩, hne, hzt⟩

theorem levels_sep : S.levels {z ∈ Y | ¬ AgreeBelow y z δ} δ y a = S.levels Y δ y a := by
  ext n
  constructor
  · rintro ⟨z, hz, h⟩
    exact ⟨z, hz.1, h⟩
  · rintro ⟨z, hz, d, hd, hdz, h⟩
    exact ⟨z, ⟨hz, not_agreeBelow_iff.mpr ⟨d, hd, hdz⟩⟩, d, hd, hdz, h⟩

theorem goodAt_sep (b : OmegaOne) :
    S.GoodAt {z ∈ Y | ¬ AgreeBelow y z δ} δ y b ↔ S.GoodAt Y δ y b := by
  unfold GoodAt
  rw [levels_sep]

/-- Beyond all exceptional nodes, a limit at one ordinal is a limit in the space. -/
theorem IsLimitAt.mem_closure {Y : Set S.Space} {y : S.Space} (h : S.IsLimitAt Y y a)
    (hs : ∀ z ∈ Y, ∀ z' ∈ Y, AgreeBelow y z δ → AgreeBelow y z' δ → z = z') (hδa : δ ≤ a)
    (hg : ∀ b, a ≤ b → S.GoodAt Y δ y b) : y ∈ closure Y := by
  have h' := (h.sep hs).of_good (fun z hz ↦ hz.2) hδa fun b hb ↦ (goodAt_sep _).mpr (hg b hb)
  refine closure_mono (s := {z : S.Space | z ∈ Y ∧ ¬ AgreeBelow y z δ}) (fun z hz ↦ hz.1) ?_
  exact mem_closure_of_isLimitAt h'

/-! ### Countable subsets with the same limits -/

/-- The restriction of `y` to `a` belongs to the closure of the restrictions of `D`. -/
@[expose] def IsAdherentAt (S : System) (D : Set Branch) (y : Branch) (a : OmegaOne) : Prop :=
  S.IsLimitAt D y a ∨ ∃ z ∈ D, AgreeBelow y z a

theorem IsAdherentAt.congr (h : S.IsAdherentAt Y x a) (hxy : AgreeBelow x y a) :
    S.IsAdherentAt Y y a :=
  h.imp (·.congr hxy) fun ⟨z, hz, h⟩ ↦ ⟨z, hz, hxy.symm.trans h⟩

theorem IsAdherentAt.mono (h : S.IsAdherentAt D x a) (hD : D ⊆ Y) : S.IsAdherentAt Y x a :=
  h.imp (·.mono hD) fun ⟨z, hz, h⟩ ↦ ⟨z, hD hz, h⟩

/-- Each countable family has at most countably many exceptional nodes at height `a`. -/
@[expose] def CountableAt (S : System) (a : OmegaOne) : Prop :=
  ∀ D : Set Branch, D.Countable → ∀ δ ≤ a, ∃ E : Set Branch, E.Countable ∧
    ∀ y, (∀ z ∈ E, ¬ AgreeBelow z y a) → S.GoodAt D δ y a

/-- Countable exceptions below a height suffice for hereditary separability there. -/
theorem exists_countable_adherent_of_countableAt (hS : ∀ b < a, S.CountableAt b)
    (Y : Set Branch) : ∃ D ⊆ Y, D.Countable ∧ ∀ y ∈ Y, S.IsAdherentAt D y a := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases Y.eq_empty_or_nonempty with rfl | ⟨y₀, hy₀⟩
    · exact ⟨∅, subset_rfl, countable_empty, fun _ h ↦ h.elim⟩
    choose! D hDY hDc hD using fun b hb ↦ ih b hb fun c hc ↦ hS c (hc.trans hb)
    let D₁ := ⋃ b ∈ Iio a, D b
    have hD₁ : D₁.Countable := (countable_Iio a).biUnion hDc
    have hD₁Y : D₁ ⊆ Y := iUnion₂_subset hDY
    choose! E hEc hE using fun b hb ↦ hS b hb D₁ hD₁ b le_rfl
    let R (b : OmegaOne) (p : Branch) (v : Bool) : Branch :=
      if h : ∃ y ∈ Y, AgreeBelow p y b ∧ y b = v then h.choose else y₀
    have hRY (b p v) : R b p v ∈ Y := by
      by_cases h : ∃ y ∈ Y, AgreeBelow p y b ∧ y b = v
      · have e : R b p v = h.choose := dite_eq_left h
        exact e ▸ h.choose_spec.1
      · have e : R b p v = y₀ := dite_eq_right h
        exact e ▸ hy₀
    let D₂ := ⋃ b ∈ Iio a, ⋃ v, (R b · v) '' (E b ∪ D₁)
    have hD₂ : D₂.Countable := (countable_Iio a).biUnion fun b hb ↦
      countable_iUnion fun v ↦ ((hEc b hb).union hD₁).image _
    refine ⟨insert y₀ (D₁ ∪ D₂), insert_subset hy₀ (union_subset hD₁Y ?_),
      (hD₁.union hD₂).insert _, fun y hy ↦ ?_⟩
    · refine iUnion₂_subset fun b _ ↦ iUnion_subset fun v ↦ ?_
      rintro _ ⟨p, -, rfl⟩
      exact hRY b p v
    refine or_iff_not_imp_right.mpr fun hno t ht ↦ ?_
    push Not at hno
    suffices h : ∃ z ∈ insert y₀ (D₁ ∪ D₂), ∀ b ∈ t, z ∈ nb S y b by
      obtain ⟨z, hz, h⟩ := h
      exact ⟨z, hz, hno z hz, h⟩
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨y₀, mem_insert _ _, by simp⟩
    let m := t.max' hne
    have hm : m < a := ht _ (t.max'_mem hne)
    by_cases hp : ∃ p ∈ E m ∪ D₁, AgreeBelow p y m
    · obtain ⟨p, hp, hpy⟩ := hp
      have hex : ∃ y' ∈ Y, AgreeBelow p y' m ∧ y' m = y m := ⟨y, hy, hpy, rfl⟩
      have hR : R m p (y m) = hex.choose := dite_eq_left hex
      obtain ⟨-, h₁, h₂⟩ := hex.choose_spec
      rw [← hR] at h₁ h₂
      refine ⟨R m p (y m), mem_insert_of_mem _ (.inr (mem_iUnion₂.mpr ⟨m, hm,
        mem_iUnion.mpr ⟨_, p, hp, rfl⟩⟩)), fun b hb ↦ ?_⟩
      rcases (show b ≤ m from t.le_max' b hb).eq_or_lt with hbm | hbm
      · rw [hbm]
        exact (side_of_agree (hpy.symm.trans h₁)).trans h₂
      · exact mem_nb_of_agree (hpy.symm.trans h₁) hbm
    · push Not at hp
      have hδ : ∀ z ∈ D₁, ¬ AgreeBelow y z m := fun z hz h ↦ hp z (.inr hz) h.symm
      have hl : S.IsLimitAt D₁ y m := by
        rcases (hD m hm y hy).mono (subset_biUnion_of_mem (u := D) (show m ∈ Iio a from hm)) with
          h | ⟨z, hz, h⟩
        · exact h
        · exact (hδ z hz h).elim
      obtain ⟨z, hz, h⟩ := hl.step hδ
        (hE m hm y fun p hpE h ↦ hp _ (.inl hpE) h) le_rfl t
        fun b hb ↦ t.le_max' b hb
      exact ⟨z, mem_insert_of_mem _ (.inl hz), h⟩

/-- For the restrictions to a countable ordinal, every set has a countable dense subset. -/
theorem IsSplitting.exists_countable_adherent (hS : S.IsSplitting) (Y : Set Branch)
    (a : OmegaOne) : ∃ D ⊆ Y, D.Countable ∧ ∀ y ∈ Y, S.IsAdherentAt D y a := by
  apply exists_countable_adherent_of_countableAt
  intro b _ D hD δ hδ
  obtain ⟨E, hE, h⟩ := hS.countable D hD δ
  exact ⟨Prod.snd '' E, hE.image _, fun y hy ↦ h b hδ y fun p hp _ ↦
    hy _ ⟨p, hp, rfl⟩⟩

/-! ### Closed sets determined by a countable ordinal -/

/-- All points whose restriction to `a` is the restriction of a member of `P`. -/
@[expose] def saturation (S : System) (P : Set S.Space) (a : OmegaOne) : Set S.Space :=
  {y | ∃ x ∈ P, AgreeBelow x y a}

theorem subset_saturation (P : Set S.Space) (a : OmegaOne) : P ⊆ saturation S P a :=
  fun x hx ↦ ⟨x, hx, .refl _ _⟩

/-- Finitely many restrictions separate a point from a closed set. -/
theorem exists_finset_of_notMem_saturation {P : Set S.Space} (hP : IsClosed P) {y : S.Space}
    (hy : y ∉ saturation S P a) :
    ∃ t : Finset OmegaOne, (∀ b ∈ t, b < a) ∧ ∀ x ∈ P, ∃ b ∈ t, x ∉ nb S y b := by
  classical
  obtain ⟨t, ht⟩ := hP.isCompact.elim_finite_subcover (fun b : Iio a ↦ (nb S y b)ᶜ)
    (fun b ↦ (isClopen_nb y b.val).compl.isOpen) fun x hx ↦ by
      obtain ⟨d, hd, h⟩ := not_agreeBelow_iff.mp fun h ↦ hy ⟨x, hx, h⟩
      exact mem_iUnion.mpr ⟨⟨d, hd⟩, side_ne_of_isDiff h.symm⟩
  refine ⟨t.map (Function.Embedding.subtype _), fun b hb ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨b, -, rfl⟩ := Finset.mem_map.mp hb
    exact b.property
  · obtain ⟨b, hb, h⟩ := mem_iUnion₂.mp (ht hx)
    exact ⟨b, Finset.mem_map_of_mem _ hb, h⟩

theorem isClosed_saturation {P : Set S.Space} (hP : IsClosed P) (a : OmegaOne) :
    IsClosed (saturation S P a) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  obtain ⟨t, ht, h⟩ := exists_finset_of_notMem_saturation hP hy
  filter_upwards [(biInter_finset_mem t).mpr fun b _ ↦ nb_mem_nhds y b] with z hz
  rintro ⟨x, hx, hxz⟩
  obtain ⟨b, hb, hxb⟩ := h x hx
  exact hxb ((side_congr_right hxz (ht b hb)).trans (mem_iInter₂.mp hz b hb))

/-- The points extending the restriction of `p` to `b` with the value `v` at `b`. -/
@[expose] def cone (S : System) (p : Branch) (b : OmegaOne) (v : Bool) : Set S.Space :=
  {y | AgreeBelow p y b ∧ y b = v}

theorem isClosed_cone (p : Branch) (b : OmegaOne) (v : Bool) : IsClosed (cone S p b v) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  by_cases hp : AgreeBelow p y b
  · have hv : y b ≠ v := fun h ↦ hy ⟨hp, h⟩
    filter_upwards [(isClopen_side (S := S) p b (y b)).isOpen.mem_nhds (side_of_agree hp)]
      with z hz hzc
    exact hv (hz.symm.trans ((side_of_agree hzc.1).trans hzc.2))
  · obtain ⟨d, hd, hdy⟩ := not_agreeBelow_iff.mp hp
    filter_upwards [(isClopen_side (S := S) p d (y d)).isOpen.mem_nhds (side_of_agree hdy.1)]
      with z hz hzc
    exact hdy.2 ((hzc.1 d hd).trans ((side_of_agree (hzc.1.mono hd.le)).symm.trans hz))

/-- A closed set determined by the restrictions to a countable ordinal is a `G_δ` set. -/
theorem IsSplitting.isGδ (hS : S.IsSplitting) (a : OmegaOne) (P : Set S.Space) (hP : IsClosed P)
    (hPa : saturation S P a ⊆ P) : IsGδ P := by
  classical
  induction a using WellFoundedLT.induction generalizing P with
  | ind a ih =>
    rcases P.eq_empty_or_nonempty with rfl | hne
    · exact .empty
    choose D hDP hDc hD using fun b ↦ hS.exists_countable_adherent P b
    choose E hEc hE using fun b ↦ hS.countable (D b) (hDc b) b
    let N (b : OmegaOne) : Set Branch := Prod.snd '' E b ∪ D b
    have hN (b) : (N b).Countable := ((hEc b).image _).union (hDc b)
    let C (b : OmegaOne) (p : Branch) (v : Bool) : Set S.Space :=
      if Disjoint (cone S p b v) P then (cone S p b v)ᶜ else univ
    have hC (b p v) : IsGδ (C b p v) := by
      unfold C
      split
      · exact (isClosed_cone p b v).isOpen_compl.isGδ
      · exact .univ
    have hPC (b p v) : P ⊆ C b p v := by
      unfold C
      split
      · exact fun x hx hxc ↦ disjoint_left.mp ‹_› hxc hx
      · exact subset_univ _
    have key : P = ⋂ b ∈ Iio a, saturation S P b ∩ ⋂ p ∈ N b, ⋂ v, C b p v := by
      refine subset_antisymm (subset_iInter₂ fun b _ ↦ subset_inter (subset_saturation P b)
        (subset_iInter₂ fun p _ ↦ subset_iInter fun v ↦ hPC b p v)) fun y hy ↦ hPa ?_
      by_contra hya
      obtain ⟨t, ht, hsep⟩ := exists_finset_of_notMem_saturation hP hya
      rcases t.eq_empty_or_nonempty with rfl | htne
      · obtain ⟨x, hx⟩ := hne
        obtain ⟨b, hb, -⟩ := hsep x hx
        exact Finset.notMem_empty _ hb
      obtain ⟨m, hm⟩ : ∃ m, m = t.max' htne := ⟨_, rfl⟩
      have hle : ∀ b ∈ t, b ≤ m := fun b hb ↦ hm ▸ t.le_max' b hb
      have hma : m < a := ht m (hm ▸ t.max'_mem htne)
      obtain ⟨⟨x, hx, hxy⟩, hyC⟩ := mem_iInter₂.mp hy m hma
      by_cases hp : ∃ p ∈ N m, AgreeBelow p y m
      · obtain ⟨p, hp, hpy⟩ := hp
        have hyc := mem_iInter.mp (mem_iInter₂.mp hyC p hp) (y m)
        have hdis : ¬ Disjoint (cone S p m (y m)) P := fun h ↦ by
          have hCe : C m p (y m) = (cone S p m (y m))ᶜ := ite_eq_left h
          exact (hCe ▸ hyc) ⟨hpy, rfl⟩
        obtain ⟨z, hzc, hz⟩ := not_disjoint_iff.mp hdis
        obtain ⟨b, hb, hzb⟩ := hsep z hz
        refine hzb ?_
        have hyz := hpy.symm.trans hzc.1
        rcases (hle b hb).eq_or_lt with rfl | hbm
        · exact (side_of_agree hyz).trans hzc.2
        · exact mem_nb_of_agree hyz hbm
      · push Not at hp
        have hδ : ∀ z ∈ D m, ¬ AgreeBelow y z m := fun z hz h ↦ hp z (.inr hz) h.symm
        have hl : S.IsLimitAt (D m) y m := by
          rcases (hD m x hx).congr hxy with h | ⟨z, hz, h⟩
          · exact h
          · exact (hδ z hz h).elim
        obtain ⟨z, hz, h⟩ := hl.step hδ
          (hE m m le_rfl y fun p hpE _ h ↦ hp _ (.inl ⟨p, hpE, rfl⟩) h) le_rfl t hle
        obtain ⟨b, hb, hzb⟩ := hsep z (hDP m hz)
        exact hzb (h b hb)
    rw [key]
    refine .biInter (countable_Iio a) fun b hb ↦ (ih b hb _ (isClosed_saturation hP b) ?_).inter
      (.biInter (hN b) fun p _ ↦ .iInter fun v ↦ hC b p v)
    rintro y ⟨x, ⟨z, hz, hzx⟩, hxy⟩
    exact ⟨z, hz, hzx.trans hxy⟩

end TopologyByExample.SplittingCompacta.System
