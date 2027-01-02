/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Bisequential
public import TopologyByExample.Theorems.ScottGames.Convergence.Noetherian

/-!
# The convergence properties coincide under core compactness

The strong Fréchet property also has a useful consequence without
core compactness. On a countable Scott space it gives a countable
local base by the common lower bound lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open BranchHedgehog

variable {X : Type*} [TopologicalSpace X]

/-- Use one convergent ultrafilter extending the neighbourhood filter
and the decreasing rows. -/
theorem strong_of_bisequential (h : Bisequential X) : StronglyFrechetUrysohn X := by
  intro A x ha hx
  have bas := hasBasis_iInf_principal (s := A)
    (fun i j ↦ ⟨max i j, ha (le_max_left _ _), ha (le_max_right _ _)⟩)
  let F := 𝓝 x ⊓ ⨅ n, 𝓟 (A n)
  have : F.NeBot := ((basis_sets _).inf bas).neBot_iff.mpr fun {i} hi ↦
    mem_closure_iff_nhds.mp (hx i.2) i.1 hi.1
  have hu := Ultrafilter.of_le F
  obtain ⟨B, hb, hd, hv⟩ := h.decreasing x (Ultrafilter.of F) (hu.trans inf_le_left)
  choose a ha' using fun n ↦ Ultrafilter.nonempty_of_mem
    (inter_mem (bas.ge_iff.mp (hu.trans inf_le_right) n trivial) (hb n))
  refine ⟨a, fun n ↦ (ha' n).1, fun V hV ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv V hV
  exact (eventually_ge_atTop n).mono fun i hi ↦ hn (hd hi (ha' i).2)

variable [ScottTopologySpace X]

theorem equivalent [CoreCompactSpace X] :
    List.TFAE [CountablyTightSpace X, Bisequential X, StronglyFrechetUrysohn X,
      FrechetUrysohnSpace X, SequentialSpace X] := by
  tfae_have 1 → 2 := fun _ ↦ bisequential
  tfae_have 2 → 3 := strong_of_bisequential
  tfae_have 3 → 4 := StronglyFrechetUrysohn.frechet
  tfae_have 4 → 5 := fun _ ↦ inferInstance
  tfae_have 5 → 1 := fun _ ↦ CompactHausdorff.sequential_countablyTight
  tfae_finish

/-- If U is covered by countably many principal upsets,
a finite subfamily covers some neighbourhood of x. -/
theorem finite_cover (h : StronglyFrechetUrysohn X) {U : Set X} {x : X} (ho : IsOpen U)
    (hx : x ∈ U) {C : Set X} (hc : C.Countable) (he : U ⊆ saturation C) :
    ∃ F ⊆ C, F.Finite ∧ saturation F ∈ 𝓝 x := by
  obtain ⟨c, hcm, _⟩ := mem_saturation_iff.mp (he hx)
  obtain ⟨q, hq⟩ := hc.exists_eq_range ⟨c, hcm⟩
  let A (n : ℕ) := U \ saturation (q '' Iic n)
  by_contra! hn
  have hcl (n) : x ∈ closure (A n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    by_contra h'
    refine hn _ (hq.symm ▸ image_subset_range q _) ((finite_Iic n).image q)
      (mem_of_superset (inter_mem hv (ho.mem_nhds hx)) fun y hy ↦ ?_)
    exact by_contra fun hy' ↦ h' ⟨y, hy.1, hy.2, hy'⟩
  have hd : Antitone A := fun _ _ h' ↦ sdiff_subset_sdiff_right
    (fun _ hm V hV ↦ hm V ⟨hV.1, (image_mono (Iic_subset_Iic.mpr h')).trans hV.2⟩)
  obtain ⟨a, ha, ht⟩ := h _ _ hd hcl
  have hsub : insert x (range a) ⊆ U := insert_subset_iff.mpr
    ⟨hx, range_subset_iff.mpr fun n ↦ (ha n).1⟩
  obtain ⟨d, hd', hfreq⟩ := CoherentScott.exists_lower_bound ho
    (ScottDenseLower.compact_wayBelow ht.isCompact_insert_range hsub) a
    (fun n ↦ mem_insert_of_mem _ (mem_range_self _))
  obtain ⟨z, hz, hzd⟩ := mem_saturation_iff.mp (he hd')
  obtain ⟨i, rfl⟩ := hq ▸ hz
  obtain ⟨j, hij, hj⟩ := hfreq i
  exact (ha j).2 (mem_saturation_iff.mpr ⟨_, mem_image_of_mem _ hij, hzd.trans hj⟩)

theorem first_countable [Countable X] (h : StronglyFrechetUrysohn X) :
    FirstCountableTopology X := by
  constructor
  intro x
  let I := {F : Set X | F.Finite ∧ F ⊆ univ}
  have : Countable I := (countable_ofPred_finite_subset (countable_univ (α := X))).to_subtype
  suffices (𝓝 x).HasBasis (fun F : I ↦ saturation F.val ∈ 𝓝 x)
      (fun F ↦ saturation F.val) from this.isCountablyGenerated
  rw [hasBasis_iff]
  refine fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hm, he⟩ ↦ mem_of_superset hm he⟩
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hc, he⟩ := finite_cover h ho hy V.to_countable (subset_saturation V)
  exact ⟨⟨F, hc, subset_univ _⟩, he, fun _ hm ↦ hv (hm V ⟨ho, hf⟩)⟩

end TopologyByExample.ScottGame.Convergence
