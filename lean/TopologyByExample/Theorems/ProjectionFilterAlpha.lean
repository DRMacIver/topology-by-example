/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.Sphere

/-!
# Selection from convergent sets in a filtered star

Every convergent set together with its limit is compact. Away from a
common neighbourhood it thus occupies only finitely many arms. On those
arms use the continuous retractions. At the centre convergence of sets
is consequently tested by just the countably many common neighbourhoods.
This remains true with a metric factor, so a diagonal cut gives α₁
also on the star with a sphere attached.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X Y : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X]
  [TopologicalSpace Y]

private theorem alpha_of_finer
    (h : ∀ x : Y, ∃ f : Filter Y, f.IsCountablyGenerated ∧ f ≤ 𝓝 x ∧
      ∀ (A : Type) (u : A → Y), Tendsto u cofinite (𝓝 x) → Tendsto u cofinite f) :
    Alpha.Space .one Y := by
  constructor
  intro x s hs _
  obtain ⟨f, hc, hf, ht⟩ := h x
  have hz (n : ℕ) : Tendsto (Subtype.val : s n → Y) cofinite (𝓝 x) := by
    intro U hu
    rw [mem_map, mem_cofinite]
    exact ((hs n).2.2 U hu).preimage Subtype.val_injective.injOn |>.subset fun z hz ↦ ⟨z.prop, hz⟩
  obtain ⟨U, hu⟩ := f.exists_antitone_basis
  let A := ⋃ n, s n ∩ U n
  have ha : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    have hh := ht _ _ (hz n) (hu.mem n)
    rw [mem_map, mem_cofinite] at hh
    refine (hh.image Subtype.val).subset fun z h ↦ ⟨⟨z, h.1⟩, ?_, rfl⟩
    exact fun hu ↦ h.2 (mem_iUnion.mpr ⟨n, h.1, hu⟩)
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha, ((hs 0).2.1.sdiff (hfin 0)).mono
    (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨N, hn⟩ := hu.mem_iff.mp (hf hv)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦ (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hu.antitone h hzu))), hzn, hzv⟩

variable [T1Space X] [FirstCountableTopology X] (hF : F ≤ cofinite)
  (hsmall : ∀ D : Set ι, D.Infinite → ∃ B ∈ F, (D \ B).Infinite)

include hF hsmall

private theorem finer (z : Space F P o) :
    ∃ f : Filter (Space F P o), f.IsCountablyGenerated ∧ f ≤ 𝓝 z ∧
      ∀ (A : Type) (u : A → Space F P o), Tendsto u cofinite (𝓝 z) → Tendsto u cofinite f := by
  cases z with
  | pt i y =>
    rw [nhds_pt]
    exact ⟨_, inferInstance, le_rfl, fun _ _ h ↦ h⟩
  | hub =>
    refine ⟨comap fold (𝓝 o), inferInstance, ?_, ?_⟩
    · intro U hu
      obtain ⟨V, hv, ho, hh⟩ := mem_nhds_iff.mp hu
      obtain ⟨A, ha, hm⟩ := (ho.2 hh).1
      refine mem_comap.mpr ⟨A, ha, ?_⟩
      rintro (_ | ⟨i, y⟩) hy
      · exact hv hh
      rw [← arm_ne i y.prop]
      exact hv (hm i hy)
    intro A u hu
    rw [tendsto_comap_iff]
    refine tendsto_nhds.mpr fun V hv ho ↦ ?_
    have hD := finite_far hsmall hu.isCompact_insert_range_of_cofinite hv ho
    have h (i : ι) : ∀ᶠ a in cofinite, retract i (u a) ∈ V :=
      (((continuous_retract hF i).tendsto _).comp hu).eventually (hv.eventually_mem ho)
    filter_upwards [(eventually_all_finite hD).mpr (fun i _ ↦ h i)] with a ha
    change fold (u a) ∈ V
    cases he : u a with
    | hub => exact ho
    | pt i y =>
      by_contra hn
      have h' := ha i ⟨y, .inr ⟨a, he⟩, hn⟩
      rw [he, ← arm_ne i y.prop, retract_arm] at h'
      exact hn h'

private theorem alpha_product [FirstCountableTopology Y] : Alpha.Space .one (Y × Space F P o) := by
  apply alpha_of_finer
  rintro ⟨y, z⟩
  obtain ⟨f, hc, hf, ht⟩ := finer hF hsmall z
  refine ⟨𝓝 y ×ˢ f, inferInstance, ?_, fun A u hu ↦ ?_⟩
  · rw [nhds_prod_eq]
    exact Filter.prod_mono le_rfl hf
  rw [nhds_prod_eq, tendsto_prod_iff'] at hu
  exact tendsto_prod_iff'.mpr ⟨hu.1, ht A _ hu.2⟩

theorem alpha_tag {s : Tag.S} [T1Space (Space F P o)] : Alpha.Space .one (Tagged F P o s) := by
  have : Alpha.Space .one (Tag.S × Space F P o) := alpha_product hF hsmall
  exact Alpha.of_embedding Tag.axes.isEmbedding

end TopologyByExample.IndependentProjection.Fan
