/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Limits of quotients in semitopological groups

In a Baire Hausdorff semitopological group any cluster point of
quotients of two sequences tending to the identity must be the identity.
This gives sequential continuity of division under countable compactness.
No inversion or joint continuity is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {G : Type*} [TopologicalSpace G] [Group G]

/-- Sequential continuity of division in terms of the two coordinates. -/
def SeqDivision (G : Type*) [TopologicalSpace G] [Group G] : Prop :=
  ∀ ⦃a b : ℕ → G⦄ ⦃x y : G⦄, Tendsto a atTop (𝓝 x) → Tendsto b atTop (𝓝 y) →
    Tendsto (fun n ↦ a n / b n) atTop (𝓝 (x / y))

/-- Sequential continuity of division also gives sequential continuity of multiplication. -/
theorem SeqDivision.mul (h : SeqDivision G)
    {a b : ℕ → G} {x y : G} (ha : Tendsto a atTop (𝓝 x)) (hb : Tendsto b atTop (𝓝 y)) :
    Tendsto (fun n ↦ a n * b n) atTop (𝓝 (x * y)) := by
  simpa only [one_div, div_inv_eq_mul] using h ha (h (tendsto_const_nhds (x := 1)) hb)

variable [SeparatelyContinuousMul G]

/-- Uniform control of a tail of right translations on some open set. -/
theorem uniform_tail [BaireSpace G] {a : ℕ → G} (ha : Tendsto a atTop (𝓝 1))
    {V : Set G} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ᶠ n in atTop, ∀ w ∈ W, w * a n ∈ closure V := by
  let F (m : ℕ) := ⋂ n ≥ m, {w : V | w.val * a n ∈ closure V}
  have hc (m : ℕ) : IsClosed (F m) := isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_closure.preimage ((continuous_mul_const (a n)).comp continuous_subtypeVal)
  have hu : ⋃ m, F m = univ := by
    apply eq_univ_of_forall
    intro w
    have ht : Tendsto (fun n ↦ w.val * a n) atTop (𝓝 w.val) := by
      simpa only [mul_one, comp_def] using ((continuous_const_mul w.val).tendsto 1).comp ha
    obtain ⟨m, hm⟩ := eventually_atTop.1 (ht.eventually_mem (hv.mem_nhds w.property))
    exact mem_iUnion.mpr ⟨m, mem_iInter₂.mpr fun n hn ↦ subset_closure (hm n hn)⟩
  have := hv.baireSpace
  have := hne.to_subtype
  obtain ⟨m, hm⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  refine ⟨Subtype.val '' interior (F m), image_subset_iff.mpr (fun w _ ↦ w.property),
    hv.isOpenMap_subtypeVal _ isOpen_interior, hm.image _, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  rintro _ ⟨w, hw, rfl⟩
  exact mem_iInter₂.mp (show w ∈ F m from interior_subset hw) n hn

variable [BaireSpace G] [T2Space G]

/-- A cluster point of quotients of null sequences is the identity. -/
theorem quotient_cluster {a b : ℕ → G} (ha : Tendsto a atTop (𝓝 1))
    (hb : Tendsto b atTop (𝓝 1)) {c : G}
    (hc : MapClusterPt c atTop (fun n ↦ a n / b n)) : c = 1 := by
  by_contra hne
  obtain ⟨U, V, hu, hv, hcU, h1V, hd⟩ := t2_separation hne
  let S := U ∩ (fun w ↦ w * c⁻¹) ⁻¹' V
  have hs : IsOpen S := hu.inter (hv.preimage (continuous_mul_const _))
  have hm : c ∈ S := ⟨hcU, by simpa only [mem_preimage, mul_inv_cancel]⟩
  obtain ⟨W, hw, ho, ⟨w, hw'⟩, ht⟩ := uniform_tail hb hs ⟨c, hm⟩
  let z := w * c⁻¹
  have hzV : z ∈ V := (hw hw').2
  have hzW : z * c ∈ W := by simpa only [z, inv_mul_cancel_right]
  have hz : Tendsto (fun n ↦ z * a n) atTop (𝓝 z) := by
    simpa only [comp_def, mul_one] using ((continuous_const_mul z).tendsto 1).comp ha
  have hfreq : ∃ᶠ n in atTop, z * (a n / b n) ∈ W :=
    mapClusterPt_iff_frequently.mp hc _ ((continuous_const_mul z).continuousAt.preimage_mem_nhds
      (ho.mem_nhds hzW))
  obtain ⟨n, hn, hnt, hnv⟩ := (hfreq.and_eventually
    (ht.and (hz.eventually_mem (hv.mem_nhds hzV)))).exists
  have hcl : z * a n ∈ closure U := by
    simpa only [← mul_assoc, div_eq_mul_inv, inv_mul_cancel_right] using
      (closure_mono (inter_subset_left (s := U) (t := (fun w ↦ w * c⁻¹) ⁻¹' V))
        (hnt _ hn))
  have hUV : U ⊆ Vᶜ := disjoint_left.mp hd
  exact (closure_minimal hUV hv.isClosed_compl hcl) hnv

/-- Existence of cluster points then suffices for sequential continuity
of division everywhere. -/
theorem seqDivision_of_clusters
    (h : ∀ a b : ℕ → G, Tendsto a atTop (𝓝 1) → Tendsto b atTop (𝓝 1) →
      ∃ c, MapClusterPt c atTop (fun n ↦ a n / b n)) : SeqDivision G := by
  have base {a b : ℕ → G} (ha : Tendsto a atTop (𝓝 1)) (hb : Tendsto b atTop (𝓝 1)) :
      Tendsto (fun n ↦ a n / b n) atTop (𝓝 1) := by
    by_contra hn
    obtain ⟨U, hu, hfreq⟩ := not_tendsto_iff_exists_frequently_notMem.mp hn
    obtain ⟨φ, hφ, hbad⟩ := exists_seq_forall_of_frequently hfreq
    obtain ⟨c, hc⟩ := h _ _ (ha.comp hφ) (hb.comp hφ)
    obtain rfl := quotient_cluster (ha.comp hφ) (hb.comp hφ) hc
    obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hc U hu).exists
    exact hbad n hn
  intro a b x y ha hb
  have left {u : ℕ → G} {z : G} (hz : Tendsto u atTop (𝓝 z)) :
      Tendsto (fun n ↦ z⁻¹ * u n) atTop (𝓝 1) := by
    simpa only [comp_def, inv_mul_cancel] using ((continuous_const_mul z⁻¹).tendsto z).comp hz
  have ht := base (left ha) (left hb)
  have hs := (((continuous_mul_const y⁻¹).comp (continuous_const_mul x)).tendsto 1).comp ht
  simpa only [comp_def, div_eq_mul_inv, mul_inv_rev, inv_inv, ← mul_assoc,
    mul_inv_cancel, one_mul, mul_inv_cancel_right, mul_one] using hs

/-- The countably compact case. -/
theorem seqDivision_countablyCompact [CountablyCompactSpace G] : SeqDivision G := by
  refine seqDivision_of_clusters fun a b _ _ ↦ ?_
  obtain ⟨c, _, h⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ a n / b n) (Eventually.of_forall fun _ ↦ mem_univ _)
  exact ⟨c, h⟩

end TopologyByExample.Alpha.SemitopologicalGroups
