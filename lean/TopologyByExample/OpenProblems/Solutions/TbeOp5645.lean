/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import Mathlib.Order.Filter.Curry

/-!
# Discontinuous inversion on the K-topology line

In the K-topology, the sequence `K = {1 / (m + 1)}` is closed and discrete. About each point
`yₘ ∈ K`, choose an interval containing no other point of `K`, with its radius less than `yₘ`.
Choose `xₘ` between `yₘ` and the right endpoint. The `xₘ` converge to zero in the K-topology.

An increasing piecewise - linear homeomorphism takes `yₘ` to `xₘ` and fixes everything outside
this interval. Move its left endpoint towards `yₘ` as `n` increases: the preimage of `yₘ`
is trapped between that endpoint and `yₘ`, hence also converges to `yₘ`. The map is an
ordinary homeomorphism and agrees with the identity near zero, so it is a K-homeomorphism.

Let `[C, U]` be a compact-open test containing the identity. The compact set `C` meets only
finitely many points of `K` and is closed in the ordinary line. For all sufficiently large `m`
we have `yₘ ∉ C`, and taking `n` large enough keeps the preimage of `yₘ` outside `C`. If `C`
misses zero, the whole moving interval eventually misses `C`. Otherwise `U` contains an
ordinary neighbourhood of zero minus `K`, which catches every moved image of a point of `C`.
Thus the maps converge compact-open to the identity. Every inverse fails the test from the
compact set consisting of zero and the `xₘ` into the open complement of `K`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5645

open _root_.TopologyByExample.KTopology

/-- An increasing homeomorphism supported in `[L, R]` can take any interior point to any
larger interior point. -/
theorem exists_supported_interval_move {L y x R : ℝ} (hL : L < y) (hy : y < x) (hR : x < R) :
    ∃ f : ℝ ≃o ℝ, f y = x ∧ (∀ t ≤ L, f t = t) ∧ (∀ t ≥ R, f t = t) := by
  let a := (x - L) / (y - L)
  let b := (R - x) / (R - y)
  have hyl : 0 < y - L := by linarith
  have hry : 0 < R - y := by linarith
  have ha : 1 < a := (lt_div_iff₀ hyl).2 (by linarith)
  have hb : b < 1 := (div_lt_iff₀ hry).2 (by linarith)
  have hbpos : 0 < b := div_pos (by linarith) hry
  let A := fun t : ℝ ↦ L + (t - L) * a
  let B := fun t : ℝ ↦ R + (t - R) * b
  let f := fun t : ℝ ↦ max t (min (A t) (B t))
  have ht : StrictMono f := by
    intro s t hst
    exact max_lt_max hst (min_lt_min
      (add_lt_add_right (mul_lt_mul_of_pos_right (sub_lt_sub_right hst L) (by linarith : 0 < a)) L)
      (add_lt_add_right (mul_lt_mul_of_pos_right (sub_lt_sub_right hst R) hbpos) R))
  have hc : Continuous f := by dsimp [f, A, B]; fun_prop
  have hleft (t : ℝ) (ht : t ≤ L) : f t = t := by
    apply max_eq_left
    apply (min_le_left _ _).trans
    dsimp [A]
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 ht) (sub_nonneg.2 ha.le)]
  have hright (t : ℝ) (ht : R ≤ t) : f t = t := by
    apply max_eq_left
    apply (min_le_right _ _).trans
    dsimp [B]
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.2 ht) (sub_nonpos.2 hb.le)]
  have hyx : f y = x := by
    have eA : A y = x := by dsimp [A, a]; field_simp; ring
    have eB : B y = x := by dsimp [B, b]; field_simp; ring
    simp [f, eA, eB, hy.le]
  have honto : Surjective f := by
    intro z
    let u := min L z
    let v := max R z
    have huv : u ≤ v := (min_le_right _ _).trans (le_max_right _ _)
    have hm : z ∈ Icc (f u) (f v) := by
      rw [hleft u (min_le_left _ _), hright v (le_max_left _ _)]
      exact ⟨min_le_right _ _, le_max_right _ _⟩
    obtain ⟨t, _, he⟩ := intermediate_value_Icc huv hc.continuousOn hm
    exact ⟨t, he⟩
  let e : ℝ ≃o ℝ := ⟨Equiv.ofBijective f ⟨ht.injective, honto⟩, ht.le_iff_le⟩
  exact ⟨e, hyx, hleft, hright⟩

private theorem cont_lift (e : ℝ ≃o ℝ) {L : ℝ} (hL : 0 < L) (hfix : ∀ t ≤ L, e t = t) :
    Continuous (fun z : KTopology ↦ toReal.symm (e (toReal z))) := by
  apply continuous_iff_continuousAt.2
  intro z
  by_cases hz : toReal z = 0
  · have hm := continuous_toReal.continuousAt (x := z) (Iio_mem_nhds (hz ▸ hL))
    apply continuousAt_id.congr
    filter_upwards [hm] with v hv
    simp [hfix (toReal v) (le_of_lt hv)]
  · have he : e (toReal z) ≠ 0 := fun h ↦ hz (e.injective (h.trans (hfix 0 hL.le).symm))
    have hc : Continuous (fun u : KTopology ↦ e (toReal u)) :=
      e.toHomeomorph.continuous.comp continuous_toReal
    exact (continuousAt_toReal_symm he).comp (x := z) hc.continuousAt

private noncomputable def lift (e : ℝ ≃o ℝ) {L : ℝ} (hL : 0 < L) (hfix : ∀ t ≤ L, e t = t) :
    KTopology ≃ₜ KTopology where
  toEquiv := toReal.trans (e.toEquiv.trans toReal.symm)
  continuous_toFun := cont_lift e hL hfix
  continuous_invFun := cont_lift e.symm hL fun t ht ↦ e.symm_apply_eq.2 (hfix t ht).symm

private noncomputable def center (m : ℕ) : ℝ := ((m : ℝ) + 1)⁻¹
private theorem center_pos (m : ℕ) : 0 < center m := inv_pos.2 m.cast_add_one_pos
private theorem center_mem (m : ℕ) : center m ∈ kSet := inv_natCast_add_one_mem_kSet m
private theorem center_tends : Tendsto center atTop (𝓝 0) := by
  change Tendsto (fun n : ℕ ↦ ((n : ℝ) + 1)⁻¹) atTop (𝓝 0)
  simpa [one_div] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

private theorem has_radius (m : ℕ) : ∃ r : ℝ, 0 < r ∧ r < center m ∧
    ∀ y, |y - center m| ≤ r → y ∈ kSet → y = center m := by
  obtain ⟨ε, hε, he⟩ := Metric.eventually_nhds_iff.1 (eventually_mem_kSet_imp_eq (center_mem m))
  refine ⟨min (ε / 2) (center m / 2), lt_min (by linarith) (by linarith [center_pos m]), ?_, ?_⟩
  · exact (min_le_right _ _).trans_lt (by linarith [center_pos m])
  · intro y hy
    apply he
    rw [Real.dist_eq]
    exact hy.trans_lt ((min_le_left _ _).trans_lt (by linarith))
private noncomputable def rad (m : ℕ) : ℝ := (has_radius m).choose
private theorem rad_pos (m : ℕ) : 0 < rad m := (has_radius m).choose_spec.1
private theorem rad_lt (m : ℕ) : rad m < center m := (has_radius m).choose_spec.2.1
private theorem rad_only (m : ℕ) : ∀ y, |y - center m| ≤ rad m → y ∈ kSet → y = center m :=
  (has_radius m).choose_spec.2.2
private noncomputable def endL (m n : ℕ) := center m - rad m / (n + 2 : ℝ)
private noncomputable def endR (m : ℕ) := center m + rad m
private noncomputable def marked (m : ℕ) := center m + rad m / 2
private theorem Lrange (m n : ℕ) : center m - rad m < endL m n ∧ endL m n < center m := by
  have h0 : 0 < (n : ℝ) + 2 := by positivity
  have h1 : 1 < (n : ℝ) + 2 := by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have hlt : rad m / (n + 2 : ℝ) < rad m := (div_lt_iff₀ h0).2
    (by nlinarith [mul_pos (rad_pos m) (sub_pos.2 h1)])
  constructor <;> dsimp [endL] <;> linarith [div_pos (rad_pos m) h0]
private theorem Lpos (m n : ℕ) : 0 < endL m n := (sub_pos.2 (rad_lt m)).trans (Lrange m n).1
private theorem mark_lt (m : ℕ) : center m < marked m ∧ marked m < endR m := by
  dsimp [marked, endR]; constructor <;> linarith [rad_pos m]
private theorem marked_avoids (m : ℕ) : marked m ∉ kSet := by
  intro h
  apply (mark_lt m).1.ne'
  apply rad_only m _ _ h
  rw [abs_le]
  dsimp [marked]
  constructor <;> linarith [rad_pos m]
private theorem R_tends : Tendsto endR atTop (𝓝 0) := by
  have h := center_tends.add center_tends
  rw [zero_add] at h
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le center_tends h
    (fun i ↦ by dsimp [endR]; linarith [rad_pos i])
    (fun i ↦ by dsimp [endR]; linarith [rad_lt i])
private theorem marked_tends : Tendsto (toReal.symm ∘ marked) atTop (𝓝 (toReal.symm 0)) := by
  rw [nhds_eq_of_notMem (by simpa using zero_notMem_kSet), tendsto_comap_iff]
  apply tendsto_nhdsWithin_iff.2
  exact ⟨tendsto_of_tendsto_of_tendsto_of_le_of_le center_tends R_tends
    (fun m ↦ (mark_lt m).1.le) (fun m ↦ (mark_lt m).2.le), Eventually.of_forall marked_avoids⟩

private theorem exists_move_mn (m n : ℕ) : ∃ f : ℝ ≃o ℝ, f (center m) = marked m ∧
    (∀ t ≤ endL m n, f t = t) ∧ (∀ t ≥ endR m, f t = t) :=
  exists_supported_interval_move (Lrange m n).2 (mark_lt m).1 (mark_lt m).2
private noncomputable def move (m n : ℕ) : ℝ ≃o ℝ := (exists_move_mn m n).choose
private theorem hits (m n : ℕ) : move m n (center m) = marked m :=
  (exists_move_mn m n).choose_spec.1
private theorem fixesL (m n : ℕ) : ∀ t ≤ endL m n, move m n t = t :=
  (exists_move_mn m n).choose_spec.2.1
private theorem fixesR (m n : ℕ) : ∀ t ≥ endR m, move m n t = t :=
  (exists_move_mn m n).choose_spec.2.2
private noncomputable def homeo (m n : ℕ) := lift (move m n) (Lpos m n) (fixesL m n)
private noncomputable def back (m n : ℕ) := (move m n).symm (center m)

private theorem L_tends (m : ℕ) : Tendsto (endL m) atTop (𝓝 (center m)) := by
  have h := (center_tends.comp (tendsto_add_atTop_nat 1)).const_mul (rad m)
  have hg : Tendsto (fun n : ℕ ↦ rad m / (n + 2 : ℝ)) atTop (𝓝 0) := by
    simpa [center, div_eq_mul_inv, Nat.cast_add, add_assoc, one_add_one_eq_two] using h
  change Tendsto (fun n : ℕ ↦ center m - rad m / (n + 2 : ℝ)) atTop _
  simpa using ((tendsto_const_nhds (x := center m)).sub hg)
private theorem back_tends (m : ℕ) : Tendsto (back m) atTop (𝓝 (center m)) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le (L_tends m) tendsto_const_nhds
  · intro n
    apply (move m n).le_iff_le.mp
    change move m n (endL m n) ≤ move m n ((move m n).symm (center m))
    rw [fixesL m n _ le_rfl, OrderIso.apply_symm_apply]
    exact (Lrange m n).2.le
  · intro n
    apply (move m n).le_iff_le.mp
    change move m n ((move m n).symm (center m)) ≤ move m n (center m)
    rw [OrderIso.apply_symm_apply, hits]
    exact (mark_lt m).1.le

private theorem eventually_center_avoids {C : Set KTopology} (hC : IsCompact C) :
    ∀ᶠ m in atTop, center m ∉ toReal '' C := by
  let D := C ∩ (toReal ⁻¹' kSet)
  have fin : D.Finite :=
    (hC.inter_right isClosed_kSet).finite (isDiscrete_kSet.mono inter_subset_right)
  have miss : 0 ∉ toReal '' D := by
    rintro ⟨z, hz, h0⟩
    exact zero_notMem_kSet (h0 ▸ hz.2)
  filter_upwards [center_tends ((fin.image toReal).isClosed.isOpen_compl.mem_nhds miss)] with m hm
  rintro ⟨z, hz, e⟩
  exact hm ⟨z, ⟨hz, show toReal z ∈ kSet by rw [e]; exact center_mem m⟩, e⟩

private theorem control_at_zero {C U : Set KTopology} (hC : IsCompact C) (hU : IsOpen U)
    (sub : C ⊆ U) : ∃ ε : ℝ, 0 < ε ∧
    ((∀ z ∈ C, 0 < toReal z → toReal z < ε → False) ∨
    (∀ v : ℝ, 0 < v → v < ε → v ∉ kSet → toReal.symm v ∈ U)) := by
  by_cases h0 : toReal.symm 0 ∈ C
  · have hbase := nhds_basis_of_notMem (x := toReal.symm 0) (by simpa using zero_notMem_kSet)
    obtain ⟨ε, hε, hs⟩ := hbase.mem_iff.1
      (hU.mem_nhds (sub h0))
    refine ⟨ε, hε, Or.inr (fun v hv hlt hK ↦ hs ?_)⟩
    change v ∈ Ioo (0 - ε) (0 + ε) \ kSet
    exact ⟨⟨by linarith, by linarith⟩, hK⟩
  · have miss : (0 : ℝ) ∉ toReal '' C := by
      rintro ⟨z, hz, he⟩
      exact h0 (by rw [← he]; simpa using hz)
    have hc := (hC.image continuous_toReal).isClosed.isOpen_compl.mem_nhds miss
    obtain ⟨ε, hε, hs⟩ := (nhds_basis_Ioo_pos (0 : ℝ)).mem_iff.1 hc
    exact ⟨ε, hε, Or.inl fun z hz hp hlt ↦ hs ⟨by linarith, by linarith⟩ (mem_image_of_mem _ hz)⟩

private abbrev indices : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop
private theorem forward {C U : Set KTopology} (hC : IsCompact C) (hU : IsOpen U) (sub : C ⊆ U) :
    ∀ᶠ mn in indices, MapsTo (homeo mn.1 mn.2) C U := by
  obtain ⟨ε, hε, case0⟩ := control_at_zero hC hU sub
  apply eventually_curry_iff.2
  filter_upwards [R_tends (Iio_mem_nhds hε), eventually_center_avoids hC] with m hR hm
  have avoid := (hC.image continuous_toReal).isClosed.isOpen_compl.mem_nhds hm
  filter_upwards [back_tends m avoid] with n hn
  intro z hz
  change toReal.symm (move m n (toReal z)) ∈ U
  by_cases hl : toReal z ≤ endL m n
  · simpa [fixesL m n _ hl] using sub hz
  by_cases hr : endR m ≤ toReal z
  · simpa [fixesR m n _ hr] using sub hz
  have hlow := lt_of_not_ge hl
  have hhigh := lt_of_not_ge hr
  have hml : endL m n < move m n (toReal z) := by
    simpa only [fixesL m n _ le_rfl] using (move m n).strictMono hlow
  have hmr : move m n (toReal z) < endR m := by
    simpa only [fixesR m n _ le_rfl] using (move m n).strictMono hhigh
  rcases case0 with h | h
  · exact (h z hz ((Lpos m n).trans hlow) (hhigh.trans hR)).elim
  · apply h _ ((Lpos m n).trans hml) (hmr.trans hR)
    intro hmem
    have he : move m n (toReal z) = center m := rad_only m _ (by
      rw [abs_le]
      change move m n (toReal z) < center m + rad m at hmr
      exact ⟨by linarith [(Lrange m n).1], by linarith⟩) hmem
    have hback : back m n = toReal z := (move m n).symm_apply_eq.2 he.symm
    exact hn ⟨z, hz, hback.symm⟩

/-- Use compact-open convergence for homeomorphisms of the K-topology line. -/
local instance compactOpenTopology : TopologicalSpace (KTopology ≃ₜ KTopology) :=
  compactOpenHomeoTopology KTopology

/-- Compact - open inversion on the K-topology line is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : KTopology ≃ₜ KTopology ↦ f.symm) (Homeomorph.refl KTopology) := by
  intro hinv
  have inducing : IsInducing (Homeomorph.toContinuousMap :
      (KTopology ≃ₜ KTopology) → C(KTopology, KTopology)) := ⟨rfl⟩
  have hc : Tendsto (fun mn : ℕ × ℕ ↦ homeo mn.1 mn.2) indices
      (𝓝 (Homeomorph.refl KTopology)) := by
    apply inducing.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hC _ hU hCU ↦ forward hC hU hCU
  have hi := hinv.tendsto.comp hc
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (inducing.tendsto_nhds_iff.1 hi)
  have hev := htests _ marked_tends.isCompact_insert_range _ isOpen_compl_kSet (fun z hz ↦ by
    rcases hz with rfl | ⟨m, rfl⟩
    · exact zero_notMem_kSet
    · exact marked_avoids m)
  obtain ⟨m, hm⟩ := (eventually_curry_iff.1 hev).exists
  obtain ⟨n, hn⟩ := hm.exists
  have hf := hn (x := toReal.symm (marked m)) (mem_insert_of_mem _ (mem_range_self m))
  change (move m n).symm (marked m) ∉ kSet at hf
  rw [(move m n).symm_apply_eq.2 (hits m n).symm] at hf
  exact hf (center_mem m)

/-- The K-topology line does not have a compact-open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchKTopologyHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5645
