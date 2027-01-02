/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FiniteChoice

/-!
# Internal choice of values on a rectangle

Choice functions on families of nonempty sets give selectors for
definable relations. The fibres of a relation on A × B are bounded
by the power set of B. This proof uses no Replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B R w a b : M.Domain}

/-- A definable subset of B obtained by fixing the first argument. -/
def Fibre (M : MembershipModel.{u}) (B R x F : M.Domain) : Prop :=
  ∀ y, y ∈ F ↔ y ∈ B ∧ M.Edge R x y

derive_membership Fibre

/-- Select a member of each nonempty subset of B in any given family. -/
def SelectsIn (M : MembershipModel.{u}) (B : M.Domain) : Prop :=
  ∀ D, (∀ E ∈ D, E ⊆ B) → (∀ E ∈ D, ∃ x, x ∈ E) →
    ∃ F, M.FunctionOn D F ∧ ∀ E ∈ D, ∀ x, F E x → x ∈ E

theorem SelectsIn.on (h : M.SelectsIn B) (A : M.Domain) : M.SelectsOn A B := by
  apply selectsOn_of_graph
  intro R ht
  let D := M.cut (M.power B) fun F => ∃ x ∈ A, M.Fibre B R x F
  have ed (F) : F ∈ D ↔ F ⊆ B ∧ ∃ x ∈ A, M.Fibre B R x F :=
    mem_cut.trans (and_congr mem_power Iff.rfl)
  have nonempty : ∀ F ∈ D, ∃ y, y ∈ F := by
    intro F hF
    obtain ⟨_, x, hx, e⟩ := (ed F).mp hF
    obtain ⟨y, hy, he⟩ := ht _ hx
    exact ⟨y, (e y).mpr ⟨hy, he⟩⟩
  obtain ⟨G, hG, hs⟩ := h D (fun _ hF => ((ed _).mp hF).1) nonempty
  obtain ⟨g, hg, eg⟩ := hG.graph (b := B)
    (fun F hF y e => ((ed F).mp hF).1 _ (hs _ hF y e))
  have hm := maps_iff.mpr hg
  have hd : M.RelDef fun x y => ∃ F ∈ D, M.Fibre B R x F ∧ M.Edge g F y := by set_definable
  obtain ⟨f, hf, ef⟩ := hd.maps A B (by
    intro x hx
    let F := M.cut B fun y => M.Edge R x y
    have e : M.Fibre B R x F := fun _ => mem_cut
    have hF := (ed F).mpr ⟨fun _ t => (mem_cut.mp t).1, x, hx, e⟩
    obtain ⟨y, hy, hey⟩ := hm.total hF
    exact ⟨y, hy, F, hF, e, hey⟩) (by
    rintro _ _ _ _ _ _ ⟨F, _, e, he⟩ ⟨F', _, e', he'⟩
    have eq : F = F' := ext fun y => (e y).trans (e' y).symm
    subst F'
    exact hm.unique he he')
  refine ⟨f, hf, fun x _ y hxy => ?_⟩
  obtain ⟨_, _, F, hF, e, he⟩ := (ef x y).mp hxy
  exact ((e y).mp (hs F hF y ((eg F hF y).mp (edge_iff.mp he)))).2

theorem Selects.on (h : M.Selects) (A B : M.Domain) : M.SelectsOn A B :=
  SelectsIn.on (B := B) (fun D _ => h D) A

/-- Reindex a selection problem from a countable domain. The empty fibres
outside the image are handled using a single default value when needed. -/
theorem BoundedBy.selectsOn (ha : M.BoundedBy A w) (h : M.SelectsOn w B) : M.SelectsOn A B := by
  apply selectsOn_of_graph
  intro R ht
  by_cases hn : ∃ x, x ∈ A
  · obtain ⟨x, hx⟩ := hn
    obtain ⟨z, hz, _⟩ := ht _ hx
    obtain ⟨e, he⟩ := ha.witness
    have total : ∀ n ∈ w, ∃ y ∈ B, ∀ t, M.Edge e t n → M.Edge R t y := by
      intro n _
      by_cases hi : ∃ t, M.Edge e t n
      · obtain ⟨t, het⟩ := hi
        obtain ⟨y, hy, hry⟩ := ht t (he.1.source het)
        exact ⟨y, hy, fun _ he' => he.unique het he' ▸ hry⟩
      exact ⟨z, hz, fun t he => (hi ⟨t, he⟩).elim⟩
    obtain ⟨g, hg, hs⟩ := h.graph (P := fun n y => ∀ t, M.Edge e t n → M.Edge R t y) total
    have hd : M.RelDef fun t y => ∃ n, M.Edge e t n ∧ M.Edge g n y := by set_definable
    obtain ⟨f, hf, ef⟩ := hd.maps A B (by
      intro t ht
      obtain ⟨n, hn, het⟩ := he.1.total ht
      obtain ⟨y, hy, hgy⟩ := hg.total hn
      exact ⟨y, hy, n, het, hgy⟩) (by
      rintro _ _ _ _ _ _ ⟨n, hn, he₁⟩ ⟨m, hm, he₂⟩
      obtain rfl := he.1.unique hn hm
      exact hg.unique he₁ he₂)
    refine ⟨f, hf, fun t _ y hty => ?_⟩
    obtain ⟨_, _, n, het, hgy⟩ := (ef t y).mp hty
    exact hs n (he.1.target het) y hgy t het
  · have he : M.IsZero A := fun t ht => hn ⟨t, ht⟩
    exact he.picks _ _

end TopologyByExample.Forcing.MembershipModel
