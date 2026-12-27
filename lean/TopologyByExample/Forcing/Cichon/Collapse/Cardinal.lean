/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Cichon.Reflection.Hull
public import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Cardinal parameters in the collapsed ground

For any two visible sets, existence of an injection is preserved and
reflected by the collapse. In particular countability transfers, and
each visible initial ordinal is a cardinal in the collapsed model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

open Cardinal

namespace Hull

variable (s : Hull.{u}) {x y : ZFSet.{u}}

theorem injection_iff (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) :
    HasInjectionIn s.model.carrier (s.π x) (s.π y) ↔ HasInjectionIn Set.univ x y :=
  s.formula (PureFormula.hasInjectionIn 0 1) (envCons x fun _ => y)
    (by rintro (_ | n) <;> [exact hx; exact hy])

theorem countable_iff (hx : x ∈ s.carrier) :
    IsCountableIn s.model.carrier (s.π x) ↔ IsCountableIn Set.univ x := by
  simpa only [IsCountableIn, s.omega] using s.injection_iff hx s.omega_mem

theorem ordinal_iff (hx : x ∈ s.carrier) : (s.π x).IsOrdinal ↔ x.IsOrdinal :=
  s.delta (PureDelta0.isOrdinal 0) (fun _ => x) (fun _ => hx)

theorem cardinal_iff (hx : x ∈ s.carrier) :
    IsCardinalIn s.model.carrier (s.π x) ↔ IsCardinalIn Set.univ x := by
  have hp : PureFormula (fun M (ρ : ℕ → ZFSet.{u}) => IsCardinalIn M (ρ 0)) :=
    (PureDelta0.isOrdinal 0).toPureFormula.and
      (PureFormula.ball 0 (PureFormula.hasInjectionIn 1 0).not)
  exact s.formula hp (fun _ => x) (fun _ => hx)

theorem cardinal {κ : Cardinal.{u}} (hk : κ.ord.toZFSet ∈ s.carrier) :
    IsCardinalIn s.model.carrier (s.π κ.ord.toZFSet) := by
  refine (s.cardinal_iff hk).mpr ⟨ZFSet.isOrdinal_toZFSet _, fun a ha => ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp ha
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, card_ord, Ordinal.card_toZFSet]
  exact (lt_ord.mp ho).not_ge

end Hull

/-- Choose a countable elementary hull containing this parameter. Its
collapse computes the cardinal inside the model, even when the collapsed
ordinal is externally countable. -/
theorem eventually_cardinal (κ : Cardinal.{u}) :
    ∀ᶠ s in hulls, κ.ord.toZFSet ∈ s.carrier ∧
      IsCardinalIn s.model.carrier (s.π κ.ord.toZFSet) := by
  filter_upwards [eventually_mem κ.ord.toZFSet] with s hs using ⟨hs, s.cardinal hs⟩

end TopologyByExample.Forcing.Reflection
