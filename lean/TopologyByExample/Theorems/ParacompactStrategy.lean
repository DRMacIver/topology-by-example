/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Strategically Menger paracompact spaces

For each history take the intersection of the closures of the responses to
all possible next covers. Paracompactness makes this set compact. Whenever
countably many covers witness the intersection, a countably branching tree of
histories gives a countable compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X]

/-- A closed set is compact if it lies in the closure of the union of
finitely many members of each ambient open cover. -/
theorem isCompact_of_finite_dense_of_paracompact {C : Set X} (hC : IsClosed C)
    (h : ∀ U : Set (Set X), CoverGames.Legal .point U →
      ∃ D ⊆ U, D.Finite ∧ C ⊆ closure (⋃₀ D)) : IsCompact C := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hlf, hsub⟩ := precise_refinement_set hC U ho hc
  let hits (W : Set X) := {i | (V i ∩ W).Nonempty}
  let 𝒰 := {W : Set X | IsOpen W ∧ (hits W).Finite}
  have hlegal : CoverGames.Legal .point 𝒰 := by
    refine ⟨⟨∅, isOpen_empty, by simp [hits]⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨W, hx, hw⟩ := hlf x
    refine ⟨interior W, ⟨isOpen_interior, hw.subset ?_⟩,
      singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hx)⟩
    exact fun _ hi ↦ hi.mono (inter_subset_inter_right _ interior_subset)
  obtain ⟨D, hr, hfin, hd⟩ := h 𝒰 hlegal
  have hf := hfin.biUnion (t := hits) fun _ hw ↦ (hr hw).2
  refine ⟨hf.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨y, hy, W, hw, hyw⟩ := mem_closure_iff.mp (hd hx) _ (hv i) hi
  exact mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr (mem_iUnion₂.mpr ⟨W, hw, y, hy, hyw⟩),
    hsub i hi⟩

/-- At a fixed legal history, the intersection of all response closures is compact. -/
theorem isCompact_kset_of_paracompact
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hw : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      ∀ n, F U n ⊆ U n ∧ (F U n).Finite)
    {p : ℕ → Set (Set X)} {n : ℕ} (hp : ∀ i < n, CoverGames.Legal .point (p i)) :
    IsCompact (kset F p n) := by
  refine isCompact_of_finite_dense_of_paracompact (isClosed_kset F p n) fun U hu ↦ ?_
  obtain ⟨hr, hfin⟩ := hw (extend p n U) (extend_legal hp hu) n
  rw [extend_of_le le_rfl] at hr
  exact ⟨_, hr, hfin, fun _ hx ↦ mem_iInter.mp hx ⟨U, hu⟩⟩

-- The empty history starts a tree with one successor per chosen cover. A point
-- omitted by all its compact sets would determine a play missing it forever.
private theorem sigmaCompact_of_countable_choices (h : CoverGames.Wins .point .fin .history X)
    (hc : ∀ (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ),
      ∃ e : ℕ → Set (Set X), (∀ k, CoverGames.Legal .point (e k)) ∧
        (kset F p n)ᶜ ⊆ ⋃ k, (closure (resp F p n (e k)))ᶜ) :
    SigmaCompactSpace X := by
  obtain ⟨F, hF, hw⟩ := h.out
  choose c legal miss using hc F
  have hl : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) →
      CoverGames.Legal .point (c p n k) := fun p n k _ ↦ legal p n k
  let K (s : List ℕ) := kset F (node c s) s.length
  have hcomp (s : List ℕ) : IsCompact (K s) :=
    isCompact_kset_of_paracompact (fun U hu ↦ (hw U hu).1) (node_legal hl s)
  have hcov : ⋃ s, K s = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    have outside (s : List ℕ) : x ∉ K s := fun h ↦ hx (mem_iUnion.mpr ⟨s, h⟩)
    choose g hg using fun s ↦ mem_iUnion.mp (miss (node c s) s.length (outside s))
    obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hl)).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    have hmiss := hg (path g n)
    rw [length_path] at hmiss
    rw [response_play (fun U V n he ↦ hF U V n he) g n,
      play_def (c := c) (g := g) (n := n)] at hn
    exact hmiss (subset_closure ⟨u, hn, hxu rfl⟩)
  exact isSigmaCompact_univ_iff.mp (hcov ▸ isSigmaCompact_iUnion_of_isCompact K hcomp)

/-- A hereditarily Lindelöf paracompact strategically Menger space is σ-compact. -/
theorem sigmaCompact_of_paracompact_hereditarilyLindelof_strategicallyMenger
    [HereditarilyLindelofSpace X] (h : CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X := by
  refine sigmaCompact_of_countable_choices h fun F p n ↦ ?_
  have hu : CoverGames.Legal .point ({univ} : Set (Set X)) := by
    refine ⟨singleton_nonempty _, ?_, fun h ↦ (h rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
    rintro _ rfl
    exact isOpen_univ
  have : Nonempty {U : Set (Set X) // CoverGames.Legal .point U} := ⟨⟨_, hu⟩⟩
  obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof (kset F p n)ᶜ).indexed_countable_subcover
    (fun U : {U : Set (Set X) // CoverGames.Legal .point U} ↦ (closure (resp F p n U.val))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) (by rw [kset, compl_iInter])
  exact ⟨fun k ↦ (f k).val, fun k ↦ (f k).property, hf⟩

/-- The same conclusion holds when every closed set is a Gδ. -/
theorem sigmaCompact_of_paracompact_gDelta_strategicallyMenger [GDeltaSpace X]
    (h : CoverGames.Wins .point .fin .history X) : SigmaCompactSpace X := by
  have : LindelofSpace X := CoverGames.menger_lindelof h.selection
  exact sigmaCompact_of_countable_choices h exists_countable_covers

end TopologyByExample.SatE
