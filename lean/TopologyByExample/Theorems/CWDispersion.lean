/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# CW-complexes with a countable dispersion set

If deleting a countable set from a CW-complex leaves a totally disconnected space, the complex
has no cells of dimension two or more: an open `n`-cell is a copy of `ℝⁿ`, and for `n ≥ 2` the
complement of a countable set in `ℝⁿ` is connected. A CW-complex of dimension at most one is
Fréchet–Urysohn (the closure of a set is computed cell by cell, on closed intervals) and is a
Baire space (every nonempty open set meets an open edge or is an isolated vertex).

The declarations are in the namespace `TopologyByExample.CWDispersion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Metric Filter Topology Topology.RelCWComplex

namespace TopologyByExample.CWDispersion

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [Topology.CWComplex (univ : Set X)]

omit [T2Space X] in
/-- A characteristic map is injective on the open ball. -/
theorem injOn_map (n : ℕ) (i : cell (univ : Set X) n) :
    InjOn (map n i) (ball 0 1) := by
  have h := (map n i).injOn
  rwa [source_eq] at h

omit [T2Space X] in
/-- A countable dispersion set forbids cells of dimension at least two. -/
theorem isEmpty_cell_of_two_le {D : Set X} (hD : D.Countable) (htd : IsTotallyDisconnected Dᶜ)
    {n : ℕ} (hn : 2 ≤ n) : IsEmpty (cell (univ : Set X) n) := by
  refine ⟨fun i ↦ ?_⟩
  let ψ := OpenPartialHomeomorph.univUnitBall (E := Fin n → ℝ)
  have hψb : ∀ x, ψ x ∈ ball (0 : Fin n → ℝ) 1 := fun x ↦ ψ.map_source (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source])
  have hψc : Continuous ψ := continuousOn_univ.mp (by
    simpa [ψ, OpenPartialHomeomorph.univUnitBall_source] using ψ.continuousOn)
  have hψi : Function.Injective ψ := fun x y h ↦ ψ.injOn (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source]) (by
    simp [ψ, OpenPartialHomeomorph.univUnitBall_source]) h
  let F : (Fin n → ℝ) → X := fun x ↦ map n i (ψ x)
  have hFc : Continuous F :=
    ((continuousOn n i).mono ball_subset_closedBall).comp_continuous hψc hψb
  have hFi : Function.Injective F := fun x y h ↦ hψi (injOn_map n i (hψb x) (hψb y) h)
  have hD0 : (F ⁻¹' D).Countable := hD.preimage hFi
  have hr : 1 < Module.rank ℝ (Fin n → ℝ) := by
    rw [rank_fin_fun]
    exact_mod_cast hn
  obtain ⟨a, ha⟩ := (hD0.isPathConnected_compl_of_one_lt_rank hr).nonempty
  obtain ⟨b, hb⟩ :=
    ((hD0.insert a).isPathConnected_compl_of_one_lt_rank hr).nonempty
  have hb' : b ∉ F ⁻¹' D := fun h ↦ hb (mem_insert_of_mem a h)
  have hab : b ≠ a := by
    rintro rfl
    exact hb (mem_insert _ _)
  have hpc : IsPreconnected (F '' (F ⁻¹' D)ᶜ) :=
    (hD0.isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected.image F
      hFc.continuousOn
  have hsub : F '' (F ⁻¹' D)ᶜ ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  exact hab (hFi (htd _ hsub hpc (mem_image_of_mem F hb') (mem_image_of_mem F ha)))

omit [T2Space X] in
/-- The open cell of a zero-cell is its closed cell. -/
theorem openCell_zero_eq_closedCell (a : cell (univ : Set X) 0) :
    openCell 0 a = closedCell 0 a := by
  rw [openCell_zero_eq_singleton, closedCell_zero_eq_singleton]

omit [T2Space X] in
/-- The frontier of an edge misses every open edge. -/
theorem disjoint_cellFrontier_openCell (k j : cell (univ : Set X) 1) :
    Disjoint (cellFrontier 1 k) (openCell 1 j) := by
  obtain ⟨a, b, h⟩ := Topology.CWComplex.exists_cellFrontier_one_eq k
  rw [h, ← openCell_zero_eq_closedCell, ← openCell_zero_eq_closedCell]
  refine Disjoint.union_left ?_ ?_ <;>
    exact disjoint_openCell_of_ne (by simp)

omit [T2Space X] in
/-- Distinct closed edges meet an open edge only if they are the same edge. -/
theorem disjoint_closedCell_openCell {k j : cell (univ : Set X) 1} (hkj : k ≠ j) :
    Disjoint (closedCell 1 k) (openCell 1 j) := by
  rw [← cellFrontier_union_openCell_eq_closedCell]
  exact (disjoint_cellFrontier_openCell k j).union_left
    (disjoint_openCell_of_ne (by simpa using hkj))

/-- In a complex of dimension at most one, every open edge is open. -/
theorem isOpen_openCell (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n))
    (j : cell (univ : Set X) 1) : IsOpen (openCell 1 j) := by
  rw [← isClosed_compl_iff]
  refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
    (subset_univ _) fun n hn k ↦ Or.inr ?_
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    by_cases hkj : k = j
    · subst hkj
      have : (openCell 1 k)ᶜ ∩ closedCell 1 k = cellFrontier 1 k := by
        rw [← cellFrontier_union_openCell_eq_closedCell]
        ext y
        simp only [mem_inter_iff, mem_compl_iff, mem_union]
        constructor
        · rintro ⟨h1, h2 | h2⟩
          · exact h2
          · exact absurd h2 h1
        · intro hy
          exact ⟨fun h' ↦ (disjoint_cellFrontier_openCell k k).le_bot ⟨hy, h'⟩, Or.inl hy⟩
      rw [this]
      exact isClosed_cellFrontier
    · rw [inter_eq_right.mpr (disjoint_closedCell_openCell hkj).subset_compl_right]
      exact isClosed_closedCell
  · exact ((h n hn2).false k).elim

/-- A CW-complex of dimension at most one is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_dim_le_one (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n)) :
    FrechetUrysohnSpace X := by
  refine ⟨fun s x hx ↦ ?_⟩
  let K (j : cell (univ : Set X) 1) : Set (Fin 1 → ℝ) :=
    closedBall 0 1 ∩ closure (closedBall 0 1 ∩ map 1 j ⁻¹' s)
  let A (j : cell (univ : Set X) 1) : Set X := map 1 j '' K j
  let B : Set X := s ∪ ⋃ j, A j
  have hA : ∀ j, IsClosed (A j) := fun j ↦
    (((isCompact_closedBall _ _).inter_right isClosed_closure).image_of_continuousOn
      ((continuousOn 1 j).mono inter_subset_left)).isClosed
  have hAc : ∀ j, A j ⊆ closedCell 1 j := fun j ↦ image_mono inter_subset_left
  have hB : IsClosed B := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n hn j ↦ Or.inr ?_
    rcases Nat.lt_or_ge n 2 with hn2 | hn2
    · obtain rfl : n = 1 := by omega
      have heq : B ∩ closedCell 1 j = A j ∪ (B ∩ cellFrontier 1 j) := by
        refine Subset.antisymm ?_ (union_subset (subset_inter
          (subset_union_of_subset_right (subset_iUnion A j) s) (hAc j))
          (inter_subset_inter_right _ (cellFrontier_subset_closedCell 1 j)))
        rintro y ⟨hyB, hyc⟩
        rw [← cellFrontier_union_openCell_eq_closedCell] at hyc
        rcases hyc with hyf | hyo
        · exact Or.inr ⟨hyB, hyf⟩
        left
        obtain ⟨t, ht, rfl⟩ := hyo
        rcases hyB with hys | hyA
        · exact ⟨t, ⟨ball_subset_closedBall ht,
            subset_closure ⟨ball_subset_closedBall ht, hys⟩⟩, rfl⟩
        obtain ⟨k, hk⟩ := mem_iUnion.mp hyA
        by_cases hkj : k = j
        · exact hkj ▸ hk
        exact ((disjoint_closedCell_openCell hkj).le_bot
          ⟨hAc k hk, mem_image_of_mem _ ht⟩).elim
      rw [heq]
      refine (hA j).union (Finite.isClosed ?_)
      refine Finite.subset ?_ inter_subset_right
      rw [cellFrontier_one_eq]
      exact (toFinite _).image _
    · exact ((h n hn2).false j).elim
  rcases closure_minimal (subset_union_left : s ⊆ B) hB hx with hxs | hxA
  · exact subset_seqClosure hxs
  obtain ⟨j, t, ⟨htb, htc⟩, rfl⟩ := mem_iUnion.mp hxA
  obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp htc
  refine ⟨fun k ↦ map 1 j (u k), fun k ↦ (hu k).2, ?_⟩
  exact ((continuousOn 1 j) t htb).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨hut, Eventually.of_forall fun k ↦ (hu k).1⟩)

/-- In a complex of dimension at most one, a countable family of dense open sets has a common
point in every open set meeting an open edge. -/
theorem inter_iInter_nonempty_of_openCell (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n))
    {f : ℕ → Set X} (hfo : ∀ m, IsOpen (f m)) (hfd : ∀ m, Dense (f m)) {V : Set X}
    (hV : IsOpen V) (j : cell (univ : Set X) 1) (hVj : (V ∩ openCell 1 j).Nonempty) :
    (V ∩ ⋂ m, f m).Nonempty := by
  let φ := map 1 j
  have hφc : ContinuousOn φ (ball 0 1) := (continuousOn 1 j).mono ball_subset_closedBall
  have htarget : φ.target = openCell 1 j := by
    rw [← φ.image_source_eq_target, source_eq]
    rfl
  have himage : ∀ W : Set (Fin 1 → ℝ), W ⊆ ball 0 1 → IsOpen W → IsOpen (φ '' W) := by
    intro W hWb hWo
    rw [φ.image_eq_target_inter_inv_preimage (by rwa [source_eq])]
    refine (continuousOn_symm 1 j).isOpen_inter_preimage ?_ hWo
    rw [htarget]
    exact isOpen_openCell h j
  let O (m : ℕ) : Set (Fin 1 → ℝ) := (ball 0 1 ∩ φ ⁻¹' f m) ∪ (closedBall 0 1)ᶜ
  have hOo : ∀ m, IsOpen (O m) := fun m ↦
    (hφc.isOpen_inter_preimage isOpen_ball (hfo m)).union isClosed_closedBall.isOpen_compl
  have hOd : ∀ m, Dense (O m) := by
    intro m
    rw [dense_iff_inter_open]
    intro W hWo ⟨w, hw⟩
    by_cases hWc : W ⊆ closedBall 0 1
    · have hWb : W ⊆ ball 0 1 := by
        rw [← interior_closedBall (0 : Fin 1 → ℝ) one_ne_zero]
        exact interior_maximal hWc hWo
      obtain ⟨_, ⟨z, hzW, rfl⟩, hzf⟩ :=
        (hfd m).inter_open_nonempty _ (himage W hWb hWo) ⟨φ w, mem_image_of_mem φ hw⟩
      exact ⟨z, hzW, Or.inl ⟨hWb hzW, hzf⟩⟩
    · obtain ⟨z, hzW, hz⟩ := not_subset.mp hWc
      exact ⟨z, hzW, Or.inr hz⟩
  have hd : Dense (⋂ m, O m) := dense_iInter_of_isOpen hOo hOd
  obtain ⟨_, hyV, t, ht, rfl⟩ := hVj
  obtain ⟨z, ⟨hzb, hzV⟩, hzO⟩ :=
    hd.inter_open_nonempty _ (hφc.isOpen_inter_preimage isOpen_ball hV) ⟨t, ht, hyV⟩
  refine ⟨φ z, hzV, mem_iInter.mpr fun m ↦ ?_⟩
  rcases mem_iInter.mp hzO m with hz | hz
  · exact hz.2
  · exact (hz (ball_subset_closedBall hzb)).elim

/-- A CW-complex of dimension at most one is a Baire space. -/
theorem baireSpace_of_dim_le_one (h : ∀ n, 2 ≤ n → IsEmpty (cell (univ : Set X) n)) :
    BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨y, hyU⟩
  have hy : y ∈ ⋃ (n : ℕ) (j : cell (univ : Set X) n), openCell n j := by
    rw [Topology.CWComplex.iUnion_openCell_eq_complex]
    exact mem_univ y
  obtain ⟨n, j, hyj⟩ := mem_iUnion₂.mp hy
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · rcases Nat.lt_or_ge n 1 with hn1 | hn1
    · obtain rfl : n = 0 := by omega
      by_cases hfr : ∃ k : cell (univ : Set X) 1, y ∈ cellFrontier 1 k
      · obtain ⟨k, u, hu, rfl⟩ := hfr
        have hub : u ∈ closedBall (0 : Fin 1 → ℝ) 1 := sphere_subset_closedBall hu
        have hpre : map 1 k ⁻¹' U ∈ 𝓝[ball 0 1] u :=
          nhdsWithin_mono _ ball_subset_closedBall
            (((continuousOn 1 k) u hub).preimage_mem_nhdsWithin (hU.mem_nhds hyU))
        have hne : (𝓝[ball (0 : Fin 1 → ℝ) 1] u).NeBot := by
          rw [← mem_closure_iff_nhdsWithin_neBot, closure_ball _ one_ne_zero]
          exact hub
        obtain ⟨t, htU, htb⟩ := Filter.nonempty_of_mem (inter_mem hpre self_mem_nhdsWithin)
        exact inter_iInter_nonempty_of_openCell h hfo hfd hU k
          ⟨map 1 k t, htU, mem_image_of_mem _ htb⟩
      · push Not at hfr
        have hyo : IsOpen ({y} : Set X) := by
          rw [← isClosed_compl_iff]
          refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
            (subset_univ _) fun m hm k ↦ Or.inr ?_
          rcases Nat.lt_or_ge m 2 with hm2 | hm2
          · obtain rfl : m = 1 := by omega
            have hyk : y ∉ closedCell 1 k := by
              rw [← cellFrontier_union_openCell_eq_closedCell]
              rintro (hf | ho)
              · exact hfr k hf
              · exact (disjoint_openCell_of_ne (by simp)).le_bot ⟨hyj, ho⟩
            rw [inter_eq_right.mpr (subset_compl_singleton_iff.mpr hyk)]
            exact isClosed_closedCell
          · exact ((h m hm2).false k).elim
        refine ⟨y, hyU, mem_iInter.mpr fun m ↦ ?_⟩
        obtain ⟨z, hz, hzf⟩ := (hfd m).inter_open_nonempty _ hyo ⟨y, rfl⟩
        rw [mem_singleton_iff.mp hz] at hzf
        exact hzf
    · obtain rfl : n = 1 := by omega
      exact inter_iInter_nonempty_of_openCell h hfo hfd hU j ⟨y, hyU, hyj⟩
  · exact ((h n hn2).false j).elim

end TopologyByExample.CWDispersion
