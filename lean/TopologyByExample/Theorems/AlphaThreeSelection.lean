/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeDiscrete
public import TopologyByExample.Theorems.AlphaGame
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Topology.Ultrafilter
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The third α-property from complete normality and discrete layers

A filter containing almost all of each sufficiently late row gives the
selection through an ultrafilter extension. A countably generated filter
inside that extension supplies a decreasing sequence of sets meeting
arbitrarily late rows in infinite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Extend the filter containing almost all of each sufficiently late row.
Every set of the extension still meets arbitrarily late rows infinitely. -/
private theorem row_ultrafilter {x : X} {s : ℕ → Set X}
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    {V : Set X} (hv : ∀ n, (s n \ V).Finite) :
    ∃ p : Ultrafilter X, (p : Filter X) ≤ 𝓝 x ∧ (⋃ n, s n) ∈ p ∧ V ∈ p ∧
      ∀ P ∈ p, ∀ j : ℕ, ∃ n > j, (s n ∩ P).Infinite := by
  let l : Filter X := {
    sets := {P | ∀ᶠ n in atTop, (s n \ P).Finite}
    univ_sets := Eventually.of_forall fun n ↦ by rw [sdiff_univ]; exact finite_empty
    sets_of_superset := fun h he ↦ (show ∀ᶠ n in atTop, _ from h).mono fun _ hn ↦
      hn.subset (sdiff_subset_sdiff_right he)
    inter_sets := fun h k ↦ ((show ∀ᶠ n in atTop, _ from h).and k).mono fun _ hn ↦ by
      rw [sdiff_inter]
      exact hn.1.union hn.2 }
  have hne : l.NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have ht : ∀ᶠ n in atTop, (s n \ ∅).Finite := empty_mem_iff_bot.mpr h
    obtain ⟨n, hn⟩ := ht.exists
    rw [sdiff_empty] at hn
    exact (hs n).2.1 hn
  let p := Ultrafilter.of l
  have hp : (p : Filter X) ≤ l := Ultrafilter.of_le _
  refine ⟨p, hp.trans ?_, hp ?_,
    hp (show ∀ᶠ n in atTop, (s n \ V).Finite from Eventually.of_forall hv), ?_⟩
  · intro U hu
    change ∀ᶠ n in atTop, (s n \ U).Finite
    exact Eventually.of_forall fun n ↦ (hs n).2.2 U hu
  · change ∀ᶠ n in atTop, (s n \ ⋃ j, s j).Finite
    refine Eventually.of_forall fun n ↦ ?_
    rw [sdiff_eq_empty.mpr (subset_iUnion s n)]
    exact finite_empty
  intro P hP j
  by_contra! h
  refine Ultrafilter.compl_mem_iff_notMem.mp (hp ?_) hP
  refine (eventually_gt_atTop j).mono fun n hn ↦ ?_
  rw [Set.sdiff_compl]
  exact h n hn

/-- A countable filter base refining the neighbourhoods inside the
ultrafilter of the given rows yields the third amalgamation. -/
theorem three_of_row_filters
    (h : ∀ (x : X) (s : ℕ → Set X),
      (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) →
      ∃ f : Filter X, f.IsCountablyGenerated ∧ f ≤ 𝓝 x ∧
        ∀ P ∈ f, ∀ j : ℕ, ∃ n > j, (s n ∩ P).Infinite) : Space .three X := by
  constructor
  intro x s hs _
  obtain ⟨f, hf, hfx, hit⟩ := h x s hs
  have hct := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨B, hb⟩ := f.exists_antitone_basis
  choose n hn hi using fun j ↦ hit _ (hb.mem j) j
  let T (j : ℕ) := s (n j) ∩ B j
  have hsub : (⋃ j, T j) ⊆ ⋃ i, s i :=
    iUnion_subset fun j ↦ inter_subset_left.trans (subset_iUnion s _)
  refine ⟨⋃ j, T j, hsub, hct.mono hsub, (hi 0).mono (subset_iUnion T 0), ?_, ?_⟩
  · intro W hw
    obtain ⟨m, hm⟩ := hb.mem_iff.mp (hfx hw)
    refine ((finite_Iio m).biUnion (t := fun j ↦ s (n j) \ W) fun j _ ↦
      (hs (n j)).2.2 W hw).subset ?_
    rintro y ⟨hy, hyw⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge (fun e ↦ hyw (hm (hb.antitone e hj.2))),
      hj.1, hyw⟩
  exact infinite_of_forall_exists_gt fun j ↦
    ⟨n j, (hi j).mono (subset_inter inter_subset_left (subset_iUnion T j)), hn j⟩

/-- A converging ultrafilter supported on a countable set only needs
to contain a countably generated filter converging to the same point. -/
theorem three_of_ultrafilters
    (h : ∀ (x : X) (p : Ultrafilter X), (p : Filter X) ≤ 𝓝 x →
      ∀ C : Set X, C.Countable → C ∈ p →
      ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ 𝓝 x) :
    Space .three X := by
  apply three_of_row_filters
  intro x s hs
  obtain ⟨p, hp, hc, -, hit⟩ := row_ultrafilter hs (V := univ) fun _ ↦ by simp
  obtain ⟨f, hf, hpf, hfx⟩ := h x p hp _ (countable_iUnion fun n ↦ (hs n).1) hc
  exact ⟨f, hf, hfx, fun P hP ↦ hit P (hpf hP)⟩

variable [CompletelyNormalSpace X] [T1Space X] [SigmaDiscreteSpace X]

/-- A relatively compact set absorbing all convergent sets at each point
suffices to amalgamate infinitely many rows in infinite sets. -/
theorem three_of_discrete_absorption (h : ∀ x : X, ∃ V : Set X, WayBelowOpen V univ ∧
    ∀ S : Set X, Converges x S → (S \ V).Finite) : Space .three X := by
  apply three_of_row_filters
  intro x s hs
  obtain ⟨V, hv, ha⟩ := h x
  obtain ⟨p, hp, hc, hpv, hit⟩ := row_ultrafilter hs fun n ↦ ha _ (hs n).2.2
  have hct := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨f, hf, hpf, hfx⟩ := countablyGenerated_of_discrete_cover hp hct hc hv hpv
  exact ⟨f, hf, hfx, fun P hP ↦ hit P (hpf hP)⟩

/-- A completely normal σ-discrete T₁ space with a relatively compact open
neighbourhood at every point has the third α-property. -/
theorem three_of_coreCompact_discrete [CoreCompactSpace X] : Space .three X := by
  apply three_of_discrete_absorption
  intro x
  obtain ⟨V, ho, hx, hv⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨V, hv, fun _ h ↦ h _ (ho.mem_nhds hx)⟩

/-- On completely normal σ-discrete T₁ spaces a winning strategy in the
k-Menger game upgrades the fourth α-property to the third. -/
theorem three_of_game_discrete [Space .four X]
    (h : CoverGames.Wins .compact .fin .history X) : Space .three X := by
  apply three_of_discrete_absorption
  intro x
  obtain ⟨V, hv, -, ha⟩ := CoverGames.relative_absorption h x
  exact ⟨V, hv, ha⟩

/-- A relatively compact countable set already contains a sequence
converging to each point of its closure. -/
theorem seqClosure_of_countable_relative {C : Set X} (hc : C.Countable)
    (hv : WayBelowOpen C univ) : closure C ⊆ seqClosure C := by
  intro x hx
  obtain ⟨p, hpc, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨f, hf, hpf, hfx⟩ := countablyGenerated_of_discrete_cover hp hc hpc hv hpc
  obtain ⟨B, hb⟩ := f.exists_antitone_basis
  choose u hu using fun n ↦ Filter.nonempty_of_mem
    (inter_mem (hpf (hb.mem n)) (show C ∈ (p : Filter X) from hpc))
  refine ⟨u, fun n ↦ (hu n).2, ?_⟩
  intro W hw
  obtain ⟨m, hm⟩ := hb.mem_iff.mp (hfx hw)
  exact (eventually_ge_atTop m).mono fun j hj ↦ hm (hb.antitone hj (hu j).1)

variable [CountablyTightSpace X]

/-- Countable tightness extends the selection to arbitrary subsets. -/
private theorem seqClosure_of_relative {A V : Set X} (ha : A ⊆ V)
    (hv : WayBelowOpen V univ) : closure A ⊆ seqClosure A := by
  intro x hx
  obtain ⟨C, hca, hc, hcx⟩ := CountablyTightSpace.out A x hx
  have hcv := WayBelowOpen.mono (hca.trans ha) hv Subset.rfl
  obtain ⟨u, hu, ht⟩ := seqClosure_of_countable_relative hc hcv hcx
  exact ⟨u, fun n ↦ hca (hu n), ht⟩

/-- In the core-compact case points in a closure are limits of sequences. -/
theorem frechet_of_coreCompact_discrete [CoreCompactSpace X] : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨V, ho, hxv, hv⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  obtain ⟨u, hu, ht⟩ := seqClosure_of_relative inter_subset_right hv (ho.closure_inter ⟨hx, hxv⟩)
  exact ⟨u, fun n ↦ (hu n).1, ht⟩

/-- For compactly coherent spaces the same selection works on compact tests. -/
theorem sequential_of_compactlyCoherent_discrete [CompactlyCoherentSpace X] :
    SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have hv : WayBelowOpen K univ := by
    refine ⟨subset_univ _, fun B ho hcov ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hcov
    obtain ⟨F, hf, hfin, hsub⟩ := hk.elim_finite_subcover_image (c := id) ho
      ((subset_univ K).trans hcov)
    exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩
  have hc : IsClosed (A ∩ K) := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨u, hu, ht⟩ := seqClosure_of_relative inter_subset_right hv hx
    exact ⟨ha (fun n ↦ (hu n).1) ht, hk.isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ (hu n).2)⟩
  rw [← Subtype.preimage_coe_inter_self]
  exact hc.preimage_val

end TopologyByExample.Alpha
