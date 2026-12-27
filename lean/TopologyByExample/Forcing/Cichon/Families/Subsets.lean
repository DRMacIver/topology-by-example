/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Graph
public import TopologyByExample.Forcing.Cichon.Families.Trace
public import TopologyByExample.Forcing.Cichon.Reflection.Points

/-!
# Reading a Boolean predicate as an internal set

For all visible parameters on sufficiently closed hulls, the truth values on
a ground set give an internal set. Each visible element of the ground set
has exactly its prescribed membership at the chosen evaluation point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Reflection

open BooleanForcing
open Filter hiding map_bot

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem accepted_iff (t : Frame B)
    (hg : ∀ q : Positive B, code q ∈ t.s.carrier →
      (t.w (BooleanForcing.val q) ↔ t.s.π (code q) ∈ t.G))
    {F : ZFSet.{u} → B} {z X : ZFSet.{u}} (hz : z ∈ X) (hz' : z ∈ t.s.carrier)
    (hc : condition (F z) ∈ t.s.carrier) :
    t.s.π z ∈ accepted t (t.s.π (traceSet F X)) ↔ t.w (F z) := by
  rw [mem_accepted]
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨q, hq, rfl⟩ := Frame.lift (t := t) (t.generic.subset hp)
    rw [t.s.pair_iff hz' hq, mem_traceSet hz] at h
    rw [← h]
    exact t.extendsGeneric q hq hp
  · intro hw
    have h : F z ≠ ⊥ := by
      intro he
      rw [he, map_bot] at hw
      exact hw
    let q : Positive B := ⟨F z, h⟩
    have hq : code q ∈ t.s.carrier := (condition_eq q) ▸ hc
    refine ⟨t.s.π (code q), (hg q hq).mp hw, ?_⟩
    rw [t.s.pair_iff hz' hq, mem_traceSet hz]
    rfl

/-- Simultaneous internal readings of any fixed family of Boolean predicates. -/
theorem eventually_set {A : Type v} (F : A → ZFSet.{u} → B) (e : A ↪ ZFSet.{u}) :
    ∀ᶠ t in frames B, ∀ a, e a ∈ t.s.carrier → ∀ X ∈ t.s.carrier,
      ∃ T ∈ t.N, ∀ z ∈ X, z ∈ t.s.carrier → (t.s.π z ∈ T ↔ t.w (F a z)) := by
  let d := paired e (Function.Embedding.refl _)
  have hv := eventually_at d fun a => traceSet (F a.1) a.2
  have hc := eventually_at d fun a => condition (F a.1 a.2)
  filter_upwards [eventually_generic (B := B), eventually_frame hv, eventually_frame hc]
    with t hg hV hC a ha X hX
  have h := t.collapse_mem (hV (a, X) (t.s.pair_mem ha hX))
  exact ⟨_, accepted_mem t h, fun z hz hz' =>
    accepted_iff t hg hz hz' (hC (a, z) (t.s.pair_mem ha hz'))⟩

end TopologyByExample.Forcing.Reflection
