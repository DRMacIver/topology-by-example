/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle025
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Moving a compact family into the common past of its branches

On the branching line with finite switch sets, finitely many branches suffice to
cover the image of a compact source. Move to a time before all their switches.
On the open subspace in which switches are allowed only at zero, one can use the
same time for all points, giving a contraction of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.BranchingLine

private theorem along_history (x : Space) : branch ⟨x.hist, x.fin⟩ x.time = x :=
  Space.ext rfl (inter_eq_self_of_subset_left x.past)

private theorem time_continuous : Continuous Space.time := by
  apply continuous_def.mpr
  intro s hs
  exact fun _ ↦ hs

private def moveTime (c : ℝ) (s : I) (t : ℝ) : ℝ := t - s.val * (t - c)

private def slide (c : ℝ) (s : I) (x : Space) : Space :=
  branch ⟨x.hist, x.fin⟩ (moveTime c s x.time)

private theorem slide_branch {F : Schedule} {c : ℝ} (hc : ∀ t ∈ F.val, c < t)
    (s : I) (t : ℝ) : slide c s (branch F t) = branch F (moveTime c s t) := by
  refine Space.ext rfl ?_
  change (F.val ∩ Iic t) ∩ Iic (moveTime c s t) = F.val ∩ Iic (moveTime c s t)
  ext u
  simp only [mem_inter_iff, mem_Iic]
  refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩
  apply h.2.trans
  by_cases ht : c ≤ t
  · exact sub_le_self _ (mul_nonneg s.property.1 (sub_nonneg.mpr ht))
  exfalso
  have hu := h.2
  unfold moveTime at hu
  nlinarith [hc u h.1, mul_nonneg (sub_nonneg.mpr s.property.2) (sub_nonneg.mpr (le_of_not_ge ht))]

private theorem slide_continuous {Y : Type*} [TopologicalSpace Y] {f : Y → Space}
    (hf : Continuous f) {c : ℝ} (hc : ∀ y, ∀ t ∈ (f y).hist, c < t) :
    Continuous fun p : I × Y ↦ slide c p.1 (f p.2) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  let F : Schedule := ⟨(f p.2).hist, (f p.2).fin⟩
  have ht := time_continuous.comp (hf.comp (continuous_snd (X := I)))
  have hm : Continuous fun z : I × Y ↦ moveTime c z.1 (f z.2).time :=
    ht.sub ((continuous_subtypeVal.comp continuous_fst).mul (ht.sub continuous_const))
  refine ((embedding F).continuous.comp hm).continuousAt.congr ?_
  have he : ∀ᶠ z : I × Y in 𝓝 p, f z.2 ∈ range (branch F) :=
    (hf.comp continuous_snd).continuousAt.preimage_mem_nhds
      ((embedding F).isOpen_range.mem_nhds ⟨_, along_history (f p.2)⟩)
  filter_upwards [he] with z hz
  obtain ⟨t, ht'⟩ := hz
  change branch F (moveTime c z.1 (f z.2).time) = slide c z.1 (f z.2)
  rw [← ht']
  exact (slide_branch (F := F) (hc p.2) _ _).symm

private theorem slide_zero (c : ℝ) (x : Space) : slide c 0 x = x := by
  simpa only [slide, moveTime, show (0 : I).val = 0 from rfl, zero_mul, sub_zero] using
    along_history x

private theorem slide_one {c : ℝ} {x : Space} (hc : ∀ t ∈ x.hist, c < t) :
    slide c 1 x = branch ⟨∅, finite_empty⟩ c := by
  unfold slide moveTime
  rw [show (1 : I).val = 1 from rfl, one_mul, sub_sub_cancel]
  refine Space.ext rfl ?_
  change x.hist ∩ Iic c = ∅ ∩ Iic c
  rw [empty_inter, eq_empty_iff_forall_notMem]
  exact fun t ht ↦ (hc t ht.1).not_ge ht.2

/-- A compact family of points on the branching line contracts by moving to
an instant before every switch recorded in the family. -/
theorem nullhomotopic_of_compact {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (f : C(Y, Space)) : f.Nullhomotopic := by
  obtain ⟨A, hA⟩ := (isCompact_range f.continuous).elim_finite_subcover
    (fun F ↦ range (branch F)) (fun F ↦ (embedding F).isOpen_range)
    (fun x _ ↦ mem_iUnion.mpr ⟨⟨x.hist, x.fin⟩, _, along_history x⟩)
  obtain ⟨b, hb⟩ := (A.finite_toSet.biUnion (fun F _ ↦ F.property)).bddBelow
  have hc (y : Y) (t : ℝ) (ht : t ∈ (f y).hist) : b - 1 < t := by
    obtain ⟨F, hF, u, hu⟩ := mem_iUnion₂.mp (hA (mem_range_self y))
    rw [← hu] at ht
    exact lt_of_lt_of_le (sub_lt_self b zero_lt_one) (hb (mem_iUnion₂.mpr ⟨F, hF, ht.1⟩))
  refine ⟨branch ⟨∅, finite_empty⟩ (b - 1), ⟨{
    toFun z := slide (b - 1) z.1 (f z.2)
    continuous_toFun := slide_continuous f.continuous hc
    map_zero_left := fun y ↦ slide_zero _ _
    map_one_left := fun y ↦ slide_one (hc y) }⟩⟩

/-- Every sphere map into the branching line is nullhomotopic. -/
theorem weakly_contractible : LocalHomotopy.WeakContractible Space :=
  ⟨inferInstance, fun _ f ↦ nullhomotopic_of_compact f⟩

end TopologyByExample.BranchingLine

namespace TopologyByExample.ForkedRealLine

open BranchingLine

/-- The fork has just one possible switch, at time zero. -/
def fork : Set BranchingLine.Space := {x | x.hist ⊆ {0}}

/-- Two copies of the real line joined along the open negative half-line. -/
abbrev Space := ↥fork

private theorem open_fork : IsOpen fork := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨range (branch ⟨x.hist, x.fin⟩), ?_, (embedding _).isOpen_range, _, along_history x⟩
  rintro _ ⟨t, rfl⟩
  exact fun _ h ↦ hx h.1

/-- The one-dimensional charts restrict to the open fork. -/
theorem charts : LocalModels.Charts Space ℝ :=
  ⟨fun x ↦ LocalModels.At.pull open_fork.isOpenEmbedding_subtypeVal
    (BranchingLine.charts.out x.val)⟩

private def base (t : ℝ) : Space :=
  ⟨branch ⟨∅, finite_empty⟩ t, fun _ h ↦ h.1.elim⟩

private def other (t : ℝ) : Space :=
  ⟨branch ⟨{0}, finite_singleton _⟩ t, fun _ h ↦ h.1⟩

private theorem origins_ne : base 0 ≠ other 0 := by
  intro h
  have he := congrArg (fun x : Space ↦ x.val.hist) h
  have hs : (0 : ℝ) ∈ (other 0).val.hist := ⟨rfl, le_rfl⟩
  rw [← he] at hs
  exact hs.1.elim

instance : Nontrivial Space := ⟨base 0, other 0, origins_ne⟩

/-- Moving to time minus one contracts the entire fork. -/
theorem contractible : ContractibleSpace Space := by
  have hc (x : Space) (t : ℝ) (ht : t ∈ x.val.hist) : -1 < t := by
    obtain rfl : t = 0 := x.property ht
    exact neg_one_lt_zero
  refine (contractible_iff_id_nullhomotopic Space).mpr ⟨base (-1), ⟨{
    toFun z := ⟨slide (-1) z.1 z.2.val, fun _ h ↦ z.2.property h.1⟩
    continuous_toFun := (slide_continuous continuous_subtypeVal hc).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (slide_zero _ _)
    map_one_left := fun x ↦ Subtype.ext (slide_one (hc x)) }⟩⟩

private theorem neg_unique (x : Space) (h : x.val.time < 0) : x = base x.val.time := by
  refine Subtype.ext (BranchingLine.Space.ext rfl ?_)
  change x.val.hist = ∅ ∩ Iic x.val.time
  rw [empty_inter, eq_empty_iff_forall_notMem]
  intro t ht
  obtain rfl : t = 0 := x.property ht
  exact h.not_ge (x.val.past ht)

/-- The two origins are simultaneous limits from the left. A negative time
has a single point in its fibre, so neither origin can be moved there. -/
theorem not_homogeneous : ¬ HomogeneousSpace Space := by
  intro h
  obtain ⟨e, he⟩ := h.out (base 0) (base (-1))
  let f (x : Space) := (e x).val.time
  have hf : Continuous f := time_continuous.comp (continuous_subtypeVal.comp e.continuous)
  have hb : Continuous base := (embedding ⟨∅, finite_empty⟩).continuous.subtype_mk _
  have ho : Continuous other := (embedding ⟨{0}, finite_singleton _⟩).continuous.subtype_mk _
  have eq : f (base 0) = f (other 0) := by
    refine tendsto_nhds_unique_of_eventuallyEq
      ((hf.comp hb).continuousAt.continuousWithinAt (s := Iio 0))
      ((hf.comp ho).continuousAt.continuousWithinAt (s := Iio 0)) ?_
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact congrArg f (neg_unique (other t) ht).symm
  have hi : (e (other 0)).val.time = -1 := eq.symm.trans (congrArg
    (fun x : Space ↦ x.val.time) he)
  apply origins_ne
  apply e.injective
  exact he.trans ((neg_unique _ (hi.trans_lt neg_one_lt_zero)).trans
    (congrArg base hi)).symm

end TopologyByExample.ForkedRealLine
