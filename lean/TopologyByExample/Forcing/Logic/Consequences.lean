/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Theory

/-!
# Proofs and the axiom systems supporting them

Each Hilbert derivation needs finitely many instances even if the background
has infinitely many schemas or extra hypotheses. Different proofs can use
different lists. No minimality or necessity is implied by such a list.
Countermodels can establish necessity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

variable {T : ZFFormula → Prop} {φ : ZFFormula}

/-- A finite list of nonlogical axioms suffices for each derivation. -/
theorem Provable.finite (h : Provable T φ) :
    ∃ Γ : List ZFFormula, (∀ ψ ∈ Γ, T ψ) ∧ Provable (fun ψ => ψ ∈ Γ) φ := by
  induction h with
  | @ax φ h =>
    exact ⟨[φ], fun ψ hψ => (List.mem_singleton.mp hψ).symm ▸ h,
      .ax (List.mem_singleton.mpr rfl)⟩
  | mp _ _ hp hq =>
    obtain ⟨Γ, hΓ, p⟩ := hp
    obtain ⟨Δ, hΔ, q⟩ := hq
    exact ⟨Γ ++ Δ, fun ψ h => (List.mem_append.mp h).elim (hΓ ψ) (hΔ ψ),
      .mp (p.mono fun _ h => List.mem_append.mpr (.inl h))
        (q.mono fun _ h => List.mem_append.mpr (.inr h))⟩
  | exElim _ ih =>
    obtain ⟨Γ, hΓ, p⟩ := ih
    exact ⟨Γ, hΓ, .exElim p⟩
  | propK φ ψ => exact ⟨[], by simp, .propK φ ψ⟩
  | propS φ ψ χ => exact ⟨[], by simp, .propS φ ψ χ⟩
  | propContra φ ψ => exact ⟨[], by simp, .propContra φ ψ⟩
  | andIntro φ ψ => exact ⟨[], by simp, .andIntro φ ψ⟩
  | andElimL φ ψ => exact ⟨[], by simp, .andElimL φ ψ⟩
  | andElimR φ ψ => exact ⟨[], by simp, .andElimR φ ψ⟩
  | exIntro φ k => exact ⟨[], by simp, .exIntro φ k⟩
  | eqRefl i => exact ⟨[], by simp, .eqRefl i⟩
  | eqSymm i j => exact ⟨[], by simp, .eqSymm i j⟩
  | eqTrans i j k => exact ⟨[], by simp, .eqTrans i j k⟩
  | eqMem i j k l => exact ⟨[], by simp, .eqMem i j k l⟩

namespace AxiomSystem

/-- Independence in the Hilbert calculus. -/
def Independent (S : AxiomSystem) (φ : ZFFormula) : Prop :=
  ¬ Provable S.theory φ ∧ ¬ Provable S.theory (.not φ)

variable {S S' : AxiomSystem}

/-- The structures may have different carriers and different universes. -/
theorem independent_of_models {M : MembershipModel.{u}} {N : MembershipModel.{v}}
    (hm : M.Models S.theory) (hp : M.Holds φ)
    (hn : N.Models S.theory) (hq : ¬ N.Holds φ) : S.Independent φ :=
  ⟨hn.not_provable hq, hp.not_provable_neg hm⟩

theorem Independent.restrict (h : S.Independent φ) (he : S.Extends S') : S'.Independent φ :=
  ⟨fun p => h.1 (p.mono he), fun p => h.2 (p.mono he)⟩

/-- Removing one named assumption preserves every proof whose uses of the
assumption can be derived from the remaining axioms. -/
theorem eliminate (a : SetAxiom) (h : Provable S.theory φ)
    (ha : ∀ ψ, a.sentences ψ → Provable (S.drop a).theory ψ) :
    Provable (S.drop a).theory φ := by
  apply h.cut
  rintro ψ (⟨b, hb, hp⟩ | he)
  · by_cases e : b = a
    · exact ha ψ (e ▸ hp)
    exact .ax (.inl ⟨b, ⟨e, hb⟩, hp⟩)
  exact .ax (.inr he)

/-- A countermodel to φ after omitting an axiom forces every derivation
from the stronger system to invoke at least one instance of that axiom. -/
theorem necessary_instance (a : SetAxiom)
    {M : MembershipModel.{u}} (hm : M.Models (S.drop a).theory) (hn : ¬ M.Holds φ)
    {Γ : List ZFFormula} (hs : ∀ ψ ∈ Γ, S.theory ψ) (hp : Provable (fun ψ => ψ ∈ Γ) φ) :
    ∃ ψ ∈ Γ, a.sentences ψ ∧ ¬ M.Holds ψ := by
  have hbad : ∃ ψ ∈ Γ, ¬ M.Holds ψ := by
    apply Classical.byContradiction
    intro hc
    exact hn (MembershipModel.Models.sound (T := fun ψ => ψ ∈ Γ) (M := M)
      (fun ψ hψ => Classical.byContradiction fun hf => hc ⟨ψ, hψ, hf⟩) hp)
  obtain ⟨ψ, hψ, hf⟩ := hbad
  rcases hs ψ hψ with ⟨b, hb, h'⟩ | he
  · by_cases e : b = a
    · exact ⟨ψ, hψ, e ▸ h', hf⟩
    exact (hf (hm ψ (.inl ⟨b, ⟨e, hb⟩, h'⟩))).elim
  exact (hf (hm ψ (.inr he))).elim

end AxiomSystem

end TopologyByExample.Forcing
