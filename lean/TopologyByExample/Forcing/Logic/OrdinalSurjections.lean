/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalComparison
public import TopologyByExample.Forcing.Logic.SelectorsOnSets

/-!
# Enumerating internal sets by ordinals

The ordinal used in the original ZFC axiom is just a transitive set of
transitive sets. Keep that reading separate from the well-ordered version.
The latter supplies choice functions by first occurrences, even in models
with cycles elsewhere in the membership relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- A transitive set of transitive sets, as in the legacy Choice sentence. -/
def WeakOrdinal (M : MembershipModel.{u}) (A : M.Domain) : Prop :=
  M.TransitiveSet A ∧ ∀ i ∈ A, M.TransitiveSet i

derive_membership WeakOrdinal

/-- A function from A to X hitting every member of X. -/
def Onto (M : MembershipModel.{u}) (A X f : M.Domain) : Prop :=
  M.Maps A X f ∧ ∀ x ∈ X, ∃ i ∈ A, M.Edge f i x

derive_membership Onto

/-- X is an image of an ordinal, with the empty ordinal allowed. -/
def WellOrderable (M : MembershipModel.{u}) (X : M.Domain) : Prop :=
  ∃ A, M.Ordinal A ∧ ∃ f, M.Onto A X f

derive_membership WellOrderable

/-- Every set is the image of an internally well-ordered ordinal. -/
def OrdinalChoice (M : MembershipModel.{u}) : Prop :=
  ∀ X, M.WellOrderable X

derive_membership OrdinalChoice

theorem holds_ordinalChoice :
    M.Holds zfcChoice ↔ ∀ X, ∃ A, M.WeakOrdinal A ∧ ∃ f, M.Onto A X f := by
  obtain ⟨d⟩ := M.nonempty
  rw [M.holds_iff (φ := zfcChoice) rfl (fun _ => d)]
  simp only [zfcChoice, isOrdinal, isTransitive, subset, eval_all, eval_ex,
    eval_and, eval_ball, eval_bex, eval_mem, cons_zero, cons_succ]
  rfl

theorem OrdinalChoice.legacy (h : M.OrdinalChoice) : M.Holds zfcChoice := by
  apply holds_ordinalChoice.mpr
  intro X
  obtain ⟨A, ha, he⟩ := h X
  exact ⟨A, ⟨ha.1, fun _ hi => (ha.2.1 _ hi).1⟩, he⟩

theorem ordinalChoice_of_legacy [M.Has .extensionality] [M.Has .separation] [M.Has .foundation]
    (h : M.Holds zfcChoice) : M.OrdinalChoice := by
  intro X
  obtain ⟨A, ha, he⟩ := holds_ordinalChoice.mp h X
  exact ⟨A, ordinal_of_foundation ha.1 ha.2, he⟩

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem WellOrderable.selectsIn {X : M.Domain} (h : M.WellOrderable X) : M.SelectsIn X := by
  intro D hs he
  obtain ⟨A, ha, f, hf, onto⟩ := h
  let first := fun (E x : M.Domain) => ∃ i ∈ A, M.Edge f i x ∧ x ∈ E ∧
    ∀ j ∈ i, ∀ y, M.Edge f j y → y ∉ E
  have hd : M.RelDef first := by set_definable
  obtain ⟨g, hg, eg⟩ := hd.maps D X (by
    intro E hE
    let I := M.cut A fun i => ∃ x ∈ E, M.Edge f i x
    have spec (i) : i ∈ I ↔ i ∈ A ∧ ∃ x ∈ E, M.Edge f i x := mem_cut
    obtain ⟨x, hx⟩ := he E hE
    obtain ⟨i, hi, ei⟩ := onto x (hs _ hE _ hx)
    obtain ⟨j, hj, hn⟩ := ha.2.2.2 I (fun _ e => ((spec _).mp e).1)
      ⟨i, (spec i).mpr ⟨hi, x, hx, ei⟩⟩
    obtain ⟨hj', y, hy, ey⟩ := (spec _).mp hj
    exact ⟨y, hf.target ey, j, hj', ey, hy, fun k hk z ez hz =>
      hn k ((spec k).mpr ⟨hf.source ez, z, hz, ez⟩) hk⟩) (by
    rintro _ _ _ _ _ _ ⟨i, hi, ei, hx, ni⟩ ⟨j, hj, ej, hy, nj⟩
    rcases ha.2.2.1 i hi j hj with e | rfl | e
    · exact (nj _ e _ ei hx).elim
    · exact hf.unique ei ej
    · exact (ni _ e _ ej hy).elim)
  refine ⟨_, hg.functionOn, fun E _ x e => ?_⟩
  obtain ⟨_, _, _, _, _, hx, _⟩ := (eg E x).mp e
  exact hx

theorem OrdinalChoice.choice (h : M.OrdinalChoice) : M.Holds choiceFunctions := by
  apply M.profile_choice.mp
  apply choice_of_selects
  intro D
  exact (WellOrderable.selectsIn (h (M.sUnion D))) D
    fun E he x hx => mem_sUnion.mpr ⟨E, he, hx⟩

end TopologyByExample.Forcing.MembershipModel
