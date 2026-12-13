/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.TbeOp5645

/-!
# Discontinuous compact - open inversion on the infinite cage

In the band between heights `2` and `3`, every cage point lies on one of the vertical teeth
or on the axis. A tooth at `1 / (n + 1)` is locally isolated from all other vertical lines.
Take an increasing homeomorphism which changes height only on this tooth, between a lower
endpoint tending up to `5 / 2` and the fixed upper endpoint `11 / 4`. Send the point of height
`21 / 8` down to `5 / 2` and fix the other teeth.

Suppose a sequence of moved points, one on each of a subsequence of teeth, converges in the
cage. Its limit lies on the axis, between `5 / 2` and `11 / 4`. The only such cage point is the
upper endpoint of the first axis segment, at height `5 / 2`. Eventually the input heights are
below `21 / 8`. Their images are then squeezed between the moving lower endpoints and `5 / 2`, so
they have the same limit. Compactness now gives compact - open convergence of the maps to the
identity. The inverses take points of the convergent sequence at height `5 / 2` back up to
`21 / 8` and hence fail one fixed compact - open test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5633

open _root_.TopologyByExample.InfiniteCage

private abbrev X := InfiniteCage
private abbrev R3 := ℝ × ℝ × ℝ
private noncomputable def a (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
private abbrev topY : ℝ := 5 / 2
private abbrev farY : ℝ := 21 / 8
private abbrev hi : ℝ := 11 / 4
private noncomputable def lo (n : ℕ) := topY - a n / 4
private theorem a_pos (n : ℕ) : 0 < a n := by dsimp [a]; positivity
private theorem a_small (n : ℕ) : a n ≤ 1 := by
  dsimp [a]
  apply (div_le_iff₀ n.cast_add_one_pos).2
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem lim_a : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
private theorem lim_lo : Tendsto lo atTop (𝓝 topY) := by
  change Tendsto (fun n ↦ topY - a n / 4) atTop _
  simpa using ((tendsto_const_nhds (x := topY)).sub (lim_a.div_const 4))
private theorem lo_between (n : ℕ) : 2 < lo n ∧ lo n < topY := by
  dsimp [lo, topY]; constructor <;> linarith [a_small n, a_pos n]
private noncomputable def up (n : ℕ) : ℝ ≃o ℝ :=
  (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY) (x := farY) (R := hi)
    (lo_between n).2 (by norm_num) (by norm_num)).choose
private theorem up_spec (n : ℕ) : up n topY = farY ∧ (∀ t ≤ lo n, up n t = t) ∧
    (∀ t ≥ hi, up n t = t) := (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY)
    (x := farY) (R := hi) (lo_between n).2 (by norm_num) (by norm_num)).choose_spec
private theorem down_spec (n : ℕ) : (up n).symm farY = topY ∧
    (∀ t ≤ lo n, (up n).symm t = t) ∧ (∀ t ≥ hi, (up n).symm t = t) :=
  ⟨(up n).symm_apply_eq.2 (up_spec n).1.symm, fun t ht ↦ (up n).symm_apply_eq.2
    ((up_spec n).2.1 t ht).symm, fun t ht ↦ (up n).symm_apply_eq.2 ((up_spec n).2.2 t ht).symm⟩
private abbrev coord (p : X) : ℝ := p.val.1
private abbrev height (p : X) : ℝ := p.val.2.1
private abbrev last (p : X) : ℝ := p.val.2.2
private theorem cont_coord : Continuous coord := continuous_fst.comp continuous_subtypeVal
private theorem cont_y : Continuous height :=
  (continuous_fst.comp continuous_snd).comp continuous_subtypeVal
private theorem cont_z : Continuous last :=
  (continuous_snd.comp continuous_snd).comp continuous_subtypeVal

private theorem vertical {p : X} (hl : 2 < height p) (hr : height p < 3) :
    (coord p = 0 ∨ coord p ∈ KTopology.kSet) ∧ last p = 0 := by
  obtain ⟨k, h⟩ := mem_iUnion.1 p.property
  rcases h with (h | h) | h
  · obtain ⟨e, _, _, ez⟩ := mem_segA.1 h
    exact ⟨Or.inr ⟨k, by simpa [one_div] using e.symm⟩, ez⟩
  · obtain ⟨e, _, _, ez⟩ := mem_segB.1 h
    exact ⟨Or.inl e, ez⟩
  · have he := (mem_arcC.1 h).2.2.1
    change height p = _ at he
    cases k with
    | zero => norm_num at he; linarith
    | succ k => push_cast at he; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]

private theorem locally_same {p : X} (n : ℕ) (he : coord p = a n) (hl : 2 < height p)
    (hr : height p < 3) : ∀ᶠ q in 𝓝 p, coord q = a n := by
  have ht : Tendsto coord (𝓝 p) (𝓝 (a n)) := he ▸ cont_coord.continuousAt (x := p)
  have hm : a n ∈ KTopology.kSet := ⟨n, by simp [a, one_div]⟩
  filter_upwards [ht (Ioi_mem_nhds (a_pos n)), ht (KTopology.eventually_mem_kSet_imp_eq hm),
    cont_y.continuousAt (x := p) (Ioo_mem_nhds hl hr)] with q hp hq hy
  rcases (vertical hy.1 hy.2).1 with hx | hx
  · exact (hp.ne' hx).elim
  · exact hq hx

private noncomputable def yMap (n : ℕ) (e : ℝ ≃o ℝ) (p : X) :=
  if coord p = a n then e (height p) else height p
private theorem y_cont (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t) :
    Continuous (yMap n e) := by
  apply continuous_iff_continuousAt.2
  intro p
  by_cases he : coord p = a n
  · by_cases hs : height p ∈ Ioo (2 : ℝ) 3
    · apply (e.toHomeomorph.continuous.comp cont_y).continuousAt.congr
      filter_upwards [locally_same n he hs.1 hs.2] with q hq
      simp [yMap, hq]
    · have hh : height p ∉ Icc (lo n) hi := fun h ↦
        hs ⟨(lo_between n).1.trans_le h.1, h.2.trans_lt (by norm_num)⟩
      apply cont_y.continuousAt.congr
      filter_upwards [cont_y.continuousAt (x := p) (isClosed_Icc.isOpen_compl.mem_nhds hh)]
        with q hq
      have e' : e (height q) = height q := by
        rcases not_and_or.1 hq with h | h
        · exact hL _ (le_of_not_ge h)
        · exact hR _ (le_of_not_ge h)
      simp [yMap, e']
  · apply cont_y.continuousAt.congr
    filter_upwards [cont_coord.continuousAt (x := p) (isOpen_compl_singleton.mem_nhds he)] with q hq
    simp [yMap, show coord q ≠ a n from hq]

private theorem lift_mem (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t)
    (p : X) : (coord p, yMap n e p, last p) ∈ cage := by
  by_cases hf : yMap n e p = height p
  · rw [hf]; exact p.property
  have hxy : coord p = a n ∧ lo n < height p ∧ height p < hi := by
    by_cases he : coord p = a n
    · refine ⟨he, lt_of_not_ge (fun h ↦ hf ?_), lt_of_not_ge (fun h ↦ hf ?_)⟩
      · simp [yMap, he, hL _ h]
      · simp [yMap, he, hR _ h]
    · exact (hf (by simp [yMap, he])).elim
  have hml : lo n < e (height p) := by simpa [hL _ le_rfl] using e.strictMono hxy.2.1
  have hmr : e (height p) < hi := by simpa [hR _ le_rfl] using e.strictMono hxy.2.2
  refine mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ?_))⟩
  rw [show yMap n e p = e (height p) by simp [yMap, hxy.1]]
  exact ⟨hxy.1, by linarith [(lo_between n).1], by
    dsimp [hi] at hmr
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)],
    (vertical ((lo_between n).1.trans hxy.2.1) (hxy.2.2.trans (by norm_num))).2⟩

private noncomputable def lift (n : ℕ) : X ≃ₜ X where
  toFun p := ⟨_, lift_mem n (up n).symm (down_spec n).2.1 (down_spec n).2.2 p⟩
  invFun p := ⟨_, lift_mem n (up n) (up_spec n).2.1 (up_spec n).2.2 p⟩
  left_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  right_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  continuous_toFun :=
    (cont_coord.prodMk
      ((y_cont n _ (down_spec n).2.1 (down_spec n).2.2).prodMk cont_z)).subtype_mk _
  continuous_invFun :=
    (cont_coord.prodMk ((y_cont n _ (up_spec n).2.1 (up_spec n).2.2).prodMk cont_z)).subtype_mk _

private theorem moved {p : X} {n : ℕ} (hne : lift n p ≠ p) :
    coord p = a n ∧ lo n < height p ∧ height p < hi ∧ last p = 0 := by
  have hf : yMap n (up n).symm p ≠ height p := fun he ↦
    hne (Subtype.ext (Prod.ext rfl (Prod.ext he rfl)))
  by_cases he : coord p = a n
  · have hl : lo n < height p := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.1 _ h])
    have hr : height p < hi := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.2 _ h])
    exact ⟨he, hl, hr,(vertical ((lo_between n).1.trans hl) (hr.trans (by norm_num))).2⟩
  · exact (hf (by simp [yMap, he])).elim

private theorem moved_converges {p : X} {k : ℕ → ℕ} {z : ℕ → X} (hk : Tendsto k atTop atTop)
    (hz : Tendsto z atTop (𝓝 p)) (hne : ∀ i, lift (k i) (z i) ≠ z i) :
    Tendsto (fun i ↦ lift (k i) (z i)) atTop (𝓝 p) := by
  have spec (i : ℕ) := moved (hne i)
  have hcx : Tendsto (coord ∘ z) atTop (𝓝 0) := (lim_a.comp hk).congr fun i ↦ (spec i).1.symm
  have hcz : Tendsto (last ∘ z) atTop (𝓝 0) := tendsto_const_nhds.congr fun i ↦ (spec i).2.2.2.symm
  have hp₁ := tendsto_nhds_unique (cont_coord.continuousAt.tendsto.comp hz) hcx
  have hp₃ := tendsto_nhds_unique (cont_z.continuousAt.tendsto.comp hz) hcz
  have hy := cont_y.continuousAt.tendsto.comp hz
  have hlo : topY ≤ height p := le_of_tendsto_of_tendsto (lim_lo.comp hk) hy
    (Eventually.of_forall fun i ↦ (spec i).2.1.le)
  have hhi : height p ≤ hi := le_of_tendsto hy (Eventually.of_forall fun i ↦ (spec i).2.2.1.le)
  have haxis : ((0, height p, 0) : R3) ∈ cage := by
    have heq : (p : R3) = (0, height p, 0) := Prod.ext hp₁ (Prod.ext rfl hp₃)
    exact heq ▸ p.property
  have hp₂ : height p = topY := le_antisymm (le_of_not_gt fun h ↦
    (not_mem_cage h (hhi.trans_lt (by norm_num))) haxis) hlo
  have he (i : ℕ) : height (lift (k i) (z i)) = (up (k i)).symm (height (z i)) := by
    change yMap _ _ _ = _
    simp [yMap,(spec i).1]
  have low (i : ℕ) : lo (k i) ≤ height (lift (k i) (z i)) := by
    rw [he]
    simpa only [(down_spec (k i)).2.1 _ le_rfl] using (up (k i)).symm.monotone (spec i).2.1.le
  have high : ∀ᶠ i in atTop, height (lift (k i) (z i)) ≤ topY := by
    filter_upwards [hy (Iio_mem_nhds (by rw [hp₂]; norm_num : height p < farY))] with i hi'
    rw [he]
    exact ((up (k i)).symm.monotone (show height (z i) ≤ farY from le_of_lt hi')).trans_eq
      (down_spec (k i)).1
  have lim : Tendsto (fun i ↦ height (lift (k i) (z i))) atTop (𝓝 topY) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' (lim_lo.comp hk) tendsto_const_nhds
      (Eventually.of_forall low) high
  apply tendsto_subtype_rng.2
  change Tendsto (fun i ↦ (coord (z i), height (lift (k i) (z i)), last (z i))) atTop
    (𝓝 (coord p, height p, last p))
  rw [hp₁, hp₂, hp₃]
  exact hcx.prodMk_nhds (lim.prodMk_nhds hcz)

private theorem forward {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) (sub : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (lift n) K U := by
  by_contra hf
  have freq : ∃ᶠ n in atTop, ¬ MapsTo (lift n) K U := not_eventually.1 hf
  obtain ⟨k, hk, fail⟩ := exists_seq_forall_of_frequently freq
  have bad (i) : ∃ x ∈ K, lift (k i) x ∉ U := by
    by_contra! h
    exact fail i (fun _ hx ↦ h _ hx)
  choose z hz hbad using bad
  obtain ⟨p, hp, φ, hφ, ht⟩ := hK.tendsto_subseq hz
  have he := moved_converges (hk.comp hφ.tendsto_atTop) ht
    (fun i h ↦ hbad (φ i) (h ▸ sub (hz (φ i))))
  have ev : ∀ᶠ i in atTop, lift (k (φ i)) (z (φ i)) ∈ U := he (hU.mem_nhds (sub hp))
  obtain ⟨i, he'⟩ := ev.exists
  exact hbad (φ i) he'

private noncomputable def point (n : ℕ) : X := by
  refine ⟨(a n, topY, 0), mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ⟨rfl, ?_, ?_, rfl⟩))⟩⟩
  · norm_num
  · dsimp [topY]
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem tends_point : Tendsto point atTop (𝓝 corner) :=
  tendsto_subtype_rng.2 (lim_a.prodMk_nhds tendsto_const_nhds)

/-- Equip the homeomorphisms of the infinite cage with the compact - open topology. -/
local instance compactOpenTopology : TopologicalSpace (InfiniteCage ≃ₜ InfiniteCage) :=
  compactOpenHomeoTopology InfiniteCage

/-- Compact - open inversion on the infinite cage is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : InfiniteCage ≃ₜ InfiniteCage ↦ f.symm)
      (Homeomorph.refl InfiniteCage) := by
  intro hinv
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hl : Tendsto lift atTop (𝓝 (Homeomorph.refl X)) := by
    apply hind.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hsymm := hinv.tendsto.comp hl
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (hind.tendsto_nhds_iff.1 hsymm)
  let U := height ⁻¹' Iio farY
  have he := htests _ tends_point.isCompact_insert_range U (isOpen_Iio.preimage cont_y)
    (fun x hx ↦ by
    rcases hx with rfl | ⟨n, rfl⟩ <;> exact (by norm_num : topY < farY))
  obtain ⟨n, hn⟩ := he.exists
  have bad := hn (x := point n) (mem_insert_of_mem _ (mem_range_self n))
  change yMap n (up n) (point n) < farY at bad
  simp [yMap, point, (up_spec n).1] at bad

/-- The infinite cage does not have a compact - open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchInfiniteCageHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5633
