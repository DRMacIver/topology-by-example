/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Expressions
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Change of coordinates inside a model

A relabelling is a definable injection on a specified domain. Its actual
image is the target. The quantifier rules let us keep working with the
original variables. In particular the inverse image of a subset is formed
by separation in the model and requires no choice of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An operation, injective on the given set, with an internal definition. -/
structure Relabel (M : Set ZFSet.{u}) (X : ZFSet.{u}) where
  /-- The set being relabelled. -/
  mem : X ∈ M
  /-- The expression computing each label. -/
  label : ZFSet.{u} → ZFSet.{u}
  /-- A term in the language of the model with parameters. -/
  term : DefTerm M fun ρ ↦ label (ρ 0)
  /-- Distinct points have distinct labels. -/
  inj : ∀ ⦃x⦄, x ∈ X → ∀ ⦃y⦄, y ∈ X → label x = label y → x = y

namespace Relabel

variable {M : Set ZFSet.{u}} {X Y A B x y : ZFSet.{u}} (e : Relabel M X)

/-- The direct image of a set. -/
def image (A : ZFSet.{u}) : ZFSet.{u} := imageOf A e.label

theorem mem_image : y ∈ e.image A ↔ ∃ x ∈ A, y = e.label x := mem_imageOf

theorem maps (hx : x ∈ A) : e.label x ∈ e.image A := e.mem_image.mpr ⟨x, hx, rfl⟩

theorem mono (h : A ⊆ B) : e.image A ⊆ e.image B := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := e.mem_image.mp hy
  exact e.maps (h hx)

theorem label_mem (hx : x ∈ X) (ha : A ⊆ X) : e.label x ∈ e.image A ↔ x ∈ A := by
  refine ⟨fun h ↦ ?_, fun h ↦ e.maps h⟩
  obtain ⟨y, hy, he⟩ := e.mem_image.mp h
  exact (e.inj hx (ha hy) he).symm ▸ hy

theorem label_eq (hx : x ∈ X) (hy : y ∈ X) : e.label x = e.label y ↔ x = y :=
  ⟨e.inj hx hy, congrArg e.label⟩

theorem forall_image {P : ZFSet.{u} → Prop} :
    (∀ y ∈ e.image A, P y) ↔ ∀ x ∈ A, P (e.label x) := by
  refine ⟨fun h x hx ↦ h _ (e.maps hx), fun h y hy ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := e.mem_image.mp hy
  exact h x hx

theorem exists_image {P : ZFSet.{u} → Prop} :
    (∃ y ∈ e.image A, P y) ↔ ∃ x ∈ A, P (e.label x) := by
  refine ⟨fun ⟨y, hy, h⟩ ↦ ?_, fun ⟨x, hx, h⟩ ↦ ⟨_, e.maps hx, h⟩⟩
  obtain ⟨x, hx, rfl⟩ := e.mem_image.mp hy
  exact ⟨x, hx, h⟩

theorem subset_iff (ha : A ⊆ X) (hb : B ⊆ X) : e.image A ⊆ e.image B ↔ A ⊆ B :=
  ⟨fun h _ hx ↦ (e.label_mem (ha hx) hb).mp (h (e.maps hx)), e.mono⟩

theorem image_eq (ha : A ⊆ X) (hb : B ⊆ X) : e.image A = e.image B ↔ A = B := by
  refine ⟨fun h ↦ ?_, congrArg e.image⟩
  ext x
  exact ⟨fun hx ↦ (e.label_mem (ha hx) hb).mp (h ▸ e.maps hx),
    fun hx ↦ (e.label_mem (hb hx) ha).mp (h.symm ▸ e.maps hx)⟩

/-- Restrict the operation to a smaller domain. -/
def restrict (ha : A ∈ M) (hs : A ⊆ X) : Relabel M A where
  mem := ha
  label := e.label
  term := e.term
  inj _ hx _ hy := e.inj (hs hx) (hs hy)

variable [TransitiveZF M]

/-- Use an injection in the model as a change of coordinates. -/
def ofGraph {f : ZFSet.{u}} (hx : X ∈ M) (hf : f ∈ M) (hi : IsInjection X Y f) :
    Relabel M X where
  mem := hx
  label := apply f
  term := by zfdef
  inj _ hx _ hy := hi.apply_inj hx hy

/-- Each bounded set has a copy on a subset of the bound. -/
theorem exists_of_injection (hx : X ∈ M) (h : HasInjectionIn M X Y) :
    ∃ e : Relabel M X, e.image X ⊆ Y := by
  obtain ⟨f, hf, hi⟩ := h
  let e := ofGraph hx hf hi
  refine ⟨e, fun y hy ↦ ?_⟩
  obtain ⟨x, h, rfl⟩ := e.mem_image.mp hy
  exact apply_mem_codomain hi.1 h

theorem image_term {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ e.image (t ρ) :=
  DefTerm.imageOf (F := fun x _ ↦ e.label x) ht e.term

theorem image_mem (ha : A ∈ M) : e.image A ∈ M :=
  (e.image_term (.const ha)).const_mem

/-- Relabel the subsets of the carrier, including those appearing as opens. -/
def power : Relabel M (powersetIn M X) where
  mem := powersetIn_mem e.mem
  label := e.image
  term := e.image_term (.var 0)
  inj _ ha _ hb := (e.image_eq ((mem_powersetIn e.mem).mp ha).2
    ((mem_powersetIn e.mem).mp hb).2).mp

theorem powerset : powersetIn M (e.image X) = e.power.image (powersetIn M X) := by
  ext B
  rw [mem_powersetIn (e.image_mem e.mem), e.power.mem_image]
  constructor
  · rintro ⟨hb, hs⟩
    let A := ZFSet.sep (fun x ↦ e.label x ∈ B) X
    have ha : A ∈ M := sep_mem_of_definable
      (P := fun x ↦ e.label x ∈ B) (.mem' e.term (.const hb)) e.mem
    refine ⟨A, (mem_powersetIn e.mem).mpr ⟨ha, ZFSet.sep_subset⟩, ?_⟩
    ext y
    rw [show e.power.label A = e.image A from rfl, e.mem_image]
    constructor
    · intro hy
      obtain ⟨x, hx, rfl⟩ := e.mem_image.mp (hs hy)
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hy⟩, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact (ZFSet.mem_sep.mp hx).2
  · rintro ⟨A, ha, rfl⟩
    obtain ⟨hm, hs⟩ := (mem_powersetIn e.mem).mp ha
    exact ⟨e.image_mem hm, e.mono hs⟩

theorem bijection : HasBijectionIn M X (e.image X) := by
  have hd : Definable2 M (fun x y ↦ y = e.label x) := .eq' (.var 1) e.term
  obtain ⟨f, hf, h, he⟩ := exists_graph_of_definable e.mem (e.image_mem e.mem) hd
    (fun x hx ↦ ⟨_, e.maps hx, rfl⟩) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  refine ⟨f, hf, isInjection_of_apply_inj h ?_, h, ?_⟩
  · intro x hx y hy hh
    rw [he x hx, he y hy] at hh
    exact e.inj hx hy hh
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := e.mem_image.mp hy
    exact ⟨x, hx, he x hx ▸ pair_apply_mem (isFunction_of_isFunc h) (dom_eq_of_isFunc h ▸ hx)⟩

theorem injection (hy : Y ∈ M) :
    HasInjectionIn M (e.image X) Y ↔ HasInjectionIn M X Y := by
  have hm := e.image_mem e.mem
  obtain ⟨f, hf, hi, _⟩ := e.bijection
  obtain ⟨g, hg, hj, _⟩ := hasBijectionIn_symm e.mem hm e.bijection
  exact ⟨hasInjectionIn_trans e.mem hm hy ⟨f, hf, hi⟩,
    hasInjectionIn_trans hm e.mem hy ⟨g, hg, hj⟩⟩

theorem countable : IsCountableIn M (e.image X) ↔ IsCountableIn M X :=
  e.injection omega_mem

theorem finite : IsFiniteIn M (e.image X) ↔ IsFiniteIn M X := by
  have hm := e.image_mem e.mem
  refine exists_congr fun n ↦ ?_
  have hn := trans (omega_mem (M := M)) (zfNat_mem_omega n)
  exact ⟨fun h ↦ hasBijectionIn_trans hn hm e.mem h (hasBijectionIn_symm e.mem hm e.bijection),
    fun h ↦ hasBijectionIn_trans hn e.mem hm h e.bijection⟩

end Relabel

end TopologyByExample.Forcing
