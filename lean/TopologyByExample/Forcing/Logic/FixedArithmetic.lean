/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationFunctions
public import TopologyByExample.Forcing.Logic.SwitchNaturals

/-!
# Arithmetic unchanged by a transposition

Only the containers for the natural numbers and their subsets need
be fixed. The induction available here is the induction of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

/-- All natural numbers and reals retain their members. -/
structure Arithmetic (s : Switch M) (w : M.Domain) : Prop where
  /-- The natural numbers before changing membership. -/
  natural : M.Naturals w
  /-- Each individual number keeps its members. -/
  numbers : s.FixedOn w
  /-- Every set of numbers keeps its members. -/
  reals : ∀ x, x ⊆ w → s.turn x = x

namespace Arithmetic

variable {w x : M.Domain} {s : Switch M} (h : s.Arithmetic w)

include h

theorem fixed : s.turn w = w := h.reals w fun _ => id

theorem mem : s.model.mem x w ↔ x ∈ w := by rw [s.mem, h.fixed]; rfl

theorem sub : s.model.Included x w ↔ x ⊆ w := by
  constructor
  · intro hx
    have ha : s.turn x ⊆ w := fun _ hy => h.mem.mp (hx _ hy)
    have e := h.reals _ ha
    rw [s.twice] at e
    exact e.symm ▸ ha
  · intro hx y hy
    exact h.mem.mpr (hx y (by rw [s.mem, h.reals x hx] at hy; exact hy))

theorem naturals [M.Has .extensionality] [M.Has .separation] : s.model.Naturals w := by
  simpa only [h.fixed] using h.numbers.naturals h.natural

theorem all {P Q : M.Domain → Prop} (e : ∀ n, n ∈ w → (P n ↔ Q n)) :
    (∀ n, s.model.mem n w → P n) ↔ ∀ n ∈ w, Q n :=
  forall_congr' fun n => by rw [h.mem]; exact imp_congr_right (e n)

theorem ex {P Q : M.Domain → Prop} (e : ∀ n, n ∈ w → (P n ↔ Q n)) :
    (∃ n, s.model.mem n w ∧ P n) ↔ ∃ n ∈ w, Q n :=
  exists_congr fun n => by rw [h.mem]; exact and_congr_right (e n)

theorem lt {i : M.Domain} (hx : x ∈ w) : s.model.mem i x ↔ i ∈ x := by
  rw [s.mem, h.numbers _ hx]
  rfl

theorem real_mem (ha : x ⊆ w) {n : M.Domain} : s.model.mem n x ↔ n ∈ x := by
  rw [s.mem, h.reals _ ha]
  rfl

theorem all_real {P Q : M.Domain → Prop} (ha : x ⊆ w)
    (e : ∀ n, n ∈ x → (P n ↔ Q n)) :
    (∀ n, s.model.mem n x → P n) ↔ ∀ n ∈ x, Q n :=
  forall_congr' fun n => by rw [h.real_mem ha]; exact imp_congr_right (e n)

theorem ex_real {P Q : M.Domain → Prop} (ha : x ⊆ w)
    (e : ∀ n, n ∈ x → (P n ↔ Q n)) :
    (∃ n, s.model.mem n x ∧ P n) ↔ ∃ n ∈ x, Q n :=
  exists_congr fun n => by rw [h.real_mem ha]; exact and_congr_right (e n)

theorem all_sub {P Q : M.Domain → Prop}
    (e : ∀ D, D ⊆ w → (P D ↔ Q D)) :
    (∀ D, s.model.Included D w → P D) ↔ ∀ D, D ⊆ w → Q D :=
  forall_congr' fun D => by rw [h.sub]; exact imp_congr_right (e D)

theorem ex_sub {P Q : M.Domain → Prop}
    (e : ∀ D, D ⊆ w → (P D ↔ Q D)) :
    (∃ D, s.model.Included D w ∧ P D) ↔ ∃ D, D ⊆ w ∧ Q D :=
  exists_congr fun D => by rw [h.sub]; exact and_congr_right (e D)

theorem cofinal {A : M.Domain} (ha : A ⊆ w) :
    Topology.Cofinal s.model w A ↔ Topology.Cofinal M w A :=
  h.all fun _ _ => h.ex_real ha fun _ hx => h.lt (ha _ hx)

theorem exists_naturals [M.Has .extensionality] [M.Has .separation]
    {P Q : M.Domain → Prop} (e : P w ↔ Q w) :
    (∃ n, s.model.Naturals n ∧ P n) ↔ ∃ n, M.Naturals n ∧ Q n := by
  constructor
  · rintro ⟨n, hn, hp⟩
    exact ⟨w, h.natural, e.mp (hn.unique h.naturals ▸ hp)⟩
  rintro ⟨n, hn, hq⟩
  exact ⟨w, h.naturals, e.mpr (hn.unique h.natural ▸ hq)⟩

end Arithmetic

end Switch

end TopologyByExample.Forcing.MembershipModel
