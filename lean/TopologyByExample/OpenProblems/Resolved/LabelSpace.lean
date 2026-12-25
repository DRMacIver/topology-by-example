/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidLabels
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity

/-!
# A metrizable space of labelled points

Every label `i` belongs to a class, which consists of a number `t` and a finite sequence `u` of
natural numbers. The space consists of the points `pt j i`, where `j` is a natural number and `i` a
label, and of one more point `infty`. For fixed `j`, the points with labels of class `(t, u ++ [n])`
converge to a point with label `i` of class `(t, u)` if `n` runs through a sequence for which `c n`
converges to the real number that belongs to the label `i`; here `c` is a sequence which lists a
dense subset of the unit interval such that each value occurs infinitely often. The points `pt j i`
converge to `infty` if `height t j` tends to infinity, where `height t` has the value `t` on an
initial segment of length `t + 1` and then decreases in steps of one to zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

/-- The real number that belongs to a label. -/
noncomputable def lab : Idx → ℝ := exists_rigid.choose

theorem lab_injective : Injective lab := exists_rigid.choose_spec.1

theorem lab_mem (i : Idx) : lab i ∈ Icc (0 : ℝ) 1 := exists_rigid.choose_spec.2.1 i

theorem lab_rigid {G : Set (ℝ × ℝ)} (hG : IsGraph G) :
    ∃ g : Idx, ∀ i j, i < j → (lab i, lab j) ∈ G → j ≤ g := exists_rigid.choose_spec.2.2 G hG

/-- The class of a label. -/
noncomputable def cls : Idx → ℕ × List ℕ := (exists_classes (ℕ × List ℕ)).choose

theorem exists_cls (s : ℕ × List ℕ) (g : Idx) : ∃ i, g < i ∧ cls i = s :=
  (exists_classes (ℕ × List ℕ)).choose_spec s g

/-- A sequence in the unit interval with dense range which takes each value infinitely often. -/
noncomputable def cseq (n : ℕ) : ℝ := TopologicalSpace.denseSeq (Icc (0 : ℝ) 1) n.unpair.1

theorem cseq_mem (n : ℕ) : cseq n ∈ Icc (0 : ℝ) 1 := Subtype.property _

/-- The filter of large numbers `n` for which `cseq n` is close to `x`. -/
@[expose] noncomputable def near (x : ℝ) : Filter ℕ := atTop ⊓ comap cseq (𝓝 x)

theorem near_neBot {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) : (near x).NeBot := by
  refine inf_neBot_iff.2 fun {s} hs {s'} hs' ↦ ?_
  obtain ⟨N, hN⟩ := mem_atTop_sets.1 hs
  obtain ⟨V, hV, hVs⟩ := hs'
  obtain ⟨m, hm⟩ := (TopologicalSpace.denseRange_denseSeq (Icc (0 : ℝ) 1)).exists_mem_open
    (isOpen_interior (s := (Subtype.val ⁻¹' V : Set (Icc (0 : ℝ) 1)))) ⟨⟨x, hx⟩,
    mem_interior_iff_mem_nhds.2
      (continuous_subtypeVal.continuousAt hV)⟩
  refine ⟨Nat.pair m N, hN _ (Nat.right_le_pair m N), hVs ?_⟩
  have h : TopologicalSpace.denseSeq (Icc (0 : ℝ) 1) m ∈ Subtype.val ⁻¹' V := interior_subset hm
  simpa [cseq] using h

/-- The distance of `u` to the sequences which are shorter than `k`. -/
@[expose] noncomputable def scale (u : List ℕ) (k : ℕ) : ℝ :=
  if k ≤ u.length then (1 / 2) ^ ((u.take k).sum + k) else 0

/-- Coordinates of a point with sequence `u` and real number `x`. -/
@[expose] noncomputable def coord (u : List ℕ) (x : ℝ) (k : ℕ) : ℝ :=
  scale u k * if k < u.length then cseq (u.getD k 0) else x

theorem scale_nonneg (u : List ℕ) (k : ℕ) : 0 ≤ scale u k := by
  unfold scale
  split_ifs <;> positivity

theorem scale_le_one (u : List ℕ) (k : ℕ) : scale u k ≤ 1 := by
  unfold scale
  split_ifs
  · exact pow_le_one₀ (by norm_num) (by norm_num)
  · exact zero_le_one

theorem scale_pos_iff {u : List ℕ} {k : ℕ} : 0 < scale u k ↔ k ≤ u.length := by
  unfold scale
  split_ifs with h
  · exact iff_of_true (by positivity) h
  · exact iff_of_false (lt_irrefl _) h

theorem coord_nonneg (u : List ℕ) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (k : ℕ) : 0 ≤ coord u x k := by
  unfold coord
  split_ifs
  · exact mul_nonneg (scale_nonneg _ _) (cseq_mem _).1
  · exact mul_nonneg (scale_nonneg _ _) hx.1

theorem coord_le_scale (u : List ℕ) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (k : ℕ) :
    coord u x k ≤ scale u k := by
  unfold coord
  split_ifs
  · exact mul_le_of_le_one_right (scale_nonneg _ _) (cseq_mem _).2
  · exact mul_le_of_le_one_right (scale_nonneg _ _) hx.2

theorem scale_append_of_le {u : List ℕ} {k : ℕ} (hk : k ≤ u.length) (n : ℕ) :
    scale (u ++ [n]) k = scale u k := by
  rw [scale, scale, ite_eq_left hk, ite_eq_left (by simp; omega), List.take_append_of_le_length hk]

theorem scale_append_le {u : List ℕ} {k : ℕ} (hk : u.length < k) (n : ℕ) :
    scale (u ++ [n]) k ≤ (1 / 2) ^ n := by
  unfold scale
  split_ifs with h
  · have h1 : k = (u ++ [n]).length := by simp at h ⊢; omega
    refine pow_le_pow_of_le_one (by norm_num) (by norm_num) ?_
    rw [h1, List.take_length, List.sum_append, List.sum_singleton]
    omega
  · positivity

/-- The height of a point. -/
@[expose] def height (t j : ℕ) : ℕ := t - (j - t)

/-- The points of the space. -/
@[expose] def Pts : Type := Option (ℕ × Idx)

/-- The point at which all strings of labels accumulate. -/
@[expose] def infty : Pts := none

/-- The point with label `i` at the position `j`. -/
@[expose] def pt (j : ℕ) (i : Idx) : Pts := some (j, i)

theorem Pts.cases (w : Pts) : w = infty ∨ ∃ j i, w = pt j i := by
  rcases w with _ | ⟨j, i⟩
  · exact .inl rfl
  · exact .inr ⟨j, i, rfl⟩

theorem pt_ne_infty (j : ℕ) (i : Idx) : pt j i ≠ infty := Option.some_ne_none _

theorem pt_inj {j j' : ℕ} {i i' : Idx} : pt j i = pt j' i' ↔ j = j' ∧ i = i' :=
  (Option.some_injective _).eq_iff.trans Prod.mk_inj

/-- The size of a point, which measures the distance to `infty`. -/
@[expose] noncomputable def size : Pts → ℝ
  | none => 0
  | some (j, i) => (1 / 2) ^ height (cls i).1 j

/-- The scales of a point. -/
@[expose] noncomputable def sc (k : ℕ) : Pts → ℝ
  | none => 0
  | some (_, i) => scale (cls i).2 k

/-- The coordinates of a point. -/
@[expose] noncomputable def co (k : ℕ) : Pts → ℝ
  | none => 0
  | some (_, i) => coord (cls i).2 (lab i) k

open Classical in
/-- The indicator function of the points with position `j` and first class component `t`. -/
@[expose] noncomputable def ind (q : ℕ × ℕ) : Pts → ℝ
  | none => 0
  | some (j, i) => if (j, (cls i).1) = q then 1 else 0

/-- The embedding which defines the topology. -/
@[expose] noncomputable def emb (w : Pts) : ℝ × (ℕ × ℕ → ℝ) × (ℕ → ℝ) × (ℕ → ℝ) :=
  (size w, fun q ↦ size w * ind q w, fun k ↦ size w * sc k w, fun k ↦ size w * co k w)

theorem size_pt (j : ℕ) (i : Idx) : size (pt j i) = (1 / 2) ^ height (cls i).1 j := rfl

theorem size_infty : size infty = 0 := rfl

theorem sc_pt (k j : ℕ) (i : Idx) : sc k (pt j i) = scale (cls i).2 k := rfl

theorem co_pt (k j : ℕ) (i : Idx) : co k (pt j i) = coord (cls i).2 (lab i) k := rfl

open Classical in
theorem ind_pt (q : ℕ × ℕ) (j : ℕ) (i : Idx) :
    ind q (pt j i) = if (j, (cls i).1) = q then 1 else 0 := rfl

theorem size_pos (j : ℕ) (i : Idx) : 0 < size (pt j i) := by
  rw [size_pt]
  positivity

theorem size_nonneg (w : Pts) : 0 ≤ size w := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact le_rfl
  · exact (size_pos j i).le

theorem ind_mem (q : ℕ × ℕ) (w : Pts) : ind q w ∈ Icc (0 : ℝ) 1 := by
  classical
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact ⟨le_rfl, zero_le_one⟩
  · rw [ind_pt]
    split_ifs
    · exact ⟨zero_le_one, le_rfl⟩
    · exact ⟨le_rfl, zero_le_one⟩

theorem sc_mem (k : ℕ) (w : Pts) : sc k w ∈ Icc (0 : ℝ) 1 := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact ⟨le_rfl, zero_le_one⟩
  · exact ⟨scale_nonneg _ _, scale_le_one _ _⟩

theorem co_mem (k : ℕ) (w : Pts) : co k w ∈ Icc (0 : ℝ) 1 := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact ⟨le_rfl, zero_le_one⟩
  · exact ⟨coord_nonneg _ (lab_mem i) _, (coord_le_scale _ (lab_mem i) _).trans (scale_le_one _ _)⟩

noncomputable instance : TopologicalSpace Pts := .induced emb inferInstance

theorem emb_isInducing : IsInducing emb := ⟨rfl⟩

theorem emb_injective : Injective emb := fun w w' h ↦ by
  classical
  have h1 : size w = size w' := congrArg Prod.fst h
  rcases w.cases with rfl | ⟨j, i, rfl⟩ <;> rcases w'.cases with rfl | ⟨j', i', rfl⟩
  · rfl
  · exact ((size_pos j' i').ne h1).elim
  · exact ((size_pos j i).ne' h1).elim
  · have h0 := (size_pos j i).ne'
    have h2 : ind (j', (cls i').1) (pt j i) = ind (j', (cls i').1) (pt j' i') := by
      have := congrFun (congrArg (fun p ↦ p.2.1) h) (j', (cls i').1)
      simp only [emb] at this
      rw [← h1] at this
      exact mul_left_cancel₀ h0 this
    have h3 (k : ℕ) : sc k (pt j i) = sc k (pt j' i') := by
      have := congrFun (congrArg (fun p ↦ p.2.2.1) h) k
      simp only [emb] at this
      rw [← h1] at this
      exact mul_left_cancel₀ h0 this
    have h4 (k : ℕ) : co k (pt j i) = co k (pt j' i') := by
      have := congrFun (congrArg (fun p ↦ p.2.2.2) h) k
      simp only [emb] at this
      rw [← h1] at this
      exact mul_left_cancel₀ h0 this
    have h5 : (j, (cls i).1) = (j', (cls i').1) := by
      rw [ind_pt, ind_pt, ite_eq_left rfl] at h2
      by_contra h
      rw [ite_eq_right h] at h2
      exact zero_ne_one h2
    have h6 (k : ℕ) : k ≤ (cls i).2.length ↔ k ≤ (cls i').2.length := by
      rw [← scale_pos_iff, ← scale_pos_iff]
      exact iff_of_eq (congrArg _ (h3 k))
    have h7 : (cls i).2.length = (cls i').2.length :=
      le_antisymm ((h6 _).1 le_rfl) ((h6 _).2 le_rfl)
    have h8 := h4 (cls i).2.length
    have h9 := h3 (cls i).2.length
    rw [sc_pt, sc_pt] at h9
    rw [co_pt, co_pt, coord, coord, ite_eq_right (lt_irrefl _), ite_eq_right (by omega), ← h9] at h8
    rw [(Prod.mk_inj.1 h5).1, lab_injective (mul_left_cancel₀ (scale_pos_iff.2 le_rfl).ne' h8)]

instance : TopologicalSpace.MetrizableSpace Pts :=
  (IsEmbedding.mk emb_isInducing emb_injective).metrizableSpace

/-- Convergence to the point `infty`. -/
theorem tendsto_infty {ι : Type*} {l : Filter ι} {f : ι → Pts} :
    Tendsto f l (𝓝 infty) ↔ Tendsto (fun a ↦ size (f a)) l (𝓝 0) := by
  rw [emb_isInducing.tendsto_nhds_iff]
  constructor
  · exact fun h ↦ (continuous_fst.tendsto _).comp h
  · intro h
    have key (g : Pts → ℝ) (hg : ∀ w, g w ∈ Icc (0 : ℝ) 1) :
        Tendsto (fun a ↦ size (f a) * g (f a)) l (𝓝 (size infty * g infty)) := by
      rw [size_infty, zero_mul]
      exact squeeze_zero (fun a ↦ mul_nonneg (size_nonneg _) (hg _).1)
        (fun a ↦ mul_le_of_le_one_right (size_nonneg _) (hg _).2) h
    exact h.prodMk_nhds ((tendsto_pi_nhds.2 fun q ↦ key _ (ind_mem q)).prodMk_nhds
      ((tendsto_pi_nhds.2 fun k ↦ key _ (sc_mem k)).prodMk_nhds
        (tendsto_pi_nhds.2 fun k ↦ key _ (co_mem k))))

theorem continuous_size : Continuous size := continuous_fst.comp emb_isInducing.continuous

/-- Convergence to a point `pt j i`. -/
theorem tendsto_pt {ι : Type*} {l : Filter ι} {f : ι → Pts} {j : ℕ} {i : Idx} :
    Tendsto f l (𝓝 (pt j i)) ↔ (∀ᶠ a in l, ∃ i', f a = pt j i' ∧ (cls i').1 = (cls i).1) ∧
      (∀ k, Tendsto (fun a ↦ sc k (f a)) l (𝓝 (sc k (pt j i)))) ∧
      ∀ k, Tendsto (fun a ↦ co k (f a)) l (𝓝 (co k (pt j i))) := by
  classical
  constructor
  · intro h
    have h1 := (continuous_size.tendsto _).comp h
    have h0 : size (pt j i) ≠ 0 := (size_pos j i).ne'
    have hne : ∀ᶠ a in l, size (f a) ≠ 0 := h1.eventually_ne h0
    have hc := (emb_isInducing.continuous.tendsto _).comp h
    have key (g : Pts → ℝ) (hg : Tendsto (fun a ↦ size (f a) * g (f a)) l
        (𝓝 (size (pt j i) * g (pt j i)))) : Tendsto (fun a ↦ g (f a)) l (𝓝 (g (pt j i))) := by
      have h2 := hg.div h1 h0
      rw [mul_div_cancel_left₀ _ h0] at h2
      exact h2.congr' (hne.mono fun a ha ↦ mul_div_cancel_left₀ _ ha)
    refine ⟨?_, fun k ↦ key _ ((((continuous_apply k).comp (continuous_fst.comp
      (continuous_snd.comp continuous_snd))).tendsto _).comp hc), fun k ↦ key _
      ((((continuous_apply k).comp (continuous_snd.comp
      (continuous_snd.comp continuous_snd))).tendsto _).comp hc)⟩
    have h2 := key (ind (j, (cls i).1)) ((((continuous_apply (j, (cls i).1)).comp
      (continuous_fst.comp continuous_snd)).tendsto _).comp hc)
    have h3 : ind (j, (cls i).1) (pt j i) = 1 := ite_eq_left rfl
    rw [h3] at h2
    filter_upwards [h2.eventually_ne one_ne_zero] with a ha
    rcases (f a).cases with h | ⟨j', i', h⟩
    · rw [h] at ha
      exact (ha rfl).elim
    · rw [h, ind_pt] at ha
      have h4 : (j', (cls i').1) = (j, (cls i).1) := by
        by_contra h
        exact ha (ite_eq_right h)
      exact ⟨i', by rw [h, (Prod.mk_inj.1 h4).1], (Prod.mk_inj.1 h4).2⟩
  · rintro ⟨h1, h2, h3⟩
    rw [emb_isInducing.tendsto_nhds_iff]
    have h4 : ∀ᶠ a in l, size (f a) = size (pt j i) := h1.mono fun a ⟨i', h5, h6⟩ ↦ by
      rw [h5, size_pt, size_pt, h6]
    have h5 : Tendsto (fun a ↦ size (f a)) l (𝓝 (size (pt j i))) :=
      tendsto_const_nhds.congr' (h4.mono fun _ h ↦ h.symm)
    have h6 (q : ℕ × ℕ) : Tendsto (fun a ↦ ind q (f a)) l (𝓝 (ind q (pt j i))) :=
      tendsto_const_nhds.congr' (h1.mono fun a ⟨i', h5, h6⟩ ↦ by
        simp only [h5, ind_pt, h6])
    exact h5.prodMk_nhds ((tendsto_pi_nhds.2 fun q ↦ h5.mul (h6 q)).prodMk_nhds
      ((tendsto_pi_nhds.2 fun k ↦ h5.mul (h2 k)).prodMk_nhds
        (tendsto_pi_nhds.2 fun k ↦ h5.mul (h3 k))))

end TopologyByExample.OpenProblems.Resolved.MutualClosed
