/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.4: countable extensional set models are isomorphic to countable transitive sets

Corollary 16.4 says that a countable extensional set model is isomorphic to a countable transitive set.
Here the set model is a countable set `M` of the set level with its membership relation, extensional in
the sense of `Halbeisen.IsExtensionalSetModel`, and the transitive set is a countable `N` with
`Halbeisen.IsomorphicSetModels M N`. The book obtains it from Mostowski's Collapsing Theorem 16.3. That
theorem is not imported here (its own file is not yet proved), so the collapsing map is built directly in
this file, by well-founded recursion on the membership relation of `M`, following the same construction.
"Countable" is `M.card ≤ ℵ₀`.

The book's hypotheses that the ambient model satisfies ZFC and that the finite fragment ZFC* contains the
Axiom of Extensionality, with `M` a model of ZFC*, enter the proof only through the extensionality of `M`.
The statement therefore takes extensionality of `M` as its hypothesis (a reading choice, following the
book's proof). The ambient universe is the set level itself, so `N` lies in it automatically.

Not formalized (deferred meta claims, the class given in brackets): that `M` satisfies a finite fragment
ZFC* of ZFC, and that the isomorphic transitive set `N` satisfies ZFC* (the satisfaction relation of
finite fragments of ZFC, `DEFERRED_META`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The membership relation on the members of a set `M`. -/
private def collapseRel (M : ZFSet.{u}) : ↥M → ↥M → Prop :=
  fun a b => (a : ZFSet.{u}) ∈ (b : ZFSet.{u})

private theorem collapseRel_wf (M : ZFSet.{u}) : WellFounded (collapseRel M) :=
  InvImage.wf (fun a : ↥M => (a : ZFSet.{u})) ZFSet.mem_wf

/-- The collapsing map on the members of `M`: the image of `a` is the set of the images of the members
of `M` that lie in `a`, defined by well-founded recursion along membership. -/
private noncomputable def collapseMap (M : ZFSet.{u}) : ↥M → ZFSet.{u} :=
  WellFounded.fix (collapseRel_wf M) fun a IH =>
    ZFSet.range (fun b : {b : ↥M // collapseRel M b a} => IH b.1 b.2)

/-- The image `N` of the collapsing map. -/
private noncomputable def collapseSet (M : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun a : ↥M => collapseMap M a)

private theorem mem_collapseMap {M : ZFSet.{u}} (a : ↥M) (z : ZFSet.{u}) :
    z ∈ collapseMap M a ↔ ∃ b : ↥M, (b : ZFSet.{u}) ∈ (a : ZFSet.{u}) ∧ collapseMap M b = z := by
  rw [collapseMap, WellFounded.fix_eq, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨b, hb⟩, rfl⟩
    exact ⟨b, hb, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    exact ⟨⟨b, hb⟩, rfl⟩

private theorem mem_collapseSet {M : ZFSet.{u}} (z : ZFSet.{u}) :
    z ∈ collapseSet M ↔ ∃ a : ↥M, collapseMap M a = z := by
  unfold collapseSet
  exact ZFSet.mem_range

private theorem collapseMap_injective {M : ZFSet.{u}} (hM : IsExtensionalSetModel M) :
    ∀ a b : ↥M, collapseMap M a = collapseMap M b → a = b := by
  intro a
  refine WellFounded.induction
    (C := fun a : ↥M => ∀ b : ↥M, collapseMap M a = collapseMap M b → a = b)
    (collapseRel_wf M) a ?_
  intro a ih b hab
  apply Subtype.ext
  apply (hM a.1 a.2 b.1 b.2).2
  intro z hz
  constructor
  · intro hza
    have hmem : collapseMap M ⟨z, hz⟩ ∈ collapseMap M b := by
      rw [← hab]
      exact (mem_collapseMap a _).2 ⟨⟨z, hz⟩, hza, rfl⟩
    obtain ⟨d, hdb, hd⟩ := (mem_collapseMap b _).1 hmem
    have hzd : z = d.1 := congrArg Subtype.val (ih ⟨z, hz⟩ hza d hd.symm)
    rw [hzd]
    exact hdb
  · intro hzb
    have hmem : collapseMap M ⟨z, hz⟩ ∈ collapseMap M a := by
      rw [hab]
      exact (mem_collapseMap b _).2 ⟨⟨z, hz⟩, hzb, rfl⟩
    obtain ⟨d, hda, hd⟩ := (mem_collapseMap a _).1 hmem
    have hdz : d.1 = z := congrArg Subtype.val (ih d hda ⟨z, hz⟩ hd)
    rw [← hdz]
    exact hda

/-- Halbeisen 16.4. A countable extensional set model `M` is isomorphic to a countable transitive set
`N`. -/
theorem exists_countable_transitive_isomorphic_of_extensional (M : ZFSet.{u})
    (hM : IsExtensionalSetModel M) (hcount : M.card ≤ Cardinal.aleph0) :
    ∃ N : ZFSet.{u}, N.IsTransitive ∧ N.card ≤ Cardinal.aleph0 ∧ IsomorphicSetModels M N := by
  have hcountSet : (M : Set ZFSet.{u}).Countable := (card_le_aleph0_iff_countable M).1 hcount
  have : Countable ↥M := hcountSet.to_subtype
  have hset : ((collapseSet M : ZFSet.{u}) : Set ZFSet.{u}) = Set.range (fun a : ↥M => collapseMap M a) := by
    ext z
    rw [Set.mem_range, ← mem_collapseSet]
    rfl
  refine ⟨collapseSet M, ?_, ?_, ?_⟩
  · intro y hy z hz
    obtain ⟨a, rfl⟩ := (mem_collapseSet y).1 hy
    obtain ⟨b, _, rfl⟩ := (mem_collapseMap a z).1 hz
    exact (mem_collapseSet _).2 ⟨b, rfl⟩
  · rw [card_le_aleph0_iff_countable, hset]
    exact Set.countable_range _
  · have hinj : Function.Injective
        (fun a : ↥M => (⟨collapseMap M a, (mem_collapseSet _).2 ⟨a, rfl⟩⟩ :
          ↥(collapseSet M))) := by
      intro a b h
      exact collapseMap_injective hM a b (congrArg Subtype.val h)
    have hsurj : Function.Surjective
        (fun a : ↥M => (⟨collapseMap M a, (mem_collapseSet _).2 ⟨a, rfl⟩⟩ :
          ↥(collapseSet M))) := by
      rintro ⟨z, hz⟩
      obtain ⟨a, ha⟩ := (mem_collapseSet z).1 hz
      exact ⟨a, Subtype.ext ha⟩
    refine ⟨Equiv.ofBijective _ ⟨hinj, hsurj⟩, ?_⟩
    intro x y
    constructor
    · intro hyx
      exact (mem_collapseMap x _).2 ⟨y, hyx, rfl⟩
    · intro h
      obtain ⟨b, hbx, hb⟩ := (mem_collapseMap x _).1 h
      have hby : b = y := collapseMap_injective hM b y hb
      rw [← hby]
      exact hbx

end Halbeisen
