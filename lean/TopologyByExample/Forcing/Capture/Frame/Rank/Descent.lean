/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Substitute
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Capture.Frame.Traces.Positive
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# From stabilisation modulo small sets to exact stabilisation

Suppose that a tuple still active at a stage was active at every earlier
stage. If on every substitution the active tuples at some countable
stage form a small set, all tuples become inactive at one countable
stage. The proof freezes a coordinate on each of countably many pieces
and uses internal regularity of the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m n f g t D σ α β : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Small sets of tuples need only be avoided by distinct tuples. -/
def Thin (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop :=
  ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
    ∀ t ∈ tuples V X m, Distinct m t → Avoids m t D → ¬ P t

/-- Thin sets are precisely the nonpositive sets. -/
theorem thin_iff {P : ZFSet.{u} → Prop} :
    Thin V X m P ↔ ¬ Positive V X m (ZFSet.sep P (tuples V X m)) := by
  unfold Thin Positive
  constructor
  · rintro ⟨D, hd, hs, hc, h⟩ hh
    obtain ⟨t, ht, he, ha, hp⟩ := hh D hd hs hc
    exact h _ ht he ha (ZFSet.mem_sep.mp hp).2
  · intro h
    push Not at h
    obtain ⟨D, hd, hs, hc, h⟩ := h
    exact ⟨D, hd, hs, hc, fun _ ht he ha hp ↦ h _ ht he ha (ZFSet.mem_sep.mpr ⟨ht, hp⟩)⟩

/-- The active tuples decrease with time. -/
def Persistent (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ β ∈ aleph1In V, ∀ α ∈ β, ∀ t ∈ tuples V X m, R β t → R α t

/-- Some countable stage suffices on every substitution. -/
theorem stop_on (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hr : Definable2 V R) (hp : Persistent V X m R)
    (ht : ∀ n ∈ ZFSet.omega, ∀ f, Map V X m n f →
      ∃ α ∈ aleph1In V, Thin V X n fun t ↦ R α (apply f t))
    (hn : n ∈ ZFSet.omega) :
    ∀ f, Map V X m n f → ∃ α ∈ aleph1In V, ∀ t ∈ tuples V X n, ¬ R α (apply f t) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction k with
  | zero =>
    intro f hf
    obtain ⟨α, hα, _, -, -, -, h⟩ := ht _ (zfNat_mem_omega 0) _ hf
    exact ⟨_, hα, fun _ hu ↦ h _ hu (fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim)
      (fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim)⟩
  | succ k ih =>
    intro f hf
    have hk := zfNat_mem_omega.{u} k
    have hk' := zfNat_mem_omega.{u} (k + 1)
    have hkv := trans (omega_mem (M := V)) hk
    have hkv' := trans (omega_mem (M := V)) hk'
    obtain ⟨α, hα, D, hd, hs, hc, h⟩ := ht _ hk' _ hf
    let P σ β := ∃ g ∈ V, Acts V X (zfNat (k + 1)) (zfNat k) σ g ∧
      ∀ u ∈ tuples V X (zfNat k), ¬ R β (apply f (apply g u))
    have hfv := hf.mem
    have hv := tuples_mem _ hx _ hkv
    have hd' : Definable2 V P := by
      unfold P
      zfdef [def_acts hx hkv' hkv, hr]
    obtain ⟨β, hβ, hb⟩ := exists_countable_bound (patterns_mem hk' hk hd)
      (patterns_count hk' hk hd hc) hd' fun σ hσ ↦ by
        obtain ⟨g, hg, ha⟩ := acts_exists hx hk' hk hd hs hσ
        obtain ⟨a, ha', he⟩ := hf.comp (.of_acts hkv hs hσ hg ha) hx (trans omega_mem hm) hkv
        obtain ⟨ξ, hξ, h⟩ := ih a ha'
        exact ⟨_, hξ, _, hg, ha, fun _ hu ↦ by rw [← he _ hu]; exact h _ hu⟩
    obtain ⟨δ, hδ, h₁, h₂⟩ := exists_mem_aleph1In_above hα hβ
    refine ⟨_, hδ, fun t hu hh ↦ ?_⟩
    have ht' := apply_mem_codomain hf.func hu
    obtain ⟨σ, hσ, u, hv, he, -⟩ := compress hx hk hu
      fun ⟨he, ha⟩ ↦ h _ hu he ha (hp _ hδ _ h₁ _ ht' hh)
    obtain ⟨ξ, hξ, g, -, ha, h⟩ := hb σ hσ
    exact h _ hv ((ha.eq hx hk' hv hu he).symm ▸ hp _ hδ _ (sub_stage hδ h₂ hξ) _ ht' hh)

/-- Stabilisation on the entire power. -/
theorem stop (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hr : Definable2 V R) (hp : Persistent V X m R)
    (ht : ∀ n ∈ ZFSet.omega, ∀ f, Map V X m n f →
      ∃ α ∈ aleph1In V, Thin V X n fun t ↦ R α (apply f t)) :
    ∃ α ∈ aleph1In V, ∀ t ∈ tuples V X m, ¬ R α t := by
  obtain ⟨α, hα, h⟩ := stop_on hx hm hr hp ht hm _ (.identity hx (trans omega_mem hm))
  refine ⟨_, hα, fun t hu ↦ ?_⟩
  have e := (pair_mem_idFunc.mp (pair_apply_mem_of_isFunc (isBijection_idFunc _).1.1 hu)).2
  rw [e]
  exact h _ hu

end TopologyByExample.Forcing.CaptureRank
