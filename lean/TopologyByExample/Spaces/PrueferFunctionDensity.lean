/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionCounterexample
public import TopologyByExample.Theorems.PrueferFunctionRegions

/-!
# Density and the π-base threshold

Restriction to finitely many boundary lines suffices for the upper
bound. The lower bound comes from separating the two directions over
each centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals PointwiseFunctionSpace

variable (A : Set ℝ)

theorem region_cover (S : Finset (Domain A)) :
    ∃ T : Finset A, ↑S ⊆ Pruefer.region (T : Set A) := by
  classical
  have one (x : Domain A) : ∃ F : Finset A, ∀ T : Finset A, F ⊆ T →
      x ∈ Pruefer.region (T : Set A) := by
    rcases Pruefer.cases_space x with ⟨p, rfl⟩ | ⟨a, s, rfl⟩
    · exact ⟨∅, fun _ _ ↦ Pruefer.sky_mem_region _ _⟩
    exact ⟨{a}, fun _ hs ↦ Pruefer.edge_mem_region.mpr (hs (Finset.mem_singleton_self _))⟩
  choose F hf using one
  exact ⟨S.biUnion F, fun x hx ↦ hf x _ fun i hi ↦ Finset.mem_biUnion.mpr ⟨x, hx, hi⟩⟩

theorem network_upper : networkWeight (Space A) ≤ max ℵ₀ #A := by
  classical
  have hi : #(Finset A) ≤ max ℵ₀ #A :=
    (mk_le_of_surjective List.toFinset_surjective).trans (mk_list_le_max _)
  exact network_bound (le_max_left _ _) hi
    (fun T : Finset A ↦ Pruefer.region (T : Set A))
    (fun T ↦ Pruefer.secondCountable_region T.countable_toSet) (region_cover A)

theorem density_upper : density (Space A) ≤ max ℵ₀ #A :=
  (density_le_networkWeight _).trans (network_upper A)

theorem density_lower : #A ≤ density (Space A) := by
  obtain ⟨D, hd, hs⟩ := (density_le_iff (aleph0_le_density (Space A))).mp le_rfl
  let V (a : A) := {f : Space A | f.toFun (Pruefer.edge a 0) ≠ f.toFun (Pruefer.edge a 1)}
  refine countable_cover_bound (aleph0_le_density _) hs
    (fun f : D ↦ {a | f.val ∈ V a})
    (fun f ↦ exceptional f.val.toContinuousMap.continuous zero_lt_one) fun a ↦ ?_
  obtain ⟨-, hh⟩ := injectivity_tests
    ((finite_singleton (Pruefer.edge a 1)).insert (Pruefer.edge a 0))
  have : Nonempty (Space A) := ⟨⟨ContinuousMap.const _ 0⟩⟩
  obtain ⟨g, hg⟩ := hh.nonempty
  have h : g ∈ V a := fun he ↦ edge_ne A a (hg (mem_insert _ _)
    (mem_insert_of_mem _ (mem_singleton _)) he)
  have ho : IsOpen (V a) := isOpen_ne_fun (continuous_eval _) (continuous_eval _)
  obtain ⟨f, hf, hm⟩ := hd.exists_mem_open ho ⟨g, h⟩
  exact ⟨⟨f, hf⟩, hm⟩

theorem density_eq : density (Space A) = max ℵ₀ #A :=
  le_antisymm (density_upper A) (max_le (aleph0_le_density _) (density_lower A))

theorem separable_iff : SeparableSpace (Space A) ↔ A.Countable := by
  rw [← density_eq_aleph0_iff, density_eq, max_eq_left_iff, le_aleph0_iff_set_countable]

theorem piBase_iff : PointCountablePiBase (Space A) ↔ #A = 𝔠 := by
  refine ⟨fun hp ↦ ?_, point_countable⟩
  have hh := (Pruefer.cardinality A).symm.trans_le
    ((domain_le_density hp).trans (density_upper A))
  exact le_antisymm ((mk_set_le A).trans_eq mk_real)
    ((le_max_iff.mp hh).resolve_left aleph0_lt_continuum.not_ge)

end TopologyByExample.PrueferFunction
