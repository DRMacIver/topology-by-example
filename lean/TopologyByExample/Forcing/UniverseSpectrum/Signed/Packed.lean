/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Joint
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Lottery

/-!
# One Boolean forcing for all profiles and the joint witnesses

Over a ground satisfying GCH and diamond, `Lottery.pack_recipes` gives a single Boolean forcing
whose possible profiles are precisely those in `profiles`. For each of the nineteen joint
requirements it also has an outcome which satisfies the whole requirement, not only its profile.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Signed

universe u

open UniverseProfile

/-- A `Signed.Joint` paired with the thirteen-property profile it implies. -/
structure PackedRequest where
  /-- The full joint requirement. -/
  joint : Joint.{u}
  /-- Its thirteen-bit universe profile projection. -/
  profile : UniverseProfile
  /-- The profile is one of the realised profiles. -/
  mem_profiles : profile ∈ profiles
  /-- Every model meeting the full requirement satisfies its projected profile. -/
  implies : ∀ N : CTM.{u}, joint.target N → profile.Holds N.carrier

/-- The nineteen joint requirements, each paired with its profile. -/
def packedRequests : List PackedRequest.{u} :=
  [⟨joint PnRows.exists_ctm_coveredNodes_largeTowerNumber nodes_large,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint PnRows.exists_ctm_coveredNodes_tower_qset nodes_tower,
    withQSet false true true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint PnRows.exists_ctm_coveredNodes_splitting_qset nodes_splitting,
    withQSet true true true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_fillingMartinAxiom_largeTowerNumber
      builds_fillingMartinAxiom_largeTowerNumber,
    largeTowerNumber true, by decide +kernel, fun _ h => h.2.2⟩,
   ⟨joint UniverseProfile.realised_largeTowerNumber_noTree_openColouring
      builds_largeTowerNumber_noTree_openColouring,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint UniverseProfile.exists_largeTowerNumber_noTree_nontrivialAutomorphism
      builds_largeTowerNumber_noTree_nontrivialAutomorphism,
    largeTowerNumber true, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint UniverseProfile.exists_martinAxiom_nontrivialAutomorphism
      builds_martinAxiom_nontrivialAutomorphism,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_model10_splitting_power
      builds_model10_splitting_power,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint PaddedMartin.exists_ctm_martin_towerFamily_dominating
      builds_martin_towerFamily_dominating,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint Tall.exists_martin_columns builds_martin_columns,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint Tall.exists_martin_columns_nsv builds_martin_columns_nsv,
    martinAxiom, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_coherent_splittingColumns
      builds_coherent_splittingColumns,
    withoutTree false false true true true true false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint Tall.exists_sigma_columns_nsv builds_sigma_columns_nsv,
    largeTowerNumber false, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint Tall.exists_tree_columns builds_tree_columns,
    withTree false false true true true true false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting nodes_canjar,
    withQSet false false true true true false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_largeTowerNumber_splitting_power
      builds_largeTowerNumber_splitting_power,
    largeTowerNumber false, by decide +kernel, fun _ h => h.1⟩,
   ⟨joint (SplittingColumns.realised_qset_columns_steps false) (qset_columns false),
    withQSet true false true true false false false false, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint (SplittingColumns.realised_qset_columns_steps true) (qset_columns true),
    withQSet true false true true false false false true, by decide +kernel,
    fun _ h => h.1⟩,
   ⟨joint ShortMathias.realised_sacks_towerFamily_ultrafilterTower
      builds_sacks_towerFamily_ultrafilterTower,
    withTree false true false false false false false true, by decide +kernel,
    fun _ h => h.1⟩]

theorem packedRequests_length : packedRequests.{u}.length = 19 := rfl

theorem packedRequests_map_joint : packedRequests.{u}.map (·.joint) = requests.{u} := rfl

/-- One Boolean forcing over any `Signed.Ground` has exactly the realised profiles as its possible
outcomes and also has an outcome for each of the nineteen joint requirements. -/
theorem packed_spectrum {M : CTM.{u}} (hM : Ground M) :
    ∃ P : ForcingPoset M.carrier,
      Spectrum P.booleanPoset profiles ∧
      ∀ j ∈ requests.{u}, ∃ N ∈ P.booleanPoset.outcomes, j.target N := by
  let I := Sum (Fin profiles.length) (Fin packedRequests.{u}.length)
  have hne : 0 < profiles.length := by rw [profiles_length]; decide
  let : Nonempty I := ⟨Sum.inl ⟨0, hne⟩⟩
  let prof : I → UniverseProfile
    | .inl i => profiles.get i
    | .inr j => (packedRequests.{u}.get j).profile
  let φ (k : I) (N : CTM.{u}) : Prop := (prof k).Holds N.carrier
  let ψ : I → CTM.{u} → Prop
    | .inl i, N => (profiles.get i).Holds N.carrier
    | .inr j, N => (packedRequests.{u}.get j).joint.target N
  have hprof_mem (k : I) : prof k ∈ profiles := by
    cases k with
    | inl i => exact List.get_mem _ i
    | inr j => exact (packedRequests.{u}.get j).mem_profiles
  have hstrong (k : I) (N : CTM.{u}) (h : ψ k N) : φ k N := by
    cases k with
    | inl i => exact h
    | inr j => exact (packedRequests.{u}.get j).implies N h
  have hrun (k : I) : ∃ n, Nonempty (CTM.Recipe (ψ k) (n + 1) M) := by
    cases k with
    | inl i =>
      obtain ⟨n, hn⟩ := uniformlyPresented_of_mem.{u} (List.get_mem _ i)
      exact ⟨n, hn M ⟨hM.1, diamondIn_implies_existsBinarySouslinTreeIn hM.2⟩⟩
    | inr j =>
      obtain ⟨n, hn⟩ := (packedRequests.{u}.get j).joint.builds
      exact ⟨n, hn M hM⟩
  obtain ⟨P, hw, hp⟩ := Lottery.pack_recipes φ ψ (fun k => (prof k).byRequests M) hstrong hrun
  refine ⟨P, ⟨fun G hg => ?_, fun v hv => ?_⟩, fun j hj => ?_⟩
  · obtain ⟨hs, k, hk⟩ := hp G hg
    exact ⟨hs, prof k, hprof_mem k, hk⟩
  · obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hv
    obtain ⟨N, hN, holds⟩ := hw (.inl i)
    exact ((profiles.get i).value_ne_bot_iff _).mpr ⟨N, hN, holds⟩
  · rw [← packedRequests_map_joint] at hj
    obtain ⟨pr, hpr, rfl⟩ := List.mem_map.mp hj
    obtain ⟨j₀, rfl⟩ := List.mem_iff_get.mp hpr
    exact hw (.inr j₀)

end TopologyByExample.Forcing.Signed
