/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# Discontinuous compact-open inversion on the first uncountable ordinal

Choose inside `ω₁` an increasing sequence of isolated points tending to a limit `a`. For each
natural number `m` and ordinal `b`, choose a second such sequence above `max a b`. Shift the
tail starting at the `m`-th point of the first sequence forward by one step. Fill the gap with
the initial point of the second sequence, shift its remaining points backward by one step, and
fix all other ordinals. Both limits are fixed, making this permutation a homeomorphism.

For a compact-open test `[K, U]` containing the identity, choose `b` above the compact set `K`.
Then only the first sequence can move points of `K`. If its limit lies in `K`, its tail lies in
`U`. Otherwise the tail misses `K`. In both cases all sufficiently late shifts pass the test.
The inverses fail a fixed test: the whole first sequence and its limit form a compact subset
of `[0, a]`, but each inverse sends one of these points above `a`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5678

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem good_sequence {q : ℕ → X} {a x : X} {f : X → X} {U : Set X}
    (hq : Tendsto q atTop (𝓝 a)) (hf : Tendsto (f ∘ q) atTop (𝓝 (f a)))
    (hx : x ∉ range q) (ho : IsOpen U) (hU : f x ∈ U) :
    ∀ᶠ z in 𝓝 x, ∀ n, q n = z → f z ∈ U := by
  by_cases he : x = a
  · subst x
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hf (ho.mem_nhds hU))
    have hfinite := (finite_Iio N).image q
    have hmiss : a ∉ q '' Iio N := fun ⟨n, _, e⟩ ↦ hx ⟨n, e⟩
    filter_upwards [hfinite.isClosed.isOpen_compl.mem_nhds hmiss] with z hz
    rintro n rfl
    exact hN n (not_lt.mp fun h ↦ hz ⟨n, h, rfl⟩)
  · have hmiss : x ∉ insert a (range q) := by simpa [he] using hx
    filter_upwards [hq.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hmiss] with z hz
    rintro n rfl
    exact (hz (mem_insert_of_mem _ (mem_range_self n))).elim

private theorem cont_on_sequences (q r : ℕ → X) (a b : X) (f : X → X)
    (hq : Tendsto q atTop (𝓝 a)) (hr : Tendsto r atTop (𝓝 b))
    (iq : ∀ n, IsOpen ({q n} : Set X)) (ir : ∀ n, IsOpen ({r n} : Set X))
    (fq : Tendsto (f ∘ q) atTop (𝓝 (f a))) (fr : Tendsto (f ∘ r) atTop (𝓝 (f b)))
    (hfix : ∀ x ∉ range q, x ∉ range r → f x = x) : Continuous f := by
  apply continuous_def.2
  intro U ho
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxr : x ∈ range q
  · obtain ⟨n, rfl⟩ := hxr
    exact mem_of_superset ((iq n).mem_nhds rfl) (singleton_subset_iff.2 hx)
  by_cases hxs : x ∈ range r
  · obtain ⟨n, rfl⟩ := hxs
    exact mem_of_superset ((ir n).mem_nhds rfl) (singleton_subset_iff.2 hx)
  have hxU : x ∈ U := hfix x hxr hxs ▸ mem_preimage.mp hx
  filter_upwards [ho.mem_nhds hxU, good_sequence hq fq hxr ho hx, good_sequence hr fr hxs ho hx]
    with z hz hqz hrz
  by_cases hzr : z ∈ range q
  · obtain ⟨n, e⟩ := hzr
    exact hqz n e
  by_cases hzs : z ∈ range r
  · obtain ⟨n, e⟩ := hzs
    exact hrz n e
  change f z ∈ U
  rwa [hfix z hzr hzs]

private noncomputable def spine (a : OmegaOne) : ℕ → OmegaOne
  | 0 => Order.succ a
  | n + 1 => Order.succ (spine a n)
private theorem spine_mono (a : OmegaOne) : StrictMono (spine a) :=
  strictMono_nat_of_lt_succ fun _ ↦ Order.lt_succ _
private theorem spine_above (a : OmegaOne) (n : ℕ) : a < spine a n :=
  (Order.lt_succ a).trans_le ((spine_mono a).monotone n.zero_le)
private noncomputable def tip (a : OmegaOne) : OmegaOne := ⨆ n, spine a n
private theorem tends_tip (a : OmegaOne) : Tendsto (spine a) atTop (𝓝 (tip a)) :=
  tendsto_atTop_ciSup (spine_mono a).monotone (OmegaOne.bddAbove_of_countable (countable_range _))
private theorem spine_below (a : OmegaOne) (n : ℕ) : spine a n < tip a :=
  ((spine_mono a) n.lt_succ_self).trans_le (le_ciSup (OmegaOne.bddAbove_of_countable
    (countable_range _)) _)
private theorem open_spine (a : OmegaOne) (n : ℕ) : IsOpen ({spine a n} : Set OmegaOne) := by
  have iso (b : OmegaOne) : IsOpen ({Order.succ b} : Set OmegaOne) := by
    have eq : ({Order.succ b} : Set OmegaOne) = Ioi b ∩ Iic (Order.succ b) := by
      ext x
      simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
      exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
    rw [eq]
    exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)
  cases n with
  | zero => exact iso _
  | succ n => exact iso _

private noncomputable def leftSeq (m : ℕ) (n : ℕ) : OmegaOne := spine ⊥ (n + m)
private noncomputable def rightSeq (b : OmegaOne) : ℕ → OmegaOne := spine (max b (tip ⊥))

private theorem left_lt_right (m k : ℕ) (b : OmegaOne) (j : ℕ) : leftSeq m k < rightSeq b j :=
  (spine_below _ _).trans ((le_max_right b (tip ⊥)).trans_lt (spine_above _ _))
private theorem left_inj (m : ℕ) : Injective (leftSeq m) :=
  (spine_mono ⊥).injective.comp (fun _ _ ↦ Nat.add_right_cancel)
private theorem right_inj (b : OmegaOne) : Injective (rightSeq b) := (spine_mono _).injective

private noncomputable def positions (m : ℕ) (b : OmegaOne) : ℤ ↪ OmegaOne where
  toFun
    | .ofNat n => leftSeq m n
    | .negSucc n => rightSeq b n
  inj' := by
    rintro (i | i) (j | j) e
    · exact congrArg _ (left_inj m e)
    · exact ((left_lt_right m i b j).ne e).elim
    · exact ((left_lt_right m j b i).ne' e).elim
    · exact congrArg _ (right_inj b e)

private noncomputable def shift (m : ℕ) (b : OmegaOne) : Equiv.Perm OmegaOne :=
  (Equiv.addRight (1 : ℤ)).viaEmbedding (positions m b)

private theorem shift_left (m : ℕ) (b : OmegaOne) (n : ℕ) :
    shift m b (leftSeq m n) = leftSeq m (n + 1) :=
  Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.ofNat n)
private theorem shift_right (m : ℕ) (b : OmegaOne) (n : ℕ) :
    shift m b (rightSeq b (n + 1)) = rightSeq b n := by
  have he : Equiv.addRight (1 : ℤ) (Int.negSucc (n + 1)) = Int.negSucc n := by
    change Int.negSucc (n + 1) + 1 = _
    omega
  exact (Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.negSucc (n + 1))).trans
    (congrArg (positions m b) he)
private theorem shift_cross (m : ℕ) (b : OmegaOne) :
    shift m b (rightSeq b 0) = leftSeq m 0 :=
  Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.negSucc 0)
private theorem shift_fix (m : ℕ) (b x : OmegaOne) (hx : x ∉ range (leftSeq m))
    (hy : x ∉ range (rightSeq b)) : shift m b x = x := by
  apply Equiv.Perm.viaEmbedding_apply_of_notMem
  rintro ⟨i | i, e⟩
  · exact hx ⟨i, e⟩
  · exact hy ⟨i, e⟩

private theorem fixes_first_tip (m : ℕ) (b : OmegaOne) : shift m b (tip ⊥) = tip ⊥ := by
  apply shift_fix
  · rintro ⟨i, e⟩
    exact (spine_below _ _).ne e
  · rintro ⟨i, e⟩
    exact ((le_max_right b (tip ⊥)).trans_lt (spine_above _ i)).ne' e
private theorem fixes_second_tip (m : ℕ) (b : OmegaOne) :
    shift m b (tip (max b (tip ⊥))) = tip (max b (tip ⊥)) := by
  apply shift_fix
  · rintro ⟨i, e⟩
    exact ((left_lt_right m i b 0).trans (spine_below _ _)).ne e
  · rintro ⟨i, e⟩
    exact (spine_below _ _).ne e

private noncomputable def transfer (m : ℕ) (b : OmegaOne) : OmegaOne ≃ₜ OmegaOne where
  toEquiv := shift m b
  continuous_toFun := by
    have hl : Tendsto (leftSeq m) atTop (𝓝 (tip ⊥)) := (tends_tip ⊥).comp (tendsto_add_atTop_nat m)
    have hr : Tendsto (rightSeq b) atTop (𝓝 (tip (max b (tip ⊥)))) := tends_tip (max b (tip ⊥))
    apply cont_on_sequences (leftSeq m) (rightSeq b) (tip ⊥) (tip (max b (tip ⊥))) (shift m b) hl hr
      (fun _ ↦ open_spine _ _) (fun _ ↦ open_spine _ _)
    · rw [fixes_first_tip]
      simpa [Function.comp_def, shift_left] using hl.comp (tendsto_add_atTop_nat 1)
    · rw [fixes_second_tip]
      apply (tendsto_add_atTop_iff_nat 1).1
      simpa [Function.comp_def, shift_right] using hr
    · exact shift_fix m b
  continuous_invFun := by
    have hl : Tendsto (leftSeq m) atTop (𝓝 (tip ⊥)) := (tends_tip ⊥).comp (tendsto_add_atTop_nat m)
    have hr : Tendsto (rightSeq b) atTop (𝓝 (tip (max b (tip ⊥)))) := tends_tip (max b (tip ⊥))
    apply cont_on_sequences (leftSeq m) (rightSeq b) (tip ⊥) (tip (max b (tip ⊥)))
      (shift m b).symm hl hr (fun _ ↦ open_spine _ _) (fun _ ↦ open_spine _ _)
    · rw [(shift m b).symm_apply_eq.2 (fixes_first_tip m b).symm]
      apply (tendsto_add_atTop_iff_nat 1).1
      have he (n : ℕ) := (shift m b).symm_apply_eq.2 (shift_left m b n).symm
      simpa [Function.comp_def, he] using hl
    · rw [(shift m b).symm_apply_eq.2 (fixes_second_tip m b).symm]
      have he (n : ℕ) := (shift m b).symm_apply_eq.2 (shift_right m b n).symm
      simpa [Function.comp_def, he] using hr.comp (tendsto_add_atTop_nat 1)
    · exact fun x hx hy ↦ (shift m b).symm_apply_eq.2 (shift_fix m b x hx hy).symm

private theorem forward {K U : Set OmegaOne} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ᶠ mb in (atTop : Filter ℕ) ×ˢ (atTop : Filter OmegaOne), MapsTo (transfer mb.1 mb.2) K U := by
  obtain ⟨k, hk⟩ := hK.bddAbove
  have htail : ∀ᶠ m in atTop, ∀ i, leftSeq m i ∈ K → leftSeq m (i + 1) ∈ U := by
    by_cases hv : tip ⊥ ∈ K
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (tends_tip ⊥ (hU.mem_nhds (hKU hv)))
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun i _ ↦ hN _ (by omega)
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (tends_tip ⊥ (hK.isClosed.isOpen_compl.mem_nhds hv))
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun i h ↦ (hN (i + m) (by omega) h).elim
  filter_upwards [htail.prod_mk (eventually_ge_atTop k)] with mb h
  intro x hx
  change shift mb.1 mb.2 x ∈ U
  by_cases he : x ∈ range (leftSeq mb.1)
  · obtain ⟨i, rfl⟩ := he
    rw [shift_left]
    exact h.1 i hx
  · rw [shift_fix _ _ _ he]
    · exact hKU hx
    · rintro ⟨i, rfl⟩
      exact ((h.2.trans (le_max_left _ _)).trans_lt (spine_above _ i)).not_ge (hk hx)

/-- Use the compact-open topology on the homeomorphisms of the first uncountable ordinal. -/
local instance compactOpenTopology : TopologicalSpace (OmegaOne ≃ₜ OmegaOne) :=
  compactOpenHomeoTopology OmegaOne

/-- Compact-open inversion on the first uncountable ordinal is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : OmegaOne ≃ₜ OmegaOne ↦ f.symm) (Homeomorph.refl OmegaOne) := by
  intro hinv
  have inducing : IsInducing (Homeomorph.toContinuousMap :
      (OmegaOne ≃ₜ OmegaOne) → C(OmegaOne, OmegaOne)) := ⟨rfl⟩
  have hc : Tendsto (fun mb : ℕ × OmegaOne ↦ transfer mb.1 mb.2) (atTop ×ˢ atTop)
      (𝓝 (Homeomorph.refl OmegaOne)) := by
    apply inducing.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hi := hinv.tendsto.comp hc
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (inducing.tendsto_nhds_iff.1 hi)
  have he := htests _ (tends_tip ⊥).isCompact_insert_range (Iic (tip ⊥)) (OmegaOne.isOpen_Iic _)
    (fun x hx ↦ by
      rcases hx with rfl | ⟨m, rfl⟩
      · exact le_refl (tip ⊥)
      · exact (spine_below ⊥ m).le)
  obtain ⟨⟨m, b⟩, hm⟩ := he.exists
  have hbad := hm (x := leftSeq m 0) (mem_insert_of_mem _ (mem_range_self (0 + m)))
  change (shift m b).symm (leftSeq m 0) ≤ tip ⊥ at hbad
  rw [(shift m b).symm_apply_eq.2 (shift_cross m b).symm] at hbad
  exact ((le_max_right b (tip ⊥)).trans_lt (spine_above _ 0)).not_ge hbad

/-- The countable ordinals do not have a compact-open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5678
