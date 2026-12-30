/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Space
public import TopologyByExample.Theorems.Refinements

/-!
# Star-finite refinements by distance from a core

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

/-- Form a core closer to a large subset than to the omitted points.
Each distance layer needs only finitely many exceptional stars. -/
theorem stronglyParacompact (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : StronglyParacompactSpace X := by
  classical
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨u, hu, hp⟩ := Refinements.member hc p
  let B := M u
  have sm : Small 𝒰 B := ((op _).mp (ho u hu)).2 hp
  obtain ⟨C, hc', hf⟩ := sm
  let W := {a : A | ∀ k, a ∈ N k B → a ∈ N k C}
  have hw : Small 𝒰 Wᶜ := by
    refine ⟨C, hc', fun r ↦ (finiteN (hf (r + r)) r).subset ?_⟩
    rintro a ⟨ha, c, hc, hac⟩
    obtain ⟨k, hk⟩ := not_forall.mp (show ¬ ∀ k, a ∈ N k B → a ∈ N k C from ha)
    obtain ⟨⟨b, hb, hab⟩, hn⟩ := not_imp.mp hk
    have hle : k ≤ r := le_of_not_ge fun h ↦ hn ⟨c, hc, inc hac h⟩
    exact ⟨b, ⟨hb, c, hc, tri (rev (inc hab hle)) hac⟩, inc hab hle⟩
  have hBW (r : ℕ) : (B ∩ N r W).Finite := by
    refine (hf (r + r)).subset ?_
    rintro b ⟨hb, w, hw, hbw⟩
    obtain ⟨c, hc, hwc⟩ := hw r ⟨b, hb, rev hbw⟩
    exact ⟨hb, c, hc, tri hbw hwc⟩
  have ex (a : A) : ∃ r, a ∈ N r W := by
    obtain ⟨n, _, hn⟩ := escape h𝒰 hw a.1 0
    exact ⟨a.2 + n, (a.1, n), not_not.mp hn, rfl, by dsimp; omega, by dsimp; omega⟩
  let d (a : A) := Nat.find (ex a)
  have hd (a : A) : a ∈ N (d a) W := Nat.find_spec (ex a)
  have hdle {a : A} {r : ℕ} (h : a ∈ N r W) : d a ≤ r := Nat.find_min' (ex a) h
  let V (n : ℕ) := {x : X | (x = p ∧ n = 0) ∨
    ∃ a : A, d a = n ∧ pt a ∈ u ∧ x ∈ star a}
  have opV (n : ℕ) : IsOpen (V n) := by
    refine (op _).mpr ⟨?_, ?_⟩
    · rintro a b (⟨h, _⟩ | ⟨c, hc, hu', hs⟩) hab
      · change some a = none at h
        cases h
      exact Or.inr ⟨c, hc, hu', ((op _).mp (starOpen (𝒰 := 𝒰) c)).1 a b hs hab⟩
    · rintro (⟨_, rfl⟩ | ⟨a, _, _, b, _, he⟩)
      · refine subSmall ?_ (addSmall hw (((op _).mp (ho u hu)).2 hp))
        intro a ha
        by_cases h : a ∈ W
        · refine Or.inr fun hh ↦ ha (Or.inr ⟨a, ?_, hh, own a⟩)
          exact Nat.eq_zero_of_le_zero (hdle ⟨a, h, nearSelf _ _⟩)
        exact Or.inl h
      · change some b = none at he
        cases he
  have subV (n : ℕ) : V n ⊆ u := by
    rintro x (⟨rfl, _⟩ | ⟨a, _, ha, h⟩)
    · exact hp
    exact starSub (ho u hu) ha h
  let F (n : ℕ) := insert (V n) (star '' (B ∩ {a | d a = n}))
  have fin (n : ℕ) : (F n).Finite := by
    have h : (B ∩ {a | d a = n}).Finite := by
      refine (hBW n).subset ?_
      rintro a ⟨ha, he⟩
      change d a = n at he
      exact ⟨ha, he ▸ hd a⟩
    exact (h.image star).insert _
  let P := ⋃ n, F n
  refine ⟨fun _ ↦ P, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    rcases hn with rfl | ⟨a, _, rfl⟩
    exacts [opV n, starOpen a]
  · refine eq_univ_iff_forall.mpr fun x ↦ mem_sUnion.mpr ?_
    cases x with
    | none => exact ⟨V 0, mem_iUnion.mpr ⟨0, Or.inl rfl⟩, Or.inl ⟨rfl, rfl⟩⟩
    | some a =>
      by_cases h : pt a ∈ u
      · exact ⟨V (d a), mem_iUnion.mpr ⟨d a, Or.inl rfl⟩, Or.inr ⟨a, rfl, h, own a⟩⟩
      exact ⟨star a, mem_iUnion.mpr ⟨d a, Or.inr ⟨a, ⟨h, rfl⟩, rfl⟩⟩, own a⟩
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    rcases hn with rfl | ⟨a, _, rfl⟩
    · exact ⟨u, hu, subV n⟩
    obtain ⟨w, hw, hm⟩ := Refinements.member hc (pt a)
    exact ⟨w, hw, starSub (ho w hw) hm⟩
  · have shape {n : ℕ} {v : Set X} (hv : v ∈ F n) {x : X} (h : x ∈ v) :
        (x = p ∧ n = 0) ∨ ∃ a, d a = n ∧ x ∈ star a := by
      rcases hv with rfl | ⟨a, ⟨_, ha⟩, rfl⟩
      · rcases h with h | ⟨a, ha, _, hs⟩
        exacts [Or.inl h, Or.inr ⟨a, ha, hs⟩]
      exact Or.inr ⟨a, ha, h⟩
    intro t ht
    obtain ⟨n, hn⟩ := mem_iUnion.mp ht
    refine ((finite_Iic (n + 2)).biUnion (fun m _ ↦ fin m)).subset ?_
    rintro v ⟨hv, z, hz, hz'⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hv
    refine mem_iUnion₂.mpr ⟨m, mem_Iic.mpr ?_, hm⟩
    rcases shape hm hz with ⟨_, he⟩ | ⟨a, ha, x, hx, rfl⟩
    · omega
    rcases shape hn hz' with ⟨he, _⟩ | ⟨b, hb, y, hy, he⟩
    · change some x = none at he
      cases he
    have eq : y = x := Option.some.inj he
    subst y
    obtain ⟨w, hw, hw'⟩ := hd b
    have hnb : near 2 a b := tri (nearR hx) (rev (nearR hy))
    have hle : d a ≤ 2 + d b := hdle ⟨w, hw, tri hnb hw'⟩
    omega

end

end TopologyByExample.FenceArms
