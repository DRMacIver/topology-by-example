/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectDiagonal
public import TopologyByExample.Theorems.StrategicHemicompact
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.ParacompactStrategy
import all TopologyByExample.Theorems.StrategicHemicompact
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.LeafBundle027

/-!
# Compact strategy kernels and a Gδ diagonal

In a Lindelöf space with a Gδ diagonal every compact set has Lindelöf
complement. A strategy with compact kernels therefore reduces to a
countably branching tree, both in the Menger game and in its k-cover version.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- Finite intersections of a countable separating family cover the
complement of a compact set by closed subsets of that complement. -/
theorem lindelof_compl_of_diagonal [LindelofSpace X] (hd : IsGδ (diagonal X))
    {K : Set X} (hk : IsCompact K) : IsLindelof Kᶜ := by
  classical
  obtain ⟨B, hb, hc, hs⟩ := GDeltaSpace.closed_separating hd
  let C (s : Finset B) := ⋂ b ∈ s, (b : Set X)
  have : Countable B := hb
  have he : Kᶜ = ⋃ s : {s : Finset B // C s ⊆ Kᶜ}, C s := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun s ↦ s.property)
    let I := {b : B // x ∈ b.val}
    let U (i : I) := i.val.valᶜ
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover U
      (fun i ↦ (hc _ i.val.property).isOpen_compl) (by
        intro y hy
        obtain ⟨b, hb', hx', hy'⟩ := hs x y (fun h ↦ hx (h ▸ hy))
        exact mem_iUnion.mpr ⟨⟨⟨b, hb'⟩, hx'⟩, hy'⟩)
    let s := t.image (fun i ↦ i.val)
    have hsub : C s ⊆ Kᶜ := by
      intro y hy hyk
      obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (ht hyk)
      exact hiy (mem_iInter₂.mp hy _ (Finset.mem_image_of_mem _ hi))
    refine mem_iUnion.mpr ⟨⟨s, hsub⟩, mem_iInter₂.mpr fun b h ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp h
    exact i.property
  rw [he]
  exact isLindelof_iUnion fun s ↦
    (isClosed_biInter fun b _ ↦ hc _ b.property).isLindelof

private theorem targets_of_compact_kernels [LindelofSpace X] {k : Kind}
    (hd : IsGδ (diagonal X)) (hm : Wins k .fin .history X)
    (hc : ∀ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
      (∀ U, (∀ n, Legal k (U n)) → ∀ n, F U n ⊆ U n ∧ (F U n).Finite) →
      ∀ p n, (∀ i < n, Legal k (p i)) →
      IsCompact (⋂ U : {U : Set (Set X) // Legal k U}, closure (resp F p n U.val))) :
    ∃ A : ℕ → Set X, (∀ n, IsCompact (A n)) ∧ ∀ C : Set X, k.target C → ∃ n, C ⊆ A n := by
  classical
  obtain ⟨F, hF, hw⟩ := hm.out
  let D := {U : Set (Set X) // Legal k U}
  let K (p : ℕ → Set (Set X)) (n : ℕ) := ⋂ U : D, closure (resp F p n U.val)
  have hk (p n) (hp : ∀ i < n, Legal k (p i)) : IsCompact (K p n) :=
    hc F (fun U hu ↦ (hw U hu).1) p n hp
  rcases isEmpty_or_nonempty D with h | h
  · have he : K (fun _ ↦ ∅) 0 = univ :=
      eq_univ_of_forall fun _ ↦ mem_iInter.mpr fun U ↦ isEmptyElim (α := D) U
    exact ⟨fun _ ↦ univ, fun _ ↦ he ▸ hk (fun _ ↦ ∅) 0 (by simp),
      fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  have choices (p n) : ∃ e : ℕ → Set (Set X), (∀ j, Legal k (e j)) ∧
      ((∀ i < n, Legal k (p i)) → (K p n)ᶜ ⊆ ⋃ j, (closure (resp F p n (e j)))ᶜ) := by
    by_cases hp : ∀ i < n, Legal k (p i)
    · obtain ⟨f, hf⟩ := (lindelof_compl_of_diagonal hd (hk p n hp)).indexed_countable_subcover
        (fun U : D ↦ (closure (resp F p n U.val))ᶜ)
        (fun _ ↦ isClosed_closure.isOpen_compl) (by unfold K; rw [compl_iInter])
      exact ⟨fun j ↦ (f j).val, fun j ↦ (f j).property, fun _ ↦ hf⟩
    exact ⟨fun _ ↦ h.some.val, fun _ ↦ h.some.property, fun h ↦ (hp h).elim⟩
  choose c legal miss using choices
  have hl (s : List ℕ) : ∀ i < s.length, Legal k (node c s i) := by
    induction s with
    | nil => simp
    | cons j s ih =>
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
      · rw [node_cons_of_lt h]
        exact ih i h
      rw [node_cons_self]
      exact legal _ _ _
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  refine ⟨fun n ↦ K (node c (a n)) (a n).length, fun _ ↦ hk _ _ (hl _), fun C ht ↦ ?_⟩
  by_contra! hn
  have outside (s : List ℕ) : ∃ x ∈ C, x ∉ K (node c s) s.length := by
    obtain ⟨n, rfl⟩ := ha s
    exact not_subset.mp (hn n)
  choose x hx hout using outside
  choose g hg using fun s ↦ mem_iUnion.mp (miss _ _ (hl s) (hout s))
  have hp (n : ℕ) : Legal k (play c g n) := by
    rw [play_def]
    exact legal _ _ _
  obtain ⟨u, hu, hcu⟩ := (hw (play c g) hp).2 C ht
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hmiss := hg (path g n)
  rw [length_path] at hmiss
  rw [response_play (fun U V n he ↦ hF U V n he) g n,
    play_def (c := c) (g := g) (n := n)] at hn
  exact hmiss (subset_closure ⟨u, hn, hcu (hx _)⟩)

variable [CountablyParacompactSpace X]

/-- With a Gδ diagonal, countable paracompactness turns a winning Menger
strategy into a countable compact cover. -/
theorem sigmaCompact_of_diagonal (hd : IsGδ (diagonal X)) (hm : Wins .point .fin .history X) :
    SigmaCompactSpace X := by
  have : LindelofSpace X := menger_lindelof hm.selection
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  obtain ⟨A, ha, hc⟩ := targets_of_compact_kernels hd hm
    (fun _ hw _ _ hp ↦ isCompact_kset_of_paracompact hw hp)
  refine isSigmaCompact_univ_iff.mp ⟨A, ha, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc {x} ⟨x, rfl⟩
  exact mem_iUnion.mpr ⟨n, hn rfl⟩

/-- For k-covers the countable family is cofinal among compact sets. -/
theorem hemi_of_diagonal (hd : IsGδ (diagonal X)) (hm : Wins .compact .fin .history X) :
    Hemicompact X := by
  have : LindelofSpace X := menger_lindelof hm.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact ⟨targets_of_compact_kernels hd hm (fun _ hw _ _ hp ↦ isCompact_kernel hw hp)⟩

end TopologyByExample.CoverGames
