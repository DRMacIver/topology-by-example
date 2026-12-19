/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanLocal
public import TopologyByExample.Theorems.ProjectionTagTopology
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable supports in stars with finite exceptions

At the hub a neighbourhood must contain a uniform neighbourhood and
the prescribed open part of all but finitely many arms. On a countable
subset only countably many arm indices matter. This gives a countably
generated trace filter even after taking a product with a metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} [Nonempty ι]

/-- The index off the hub, with an arbitrary default at the hub. -/
@[expose] def index : Space F P o → ι
  | hub => Classical.arbitrary ι
  | pt i _ => i

/-- Prescribed parts of the arms, excluding the hub. -/
@[expose] def patches : Set (Space F P o) := {z | z ≠ hub ∧ fold z ∈ P}

variable [TopologicalSpace X] [T1Space X]

omit [T1Space X] in
/-- The two conditions defining a neighbourhood give a supremum of filters. -/
theorem nhds_hub (hP : IsOpen P) :
    𝓝 (hub : Space F P o) = comap fold (𝓝 o) ⊔ (comap index F ⊓ 𝓟 patches) := by
  classical
  apply le_antisymm
  · intro U hu
    obtain ⟨ha, hb⟩ := mem_sup.mp hu
    obtain ⟨V, hv, hs⟩ := mem_comap.mp ha
    obtain ⟨A, hav, ho, ha⟩ := mem_nhds_iff.mp hv
    obtain ⟨D, hd, hD⟩ := mem_comap.mp (mem_inf_principal.mp hb)
    let W : Set (Space F P o) := fold ⁻¹' A ∪ (index ⁻¹' D ∩ patches)
    have hw (i : ι) : arm i ⁻¹' W = A ∪ (if i ∈ D then P else ∅) := by
      classical
      ext y
      by_cases hy : y = o
      · subst y
        simp [W, fold, ha]
      by_cases hi : i ∈ D <;> simp [W, arm_ne _ hy, patches, fold, index, hi]
    have hop : IsOpen W := by
      refine ⟨fun i ↦ ?_, fun _ ↦ ⟨⟨A, ho.mem_nhds ha, ?_⟩, ?_⟩⟩
      · rw [hw]
        split
        · exact ho.union hP
        exact ho.union isOpen_empty
      · intro i y hy
        exact .inl (by rwa [mem_preimage, fold_arm])
      filter_upwards [hd] with i hi y hy
      change y ∈ arm i ⁻¹' W
      rw [hw, ite_eq_left hi]
      exact .inr hy
    refine mem_of_superset (hop.mem_nhds (Or.inl ha)) fun z hz ↦ ?_
    exact hz.elim (fun h ↦ hs (hav h)) (fun h ↦ hD h.1 h.2)
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨⟨A, ha, he⟩, hf⟩ := ho.2 hm
  refine mem_sup.mpr ⟨mem_comap.mpr ⟨A, ha, ?_⟩, mem_inf_principal.mpr ?_⟩
  · rintro (_ | ⟨i, y⟩) hy
    · exact hv hm
    exact hv (by simpa only [arm_ne i y.prop] using he i (show y.val ∈ A from hy))
  refine mem_comap.mpr ⟨_, hf, ?_⟩
  rintro (_ | ⟨i, y⟩) h hp
  · exact (hp.1 rfl).elim
  have ha : MapsTo (arm i) P V := h
  exact hv (by simpa only [arm_ne i y.prop] using ha (show y.val ∈ P from hp.2))

variable [FirstCountableTopology X]

omit [Nonempty ι] in
theorem cofinite_trace {D : Set ι} (h : D.Countable) :
    (cofinite ⊓ 𝓟 D).IsCountablyGenerated := by
  have : Countable D := h.to_subtype
  have he := map_comap (cofinite : Filter ι) (Subtype.val : D → ι)
  rw [Subtype.val_injective.comap_cofinite_eq, Subtype.range_val] at he
  rw [← he]
  infer_instance

/-- Countable sets see only countably many indices. -/
theorem small_trace (hP : IsOpen P) (z : Space (cofinite : Filter ι) P o)
    (D : Set (Space (cofinite : Filter ι) P o)) (h : D.Countable) :
    (𝓝[D] z).IsCountablyGenerated := by
  cases z with
  | pt i y =>
    rw [nhdsWithin, nhds_pt]
    infer_instance
  | hub =>
    have := cofinite_trace (h.image index)
    have he : comap index (cofinite ⊓ 𝓟 (index '' D)) ⊓ 𝓟 D =
        comap index cofinite ⊓ 𝓟 D := by
      rw [comap_inf, comap_principal, inf_assoc,
        inf_eq_right.mpr (principal_mono.mpr (subset_preimage_image index D))]
    rw [nhdsWithin, nhds_hub hP, inf_sup_right, inf_right_comm _ (𝓟 patches), ← he]
    infer_instance

/-- A sphere at the hub preserves the sequence selection property. -/
theorem alpha [T2Space X] (hP : IsOpen P) {s : Tag.S} :
    Alpha.Space .one (WedgeAt Tag.S (Space (cofinite : Filter ι) P o) s hub) := by
  have : Alpha.Space .one (Tag.S × Space (cofinite : Filter ι) P o) :=
    Alpha.of_countably_generated (Alpha.small_prod (fun _ _ _ ↦ inferInstance) (small_trace hP))
  have : T2Space (Space (cofinite : Filter ι) P o) := hausdorff le_rfl
  exact Alpha.of_embedding Tag.axes.isEmbedding

end TopologyByExample.IndependentProjection.Fan
