/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Ray

/-!
# Coordinates of the subcontinua of the winding ray

The heights and the extreme points along each arm vary continuously.
A subcontinuum of the limiting triod that meets the interior of every
arm is determined by its three extreme points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- The hyperspace of subcontinua. -/
abbrev A := {K : NonemptyCompacts X // IsConnected (K : Set X)}

instance : CompactSpace A :=
  isCompact_iff_compactSpace.mp TbeOp0932.isClosed_connected_compacts.isCompact

/-- The underlying set of a subcontinuum. -/
def pts (a : A) : Set X := a.val

theorem pts_ext {a b : A} (he : pts a = pts b) : a = b :=
  Subtype.ext (NonemptyCompacts.ext he)

/-- Lowest height. -/
def lo (a : A) := sInf (ht '' pts a)

/-- Highest height. -/
def hi (a : A) := sSup (ht '' pts a)

/-- Greatest coordinate in the direction of a given arm. -/
def tip (a : A) (i : L) := sSup ((fun x => pos x i) '' pts a)

/-- Deficits of the three extreme coordinates from one. -/
def loss (a : A) (i : L) : ℝ := 1 - tip a i

theorem lo_min (a : A) : IsLeast (ht '' pts a) (lo a) :=
  (a.val.isCompact.image ht_c).isLeast_sInf (a.val.nonempty.image _)

theorem hi_max (a : A) : IsGreatest (ht '' pts a) (hi a) :=
  (a.val.isCompact.image ht_c).isGreatest_sSup (a.val.nonempty.image _)

theorem tip_max (a : A) (i : L) : IsGreatest ((fun x => pos x i) '' pts a) (tip a i) :=
  (a.val.isCompact.image ((continuous_apply i).comp pos_c)).isGreatest_sSup (a.val.nonempty.image _)

private theorem extreme_c {Y : Type*} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    {f : X → Y} {m : A → Y} (hf : Continuous f)
    (hm : ∀ a : A, IsGreatest (f '' pts a) (m a)) : Continuous m := by
  apply OrderTopology.continuous_iff.mpr
  intro y
  constructor
  · have e : m ⁻¹' Ioi y = {a : A | (pts a ∩ f ⁻¹' Ioi y).Nonempty} := by
      ext a
      change y < m a ↔ _
      constructor
      · intro h
        obtain ⟨x, hx, he⟩ := (hm a).1
        exact ⟨x, hx, show y < f x by rwa [he]⟩
      · rintro ⟨x, hx, hy⟩
        exact lt_of_lt_of_le (show y < f x from hy) ((hm a).2 ⟨x, hx, rfl⟩)
    rw [e]
    exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen
      (isOpen_Ioi.preimage hf)).preimage continuous_subtypeVal
  · have e : m ⁻¹' Iio y = {a : A | pts a ⊆ f ⁻¹' Iio y} := by
      ext a
      change m a < y ↔ _
      constructor
      · exact fun h x hx => lt_of_le_of_lt ((hm a).2 ⟨x, hx, rfl⟩) h
      · intro h
        obtain ⟨x, hx, he⟩ := (hm a).1
        exact he ▸ (show f x < y from h hx)
    rw [e]
    exact (NonemptyCompacts.isOpen_subsets_of_isOpen
      (isOpen_Iio.preimage hf)).preimage continuous_subtypeVal

theorem lo_c : Continuous lo :=
  extreme_c (Y := ℝᵒᵈ) (f := ht) (m := lo) ht_c lo_min

theorem hi_c : Continuous hi := extreme_c ht_c hi_max

theorem loss_c : Continuous loss :=
  continuous_pi fun i => continuous_const.sub
    (extreme_c ((continuous_apply i).comp pos_c) (fun a => tip_max a i))

private theorem coords {x : X} {i : L} (hx : pos x i ≠ 0) :
    pos x = arm i (pos x i) ∧ 0 < pos x i := by
  have hf : pos x ∈ fork := x.property.1.2
  obtain ⟨j, t, ht, he⟩ := mem_iUnion.mp hf
  rw [← he] at hx ⊢
  by_cases h : i = j
  · subst j
    simp only [arm, Pi.single_eq_same] at hx ⊢
    exact ⟨trivial, ht.1.lt_of_ne (Ne.symm hx)⟩
  · exact (hx (Pi.single_eq_of_ne h _)).elim

private theorem full_arm (a : A) (h : ∀ i, loss a i < 1) (i : L) :
    Icc (0 : ℝ) (tip a i) ⊆ arm i ⁻¹' (pos '' pts a) := by
  have hp (j : L) : 0 < tip a j := by simpa [loss] using h j
  obtain ⟨j, hj⟩ := exists_ne i
  obtain ⟨x, hx, hx'⟩ := (tip_max a j).1
  obtain ⟨y, hy, hy'⟩ := (tip_max a i).1
  change pos x j = tip a j at hx'
  change pos y i = tip a i at hy'
  have hx0 : pos x i = 0 := by
    rw [(coords (hx'.trans_ne (hp j).ne')).1]
    exact Pi.single_eq_of_ne hj.symm _
  rw [← closure_Ioc (hp i).ne]
  apply closure_minimal _ ((a.val.isCompact.image pos_c).isClosed.preimage (arm_c i))
  rintro t ⟨ht, ht'⟩
  obtain ⟨w, hw, he⟩ := a.property.2.intermediate_value hx hy
    ((continuous_apply i).comp pos_c).continuousOn
    (show t ∈ Icc (pos x i) (pos y i) by rw [hx0, hy']; exact ⟨ht.le, ht'⟩)
  change pos w i = t at he
  exact ⟨w, hw, (coords (he.trans_ne ht.ne')).1.trans (congrArg (arm i) he)⟩

private theorem limit_subset {a b : A} (ha : hi a = 0) (hb : hi b = 0)
    (he : loss a = loss b) (h : ∀ i, loss b i < 1) : pts a ⊆ pts b := by
  intro x hx
  have hf : pos x ∈ fork := x.property.1.2
  obtain ⟨i, t, htm, heq⟩ := mem_iUnion.mp hf
  have htip : tip a i = tip b i := sub_right_inj.mp (congrFun he i)
  have hl : t ≤ tip b i := by
    rw [← htip]
    exact (tip_max a i).2 ⟨x, hx, by simp [← heq, arm]⟩
  obtain ⟨y, hy, hye⟩ := full_arm b h i ⟨htm.1, hl⟩
  have hzero (k : A) (hk : hi k = 0) (u : X) (hu : u ∈ pts k) : ht u = 0 :=
    le_antisymm (((hi_max k).2 ⟨u, hu, rfl⟩).trans_eq hk) u.property.1.1.1
  have hexy : y = x := Subtype.ext (Prod.ext
    ((hzero b hb y hy).trans (hzero a ha x hx).symm) (hye.trans heq))
  exact hexy ▸ hy

/-- A subcontinuum reaching all three arms is determined on the triod by its deficits. -/
theorem limit_ext {a b : A} (ha : hi a = 0) (hb : hi b = 0)
    (he : loss a = loss b) (h : ∀ i, loss a i < 1) : a = b :=
  pts_ext (Subset.antisymm (limit_subset ha hb he (he ▸ h)) (limit_subset hb ha he.symm h))

/-- Each triple of deficits is realized on the limiting triod. -/
theorem limit_exists (d : V) (h : ∀ i, d i ∈ Icc (0 : ℝ) 1) :
    ∃ a : A, hi a = 0 ∧ loss a = d := by
  have hp (i : L) : 0 ≤ 1 - d i := sub_nonneg.mpr (h i).2
  let s (i : L) := Icc (0 : ℝ) (1 - d i)
  have h0 (i : L) : 0 ∈ s i := ⟨le_rfl, hp i⟩
  let g (i : L) (t : ↥(s i)) := base (arm i t) (mem_fork
    ⟨t.property.1, t.property.2.trans (sub_le_self _ (h i).1)⟩)
  have gc (i : L) : Continuous (g i) :=
    (continuous_const.prodMk ((arm_c i).comp continuous_subtypeVal)).subtype_mk _
  have hs (i : L) : IsCompact (range (g i)) ∧ IsPreconnected (range (g i)) := by
    have : CompactSpace ↥(s i) := isCompact_iff_compactSpace.mp isCompact_Icc
    have : PreconnectedSpace ↥(s i) := isPreconnected_iff_preconnectedSpace.mp
      isPreconnected_Icc
    exact ⟨isCompact_range (gc i), isPreconnected_range (gc i)⟩
  let K := ⋃ i, range (g i)
  have hn : (⋂ i, range (g i)).Nonempty := by
    refine ⟨g 0 ⟨0, h0 0⟩, mem_iInter.mpr fun i => ⟨⟨0, h0 i⟩, ?_⟩⟩
    apply Subtype.ext
    change ((0 : ℝ), arm i 0) = (0, arm 0 0)
    simp [arm]
  have ne : K.Nonempty := hn.mono ((iInter_subset _ 0).trans (subset_iUnion _ 0))
  let a : A := ⟨⟨⟨K, isCompact_iUnion fun i => (hs i).1⟩, ne⟩,
    ne, isPreconnected_iUnion hn fun i => (hs i).2⟩
  refine ⟨a, ?_, ?_⟩
  · obtain ⟨x, hx, he⟩ := (hi_max a).1
    obtain ⟨i, t, rfl⟩ := mem_iUnion.mp (show x ∈ K from hx)
    exact he.symm
  · funext i
    have he : tip a i = 1 - d i := by
      apply le_antisymm
      · obtain ⟨x, hx, he⟩ := (tip_max a i).1
        obtain ⟨j, t, rfl⟩ := mem_iUnion.mp (show x ∈ K from hx)
        rw [← he]
        change arm j t i ≤ 1 - d i
        by_cases hij : i = j
        · subst j
          simpa [arm] using t.property.2
        · rw [arm, Pi.single_eq_of_ne hij]
          exact hp i
      · let t : ↥(s i) := ⟨1 - d i, hp i, le_rfl⟩
        refine (tip_max a i).2 ⟨g i t, mem_iUnion.mpr ⟨i, t, rfl⟩, ?_⟩
        change arm i (1 - d i) i = 1 - d i
        simp [arm]
    simp [loss, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
