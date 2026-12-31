/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.MixedControl

/-!
# Maps between the different projections

Reflection on mixed products applied to the complement of the
graph bounds the range of any continuous map between subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

variable {i j : Fin 3} {S : Set (P.X i)}

/-- Every continuous map from a subspace of one projection to
a different projection has countable range. -/
theorem mixed_maps (h : i ≠ j) {g : S → P.X j} (hg : Continuous g) :
    (range g).Countable := by
  have ho : IsOpen {p : S × P.X j | g p.1 ≠ p.2} :=
    isOpen_ne_fun (hg.comp continuous_fst) continuous_snd
  obtain ⟨U,hu,he⟩ := (IsInducing.subtypeVal.prodMap IsInducing.id).isOpen_iff.mp ho
  have hU (x : S) (y : P.X j) : (x.val,y) ∈ U ↔ g x ≠ y :=
    Set.ext_iff.mp he (x,y)
  obtain ⟨b,J,-,hb⟩ := P.mixed_control h (fun _ : Unit ↦ U) (fun _ ↦ hu)
  have hc : {y : P.X j | (P.part j).tree.height y ≤ b}.Countable :=
    (SouslinDowker.ofBinary (P.part j).tree).countable_below b
  have hl : {x : S | (P.part i).tree.height x.val ≤ b}.Countable :=
    ((SouslinDowker.ofBinary (P.part i).tree).countable_below b).preimage
      (show Injective (Subtype.val : S → P.X i) from Subtype.val_injective)
  refine (hc.union (hl.image g)).mono ?_
  rintro _ ⟨x,rfl⟩
  by_cases hx : (P.part i).tree.height x.val ≤ b
  · exact Or.inr ⟨x,hx,rfl⟩
  by_cases hy : (P.part j).tree.height (g x) ≤ b
  · exact Or.inl hy
  have ht := Order.lt_succ ((P.part j).tree.height (g x))
  obtain ⟨z,hz,hz'⟩ := (P.part j).tree.normal (g x) _ ht.le
  have ne : g x ≠ z :=
    fun e ↦ (ht.trans_eq hz.symm).ne (congrArg (P.part j).tree.height e)
  obtain ⟨_,-,hs⟩ := hb x.val z (le_of_not_ge hx) ((le_of_not_ge hy).trans hz'.1)
    (mem_iUnion.mpr ⟨(),(hU x z).mpr ne⟩)
  exact ((hU x (g x)).mp (hs x.val (g x) ((P.part i).tree.prefix_refl _)
    hz' (le_of_not_ge hx) (le_of_not_ge hy)) rfl).elim

end Family

end TopologyByExample.ProjectiveParity
