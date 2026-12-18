/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Bases at the vertex of a wedge

The radial interval has countable π-character even though no local base
at the vertex has size at most the continuum.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample

/-- Collapsing a closed set with empty interior preserves countable π-character. -/
theorem Collapse.countablePiCharacter {X : Type*} [TopologicalSpace X]
    [h : CountablePiCharacter X] {A : Set X} (ha : IsClosed A) (hi : interior A = ∅) :
    CountablePiCharacter (Collapse A) := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := Collapse.surjective_mk y
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out x
  refine ⟨_, ⟨?_, ?_⟩, hc.image (fun b ↦ Collapse.mk A '' (b ∩ Aᶜ))⟩
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨hbo, hbn⟩ := ho b hb
    refine ⟨Collapse.isOpen_image_mk (hbo.inter ha.isOpen_compl)
      (fun _ hz hza ↦ (hz.2 hza).elim), ?_⟩
    exact ((interior_eq_empty_iff_dense_compl.mp hi).inter_open_nonempty _ hbo hbn).image _
  · intro u hu hy
    obtain ⟨b, hb, hsub⟩ := hr _ (hu.preimage Collapse.continuous_mk) hy
    exact ⟨_, mem_image_of_mem _ hb, image_subset_iff.mpr (inter_subset_left.trans hsub)⟩

/-- A wedge of at least continuum many copies of a space at a nonisolated point
has weight greater than the continuum if the space is Hausdorff. -/
theorem Collapse.not_weightAtMostContinuum_wedge {X D : Type}
    [TopologicalSpace X] [T2Space X] [TopologicalSpace D] [DiscreteTopology D]
    (a : X) (ha : interior ({a} : Set X) = ∅) (hd : 𝔠 ≤ #D) (d₀ : D) :
    ¬ WeightAtMostContinuum (Collapse ({p : X × D | p.1 = a})) := by
  let A : Set (X × D) := {p | p.1 = a}
  let v := Collapse.mk A (a, d₀)
  rintro ⟨⟨B, hB, hcard⟩⟩
  let Bv : Set (Set (Collapse A)) := {b | b ∈ B ∧ v ∈ b}
  have hv : #Bv ≤ #D :=
    (mk_le_mk_of_subset (show Bv ⊆ B from fun _ h ↦ h.1)).trans (hcard.trans hd)
  obtain ⟨b₀, hb₀, hvb₀, -⟩ := hB.mem_nhds_iff.1 (Filter.univ_mem (f := nhds v))
  have : Nonempty Bv := ⟨⟨b₀, hb₀, hvb₀⟩⟩
  obtain ⟨i⟩ := hv
  let e : D → Bv := Function.invFun i
  have he : Function.Surjective e := Function.invFun_surjective i.injective
  have ht : ∀ d : D, ∃ x : X, Collapse.mk A (x, d) ∈ (e d).val ∧ x ≠ a := by
    intro d
    have ho := (hB.isOpen (e d).property.1).preimage
      ((Collapse.continuous_mk (A := A)).comp
        (show Continuous (fun x : X ↦ (x, d)) from continuous_id.prodMk continuous_const))
    have hvd : Collapse.mk A (a, d) = v := Collapse.mk_eq_mk_of_mem rfl rfl
    exact (interior_eq_empty_iff_dense_compl.mp ha).inter_open_nonempty _ ho
      ⟨a, show Collapse.mk A (a, d) ∈ (e d).val from hvd.symm ▸ (e d).property.2⟩
  choose t hmem hne using ht
  let U : Set (X × D) := {p | p.1 ≠ t p.2}
  have ho : IsOpen U := (isClosed_eq continuous_fst
    ((continuous_of_discreteTopology (f := t)).comp continuous_snd)).isOpen_compl
  have hs : A ⊆ U := fun p h hp ↦ hne p.2 (hp.symm.trans h)
  have hu := Collapse.isOpen_image_mk ho (A := A) (fun _ _ _ ↦ hs)
  have hvu : v ∈ Collapse.mk A '' U := mem_image_of_mem _ (hs (show (a, d₀) ∈ A from rfl))
  obtain ⟨b, hb, hvb, hbu⟩ := hB.mem_nhds_iff.1 (hu.mem_nhds hvu)
  obtain ⟨d, hd⟩ := he ⟨b, hb, hvb⟩
  have hm := hmem d
  rw [hd] at hm
  have hh : (t d, d) ∈ Collapse.mk A ⁻¹' (Collapse.mk A '' U) := hbu hm
  rw [Collapse.preimage_image_mk_of_subset hs] at hh
  exact hh rfl

namespace RadialInterval

/-- Punctured local bases in the lines give countable π-character. -/
theorem countablePiCharacter : CountablePiCharacter RadialInterval := by
  have : CountablePiCharacter (ℝ × Slope) := CountablePiCharacter.of_first
  exact (CountablePiCharacter.congr homeomorphWedge).2
    (Collapse.countablePiCharacter isClosed_zeroSet interior_zeroSet)

/-- The lines outnumber every possible indexing of a base by fewer than continuum
many sets, and even a continuum-sized base fails by diagonalization. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum RadialInterval := by
  intro h
  have hd : 𝔠 ≤ #Slope := by
    rw [← mk_real]
    exact mk_le_of_injective injective_slope
  exact Collapse.not_weightAtMostContinuum_wedge (0 : ℝ) (interior_singleton _) hd
    Slope.vertical ((Homeomorph.weightAtMostContinuum_iff homeomorphWedge).1 h)

end RadialInterval
end TopologyByExample
