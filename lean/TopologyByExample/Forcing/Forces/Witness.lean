/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.NameClass
public import TopologyByExample.Forcing.Poset.Generic

/-!
# Ground-generic filters meet the language requirements

The dense set of conditions giving or precluding a witness is
definable in the ground model. This is the single use of ground
genericity for the logical steps of the truth lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {G : Set ZFSet.{u}}

/-- Restrict the filter to the type of actual conditions. -/
def IsGeneric.filter (hg : IsGeneric P G) : P.order.Filter where
  contains p := p.val ∈ G
  nonempty := ⟨⟨P.one, P.one_mem_P⟩, hg.one_mem⟩
  upward := fun {_ q} hp hle ↦ hg.upward hp q.property hle
  directed := by
    intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    exact ⟨⟨r, hg.subset hr⟩, hr, hrp, hrq⟩

namespace NameClass

variable (D : NameClass P H)

/-- The first-order forcing relation restricted to a ground-generic filter. -/
theorem inFilter_iff (hg : IsGeneric P G) (φ : ZFFormula) (ρ : ℕ → D.semantics.Name) :
    D.semantics.InFilter hg.filter φ ρ ↔ ∃ p ∈ G, ForcesOver P H φ p (D.raw ρ) :=
  ⟨fun ⟨p, hp, hf⟩ ↦ ⟨p.val, hp, (D.force_iff p φ ρ).mp hf⟩,
    fun ⟨p, hp, hf⟩ ↦ ⟨⟨p, hg.subset hp⟩, hp, (D.force_iff _ φ ρ).mpr hf⟩⟩

theorem generic (hg : IsGeneric P G) : D.semantics.Generic hg.filter := by
  intro φ ρ
  let W := fun p ↦ ForcesOver P H (.not (.ex φ)) p (D.raw ρ) ∨
    ∃ τ ∈ M, H τ ∧ ForcesOver P H φ p (envCons τ (D.raw ρ))
  have hw : Definable1 M W := by
    have hm : ∀ i, D.raw ρ i ∈ M := fun i ↦ (ρ i).property.1
    have h : Definable2 M (fun τ p ↦ ForcesOver P H φ p (envCons τ (D.raw ρ))) :=
      definable_forcesOver_apply P D.definable φ (.var 1) (.cons (.var 0) (.params hm))
    exact (definable1_forcesOver P D.definable _ hm).or (DefinablePred.ex (D.definable.and h))
  have iff (p : P.order.Condition) : D.semantics.WitnessSet φ ρ p ↔ W p.val := by
    refine or_congr (D.force_iff p _ _) ?_
    constructor
    · rintro ⟨x, hf⟩
      refine ⟨x.val, x.property.1, x.property.2, ?_⟩
      rw [← D.raw_cons]
      exact (D.force_iff p φ _).mp hf
    rintro ⟨x, hx, hH, hf⟩
    refine ⟨⟨x, hx, hH⟩, (D.force_iff p φ _).mpr ?_⟩
    exact (D.raw_cons ⟨x, hx, hH⟩ ρ).symm ▸ hf
  have hd : ∀ q ∈ P.P, P.Le q P.one → ∃ r ∈ P.P, P.Le r q ∧ W r := by
    intro q hq _
    obtain ⟨r, hr, hf⟩ := (D.semantics.witness_dense φ ρ ⟨q, hq⟩).exists
    exact ⟨r.val, r.property, hr, (iff r).mp hf⟩
  obtain ⟨p, hp, hf, _⟩ := hg.meets_definable_denseBelow hg.one_mem hw hd
  exact ⟨⟨p, hg.subset hp⟩, hp, (iff _).mpr hf⟩

end NameClass

end TopologyByExample.Forcing
