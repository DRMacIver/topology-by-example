/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcedSeparation

/-!
# Bounding the names for subsets

Intersecting with the given name yields a representative having
no new children. A bound for names made from the original children
therefore suffices for Power Set. Only Extensionality and cuts are
used in this reduction.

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

variable {a b : S.Name}

/-- Forced inclusion under all strengthenings. -/
def Included (S : NameModel P) (p : P.Condition) (a b : S.Name) : Prop :=
  ∀ q, P.le q p → ∀ x, S.mem q x a → S.mem q x b

theorem force_subset (i j : Nat) :
    S.force p (subset i j) ρ ↔ S.Included p (ρ i) (ρ j) :=
  force_ball i

theorem Forces.ext (h : S.Forces p zfcExtensionality)
    (he : ∀ q, P.le q p → ∀ x, S.mem q x a ↔ S.mem q x b) : S.eq p a b := by
  have k := force_all.mp (force_all.mp (h (fun _ => a)) a) b
  exact k.mp (force_all.mpr fun x => force_iff.mpr fun q hq => he q hq x)

namespace Presentation

variable {A : S.Presentation}

/-- A single bounding name contains all admitted names with no new children. -/
def BoundsSubsets (A : S.Presentation) : Prop :=
  ∀ a, ∃ b, ∀ y, (∀ z, A.Child z y → A.Child z a) → ∀ p, S.mem p y b

/-- Thin a name without changing its value under the given condition. -/
theorem Cuts.nice_name (h : A.Cuts) (he : S.Forces p zfcExtensionality)
    (hs : S.Included p b a) : ∃ y, (∀ z, A.Child z y → A.Child z a) ∧ S.eq p b y := by
  obtain ⟨y, hy⟩ := h a (.mem 0 1) (fun _ => b)
  refine ⟨y, fun _ => hy.child, he.ext fun q hq x => ?_⟩
  exact ⟨fun hx => hy.mem.mpr ⟨hs q hq x hx, hx⟩, fun hx => (hy.mem.mp hx).2⟩

theorem BoundsSubsets.forces (hb : A.BoundsSubsets) (hc : A.Cuts)
    (he : S.Forces p zfcExtensionality) : S.Forces p zfcPowerset := by
  intro ρ
  refine force_all.mpr fun a => ?_
  obtain ⟨b, h⟩ := hb a
  obtain ⟨c, hcut⟩ := hc b (.subset 0 1) (fun _ => a)
  refine force.ex_intro (x := c) (force_all.mpr fun y => force_iff.mpr fun q hq => ?_)
  refine Iff.trans hcut.mem (Iff.trans ?_ (force_subset _ _).symm)
  constructor
  · exact fun hx => (force_subset _ _).mp hx.2
  intro hs
  obtain ⟨t, ht, het⟩ := hc.nice_name (he.mono hq) (a := a) (b := y) hs
  exact ⟨(h t ht q).left het.symm, (force_subset _ _).mpr hs⟩

end Presentation

end NameModel

end TopologyByExample.Forcing
