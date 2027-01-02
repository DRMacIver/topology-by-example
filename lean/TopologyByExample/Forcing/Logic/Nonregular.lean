/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SwitchSizes
public import TopologyByExample.Forcing.Logic.OmegaInfinity
public import TopologyByExample.Forcing.Logic.Consequences
public import TopologyByExample.Forcing.Logic.Ordinals
public import TopologyByExample.Forcing.Logic.Transposition

/-!
# Dropping Foundation without changing the choice profile

Swap two containers well away from the natural numbers and their
subsets. The first becomes its own singleton. The new model agrees
with the original model on every named axiom in the fragment with
inductive Infinity and choice functions. This construction applies
to nonstandard models and does not require Choice or Replacement in
the original model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A pair of structures with the same axioms except for Foundation
and the ordinal-surjection test for Choice. In particular this compares
negative as well as positive answers about the choice principles. -/
def Agrees (M N : MembershipModel.{u}) : Prop :=
  ∀ a : SetAxiom, a ≠ .foundation → a ≠ .legacyOrdinalChoice →
    (M.profile a ↔ N.profile a)

namespace Switch

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] [M.Has .infinity] (s : Switch M) {w : M.Domain}

theorem agrees (hw : M.Naturals w) (hn : s.FixedOn w)
    (hr : ∀ r, M.Real w r → s.turn r = r) : s.model.Agrees M := by
  have hi : s.model.profile .infinity := profile_infinity.mpr ⟨_, (hn.naturals hw).toInductive⟩
  intro a hf hc
  cases a with
  | foundation => exact (hf rfl).elim
  | omegaInfinity => exact iff_of_true (omega_of_infinity hi) (omega_of_infinity Has.holds)
  | legacyOrdinalChoice => exact (hc rfl).elim
  | extensionality | pairing | union | powerset => exact iff_of_true Has.holds Has.holds
  | infinity => exact iff_of_true hi Has.holds
  | separation => exact s.separation_iff
  | replacement => exact s.replacement_iff
  | collection => exact s.collection_iff
  | choice => exact s.choice_iff
  | countableChoice => exact hn.countable_iff hw
  | countableUnions => exact hn.countableUnions_iff hw
  | realChoice => exact hn.realChoice_iff hw hr
  | dependentChoice => exact hn.dependent_iff hw

end Switch

/-- No singleton of a nonempty set is a natural number. -/
theorem Naturals.single_not_mem [M.Has .pairing] [M.Has .separation] [M.Has .extensionality]
    {w e a b : M.Domain} (hw : M.Naturals w) (he : M.IsZero e) (h : M.mem b a) :
    ¬ M.mem (M.single a) w := by
  intro hs
  rcases hw.zero_or_mem he hs with r | r
  · have ha := (mem_single a a).mpr rfl
    rw [r] at ha
    exact he a ha
  · obtain rfl := (mem_single a e).mp r
    exact he b h

/-- Sufficient conditions for changing Foundation while preserving
arithmetic and all strict ordinals. -/
structure Switch.Nonregular (s : Switch M) (w : M.Domain) : Prop where
  /-- The chosen copy of the natural numbers. -/
  natural : M.Naturals w
  /-- Each number keeps its members. -/
  numbers : s.FixedOn w
  /-- Every set of numbers keeps its members. -/
  reals : ∀ r, M.Real w r → s.turn r = r
  /-- The changed structure contains a self-singleton. -/
  self : ∃ x, ∀ y, s.model.mem y x ↔ y = x
  /-- No original ordinal was moved. -/
  old_fixed : ∀ {x}, M.Ordinal x → s.turn x = x
  /-- No changed column became an ordinal. -/
  new_fixed : ∀ {x}, s.model.Ordinal x → s.turn x = x

theorem Switch.Nonregular.no_foundation {s : Switch M} {w : M.Domain} (h : s.Nonregular w) :
    ¬ s.model.Holds zfcFoundation := by
  obtain ⟨_, hx⟩ := h.self
  exact (self_singleton hx).1

/-- Pairing and Separation already suffice to construct the switch
once the least inductive set exists. -/
theorem Naturals.nonregular [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]
    {w : M.Domain} (hw : M.Naturals w) : ∃ s : Switch M, s.Nonregular w := by
  obtain ⟨e, hew, he⟩ := hw.zero
  let a := M.single (M.single e)
  let b := M.single a
  let c := M.single b
  have ha : ¬ M.mem a w := hw.single_not_mem he ((mem_single e e).mpr rfl)
  have hb : ¬ M.mem b w := hw.single_not_mem he ((mem_single _ _).mpr rfl)
  have hc : ¬ M.mem c w := hw.single_not_mem he ((mem_single _ _).mpr rfl)
  let t : Transposition M := ⟨b, c⟩
  let s := t.asSwitch
  have hn : s.FixedOn w := fun _ hx =>
    t.fixed (fun eq => hb (by rw [eq] at hx; exact hx))
      (fun eq => hc (by rw [eq] at hx; exact hx))
  have hr : ∀ r, M.Real w r → s.turn r = r := by
    intro r h
    apply t.fixed
    · rintro rfl
      exact ha (h _ ((mem_single _ _).mpr rfl))
    · rintro rfl
      exact hb (h _ ((mem_single _ _).mpr rfl))
  have hone : M.mem (M.single e) w := by
    apply hw.toInductive.mem_next hew
    intro z
    exact (mem_single e z).trans ⟨Or.inl, fun h => h.elim id (fun hz => (he z hz).elim)⟩
  have har : M.Real w a := by
    intro z hz
    rw [(mem_single _ _).mp hz]
    exact hone
  have no : ¬ M.mem (M.single e) b := fun h => ha ((mem_single _ _).mp h ▸ hone)
  have self (x) : s.model.mem x b ↔ x = b := by
    change M.mem x (t.turn t.left) ↔ _
    rw [t.turn_left]
    exact mem_single _ _
  refine ⟨s, hw, hn, hr, ⟨b, self⟩, ?_, ?_⟩
  · have bad : ¬ M.Ordinal b :=
      fun ho => no (ho.1 a ((mem_single _ _).mpr rfl) _ ((mem_single _ _).mpr rfl))
    intro x hx
    apply t.fixed
    · exact fun eq => bad (show M.Ordinal t.left from eq ▸ hx)
    · intro eq
      have hc' : M.Ordinal t.right := eq ▸ hx
      exact bad (hc'.mem ((mem_single _ _).mpr rfl))
  · intro x hx
    apply t.fixed
    · intro eq
      have h : s.model.Ordinal t.left := eq ▸ hx
      exact h.not_self ((self _).mpr rfl)
    · intro eq
      have h : s.model.Ordinal t.right := eq ▸ hx
      have mem (y) : s.model.mem y c ↔ M.mem y b := by
        change M.mem y (t.turn t.right) ↔ _
        rw [t.turn_right]
      apply no
      apply (mem _).mp
      apply h.1 a ((mem _).mpr ((mem_single _ _).mpr rfl))
      rw [s.mem, hr a har]
      exact (mem_single _ _).mpr rfl

/-- The operation needs only the Zermelo axioms with inductive Infinity,
without Foundation or Choice. It preserves Replacement and Collection
when either holds. -/
theorem exists_self_singleton (M : MembershipModel.{u}) [M.Has .extensionality]
    [M.Has .pairing] [M.Has .union] [M.Has .powerset] [M.Has .infinity] [M.Has .separation] :
    ∃ N : MembershipModel.{u}, N.Agrees M ∧ ¬ N.Holds zfcFoundation ∧
      ∃ x, ∀ y, N.mem y x ↔ y = x := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨s, h⟩ := hw.nonregular
  exact ⟨s.model, s.agrees hw h.numbers h.reals, h.no_foundation, h.self⟩

theorem Agrees.models {N : MembershipModel.{u}} (h : N.Agrees M)
    {S : AxiomSystem} (hm : M.Models S.theory)
    (hf : ¬ S.uses .foundation)
    (hc : ¬ S.uses .legacyOrdinalChoice) (he : N.Models S.extra) : N.Models S.theory := by
  refine (N.models_iff S).mpr ⟨fun a ha => ?_, he⟩
  have hu := (M.models_iff S).mp hm |>.1 a ha
  exact (h a (fun e => hf (e ▸ ha))
    (fun e => hc (e ▸ ha))).mpr hu

theorem Agrees.withoutFoundation {N : MembershipModel.{u}} (h : N.Agrees M)
    (hm : M.Models AxiomSystem.zfWithoutFoundation.theory) :
    N.Models AxiomSystem.zfWithoutFoundation.theory :=
  h.models hm id id (fun _ hf => hf.elim)

/-- Any model of the Foundation-free presentation of ZF gives a model
of that same presentation with a self-singleton. -/
theorem Models.withoutFoundation (hm : M.Models AxiomSystem.zfWithoutFoundation.theory) :
    ∃ N : MembershipModel.{u}, N.Models AxiomSystem.zfWithoutFoundation.theory ∧
      N.Agrees M ∧ ¬ N.Holds zfcFoundation := by
  have := hm.has .extensionality trivial
  have := hm.has .pairing trivial
  have := hm.has .union trivial
  have := hm.has .powerset trivial
  have := hm.has .infinity trivial
  have := hm.has .separation trivial
  obtain ⟨N, hn, hf, _⟩ := exists_self_singleton M
  exact ⟨N, hn.withoutFoundation hm, hn, hf⟩

end TopologyByExample.Forcing.MembershipModel
