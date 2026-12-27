/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.FeebleCompactness
import TopologyByExample.Theorems.PseudocompactBaire
import TopologyByExample.OpenProblems.Resolved.NiceContradiction

/-!
# Irresolvable Baire spaces under constructibility

If every set is constructible, then every nonempty Baire space without isolated points has two
disjoint dense subsets. In particular no regular feebly compact space without isolated points, and
no completely regular pseudocompact one, is irresolvable. Hence the existence of such spaces, about
which O. Pavlov asks, is not provable in ZFC.

The result on Baire spaces is a consequence of the analysis by K. Kunen, A. Szymański and F. Tall,
*Baire irresolvable spaces and ideal theory*, Ann. Math. Silesianae (1986). A Baire space which is
not resolvable has a nonempty open subset in which every set with empty interior is nowhere dense,
and the nonempty open subsets of the latter form a nice family of sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.IrresolvableBaire

open Forcing NiceFamilies

variable {X : Type} [TopologicalSpace X]

/-- A space without disjoint dense sets has an open part in which every set is decided. -/
private theorem exists_decided (h : ¬ IsResolvableSpace X) : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
    ∀ A U : Set X, IsOpen U → U.Nonempty → U ⊆ W →
      ∃ V, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ (V ⊆ A ∨ V ⊆ Aᶜ) := by
  by_contra! h1
  let P (U A : Set X) : Prop := IsOpen U ∧ U.Nonempty ∧
    ∀ V, IsOpen V → V.Nonempty → V ⊆ U → ¬ V ⊆ A ∧ ¬ V ⊆ Aᶜ
  let 𝒮 : Set (Set (Set X)) := {𝒱 | (∀ V ∈ 𝒱, ∃ A, P V A) ∧ 𝒱.PairwiseDisjoint id}
  obtain ⟨𝒱, h𝒱⟩ := zorn_subset 𝒮 fun c hc hc' => by
    refine ⟨⋃₀ c, ⟨fun V hV => ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · obtain ⟨s, hs, hV⟩ := mem_sUnion.mp hV
      exact (hc hs).1 V hV
    · exact (pairwiseDisjoint_sUnion hc'.directedOn).mpr fun s hs => (hc hs).2
  have hmeet (O : Set X) (hO : IsOpen O) (hne : O.Nonempty) : ∃ U ∈ 𝒱, (O ∩ U).Nonempty := by
    by_contra! h2
    obtain ⟨A, U, hU, hUne, hUO, hA⟩ := h1 O hO hne
    have h3 : insert U 𝒱 ∈ 𝒮 := by
      refine ⟨?_, h𝒱.prop.2.insert fun V hV _ => ?_⟩
      · rintro Z (rfl | hZ)
        · exact ⟨A, hU, hUne, hA⟩
        · exact h𝒱.prop.1 Z hZ
      · exact disjoint_iff_inter_eq_empty.mpr (subset_empty_iff.mp
          ((inter_subset_inter_left V hUO).trans (h2 V hV).subset))
    have h4 : U ∈ 𝒱 := h𝒱.le_of_ge h3 (subset_insert _ _) (mem_insert _ _)
    obtain ⟨y, hy⟩ := hUne
    exact eq_empty_iff_forall_notMem.mp (h2 U h4) y ⟨hUO hy, hy⟩
  have hex (V : Set X) : ∃ A, V ∈ 𝒱 → P V A := by
    by_cases hV : V ∈ 𝒱
    · obtain ⟨A, hA⟩ := h𝒱.prop.1 V hV
      exact ⟨A, fun _ => hA⟩
    · exact ⟨∅, fun h => absurd h hV⟩
  choose A hA using hex
  refine h ⟨{x | ∃ U ∈ 𝒱, x ∈ U ∧ x ∈ A U}, {x | ∃ U ∈ 𝒱, x ∈ U ∧ x ∉ A U}, ?_, ?_, ?_⟩
  · refine dense_iff_inter_open.mpr fun O hO hne => ?_
    obtain ⟨U, hU, hOU⟩ := hmeet O hO hne
    obtain ⟨y, hy, hyA⟩ := not_subset.mp
      ((hA U hU).2.2 _ (hO.inter (hA U hU).1) hOU inter_subset_right).2
    exact ⟨y, hy.1, U, hU, hy.2, not_not.mp hyA⟩
  · refine dense_iff_inter_open.mpr fun O hO hne => ?_
    obtain ⟨U, hU, hOU⟩ := hmeet O hO hne
    obtain ⟨y, hy, hyA⟩ := not_subset.mp
      ((hA U hU).2.2 _ (hO.inter (hA U hU).1) hOU inter_subset_right).1
    exact ⟨y, hy.1, U, hU, hy.2, hyA⟩
  · refine disjoint_left.mpr ?_
    rintro y ⟨U, hU, hyU, hyA⟩ ⟨V, hV, hyV, hyA'⟩
    rw [h𝒱.prop.2.elim hU hV (not_disjoint_iff.mpr ⟨y, hyU, hyV⟩)] at hyA
    exact hyA' hyA

/-- The open subsets of a decided open part of a Baire space form a nice family. -/
private theorem nice_open [BaireSpace X] {W : Set X} (hW : IsOpen W) (hne : W.Nonempty)
    (h : ∀ A U : Set X, IsOpen U → U.Nonempty → U ⊆ W →
      ∃ V, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ (V ⊆ A ∨ V ⊆ Aᶜ)) :
    Nice {U : Set X | IsOpen U ∧ U.Nonempty ∧ U ⊆ W} where
  nonempty := ⟨W, hW, hne, subset_rfl⟩
  nonempty_of_mem U hU := hU.2.1
  inter U hU V hV hUV :=
    ⟨U ∩ V, ⟨hU.1.inter hV.1, hUV, inter_subset_left.trans hU.2.2⟩, subset_rfl⟩
  decide A U hU := by
    obtain ⟨V, hV, hVne, hVU, hVA⟩ := h A U hU.1 hU.2.1 hU.2.2
    exact ⟨V, ⟨hV, hVne, hVU.trans hU.2.2⟩, hVU, hVA⟩
  nat g U hU := by
    by_contra! h1
    let D (n : ℕ) : Set X := interior {y | g y ≠ n} ∪ (closure U)ᶜ
    have hD (n : ℕ) : Dense (D n) := by
      refine dense_iff_inter_open.mpr fun O hO hOne => ?_
      by_cases hOU : (O ∩ U).Nonempty
      · obtain ⟨V, hV, ⟨y, hy⟩, hVU, hVA⟩ := h {y | g y = n} (O ∩ U) (hO.inter hU.1) hOU
          (inter_subset_right.trans hU.2.2)
        rcases hVA with hVA | hVA
        · obtain ⟨z, hz, hzn⟩ := h1 V ⟨hV, ⟨y, hy⟩, (hVU.trans inter_subset_right).trans hU.2.2⟩
            (hVU.trans inter_subset_right) n
          exact (hzn (hVA hz)).elim
        · exact ⟨y, (hVU hy).1, .inl (interior_maximal hVA hV hy)⟩
      · obtain ⟨y, hy⟩ := hOne
        refine ⟨y, hy, .inr fun hyU => hOU ?_⟩
        exact mem_closure_iff.mp hyU O hO hy
    obtain ⟨y, hyU, hyD⟩ := (dense_iInter_of_isOpen
      (fun n => isOpen_interior.union isClosed_closure.isOpen_compl) hD).inter_open_nonempty
      U hU.1 hU.2.1
    rcases mem_iInter.mp hyD (g y) with hy | hy
    · exact interior_subset hy rfl
    · exact hy (subset_closure hyU)

/-- If every set is constructible, Baire spaces without isolated points are resolvable. -/
theorem isResolvableSpace_of_axL (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0})
    [BaireSpace X] (hX : ∀ x : X, ¬ IsOpen {x}) : IsResolvableSpace X := by
  by_contra h
  obtain ⟨W, hW, hne, hdec⟩ := exists_decided h
  refine not_moved hL (Ordinal.type (WellOrderingRel (α := X))) ⟨X, _,
    Ordinal.typein (WellOrderingRel (α := X)), nice_open hW hne hdec,
    Ordinal.typein_lt_type _, fun V hV a ha => ?_⟩
  obtain ⟨y, hy⟩ := hV.2.1
  refine hX y ?_
  have h1 : V = {y} := Subset.antisymm (fun z hz => Ordinal.typein_injective WellOrderingRel
    ((ha z hz).trans (ha y hy).symm)) (singleton_subset_iff.mpr hy)
  exact h1 ▸ hV.1

private theorem baireSpace_of_isFeeblyCompact [RegularSpace X]
    (h : Opit2Ch01To17.IsFeeblyCompact X) : BaireSpace X := by
  refine FeeblyCompactSpace.baire (FeeblyCompactSpace.iff_locallyFinite.mpr fun U hU hUo => ?_)
    FeeblyCompactBaire.quasiRegular_of_regularSpace
  exact h {n // (U n).Nonempty} (fun n => U n) (fun n => ⟨hUo n, n.property⟩)
    (hU.comp_injective Subtype.val_injective)

/-- Under the axiom of constructibility there is no regular feebly compact irresolvable space
without isolated points. -/
theorem op1389 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬ Opit2Ch01To17.PavlovRegularFeeblyCompactIrresolvable := by
  rintro ⟨X, _, _, _, _, hX, hc, hr⟩
  have := baireSpace_of_isFeeblyCompact hc
  exact hr (isResolvableSpace_of_axL hL hX)

/-- Under the axiom of constructibility there is no regular connected feebly compact irresolvable
space without isolated points. -/
theorem op2232 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬ Opit2Ch01To17.PavlovRegularConnectedFeeblyCompactIrresolvable := by
  rintro ⟨X, _, _, _, _, hX, _, hc, hr⟩
  have := baireSpace_of_isFeeblyCompact hc
  exact hr (isResolvableSpace_of_axL hL hX)

/-- Under the axiom of constructibility there is no Tychonoff connected pseudocompact irresolvable
space without isolated points. -/
theorem op1390 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬ Opit2Ch01To17.PavlovTychonoffConnectedPseudocompactIrresolvable := by
  rintro ⟨X, _, _, _, hX, _, _, hr⟩
  have := PseudocompactSpace.baireSpace_of_completelyRegularSpace (X := X)
  exact hr (isResolvableSpace_of_axL hL hX)

end TopologyByExample.OpenProblems.Resolved.IrresolvableBaire
