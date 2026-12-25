/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Joint
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Lottery

/-!
# Packing the 97 profiles and 19 signed joint witnesses into one Boolean forcing

Over any `Signed.Ground` (GCH with diamond), `Lottery.pack_recipes` produces
a single positive Boolean cone whose possible thirteen-property profiles are
precisely the 97 Lean-verified profiles in `snapshot97`, and which retains an
actual outcome satisfying the full joint predicate for every one of the 19
additional signed records from PR #1727.

Each signed witness is kept as an explicit outcome of the forcing rather than
being silently identified with its entire thirteen-bit Boolean piece.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Signed

universe u

open UniverseProfile

/-- A `Signed.Joint` paired with the thirteen-property profile it implies. -/
structure PackedRequest where
  /-- The full joint requirement from PR #1727. -/
  joint : Joint.{u}
  /-- Its thirteen-bit universe profile projection. -/
  profile : UniverseProfile
  /-- Membership of the projection in the 97-profile snapshot. -/
  mem_snapshot : profile ∈ snapshot97
  /-- Every model meeting the full requirement satisfies its projected profile. -/
  implies : ∀ N : CTM.{u}, joint.target N → profile.Holds N.carrier

theorem mem_snap {v : UniverseProfile} (h : v ∈ listed97) : v ∈ snapshot97 :=
  listed97_eq_snapshot97 ▸ h

/-- The 19 additional joint records from PR #1727, each paired with its
thirteen-property projection in `snapshot97`. -/
def packedRequests : List PackedRequest.{u} :=
  [⟨joint PnRows.exists_ctm_coveredNodes_largeTowerNumber nodes_large,
    largeTowerNumber true, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint PnRows.exists_ctm_coveredNodes_tower_qset nodes_tower,
    withQSet false true true true true false false true, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint PnRows.exists_ctm_coveredNodes_splitting_qset nodes_splitting,
    withQSet true true true true true false false true, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_fillingMartinAxiom_largeTowerNumber
      builds_fillingMartinAxiom_largeTowerNumber,
    largeTowerNumber true, mem_snap (by decide +kernel), fun _ h => h.2.2⟩,
   ⟨joint UniverseProfile.realised_largeTowerNumber_noTree_openColouring
      builds_largeTowerNumber_noTree_openColouring,
    largeTowerNumber true, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint UniverseProfile.exists_largeTowerNumber_noTree_nontrivialAutomorphism
      builds_largeTowerNumber_noTree_nontrivialAutomorphism,
    largeTowerNumber true, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint UniverseProfile.exists_martinAxiom_nontrivialAutomorphism
      builds_martinAxiom_nontrivialAutomorphism,
    martinAxiom, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_model10_splitting_power
      builds_model10_splitting_power,
    martinAxiom, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint PaddedMartin.exists_ctm_martin_towerFamily_dominating
      builds_martin_towerFamily_dominating,
    martinAxiom, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint Tall.exists_martin_columns builds_martin_columns,
    martinAxiom, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint Tall.exists_martin_columns_nsv builds_martin_columns_nsv,
    martinAxiom, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_coherent_splittingColumns
      builds_coherent_splittingColumns,
    withoutTree false false true true true true false false, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint Tall.exists_sigma_columns_nsv builds_sigma_columns_nsv,
    largeTowerNumber false, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint Tall.exists_tree_columns builds_tree_columns,
    withTree false false true true true true false false, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting nodes_canjar,
    withQSet false false true true true false false true, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint TopologyByExample.Forcing.exists_ctm_largeTowerNumber_splitting_power
      builds_largeTowerNumber_splitting_power,
    largeTowerNumber false, mem_snap (by decide +kernel), fun _ h => h.1⟩,
   ⟨joint (SplittingColumns.realised_qset_columns_steps false) (qset_columns false),
    withQSet true false true true false false false false, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint (SplittingColumns.realised_qset_columns_steps true) (qset_columns true),
    withQSet true false true true false false false true, mem_snap (by decide +kernel),
    fun _ h => h.1⟩,
   ⟨joint ShortMathias.realised_sacks_towerFamily_ultrafilterTower
      builds_sacks_towerFamily_ultrafilterTower,
    withTree false true false false false false false true, mem_snap (by decide +kernel),
    fun _ h => h.1⟩]

theorem packedRequests_length : packedRequests.{u}.length = 19 := rfl

theorem packedRequests_map_joint : packedRequests.{u}.map (·.joint) = requests.{u} := rfl

/-- One single Boolean forcing over any `Signed.Ground` has exact spectrum
`snapshot97` (97 profiles) and simultaneously retains an outcome for every
one of the 19 full joint predicates from PR #1727. -/
theorem packed_spectrum_97_19 {M : CTM.{u}} (hM : Ground M) :
    ∃ P : ForcingPoset M.carrier,
      Spectrum P.booleanPoset snapshot97 ∧
      ∀ j ∈ requests.{u}, ∃ N ∈ P.booleanPoset.outcomes, j.target N := by
  let I := Sum (Fin snapshot97.length) (Fin packedRequests.{u}.length)
  have hne : 0 < snapshot97.length := by rw [← listed97_eq_snapshot97, listed97_length]; decide
  let : Nonempty I := ⟨Sum.inl ⟨0, hne⟩⟩
  let prof : I → UniverseProfile
    | .inl i => snapshot97.get i
    | .inr j => (packedRequests.{u}.get j).profile
  let φ (k : I) (N : CTM.{u}) : Prop := (prof k).Holds N.carrier
  let ψ : I → CTM.{u} → Prop
    | .inl i, N => (snapshot97.get i).Holds N.carrier
    | .inr j, N => (packedRequests.{u}.get j).joint.target N
  have hprof_mem (k : I) : prof k ∈ snapshot97 := by
    cases k with
    | inl i => exact List.get_mem _ i
    | inr j => exact (packedRequests.{u}.get j).mem_snapshot
  have hstrong (k : I) (N : CTM.{u}) (h : ψ k N) : φ k N := by
    cases k with
    | inl i => exact h
    | inr j => exact (packedRequests.{u}.get j).implies N h
  have hrun (k : I) : ∃ n, Nonempty (CTM.Recipe (ψ k) (n + 1) M) := by
    cases k with
    | inl i =>
      obtain ⟨n, hn⟩ := uniformlyPresented_of_mem_snapshot97.{u} (List.get_mem _ i)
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
    exact ((snapshot97.get i).value_ne_bot_iff _).mpr ⟨N, hN, holds⟩
  · rw [← packedRequests_map_joint] at hj
    obtain ⟨pr, hpr, rfl⟩ := List.mem_map.mp hj
    obtain ⟨j₀, rfl⟩ := List.mem_iff_get.mp hpr
    exact hw (.inr j₀)

/-- One single Boolean forcing over any `Signed.Ground` has exact spectrum
`snapshot99` (99 profiles) and simultaneously retains an outcome for every
one of the 19 full joint predicates from PR #1727. -/
theorem packed_spectrum_99_19 {M : CTM.{u}} (hM : Ground M) :
    ∃ P : ForcingPoset M.carrier,
      Spectrum P.booleanPoset snapshot99 ∧
      ∀ j ∈ requests.{u}, ∃ N ∈ P.booleanPoset.outcomes, j.target N := by
  let I := Sum (Fin snapshot99.length) (Fin packedRequests.{u}.length)
  have hne : 0 < snapshot99.length := by rw [← listed99_eq_snapshot99, listed99_length]; decide
  let : Nonempty I := ⟨Sum.inl ⟨0, hne⟩⟩
  let prof : I → UniverseProfile
    | .inl i => snapshot99.get i
    | .inr j => (packedRequests.{u}.get j).profile
  let φ (k : I) (N : CTM.{u}) : Prop := (prof k).Holds N.carrier
  let ψ : I → CTM.{u} → Prop
    | .inl i, N => (snapshot99.get i).Holds N.carrier
    | .inr j, N => (packedRequests.{u}.get j).joint.target N
  have hprof_mem (k : I) : prof k ∈ snapshot99 := by
    cases k with
    | inl i => exact List.get_mem _ i
    | inr j => exact subset_snapshot99_of_snapshot97 (packedRequests.{u}.get j).mem_snapshot
  have hstrong (k : I) (N : CTM.{u}) (h : ψ k N) : φ k N := by
    cases k with
    | inl i => exact h
    | inr j => exact (packedRequests.{u}.get j).implies N h
  have hrun (k : I) : ∃ n, Nonempty (CTM.Recipe (ψ k) (n + 1) M) := by
    cases k with
    | inl i =>
      obtain ⟨n, hn⟩ := uniformlyPresented_of_mem_snapshot99.{u} (List.get_mem _ i)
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
    exact ((snapshot99.get i).value_ne_bot_iff _).mpr ⟨N, hN, holds⟩
  · rw [← packedRequests_map_joint] at hj
    obtain ⟨pr, hpr, rfl⟩ := List.mem_map.mp hj
    obtain ⟨j₀, rfl⟩ := List.mem_iff_get.mp hpr
    exact hw (.inr j₀)

end TopologyByExample.Forcing.Signed
