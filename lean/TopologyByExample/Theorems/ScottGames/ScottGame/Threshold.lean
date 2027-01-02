/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Batches
public import TopologyByExample.Theorems.FirstCountableScottPieces

/-!
# The next cardinal and the compact-reply game

For replies of size at most ℵ₁ a win is equivalent to first countability
at the target. For arbitrary compact replies in a locally compact space
we get the same equivalence by playing compact neighbourhoods. For the
relatively closed refinements of PR 3098, forcing eventual inclusion of
the sets in every neighbourhood has an exact order-theoretic meaning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Batches

open FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set X → Prop}

/-- Subsets of an ℵ₁-indexed family. An empty set is allowed in any pointed space. -/
def Small (D : Set X) := ∃ f : OmegaOne × ℕ → X, D ⊆ range f

theorem wins_of_first (h : (𝓝 x).IsCountablyGenerated) : Wins x P := by
  obtain ⟨A, ha⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n _ ↦ A n, fun n _ ↦ ha.mem n, ?_⟩
  intro r hr U hu
  obtain ⟨i, hi⟩ := ha.mem_iff.mp hu
  exact eventually_atTop.mpr ⟨i, fun j hj ↦ (hr j).2.trans ((ha.antitone hj).trans hi)⟩

omit [TopologicalSpace X] in
private theorem run (σ : Strategy X) (F : Set X → Set X) :
    ∃ r : ℕ → Set X, ∀ n, r n = F (σ n fun i ↦ r i) := by
  let f (n : ℕ) (a : ∀ i < n, Set X) := F (σ n fun i ↦ a i i.isLt)
  exact ⟨Nat.lt_wfRel.wf.fix f, fun _ ↦ WellFounded.fix_eq _ _ _⟩

/-- Playing all points of the test set that are permitted in the current
move exhibits an actual countable base on that trace. -/
theorem Hits.countable_trace (h : Hits x P) (D : Set X) (hd : ∀ B ⊆ D, P B) :
    (𝓝[D] x).IsCountablyGenerated := by
  obtain ⟨σ, hu, hw⟩ := h
  obtain ⟨r, he⟩ := run σ (fun U ↦ U ∩ D)
  have hl : Legal P σ r := by
    intro n
    rw [he n]
    exact ⟨hd _ inter_subset_right, inter_subset_left⟩
  suffices (𝓝[D] x).HasBasis (fun _ ↦ True) r from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  constructor
  · intro hv
    obtain ⟨U, hm, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
    obtain ⟨n, hn⟩ := hw _ hl _ hm
    exact ⟨n, trivial, (subset_inter hn (he n ▸ inter_subset_right)).trans hs⟩
  rintro ⟨n, _, hn⟩
  exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
    ⟨_, hu n (fun i ↦ r i), (he n).symm ▸ hn⟩

theorem small_iff_first : Hits x Small ↔ (𝓝 x).IsCountablyGenerated := by
  refine ⟨fun h ↦ ?_, fun h ↦ (wins_of_first h).hits⟩
  have hs (y : X) : Small {y} :=
    ⟨fun _ ↦ y, singleton_subset_iff.mpr ⟨(⊥, 0), rfl⟩⟩
  obtain ⟨u, hu⟩ := h.trace hs
  exact hu.of_small_traces fun f ↦ h.countable_trace (range f) fun _ h' ↦ ⟨f, h'⟩

theorem wins_small_iff_first : Wins x Small ↔ (𝓝 x).IsCountablyGenerated :=
  ⟨fun h ↦ small_iff_first.mp h.hits, wins_of_first⟩

/-- Any class of replies that supplies neighbourhoods gives first countability. -/
theorem Hits.first (h : Hits x P) (hc : ∀ U ∈ 𝓝 x, ∃ K ∈ 𝓝 x, K ⊆ U ∧ P K) :
    (𝓝 x).IsCountablyGenerated := by
  obtain ⟨σ, hu, hw⟩ := h
  choose F hf using fun U ↦
    show ∃ K, U ∈ 𝓝 x → K ∈ 𝓝 x ∧ K ⊆ U ∧ P K from
      (by
        by_cases h : U ∈ 𝓝 x
        · obtain ⟨K, hm, hs, hp⟩ := hc U h
          exact ⟨K, fun _ ↦ ⟨hm, hs, hp⟩⟩
        exact ⟨∅, fun he ↦ (h he).elim⟩)
  obtain ⟨r, he⟩ := run σ F
  have hr (n) : r n ∈ 𝓝 x ∧ r n ⊆ σ n (fun i ↦ r i) ∧ P (r n) := by
    rw [he n]
    exact hf _ (hu _ _)
  have hl : Legal P σ r := fun n ↦ ⟨(hr n).2.2, (hr n).2.1⟩
  suffices (𝓝 x).HasBasis (fun _ ↦ True) r from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hr n).1 hn⟩
  obtain ⟨n, hn⟩ := hw _ hl V hv
  exact ⟨n, trivial, hn⟩

theorem compact_iff_first [LocallyCompactSpace X] :
    Hits x IsCompact ↔ (𝓝 x).IsCountablyGenerated :=
  ⟨fun h ↦ h.first fun _ hu ↦ LocallyCompactSpace.local_compact_nhds _ _ hu,
    fun h ↦ (wins_of_first h).hits⟩

theorem wins_compact_iff_first [LocallyCompactSpace X] :
    Wins x IsCompact ↔ (𝓝 x).IsCountablyGenerated :=
  ⟨fun h ↦ compact_iff_first.mp h.hits, wins_of_first⟩

/-- Relative closedness lets us carry the original countable generators
through every later refinement, discarding those that have left. -/
theorem Generated.restricts {A B : Set X} (h : Generated B) (hr : Restricts A B) :
    Generated A := by
  obtain ⟨C, hc, rfl⟩ := hr
  obtain ⟨D, hd, hs, ht⟩ := h
  refine ⟨D ∩ C, inter_subset_inter hd Subset.rfl, hs.mono inter_subset_left, ?_⟩
  rintro y ⟨hy, hyc⟩
  obtain ⟨d, he, hdy⟩ := mem_saturation_iff.mp (ht hy)
  exact mem_saturation_iff.mpr
    ⟨d, ⟨he, closure_minimal (singleton_subset_iff.mpr hyc) hc hdy⟩, hdy⟩

/-- For relatively closed refinements of a compact set, upper convergence
is equivalent to comparison with every point of the intersection. -/
theorem passage_iff (K : ℕ → Set X) (hk : IsCompact (K 0))
    (hr : ∀ n, Restricts (K (n + 1)) (K n)) :
    (∀ z, (∀ n, z ∈ K n) → SpecLE x z) ↔
      ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, K n ⊆ V := by
  constructor
  · intro h V hv
    have hm : Antitone K := antitone_nat_of_succ_le fun n ↦ (hr n).subset
    by_contra he
    have hn (i : ℕ) : (K i ∩ (interior V)ᶜ).Nonempty := by
      obtain ⟨n, hn, he'⟩ := frequently_atTop.mp (not_eventually.mp he) i
      obtain ⟨y, hy, hy'⟩ := not_subset.mp he'
      exact ⟨y, hm hn hy, fun h ↦ hy' (interior_subset h)⟩
    have hs (i : ℕ) : Restricts (K (i + 1) ∩ (interior V)ᶜ) (K i ∩ (interior V)ᶜ) := by
      obtain ⟨C, hc, hC⟩ := hr i
      exact ⟨C, hc, hC ▸ inter_right_comm _ _ _⟩
    obtain ⟨z, hz⟩ := Restricts.intersection _ (hk.inter_right isOpen_interior.isClosed_compl) hn hs
    exact (hz 0).2 (specLE_iff_forall_isOpen.mp (h z fun n ↦ (hz n).1) _ isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hv))
  intro h z hz
  refine specLE_iff_forall_isOpen.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn⟩ := (h _ (ho.mem_nhds hu)).exists
  exact hn (hz n)

/-- In the positive case, one strategy sees only the pieces played so far.
It works simultaneously for all relatively closed runs starting from a
countably generated piece. Every intersection point has the required order. -/
theorem generated_passage (h : PointWin x) :
    ∃ σ : Strategy X, (∀ n a, σ n a ∈ 𝓝 x) ∧
      ∀ K : ℕ → Set X, IsCompact (K 0) → Generated (K 0) → (K 0).Nonempty →
        (∀ n, Restricts (K (n + 1)) (K n) ∧ (K (n + 1)).Nonempty) →
        (∀ n, K n ⊆ σ n (fun i ↦ K i)) →
          (∃ z, ∀ n, z ∈ K n) ∧ ∀ z, (∀ n, z ∈ K n) → SpecLE x z := by
  obtain ⟨σ, hu, hw⟩ := point_iff_generated.mp h
  refine ⟨σ, hu, fun K hk hg hn hr hm ↦ ?_⟩
  have hg' (n) : Generated (K n) := by
    induction n with
    | zero => exact hg
    | succ n ih => exact ih.restricts (hr n).1
  have hne (n) : (K n).Nonempty := by
    cases n with
    | zero => exact hn
    | succ n => exact (hr n).2
  exact ⟨Restricts.intersection _ hk hne fun n ↦ (hr n).1,
    (passage_iff _ hk fun n ↦ (hr n).1).mpr
      (hw _ fun n ↦ ⟨hg' n, hm n⟩)⟩

end TopologyByExample.ScottGame.Batches
