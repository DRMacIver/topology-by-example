/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GenericExtension
public import TopologyByExample.Forcing.Logic.Meeting
public import TopologyByExample.Forcing.Logic.TheoryMaps

/-!
# Forcing a named theory

There are two complementary ways of using a forced theory.
Deduction at a condition works without generics. If filters meeting
the language requirements run through every condition, one may
instead check an assertion in every corresponding quotient model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {F : P.Filter}

section

variable {T : ZFFormula → Prop}

theorem ForcesTheory.equivalent (h : S.ForcesTheory p T) (d : Provable T (φ.iff ψ)) :
    S.Forces p φ ↔ S.Forces p ψ :=
  ⟨(h.sound d.forward).mp, (h.sound d.backward).mp⟩

theorem ForcesTheory.equivalent_not (h : S.ForcesTheory p T) (d : Provable T (φ.iff ψ))
    (hc : φ.IsSentence := by rfl) (hk : ψ.IsSentence := by rfl) :
    S.Forces p φ.not ↔ S.Forces p ψ.not := by
  rw [forces_not hc, forces_not hk]
  exact forall_congr' fun _ => forall_congr' fun hq =>
    not_congr ((h.mono hq).equivalent d)

end

variable {T U : AxiomSystem} {a : SetAxiom}

theorem EnoughGenerics.force_iff (h : S.EnoughGenerics) :
    S.force p φ ρ ↔ ∀ F : P.Filter, S.Generic F → F.contains p →
      (S.extension F).eval φ (S.value F ∘ ρ) := by
  constructor
  · exact fun hf _ hg hp => (hg.truth φ ρ).mpr ⟨p, hp, hf⟩
  intro hf
  apply Classical.byContradiction
  intro hn
  obtain ⟨q, hq, hk⟩ := below_not hn
  obtain ⟨F, hF, hg⟩ := h q
  exact ((hg.truth φ ρ).mp (hf F hg (F.upward hF hq))).conflict ⟨q, hF, hk⟩

theorem EnoughGenerics.forces_iff (h : S.EnoughGenerics) :
    S.Forces p φ ↔ ∀ F : P.Filter, S.Generic F → F.contains p →
      (S.extension F).Holds φ :=
  ⟨fun hf _ hg hp => hf.in_extension hg hp,
    fun k _ => h.force_iff.mpr fun F hg hp => k F hg hp _⟩

theorem EnoughGenerics.theory_iff (h : S.EnoughGenerics) (U : ZFFormula → Prop) :
    S.ForcesTheory p U ↔ ∀ F : P.Filter, S.Generic F → F.contains p →
      (S.extension F).Models U :=
  ⟨fun hf _ hg hp => hf.in_extension hg hp,
    fun k φ hφ => h.forces_iff.mpr fun F hg hp => k F hg hp φ hφ⟩

theorem ForcesTheory.implies (h : S.ForcesTheory p T.theory) (k : T.Implies U) :
    S.ForcesTheory p U.theory := h.replay k

theorem ForcesTheory.profile (h : S.ForcesTheory p T.theory) (ha : T.uses a) :
    S.ForcesTheory p a.sentences := fun φ hφ => h φ (.inl ⟨a, ha, hφ⟩)

theorem forces_add : S.ForcesTheory p (T.add a).theory ↔
    S.ForcesTheory p T.theory ∧ S.ForcesTheory p a.sentences := by
  refine ⟨fun h => ⟨h.implies (T.add_extends a).implies, h.profile (.inl rfl)⟩, ?_⟩
  rintro ⟨h, k⟩ φ (⟨b, rfl | hb, hφ⟩ | hφ)
  · exact k φ hφ
  · exact h φ (.inl ⟨b, hb, hφ⟩)
  · exact h φ (.inr hφ)

theorem forces_assuming (hφ : φ.IsSentence) : S.ForcesTheory p (T.assuming φ hφ).theory ↔
    S.ForcesTheory p T.theory ∧ S.Forces p φ := by
  refine ⟨fun h => ⟨h.implies (T.assuming_extends φ hφ).implies, h _ (.inr (.inl rfl))⟩, ?_⟩
  rintro ⟨h, hf⟩ ψ (hψ | rfl | hψ)
  · exact h ψ (.inl hψ)
  · exact hf
  · exact h ψ (.inr hψ)

/-- A forcing witness to necessity of one named axiom. No generic needs to exist. -/
theorem ForcesTheory.needs (h : S.ForcesTheory p (T.drop a).theory)
    (hn : ¬ S.Forces p φ) (d : Provable T.theory φ) : T.Needs φ a :=
  ⟨d, h.not_provable hn⟩

/-- An undecided sentence is already independent of every forced theory. -/
theorem ForcesTheory.undecided (h : S.ForcesTheory p T.theory)
    (hn : ¬ S.Forces p φ) (hk : ¬ S.Forces p (.not φ)) : T.Independent φ :=
  ⟨h.not_provable hn, h.not_provable hk⟩

end NameModel

end TopologyByExample.Forcing
