/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.LongRationalRay

/-!
# Trees of real-valued histories with the topology of strict upper cones

An ancestor has the corresponding initial segment of the history.
There is a branching in uncountably many directions at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BranchingRay

/-- A bounded history with a specified height. -/
structure Space (L : Type) [LinearOrder L] where
  /-- Height of this node. -/
  ht : L
  /-- Values of the history, padded with zeros. -/
  hist : L → ℝ
  /-- Padding past the end of the history. -/
  stop : ∀ i, ht ≤ i → hist i = 0
  /-- Histories are eventually zero towards the root. -/
  start : ∃ b, ∀ i < b, hist i = 0

variable {L : Type} [LinearOrder L]

/-- A point of the common zero branch. -/
def root (t : L) : Space L := ⟨t, fun _ ↦ 0, fun _ _ ↦ rfl, t, fun _ _ ↦ rfl⟩

instance [Nonempty L] : Nonempty (Space L) := ⟨root (Classical.arbitrary L)⟩

@[ext] theorem ext {x y : Space L} (h : x.ht = y.ht)
    (he : ∀ i < x.ht, x.hist i = y.hist i) : x = y := by
  have hh : x.hist = y.hist := by
    funext i
    rcases lt_or_ge i x.ht with hi | hi
    · exact he _ hi
    rw [x.stop _ hi, y.stop _ (h ▸ hi)]
  cases x; cases y; congr

instance : PartialOrder (Space L) where
  le x y := x.ht ≤ y.ht ∧ ∀ i < x.ht, x.hist i = y.hist i
  le_refl _ := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, fun i hi ↦
    (h.2 i hi).trans (k.2 i (hi.trans_le h.1))⟩
  le_antisymm _ _ h k := ext (le_antisymm h.1 k.1) h.2

theorem lt_iff {x y : Space L} :
    x < y ↔ x.ht < y.ht ∧ ∀ i < x.ht, x.hist i = y.hist i := by
  constructor
  · intro h
    exact ⟨h.le.1.lt_of_ne (fun he ↦ h.ne (ext he h.le.2)), h.le.2⟩
  rintro ⟨ht, h⟩
  exact lt_of_le_of_ne ⟨ht.le, h⟩ (fun he ↦ ht.ne (congrArg Space.ht he))

theorem chain {x y z : Space L} (hx : x ≤ z) (hy : y ≤ z) (h : x.ht ≤ y.ht) :
    x ≤ y := ⟨h, fun _ hi ↦ (hx.2 _ hi).trans (hy.2 _ (hi.trans_le h)).symm⟩

open Classical in
/-- Truncate a history at an earlier height. -/
def cut (x : Space L) (t : L) : Space L where
  ht := t
  hist i := if i < t then x.hist i else 0
  stop _ h := ite_eq_right (not_lt.mpr h)
  start := by
    obtain ⟨b, hb⟩ := x.start
    exact ⟨b, fun i hi ↦ by simp [hb i hi]⟩

theorem cut_lt (x : Space L) {t : L} (h : t < x.ht) : cut x t < x :=
  lt_iff.mpr ⟨h, fun _ hi ↦ ite_eq_left hi⟩

variable [DenselyOrdered L] [NoMinOrder L]

omit [DenselyOrdered L] in
theorem below (x : Space L) : ∃ y, y < x := by
  obtain ⟨a, ha⟩ := exists_lt x.ht
  exact ⟨_, cut_lt x ha⟩

instance : TopologicalSpace (Space L) where
  IsOpen U := ∀ x ∈ U, ∃ a, a < x ∧ Ioi a ⊆ U
  isOpen_univ x _ := (below x).imp fun a ha ↦ ⟨ha, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨a, ha, hs⟩ := hu x hx.1
    obtain ⟨b, hb, ht⟩ := hv x hx.2
    rcases le_total a.ht b.ht with h | h
    · exact ⟨b, hb, subset_inter ((Ioi_subset_Ioi (chain ha.le hb.le h)).trans hs) ht⟩
    exact ⟨a, ha, subset_inter hs ((Ioi_subset_Ioi (chain hb.le ha.le h)).trans ht)⟩
  isOpen_sUnion S ho x hx := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := ho U hu x h
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

omit [DenselyOrdered L] in
theorem basis {U : Set (Space L)} (hu : IsOpen U) {x : Space L} (hx : x ∈ U) :
    ∃ a, a < x ∧ Ioi a ⊆ U := hu x hx

theorem open_cone (x : Space L) : IsOpen (Ioi x) := by
  intro z h
  obtain ⟨t, ht, ht'⟩ := exists_between (lt_iff.mp h).1
  exact ⟨_, cut_lt z ht', Ioi_subset_Ioi (chain (show x < z from h).le (cut_lt z ht').le ht.le)⟩

theorem spec {x y : Space L} : y ⤳ x ↔ x ≤ y := by
  constructor
  · intro h
    have hm (t : L) (ht : t < x.ht) : cut x t < y :=
      h.mem_open (open_cone _) (cut_lt x ht)
    constructor
    · by_contra! ha
      obtain ⟨t, ht, ht'⟩ := exists_between ha
      exact ht.asymm (lt_iff.mp (hm t ht')).1
    intro i hi
    obtain ⟨t, ht, ht'⟩ := exists_between hi
    exact (ite_eq_left ht).symm.trans ((hm t ht').le.2 i ht)
  intro h
  apply specializes_iff_forall_open.mpr
  intro U hu hx
  obtain ⟨a, ha, hs⟩ := basis hu hx
  exact hs (ha.trans_le h)

instance : T0Space (Space L) :=
  ⟨fun _ _ h ↦ le_antisymm (spec.mp h.symm.specializes) (spec.mp h.specializes)⟩

theorem mono (g : Space L ≃ₜ Space L) : Monotone g :=
  fun _ _ h ↦ spec.mp ((spec.mpr h).map g.continuous)

theorem not_t1 [Nonempty L] : ¬T1Space (Space L) := by
  intro h
  let x := Classical.arbitrary (Space L)
  obtain ⟨y, hy⟩ := below x
  exact hy.ne' (specializes_iff_eq.mp (spec.mpr hy.le))

omit [DenselyOrdered L] [NoMinOrder L] in
theorem common (x : Space L) : ∃ b, ∀ t ≤ b, root t ≤ x := by
  obtain ⟨b, hb⟩ := x.start
  exact ⟨min b x.ht, fun _ ht ↦ ⟨ht.trans (min_le_right _ _),
    fun i hi ↦ (hb i (hi.trans_le (ht.trans (min_le_left _ _)))).symm⟩⟩

theorem connected : PreconnectedSpace (Space L) := by
  constructor
  rintro U V hu hv hcover ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨b, hb⟩ := common x
  obtain ⟨c, hc⟩ := common y
  rcases hcover (mem_univ (root (min b c))) with h | h
  · exact ⟨y, trivial, (spec.mpr (hc _ (min_le_right b c))).mem_open hu h, hy⟩
  exact ⟨x, trivial, hx, (spec.mpr (hb _ (min_le_left b c))).mem_open hv h⟩

theorem noncompact [Nonempty L] : ¬CompactSpace (Space L) := by
  intro h
  have hcov : (univ : Set (Space L)) ⊆ ⋃ x, Ioi x := fun z _ ↦
    mem_iUnion.mpr (below z)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover Ioi open_cone hcov
  obtain ⟨b, hb⟩ := (s.finite_toSet.image Space.ht).bddBelow
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hs (mem_univ (root b)))
  obtain ⟨hxs, hlt⟩ := mem_iUnion.mp hx
  exact (lt_iff.mp hlt).1.not_ge (hb (mem_image_of_mem Space.ht hxs))

omit [DenselyOrdered L] [NoMinOrder L] in
theorem fork [NoMaxOrder L] (x : Space L) (r : ℝ) :
    ∃ y, x < y ∧ y.hist x.ht = r := by
  obtain ⟨t, ht⟩ := exists_gt x.ht
  let y : Space L :=
    { ht := t
      hist := update x.hist x.ht r
      stop := fun i hi ↦ (update_of_ne (ht.trans_le hi).ne' _ _).trans
        (x.stop i (ht.le.trans hi))
      start := by
        obtain ⟨b, hb⟩ := x.start
        refine ⟨min b x.ht, fun i hi ↦ ?_⟩
        rw [update_of_ne (hi.trans_le (min_le_right _ _)).ne]
        exact hb i (hi.trans_le (min_le_left _ _)) }
  exact ⟨y, lt_iff.mpr ⟨ht, fun _ hi ↦ (update_of_ne hi.ne _ _).symm⟩, update_self ..⟩

theorem nonseparable [NoMaxOrder L] [Nonempty L] : ¬SeparableSpace (Space L) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space L)
  let x := Classical.arbitrary (Space L)
  obtain ⟨r, -, hr⟩ := not_subset.mp (fun h ↦
    not_countable_univ ((hc.image fun z ↦ z.hist x.ht).mono h))
  obtain ⟨y, hy, hr'⟩ := fork x r
  obtain ⟨z, hz, -⟩ := fork y r
  obtain ⟨w, hw, hle⟩ := hd.exists_mem_open (open_cone y) ⟨z, hz⟩
  exact hr ⟨w, hw, ((show y < w from hle).le.2 _ (lt_iff.mp hy).1).symm.trans hr'⟩

end TopologyByExample.BranchingRay
