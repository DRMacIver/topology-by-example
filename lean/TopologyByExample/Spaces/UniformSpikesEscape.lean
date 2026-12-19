/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesCompression
public import TopologyByExample.Spaces.UniformSpikesPoles
public import TopologyByExample.Spaces.UniformSpikesAction

/-!
# Failure of compact-open inversion

Compress a single arm, using a different arm each time. A fixed compact
set meets only finitely many arms in a closed band away from the poles.
Hence these maps tend to the identity, while the inverses pull points
of a converging sequence back to a fixed intermediate height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open Filter

variable (J : Type) (s : Bool) [Infinite J]

/-- The arm to compress at the given stage. -/
def index : ℕ ↪ J := Infinite.natEmbedding J

/-- The n-th compression, applied on just the arm indexed at stage n. -/
def shift (n : ℕ) :=
  (single J s (index J n) (compress n) (squeeze_zero n) (squeeze_one n)).act

theorem shift_apply (n : ℕ) (t : I) :
    shift J s n (arm J s (index J n) t) = arm J s (index J n) (squeeze n t) :=
  single_arm J s _ (compress n) _ _ _

/-- Near the bottom pole, all the compressions pass a given compact-open test. -/
theorem low {K U : Set (Space J s)} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ c : I, 0 < c ∧ ∀ n t, t < c → arm J s (index J n) t ∈ K →
      arm J s (index J n) (squeeze n t) ∈ U := by
  let p := axis J s 0
  have hp : width s 0 = 0 := (width_zero _ _).mpr (Or.inl rfl)
  have hb (V : Set (Space J s)) (hv : V ∈ 𝓝 p) :
      ∃ c : I, 0 < c ∧ ∀ t < c, ∀ i, arm J s i t ∈ V := by
    have hh := uniform_pole J s (Classical.arbitrary J) hp hv
    obtain ⟨c, hc, hm⟩ := exists_Ico_subset_of_mem_nhds hh ⟨1, zero_lt_one⟩
    exact ⟨c, hc, fun t ht ↦ hm (show t ∈ Ico (0 : I) c from ⟨bot_le, ht⟩)⟩
  by_cases hm : p ∈ K
  · obtain ⟨c, hc, h⟩ := hb U (hu.mem_nhds (hs hm))
    exact ⟨c, hc, fun n t ht _ ↦ h _ ((squeeze_le n t).trans_lt ht) _⟩
  obtain ⟨c, hc, h⟩ := hb Kᶜ (hk.isClosed.isOpen_compl.mem_nhds hm)
  exact ⟨c, hc, fun n t ht hm ↦ (h t ht (index J n) hm).elim⟩

theorem forward {K U : Set (Space J s)} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (shift J s n) K U := by
  obtain ⟨c, hc, hlo⟩ := low J s hk hu hs
  let L := K ∩ (fun x ↦ (height J s x).val) ⁻¹' Icc c.val (1 / 2)
  have hl : IsCompact L := hk.inter_right (isClosed_Icc.preimage
    (continuous_subtypeVal.comp (continuous_height J s)))
  have hp : ∀ x ∈ L, x ∉ poles J s := by
    intro x hx h
    have hm : (height J s x).val ∈ Icc c.val (1 / 2) := hx.2
    rcases (width_zero _ _).mp h with h0 | ⟨_, h1⟩
    · exact hc.not_ge (show c ≤ 0 from h0 ▸ (show c ≤ height J s x from hm.1))
    rw [h1] at hm
    norm_num at hm
  obtain ⟨N, hN⟩ := ((finite_arms J s hl hp).preimage (index J).injective.injOn).bddAbove
  filter_upwards [eventually_gt_atTop N] with n hn
  intro x hx
  obtain ⟨i, t, rfl⟩ := exists_arm J s x
  by_cases hi : i = index J n
  · subst i
    rw [shift_apply]
    by_cases ht : t < c
    · exact hlo n t ht hx
    by_cases hu : 1 / 2 ≤ t.val
    · rw [squeeze_top n hu]
      exact hs hx
    exact (hn.not_ge (hN (show n ∈ (index J) ⁻¹' {j | ∃ u, arm J s j u ∈ L} from
      ⟨t, hx, le_of_not_gt ht, le_of_not_ge hu⟩))).elim
  have he : shift J s n (arm J s i t) = arm J s i t :=
    single_else J s hi (compress n) (squeeze_zero n) (squeeze_one n) t
  rw [he]
  exact hs hx

theorem not_compactOpen : ¬CompactOpenHomeoGroup (Space J s) := by
  intro hg
  let X := Space J s
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hf : Tendsto (shift J s) atTop (𝓝 (Homeomorph.refl X)) := by
    apply hind.tendsto_nhds_iff.mpr
    exact ContinuousMap.tendsto_nhds_compactOpen.mpr fun _ hk _ hu hs ↦ forward J s hk hu hs
  let p := axis J s 0
  let y := fun n ↦ arm J s (index J n) (squeeze n quarter)
  have hy : Tendsto y atTop (𝓝 p) := by
    intro K hk
    have hup := uniform_pole J s (Classical.arbitrary J)
      ((width_zero _ _).mpr (Or.inl rfl)) hk
    exact (squeeze_tendsto.eventually hup).mono fun n hn ↦ hn _
  let U := height J s ⁻¹' Iio quarter
  have hu : IsOpen U := isOpen_Iio.preimage (continuous_height J s)
  have hs : insert p (range y) ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact (by norm_num : (0 : ℝ) < 1 / 4)
    exact squeeze_lt n
  have hc : Continuous (fun f : X ≃ₜ X ↦ f.symm) := hg.continuous_symm
  have ht := (hc.tendsto _).comp hf
  obtain ⟨n, hn⟩ := (ContinuousMap.tendsto_nhds_compactOpen.mp
    (hind.tendsto_nhds_iff.mp ht) _ hy.isCompact_insert_range _ hu hs).exists
  have hm := hn (show y n ∈ insert p (range y) from Or.inr (mem_range_self _))
  change (shift J s n).symm (arm J s (index J n) (squeeze n quarter)) ∈ U at hm
  rw [← shift_apply, Homeomorph.symm_apply_apply] at hm
  exact lt_irrefl quarter hm

end TopologyByExample.UniformSpikes
