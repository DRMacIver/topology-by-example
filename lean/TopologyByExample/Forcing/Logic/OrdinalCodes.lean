/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalComparison
public import TopologyByExample.Forcing.Logic.Images

/-!
# Coding ordinal embeddings by bounded relations

An embedding of an ordinal in X gives a reflexive order on a subset
of X. The diagonal records the entire image, including an image of
size one. The order determines the ordinal uniquely even when the
ambient membership relation is not well-founded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {X R A B f g i j k x y : M.Domain}

/-- The non-strict order on the image of an injection. -/
def OrdinalCode (M : MembershipModel.{u}) (X A f R : M.Domain) : Prop :=
  M.Ordinal A ∧ M.Injects A X f ∧ ∀ x y, M.Edge R x y ↔
    ∃ i ∈ A, ∃ j ∈ A, M.Edge f i x ∧ M.Edge f j y ∧ (i = j ∨ i ∈ j)

derive_membership OrdinalCode

namespace OrdinalCode

variable [M.Has .pairing] [M.Has .extensionality]

theorem lt (h : M.OrdinalCode X A f R) (hx : M.Edge f i x) (hy : M.Edge f j y)
    (e : i ∈ j) : M.Edge R x y :=
  (h.2.2 _ _).mpr ⟨i, h.2.1.1.source hx, j, h.2.1.1.source hy, hx, hy, .inr e⟩

theorem distinct (h : M.OrdinalCode X A f R) (hx : M.Edge f i x) (hy : M.Edge f j y)
    (e : i ∈ j) : x ≠ y := by
  rintro rfl
  have hne := (h.1.mem (h.2.1.1.source hy)).not_self
  exact hne (h.2.1.unique hx hy ▸ e)

theorem below (h : M.OrdinalCode X A f R) (hy : M.Edge f j y)
    (e : M.Edge R x y) (hne : x ≠ y) : ∃ i ∈ j, M.Edge f i x := by
  obtain ⟨i, _, k, _, hx, hk, hi⟩ := (h.2.2 x y).mp e
  obtain rfl := h.2.1.unique hy hk
  exact ⟨i, hi.resolve_left (fun eq => hne (h.2.1.1.unique (eq ▸ hx) hy)), hx⟩

omit [M.Has .pairing] [M.Has .extensionality] in
theorem diagonal (h : M.OrdinalCode X A f R) : M.Edge R x x ↔ ∃ i ∈ A, M.Edge f i x := by
  constructor
  · intro e
    obtain ⟨i, hi, _, _, he, _⟩ := (h.2.2 x x).mp e
    exact ⟨i, hi, he⟩
  · rintro ⟨i, hi, he⟩
    exact (h.2.2 x x).mpr ⟨i, hi, i, hi, he, he, .inl rfl⟩

variable [M.Has .separation]

/-- Equal image points have equal positions, by internal ordinal induction. -/
theorem position (h : M.OrdinalCode X A f R) (k : M.OrdinalCode X B g R) :
    ∀ i ∈ A, ∀ j x, M.Edge f i x → M.Edge g j x → i = j := by
  apply h.1.induction (P := fun i => ∀ j x, M.Edge f i x → M.Edge g j x → i = j)
  intro i hi ih j x hx hy
  have hj := k.2.1.1.source hy
  apply ext
  intro a
  constructor
  · intro ha
    obtain ⟨z, _, hz⟩ := h.2.1.1.total (h.1.1 _ hi a ha)
    obtain ⟨b, hb, he⟩ := k.below hy (h.lt hz hx ha) (h.distinct hz hx ha)
    exact (ih a ha b z hz he).symm ▸ hb
  · intro ha
    obtain ⟨z, _, hz⟩ := k.2.1.1.total (k.1.1 _ hj a ha)
    obtain ⟨b, hb, he⟩ := h.below hx (k.lt hz hy ha) (k.distinct hz hy ha)
    exact ih b hb a z he hz ▸ hb

theorem subset (h : M.OrdinalCode X A f R) (k : M.OrdinalCode X B g R) : A ⊆ B := by
  intro i hi
  obtain ⟨x, _, he⟩ := h.2.1.1.total hi
  obtain ⟨j, hj, hf⟩ := k.diagonal.mp (h.diagonal.mpr ⟨i, hi, he⟩)
  exact (h.position k _ hi j x he hf).symm ▸ hj

theorem unique (h : M.OrdinalCode X A f R) (k : M.OrdinalCode X B g R) : A = B :=
  eq_of_subsets (h.subset k) (k.subset h)

variable [M.Has .powerset] [M.Has .union]

theorem exists_code (ha : M.Ordinal A) (hf : M.Injects A X f) :
    ∃ R ∈ M.power (M.product X X), M.OrdinalCode X A f R := by
  let rel := fun x y => ∃ i ∈ A, ∃ j ∈ A, M.Edge f i x ∧ M.Edge f j y ∧ (i = j ∨ i ∈ j)
  have hd : M.RelDef rel := by set_definable
  obtain ⟨R, h⟩ := hd.code X X
  refine ⟨R, mem_power.mpr ?_, ha, hf, ?_⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, _, he⟩ := (h p).mp hp
    exact mem_product.mpr ⟨x, hx, y, hy, ordered_iff.mpr he⟩
  · intro x y
    refine h.at_pair.trans ⟨fun k => k.2.2, fun k => ?_⟩
    have ⟨i, _, j, _, hx, hy, _⟩ := k
    exact ⟨hf.1.target hx, hf.1.target hy, k⟩

end OrdinalCode

end TopologyByExample.Forcing.MembershipModel
