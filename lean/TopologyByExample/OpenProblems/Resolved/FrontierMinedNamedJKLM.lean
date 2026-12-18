/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Curry
public import Mathlib.Order.Monotone.Union
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.ScatteredPSpaceHomeomorphisms

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM`

Consolidated from 30 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5645.lean
section _Consolidated_001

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
    dsimp only [A]
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 ht) (sub_nonneg.2 ha.le)]
  have hright (t : ℝ) (ht : R ≤ t) : f t = t := by
    apply max_eq_left
    apply (min_le_right _ _).trans
    dsimp only [B]
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.2 ht) (sub_nonpos.2 hb.le)]
  have hyx : f y = x := by
    have eA : A y = x := by dsimp [A, a]; field_simp; ring
    have eB : B y = x := by dsimp [B, b]; field_simp; ring
    simp only [eA, eB, min_self, hy.le, sup_of_le_right, f]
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
    simp only [id_eq, hfix (toReal v) (le_of_lt hv), Equiv.symm_apply_apply]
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
  simpa only [one_div] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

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
  dsimp only [marked]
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
    simpa only [div_eq_mul_inv, comp_apply, center, Nat.cast_add, Nat.cast_one, add_assoc,
        one_add_one_eq_two, mul_zero] using h
  change Tendsto (fun n : ℕ ↦ center m - rad m / (n + 2 : ℝ)) atTop _
  simpa only [sub_zero] using ((tendsto_const_nhds (x := center m)).sub hg)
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
  · simpa only [fixesL m n _ hl, Equiv.symm_apply_apply] using sub hz
  by_cases hr : endR m ≤ toReal z
  · simpa only [fixesR m n _ hr, Equiv.symm_apply_apply] using sub hz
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

end
end _Consolidated_001

-- Source: TbeOp5650.lean
section _Consolidated_002

/-!
# TBE-OP-5650: the long line is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchLongLineHasStrongly2Homogeneous`: any ordered pair of distinct
points of the long line can be carried to any other by a homeomorphism.

Every nontrivial closed interval of the long line is order-isomorphic to `[0, 1]`. Gluing the
identity outside `[a, b]` with order isomorphisms `[a, c] ≅ [a, d]` and `[c, b] ≅ [d, b]` gives an
order automorphism moving `c` to `d` and fixing everything outside `(a, b)`. Moving the first point
into place and then the second one above it gives an order automorphism carrying any increasing
pair to any increasing pair. The reversal exchanging the two halves of the long line is an
order-reversing self-homeomorphism, and handles pairs in opposite orders. Order isomorphisms of the
long line are homeomorphisms since it carries the order topology. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology OrderDual

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5650

open TopologyByExample TopologyByExample.OpenProblems

/-! ### Moving one point inside an interval -/

section Glue

variable {X : Type*} [LinearOrder X]
variable {X : Type*} [LinearOrder X]

private lemma iso_left {a c a' c' : X} (hac : a ≤ c) (hac' : a' ≤ c')
    (e : Icc a c ≃o Icc a' c') : (e ⟨a, le_rfl, hac⟩ : X) = a' := by
  apply le_antisymm
  · have h := e.monotone (show (⟨a, le_rfl, hac⟩ : Icc a c) ≤ e.symm ⟨a', le_rfl, hac'⟩
      from (e.symm _).property.1)
    simpa only [ge_iff_le, OrderIso.apply_symm_apply] using (Subtype.coe_le_coe.2 h)
  · exact (e _).property.1

private lemma iso_right {a c a' c' : X} (hac : a ≤ c) (hac' : a' ≤ c')
    (e : Icc a c ≃o Icc a' c') : (e ⟨c, hac, le_rfl⟩ : X) = c' := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨c', hac', le_rfl⟩ ≤ (⟨c, hac, le_rfl⟩ : Icc a c)
      from (e.symm _).property.2)
    simpa only [ge_iff_le, OrderIso.apply_symm_apply] using (Subtype.coe_le_coe.2 h)

/-- Glue the identity below `a`, `e₁` on `[a, c]`, `e₂` on `[c, b]` and the identity above
`b`. -/
private noncomputable def moveFun {a c d b : X} (e₁ : Icc a c ≃o Icc a d)
    (e₂ : Icc c b ≃o Icc d b) (z : X) : X :=
  if h₁ : z ≤ a then z else
  if h₂ : z ≤ c then (e₁ ⟨z, (lt_of_not_ge h₁).le, h₂⟩ : X) else
  if h₃ : z ≤ b then (e₂ ⟨z, (lt_of_not_ge h₂).le, h₃⟩ : X) else z

variable {a c d b : X} (e₁ : Icc a c ≃o Icc a d) (e₂ : Icc c b ≃o Icc d b)

private lemma moveFun_of_le {z : X} (hz : z ≤ a) : moveFun e₁ e₂ z = z := by
  simp only [moveFun, hz, ↓reduceDIte]

private lemma moveFun_of_ge (hcb : c < b) (hdb : d < b) {z : X} (hz : b ≤ z) :
    moveFun e₁ e₂ z = z := by
  unfold moveFun
  by_cases h₁ : z ≤ a
  · simp only [h₁, ↓reduceDIte]
  by_cases h₂ : z ≤ c
  · exact absurd (hcb.trans_le hz) (not_lt.2 h₂)
  by_cases h₃ : z ≤ b
  · have hzb : z = b := le_antisymm h₃ hz
    subst hzb
    simp only [h₁, h₂, h₃, dite_false, dite_true]
    exact iso_right (hcb.le) (hdb.le) e₂
  · simp only [h₁, ↓reduceDIte, h₂, h₃]

private lemma moveFun_mem₁ (hac : a < c) (had : a < d) (z : Icc a c) : moveFun e₁ e₂ z = e₁ z := by
  unfold moveFun
  by_cases h₁ : (z : X) ≤ a
  · have hz : (z : X) = a := le_antisymm h₁ z.property.1
    have : z = ⟨a, le_rfl, hac.le⟩ := Subtype.ext hz
    subst this
    simp only [le_refl, dite_true]
    exact (iso_left hac.le had.le e₁).symm
  · simp only [h₁, ↓reduceDIte, z.property.2, Subtype.coe_eta]

private lemma moveFun_mem₂ (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b)
    (z : Icc c b) : moveFun e₁ e₂ z = e₂ z := by
  by_cases h₂ : (z : X) ≤ c
  · have hz : (z : X) = c := le_antisymm h₂ z.property.1
    have : z = ⟨c, le_rfl, hcb.le⟩ := Subtype.ext hz
    subst this
    rw [show ((⟨c, le_rfl, hcb.le⟩ : Icc c b) : X) = ((⟨c, hac.le, le_rfl⟩ : Icc a c) : X) from rfl,
      moveFun_mem₁ e₁ e₂ hac had, iso_right hac.le had.le e₁, iso_left hcb.le hdb.le e₂]
  · unfold moveFun
    have h₁ : ¬ (z : X) ≤ a := fun h ↦ h₂ (h.trans hac.le)
    simp only [h₁, ↓reduceDIte, h₂, z.property.2, Subtype.coe_eta]

private lemma strictMono_moveFun (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    StrictMono (moveFun e₁ e₂) := by
  have s1 : StrictMonoOn (moveFun e₁ e₂) (Iic a) := fun x hx y hy hxy ↦ by
    rwa [moveFun_of_le e₁ e₂ hx, moveFun_of_le e₁ e₂ hy]
  have s2 : StrictMonoOn (moveFun e₁ e₂) (Icc a c) := fun x hx y hy hxy ↦ by
    rw [moveFun_mem₁ e₁ e₂ hac had ⟨x, hx⟩, moveFun_mem₁ e₁ e₂ hac had ⟨y, hy⟩]
    exact e₁.strictMono (show (⟨x, hx⟩ : Icc a c) < ⟨y, hy⟩ from hxy)
  have s3 : StrictMonoOn (moveFun e₁ e₂) (Icc c b) := fun x hx y hy hxy ↦ by
    rw [moveFun_mem₂ e₁ e₂ hac hcb had hdb ⟨x, hx⟩, moveFun_mem₂ e₁ e₂ hac hcb had hdb ⟨y, hy⟩]
    exact e₂.strictMono (show (⟨x, hx⟩ : Icc c b) < ⟨y, hy⟩ from hxy)
  have s4 : StrictMonoOn (moveFun e₁ e₂) (Ici b) := fun x hx y hy hxy ↦ by
    rwa [moveFun_of_ge e₁ e₂ hcb hdb hx, moveFun_of_ge e₁ e₂ hcb hdb hy]
  have s12 : StrictMonoOn (moveFun e₁ e₂) (Iic c) := by
    have := s1.union s2 isGreatest_Iic (isLeast_Icc hac.le)
    rwa [Iic_union_Icc_eq_Iic hac.le] at this
  have s123 : StrictMonoOn (moveFun e₁ e₂) (Iic b) := by
    have := s12.union s3 isGreatest_Iic (isLeast_Icc hcb.le)
    rwa [Iic_union_Icc_eq_Iic hcb.le] at this
  exact s123.Iic_union_Ici s4

private lemma surjective_moveFun (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    Function.Surjective (moveFun e₁ e₂) := by
  intro y
  rcases le_total y a with hya | hay
  · exact ⟨y, moveFun_of_le e₁ e₂ hya⟩
  rcases le_total y d with hyd | hdy
  · refine ⟨e₁.symm ⟨y, hay, hyd⟩, ?_⟩
    rw [moveFun_mem₁ e₁ e₂ hac had, OrderIso.apply_symm_apply]
  rcases le_total y b with hyb | hby
  · refine ⟨e₂.symm ⟨y, hdy, hyb⟩, ?_⟩
    rw [moveFun_mem₂ e₁ e₂ hac hcb had hdb, OrderIso.apply_symm_apply]
  · exact ⟨y, moveFun_of_ge e₁ e₂ hcb hdb hby⟩


/-- In a linear order whose nontrivial closed intervals are all order-isomorphic to `[0, 1]`, for
`a < c, d < b` some order automorphism sends `c` to `d` and fixes every point outside `(a, b)`. -/
theorem exists_orderIso_move (hI : ∀ a b : X, a < b → Nonempty (Icc a b ≃o Icc (0 : ℝ) 1))
    {a c d b : X} (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    ∃ f : X ≃o X, f c = d ∧ ∀ z, (z ≤ a ∨ b ≤ z) → f z = z := by
  obtain ⟨φ₁⟩ := hI a c hac
  obtain ⟨ψ₁⟩ := hI a d had
  obtain ⟨φ₂⟩ := hI c b hcb
  obtain ⟨ψ₂⟩ := hI d b hdb
  let e₁ : Icc a c ≃o Icc a d := φ₁.trans ψ₁.symm
  let e₂ : Icc c b ≃o Icc d b := φ₂.trans ψ₂.symm
  refine ⟨StrictMono.orderIsoOfSurjective (moveFun e₁ e₂)
    (strictMono_moveFun e₁ e₂ hac hcb had hdb) (surjective_moveFun e₁ e₂ hac hcb had hdb),
    ?_, ?_⟩
  · change moveFun e₁ e₂ ((⟨c, hac.le, le_rfl⟩ : Icc a c) : X) = d
    rw [moveFun_mem₁ e₁ e₂ hac had, iso_right hac.le had.le e₁]
  · rintro z (hz | hz)
    · exact moveFun_of_le e₁ e₂ hz
    · exact moveFun_of_ge e₁ e₂ hcb hdb hz

/-- Under the same hypothesis, with no least or greatest element, order automorphisms act
transitively on increasing pairs. -/
theorem exists_orderIso_pair [NoMinOrder X] [NoMaxOrder X]
    (hI : ∀ a b : X, a < b → Nonempty (Icc a b ≃o Icc (0 : ℝ) 1))
    {x₁ x₂ y₁ y₂ : X} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ f : X ≃o X, f x₁ = y₁ ∧ f x₂ = y₂ := by
  obtain ⟨a, ha⟩ := exists_lt (min x₁ y₁)
  obtain ⟨b, hb⟩ := exists_gt (max x₁ y₁)
  obtain ⟨f, hf, -⟩ := exists_orderIso_move hI (lt_of_lt_of_le ha (min_le_left _ _))
    (lt_of_le_of_lt (le_max_left _ _) hb) (lt_of_lt_of_le ha (min_le_right _ _))
    (lt_of_le_of_lt (le_max_right _ _) hb)
  have hfx : y₁ < f x₂ := hf ▸ f.strictMono hx
  obtain ⟨b', hb'⟩ := exists_gt (max (f x₂) y₂)
  obtain ⟨g, hg, hgfix⟩ := exists_orderIso_move hI hfx (lt_of_le_of_lt (le_max_left _ _) hb')
    hy (lt_of_le_of_lt (le_max_right _ _) hb')
  refine ⟨f.trans g, ?_, hg⟩
  change g (f x₁) = y₁
  rw [hf, hgfix y₁ (Or.inl le_rfl)]

end Glue

/-! ### The reversal of the long line -/

section Reversal

open Sum

/-- The reversal of the long line, exchanging its two halves. -/
noncomputable def rev (x : LongLine) : LongLine :=
  match ofLex x with
  | inl p => toLex (inr ((ofDual p : OpenLongRay) : LongRay))
  | inr q => if h : q = ⊥ then toLex (inr ⊥) else
      toLex (inl (toDual (⟨q, bot_lt_iff_ne_bot.2 h⟩ : OpenLongRay)))

/-- The reversal on the left half. -/
theorem rev_inl (p : OpenLongRay) : rev (toLex (inl (toDual p))) = toLex (inr (p : LongRay)) := rfl

/-- The reversal fixes `0`. -/
theorem rev_inr_bot : rev (toLex (inr ⊥)) = toLex (inr ⊥) := by simp only [rev, ofLex_toLex,
    ↓reduceDIte]

/-- The reversal on the right half. -/
theorem rev_inr {q : LongRay} (h : q ≠ ⊥) :
    rev (toLex (inr q)) = toLex (inl (toDual (⟨q, bot_lt_iff_ne_bot.2 h⟩ : OpenLongRay))) := by
  simp only [rev, ofLex_toLex, h, ↓reduceDIte]

/-- The reversal is an involution. -/
theorem rev_rev (x : LongLine) : rev (rev x) = x := by
  rcases x with (p | q)
  · change rev (rev (toLex (inl (toDual (ofDual p))))) = _
    rw [rev_inl, rev_inr (ne_of_gt (ofDual p).property)]
    rfl
  · by_cases h : q = ⊥
    · subst h; change rev (rev (toLex (inr ⊥))) = _; rw [rev_inr_bot, rev_inr_bot]; rfl
    · change rev (rev (toLex (inr q))) = _; rw [rev_inr h, rev_inl]; rfl

/-- The reversal is strictly decreasing. -/
theorem strictAnti_rev : StrictAnti rev := by
  intro x y hxy
  rcases x with (p | q) <;> rcases y with (p' | q')
  · change rev (toLex (inl (toDual (ofDual p')))) < rev (toLex (inl (toDual (ofDual p))))
    rw [rev_inl, rev_inl]
    simp only [Sum.Lex.inr_lt_inr_iff]
    change toLex (inl p) < toLex (inl p') at hxy
    rw [Sum.Lex.inl_lt_inl_iff] at hxy
    exact hxy
  · change toLex (inl p) < toLex (inr q') at hxy
    change rev (toLex (inr q')) < rev (toLex (inl (toDual (ofDual p))))
    rw [rev_inl]
    by_cases h : q' = ⊥
    · subst h; rw [rev_inr_bot, Sum.Lex.inr_lt_inr_iff]; exact (ofDual p).property
    · rw [rev_inr h]; exact Sum.Lex.inl_lt_inr _ _
  · change toLex (inr q) < toLex (inl p') at hxy
    exact absurd hxy (Sum.Lex.not_inr_lt_inl)
  · change toLex (inr q) < toLex (inr q') at hxy
    rw [Sum.Lex.inr_lt_inr_iff] at hxy
    have hq' : q' ≠ ⊥ := ne_bot_of_gt hxy
    change rev (toLex (inr q')) < rev (toLex (inr q))
    rw [rev_inr hq']
    by_cases h : q = ⊥
    · subst h; rw [rev_inr_bot]; exact Sum.Lex.inl_lt_inr _ _
    · rw [rev_inr h, Sum.Lex.inl_lt_inl_iff]
      exact hxy


/-- The reversal of the long line as a self-homeomorphism. -/
noncomputable def revHomeomorph : LongLine ≃ₜ LongLine :=
  have hcont : Continuous rev := by
    let r : LongLine ≃o LongLineᵒᵈ := StrictMono.orderIsoOfSurjective (toDual ∘ rev)
      strictAnti_rev.dual_right (fun y ↦ ⟨rev (ofDual y), by simp [rev_rev]⟩)
    exact continuous_ofDual.comp r.toHomeomorph.continuous
  { toFun := rev
    invFun := rev
    left_inv := rev_rev
    right_inv := rev_rev
    continuous_toFun := hcont
    continuous_invFun := hcont }

/-- The reversal reverses the order. -/
theorem revHomeomorph_strictAnti : StrictAnti revHomeomorph := fun _ _ h ↦ strictAnti_rev h

end Reversal

/-- Every nontrivial closed interval of the long line is order-isomorphic to `[0, 1]`. -/
theorem nonempty_orderIso_Icc {a b : LongLine} (h : a < b) :
    Nonempty (Icc a b ≃o Icc (0 : ℝ) 1) :=
  let ⟨_, hD, hd⟩ := LongLine.exists_countable_dense a b
  nonempty_orderIso_Icc_of_countable_dense h hD hd

/-- Homeomorphisms of the long line carry any increasing pair to any increasing pair. -/
theorem exists_homeomorph_pair {x₁ x₂ y₁ y₂ : LongLine} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ h : LongLine ≃ₜ LongLine, h x₁ = y₁ ∧ h x₂ = y₂ :=
  let ⟨f, hf₁, hf₂⟩ := exists_orderIso_pair (fun _ _ ↦ nonempty_orderIso_Icc) hx hy
  ⟨f.toHomeomorph, hf₁, hf₂⟩

/-- TBE-OP-5650 holds: the long line is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchLongLineHasStrongly2Homogeneous := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  rcases hx.lt_or_gt with hx | hx <;> rcases hy.lt_or_gt with hy | hy
  · exact exists_homeomorph_pair hx hy
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair (revHomeomorph_strictAnti hx) hy
    exact ⟨revHomeomorph.trans h, h₂, h₁⟩
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair (revHomeomorph_strictAnti hx) hy
    exact ⟨revHomeomorph.trans h, h₁, h₂⟩
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair hx hy
    exact ⟨h, h₂, h₁⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5650

end
end _Consolidated_002

-- Source: TbeOp5655.lean
section _Consolidated_003

/-!
# Discontinuous inversion on the homeomorphism group of the metric fan

Cycle three isolated points: `(0, n)`, `(m + 1, 0)`, `(m + 1, n + 1)`. Fix a compact-open
neighbourhood `[K, U]` of the identity. For each `m`, taking `n` sufficiently large puts the
first and third points outside `K` because compact sets meet each spine in a finite set. The
middle point converges to the vertex as `m` grows. If the vertex belongs to `K`, the high
spines are contained in `U`. Otherwise the middle point eventually misses `K`. Thus, for all
sufficiently large `m` and then all sufficiently large `n`, the cycle belongs to `[K, U]`.

The middle points and the vertex form a compact set disjoint from the closed zeroth spine.
Every inverse takes a middle point to that spine, so the inverses fail one fixed test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5655

open MetricFan

private noncomputable abbrev far (n : ℕ) := pt 0 n
private noncomputable abbrev middle (m : ℕ) := pt (m + 1) 0
private noncomputable abbrev near (m n : ℕ) := pt (m + 1) (n + 1)

private noncomputable def rotate (m n : ℕ) : Equiv.Perm MetricFan := by
  classical
  exact (Equiv.swap (far n) (middle m)).trans (Equiv.swap (far n) (near m n))

private theorem rotate_far (m n : ℕ) : rotate m n (far n) = middle m := by
  classical
  simp [rotate, Equiv.swap_apply_def, far, middle, near, pt_inj]

private theorem rotate_middle (m n : ℕ) : rotate m n (middle m) = near m n := by
  classical
  simp only [rotate, far, middle, near, Equiv.trans_apply, Equiv.swap_apply_right,
      Equiv.swap_apply_left]

private theorem rotate_other {m n : ℕ} {x : MetricFan}
    (h₁ : x ≠ far n) (h₂ : x ≠ middle m) (h₃ : x ≠ near m n) : rotate m n x = x := by
  classical
  simp only [rotate, Equiv.trans_apply, ne_eq, h₁, not_false_eq_true, h₂,
      Equiv.swap_apply_of_ne_of_ne, h₃]

private theorem continuous_of_fixes_tail {f : MetricFan → MetricFan} (M : ℕ)
    (hv : f vertex = vertex) (hf : ∀ m n, M ≤ m → f (pt m n) = pt m n) : Continuous f := by
  apply continuous_def.2
  intro U hU
  apply isOpen_iff.2
  intro hvU
  have := mem_preimage.mp hvU
  rw [hv] at this
  obtain ⟨N, hN⟩ := isOpen_iff.1 hU this
  refine ⟨max M N, fun m n hm ↦ ?_⟩
  change f (pt m n) ∈ U
  rw [hf m n (le_of_max_le_left hm)]
  exact hN m n (le_of_max_le_right hm)

private theorem rotate_vertex (m n : ℕ) : rotate m n vertex = vertex :=
  rotate_other (pt_ne_vertex _ _).symm (pt_ne_vertex _ _).symm (pt_ne_vertex _ _).symm

private theorem rotate_tail (m n i j : ℕ) (hi : m + 2 ≤ i) : rotate m n (pt i j) = pt i j := by
  apply rotate_other <;> intro eq <;> have := (pt_inj.mp eq).1 <;> omega

private noncomputable def cycle (m n : ℕ) : MetricFan ≃ₜ MetricFan where
  toEquiv := rotate m n
  continuous_toFun := continuous_of_fixes_tail (m + 2) (rotate_vertex m n) (rotate_tail m n)
  continuous_invFun := continuous_of_fixes_tail (m + 2)
    ((rotate m n).symm_apply_eq.2 (rotate_vertex m n).symm)
    fun i j hi ↦ (rotate m n).symm_apply_eq.2 (rotate_tail m n i j hi).symm

private theorem tendsto_middle : Tendsto middle atTop (𝓝 vertex) :=
  tendsto_pt_vertex.comp (tendsto_add_atTop_nat 1)

private theorem leaves_spine {K : Set MetricFan} (hK : IsCompact K) (m : ℕ) :
    ∀ᶠ n in atTop, pt m n ∉ K := by
  rw [← Nat.cofinite_eq_atTop]
  exact (finite_spine_of_isCompact hK m).compl_mem_cofinite

private abbrev indices : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private theorem forward {K U : Set MetricFan} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ᶠ mn in indices, MapsTo (cycle mn.1 mn.2) K U := by
  have hy : ∀ᶠ m in atTop, middle m ∈ K → ∀ n, near m n ∈ U := by
    by_cases hv : vertex ∈ K
    · obtain ⟨N, hN⟩ := isOpen_iff.1 hU (hKU hv)
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun _ n ↦ hN _ _ (by omega)
    · filter_upwards [tendsto_middle (hK.isClosed.isOpen_compl.mem_nhds hv)] with m hm
      exact fun h ↦ (hm h).elim
  apply eventually_curry_iff.2
  filter_upwards [hy] with m hm
  filter_upwards [leaves_spine hK 0, (tendsto_add_atTop_nat 1).eventually
    (leaves_spine hK (m + 1))] with n hx hz
  intro w hw
  change rotate m n w ∈ U
  by_cases he : w = middle m
  · subst w
    rw [rotate_middle]
    exact hm hw n
  · have hfar : w ≠ far n := by
      rintro rfl
      exact hx hw
    have hnear : w ≠ near m n := by
      rintro rfl
      exact hz hw
    rw [rotate_other hfar he hnear]
    exact hKU hw

private abbrev target : Set MetricFan := {x | ∃ n, x = pt 0 n}ᶜ

private theorem vertex_in_target : vertex ∈ target := by
  rintro ⟨n, h⟩
  exact pt_ne_vertex _ _ h.symm

private theorem middle_in_target (m : ℕ) : middle m ∈ target := by
  rintro ⟨n, h⟩
  have := (pt_inj.mp h).1
  omega

/-- Equip the homeomorphisms of the fan with the compact-open topology. -/
local instance compactOpenTopology : TopologicalSpace (MetricFan ≃ₜ MetricFan) :=
  compactOpenHomeoTopology MetricFan

/-- Inversion on the compact-open homeomorphism group of the metric fan is discontinuous at the
identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : MetricFan ≃ₜ MetricFan ↦ f.symm) (Homeomorph.refl MetricFan) := by
  intro hinv
  have inducing : IsInducing (Homeomorph.toContinuousMap :
      (MetricFan ≃ₜ MetricFan) → C(MetricFan, MetricFan)) := ⟨rfl⟩
  have hc : Tendsto (fun mn : ℕ × ℕ ↦ cycle mn.1 mn.2) indices
      (𝓝 (Homeomorph.refl MetricFan)) := by
    apply inducing.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hi := hinv.tendsto.comp hc
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (inducing.tendsto_nhds_iff.1 hi)
  have he := htests _ tendsto_middle.isCompact_insert_range target (isClosed_spine 0).isOpen_compl
    (fun x hx ↦ by
      rcases hx with rfl | ⟨m, rfl⟩
      · exact vertex_in_target
      · exact middle_in_target m)
  obtain ⟨m, hm⟩ := (eventually_curry_iff.1 he).exists
  obtain ⟨n, hn⟩ := hm.exists
  have hbad := hn (x := middle m) (mem_insert_of_mem _ (mem_range_self m))
  change (rotate m n).symm (middle m) ∈ target at hbad
  rw [(rotate m n).symm_apply_eq.2 (rotate_far m n).symm] at hbad
  exact hbad ⟨n, rfl⟩

/-- The metric fan does not have a compact-open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchMetricFanHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5655

end
end _Consolidated_003

-- Source: TbeOp5659.lean
section _Consolidated_004

/-!
# TBE-OP-5659: Michael line times the irrationals has finitely many homeomorphism orbits

In `MichaelLine`, every rational translation `x ↦ x + q` (`q : ℚ`) preserves both Euclidean open
sets and the set of irrationals, so all rationals lie in one orbit. Every irrational point is
clopen (isolated in a Hausdorff space), so swapping any two irrationals while fixing all other
points is an autohomeomorphism, placing all irrationals in a second orbit. Since `ℕ → ℕ` is
homogeneous (coordinatewise transpositions send `fun _ ↦ 0` to any `f : ℕ → ℕ`), the product
`MichaelLine × (ℕ → ℕ)` has at most two homeomorphism orbits. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5659

open TopologyByExample TopologyByExample.OpenProblems Set Filter Topology
open MichaelLine

private theorem continuous_ratAdd (q : ℚ) :
    Continuous (fun x : MichaelLine ↦ toReal.symm (toReal x + (q : ℝ))) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : Irrational (toReal x)
  · rw [ContinuousAt, nhds_of_irrational hx, tendsto_pure_left]
    exact fun _ hs ↦ mem_of_mem_nhds hs
  · have hx' : ¬Irrational (toReal (toReal.symm (toReal x + (q : ℝ)))) := by
      simp only [Equiv.apply_symm_apply]
      intro hirr
      exact hx (by simpa using hirr.sub_ratCast q)
    rw [ContinuousAt, nhds_of_not_irrational hx, nhds_of_not_irrational hx', tendsto_comap_iff]
    have hcont : Continuous (fun r : ℝ ↦ r + (q : ℝ)) := continuous_id.add continuous_const
    have h1 : Tendsto (fun r : ℝ ↦ r + (q : ℝ)) (𝓝 (toReal x)) (𝓝 (toReal x + (q : ℝ))) :=
      hcont.continuousAt
    exact h1.comp tendsto_comap

private noncomputable def ratAddHomeo (q : ℚ) : MichaelLine ≃ₜ MichaelLine where
  toEquiv :=
    { toFun := fun x ↦ toReal.symm (toReal x + (q : ℝ))
      invFun := fun x ↦ toReal.symm (toReal x + ((-q : ℚ) : ℝ))
      left_inv := fun x ↦ by
        apply toReal.injective
        simp only [Equiv.apply_symm_apply, Rat.cast_neg]
        ring
      right_inv := fun x ↦ by
        apply toReal.injective
        simp only [Equiv.apply_symm_apply, Rat.cast_neg]
        ring }
  continuous_toFun := continuous_ratAdd q
  continuous_invFun := continuous_ratAdd (-q)

private noncomputable def swapIrratHomeo {a b : MichaelLine}
    (ha : Irrational (toReal a)) (hb : Irrational (toReal b)) : MichaelLine ≃ₜ MichaelLine := by
  classical
  have hcont : Continuous (Equiv.swap a b : MichaelLine → MichaelLine) := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxa : x = a
    · subst hxa
      rw [ContinuousAt, nhds_of_irrational ha, tendsto_pure_left]
      exact fun _ hs ↦ mem_of_mem_nhds hs
    · by_cases hxb : x = b
      · subst hxb
        rw [ContinuousAt, nhds_of_irrational hb, tendsto_pure_left]
        exact fun _ hs ↦ mem_of_mem_nhds hs
      · have hU : IsOpen ({a, b}ᶜ : Set MichaelLine) :=
          (isClosed_singleton.union isClosed_singleton).isOpen_compl
        have hxU : x ∈ ({a, b}ᶜ : Set MichaelLine) := by simp only [mem_compl_iff, mem_insert_iff,
            hxa, mem_singleton_iff, hxb, or_self, not_false_eq_true]
        have hEq : (Equiv.swap a b : MichaelLine → MichaelLine) =ᶠ[𝓝 x] id :=
          Filter.mem_of_superset (hU.mem_nhds hxU) fun y hy ↦ by
            simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hy
            exact Equiv.swap_apply_of_ne_of_ne hy.1 hy.2
        exact continuousAt_id.congr hEq.symm
  exact
    { toEquiv := Equiv.swap a b
      continuous_toFun := hcont
      continuous_invFun := by
        change Continuous (Equiv.swap a b).symm
        rw [Equiv.symm_swap]
        exact hcont }

private def baireHomeo (f : ℕ → ℕ) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) where
  toEquiv :=
    { toFun := fun g n ↦ Equiv.swap 0 (f n) (g n)
      invFun := fun g n ↦ Equiv.swap 0 (f n) (g n)
      left_inv := fun g ↦ by funext n; simp only [Equiv.swap_apply_self]
      right_inv := fun g ↦ by funext n; simp }
  continuous_toFun := continuous_pi fun n ↦
    continuous_of_discreteTopology.comp (continuous_apply n)
  continuous_invFun := continuous_pi fun n ↦
    continuous_of_discreteTopology.comp (continuous_apply n)

/-- TBE-OP-5659: `MichaelLine × (ℕ → ℕ)` has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits := by
  unfold FrontierMined.PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  let p₀ : MichaelLine × (ℕ → ℕ) := (toReal.symm 0, fun _ ↦ 0)
  let p₁ : MichaelLine × (ℕ → ℕ) := (toReal.symm √2, fun _ ↦ 0)
  refine ⟨{p₀, p₁}, (finite_singleton p₁).insert p₀, fun ⟨x, f⟩ ↦ ?_⟩
  by_cases hx : Irrational (toReal x)
  · have hrt2 : Irrational (toReal (toReal.symm √2)) := by
      rw [Equiv.apply_symm_apply]
      exact irrational_sqrt_two
    refine ⟨p₁, mem_insert_of_mem _ rfl,
      (swapIrratHomeo hrt2 hx).prodCongr (baireHomeo f), ?_⟩
    apply Prod.ext
    · classical
      exact Equiv.swap_apply_left (toReal.symm √2) x
    · funext n
      exact Equiv.swap_apply_left 0 (f n)
  · rw [Irrational, not_not] at hx
    obtain ⟨q, hq⟩ := hx
    refine ⟨p₀, mem_insert _ _, (ratAddHomeo q).prodCongr (baireHomeo f), ?_⟩
    apply Prod.ext
    · apply toReal.injective
      change toReal (toReal.symm (toReal (toReal.symm 0) + (q : ℝ))) = toReal x
      simp only [Equiv.apply_symm_apply, hq, zero_add, Equiv.symm_apply_apply]
    · funext n
      exact Equiv.swap_apply_left 0 (f n)

end TopologyByExample.OpenProblems.Solutions.TbeOp5659

end
end _Consolidated_004

-- Source: TbeOp5661.lean
section _Consolidated_005

/-!
# Compact-open homeomorphisms of Misra's E₀

In a scattered space the evaluation of homeomorphisms is locally constant at each individual
point. Compact subsets of a T₁ P-space are finite, so its compact-open topology is determined
by these point evaluations. Misra's E₀ satisfies both hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5661

/-- Misra's E₀ has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchMisraE0HasCompactOpenHomeoGroup := compact_open

end TopologyByExample.OpenProblems.Solutions.TbeOp5661

end
end _Consolidated_005

-- Source: TbeOp5667.lean
section _Consolidated_006

/-!
# Homeomorphisms of the modified Fort space

Every open set meeting one of the added points has finite complement.
A compact subset of an open set missing both added points is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5667

private theorem cofinite_at_new {X : Type} {U : Set (ModifiedFort X)} (ho : IsOpen U)
    {b : Bool} (hb : ModifiedFort.infty b ∈ U) : Uᶜ.Finite := by
  refine (((ModifiedFort.isOpen_iff.mp ho b hb).image ModifiedFort.some).union
    (finite_range (ModifiedFort.infty (X := X)))).subset ?_
  intro z hz
  cases z with
  | coe x => exact Or.inl ⟨x, hz, rfl⟩
  | infty i => exact Or.inr (mem_range_self i)

private theorem finite_or_finite_compl {X : Type} {K U : Set (ModifiedFort X)}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) : K.Finite ∨ Uᶜ.Finite := by
  by_cases h : ∃ b, ModifiedFort.infty b ∈ U
  · obtain ⟨b, hb⟩ := h
    exact Or.inr (cofinite_at_new hU hb)
  left
  have iso : ∀ x ∈ K, IsOpen ({x} : Set (ModifiedFort X)) := by
    intro x hx
    cases x with
    | coe x => exact ModifiedFort.isOpen_singleton_some x
    | infty b => exact (h ⟨b, hKU hx⟩).elim
  exact CompactOpenPermutations.finite_of_isolated hK iso

/-- The compact-open homeomorphism group of any modified Fort space is a topological group. -/
theorem compact_open (X : Type) : CompactOpenHomeoGroup (ModifiedFort X) :=
  CompactOpenPermutations.of_scattered finite_or_finite_compl

/-- The modified Fort space on the reals has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchModifiedFortHasCompactOpenHomeoGroup := compact_open ℝ

end TopologyByExample.OpenProblems.Solutions.TbeOp5667

end
end _Consolidated_006

-- Source: TbeOp5670.lean
section _Consolidated_007

/-!
# TBE-OP-5670: the modified telophase space is not bihomogeneous

We disprove `FrontierMined.PartialMatchModifiedTelophaseHasBihomogeneous`; in fact the modified
telophase space is not even homogeneous. The two points at infinity cannot be separated by
disjoint neighbourhoods. A point `x` of `[0, ∞)`, on the other hand, can be separated from every
other point, since any other point has a different coordinate and the coordinate map to
`[0, ∞]` is continuous. A homeomorphism preserves the property of having a point from which one
cannot be separated, so it cannot send a point at infinity to `0`. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5670

open TopologyByExample TopologyByExample.OpenProblems Topology Filter Set ModifiedTelophase

/-- TBE-OP-5670 fails: no homeomorphism of the modified telophase space sends the point at
infinity `∞_E` to `0`, since `∞_E` cannot be separated from `∞_D` while `0` can be separated from
every other point. -/
theorem disproved : ¬FrontierMined.PartialMatchModifiedTelophaseHasBihomogeneous := by
  intro hb
  obtain ⟨k, hk, -⟩ := hb.out (top false) (emb 0)
  have hne : (𝓝 (top false) ⊓ 𝓝 (top true)).NeBot := inf_neBot_iff.2 fun U hU V hV ↦ by
    have : top true ∈ closure U := mem_of_mem_nhds (closure_mem_nhds_top U hU)
    obtain ⟨q, hqV, hqU⟩ := mem_closure_iff_nhds.1 this V hV
    exact ⟨q, hqU, hqV⟩
  have hne' : (𝓝 (emb 0) ⊓ 𝓝 (k (top true))).NeBot := by
    rw [← hk, ← k.map_nhds_eq, ← k.map_nhds_eq, ← map_inf k.injective]
    exact hne.map _
  have hcoord : coord (k (top true)) ≠ coord (emb 0) := by
    intro h
    have hr : k (top true) ≠ emb 0 := hk ▸ k.injective.ne (top_injective.ne (by decide))
    rcases eq_top_or_eq_emb (k (top true)) with ⟨j, hj⟩ | ⟨x, hx⟩
    · rw [hj] at h
      simp only [coord_top, coord_emb, ENNReal.coe_zero, ENNReal.top_ne_zero] at h
    · rw [hx] at h hr
      simp only [coord_emb, ENNReal.coe_inj] at h
      exact hr (h ▸ rfl)
  have hmap : (map coord (𝓝 (emb 0) ⊓ 𝓝 (k (top true)))).NeBot := hne'.map _
  have hle : map coord (𝓝 (emb 0) ⊓ 𝓝 (k (top true))) ≤
      𝓝 (coord (emb 0)) ⊓ 𝓝 (coord (k (top true))) :=
    le_inf (map_mono inf_le_left |>.trans (continuous_coord.tendsto _))
      (map_mono inf_le_right |>.trans (continuous_coord.tendsto _))
  exact hmap.ne (le_bot_iff.1 (hle.trans (disjoint_nhds_nhds.2 hcoord.symm).le_bot))

end TopologyByExample.OpenProblems.Solutions.TbeOp5670

end
end _Consolidated_007

-- Source: TbeOp5671.lean
section _Consolidated_008

/-!
# TBE-OP-5671: the modified telophase space is sober

We prove `FrontierMined.PartialMatchModifiedTelophaseHasSober`. The space is $T_1$, so it is
sober as soon as every irreducible set is a single point. The copy of `[0, ∞)` is an open Hausdorff
subspace, so an irreducible set meets it in at most one point `x`, and then `x` is isolated in the
set, which forces the set to be `{x}` (an open set meeting it only at `x` and the open set `{x}ᶜ`
would otherwise be disjoint on it). An irreducible set inside the two points at infinity is a
single point too, since each point at infinity has a neighbourhood missing the other. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5671

open Set Filter Topology
open scoped NNReal
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  ModifiedTelophase

/-- A preirreducible set of the modified telophase space has at most one point. -/
theorem subsingleton_of_isPreirreducible {S' : Set ModifiedTelophase}
    (hS : IsPreirreducible S') : S'.Subsingleton := by
  have := t1Space
  have hemb : ∀ a b : ℝ≥0, emb a ∈ S' → emb b ∈ S' → a = b := by
    intro a b ha hb
    by_contra hab
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab
    obtain ⟨z, hzS, ⟨x, hx, rfl⟩, ⟨y, hy, hxy⟩⟩ := hS _ _ (isOpenMap_emb u hu)
      (isOpenMap_emb v hv) ⟨emb a, ha, a, hau, rfl⟩ ⟨emb b, hb, b, hbv, rfl⟩
    exact huv.ne_of_mem hx hy (emb_injective hxy).symm
  have hone : ∀ a : ℝ≥0, emb a ∈ S' → S'.Subsingleton := fun a ha ↦
    Sweep29BSober.subsingleton_of_isolated hS ha isOpenEmbedding_emb.isOpen_range ⟨a, rfl⟩
      fun z ⟨⟨b, hb⟩, hzS⟩ ↦ by subst hb; exact congrArg emb (hemb b a hzS ha)
  by_cases h : ∃ a, emb a ∈ S'
  · obtain ⟨a, ha⟩ := h
    exact hone a ha
  push Not at h
  intro p hp q hq
  have htop : ∀ z ∈ S', ∃ i, z = top i := fun z hz ↦ by
    rcases eq_top_or_eq_emb z with hz' | ⟨x, rfl⟩
    · exact hz'
    · exact absurd hz (h x)
  obtain ⟨i, rfl⟩ := htop p hp
  refine Sweep29BSober.subsingleton_of_isolated hS hp (isOpen_S i) (top_mem_S i)
    (fun z ⟨hzi, hzS⟩ ↦ ?_) hp hq
  obtain ⟨j, rfl⟩ := htop z hzS
  rcases Bool.eq_or_eq_not j i with rfl | rfl
  · rfl
  · exact absurd hzi (top_not_mem_S i)

/-- TBE-OP-5671: the modified telophase space is sober. -/
theorem proved : FrontierMined.PartialMatchModifiedTelophaseHasSober :=
  haveI := t1Space
  Sweep29BSober.soberSpace_of_subsingleton fun _ ↦ subsingleton_of_isPreirreducible

end TopologyByExample.OpenProblems.Solutions.TbeOp5671

end
end _Consolidated_008

-- Source: TbeOp5653.lean
section _Consolidated_009

/-!
# TBE-OP-5653: the long ray is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchLongRayHasStrongly2Homogeneous`. Removing the least point
`0` of the long ray leaves a connected space, while removing any other point `p` disconnects it
into the points below and the points above `p`. So every autohomeomorphism fixes `0`, and no
autohomeomorphism sends the pair `(0, p)` to `(p, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5653

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5653 fails: the long ray is not strongly 2-homogeneous, since every autohomeomorphism
fixes its least point. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasStrongly2Homogeneous := by
  obtain ⟨p, hp⟩ := exists_gt (⊥ : LongRay)
  exact not_stronglyTwoHomogeneousSpace_of_forall_ne (x := (⊥ : LongRay)) (y := p) hp.ne
    fun h hh ↦ hp.ne (hh ▸ longRay_homeo_bot h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5653

end
end _Consolidated_009

-- Source: TbeOp5654.lean
section _Consolidated_010

/-!
# TBE-OP-5654: the long ray is not strongly locally homogeneous

We prove `¬ FrontierMined.PartialMatchLongRayHasStronglyLocallyHomogeneous`. Removing the least
point `0` of the long ray leaves a connected space, while removing any other point disconnects
it, so every autohomeomorphism fixes `0`. Every open set containing `0` also contains some point
`b > 0`, and no autohomeomorphism (supported in that set or not) sends `0` to `b`. So strong local
homogeneity fails at `0`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5654

open Set TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5654 fails: the long ray is not strongly locally homogeneous at its least point,
which every autohomeomorphism fixes. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasStronglyLocallyHomogeneous := by
  intro hS
  obtain ⟨U, hUo, hU, -, htrans⟩ := hS.out (⊥ : LongRay) univ isOpen_univ trivial
  have hcl : (⊥ : LongRay) ∈ closure (Ioi ⊥) := by
    rw [closure_Ioi' (exists_gt (⊥ : LongRay))]
    exact Set.self_mem_Ici
  obtain ⟨b, hbU, hb⟩ := mem_closure_iff.1 hcl U hUo hU
  obtain ⟨h, hh, -⟩ := htrans ⊥ hU b hbU
  exact (show (⊥ : LongRay) < b from hb).ne (hh ▸ longRay_homeo_bot h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5654

end
end _Consolidated_010

-- Source: TbeOp5658.lean
section _Consolidated_011

/-!
# TBE-OP-5658: the Michael line is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchMichaelLineHasStrongly2Homogeneous`. In the Michael line
every irrational point is isolated, while the rational point `0` is not, since its neighbourhoods
are its Euclidean neighbourhoods. An autohomeomorphism sends isolated points to isolated points,
so none sends `√2` to `0`, and in particular no autohomeomorphism sends the pair `(√2, 0)` to
`(0, √2)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5658

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- The rational point `0` of the Michael line is not isolated. -/
theorem not_isOpen_singleton_zero :
    ¬IsOpen ({MichaelLine.toReal.symm 0} : Set MichaelLine) := by
  intro h
  have hz : ¬Irrational (MichaelLine.toReal (MichaelLine.toReal.symm 0)) := by simp only [
      Equiv.apply_symm_apply, not_irrational_zero, not_false_eq_true]
  obtain ⟨t, ht, hts⟩ :=
    (MichaelLine.mem_nhds_of_not_irrational hz).1 (h.mem_nhds rfl)
  rw [Equiv.apply_symm_apply, Metric.mem_nhds_iff] at ht
  obtain ⟨ε, hε, hball⟩ := ht
  have hmem : MichaelLine.toReal.symm (ε / 2) ∈ MichaelLine.toReal ⁻¹' t := by
    simp only [Set.mem_preimage, Equiv.apply_symm_apply]
    exact hball (by rw [Metric.mem_ball, Real.dist_eq]; rw [abs_of_pos (by linarith)]; linarith)
  have := hts hmem
  rw [Set.mem_singleton_iff, MichaelLine.toReal.symm.injective.eq_iff] at this
  linarith

/-- TBE-OP-5658 fails: the Michael line is not strongly 2-homogeneous, because no
autohomeomorphism sends the isolated point `√2` to the non-isolated point `0`. -/
theorem disproved : ¬FrontierMined.PartialMatchMichaelLineHasStrongly2Homogeneous := by
  have hx : IsOpen ({MichaelLine.toReal.symm (Real.sqrt 2)} : Set MichaelLine) :=
    MichaelLine.isOpen_singleton (by simpa using irrational_sqrt_two)
  refine not_stronglyTwoHomogeneousSpace_of_forall_ne ?_
    (forall_ne_of_isOpen_singleton hx not_isOpen_singleton_zero)
  intro heq
  exact not_isOpen_singleton_zero (heq ▸ hx)

end TopologyByExample.OpenProblems.Solutions.TbeOp5658

end
end _Consolidated_011

-- Source: TbeOp5660.lean
section _Consolidated_012

/-!
# TBE-OP-5660: Misra's space `E₀` has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchMisraE0HasAbelianHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
Two transpositions of countable ordinals sharing one point give homeomorphisms that do not
commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5660

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms Order

/-- TBE-OP-5660 fails: Misra's space `E₀` does not have an abelian homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasAbelianHomeomorphismGroup :=
  not_abelian_of_perm MisraE0.lift (TopologyByExample.MisraE0.cell false ⊥)
    (fun _ _ h ↦ (TopologyByExample.MisraE0.cell.inj h).2.2) (fun _ _ ↦ rfl)
    (a := (⊥ : OmegaOne)) (b := succ ⊥) (c := succ (succ ⊥))
    (lt_succ _).ne (lt_succ _).ne ((lt_succ _).trans (lt_succ _)).ne

end TopologyByExample.OpenProblems.Solutions.TbeOp5660

end
end _Consolidated_012

-- Source: TbeOp5662.lean
section _Consolidated_013

/-!
# TBE-OP-5662: Misra's space `E₀` has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchMisraE0HasCountableHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
The transpositions exchanging `0` with each countable ordinal give uncountably many distinct
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5662

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5662 fails: Misra's space `E₀` does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasCountableHomeomorphismGroup :=
  not_countable_of_perm MisraE0.lift (TopologyByExample.MisraE0.cell false ⊥)
    (fun _ _ h ↦ (TopologyByExample.MisraE0.cell.inj h).2.2) (fun _ _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp5662

end
end _Consolidated_013

-- Source: TbeOp5664.lean
section _Consolidated_014

/-!
# TBE-OP-5664: the homeomorphism orbits of Misra's space `E₀` are not all open

We prove `¬ FrontierMined.PartialMatchMisraE0HasOpenOrbits`. A homeomorphism cannot send a row
point to a cell: cells are isolated, while a row point is not, since an open set containing the
row point `row α` contains all but countably many cells of that row, and there are uncountably
many. So the orbit of a row point contains no cell; it therefore cannot be open, as an open set
containing a row point contains cells of its row. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5664

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.MisraE0

/-- TBE-OP-5664 fails: in Misra's space `E₀` the orbit of a row point is not open. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasOpenOrbits := by
  rintro ⟨h⟩
  have hO := h (row ⊥)
  have hrow : row ⊥ ∈ {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y} :=
    ⟨Homeomorph.refl _, rfl⟩
  have hL : {β | cell false ⊥ β ∉
      {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y}}.Countable :=
    hO.1 ⊥ hrow false
  have hall : ∀ β : OmegaOne, cell false ⊥ β ∉
      {y : TopologyByExample.MisraE0 | ∃ g : _ ≃ₜ _, g (row ⊥) = y} := by
    rintro β ⟨g, hg⟩
    have hopen : IsOpen ({row ⊥} : Set TopologyByExample.MisraE0) := by
      have : ({row ⊥} : Set TopologyByExample.MisraE0) = g ⁻¹' {cell false ⊥ β} := by
        ext x
        simp only [Set.mem_singleton_iff, Set.mem_preimage]
        exact ⟨fun hx ↦ hx ▸ hg, fun hx ↦ g.injective (hx.trans hg.symm)⟩
      rw [this]
      exact (isOpen_singleton_cell false ⊥ β).preimage g.continuous
    have h2 : {γ | cell false ⊥ γ ∉ ({row ⊥} : Set TopologyByExample.MisraE0)}.Countable :=
      hopen.1 ⊥ rfl false
    refine Set.not_countable_univ (h2.mono fun γ _ ↦ ?_)
    simp only [Set.mem_singleton_iff, reduceCtorEq, not_false_eq_true, Set.ofPred_true,
        Set.mem_univ]
  refine Set.not_countable_univ (hL.mono fun β _ ↦ hall β)

end TopologyByExample.OpenProblems.Solutions.TbeOp5664

end
end _Consolidated_014

-- Source: TbeOp5666.lean
section _Consolidated_015

/-!
# TBE-OP-5666: the modified Fort space on ℝ has a non-abelian homeomorphism group

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
The homeomorphisms induced by `x ↦ x + 1` and `x ↦ -x` do not commute (at `0` one composite
gives `-1` and the other `1`). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5666

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5666 fails: the homeomorphism group of the modified Fort space on `ℝ` is not
abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchModifiedFortHasAbelianHomeomorphismGroup := by
  intro h
  have := congrArg (fun g ↦ g (ModifiedFort.some (0 : ℝ)))
    (h.out (modifiedFortHomeomorph (Equiv.addRight (1 : ℝ)) (Equiv.refl Bool))
      (modifiedFortHomeomorph (Equiv.neg ℝ) (Equiv.refl Bool)))
  simp only [Homeomorph.trans_apply, modifiedFortHomeomorph_some, ModifiedFort.some_inj] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5666

end
end _Consolidated_015

-- Source: TbeOp5668.lean
section _Consolidated_016

/-!
# TBE-OP-5668: the modified Fort space on ℝ has finitely many homeomorphism orbits

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
Transpositions of the reals and of the two new points then show that every point lies in the
orbit of `0` or of one of the new points, so there are at most two orbits. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5668

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5668 holds: the modified Fort space on `ℝ` has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchModifiedFortHasFinitelyManyOrbits := by
  classical
  refine finitelyManyOrbitsSpace_of_reps
    (![ModifiedFort.some (0 : ℝ), ModifiedFort.infty false] : Fin 2 → ModifiedFort ℝ) ?_
  intro x
  induction x with
  | coe x =>
    refine ⟨0, modifiedFortHomeomorph (Equiv.swap 0 x) (Equiv.refl Bool), ?_⟩
    simp only [Fin.isValue, Matrix.cons_val_zero, modifiedFortHomeomorph_some,
        Equiv.swap_apply_left]
  | infty b =>
    refine ⟨1, modifiedFortHomeomorph (Equiv.refl ℝ) (Equiv.swap false b), ?_⟩
    simp only [Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_fin_one,
        modifiedFortHomeomorph_infty, Equiv.swap_apply_left]

end TopologyByExample.OpenProblems.Solutions.TbeOp5668

end
end _Consolidated_016

-- Source: TbeOp5669.lean
section _Consolidated_017

/-!
# TBE-OP-5669: the modified Fort space on ℝ has a fixed-point-free homeomorphism

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
Translating the reals by `1` and exchanging the two new points gives a homeomorphism without
fixed points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5669

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5669 fails: translating the reals by `1` and exchanging the two new points is a
fixed-point-free homeomorphism of the modified Fort space on `ℝ`. -/
theorem disproved : ¬ FrontierMined.PartialMatchModifiedFortHasHomeomorphismFixedPointProperty := by
  intro h
  obtain ⟨x, hx⟩ := h.out (modifiedFortHomeomorph (Equiv.addRight (1 : ℝ)) (Equiv.swap false true))
  induction x with
  | coe x =>
    rw [modifiedFortHomeomorph_some, ModifiedFort.some_inj] at hx
    simp only [Equiv.coe_addRight, add_eq_left, one_ne_zero] at hx
  | infty b =>
    rw [modifiedFortHomeomorph_infty, ModifiedFort.infty_inj] at hx
    cases b <;> simp at hx

end TopologyByExample.OpenProblems.Solutions.TbeOp5669

end
end _Consolidated_017

-- Source: TbeOp5644.lean
section _Consolidated_018

/-!
# TBE-OP-5644: the K-topology has a non-abelian homeomorphism group

The statement asks whether any two autohomeomorphisms of the K-topology on the real line commute.
They do not. For `a ≥ 1` and `c > 0`, the map of `ℝ` that is the identity on `(-∞, a]` and
`x ↦ a + c (x - a)` on `[a, ∞)` fixes `K = {1/n}` pointwise and is a homeomorphism of the
K-topology. With `c = 2`, the maps with hinge points `1` and `2` do not commute: composing them in
one order sends `2` to `4`, in the other to `3`. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5644

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5644 fails: the K-topology on the real line does not have an abelian homeomorphism group.
-/
theorem disproved : ¬FrontierMined.PartialMatchKTopologyHasAbelianHomeomorphismGroup :=
  kTopology_not_abelianHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5644

end
end _Consolidated_018

-- Source: TbeOp5646.lean
section _Consolidated_019

/-!
# TBE-OP-5646: the K-topology has uncountably many autohomeomorphisms

The statement asks whether the K-topology on the real line (the topology generated by the usual
open sets and `ℝ \ K`, where `K = {1/n}`) has a countable homeomorphism group. It does not. For
each `c > 0` the map of `ℝ` that is the identity on `(-∞, 2]` and `x ↦ 2 + c (x - 2)` on
`[2, ∞)` is a homeomorphism of `ℝ` fixing `K` pointwise, so it maps sets `U \ B` (with `U` open
and `B ⊆ K`) to sets of the same form and is a homeomorphism of the K-topology. Distinct `c` give
distinct maps (they send `3` to `2 + c`), so there are uncountably many. A short argument; not
claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5646

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5646 fails: the K-topology on the real line does not have a countable homeomorphism
group. -/
theorem disproved : ¬FrontierMined.PartialMatchKTopologyHasCountableHomeomorphismGroup :=
  kTopology_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5646

end
end _Consolidated_019

-- Source: TbeOp5651.lean
section _Consolidated_020

/-!
# TBE-OP-5651: the long ray has uncountably many autohomeomorphisms

The statement asks whether the long ray `ω₁ ×ₗ [0, 1)` has a countable homeomorphism group. It
does not. For each `s > 0`, `t ↦ t ^ s` is an order automorphism of `[0, 1)`; applying it in the
second coordinate of every point is an order automorphism of the lexicographic product, hence a
homeomorphism of its order topology. Distinct `s` move `(α, 1/2)` to distinct points, so there are
uncountably many. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5651

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5651 fails: the long ray does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasCountableHomeomorphismGroup :=
  longRay_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5651

end
end _Consolidated_020

-- Source: TbeOp5652.lean
section _Consolidated_021

/-!
# TBE-OP-5652: the long ray has infinitely many autohomeomorphisms

The statement asks whether the long ray `ω₁ ×ₗ [0, 1)` has a finite homeomorphism group. It does
not: applying the order automorphism `t ↦ t ^ s` of `[0, 1)` (for `s > 0`) in every segment gives
uncountably many distinct order automorphisms, hence homeomorphisms, of the long ray. A short
argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5652

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5652 fails: the long ray does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasFiniteHomeomorphismGroup :=
  not_finiteHomeomorphismGroup_of_not_countable longRay_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5652

end
end _Consolidated_021

-- Source: TbeOp5656.lean
section _Consolidated_022

/-!
# TBE-OP-5656: the metric fan has infinitely many autohomeomorphisms

The statement asks whether the metric fan has a finite homeomorphism group. It does not. A set
containing the vertex is open exactly when it contains every point of the spines from some index
on, and every other point is isolated, so any permutation of the points of the first spine, fixing
everything else, is a homeomorphism. Swapping the first point of that spine with the `(n+1)`-st,
for `n ∈ ℕ`, gives infinitely many distinct ones. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5656

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5656 fails: the metric fan does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMetricFanHasFiniteHomeomorphismGroup :=
  metricFan_not_finiteHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5656

end
end _Consolidated_022

-- Source: TbeOp5657.lean
section _Consolidated_023

/-!
# TBE-OP-5657: the metric fan has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of the metric fan has finite order. It does
not. Any permutation of the points of the first spine, fixing everything else, is a homeomorphism
(a neighbourhood of the vertex contains every point of the spines from some index on, and the
other points are isolated). Identifying that spine with `ℤ` and shifting by one gives a
homeomorphism no positive power of which fixes the first point. A short argument; not claimed as
new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5657

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5657 fails: the metric fan does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMetricFanHasTorsionHomeomorphismGroup :=
  metricFan_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5657

end
end _Consolidated_023

-- Source: TbeOp5641.lean
section _Consolidated_024

/-!
# TBE-OP-5641: K-modified Hewitt corkscrew is not countably compact

Choosing one ordinary point `⟨⟨⟨r, 0, Niemytzki.axisPt 0⟩⟩⟩` per corkscrew index `r : ℝ` gives a
continuum-sized subset of `KModifiedHewittCorkscrew.Base` all of whose subsets are closed in
`Base`. Because `KModifiedHewittCorkscrew.Space` carries a finer topology (`continuous_toBase`),
all subsets of this set remain closed in `Space`, obstructing countable compactness. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5641

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- Canonical injection of `ℝ` into `KModifiedHewittCorkscrew.Space` picking one ordinary point
per corkscrew copy. -/
def axisSample (r : ℝ) : KModifiedHewittCorkscrew.Space :=
  ⟨⟨⟨r, 0, Niemytzki.axisPt 0⟩⟩⟩

/-- `axisSample` is injective. -/
theorem axisSample_injective : Function.Injective axisSample := fun _ _ h ↦
  congrArg (fun x : KModifiedHewittCorkscrew.Space ↦ x.toBase.toPoint.index) h

/-- Every subset of `range axisSample` is closed in `KModifiedHewittCorkscrew.Space`. -/
theorem isClosed_of_subset_range_axisSample {T : Set KModifiedHewittCorkscrew.Space}
    (hT : T ⊆ range axisSample) : IsClosed T := by
  have hbase_cl : IsClosed (KModifiedHewittCorkscrew.Space.toBase '' T) := by
    rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
    intro i
    have hsub : HewittCondensedBernsteinNiemytzki.copy KModifiedHewittCorkscrew.attachOffSeq i ⁻¹'
        (KModifiedHewittCorkscrew.Space.toBase '' T) ⊆
        {DoubleJones.Space.neg, DoubleJones.Space.pos,
          DoubleJones.Space.point 0 (Niemytzki.axisPt 0)} := by
      intro t ht
      cases t with
      | neg => exact Or.inl rfl
      | pos => exact Or.inr (Or.inl rfl)
      | point k y =>
        obtain ⟨x, hxT, hx⟩ := ht
        obtain ⟨r, rfl⟩ := hT hxT
        have hp : (⟨r, 0, Niemytzki.axisPt 0⟩ : HewittCondensedBernsteinNiemytzki.Point) =
            ⟨i, k, y⟩ := congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hx
        have hk : (0 : ℤ) = k := congrArg HewittCondensedBernsteinNiemytzki.Point.level hp
        have hy : Niemytzki.axisPt 0 = y :=
          congrArg HewittCondensedBernsteinNiemytzki.Point.coord hp
        exact Or.inr (Or.inr (by subst hk hy; rfl))
    exact (((Set.finite_singleton _).insert _).insert _).subset hsub |>.isClosed
  have hpre : T = KModifiedHewittCorkscrew.Space.toBase ⁻¹'
      (KModifiedHewittCorkscrew.Space.toBase '' T) :=
    (preimage_image_eq T fun _ _ h ↦ KModifiedHewittCorkscrew.Space.ext h).symm
  rw [hpre]
  exact hbase_cl.preimage KModifiedHewittCorkscrew.continuous_toBase

/-- TBE-OP-5641: `KModifiedHewittCorkscrew.Space` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace KModifiedHewittCorkscrew.Space := h
  have hfin : (range axisSample).Finite :=
    finite_of_forall_isClosed fun _ hT ↦ isClosed_of_subset_range_axisSample hT
  exact Set.infinite_range_of_injective axisSample_injective hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5641

end
end _Consolidated_024

-- Source: TbeOp5648.lean
section _Consolidated_025

/-!
# TBE-OP-5648: Knaster–Kuratowski bouquet over `NonUrysohn` is not countably compact

`KnasterNonUrysohnBouquet` is `KnasterDowkerBouquet NonUrysohn`. Since `NonUrysohn` is nonempty
and $T_1$, `KnasterKuratowskiFan` embeds as a closed subspace of `KnasterNonUrysohnBouquet`,
ruling out countable compactness. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5648

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5648: `KnasterNonUrysohnBouquet` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKnasterNonUrysohnBouquetHasCountablyCompact := by
  have : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩
  exact knasterDowkerBouquet_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5648

end
end _Consolidated_025

-- Source: TbeOp5649.lean
section _Consolidated_026

/-!
# TBE-OP-5649: Knaster–Kuratowski bouquet over `ω₁` is not sequentially compact

`KnasterOmegaOneBouquet` is `KnasterDowkerBouquet OmegaOne`. Since `OmegaOne` is nonempty and
$T_1$, `KnasterKuratowskiFan` embeds as a closed subspace, so `KnasterOmegaOneBouquet` is not
countably compact and hence not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5649

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5649: `KnasterOmegaOneBouquet` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKnasterOmegaOneBouquetHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace KnasterOmegaOneBouquet := h
  exact knasterDowkerBouquet_not_countablyCompactSpace (D := OmegaOne) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5649

end
end _Consolidated_026

-- Source: TbeOp5672.lean
section _Consolidated_027

/-!
# TBE-OP-5672: the modified telophase space is well-filtered

We prove `FrontierMined.PartialMatchModifiedTelophaseHasWellFiltered`. The modified telophase
space is sober (TBE-OP-5671: it is $T_1$ and every irreducible set is a single point, because the
copy of `[0, ∞)` is an open Hausdorff subspace and each point at infinity has a neighbourhood
missing the other), and every sober space is well-filtered. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5672

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5672: the modified telophase space is well-filtered. -/
theorem proved : FrontierMined.PartialMatchModifiedTelophaseHasWellFiltered :=
  haveI : SoberSpace ModifiedTelophase := TbeOp5671.proved
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5672

end
end _Consolidated_027

-- Source: TbeOp5663.lean
section _Consolidated_028

/-!
# TBE-OP-5663: Misra's space `E₀` does not have a finite homeomorphism group

We prove `¬ FrontierMined.PartialMatchMisraE0HasFiniteHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
So the homeomorphism group is uncountable (TBE-OP-5662), and in particular infinite. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5663

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5663 fails: Misra's space `E₀` does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasFiniteHomeomorphismGroup :=
  not_finite_of_not_countable TbeOp5662.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp5663

end
end _Consolidated_028

-- Source: TbeOp5642.lean
section _Consolidated_029

/-!
# TBE-OP-5642: K-modified Hewitt corkscrew is not second countable

From TBE-OP-5641, `range TbeOp5641.axisSample` is an uncountable subset of
`KModifiedHewittCorkscrew.Space` all of whose subsets are closed. Hence the space is not Lindelöf
(`countable_of_forall_isClosed`), and in particular not second countable. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5642

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- `KModifiedHewittCorkscrew.Space` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace KModifiedHewittCorkscrew.Space := by
  intro _
  have hcount : (range TbeOp5641.axisSample).Countable :=
    countable_of_forall_isClosed fun _ hT ↦ TbeOp5641.isClosed_of_subset_range_axisSample hT
  have : Countable (range TbeOp5641.axisSample) := hcount.to_subtype
  have hR : Countable ℝ := Function.Injective.countable
    (f := fun r : ℝ ↦ (⟨TbeOp5641.axisSample r, mem_range_self r⟩ : range TbeOp5641.axisSample))
    fun _ _ h ↦ TbeOp5641.axisSample_injective (congrArg Subtype.val h)
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0 (α := ℝ))

/-- TBE-OP-5642: `KModifiedHewittCorkscrew.Space` is not second countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSecondCountable := by
  intro h
  have : SecondCountableTopology KModifiedHewittCorkscrew.Space := h
  exact not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5642

end
end _Consolidated_029

-- Source: TbeOp5643.lean
section _Consolidated_030

/-!
# TBE-OP-5643: K-modified Hewitt corkscrew is not σ-compact

By TBE-OP-5642, `KModifiedHewittCorkscrew.Space` is not Lindelöf, so it cannot be σ-compact. This
is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5643

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5643: `KModifiedHewittCorkscrew.Space` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSigmaCompact := by
  intro h
  have : SigmaCompactSpace KModifiedHewittCorkscrew.Space := h
  exact TbeOp5642.not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5643

end
end _Consolidated_030
