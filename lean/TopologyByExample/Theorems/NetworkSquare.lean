/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.OpcRationalsSquare

/-!
# A countable k-network for the square of the one-point compactification of the rationals

Encode points in a bounded real interval. Sequences with the same limit of their
codes have the same cluster points, whenever they have cluster points. This separates
the closures of the codes of disjoint compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped OnePoint Real

namespace TopologyByExample.OpcRationalsSquare

/-- The arctangent coordinate, with a separate endpoint at infinity. -/
noncomputable def code (x : OnePoint ℚ) : ℝ := x.elim (π / 2) (fun q ↦ Real.arctan q)

/-- The coordinate is continuous at each rational. -/
theorem continuousAt_code (q : ℚ) : ContinuousAt code (q : OnePoint ℚ) := by
  rw [ContinuousAt, OnePoint.nhds_coe_eq, tendsto_map'_iff]
  exact (Real.continuous_arctan.comp Rat.continuous_coe_real).continuousAt

/-- A rational cluster point determines the limit of the codes. -/
theorem code_eq {x : ℕ → OnePoint ℚ} {r : ℝ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 r)) (hx : MapClusterPt (q : OnePoint ℚ) atTop x) :
    code q = r := by
  obtain ⟨φ, hφ, ht⟩ := (hx.continuousAt_comp (continuousAt_code q)).tendsto_subseq
  exact tendsto_nhds_unique ht (h.comp hφ.tendsto_atTop)

/-- If the codes converge to the code of a rational, infinity cannot be a cluster point. -/
theorem not_cluster_infty {x : ℕ → OnePoint ℚ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 (code q))) : ¬MapClusterPt ∞ atTop x := by
  let u := fun n ↦ (x n).elim (0 : ℚ) id
  have he : ∀ᶠ n in atTop, x n = (u n : OnePoint ℚ) := by
    filter_upwards [h.eventually (gt_mem_nhds (Real.arctan_lt_pi_div_two q))] with n hn
    have hne : x n ≠ ∞ := by
      intro he
      change code (x n) < π / 2 at hn
      rw [he] at hn
      exact lt_irrefl _ hn
    obtain ⟨t, ht⟩ := OnePoint.ne_infty_iff_exists.mp hne
    simp [u, ← ht]
  have hu : Tendsto u atTop (𝓝 q) := by
    apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
    have ht := (Real.continuousAt_tan.mpr (Real.cos_arctan_pos q).ne').tendsto.comp h
    rw [Real.tan_arctan] at ht
    apply ht.congr'
    filter_upwards [he] with n hn
    change Real.tan (code (x n)) = (u n : ℝ)
    rw [hn]
    exact Real.tan_arctan _
  have hc := hu.isCompact_insert_range
  have ho := (OnePoint.isClosed_image_coe.mpr ⟨hc.isClosed, hc⟩).isOpen_compl
  intro hcl
  obtain ⟨n, hn, hn'⟩ := ((hcl.frequently
    (ho.mem_nhds OnePoint.infty_notMem_image_coe)).and_eventually he).exists
  exact hn ⟨u n, Or.inr (mem_range_self n), hn'.symm⟩

/-- Equal limits of codes force equality of any two corresponding cluster points. -/
theorem cluster_unique {x y : ℕ → OnePoint ℚ} {a b : OnePoint ℚ} {r : ℝ}
    (hx : MapClusterPt a atTop x) (hy : MapClusterPt b atTop y)
    (ht : Tendsto (code ∘ x) atTop (𝓝 r)) (hu : Tendsto (code ∘ y) atTop (𝓝 r)) :
    a = b := by
  induction a using OnePoint.rec <;> induction b using OnePoint.rec
  · rfl
  · exact (not_cluster_infty ((code_eq hu hy).symm ▸ ht) hx).elim
  · exact (not_cluster_infty ((code_eq ht hx).symm ▸ hu) hy).elim
  · have he := (code_eq ht hx).trans (code_eq hu hy).symm
    exact congrArg _ (Rat.cast_injective (Real.arctan_injective he))

/-- Encode both coordinates independently. -/
noncomputable def pairCode := Prod.map code code

/-- Points of the closure of the codes of a compact set lift to cluster points within it. -/
theorem cluster_lift {K : Set (OnePoint ℚ × OnePoint ℚ)} (hk : IsCompact K) {z : ℝ × ℝ}
    (hz : z ∈ closure (pairCode '' K)) :
    ∃ x : ℕ → OnePoint ℚ × OnePoint ℚ, ∃ a ∈ K, MapClusterPt a atTop x ∧
      Tendsto (pairCode ∘ x) atTop (𝓝 z) := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
  choose x hx he using hu
  obtain ⟨a, ha, hc⟩ := hk.isCountablyCompact.seq_clusterPt x (Eventually.of_forall hx)
  exact ⟨x, a, ha, hc, (show pairCode ∘ x = u from funext he).symm ▸ ht⟩

/-- The closures in the plane of codes of disjoint compact sets are disjoint. -/
theorem disjoint_closures {K L : Set (OnePoint ℚ × OnePoint ℚ)}
    (hk : IsCompact K) (hl : IsCompact L) (hd : Disjoint K L) :
    Disjoint (closure (pairCode '' K)) (closure (pairCode '' L)) := by
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨x, a, ha, hx, ht⟩ := cluster_lift hk hz
  obtain ⟨y, b, hb, hy, hu⟩ := cluster_lift hl hw
  have he : a = b := Prod.ext
    (cluster_unique (hx.continuousAt_comp continuous_fst.continuousAt)
      (hy.continuousAt_comp continuous_fst.continuousAt) ht.fst_nhds hu.fst_nhds)
    (cluster_unique (hx.continuousAt_comp continuous_snd.continuousAt)
      (hy.continuousAt_comp continuous_snd.continuousAt) ht.snd_nhds hu.snd_nhds)
  exact disjoint_left.mp hd ha (he.symm ▸ hb)

/-- Inverse images of a countable planar basis form a k-network. -/
theorem countableKNetwork : CountableKNetwork (OnePoint ℚ × OnePoint ℚ) := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.of_secondCountable (X := ℝ × ℝ)
  refine ⟨⟨_, hc.image (Set.preimage pairCode), fun K hk U ho hs ↦ ?_⟩⟩
  have hbound (x : OnePoint ℚ) : code x ∈ Icc (-(π / 2)) (π / 2) := by
    induction x using OnePoint.rec with
    | infty => exact ⟨neg_le_self (by positivity), le_rfl⟩
    | coe q => exact Ioo_subset_Icc_self (Real.arctan_mem_Ioo q)
  have hb : IsCompact (closure (pairCode '' K)) :=
    (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_closure
      (closure_minimal (image_subset_iff.mpr fun x _ ↦ ⟨hbound x.1, hbound x.2⟩)
        (isClosed_Icc.prod isClosed_Icc))
  have hd := disjoint_closures hk ho.isClosed_compl.isCompact
    (disjoint_compl_right.mono_left hs)
  obtain ⟨F, hf, hfin, hcov, hu⟩ :=
    hn _ hb _ isClosed_closure.isOpen_compl (disjoint_left.mp hd)
  refine ⟨_, image_mono hf, hfin.image (Set.preimage pairCode), ?_⟩
  rw [sUnion_image, ← preimage_sUnion]
  exact ⟨image_subset_iff.mp (subset_closure.trans hcov), fun x hx ↦
    by_contra fun h ↦ hu hx (subset_closure (mem_image_of_mem _ h))⟩

end TopologyByExample.OpcRationalsSquare
