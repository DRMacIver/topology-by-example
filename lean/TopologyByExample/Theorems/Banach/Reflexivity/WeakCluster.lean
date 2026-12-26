/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.Banach.Reflexivity.BidualTests
import Mathlib.Analysis.Normed.Operator.BanachSteinhaus

/-!
# Countable compactness in the weak topology

Uniform boundedness gives norm boundedness when each sequence has a
weak cluster point. The bidual test sequence then shows that each point
of the weak-star closure is represented by evaluation. Banach–Alaoglu
gives relative weak compactness. The same argument shows that points of
a relatively weakly compact set's closure can be approached by sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology NormedSpace Bornology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {s : Set (WeakSpace ℝ E)}

/-- Each point in the weak-star closure determines a sequence whose weak
cluster points must represent that point. -/
theorem exists_seq_forall_weak_cluster {Φ : WeakDual ℝ (StrongDual ℝ E)}
    (h : Φ ∈ closure (inclusionInDoubleDualWeak ℝ E '' s)) :
    ∃ u : ℕ → WeakSpace ℝ E, (∀ n, u n ∈ s) ∧ ∀ y, MapClusterPt y atTop u →
      inclusionInDoubleDualWeak ℝ E y = Φ := by
  let S := (toWeakSpace ℝ E) ⁻¹' s
  have he : s = toWeakSpace ℝ E '' S :=
    (image_preimage_eq s (toWeakSpace ℝ E).surjective).symm
  rw [he, image_image] at h
  obtain ⟨u, hu, hv⟩ := exists_seq_of_mem_weakStar_closure (s := S) (Φ := Φ.toStrongDual) h
  refine ⟨toWeakSpace ℝ E ∘ u, hu, fun y hy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := (toWeakSpace ℝ E).surjective y
  refine congrArg StrongDual.toWeakDual (hv x fun n ↦ ?_)
  apply (toWeakSpace ℝ E).injective.mem_set_image.mp
  exact (isClosed_weak_image isClosed_closure (convex_convexHull _ _).closure).mem_of_mapClusterPt
    hy ((eventually_ge_atTop n).mono fun m hm ↦
      mem_image_of_mem _ (subset_closure (subset_convexHull _ _ (mem_image_of_mem u hm))))

/-- A subset of a normed space is bounded if each sequence has a weak
cluster point in the ambient space. -/
theorem isBounded_of_forall_weak_cluster
    (h : ∀ u : ℕ → WeakSpace ℝ E, (∀ n, u n ∈ s) → ∃ y, MapClusterPt y atTop u) :
    IsBounded ((toWeakSpace ℝ E) ⁻¹' s) := by
  let J (x : s) := inclusionInDoubleDual ℝ E ((toWeakSpace ℝ E).symm x.val)
  have hb (f : StrongDual ℝ E) : ∃ C, ∀ x, ‖J x f‖ ≤ C := by
    by_contra! hn
    choose u hu using fun n : ℕ ↦ hn n
    obtain ⟨y, hy⟩ := h (fun n ↦ (u n).val) (fun n ↦ (u n).property)
    let g (x : WeakSpace ℝ E) := ‖WeakSpace.pairing ℝ E x f‖
    have hg : Continuous g := by unfold g; fun_prop
    obtain ⟨N, hN⟩ := exists_nat_ge (g y + 1)
    have hf := hy.frequently (hg.continuousAt.eventually
      (gt_mem_nhds (lt_add_one (g y))))
    obtain ⟨n, hh, hle⟩ := (hf.and_eventually (eventually_ge_atTop N)).exists
    exact (hu n).not_ge ((show g (u n).val < g y + 1 from hh).le.trans
      (hN.trans (Nat.cast_le.mpr hle)))
  obtain ⟨C, hC⟩ := banach_steinhaus hb
  refine isBounded_iff_forall_norm_le.mpr ⟨C, fun x hx ↦ ?_⟩
  rw [← (inclusionInDoubleDualLi ℝ (E := E)).norm_map x]
  exact hC ⟨toWeakSpace ℝ E x, hx⟩

/-- The weak closure is compact exactly when every sequence has a weak
cluster point in the ambient space. -/
theorem isCompact_weak_closure_iff_forall_cluster :
    IsCompact (closure s) ↔
      ∀ u : ℕ → WeakSpace ℝ E, (∀ n, u n ∈ s) → ∃ y, MapClusterPt y atTop u := by
  constructor
  · intro hc u hu
    obtain ⟨y, _, hy⟩ := hc.isCountablyCompact.seq_clusterPt u
      (Eventually.of_forall fun n ↦ subset_closure (hu n))
    exact ⟨y, hy⟩
  · intro h
    apply isCompact_closure_of_isBounded ℝ E s (isBounded_of_forall_weak_cluster h)
    intro Φ hΦ
    obtain ⟨u, hu, ht⟩ := exists_seq_forall_weak_cluster hΦ
    obtain ⟨y, hy⟩ := h u hu
    exact ⟨y, ht y hy⟩

/-- Weak closure agrees with sequential closure on relatively weakly compact sets. -/
theorem mem_weak_closure_iff_seq_limit (hc : IsCompact (closure s)) {x : WeakSpace ℝ E} :
    x ∈ closure s ↔ ∃ u : ℕ → WeakSpace ℝ E, (∀ n, u n ∈ s) ∧ Tendsto u atTop (𝓝 x) := by
  constructor
  · intro hx
    have h := (inclusionInDoubleDualWeak ℝ E).continuous.continuousOn.image_closure
      (mem_image_of_mem (inclusionInDoubleDualWeak ℝ E) hx)
    obtain ⟨u, hu, ht⟩ := exists_seq_forall_weak_cluster h
    exact ⟨u, hu, hc.tendsto_nhds_of_unique_mapClusterPt
      (Eventually.of_forall fun n ↦ subset_closure (hu n)) fun y _ hy ↦
        (isEmbedding_inclusionInDoubleDualWeak ℝ E).injective (ht y hy)⟩
  · rintro ⟨u, hu, h⟩
    exact mem_closure_of_tendsto h (Eventually.of_forall hu)

/-- In the weak topology, compactness and countable compactness coincide. -/
theorem isCompact_weak_iff_isCountablyCompact :
    IsCompact s ↔ IsCountablyCompact s := by
  refine ⟨fun h ↦ h.isCountablyCompact, fun h ↦ ?_⟩
  have hc : IsCompact (closure s) := isCompact_weak_closure_iff_forall_cluster.mpr fun u hu ↦
    let ⟨y, _, hy⟩ := h.seq_clusterPt u (Eventually.of_forall hu)
    ⟨y, hy⟩
  suffices closure s ⊆ s by rwa [← Subset.antisymm this subset_closure]
  intro x hx
  obtain ⟨u, hu, ht⟩ := (mem_weak_closure_iff_seq_limit hc).mp hx
  obtain ⟨y, hy, hy'⟩ := h.seq_clusterPt u (Eventually.of_forall hu)
  exact (eq_of_nhds_neBot (hy'.clusterPt.mono ht).neBot) ▸ hy

end TopologyByExample.Banach
