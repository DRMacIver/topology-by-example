/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Structure
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Reading a coded neighborhood basis

The relational conditions for a basis are invariant under an arbitrary labeling
of the points. The conditions on open sets and on their closures use the whole
power set in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X U R : ZFSet.{0}}

/-- The basic neighborhood with index `a` at the point labeled by `x`. -/
def patch (l : G ≃ X) (R a : ZFSet.{0}) (x : G) : Set G :=
  {y | Trip R a (l x).val (l y).val}

/-- A topology described by the indicated pointwise basis. -/
def Presents [TopologicalSpace G] (l : G ≃ X) (U R : ZFSet.{0}) : Prop :=
  ∀ A : Set G, IsOpen A ↔ ∀ x ∈ A, ∃ a ∈ U, patch l R a x ⊆ A

theorem label_surj (l : G ≃ X) {z : ZFSet.{0}} (hz : z ∈ X) :
    ∃ x, (l x).val = z := ⟨l.symm ⟨z, hz⟩, by simp⟩

theorem label_inj (l : G ≃ X) {x y : G} (h : (l x).val = (l y).val) : x = y :=
  l.injective (Subtype.ext h)

theorem BasisData.topology (h : BasisData X U R) (l : G ≃ X) :
    ∃ _ : TopologicalSpace G, Presents l U R := by
  let T : TopologicalSpace G := {
    IsOpen := fun A ↦ ∀ x ∈ A, ∃ a ∈ U, patch l R a x ⊆ A
    isOpen_univ := by
      obtain ⟨a, ha, _⟩ := h.1
      exact fun _ _ ↦ ⟨a, ha, subset_univ _⟩
    isOpen_inter := by
      intro A B hA hB x hx
      obtain ⟨a, ha, ea⟩ := hA x hx.1
      obtain ⟨b, hb, eb⟩ := hB x hx.2
      obtain ⟨c, hc, ec⟩ := h.2.2.1 a ha b hb _ (l x).property
      refine ⟨c, hc, ?_⟩
      intro y hy
      exact (ec _ (l y).property hy).imp (fun v ↦ ea v) (fun v ↦ eb v)
    isOpen_sUnion := by
      intro S hS x hx
      obtain ⟨A, hA, hx⟩ := mem_sUnion.mp hx
      obtain ⟨a, ha, ea⟩ := hS A hA x hx
      exact ⟨a, ha, ea.trans (subset_sUnion_of_mem hA)⟩ }
  exact ⟨T, fun _ ↦ Iff.rfl⟩

variable {l : G ≃ X} [TopologicalSpace G]

theorem BasisData.open_patch (h : BasisData X U R) (hp : Presents l U R)
    {a : ZFSet.{0}} (ha : a ∈ U) (x : G) :
    IsOpen (patch l R a x) ∧ x ∈ patch l R a x := by
  refine ⟨(hp _).mpr ?_, h.2.1 a ha _ (l x).property⟩
  intro y hy
  obtain ⟨b, hb, eb⟩ := h.2.2.2 a ha _ (l x).property _ (l y).property hy
  exact ⟨b, hb, fun z hz ↦ eb _ (l z).property hz⟩

theorem Presents.opens (hp : Presents l U R) (O : ZFSet.{0}) :
    OpenData X U R O ↔ IsOpen {x | (l x).val ∈ O} := by
  rw [hp]
  constructor
  · intro ho x hx
    obtain ⟨a, ha, e⟩ := ho _ (l x).property hx
    exact ⟨a, ha, fun y hy ↦ e _ (l y).property hy⟩
  · intro ho x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    intro h
    obtain ⟨a, ha, e⟩ := ho x h
    refine ⟨a, ha, ?_⟩
    intro y hy
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact fun h ↦ e h

theorem BasisData.closes (h : BasisData X U R) (hp : Presents l U R)
    (O : ZFSet.{0}) (x : G) :
    CloseData X U R O (l x).val ↔ x ∈ closure {y | (l y).val ∈ O} := by
  rw [mem_closure_iff]
  constructor
  · intro hc A hA hx
    obtain ⟨a, ha, e⟩ := (hp A).mp hA x hx
    obtain ⟨z, hz, h1, h2⟩ := hc a ha
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact ⟨z, e h1, h2⟩
  · intro hc a ha
    obtain ⟨ho, hx⟩ := h.open_patch hp ha x
    obtain ⟨y, h1, h2⟩ := hc _ ho hx
    exact ⟨_, (l y).property, h1, h2⟩


theorem BasisData.space (h : BasisData X U R) (hp : Presents l U R) (e : G) :
    SpaceData univ X (l e).val U R ↔ T2Space G ∧ ¬ IsOpen ({e} : Set G) ∧
      ExtremallyDisconnected G := by
  classical
  constructor
  · rintro ⟨hsep, hd, he⟩
    refine ⟨⟨?_⟩, ?_, ⟨?_⟩⟩
    · intro x y hxy
      obtain ⟨a, ha, b, hb, hab⟩ := hsep _ (l x).property _ (l y).property
        (fun eq ↦ hxy (label_inj l eq))
      obtain ⟨oa, xa⟩ := h.open_patch hp ha x
      obtain ⟨ob, yb⟩ := h.open_patch hp hb y
      exact ⟨_, _, oa, ob, xa, yb, Set.disjoint_left.mpr fun z ↦ hab _ (l z).property⟩
    · intro ho
      obtain ⟨a, ha, ea⟩ := (hp _).mp ho e rfl
      obtain ⟨x, hx, ex, hn⟩ := hd a ha
      obtain ⟨x, rfl⟩ := label_surj l hx
      exact hn (congrArg (fun z ↦ (l z).val) (show x = e from ea ex))
    · intro A hA
      let O := ZFSet.range fun x : A ↦ (l x).val
      have eo : {y | (l y).val ∈ O} = A := by
        ext y
        change (l y).val ∈ O ↔ y ∈ A
        unfold O
        rw [ZFSet.mem_range]
        exact ⟨fun ⟨x, hx⟩ ↦ label_inj l hx ▸ x.property, fun hy ↦ ⟨⟨y, hy⟩, rfl⟩⟩
      rw [← eo] at hA ⊢
      refine (hp _).mpr ?_
      intro x hx
      obtain ⟨a, ha, ea⟩ := he O trivial ((hp.opens O).mpr hA) _ (l x).property
        ((h.closes hp O x).mpr hx)
      exact ⟨a, ha, fun y hy ↦ (h.closes hp O y).mp (ea _ (l y).property hy)⟩
  · rintro ⟨ht, hd, he⟩
    refine ⟨?_, ?_, ?_⟩
    · intro x hx y hy
      obtain ⟨x, rfl⟩ := label_surj l hx
      obtain ⟨y, rfl⟩ := label_surj l hy
      intro hn
      obtain ⟨A, B, hA, hB, xa, yb, hab⟩ := t2_separation (show x ≠ y from
        fun eq ↦ hn (congrArg (fun z ↦ (l z).val) eq))
      obtain ⟨a, ha, ea⟩ := (hp A).mp hA x xa
      obtain ⟨b, hb, eb⟩ := (hp B).mp hB y yb
      refine ⟨a, ha, b, hb, ?_⟩
      intro z hz
      obtain ⟨z, rfl⟩ := label_surj l hz
      exact fun za zb ↦ Set.disjoint_left.mp hab (ea za) (eb zb)
    · intro a ha
      obtain ⟨oa, ea⟩ := h.open_patch hp ha e
      by_contra! hn
      apply hd
      have eq : patch l R a e = {e} := Set.Subset.antisymm
        (fun x hx ↦ label_inj l (hn _ (l x).property hx)) (singleton_subset_iff.mpr ea)
      exact eq ▸ oa
    · intro O _ ho x hx
      obtain ⟨x, rfl⟩ := label_surj l hx
      intro cx
      obtain ⟨a, ha, ea⟩ := (hp _).mp (he.open_closure _ ((hp.opens _).mp ho)) x
        ((h.closes hp O x).mp cx)
      refine ⟨a, ha, ?_⟩
      intro y hy
      obtain ⟨y, rfl⟩ := label_surj l hy
      exact fun ey ↦ (h.closes hp O y).mpr (ea ey)

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
