/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeGroupBase
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A totally disconnected Polish group that is not totally separated

The quotient group of the previous file is totally disconnected, because the node functionals are
integer valued and an element on which they all vanish has an integral value of the last
functional. Finite sets of steps of total length just below one, extended one short step at a
time, show that every clopen set containing `0` contains a fixed nonzero element `q`. The classes
of points that clopen sets cannot distinguish are countable, so there are a countable dense set
containing two such points and one that contains no two. Hence the group is not countable dense
homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open scoped NNReal

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TreePolishGroup

/-- The node functional on the quotient. -/
private def psiG (s : Node) : G →+ ℝ :=
  QuotientAddGroup.lift ker ((psi s).toLinearMap.toAddMonoidHom.comp intLat.subtype)
    fun _ hx ↦ hx.2 s

/-- The last functional on the quotient. -/
private def phiG : G →+ ℝ :=
  QuotientAddGroup.lift ker (phi.toLinearMap.toAddMonoidHom.comp intLat.subtype)
    fun _ hx ↦ hx.1

private theorem continuous_psiG (s : Node) : Continuous (psiG s) :=
  Continuous.quotient_lift ((psi s).continuous.comp continuous_subtypeVal) _

private theorem continuous_phiG : Continuous phiG :=
  Continuous.quotient_lift (phi.continuous.comp continuous_subtypeVal) _

private theorem psiG_mem (s : Node) (x : G) : psiG s x ∈ intSub := by
  induction x using QuotientAddGroup.induction_on with
  | H x => exact psi_mem x.property s

private theorem phiG_mem (x : G) (h : ∀ s, psiG s x = 0) : phiG x ∈ intSub := by
  induction x using QuotientAddGroup.induction_on with
  | H x => exact phi_mem x.property h

private theorem eq_zero_of (x : G) (h : ∀ s, psiG s x = 0) (h' : phiG x = 0) : x = 0 := by
  induction x using QuotientAddGroup.induction_on with
  | H x => exact (QuotientAddGroup.eq_zero_iff x).2 ⟨h', h⟩

private theorem ext_of {x y : G} (h : ∀ s, psiG s x = psiG s y) (h' : phiG x = phiG y) :
    x = y := by
  rw [← sub_eq_zero]
  exact eq_zero_of _ (fun s ↦ by rw [map_sub, h, sub_self]) (by rw [map_sub, h', sub_self])

/-- A generator of the quotient. -/
private def gen (i : Idx) : G := QuotientAddGroup.mk ⟨lp.single 1 i (wt i), single_mem i⟩

private theorem norm_gen (i : Idx) : ‖gen i‖ ≤ wt i := by
  refine (QuotientAddGroup.norm_mk_le_norm (S := ker)).trans ?_
  change ‖(lp.single 1 i (wt i) : E)‖ ≤ _
  rw [lp.norm_single (by simp), Real.norm_eq_abs, abs_of_pos (wt_pos i)]

private theorem psiG_gen (s : Node) (i : Idx) : psiG s (gen i) = psiC s i * wt i :=
  func_single (psiC s) _ (psiC_le s) _ _

private theorem phiG_gen (i : Idx) : phiG (gen i) = phiC i * wt i :=
  func_single phiC 1 phiC_le _ _

open Classical in
private theorem psiG_inl (s t : Node) : psiG s (gen (.inl t)) = if t = s then 1 else 0 := by
  rw [psiG_gen]
  by_cases h : t = s
  · subst h
    have : (w t.2 : ℝ) ≠ 0 := by exact_mod_cast (w_pos t.2).ne'
    simp [psiC, wt, this]
  · simp [psiC, h]

open Classical in
private theorem psiG_inr (s : Node) (b : Finset ℕ) :
    psiG s (gen (.inr b)) = if Below s b then -1 else 0 := by
  rw [psiG_gen]
  by_cases h : Below s b
  · simp [psiC, h, div_mul_cancel₀ _ (wt_pos (.inr b)).ne']
  · simp [psiC, h]

private theorem phiG_inl (t : Node) : phiG (gen (.inl t)) = w t.2 := by
  rw [phiG_gen]; simp [phiC, wt]

private theorem phiG_inr (b : Finset ℕ) : phiG (gen (.inr b)) = 1 - len b := by
  rw [phiG_gen, phiC, div_mul_cancel₀ _ (wt_pos (.inr b)).ne']

/-- The endpoint of the path with a given finite set of steps. -/
private def pt (b : Finset ℕ) : G := ∑ n ∈ b, gen (.inl (b.filter (· < n), n))

/-- The element that clopen sets do not separate from zero. -/
private def q : G := gen (.inr ∅)

private theorem pt_empty : pt ∅ = 0 := by simp [pt]

open Classical in
private theorem psiG_pt (s : Node) (b : Finset ℕ) :
    psiG s (pt b) = if Below s b then 1 else 0 := by
  rw [pt, map_sum]
  simp_rw [psiG_inl]
  by_cases h : Below s b
  · rw [ite_eq_left h, Finset.sum_eq_single s.2]
    · have he : (b.filter (· < s.2), s.2) = s := Prod.ext h.2.symm rfl
      rw [he]; simp
    · intro n _ hn
      rw [ite_eq_right fun he ↦ hn (congrArg Prod.snd he)]
    · exact fun hn ↦ (hn h.1).elim
  · rw [ite_eq_right h]
    refine Finset.sum_eq_zero fun n hn ↦ ite_eq_right fun he ↦ h ?_
    subst he
    exact ⟨hn, rfl⟩

private theorem phiG_pt (b : Finset ℕ) : phiG (pt b) = len b := by
  rw [pt, map_sum]
  simp_rw [phiG_inl]
  rfl

private theorem q_sub_pt (b : Finset ℕ) : q - pt b = gen (.inr b) := by
  classical
  refine ext_of (fun s ↦ ?_) ?_
  · rw [map_sub, psiG_pt, q, psiG_inr, psiG_inr]
    have : ¬ Below s ∅ := fun h ↦ by simpa using h.1
    split_ifs <;> simp
  · rw [map_sub, phiG_pt, q, phiG_inr, phiG_inr]
    simp [len]

private theorem q_ne_zero : q ≠ 0 := by
  intro h
  have := phiG_inr ∅
  rw [← q, h, map_zero] at this
  simp [len] at this

private theorem dist_q_pt (b : Finset ℕ) : dist q (pt b) ≤ wt (.inr b) := by
  rw [dist_eq_norm, q_sub_pt]
  exact norm_gen _

private theorem pt_insert {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) :
    pt (insert m b) = pt b + gen (.inl (b, m)) := by
  have hm : m ∉ b := fun hmb ↦ (h m hmb).false
  rw [pt, Finset.sum_insert hm, add_comm]
  congr 1
  · refine Finset.sum_congr rfl fun n hn ↦ ?_
    rw [Finset.filter_insert, ite_eq_right (h n hn).not_gt]
  · rw [Finset.filter_insert, ite_eq_right (lt_irrefl m), Finset.filter_true_of_mem h]

private theorem len_insert {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) :
    len (insert m b) = len b + w m := by
  rw [len, Finset.sum_insert fun hmb ↦ (h m hmb).false, add_comm]
  rfl

private theorem dist_pt_insert {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) :
    dist (pt b) (pt (insert m b)) ≤ w m := by
  rw [pt_insert h, dist_self_add_right]
  exact norm_gen _

private theorem tendsto_w : Tendsto (fun n ↦ (w n : ℝ)) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ ↦ 1 / ((n + 1 : ℕ) + 1 : ℝ)) atTop (𝓝 0) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
  refine h.congr fun n ↦ ?_
  simp only [w, NNReal.coe_div, NNReal.coe_one, NNReal.coe_add, NNReal.coe_natCast,
    NNReal.coe_ofNat]
  push_cast
  ring_nf

/-- Consecutive steps added after a finite set. -/
private def ext (b : Finset ℕ) (m : ℕ) : ℕ → Finset ℕ
  | 0 => b
  | i + 1 => insert (m + i) (ext b m i)

private theorem ext_lt {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) (i : ℕ) :
    ∀ n ∈ ext b m i, n < m + i := by
  induction i with
  | zero => exact h
  | succ i ih =>
    intro n hn
    rcases Finset.mem_insert.1 hn with rfl | hn
    · omega
    · have := ih n hn; omega

private theorem ext_ge {b : Finset ℕ} {m k : ℕ} (h : ∀ n ∈ b, k ≤ n) (hk : k ≤ m) (i : ℕ) :
    ∀ n ∈ ext b m i, k ≤ n := by
  induction i with
  | zero => exact h
  | succ i ih =>
    intro n hn
    rcases Finset.mem_insert.1 hn with rfl | hn
    · omega
    · exact ih n hn

private theorem len_ext {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) (i : ℕ) :
    len (ext b m i) = len b + ∑ j ∈ Finset.range i, (w (m + j) : ℝ) := by
  induction i with
  | zero => simp [ext]
  | succ i ih => rw [ext, len_insert (ext_lt h i), ih, Finset.sum_range_succ, add_assoc]

private theorem dist_ext {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) (i : ℕ) :
    dist (pt b) (pt (ext b m i)) ≤ len (ext b m i) - len b := by
  induction i with
  | zero => simp [ext]
  | succ i ih =>
    have h1 := dist_triangle (pt b) (pt (ext b m i)) (pt (ext b m (i + 1)))
    have h2 := dist_pt_insert (ext_lt h i)
    have h3 := len_insert (ext_lt h i)
    change dist (pt (ext b m i)) (pt (ext b m (i + 1))) ≤ _ at h2
    change len (ext b m (i + 1)) = _ at h3
    linarith

private theorem exists_len_ext {b : Finset ℕ} {m : ℕ} (h : ∀ n ∈ b, n < m) :
    ∃ i, 1 ≤ len (ext b m i) := by
  have h1 : ¬ Summable fun j : ℕ ↦ (w (m + j) : ℝ) := by
    have h2 : ¬ Summable fun n : ℕ ↦ 1 / (n : ℝ) := Real.not_summable_one_div_natCast
    rw [← summable_nat_add_iff (m + 2)] at h2
    refine fun h3 ↦ h2 (h3.congr fun n ↦ ?_)
    simp only [w, NNReal.coe_div, NNReal.coe_one, NNReal.coe_add, NNReal.coe_natCast,
      NNReal.coe_ofNat]
    push_cast
    ring_nf
  have h2 := (not_summable_iff_tendsto_nat_atTop_of_nonneg fun j ↦ NNReal.coe_nonneg _).1 h1
  obtain ⟨i, hi⟩ := (h2.eventually_ge_atTop (1 - len b)).exists
  exact ⟨i, by rw [len_ext h]; linarith⟩

/-- One stage of the boundary bumping argument. -/
private theorem exists_step {U : Set G} {k : ℕ}
    (hU : ∀ b : Finset ℕ, (∀ n ∈ b, k ≤ n) → 1 ≤ len b → len b ≤ 1 + w k → pt b ∉ U)
    (j : ℕ) {b : Finset ℕ} (hbU : pt b ∈ U) (hbk : ∀ n ∈ b, k ≤ n) (hb1 : len b < 1) :
    ∃ b' : Finset ℕ, pt b' ∈ U ∧ (∀ n ∈ b', k ≤ n) ∧ len b' < 1 ∧
      dist (pt b) (pt b') ≤ len b' - len b ∧ ∃ y ∉ U, dist (pt b') y ≤ w j := by
  classical
  obtain ⟨m, hm⟩ : ∃ m, (∀ n ∈ b, n < m) ∧ k ≤ m ∧ j ≤ m := by
    refine ⟨b.sup id + 1 + k + j, fun n hn ↦ ?_, by omega, by omega⟩
    have : n ≤ b.sup id := Finset.le_sup (f := id) hn
    omega
  obtain ⟨hbm, hkm, hjm⟩ := hm
  have hex := exists_len_ext hbm
  set i₁ := Nat.find hex with hi₁
  have h1 : 1 ≤ len (ext b m i₁) := Nat.find_spec hex
  have hlt : ∀ i < i₁, len (ext b m i) < 1 := fun i hi ↦ not_le.1 (Nat.find_min hex hi)
  have hi₁0 : i₁ ≠ 0 := by
    intro h0
    rw [h0] at h1
    exact hb1.not_ge h1
  obtain ⟨i₂, hi₂⟩ := Nat.exists_eq_succ_of_ne_zero hi₁0
  have hout : ∃ i, pt (ext b m i) ∉ U := by
    refine ⟨i₁, hU _ (ext_ge hbk hkm _) h1 ?_⟩
    rw [hi₂]
    change len (insert (m + i₂) (ext b m i₂)) ≤ _
    rw [len_insert (ext_lt hbm i₂)]
    have h2 := hlt i₂ (by omega)
    have h3 : (w (m + i₂) : ℝ) ≤ w k := by exact_mod_cast w_anti (by omega : k ≤ m + i₂)
    linarith
  have hle : Nat.find hout ≤ i₁ := by
    refine Nat.find_min' hout (hU _ (ext_ge hbk hkm _) h1 ?_)
    rw [hi₂]
    change len (insert (m + i₂) (ext b m i₂)) ≤ _
    rw [len_insert (ext_lt hbm i₂)]
    have h2 := hlt i₂ (by omega)
    have h3 : (w (m + i₂) : ℝ) ≤ w k := by exact_mod_cast w_anti (by omega : k ≤ m + i₂)
    linarith
  have hne : Nat.find hout ≠ 0 := by
    intro h0
    have := Nat.find_spec hout
    rw [h0] at this
    exact this hbU
  obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero hne
  refine ⟨ext b m i, not_not.1 (Nat.find_min hout (by omega)), ext_ge hbk hkm _,
    hlt i (by omega), dist_ext hbm i, pt (ext b m (i + 1)), ?_, ?_⟩
  · have := Nat.find_spec hout
    rwa [hi] at this
  · refine (dist_pt_insert (ext_lt hbm i)).trans ?_
    exact_mod_cast w_anti (by omega : j ≤ m + i)

private theorem wt_le {k : ℕ} {b : Finset ℕ} (hk : ∀ n ∈ b, k ≤ n) (h1 : 1 ≤ len b)
    (h2 : len b ≤ 1 + w k) : wt (.inr b) ≤ w k + w k := by
  refine add_le_add ?_ ?_
  · rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith
  · have : b.sup w ≤ w k := Finset.sup_le fun n hn ↦ w_anti (hk n hn)
    exact_mod_cast this

/-- Every clopen set containing zero contains `q`. -/
private theorem q_mem_of_isClopen {U : Set G} (hU : IsClopen U) (h0 : (0 : G) ∈ U) : q ∈ U := by
  by_contra hq
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU.compl.isOpen q hq
  obtain ⟨k, hk⟩ := (tendsto_w.eventually (gt_mem_nhds (half_pos hδ))).exists
  have hout : ∀ b : Finset ℕ, (∀ n ∈ b, k ≤ n) → 1 ≤ len b → len b ≤ 1 + w k → pt b ∉ U := by
    intro b hb h1 h2
    refine hball ?_
    rw [Metric.mem_ball, dist_comm]
    have := (dist_q_pt b).trans (wt_le hb h1 h2)
    linarith
  let S := {b : Finset ℕ // pt b ∈ U ∧ (∀ n ∈ b, k ≤ n) ∧ len b < 1}
  have hstep : ∀ (j : ℕ) (b : S), ∃ b' : S, dist (pt b.val) (pt b'.val) ≤ len b'.val - len b.val ∧
      ∃ y ∉ U, dist (pt b'.val) y ≤ w j := by
    intro j b
    obtain ⟨b', h1, h2, h3, h4⟩ := exists_step hout j b.property.1 b.property.2.1 b.property.2.2
    exact ⟨⟨b', h1, h2, h3⟩, h4⟩
  choose f hf hf' using hstep
  let b₀ : S := ⟨∅, by rw [pt_empty]; exact h0, by simp, by simp [len]⟩
  let s : ℕ → S := fun j ↦ Nat.rec b₀ f j
  have hs : ∀ j, dist (pt (s j).val) (pt (s (j + 1)).val) ≤ len (s (j + 1)).val - len (s j).val :=
    fun j ↦ hf j (s j)
  have hmono : Monotone fun j ↦ len (s j).val :=
    monotone_nat_of_le_succ fun j ↦ by
      linarith [hs j, @dist_nonneg _ _ (pt (s j).val) (pt (s (j + 1)).val)]
  have hbdd : BddAbove (range fun j ↦ len (s j).val) := ⟨1, by
    rintro _ ⟨j, rfl⟩; exact (s j).property.2.2.le⟩
  have hsum : Summable fun j ↦ len (s (j + 1)).val - len (s j).val := by
    have h1 : ∀ n, ∑ j ∈ Finset.range n, (len (s (j + 1)).val - len (s j).val) =
      len (s n).val - len (s 0).val := fun n ↦ Finset.sum_range_sub (fun j ↦ len (s j).val) n
    refine summable_of_sum_range_le (c := 1 - len (s 0).val)
      (fun j ↦ sub_nonneg.2 (hmono (Nat.le_succ j))) fun n ↦ ?_
    rw [h1]
    linarith [(s n).property.2.2]
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete
    (cauchySeq_of_dist_le_of_summable _ hs hsum)
  have hzU : z ∈ U := hU.isClosed.mem_of_tendsto hz (.of_forall fun j ↦ (s j).property.1)
  choose y hy hyd using fun j ↦ hf' j (s j)
  have hyz : Tendsto y atTop (𝓝 z) := by
    have h1 := hz.comp (tendsto_add_atTop_nat 1)
    refine tendsto_of_tendsto_of_dist h1 ?_
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun j ↦ hyd j) tendsto_w
  exact hU.compl.isClosed.mem_of_tendsto hyz (.of_forall hy) hzU

private theorem not_totallySeparated : ¬ TotallySeparatedSpace G := by
  intro h
  obtain ⟨U, hU, h0, hq⟩ := exists_isClopen_of_totally_separated q_ne_zero.symm
  exact hq (q_mem_of_isClopen hU h0)

private theorem constant_of_preconnected {S : Set G} (hS : IsPreconnected S) {f : G → ℝ}
    (hf : Continuous f) (hd : ∀ x ∈ S, ∀ y ∈ S, f x - f y ∈ intSub) {x y : G} (hx : x ∈ S)
    (hy : y ∈ S) : f x = f y := by
  by_contra hne
  wlog hlt : f x < f y generalizing x y
  · exact this hy hx (Ne.symm hne) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne))
  obtain ⟨m, hm⟩ := hd y hy x hx
  have hm' : (m : ℝ) = f y - f x := hm
  have hm1 : (1 : ℝ) ≤ m := by
    have : (0 : ℝ) < m := by rw [hm']; linarith
    exact_mod_cast this
  obtain ⟨z, hz, hfz⟩ := hS.intermediate_value hx hy hf.continuousOn
    (show f x + 1 / 2 ∈ Icc (f x) (f y) from ⟨by linarith, by linarith⟩)
  obtain ⟨n, hn⟩ := hd z hz x hx
  have hn' : (n : ℝ) = f z - f x := hn
  rw [hfz] at hn'
  have h2 : ((2 * n : ℤ) : ℝ) = (1 : ℤ) := by push_cast; linarith
  have h3 : 2 * n = 1 := by exact_mod_cast h2
  omega

private instance : TotallyDisconnectedSpace G := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  have h1 : ∀ s, ∀ x ∈ S, ∀ y ∈ S, psiG s x = psiG s y := fun s x hx y hy ↦
    constant_of_preconnected hS (continuous_psiG s)
      (fun a _ b _ ↦ intSub.sub_mem (psiG_mem s a) (psiG_mem s b)) hx hy
  refine ext_of (fun s ↦ h1 s x hx y hy) ?_
  refine constant_of_preconnected hS continuous_phiG (fun a ha b hb ↦ ?_) hx hy
  rw [← map_sub]
  exact phiG_mem _ fun s ↦ by rw [map_sub, h1 s a ha b hb, sub_self]

/-- Points that clopen sets cannot distinguish. -/
private def Rel (x y : G) : Prop := ∀ U : Set G, IsClopen U → x ∈ U → y ∈ U

private theorem rel_q : Rel 0 q := fun _ hU h ↦ q_mem_of_isClopen hU h

private theorem Rel.image {x y : G} (h : Rel x y) (f : G ≃ₜ G) : Rel (f x) (f y) :=
  fun _ hU hx ↦ h _ (hU.preimage f.continuous) hx

private theorem isClopen_fibre {f : G → ℝ} (hf : Continuous f) (hi : ∀ x, f x ∈ intSub)
    (r : ℝ) : IsClopen {x | f x = r} := by
  refine ⟨isClosed_eq hf continuous_const, ?_⟩
  by_cases hr : r ∈ intSub
  · have h2 : {x | f x = r} = f ⁻¹' Metric.ball r 1 := by
      ext x
      constructor
      · intro h; rw [mem_preimage, show f x = r from h]; exact Metric.mem_ball_self one_pos
      · intro h
        obtain ⟨m, hm⟩ := intSub.sub_mem (hi x) hr
        have hm' : (m : ℝ) = f x - r := hm
        have h3 : |(m : ℝ)| < 1 := by rw [hm']; simpa [Real.dist_eq] using h
        have h4 : m = 0 := by
          have : |m| < 1 := by exact_mod_cast h3
          exact Int.abs_lt_one_iff.1 this
        rw [h4, Int.cast_zero] at hm'
        change f x = r
        linarith
    rw [h2]
    exact Metric.isOpen_ball.preimage hf
  · have : {x | f x = r} = ∅ := by
      ext x
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro rfl
      exact hr (hi x)
    rw [this]
    exact isOpen_empty

private theorem countable_rel (x : G) : {y | Rel x y}.Countable := by
  have h1 : ∀ y, Rel x y → ∀ s, psiG s y = psiG s x := fun y hy s ↦
    hy _ (isClopen_fibre (continuous_psiG s) (psiG_mem s) (psiG s x)) rfl
  have h2 : InjOn (fun y ↦ phiG (y - x)) {y | Rel x y} := by
    intro y hy z hz h
    refine ext_of (fun s ↦ (h1 y hy s).trans (h1 z hz s).symm) ?_
    simp only [map_sub] at h
    linarith
  refine Set.MapsTo.countable_of_injOn (t := (intSub : Set ℝ)) (fun y hy ↦ ?_) h2 ?_
  · exact phiG_mem _ fun s ↦ by rw [map_sub, h1 y hy s, sub_self]
  · exact countable_range ((↑) : ℤ → ℝ)

private theorem neBot_zero : (𝓝[≠] (0 : G)).NeBot := by
  let e : ℕ → G := fun n ↦ gen (.inl (∅, n))
  have h1 : Tendsto e atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    exact squeeze_zero (fun _ ↦ norm_nonneg _) (fun n ↦ norm_gen _) tendsto_w
  have h2 : Tendsto e atTop (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨h1, .of_forall fun n h ↦ ?_⟩
    have h3 := phiG_inl (∅, n)
    rw [show gen (.inl (∅, n)) = 0 from h, map_zero] at h3
    exact (w_pos n).ne (by exact_mod_cast h3)
  exact h2.neBot

private instance neBot_ne (x : G) : (𝓝[≠] x).NeBot := by
  have h := neBot_zero
  have h1 : Tendsto (fun y ↦ y + x) (𝓝[≠] (0 : G)) (𝓝[≠] x) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Tendsto (fun y : G ↦ y + x) (𝓝 0) (𝓝 (0 + x)) :=
        (continuous_id.add continuous_const).tendsto 0
      rw [zero_add] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with y hy h2
      exact hy (by simpa using h2)
  exact h1.neBot

private theorem dense_compl_countable {C : Set G} (hC : C.Countable) : Dense Cᶜ := by
  have h : Cᶜ = ⋂ c ∈ C, ({c}ᶜ : Set G) := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun h c hc he ↦ h (he ▸ hc), fun h hx ↦ h x hx rfl⟩
  rw [h]
  exact dense_biInter_of_isOpen (fun c _ ↦ isOpen_compl_singleton) hC
    fun c _ ↦ dense_compl_singleton c

/-- A countable dense set with no two points that clopen sets cannot distinguish. -/
private theorem exists_sparse_dense : ∃ D : Set G, D.Countable ∧ Dense D ∧
    ∀ x ∈ D, ∀ y ∈ D, Rel x y → x = y := by
  classical
  have : SecondCountableTopology G := UniformSpace.secondCountable_of_separable G
  obtain ⟨B, hBc, hB0, hB⟩ := exists_countable_basis G
  have hBne : B.Nonempty := by
    obtain ⟨V, hV, _⟩ := hB.exists_subset_of_mem_open (mem_univ (0 : G)) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨V, rfl⟩ := hBc.exists_eq_range hBne
  have hsym : ∀ {x y : G}, Rel x y → Rel y x := fun {x y} h U hU hy ↦ by
    by_contra hx
    exact h _ hU.compl hx hy
  have hpick : ∀ (n : ℕ) (F : Finset G), ∃ z ∈ V n, ∀ x ∈ F, ¬ Rel x z := by
    intro n F
    have hne : (V n).Nonempty := ne_empty_iff_nonempty.1 fun h ↦ hB0 (h ▸ mem_range_self n)
    have hc : (⋃ x ∈ F, {y | Rel x y}).Countable :=
      F.countable_toSet.biUnion fun x _ ↦ countable_rel x
    obtain ⟨z, hz, hz'⟩ := (dense_compl_countable hc).inter_open_nonempty _
      (hB.isOpen (mem_range_self n)) hne
    refine ⟨z, hz, fun x hx h ↦ hz' ?_⟩
    exact mem_biUnion hx h
  choose p hp hp' using hpick
  let F : ℕ → Finset G := fun n ↦ Nat.rec ∅ (fun n F ↦ insert (p n F) F) n
  have hF : ∀ n, F (n + 1) = insert (p n (F n)) (F n) := fun n ↦ rfl
  have hFm : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hF]; exact Finset.subset_insert _ _
  let z : ℕ → G := fun n ↦ p n (F n)
  have hz : ∀ m n, m < n → ¬ Rel (z m) (z n) := fun m n hmn ↦
    hp' n (F n) _ (hFm (Nat.succ_le_of_lt hmn) (by
      change z m ∈ F (m + 1); rw [hF]; exact Finset.mem_insert_self _ _))
  refine ⟨range z, countable_range z, ?_, ?_⟩
  · refine hB.dense_iff.2 ?_
    rintro _ ⟨n, rfl⟩ _
    exact ⟨z n, hp n (F n), mem_range_self n⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
    rcases lt_trichotomy m n with hmn | rfl | hmn
    · exact (hz m n hmn h).elim
    · rfl
    · exact (hz n m hmn (hsym h)).elim

private theorem not_cdh : ¬ CountableDenseHomogeneousSpace G := by
  intro h
  obtain ⟨D, hDc, hD, hDr⟩ := exists_sparse_dense
  obtain ⟨f, hf⟩ := h.out (D ∪ {0, q}) D (hDc.union (by simp)) (hD.mono subset_union_left) hDc hD
  have h1 : f 0 = f q := hDr _ (hf ▸ mem_image_of_mem f (by simp))
    _ (hf ▸ mem_image_of_mem f (by simp)) (rel_q.image f)
  exact q_ne_zero (f.injective h1).symm

private instance : IsCompletelyMetrizableSpace G :=
  ⟨inferInstance, rfl, inferInstance⟩

private instance : HomogeneousSpace G :=
  ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

private instance : AdmitsTopologicalGroupStructure G :=
  ⟨⟨(inferInstance : Group (Multiplicative G)),
    (inferInstance : IsTopologicalGroup (Multiplicative G))⟩⟩

private instance : PunctiformSpace G :=
  ⟨fun _ _ hK ↦ hK.subsingleton⟩

private instance : TotallyPathDisconnectedSpace G :=
  PolishSpaces.punctiform_totallyPathDisconnected

/-- **TBE-OP-11616.** There is a totally path disconnected Polish space that is not totally
separated and carries a topological group structure. -/
public theorem op11616 : FrontierMined.PolishObstructionRowMUA11616 :=
  ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, not_totallySeparated,
    inferInstance⟩

/-- **TBE-OP-11612.** There is a homogeneous punctiform Polish space that is not totally
separated. -/
public theorem op11612 : FrontierMined.PolishObstructionRowMUA11612 :=
  ⟨G, inferInstance, inferInstance, inferInstance, not_totallySeparated, inferInstance,
    inferInstance⟩

open FrontierMined in
/-- **TBE-OP-5422.** There is a Polish space with a countable dispersion set that carries a
topological group structure and is not countable dense homogeneous. -/
public theorem op5422 :
    PolishSpacesRowMUA3x070HasCountableDispersionSetAndNotCountableDenseHomogH3A2065 :=
  ⟨G, inferInstance, inferInstance, inferInstance, not_cdh, inferInstance, inferInstance⟩

open FrontierMined in
/-- **TBE-OP-5510.** There is a homogeneous Polish space with a countable dispersion set that is
not countable dense homogeneous. -/
public theorem op5510 :
    PolishSpacesRowMUA3x159HasCountableDispersionSetAndHomogeneousAndNotCountH5C64D5 :=
  ⟨G, inferInstance, inferInstance, not_cdh, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TreePolishGroup
