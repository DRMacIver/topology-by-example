/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformBridgeTree
public import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# Collectionwise normality of the uniform bridge tree

Give each vertex at most one label, respecting an arbitrary discrete closed
family. At a shared mark prescribe the label of the apex. At almost every foot
prescribe the label of its parent. The resulting open expansions on each row
determine compatible labels for the next generation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.BiconnectedBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.UniformBridgeTree

variable {ι : Type} {F : ι → Set UniformBridgeTree}

/-- A vertex has at most one label and keeps the label of any set containing it. -/
private abbrev Colour (F : ι → Set UniformBridgeTree) (x : UniformBridgeTree) :=
  {c : Set ι // c.Subsingleton ∧ ∀ j, x ∈ F j → j ∈ c}

/-- The minimal label at a vertex. -/
private def initial (hd : IsDiscreteFamily F) (x : UniformBridgeTree) : Colour F x :=
  ⟨{j | x ∈ F j}, fun _ hi _ hj ↦ by
    by_contra hn
    exact disjoint_left.mp (hd.pairwiseDisjoint hn) hi hj, fun _ h ↦ h⟩

/-- A row can be labelled with open colour classes, respecting the prescribed marks. -/
private theorem colour_row (hc : ∀ j, IsClosed (F j)) (hd : IsDiscreteFamily F)
    (w : UniformBridgeTree) (i : I) (c : Colour F w) :
    ∃ f : ∀ z : Z, Colour F (row w i z),
      (∀ j, IsOpen {z | j ∈ (f z).val}) ∧
      (f q).val = (initial hd (apex i)).val ∧
      ((∀ j, row w i p ∈ F j → j ∈ c.val) → c.val ⊆ (f p).val) := by
  classical
  let R := row w i
  let E (j : ι) := R ⁻¹' F j
  let S := ∀ j, R p ∈ F j → j ∈ c.val
  let H (j : ι) := E j ∪ {z | z = p ∧ S ∧ j ∈ c.val}
  have hpair : Pairwise (fun j k ↦ Disjoint (H j) (H k)) := by
    intro j k hjk
    apply disjoint_left.mpr
    rintro z (hj | ⟨rfl, hs, hj⟩) (hk | ⟨hz, hs', hk⟩)
    · exact disjoint_left.mp (hd.pairwiseDisjoint hjk) hj hk
    · subst z
      exact hjk (c.property.1 (hs' j hj) hk)
    · exact hjk (c.property.1 hj (hs k hk))
    · exact hjk (c.property.1 hj hk)
  have hclosed (J : Set ι) : IsClosed (⋃ j ∈ J, H j) := by
    have he : (⋃ j ∈ J, H j) =
        (R ⁻¹' ⋃ j ∈ J, F j) ∪ {z | z = p ∧ S ∧ ∃ j ∈ J, j ∈ c.val} := by
      ext z
      simp only [mem_iUnion, mem_union, mem_preimage, mem_ofPred, H, E]
      grind
    rw [he]
    refine ((hd.isClosed_biUnion hc J).preimage (continuous_row w i)).union ?_
    apply Set.Finite.isClosed
    exact (Set.finite_singleton p).subset (fun _ h ↦ h.1)
  have hH := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
  have : CollectionwiseNormalSpace Z := collectionwiseNormalSpace_of_paracompactSpace
  obtain ⟨U, hUo, hHU, hUd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H
    (fun j ↦ by simpa using hclosed {j}) hH
  let V (j : ι) := if apex i ∈ F j then U j else U j \ {q}
  have hVU (j) : V j ⊆ U j := by unfold V; split; exacts [subset_rfl, sdiff_subset]
  have hsub (j) : H j ⊆ V j := by
    intro z hz
    unfold V
    split
    · exact hHU _ hz
    rename_i hn
    refine ⟨hHU _ hz, ?_⟩
    rintro rfl
    rcases hz with h | h
    · change row w i q ∈ F j at h
      exact hn (by rwa [row_q] at h)
    · exact p_ne_q h.1.symm
  let f (z : Z) : Colour F (R z) :=
    ⟨{j | z ∈ V j}, fun j hj k hk ↦ by
      by_contra h
      exact disjoint_left.mp (hUd h) (hVU j hj) (hVU k hk), fun j hj ↦ hsub j (Or.inl hj)⟩
  refine ⟨f, fun j ↦ ?_, ?_, fun hs j hj ↦ hsub j (Or.inr ⟨rfl, hs, hj⟩)⟩
  · change IsOpen (V j)
    unfold V
    split
    · exact hUo j
    · exact (hUo j).sdiff isClosed_singleton
  · ext j
    change q ∈ V j ↔ apex i ∈ F j
    constructor
    · intro h
      by_contra hn
      simp [V, hn] at h
    · intro h
      exact hsub j (Or.inl (show row w i q ∈ F j by rwa [row_q]))

instance : CollectionwiseNormalSpace UniformBridgeTree where
  expand S hc hd := by
    classical
    let H := fun j : S ↦ j.val
    have hc' (j : S) : IsClosed (H j) := hc _ j.property
    choose g hg hq hp using colour_row hc' hd
    let f (x : UniformBridgeTree) : Colour H x :=
      x.rec (motive := fun w ↦ Colour H w) (fun i ↦ initial hd (apex i))
        (fun w i z c ↦ ⟨(g w i c z.val).val, (g w i c z.val).property.1,
          fun j h ↦ (g w i c z.val).property.2 j (by rwa [row_ne _ _ z.property])⟩)
    have hstep (w : UniformBridgeTree) (i : I) (z : Z) :
        (f (row w i z)).val = (g w i (f w) z).val := by
      by_cases hz : z = q
      · subst z
        exact (congrArg (fun x ↦ (f x).val) (row_q w i)).trans (hq w i (f w)).symm
      exact congrArg (fun x ↦ (f x).val) (row_ne w i hz)
    refine ⟨fun j ↦ {x | j ∈ (f x).val}, fun j ↦ ?_, fun j x hx ↦ (f x).property.2 j hx,
      fun j k hjk ↦ disjoint_left.mpr fun x hj hk ↦ hjk ((f x).property.1 hj hk)⟩
    apply isOpen_iff.mpr
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · convert hg w i (f w) j using 1
      ext z
      simp only [mem_preimage, mem_ofPred, hstep]
    · let J := (f w).valᶜ
      have hn : w ∉ ⋃ k ∈ J, H k := by
        intro h
        obtain ⟨k, hk, hkw⟩ := mem_iUnion₂.mp h
        exact hk ((f w).property.2 k hkw)
      refine mem_of_superset ((isClosed_iff.mp (hd.isClosed_biUnion hc' J)).2 w hn) fun i hi ↦ ?_
      change j ∈ (f (row w i p)).val
      rw [hstep]
      refine hp w i (f w) ?_ hw
      intro k hk
      by_contra hn'
      exact hi (mem_iUnion₂.mpr ⟨k, hn', hk⟩)

end TopologyByExample.UniformBridgeTree
