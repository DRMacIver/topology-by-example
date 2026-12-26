/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Value
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Snapshot99
public import TopologyByExample.Forcing.Boolean.Lottery.Pack

/-!
# One Boolean forcing for any nonempty selection of profiles

Choose a finite list of profiles with recipes over a common ground.
One Boolean forcing has precisely these possible answers, and all its
generics give proper extensions. This concerns that forcing alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

variable {M : CTM.{u}}

/-- Every selected profile has positive truth value and every generic gives a
proper extension with a selected profile. -/
structure Spectrum (P : ForcingPoset M.carrier) (s : List UniverseProfile) : Prop where
  /-- No other profiles occur. -/
  strict : M.ForcesStrict P (fun N => ∃ v ∈ s, v.Holds N.carrier)
  /-- No selected profile is lost. -/
  possible : ∀ v ∈ s, v.value P ≠ ⊥

theorem Spectrum.positive_iff {P : ForcingPoset M.carrier} {s : List UniverseProfile}
    (h : Spectrum P s) (v : UniverseProfile) : v.value P ≠ ⊥ ↔ v ∈ s := by
  refine ⟨fun hv => ?_, h.possible v⟩
  obtain ⟨_, ⟨G, hg, rfl⟩, hn⟩ := (v.value_ne_bot_iff P).mp hv
  obtain ⟨w, hw, he⟩ := (h.strict G hg).2
  exact hn.unique he ▸ hw

theorem Spectrum.partition {P : ForcingPoset M.carrier} {s : List UniverseProfile}
    (h : Spectrum P s) : IsLUB ((fun v : UniverseProfile => v.value P) '' {v | v ∈ s}) ⊤ := by
  refine ⟨fun _ _ => le_top, fun a ha => ForcingPoset.le_iff_point.mpr fun G hg _ => ?_⟩
  obtain ⟨v, hv, he⟩ := (h.strict G hg).2
  exact ForcingPoset.le_iff_point.mp (ha ⟨v, hv, rfl⟩) G hg ((v.point_value P hg).mpr he)

/-- Choose the range of possible rows by supplying recipes. -/
theorem spectrum_of_recipes (s : List UniverseProfile) (hne : 0 < s.length)
    (hr : ∀ v ∈ s, ∃ n, Nonempty (CTM.Recipe (fun N => v.Holds N.carrier) (n + 1) M)) :
    ∃ P : ForcingPoset M.carrier, Spectrum P.booleanPoset s := by
  let : Nonempty (Fin s.length) := ⟨⟨0, hne⟩⟩
  let φ (i : Fin s.length) (N : CTM.{u}) := (s.get i).Holds N.carrier
  obtain ⟨P, hw, hp⟩ := Lottery.pack_recipes φ φ
    (fun i => (s.get i).byRequests M) (fun _ _ => id)
    (fun i => hr _ (List.get_mem s i))
  refine ⟨P, fun G hg => ?_, fun v hv => ?_⟩
  · obtain ⟨hs, i, hi⟩ := hp G hg
    exact ⟨hs, _, List.get_mem s i, hi⟩
  · obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hv
    exact ((s.get i).value_ne_bot_iff _).mpr (hw i)

/-- A single positive Boolean cone over any common ground gives exactly the
93 profiles certified in the original snapshot. -/
theorem snapshot_spectrum (hM : CommonGround M) :
    ∃ P : ForcingPoset M.carrier, Spectrum P.booleanPoset snapshot := by
  refine spectrum_of_recipes snapshot (by rw [← listed_eq_snapshot, listed_length]; decide) ?_
  intro v hv
  obtain ⟨n, hn⟩ := uniformlyPresented_of_mem_snapshot.{u} hv
  exact ⟨n, hn M hM⟩

/-- A single positive Boolean cone over any common ground gives exactly the
97 profiles certified in Lean (`snapshot` plus the four capture models with a Souslin tree). -/
theorem snapshot97_spectrum (hM : CommonGround M) :
    ∃ P : ForcingPoset M.carrier, Spectrum P.booleanPoset snapshot97 := by
  have hne : 0 < snapshot97.length := by rw [← listed97_eq_snapshot97, listed97_length]; decide
  refine spectrum_of_recipes snapshot97 hne ?_
  intro v hv
  obtain ⟨n, hn⟩ := uniformlyPresented_of_mem_snapshot97.{u} hv
  exact ⟨n, hn M hM⟩

/-- A single positive Boolean cone over any common ground gives exactly the
99 profiles certified in Lean (`snapshot97` plus `2 power S` and `2 plain S`). -/
theorem snapshot99_spectrum (hM : CommonGround M) :
    ∃ P : ForcingPoset M.carrier, Spectrum P.booleanPoset snapshot99 := by
  have hne : 0 < snapshot99.length := by rw [← listed99_eq_snapshot99, listed99_length]; decide
  refine spectrum_of_recipes snapshot99 hne ?_
  intro v hv
  obtain ⟨n, hn⟩ := uniformlyPresented_of_mem_snapshot99.{u} hv
  exact ⟨n, hn M hM⟩

end TopologyByExample.Forcing.UniverseProfile
