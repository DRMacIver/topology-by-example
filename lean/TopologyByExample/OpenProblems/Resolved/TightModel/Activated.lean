/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Prefixes

/-!
# Effect of the selected iterand on a branch over the final iteration model

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}


open StageReflection TreePromises

variable {ψ : ZFFormula} {T x : ZFSet.{u}} {H : Set ZFSet.{u}}
  (hc : GCHIn M.carrier) (hg : FinalGeneric (d₀.run t) G) (ha : α ∈ aleph2In M.carrier)

/-- The ignored generic argument may be replaced by the empty set. -/
theorem act_eq (M N : CTM.{u}) (he : N.carrier = M.carrier)
    {g : ZFSet.{u}} (h : Action ψ M.carrier g x) : Action ψ N.carrier ∅ x := by
  obtain ⟨N, _, _⟩ := N
  obtain ⟨M, _, _⟩ := M
  obtain rfl : N = M := he
  exact h

include hc in
/-- Availability at a limit stage ensures action in the actual successor model. -/
theorem activated (hφ : Interprets.{u} φ (Action ψ)) (hl : IsLimitOrdinal α)
    (hs : insert α α ∈ aleph2In M.carrier)
    (hav : Available (stage hg ha) ψ (d₀.argument t G α)) :
    Action ψ (stage hg hs).carrier ∅ (d₀.argument t G α) := by
  obtain ⟨K, hk, he⟩ := successor hg ha hs
  rcases d₀.responds t ha (mem_evens_of_isLimitOrdinal ha hl) (generic_upTo hg ha) hφ with
    h | ⟨_, h⟩
  · exact act_eq _ _ he (h K hk)
  obtain ⟨Q, ho, hp, hq, hQ⟩ := hav
  rw [(d₀.agrees t hc hg ha).2] at hq
  exact (h ⟨Q, ho, hp, hq, hQ⟩).elim

include hc in
/-- Each available guess at a limit stage has its required effect in
the extension by the whole iteration and the fixed tree. -/
theorem delivers (hψ : Interprets.{u} ψ Effect) (hφ : Interprets.{u} φ (Action ψ))
    (ht : T ∈ M.carrier) (hl : IsLimitOrdinal α)
    (hm : Marked (d₀.argument t G α) T)
    (hav : Available (stage hg ha) ψ (d₀.argument t G α))
    {ht' : T ∈ (M.extend _ hg).carrier} {hs' : IsBinarySouslinTreeIn (M.extend _ hg).carrier T}
    (hh : IsGeneric (b3SouslinTreePoset T ht' hs') H) :
    Effect ((M.extend _ hg).extend _ hh).carrier (genericSet (b3SouslinTreePoset T ht' hs') H)
      (d₀.argument t G α) := by
  have hs := isLimitOrdinal_aleph2In.2.2 α ha
  have hx := stage_mono hg ha hs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (d₀.argument_mem t hg ha)
  have ht₀ := ground_subset hg hs ht
  obtain ⟨hT, h⟩ := (action_iff (stage hg hs) hψ ht₀ hx hm).mp
    (d₀.activated t hc hg ha hφ hl hs hav)
  have l := d₀.lift t hc hg hs
  have hk := TreeTrace.restrict_generic l.sub ht₀ hT hh
  exact (l.branch hk hh).effect (subset_genericExtension _ hk.one_mem ht₀) hm (h H hk)

end Portfolio

end TopologyByExample.Forcing.TightIteration
