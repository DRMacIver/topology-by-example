/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EvaluationGlue
public import TopologyByExample.Theorems.DiamondLadders

/-!
# Evaluation levels

A compact weak Hausdorff space failing well-filteredness. Each countable
ordinal carries a copy of the evaluation power. At a limit ordinal,
successive blocks of earlier levels map to successive evaluations.
Compact Hausdorff test images can meet only finitely many levels.
Requiring every nonempty open set to contain a tail of levels makes
the tails themselves compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.EvaluationLevels

open OrdinalCombinatorics

/-- Indices of levels. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- The compact weak Hausdorff space used at each level. -/
abbrev Fibre := EvaluationGlue.Ambient

/-- The evaluation points in each level. -/
def eval (n : ℕ) : Fibre := EvaluationGlue.ev n

/-- Fix a cofinal ladder below each countable limit ordinal. -/
def ladder (a : LimitStage) : Ladder a.val := (exists_ladder a).some

/-- The ladder blocks cover every lower ordinal. -/
theorem idx_exists (a : LimitStage) (b : Iio a.val) :
    ∃ n, b.val ≤ (ladder a).point n := by
  obtain ⟨n, hn⟩ := (ladder a).cofinal _ b.property
  exact ⟨n,hn.le⟩

/-- The block containing a given lower ordinal. -/
def idx (a : LimitStage) (b : Iio a.val) := Nat.find (idx_exists a b)

/-- Each block containing a nonzero limit ordinal contains a left neighbourhood of it. -/
private theorem left_block (a b : LimitStage) (h : b.val < a.val) :
    ∃ d < b.val, ∀ c (hc : c < b.val), d < c →
      idx a ⟨c,hc.trans h⟩ = idx a ⟨b.val,h⟩ := by
  let n := idx a ⟨b.val,h⟩
  have hn : b.val ≤ (ladder a).point n := Nat.find_spec (idx_exists a ⟨b.val,h⟩)
  cases he : n with
  | zero =>
    refine ⟨⊥, b.property.bot_lt, fun c hc _ ↦ ?_⟩
    change idx _ _ = n
    rw [he]
    rw [he] at hn
    exact Nat.eq_zero_of_le_zero (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn))
  | succ k =>
    have hkb : (ladder a).point k < b.val := by
      refine lt_of_not_ge fun hle ↦ ?_
      have hh : n ≤ k := Nat.find_min' (idx_exists a ⟨b.val,h⟩) hle
      omega
    refine ⟨_,hkb,fun c hc hkc ↦ ?_⟩
    change idx _ _ = n
    refine le_antisymm (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn)) ?_
    have hcl : c ≤ (ladder a).point (idx a ⟨c,hc.trans h⟩) :=
      Nat.find_spec (idx_exists a ⟨c,hc.trans h⟩)
    rw [he]
    exact (ladder a).strictMono.lt_iff_lt.mp (hkc.trans_le hcl)

/-- A fibre over each countable ordinal. -/
structure Space where
  /-- The ordinal level. -/
  rank : Stage
  /-- The point within the level. -/
  val : Fibre

instance : Nontrivial Space := by
  obtain ⟨a,ha⟩ := exists_gt (⊥ : Stage)
  exact ⟨⟨⊥,eval 0⟩, ⟨a,eval 0⟩, fun h ↦ ha.ne (congrArg Space.rank h)⟩

/-- All levels at and above the specified ordinal. -/
def tail (a : Stage) : Set Space := {x | a ≤ x.rank}

/-- The set of evaluations whose nearby lower levels are admitted to an open set. -/
def allowed (U : Set Space) (a : LimitStage) (b : Iio a.val) : Set Fibre :=
  {z | ∀ c : Iio a.val, b.val < c.val → eval (idx a c) = z → ∀ y, Space.mk c.val y ∈ U}

private theorem allowed_mono {U : Set Space} {a : LimitStage} {b d : Iio a.val} (h : b ≤ d) :
    allowed U a b ⊆ allowed U a d :=
  fun _ hz c hc ↦ hz c (lt_of_le_of_lt h hc)

instance : TopologicalSpace Space where
  IsOpen U := (∀ a, IsOpen (Space.mk a ⁻¹' U)) ∧
    (∀ (a : LimitStage) (y : Fibre), Space.mk a.val y ∈ U →
      ∃ b, allowed U a b ∈ 𝓝 y) ∧
    (U.Nonempty → ∃ b, tail b ⊆ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,fun a _ _ ↦
    ⟨⟨⊥,a.property.bot_lt⟩,Eventually.of_forall fun _ _ _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨⊥,subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun a ↦ (hu.1 a).inter (hv.1 a), ?_, ?_⟩
    · intro a y hy
      obtain ⟨b,hb⟩ := hu.2.1 a y hy.1
      obtain ⟨c,hc⟩ := hv.2.1 a y hy.2
      refine ⟨max b c, mem_of_superset (inter_mem hb hc) ?_⟩
      exact fun _ hz d hd he v ↦
        ⟨allowed_mono (le_max_left b c) hz.1 d hd he v,
          allowed_mono (le_max_right b c) hz.2 d hd he v⟩
    rintro ⟨x,hx⟩
    obtain ⟨b,hb⟩ := hu.2.2 ⟨x,hx.1⟩
    obtain ⟨c,hc⟩ := hv.2.2 ⟨x,hx.2⟩
    exact ⟨max b c,fun x h ↦ ⟨hb ((le_max_left b c).trans (show max b c ≤ x.rank from h)),
      hc ((le_max_right b c).trans (show max b c ≤ x.rank from h))⟩⟩
  isOpen_sUnion U hu := by
    refine ⟨fun a ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1 a
    · rintro a y ⟨V,hv,hy⟩
      obtain ⟨b,hb⟩ := (hu _ hv).2.1 a y hy
      exact ⟨b,mem_of_superset hb fun _ hz c h e t ↦ mem_sUnion_of_mem (hz c h e t) hv⟩
    rintro ⟨x,V,hv,hx⟩
    obtain ⟨b,hb⟩ := (hu _ hv).2.2 ⟨x,hx⟩
    exact ⟨b,hb.trans (subset_sUnion_of_mem hv)⟩

private theorem fibre_cont (a : Stage) : Continuous (Space.mk a) :=
  continuous_def.mpr fun _ hu ↦ hu.1 a

private theorem closed_initial (a : Stage) : IsClosed {x : Space | x.rank ≤ a} := by
  apply isOpen_compl_iff.mp
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b ≤ a
    · simp [Set.preimage,h]
    simp [Set.preimage,h]
  · intro b y hy
    have h : a < b.val := lt_of_not_ge hy
    exact ⟨⟨a,h⟩, Eventually.of_forall fun _ _ hc _ _ ↦ hc.not_ge⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b, fun _ h ↦ (hb.trans_le h).not_ge⟩

private theorem fibre_closed (a : Stage) : IsClosedMap (Space.mk a) := by
  intro S hs
  apply isOpen_compl_iff.mp
  have hne (b : Stage) (h : b ≠ a) (z : Fibre) : Space.mk b z ∉ Space.mk a '' S :=
    by rintro ⟨_, _, he⟩; exact h (congrArg Space.rank he.symm)
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b = a
    · subst b
      have hi : Function.Injective (Space.mk a) := fun _ _ h ↦ congrArg Space.val h
      rw [preimage_compl, hi.preimage_image]
      exact hs.isOpen_compl
    have he : Space.mk b ⁻¹' (Space.mk a '' S)ᶜ = univ :=
      Set.eq_univ_of_forall (hne b h)
    rw [he]
    exact isOpen_univ
  · intro b _ _
    by_cases h : a < b.val
    · exact ⟨⟨a,h⟩, Eventually.of_forall fun _ c hc _ t ↦ hne c.val hc.ne' t⟩
    exact ⟨⟨⊥,b.property.bot_lt⟩, Eventually.of_forall fun _ c _ _ t ↦
      hne c.val (c.property.trans_le (le_of_not_gt h)).ne t⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b,fun x h ↦ hne x.rank (hb.trans_le h).ne' x.val⟩

/-- Projection on the closed initial segment through a limit level. -/
def project (a : LimitStage) (x : {x : Space // x.rank ≤ a.val}) : Fibre :=
  if h : x.val.rank < a.val then eval (idx a ⟨x.val.rank,h⟩) else x.val.val

/-- Projection to the fibre of a limit level is continuous on its initial segment. -/
theorem project_cont (a : LimitStage) : Continuous (project a) := by
  classical
  apply continuous_def.mpr
  intro W hw
  let U : Set Space := {x | if h : x.rank < a.val then eval (idx a ⟨x.rank,h⟩) ∈ W
    else x.rank = a.val → x.val ∈ W}
  have hu : IsOpen U := by
    refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
    · rcases lt_trichotomy b a.val with h|rfl|h
      · by_cases he : eval (idx a ⟨b,h⟩) ∈ W
        · have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
            change Space.mk b x ∈ U
            simpa [U,h] using he
          rw [this]
          exact isOpen_univ
        have : Space.mk b ⁻¹' U = ∅ := Set.eq_empty_of_forall_notMem fun x ↦ by
          change Space.mk b x ∉ U
          simpa [U,h] using he
        rw [this]
        exact isOpen_empty
      · simpa [Set.preimage, U] using hw
      have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
        change Space.mk b x ∈ U
        simp [U,h.not_gt,h.ne']
      rw [this]
      exact isOpen_univ
    · intro b y hy
      rcases lt_trichotomy b.val a.val with h|he|h
      · obtain ⟨d,hd,he⟩ := left_block a b h
        have hi : eval (idx a ⟨b.val,h⟩) ∈ W := by simpa [U,h] using hy
        refine ⟨⟨d,hd⟩, Eventually.of_forall fun _ c hc _ t ↦ ?_⟩
        simp [U,c.property.trans h,he c.val c.property hc,hi]
      · obtain rfl : b = a := Subtype.ext he
        have hw' : y ∈ W := by simpa [U] using hy
        refine ⟨⟨⊥,b.property.bot_lt⟩, mem_of_superset (hw.mem_nhds hw') ?_⟩
        rintro _ hv c _ rfl t
        simpa [U,show c.val < b.val from c.property] using hv
      exact ⟨⟨a.val,h⟩, Eventually.of_forall fun _ c hc _ _ ↦ by
        simp [U,hc.not_gt,hc.ne']⟩
    obtain ⟨b,hb⟩ := exists_gt a.val
    refine ⟨b,fun x hx ↦ ?_⟩
    have h : a.val < x.rank := hb.trans_le hx
    simp [U,h.not_gt,h.ne']
  apply isOpen_induced_iff.mpr
  refine ⟨U,hu,?_⟩
  ext x
  rcases lt_or_eq_of_le x.property with h|h <;> simp [U,project,h]

private theorem below {a b : Stage} (h : b < a) {U : Set Space} (ho : IsOpen U)
    (ha : ∀ y, Space.mk a y ∈ U) :
    ∃ d < a, ∀ x : Space, d < x.rank → x.rank < a → x ∈ U := by
  by_cases hl : IsSuccLimit a
  · let c : LimitStage := ⟨a,hl⟩
    let V (d : Iio a) := interior (allowed U c d)
    have : Nonempty (Iio a) := ⟨b,h⟩
    have hu : univ ⊆ ⋃ d, V d := by
      intro y _
      obtain ⟨d,hd⟩ := ho.2.1 c y (ha y)
      exact mem_iUnion.mpr ⟨d,mem_interior_iff_mem_nhds.mpr hd⟩
    have hd : Directed (· ⊆ ·) V := fun i j ↦ ⟨max i j,
      interior_mono (allowed_mono (le_max_left _ _)),
      interior_mono (allowed_mono (le_max_right _ _))⟩
    obtain ⟨d,hd⟩ := isCompact_univ.elim_directed_cover V (fun _ ↦ isOpen_interior) hu hd
    refine ⟨d.val,d.property,fun x hx hx' ↦ ?_⟩
    have he : eval (idx c ⟨x.rank,hx'⟩) ∈ allowed U c d := interior_subset (hd trivial)
    exact he ⟨x.rank,hx'⟩ hx rfl x.val
  rcases not_isSuccLimit_iff.mp hl with hm | hn
  · exact (h.not_ge (hm h.le)).elim
  obtain ⟨d,hd⟩ := not_isSuccPrelimit_iff.mp hn
  exact ⟨d,hd.lt,fun x hx hy ↦ (hd.2 hx hy).elim⟩

/-- Every bounded closed interval of levels is compact. -/
theorem interval (b a : Stage) : IsCompact {x : Space | b ≤ x.rank ∧ x.rank ≤ a} := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases h : b < a
    · apply isCompact_iff_finite_subcover.mpr
      intro ι U ho hu
      have hh : range (Space.mk a) ⊆ ⋃ i, U i := by
        rintro _ ⟨y,rfl⟩
        exact hu ⟨h.le,le_rfl⟩
      obtain ⟨t,ht⟩ := (isCompact_range (fibre_cont a)).elim_finite_subcover U ho hh
      obtain ⟨d,hd,he⟩ := below h (isOpen_biUnion fun i _ ↦ ho i)
        (fun y ↦ ht (mem_range_self y))
      obtain ⟨s,hs⟩ := (ih d hd).elim_finite_subcover U ho
        (fun _ hx ↦ hu ⟨hx.1,hx.2.trans hd.le⟩)
      refine ⟨s ∪ t,fun x hx ↦ ?_⟩
      by_cases hc : x.rank ≤ d
      · obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp (hs ⟨hx.1,hc⟩)
        exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_left _ hi,hi'⟩
      have hx' : x ∈ ⋃ i ∈ t, U i := by
        rcases hx.2.eq_or_lt with h|h
        · exact ht ⟨x.val,by rw [← h]⟩
        exact he x (lt_of_not_ge hc) h
      obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_right _ hi,hi'⟩
    rcases (le_of_not_gt h).eq_or_lt with rfl|hh
    · have he : {x : Space | a ≤ x.rank ∧ x.rank ≤ a} = range (Space.mk a) := by
        ext x
        constructor
        · intro hx
          exact ⟨x.val, by rw [le_antisymm hx.1 hx.2]⟩
        rintro ⟨y,rfl⟩
        exact ⟨le_rfl,le_rfl⟩
      rw [he]
      exact isCompact_range (fibre_cont a)
    have he : {x : Space | b ≤ x.rank ∧ x.rank ≤ a} = ∅ :=
      Set.eq_empty_of_forall_notMem fun _ hx ↦ hh.not_ge (hx.1.trans hx.2)
    rw [he]
    exact isCompact_empty

/-- Every final segment of levels is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (show Space.mk b (eval 0) ∈ tail b from (le_refl b)))
  obtain ⟨a,ha⟩ := (ho i).2.2 ⟨_,hi⟩
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho (fun _ hx ↦ hu hx.1)
  refine ⟨insert i t,fun x hx ↦ ?_⟩
  rcases le_total a x.rank with h|h
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,ha h⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht ⟨hx,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The whole space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa [tail] using compact_tail ⊥

private theorem eval_inj : Function.Injective eval := by
  obtain ⟨x,y,h⟩ := exists_pair_ne (OnePoint ℚ)
  intro i j e
  by_contra hn
  apply h
  simpa [eval,EvaluationGlue.ev,Ne.symm hn] using congrFun e (fun n ↦ if n = i then x else y)

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {f : K → Space}

/-- A compact Hausdorff image misses some final interval immediately below
each nonzero limit level. -/
theorem gap (hf : Continuous f) (a : LimitStage) :
    ∃ b < a.val, ∀ k, (f k).rank < a.val → (f k).rank ≤ b := by
  let D := {k | (f k).rank ≤ a.val}
  have hD : IsClosed D := (closed_initial a.val).preimage hf
  have : CompactSpace D := isCompact_iff_compactSpace.mp hD.isCompact
  let g (k : D) : {x : Space // x.rank ≤ a.val} := ⟨f k,k.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  have hm := EvaluationGlue.meets hn ((project_cont a).comp hg)
  obtain ⟨m,hb⟩ := (hm.preimage eval_inj.injOn).bddAbove
  refine ⟨(ladder a).point m, (ladder a).below m, fun k hk ↦ ?_⟩
  let c : Iio a.val := ⟨(f k).rank,hk⟩
  have hl : idx a c ≤ m := by
    apply hb
    refine ⟨⟨⟨k,hk.le⟩, ?_⟩, mem_range_self _⟩
    simp [g,project,hk,c]
  exact (Nat.find_spec (idx_exists a c)).trans ((ladder a).strictMono.monotone hl)

private theorem finite_below (hf : Continuous f) (a : Stage) :
    (range (Space.rank ∘ f) ∩ Iic a).Finite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have below : a = ⊥ ∨ ∃ b < a, ∀ k, (f k).rank < a → (f k).rank ≤ b := by
      by_cases h : IsSuccLimit a
      · exact Or.inr (gap hf ⟨a,h⟩)
      rcases not_isSuccLimit_iff.mp h with hm|hn
      · exact Or.inl (le_bot_iff.mp (hm bot_le))
      obtain ⟨b,hb⟩ := not_isSuccPrelimit_iff.mp hn
      exact Or.inr ⟨b,hb.lt,fun _ hk ↦ le_of_not_gt fun h ↦ hb.2 h hk⟩
    rcases below with rfl|⟨b,hb,he⟩
    · exact (Set.finite_singleton ⊥).subset (fun _ hx ↦ le_bot_iff.mp hx.2)
    apply ((ih b hb).insert a).subset
    rintro _ ⟨⟨k,rfl⟩, hk⟩
    rcases (show (f k).rank ≤ a from hk).eq_or_lt with h|h
    · exact Or.inl h
    exact Or.inr ⟨mem_range_self _,he k h⟩

/-- Every compact Hausdorff test image meets only finitely many levels. -/
theorem finite_ranks (hf : Continuous f) : (range (Space.rank ∘ f)).Finite := by
  by_contra hn
  let I := range (Space.rank ∘ f)
  have : Infinite I := infinite_coe_iff.mpr hn
  let e : ℕ → Stage := Subtype.val ∘ Infinite.natEmbedding I
  have hi : Function.Injective e :=
    Subtype.val_injective.comp (Infinite.natEmbedding I).injective
  obtain ⟨a,ha⟩ := exists_bound_of_countable (countable_range e)
  apply infinite_range_of_injective hi
  exact (finite_below hf a).subset (by
    rintro _ ⟨n,rfl⟩
    exact ⟨(Infinite.natEmbedding I n).property,(show e n < a from ha (mem_range_self n)).le⟩)

private theorem closed_trace (hf : Continuous f) (a : Stage) :
    IsClosed (range f ∩ range (Space.mk a)) := by
  have hi : IsClosedEmbedding (Space.mk a) :=
    .of_continuous_injective_isClosedMap (fibre_cont _)
      (fun _ _ he ↦ congrArg Space.val he) (fibre_closed _)
  let D := f ⁻¹' range (Space.mk a)
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hi.isClosed_range.preimage hf).isCompact
  let g (k : D) := (f k).val
  have he : Space.mk a ∘ g = f ∘ (Subtype.val : D → K) := by
    funext k
    obtain ⟨y,hy⟩ := k.property
    change Space.mk a (f k).val = f k
    rw [← hy]
  have hg : Continuous g := hi.isInducing.continuous_iff.mpr
    (he.symm ▸ hf.comp continuous_subtypeVal)
  have : WeakHausdorffSpace Fibre := EvaluationGlue.ambient_weak
  have hc := fibre_closed a _ (WeakHausdorffSpace.isClosed_range hg)
  rw [← range_comp,he,range_comp,Subtype.range_coe] at hc
  simpa [D,image_preimage_eq_inter_range,inter_comm] using hc

/-- Compact Hausdorff test images are closed. -/
theorem weak : WeakHausdorffSpace Space := by
  constructor
  intro K _ _ _ f hf
  have he : range f = ⋃ a ∈ range (Space.rank ∘ f), range f ∩ range (Space.mk a) := by
    ext x
    constructor
    · rintro ⟨k,rfl⟩
      exact mem_iUnion₂.mpr ⟨_,mem_range_self k,mem_range_self k,⟨(f k).val,rfl⟩⟩
    intro hx
    obtain ⟨_,_,hi⟩ := mem_iUnion₂.mp hx
    exact hi.1
  rw [he]
  exact (finite_ranks hf).isClosed_biUnion fun a _ ↦ closed_trace hf a

/-- The nonempty compact tails are filtered with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have : WeakHausdorffSpace Space := weak
  have : T1Space Space := t1_of_weakHausdorff
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),fun x hx ↦ (le_max_left a b).trans
      (show max a b ≤ x.rank from hx),fun x hx ↦ (le_max_right a b).trans
      (show max a b ≤ x.rank from hx)⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨b,hb⟩ := exists_gt x.rank
    exact (hb.not_ge (mem_sInter.mp hx _ (mem_range_self b))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (show Space.mk b (eval 0) ∈ tail b from le_refl b)

end TopologyByExample.EvaluationLevels
