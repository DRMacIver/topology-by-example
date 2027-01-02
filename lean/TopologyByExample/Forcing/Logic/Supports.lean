/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Completeness

/-!
# Sufficient and necessary named axioms

All statements here are relative to a specified background, including
its unnamed extra sentences. A minimal set of named axioms can depend
on the background and need not be unique. The existence proof is
classical and does not decide theoremhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


/-- List used for finite deletion arguments. -/
def SetAxiom.all : List SetAxiom :=
  [.extensionality, .foundation, .pairing, .union, .powerset, .infinity,
   .omegaInfinity, .separation, .replacement, .collection, .choice, .legacyOrdinalChoice,
   .countableChoice, .countableUnions, .realChoice, .dependentChoice]

theorem SetAxiom.mem_all (a : SetAxiom) : a ∈ SetAxiom.all := by cases a <;> decide

namespace AxiomSystem

/-- U retains the extra sentences of S and uses a subset of its named assumptions. -/
def Fragment (U S : AxiomSystem) : Prop :=
  (∀ a, U.uses a → S.uses a) ∧ U.extra = S.extra

/-- Removing a from the background loses a proof, with no alternate proof left. -/
def Needs (S : AxiomSystem) (p : ZFFormula) (a : SetAxiom) : Prop :=
  Provable S.theory p ∧ ¬ Provable (S.drop a).theory p

/-- A sufficient set of named axioms with no redundant member. -/
def Minimal (S : AxiomSystem) (p : ZFFormula) : Prop :=
  Provable S.theory p ∧ ∀ a, S.uses a → ¬ Provable (S.drop a).theory p

variable {U S : AxiomSystem} {a b : SetAxiom}

theorem Fragment.extends_system (h : U.Fragment S) : S.Extends U := by
  rintro φ (⟨a, ha, hφ⟩ | hφ)
  · exact .inl ⟨a, h.1 _ ha, hφ⟩
  · exact .inr (h.2 ▸ hφ)

theorem Fragment.drop (h : U.Fragment S) (a : SetAxiom) : (U.drop a).Fragment S :=
  ⟨fun _ k => h.1 _ k.2, h.2⟩

theorem Fragment.drop_both (h : U.Fragment S) (a : SetAxiom) :
    (U.drop a).Fragment (S.drop a) := ⟨fun _ k => ⟨k.1, h.1 _ k.2⟩, h.2⟩

theorem Needs.in_every_fragment (h : S.Needs p a) (hu : U.Fragment S)
    (hp : Provable U.theory p) : U.uses a := by
  apply Classical.byContradiction
  intro hn
  apply h.2
  refine hp.mono ?_
  rintro φ (⟨b, hb, hφ⟩ | hφ)
  · exact .inl ⟨b, ⟨fun e => hn (e ▸ hb), hu.1 _ hb⟩, hφ⟩
  · exact .inr (hu.2 ▸ hφ)

theorem needs_iff (h : Provable S.theory p) :
    S.Needs p a ↔ ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models (S.drop a).theory ∧
      ¬ M.profile a ∧ ¬ M.Holds p := by
  constructor
  · intro hs
    obtain ⟨M, he, hm, hn⟩ := countermodel (fun _ => (S.drop a).isSentence) hs.2
    refine ⟨M, he, hm, ?_, hn⟩
    intro ha
    apply hn
    suffices M.Models S.theory from this.sound h
    rintro φ (⟨b, hb, hφ⟩ | hφ)
    · by_cases eq : b = a
      · exact ha φ (eq ▸ hφ)
      · exact hm φ (.inl ⟨b, ⟨eq, hb⟩, hφ⟩)
    · exact hm φ (.inr hφ)
  · rintro ⟨_, _, hm, _, hn⟩
    exact ⟨h, hm.not_provable hn⟩

theorem Needs.instance_used (h : S.Needs p a) {Γ : List ZFFormula}
    (hs : ∀ φ ∈ Γ, S.theory φ) (hp : Provable (fun φ => φ ∈ Γ) p) :
    ∃ φ ∈ Γ, a.sentences φ := by
  obtain ⟨_, _, hm, _, hn⟩ := (needs_iff h.1).mp h
  obtain ⟨φ, hφ, he, _⟩ := necessary_instance a hm hn hs hp
  exact ⟨φ, hφ, he⟩

private theorem prune (h : Provable S.theory p) (L : List SetAxiom) :
    ∃ U : AxiomSystem, U.Fragment S ∧ Provable U.theory p ∧
      ∀ a ∈ L, U.uses a → ¬ Provable (U.drop a).theory p := by
  induction L with
  | nil => exact ⟨S, ⟨fun _ ha => ha, rfl⟩, h, fun _ ha => (List.not_mem_nil ha).elim⟩
  | cons a L ih =>
    obtain ⟨U, hf, hp, he⟩ := ih
    by_cases k : Provable (U.drop a).theory p
    · refine ⟨U.drop a, hf.drop a, k, fun b hL hb hproof => ?_⟩
      have h' : b ∈ L := (List.mem_cons.mp hL).resolve_left hb.1
      have g : (U.drop a).Fragment U := ⟨fun _ e => e.2, rfl⟩
      exact he b h' hb.2 (hproof.mono (g.drop_both b).extends_system)
    · refine ⟨U, hf, hp, fun b hL hb => ?_⟩
      rcases List.mem_cons.mp hL with rfl | hl
      · exact k
      · exact he _ hl hb

theorem minimal_fragment (h : Provable S.theory p) :
    ∃ U : AxiomSystem, U.Fragment S ∧ U.Minimal p := by
  obtain ⟨U, hf, hp, he⟩ := prune h SetAxiom.all
  exact ⟨U, hf, hp, fun a => he a a.mem_all⟩

theorem needs_iff_minimal (h : Provable S.theory p) :
    S.Needs p a ↔ ∀ U : AxiomSystem, U.Fragment S → U.Minimal p → U.uses a := by
  refine ⟨fun k _ hu hp => k.in_every_fragment hu hp.1, fun he => ⟨h, fun e => ?_⟩⟩
  obtain ⟨U, hf, hu⟩ := minimal_fragment e
  have hf' : U.Fragment S := ⟨fun _ k => (hf.1 _ k).2, hf.2⟩
  exact (hf.1 _ (he U hf' hu)).1 rfl

end AxiomSystem

end TopologyByExample.Forcing
