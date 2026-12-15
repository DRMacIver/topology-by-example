/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClubGuessingStarLevels
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Stationary second limits on the countable ordinals

Give every ordinal a stationary set of limit ordinals whose approaching
sequences converge to it as well. Compact Hausdorff subspaces detect
closedness, the only proper retracts are singletons, and final segments
witness failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.StationaryLimits

open OrdinalCombinatorics

/-- Indices are the countable ordinals. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- A labelling of the countable ordinals with stationary fibres. -/
theorem exists_labels : ∃ f : Stage → Stage, ∀ x, IsStationary {a | f a = x} := by
  classical
  have hex (a : Stage) : ∃ n, IsStationary (ulamCell univ a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club IsStationary.univ (isClub_Ioi a)
  choose row hrow using hex
  obtain ⟨n, hn⟩ := Cardinal.infinite_pigeonhole row
    (by rw [RudinDowker.cardinal_index]; exact Cardinal.aleph0_le_aleph _)
    (by simp)
  let e := (Cardinal.eq.mp hn.symm).some
  let T (x : Stage) := ulamCell univ (e x).val n
  have hT (x : Stage) : IsStationary (T x) := by
    have h : row (e x).val = n := (e x).property
    simpa only [h] using hrow (e x).val
  let f (a : Stage) := if h : ∃ x, a ∈ T x then h.choose else ⊥
  refine ⟨f, fun x ↦ (hT x).mono fun a ha ↦ ?_⟩
  change f a = x
  dsimp [f]
  split_ifs with h
  · apply e.injective
    apply Subtype.ext
    by_contra he
    exact disjoint_left.mp (ulamCell_disjoint univ n he) h.choose_spec ha
  exact (h ⟨x,ha⟩).elim

/-- Fix stationary labels. -/
def label : Stage → Stage := exists_labels.choose

/-- Countable ordinals with two prescribed limits per ladder. -/
def Space := Stage

/-- The point corresponding to an ordinal. -/
def point : Stage ≃ Space := Equiv.refl Stage

instance : Nontrivial Space := point.symm.surjective.nontrivial

instance : TopologicalSpace Space where
  IsOpen U := ∀ (a : LimitStage) (L : Ladder a.val) (x : Stage),
    (x = a.val ∨ x = label a.val) → point x ∈ U →
      ∀ᶠ n in atTop, point (L.point n) ∈ U
  isOpen_univ _ _ _ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ h g a L x hx hy := (h a L x hx hy.1).and (g a L x hx hy.2)
  isOpen_sUnion _ h a L x hx hy := by
    obtain ⟨U,hU,hxU⟩ := hy
    exact (h U hU a L x hx hxU).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem conv {a : LimitStage} (L : Ladder a.val) {x : Stage}
    (hx : x = a.val ∨ x = label a.val) :
    Tendsto (point ∘ L.point) atTop (𝓝 (point x)) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho a L x hx hu

private theorem avoid {a : Stage} (L : Ladder a) (x : Stage) :
    ∀ᶠ n in atTop, L.point n ≠ x := by
  by_cases h : x < a
  · obtain ⟨k,hk⟩ := L.cofinal x h
    exact (eventually_ge_atTop k).mono fun _ h ↦ (hk.trans_le (L.strictMono.monotone h)).ne'
  exact Eventually.of_forall fun i hi ↦ h (hi ▸ L.below i)

instance : T1Space Space := by
  constructor
  intro x
  obtain ⟨x,rfl⟩ := point.surjective x
  apply isOpen_compl_iff.mp
  intro a L _ _ _
  exact (avoid L x).mono fun _ h ↦ fun he ↦ h (point.injective he)

private theorem miss {a b : Stage} (L : Ladder a) (M : Ladder b) (h : a ≠ b) :
    ∀ᶠ n in atTop, M.point n ∉ range L.point := by
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨k,hk⟩ := M.cofinal a h
    filter_upwards [eventually_ge_atTop k] with n hn
    rintro ⟨m,hm⟩
    exact (hk.trans_le (M.strictMono.monotone hn)).not_ge (hm ▸ (L.below m).le)
  obtain ⟨k,hk⟩ := L.cofinal b h
  have hi (i : ℕ) : ∀ᶠ n in atTop, ∀ m < i, M.point n ≠ L.point m := by
    induction i with
    | zero => exact Eventually.of_forall fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
    | succ i ih =>
      filter_upwards [ih, avoid M (L.point i)] with n hn hv
      intro m hm
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with h|rfl
      · exact hn m h
      exact hv
  filter_upwards [hi k] with n hn
  rintro ⟨m,hm⟩
  exact hn m (L.strictMono.lt_iff_lt.mp ((hm ▸ M.below n).trans hk)) hm.symm

private theorem hull {a : Stage} (L : Ladder a) (A : Set Stage) (hA : A ⊆ range L.point) :
    IsClosed (point '' (insert a (insert (label a) A))) := by
  apply isOpen_compl_iff.mp
  intro b M x hx hv
  have h : a ≠ b.val := by
    intro he
    apply hv
    refine mem_image_of_mem _ ?_
    rw [he]
    exact hx.imp_right fun h ↦ Or.inl h
  filter_upwards [avoid M a, avoid M (label a), miss L M h] with n hn hn' hs
  intro he
  rcases point.injective.mem_set_image.mp he with h|h|h
  · exact hn h
  · exact hn' h
  exact hs (hA h)

private theorem test {a : LimitStage} (L : Ladder a.val) (x : Stage)
    (hx : x = a.val ∨ x = label a.val) :
    ∃ K : Set Space, IsCompact K ∧ T2Space K ∧ point x ∈ K ∧
      ∀ᶠ n in atTop, point (L.point n) ∈ K := by
  classical
  let S := range L.point \ {a.val, label a.val}
  let K := insert (point x) (point '' S)
  have ht : Tendsto (point ∘ L.point) atTop (𝓝 (point x)) := conv L hx
  have ho (z : K) (hz : z.val ≠ point x) : IsOpen ({z} : Set K) := by
    let H := point '' insert a.val (insert (label a.val) (S \ {point.symm z.val}))
    have hc : IsClosed H := hull L _ (sdiff_subset.trans sdiff_subset)
    have eq : ({z} : Set K) = (Subtype.val ⁻¹' Hᶜ) := by
      ext y
      change y = z ↔ y.val ∉ H
      constructor
      · rintro rfl
        obtain ⟨s,hs,he⟩ := (mem_insert_iff.mp y.property).resolve_left hz
        intro hy
        rw [← he] at hy
        rcases point.injective.mem_set_image.mp hy with h|h|h
        · exact hs.2 (Or.inl h)
        · exact hs.2 (Or.inr h)
        exact h.2 (by simp [← he])
      intro hy
      by_contra h
      apply hy
      rcases y.property with hy | ⟨s,hs,he⟩
      · rw [hy]
        exact mem_image_of_mem _ (hx.imp_right fun h ↦ Or.inl h)
      exact ⟨s,Or.inr (Or.inr ⟨hs,fun h' ↦ h (Subtype.ext
        (he.symm.trans (point.eq_symm_apply.mp h')))⟩),he⟩
    rw [eq]
    exact hc.isOpen_compl.preimage continuous_subtypeVal
  have h2 : T2Space K := by
    constructor
    intro y z h
    by_cases he : y.val = point x
    · have hz : z.val ≠ point x := fun e ↦ h (Subtype.ext (he.trans e.symm))
      exact ⟨{z}ᶜ, {z}, isClosed_singleton.isOpen_compl, ho z hz, h, rfl, disjoint_compl_left⟩
    exact ⟨{y}, {y}ᶜ, ho y he, isClosed_singleton.isOpen_compl, rfl, h.symm,
      disjoint_compl_right⟩
  have hk : IsCompact K := by
    have hsub : K ⊆ insert (point x) (range (point ∘ L.point)) := by
      rintro _ (h|⟨s,⟨⟨n,rfl⟩,_⟩,rfl⟩)
      · exact Or.inl h
      exact Or.inr (mem_range_self n)
    have hg : ∀ᶠ n in atTop, point (L.point n) ∈ K := by
      filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
      exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)
    let f (n : ℕ) := if point (L.point n) ∈ K then point (L.point n) else point x
    have hf : Tendsto f atTop (𝓝 (point x)) :=
      ht.congr' (hg.mono fun _ hn ↦ (ite_eq_left hn).symm)
    have he : K = insert (point x) (range f) := by
      ext z
      constructor
      · intro hz
        rcases hsub hz with h|⟨n,rfl⟩
        · exact Or.inl h
        exact Or.inr ⟨n,ite_eq_left hz⟩
      rintro (rfl|⟨n,rfl⟩)
      · exact mem_insert _ _
      dsimp [f]
      split
      · assumption
      exact mem_insert _ _
    exact he.symm ▸ hf.isCompact_insert_range
  refine ⟨K,hk,h2,mem_insert _ _,?_⟩
  filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
  exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)

/-- The two prescribed limits are both witnessed by compact Hausdorff subspaces. -/
theorem three : CompactTests.KThree Space := by
  constructor
  intro A hA
  apply isOpen_compl_iff.mp
  intro a L x hx hu
  obtain ⟨K,hk,h2,hxk,ht⟩ := test L x hx
  have ho := (hA K hk h2).isOpen_compl
  obtain ⟨U,hU,he⟩ := isOpen_induced_iff.mp ho
  have hxU : point x ∈ U := by
    change (⟨point x,hxk⟩ : K) ∈ Subtype.val ⁻¹' U
    rw [he]
    exact hu
  filter_upwards [ht, hU a L x hx hxU] with n hn hv
  have hh : (⟨point (L.point n),hn⟩ : K) ∈ Subtype.val ⁻¹' U := hv
  rw [he] at hh
  exact hh

/-- Any uncountable set contains ladders with prescribed label
above any given bound. -/
theorem ladder {A : Set Space} (hA : ¬ A.Countable) (x b : Stage) :
    ∃ (a : LimitStage) (L : Ladder a.val),
      b < a.val ∧ label a.val = x ∧ range (point ∘ L.point) ⊆ A := by
  have hu : ¬ (point ⁻¹' A).Countable := fun h ↦ hA (by
    simpa [image_preimage_eq_of_subset (show A ⊆ range point by simp)] using h.image point)
  have hex (c : Stage) : ∃ d ∈ point ⁻¹' A, c < d := by
    obtain ⟨c',h⟩ := exists_gt c
    obtain ⟨d,hd,he⟩ := isCofinal_of_uncountable hu c'
    exact ⟨d,hd,h.trans_le he⟩
  choose f hf using hex
  have hc : IsClub {a : Stage | ∀ c < a, f c < a} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun c ↦ isClub_Ioi (f c)
  obtain ⟨a, he, ha, hlt, hb⟩ := exists_labels.choose_spec x
    (hc.inter omegaOne_cof_ne_aleph0 (isClub_limitStages.inter_Ioi b))
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hlt⟩
    (A := Iio a ∩ point ⁻¹' A) inter_subset_left
    (fun c h ↦ ⟨f c,⟨ha c h,(hf c).1⟩,(hf c).2⟩)
  refine ⟨⟨a,hlt⟩,L,hb,he,?_⟩
  rintro _ ⟨n,rfl⟩
  exact (hL (mem_range_self n)).2

/-- Every proper closed subset is countable. -/
theorem closed_countable {A : Set Space} (hA : IsClosed A) (he : A ≠ univ) :
    A.Countable := by
  by_contra h
  apply he
  apply Set.eq_univ_of_forall
  intro z
  obtain ⟨x,rfl⟩ := point.surjective z
  obtain ⟨a,L,_,hl,hL⟩ := ladder h x x
  exact hA.mem_of_tendsto (conv (a := a) L (Or.inr hl.symm))
    (Eventually.of_forall fun i ↦ hL (mem_range_self i))

private theorem below {a b : Stage} (h : b < a) {U : Set Space}
    (ho : IsOpen U) (ha : point a ∈ U) :
    ∃ c < a, ∀ d, c < d → d ≤ a → point d ∈ U := by
  by_contra! hn
  have he (c : Stage) (hc : c < a) : ∃ d ∈ Iio a ∩ point ⁻¹' Uᶜ, c < d := by
    obtain ⟨d,hd,hda,hdU⟩ := hn c hc
    exact ⟨d,⟨hda.lt_of_ne (fun eq ↦ hdU (eq ▸ ha)),hdU⟩,hd⟩
  have hl : IsSuccLimit a := by
    refine ⟨fun hm ↦ h.not_ge (hm h.le), ?_⟩
    apply isSuccPrelimit_iff_forall_lt_nonempty_Ioo.mpr
    intro c hc
    obtain ⟨d,hd,hcd⟩ := he c hc
    exact ⟨d,hcd,hd.1⟩
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hl⟩ inter_subset_left he
  obtain ⟨n,hn⟩ := (ho ⟨a,hl⟩ L _ (Or.inl rfl) ha).exists
  exact (hL (mem_range_self n)).2 hn

private theorem interval (b a : Stage) : IsCompact (point '' Icc b a) := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases lt_trichotomy a b with h|rfl|h
    · rw [Icc_eq_empty_of_lt h, image_empty]
      exact isCompact_empty
    · simp
    apply isCompact_iff_finite_subcover.mpr
    intro ι U ho hu
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (right_mem_Icc.mpr h.le)))
    obtain ⟨c,hc,he⟩ := below h (ho i) hi
    obtain ⟨t,ht⟩ := (ih c hc).elim_finite_subcover U ho
      ((image_mono (Icc_subset_Icc_right hc.le)).trans hu)
    refine ⟨insert i t,?_⟩
    rintro _ ⟨d,hd,rfl⟩
    by_cases hh : c < d
    · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,he d hh hd.2⟩
    obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd.1,le_of_not_gt hh⟩))
    exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The upper segment starting at a given countable ordinal. -/
def tail (b : Stage) := point '' Ici b

/-- Each final segment is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (self_mem_Ici (a := b))))
  have hc := closed_countable (ho i).isClosed_compl (fun he ↦
    (show point b ∈ (U i)ᶜ by rw [he]; exact mem_univ _) hi)
  obtain ⟨a,ha⟩ := exists_bound_of_countable (hc.preimage point.injective)
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho
    ((image_mono Icc_subset_Ici_self).trans hu)
  refine ⟨insert i t,?_⟩
  rintro _ ⟨d,hd,rfl⟩
  by_cases hh : point d ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,hh⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd,(ha hh).le⟩))
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa [tail] using compact_tail ⊥

/-- The final segments are compact saturated sets with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),image_mono (Ici_subset_Ici.mpr (le_max_left _ _)),
      image_mono (Ici_subset_Ici.mpr (le_max_right _ _))⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨a,rfl⟩ := point.surjective x
    obtain ⟨b,hb⟩ := exists_gt a
    exact (hb.not_ge (point.injective.mem_set_image.mp
      (mem_sInter.mp hx _ (mem_range_self b)))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (mem_image_of_mem _ (self_mem_Ici (a := b)))

/-- A retraction has singleton image or is the identity. -/
theorem retractions (f : Space → Space) (hf : Continuous f)
    (hi : ∀ z, f (f z) = f z) : (∃ z, ∀ x, f x = z) ∨ f = id := by
  by_cases hc : (range f).Countable
  · left
    by_contra! h
    have hk (z : Space) : (f ⁻¹' {z}).Countable := by
      apply closed_countable (isClosed_singleton.preimage hf)
      obtain ⟨x,hx⟩ := h z
      exact fun he ↦ hx (show x ∈ f ⁻¹' {z} by rw [he]; trivial)
    have hu : (univ : Set Space).Countable := by
      apply (hc.biUnion (fun z _ ↦ hk z)).mono
      exact fun x _ ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl⟩
    exact uncountable_of_isStationary IsStationary.univ (by
      simpa using hu.preimage point.injective)
  right
  funext z
  obtain ⟨x,rfl⟩ := point.surjective z
  have hc' : ¬ (range f \ {f (point x)}).Countable := by
    intro h
    exact hc ((h.insert _).mono (fun y hy ↦ (em (y = f (point x))).imp_right fun he ↦
      ⟨hy,he⟩))
  obtain ⟨a,L,ha,he,hL⟩ := ladder hc' x (point.symm (f (point x)))
  have ht := (hf.tendsto _).comp (conv (a := a) L (Or.inr he.symm))
  have hm : f (point x) ∈ point '' insert a.val (insert (label a.val) (range L.point)) := by
    apply (hull L _ Subset.rfl).mem_of_tendsto ht
    refine Eventually.of_forall fun i ↦ ?_
    obtain ⟨y,hy⟩ := (hL (mem_range_self i)).1
    change f ((point ∘ L.point) i) ∈ _
    rw [← hy, hi, hy]
    exact mem_image_of_mem _ (Or.inr (Or.inr (mem_range_self i)))
  obtain ⟨y,hy,h⟩ := hm
  rcases hy with rfl | rfl | ⟨i,rfl⟩
  · exact (ha.ne (point.eq_symm_apply.mpr h).symm).elim
  · exact h.symm.trans (congrArg point he)
  exact ((hL (mem_range_self i)).2 h).elim

/-- All retracts are closed. -/
theorem closed_retracts : ClosedRetracts Space := by
  constructor
  intro A f hf ha h
  rcases retractions f hf (fun x ↦ h (ha x)) with ⟨z,hz⟩ | rfl
  · have he : A = {z} := by
      ext x
      exact ⟨fun hx ↦ (h hx).symm.trans (hz x), fun hx ↦ by
        have : x = z := hx
        exact (hz x).trans this.symm ▸ ha x⟩
    rw [he]
    exact isClosed_singleton
  rw [Set.eq_univ_of_forall ha]
  exact isClosed_univ

end TopologyByExample.StationaryLimits
