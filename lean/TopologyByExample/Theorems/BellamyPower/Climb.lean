/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Colors
public import Mathlib.Topology.UnitInterval

/-!
# Connected mountain climbing

Given continuous height functions on two compact connected metric spaces,
there is a connected set of equal-height pairs joining any prescribed
common minimum to any prescribed common maximum. The path version for
piecewise linear functions is not needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval MeanChainable

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X] [CompactSpace Y]
  [ConnectedSpace X] [ConnectedSpace Y] {f : X → I} {g : Y → I} {a b : X} {c d : Y}

private theorem no_color (hf : Continuous f) (hg : Continuous g) (ha : f a = 0)
    (hb : f b = 1) (hc : g c = 0) (hd : g d = 1) {χ : X × Y → Bit}
    (h₀ : χ (a, c) = 1) (h₁ : χ (b, d) = 0)
    (hχ : ∀ u ∈ {u : X × Y | f u.1 = g u.2}, ∃ U ∈ 𝓝 u, ∀ v ∈ U, χ v = χ u) : False := by
  classical
  have hba : b ≠ a := fun h ↦ one_ne_zero (hb.symm.trans ((congrArg f h).trans ha))
  have hcd : c ≠ d := fun h ↦ zero_ne_one (hc.symm.trans ((congrArg g h).trans hd))
  let s (u : X × Y) : Bit :=
    if u.1 = a then 0 else if u.2 = d then 0 else if g u.2 ≤ f u.1 then 1 else 0
  have hleft (y) : s (a, y) = 0 := ite_eq_left rfl
  have hbottom (x) : s (x, d) = 0 := by simp [s]
  have hright (y) (hy : y ≠ d) : s (b, y) = 1 := by
    simp [s, hba, hy, hb, show g y ≤ 1 from le_top]
  have htop (x) (hx : x ≠ a) : s (x, c) = 1 := by
    simp [s, hx, hcd, hc, show 0 ≤ f x from bot_le]
  have he : s (a, c) ≠ s (b, c) := by rw [hleft, htop b hba]; exact zero_ne_one
  have hex (u) : ∃ U ∈ 𝓝 u, ExactOn (passage s χ) U := by
    rcases lt_trichotomy (f u.1) (g u.2) with h | h | h
    · have ho := isOpen_lt (hf.comp continuous_fst) (hg.comp continuous_snd)
      refine ⟨_, ho.mem_nhds h, exact_sign (c := 0) ?_⟩
      intro v hv
      have hh : f v.1 < g v.2 := hv
      simp [s, hh.not_ge]
    · obtain ⟨U, hu, hconst⟩ := hχ u h
      exact ⟨U, hu, exact_color hconst⟩
    · have ho := isOpen_lt (hg.comp continuous_snd) (hf.comp continuous_fst)
      refine ⟨_, ho.mem_nhds h, exact_sign (c := 1) ?_⟩
      intro v hv
      have hh : g v.2 < f v.1 := hv
      have hl : v.1 ≠ a := fun h' ↦ hh.not_ge ((congrArg f h').trans ha ▸ bot_le)
      have hu : v.2 ≠ d := fun h' ↦ hh.not_ge ((congrArg g h').trans hd ▸ le_top)
      simp [s, hl, hu, hh.le]
  apply no_rectangle (a := a) (b := b) (c := c) (d := d)
    (e := fun x ↦ s (x, c)) he hex
  · intro y y'
    simp [passage, hleft]
  · intro y y'
    by_cases h : y = d
    · subst y
      simp [passage, hbottom, h₁]
    by_cases h' : y' = d
    · subst y'
      simp [passage, hright y h, h₁]
    simp [passage, hright y h, hright y' h', twice_zero]
  · intro x x'
    simp [passage, hbottom]
  · intro x x'
    by_cases h : x = a
    · subst x
      simp [passage, hleft, h₀]
    by_cases h' : x' = a
    · subst x'
      simp [passage, htop x h, h₀]
    simp [passage, htop x h, htop x' h', twice_zero]

/-- A connected version of mountain climbing, including both specified endpoints. -/
theorem climb (hf : Continuous f) (hg : Continuous g) (ha : f a = 0)
    (hb : f b = 1) (hc : g c = 0) (hd : g d = 1) :
    ∃ S : Set (X × Y), IsCompact S ∧ IsConnected S ∧ (a, c) ∈ S ∧ (b, d) ∈ S ∧
      ∀ u ∈ S, f u.1 = g u.2 := by
  let E := {u : X × Y | f u.1 = g u.2}
  have hE : IsCompact E :=
    (isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)).isCompact
  let u : E := ⟨(a, c), ha.trans hc.symm⟩
  let v : E := ⟨(b, d), hb.trans hd.symm⟩
  have hv : v ∈ connectedComponent u := by
    by_contra h
    obtain ⟨χ, h₀, h₁, hχ⟩ := separating_color hE h
    exact no_color hf hg ha hb hc hd h₀ h₁ hχ
  let := isCompact_iff_compactSpace.mp hE
  refine ⟨Subtype.val '' connectedComponent u,
    isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    ⟨u, mem_connectedComponent, rfl⟩, ⟨v, hv, rfl⟩, ?_⟩
  rintro _ ⟨w, _, rfl⟩
  exact w.property

end TopologyByExample.BellamyPower
