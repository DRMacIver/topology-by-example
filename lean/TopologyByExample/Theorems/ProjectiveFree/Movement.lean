/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.PairControl
public import TopologyByExample.Theorems.ProjectiveTree.Realization

/-!
# Continuous maps on arbitrary subspaces

A pair in the graph of a continuous map cannot have high entries
which already differ in an early bit. Otherwise extend its second
entry to a different node of the same colour and apply pair
reflection to the open complement of the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

variable {S : Set D.Space} {f : S → D.Space}

/-- At each coordinate, a disagreement between a point and its image
forces one of them to lie below a fixed level. -/
theorem disagreement_bound (ht : ReflectsPairs D.tree) (hf : Continuous f)
    (i : OmegaOne) : ∃ a, ∀ x : S, a ≤ D.tree.height x.val →
      a ≤ D.tree.height (f x) → D.code x.val i = D.code (f x) i := by
  have ho : IsOpen {p : S × D.Space | f p.1 ≠ p.2} :=
    isOpen_ne_fun (hf.comp continuous_fst) continuous_snd
  obtain ⟨U,hu,he⟩ := (IsInducing.subtypeVal.prodMap IsInducing.id).isOpen_iff.mp ho
  have hU (x : S) (y : D.Space) : (x.val,y) ∈ U ↔ f x ≠ y :=
    Set.ext_iff.mp he (x,y)
  obtain ⟨b,J,-,hb⟩ := pair_control ht i (fun _ : Unit ↦ U) (fun _ ↦ hu)
  refine ⟨max b (Order.succ i),fun x hx hy ↦ by_contra fun hn ↦ ?_⟩
  have bx := (le_max_left _ _).trans hx
  have by' := (le_max_left _ _).trans hy
  have hi := (Order.lt_succ i).trans_le ((le_max_right _ _).trans hy)
  obtain ⟨c,hc,hp⟩ := D.colours (D.colour (f x)) (Order.succ (D.tree.height (f x)))
  have hlt := (Order.lt_succ _).trans_le hc
  obtain ⟨z,hz,hz'⟩ := D.tree.normal (f x) c hlt.le
  have ne : f x ≠ z :=
    fun h ↦ (hlt.trans_eq hz.symm).ne (congrArg D.tree.height h)
  have hn' : D.code x.val i ≠ D.code z i := fun h ↦ hn (h.trans (D.bit_prefix hz' hi))
  obtain ⟨_,-,hs⟩ := hb x.val z bx (by'.trans hz'.1) hn'
    (mem_iUnion.mpr ⟨(),(hU x z).mpr ne⟩)
  have he' : D.colour z = D.colour (f x) := (congrArg D.paint hz).trans hp
  exact (hU x (f x)).mp (hs x.val (f x) (D.tree.prefix_refl _) hz' bx by' rfl he'.symm) rfl

/-- The images of all points moved at one bit form a countable set. -/
theorem countable_at_bit (ht : ReflectsPairs D.tree) (hf : Continuous f)
    (i : OmegaOne) : (f '' {x : S | D.code x.val i ≠ D.code (f x) i}).Countable := by
  obtain ⟨a,ha⟩ := disagreement_bound ht hf i
  have hc : {x : D.Space | D.tree.height x ≤ a}.Countable :=
    (SouslinDowker.ofBinary D.tree).countable_below a
  have hl : {x : S | D.tree.height x.val ≤ a}.Countable :=
    hc.preimage (show Injective (Subtype.val : S → D.Space) from Subtype.val_injective)
  refine (hc.union (hl.image f)).mono ?_
  rintro _ ⟨x,hx,rfl⟩
  rcases le_total (D.tree.height x.val) a with h | h
  · exact Or.inr ⟨x,h,rfl⟩
  exact Or.inl (show D.tree.height (f x) ≤ a from
    le_of_not_gt fun h' ↦ hx (ha x h h'.le))

/-- Every continuous map from any subspace to the whole space has
countable image on the set of points it moves. -/
theorem countable_moved_image (ht : ReflectsPairs D.tree) (hf : Continuous f) :
    (f '' {x : S | f x ≠ x.val}).Countable := by
  have := D.hereditarily_lindelof
  let U (i : OmegaOne) := {x : S | D.code x.val i ≠ D.code (f x) i}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp (D.continuous_code.comp continuous_subtypeVal))
      ((continuous_apply i).comp (D.continuous_code.comp hf))
  have hs : {x : S | f x ≠ x.val} ⊆ ⋃ i, U i := by
    intro x hx
    exact mem_iUnion.mpr (Function.ne_iff.mp (D.code_injective.ne (Ne.symm hx)))
  obtain ⟨I,hi,h⟩ := (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover U ho hs
  refine (hi.biUnion fun i _ ↦ countable_at_bit ht hf i).mono ?_
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨i,hi,hm⟩ := mem_iUnion₂.mp (h hx)
  exact mem_iUnion₂.mpr ⟨i,hi,x,hm,rfl⟩

end TopologyByExample.ProjectiveFree
