/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Prevent
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Within

/-!
# Fresh rows remain flexible in every row neighbourhood

Record at each coordinate whether a positive decision is available. A fresh row
can be made to disagree with this record. At the coordinate witnessing disagreement
the other sign is also available. Both decisions can thus be taken in the model
and within the prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel

open TransitiveModel TreePoset PPointLimit PartitionTight PointProduct PointProduct.Single
open SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p q y t m i k : ZFSet.{u}}
  (h : RowModel A H J R θ K B p y t)
include h

theorem enter_dense {F : ZFSet.{u} → Prop} (hq : q ∈ Q.P) (hqK : q ∈ K)
    (hF : ZFSet.sep F Q.P ∈ K)
    (hd : ∀ r ∈ Q.P, Q.Le r q → ∃ s ∈ Q.P, Q.Le s r ∧ F s)
    (hm : m ∈ ZFSet.omega) : ∃ r ∈ K, Close A t m q r ∧ F r := by
  refine h.enter hq hqK hF ((window A q).available_sep.mp ?_) hm
  by_contra hn
  obtain ⟨r, hr, -, hl, -, hn⟩ := prevent A h.model h.conditions hq hqK hF ZFSet.sep_subset hn
  obtain ⟨s, hs, hsr, hf⟩ := hd r hr hl
  exact hn s (ZFSet.mem_sep.mpr ⟨hs, hf⟩) hsr

theorem available_sign (hq : q ∈ Q.P) (hqK : q ∈ K) (hi : i ∈ K) (hk : k ∈ K) :
    (window A q).Available (fun r ↦ On Q R r i k) ∨
      (window A q).Available (fun r ↦ Off Q R r i k) := by
  have h₀ := BTerm.var h.toFrame.nonempty 0
  rw [← (window A q).available_sep, ← (window A q).available_sep (E := fun r ↦ Off Q R r i k)]
  refine available_or A h.model h.conditions hq hqK
    (sep_mem_model h.model h.conditions (h.toFrame.on h₀ (.const hi) (.const hk)))
    ZFSet.sep_subset
    (sep_mem_model h.model h.conditions (h.toFrame.off h₀ (.const hi) (.const hk)))
    ZFSet.sep_subset fun r hr _ ↦ ?_
  obtain ⟨s, hs, hl, he⟩ := decide hr R i k
  exact ⟨s, hs, hl, he.imp (fun h ↦ ZFSet.mem_sep.mpr ⟨hs, h.on⟩)
    (fun h ↦ ZFSet.mem_sep.mpr ⟨hs, h⟩)⟩

private theorem record_mem (hq : q ∈ Q.P) (hqK : q ∈ K) (hi : i ∈ K) :
    ZFSet.sep (fun k ↦ (window A q).Available (fun r ↦ On Q R r i k)) (aleph1In V) ∈ K := by
  have hw := internal A h.model h.conditions h.order hq hqK
  have h₀ := BTerm.var h.toFrame.nonempty 0
  have h₁ := BTerm.var h.toFrame.nonempty 1
  have h₃ := BTerm.var h.toFrame.nonempty 3
  exact sep_mem_model h.model h.toFrame.ordinals
    (.bex (.const hw.small) (.ball (.const hw.boxes) (.imp (.not (.mem h₀ h₁))
      (.bex (.const h.conditions) (.and (.pairMem h₁ h₀ (.const hw.moves))
        (h.toFrame.on h₀ (.const hi) h₃))))))

theorem flexible (hq : q ∈ Q.P) (hqK : q ∈ K) (hi : i ∈ K)
    (hf : Fresh Q R q i) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ Model.height V K,
      (∃ r ∈ K, Close A t m q r ∧ On Q R r i k) ∧
      (∃ r ∈ K, Close A t m q r ∧ Off Q R r i k) := by
  let D := ZFSet.sep (fun k ↦ (window A q).Available (fun r ↦ On Q R r i k)) (aleph1In V)
  have hd : D ∈ K := h.record_mem hq hqK hi
  let diff (r k : ZFSet.{u}) := (k ∈ D ∧ Off Q R r i k) ∨ (k ∉ D ∧ On Q R r i k)
  have hd' {r k : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hr : BTerm K r) (hk : BTerm K k) :
      BDef K (fun ρ ↦ diff (r ρ) (k ρ)) :=
    .or (.and (.mem hk (.const hd)) (h.toFrame.off hr (.const hi) hk))
      (.and (.not (.mem hk (.const hd))) (h.toFrame.on hr (.const hi) hk))
  have h₀ := BTerm.var h.toFrame.nonempty 0
  have h₁ := BTerm.var h.toFrame.nonempty 1
  have hD : ZFSet.sep (fun r ↦ ∃ k ∈ aleph1In V, diff r k) Q.P ∈ K :=
    sep_mem_model h.model h.conditions (.bex (.const h.toFrame.ordinals) (hd' h₁ h₀))
  obtain ⟨r, hrK, hc, hw⟩ := h.enter_dense hq hqK hD (fun r hr hl ↦ by
    have hn := hf r hr hl
    unfold Pinned Frame.On Frame.Off at hn
    push Not at hn
    obtain ⟨k, hk, ⟨s, hs, hsr, he⟩, ⟨s', hs', hs'r, he'⟩⟩ := hn
    by_cases hk' : k ∈ D
    · exact ⟨s, hs, hsr, k, hk, .inl ⟨hk', he⟩⟩
    exact ⟨s', hs', hs'r, k, hk, .inr ⟨hk', he'.on⟩⟩) hm
  obtain ⟨k, hkK, hk⟩ := h.model.pick (sep_mem_model h.model h.toFrame.ordinals
    (R := diff r) (hd' (.const hrK) h₀))
    (let ⟨k, hk, he⟩ := hw; ⟨k, ZFSet.mem_sep.mpr ⟨hk, he⟩⟩)
  obtain ⟨hk, hdif⟩ := ZFSet.mem_sep.mp hk
  refine ⟨k, ZFSet.mem_inter.mpr ⟨hkK, hk⟩, ?_⟩
  rcases hdif with ⟨hpos, hneg⟩ | ⟨hneg, hpos⟩
  · exact ⟨h.enter hq hqK (sep_mem_model h.model h.conditions
      (h.toFrame.on h₀ (.const hi) (.const hkK))) (ZFSet.mem_sep.mp hpos).2 hm,
      r, hrK, hc, hneg⟩
  have hn := (h.available_sign hq hqK hi hkK).resolve_left fun hh ↦
    hneg (ZFSet.mem_sep.mpr ⟨hk, hh⟩)
  exact ⟨⟨r, hrK, hc, hpos⟩, h.enter hq hqK (sep_mem_model h.model h.conditions
    (h.toFrame.off h₀ (.const hi) (.const hkK))) hn hm⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel
