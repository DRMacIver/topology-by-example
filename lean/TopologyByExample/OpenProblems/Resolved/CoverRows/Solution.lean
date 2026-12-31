/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Space

/-!
# Consistent counterexamples for TBE-OP-0009 and TBE-OP-0749

In the model with the matrix, the space of its rows is Hausdorff and has
countable pseudocharacter. A single selection from each member of a sequence
of open covers can cover all rows, giving both the Menger and the Lindelöf
properties. Under CH the number of rows exceeds the continuum.

Large Lindelöf spaces with points Gδ were first forced by Shelah and by
Gorelic (*The Baire category and forcing large Lindelöf spaces with points
Gδ*, 1993). Scheepers and Tall (*Lindelöf indestructibility, topological
games and selection principles*, 2010) showed that Gorelic's space is
Rothberger. The forcing used here is a variant of Gorelic's.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CoverRows

open ZFSet

open scoped Cardinal

open TopologyByExample.OpenProblems TopologyByExample.SelectionPrinciples
open SetTheoreticFlagship QagtPartQ1

/-- Selection from any sequence of basic covers in the universe of sets. -/
def Selects (L m : ZFSet.{0}) : Prop :=
  ∀ W : ZFSet.{0}, (∀ n ∈ omega, ∀ x ∈ L, ∃ u ∈ tests Set.univ L,
    pair n u ∈ W ∧ Hits (line m x) u) →
      ∃ g, IsFunc omega (tests Set.univ L) g ∧ (∀ n ∈ omega, pair n (apply g n) ∈ W) ∧
        ∀ x ∈ L, ∃ n ∈ omega, Hits (line m x) (apply g n)

variable {L m : ZFSet.{0}}

theorem Selects.open_covers (h : Selects L m) (U : ℕ → Set (Set (Points L)))
    (ho : ∀ n, ∀ V ∈ U n, @IsOpen _ (cube L m) V)
    (hc : ∀ n, ∀ x, ∃ V ∈ U n, x ∈ V) :
    ∃ V : ℕ → Set (Points L), (∀ n, V n ∈ U n) ∧ ∀ x, ∃ n, x ∈ V n := by
  let W := ZFSet.pairSep (fun k u ↦ ∃ n : ℕ, k = zfNat n ∧
    ∃ V ∈ U n, cylinder L m u ⊆ V) omega (tests Set.univ L)
  obtain ⟨g, _, hg, hall⟩ := h W (by
    intro n hn x hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, rfl⟩ := label_surj hx
    obtain ⟨V, hv, hy⟩ := hc k y
    obtain ⟨u, hu, he, hs⟩ := refine_open (ho k V hv) hy
    exact ⟨u, hu, pair_mem_pairSep.mpr ⟨hn, hu, k, rfl, V, hv, hs⟩, he⟩)
  have hp (n : ℕ) : ∃ V ∈ U n, cylinder L m (apply g (zfNat n)) ⊆ V := by
    obtain ⟨_, _, k, he, V, hv, hs⟩ := pair_mem_pairSep.mp (hg _ (zfNat_mem_omega n))
    obtain rfl := zfNat_injective he
    exact ⟨V, hv, hs⟩
  choose V hV hs using hp
  refine ⟨V, hV, fun x ↦ ?_⟩
  obtain ⟨n, hn, hx⟩ := hall _ (label_mem x)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨k, hs k hx⟩

theorem Selects.lindelof (h : Selects L m) : @LindelofSpace (Points L) (cube L m) := by
  let _ := cube L m
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} V ho hc ↦ ?_⟩
  obtain ⟨U, hu, hcov⟩ := h.open_covers (fun _ ↦ Set.range V)
    (by rintro _ _ ⟨i, rfl⟩; exact ho i)
    fun _ x ↦ by
      obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hc (Set.mem_univ x))
      exact ⟨_, ⟨i, rfl⟩, hi⟩
  choose i hi using (show ∀ n, ∃ i, V i = U n from hu)
  refine ⟨Set.range i, Set.countable_range i, fun x _ ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov x
  exact Set.mem_biUnion (show i n ∈ Set.range i from ⟨n, rfl⟩) ((hi n).symm ▸ hn)

theorem Selects.rothberger (h : Selects L m) : @IsRothbergerSpace (Points L) (cube L m) := by
  let _ := cube L m
  intro U hU
  obtain ⟨V, hv, hc⟩ := h.open_covers U (fun n ↦ (hU n).isOpen) (fun n ↦ (hU n).covers)
  refine ⟨V, hv, ⟨⟨⟨V 0, 0, rfl⟩, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨n, hn⟩ := hc x
    exact ⟨_, ⟨n, rfl⟩, hn⟩
  · rintro ⟨n, he⟩
    exact (hU n).not_univ (he ▸ hv n)
  rintro _ ⟨n, rfl⟩
  exact (hU n).isOpen _ (hv n)

theorem Selects.menger (h : Selects L m) : @IsMengerSpace (Points L) (cube L m) := by
  let _ := cube L m
  intro U hU
  obtain ⟨V, hv, hc⟩ := h.rothberger U hU
  exact ⟨fun n ↦ {V n}, fun n ↦ ⟨Set.finite_singleton _, Set.singleton_subset_iff.mpr (hv n)⟩,
    by rwa [Set.iUnion_singleton_eq_range]⟩

theorem Principle.space (h : Principle) :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ LindelofSpace X ∧
      IsMengerSpace X ∧ (∀ x : X, IsGδ ({x} : Set X)) ∧ Cardinal.continuum.{0} < #X := by
  let L := aleph2In (Set.univ : Set ZFSet.{0})
  obtain ⟨m, _, hd, hs⟩ := h.2
  have hdiag : Diagonal L m := hd
  have hsel : Selects L m := by
    intro W hw
    obtain ⟨g, _, hg⟩ := hs W (Set.mem_univ _) hw
    exact ⟨g, hg⟩
  refine ⟨Points L, cube L m, hdiag.hausdorff, hsel.lindelof, hsel.menger, hdiag.gdelta, ?_⟩
  change Cardinal.continuum.{0} < ZFSet.card L
  rw [h.1, show ZFSet.card L = _ from card_aleph2In_univ]
  exact Cardinal.aleph_lt_aleph.mpr one_lt_two

/-- Negative consistency direction of TBE-OP-0009. -/
theorem not_lindelof_bound (h : Principle) : ¬ ArhangelskiiLindelofGdeltaPointsCard := by
  obtain ⟨X, _, ht, hl, _, hg, hc⟩ := h.space
  exact fun hb ↦ hc.not_ge (hb X ht hl hg)

/-- Negative consistency direction of TBE-OP-0749. -/
theorem not_menger_bound (h : Principle) : ¬ TallMengerHausdorffGDeltaPointsCardLeC := by
  obtain ⟨X, _, ht, _, hm, hg, hc⟩ := h.space
  exact fun hb ↦ hc.not_ge (hb X ht hm hg)

end TopologyByExample.Forcing.CoverRows
