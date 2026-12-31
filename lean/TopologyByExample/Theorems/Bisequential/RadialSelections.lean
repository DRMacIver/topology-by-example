/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Radial
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.EventualIdeal
import TopologyByExample.Theorems.AlphaDichotomy.Compact
public import TopologyByExample.Theorems.EventualCovers
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.ForbiddenTriples.Games

/-!
# Common refinements of compact covers in radial spaces

Under PFA, compact enlargements give a single countable k-cover refining
all the covers in a given sequence. Diagonal selections give the k-Rothberger
property and initial segments give eventual finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Bisequential

universe u

open CoverGames SetTheory

variable {X : Type u} [TopologicalSpace X] [RadialSpace X] [Alpha.Space .four X]

/-- Every sequence of k-covers has a common countable k-cover refinement. -/
theorem common_refinement (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u})
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ Covers .compact (range W) ∧
      ∀ i n, ∃ V ∈ U n, W i ⊆ V := by
  let R := {W : Set X | IsOpen W ∧ ∀ n, ∃ V ∈ U n, W ⊆ V}
  have hc : Covers .compact R := by
    intro K hk
    obtain ⟨L, hl, -, -, hL⟩ := compactEnlargement hp h hk
    choose V hv hm using fun n ↦ (hu n).2.2.2 L hl
    refine ⟨_, ⟨isOpen_interior, fun n ↦
      ⟨_, hv n, interior_subset.trans (iInter_subset V n)⟩⟩, ?_⟩
    exact hL V (fun n ↦ (hu n).2.1 _ (hv n)) hm
  have hr : Legal .compact R := by
    obtain ⟨V, hv, -⟩ := hc _ isCompact_empty
    refine ⟨⟨V, hv⟩, fun _ hw ↦ hw.1, fun _ hw ↦ ?_, hc⟩
    obtain ⟨W, hw', hs⟩ := hw.2 0
    exact (hu 0).2.2.1 (by simp) ((eq_univ_of_univ_subset hs) ▸ hw')
  obtain ⟨S, hs, hd, hcov⟩ := h.countable.out R hr
  obtain ⟨V, hv, -⟩ := hcov _ isCompact_empty
  obtain ⟨W, rfl⟩ := hd.exists_eq_range ⟨V, hv⟩
  exact ⟨W, fun i ↦ (hs (mem_range_self i)).1, hcov, fun i ↦ (hs (mem_range_self i)).2⟩

/-- Under PFA a radial α₄ k-Menger space is k-Rothberger. -/
theorem kRothberger (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u}) :
    Wins .compact .one .sequence X := by
  classical
  choose! W _ hcov hs using common_refinement h hp
  choose! V hv hm using fun U hu n ↦ hs U hu n n
  refine ⟨fun U n ↦ {V U n}, fun U U' n he ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · rw [show U = U' from funext fun i ↦ he i trivial]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩
  intro K hk
  obtain ⟨_, ⟨n, rfl⟩, hK⟩ := hcov U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hK.trans (hm U hu n)⟩

/-- Finite selections eventually capture every compact set. -/
theorem eventual (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u}) :
    EventualCompactSelection X := by
  intro U hu
  obtain ⟨W, -, hcov, hs⟩ := common_refinement h hp U hu
  choose V hv hm using hs
  refine ⟨fun n ↦ (fun i ↦ V i n) '' Iic n, fun n ↦
    ⟨image_subset_iff.mpr fun i _ ↦ hv i n, (finite_Iic _).image _⟩, fun K hk ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hK⟩ := hcov K hk
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ⟨_, mem_image_of_mem _ hn, hK.trans (hm i n)⟩

/-- Countable paracompactness yields star-finite refinements in this class. -/
theorem stronglyParacompact [CountablyParacompactSpace X]
    (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u}) : StronglyParacompactSpace X := by
  have : LindelofSpace X := Classical.byContradiction (ForbiddenTriples.k2_1 X h.countable)
  exact stronglyParacompact_of_eventual_selections (eventual h hp) (.inr RadialMore.pseudo_radial)

/-- In the σ-compact case the compact bounds on samples give a countable
cofinal family of compact sets. -/
theorem hemicompact_sigma [SigmaCompactSpace X]
    (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u}) : CompactTests.Hemicompact X := by
  choose L hl _ hL _ using fun n ↦ compactEnlargement hp h (isCompact_compactCovering X n)
  refine ⟨accumulate L, isCompact_accumulate hl, fun T ht ↦ ?_⟩
  by_contra! hn
  choose x hx hx' using fun n ↦ not_subset.mp (hn n)
  have hn' (n) : ∃ V : Set X, IsOpen V ∧ compactCovering X n ⊆ V ∧ range x ∩ V ⊆ L n := by
    obtain ⟨U, hu, hU⟩ := hL n _ (countable_range x)
    obtain ⟨V, hv, hv', hs⟩ := mem_nhdsSet_iff_exists.mp hu
    exact ⟨V, hv, hv', (inter_subset_inter_right _ hs).trans hU⟩
  choose V hv hs hV using hn'
  obtain ⟨s, hs'⟩ := ht.elim_finite_subcover V hv <| by
    refine (subset_univ T).trans ?_
    rw [← iUnion_compactCovering X]
    exact iUnion_mono hs
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs' (hx (s.sup id)))
  exact hx' _ (mem_iUnion₂.mpr ⟨i, Finset.le_sup (f := id) hi,
    hV i ⟨mem_range_self _, hm⟩⟩)

/-- Compact coherence allows the σ-compactness assumption to be dropped. -/
theorem hemicompact_kOne [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .sequence X) (hp : PFAFor.{u}) : CompactTests.Hemicompact X := by
  have : SigmaCompactSpace X := sigma_of_alpha hp h compactFinite.of_compactlyCoherent <| by
    intro D hd
    obtain ⟨B, hb, hm⟩ := (eventual h hp).directed D fun n ↦ (hd n).1
    exact ⟨B, hb, fun n ↦ (hd n).2.inter_of_finite_sdiff (hm n)⟩
  exact hemicompact_sigma h hp

end TopologyByExample.Bisequential
