/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Compactness.Compact

/-!
# A countable selection lemma for compact topological groups

Let `K` be a compact topological group and `(X i)` a family of subsets of `K`, each of which is
stable under right multiplication by some `G_δ`-set `P i` containing `1`. Then countably many
of the `X i` already have the whole union `⋃ i, X i` in the closure of their union
(`exists_countable_subset_closure_iUnion`). No separation axiom is assumed.

This is closely related to the compact case of a theorem of V. V. Uspenskii (*On continuous
images of Lindelöf topological groups*, Dokl. Akad. Nauk SSSR 285 (1985), Theorem 2(1)): in a
topological group that is a Lindelöf `Σ`-space (all spaces completely regular there), every family
of `G_δ` sets has a countable subfamily whose union has the same closure. Each `X i` here is the
union of the `G_δ` sets `x * P i` with `x ∈ X i`. The lemma is used for the theorem that a
Tychonoff paratopological group with a nonempty compact subset of countable character is Moscow
(Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 6.4.8). The argument
below is the agents' own, not Uspenskii's: it avoids quotient groups and separation axioms. It is
not claimed as new.

## Proof

A *chain* is a sequence `c j` of open symmetric neighbourhoods of `1` with
`c (j + 1) * c (j + 1) ⊆ c j`. Every sequence of open neighbourhoods of `1` contains termwise a
chain. For a chain `c`, compactness gives finitely many translates `k * c (j + 1)` covering
`K`; choosing one index `i` for each translate that meets some `X i` produces a countable set
of indices `J` such that every `a ∈ X i` has, for every `j`, a point of some `X i'` (`i' ∈ J`)
in `a * c j`.

We build chains `cⁿ` and countable sets `Jₙ` (selected for `cⁿ`) recursively, shrinking
`cⁿ⁺¹` so that `⋂ⱼ cⁿ⁺¹ j` lies in `⋂_{i ∈ Jₙ} P i`, a `G_δ`-set. Let `J = ⋃ₙ Jₙ` and
`N = ⋂ₙ ⋂ⱼ cⁿ j`; then `N` is symmetric and lies in `P i` for every `i ∈ J`. Given `a ∈ X i`
and an open `a * M ∋ a`, the open set `M * N` contains `N = ⋂ₖ closure (cᵏ k)`, so by
compactness it contains some `cᵏ k`. A selected point `a * u ∈ X i'` with `u = m * z ∈ M * N`
gives `a * m = (a * u) * z⁻¹ ∈ X i'`, a point of `⋃_{i ∈ J} X i` in `a * M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Pointwise

namespace TopologyByExample.OpenProblems.Solutions.Moscow

variable {K : Type*} [Group K] [TopologicalSpace K]

/-- A *chain* of neighbourhoods of `1`: open, symmetric, each square inside the previous term. -/
def IsNhdsChain (c : ℕ → Set K) : Prop :=
  ∀ j, IsOpen (c j) ∧ (1 : K) ∈ c j ∧ (∀ x ∈ c j, x⁻¹ ∈ c j) ∧
    ∀ a ∈ c (j + 1), ∀ b ∈ c (j + 1), a * b ∈ c j

/-- The terms of a chain decrease. -/
lemma IsNhdsChain.succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) : c (j + 1) ⊆ c j :=
  fun x hx => by simpa using (hc j).2.2.2 x hx 1 (hc (j + 1)).2.1

/-- A chain is antitone. -/
lemma IsNhdsChain.antitone {c : ℕ → Set K} (hc : IsNhdsChain c) : Antitone c :=
  antitone_nat_of_succ_le hc.succ_subset

variable [IsTopologicalGroup K]

/-- The closure of a term of a chain lies in the previous term. -/
lemma IsNhdsChain.closure_succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) :
    closure (c (j + 1)) ⊆ c j := by
  intro x hx
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hx ((fun y => x⁻¹ * y) ⁻¹' c (j + 1))
    ((hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
    (by simpa using (hc (j + 1)).2.1)
  have := (hc j).2.2.2 y hy2 _ ((hc (j + 1)).2.2.1 _ hy1)
  simpa using this

/-- A symmetric open neighbourhood of `1` whose products lie in a given open neighbourhood. -/
lemma exists_half {U : Set K} (hU : IsOpen U) (h1 : (1 : K) ∈ U) :
    ∃ V : Set K, IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧
      ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  refine ⟨V ∩ V⁻¹, hVo.inter hVo.inv, ⟨hV1, by simpa using hV1⟩, ?_, ?_⟩
  · rintro x ⟨hx, hx'⟩
    exact ⟨hx', by simpa using hx⟩
  · rintro a ⟨ha, -⟩ b ⟨hb, -⟩
    exact hVU (Set.mul_mem_mul ha hb)

/-- Every sequence of open neighbourhoods of `1` contains, termwise, a chain. -/
lemma exists_chain_subset (O : ℕ → Set K) (hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) :
    ∃ c : ℕ → Set K, IsNhdsChain c ∧ ∀ j, c j ⊆ O j := by
  have hstep : ∀ U : Set K, ∃ V : Set K, IsOpen U → (1 : K) ∈ U →
      IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧ ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := fun U => by
    by_cases hU : IsOpen U ∧ (1 : K) ∈ U
    · obtain ⟨V, hV⟩ := exists_half hU.1 hU.2
      exact ⟨V, fun _ _ => hV⟩
    · exact ⟨U, fun h1 h2 => absurd ⟨h1, h2⟩ hU⟩
  choose h hh using hstep
  have hsub : ∀ U : Set K, IsOpen U → (1 : K) ∈ U → h U ⊆ U := fun U h1 h2 x hx => by
    simpa using (hh U h1 h2).2.2.2 x hx 1 (hh U h1 h2).2.1
  obtain ⟨d, hd0, hd⟩ : ∃ d : ℕ → Set K, d 0 = h (O 0) ∧ ∀ j, d (j + 1) = h (d j ∩ O (j + 1)) :=
    ⟨fun n => Nat.rec (h (O 0)) (fun j U => h (U ∩ O (j + 1))) n, rfl, fun _ => rfl⟩
  have hd1 : ∀ j, IsOpen (d j) ∧ (1 : K) ∈ d j := by
    intro j
    induction j with
    | zero => rw [hd0]; exact ⟨(hh _ (hO 0).1 (hO 0).2).1, (hh _ (hO 0).1 (hO 0).2).2.1⟩
    | succ j ih =>
      have h1 := hh _ (ih.1.inter (hO (j + 1)).1) ⟨ih.2, (hO (j + 1)).2⟩
      rw [hd]; exact ⟨h1.1, h1.2.1⟩
  have hdd : ∀ j, IsOpen (d j ∩ O (j + 1)) ∧ (1 : K) ∈ d j ∩ O (j + 1) := fun j =>
    ⟨(hd1 j).1.inter (hO (j + 1)).1, ⟨(hd1 j).2, (hO (j + 1)).2⟩⟩
  refine ⟨d, fun j => ⟨(hd1 j).1, (hd1 j).2, ?_, ?_⟩, fun j => ?_⟩
  · cases j with
    | zero => rw [hd0]; exact (hh _ (hO 0).1 (hO 0).2).2.2.1
    | succ j => rw [hd]; exact (hh _ (hdd j).1 (hdd j).2).2.2.1
  · intro a ha b hb
    rw [hd] at ha hb
    exact ((hh _ (hdd j).1 (hdd j).2).2.2.2 a ha b hb).1
  · cases j with
    | zero => rw [hd0]; exact hsub _ (hO 0).1 (hO 0).2
    | succ j => rw [hd]; exact fun x hx => (hsub _ (hdd j).1 (hdd j).2 hx).2

variable [CompactSpace K]

/-- For a chain `c`, countably many indices suffice to meet every set `a * c j` with
`a ∈ X i`. -/
lemma exists_countable_select {ι : Type*} (X : ι → Set K) {c : ℕ → Set K} (hc : IsNhdsChain c) :
    ∃ J : Set ι, J.Countable ∧ ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i' := by
  have hcov : ∀ j, ∃ t : Finset K, univ ⊆ ⋃ k ∈ t, (fun y => k⁻¹ * y) ⁻¹' c (j + 1) :=
    fun j => isCompact_univ.elim_finite_subcover (fun k : K => (fun y => k⁻¹ * y) ⁻¹' c (j + 1))
      (fun k => (hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
      (fun y _ => mem_iUnion.2 ⟨y, by simpa using (hc (j + 1)).2.1⟩)
  choose t ht using hcov
  classical
  let S : ℕ → K → Set ι := fun j k =>
    if hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) then {hk.choose} else ∅
  refine ⟨⋃ j, ⋃ k ∈ t j, S j k, countable_iUnion fun j => (t j).countable_toSet.biUnion
    fun k _ => ?_, ?_⟩
  · dsimp only [S]; split_ifs
    · exact countable_singleton _
    · exact countable_empty
  · intro i a ha j
    obtain ⟨k, hkt, hka⟩ := mem_iUnion₂.1 (ht j (mem_univ a))
    have hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) := ⟨i, a, ha, hka⟩
    obtain ⟨hx, hkx⟩ := hk.choose_spec.choose_spec
    refine ⟨hk.choose, mem_iUnion.2 ⟨j, mem_iUnion₂.2 ⟨k, hkt, ?_⟩⟩,
      a⁻¹ * hk.choose_spec.choose, ?_, by simpa using hx⟩
    · simp [S, hk]
    · have := (hc j).2.2.2 _ ((hc (j + 1)).2.2.1 _ hka) _ hkx
      simpa [mul_assoc] using this

/-- **Countable selection in a compact group.** If each `X i` is stable under right
multiplication by a `G_δ`-set containing `1`, then countably many of the `X i` have the whole
union in the closure of their union. -/
theorem exists_countable_subset_closure_iUnion {ι : Type*} (X : ι → Set K)
    (hX : ∀ i, ∃ P : Set K, IsGδ P ∧ (1 : K) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) :
    ∃ J : Set ι, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i) := by
  choose P hPg hP1 hPX using hX
  -- selection, shrinking and chain operators as total functions
  have hJ : ∀ c : ℕ → Set K, ∃ J : Set ι, J.Countable ∧
      (IsNhdsChain c → ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i') := fun c => by
    by_cases hc : IsNhdsChain c
    · obtain ⟨J, h1, h2⟩ := exists_countable_select X hc
      exact ⟨J, h1, fun _ => h2⟩
    · exact ⟨∅, countable_empty, fun h => absurd h hc⟩
  choose Jf hJc hJs using hJ
  have hQ : ∀ J : Set ι, ∃ Q : ℕ → Set K, J.Countable →
      (∀ j, IsOpen (Q j) ∧ (1 : K) ∈ Q j) ∧ ∀ i ∈ J, ⋂ j, Q j ⊆ P i := fun J => by
    by_cases hJ : J.Countable
    · obtain ⟨Q, hQo, hQ⟩ := isGδ_iff_eq_iInter_nat.1
        (IsGδ.biInter hJ (t := fun i _ => P i) fun i _ => hPg i)
      have h1 : (1 : K) ∈ ⋂ i ∈ J, P i := mem_iInter₂.2 fun i _ => hP1 i
      rw [hQ] at h1
      refine ⟨Q, fun _ => ⟨fun j => ⟨hQo j, mem_iInter.1 h1 j⟩, fun i hi => ?_⟩⟩
      rw [← hQ]
      exact biInter_subset_of_mem hi
    · exact ⟨fun _ => univ, fun h => absurd h hJ⟩
  choose Qf hQf using hQ
  have hC : ∀ O : ℕ → Set K, ∃ c : ℕ → Set K, (∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) →
      IsNhdsChain c ∧ ∀ j, c j ⊆ O j := fun O => by
    by_cases hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j
    · obtain ⟨c, h1, h2⟩ := exists_chain_subset O hO
      exact ⟨c, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨O, fun h => absurd h hO⟩
  choose Cf hCf using hC
  -- the stages
  obtain ⟨s, hs0, hs⟩ : ∃ s : ℕ → ℕ → Set K, s 0 = Cf (fun _ => univ) ∧
      ∀ n, s (n + 1) = Cf (fun j => s n j ∩ Qf (Jf (s n)) j) :=
    ⟨fun n => Nat.rec (Cf fun _ => univ) (fun _ c => Cf fun j => c j ∩ Qf (Jf c) j) n,
      rfl, fun _ => rfl⟩
  have hchain : ∀ n, IsNhdsChain (s n) ∧
      ∀ j, s (n + 1) j ⊆ s n j ∩ Qf (Jf (s n)) j := by
    intro n
    induction n with
    | zero =>
      have h0 : IsNhdsChain (s 0) := by
        rw [hs0]; exact (hCf _ fun _ => ⟨isOpen_univ, mem_univ _⟩).1
      have hO : ∀ j, IsOpen (s 0 j ∩ Qf (Jf (s 0)) j) ∧ (1 : K) ∈ s 0 j ∩ Qf (Jf (s 0)) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs]; exact (hCf _ hO).2⟩
    | succ n ih =>
      have h0 : IsNhdsChain (s (n + 1)) := by
        have hO : ∀ j, IsOpen (s n j ∩ Qf (Jf (s n)) j) ∧ (1 : K) ∈ s n j ∩ Qf (Jf (s n)) j :=
          fun j => ⟨(ih.1 j).1.inter ((hQf _ (hJc _)).1 j).1, (ih.1 j).2.1,
            ((hQf _ (hJc _)).1 j).2⟩
        rw [hs]; exact (hCf _ hO).1
      have hO : ∀ j, IsOpen (s (n + 1) j ∩ Qf (Jf (s (n + 1))) j) ∧
          (1 : K) ∈ s (n + 1) j ∩ Qf (Jf (s (n + 1))) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs (n + 1)]; exact (hCf _ hO).2⟩
  have hmono : ∀ {n m j k : ℕ}, n ≤ m → j ≤ k → s m k ⊆ s n j := by
    intro n m j k hnm hjk
    have hn : Antitone fun n => s n j :=
      antitone_nat_of_succ_le fun n => fun x hx => ((hchain n).2 j hx).1
    exact ((hchain m).1.antitone hjk).trans (hn hnm)
  set N : Set K := ⋂ n, ⋂ j, s n j with hN
  have hNinv : ∀ z ∈ N, z⁻¹ ∈ N := fun z hz => mem_iInter₂.2 fun n j =>
    ((hchain n).1 j).2.2.1 z (mem_iInter₂.1 hz n j)
  have hNP : ∀ n, ∀ i ∈ Jf (s n), N ⊆ P i := fun n i hi z hz =>
    (hQf _ (hJc _)).2 i hi (mem_iInter.2 fun j => ((hchain n).2 j (mem_iInter₂.1 hz _ j)).2)
  refine ⟨⋃ n, Jf (s n), countable_iUnion fun n => hJc (s n), ?_⟩
  intro a ha
  obtain ⟨i, hai⟩ := mem_iUnion.1 ha
  refine mem_closure_iff.2 fun O hO haO => ?_
  set M : Set K := (fun y => a * y) ⁻¹' O with hM
  have hMo : IsOpen M := hO.preimage (continuous_const.mul continuous_id)
  have hM1 : (1 : K) ∈ M := by simpa [hM] using haO
  -- some stage lies inside `M * N`
  obtain ⟨k, hk⟩ : ∃ k, closure (s k k) ⊆ M * N := by
    refine exists_subset_nhds_of_compactSpace (Antitone.directed_ge fun p q hpq =>
      closure_mono (hmono hpq hpq)) (fun _ => isClosed_closure)
      ((hMo.mul_right).mem_nhdsSet.2 ?_)
    intro z hz
    refine ⟨1, hM1, z, mem_iInter₂.2 fun n j => ?_, one_mul z⟩
    have hzk := mem_iInter.1 hz (max n (j + 1))
    exact (hchain n).1.closure_succ_subset j
      (closure_mono (hmono (le_max_left _ _) (le_max_right _ _)) hzk)
  obtain ⟨i', hi', u, hu, hau⟩ := hJs (s k) (hchain k).1 i a hai k
  obtain ⟨m, hm, z, hz, rfl⟩ := hk (subset_closure hu)
  refine ⟨a * m, hm, mem_iUnion₂.2 ⟨i', mem_iUnion.2 ⟨k, hi'⟩, ?_⟩⟩
  have := hPX i' _ hau z⁻¹ (hNP k i' hi' (hNinv z hz))
  simpa [mul_assoc] using this

end TopologyByExample.OpenProblems.Solutions.Moscow
