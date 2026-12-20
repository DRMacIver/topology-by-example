/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaFiniteUnion
public import TopologyByExample.Theorems.CpTightness
import all TopologyByExample.Theorems.CoverGames

/-!
# Groupable ω-subcovers

Groupable ω-subcovers imply the countable ω-subcover property. We obtain
such groupings from γ-subcovers and from compact exhaustions of finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Form an ω-subcover from disjoint blocks catching finite sets eventually. -/
theorem omegaGroupable_of_blocks {U : Set (Set X)} (hu : U ∈ omegaCovers X)
    (B : ℕ → Set (Set X)) (hb : ∀ n, (B n).Finite ∧ (B n).Nonempty ∧ B n ⊆ U)
    (hd : Pairwise (fun i j ↦ Disjoint (B i) (B j)))
    (he : ∀ s : Finset X, ∀ᶠ n in atTop, ∃ u ∈ B n, (s : Set X) ⊆ u) :
    ∃ V ⊆ U, OmegaGroupable V := by
  have hs : (⋃ n, B n) ⊆ U := iUnion_subset fun n ↦ (hb n).2.2
  refine ⟨_, hs, ?_, B, fun n ↦ ⟨(hb n).1, (hb n).2.1⟩, hd, rfl, he⟩
  refine mem_omegaCovers_of_forall_finset_subset (fun u hm ↦ hu.1.isOpen u (hs hm))
    (fun hm ↦ hu.1.not_univ (hs hm)) fun s ↦ ?_
  obtain ⟨n, u, hm, hsu⟩ := (he s).exists
  exact ⟨u, mem_iUnion.mpr ⟨n, hm⟩, hsu⟩

namespace OmegaChooseGroupable

/-- Taking the union of the blocks gives a countable ω-subcover. -/
theorem omegaLindelof (h : OmegaChooseGroupable X) : CountableSubcover .omega X := by
  constructor
  intro U hu
  have hw : U ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset hu.2.1 (hu.2.2.1 (by simp))
      fun s ↦ hu.2.2.2 s s.finite_toSet
  obtain ⟨V, hv, ho, B, hb, -, he, -⟩ := h U hw
  refine ⟨V, hv, he ▸ countable_iUnion (fun n ↦ (hb n).1.countable), fun s hs ↦ ?_⟩
  have hs' : s.Finite := hs
  simpa only [hs'.coe_toFinset] using ho.2.finite_subset hs'.toFinset

/-- A γ-subcover yields a grouping by singletons. -/
theorem of_omegaGamma (h : OmegaGamma X) : OmegaChooseGroupable X := by
  intro U hu
  obtain ⟨V, hv, hγ⟩ := h U hu
  obtain ⟨f, hf, hi⟩ := hγ.2.exists_injective_seq
  refine omegaGroupable_of_blocks hu (fun n ↦ {f n})
    (fun n ↦ ⟨finite_singleton _, singleton_nonempty _, singleton_subset_iff.mpr (hv (hf n))⟩)
    (fun _ _ hne ↦ disjoint_singleton.mpr (hi.ne hne)) fun s ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ x ∈ s, x ∈ f n :=
    (eventually_all_finset s).mpr fun x _ ↦ hγ.2.eventually_mem_of_injective hf hi x
  exact he.mono fun n hn ↦ ⟨_, rfl, fun x hx ↦ hn x hx⟩

/-- The Gerlits–Nagy property supplies a γ-subcover for each open ω-cover. -/
theorem of_gerlitsNagy (h : GerlitsNagy X) : OmegaChooseGroupable X :=
  of_omegaGamma (omegaGamma_of_selectionS1 h)

/-- Groupable ω-subcovers are preserved by continuous surjections. -/
theorem image {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (h : OmegaChooseGroupable X) : OmegaChooseGroupable Y := by
  classical
  intro U hu
  have hi := hs.preimage_injective
  have hw := image_preimage_mem_omegaCovers_of_ne_univ hf hu fun u hm he ↦
    hu.1.not_univ ((show u = univ from hi (he.trans preimage_univ.symm)) ▸ hm)
  obtain ⟨V, hv, -, B, hb, hd, he, hcov⟩ := h _ hw
  have hl (n) {v} (hm : v ∈ B n) : ∃ u ∈ U, f ⁻¹' u = v :=
    hv (he ▸ mem_iUnion.mpr ⟨n, hm⟩)
  refine omegaGroupable_of_blocks hu (fun n ↦ (Set.preimage f) ⁻¹' B n)
    (fun n ↦ ⟨(hb n).1.preimage hi.injOn, ?_, ?_⟩)
    (fun _ _ hne ↦ Disjoint.preimage _ (hd hne)) fun s ↦ ?_
  · obtain ⟨v, hm⟩ := (hb n).2
    obtain ⟨u, -, rfl⟩ := hl n hm
    exact ⟨u, hm⟩
  · intro u hm
    obtain ⟨_, hmem, hpre⟩ := hl n hm
    exact hi hpre ▸ hmem
  choose g hg using hs
  filter_upwards [hcov (s.image g)] with n hn
  obtain ⟨v, hm, hv⟩ := hn
  obtain ⟨u, -, rfl⟩ := hl n hm
  refine ⟨u, hm, fun y hy ↦ ?_⟩
  exact hg y ▸ (show f (g y) ∈ u from hv (Finset.mem_image_of_mem g hy))

/-- Groupable ω-subcovers are invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : OmegaChooseGroupable X ↔ OmegaChooseGroupable Y :=
  ⟨image e.continuous e.surjective, image e.symm.continuous e.symm.surjective⟩

/-- A nonempty product projects continuously onto each factor. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (OmegaChooseGroupable (X × Y) → OmegaChooseGroupable X) ∧
      (OmegaChooseGroupable (X × Y) → OmegaChooseGroupable Y) :=
  ⟨image continuous_fst (fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩),
    image continuous_snd (fun y ↦ ⟨(Classical.arbitrary X, y), rfl⟩)⟩

/-- Evaluation at one point is a continuous surjection onto the target. -/
theorem target [Nonempty X] (h : OmegaChooseGroupable (PointwiseFunctionSpace X Y)) :
    OmegaChooseGroupable Y :=
  image (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X))
    (fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩) h

end OmegaChooseGroupable

end TopologyByExample.SelectionPrinciples
