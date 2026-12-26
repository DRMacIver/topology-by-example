/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.WellFounded
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A countably compact scattered space that is not sequentially compact

Well-order the nonprincipal ultrafilters on the natural numbers. Let `J` be the shortest initial
segment for which there is an infinite set `A` such that every infinite subset of `A` belongs to
some ultrafilter from `J`. The space consists of isolated points, the elements of `A`, and of the
elements of `J`. A neighbourhood of `j` contains all `i ≤ j` and, for each of them, almost all
elements of `A` in the sense of the ultrafilter `i`.

By a diagonal argument every countable subset of `J` is bounded in `J`. Therefore every sequence
has a cluster point. By the choice of `J`, every infinite subset of `A` contains an infinite set
that belongs to no `i ≤ j`, so no sequence of different elements of `A` converges. The space is
`T₀` and not `T₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterChain

open FrontierMined

/-- The nonprincipal ultrafilters. -/
private abbrev Free : Type := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}

private theorem infinite_of_mem (u : Free) {B : Set ℕ} (h : B ∈ u.val) : B.Infinite := fun hB ↦
  Ultrafilter.compl_notMem_iff.mpr h (u.property hB.compl_mem_cofinite)

private theorem exists_free {B : Set ℕ} (hB : B.Infinite) : ∃ u : Free, B ∈ u.val := by
  have := hB.cofinite_inf_principal_neBot
  have h1 := Ultrafilter.of_le (cofinite ⊓ 𝓟 B)
  exact ⟨⟨Ultrafilter.of _, h1.trans inf_le_left⟩, le_principal_iff.mp (h1.trans inf_le_right)⟩

/-- An infinite set contains an infinite set that does not belong to a given ultrafilter. -/
private theorem exists_subset_notMem {B : Set ℕ} (hB : B.Infinite) (u : Free) :
    ∃ C ⊆ B, C.Infinite ∧ C ∉ u.val := by
  let e := hB.natEmbedding
  let f : ℕ → ℕ := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have key (g : ℕ → ℕ) (hg : Function.Injective g) :
      range (f ∘ g) ⊆ B ∧ (range (f ∘ g)).Infinite :=
    ⟨range_subset_iff.mpr fun n ↦ (e (g n)).property, infinite_range_of_injective (hf.comp hg)⟩
  by_cases h : range (f ∘ fun n ↦ 2 * n) ∈ u.val
  · obtain ⟨h1, h2⟩ := key (fun n ↦ 2 * n + 1) fun a b h ↦ by
      have : 2 * a + 1 = 2 * b + 1 := h
      omega
    refine ⟨_, h1, h2, fun h3 ↦ ?_⟩
    obtain ⟨x, ⟨a, ha⟩, b, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem h h3)
    have h4 : 2 * a = 2 * b + 1 := hf (ha.trans hb.symm)
    omega
  · obtain ⟨h1, h2⟩ := key (fun n ↦ 2 * n) fun a b h ↦ by
      have : 2 * a = 2 * b := h
      omega
    exact ⟨_, h1, h2, h⟩

/-- Every infinite subset of `A` belongs to a member of `S`. -/
private def Covers (S : Set Free) (A : Set ℕ) : Prop :=
  ∀ B ⊆ A, B.Infinite → ∃ u ∈ S, B ∈ u.val

/-- A decreasing sequence of infinite sets has an infinite pseudo-intersection. -/
private theorem exists_pseudo {B : ℕ → Set ℕ} (hB : ∀ n, (B n).Infinite) (hanti : Antitone B) :
    ∃ C ⊆ B 0, C.Infinite ∧ ∀ n, (C \ B n).Finite := by
  choose g hg hg' using fun n m ↦ (hB n).exists_gt m
  let b : ℕ → ℕ := fun n ↦ Nat.rec (g 0 0) (fun n m ↦ g (n + 1) m) n
  have hmem (n : ℕ) : b n ∈ B n := by
    cases n with
    | zero => exact hg _ _
    | succ n => exact hg _ _
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun n ↦ hg' _ _
  refine ⟨range b, range_subset_iff.mpr fun n ↦ hanti (Nat.zero_le n) (hmem n),
    infinite_range_of_injective hb.injective, fun n ↦ ?_⟩
  refine ((finite_Iio n).image b).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, not_le.mp fun h ↦ hm (hanti h (hmem m)), rfl⟩

private instance : LinearOrder Free := (exists_wellFoundedLT Free).choose

private instance : WellFoundedLT Free := (exists_wellFoundedLT Free).choose_spec

/-- The conditions on the initial segment and the infinite set. -/
private structure Good (J : Set Free) (A : Set ℕ) : Prop where
  lower : IsLowerSet J
  infinite : A.Infinite
  covers : Covers J A
  minimal : ∀ j ∈ J, ∀ B : Set ℕ, B.Infinite → ¬ Covers (Iio j) B

private theorem exists_good : ∃ J A, Good J A := by
  by_cases h : ∃ j : Free, ∃ A : Set ℕ, A.Infinite ∧ Covers (Iio j) A
  · obtain ⟨A, hA, hc⟩ := WellFounded.min_mem wellFounded_lt {j : Free | ∃ A : Set ℕ, A.Infinite ∧
      Covers (Iio j) A} h
    refine ⟨_, A, IsLowerSet.Iio _, hA, hc, fun j hj B hB hB' ↦ ?_⟩
    exact WellFounded.not_lt_min wellFounded_lt _ (show j ∈ {j : Free | ∃ A : Set ℕ, A.Infinite ∧
      Covers (Iio j) A} from ⟨B, hB, hB'⟩) hj
  · push Not at h
    refine ⟨univ, univ, isLowerSet_univ, infinite_univ, fun B _ hB ↦ ?_, fun j _ B hB ↦ h j B hB⟩
    obtain ⟨u, hu⟩ := exists_free hB
    exact ⟨u, trivial, hu⟩

variable {J : Set Free} {A : Set ℕ}

/-- An infinite set contains an infinite set that belongs to no ultrafilter up to `j`. -/
private theorem Good.exists_avoid (h : Good J A) {j : Free} (hj : j ∈ J) {B : Set ℕ}
    (hB : B.Infinite) : ∃ C ⊆ B, C.Infinite ∧ ∀ i ≤ j, C ∉ i.val := by
  have h1 := h.minimal j hj B hB
  unfold Covers at h1
  push Not at h1
  obtain ⟨D, hDB, hD, hDj⟩ := h1
  obtain ⟨C, hCD, hC, hCj⟩ := exists_subset_notMem hD j
  refine ⟨C, hCD.trans hDB, hC, fun i hi hCi ↦ ?_⟩
  rcases hi.lt_or_eq with h2 | rfl
  · exact hDj i h2 (mem_of_superset hCi hCD)
  · exact hCj hCi

/-- Countable subsets of the initial segment are bounded. -/
private theorem Good.exists_bound (h : Good J A) (s : ℕ → Free) (hs : ∀ n, s n ∈ J) :
    ∃ j ∈ J, ∀ n, s n ≤ j := by
  by_contra! hn
  choose g hg hg' hg'' using fun (n : ℕ) (B : {B : Set ℕ // B.Infinite}) ↦
    h.exists_avoid (hs n) B.property
  let B : ℕ → {B : Set ℕ // B.Infinite} := fun n ↦
    Nat.rec ⟨A, h.infinite⟩ (fun n B ↦ ⟨g n B, hg' n B⟩) n
  have hB (n : ℕ) : (B (n + 1)).val = g n (B n) := rfl
  obtain ⟨C, hCA, hC, hCB⟩ := exists_pseudo (B := fun n ↦ (B n).val) (fun n ↦ (B n).property)
    (antitone_nat_of_succ_le fun n ↦ hg n (B n))
  obtain ⟨j, hj, hCj⟩ := h.covers C hCA hC
  obtain ⟨n, hn⟩ := hn j hj
  refine hg'' n (B n) j hn.le ?_
  have h1 : (C \ (B (n + 1)).val)ᶜ ∈ j.val := j.property (hCB (n + 1)).compl_mem_cofinite
  filter_upwards [hCj, h1] with x hx hx'
  by_contra h2
  exact hx' ⟨hx, h2⟩

/-! ### The space -/

/-- The points of the space. -/
private inductive X (J : Set Free) (A : Set ℕ) : Type
  | nat (a : A)
  | free (j : J)

/-- The natural numbers that are not isolated points outside of `U`. -/
private def trace (U : Set (X J A)) : Set ℕ := {n | ∀ h : n ∈ A, X.nat ⟨n, h⟩ ∈ U}

private theorem trace_mono {U V : Set (X J A)} (h : U ⊆ V) : trace U ⊆ trace V :=
  fun _ hn hA ↦ h (hn hA)

private instance : TopologicalSpace (X J A) where
  IsOpen U := ∀ j, X.free j ∈ U → ∀ i, i ≤ j → X.free i ∈ U ∧ trace U ∈ i.val.val
  isOpen_univ _ _ _ _ := ⟨trivial, mem_of_superset univ_mem fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hU hV j hj i hi :=
    ⟨⟨(hU j hj.1 i hi).1, (hV j hj.2 i hi).1⟩,
      mem_of_superset (inter_mem (hU j hj.1 i hi).2 (hV j hj.2 i hi).2)
        fun _ hn h ↦ ⟨hn.1 h, hn.2 h⟩⟩
  isOpen_sUnion _ hS j := fun ⟨U, hU, hj⟩ i hi ↦
    ⟨⟨U, hU, (hS U hU j hj i hi).1⟩,
      mem_of_superset (hS U hU j hj i hi).2 (trace_mono (subset_sUnion_of_mem hU))⟩

private theorem isOpen_iff {U : Set (X J A)} : IsOpen U ↔
    ∀ j, X.free j ∈ U → ∀ i, i ≤ j → X.free i ∈ U ∧ trace U ∈ i.val.val := Iff.rfl

private theorem isOpen_nat (a : A) : IsOpen ({X.nat a} : Set (X J A)) := fun j hj ↦ by
  cases hj

/-- A neighbourhood of `j` that omits a set which belongs to no `i ≤ j`. -/
private theorem isOpen_nbhd (j : J) {C : Set ℕ} (hC : ∀ i ≤ j.val, C ∉ i.val) :
    IsOpen {x : X J A | match x with
      | .nat a => a.val ∉ C
      | .free i => i ≤ j} := by
  intro k hk i hi
  have hij : i ≤ j := hi.trans hk
  exact ⟨hij, mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr (hC i.val hij))
    fun n hn _ ↦ hn⟩

private theorem scatteredSpace : ScatteredSpace (X J A) := by
  refine ⟨fun s hs ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have hnat (a : A) (ha : X.nat a ∈ s) : False := by
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.mp (hs _ ha) _ ((isOpen_nat a).mem_nhds rfl)
    exact hne hy
  rcases x with a | j
  · exact hnat a hx
  · have h1 : {i : J | X.free i ∈ s}.Nonempty := ⟨j, hx⟩
    let m := WellFounded.min (wellFounded_lt (α := J)) _ h1
    have hm : X.free m ∈ s := WellFounded.min_mem wellFounded_lt _ h1
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hm) _
      ((isOpen_nbhd (A := A) m (C := ∅) fun i _ ↦ i.val.empty_notMem).mem_nhds
        (le_refl m))
    rcases y with a | i
    · exact hnat a hys
    · refine WellFounded.not_lt_min (wellFounded_lt (α := J)) {i : J | X.free i ∈ s} hys ?_
      exact lt_of_le_of_ne hy fun h ↦ hne (congrArg _ h)

private theorem Good.exists_cluster (h : Good J A) (s : ℕ → X J A) :
    ∃ x, MapClusterPt x atTop s := by
  classical
  by_cases hf : ∃ᶠ n in atTop, ∃ j, s n = X.free j
  · obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop hf
    choose t ht using hφ'
    obtain ⟨j, hj, hjt⟩ := h.exists_bound (fun n ↦ (t n).val) fun n ↦ (t n).property
    refine ⟨.free ⟨j, hj⟩, mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hV, hjV⟩ := mem_nhds_iff.mp hU
    refine hφ.tendsto_atTop.frequently (Eventually.of_forall fun n ↦ ?_).frequently
    rw [ht n]
    exact hVU (hV _ hjV _ (hjt n)).1
  · rw [not_frequently] at hf
    obtain ⟨N, hN⟩ := eventually_atTop.mp hf
    have hex (n : ℕ) : ∃ a : A, s (n + N) = X.nat a := by
      have h1 := hN (n + N) (Nat.le_add_left _ _)
      cases h2 : s (n + N) with
      | nat a => exact ⟨a, rfl⟩
      | free j => exact absurd ⟨j, h2⟩ h1
    choose a ha using hex
    by_cases hfin : (range fun n ↦ (a n).val).Finite
    · -- a value that occurs infinitely often
      have h1 : ∃ y ∈ range (fun n ↦ (a n).val), ∃ᶠ n in atTop, (a n).val = y := by
        by_contra! h2
        have h3 : ∀ᶠ n in atTop, ∀ y ∈ hfin.toFinset, (a n).val ≠ y :=
          (Filter.eventually_all_finset _).mpr fun y hy ↦
            h2 y (hfin.mem_toFinset.mp hy)
        obtain ⟨n, hn⟩ := h3.exists
        exact hn _ (hfin.mem_toFinset.mpr (mem_range_self n)) rfl
      obtain ⟨_, ⟨m, rfl⟩, hm⟩ := h1
      refine ⟨.nat (a m), mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
      refine (tendsto_add_atTop_nat N).frequently (hm.mono fun n hn ↦ ?_)
      rw [ha n, Subtype.ext hn]
      exact mem_of_mem_nhds hU
    · obtain ⟨j, hj, hBj⟩ := h.covers _ (range_subset_iff.mpr fun n ↦ (a n).property) hfin
      refine ⟨.free ⟨j, hj⟩, mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
      obtain ⟨V, hVU, hV, hjV⟩ := mem_nhds_iff.mp hU
      refine (tendsto_add_atTop_nat N).frequently ?_
      have h1 := infinite_of_mem j (inter_mem hBj (hV _ hjV _ le_rfl).2)
      refine Nat.frequently_atTop_iff_infinite.mpr fun h2 ↦ h1 ((h2.image fun n ↦ (a n).val).subset
        ?_)
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, ?_, rfl⟩
      change s (n + N) ∈ U
      rw [ha n]
      exact hVU (hn (a n).property)

private theorem Good.countablyCompactSpace (h : Good J A) : CountablyCompactSpace (X J A) := by
  refine isCountablyCompact_univ_iff.mp fun f _ _ _ ↦ ?_
  obtain ⟨s, hs⟩ := f.exists_seq_tendsto
  obtain ⟨x, hx⟩ := h.exists_cluster s
  exact ⟨x, trivial, ClusterPt.mono hx hs⟩

private theorem Good.not_seqCompactSpace (h : Good J A) : ¬ SeqCompactSpace (X J A) := by
  intro hc
  let e := h.infinite.natEmbedding
  obtain ⟨x, φ, hφ, hx⟩ := hc.tendsto_subseq fun n ↦ X.nat (J := J) (e n)
  have hinj : Function.Injective fun n ↦ (e (φ n)).val :=
    Subtype.val_injective.comp (e.injective.comp hφ.injective)
  rcases x with a | j
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hx.eventually ((isOpen_nat a).mem_nhds rfl))
    have h1 (n : ℕ) (hn : N ≤ n) : e (φ n) = a := X.nat.inj (hN n hn)
    exact Nat.succ_ne_self N (hinj (congrArg Subtype.val
      ((h1 (N + 1) (Nat.le_succ N)).trans (h1 N le_rfl).symm)))
  · obtain ⟨C, hCB, hC, hCj⟩ := h.exists_avoid j.property (infinite_range_of_injective hinj)
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (hx.eventually ((isOpen_nbhd j hCj).mem_nhds (le_refl j)))
    refine hC (((finite_Iio N).image fun n ↦ (e (φ n)).val).subset fun c hc ↦ ?_)
    obtain ⟨n, rfl⟩ := hCB hc
    exact ⟨n, not_le.mp fun hn ↦ hN n hn hc, rfl⟩

/-- There is a countably compact scattered space that is not sequentially compact. -/
public theorem op11077 : Curated100Frontier11077 := by
  obtain ⟨J, A, h⟩ := exists_good
  exact ⟨X J A, inferInstance, h.countablyCompactSpace, scatteredSpace, h.not_seqCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.UltrafilterChain
