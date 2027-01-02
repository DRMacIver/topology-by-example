/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Schemas

/-!
# Using individual axioms of a model

An operation can require just the entries of the profile it uses.
The assumptions on the displayed lemmas apply even when the membership
relation is ill-founded or the model is nonstandard.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A single entry of the profile as a local instance. -/
class Has (M : MembershipModel.{u}) (a : SetAxiom) : Prop where
  /-- Every sentence of this axiom or schema holds in the model. -/
  holds : M.profile a

theorem Models.has {S : AxiomSystem} (h : M.Models S.theory) (a : SetAxiom)
    (ha : S.uses a) : M.Has a :=
  ⟨(M.models_iff S).mp h |>.1 a ha⟩

theorem Has.of {a : SetAxiom} (h : M.profile a) : M.Has a := ⟨h⟩

theorem profile_extensionality : M.profile .extensionality ↔
    ∀ {a b}, (∀ x, M.mem x a ↔ M.mem x b) → a = b := by
  constructor
  · intro h a b
    have he := h _ rfl (fun _ => a)
    simp only [zfcExtensionality, eval_all, eval_imp, eval_iff, eval_mem, eval_eq,
      cons_zero, cons_succ] at he
    exact he a b
  · rintro h _ rfl ρ
    simp only [zfcExtensionality, eval_all, eval_imp, eval_iff, eval_mem, eval_eq,
      cons_zero, cons_succ]
    exact fun _ _ => h

theorem profile_pairing : M.profile .pairing ↔ ∀ a b, M.Rep (fun x => x = a ∨ x = b) := by
  constructor
  · intro h a b
    have hp := h _ rfl (fun _ => a)
    simp only [zfcPairing, isUPair, eval_all, eval_ex, eval_and, eval_ball, eval_or,
      eval_mem, eval_eq, cons_zero, cons_succ] at hp
    obtain ⟨c, ⟨ha, hb⟩, hc⟩ := hp a b
    exact ⟨c, fun x => ⟨hc x, fun hx =>
      hx.elim (fun e => e.symm ▸ ha) (fun e => e.symm ▸ hb)⟩⟩
  · rintro h _ rfl ρ
    simp only [zfcPairing, isUPair, eval_all, eval_ex, eval_and, eval_ball, eval_or,
      eval_mem, eval_eq, cons_zero, cons_succ]
    intro a b
    obtain ⟨c, hc⟩ := h a b
    exact ⟨c, ⟨(hc a).mpr (.inl rfl), (hc b).mpr (.inr rfl)⟩, fun x => (hc x).mp⟩

theorem profile_union : M.profile .union ↔
    ∀ a, M.Rep (fun x => ∃ y, M.mem y a ∧ M.mem x y) := by
  constructor
  · intro h a
    have hu := h _ rfl (fun _ => a)
    simp only [zfcUnion, eval_all, eval_ex, eval_and, eval_ball, eval_bex, eval_mem,
      cons_zero, cons_succ] at hu
    obtain ⟨b, h₁, h₂⟩ := hu a
    refine ⟨b, fun x => ⟨h₂ x, ?_⟩⟩
    rintro ⟨y, hy, hx⟩
    exact h₁ y hy x hx
  · rintro h _ rfl ρ
    simp only [zfcUnion, eval_all, eval_ex, eval_and, eval_ball, eval_bex, eval_mem,
      cons_zero, cons_succ]
    intro a
    obtain ⟨b, hb⟩ := h a
    exact ⟨b, fun y hy x hx => (hb x).mpr ⟨y, hy, hx⟩, fun x => (hb x).mp⟩

theorem profile_powerset : M.profile .powerset ↔
    ∀ a, M.Rep (fun x => ∀ y, M.mem y x → M.mem y a) := by
  constructor
  · intro h a
    have hp := h _ rfl (fun _ => a)
    simp only [zfcPowerset, subset, eval_all, eval_ex, eval_iff, eval_ball, eval_mem,
      cons_zero, cons_succ] at hp
    exact hp a
  · rintro h _ rfl ρ
    simp only [zfcPowerset, subset, eval_all, eval_ex, eval_iff, eval_ball, eval_mem,
      cons_zero, cons_succ]
    exact h

theorem ext [M.Has .extensionality] {a b} (h : ∀ x, M.mem x a ↔ M.mem x b) : a = b :=
  profile_extensionality.mp Has.holds h

theorem separate [M.Has .separation] (a : M.Domain) {P : M.Domain → Prop} (hd : M.ClassDef P) :
    M.Rep (fun x => M.mem x a ∧ P x) :=
  profile_separation.mp Has.holds a P hd

theorem replace [M.Has .replacement] (a : M.Domain) {R : M.Domain → M.Domain → Prop}
    (hd : M.RelDef R) (hex : ∀ x, M.mem x a → ∃ y, R x y ∧ ∀ z, R x z → z = y) :
    M.Rep (fun y => ∃ x, M.mem x a ∧ R x y) :=
  profile_replacement.mp Has.holds a R hd hex

theorem union_exists [M.Has .union] (a : M.Domain) :
    M.Rep (fun x => ∃ y, M.mem y a ∧ M.mem x y) :=
  profile_union.mp Has.holds a

theorem powerset_exists [M.Has .powerset] (a : M.Domain) :
    M.Rep (fun x => ∀ y, M.mem y x → M.mem y a) :=
  profile_powerset.mp Has.holds a

/-- A definable one-variable operation. -/
def MapDef (M : MembershipModel.{u}) (f : M.Domain → M.Domain) : Prop :=
  M.RelDef fun x y => f x = y

theorem MapDef.id (M : MembershipModel.{u}) : M.MapDef id := RelDef.eq M

theorem MapDef.image [M.Has .replacement] {f : M.Domain → M.Domain} (hf : M.MapDef f)
    (a : M.Domain) : M.Rep (fun y => ∃ x, M.mem x a ∧ f x = y) :=
  replace a hf (fun x _ => ⟨f x, rfl, fun _ h => h.symm⟩)

theorem MapDef.comp {f g : M.Domain → M.Domain} (hf : M.MapDef f) (hg : M.MapDef g) :
    M.MapDef (fun x => f (g x)) := by
  unfold MapDef at *
  refine (hg.exists hf).congr fun x y => ?_
  exact ⟨fun ⟨_, e, t⟩ => (congrArg f e).trans t, fun h => ⟨_, rfl, h⟩⟩

end TopologyByExample.Forcing.MembershipModel
