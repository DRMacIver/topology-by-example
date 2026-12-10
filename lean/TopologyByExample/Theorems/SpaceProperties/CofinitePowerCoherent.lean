/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.CofiniteTopology

/-!
# A countable power of a coherent space need not be coherent

Problem TBE-OP-4933 asks whether `X^ℕ` is coherent whenever `X` is coherent, coherence meaning
that the intersection of two compact saturated sets is compact. The answer is no.

Let `X` be `ℕ` with the cofinite topology. Every subset of `X` is compact, so `X` is coherent.
In `X^ℕ`, which is `T₁`, every set is saturated. Let `sₙ` be the sequence with `sₙ 0 = n`,
`sₙ (n + 1) = 1` and all other coordinates `0`. It converges both to the constant sequence `p = 0`
and to the sequence `q` that is `1` at `0` and `0` elsewhere: the coordinate `0` tends to every
point of the cofinite topology, and every other coordinate is eventually `0`. Hence the sets
`insert p (range s)` and `insert q (range s)` are compact, while their intersection `range s` is
not: the open sets `{u | u (n + 1) ≠ 0}` cover it and each contains exactly one `sₘ`.

## References and sources

This question comes from the project's own search for operator transfers; no published source is
involved. The counterexample was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SpaceProperties.CofinitePowerCoherent

/-- The natural numbers with the cofinite topology. -/
abbrev X : Type := _root_.CofiniteTopology ℕ

/-- The sequence `sₙ`: `n` at coordinate `0`, `1` at coordinate `n + 1`, `0` elsewhere. -/
def s (n : ℕ) : ℕ → X := fun j =>
  _root_.CofiniteTopology.of (if j = 0 then n else if j = n + 1 then 1 else 0)

/-- The point `a` at coordinate `0` and `0` elsewhere. -/
def pt (a : ℕ) : ℕ → X := fun j => _root_.CofiniteTopology.of (if j = 0 then a else 0)

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 {Y : Type} [TopologicalSpace Y] [T1Space Y] (S : Set Y) :
    TopologyByExample.IsSaturated S :=
  TopologyByExample.isSaturated_iff_forall_specLE.2 fun _ ha _ hab =>
    (specializes_iff_eq.1 (TopologyByExample.specLE_iff_specializes.1 hab)) ▸ ha

/-- The sequence `s` converges to `pt a` for every `a`. -/
theorem tendsto_s (a : ℕ) : Tendsto s atTop (𝓝 (pt a)) := by
  refine tendsto_pi_nhds.2 fun j => ?_
  rcases j with _ | k
  · simp only [s, pt, ite_true]
    rw [_root_.CofiniteTopology.nhds_eq]
    exact (_root_.CofiniteTopology.of.injective.tendsto_cofinite.mono_left
      atTop_le_cofinite).mono_right le_sup_right
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, pt, show k ≠ n by omega]

/-- The range of `s` is not compact. -/
theorem not_isCompact_range_s : ¬ IsCompact (range s) := by
  intro hK
  let U : ℕ → Set (ℕ → X) := fun n =>
    (fun u => u (n + 1)) ⁻¹' {_root_.CofiniteTopology.of 0}ᶜ
  have hU : ∀ n, IsOpen (U n) := fun n =>
    isOpen_compl_singleton.preimage (continuous_apply (n + 1))
  have hmem : ∀ m n, s m ∈ U n ↔ m = n := fun m n => by
    by_cases h : m = n
    · subst h; simp [U, s]
    · simp [U, s, h, Ne.symm h]
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU (by
    rintro _ ⟨m, rfl⟩; exact mem_iUnion.2 ⟨m, (hmem m m).2 rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.1 (ht ⟨m, rfl⟩)
  exact hm ((hmem m i).1 hsi ▸ hi)

/-- The countable power of `CofiniteTopology ℕ` is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace (ℕ → CofiniteTopology ℕ) := by
  intro h
  have hnot : ∀ a, pt a ∉ range s := by
    rintro a ⟨n, hn⟩
    have := congrFun hn (n + 1)
    simp [s, pt] at this
  have hinter : insert (pt 0) (range s) ∩ insert (pt 1) (range s) = range s := by
    ext u
    constructor
    · rintro ⟨h0 | h0, h1 | h1⟩
      · subst h0
        have := congrFun h1 0
        simp [pt] at this
      all_goals assumption
    · exact fun hu ↦ ⟨Or.inr hu, Or.inr hu⟩
  have hcomp := h.isCompact_inter _ _ (tendsto_s 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_s 1).isCompact_insert_range (isSaturated_of_t1 _)
  rw [hinter] at hcomp
  exact not_isCompact_range_s hcomp

private theorem isPreconnected_of_inter_nonempty {X : Type*} [TopologicalSpace X] {s : Set X}
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → (s ∩ U).Nonempty → (s ∩ V).Nonempty →
      (s ∩ (U ∩ V)).Nonempty) : IsPreconnected s := by
  intro U V hU hV hsub hsU hsV
  exact h U V hU hV hsU hsV

/-- The countable power `(CofiniteTopology ℕ)^ℕ` is not biconnected, because the fibers
`{f | f 0 = 0}` and `{f | f 0 ≠ 0}` form a partition into two nontrivial connected sets. -/
public theorem not_biconnectedSpace : ¬ BiconnectedSpace (ℕ → _root_.CofiniteTopology ℕ) := by
  intro hb
  let z0 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 0
  let z1 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 1
  let s : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 = z0}
  let t : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 ≠ z0}
  have hne_cof (A B : Set (_root_.CofiniteTopology ℕ)) (hA : IsOpen A) (hB : IsOpen B)
      (hAne : A.Nonempty) (hBne : B.Nonempty) : (A ∩ B ∩ {z0}ᶜ).Nonempty := by
    have hAc : Aᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hA) hAne
    have hBc : Bᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hB) hBne
    have hfin : (Aᶜ ∪ Bᶜ ∪ {z0}).Finite := (hAc.union hBc).union (Set.finite_singleton z0)
    have hinf : (univ : Set (_root_.CofiniteTopology ℕ)).Infinite := Set.infinite_univ
    obtain ⟨x, -, hx⟩ := (hinf.sdiff hfin).nonempty
    simp only [mem_union, mem_compl_iff, mem_singleton_iff, not_or, not_not] at hx
    exact ⟨x, ⟨hx.1.1, hx.1.2⟩, hx.2⟩
  have hs_conn : IsPreconnected s := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hfs, hfU⟩ ⟨g, hgs, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x = z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hi0 : i = 0
      · subst hi0
        exact ⟨z0, fun _ ↦ rfl, fun hI ↦ hfs ▸ (hu 0 hI).2, fun hJ ↦ hgs ▸ (hv 0 hJ).2⟩
      · by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
        · obtain ⟨x, ⟨hx1, hx2⟩, -⟩ :=
            hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
          exact ⟨x, fun h ↦ absurd h hi0, fun _ ↦ hx1, fun _ ↦ hx2⟩
        · exact ⟨f i, fun h ↦ absurd h hi0, fun _ ↦ (hu i hI).2, fun h ↦ absurd h hJ⟩
        · exact ⟨g i, fun h ↦ absurd h hi0, fun h ↦ absurd h hI, fun _ ↦ (hv i hJ).2⟩
        · exact ⟨z0, fun _ ↦ rfl, fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have ht_conn : IsPreconnected t := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hft, hfU⟩ ⟨g, hgt, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x ≠ z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
      · obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ :=
          hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun _ ↦ hx2⟩
      · obtain ⟨x, ⟨hx1, -⟩, hxne⟩ :=
          hne_cof (u i) univ (hu i hI).1 isOpen_univ ⟨f i, (hu i hI).2⟩ ⟨z0, trivial⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun h ↦ absurd h hJ⟩
      · obtain ⟨x, ⟨-, hx2⟩, hxne⟩ :=
          hne_cof univ (v i) isOpen_univ (hv i hJ).1 ⟨z0, trivial⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun h ↦ absurd h hI, fun _ ↦ hx2⟩
      · exact ⟨z1, fun _ h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h),
          fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have hdisj : Disjoint s t := Set.disjoint_left.mpr fun _ hs ht ↦ ht hs
  have hunion : s ∪ t = univ := eq_univ_of_forall fun f ↦ em (f 0 = z0)
  have hpart := hb.partition_subsingleton s t hs_conn ht_conn hdisj hunion
  rcases hpart with hs_sub | ht_sub
  · have heq := hs_sub (show (fun _ ↦ z0) ∈ s from rfl)
      (show (fun n ↦ if n = 0 then z0 else z1) ∈ s from rfl)
    have h1 := congrFun heq 1
    exact Nat.zero_ne_one (_root_.CofiniteTopology.of.injective h1)
  · have hne10 : z1 ≠ z0 := fun h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h)
    have heq := ht_sub (show (fun _ ↦ z1) ∈ t from hne10)
      (show (fun n ↦ if n = 0 then z1 else z0) ∈ t from hne10)
    have h1 := congrFun heq 1
    exact hne10 h1

end TopologyByExample.SpaceProperties.CofinitePowerCoherent
