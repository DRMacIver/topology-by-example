/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Diagonal
public import TopologyByExample.Forcing.Logic.Recursion
public import TopologyByExample.Forcing.Logic.NaturalGrowth

/-!
# An injection into each infinite subset of ω

The successor of an index is the first member of the subset
strictly above it. Definable recursion and induction take place
inside the structure and also cover a nonstandard ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w A f i j x y : M.Domain}

/-- A sequence increasing at every successive pair of indices. -/
def Increasing (M : MembershipModel.{u}) (w f : M.Domain) : Prop :=
  ∀ i ∈ w, ∀ j, M.Next i j → ∀ x y, M.Edge f i x → M.Edge f j y → x ∈ y

derive_membership Increasing

omit [M.Has .union] [M.Has .powerset] in
theorem Increasing.strict (h : Increasing M w f) (hw : M.Naturals w)
    (hf : M.Maps w A f) (ha : A ⊆ w)
    (hi : M.Edge f i x) (hj : M.Edge f j y) (hij : i ∈ j) : x ∈ y := by
  refine hw.induction (P := fun k => i ∈ k → ∀ z, M.Edge f k z → x ∈ z)
    (by set_definable) (fun _ hz e => (hz _ e).elim) ?_ j (hf.source hj) hij y hj
  intro k hk ih l hl hil z he
  obtain ⟨t, _, ht⟩ := hf.total hk
  have htz := h k hk l hl t z ht he
  rcases hl.cases hil with rfl | hik
  · exact hf.unique ht hi ▸ htz
  exact hw.transitive (ha _ (hf.target he)) htz _ (ih hik _ ht)

omit [M.Has .union] [M.Has .powerset] in
theorem Increasing.injects (h : Increasing M w f) (hw : M.Naturals w)
    (hf : M.Maps w A f) (ha : A ⊆ w) : M.Injects w A f := by
  refine ⟨hf, ?_⟩
  intro i hi j hj z hz e k
  rcases hw.compare hi hj with a | a | a
  · exact (hw.irrefl (ha _ hz) (h.strict hw hf ha e k a)).elim
  · exact a
  exact (hw.irrefl (ha _ hz) (h.strict hw hf ha k e a)).elim

theorem Cofinal.increasing (h : Cofinal M w A) (hw : M.Naturals w) (ha : A ⊆ w) :
    ∃ f, M.Maps w A f ∧ Increasing M w f := by
  obtain ⟨o, ho, _⟩ := hw.zero
  obtain ⟨x, hx, _⟩ := h o ho
  have ht : ∀ i ∈ w, ∀ x ∈ A, ∃ y ∈ A, FirstAfter M A x y := by
    intro _ _ x hx
    obtain ⟨y, hy⟩ := h.firstAfter hw ha (ha _ hx)
    exact ⟨y, hy.1, hy⟩
  have hu : ∀ i ∈ w, ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A,
      FirstAfter M A x y → FirstAfter M A x z → y = z := by
    intro _ _ _ _ y hy z hz e k
    rcases k.2.2 y hy e.2.1 with rfl | e'
    · rfl
    rcases e.2.2 z hz k.2.1 with rfl | k'
    · rfl
    exact (hw.asymm (ha _ hy) e' k').elim
  obtain ⟨f, hf, _, hs⟩ := hw.recursion hx (fun _ => FirstAfter M A) ht hu
  exact ⟨f, hf, fun i hi j hij a b he hk => (hs i hi j hij a b he hk).2.1⟩

theorem Cofinal.embeds (h : Cofinal M w A) (hw : M.Naturals w) (ha : A ⊆ w) :
    M.BoundedBy w A := by
  obtain ⟨_, hf, hi⟩ := h.increasing hw ha
  exact (hi.injects hw hf ha).bound

end Topology

end TopologyByExample.Forcing.MembershipModel
