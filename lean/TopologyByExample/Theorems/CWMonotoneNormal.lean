/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.Theorems.CWOpenContraction

/-!
# Monotone normality of CW complexes

A neighbourhood on a cell extends radially into higher cells. The available
radius inside the original open set controls the extension, giving the cross
membership property by comparing distances at a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Set Topology Metric NormedSpace
open Topology.CWComplex

namespace TopologyByExample
namespace CWMonotoneNormal

open CWOpenContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable [CWComplex (univ : Set X)] {n : ℕ} (b : Seed X)

private def safe (i : Index X n) (v : E n) (d : ℝ) : Prop :=
  ∃ (w : E n) (r : ℝ), dist v w + d < r ∧
    MapsTo (phi i) (ball w r ∩ closedBall 0 1) b.U

private lemma use_safe {i : Index X n} {v w : E n} {d : ℝ} (h : safe b i v d)
    (hw : w ∈ closedBall (0 : E n) 1) (hd : dist v w ≤ d) : phi i w ∈ b.U := by
  obtain ⟨p, r, hr, hsub⟩ := h
  apply hsub
  refine ⟨mem_ball.mpr ?_, hw⟩
  linarith [dist_triangle w v p, dist_comm w v]

private lemma safe_zero {i : Index X n} {v : E n} (hv : v ∈ closedBall (0 : E n) 1)
    (h : phi i v ∈ b.U) : safe b i v 0 := by
  have hh := (RelCWComplex.continuousOn n i) v hv (b.op.mem_nhds h)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhdsWithin_iff.mp hh
  exact ⟨v, r, by simpa using hr, hs⟩

private lemma safe_open (i : Index X n) {f : Y → E n} (hf : Continuous f)
    {d : Y → ℝ} (hd : Continuous d) : IsOpen {y | safe b i (f y) (d y)} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro y ⟨p, r, hr, h⟩
  exact ⟨_, fun z hz ↦ ⟨p, r, hz, h⟩,
    isOpen_lt ((hf.dist continuous_const).add hd) continuous_const, hr⟩

private def fresh (i : Index X n) (v : E n) : Prop :=
  b.x ∈ openCell n i ∧ dist v ((phi i).symm b.x) < 1 - ‖v‖ ∧
    safe b i v (dist v ((phi i).symm b.x))

private def accept [T2Space X] (z : X) : Prop :=
  let i := (owner z).2
  let v := (phi i).symm z
  if (owner z).1 ≤ (owner b.x).1 then fresh b i v
  else if _hv : v ≠ 0 then
    safe b i v (1 - ‖v‖) ∧ accept (phi i (normalize v))
  else False
termination_by (owner z).1
decreasing_by exact lower (boundary i _hv)

variable [T2Space X]

private lemma step (i : Index X n) {v : E n} (hv : v ∈ ball (0 : E n) 1) :
    accept b (phi i v) ↔
      if n ≤ (owner b.x).1 then fresh b i v
      else v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  classical
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  rw [accept, ho]
  simp only [he, dite_eq_ite]
  split
  · rfl
  split <;> simp_all

private lemma mem (z : X) (h : accept b z) : z ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  rw [← he, step b i hv] at h
  rw [← he]
  split at h
  · exact use_safe b h.2.2 (ball_subset_closedBall hv)
      ((dist_self v).trans_le dist_nonneg)
  exact use_safe b h.2.1 (ball_subset_closedBall hv)
    ((dist_self v).trans_le (sub_nonneg.mpr (mem_ball_zero_iff.mp hv).le))

private lemma rank (z : X) (h : accept b z) : (owner b.x).1 ≤ (owner z).1 := by
  by_contra! he
  have hz : z ∈ openCell (owner z).1 (owner z).2 := (owner_exists z).choose_spec
  obtain ⟨v, hv, hl⟩ := hz
  have hs := (step b (owner z).2 hv).mp (hl.symm ▸ h)
  rw [ite_eq_left he.le] at hs
  have hm := congrArg Sigma.fst (owner_eq hs.1)
  exact he.ne hm.symm

private lemma centre : accept b b.x := by
  have h : b.x ∈ openCell (owner b.x).1 (owner b.x).2 := (owner_exists b.x).choose_spec
  obtain ⟨hv, he⟩ := inverse_mem h
  have hs := safe_zero b (i := (owner b.x).2) (ball_subset_closedBall hv)
    (he.symm ▸ b.mem)
  have hd := mem_ball_zero_iff.mp hv
  have ha : accept b (phi (owner b.x).2 ((phi (owner b.x).2).symm b.x)) := by
    rw [step b _ hv, ite_eq_left le_rfl]
    exact ⟨h, by rw [dist_self]; linarith, by rwa [dist_self]⟩
  rwa [he] at ha

private lemma seed_pull (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ fresh b i v := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_left hn]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hl : (owner (phi i v)).1 < n :=
    lower (cellFrontier_subset_skeletonLT n i ⟨v, mem_sphere_zero_iff_norm.mpr he, rfl⟩)
  exact iff_of_false (fun h ↦ (hl.trans_le hn).not_ge (rank b _ h)) fun h ↦ by
    have := h.2.1
    linarith [dist_nonneg (x := v) (y := (phi i).symm b.x)]

private lemma collar_pull (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_right hn.not_ge]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hne : v ≠ 0 := norm_ne_zero_iff.mp (by rw [he]; exact one_ne_zero)
  rw [normalize_eq_self_of_norm_eq_one he, he, sub_self]
  exact ⟨fun h ↦ ⟨hne, safe_zero b hv (mem b _ h), h⟩, fun h ↦ h.2.2⟩

private lemma seed_open (i : Index X n) (hn : n ≤ (owner b.x).1) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  have hd : Continuous (fun v : Disk n ↦ dist v.val ((phi i).symm b.x)) :=
    continuous_subtypeVal.dist continuous_const
  have ho : IsOpen {v : Disk n | b.x ∈ openCell n i} := isOpen_const
  convert ho.inter ((isOpen_lt hd (continuous_const.sub continuous_subtypeVal.norm)).inter
    (safe_open b i continuous_subtypeVal hd)) using 1
  · ext v
    exact seed_pull b i hn v.property

private lemma collar_open (i : Index X n) (hn : (owner b.x).1 < n)
    (h : IsClosed (skeletonLT (univ : Set X) n \ {x | accept b x} : Set X)) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  let D := {v : Disk n | v.val ≠ 0}
  have ho : IsOpen D := isOpen_ne_fun continuous_subtypeVal continuous_const
  let f (v : D) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have he (v : D) : f v ≠ 0 := v.property
  have hc : IsOpen {v : D | accept b (phi i (normalize (f v)))} := by
    convert (h.preimage (target_cont i hf he)).isOpen_compl using 1
    ext v
    have hb : phi i (normalize (f v)) ∈ skeletonLT (univ : Set X) n := boundary i (he v)
    simp [hb]
  have hs : IsOpen {v : D | safe b i (f v) (1 - ‖f v‖)} :=
    safe_open b i hf (continuous_const.sub hf.norm)
  convert ho.isOpenMap_subtypeVal _ (hs.inter hc) using 1
  ext v
  rw [show v ∈ {w | accept b (chart i w)} ↔ _ from collar_pull b i hn v.property]
  exact ⟨fun h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩, by
    rintro ⟨w, hw, rfl⟩
    exact ⟨w.property, hw⟩⟩

private lemma of_cells (S : Set X)
    (h : ∀ m (j : Index X m), (S ∩ openCell m j).Nonempty →
      closedCell m j ⊆ S ∧ IsClosed (closedCell m j \ {x | accept b x})) :
    IsClosed (S \ {x | accept b x}) := by
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
    (C := (univ : Set X)) (subset_univ _)
  intro n _ j
  by_cases he : (S ∩ openCell n j).Nonempty
  · obtain ⟨hs, hg⟩ := h n j he
    right
    convert hg using 1
    ext y
    exact ⟨fun ⟨⟨_, ht⟩, hy⟩ ↦ ⟨hy, ht⟩, fun ⟨hy, ht⟩ ↦ ⟨⟨hs hy, ht⟩, hy⟩⟩
  exact .inl (Set.disjoint_left.mpr fun y hy hc ↦ he ⟨y, hy.1, hc⟩)

private lemma each (n : ℕ) (i : Index X n) : IsClosed (closedCell n i \ {x | accept b x}) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have ho : IsOpen {v : Disk n | accept b (chart i v)} := by
      by_cases hn : n ≤ (owner b.x).1
      · exact seed_open b i hn
      apply collar_open b i (not_le.mp hn)
      apply of_cells
      rintro m j ⟨y, hy, hj⟩
      have hm := lower hy
      rw [owner_eq hj] at hm
      change m < n at hm
      refine ⟨(closedCell_subset_skeletonLT m j).trans (skeletonLT_mono ?_), ih _ hm j⟩
      norm_cast
    convert (ho.isClosed_compl.isCompact.image (chart_cont i)).isClosed using 1
    rw [chart_range]
    ext y
    constructor
    · rintro ⟨⟨v, rfl⟩, hv⟩
      exact ⟨v, hv, rfl⟩
    rintro ⟨v, hv, rfl⟩
    exact ⟨mem_range_self _, hv⟩

private lemma open_set : IsOpen {x | accept b x} := by
  have h := of_cells b univ fun n i _ ↦ ⟨subset_univ _, each b n i⟩
  rw [← compl_eq_univ_sdiff] at h
  exact isClosed_compl_iff.mp h


omit [T2Space X] in
private lemma hit (c : Seed X) {i : Index X n} {v : E n} {d : ℝ}
    (h : fresh b i v) (hs : safe c i v d) (hd : dist v ((phi i).symm b.x) ≤ d) :
    b.x ∈ c.U := by
  obtain ⟨hv, he⟩ := inverse_mem h.1
  exact he ▸ use_safe c hs (ball_subset_closedBall hv) hd

private lemma cross (c : Seed X) (z : X) (hb : accept b z) (hc : accept c z) :
    b.x ∈ c.U ∨ c.x ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  have hb' := (step b i hv).mp (he.symm ▸ hb)
  have hc' := (step c i hv).mp (he.symm ▸ hc)
  split at hb' <;> split at hc'
  · rcases le_total (dist v ((phi i).symm b.x)) (dist v ((phi i).symm c.x)) with h | h
    · exact Or.inl (hit b c hb' hc'.2.2 h)
    exact Or.inr (hit c b hc' hb'.2.2 h)
  · exact Or.inl (hit b c hb' hc'.2.1 hb'.2.1.le)
  · exact Or.inr (hit c b hc' hb'.2.1 hc'.2.1.le)
  have hlt : (owner (phi i (normalize v))).1 < (owner z).1 := lower (boundary i hb'.1)
  exact cross c _ hb'.2.2 hc'.2.2
termination_by (owner z).1
decreasing_by exact hlt

private lemma operator : MonotonicallyNormalSpace X := by
  classical
  let m (x : X) (U : Set X) :=
    if h : IsOpen U ∧ x ∈ U then {z | accept ⟨x, U, h.2, h.1⟩ z} else ∅
  refine ⟨m, ?_, ?_⟩
  · intro x U ho hx
    unfold m
    rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩)]
    exact ⟨open_set _, centre _⟩
  intro x U ho hx y V hp hy h
  unfold m at h
  rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩),
    dite_eq_left (show IsOpen V ∧ y ∈ V from ⟨hp,hy⟩)] at h
  obtain ⟨z, hz, hz'⟩ := h
  exact cross ⟨x,U,hx,ho⟩ ⟨y,V,hy,hp⟩ z hz hz'

/-- Every CW complex is monotonically normal. -/
public theorem monotoneNormal {Z : Type*} [TopologicalSpace Z] [h : CWComplexSpace Z] :
    MonotonicallyNormalSpace Z := by
  have := h.t2
  obtain ⟨hc⟩ := h.cw
  exact operator

end CWMonotoneNormal

end TopologyByExample
