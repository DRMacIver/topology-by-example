/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Escape
public import TopologyByExample.Forcing.DowCompacta.Prefixes
public import TopologyByExample.Forcing.DowCompacta.Samples

/-!
# Reducing escaping families to countable ones

The colours of the nonincidences form rectangles. A point avoiding a
finite union has a finite set of colours certifying this. A finite family
of such palettes works for an entire petal, and any petal admitting the
same palettes works in its place.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- One can preserve escape by keeping only countably many petals in the model. -/
def Tight (V : Set ZFSet.{u}) (d H : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, Petals d A → Escapes d H A →
    ∃ B ∈ V, B ⊆ A ∧ IsCountableIn V B ∧ Escapes d H B

/-- For each point below `b`, one palette consists entirely of colours at that point. -/
def Admits (b c S a : ZFSet.{u}) : Prop :=
  ∀ x ∈ a, x ∈ b → ∃ s ∈ S, ∀ n ∈ s, ∃ y ∈ b, mark x y n ∈ c

/-- Each palette covers the requested list of rows. -/
def Tests (b c S F : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, ∀ y ∈ F, ∃ n ∈ s, ∃ z ∈ b, mark z y n ∈ c

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b d H c F a S A : ZFSet.{u}}

theorem Special.palettes (h : Special b H c) (hs : F ⊆ b) (hf : {y | y ∈ F}.Finite)
    (ha : {x | x ∈ a}.Finite) (he : ∀ t ∈ a, ¬ Hit H F t) :
    ∃ S ∈ finSubsetsIn V (finSubsetsIn V ZFSet.omega), Admits b c S a ∧ Tests b c S F := by
  let R (x s : ZFSet.{u}) := (∀ n ∈ s, ∃ y ∈ b, mark x y n ∈ c) ∧
    ∀ y ∈ F, ∃ n ∈ s, mark x y n ∈ c
  obtain ⟨S, hS, hu, hv⟩ := finite_sample (R := R) (S := {x | x ∈ a ∧ x ∈ b})
    (ha.subset fun _ h ↦ h.1) (finSubsetsIn_mem (omega_mem (M := V))) (by
      intro x hx
      obtain ⟨s, hm, h₁, h₂⟩ := finite_sample (R := fun y n ↦ mark x y n ∈ c)
        hf (omega_mem (M := V)) (fun y hy ↦
          h.2 x hx.2 y (hs hy) (fun hyt ↦ he x hx.1 ⟨y, hy, hyt⟩))
      refine ⟨s, hm, fun n hn ↦ ?_, h₁⟩
      obtain ⟨y, hy, hc⟩ := h₂ n hn
      exact ⟨y, hs hy, hc⟩)
  refine ⟨S, hS, ?_, ?_⟩
  · intro x hx hb
    obtain ⟨s, hm, hr⟩ := hu x ⟨hx, hb⟩
    exact ⟨s, hm, hr.1⟩
  intro s hsm y hy
  obtain ⟨z, hz, hr⟩ := hv s hsm
  obtain ⟨n, hn, hm⟩ := hr.2 y hy
  exact ⟨n, hn, z, hz.2, hm⟩

theorem Special.misses (h : Special b H c) (o : ZFSet.IsOrdinal b) (hb : b ⊆ d)
    (hl : Lower d H) (hs : F ⊆ b) (ha : a ⊆ d)
    (hS : S ∈ finSubsetsIn V (finSubsetsIn V ZFSet.omega))
    (hu : Admits b c S a) (hv : Tests b c S F) : ∀ t ∈ a, ¬ Hit H F t := by
  rintro t ht ⟨y, hy, hyt⟩
  have htb := hl.early o (hs hy) (hb (hs hy)) (ha ht) hyt
  obtain ⟨s, hm, hr⟩ := hu t ht htb
  obtain ⟨n, hn, z, hz, hzn⟩ := hv s hm y hy
  obtain ⟨w, hw, htn⟩ := hr n hn
  have hsm := subset_of_mem_finSubsetsIn (finSubsetsIn_mem omega_mem) hS hm
  exact h.1 t htb w hw z hz y (hs hy) n (subset_of_mem_finSubsetsIn omega_mem hsm hn)
    htn hzn hyt

/-- Countably many petals suffice for all finite unions indexed below a special bound. -/
theorem Special.reduce (h : Special b H c) (hbm : b ∈ V) (hc : c ∈ V)
    (o : ZFSet.IsOrdinal b) (hb : b ⊆ d) (hl : Lower d H)
    (hA : A ∈ V) (ha : Petals d A) (he : Escapes d H A) :
    ∃ B ∈ V, B ⊆ A ∧ IsCountableIn V B ∧ Escapes b H B := by
  have hm := finSubsetsIn_mem (omega_mem (M := V))
  obtain ⟨B, hm, hs, hcnt, hw⟩ := sample (finSubsetsIn_mem hm)
    (isCountableIn_finSubsetsIn hm isCountableIn_finSubsetsIn_omega)
    hA (R := Admits b c) (by unfold Admits mark; zfdef)
  refine ⟨B, hm, hs, hcnt, fun F hf hfin ↦ ?_⟩
  obtain ⟨a, ham, hv⟩ := he F (hf.trans hb) hfin
  obtain ⟨S, hS, hu, ht⟩ := h.palettes (V := V) hf hfin (ha a ham).2 hv
  obtain ⟨p, hp, hr⟩ := hw S hS ⟨a, ham, hu⟩
  exact ⟨p, hp, h.misses o hb hl hf (ha p (hs hp)).1 hS hr ht⟩

theorem Special.tight (h : Special d H c) (hd : d ∈ V) (hc : c ∈ V)
    (o : ZFSet.IsOrdinal d) (hl : Lower d H) : Tight V d H :=
  fun _ ↦ h.reduce hd hc o (fun _ h ↦ h) hl

end TopologyByExample.Forcing.DowCompacta
