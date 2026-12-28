/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Requests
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

/-- One Boolean forcing over any `Signed.Ground` has exactly the realised profiles as its possible
outcomes and also has an outcome for each of the nineteen joint requirements. -/
theorem packed_spectrum {M : CTM.{u}} (hM : Ground M) :
    ∃ P : ForcingPoset M.carrier,
      Spectrum P.booleanPoset profiles ∧
      ∀ j ∈ requests.{u}, ∃ N ∈ P.booleanPoset.outcomes, j.target N := by
  let I := Sum (Fin profiles.length) (Fin requests.{u}.length)
  have hne : 0 < profiles.length := by rw [profiles_length]; decide
  let : Nonempty I := ⟨Sum.inl ⟨0, hne⟩⟩
  let prof : I → UniverseProfile
    | .inl i => profiles.get i
    | .inr j => (requests.{u}.get j).profile
  let φ (k : I) (N : CTM.{u}) : Prop := (prof k).Holds N.carrier
  let ψ : I → CTM.{u} → Prop
    | .inl i, N => (profiles.get i).Holds N.carrier
    | .inr j, N => (requests.{u}.get j).target N
  have hprof_mem (k : I) : prof k ∈ profiles := by
    cases k with
    | inl i => exact List.get_mem _ i
    | inr j => exact (requests.{u}.get j).mem_profiles
  have hstrong (k : I) (N : CTM.{u}) (h : ψ k N) : φ k N := by
    cases k with
    | inl i => exact h
    | inr j => exact (requests.{u}.get j).implies N h
  have hrun (k : I) : ∃ n, Nonempty (CTM.Recipe (ψ k) (n + 1) M) := by
    cases k with
    | inl i =>
      obtain ⟨n, hn⟩ := uniformlyPresented_of_mem.{u} (List.get_mem _ i)
      exact ⟨n, hn M ⟨hM.1, diamondIn_implies_existsBinarySouslinTreeIn hM.2⟩⟩
    | inr j =>
      obtain ⟨n, hn⟩ := (requests.{u}.get j).builds
      exact ⟨n, hn M hM⟩
  obtain ⟨P, hw, hp⟩ := Lottery.pack_recipes φ ψ (fun k => (prof k).byRequests M) hstrong hrun
  refine ⟨P, ⟨fun G hg => ?_, fun v hv => ?_⟩, fun j hj => ?_⟩
  · obtain ⟨hs, k, hk⟩ := hp G hg
    exact ⟨hs, prof k, hprof_mem k, hk⟩
  · obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hv
    obtain ⟨N, hN, holds⟩ := hw (.inl i)
    exact ((profiles.get i).value_ne_bot_iff _).mpr ⟨N, hN, holds⟩
  · obtain ⟨j₀, rfl⟩ := List.mem_iff_get.mp hj
    exact hw (.inr j₀)

end TopologyByExample.Forcing.Signed
