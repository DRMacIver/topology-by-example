/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeClosedPoints
public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.MengerCategory
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Compact sets from Menger games in collectionwise Hausdorff D-spaces

A closed set covered densely by finitely many members of each open cover
contains no infinite closed discrete set, so the D-property makes it compact.
Apply this to response closures in the Menger and k-Menger games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open CollectionwiseHausdorffSpace SatE CompactTests

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- A finite subfamily whose union has closure containing a given closed set,
for each open cover, suffices to prove compactness of that set. -/
theorem compact_of_finite_dense (hd : VanDouwenDSpace X)
    {S : Set X} (hs : IsClosed S)
    (h : ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ S ⊆ closure (⋃₀ V)) :
    IsCompact S := by
  classical
  have fin (D : Set X) (hsub : D ⊆ S) (hc : IsClosed D) (hD : IsDiscrete D) : D.Finite := by
    let U := {W : Set X | IsOpen W ∧ (D ∩ closure W).Finite}
    have hu : Legal .point U := by
      refine ⟨⟨∅, isOpen_empty, by simp⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨W, hw, hx, hf⟩ := exists_open_meets_finitely (ClosureCriteria.dSpace hd).pts hc hD x
      exact ⟨W, ⟨hw, hf⟩, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hf, hcl⟩ := h U hu
    rw [hf.closure_sUnion] at hcl
    refine (hf.biUnion (t := fun W ↦ D ∩ closure W) fun _ hw ↦ (hv hw).2).subset ?_
    intro d hmem
    obtain ⟨W, hw, hW⟩ := mem_iUnion₂.mp (hcl (hsub hmem))
    exact mem_iUnion₂.mpr ⟨W, hw, hmem, hW⟩
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  by_cases he : S = ∅
  · exact ⟨∅, by simp [he]⟩
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  obtain ⟨i, -⟩ := mem_iUnion.mp (hu hx)
  have : Nonempty _ := ⟨i⟩
  choose! j hj using fun y hy ↦ mem_iUnion.mp (hu (show y ∈ S from hy))
  let N (y : X) := if y ∈ S then U (j y) else Sᶜ
  have hn (y) : y ∈ N y ∧ IsOpen (N y) := by
    by_cases hy : y ∈ S
    · simp [N, hy, hj y hy, ho]
    simp [N, hy, hs.isOpen_compl]
  obtain ⟨D, hc, hD, hcov⟩ := hd N hn
  have hf := (fin (D ∩ S) inter_subset_right (hc.inter hs) (hD.mono inter_subset_left)).image j
  refine ⟨hf.toFinset, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ y))
  by_cases hzs : z ∈ S
  · exact mem_iUnion₂.mpr ⟨_, hf.mem_toFinset.mpr (mem_image_of_mem j ⟨hz, hzs⟩),
      by simpa [N, hzs] using hyz⟩
  simp [N, hzs, hy] at hyz

/-- A nonmeagre strategically Menger collectionwise Hausdorff D-space
has a point with a compact neighbourhood. -/
theorem not_nowhere_of_cwh_menger (hd : VanDouwenDSpace X)
    (hm : Wins .point .fin .history X) (hs : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨W, ho, hw, h⟩ := exists_open_finite_dense_of_secondCategory hm hs
  have hc : IsCompact (closure W) := by
    refine compact_of_finite_dense hd isClosed_closure fun U hu ↦ ?_
    obtain ⟨V, hv, hf, hs⟩ := h U hu
    exact ⟨V, hv, hf, closure_minimal hs isClosed_closure⟩
  intro hn
  exact (hw.mono (interior_maximal subset_closure ho)).ne_empty (hn.out _ hc)

/-- The cofinal relatively compact sets given by the Markov strategy
have compact closures. -/
theorem hemi_of_cwh_markovKMenger (hd : VanDouwenDSpace X)
    (hm : Wins .compact .fin .current X) : Hemicompact X := by
  obtain ⟨A, hA, hcov⟩ := relative_cofinal hm
  refine ⟨fun n ↦ closure (A n), fun n ↦ (ClosureCriteria.dSpace hd).compactClosure (hA n),
    fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov K hk
  exact ⟨n, hn.trans subset_closure⟩

variable [HereditarilyLindelofSpace X]

private theorem compact_targets {k : Kind} (hk : ∀ C : Set X, k.target C → IsCompact C)
    (hd : VanDouwenDSpace X) (hm : Wins k .fin .history X) :
    ∃ A : ℕ → Set X, (∀ n, IsCompact (A n)) ∧ ∀ C : Set X, k.target C → ∃ n, C ⊆ A n := by
  classical
  obtain ⟨F, hF, hw⟩ := hm.out
  let D := {U : Set (Set X) // Legal k U}
  let K (p : ℕ → Set (Set X)) (n : ℕ) := ⋂ U : D, closure (resp F p n U.val)
  have hc (p n) : IsClosed (K p n) := isClosed_iInter fun _ ↦ isClosed_closure
  have hcomp {p n} (hp : ∀ i < n, Legal k (p i)) : IsCompact (K p n) := by
    refine compact_of_finite_dense hd (hc p n) fun U hu ↦ ?_
    by_cases h : univ ∈ unions U
    · obtain ⟨V, hv, hf, he⟩ := h
      exact ⟨V, hv, hf, by rw [he, closure_univ]; exact subset_univ _⟩
    have hl := unions_legal hk hu h
    have he (i : ℕ) : Legal k (extend p n (unions U) i) := by
      rcases lt_or_ge i n with hi | hi
      · rw [extend_of_lt hi]
        exact hp i hi
      rw [extend_of_le hi]
      exact hl
    obtain ⟨hr, hf⟩ := (hw _ he).1 n
    rw [extend_of_le le_rfl] at hr
    obtain ⟨V, hv, hfin, hs⟩ := flatten_finite hr hf
    exact ⟨V, hv, hfin, fun _ hx ↦ closure_mono hs (mem_iInter.mp hx ⟨_, hl⟩)⟩
  rcases isEmpty_or_nonempty D with hD | hD
  · have he : K (fun _ ↦ ∅) 0 = univ :=
      eq_univ_of_forall fun _ ↦ mem_iInter.mpr fun U ↦ isEmptyElim (α := D) U
    have hu : IsCompact (univ : Set X) := he ▸ hcomp (p := fun _ ↦ ∅) (n := 0) (by simp)
    exact ⟨fun _ ↦ univ, fun _ ↦ hu, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  have choices (p n) :
      ∃ e : ℕ → Set (Set X), (∀ j, Legal k (e j)) ∧
        (K p n)ᶜ ⊆ ⋃ j, (closure (resp F p n (e j)))ᶜ := by
    obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof (K p n)ᶜ).indexed_countable_subcover
      (fun U : D ↦ (closure (resp F p n U.val))ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl) (by unfold K; rw [compl_iInter])
    exact ⟨fun j ↦ (f j).val, fun j ↦ (f j).property, hf⟩
  choose c legal miss using choices
  have hnode (s : List ℕ) : ∀ i < s.length, Legal k (node c s i) := by
    induction s with
    | nil => simp
    | cons j s ih =>
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
      · rw [node_cons_of_lt h]
        exact ih i h
      rw [node_cons_self]
      exact legal _ _ _
  let A (s : List ℕ) := K (node c s) s.length
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  refine ⟨A ∘ a, fun n ↦ hcomp (hnode (a n)), fun C hC ↦ ?_⟩
  by_contra! hn
  have outside (s : List ℕ) : ∃ x ∈ C, x ∉ A s := by
    obtain ⟨n, rfl⟩ := ha s
    exact not_subset.mp (hn n)
  choose x hx hout using outside
  choose g hg using fun s ↦ mem_iUnion.mp (miss (node c s) s.length (hout s))
  have hp (n : ℕ) : Legal k (play c g n) := by
    rw [play_def]
    exact legal _ _ _
  obtain ⟨u, hu, hcu⟩ := (hw (play c g) hp).2 C hC
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hmiss := hg (path g n)
  rw [length_path] at hmiss
  rw [response_play (fun U V n he ↦ hF U V n he) g n,
    play_def (c := c) (g := g) (n := n)] at hn
  exact hmiss (subset_closure ⟨u, hn, hcu (hx _)⟩)

/-- In a hereditarily Lindelöf collectionwise Hausdorff D-space the
Menger strategy gives a countable compact cover. -/
theorem sigmaCompact_of_cwh_hL_menger (hd : VanDouwenDSpace X)
    (hm : Wins .point .fin .history X) : SigmaCompactSpace X := by
  obtain ⟨A, hA, hcov⟩ := compact_targets (k := .point)
    (by rintro _ ⟨x, rfl⟩; exact isCompact_singleton) hd hm
  refine ⟨⟨A, hA, eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hcov {x} ⟨x, rfl⟩
  exact mem_iUnion.mpr ⟨n, hn rfl⟩

/-- In a hereditarily Lindelöf collectionwise Hausdorff D-space the
k-Menger strategy gives a countable cofinal family of compact sets. -/
theorem hemi_of_cwh_hL_kMenger (hd : VanDouwenDSpace X)
    (hm : Wins .compact .fin .history X) : Hemicompact X := by
  obtain ⟨A, hA, hcov⟩ := compact_targets (k := .compact) (fun _ h ↦ h) hd hm
  exact ⟨A, hA, hcov⟩

end TopologyByExample.CoverGames
