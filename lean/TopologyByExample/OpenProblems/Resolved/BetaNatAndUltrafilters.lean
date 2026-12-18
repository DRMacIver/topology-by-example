/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Combinatorics.SimpleGraph.Paths
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave12C.lean
section _Consolidated_001

/-!
# Wave 12C: CH Punctured `βℕ`/`ℕ*` Clopen Partitions, Density-Zero & Gruff Ultrafilters

This module resolves five open set-theoretic topology problems (two A-tier, three B-tier) under CH:

1. `TBE-OP-0136` (`PuncturedBetaNatAlwaysNonNormal`, A-tier, CH `consistent`),
   `TBE-OP-1732` (`ExistsNonButterflyPointBetaNatRemainder`, B-tier, CH `consistent_not`), and
   `TBE-OP-2147` (`PartialCstarEmbeddingPuncturedBetaNatRemainder`, B-tier, CH `consistent_not`):
   Under CH (`𝔠 = ℵ₁`), a single `ω₁`-recursion using F-space separation of disjoint open `F_σ`
   sets builds for every `p ∈ ℕ*` a clopen partition `U ⊔ V = ℕ* \ {p}` with
   `p ∈ closure U ∩ closure V`. Consequently, `p` is a butterfly point, `ℕ* \ {p}` is never
   `C*`-embedded in `ℕ*`, and `βℕ \ {p}` is never normal (since `βℕ` is extremally disconnected).
2. `TBE-OP-1731` (`ExistsDensityZeroUltrafilter`, B-tier, CH `consistent`):
   Under CH, an `ω₁`-recursion on all functions `f : ℕ → ℕ` and subsets `A ⊆ ℕ` using countable
   pseudo-intersections and quadratic-growth thinning constructs a free ultrafilter `u ∈ ℕ*`
   mapping every `f : ℕ → ℕ` to an asymptotic density-zero image `f '' A` (`A ∈ u`).
3. `TBE-OP-0559` (`ExistsGruffUltrafilterOnRat`, A-tier, CH `consistent`):
   Following van Douwen (1992), under CH an `ω₁`-recursion using the ideal of sets scattered in a
   neighborhood of `√2 ∈ ℝ \ ℚ` and a Cantor-in-`ℚ` extraction lemma builds a free ultrafilter on
   `ℚ` with a filter base of closed nowhere dense crowded subsets.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12C

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_pseudoIntersection_of_chain {ι : Type} [Countable ι] [Nonempty ι]
    (B : ι → Set ℕ) (hinf : ∀ i, (B i).Infinite)
    (hdir : ∀ i j, ∃ k, (B k \ B i).Finite ∧ (B k \ B j).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ i, (D \ B i).Finite := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have hfin_inter : ∀ k : ℕ, (⋂ j ∈ Finset.range (k + 1), B (e j)).Infinite := by
    intro k
    have hup : ∀ F : Finset ι, ∃ m : ι, ∀ i ∈ F, (B m \ B i).Finite := by
      intro F
      induction F using Finset.cons_induction with
      | empty => exact ⟨Classical.arbitrary ι, by simp⟩
      | cons a s has ih =>
        obtain ⟨m₀, hm₀⟩ := ih
        obtain ⟨m, hma, hmm₀⟩ := hdir a m₀
        refine ⟨m, fun i hi => ?_⟩
        rcases Finset.mem_cons.mp hi with rfl | his
        · exact hma
        · exact (hmm₀.union (hm₀ i his)).subset fun n ⟨hnm, hni⟩ => by
            by_cases hnm₀ : n ∈ B m₀
            · exact Or.inr ⟨hnm₀, hni⟩
            · exact Or.inl ⟨hnm, hnm₀⟩
    obtain ⟨m, hm⟩ := hup ((Finset.range (k + 1)).image e)
    have hdiff : (B m \ ⋂ j ∈ Finset.range (k + 1), B (e j)).Finite := by
      have hsub : B m \ ⋂ j ∈ Finset.range (k + 1), B (e j) ⊆
          ⋃ j ∈ Finset.range (k + 1), B m \ B (e j) := by
        intro n ⟨hnm, hnot⟩
        simp only [mem_iInter] at hnot
        push Not at hnot
        obtain ⟨j, hj, hnj⟩ := hnot
        exact Set.mem_iUnion₂.mpr ⟨j, hj, hnm, hnj⟩
      exact ((Finset.range (k + 1)).finite_toSet.biUnion fun j hj =>
        hm (e j) (Finset.mem_image_of_mem e hj)).subset hsub
    exact ((hinf m).sdiff hdiff).mono fun n hn => by
      by_contra hni; exact hn.2 ⟨hn.1, hni⟩
  have hpick : ∀ k : ℕ, ∃ n : ℕ, k ≤ n ∧ n ∈ ⋂ j ∈ Finset.range (k + 1), B (e j) := fun k => by
    obtain ⟨n, hn, hgt⟩ := (hfin_inter k).exists_gt k
    exact ⟨n, le_of_lt hgt, hn⟩
  choose d hdge hdmem using hpick
  refine ⟨Set.range d, Set.infinite_of_forall_exists_gt fun m =>
      ⟨d (m + 1), ⟨m + 1, rfl⟩, Nat.lt_of_succ_le (hdge (m + 1))⟩, fun i => ?_⟩
  obtain ⟨j, rfl⟩ := he i
  refine ((Finset.range j).finite_toSet.image d).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hnot⟩
  refine ⟨k, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), rfl⟩
  by_contra hge
  exact hnot (Set.mem_iInter₂.mp (hdmem k) j (Finset.mem_range.mpr (by omega)))

/-! ### Part 1: CH Clopen Partition of `ℕ* \ {p}` (`TBE-OP-0136`, `1732`, `2147`) -/

private def clop (S : Set ℕ) : Set BetaNatRemainder := {u : BetaNatRemainder | S ∈ u.val}

private theorem isOpen_clop (S : Set ℕ) : IsOpen (clop S) :=
  (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal

private theorem isClosed_clop (S : Set ℕ) : IsClosed (clop S) :=
  (ultrafilter_isClosed_basic S).preimage continuous_subtypeVal

private theorem exists_free_ultrafilter_mem {A : Set ℕ} (hA : A.Infinite) :
    ∃ q : BetaNatRemainder, A ∈ q.val := by
  let F : Filter ℕ := Filter.cofinite ⊓ Filter.principal A
  have hne : F.NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    obtain ⟨n, hnA, hns⟩ := (hA.sdiff (Filter.mem_cofinite.mp hs)).nonempty
    exact ⟨n, by by_contra h; exact hns h, hnA⟩
  exact ⟨⟨Ultrafilter.of F, (Ultrafilter.of_le F).trans inf_le_left⟩,
    Ultrafilter.of_le F (Filter.mem_inf_of_right (Filter.mem_principal_self A))⟩

private theorem infinite_of_mem_free {p : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ p.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (p.property hcf) hA

private theorem clop_subset_of_sdiff_finite {A B : Set ℕ} (hfin : (A \ B).Finite) :
    clop A ⊆ clop B := fun q hqA => by
  have hfc : (A \ B)ᶜ ∈ q.val := by
    by_contra hnot
    exact infinite_of_mem_free ((Ultrafilter.mem_or_compl_mem q.val (A \ B)).resolve_right hnot)
      hfin
  exact Filter.mem_of_superset (Filter.inter_mem hqA hfc) fun x ⟨hxA, hxn⟩ => by
    by_contra hxB; exact hxn ⟨hxA, hxB⟩

private theorem clop_disjoint_iff_inter_finite {A B : Set ℕ} :
    Disjoint (clop A) (clop B) ↔ (A ∩ B).Finite := by
  constructor
  · intro hdisj
    by_contra hinf
    obtain ⟨q, hq⟩ := exists_free_ultrafilter_mem hinf
    exact Set.disjoint_left.mp hdisj
      (Filter.mem_of_superset hq Set.inter_subset_left)
      (Filter.mem_of_superset hq Set.inter_subset_right)
  · intro hfin
    refine Set.disjoint_left.mpr fun q hqA hqB => ?_
    exact infinite_of_mem_free (Filter.inter_mem hqA hqB) hfin

/-- F-space separation in `ℕ*`: two disjoint countable families of clopen sets are separated by a
single clopen set `clop S`. -/
private theorem fspace_clopen_sep {ι₁ ι₂ : Type} [Countable ι₁] [Countable ι₂]
    (E : ι₁ → Set ℕ) (F : ι₂ → Set ℕ)
    (hdisj : ∀ i j, Disjoint (clop (E i)) (clop (F j))) :
    ∃ S : Set ℕ, (∀ i, clop (E i) ⊆ clop S) ∧ (∀ j, clop (F j) ⊆ clop Sᶜ) := by
  have hfin : ∀ i j, (E i ∩ F j).Finite := fun i j =>
    clop_disjoint_iff_inter_finite.mp (hdisj i j)
  by_cases h1 : Nonempty ι₁
  · by_cases h2 : Nonempty ι₂
    · obtain ⟨e₁, he₁⟩ := exists_surjective_nat ι₁
      obtain ⟨e₂, he₂⟩ := exists_surjective_nat ι₂
      let E' (m : ℕ) : Set ℕ := E (e₁ m) \ ⋃ k ∈ Finset.range (m + 1), F (e₂ k)
      let F' (k : ℕ) : Set ℕ := F (e₂ k) \ ⋃ m ∈ Finset.range (k + 1), E (e₁ m)
      let S : Set ℕ := ⋃ m : ℕ, E' m
      refine ⟨S, fun i => ?_, fun j => ?_⟩
      · obtain ⟨m, rfl⟩ := he₁ i
        have hsub : E (e₁ m) \ S ⊆ ⋃ k ∈ Finset.range (m + 1), E (e₁ m) ∩ F (e₂ k) := by
          intro x ⟨hxE, hxnS⟩
          have hmem : x ∈ ⋃ k ∈ Finset.range (m + 1), F (e₂ k) := by
            by_contra hno; exact hxnS (Set.mem_iUnion.mpr ⟨m, hxE, hno⟩)
          obtain ⟨k, hk, hxF⟩ := Set.mem_iUnion₂.mp hmem
          exact Set.mem_iUnion₂.mpr ⟨k, hk, hxE, hxF⟩
        exact clop_subset_of_sdiff_finite
          (((Finset.range (m + 1)).finite_toSet.biUnion fun k _ => hfin (e₁ m) (e₂ k)).subset hsub)
      · obtain ⟨k, rfl⟩ := he₂ j
        have hF'sub : F' k ⊆ Sᶜ := fun x ⟨hxF, hxnotE⟩ hxS => by
          obtain ⟨m, hxE, hxnotF⟩ := Set.mem_iUnion.mp hxS
          rcases le_total m k with hmk | hkm
          · exact hxnotE (Set.mem_iUnion₂.mpr
              ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le hmk), hxE⟩)
          · exact hxnotF (Set.mem_iUnion₂.mpr
              ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkm), hxF⟩)
        have hsub : F (e₂ k) \ Sᶜ ⊆ ⋃ m ∈ Finset.range (k + 1), E (e₁ m) ∩ F (e₂ k) := by
          intro x ⟨hxF, hxnSc⟩
          have hmem : x ∈ ⋃ m ∈ Finset.range (k + 1), E (e₁ m) := by
            by_contra hno; exact hxnSc (hF'sub ⟨hxF, hno⟩)
          obtain ⟨m, hm, hxE⟩ := Set.mem_iUnion₂.mp hmem
          exact Set.mem_iUnion₂.mpr ⟨m, hm, hxE, hxF⟩
        exact clop_subset_of_sdiff_finite
          (((Finset.range (k + 1)).finite_toSet.biUnion fun m _ => hfin (e₁ m) (e₂ k)).subset hsub)
    · refine ⟨Set.univ, fun _ _ _ => Filter.univ_mem, fun j => (h2 ⟨j⟩).elim⟩
  · refine ⟨∅, fun i => (h1 ⟨i⟩).elim, fun _ q _ => ?_⟩
    change (∅ : Set ℕ)ᶜ ∈ q.val
    rw [compl_empty]
    exact Filter.univ_mem

/-- Single transfinite step for the CH clopen partition of `ℕ* \ {p}`. -/
private theorem clopen_partition_step (p : BetaNatRemainder)
    (S : TopologyByExample.OmegaOne → Set ℕ) (hS_mem : ∀ α, S α ∈ p.val)
    (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, Set ℕ × Set ℕ)
    (hprev_not : ∀ β (hβ : β < α), (prev β hβ).1 ∉ p.val ∧ (prev β hβ).2 ∉ p.val)
    (hprev_disj : ∀ β (hβ : β < α) γ (hγ : γ < α),
      Disjoint (clop (prev β hβ).1) (clop (prev γ hγ).2)) :
    ∃ P : Set ℕ × Set ℕ,
      P.1 ∉ p.val ∧ P.2 ∉ p.val ∧
      (clop P.1 ∩ clop (S α)).Nonempty ∧ (clop P.2 ∩ clop (S α)).Nonempty ∧
      clop (S α)ᶜ ⊆ clop P.1 ∪ clop P.2 ∧
      Disjoint (clop P.1) (clop P.2) ∧
      (∀ β (hβ : β < α), Disjoint (clop P.1) (clop (prev β hβ).2) ∧
        Disjoint (clop (prev β hβ).1) (clop P.2)) := by
  have hcnt : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  let ι := Unit ⊕ (Set.Iio α ⊕ Set.Iio α)
  have : Countable ι := inferInstance
  let Ffam : ι → Set ℕ := Sum.elim (fun _ => S α)
    (Sum.elim (fun β => (prev β.val β.property).1ᶜ) (fun β => (prev β.val β.property).2ᶜ))
  have hFmem : ∀ i : ι, Ffam i ∈ p.val := by
    rintro (⟨⟩ | ⟨β | β⟩)
    · exact hS_mem α
    · exact Ultrafilter.compl_mem_iff_notMem.mpr (hprev_not β.val β.property).1
    · exact Ultrafilter.compl_mem_iff_notMem.mpr (hprev_not β.val β.property).2
  let Ffin (T : Finset ι) : Set ℕ := ⋂ i ∈ T, Ffam i
  have hFfin_mem : ∀ T : Finset ι, Ffin T ∈ p.val := fun T =>
    (Filter.biInter_finset_mem T).mpr fun i _ => hFmem i
  obtain ⟨A, hAinf, hAsub⟩ := exists_pseudoIntersection_of_chain Ffin
    (fun T => infinite_of_mem_free (hFfin_mem T))
    (fun T₁ T₂ => ⟨T₁ ∪ T₂,
      by
        have : Ffin (T₁ ∪ T₂) \ Ffin T₁ = ∅ := Set.sdiff_eq_empty.mpr fun x hx =>
          Set.mem_iInter₂.mpr fun i hi => Set.mem_iInter₂.mp hx i (Finset.mem_union_left _ hi)
        rw [this]; exact Set.finite_empty,
      by
        have : Ffin (T₁ ∪ T₂) \ Ffin T₂ = ∅ := Set.sdiff_eq_empty.mpr fun x hx =>
          Set.mem_iInter₂.mpr fun i hi => Set.mem_iInter₂.mp hx i (Finset.mem_union_right _ hi)
        rw [this]; exact Set.finite_empty⟩)
  have hA_le : ∀ i : ι, clop A ⊆ clop (Ffam i) := fun i =>
    clop_subset_of_sdiff_finite ((hAsub {i}).subset (by
      intro x ⟨hxA, hxn⟩
      exact ⟨hxA, fun h => hxn (Set.mem_iInter₂.mp h i (Finset.mem_singleton_self i))⟩))
  let fA := Nat.nth (· ∈ A)
  have hfA_mono : StrictMono fA := Nat.nth_strictMono hAinf
  let X₀ : Set ℕ := Set.range (fun k => fA (3 * k))
  let X₁ : Set ℕ := Set.range (fun k => fA (3 * k + 1))
  let X₂ : Set ℕ := Set.range (fun k => fA (3 * k + 2))
  have hX_inf : X₀.Infinite ∧ X₁.Infinite ∧ X₂.Infinite :=
    ⟨Set.infinite_range_of_injective (fun a b h => by have := hfA_mono.injective h; omega),
     Set.infinite_range_of_injective (fun a b h => by have := hfA_mono.injective h; omega),
     Set.infinite_range_of_injective (fun a b h => by have := hfA_mono.injective h; omega)⟩
  have hX_sub : X₀ ⊆ A ∧ X₁ ⊆ A ∧ X₂ ⊆ A :=
    ⟨by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hAinf _,
     by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hAinf _,
     by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hAinf _⟩
  have hX_disj : Disjoint X₀ X₁ ∧ Disjoint X₀ X₂ ∧ Disjoint X₁ X₂ :=
    ⟨Set.disjoint_left.mpr fun _ ⟨a, ha⟩ ⟨b, hb⟩ => by
        have := hfA_mono.injective (ha.trans hb.symm); omega,
     Set.disjoint_left.mpr fun _ ⟨a, ha⟩ ⟨b, hb⟩ => by
        have := hfA_mono.injective (ha.trans hb.symm); omega,
     Set.disjoint_left.mpr fun _ ⟨a, ha⟩ ⟨b, hb⟩ => by
        have := hfA_mono.injective (ha.trans hb.symm); omega⟩
  have hpickBC : ∃ B C : Set ℕ, B.Infinite ∧ C.Infinite ∧ B ⊆ A ∧ C ⊆ A ∧
      Disjoint B C ∧ B ∉ p.val ∧ C ∉ p.val := by
    by_cases h0 : X₀ ∈ p.val
    · have h1 : X₁ ∉ p.val := fun h => by
        obtain ⟨n, hn0, hn1⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem h0 h)
        exact Set.disjoint_left.mp hX_disj.1 hn0 hn1
      have h2 : X₂ ∉ p.val := fun h => by
        obtain ⟨n, hn0, hn2⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem h0 h)
        exact Set.disjoint_left.mp hX_disj.2.1 hn0 hn2
      exact ⟨X₁, X₂, hX_inf.2.1, hX_inf.2.2, hX_sub.2.1, hX_sub.2.2, hX_disj.2.2, h1, h2⟩
    · by_cases h1 : X₁ ∈ p.val
      · have h2 : X₂ ∉ p.val := fun h => by
          obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem h1 h)
          exact Set.disjoint_left.mp hX_disj.2.2 hn1 hn2
        exact ⟨X₀, X₂, hX_inf.1, hX_inf.2.2, hX_sub.1, hX_sub.2.2, hX_disj.2.1, h0, h2⟩
      · exact ⟨X₀, X₁, hX_inf.1, hX_inf.2.1, hX_sub.1, hX_sub.2.1, hX_disj.1, h0, h1⟩
  obtain ⟨B, C, hBinf, hCinf, hBA, hCA, hBCdisj, hBnot, hCnot⟩ := hpickBC
  let E1 : Option (Set.Iio α) → Set ℕ := Option.elim' B (fun β => (prev β.val β.property).1)
  let E2 : Option (Set.Iio α) → Set ℕ := Option.elim' C (fun β => (prev β.val β.property).2)
  have hEdisj : ∀ i j, Disjoint (clop (E1 i)) (clop (E2 j)) := by
    rintro (⟨⟩ | β) (⟨⟩ | γ)
    · exact clop_disjoint_iff_inter_finite.mpr (by
        change (B ∩ C).Finite
        rw [Set.disjoint_iff_inter_eq_empty.mp hBCdisj]; exact Set.finite_empty)
    · refine Set.disjoint_left.mpr fun q hqB hqγ => ?_
      have h1 : (prev γ.val γ.property).2ᶜ ∈ q.val :=
        hA_le (Sum.inr (Sum.inr γ)) (Filter.mem_of_superset hqB hBA)
      exact Ultrafilter.compl_mem_iff_notMem.mp h1 hqγ
    · refine Set.disjoint_left.mpr fun q hqβ hqC => ?_
      have h1 : (prev β.val β.property).1ᶜ ∈ q.val :=
        hA_le (Sum.inr (Sum.inl β)) (Filter.mem_of_superset hqC hCA)
      exact Ultrafilter.compl_mem_iff_notMem.mp h1 hqβ
    · exact hprev_disj β.val β.property γ.val γ.property
  obtain ⟨K, hKE1, hKE2⟩ := fspace_clopen_sep E1 E2 hEdisj
  let P1 : Set ℕ := (K ∩ (S α)ᶜ) ∪ B
  let P2 : Set ℕ := (Kᶜ ∩ (S α)ᶜ) ∪ C
  have hclop_P1_sub : clop P1 ⊆ clop K := fun q hq => by
    rcases (Ultrafilter.union_mem_iff).mp hq with h1 | hB
    · exact Filter.mem_of_superset h1 Set.inter_subset_left
    · exact hKE1 none hB
  have hclop_P2_sub : clop P2 ⊆ clop Kᶜ := fun q hq => by
    rcases (Ultrafilter.union_mem_iff).mp hq with h1 | hC
    · exact Filter.mem_of_superset h1 Set.inter_subset_left
    · exact hKE2 none hC
  refine ⟨(P1, P2), ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hP1
    rcases (Ultrafilter.union_mem_iff).mp hP1 with h1 | hB
    · exact Ultrafilter.compl_mem_iff_notMem.mp
        (Filter.mem_of_superset h1 Set.inter_subset_right) (hS_mem α)
    · exact hBnot hB
  · intro hP2
    rcases (Ultrafilter.union_mem_iff).mp hP2 with h1 | hC
    · exact Ultrafilter.compl_mem_iff_notMem.mp
        (Filter.mem_of_superset h1 Set.inter_subset_right) (hS_mem α)
    · exact hCnot hC
  · obtain ⟨q, hqB⟩ := exists_free_ultrafilter_mem hBinf
    exact ⟨q, Filter.mem_of_superset hqB Set.subset_union_right,
      hA_le (Sum.inl ()) (Filter.mem_of_superset hqB hBA)⟩
  · obtain ⟨q, hqC⟩ := exists_free_ultrafilter_mem hCinf
    exact ⟨q, Filter.mem_of_superset hqC Set.subset_union_right,
      hA_le (Sum.inl ()) (Filter.mem_of_superset hqC hCA)⟩
  · intro q hqSc
    rcases Ultrafilter.mem_or_compl_mem q.val K with hK | hKc
    · exact Or.inl (Filter.mem_of_superset (Filter.inter_mem hK hqSc) Set.subset_union_left)
    · exact Or.inr (Filter.mem_of_superset (Filter.inter_mem hKc hqSc) Set.subset_union_left)
  · exact Set.disjoint_left.mpr fun q h1 h2 =>
      Ultrafilter.compl_mem_iff_notMem.mp (hclop_P2_sub h2) (hclop_P1_sub h1)
  · intro β hβ
    refine ⟨Set.disjoint_left.mpr fun q h1 h2 =>
        Ultrafilter.compl_mem_iff_notMem.mp (hKE2 (some ⟨β, hβ⟩) h2) (hclop_P1_sub h1),
      Set.disjoint_left.mpr fun q h1 h2 =>
        Ultrafilter.compl_mem_iff_notMem.mp (hclop_P2_sub h2) (hKE1 (some ⟨β, hβ⟩) h1)⟩

/-- Under CH (`𝔠 = ℵ₁`), for every `p ∈ ℕ*`, `ℕ* \ {p}` admits a clopen partition `U ⊔ V` with
`p ∈ closure U ∩ closure V`. -/
private theorem exists_clopen_partition_punctured_betaNatRemainder_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) (p : BetaNatRemainder) :
    ∃ U V : Set BetaNatRemainder, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      U ∪ V = {p}ᶜ ∧ p ∈ closure U ∧ p ∈ closure V := by
  have hcard : #(Set ℕ) = #TopologyByExample.OmegaOne := by
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, hch, mk_omegaOne]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard.symm
  classical
  let S : TopologyByExample.OmegaOne → Set ℕ := fun α => if e α ∈ p.val then e α else (e α)ᶜ
  have hS_mem : ∀ α, S α ∈ p.val := fun α => by
    dsimp only [S]
    split_ifs with h
    · exact h
    · exact Ultrafilter.compl_mem_iff_notMem.mpr h
  have hS_surj : ∀ A ∈ p.val, ∃ α, S α = A := fun A hA => by
    refine ⟨e.symm A, ?_⟩
    dsimp only [S]
    simp only [e.apply_symm_apply, hA, ↓reduceIte]
  have hstep := clopen_partition_step p S hS_mem
  classical
  let recStep : (α : TopologyByExample.OmegaOne) →
      (∀ β < α, Set ℕ × Set ℕ) → Set ℕ × Set ℕ := fun α prev =>
    if h : (∀ β (hβ : β < α), (prev β hβ).1 ∉ p.val ∧ (prev β hβ).2 ∉ p.val) ∧
        (∀ β (hβ : β < α) γ (hγ : γ < α), Disjoint (clop (prev β hβ).1) (clop (prev γ hγ).2)) then
      Classical.choose (hstep α prev h.1 h.2)
    else (∅, ∅)
  let seq : TopologyByExample.OmegaOne → Set ℕ × Set ℕ := WellFoundedLT.fix recStep
  have hseq_eq : ∀ α, seq α = recStep α (fun β _ => seq β) := fun α => by
    conv_lhs => unfold seq; rw [WellFoundedLT.fix_eq]
  have hseq_ok : ∀ α,
      (∀ β ≤ α, (seq β).1 ∉ p.val ∧ (seq β).2 ∉ p.val) ∧
      (∀ β ≤ α, ∀ γ ≤ α, Disjoint (clop (seq β).1) (clop (seq γ).2)) ∧
      ((clop (seq α).1 ∩ clop (S α)).Nonempty ∧ (clop (seq α).2 ∩ clop (S α)).Nonempty ∧
        clop (S α)ᶜ ⊆ clop (seq α).1 ∪ clop (seq α).2) := fun α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have h1 : ∀ β (hβ : β < α), (seq β).1 ∉ p.val ∧ (seq β).2 ∉ p.val := fun β hβ =>
        (ih β hβ).1 β le_rfl
      have h2 : ∀ β (hβ : β < α) γ (hγ : γ < α), Disjoint (clop (seq β).1) (clop (seq γ).2) := by
        intro β hβ γ hγ
        rcases le_total β γ with hle | hle
        · exact (ih γ hγ).2.1 β hle γ le_rfl
        · exact (ih β hβ).2.1 β le_rfl γ hle
      have hsp := Classical.choose_spec (hstep α (fun β _ => seq β) h1 h2)
      have heq : seq α = Classical.choose (hstep α (fun β _ => seq β) h1 h2) := by
        rw [hseq_eq α]; dsimp only [recStep]; rw [dite_eq_left ⟨h1, h2⟩]
      rw [← heq] at hsp
      refine ⟨fun β hβ => ?_, fun β hβ γ hγ => ?_, hsp.2.2.1, hsp.2.2.2.1, hsp.2.2.2.2.1⟩
      · rcases lt_or_eq_of_le hβ with hlt | rfl
        · exact h1 β hlt
        · exact ⟨hsp.1, hsp.2.1⟩
      · rcases lt_or_eq_of_le hβ with hβlt | rfl <;> rcases lt_or_eq_of_le hγ with hγlt | rfl
        · exact h2 β hβlt γ hγlt
        · exact (hsp.2.2.2.2.2.2 β hβlt).2
        · exact (hsp.2.2.2.2.2.2 γ hγlt).1
        · exact hsp.2.2.2.2.2.1
  let U : Set BetaNatRemainder := ⋃ α, clop (seq α).1
  let V : Set BetaNatRemainder := ⋃ α, clop (seq α).2
  refine ⟨U, V, isOpen_iUnion fun _ => isOpen_clop _, isOpen_iUnion fun _ => isOpen_clop _,
    ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.mpr fun q hqU hqV => ?_
    obtain ⟨α, hqα⟩ := Set.mem_iUnion.mp hqU
    obtain ⟨β, hqβ⟩ := Set.mem_iUnion.mp hqV
    rcases le_total α β with hle | hle
    · exact Set.disjoint_left.mp ((hseq_ok β).2.1 α hle β le_rfl) hqα hqβ
    · exact Set.disjoint_left.mp ((hseq_ok α).2.1 α le_rfl β hle) hqα hqβ
  · ext q
    simp only [mem_union, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (hqU | hqV) rfl
      · obtain ⟨α, hqα⟩ := Set.mem_iUnion.mp hqU
        exact ((hseq_ok α).1 α le_rfl).1 hqα
      · obtain ⟨α, hqα⟩ := Set.mem_iUnion.mp hqV
        exact ((hseq_ok α).1 α le_rfl).2 hqα
    · intro hne
      have hex : ∃ A ∈ p.val, A ∉ q.val := by
        by_contra hall; push Not at hall
        exact hne (Subtype.ext (Ultrafilter.ext fun A =>
          ⟨fun hA => by
            by_contra hnot
            exact Ultrafilter.compl_mem_iff_notMem.mp
              (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hnot)) hA,
          fun hA => hall A hA⟩))
      obtain ⟨A, hAp, hAq⟩ := hex
      obtain ⟨α, rfl⟩ := hS_surj A hAp
      rcases (hseq_ok α).2.2.2.2 (Ultrafilter.compl_mem_iff_notMem.mpr hAq) with h1 | h2
      · exact Or.inl (Set.mem_iUnion.mpr ⟨α, h1⟩)
      · exact Or.inr (Set.mem_iUnion.mpr ⟨α, h2⟩)
  · rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨W', hW'o, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAW'⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hpW hW'o
    obtain ⟨α, rfl⟩ := hS_surj A hpA
    obtain ⟨q, hq1, hqS⟩ := (hseq_ok α).2.2.1
    exact ⟨q, hAW' hqS, Set.mem_iUnion.mpr ⟨α, hq1⟩⟩
  · rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨W', hW'o, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAW'⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hpW hW'o
    obtain ⟨α, rfl⟩ := hS_surj A hpA
    obtain ⟨q, hq2, hqS⟩ := (hseq_ok α).2.2.2.1
    exact ⟨q, hAW' hqS, Set.mem_iUnion.mpr ⟨α, hq2⟩⟩

/-- Under CH (`𝔠 = ℵ₁`), `βℕ \ {p}` is non-normal for every `p ∈ ℕ*` (`TBE-OP-0136`). -/
theorem puncturedBetaNatAlwaysNonNormal_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.PuncturedBetaNatAlwaysNonNormal := by
  intro p hNorm
  obtain ⟨U, V, hUo, hVo, hUVdisj, hUVeq, hpU, hpV⟩ :=
    exists_clopen_partition_punctured_betaNatRemainder_of_ch hch p
  let Y := {q : Ultrafilter ℕ // q ≠ p.val}
  let H₀ : Set Y := {q : Y | ∃ u ∈ U, u.val = q.val}
  let H₁ : Set Y := {q : Y | ∃ u ∈ V, u.val = q.val}
  have hNstar_closed : IsClosed {q : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter q} := by
    rw [← isOpen_compl_iff]
    have heq : {q : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter q}ᶜ =
        ⋃ n : ℕ, {q : Ultrafilter ℕ | ({n} : Set ℕ) ∈ q} := by
      ext q
      simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hnot
        have hnotle : ¬ (q : Filter ℕ) ≤ Filter.cofinite := hnot
        rw [Filter.le_def] at hnotle; push Not at hnotle
        obtain ⟨s, hs, hsq⟩ := hnotle
        have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
        have hsc : sᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.mpr hsq
        have hcov : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) = sᶜ := by ext x; simp only [mem_compl_iff,
            mem_iUnion, mem_singleton_iff, exists_prop, exists_eq_right']
        obtain ⟨m, _, hm⟩ := (Ultrafilter.finite_biUnion_mem_iff hfin).mp (hcov.symm ▸ hsc)
        exact ⟨m, hm⟩
      · rintro ⟨n, hn⟩ hfree
        have hcf : ({n} : Set ℕ)ᶜ ∈ Filter.cofinite := by
          rw [Filter.mem_cofinite, compl_compl]; exact Set.finite_singleton n
        exact Ultrafilter.compl_mem_iff_notMem.mp (hfree hcf) hn
    rw [heq]
    exact isOpen_iUnion fun n => ultrafilter_isOpen_basic {n}
  have hH₀_cl : IsClosed H₀ := by
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hVo
    have heq : H₀ = ((↑) : Y → Ultrafilter ℕ) ⁻¹'
        ({q : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter q} ∩ Wᶜ) := by
      ext q
      simp only [H₀, mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_compl_iff]
      constructor
      · rintro ⟨u, huU, hEq⟩
        refine ⟨hEq ▸ u.property, fun hW => ?_⟩
        have huV : u ∈ V := by rw [← hWeq]; exact show u.val ∈ W from hEq.symm ▸ hW
        exact Set.disjoint_left.mp hUVdisj huU huV
      · rintro ⟨hfree, hnotW⟩
        let u : BetaNatRemainder := ⟨q.val, hfree⟩
        have hune : u ≠ p := fun h => q.property (congrArg Subtype.val h)
        have huUV : u ∈ U ∪ V := by rw [hUVeq]; exact hune
        rcases huUV with huU | huV
        · exact ⟨u, huU, rfl⟩
        · rw [← hWeq] at huV; exact (hnotW huV).elim
    rw [heq]
    exact (hNstar_closed.inter hWo.isClosed_compl).preimage continuous_subtypeVal
  have hH₁_cl : IsClosed H₁ := by
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hUo
    have heq : H₁ = ((↑) : Y → Ultrafilter ℕ) ⁻¹'
        ({q : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter q} ∩ Wᶜ) := by
      ext q
      simp only [H₁, mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_compl_iff]
      constructor
      · rintro ⟨u, huV, hEq⟩
        refine ⟨hEq ▸ u.property, fun hW => ?_⟩
        have huU : u ∈ U := by rw [← hWeq]; exact show u.val ∈ W from hEq.symm ▸ hW
        exact Set.disjoint_left.mp hUVdisj huU huV
      · rintro ⟨hfree, hnotW⟩
        let u : BetaNatRemainder := ⟨q.val, hfree⟩
        have hune : u ≠ p := fun h => q.property (congrArg Subtype.val h)
        have huUV : u ∈ U ∪ V := by rw [hUVeq]; exact hune
        rcases huUV with huU | huV
        · rw [← hWeq] at huU; exact (hnotW huU).elim
        · exact ⟨u, huV, rfl⟩
    rw [heq]
    exact (hNstar_closed.inter hWo.isClosed_compl).preimage continuous_subtypeVal
  have hHdisj : Disjoint H₀ H₁ := Set.disjoint_left.mpr fun q ⟨u, huU, h1⟩ ⟨v, hvV, h2⟩ =>
    Set.disjoint_left.mp hUVdisj huU ((Subtype.ext (h1.trans h2.symm) : u = v) ▸ hvV)
  obtain ⟨G₀, G₁, hG₀o, hG₁o, hH₀G₀, hH₁G₁, hGdisj⟩ := normal_separation hH₀_cl hH₁_cl hHdisj
  let O₀ : Set (Ultrafilter ℕ) := ((↑) : Y → Ultrafilter ℕ) '' G₀
  let O₁ : Set (Ultrafilter ℕ) := ((↑) : Y → Ultrafilter ℕ) '' G₁
  have hYopen : IsOpen ({p.val}ᶜ : Set (Ultrafilter ℕ)) := isClosed_singleton.isOpen_compl
  have hO₀o : IsOpen O₀ := by
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hG₀o
    have heq : O₀ = W ∩ {p.val}ᶜ := by
      ext x
      simp only [O₀, mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun ⟨y, hyW, hyx⟩ => ⟨hyx ▸ hyW, hyx ▸ y.property⟩,
        fun ⟨hxW, hne⟩ => ⟨⟨x, hne⟩, hxW, rfl⟩⟩
    rw [heq]; exact hWo.inter hYopen
  have hO₁o : IsOpen O₁ := by
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hG₁o
    have heq : O₁ = W ∩ {p.val}ᶜ := by
      ext x
      simp only [O₁, mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun ⟨y, hyW, hyx⟩ => ⟨hyx ▸ hyW, hyx ▸ y.property⟩,
        fun ⟨hxW, hne⟩ => ⟨⟨x, hne⟩, hxW, rfl⟩⟩
    rw [heq]; exact hWo.inter hYopen
  have hOdisj : Disjoint O₀ O₁ := Set.disjoint_left.mpr fun _ ⟨a, ha, h1⟩ ⟨b, hb, h2⟩ =>
    Set.disjoint_left.mp hGdisj ha (Subtype.ext (h1.trans h2.symm) ▸ hb)
  have hcl_open : IsOpen (closure O₀) := by
    let S₀ : Set ℕ := {n : ℕ | (pure n : Ultrafilter ℕ) ∈ O₀}
    have heq : closure O₀ = {q : Ultrafilter ℕ | S₀ ∈ q} := by
      refine Set.Subset.antisymm ?_ ?_
      · refine (ultrafilter_isClosed_basic S₀).closure_subset_iff.mpr fun q hq => ?_
        obtain ⟨_, ⟨A, rfl⟩, hAq, hAO⟩ :=
          ultrafilterBasis_is_basis.exists_subset_of_mem_open hq hO₀o
        exact Filter.mem_of_superset hAq fun n hn => hAO hn
      · intro q hqS
        rw [mem_closure_iff]
        intro W hWo hqW
        obtain ⟨_, ⟨A, rfl⟩, hAq, hAW⟩ :=
          ultrafilterBasis_is_basis.exists_subset_of_mem_open hqW hWo
        obtain ⟨n, hnA, hnS⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hAq hqS)
        exact ⟨pure n, hAW hnA, hnS⟩
    rw [heq]
    exact ultrafilter_isOpen_basic S₀
  have hcl_disj : Disjoint (closure O₀) (closure O₁) := by
    refine Set.disjoint_left.mpr fun x hx0 hx1 => ?_
    obtain ⟨y, hy0, hy1⟩ := mem_closure_iff.mp hx1 (closure O₀) hcl_open hx0
    obtain ⟨z, hz1, hz0⟩ := mem_closure_iff.mp hy0 O₁ hO₁o hy1
    exact Set.disjoint_left.mp hOdisj hz0 hz1
  have hp0 : p.val ∈ closure O₀ := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨u, huW, huU⟩ := mem_closure_iff.mp hpU (((↑) : BetaNatRemainder → Ultrafilter ℕ) ⁻¹' W)
      (hWo.preimage continuous_subtypeVal) hpW
    have hune : u.val ≠ p.val := fun h => by
      have : u = p := Subtype.ext h
      have : u ∈ U ∪ V := Or.inl huU
      rw [hUVeq] at this; exact this ‹u = p›
    exact ⟨u.val, huW, ⟨⟨u.val, hune⟩, hH₀G₀ ⟨u, huU, rfl⟩, rfl⟩⟩
  have hp1 : p.val ∈ closure O₁ := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨u, huW, huV⟩ := mem_closure_iff.mp hpV (((↑) : BetaNatRemainder → Ultrafilter ℕ) ⁻¹' W)
      (hWo.preimage continuous_subtypeVal) hpW
    have hune : u.val ≠ p.val := fun h => by
      have : u = p := Subtype.ext h
      have : u ∈ U ∪ V := Or.inr huV
      rw [hUVeq] at this; exact this ‹u = p›
    exact ⟨u.val, huW, ⟨⟨u.val, hune⟩, hH₁G₁ ⟨u, huV, rfl⟩, rfl⟩⟩
  exact Set.disjoint_left.mp hcl_disj hp0 hp1

/-- Under CH (`𝔠 = ℵ₁`), every point of `ℕ*` is a butterfly point, refuting
`ExistsNonButterflyPointBetaNatRemainder` (`TBE-OP-1732`). -/
theorem existsNonButterflyPointBetaNatRemainder_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BetaNatAndUltrafilters.ExistsNonButterflyPointBetaNatRemainder := by
  rintro ⟨p, hnot⟩
  obtain ⟨U, V, hUo, hVo, hUVdisj, hUVeq, hpU, hpV⟩ :=
    exists_clopen_partition_punctured_betaNatRemainder_of_ch hch p
  apply hnot
  refine ⟨U, V, hUVdisj, ?_, ?_, ?_⟩
  · intro hp; have : p ∈ U ∪ V := Or.inl hp; rw [hUVeq] at this; exact this rfl
  · intro hp; have : p ∈ U ∪ V := Or.inr hp; rw [hUVeq] at this; exact this rfl
  · ext q
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hqU, hqV⟩
      by_contra hne
      have hqUV : q ∈ U ∪ V := by rw [hUVeq]; exact hne
      rcases hqUV with hq | hq
      · obtain ⟨r, hrU, hrV⟩ := mem_closure_iff.mp hqV U hUo hq
        exact Set.disjoint_left.mp hUVdisj hrU hrV
      · obtain ⟨r, hrV, hrU⟩ := mem_closure_iff.mp hqU V hVo hq
        exact Set.disjoint_left.mp hUVdisj hrU hrV
    · rintro rfl; exact ⟨hpU, hpV⟩

/-- Under CH (`𝔠 = ℵ₁`), `ℕ* \ {p}` is never `C*`-embedded in `ℕ*`, refuting
`PartialCstarEmbeddingPuncturedBetaNatRemainder` (`TBE-OP-2147`). -/
theorem partialCstarEmbeddingPuncturedBetaNatRemainder_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BetaNatAndUltrafilters.PartialCstarEmbeddingPuncturedBetaNatRemainder := by
  rintro ⟨⟨p, hCstar⟩, _⟩
  obtain ⟨U, V, hUo, hVo, hUVdisj, hUVeq, hpU, hpV⟩ :=
    exists_clopen_partition_punctured_betaNatRemainder_of_ch hch p
  classical
  let fFun : ↥({p}ᶜ : Set BetaNatRemainder) → ℝ := fun x => if x.val ∈ U then 0 else 1
  have hf_cont : Continuous fFun := by
    rw [continuous_def]
    intro W hWo
    have hU'o : IsOpen {x : ↥({p}ᶜ : Set BetaNatRemainder) | x.val ∈ U} :=
      hUo.preimage continuous_subtypeVal
    have hV'o : IsOpen {x : ↥({p}ᶜ : Set BetaNatRemainder) | x.val ∈ V} :=
      hVo.preimage continuous_subtypeVal
    have hcompl : {x : ↥({p}ᶜ : Set BetaNatRemainder) | x.val ∉ U} =
        {x : ↥({p}ᶜ : Set BetaNatRemainder) | x.val ∈ V} := by
      ext x
      simp only [mem_ofPred_eq]
      constructor
      · intro hnot
        have hxUV : x.val ∈ U ∪ V := by rw [hUVeq]; exact x.property
        exact hxUV.resolve_left hnot
      · intro hxV hxU; exact Set.disjoint_left.mp hUVdisj hxU hxV
    by_cases h0 : (0 : ℝ) ∈ W <;> by_cases h1 : (1 : ℝ) ∈ W
    · have : fFun ⁻¹' W = Set.univ := by
        ext x; simp only [mem_preimage, fFun, mem_univ, iff_true]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · have : fFun ⁻¹' W = {x | x.val ∈ U} := by
        ext x; simp only [mem_preimage, fFun, mem_ofPred_eq]
        split_ifs with hx <;> simp [h0, h1, hx]
      rw [this]; exact hU'o
    · have : fFun ⁻¹' W = {x | x.val ∈ V} := by
        rw [← hcompl]; ext x; simp only [mem_preimage, fFun, mem_ofPred_eq]
        split_ifs with hx <;> simp [h0, h1, hx]
      rw [this]; exact hV'o
    · have : fFun ⁻¹' W = ∅ := by
        ext x; simp only [mem_preimage, fFun, mem_empty_iff_false, iff_false]
        split_ifs <;> assumption
      rw [this]; exact isOpen_empty
  have hbdd : ∃ M : ℝ, ∀ a : ↥({p}ᶜ : Set BetaNatRemainder), |fFun a| ≤ M :=
    ⟨1, fun a => by dsimp only [fFun]; split_ifs <;> norm_num⟩
  obtain ⟨g, hg⟩ := hCstar ⟨fFun, hf_cont⟩ hbdd
  have hg0 : g p = 0 := by
    by_contra hne
    have hW : IsOpen (g ⁻¹' {y : ℝ | y ≠ 0}) :=
      isClosed_singleton.isOpen_compl.preimage g.continuous
    obtain ⟨u, huW, huU⟩ := mem_closure_iff.mp hpU _ hW hne
    have hune : u ≠ p := fun h => by
      have : u ∈ U ∪ V := Or.inl huU; rw [hUVeq] at this; exact this h
    have hgu := hg ⟨u, hune⟩
    simp only [ContinuousMap.coe_mk, fFun, huU, ↓reduceIte] at hgu
    exact huW hgu
  have hg1 : g p = 1 := by
    by_contra hne
    have hW : IsOpen (g ⁻¹' {y : ℝ | y ≠ 1}) :=
      isClosed_singleton.isOpen_compl.preimage g.continuous
    obtain ⟨u, huW, huV⟩ := mem_closure_iff.mp hpV _ hW hne
    have hune : u ≠ p := fun h => by
      have : u ∈ U ∪ V := Or.inr huV; rw [hUVeq] at this; exact this h
    have hunotU : u ∉ U := fun huU => Set.disjoint_left.mp hUVdisj huU huV
    have hgu := hg ⟨u, hune⟩
    simp only [ContinuousMap.coe_mk, fFun, hunotU, ↓reduceIte] at hgu
    exact huW hgu
  linarith

/-! ### Part 2: Density-zero ultrafilter on `ℕ` under CH (`TBE-OP-1731`) -/

private theorem exists_densityZero_subset {B : Set ℕ} (hB : B.Infinite) (f : ℕ → ℕ) :
    ∃ A ⊆ B, A.Infinite ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      ({k : ℕ | k < n ∧ k ∈ f '' A}.ncard : ℝ) < ε * (n : ℝ) := by
  by_cases hfin : (f '' B).Finite
  · refine ⟨B, Subset.rfl, hB, fun ε hε => ?_⟩
    obtain ⟨N, hN⟩ := exists_nat_gt (((f '' B).ncard : ℝ) / ε)
    refine ⟨N, fun n hn => ?_⟩
    have hle : ({k : ℕ | k < n ∧ k ∈ f '' B}.ncard : ℝ) ≤ ((f '' B).ncard : ℝ) := by
      have hsub : {k : ℕ | k < n ∧ k ∈ f '' B} ⊆ f '' B := fun _ h => h.2
      exact_mod_cast Set.ncard_le_ncard hsub hfin
    have hlt : ((f '' B).ncard : ℝ) < ε * (n : ℝ) := by
      have h1 : ((f '' B).ncard : ℝ) / ε < (n : ℝ) :=
        lt_of_lt_of_le hN (by exact_mod_cast hn)
      exact (div_lt_iff₀ hε).mp h1 |>.trans_eq (mul_comm _ _)
    exact lt_of_le_of_lt hle hlt
  · have hpick : ∀ k : ℕ, ∃ a ∈ B, k * k ≤ f a := fun k => by
      obtain ⟨y, ⟨a, haB, rfl⟩, hgt⟩ := Set.Infinite.exists_gt hfin (k * k)
      exact ⟨a, haB, le_of_lt hgt⟩
    choose a haB haf using hpick
    have ha_step : ∀ (k : ℕ) (prev : ∀ j < k, ℕ),
        ∃ m ∈ B, k * k ≤ f m ∧ ∀ j (hj : j < k), prev j hj < m := fun k prev => by
      let M := (Finset.range k).sup (fun j => if h : j < k then prev j h else 0)
      have hsub_inf : (f '' (B \ Set.Iic M)).Infinite := by
        have hdiff_fin : (f '' (B ∩ Set.Iic M)).Finite :=
          ((Set.finite_le_nat M).subset Set.inter_subset_right).image f
        have hsub : f '' B \ f '' (B ∩ Set.Iic M) ⊆ f '' (B \ Set.Iic M) := by
          rintro y ⟨⟨x, hxB, rfl⟩, hnot⟩
          refine ⟨x, ⟨hxB, fun hle => hnot ⟨x, ⟨hxB, hle⟩, rfl⟩⟩, rfl⟩
        exact (Set.Infinite.sdiff hfin hdiff_fin).mono hsub
      obtain ⟨y, ⟨m, ⟨hmB, hmgt⟩, rfl⟩, hgt⟩ := hsub_inf.exists_gt (k * k)
      refine ⟨m, hmB, le_of_lt hgt, fun j hj => ?_⟩
      have h1 : prev j hj ≤ M := by
        have hmem : j ∈ Finset.range k := Finset.mem_range.mpr hj
        have hle := Finset.le_sup (f := fun i => if h : i < k then prev i h else 0) hmem
        simpa only [dite_eq_left hj] using hle
      have h2 : M < m := lt_of_not_ge hmgt
      omega
    let g : ℕ → ℕ := WellFoundedLT.fix fun k ih => Classical.choose (ha_step k ih)
    have hg : ∀ k, g k ∈ B ∧ k * k ≤ f (g k) ∧ ∀ j < k, g j < g k := fun k => by
      have hsp := Classical.choose_spec (ha_step k (fun j _ => g j))
      have heq : g k = Classical.choose (ha_step k (fun j _ => g j)) := by
        conv_lhs => unfold g; rw [WellFoundedLT.fix_eq]
      rw [heq]; exact hsp
    have hg_mono : StrictMono g :=
      strictMono_nat_of_lt_succ fun k => (hg (k + 1)).2.2 k (Nat.lt_succ_self k)
    refine ⟨Set.range g, by rintro _ ⟨k, rfl⟩; exact (hg k).1,
      Set.infinite_range_of_injective hg_mono.injective, fun ε hε => ?_⟩
    obtain ⟨M, hM⟩ := exists_nat_gt (2 / ε + 2)
    refine ⟨M * M + 1, fun n hn => ?_⟩
    let s := Nat.sqrt n + 1
    have hsub : {k : ℕ | k < n ∧ k ∈ f '' Set.range g} ⊆
        (fun j => f (g j)) '' (Finset.range s : Set ℕ) := by
      rintro y ⟨hyn, ⟨_, ⟨j, rfl⟩, rfl⟩⟩
      refine ⟨j, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), rfl⟩
      have hsq : j * j < n := lt_of_le_of_lt (hg j).2.1 hyn
      have hle : j ≤ Nat.sqrt n := Nat.le_sqrt.mpr (le_of_lt hsq)
      omega
    have hcard : ({k : ℕ | k < n ∧ k ∈ f '' Set.range g}.ncard : ℝ) ≤ (s : ℝ) := by
      have h1 : {k : ℕ | k < n ∧ k ∈ f '' Set.range g}.ncard ≤
          ((fun j => f (g j)) '' (Finset.range s : Set ℕ)).ncard :=
        Set.ncard_le_ncard hsub ((Finset.range s).finite_toSet.image _)
      have h2 : ((fun j => f (g j)) '' (Finset.range s : Set ℕ)).ncard ≤
          (Finset.range s : Set ℕ).ncard := Set.ncard_image_le (Finset.range s).finite_toSet
      have h3 : (Finset.range s : Set ℕ).ncard = s := by
        rw [Set.ncard_coe_finset, Finset.card_range]
      exact_mod_cast (h1.trans h2).trans_eq h3
    have hM_pos : (0 : ℝ) < (M : ℝ) := by
      have : (0 : ℝ) < 2 / ε + 2 := by positivity
      exact lt_trans this hM
    have hs_lt : (s : ℝ) < ε * (n : ℝ) := by
      have hn_ge : (M : ℝ) * (M : ℝ) < (n : ℝ) := by exact_mod_cast Nat.lt_of_succ_le hn
      have hsqrt_le : (Nat.sqrt n : ℝ) * (Nat.sqrt n : ℝ) ≤ (n : ℝ) := by
        exact_mod_cast Nat.sqrt_le n
      have hM_le_sqrt : (M : ℝ) ≤ (Nat.sqrt n : ℝ) := by
        have h1 : M ≤ Nat.sqrt n := Nat.le_sqrt.mpr (le_of_lt (Nat.lt_of_succ_le hn))
        exact_mod_cast h1
      have h2_lt : 2 / ε < (Nat.sqrt n : ℝ) := by linarith
      have h1_lt : (1 : ℝ) < (Nat.sqrt n : ℝ) := by
        have : (2 : ℝ) < (M : ℝ) := by
          have : (0 : ℝ) < 2 / ε := by positivity
          linarith
        linarith
      have h2e : 2 < ε * (Nat.sqrt n : ℝ) := by
        have := (div_lt_iff₀ hε).mp h2_lt
        linarith
      have hs_eq : (s : ℝ) = (Nat.sqrt n : ℝ) + 1 := by simp only [Nat.cast_add, Nat.cast_one, s]
      rw [hs_eq]
      nlinarith
    exact lt_of_le_of_lt hcard hs_lt

/-- Under CH (`𝔠 = ℵ₁`), there exists a density-zero (`I_d`) ultrafilter on `ℕ` (`TBE-OP-1731`). -/
theorem existsDensityZeroUltrafilter_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.ExistsDensityZeroUltrafilter := by
  have hcard : #(Set ℕ ⊕ (ℕ → ℕ)) = #TopologyByExample.OmegaOne := by
    simp only [Cardinal.mk_sum, Cardinal.mk_set, Cardinal.mk_arrow, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, Cardinal.aleph0_power_aleph0, hch,
      Cardinal.add_eq_self Cardinal.aleph0_lt_aleph_one.le, mk_omegaOne]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard.symm
  classical
  let step (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, Set ℕ) : Set ℕ :=
    let base : Set ℕ :=
      if hIio : (Set.Iio α).Nonempty then
        if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ prev β.val β.property).Finite then
          Classical.choose h
        else Set.univ
      else Set.univ
    match e α with
    | Sum.inl S =>
      if (base ∩ S).Infinite then base ∩ S else base ∩ Sᶜ
    | Sum.inr f =>
      if h : base.Infinite then Classical.choose (exists_densityZero_subset h f) else base
  let seq : TopologyByExample.OmegaOne → Set ℕ := WellFoundedLT.fix step
  have hseq_eq : ∀ α, seq α = step α (fun β _ => seq β) := fun α => by
    conv_lhs => unfold seq; rw [WellFoundedLT.fix_eq]
  have hseq_ok : ∀ α, (seq α).Infinite ∧ ∀ β < α, (seq α \ seq β).Finite := fun α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hseq_eq α]; dsimp only [step]
      have hbase : ∃ D : Set ℕ, D.Infinite ∧ ∀ β < α, (D \ seq β).Finite := by
        by_cases hIio : (Set.Iio α).Nonempty
        · have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
          have : Nonempty (Set.Iio α) := hIio.to_subtype
          have hdir : ∀ β₁ β₂ : Set.Iio α, ∃ γ : Set.Iio α,
              (seq γ.val \ seq β₁.val).Finite ∧ (seq γ.val \ seq β₂.val).Finite := fun β₁ β₂ => by
            rcases le_total β₁.val β₂.val with hle | hle
            · refine ⟨β₂, ?_, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (ih β₂.val β₂.property).2 β₁.val hlt
              · rw [hEq]; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
            · refine ⟨β₁, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty], ?_⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (ih β₁.val β₁.property).2 β₂.val hlt
              · rw [hEq]; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
          obtain ⟨D, hDinf, hDsub⟩ :=
            exists_pseudoIntersection_of_chain (fun β : Set.Iio α => seq β.val)
            (fun β => (ih β.val β.property).1) hdir
          exact ⟨D, hDinf, fun β hβ => hDsub ⟨β, hβ⟩⟩
        · exact ⟨Set.univ, Set.infinite_univ, fun β hβ => (hIio ⟨β, hβ⟩).elim⟩
      have hbase_ok : (if hIio : (Set.Iio α).Nonempty then
            if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ seq β.val).Finite then
              Classical.choose h
            else Set.univ
          else Set.univ).Infinite ∧
          ∀ β < α, ((if hIio : (Set.Iio α).Nonempty then
            if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ seq β.val).Finite then
              Classical.choose h
            else Set.univ
          else Set.univ) \ seq β).Finite := by
        by_cases hIio : (Set.Iio α).Nonempty
        · obtain ⟨D, hDinf, hDsub⟩ := hbase
          have hex : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ seq β.val).Finite :=
            ⟨D, hDinf, fun β => hDsub β.val β.property⟩
          simp only [dite_eq_left hIio, dite_eq_left hex]
          have hsp := Classical.choose_spec hex
          exact ⟨hsp.1, fun β hβ => hsp.2 ⟨β, hβ⟩⟩
        · simp only [dite_eq_right hIio]
          exact ⟨Set.infinite_univ, fun β hβ => (hIio ⟨β, hβ⟩).elim⟩
      set base := if hIio : (Set.Iio α).Nonempty then
        if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ seq β.val).Finite then
          Classical.choose h
        else Set.univ
      else Set.univ
      cases heα : e α with
      | inl S =>
        dsimp only
        split_ifs with hinf
        · exact ⟨hinf, fun β hβ => (hbase_ok.2 β hβ).subset
            (Set.sdiff_subset_sdiff_left Set.inter_subset_left)⟩
        · have hinf' : (base ∩ Sᶜ).Infinite := by
            intro hfin'
            have hcov : base ⊆ (base ∩ S) ∪ (base ∩ Sᶜ) := fun x hx => by
              by_cases hxS : x ∈ S
              · exact Or.inl ⟨hx, hxS⟩
              · exact Or.inr ⟨hx, hxS⟩
            exact hbase_ok.1 (((Set.not_infinite.mp hinf).union hfin').subset hcov)
          exact ⟨hinf', fun β hβ => (hbase_ok.2 β hβ).subset
            (Set.sdiff_subset_sdiff_left Set.inter_subset_left)⟩
      | inr f =>
        dsimp only
        rw [dite_eq_left hbase_ok.1]
        have hsp := Classical.choose_spec (exists_densityZero_subset hbase_ok.1 f)
        exact ⟨hsp.2.1, fun β hβ => (hbase_ok.2 β hβ).subset
          (Set.sdiff_subset_sdiff_left hsp.1)⟩
  let F : Filter ℕ := Filter.cofinite ⊓ Filter.generate (Set.range seq)
  have hFne : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    have hsfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
    rw [Filter.mem_generate_iff] at ht
    obtain ⟨U, hUsub, hUfin, hUt⟩ := ht
    have hUinter : (⋂₀ U).Infinite := by
      have hidx : ∀ u : U, ∃ α : TopologyByExample.OmegaOne, seq α = u.val :=
        fun u => hUsub u.property
      choose αOf hαOf using hidx
      have hfin_α : (Set.range αOf).Finite := by
        have : Finite U := hUfin.to_subtype
        exact Set.finite_range αOf
      by_cases hUne : U.Nonempty
      · let hfinset := hfin_α.toFinset
        have hne_fs : hfinset.Nonempty := by
          obtain ⟨u, hu⟩ := hUne
          exact ⟨αOf ⟨u, hu⟩, hfin_α.mem_toFinset.mpr ⟨⟨u, hu⟩, rfl⟩⟩
        let γ := hfinset.max' hne_fs
        have hdiff : (seq γ \ ⋂₀ U).Finite := by
          have hsub : seq γ \ ⋂₀ U ⊆ ⋃ u ∈ U, seq γ \ u := by
            intro x ⟨hxγ, hnot⟩
            simp only [mem_sInter] at hnot; push Not at hnot
            obtain ⟨u, huU, hxu⟩ := hnot
            exact Set.mem_iUnion₂.mpr ⟨u, huU, hxγ, hxu⟩
          refine (hUfin.biUnion fun u hu => ?_).subset hsub
          have hle : αOf ⟨u, hu⟩ ≤ γ :=
            Finset.le_max' hfinset _ (hfin_α.mem_toFinset.mpr ⟨⟨u, hu⟩, rfl⟩)
          rw [show u = seq (αOf ⟨u, hu⟩) from (hαOf ⟨u, hu⟩).symm]
          rcases lt_or_eq_of_le hle with hlt | hEq
          · exact (hseq_ok γ).2 _ hlt
          · rw [hEq]; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
        exact ((hseq_ok γ).1.sdiff hdiff).mono fun x hx => by
          by_contra hnot; exact hx.2 ⟨hx.1, hnot⟩
      · rw [Set.not_nonempty_iff_eq_empty.mp hUne, Set.sInter_empty]; exact Set.infinite_univ
    obtain ⟨n, hnU, hns⟩ := (hUinter.sdiff hsfin).nonempty
    exact ⟨n, by by_contra h; exact hns h, hUt hnU⟩
  let u : Ultrafilter ℕ := Ultrafilter.of F
  have hu_free : SetTheory.IsFreeUltrafilter u := (Ultrafilter.of_le F).trans inf_le_left
  have hseq_in : ∀ α, seq α ∈ u := fun α =>
    Ultrafilter.of_le F (Filter.mem_inf_of_right (Filter.mem_generate_of_mem ⟨α, rfl⟩))
  refine ⟨⟨u, hu_free⟩, fun f => ?_⟩
  let α := e.symm (Sum.inr f)
  refine ⟨seq α, hseq_in α, ?_⟩
  have hαeq : e α = Sum.inr f := e.apply_symm_apply _
  have hbase_inf : (if hIio : (Set.Iio α).Nonempty then
        if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ seq β.val).Finite then
          Classical.choose h
        else Set.univ
      else Set.univ).Infinite := by
    by_cases hIio : (Set.Iio α).Nonempty
    · have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
      have : Nonempty (Set.Iio α) := hIio.to_subtype
      have hdir : ∀ β₁ β₂ : Set.Iio α, ∃ γ : Set.Iio α,
          (seq γ.val \ seq β₁.val).Finite ∧ (seq γ.val \ seq β₂.val).Finite := fun β₁ β₂ => by
        rcases le_total β₁.val β₂.val with hle | hle
        · refine ⟨β₂, ?_, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]⟩
          rcases lt_or_eq_of_le hle with hlt | hEq
          · exact (hseq_ok β₂.val).2 β₁.val hlt
          · rw [hEq]; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
        · refine ⟨β₁, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty], ?_⟩
          rcases lt_or_eq_of_le hle with hlt | hEq
          · exact (hseq_ok β₁.val).2 β₂.val hlt
          · rw [hEq]; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
      have hex := exists_pseudoIntersection_of_chain (fun β : Set.Iio α => seq β.val)
        (fun β => (hseq_ok β.val).1) hdir
      simp only [dite_eq_left hIio, dite_eq_left hex]
      exact (Classical.choose_spec hex).1
    · simp only [dite_eq_right hIio]; exact Set.infinite_univ
  have heq : seq α = Classical.choose (exists_densityZero_subset hbase_inf f) := by
    rw [hseq_eq α]; dsimp only [step]; rw [hαeq]; dsimp only; rw [dite_eq_left hbase_inf]
  rw [heq]
  exact (Classical.choose_spec (exists_densityZero_subset hbase_inf f)).2.2

/-! ### Part 3: Gruff ultrafilter on `ℚ` under CH (`TBE-OP-0559`, A-tier) -/

private noncomputable def xiRat : ℝ := Real.sqrt 2

private theorem rat_ne_xiRat (q : ℚ) : (q : ℝ) ≠ xiRat :=
  (irrational_sqrt_two.ne_rat q).symm

private def IsCrowdedRat (S : Set ℚ) : Prop :=
  ∀ x ∈ S, ∀ ε : ℝ, 0 < ε → ∃ y ∈ S, y ≠ x ∧ |(y : ℝ) - x| < ε

private def IsScatteredRat (S : Set ℚ) : Prop :=
  ¬ ∃ E ⊆ S, E.Nonempty ∧ IsCrowdedRat E

private theorem isScatteredRat_mono {S T : Set ℚ} (hST : S ⊆ T) (hT : IsScatteredRat T) :
    IsScatteredRat S := fun ⟨E, hES, hne, hcr⟩ => hT ⟨E, hES.trans hST, hne, hcr⟩

private theorem isScatteredRat_union {S₁ S₂ : Set ℚ}
    (h1 : IsScatteredRat S₁) (h2 : IsScatteredRat S₂) : IsScatteredRat (S₁ ∪ S₂) := by
  rintro ⟨E, hEsub, hEne, hEcr⟩
  by_cases hdense : ∀ x ∈ E, ∀ ε : ℝ, 0 < ε → ∃ y ∈ E ∩ S₁, |(y : ℝ) - x| < ε
  · obtain ⟨x₀, hx₀⟩ := hEne
    obtain ⟨y₀, hy₀, _⟩ := hdense x₀ hx₀ 1 zero_lt_one
    refine h1 ⟨E ∩ S₁, Set.inter_subset_right, ⟨y₀, hy₀⟩, fun x hx ε hε => ?_⟩
    obtain ⟨y, hyE, hyx, hyε⟩ := hEcr x hx.1 (ε / 2) (by linarith)
    have hpos : 0 < min (ε / 2) (|(y : ℝ) - x| / 2) :=
      lt_min (by linarith) (div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyx))) two_pos)
    obtain ⟨z, hz, hzy⟩ := hdense y hyE _ hpos
    have hzx : z ≠ x := fun hEq => by
      have hpos' : 0 < |(y : ℝ) - x| := abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyx))
      subst hEq
      have h1' : |(z : ℝ) - y| < |(y : ℝ) - z| / 2 := lt_of_lt_of_le hzy (min_le_right _ _)
      rw [abs_sub_comm] at h1'
      linarith
    have hzε : |(z : ℝ) - x| < ε := by
      have h1' : |(z : ℝ) - y| < ε / 2 := lt_of_lt_of_le hzy (min_le_left _ _)
      calc |(z : ℝ) - x| = |((z : ℝ) - y) + ((y : ℝ) - x)| := by ring_nf
        _ ≤ |(z : ℝ) - y| + |(y : ℝ) - x| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add h1' hyε
        _ = ε := by ring
    exact ⟨z, hz, hzx, hzε⟩
  · push Not at hdense
    obtain ⟨x₀, hx₀E, ε₀, hε₀, hmiss⟩ := hdense
    let E' : Set ℚ := {y ∈ E | |(y : ℝ) - x₀| < ε₀}
    refine h2 ⟨E', fun y hy => ?_, ⟨x₀, hx₀E, by simpa using hε₀⟩, fun x hx ε hε => ?_⟩
    · rcases hEsub hy.1 with hS1 | hS2
      · exact absurd hy.2 (not_lt_of_ge (hmiss y ⟨hy.1, hS1⟩))
      · exact hS2
    · have hδ : 0 < min ε (ε₀ - |(x : ℝ) - x₀|) := lt_min hε (sub_pos.mpr hx.2)
      obtain ⟨y, hyE, hyx, hyδ⟩ := hEcr x hx.1 _ hδ
      refine ⟨y, ⟨hyE, ?_⟩, hyx, lt_of_lt_of_le hyδ (min_le_left _ _)⟩
      have h1' : |(y : ℝ) - x| < ε₀ - |(x : ℝ) - x₀| := lt_of_lt_of_le hyδ (min_le_right _ _)
      calc |(y : ℝ) - x₀| = |((y : ℝ) - x) + ((x : ℝ) - x₀)| := by ring_nf
        _ ≤ |(y : ℝ) - x| + |(x : ℝ) - x₀| := abs_add_le _ _
        _ < ε₀ := by linarith

private def NearXi (S : Set ℚ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ¬ IsScatteredRat (S ∩ {q : ℚ | |(q : ℝ) - xiRat| < ε})

private theorem nearXi_split {S : Set ℚ} (hS : NearXi S) (A : Set ℚ) :
    NearXi (S ∩ A) ∨ NearXi (S ∩ Aᶜ) := by
  by_contra hboth
  simp only [NearXi] at hboth
  push Not at hboth
  obtain ⟨⟨ε₁, hε₁, h1⟩, ⟨ε₂, hε₂, h2⟩⟩ := hboth
  refine hS (min ε₁ ε₂) (lt_min hε₁ hε₂) ?_
  refine isScatteredRat_mono ?_ (isScatteredRat_union h1 h2)
  intro q ⟨hqS, hqε⟩
  have hqε' : |(q : ℝ) - xiRat| < min ε₁ ε₂ := hqε
  by_cases hqA : q ∈ A
  · exact Or.inl ⟨⟨hqS, hqA⟩,
      show |(q : ℝ) - xiRat| < ε₁ from lt_of_lt_of_le hqε' (min_le_left _ _)⟩
  · exact Or.inr ⟨⟨hqS, hqA⟩,
      show |(q : ℝ) - xiRat| < ε₂ from lt_of_lt_of_le hqε' (min_le_right _ _)⟩

/-- Specification of one binary splitting step in the Cantor-in-`ℚ` tree. -/
private structure RatSplitOk (E : Set ℚ) (q : ℚ) (n : ℕ) (v u₀ u₁ : ℚ × ℝ × ℝ) : Prop where
  u0_eq : u₀.1 = v.1
  u1_mem : u₁.1 ∈ E
  u1_ne_v : u₁.1 ≠ v.1
  u1_ne_q : u₁.1 ≠ q
  l0_ge : v.2.1 ≤ u₀.2.1
  l0_lt : u₀.2.1 < (u₀.1 : ℝ)
  r0_gt : (u₀.1 : ℝ) < u₀.2.2
  r0_le : u₀.2.2 ≤ v.2.2
  l1_ge : v.2.1 ≤ u₁.2.1
  l1_lt : u₁.2.1 < (u₁.1 : ℝ)
  r1_gt : (u₁.1 : ℝ) < u₁.2.2
  r1_le : u₁.2.2 ≤ v.2.2
  disj : u₀.2.2 < u₁.2.1 ∨ u₁.2.2 < u₀.2.1
  w0 : u₀.2.2 - u₀.2.1 < 1 / (2 : ℝ) ^ n
  w1 : u₁.2.2 - u₁.2.1 < 1 / (2 : ℝ) ^ n
  avoid0 : q ≠ u₀.1 → (q : ℝ) < u₀.2.1 ∨ u₀.2.2 < (q : ℝ)
  avoid1 : (q : ℝ) < u₁.2.1 ∨ u₁.2.2 < (q : ℝ)

/-- One binary splitting step for the Cantor-in-`ℚ` tree avoiding `e n`. -/
private theorem cantorRat_split {E : Set ℚ} (hEcr : IsCrowdedRat E) (e : ℕ → ℚ)
    (v : ℚ × ℝ × ℝ) (n : ℕ) (hvE : v.1 ∈ E) (hlv : v.2.1 < (v.1 : ℝ)) (hvr : (v.1 : ℝ) < v.2.2) :
    ∃ u₀ u₁ : ℚ × ℝ × ℝ, RatSplitOk E (e n) n v u₀ u₁ := by
  have hrad : 0 < min ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ)) :=
    lt_min (sub_pos.mpr hlv) (sub_pos.mpr hvr)
  obtain ⟨y₁, hy₁E, hy₁ne, hy₁d⟩ := hEcr v.1 hvE (min ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ)) / 2)
    (by linarith)
  have hex_y : ∃ y ∈ E, y ≠ v.1 ∧ y ≠ e n ∧ v.2.1 < (y : ℝ) ∧ (y : ℝ) < v.2.2 := by
    by_cases hyq : y₁ = e n
    · have hy1pos : 0 < |(y₁ : ℝ) - v.1| / 2 :=
        div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hy₁ne))) two_pos
      obtain ⟨y₂, hy₂E, hy₂ne, hy₂d⟩ := hEcr v.1 hvE
        (min (min ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ)) / 2) (|(y₁ : ℝ) - v.1| / 2))
        (lt_min (by linarith) hy1pos)
      have hy₂ne_q : y₂ ≠ e n := fun hEq => by
        rw [← hyq] at hEq; subst hEq
        have := lt_of_lt_of_le hy₂d (min_le_right _ _); linarith
      have hy₂in := lt_of_lt_of_le hy₂d (min_le_left _ _)
      have hlt1 : |(y₂ : ℝ) - v.1| < (v.1 : ℝ) - v.2.1 :=
        lt_of_lt_of_le hy₂in (by linarith [min_le_left ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ))])
      have hlt2 : |(y₂ : ℝ) - v.1| < v.2.2 - (v.1 : ℝ) :=
        lt_of_lt_of_le hy₂in (by linarith [min_le_right ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ))])
      exact ⟨y₂, hy₂E, hy₂ne, hy₂ne_q, by linarith [(abs_lt.mp hlt1).1],
        by linarith [(abs_lt.mp hlt2).2]⟩
    · have hlt1 : |(y₁ : ℝ) - v.1| < (v.1 : ℝ) - v.2.1 :=
        lt_of_lt_of_le hy₁d (by linarith [min_le_left ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ))])
      have hlt2 : |(y₁ : ℝ) - v.1| < v.2.2 - (v.1 : ℝ) :=
        lt_of_lt_of_le hy₁d (by linarith [min_le_right ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ))])
      exact ⟨y₁, hy₁E, hy₁ne, hyq, by linarith [(abs_lt.mp hlt1).1],
        by linarith [(abs_lt.mp hlt2).2]⟩
  obtain ⟨y, hyE, hyne, hyq, hly, hyr⟩ := hex_y
  let d1 := min (min ((v.1 : ℝ) - v.2.1) (v.2.2 - (v.1 : ℝ)))
    (min ((y : ℝ) - v.2.1) (v.2.2 - (y : ℝ)))
  let d2 := min (|(y : ℝ) - v.1| / 3) (1 / (4 * (2 : ℝ) ^ n))
  let d3 := if e n = v.1 then |(e n : ℝ) - y| / 2
    else min (|(e n : ℝ) - v.1| / 2) (|(e n : ℝ) - y| / 2)
  let δ := min (min d1 d2) d3
  have hd1 : 0 < d1 := lt_min (lt_min (sub_pos.mpr hlv) (sub_pos.mpr hvr))
    (lt_min (sub_pos.mpr hly) (sub_pos.mpr hyr))
  have hd2 : 0 < d2 := lt_min
    (div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyne))) (by norm_num))
    (by positivity)
  have hd3 : 0 < d3 := by
    dsimp only [d3]
    split_ifs with h
    · exact div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyq.symm))) two_pos
    · exact lt_min
        (div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast h))) two_pos)
        (div_pos (abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyq.symm))) two_pos)
  have hδ : 0 < δ := lt_min (lt_min hd1 hd2) hd3
  have hδ_d1 : δ ≤ d1 := le_trans (min_le_left _ _) (min_le_left _ _)
  have hδ_d2 : δ ≤ d2 := le_trans (min_le_left _ _) (min_le_right _ _)
  have hδ_d3 : δ ≤ d3 := min_le_right _ _
  have hδ_pow : 2 * δ < 1 / (2 : ℝ) ^ n := by
    have h1 : δ ≤ 1 / (4 * (2 : ℝ) ^ n) := le_trans hδ_d2 (min_le_right _ _)
    have hp : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
    have h2 : 1 / (2 * (2 : ℝ) ^ n) < 1 / (2 : ℝ) ^ n := by
      rw [div_lt_div_iff₀ (by positivity) hp]; linarith
    have h3 : 2 * (1 / (4 * (2 : ℝ) ^ n)) = 1 / (2 * (2 : ℝ) ^ n) := by ring
    linarith
  have hδ_sep : 2 * δ < |(y : ℝ) - v.1| := by
    have h1 : δ ≤ |(y : ℝ) - v.1| / 3 := le_trans hδ_d2 (min_le_left _ _)
    have hp : 0 < |(y : ℝ) - v.1| := abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hyne))
    linarith
  refine ⟨(v.1, (v.1 : ℝ) - δ, (v.1 : ℝ) + δ), (y, (y : ℝ) - δ, (y : ℝ) + δ),
    ⟨rfl, hyE, hyne, hyq,
      by linarith [le_trans hδ_d1 (le_trans (min_le_left _ _) (min_le_left _ _))],
      by linarith, by linarith,
      by linarith [le_trans hδ_d1 (le_trans (min_le_left _ _) (min_le_right _ _))],
      by linarith [le_trans hδ_d1 (le_trans (min_le_right _ _) (min_le_left _ _))],
      by linarith, by linarith,
      by linarith [le_trans hδ_d1 (le_trans (min_le_right _ _) (min_le_right _ _))],
      ?_, by linarith, by linarith, ?_, ?_⟩⟩
  · rcases lt_or_gt_of_ne (show (v.1 : ℝ) ≠ (y : ℝ) by exact_mod_cast hyne.symm) with hlt | hgt
    · left; rw [abs_of_pos (sub_pos.mpr hlt)] at hδ_sep; linarith
    · right; rw [abs_of_neg (sub_neg.mpr hgt)] at hδ_sep; linarith
  · intro hne
    have h1 : δ ≤ |(e n : ℝ) - v.1| / 2 := by
      have : d3 = min (|(e n : ℝ) - v.1| / 2) (|(e n : ℝ) - y| / 2) := by
        dsimp only [d3]; simp only [hne, ↓reduceIte]
      exact le_trans hδ_d3 (this ▸ min_le_left _ _)
    rcases lt_or_gt_of_ne (show (e n : ℝ) ≠ (v.1 : ℝ) by exact_mod_cast hne) with hlt | hgt
    · left; rw [abs_of_neg (sub_neg.mpr hlt)] at h1; linarith
    · right; rw [abs_of_pos (sub_pos.mpr hgt)] at h1; linarith
  · have h1 : δ ≤ |(e n : ℝ) - y| / 2 := by
      refine le_trans hδ_d3 ?_
      dsimp only [d3]; split_ifs
      · exact le_rfl
      · exact min_le_right _ _
    rcases lt_or_gt_of_ne (show (e n : ℝ) ≠ (y : ℝ) by exact_mod_cast hyq.symm) with hlt | hgt
    · left; rw [abs_of_neg (sub_neg.mpr hlt)] at h1; linarith
    · right; rw [abs_of_pos (sub_pos.mpr hgt)] at h1; linarith

/-- Closedness helper for the Cantor-in-`ℚ` tree. -/
private theorem cantorRat_isClosed {E : Set ℚ} {e : ℕ → ℚ} (he : Surjective e)
    (tr : List Bool → ℚ × ℝ × ℝ)
    (htr_ok : ∀ s, (tr s).2.1 < ((tr s).1 : ℝ) ∧ ((tr s).1 : ℝ) < (tr s).2.2)
    (htr_spec : ∀ s, RatSplitOk E (e s.length) s.length (tr s)
      (tr (false :: s)) (tr (true :: s)))
    (hK_in_lvl : ∀ n, ∀ q ∈ Set.range (fun s : List Bool => (tr s).1),
      ∃ s : List Bool, s.length = n ∧ (tr s).2.1 < (q : ℝ) ∧ (q : ℝ) < (tr s).2.2) :
    IsClosed (Set.range (fun s : List Bool => (tr s).1)) := by
  let K : Set ℚ := Set.range (fun s : List Bool => (tr s).1)
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro q hqK
  obtain ⟨n, rfl⟩ := he q
  have havoid : ∀ s : List Bool, s.length = n + 1 →
      (e n : ℝ) < (tr s).2.1 ∨ (tr s).2.2 < (e n : ℝ) := by
    intro s hs
    cases s with
    | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at hs
    | cons b s₁ =>
      simp only [List.length_cons, Nat.succ.injEq] at hs
      have hsp := htr_spec s₁
      cases b
      · have hne : e n ≠ (tr (false :: s₁)).1 := fun h => hqK ⟨false :: s₁, h.symm⟩
        exact hs ▸ hsp.avoid0 (hs.symm ▸ hne)
      · exact hs ▸ hsp.avoid1
  let Lv : Set (List Bool) := {s | s.length = n + 1}
  have hLv_fin : Lv.Finite := by
    have hfin_k : ∀ k : ℕ, ({s : List Bool | s.length = k}).Finite := fun k => by
      induction k with
      | zero =>
        exact (Set.finite_singleton []).subset fun s hs => List.length_eq_zero_iff.mp hs
      | succ k ih =>
        refine ((ih.image (List.cons false)).union (ih.image (List.cons true))).subset ?_
        intro s hs
        cases s with
        | nil => simp only [mem_ofPred_eq, List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff,
            one_ne_zero, and_false] at hs
        | cons b t =>
          have ht : t.length = k := by simpa only [mem_ofPred_eq, List.length_cons,
              Nat.add_right_cancel_iff] using hs
          cases b
          · exact Or.inl ⟨t, ht, rfl⟩
          · exact Or.inr ⟨t, ht, rfl⟩
    exact hfin_k (n + 1)
  have hdist_pos : ∀ s : Lv,
      0 < min |(e n : ℝ) - (tr s.val).2.1| |(e n : ℝ) - (tr s.val).2.2| := fun s => by
    have hlr := lt_trans (htr_ok s.val).1 (htr_ok s.val).2
    rcases havoid s.val s.property with hlt | hgt
    · exact lt_min (abs_pos.mpr (sub_ne_zero.mpr (ne_of_lt hlt)))
        (abs_pos.mpr (sub_ne_zero.mpr (ne_of_lt (lt_trans hlt hlr))))
    · exact lt_min (abs_pos.mpr (sub_ne_zero.mpr (ne_of_gt (lt_trans hlr hgt))))
        (abs_pos.mpr (sub_ne_zero.mpr (ne_of_gt hgt)))
  let F : Finset (List Bool) := hLv_fin.toFinset
  have hFne : F.Nonempty :=
    ⟨List.replicate (n + 1) false, hLv_fin.mem_toFinset.mpr (by simp [Lv])⟩
  let δ := F.inf' hFne (fun s => min |(e n : ℝ) - (tr s).2.1| |(e n : ℝ) - (tr s).2.2|)
  have hδ : 0 < δ := (Finset.lt_inf'_iff hFne).mpr fun s hs =>
    hdist_pos ⟨s, hLv_fin.mem_toFinset.mp hs⟩
  refine ⟨δ, hδ, fun y hy hyK => ?_⟩
  obtain ⟨s, hslen, hls, hrs⟩ := hK_in_lvl (n + 1) y hyK
  have hδs : δ ≤ min |(e n : ℝ) - (tr s).2.1| |(e n : ℝ) - (tr s).2.2| :=
    Finset.inf'_le _ (hLv_fin.mem_toFinset.mpr hslen)
  have hyd : |(y : ℝ) - (e n : ℝ)| < δ := by
    simpa only [Rat.dist_eq] using Metric.mem_ball.mp hy
  rcases havoid s hslen with hlt | hgt
  · have h1 : δ ≤ (tr s).2.1 - (e n : ℝ) := by
      have := le_trans hδs (min_le_left _ _); rw [abs_of_neg (sub_neg.mpr hlt)] at this; linarith
    linarith [(abs_lt.mp hyd).2]
  · have h1 : δ ≤ (e n : ℝ) - (tr s).2.2 := by
      have := le_trans hδs (min_le_right _ _); rw [abs_of_pos (sub_pos.mpr hgt)] at this; linarith
    linarith [(abs_lt.mp hyd).1]

/-- Cantor-in-`ℚ` extraction: every nonempty crowded subset `E ⊆ ℚ` meeting `(a, b)` contains a
nonempty closed nowhere dense crowded subset `K ⊆ E ∩ (a, b)`. -/
private theorem exists_closed_nwd_crowded_in_interval {E : Set ℚ} (hEcr : IsCrowdedRat E)
    {a b : ℝ} {x₀ : ℚ} (hx₀E : x₀ ∈ E) (hax₀ : a < (x₀ : ℝ)) (hx₀b : (x₀ : ℝ) < b) :
    ∃ K : Set ℚ, K.Nonempty ∧ K ⊆ E ∧ IsClosed K ∧ IsNowhereDense K ∧ IsCrowdedRat K ∧
      ∀ q ∈ K, a < (q : ℝ) ∧ (q : ℝ) < b := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let Node := ℚ × ℝ × ℝ
  have hinit_d : 0 < min ((x₀ : ℝ) - a) (b - (x₀ : ℝ)) / 2 :=
    div_pos (lt_min (sub_pos.mpr hax₀) (sub_pos.mpr hx₀b)) two_pos
  let d₀ := min ((x₀ : ℝ) - a) (b - (x₀ : ℝ)) / 2
  let root : Node := (x₀, (x₀ : ℝ) - d₀, (x₀ : ℝ) + d₀)
  classical
  let child (v : Node) (n : ℕ) (dir : Bool) : Node :=
    if h : v.1 ∈ E ∧ v.2.1 < (v.1 : ℝ) ∧ (v.1 : ℝ) < v.2.2 then
      let hs := cantorRat_split hEcr e v n h.1 h.2.1 h.2.2
      if dir then Classical.choose (Classical.choose_spec hs) else Classical.choose hs
    else root
  have hchild_spec : ∀ v n (hvE : v.1 ∈ E) (hlv : v.2.1 < (v.1 : ℝ)) (hvr : (v.1 : ℝ) < v.2.2),
      RatSplitOk E (e n) n v (child v n false) (child v n true) := fun v n hvE hlv hvr => by
    have hpre : v.1 ∈ E ∧ v.2.1 < (v.1 : ℝ) ∧ (v.1 : ℝ) < v.2.2 := ⟨hvE, hlv, hvr⟩
    have hc0 : child v n false = Classical.choose (cantorRat_split hEcr e v n hvE hlv hvr) := by
      dsimp only [child]; rw [dite_eq_left hpre]; rfl
    have hc1 : child v n true =
        Classical.choose (Classical.choose_spec (cantorRat_split hEcr e v n hvE hlv hvr)) := by
      dsimp only [child]; rw [dite_eq_left hpre]; rfl
    rw [hc0, hc1]
    exact Classical.choose_spec (Classical.choose_spec (cantorRat_split hEcr e v n hvE hlv hvr))
  let tr : List Bool → Node := fun s =>
    List.rec root (fun b bs cur => child cur bs.length b) s
  have htr_cons : ∀ b s, tr (b :: s) = child (tr s) s.length b := fun _ _ => rfl
  have htr_ok : ∀ s : List Bool,
      (tr s).1 ∈ E ∧ (tr s).2.1 < ((tr s).1 : ℝ) ∧ ((tr s).1 : ℝ) < (tr s).2.2 ∧
      a < (tr s).2.1 ∧ (tr s).2.2 < b := by
    intro s
    induction s with
    | nil =>
      refine ⟨hx₀E, by dsimp only [tr, root, d₀]; linarith [hinit_d],
        by dsimp only [tr, root, d₀]; linarith [hinit_d], ?_, ?_⟩
      · dsimp only [tr, root, d₀]
        have := min_le_left ((x₀ : ℝ) - a) (b - (x₀ : ℝ)); linarith
      · dsimp only [tr, root, d₀]
        have := min_le_right ((x₀ : ℝ) - a) (b - (x₀ : ℝ)); linarith
    | cons b s ih =>
      have hsp := hchild_spec (tr s) s.length ih.1 ih.2.1 ih.2.2.1
      rw [htr_cons]
      cases b
      · exact ⟨hsp.u0_eq.symm ▸ ih.1, hsp.l0_lt, hsp.r0_gt,
          lt_of_lt_of_le ih.2.2.2.1 hsp.l0_ge, lt_of_le_of_lt hsp.r0_le ih.2.2.2.2⟩
      · exact ⟨hsp.u1_mem, hsp.l1_lt, hsp.r1_gt,
          lt_of_lt_of_le ih.2.2.2.1 hsp.l1_ge, lt_of_le_of_lt hsp.r1_le ih.2.2.2.2⟩
  have htr_spec : ∀ s, RatSplitOk E (e s.length) s.length (tr s)
      (tr (false :: s)) (tr (true :: s)) := fun s => by
    have ih := htr_ok s
    exact hchild_spec (tr s) s.length ih.1 ih.2.1 ih.2.2.1
  have htr_sub : ∀ b s, (tr s).2.1 ≤ (tr (b :: s)).2.1 ∧ (tr (b :: s)).2.2 ≤ (tr s).2.2 :=
    fun b s => by
    cases b
    · exact ⟨(htr_spec s).l0_ge, (htr_spec s).r0_le⟩
    · exact ⟨(htr_spec s).l1_ge, (htr_spec s).r1_le⟩
  have htr_sub_append : ∀ t s, (tr s).2.1 ≤ (tr (t ++ s)).2.1 ∧ (tr (t ++ s)).2.2 ≤ (tr s).2.2 := by
    intro t s
    induction t with
    | nil => exact ⟨le_rfl, le_rfl⟩
    | cons b t ih =>
      exact ⟨le_trans ih.1 (htr_sub b (t ++ s)).1, le_trans (htr_sub b (t ++ s)).2 ih.2⟩
  have htr_false_rep : ∀ k s, (tr (List.replicate k false ++ s)).1 = (tr s).1 := by
    intro k s
    induction k with
    | zero => rfl
    | succ k ih => rw [List.replicate_succ, List.cons_append, (htr_spec _).u0_eq, ih]
  have htr_disj_len : ∀ n (s t : List Bool), s.length = n → t.length = n → s ≠ t →
      (tr s).2.2 < (tr t).2.1 ∨ (tr t).2.2 < (tr s).2.1 := by
    intro n
    induction n with
    | zero =>
      intro s t hs ht hne
      rw [List.length_eq_zero_iff.mp hs, List.length_eq_zero_iff.mp ht] at hne
      exact (hne rfl).elim
    | succ n ih =>
      intro s t hs ht hne
      cases s with
      | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hs
      | cons b₁ s₁ =>
        cases t with
        | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at ht
        | cons b₂ t₁ =>
          simp only [List.length_cons, Nat.succ.injEq] at hs ht
          by_cases hst : s₁ = t₁
          · subst hst
            cases b₁ <;> cases b₂
            · exact (hne rfl).elim
            · exact (htr_spec s₁).disj
            · exact (htr_spec s₁).disj.symm
            · exact (hne rfl).elim
          · rcases ih s₁ t₁ hs ht hst with hlt | hgt
            · left; exact lt_of_le_of_lt (htr_sub b₁ s₁).2 (lt_of_lt_of_le hlt (htr_sub b₂ t₁).1)
            · right; exact lt_of_le_of_lt (htr_sub b₂ t₁).2 (lt_of_lt_of_le hgt (htr_sub b₁ s₁).1)
  let K : Set ℚ := Set.range (fun s : List Bool => (tr s).1)
  have hK_in_lvl : ∀ n, ∀ q ∈ K, ∃ s : List Bool, s.length = n ∧
      (tr s).2.1 < (q : ℝ) ∧ (q : ℝ) < (tr s).2.2 := by
    rintro n _ ⟨t, rfl⟩
    dsimp only
    by_cases hle : t.length ≤ n
    · let s := List.replicate (n - t.length) false ++ t
      have hslen : s.length = n := by simp [s]; omega
      have hsq : (tr s).1 = (tr t).1 := htr_false_rep (n - t.length) t
      exact ⟨s, hslen, hsq ▸ (htr_ok s).2.1, hsq ▸ (htr_ok s).2.2.1⟩
    · let k := t.length - n
      let s := t.drop k
      have hslen : s.length = n := by simp only [List.length_drop, s, k]; omega
      have hteq : t = t.take k ++ s := (List.take_append_drop k t).symm
      have hsub : (tr s).2.1 ≤ (tr t).2.1 ∧ (tr t).2.2 ≤ (tr s).2.2 := by
        have h := htr_sub_append (t.take k) s
        rwa [← hteq] at h
      exact ⟨s, hslen, lt_of_le_of_lt hsub.1 (htr_ok t).2.1, lt_of_lt_of_le (htr_ok t).2.2.1 hsub.2⟩
  have hK_closed : IsClosed K :=
    cantorRat_isClosed he tr (fun s => ⟨(htr_ok s).2.1, (htr_ok s).2.2.1⟩) htr_spec hK_in_lvl
  have htr_width : ∀ b s, (tr (b :: s)).2.2 - (tr (b :: s)).2.1 < 1 / (2 : ℝ) ^ s.length := by
    intro b s
    cases b
    · exact (htr_spec s).w0
    · exact (htr_spec s).w1
  have hK_nwd : IsNowhereDense K := by
    rw [IsNowhereDense, hK_closed.closure_eq, Set.eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    obtain ⟨s, hslen, hls, hrs⟩ := hK_in_lvl (m + 1) x (interior_subset hx)
    have hwid : (tr s).2.2 - (tr s).2.1 < ε := by
      cases s with
      | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hslen
      | cons b s' =>
        simp only [List.length_cons, Nat.succ.injEq] at hslen
        have h1 := htr_width b s'
        rw [hslen, ← one_div_pow] at h1
        exact lt_trans h1 hm
    have hgap : (tr (false :: s)).2.2 < (tr (true :: s)).2.1 ∨
        (tr (true :: s)).2.2 < (tr (false :: s)).2.1 := (htr_spec s).disj
    have hex_r : ∃ r : ℚ, (tr s).2.1 < (r : ℝ) ∧ (r : ℝ) < (tr s).2.2 ∧
        ¬ ((tr (false :: s)).2.1 < (r : ℝ) ∧ (r : ℝ) < (tr (false :: s)).2.2) ∧
        ¬ ((tr (true :: s)).2.1 < (r : ℝ) ∧ (r : ℝ) < (tr (true :: s)).2.2) := by
      rcases hgap with hlt | hgt
      · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
        exact ⟨r,
          by linarith [(htr_sub false s).1, (htr_ok (false :: s)).2.1, (htr_ok (false :: s)).2.2.1],
          by linarith [(htr_sub true s).2, (htr_ok (true :: s)).2.1, (htr_ok (true :: s)).2.2.1],
          fun h => by linarith, fun h => by linarith⟩
      · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hgt
        exact ⟨r,
          by linarith [(htr_sub true s).1, (htr_ok (true :: s)).2.1, (htr_ok (true :: s)).2.2.1],
          by linarith [(htr_sub false s).2, (htr_ok (false :: s)).2.1, (htr_ok (false :: s)).2.2.1],
          fun h => by linarith, fun h => by linarith⟩
    obtain ⟨r, hlr, hrr, hnot0, hnot1⟩ := hex_r
    have hr_ball : r ∈ Metric.ball x ε := by
      rw [Metric.mem_ball, Rat.dist_eq, abs_lt]
      exact ⟨by linarith, by linarith⟩
    have hrK : r ∈ K := interior_subset (hball hr_ball)
    obtain ⟨t, htlen, hlt, hrt⟩ := hK_in_lvl (m + 2) r hrK
    cases t with
    | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff,
        OfNat.ofNat_ne_zero, and_false] at htlen
    | cons b t' =>
      simp only [List.length_cons, Nat.succ.injEq] at htlen
      by_cases hts : t' = s
      · subst hts
        cases b
        · exact hnot0 ⟨hlt, hrt⟩
        · exact hnot1 ⟨hlt, hrt⟩
      · rcases htr_disj_len (m + 1) t' s htlen hslen hts with hd | hd
        · have := (htr_sub b t').2; linarith
        · have := (htr_sub b t').1; linarith
  refine ⟨K, ⟨x₀, [], rfl⟩, by rintro _ ⟨s, rfl⟩; exact (htr_ok s).1, hK_closed, hK_nwd, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ ε hε
    dsimp only
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    let t := List.replicate (m + 1) false ++ s
    have hteq : (tr t).1 = (tr s).1 := htr_false_rep (m + 1) s
    refine ⟨(tr (true :: t)).1, ⟨true :: t, rfl⟩, hteq ▸ (htr_spec t).u1_ne_v, ?_⟩
    have hwid : (tr t).2.2 - (tr t).2.1 < ε := by
      let s' := List.replicate m false ++ s
      have heqt : t = false :: s' := by simp only [List.replicate_succ, List.cons_append, t, s']
      have hs'len : m ≤ s'.length := by simp only [List.length_append, List.length_replicate,
          le_add_iff_nonneg_right, zero_le, s']
      have h1 : (tr t).2.2 - (tr t).2.1 < 1 / (2 : ℝ) ^ s'.length := heqt ▸ htr_width false s'
      have h2 : (1 / (2 : ℝ) ^ s'.length) ≤ (1 / 2 : ℝ) ^ m := by
        rw [one_div_pow]
        exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hs'len)
      linarith
    have h1 := (htr_ok t).2.1
    have h2 := (htr_ok t).2.2.1
    have h3 := lt_of_le_of_lt (htr_sub true t).1 (htr_ok (true :: t)).2.1
    have h4 := lt_of_lt_of_le (htr_ok (true :: t)).2.2.1 (htr_sub true t).2
    rw [← hteq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨lt_trans (htr_ok s).2.2.2.1 (htr_ok s).2.1, lt_trans (htr_ok s).2.2.1 (htr_ok s).2.2.2.2⟩

/-- Annular extraction of a closed nowhere dense crowded `NearXi` set from an antitone sequence
`B : ℕ → Set ℚ` of `NearXi` sets. -/
private theorem nearXi_extract_seq (B : ℕ → Set ℚ) (hB : ∀ n, NearXi (B n)) (hBanti : Antitone B) :
    ∃ C : Set ℚ, IsClosed C ∧ IsNowhereDense C ∧ IsCrowdedRat C ∧ NearXi C ∧ C ⊆ B 0 ∧
      ∀ n, ∃ δ : ℝ, 0 < δ ∧ C ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ B n := by
  have hstep : ∀ (n : ℕ) (ε : ℝ), 0 < ε →
      ∃ (K : Set ℚ) (ε' : ℝ),
        0 < ε' ∧ ε' ≤ ε / 2 ∧
        K.Nonempty ∧ K ⊆ B n ∧ IsClosed K ∧ IsNowhereDense K ∧ IsCrowdedRat K ∧
        ∀ q ∈ K, 2 * ε' < |(q : ℝ) - xiRat| ∧ |(q : ℝ) - xiRat| < ε := by
    intro n ε hε
    have hnot := hB n ε hε
    simp only [IsScatteredRat] at hnot; push Not at hnot
    obtain ⟨E, hEsub, ⟨x₀, hx₀E⟩, hEcr⟩ := hnot
    have hne : |(x₀ : ℝ) - xiRat| > 0 := abs_pos.mpr (sub_ne_zero.mpr (rat_ne_xiRat x₀))
    have hlt : |(x₀ : ℝ) - xiRat| < ε := (hEsub hx₀E).2
    let r := min (|(x₀ : ℝ) - xiRat| / 2) (ε - |(x₀ : ℝ) - xiRat|)
    have hr : 0 < r := lt_min (by linarith) (sub_pos.mpr hlt)
    obtain ⟨K, hKne, hKE, hKcl, hKnwd, hKcr, hKint⟩ :=
      exists_closed_nwd_crowded_in_interval hEcr hx₀E (a := (x₀ : ℝ) - r) (b := (x₀ : ℝ) + r)
        (by linarith) (by linarith)
    let ε' := min (ε / 2) (|(x₀ : ℝ) - xiRat| / 6)
    refine ⟨K, ε', lt_min (by linarith) (by linarith), min_le_left _ _, hKne,
      hKE.trans (hEsub.trans Set.inter_subset_left), hKcl, hKnwd, hKcr, fun q hqK => ?_⟩
    obtain ⟨hql, hqr⟩ := hKint q hqK
    have hqd : |(q : ℝ) - x₀| < r := abs_lt.mpr ⟨by linarith, by linarith⟩
    have h1 : |(q : ℝ) - x₀| < |(x₀ : ℝ) - xiRat| / 2 := lt_of_lt_of_le hqd (min_le_left _ _)
    have h2 : |(q : ℝ) - x₀| < ε - |(x₀ : ℝ) - xiRat| := lt_of_lt_of_le hqd (min_le_right _ _)
    have hlo : |(x₀ : ℝ) - xiRat| / 2 < |(q : ℝ) - xiRat| := by
      have htri : |(x₀ : ℝ) - xiRat| ≤ |(x₀ : ℝ) - q| + |(q : ℝ) - xiRat| := by
        calc |(x₀ : ℝ) - xiRat| = |((x₀ : ℝ) - q) + ((q : ℝ) - xiRat)| := by ring_nf
          _ ≤ |(x₀ : ℝ) - q| + |(q : ℝ) - xiRat| := abs_add_le _ _
      rw [abs_sub_comm (x₀ : ℝ) (q : ℝ)] at htri
      linarith
    have hhi : |(q : ℝ) - xiRat| < ε := by
      calc |(q : ℝ) - xiRat| = |((q : ℝ) - x₀) + ((x₀ : ℝ) - xiRat)| := by ring_nf
        _ ≤ |(q : ℝ) - x₀| + |(x₀ : ℝ) - xiRat| := abs_add_le _ _
        _ < ε := by linarith
    have hε'le : ε' ≤ |(x₀ : ℝ) - xiRat| / 6 := min_le_right _ _
    exact ⟨by linarith, hhi⟩
  let State := {p : ℝ × Set ℚ // 0 < p.1}
  let recSt : ℕ → State :=
    Nat.rec ⟨(1, ∅), zero_lt_one⟩ fun n cur =>
      let hs := hstep n cur.val.1 cur.property
      let K := Classical.choose hs
      let hs2 := Classical.choose_spec hs
      let ε' := Classical.choose hs2
      ⟨(ε', K), (Classical.choose_spec hs2).1⟩
  let εSeq (n : ℕ) : ℝ := (recSt n).val.1
  let KSeq (n : ℕ) : Set ℚ := (recSt (n + 1)).val.2
  have hε_pos : ∀ n, 0 < εSeq n := fun n => (recSt n).property
  have hK_prop : ∀ n,
      εSeq (n + 1) ≤ εSeq n / 2 ∧
      (KSeq n).Nonempty ∧ KSeq n ⊆ B n ∧ IsClosed (KSeq n) ∧ IsNowhereDense (KSeq n) ∧
      IsCrowdedRat (KSeq n) ∧
      ∀ q ∈ KSeq n, 2 * εSeq (n + 1) < |(q : ℝ) - xiRat| ∧ |(q : ℝ) - xiRat| < εSeq n := fun n => by
    have hsp := Classical.choose_spec
      (Classical.choose_spec (hstep n (recSt n).val.1 (recSt n).property))
    exact ⟨hsp.2.1, hsp.2.2.1, hsp.2.2.2.1, hsp.2.2.2.2.1, hsp.2.2.2.2.2.1, hsp.2.2.2.2.2.2.1,
      hsp.2.2.2.2.2.2.2⟩
  have hε_le_pow : ∀ n, εSeq n ≤ (1 / 2 : ℝ) ^ n := by
    intro n
    induction n with
    | zero => simp only [Nat.rec_zero, one_div, pow_zero, Std.le_refl, εSeq, recSt]
    | succ n ih =>
      have h1 := (hK_prop n).1
      rw [pow_succ]
      linarith
  have hε_anti : Antitone εSeq := antitone_nat_of_succ_le fun n => by
    have := (hK_prop n).1; have := hε_pos n; linarith
  let C : Set ℚ := ⋃ n : ℕ, KSeq n
  have hC_closed : IsClosed C := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro q hqC
    have hqpos : 0 < |(q : ℝ) - xiRat| := abs_pos.mpr (sub_ne_zero.mpr (rat_ne_xiRat q))
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < |(q : ℝ) - xiRat| / 2 by linarith)
      (by norm_num : (1 / 2 : ℝ) < 1)
    have hopen_fin : IsOpen (⋃ n ∈ Finset.range N, KSeq n)ᶜ :=
      (isClosed_biUnion_finset fun n _ => (hK_prop n).2.2.2.1).isOpen_compl
    have hq_not_fin : q ∈ (⋃ n ∈ Finset.range N, KSeq n)ᶜ := fun h => by
      obtain ⟨n, _, hqn⟩ := Set.mem_iUnion₂.mp h
      exact hqC (Set.mem_iUnion.mpr ⟨n, hqn⟩)
    obtain ⟨r₁, hr₁, hball1⟩ := Metric.isOpen_iff.mp hopen_fin q hq_not_fin
    refine ⟨min r₁ (|(q : ℝ) - xiRat| / 2), lt_min hr₁ (by linarith), fun y hy hyC => ?_⟩
    obtain ⟨n, hyn⟩ := Set.mem_iUnion.mp hyC
    by_cases hn : n < N
    · have hy1 : y ∈ Metric.ball q r₁ :=
        Metric.mem_ball.mpr (lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_left _ _))
      exact hball1 hy1 (Set.mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hn, hyn⟩)
    · have hy2 : |(y : ℝ) - q| < |(q : ℝ) - xiRat| / 2 := by
        have := lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_right _ _)
        simpa only [gt_iff_lt, Rat.dist_eq] using this
      have hyx : |(y : ℝ) - xiRat| < εSeq n := ((hK_prop n).2.2.2.2.2.2 y hyn).2
      have hεn : εSeq n ≤ εSeq N := hε_anti (le_of_not_gt hn)
      have hεN : εSeq N < |(q : ℝ) - xiRat| / 2 := lt_of_le_of_lt (hε_le_pow N) hN
      have htri : |(q : ℝ) - xiRat| ≤ |(q : ℝ) - y| + |(y : ℝ) - xiRat| := by
        calc |(q : ℝ) - xiRat| = |((q : ℝ) - y) + ((y : ℝ) - xiRat)| := by ring_nf
          _ ≤ |(q : ℝ) - y| + |(y : ℝ) - xiRat| := abs_add_le _ _
      rw [abs_sub_comm (q : ℝ) (y : ℝ)] at htri
      linarith
  have hC_nwd : IsNowhereDense C := by
    rw [IsNowhereDense, hC_closed.closure_eq, Set.eq_empty_iff_forall_notMem]
    intro q hq
    obtain ⟨n, hqn⟩ := Set.mem_iUnion.mp (interior_subset hq)
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp isOpen_interior q hq
    have hq_lo : 2 * εSeq (n + 1) < |(q : ℝ) - xiRat| := ((hK_prop n).2.2.2.2.2.2 q hqn).1
    have hq_hi : |(q : ℝ) - xiRat| < εSeq n := ((hK_prop n).2.2.2.2.2.2 q hqn).2
    let δ := min r (min (|(q : ℝ) - xiRat| - 2 * εSeq (n + 1)) (εSeq n - |(q : ℝ) - xiRat|))
    have hδ : 0 < δ := lt_min hr (lt_min (sub_pos.mpr hq_lo) (sub_pos.mpr hq_hi))
    have hsub_Kn : Metric.ball q δ ⊆ KSeq n := by
      intro y hy
      have hyC : y ∈ C := interior_subset (hball (Metric.mem_ball.mpr
        (lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_left _ _))))
      obtain ⟨m, hym⟩ := Set.mem_iUnion.mp hyC
      have hyd : |(y : ℝ) - q| < δ := by
        simpa only [Rat.dist_eq] using Metric.mem_ball.mp hy
      have hd1 : |(y : ℝ) - q| < |(q : ℝ) - xiRat| - 2 * εSeq (n + 1) :=
        lt_of_lt_of_le hyd (le_trans (min_le_right _ _) (min_le_left _ _))
      have hd2 : |(y : ℝ) - q| < εSeq n - |(q : ℝ) - xiRat| :=
        lt_of_lt_of_le hyd (le_trans (min_le_right _ _) (min_le_right _ _))
      have htri1 : |(q : ℝ) - xiRat| ≤ |(q : ℝ) - y| + |(y : ℝ) - xiRat| := by
        calc |(q : ℝ) - xiRat| = |((q : ℝ) - y) + ((y : ℝ) - xiRat)| := by ring_nf
          _ ≤ |(q : ℝ) - y| + |(y : ℝ) - xiRat| := abs_add_le _ _
      rw [abs_sub_comm (q : ℝ) (y : ℝ)] at htri1
      have htri2 : |(y : ℝ) - xiRat| ≤ |(y : ℝ) - q| + |(q : ℝ) - xiRat| := by
        calc |(y : ℝ) - xiRat| = |((y : ℝ) - q) + ((q : ℝ) - xiRat)| := by ring_nf
          _ ≤ |(y : ℝ) - q| + |(q : ℝ) - xiRat| := abs_add_le _ _
      have hy_lo : 2 * εSeq (n + 1) < |(y : ℝ) - xiRat| := by linarith
      have hy_hi : |(y : ℝ) - xiRat| < εSeq n := by linarith
      have hmn : m = n := by
        rcases lt_trichotomy m n with hlt | rfl | hgt
        · have h1 := ((hK_prop m).2.2.2.2.2.2 y hym).1
          have h2 : εSeq n ≤ εSeq (m + 1) := hε_anti hlt
          have h3 := hε_pos (m + 1)
          linarith
        · rfl
        · have h1 := ((hK_prop m).2.2.2.2.2.2 y hym).2
          have h2 : εSeq m ≤ εSeq (n + 1) := hε_anti hgt
          have h3 := hε_pos (n + 1)
          linarith
      exact hmn ▸ hym
    have hq_int : q ∈ interior (KSeq n) := mem_interior.mpr
      ⟨Metric.ball q δ, hsub_Kn, Metric.isOpen_ball, Metric.mem_ball_self hδ⟩
    have hemp := (hK_prop n).2.2.2.2.1
    rw [IsNowhereDense, (hK_prop n).2.2.2.1.closure_eq] at hemp
    rw [hemp] at hq_int
    exact hq_int
  refine ⟨C, hC_closed, hC_nwd, fun x hx ε hε => ?_, fun ε hε hsc => ?_, ?_, fun n => ?_⟩
  · obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hx
    obtain ⟨y, hyn, hyx, hyd⟩ := (hK_prop n).2.2.2.2.2.1 x hxn ε hε
    exact ⟨y, Set.mem_iUnion.mpr ⟨n, hyn⟩, hyx, hyd⟩
  · obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    refine hsc ⟨KSeq n, fun q hq => ⟨Set.mem_iUnion.mpr ⟨n, hq⟩,
      lt_trans ((hK_prop n).2.2.2.2.2.2 q hq).2 (lt_of_le_of_lt (hε_le_pow n) hn)⟩,
      (hK_prop n).2.1, (hK_prop n).2.2.2.2.2.1⟩
  · intro q hqC
    obtain ⟨m, hqm⟩ := Set.mem_iUnion.mp hqC
    exact hBanti (Nat.zero_le m) ((hK_prop m).2.2.1 hqm)
  · refine ⟨εSeq n, hε_pos n, fun q ⟨hqC, hqd⟩ => ?_⟩
    have hqd' : |(q : ℝ) - xiRat| < εSeq n := hqd
    obtain ⟨m, hqm⟩ := Set.mem_iUnion.mp hqC
    have hge : n ≤ m := by
      by_contra hlt
      have h1 := ((hK_prop m).2.2.2.2.2.2 q hqm).1
      have h2 : εSeq n ≤ εSeq (m + 1) := hε_anti (Nat.succ_le_of_lt (lt_of_not_ge hlt))
      have h3 := hε_pos (m + 1)
      linarith
    exact hBanti hge ((hK_prop m).2.2.1 hqm)

private theorem nearXi_univ : NearXi (Set.univ : Set ℚ) := fun ε hε hsc => by
  obtain ⟨x₀, hx₀l, hx₀r⟩ := exists_rat_btwn (show xiRat - ε < xiRat + ε by linarith)
  refine hsc ⟨{q : ℚ | |(q : ℝ) - xiRat| < ε}, fun q hq => ⟨trivial, hq⟩,
    ⟨x₀, show |(x₀ : ℝ) - xiRat| < ε from abs_lt.mpr ⟨by linarith, by linarith⟩⟩,
    fun x hx δ hδ => ?_⟩
  have hrad : 0 < min δ (ε - |(x : ℝ) - xiRat|) := lt_min hδ (sub_pos.mpr hx)
  obtain ⟨y, hyl, hyr⟩ := exists_rat_btwn (show (x : ℝ) < (x : ℝ) + min δ (ε - |(x : ℝ) - xiRat|) by
    linarith)
  have hyx : y ≠ x := fun h => by subst h; linarith
  have hyd : |(y : ℝ) - x| < min δ (ε - |(x : ℝ) - xiRat|) := abs_lt.mpr ⟨by linarith, by linarith⟩
  have hyε : |(y : ℝ) - xiRat| < ε := by
    have h1 : |(y : ℝ) - x| < ε - |(x : ℝ) - xiRat| := lt_of_lt_of_le hyd (min_le_right _ _)
    calc |(y : ℝ) - xiRat| = |((y : ℝ) - x) + ((x : ℝ) - xiRat)| := by ring_nf
      _ ≤ |(y : ℝ) - x| + |(x : ℝ) - xiRat| := abs_add_le _ _
      _ < ε := by linarith
  exact ⟨y, hyε, hyx, lt_of_lt_of_le hyd (min_le_left _ _)⟩

private theorem nearXi_of_ball_subset {S T : Set ℚ} (hS : NearXi S) {δ : ℝ} (hδ : 0 < δ)
    (hsub : S ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ T) : NearXi T := fun ε hε hsc => by
  refine hS (min ε δ) (lt_min hε hδ) (isScatteredRat_mono ?_ hsc)
  intro q ⟨hqS, hqd⟩
  have hqd' : |(q : ℝ) - xiRat| < min ε δ := hqd
  exact ⟨hsub ⟨hqS, lt_of_lt_of_le hqd' (min_le_right _ _)⟩,
    show |(q : ℝ) - xiRat| < ε from lt_of_lt_of_le hqd' (min_le_left _ _)⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a gruff ultrafilter on `ℚ`
(`TBE-OP-0559`, van Douwen 1992). -/
theorem existsGruffUltrafilterOnRat_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.ExistsGruffUltrafilterOnRat := by
  have hcard : #(Set ℚ) = #TopologyByExample.OmegaOne := by
    have hQ : #ℚ = ℵ₀ := le_antisymm Cardinal.mk_le_aleph0
      (Cardinal.aleph0_le_mk_iff.mpr inferInstance)
    rw [Cardinal.mk_set, hQ, Cardinal.two_power_aleph0, hch, mk_omegaOne]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard.symm
  have hstep : ∀ (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, Set ℚ),
      (∀ β (hβ : β < α), NearXi (prev β hβ)) →
      (∀ β (hβ : β < α) γ (hγ : γ < β),
        ∃ δ : ℝ, 0 < δ ∧ prev β hβ ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ prev γ (hγ.trans hβ)) →
      ∃ C : Set ℚ, IsClosed C ∧ IsNowhereDense C ∧ IsCrowdedRat C ∧ NearXi C ∧
        (C ⊆ e α ∨ C ⊆ (e α)ᶜ) ∧
        ∀ β (hβ : β < α), ∃ δ : ℝ, 0 < δ ∧ C ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ prev β hβ := by
    intro α prev hprev_nx hprev_sub
    have hbase : ∃ D : Set ℚ, NearXi D ∧
        ∀ β (hβ : β < α), ∃ δ : ℝ, 0 < δ ∧ D ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ prev β hβ := by
      by_cases hIio : (Set.Iio α).Nonempty
      · have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
        have : Nonempty (Set.Iio α) := hIio.to_subtype
        obtain ⟨en, hen⟩ := exists_surjective_nat (Set.Iio α)
        let B (n : ℕ) : Set ℚ := ⋂ j ∈ Finset.range (n + 1), prev (en j).val (en j).property
        have hBanti : Antitone B := fun m n hmn q hq =>
          Set.mem_iInter₂.mpr fun j hj => Set.mem_iInter₂.mp hq j
            (Finset.mem_range.mpr (lt_of_lt_of_le (Finset.mem_range.mp hj) (Nat.succ_le_succ hmn)))
        have hBnx : ∀ n, NearXi (B n) := fun n => by
          let F : Finset TopologyByExample.OmegaOne :=
            (Finset.range (n + 1)).image (fun j => (en j).val)
          have hFne : F.Nonempty :=
            ⟨(en 0).val, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.zero_lt_succ n))⟩
          let γ := F.max' hFne
          obtain ⟨j₀, hj₀, hγeq⟩ := Finset.mem_image.mp (Finset.max'_mem F hFne)
          have hγlt : γ < α := by
            have : γ = (en j₀).val := hγeq.symm
            rw [this]; exact (en j₀).property
          have hdel : ∀ j ∈ Finset.range (n + 1),
              ∃ δ : ℝ, 0 < δ ∧ prev γ hγlt ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆
                prev (en j).val (en j).property := fun j hj => by
            have hle : (en j).val ≤ γ := Finset.le_max' F _ (Finset.mem_image_of_mem _ hj)
            rcases lt_or_eq_of_le hle with hlt | hEq
            · exact hprev_sub γ hγlt (en j).val hlt
            · refine ⟨1, zero_lt_one, fun q hq => ?_⟩
              have := hq.1; convert this using 2
          choose δOf hδpos hδsub using hdel
          let δ := (Finset.range (n + 1)).inf' ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ n)⟩
            (fun j => if h : j ∈ Finset.range (n + 1) then δOf j h else 1)
          have hδ : 0 < δ := (Finset.lt_inf'_iff _).mpr fun j hj => by
            simp only [dite_eq_left hj]; exact hδpos j hj
          refine nearXi_of_ball_subset (hprev_nx γ hγlt) hδ fun q ⟨hqγ, hqd⟩ =>
            Set.mem_iInter₂.mpr fun j hj => ?_
          have hqd' : |(q : ℝ) - xiRat| < δ := hqd
          have hle := Finset.inf'_le
            (fun i => if h : i ∈ Finset.range (n + 1) then δOf i h else 1) hj
          simp only [dite_eq_left hj] at hle
          exact hδsub j hj ⟨hqγ, lt_of_lt_of_le hqd' hle⟩
        obtain ⟨D, _, _, _, hDnx, _, hDsub⟩ := nearXi_extract_seq B hBnx hBanti
        refine ⟨D, hDnx, fun β hβ => ?_⟩
        obtain ⟨n, hn⟩ := hen ⟨β, hβ⟩
        obtain ⟨δ, hδ, hsub⟩ := hDsub n
        refine ⟨δ, hδ, fun q hq => ?_⟩
        have hmem := Set.mem_iInter₂.mp (hsub hq) n (Finset.mem_range.mpr (Nat.lt_succ_self n))
        have hval : (en n).val = β := congrArg Subtype.val hn
        convert hmem using 2; exact hval.symm
      · exact ⟨Set.univ, nearXi_univ, fun β hβ => (hIio ⟨β, hβ⟩).elim⟩
    obtain ⟨D, hDnx, hDsub⟩ := hbase
    rcases nearXi_split hDnx (e α) with h1 | h2
    · obtain ⟨C, hCcl, hCnwd, hCcr, hCnx, hCsub, _⟩ :=
        nearXi_extract_seq (fun _ => D ∩ e α) (fun _ => h1) (fun _ _ _ => Subset.rfl)
      refine ⟨C, hCcl, hCnwd, hCcr, hCnx, Or.inl (hCsub.trans Set.inter_subset_right),
        fun β hβ => ?_⟩
      obtain ⟨δ, hδ, hsub⟩ := hDsub β hβ
      exact ⟨δ, hδ, fun q ⟨hqC, hqd⟩ => hsub ⟨(hCsub hqC).1, hqd⟩⟩
    · obtain ⟨C, hCcl, hCnwd, hCcr, hCnx, hCsub, _⟩ :=
        nearXi_extract_seq (fun _ => D ∩ (e α)ᶜ) (fun _ => h2) (fun _ _ _ => Subset.rfl)
      refine ⟨C, hCcl, hCnwd, hCcr, hCnx, Or.inr (hCsub.trans Set.inter_subset_right),
        fun β hβ => ?_⟩
      obtain ⟨δ, hδ, hsub⟩ := hDsub β hβ
      exact ⟨δ, hδ, fun q ⟨hqC, hqd⟩ => hsub ⟨(hCsub hqC).1, hqd⟩⟩
  classical
  let recStep (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, Set ℚ) : Set ℚ :=
    if h : (∀ β (hβ : β < α), NearXi (prev β hβ)) ∧
        (∀ β (hβ : β < α) γ (hγ : γ < β),
          ∃ δ : ℝ, 0 < δ ∧ prev β hβ ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ prev γ (hγ.trans hβ)) then
      Classical.choose (hstep α prev h.1 h.2)
    else ∅
  let seq : TopologyByExample.OmegaOne → Set ℚ := WellFoundedLT.fix recStep
  have hseq_eq : ∀ α, seq α = recStep α (fun β _ => seq β) := fun α => by
    conv_lhs => unfold seq; rw [WellFoundedLT.fix_eq]
  have hseq_ok : ∀ α,
      IsClosed (seq α) ∧ IsNowhereDense (seq α) ∧ IsCrowdedRat (seq α) ∧ NearXi (seq α) ∧
      (seq α ⊆ e α ∨ seq α ⊆ (e α)ᶜ) ∧
      ∀ β < α, ∃ δ : ℝ, 0 < δ ∧ seq α ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ seq β := fun α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have h1 : ∀ β (hβ : β < α), NearXi (seq β) := fun β hβ => (ih β hβ).2.2.2.1
      have h2 : ∀ β (hβ : β < α) γ (hγ : γ < β),
          ∃ δ : ℝ, 0 < δ ∧ seq β ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ seq γ := fun β hβ γ hγ =>
        (ih β hβ).2.2.2.2.2 γ hγ
      have hsp := Classical.choose_spec (hstep α (fun β _ => seq β) h1 h2)
      have heq : seq α = Classical.choose (hstep α (fun β _ => seq β) h1 h2) := by
        rw [hseq_eq α]; dsimp only [recStep]; rw [dite_eq_left ⟨h1, h2⟩]
      rw [← heq] at hsp
      exact hsp
  let ℬ : Set (Set ℚ) := Set.range seq
  let F : Filter ℚ := Filter.generate ℬ
  have hFne : F.NeBot := by
    rw [Filter.generate_neBot_iff]
    intro U hUsub hUfin
    by_cases hUne : U.Nonempty
    · have hidx : ∀ u : U, ∃ α : TopologyByExample.OmegaOne, seq α = u.val :=
        fun u => hUsub u.property
      choose αOf hαOf using hidx
      have : Finite U := hUfin.to_subtype
      have hfin_α : (Set.range αOf).Finite := Set.finite_range αOf
      let fs := hfin_α.toFinset
      have hne_fs : fs.Nonempty := by
        obtain ⟨u, hu⟩ := hUne
        exact ⟨αOf ⟨u, hu⟩, hfin_α.mem_toFinset.mpr ⟨⟨u, hu⟩, rfl⟩⟩
      let γ := fs.max' hne_fs
      have hdel : ∀ u : U,
          ∃ δ : ℝ, 0 < δ ∧ seq γ ∩ {q : ℚ | |(q : ℝ) - xiRat| < δ} ⊆ u.val := fun u => by
        have hle : αOf u ≤ γ := Finset.le_max' fs _ (hfin_α.mem_toFinset.mpr ⟨u, rfl⟩)
        rw [← hαOf u]
        rcases lt_or_eq_of_le hle with hlt | hEq
        · exact (hseq_ok γ).2.2.2.2.2 (αOf u) hlt
        · exact ⟨1, zero_lt_one, fun q hq => hEq ▸ hq.1⟩
      choose δOf hδpos hδsub using hdel
      let fsU : Finset U := Set.Finite.toFinset (Set.finite_univ (α := U))
      have hfsUne : fsU.Nonempty := by
        obtain ⟨u, hu⟩ := hUne
        exact ⟨⟨u, hu⟩, by simp only [Finite.mem_toFinset, mem_univ, fsU]⟩
      let δ := fsU.inf' hfsUne δOf
      have hδ : 0 < δ := (Finset.lt_inf'_iff hfsUne).mpr fun u _ => hδpos u
      have hnotsc := (hseq_ok γ).2.2.2.1 δ hδ
      simp only [IsScatteredRat] at hnotsc; push Not at hnotsc
      obtain ⟨E, hEsub, ⟨q, hqE⟩, _⟩ := hnotsc
      refine ⟨q, fun u huU => ?_⟩
      have hqγ := hEsub hqE
      exact hδsub ⟨u, huU⟩ ⟨hqγ.1, lt_of_lt_of_le hqγ.2 (Finset.inf'_le δOf (by simp [fsU]))⟩
    · rw [Set.not_nonempty_iff_eq_empty.mp hUne, Set.sInter_empty]; exact ⟨0, trivial⟩
  let U : Ultrafilter ℚ := Ultrafilter.of F
  have hB_in_U : ∀ B ∈ ℬ, B ∈ U := fun B hB =>
    Ultrafilter.of_le F (Filter.mem_generate_of_mem hB)
  have hU_base : ∀ A ∈ U, ∃ B ∈ ℬ, B ⊆ A := fun A hAU => by
    let α := e.symm A
    have hα : e α = A := e.apply_symm_apply A
    rcases (hseq_ok α).2.2.2.2.1 with h1 | h2
    · exact ⟨seq α, ⟨α, rfl⟩, hα ▸ h1⟩
    · exfalso
      have hAc : Aᶜ ∈ U := Filter.mem_of_superset (hB_in_U (seq α) ⟨α, rfl⟩) (hα ▸ h2)
      exact Ultrafilter.compl_mem_iff_notMem.mp hAc hAU
  refine ⟨U, ℬ, fun q hUq => ?_, ?_, hU_base⟩
  · have hqU : ({q} : Set ℚ) ∈ U := by rw [hUq]; exact Set.mem_singleton q
    obtain ⟨_, ⟨α, rfl⟩, hsub⟩ := hU_base {q} hqU
    have hnotsc := (hseq_ok α).2.2.2.1 1 zero_lt_one
    simp only [IsScatteredRat] at hnotsc; push Not at hnotsc
    obtain ⟨E, hEsub, ⟨x, hxE⟩, hEcr⟩ := hnotsc
    obtain ⟨y, hyE, hyx, _⟩ := hEcr x hxE 1 zero_lt_one
    have hxEq : x = q := Set.mem_singleton_iff.mp (hsub (hEsub hxE).1)
    have hyEq : y = q := Set.mem_singleton_iff.mp (hsub (hEsub hyE).1)
    exact hyx (hyEq.trans hxEq.symm)
  · rintro _ ⟨α, rfl⟩
    have hok := hseq_ok α
    refine ⟨hB_in_U (seq α) ⟨α, rfl⟩, hok.1, hok.2.1, fun x hxOpen => ?_⟩
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hxOpen
    have hxW : x.val ∈ W := by
      have : x ∈ ({x} : Set (seq α)) := rfl
      rw [← hWeq] at this; exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo x.val hxW
    obtain ⟨y, hyseq, hyne, hyd⟩ := hok.2.2.1 x.val x.property ε hε
    have hyW : y ∈ W := hball (by rw [Metric.mem_ball, Rat.dist_eq]; exact hyd)
    have hyMem : (⟨y, hyseq⟩ : seq α) ∈ ({x} : Set (seq α)) := by
      rw [← hWeq]; exact hyW
    exact hyne (congrArg Subtype.val hyMem)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12C

end
end _Consolidated_001

-- Source: AgySetTheoryWave12D2.lean
section _Consolidated_002

/-!
# Wave 12D2: Closed P-Set Embeddings of Compact Zero-Dimensional F-Spaces into `ℕ*` under CH

This module proves Parovičenko's / Louveau's embedding theorem under the Continuum Hypothesis
(`𝔠 = ℵ₁`): every compact zero-dimensional Hausdorff F-space of weight at most `𝔠` embeds into
`ℕ*` as a closed P-set. This resolves two open problems (120 pts):

1. `TBE-OP-1303` (`EveryCompactZdFspaceWeightCEmbedsAsPset`, B-tier, CH `consistent`):
   Using an `ω₁`-back-and-forth construction under CH (`𝔠 = ℵ₁`), we build a surjective Boolean
   homomorphism `ψ : Set ℕ → Clopens X` vanishing on finite sets whose kernel is a P-ideal
   (using the F-space separation of disjoint cozero `F_σ` sets for the forth steps, infinite-set
   splitting for the back steps, and cofinal kernel-sequence bounding for the P-ideal steps).
   Stone duality then yields a closed embedding `e : X → BetaNatRemainder` whose range is a P-set.
2. `TBE-OP-0275` (`EveryCompactZdFspaceWeightCEmbedsBetaNatRemainder`, A-tier, CH `consistent`):
   Immediate corollary of `TBE-OP-1303`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D2

/-! ### Section 1: Cardinality, `ω₁`, and almost-inclusion helpers -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem omegaOne_countable_bddAbove (f : ℕ → TopologyByExample.OmegaOne) :
    ∃ β : TopologyByExample.OmegaOne, ∀ n, f n < β := by
  by_contra h
  push Not at h
  have hcov : (univ : Set TopologyByExample.OmegaOne) ⊆ ⋃ n : ℕ, Set.Iic (f n) := by
    intro β _
    obtain ⟨n, hn⟩ := h β
    exact Set.mem_iUnion.mpr ⟨n, hn⟩
  have hcnt : (univ : Set TopologyByExample.OmegaOne).Countable := by
    refine (Set.countable_iUnion fun n => ?_).mono hcov
    have hIic : Set.Iic (f n) = insert (f n) (Set.Iio (f n)) := by
      ext x; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
    rw [hIic]
    exact (TopologyByExample.OmegaOne.countable_Iio (f n)).insert (f n)
  have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
    have := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
    simpa only [ge_iff_le, Cardinal.mk_univ] using this
  rw [mk_omegaOne] at hle
  exact not_lt_of_ge hle (Cardinal.aleph0_lt_aleph_one)

private theorem mk_finset_le_max (α : Type) : #(Finset α) ≤ max #α ℵ₀ := by
  classical
  have hsurj : Surjective (fun l : List α => l.toFinset) := fun s =>
    ⟨s.toList, by ext x; simp only [Finset.toList_toFinset]⟩
  calc #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
    _ ≤ max #α ℵ₀ := (Cardinal.mk_list_le_max α).trans_eq (max_comm _ _)

private theorem mk_clopens_le_of_topWeight {X : Type} [TopologicalSpace X] [CompactSpace X]
    {κ : Cardinal.{0}} (hκ0 : ℵ₀ ≤ κ) (hw : topWeight X ≤ κ) :
    #(Clopens X) ≤ κ := by
  classical
  let S : Set Cardinal.{0} := {μ | ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧ #ℬ = μ}
  have hSne : S.Nonempty := ⟨#{U : Set X | IsOpen U}, {U | IsOpen U},
    isTopologicalBasis_opens, rfl⟩
  obtain ⟨ℬ, hℬ, hℬeq⟩ := csInf_mem hSne
  have hℬcard : #ℬ ≤ κ := hℬeq.le.trans hw
  have hex : ∀ C : Clopens X, ∃ F : Finset ℬ, (C : Set X) = ⋃ U ∈ F, (U.val : Set X) := by
    intro C
    have hcomp : IsCompact (C : Set X) := C.isClopen'.isClosed.isCompact
    have hcov : ∀ x ∈ (C : Set X), ∃ U : ℬ, x ∈ U.val ∧ U.val ⊆ (C : Set X) := by
      intro x hx
      obtain ⟨U, hUℬ, hxU, hUC⟩ := hℬ.exists_subset_of_mem_open hx C.isClopen'.isOpen
      exact ⟨⟨U, hUℬ⟩, hxU, hUC⟩
    choose f hf using hcov
    have hopen : ∀ x : (C : Set X), IsOpen (f x.val x.property).val :=
      fun x => hℬ.isOpen (f x.val x.property).property
    have hsub : (C : Set X) ⊆ ⋃ x : (C : Set X), (f x.val x.property).val := fun x hx =>
      mem_iUnion.mpr ⟨⟨x, hx⟩, (hf x hx).1⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
      (fun x : (C : Set X) => (f x.val x.property).val) hopen hsub
    refine ⟨t.image (fun x => f x.val x.property), Subset.antisymm ?_ ?_⟩
    · intro y hy
      have hy' := ht hy
      simp only [mem_iUnion, exists_prop] at hy'
      obtain ⟨x, hxt, hyx⟩ := hy'
      exact mem_iUnion₂.mpr ⟨f x.val x.property, Finset.mem_image_of_mem _ hxt, hyx⟩
    · intro y hy
      simp only [mem_iUnion, exists_prop] at hy
      obtain ⟨U, hUF, hyU⟩ := hy
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hUF
      exact (hf x.val x.property).2 hyU
  choose g hg using hex
  have hinj : Injective g := by
    intro C₁ C₂ h
    ext x
    have := congrArg (fun F : Finset ℬ => x ∈ ⋃ U ∈ F, (U.val : Set X)) h
    simpa only [SetLike.mem_coe, ← hg C₁, ← hg C₂, eq_iff_iff] using this
  calc #(Clopens X) ≤ #(Finset ℬ) := Cardinal.mk_le_of_injective hinj
    _ ≤ max #ℬ ℵ₀ := mk_finset_le_max ℬ
    _ ≤ κ := max_le hℬcard hκ0

private def AlmostSub (A B : Set ℕ) : Prop := (A \ B).Finite

private theorem almostSub_trans {A B C : Set ℕ} (h1 : AlmostSub A B) (h2 : AlmostSub B C) :
    AlmostSub A C :=
  (h1.union h2).subset fun n ⟨hnA, hnC⟩ => by
    by_cases hnB : n ∈ B
    · exact Or.inr ⟨hnB, hnC⟩
    · exact Or.inl ⟨hnA, hnB⟩

/-! ### Section 2: F-space separation of countable clopen sequences -/

private theorem countable_union_clopen_is_cozero {X : Type} [TopologicalSpace X]
    (C : ℕ → Clopens X) :
    ∃ f : C(X, ℝ), {x : X | f x ≠ 0} = ⋃ n : ℕ, (C n : Set X) := by
  classical
  let g : ℕ → X → ℝ := fun n x => if x ∈ (C n : Set X) then (1 / 2 : ℝ) ^ n else 0
  have hg_cont : ∀ n : ℕ, Continuous (g n) := fun n => by
    rw [continuous_def]
    intro U _
    have hpre : g n ⁻¹' U =
        ((if (1 / 2 : ℝ) ^ n ∈ U then (C n : Set X) else ∅) ∪
         (if (0 : ℝ) ∈ U then (C n : Set X)ᶜ else ∅)) := by
      ext x; dsimp only [g]; by_cases hx : x ∈ C n
      · simp only [SetLike.mem_coe, one_div, inv_pow, mem_preimage, hx, ↓reduceIte, mem_union,
          mem_ite_empty_right, and_true, mem_compl_iff, not_true_eq_false, and_false, or_false]
      · simp only [SetLike.mem_coe, one_div, inv_pow, mem_preimage, hx, ↓reduceIte, mem_union,
          mem_ite_empty_right, and_false, mem_compl_iff, not_false_eq_true, and_true, false_or]
    rw [hpre]
    apply IsOpen.union <;> split_ifs
    · exact (C n).isClopen'.isOpen
    · exact isOpen_empty
    · exact (C n).isClopen'.isClosed.isOpen_compl
    · exact isOpen_empty
  have hg_bound : ∀ n : ℕ, ∀ x : X, ‖g n x‖ ≤ (1 / 2 : ℝ) ^ n := fun n x => by
    dsimp only [g]
    split_ifs
    · rw [Real.norm_of_nonneg (by positivity)]
    · rw [norm_zero]; positivity
  have hsum : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hf_cont : Continuous (fun x : X => ∑' n : ℕ, g n x) :=
    continuous_tsum hg_cont hsum hg_bound
  refine ⟨⟨fun x => ∑' n : ℕ, g n x, hf_cont⟩, ?_⟩
  ext x
  simp only [mem_ofPred_eq, ContinuousMap.coe_mk, mem_iUnion]
  have hsum_x : Summable (fun n : ℕ => g n x) :=
    Summable.of_norm_bounded hsum (fun n => hg_bound n x)
  have hnonneg : ∀ n : ℕ, 0 ≤ g n x := fun n => by
    dsimp only [g]; split_ifs <;> positivity
  constructor
  · intro hne
    by_contra hall
    push Not at hall
    have hzero : (fun n : ℕ => g n x) = fun _ => 0 := funext fun n => by
      dsimp only [g]
      split_ifs with h
      · exact (hall n h).elim
      · rfl
    rw [hzero, tsum_zero] at hne
    exact hne rfl
  · rintro ⟨n, hxn⟩
    have hpos : (0 : ℝ) < g n x := by simp only [g, hxn, ↓reduceIte]; positivity
    have hle : g n x ≤ ∑' k : ℕ, g k x := hsum_x.le_tsum n fun k _ => hnonneg k
    exact (hpos.trans_le hle).ne'

/-- In a compact zero-dimensional Hausdorff F-space, any two countable sequences `A_i ≤ B_j` of
clopen sets are separated by a single clopen set `C` (`∀ i, A_i ≤ C` and `∀ j, C ≤ B_j`). -/
private theorem fspace_clopen_sep {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    (A B : ℕ → Clopens X) (hAB : ∀ i j, A i ≤ B j) :
    ∃ C : Clopens X, (∀ i, A i ≤ C) ∧ (∀ j, C ≤ B j) := by
  classical
  obtain ⟨f, hf⟩ := countable_union_clopen_is_cozero A
  obtain ⟨g, hg⟩ := countable_union_clopen_is_cozero (fun j => (B j)ᶜ)
  have hdisj : Disjoint {x : X | f x ≠ 0} {x : X | g x ≠ 0} := by
    rw [hf, hg, Set.disjoint_left]
    intro x hx1 hx2
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx1
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx2
    exact hj (hAB i j hi)
  have hdisj_cl : Disjoint (closure {x : X | f x ≠ 0}) (closure {x : X | g x ≠ 0}) :=
    FSpace.out f g hdisj
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
  have hcov : ∀ x ∈ closure {x : X | f x ≠ 0},
      ∃ W : Clopens X, x ∈ (W : Set X) ∧ Disjoint (W : Set X) (closure {x : X | g x ≠ 0}) := by
    intro x hx
    have hnot : x ∈ (closure {x : X | g x ≠ 0})ᶜ := Set.disjoint_left.mp hdisj_cl hx
    obtain ⟨W, hWcl, hxW, hWsub⟩ :=
      hbas.exists_subset_of_mem_open hnot isClosed_closure.isOpen_compl
    exact ⟨⟨W, hWcl⟩, hxW, Set.subset_compl_iff_disjoint_right.mp hWsub⟩
  choose W hW using hcov
  have hcomp : IsCompact (closure {x : X | f x ≠ 0}) := isClosed_closure.isCompact
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
    (fun x : closure {x : X | f x ≠ 0} => (W x.val x.property : Set X))
    (fun x => (W x.val x.property).isClopen'.isOpen)
    (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, (hW x hx).1⟩)
  let C : Clopens X := t.sup (fun x => W x.val x.property)
  have hC_eq : (C : Set X) = ⋃ x ∈ t, (W x.val x.property : Set X) := by
    change ((t.sup fun x => W x.val x.property : Clopens X) : Set X) = _
    clear ht
    induction t using Finset.cons_induction with
    | empty => ext y; simp only [ne_eq, Finset.sup_empty, Clopens.coe_bot, mem_empty_iff_false,
        Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    | cons a s has ih =>
      rw [Finset.sup_cons]
      ext y
      simp only [Clopens.coe_sup, mem_union, ih, Finset.mem_cons, mem_iUnion, exists_prop]
      constructor
      · rintro (hy | ⟨b, hb, hyb⟩)
        · exact ⟨a, Or.inl rfl, hy⟩
        · exact ⟨b, Or.inr hb, hyb⟩
      · rintro ⟨b, rfl | hb, hyb⟩
        · exact Or.inl hyb
        · exact Or.inr ⟨b, hb, hyb⟩
  refine ⟨C, ?_, ?_⟩
  · intro i x hx
    have hcl : x ∈ closure {y : X | f y ≠ 0} :=
      subset_closure (by rw [hf]; exact mem_iUnion.mpr ⟨i, hx⟩)
    change x ∈ (C : Set X)
    rw [hC_eq]
    have hmem := ht hcl
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨y, hyt, hxy⟩ := hmem
    exact mem_iUnion₂.mpr ⟨y, hyt, hxy⟩
  · intro j x hxC
    by_contra hnot
    have hcl : x ∈ closure {y : X | g y ≠ 0} :=
      subset_closure (by rw [hg]; exact mem_iUnion.mpr ⟨j, hnot⟩)
    change x ∈ (C : Set X) at hxC
    rw [hC_eq] at hxC
    obtain ⟨y, _, hxy⟩ := mem_iUnion₂.mp hxC
    exact Set.disjoint_left.mp (hW y.val y.property).2 hxy hcl

/-! ### Section 3: Countable Boolean homomorphisms mod Fin into `Clopens X` -/

private structure IsHomModFin {B : Type} [BooleanAlgebra B]
    (𝒜 : Set (Set ℕ)) (ψ : 𝒜 → B) : Prop where
  empty_mem : (∅ : Set ℕ) ∈ 𝒜
  compl_mem : ∀ {A}, A ∈ 𝒜 → Aᶜ ∈ 𝒜
  inter_mem : ∀ {A C}, A ∈ 𝒜 → C ∈ 𝒜 → A ∩ C ∈ 𝒜
  map_compl : ∀ A : 𝒜, ψ ⟨A.valᶜ, compl_mem A.property⟩ = (ψ A)ᶜ
  map_inter : ∀ A C : 𝒜, ψ ⟨A.val ∩ C.val, inter_mem A.property C.property⟩ = ψ A ⊓ ψ C
  map_finite : ∀ A : 𝒜, A.val.Finite → ψ A = ⊥

namespace IsHomModFin

variable {B : Type} [BooleanAlgebra B] {𝒜 : Set (Set ℕ)} {ψ : 𝒜 → B}

private theorem univ_mem (h : IsHomModFin 𝒜 ψ) : (univ : Set ℕ) ∈ 𝒜 := by
  rw [← compl_empty]; exact h.compl_mem h.empty_mem

private theorem union_mem (h : IsHomModFin 𝒜 ψ) {A C : Set ℕ} (hA : A ∈ 𝒜) (hC : C ∈ 𝒜) :
    A ∪ C ∈ 𝒜 := by
  have heq : A ∪ C = (Aᶜ ∩ Cᶜ)ᶜ := by rw [compl_inter, compl_compl, compl_compl]
  rw [heq]; exact h.compl_mem (h.inter_mem (h.compl_mem hA) (h.compl_mem hC))

private theorem map_empty (h : IsHomModFin 𝒜 ψ) : ψ ⟨∅, h.empty_mem⟩ = ⊥ :=
  h.map_finite ⟨∅, h.empty_mem⟩ Set.finite_empty

private theorem map_univ (h : IsHomModFin 𝒜 ψ) : ψ ⟨univ, h.univ_mem⟩ = ⊤ := by
  have heq : (⟨univ, h.univ_mem⟩ : 𝒜) = ⟨(⟨∅, h.empty_mem⟩ : 𝒜).valᶜ, h.compl_mem h.empty_mem⟩ := by
    ext; simp only [mem_univ, compl_empty]
  rw [heq, h.map_compl ⟨∅, h.empty_mem⟩, h.map_empty, compl_bot]

private theorem map_union (h : IsHomModFin 𝒜 ψ) (A C : 𝒜) :
    ψ ⟨A.val ∪ C.val, h.union_mem A.property C.property⟩ = ψ A ⊔ ψ C := by
  let Ac : 𝒜 := ⟨A.valᶜ, h.compl_mem A.property⟩
  let Cc : 𝒜 := ⟨C.valᶜ, h.compl_mem C.property⟩
  let AcCc : 𝒜 := ⟨Ac.val ∩ Cc.val, h.inter_mem Ac.property Cc.property⟩
  have heq : (⟨A.val ∪ C.val, h.union_mem A.property C.property⟩ : 𝒜) =
      ⟨AcCc.valᶜ, h.compl_mem AcCc.property⟩ := by
    ext x; simp only [mem_union, compl_inf, compl_compl, AcCc, Ac, Cc]
  rw [heq, h.map_compl AcCc, h.map_inter Ac Cc, h.map_compl A, h.map_compl C,
    compl_inf, compl_compl, compl_compl]

private theorem map_mono_almostSub (h : IsHomModFin 𝒜 ψ) {A C : 𝒜} (hAC : AlmostSub A.val C.val) :
    ψ A ≤ ψ C := by
  let Cc : 𝒜 := ⟨C.valᶜ, h.compl_mem C.property⟩
  have hbot : ψ ⟨A.val ∩ Cc.val, h.inter_mem A.property Cc.property⟩ = ⊥ :=
    h.map_finite _ hAC
  rw [h.map_inter A Cc, h.map_compl C] at hbot
  rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot

private theorem infinite_of_ne_bot (h : IsHomModFin 𝒜 ψ) {A : 𝒜} (hne : ψ A ≠ ⊥) :
    A.val.Infinite := fun hfin => hne (h.map_finite A hfin)

end IsHomModFin

/-- Universal one-step extension lemma: given `(𝒜, ψ)` mod Fin, any `S : Set ℕ` and `D : B`
compatible with `𝒜` (`A ⊆* S → ψ A ≤ D` and `S ⊆* C → D ≤ ψ C`), `ψ` extends literally to
`𝒜⟨S⟩` with `S ↦ D`. -/
private theorem extend_hom_one {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (S : Set ℕ) (D : B)
    (hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D)
    (hU : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = D ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  let 𝒜' : Set (Set ℕ) := {Y : Set ℕ | ∃ A C : 𝒜, Y = (A.val ∩ S) ∪ (C.val \ S)}
  have hsub : 𝒜 ⊆ 𝒜' := fun A hA => ⟨⟨A, hA⟩, ⟨A, hA⟩, by
    ext n; by_cases h : n ∈ S <;> simp⟩
  have hS : S ∈ 𝒜' := ⟨⟨univ, hψ.univ_mem⟩, ⟨∅, hψ.empty_mem⟩, by ext n; simp⟩
  have h𝒜'cnt : 𝒜'.Countable := by
    have : Countable 𝒜 := h𝒜cnt.to_subtype
    exact (Set.countable_range fun p : 𝒜 × 𝒜 => (p.1.val ∩ S) ∪ (p.2.val \ S)).mono fun Y hY => by
      rcases hY with ⟨A, C, rfl⟩; exact ⟨(A, C), rfl⟩
  have hwell : ∀ A₁ C₁ A₂ C₂ : 𝒜,
      (((A₁.val ∩ S) ∪ (C₁.val \ S)) \ ((A₂.val ∩ S) ∪ (C₂.val \ S))).Finite →
      ((ψ A₁ ⊓ D) ⊔ (ψ C₁ ⊓ Dᶜ)) ≤ ((ψ A₂ ⊓ D) ⊔ (ψ C₂ ⊓ Dᶜ)) := by
    intro A₁ C₁ A₂ C₂ hfin
    have hS1 : AlmostSub S (A₁.val ∩ A₂.valᶜ)ᶜ :=
      hfin.subset fun n ⟨hnS, hnot⟩ => by
        simp only [mem_compl_iff, mem_inter_iff, not_and, not_not] at hnot
        push Not at hnot
        exact ⟨Or.inl ⟨hnot.1, hnS⟩, fun h => by
          rcases h with ⟨h2, _⟩ | ⟨_, hnS'⟩
          · exact hnot.2 h2
          · exact hnS' hnS⟩
    have hD1 : D ≤ (ψ A₁ ⊓ (ψ A₂)ᶜ)ᶜ := by
      let A₂c : 𝒜 := ⟨A₂.valᶜ, hψ.compl_mem A₂.property⟩
      let A₁₂ : 𝒜 := ⟨A₁.val ∩ A₂c.val, hψ.inter_mem A₁.property A₂c.property⟩
      have := hU ⟨A₁₂.valᶜ, hψ.compl_mem A₁₂.property⟩ hS1
      rwa [hψ.map_compl A₁₂, hψ.map_inter A₁ A₂c, hψ.map_compl A₂] at this
    have hle1 : ψ A₁ ⊓ D ≤ ψ A₂ ⊓ D := by
      refine le_inf ?_ inf_le_right
      have hbot : (ψ A₁ ⊓ (ψ A₂)ᶜ) ⊓ D = ⊥ :=
        disjoint_iff.mp (le_compl_iff_disjoint_left.mp hD1)
      have hbot' : (ψ A₁ ⊓ D) ⊓ (ψ A₂)ᶜ = ⊥ := by
        calc (ψ A₁ ⊓ D) ⊓ (ψ A₂)ᶜ = (ψ A₁ ⊓ (ψ A₂)ᶜ) ⊓ D := by ac_rfl
          _ = ⊥ := hbot
      rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot'
    have hS2 : AlmostSub (C₁.val ∩ C₂.valᶜ) S :=
      hfin.subset fun n ⟨⟨hn1, hn2⟩, hnS⟩ =>
        ⟨Or.inr ⟨hn1, hnS⟩, fun h => by
          rcases h with ⟨_, hnS'⟩ | ⟨h2, _⟩
          · exact hnS hnS'
          · exact hn2 h2⟩
    have hD2 : ψ C₁ ⊓ (ψ C₂)ᶜ ≤ D := by
      let C₂c : 𝒜 := ⟨C₂.valᶜ, hψ.compl_mem C₂.property⟩
      have := hL ⟨C₁.val ∩ C₂c.val, hψ.inter_mem C₁.property C₂c.property⟩ hS2
      rwa [hψ.map_inter C₁ C₂c, hψ.map_compl C₂] at this
    have hle2 : ψ C₁ ⊓ Dᶜ ≤ ψ C₂ ⊓ Dᶜ := by
      refine le_inf ?_ inf_le_right
      have hbot : (ψ C₁ ⊓ Dᶜ) ⊓ (ψ C₂)ᶜ = ⊥ := by
        have hdisj : (ψ C₁ ⊓ (ψ C₂)ᶜ) ⊓ Dᶜ = ⊥ := by
          rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff]
        calc (ψ C₁ ⊓ Dᶜ) ⊓ (ψ C₂)ᶜ = (ψ C₁ ⊓ (ψ C₂)ᶜ) ⊓ Dᶜ := by ac_rfl
          _ = ⊥ := hdisj
      rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot
    exact sup_le_sup hle1 hle2
  let ψ' : 𝒜' → B := fun Y =>
    let A := Classical.choose Y.property
    let C := Classical.choose (Classical.choose_spec Y.property)
    (ψ A ⊓ D) ⊔ (ψ C ⊓ Dᶜ)
  have hψ'_eq : ∀ (Y : 𝒜') (A C : 𝒜), Y.val = (A.val ∩ S) ∪ (C.val \ S) →
      ψ' Y = (ψ A ⊓ D) ⊔ (ψ C ⊓ Dᶜ) := by
    intro Y A C hY
    dsimp only [ψ']
    let A₀ := Classical.choose Y.property
    let C₀ := Classical.choose (Classical.choose_spec Y.property)
    have hY₀ : Y.val = (A₀.val ∩ S) ∪ (C₀.val \ S) :=
      Classical.choose_spec (Classical.choose_spec Y.property)
    have heq : (A₀.val ∩ S) ∪ (C₀.val \ S) = (A.val ∩ S) ∪ (C.val \ S) := hY₀.symm.trans hY
    exact le_antisymm
      (hwell A₀ C₀ A C (by rw [heq, Set.sdiff_self]; exact Set.finite_empty))
      (hwell A C A₀ C₀ (by rw [heq, Set.sdiff_self]; exact Set.finite_empty))
  have h𝒜'_empty : (∅ : Set ℕ) ∈ 𝒜' := hsub hψ.empty_mem
  have h𝒜'_compl : ∀ {Y}, Y ∈ 𝒜' → Yᶜ ∈ 𝒜' := by
    rintro Y ⟨A, C, rfl⟩
    refine ⟨⟨A.valᶜ, hψ.compl_mem A.property⟩, ⟨C.valᶜ, hψ.compl_mem C.property⟩, ?_⟩
    ext n; by_cases h : n ∈ S <;> simp [h]
  have h𝒜'_inter : ∀ {Y Z}, Y ∈ 𝒜' → Z ∈ 𝒜' → Y ∩ Z ∈ 𝒜' := by
    rintro Y Z ⟨A₁, C₁, rfl⟩ ⟨A₂, C₂, rfl⟩
    refine ⟨⟨A₁.val ∩ A₂.val, hψ.inter_mem A₁.property A₂.property⟩,
      ⟨C₁.val ∩ C₂.val, hψ.inter_mem C₁.property C₂.property⟩, ?_⟩
    ext n; by_cases h : n ∈ S <;> simp [h]
  have hcompl_id : ∀ u v : B, ((u ⊓ D) ⊔ (v ⊓ Dᶜ))ᶜ = (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) := by
    intro u v
    rw [compl_sup, compl_inf, compl_inf, compl_compl]
    apply le_antisymm
    · calc (uᶜ ⊔ Dᶜ) ⊓ (vᶜ ⊔ D)
          = ((uᶜ ⊔ Dᶜ) ⊓ vᶜ) ⊔ ((uᶜ ⊔ Dᶜ) ⊓ D) := inf_sup_left _ _ _
        _ = ((uᶜ ⊓ vᶜ) ⊔ (Dᶜ ⊓ vᶜ)) ⊔ ((uᶜ ⊓ D) ⊔ (Dᶜ ⊓ D)) := by
            rw [inf_sup_right, inf_sup_right]
        _ = ((uᶜ ⊓ vᶜ) ⊔ (vᶜ ⊓ Dᶜ)) ⊔ (uᶜ ⊓ D) := by simp only [inf_comm Dᶜ vᶜ, compl_inf_self,
            bot_le, sup_of_le_left]
        _ ≤ (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) := by
            refine sup_le (sup_le ?_ le_sup_right) le_sup_left
            calc uᶜ ⊓ vᶜ = (uᶜ ⊓ vᶜ) ⊓ (D ⊔ Dᶜ) := by simp only [sup_compl_eq_top, le_top,
                inf_of_le_left]
              _ = ((uᶜ ⊓ vᶜ) ⊓ D) ⊔ ((uᶜ ⊓ vᶜ) ⊓ Dᶜ) := inf_sup_left _ _ _
              _ ≤ (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) :=
                sup_le_sup (inf_le_inf_right D inf_le_left) (inf_le_inf_right Dᶜ inf_le_right)
    · refine sup_le ?_ ?_
      · exact le_inf (inf_le_left.trans le_sup_left) (inf_le_right.trans le_sup_right)
      · exact le_inf (inf_le_right.trans le_sup_right) (inf_le_left.trans le_sup_left)
  have hinf_id : ∀ u₁ v₁ u₂ v₂ : B,
      ((u₁ ⊓ D) ⊔ (v₁ ⊓ Dᶜ)) ⊓ ((u₂ ⊓ D) ⊔ (v₂ ⊓ Dᶜ)) =
      ((u₁ ⊓ u₂) ⊓ D) ⊔ ((v₁ ⊓ v₂) ⊓ Dᶜ) := by
    intro u₁ v₁ u₂ v₂
    rw [inf_sup_left, inf_sup_right, inf_sup_right]
    have h1 : (u₁ ⊓ D) ⊓ (u₂ ⊓ D) = (u₁ ⊓ u₂) ⊓ D := by ac_rfl
    have h2 : (v₁ ⊓ Dᶜ) ⊓ (u₂ ⊓ D) = ⊥ := by
      calc (v₁ ⊓ Dᶜ) ⊓ (u₂ ⊓ D) = (v₁ ⊓ u₂) ⊓ (Dᶜ ⊓ D) := by ac_rfl
        _ = ⊥ := by simp only [compl_inf_self, bot_le, inf_of_le_right]
    have h3 : (u₁ ⊓ D) ⊓ (v₂ ⊓ Dᶜ) = ⊥ := by
      calc (u₁ ⊓ D) ⊓ (v₂ ⊓ Dᶜ) = (u₁ ⊓ v₂) ⊓ (D ⊓ Dᶜ) := by ac_rfl
        _ = ⊥ := by simp only [inf_compl_self, bot_le, inf_of_le_right]
    have h4 : (v₁ ⊓ Dᶜ) ⊓ (v₂ ⊓ Dᶜ) = (v₁ ⊓ v₂) ⊓ Dᶜ := by ac_rfl
    rw [h1, h2, h3, h4, sup_bot_eq, bot_sup_eq]
  have hψ'_ok : IsHomModFin 𝒜' ψ' :=
    { empty_mem := h𝒜'_empty
      compl_mem := h𝒜'_compl
      inter_mem := h𝒜'_inter
      map_compl := fun Y => by
        rcases Y.property with ⟨A, C, hY⟩
        have hYc : Y.valᶜ = (A.valᶜ ∩ S) ∪ (C.valᶜ \ S) := by
          rw [hY]; ext n; by_cases h : n ∈ S <;> simp [h]
        rw [hψ'_eq ⟨Y.valᶜ, h𝒜'_compl Y.property⟩ ⟨A.valᶜ, hψ.compl_mem A.property⟩
          ⟨C.valᶜ, hψ.compl_mem C.property⟩ hYc,
          hψ'_eq Y A C hY, hψ.map_compl, hψ.map_compl, hcompl_id]
      map_inter := fun Y Z => by
        rcases Y.property with ⟨A₁, C₁, hY⟩
        rcases Z.property with ⟨A₂, C₂, hZ⟩
        have hYZ : Y.val ∩ Z.val = ((A₁.val ∩ A₂.val) ∩ S) ∪ ((C₁.val ∩ C₂.val) \ S) := by
          rw [hY, hZ]; ext n; by_cases h : n ∈ S <;> simp [h]
        rw [hψ'_eq ⟨Y.val ∩ Z.val, h𝒜'_inter Y.property Z.property⟩
          ⟨A₁.val ∩ A₂.val, hψ.inter_mem A₁.property A₂.property⟩
          ⟨C₁.val ∩ C₂.val, hψ.inter_mem C₁.property C₂.property⟩ hYZ,
          hψ'_eq Y A₁ C₁ hY, hψ'_eq Z A₂ C₂ hZ, hψ.map_inter, hψ.map_inter, hinf_id]
      map_finite := fun Y hfin => by
        rcases Y.property with ⟨A, C, hY⟩
        rw [hψ'_eq Y A C hY]
        have hfin' : (((A.val ∩ S) ∪ (C.val \ S)) \
            (((∅ : Set ℕ) ∩ S) ∪ ((∅ : Set ℕ) \ S))).Finite := by
          rw [← hY]; exact hfin.subset Set.sdiff_subset
        have hle := hwell A C ⟨∅, hψ.empty_mem⟩ ⟨∅, hψ.empty_mem⟩ hfin'
        simp only [hψ.map_empty, bot_inf_eq, bot_sup_eq] at hle
        exact le_bot_iff.mp hle }
  refine ⟨𝒜', ψ', hsub, hS, h𝒜'cnt, hψ'_ok, ?_, ?_⟩
  · rw [hψ'_eq ⟨S, hS⟩ ⟨univ, hψ.univ_mem⟩ ⟨∅, hψ.empty_mem⟩ (by ext n; simp),
      hψ.map_univ, hψ.map_empty]
    simp only [le_top, inf_of_le_right, bot_le, inf_of_le_left, sup_of_le_left]
  · intro A hA
    rw [hψ'_eq ⟨A, hsub hA⟩ ⟨A, hA⟩ ⟨A, hA⟩ (by ext n; by_cases h : n ∈ S <;> simp),
      ← inf_sup_left, sup_compl_eq_top, inf_top_eq]

/-! ### Section 4: The three extension steps (Forth, Back, P-ideal) -/

/-- Step 1 (Forth): add any `S : Set ℕ` to the domain of `(𝒜, ψ)` using F-space separation. -/
private theorem forth_step {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → Clopens X} (hψ : IsHomModFin 𝒜 ψ)
    (S : Set ℕ) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → Clopens X) (hsub : 𝒜 ⊆ 𝒜'),
      S ∈ 𝒜' ∧ 𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  let L : Set 𝒜 := {A : 𝒜 | AlmostSub A.val S}
  let U : Set 𝒜 := {C : 𝒜 | AlmostSub S C.val}
  have hLne : L.Nonempty := ⟨⟨∅, hψ.empty_mem⟩, by
    change AlmostSub ∅ S; simp only [AlmostSub, empty_sdiff, finite_empty]⟩
  have hUne : U.Nonempty := ⟨⟨univ, hψ.univ_mem⟩, by
    change AlmostSub S univ; simp only [AlmostSub, sdiff_univ, finite_empty]⟩
  have : Nonempty L := hLne.to_subtype
  have : Nonempty U := hUne.to_subtype
  obtain ⟨eL, heL⟩ := exists_surjective_nat L
  obtain ⟨eU, heU⟩ := exists_surjective_nat U
  obtain ⟨D, hDL, hDU⟩ := fspace_clopen_sep (fun i => ψ (eL i).val) (fun j => ψ (eU j).val)
    fun i j => hψ.map_mono_almostSub (almostSub_trans (eL i).property (eU j).property)
  have hL' : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D := fun A hA => by
    obtain ⟨i, hi⟩ := heL ⟨A, hA⟩
    have := hDL i; simpa only [ge_iff_le, hi] using this
  have hU' : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C := fun C hC => by
    obtain ⟨j, hj⟩ := heU ⟨C, hC⟩
    have := hDU j; simpa only [ge_iff_le, hj] using this
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, _, hag⟩ := extend_hom_one h𝒜cnt hψ S D hL' hU'
  exact ⟨𝒜', ψ', hsub, hS, hcnt, hok, hag⟩

/-- Step 2 (Back): hit any `D : Clopens X` in the range by splitting countable infinite sets. -/
private theorem back_step {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (D : B) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (S : Set ℕ) (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = D ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  let P : Set 𝒜 := {A : 𝒜 | ¬ ψ A ≤ D}
  let Q : Set 𝒜 := {C : 𝒜 | ¬ D ≤ ψ C}
  let eP : ℕ → Option P := fun n =>
    if h : P.Nonempty then
      have : Nonempty P := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P)) (Nat.unpair n).1)
    else none
  let eQ : ℕ → Option Q := fun n =>
    if h : Q.Nonempty then
      have : Nonempty Q := h.to_subtype
      some ((Classical.choose (exists_surjective_nat Q)) (Nat.unpair n).1)
    else none
  have hpickQ : ∀ (k m : ℕ), ∃ u : ℕ, m ≤ u ∧
      ∀ C : Q, eQ k = some C → u ∈ C.val.valᶜ := by
    intro k m
    cases h : eQ k with
    | none => exact ⟨m, le_rfl, fun _ hq => by simp only [reduceCtorEq] at hq⟩
    | some C =>
      have hne : ψ ⟨C.val.valᶜ, hψ.compl_mem C.val.property⟩ ≠ ⊥ := by
        rw [hψ.map_compl]; intro hbot
        exact C.property (by rw [← compl_compl (ψ C.val), hbot, compl_bot]; exact le_top)
      obtain ⟨u, hu, hum⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      exact ⟨u, hum.le, fun C' hC => by cases hC; exact hu⟩
  have hpickP : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ A : P, eP k = some A → v ∈ A.val.val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hp => by simp only [reduceCtorEq] at hp⟩
    | some A =>
      have hne : ψ A.val ≠ ⊥ := fun hbot => A.property (hbot ▸ bot_le)
      obtain ⟨v, hv, hvm⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      exact ⟨v, hvm.le, fun A' hA => by cases hA; exact hv⟩
  let uv : ℕ → ℕ × ℕ := Nat.rec
    (let u0 := Classical.choose (hpickQ 0 0)
     let v0 := Classical.choose (hpickP 0 (u0 + 1))
     (u0, v0))
    (fun k prev =>
     let uk := Classical.choose (hpickQ (k + 1) (prev.2 + 1))
     let vk := Classical.choose (hpickP (k + 1) (uk + 1))
     (uk, vk))
  have huv_lt : ∀ k : ℕ, (uv k).1 < (uv k).2 := by
    intro k; cases k with
    | zero => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickP 0 _)).1
    | succ k => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickP (k + 1) _)).1
  have huv_step : ∀ k : ℕ, (uv k).2 < (uv (k + 1)).1 := fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ (k + 1) ((uv k).2 + 1))).1
  have huv_mono1 : StrictMono (fun k => (uv k).1) :=
    strictMono_nat_of_lt_succ fun k => (huv_lt k).trans (huv_step k)
  have huv_mono2 : StrictMono (fun k => (uv k).2) :=
    strictMono_nat_of_lt_succ fun k => (huv_step k).trans (huv_lt (k + 1))
  have huv_disj : ∀ j k : ℕ, (uv j).1 ≠ (uv k).2 := by
    intro j k heq
    rcases le_or_gt j k with hjk | hkj
    · have := (huv_mono1.monotone hjk).trans_lt (huv_lt k); omega
    · have := (huv_mono2.monotone (Nat.le_pred_of_lt hkj)).trans_lt
        (by simpa [Nat.sub_add_cancel (Nat.zero_lt_of_lt hkj)] using huv_step (j - 1))
      omega
  have hu_spec : ∀ (k : ℕ) (C : Q), eQ k = some C → (uv k).1 ∈ C.val.valᶜ := by
    intro k C hC; cases k with
    | zero => exact (Classical.choose_spec (hpickQ 0 0)).2 C hC
    | succ k => exact (Classical.choose_spec (hpickQ (k + 1) ((uv k).2 + 1))).2 C hC
  have hv_spec : ∀ (k : ℕ) (A : P), eP k = some A → (uv k).2 ∈ A.val.val := by
    intro k A hA; cases k with
    | zero => exact (Classical.choose_spec (hpickP 0 _)).2 A hA
    | succ k => exact (Classical.choose_spec (hpickP (k + 1) _)).2 A hA
  let S : Set ℕ := {n | ∃ k, (eQ k).isSome ∧ n = (uv k).1}
  have hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D := by
    intro A hAS
    by_contra hnot
    have hPne : P.Nonempty := ⟨A, hnot⟩
    have : Nonempty P := hPne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P) ⟨A, hnot⟩
    have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).2) :=
      huv_mono2.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (A.val \ S).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨A, hnot⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨hv_spec (Nat.pair m t) ⟨A, hnot⟩ hePt, fun ⟨k, _, heq⟩ =>
        huv_disj k (Nat.pair m t) heq.symm⟩)
    exact hinf hAS
  have hU : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C := by
    intro C hSC
    by_contra hnot
    have hQne : Q.Nonempty := ⟨C, hnot⟩
    have : Nonempty Q := hQne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat Q) ⟨C, hnot⟩
    have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).1) :=
      huv_mono1.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (S \ C.val).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have heQt : eQ (Nat.pair m t) = some ⟨C, hnot⟩ := by
        simp only [eQ, hQne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨⟨Nat.pair m t, by simp [heQt], rfl⟩, hu_spec (Nat.pair m t) ⟨C, hnot⟩ heQt⟩)
    exact hinf hSC
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, hSD, hag⟩ := extend_hom_one h𝒜cnt hψ S D hL hU
  exact ⟨𝒜', ψ', hsub, S, hS, hcnt, hok, hSD, hag⟩

/-- Step 3 (P-ideal): given a sequence `K : ℕ → 𝒜` in `ker ψ`, adjoin `S ∈ ker ψ'` with
`∀ n, K n ⊆* S`. -/
private theorem pideal_step {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (K : ℕ → 𝒜) (hK : ∀ n, ψ (K n) = ⊥) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (S : Set ℕ) (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = ⊥ ∧ (∀ n, AlmostSub (K n).val S) ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  have hKunion : ∀ k : ℕ,
      ∃ Ku : 𝒜, Ku.val = (⋃ i ∈ Finset.range (k + 1), (K i).val) ∧ ψ Ku = ⊥ := by
    intro k
    induction k with
    | zero => exact ⟨K 0, by simp, hK 0⟩
    | succ k ih =>
      obtain ⟨Ku, hKu, hKubot⟩ := ih
      refine ⟨⟨Ku.val ∪ (K (k + 1)).val, hψ.union_mem Ku.property (K (k + 1)).property⟩, ?_, ?_⟩
      · dsimp only
        rw [hKu]
        ext n
        simp only [mem_union, mem_iUnion, Finset.mem_range, Nat.lt_succ_iff]
        constructor
        · rintro (⟨i, hi, hn⟩ | hn)
          · exact ⟨i, by omega, hn⟩
          · exact ⟨k + 1, le_rfl, hn⟩
        · rintro ⟨i, hi, hn⟩
          rcases eq_or_lt_of_le hi with rfl | hlt
          · exact Or.inr hn
          · exact Or.inl ⟨i, by omega, hn⟩
      · rw [hψ.map_union, hKubot, hK (k + 1), bot_sup_eq]
  let P : Set 𝒜 := {A : 𝒜 | ψ A ≠ ⊥}
  let eP : ℕ → Option P := fun n =>
    if h : P.Nonempty then
      have : Nonempty P := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P)) (Nat.unpair n).1)
    else none
  have hpick : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ A : P, eP k = some A → v ∈ A.val.val \ ⋃ i ∈ Finset.range (k + 1), (K i).val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hA => by simp only [reduceCtorEq] at hA⟩
    | some A =>
      obtain ⟨Ku, hKu, hKubot⟩ := hKunion k
      let Kuc : 𝒜 := ⟨Ku.valᶜ, hψ.compl_mem Ku.property⟩
      have hne : ψ ⟨A.val.val ∩ Kuc.val, hψ.inter_mem A.val.property Kuc.property⟩ ≠ ⊥ := by
        rw [hψ.map_inter A.val Kuc, hψ.map_compl Ku, hKubot, compl_bot, inf_top_eq]
        exact A.property
      obtain ⟨v, hv, hvm⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      refine ⟨v, hvm.le, fun A' hA => by cases hA; rw [← hKu]; exact hv⟩
  let seq : ℕ → ℕ := Nat.rec
    (Classical.choose (hpick 0 0))
    (fun k prev => Classical.choose (hpick (k + 1) (prev + 1)))
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpick (k + 1) (seq k + 1))).1
  have hspec : ∀ (k : ℕ) (A : P), eP k = some A →
      seq k ∈ A.val.val \ ⋃ i ∈ Finset.range (k + 1), (K i).val := by
    intro k A hA; cases k with
    | zero => exact (Classical.choose_spec (hpick 0 0)).2 A hA
    | succ k => exact (Classical.choose_spec (hpick (k + 1) (seq k + 1))).2 A hA
  let E : Set ℕ := {n | ∃ k, (eP k).isSome ∧ n = seq k}
  let S : Set ℕ := Eᶜ
  have hKS : ∀ n : ℕ, AlmostSub (K n).val S := fun n => by
    have hsub : (K n).val \ S ⊆ (Finset.range n).image seq := by
      rintro m ⟨hmK, hmS⟩
      rw [mem_compl_iff, not_not] at hmS
      rcases hmS with ⟨k, hk, rfl⟩
      rcases Option.isSome_iff_exists.mp hk with ⟨A, hA⟩
      by_contra hnot
      have hnk : n ≤ k := by
        by_contra hlt
        exact hnot (Finset.mem_coe.mpr
          (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
      exact (hspec k A hA).2 (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (by omega), hmK⟩)
    exact ((Finset.range n).image seq).finite_toSet.subset hsub
  have hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ ⊥ := by
    intro A hAS
    by_contra hnot
    have hne : ψ A ≠ ⊥ := fun hbot => hnot (hbot ▸ le_rfl)
    have hPne : P.Nonempty := ⟨A, hne⟩
    have : Nonempty P := hPne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P) ⟨A, hne⟩
    have hinj : Injective (fun t : ℕ => seq (Nat.pair m t)) :=
      hmono.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (A.val \ S).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨A, hne⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨(hspec (Nat.pair m t) ⟨A, hne⟩ hePt).1,
        fun hS => hS ⟨Nat.pair m t, by simp only [hePt, Option.isSome_some], rfl⟩⟩)
    exact hinf hAS
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, hSbot, hag⟩ :=
    extend_hom_one h𝒜cnt hψ S ⊥ hL (fun _ _ => bot_le)
  exact ⟨𝒜', ψ', hsub, S, hS, hcnt, hok, hSbot, hKS, hag⟩

/-! ### Section 5: `ω₁`-back-and-forth construction of the P-ideal surjection `ψ` under CH -/

private abbrev HomStage (B : Type) [BooleanAlgebra B] : Type :=
  {p : Set (Set ℕ) × (Set ℕ → B) // p.1.Countable ∧ IsHomModFin p.1 (fun A => p.2 A.val)}

open Classical in
private noncomputable def baseHomStage (B : Type) [BooleanAlgebra B] : HomStage B :=
  ⟨({∅, univ}, fun A => if A = ∅ then ⊥ else ⊤),
    ((Set.finite_singleton (univ : Set ℕ)).insert ∅).countable,
    { empty_mem := Or.inl rfl
      compl_mem := by
        rintro A (rfl | rfl)
        · exact Or.inr compl_empty
        · exact Or.inl compl_univ
      inter_mem := by
        rintro A C (rfl | rfl) (rfl | rfl) <;> simp
      map_compl := fun ⟨A, hA⟩ => by
        dsimp only
        rcases hA with rfl | rfl
        · simp only [compl_empty, Set.univ_nonempty.ne_empty, ↓reduceIte, compl_bot]
        · simp only [compl_univ, ↓reduceIte, Set.univ_nonempty.ne_empty, compl_top]
      map_inter := fun ⟨A, hA⟩ ⟨C, hC⟩ => by
        dsimp only
        rcases hA with rfl | rfl <;> rcases hC with rfl | rfl <;> simp [Set.univ_nonempty.ne_empty]
      map_finite := fun ⟨A, hA⟩ hfin => by
        dsimp only
        rcases hA with rfl | rfl
        · simp only [↓reduceIte]
        · exact (Set.infinite_univ hfin).elim }⟩

private theorem union_coherent_hom_stage {B : Type} [BooleanAlgebra B]
    (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, HomStage B)
    (hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
      (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
      ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A) :
    ∃ st : HomStage B,
      (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
      (∀ β (hβ : β < α), ∀ A ∈ (prev β hβ).val.1, st.val.2 A = (prev β hβ).val.2 A) := by
  classical
  let base := baseHomStage B
  let 𝒜_prev : Set (Set ℕ) := base.val.1 ∪ ⋃ β : Set.Iio α, (prev β.val β.property).val.1
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have h𝒜_cnt : 𝒜_prev.Countable :=
    base.property.1.union (Set.countable_iUnion fun β => (prev β.val β.property).property.1)
  let ψ_prev : Set ℕ → B := fun A =>
    if h : ∃ β : Set.Iio α, A ∈ (prev β.val β.property).val.1 then
      (prev (Classical.choose h).val (Classical.choose h).property).val.2 A
    else base.val.2 A
  have hψ_agree : ∀ (β : TopologyByExample.OmegaOne) (hβ : β < α) (A : Set ℕ),
      A ∈ (prev β hβ).val.1 → ψ_prev A = (prev β hβ).val.2 A := by
    intro β hβ A hA
    have hex : ∃ γ : Set.Iio α, A ∈ (prev γ.val γ.property).val.1 := ⟨⟨β, hβ⟩, hA⟩
    simp only [ψ_prev, hex, ↓reduceDIte]
    set γ := Classical.choose hex
    have hγ : A ∈ (prev γ.val γ.property).val.1 := Classical.choose_spec hex
    rcases le_total γ.val β with hle | hle
    · exact ((hcoh γ.val γ.property β hβ hle).2 A hγ).symm
    · exact (hcoh β hβ γ.val γ.property hle).2 A hA
  have h𝒜_empty : (∅ : Set ℕ) ∈ 𝒜_prev := Or.inl base.property.2.empty_mem
  have h𝒜_compl : ∀ {A}, A ∈ 𝒜_prev → Aᶜ ∈ 𝒜_prev := by
    rintro A (hA | hA)
    · exact Or.inl (base.property.2.compl_mem hA)
    · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp hA
      exact Or.inr (Set.mem_iUnion.mpr ⟨β, (prev β.val β.property).property.2.compl_mem hβ⟩)
  have h𝒜_inter : ∀ {A C}, A ∈ 𝒜_prev → C ∈ 𝒜_prev → A ∩ C ∈ 𝒜_prev := by
    rintro A C hA hC
    by_cases h1 : ∃ β : Set.Iio α, A ∈ (prev β.val β.property).val.1
    · obtain ⟨β₁, hβ₁⟩ := h1
      by_cases h2 : ∃ β : Set.Iio α, C ∈ (prev β.val β.property).val.1
      · obtain ⟨β₂, hβ₂⟩ := h2
        rcases le_total β₁.val β₂.val with hle | hle
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₂,
            (prev β₂.val β₂.property).property.2.inter_mem
              ((hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁) hβ₂⟩)
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁,
            (prev β₁.val β₁.property).property.2.inter_mem hβ₁
              ((hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂)⟩)
      · rcases hC with hC | hC
        · rcases hC with rfl | rfl
          · exact Or.inl (by simp [base, baseHomStage])
          · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁, by simpa using hβ₁⟩)
        · exact (h2 (Set.mem_iUnion.mp hC)).elim
    · rcases hA with hA | hA
      · rcases hA with rfl | rfl
        · exact Or.inl (by simp [base, baseHomStage])
        · simpa only [subset_univ, inf_of_le_right] using hC
      · exact (h1 (Set.mem_iUnion.mp hA)).elim
  have hok : IsHomModFin 𝒜_prev (fun A => ψ_prev A.val) :=
    { empty_mem := h𝒜_empty
      compl_mem := h𝒜_compl
      inter_mem := h𝒜_inter
      map_compl := fun A => by
        by_cases hex : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          have hc : A.valᶜ ∈ (prev β.val β.property).val.1 :=
            (prev β.val β.property).property.2.compl_mem hβ
          rw [hψ_agree β.val β.property A.val hβ, hψ_agree β.val β.property A.valᶜ hc]
          exact (prev β.val β.property).property.2.map_compl ⟨A.val, hβ⟩
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          have hexc : ¬ ∃ β : Set.Iio α, A.valᶜ ∈ (prev β.val β.property).val.1 := by
            rintro ⟨β, hβ⟩
            exact hex ⟨β, by simpa using (prev β.val β.property).property.2.compl_mem hβ⟩
          simp only [ψ_prev, hex, hexc, ↓reduceDIte]
          exact base.property.2.map_compl ⟨A.val, hA0⟩
      map_inter := fun A C => by
        by_cases h1 : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β₁, hβ₁⟩ := h1
          by_cases h2 : ∃ β : Set.Iio α, C.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, hβ₂⟩ := h2
            rcases le_total β₁.val β₂.val with hle | hle
            · have hA₂ := (hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁
              have hAC := (prev β₂.val β₂.property).property.2.inter_mem hA₂ hβ₂
              rw [hψ_agree β₂.val β₂.property A.val hA₂, hψ_agree β₂.val β₂.property C.val hβ₂,
                hψ_agree β₂.val β₂.property (A.val ∩ C.val) hAC]
              exact (prev β₂.val β₂.property).property.2.map_inter ⟨A.val, hA₂⟩ ⟨C.val, hβ₂⟩
            · have hC₁ := (hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂
              have hAC := (prev β₁.val β₁.property).property.2.inter_mem hβ₁ hC₁
              rw [hψ_agree β₁.val β₁.property A.val hβ₁, hψ_agree β₁.val β₁.property C.val hC₁,
                hψ_agree β₁.val β₁.property (A.val ∩ C.val) hAC]
              exact (prev β₁.val β₁.property).property.2.map_inter ⟨A.val, hβ₁⟩ ⟨C.val, hC₁⟩
          · have hC0 : C.val ∈ base.val.1 :=
              C.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            rcases hC0 with hC0 | hC0
            · exact (h2 ⟨β₁, hC0 ▸ (prev β₁.val β₁.property).property.2.empty_mem⟩).elim
            · exact (h2 ⟨β₁, hC0 ▸ (prev β₁.val β₁.property).property.2.univ_mem⟩).elim
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => h1 (Set.mem_iUnion.mp h)
          by_cases h2 : ∃ β : Set.Iio α, C.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, _⟩ := h2
            rcases hA0 with hA0 | hA0
            · exact (h1 ⟨β₂, hA0 ▸ (prev β₂.val β₂.property).property.2.empty_mem⟩).elim
            · exact (h1 ⟨β₂, hA0 ▸ (prev β₂.val β₂.property).property.2.univ_mem⟩).elim
          · have hC0 : C.val ∈ base.val.1 :=
              C.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            have h12 : ¬ ∃ β : Set.Iio α, A.val ∩ C.val ∈ (prev β.val β.property).val.1 := by
              rintro ⟨β, _⟩
              rcases hA0 with hA0 | hA0
              · exact h1 ⟨β, hA0 ▸ (prev β.val β.property).property.2.empty_mem⟩
              · exact h1 ⟨β, hA0 ▸ (prev β.val β.property).property.2.univ_mem⟩
            simp only [ψ_prev, h1, h2, h12, ↓reduceDIte]
            exact base.property.2.map_inter ⟨A.val, hA0⟩ ⟨C.val, hC0⟩
      map_finite := fun A hfin => by
        by_cases hex : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hψ_agree β.val β.property A.val hβ]
          exact (prev β.val β.property).property.2.map_finite ⟨A.val, hβ⟩ hfin
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          simp only [ψ_prev, hex, ↓reduceDIte]
          exact base.property.2.map_finite ⟨A.val, hA0⟩ hfin }
  refine ⟨⟨(𝒜_prev, ψ_prev), h𝒜_cnt, hok⟩, ?_, ?_⟩
  · intro β hβ A hA
    exact Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hA⟩)
  · intro β hβ A hA
    exact hψ_agree β hβ A hA

private theorem advance_hom_stage {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    (st0 : HomStage (Clopens X)) (S_target : Set ℕ) (D_target : Clopens X)
    (K_target : ℕ → Set ℕ) :
    ∃ st : HomStage (Clopens X),
      st0.val.1 ⊆ st.val.1 ∧
      (∀ A ∈ st0.val.1, st.val.2 A = st0.val.2 A) ∧
      S_target ∈ st.val.1 ∧
      (∃ S ∈ st.val.1, st.val.2 S = D_target) ∧
      ((∀ n, K_target n ∈ st0.val.1 ∧ st0.val.2 (K_target n) = ⊥) →
        ∃ S ∈ st.val.1, st.val.2 S = ⊥ ∧ ∀ n, AlmostSub (K_target n) S) := by
  classical
  obtain ⟨𝒜₁, ψ₁, hsub1, hSt, hcnt1, hok1, hag1⟩ :=
    forth_step st0.property.1 st0.property.2 S_target
  obtain ⟨𝒜₂, ψ₂, hsub2, S_back, hSb, hcnt2, hok2, hSbD, hag2⟩ :=
    back_step hcnt1 hok1 D_target
  by_cases hK : ∀ n, K_target n ∈ st0.val.1 ∧ st0.val.2 (K_target n) = ⊥
  · let K₂ : ℕ → 𝒜₂ := fun n => ⟨K_target n, hsub2 (hsub1 (hK n).1)⟩
    have hK₂ : ∀ n, ψ₂ (K₂ n) = ⊥ := fun n => by
      dsimp only [K₂]
      rw [hag2 _ (hsub1 (hK n).1), hag1 _ (hK n).1]
      exact (hK n).2
    obtain ⟨𝒜₃, ψ₃, hsub3, S_p, hSp, hcnt3, hok3, hSpbot, hKS, hag3⟩ :=
      pideal_step hcnt2 hok2 K₂ hK₂
    let g₃ : Set ℕ → Clopens X := fun A => if h : A ∈ 𝒜₃ then ψ₃ ⟨A, h⟩ else ⊥
    have hg₃ : IsHomModFin 𝒜₃ (fun A => g₃ A.val) := by
      convert hok3 using 1; ext A; simp only [A.property, ↓reduceDIte, Subtype.coe_eta,
          SetLike.mem_coe, g₃]
    refine ⟨⟨(𝒜₃, g₃), hcnt3, hg₃⟩, hsub1.trans (hsub2.trans hsub3), ?_,
      hsub3 (hsub2 hSt), ⟨S_back, hsub3 hSb, ?_⟩, fun _ => ⟨S_p, hSp, ?_, hKS⟩⟩
    · intro A hA
      have h3 := hsub3 (hsub2 (hsub1 hA))
      simp only [g₃, h3, ↓reduceDIte]
      rw [hag3 _ (hsub2 (hsub1 hA)), hag2 _ (hsub1 hA), hag1 _ hA]
    · simp only [g₃, hsub3 hSb, ↓reduceDIte]
      rw [hag3 _ hSb, hSbD]
    · simp only [g₃, hSp, ↓reduceDIte]; exact hSpbot
  · let g₂ : Set ℕ → Clopens X := fun A => if h : A ∈ 𝒜₂ then ψ₂ ⟨A, h⟩ else ⊥
    have hg₂ : IsHomModFin 𝒜₂ (fun A => g₂ A.val) := by
      convert hok2 using 1; ext A; simp only [A.property, ↓reduceDIte, Subtype.coe_eta,
          SetLike.mem_coe, g₂]
    refine ⟨⟨(𝒜₂, g₂), hcnt2, hg₂⟩, hsub1.trans hsub2, ?_,
      hsub2 hSt, ⟨S_back, hSb, ?_⟩, fun h => (hK h).elim⟩
    · intro A hA
      have h2 := hsub2 (hsub1 hA)
      simp only [g₂, h2, ↓reduceDIte]
      rw [hag2 _ (hsub1 hA), hag1 _ hA]
    · simp only [g₂, hSb, ↓reduceDIte]; exact hSbD

/-- Under CH (`𝔠 = ℵ₁`), for any compact zero-dimensional Hausdorff F-space `X` with
`#Clopens X ≤ 𝔠`, there exists a surjective Boolean homomorphism `ψ : Set ℕ → Clopens X`
vanishing on finite sets whose kernel is a P-ideal. -/
private theorem exists_pideal_surjection_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (X : Type) [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [FSpace X] (hcard : #(Clopens X) ≤ (𝔠 : Cardinal.{0})) :
    ∃ ψ : Set ℕ → Clopens X,
      (∀ A, ψ Aᶜ = (ψ A)ᶜ) ∧
      (∀ A C, ψ (A ∩ C) = ψ A ⊓ ψ C) ∧
      (∀ A, A.Finite → ψ A = ⊥) ∧
      Surjective ψ ∧
      (∀ K : ℕ → Set ℕ, (∀ n, ψ (K n) = ⊥) → ∃ S : Set ℕ, ψ S = ⊥ ∧ ∀ n, AlmostSub (K n) S) := by
  classical
  have hle_set : #(Set ℕ) ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, hch]
  obtain ⟨embSet⟩ := (Cardinal.le_def (Set ℕ) TopologyByExample.OmegaOne).mp hle_set
  let eSet : TopologyByExample.OmegaOne → Set ℕ := Function.invFun embSet
  have heSet : Surjective eSet := Function.invFun_surjective embSet.injective
  have hle_clop : #(Clopens X) ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]; exact hcard
  obtain ⟨embClop⟩ := (Cardinal.le_def (Clopens X) TopologyByExample.OmegaOne).mp hle_clop
  let eClop : TopologyByExample.OmegaOne → Clopens X := Function.invFun embClop
  have heClop : Surjective eClop := Function.invFun_surjective embClop.injective
  have hcard_seq : #(ℕ → Set ℕ) = #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]
    calc #(ℕ → Set ℕ) = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by
          simp only [Cardinal.mk_pi, Cardinal.mk_set, Cardinal.mk_eq_aleph0,
              Cardinal.two_power_aleph0, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
              Cardinal.continuum_power_aleph0]
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  have hcard_pair : #(TopologyByExample.OmegaOne × TopologyByExample.OmegaOne) =
      #TopologyByExample.OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne]
    exact Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨eqSeq⟩ := Cardinal.eq.mp hcard_seq
  obtain ⟨eqPair⟩ := Cardinal.eq.mp hcard_pair
  let eSeq : TopologyByExample.OmegaOne → (ℕ → Set ℕ) := fun α => eqSeq.symm (eqPair.symm α).1
  have heSeq_cofinal : ∀ (f : ℕ → Set ℕ) (β : TopologyByExample.OmegaOne),
      ∃ α : TopologyByExample.OmegaOne, β < α ∧ eSeq α = f := by
    intro f β
    by_contra hall
    push Not at hall
    let g : TopologyByExample.OmegaOne → Set.Iic β := fun γ =>
      ⟨eqPair (eqSeq f, γ), by
        by_contra hnot
        have hlt : β < eqPair (eqSeq f, γ) := lt_of_not_ge hnot
        exact hall _ hlt (by simp only [Equiv.symm_apply_apply, eSeq])⟩
    have hginj : Injective g := fun γ₁ γ₂ h => by
      have h1 : eqPair (eqSeq f, γ₁) = eqPair (eqSeq f, γ₂) := congrArg Subtype.val h
      have h2 := eqPair.injective h1
      exact (Prod.mk.inj h2).2
    have hIic_cnt : (Set.Iic β).Countable := by
      have hIic : Set.Iic β = insert β (Set.Iio β) := by ext x; simp only [mem_Iic,
          le_iff_eq_or_lt, insert_Iio]
      rw [hIic]; exact (TopologyByExample.OmegaOne.countable_Iio β).insert β
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ :=
      (Cardinal.mk_le_of_injective hginj).trans (Cardinal.le_aleph0_iff_set_countable.mpr hIic_cnt)
    rw [mk_omegaOne] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one
  have hstep_ex : ∀ (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, HomStage (Clopens X)),
      (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A) →
      ∃ st : HomStage (Clopens X),
        (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
        (∀ β (hβ : β < α), ∀ A ∈ (prev β hβ).val.1, st.val.2 A = (prev β hβ).val.2 A) ∧
        eSet α ∈ st.val.1 ∧
        (∃ S ∈ st.val.1, st.val.2 S = eClop α) ∧
        ((∀ n, ∃ β : Set.Iio α, eSeq α n ∈ (prev β.val β.property).val.1 ∧
            (prev β.val β.property).val.2 (eSeq α n) = ⊥) →
          ∃ S ∈ st.val.1, st.val.2 S = ⊥ ∧ ∀ n, AlmostSub (eSeq α n) S) := by
    intro α prev hcoh
    obtain ⟨st0, h0sub, h0ag⟩ := union_coherent_hom_stage α prev hcoh
    obtain ⟨st, hsub, hag, hSe, hCl, hPi⟩ := advance_hom_stage st0 (eSet α) (eClop α) (eSeq α)
    refine ⟨st, fun β hβ => (h0sub β hβ).trans hsub,
      fun β hβ A hA => (hag A (h0sub β hβ hA)).trans (h0ag β hβ A hA), hSe, hCl, ?_⟩
    intro hK
    refine hPi fun n => ?_
    obtain ⟨⟨β, hβ⟩, hmem, hbot⟩ := hK n
    exact ⟨h0sub β hβ hmem, (h0ag β hβ _ hmem).trans hbot⟩
  let recStep (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, HomStage (Clopens X)) : HomStage (Clopens X) :=
    if hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A then
      Classical.choose (hstep_ex α prev hcoh)
    else baseHomStage (Clopens X)
  let stages : TopologyByExample.OmegaOne → HomStage (Clopens X) := WellFoundedLT.fix recStep
  have hchain : ∀ α : TopologyByExample.OmegaOne,
      (∀ β ≤ α, (stages β).val.1 ⊆ (stages α).val.1 ∧
        ∀ A ∈ (stages β).val.1, (stages α).val.2 A = (stages β).val.2 A) ∧
      eSet α ∈ (stages α).val.1 ∧
      (∃ S ∈ (stages α).val.1, (stages α).val.2 S = eClop α) ∧
      ((∀ n, ∃ β < α, eSeq α n ∈ (stages β).val.1 ∧ (stages β).val.2 (eSeq α n) = ⊥) →
        ∃ S ∈ (stages α).val.1, (stages α).val.2 S = ⊥ ∧ ∀ n, AlmostSub (eSeq α n) S) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
          (stages β₁).val.1 ⊆ (stages β₂).val.1 ∧
          ∀ A ∈ (stages β₁).val.1, (stages β₂).val.2 A = (stages β₁).val.2 A :=
        fun β₁ _ β₂ h₂ hle => (ih β₂ h₂).1 β₁ hle
      have hfix : stages α = Classical.choose (hstep_ex α (fun β _ => stages β) hcoh) := by
        change WellFoundedLT.fix recStep α = _
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hcoh).elim
      have hspec := Classical.choose_spec (hstep_ex α (fun β _ => stages β) hcoh)
      rw [← hfix] at hspec
      refine ⟨fun β hle => ?_, hspec.2.2.1, hspec.2.2.2.1, fun hK => hspec.2.2.2.2 fun n => ?_⟩
      · rcases eq_or_lt_of_le hle with rfl | hlt
        · exact ⟨Subset.rfl, fun _ _ => rfl⟩
        · exact ⟨hspec.1 β hlt, hspec.2.1 β hlt⟩
      · obtain ⟨β, hβ, hmem, hbot⟩ := hK n
        exact ⟨⟨β, hβ⟩, hmem, hbot⟩
  have hcover : ∀ A : Set ℕ, ∃ α : TopologyByExample.OmegaOne, A ∈ (stages α).val.1 := fun A => by
    obtain ⟨α, rfl⟩ := heSet A
    exact ⟨α, (hchain α).2.1⟩
  let ψ : Set ℕ → Clopens X := fun A => (stages (Classical.choose (hcover A))).val.2 A
  have hψ_eq : ∀ (α : TopologyByExample.OmegaOne) (A : Set ℕ),
      A ∈ (stages α).val.1 → ψ A = (stages α).val.2 A := by
    intro α A hA
    dsimp only [ψ]
    set γ := Classical.choose (hcover A)
    have hγ : A ∈ (stages γ).val.1 := Classical.choose_spec (hcover A)
    rcases le_total γ α with hle | hle
    · exact ((hchain α).1 γ hle).2 A hγ |>.symm
    · exact ((hchain γ).1 α hle).2 A hA
  refine ⟨ψ, ?_, ?_, ?_, ?_, ?_⟩
  · intro A
    obtain ⟨α, hα⟩ := hcover A
    have hc : Aᶜ ∈ (stages α).val.1 := (stages α).property.2.compl_mem hα
    rw [hψ_eq α A hα, hψ_eq α Aᶜ hc]
    exact (stages α).property.2.map_compl ⟨A, hα⟩
  · intro A C
    obtain ⟨α₁, hα₁⟩ := hcover A
    obtain ⟨α₂, hα₂⟩ := hcover C
    let α := max α₁ α₂
    have hA : A ∈ (stages α).val.1 := ((hchain α).1 α₁ (le_max_left _ _)).1 hα₁
    have hC : C ∈ (stages α).val.1 := ((hchain α).1 α₂ (le_max_right _ _)).1 hα₂
    have hAC : A ∩ C ∈ (stages α).val.1 := (stages α).property.2.inter_mem hA hC
    rw [hψ_eq α A hA, hψ_eq α C hC, hψ_eq α (A ∩ C) hAC]
    exact (stages α).property.2.map_inter ⟨A, hA⟩ ⟨C, hC⟩
  · intro A hfin
    obtain ⟨α, hα⟩ := hcover A
    rw [hψ_eq α A hα]
    exact (stages α).property.2.map_finite ⟨A, hα⟩ hfin
  · intro D
    obtain ⟨α, rfl⟩ := heClop D
    obtain ⟨S, hS, hSD⟩ := (hchain α).2.2.1
    exact ⟨S, (hψ_eq α S hS).trans hSD⟩
  · intro K hK
    have hβ : ∀ n, ∃ β : TopologyByExample.OmegaOne, K n ∈ (stages β).val.1 := fun n => hcover (K n)
    choose β hβ using hβ
    obtain ⟨β₀, hβ₀⟩ := omegaOne_countable_bddAbove β
    obtain ⟨α, hβα, hαseq⟩ := heSeq_cofinal K β₀
    have hKpre : ∀ n, ∃ γ < α, eSeq α n ∈ (stages γ).val.1 ∧
        (stages γ).val.2 (eSeq α n) = ⊥ := fun n => by
      refine ⟨β n, (hβ₀ n).trans hβα, ?_, ?_⟩
      · rw [hαseq]; exact hβ n
      · rw [hαseq, ← hψ_eq (β n) (K n) (hβ n)]; exact hK n
    obtain ⟨S, hS, hSbot, hKS⟩ := (hchain α).2.2.2 hKpre
    refine ⟨S, (hψ_eq α S hS).trans hSbot, fun n => ?_⟩
    simpa only [hαseq] using hKS n

/-! ### Section 6: Stone duality to closed P-set embeddings (`TBE-OP-1303` & `TBE-OP-0275`) -/

/-- Under CH (`𝔠 = ℵ₁`), every compact zero-dimensional Hausdorff F-space of weight at most `𝔠`
embeds into `ℕ*` as a closed P-set (`TBE-OP-1303`). -/
theorem everyCompactZdFspaceWeightCEmbedsAsPset_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.EveryCompactZdFspaceWeightCEmbedsAsPset := by
  intro X hTX hcomp ht2 hzd hfsp hw
  let : TopologicalSpace X := hTX
  have : CompactSpace X := hcomp
  have : T2Space X := ht2
  have : ZeroDimensionalSpace X := hzd
  have : FSpace X := hfsp
  have hclop_card : #(Clopens X) ≤ (𝔠 : Cardinal.{0}) :=
    mk_clopens_le_of_topWeight Cardinal.aleph0_le_continuum hw
  obtain ⟨ψ, hψ_compl, hψ_inter, hψ_fin, hψ_surj, hψ_pideal⟩ :=
    exists_pideal_surjection_of_ch hch X hclop_card
  have hψ_empty : ψ ∅ = ⊥ := hψ_fin ∅ Set.finite_empty
  have hψ_univ : ψ univ = ⊤ := by rw [← compl_empty, hψ_compl, hψ_empty, compl_bot]
  have hψ_mono : ∀ {A C : Set ℕ}, A ⊆ C → ψ A ≤ ψ C := fun {A C} hAC => by
    have h := hψ_inter A C
    rw [Set.inter_eq_left.mpr hAC] at h
    exact h ▸ inf_le_right
  have hψ_union : ∀ A C : Set ℕ, ψ (A ∪ C) = ψ A ⊔ ψ C := fun A C => by
    have heq : A ∪ C = (Aᶜ ∩ Cᶜ)ᶜ := by rw [compl_inter, compl_compl, compl_compl]
    rw [heq, hψ_compl, hψ_inter, hψ_compl, hψ_compl, compl_inf, compl_compl, compl_compl]
  let FOf : X → Filter ℕ := fun x =>
    { sets := {A : Set ℕ | x ∈ (ψ A : Set X)}
      univ_sets := by change x ∈ (ψ univ : Set X); rw [hψ_univ]; exact mem_univ x
      sets_of_superset := fun {A C} hA hAC => hψ_mono hAC hA
      inter_sets := fun {A C} hA hC => by
        change x ∈ (ψ (A ∩ C) : Set X); rw [hψ_inter]; exact ⟨hA, hC⟩ }
  have hFOf_ne : ∀ x : X, (FOf x).NeBot := fun x => by
    rw [Filter.neBot_iff]
    intro hbot
    have hmem : (∅ : Set ℕ) ∈ FOf x := hbot.symm ▸ Filter.mem_bot
    change x ∈ (ψ ∅ : Set X) at hmem
    rw [hψ_empty] at hmem
    exact hmem
  let uOf : X → Ultrafilter ℕ := fun x =>
    have : (FOf x).NeBot := hFOf_ne x
    Ultrafilter.of (FOf x)
  have huOf_iff : ∀ (x : X) (A : Set ℕ), A ∈ uOf x ↔ x ∈ (ψ A : Set X) := fun x A => by
    have : (FOf x).NeBot := hFOf_ne x
    have hle : (uOf x : Filter ℕ) ≤ FOf x := Ultrafilter.of_le (FOf x)
    constructor
    · intro hmem
      by_contra hnot
      have hc : Aᶜ ∈ FOf x := by
        change x ∈ (ψ Aᶜ : Set X); rw [hψ_compl]; exact hnot
      exact Ultrafilter.compl_mem_iff_notMem.mp (hle hc) hmem
    · intro hx; exact hle hx
  let e : X → BetaNatRemainder := fun x =>
    ⟨uOf x, fun s hs => by
      have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
      rw [Ultrafilter.mem_coe, huOf_iff x s]
      have hcs : ψ sᶜ = ⊥ := hψ_fin sᶜ hfin
      have hs_top : ψ s = ⊤ := by rw [← compl_compl (ψ s), ← hψ_compl, hcs, compl_bot]
      rw [hs_top]; exact mem_univ x⟩
  have he_mem : ∀ (x : X) (A : Set ℕ), A ∈ (e x).val ↔ x ∈ (ψ A : Set X) := huOf_iff
  have he_cont : Continuous e := by
    have hbas : IsTopologicalBasis
        (Set.range fun A : Set ℕ => {u : BetaNatRemainder | A ∈ u.val}) := by
      convert (ultrafilterBasis_is_basis (α := ℕ)).induced
        ((↑) : BetaNatRemainder → Ultrafilter ℕ) using 1
      ext S
      simp only [Set.mem_range, Set.mem_image, ultrafilterBasis]
      constructor
      · rintro ⟨A, rfl⟩; exact ⟨{u : Ultrafilter ℕ | A ∈ u}, ⟨A, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨A, rfl⟩, rfl⟩; exact ⟨A, rfl⟩
    rw [hbas.continuous_iff]
    rintro _ ⟨A, rfl⟩
    have hpre : e ⁻¹' {u : BetaNatRemainder | A ∈ u.val} = (ψ A : Set X) := by
      ext x; exact he_mem x A
    rw [hpre]
    exact (ψ A).isClopen'.isOpen
  have he_inj : Injective e := by
    intro x y hxy
    by_contra hne
    have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    obtain ⟨U, hUcl, hxU, hUy⟩ := hbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hne)
      isClosed_singleton.isOpen_compl
    obtain ⟨A, hAU⟩ := hψ_surj ⟨U, hUcl⟩
    have hxA : A ∈ (e x).val := by rw [he_mem, hAU]; exact hxU
    rw [hxy, he_mem, hAU] at hxA
    exact hUy hxA rfl
  have he_cl_emb : IsClosedEmbedding e := he_cont.isClosedEmbedding he_inj
  refine ⟨e, he_cl_emb.isEmbedding, he_cl_emb.isClosed_range, ?_⟩
  intro U hU
  have hcov_one : ∀ n : ℕ, ∃ A : Set ℕ,
      range e ⊆ {u : BetaNatRemainder | A ∈ u.val} ∧ {u : BetaNatRemainder | A ∈ u.val} ⊆ U n := by
    intro n
    have hpt : ∀ u ∈ range e,
        ∃ A : Set ℕ, A ∈ u.val ∧ {v : BetaNatRemainder | A ∈ v.val} ⊆ U n := by
      intro u hu
      have huU : u ∈ U n := (hU n).2 hu
      have hopenU : IsOpen (U n) := (hU n).1
      rw [isOpen_induced_iff] at hopenU
      obtain ⟨W, hWo, hWpre⟩ := hopenU
      have huW : u.val ∈ W := by rw [← hWpre] at huU; exact huU
      obtain ⟨B, ⟨A, rfl⟩, huB, hBW⟩ :=
        (ultrafilterBasis_is_basis (α := ℕ)).exists_subset_of_mem_open huW hWo
      refine ⟨A, huB, fun v hv => ?_⟩
      rw [← hWpre]; exact hBW hv
    choose f hf using hpt
    have hcomp_rng : IsCompact (range e) := isCompact_range he_cont
    obtain ⟨t, ht⟩ := hcomp_rng.elim_finite_subcover
      (fun u : range e => {v : BetaNatRemainder | f u.val u.property ∈ v.val})
      (fun u => (ultrafilter_isOpen_basic (f u.val u.property)).preimage continuous_subtypeVal)
      (fun u hu => mem_iUnion.mpr ⟨⟨u, hu⟩, (hf u hu).1⟩)
    let A : Set ℕ := ⋃ u ∈ t, f u.val u.property
    refine ⟨A, ?_, ?_⟩
    · intro u hu
      have hmem := ht hu
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨w, hwt, huw⟩ := hmem
      exact Filter.mem_of_superset huw
        (subset_biUnion_of_mem (u := fun z : range e => f z.val z.property) hwt)
    · intro v hv
      have hbi : (⋃ u ∈ (t : Set (range e)), f u.val u.property) ∈ v.val := hv
      obtain ⟨w, hwt, hvw⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).mp hbi
      exact (hf w.val w.property).2 hvw
  choose A hA using hcov_one
  have hAc_ker : ∀ n : ℕ, ψ (A n)ᶜ = ⊥ := fun n => by
    ext x
    simp only [Clopens.coe_bot, mem_empty_iff_false, iff_false]
    rw [hψ_compl]
    have hxA : A n ∈ (e x).val := (hA n).1 ⟨x, rfl⟩
    exact fun hnot => hnot ((he_mem x (A n)).mp hxA)
  obtain ⟨S, hSbot, hAS⟩ := hψ_pideal (fun n => (A n)ᶜ) hAc_ker
  let W : Set BetaNatRemainder := {u | Sᶜ ∈ u.val}
  have hWo : IsOpen W := (ultrafilter_isOpen_basic Sᶜ).preimage continuous_subtypeVal
  have hW_rng : range e ⊆ W := by
    rintro _ ⟨x, rfl⟩
    change Sᶜ ∈ (e x).val
    rw [he_mem, hψ_compl, hSbot, compl_bot]
    exact mem_univ x
  have hW_sub : W ⊆ ⋂ n, U n := by
    intro u huW
    refine mem_iInter.mpr fun n => (hA n).2 ?_
    have hdiff : (Sᶜ \ A n).Finite := (hAS n).subset fun k ⟨hkS, hkA⟩ => ⟨hkA, hkS⟩
    have hcof : (Sᶜ \ A n)ᶜ ∈ u.val :=
      u.property (by rw [Filter.mem_cofinite, compl_compl]; exact hdiff)
    exact Filter.mem_of_superset (Filter.inter_mem huW hcof) fun k ⟨hk1, hk2⟩ => by
      by_contra hkA; exact hk2 ⟨hk1, hkA⟩
  exact hW_rng.trans (interior_maximal hW_sub hWo)

/-- Under CH (`𝔠 = ℵ₁`), every compact zero-dimensional Hausdorff F-space of weight at most `𝔠`
embeds into `ℕ*` (`TBE-OP-0275`). -/
theorem everyCompactZdFspaceWeightCEmbedsBetaNatRemainder_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.EveryCompactZdFspaceWeightCEmbedsBetaNatRemainder := by
  intro X hTX hcomp ht2 hzd hfsp hw
  obtain ⟨e, he, _, _⟩ :=
    everyCompactZdFspaceWeightCEmbedsAsPset_of_ch hch X hTX hcomp ht2 hzd hfsp hw
  exact ⟨e, he⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D2

end
end _Consolidated_002

-- Source: TbeOp0276/Tensor.lean
section _Consolidated_003

/-!
# Finite posets in the Rudin–Keisler order from antichains of weak P-points

We show that if, for every `n`, there are `n` pairwise Rudin–Keisler incomparable weak P-points
(in a combinatorial form: a free ultrafilter `u` such that every countable family of free
ultrafilters different from `u` misses some member of `u`), then every finite partial order
embeds into the Rudin–Keisler order on the free ultrafilters on `ℕ`.

The tool is the Fubini product `v ⊗ w` of ultrafilters on `ℕ`, coded on `ℕ` by the pairing
function. Its two factors lie Rudin–Keisler below it, and it is monotone in both arguments. The
key fact is that a weak P-point lying Rudin–Keisler below `v ⊗ w` already lies below `v` or
below `w`. Given an antichain `u₀, …, u_{n-1}` of weak P-points, a finite poset `P` with
`n` elements is embedded by sending `x` to the product of the `uᵢ` with `i` ranging over the
elements below `x`.

Reference: N. L. Poliakov, D. I. Saveliev, *On embedding of partially ordered sets in
(βω, ≤RK)*, arXiv:2511.19354 (preprint), Theorems 1–3 and Lemma 4; the proofs follow those
arguments, restricted to what is needed here (one consequence of their characterisation of weak
P-points in Theorem 1, and the Rudin–Keisler order only, not the Comfort order).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.OpenProblems TopologyByExample.SetTheory Filter

/-- A combinatorial weak P-point: a free ultrafilter `u` such that for every countable family of
free ultrafilters different from `u` some member of `u` belongs to none of them. -/
def IsWeakPUltra (u : Ultrafilter ℕ) : Prop :=
  IsFreeUltrafilter u ∧ ∀ h : ℕ → Ultrafilter ℕ, (∀ k, IsFreeUltrafilter (h k) ∧ h k ≠ u) →
    ∃ S ∈ u, ∀ k, S ∉ h k

/-! ### Basic facts -/

/-- Membership in a bind of ultrafilters on `ℕ`. -/
theorem mem_bind_iff {v : Ultrafilter ℕ} {m : ℕ → Ultrafilter ℕ} {s : Set ℕ} :
    s ∈ v.bind m ↔ {a | s ∈ m a} ∈ v :=
  Iff.rfl

/-- The whole of `ℕ` belongs to every ultrafilter. -/
theorem univ_mem' (w : Ultrafilter ℕ) : Set.univ ∈ w := Filter.univ_mem

/-- A free ultrafilter is not principal. -/
theorem ne_pure_of_free {u : Ultrafilter ℕ} (hu : IsFreeUltrafilter u) (k : ℕ) :
    u ≠ pure k := by
  rintro rfl
  have : ({k}ᶜ : Set ℕ) ∈ (pure k : Ultrafilter ℕ) :=
    hu (Filter.mem_cofinite.2 (by simp only [compl_compl, Set.finite_singleton]))
  simp only [Ultrafilter.mem_pure, Set.mem_compl_iff, Set.mem_singleton_iff,
      not_true_eq_false] at this

/-- Every ultrafilter on `ℕ` is free or principal. -/
theorem free_or_pure (u : Ultrafilter ℕ) : IsFreeUltrafilter u ∨ ∃ k, u = pure k :=
  u.le_cofinite_or_eq_pure

/-- The Rudin–Keisler preorder is reflexive. -/
theorem rk_refl (u : Ultrafilter ℕ) : IsRudinKeislerBelow u u := ⟨id, u.map_id⟩

/-- The Rudin–Keisler preorder is transitive. -/
theorem rk_trans {u v w : Ultrafilter ℕ} (huv : IsRudinKeislerBelow u v)
    (hvw : IsRudinKeislerBelow v w) : IsRudinKeislerBelow u w := by
  obtain ⟨f, rfl⟩ := huv
  obtain ⟨g, rfl⟩ := hvw
  exact ⟨f ∘ g, (Ultrafilter.map_map _ _ _).symm⟩

/-- Anything Rudin–Keisler above a free ultrafilter is free. -/
theorem free_of_rk {u v : Ultrafilter ℕ} (hu : IsFreeUltrafilter u)
    (huv : IsRudinKeislerBelow u v) : IsFreeUltrafilter v := by
  rcases free_or_pure v with hv | ⟨k, rfl⟩
  · exact hv
  · obtain ⟨f, rfl⟩ := huv
    exact absurd (Ultrafilter.map_pure f k) (ne_pure_of_free hu _)

/-- A principal ultrafilter is Rudin–Keisler below every ultrafilter. -/
theorem pure_rk (k : ℕ) (w : Ultrafilter ℕ) : IsRudinKeislerBelow (pure k) w := by
  refine ⟨fun _ ↦ k, Ultrafilter.ext fun s ↦ ?_⟩
  by_cases hk : k ∈ s
  · simp only [Ultrafilter.mem_map, hk, Set.preimage_const_of_mem, univ_mem', Ultrafilter.mem_pure]
  · simp only [Ultrafilter.mem_map, Ultrafilter.mem_pure, hk, iff_false]
    simp only [Set.preimage, hk, Set.ofPred_false, Ultrafilter.empty_notMem, not_false_eq_true]

/-! ### The Fubini product -/

/-- The Fubini product of two ultrafilters on `ℕ`, coded on `ℕ` by the pairing function. -/
def tensor (v w : Ultrafilter ℕ) : Ultrafilter ℕ := v.bind fun a ↦ w.map (Nat.pair a)

/-- Membership in the Fubini product. -/
theorem mem_tensor {v w : Ultrafilter ℕ} {s : Set ℕ} :
    s ∈ tensor v w ↔ {a | {b | Nat.pair a b ∈ s} ∈ w} ∈ v :=
  Iff.rfl

/-- Pushing forward a bind pushes forward each fibre. -/
theorem map_bind (v : Ultrafilter ℕ) (m : ℕ → Ultrafilter ℕ) (f : ℕ → ℕ) :
    (v.bind m).map f = v.bind fun a ↦ (m a).map f :=
  Ultrafilter.ext fun _ ↦ Iff.rfl

/-- Two binds agree when their kernels agree on a large set. -/
theorem bind_congr {v : Ultrafilter ℕ} {m m' : ℕ → Ultrafilter ℕ}
    (h : {a | m a = m' a} ∈ v) : v.bind m = v.bind m' := by
  refine Ultrafilter.ext fun s ↦ ?_
  simp only [mem_bind_iff]
  constructor <;> intro hs <;> refine Filter.mem_of_superset (Filter.inter_mem hs h) ?_ <;>
    rintro a ⟨ha, he⟩ <;> simp_all [Set.mem_ofPred_eq]

/-- The first factor is Rudin–Keisler below the product. -/
theorem rk_tensor_left (v w : Ultrafilter ℕ) : IsRudinKeislerBelow v (tensor v w) := by
  refine ⟨fun z ↦ (Nat.unpair z).1, Ultrafilter.ext fun s ↦ ?_⟩
  rw [Ultrafilter.mem_map, mem_tensor]
  congr! 1
  ext a
  by_cases ha : a ∈ s
  · simp only [Set.mem_preimage, Nat.unpair_pair, Set.mem_ofPred_eq, ha, Set.ofPred_true, univ_mem']
  · simp only [Set.mem_preimage, Nat.unpair_pair, Set.mem_ofPred_eq, ha, Set.ofPred_false,
      Ultrafilter.empty_notMem]

/-- The second factor is Rudin–Keisler below the product. -/
theorem rk_tensor_right (v w : Ultrafilter ℕ) : IsRudinKeislerBelow w (tensor v w) := by
  refine ⟨fun z ↦ (Nat.unpair z).2, Ultrafilter.ext fun s ↦ ?_⟩
  rw [Ultrafilter.mem_map, mem_tensor]
  simp only [Set.mem_preimage, Nat.unpair_pair, Set.ofPred_mem_eq]
  by_cases hs : s ∈ w
  · simp only [hs, Set.ofPred_true, univ_mem']
  · simp only [hs, Set.ofPred_false, Ultrafilter.empty_notMem]

/-- The product is monotone in both factors. -/
theorem tensor_rk_mono {v v' w w' : Ultrafilter ℕ} (hv : IsRudinKeislerBelow v v')
    (hw : IsRudinKeislerBelow w w') : IsRudinKeislerBelow (tensor v w) (tensor v' w') := by
  obtain ⟨f, rfl⟩ := hv
  obtain ⟨g, rfl⟩ := hw
  refine ⟨fun z ↦ Nat.pair (f (Nat.unpair z).1) (g (Nat.unpair z).2),
    Ultrafilter.ext fun s ↦ ?_⟩
  simp only [Ultrafilter.mem_map, mem_tensor, Set.mem_preimage, Nat.unpair_pair]
  rfl

/-! ### Weak P-points below a product -/

/-- If a weak P-point `u` equals `v.bind h`, then on a `v`-large set either `h a = u` or `h a`
is principal. -/
theorem weakP_bind_cases {u v : Ultrafilter ℕ} {h : ℕ → Ultrafilter ℕ} (hu : IsWeakPUltra u)
    (he : u = v.bind h) : {a | h a = u} ∈ v ∨ {a | ∃ k, h a = pure k} ∈ v := by
  classical
  by_contra hc
  push Not at hc
  set T := {a | h a ≠ u ∧ ∀ k, h a ≠ pure k}
  have hT : T ∈ v := by
    have := Filter.inter_mem (Ultrafilter.compl_mem_iff_notMem.2 hc.1)
      (Ultrafilter.compl_mem_iff_notMem.2 hc.2)
    refine Filter.mem_of_superset this ?_
    rintro a ⟨h1, h2⟩
    exact ⟨h1, fun k hk ↦ h2 ⟨k, hk⟩⟩
  have hTfree : ∀ a ∈ T, IsFreeUltrafilter (h a) ∧ h a ≠ u := fun a ha ↦
    ⟨(free_or_pure (h a)).resolve_right fun ⟨k, hk⟩ ↦ ha.2 k hk, ha.1⟩
  obtain ⟨a₀, ha₀⟩ := Ultrafilter.nonempty_of_mem hT
  obtain ⟨S, hSu, hS⟩ := hu.2 (fun k ↦ if k ∈ T then h k else h a₀) fun k ↦ by
    split_ifs with hk
    · exact hTfree k hk
    · exact hTfree a₀ ha₀
  rw [he, mem_bind_iff] at hSu
  obtain ⟨a, haS, haT⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hSu hT)
  have := hS a
  simp only [haT, ite_true] at this
  exact this haS

/-- A weak P-point Rudin–Keisler below a product is below one of the factors. -/
theorem weakP_rk_tensor {u v w : Ultrafilter ℕ} (hu : IsWeakPUltra u)
    (h : IsRudinKeislerBelow u (tensor v w)) :
    IsRudinKeislerBelow u v ∨ IsRudinKeislerBelow u w := by
  classical
  obtain ⟨f, hf⟩ := h
  have he : u = v.bind fun a ↦ w.map (f ∘ Nat.pair a) := by
    rw [← hf, tensor, map_bind]
    simp only [Ultrafilter.map_map]
  rcases weakP_bind_cases hu he with h1 | h2
  · obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem h1
    exact Or.inr ⟨f ∘ Nat.pair a, ha⟩
  · left
    let k : ℕ → ℕ := fun a ↦ if hk : ∃ k, w.map (f ∘ Nat.pair a) = pure k then hk.choose else 0
    refine ⟨k, ?_⟩
    rw [he]
    have : v.map k = v.bind fun a ↦ pure (k a) := Ultrafilter.ext fun _ ↦ Iff.rfl
    rw [this]
    refine bind_congr (Filter.mem_of_superset h2 fun a ha ↦ ?_)
    have ha' : ∃ k, w.map (f ∘ Nat.pair a) = pure k := ha
    simp only [Set.mem_ofPred_eq, k, ha', dite_true]
    exact ha'.choose_spec.symm

/-! ### Products over finite index sets -/

variable {n : ℕ}

/-- The `m`-th factor of the product indexed by `S`: `u m` if `m ∈ S`, else principal. -/
def factor (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) (m : ℕ) : Ultrafilter ℕ :=
  if h : m < n then (if (⟨m, h⟩ : Fin n) ∈ S then u ⟨m, h⟩ else pure 0) else pure 0

/-- The product of the first `m` factors indexed by `S`. -/
def prodUpTo (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) : ℕ → Ultrafilter ℕ
  | 0 => pure 0
  | m + 1 => tensor (prodUpTo u S m) (factor u S m)

/-- The product of the ultrafilters `u i`, `i ∈ S`. -/
def finProd (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) : Ultrafilter ℕ :=
  prodUpTo u S n

/-- The product is monotone in the index set. -/
theorem finProd_mono (u : Fin n → Ultrafilter ℕ) {S S' : Finset (Fin n)} (hS : S ⊆ S') :
    IsRudinKeislerBelow (finProd u S) (finProd u S') := by
  suffices ∀ m, IsRudinKeislerBelow (prodUpTo u S m) (prodUpTo u S' m) from this n
  intro m
  induction m with
  | zero => exact rk_refl _
  | succ m ih =>
    refine tensor_rk_mono ih ?_
    unfold factor
    split_ifs with h1 h2 h3 h3
    · exact rk_refl _
    · exact absurd (hS h2) h3
    · exact pure_rk _ _
    · exact pure_rk _ _
    · exact pure_rk _ _

/-- Each factor `u i` with `i ∈ S` is Rudin–Keisler below the product. -/
theorem rk_finProd (u : Fin n → Ultrafilter ℕ) {S : Finset (Fin n)} {i : Fin n} (hi : i ∈ S) :
    IsRudinKeislerBelow (u i) (finProd u S) := by
  suffices ∀ m, i.val < m → IsRudinKeislerBelow (u i) (prodUpTo u S m) from this n i.isLt
  intro m
  induction m with
  | zero => intro h; omega
  | succ m ih =>
    intro hm
    rcases Nat.lt_succ_iff_lt_or_eq.1 hm with h | h
    · exact rk_trans (ih h) (rk_tensor_left _ _)
    · refine rk_trans ?_ (rk_tensor_right _ _)
      subst h
      simp only [factor, Fin.is_lt, ↓reduceDIte, Fin.eta, hi, ↓reduceIte, rk_refl]

/-- For an antichain of weak P-points, `u i` lies below the product indexed by `S` only if
`i ∈ S`. -/
theorem mem_of_rk_finProd {u : Fin n → Ultrafilter ℕ} (hP : ∀ i, IsWeakPUltra (u i))
    (hA : ∀ i j, IsRudinKeislerBelow (u i) (u j) → i = j) {S : Finset (Fin n)} {i : Fin n}
    (h : IsRudinKeislerBelow (u i) (finProd u S)) : i ∈ S := by
  have hpure : ∀ k, ¬ IsRudinKeislerBelow (u i) (pure k) := fun k hk ↦
    ne_pure_of_free (free_of_rk (hP i).1 hk) k rfl
  suffices ∀ m, IsRudinKeislerBelow (u i) (prodUpTo u S m) → i ∈ S from this n h
  intro m
  induction m with
  | zero => exact fun hk ↦ absurd hk (hpure 0)
  | succ m ih =>
    intro hm
    rcases weakP_rk_tensor (hP i) hm with h1 | h2
    · exact ih h1
    · unfold factor at h2
      split_ifs at h2 with h3 h4
      · rw [hA i _ h2]; exact h4
      · exact absurd h2 (hpure 0)
      · exact absurd h2 (hpure 0)

/-- For weak P-points, the product over a nonempty index set is free. -/
theorem finProd_free {u : Fin n → Ultrafilter ℕ} (hP : ∀ i, IsWeakPUltra (u i))
    {S : Finset (Fin n)} (hS : S.Nonempty) : IsFreeUltrafilter (finProd u S) := by
  obtain ⟨_, hi⟩ := hS
  exact free_of_rk (hP _).1 (rk_finProd u hi)

/-! ### Embedding finite posets -/

/-- If there are arbitrarily large finite Rudin–Keisler antichains of weak P-points, then every
finite partial order embeds into the Rudin–Keisler order on `ℕ*`. -/
theorem everyFinitePosetEmbeds_of_antichains
    (h : ∀ n : ℕ, ∃ u : Fin n → Ultrafilter ℕ, (∀ i, IsWeakPUltra (u i)) ∧
      ∀ i j, IsRudinKeislerBelow (u i) (u j) → i = j) :
    BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder := by
  classical
  intro P _ _
  obtain ⟨n, ⟨σ⟩⟩ := Finite.exists_equiv_fin P
  obtain ⟨u, hP, hA⟩ := h n
  let down : P → Finset (Fin n) := fun x ↦ Finset.univ.filter fun i ↦ σ.symm i ≤ x
  have hself : ∀ x, σ x ∈ down x := fun x ↦ by simp only [Finset.mem_filter, Finset.mem_univ,
      Equiv.symm_apply_apply, Std.le_refl, and_self, down]
  refine ⟨fun x ↦ ⟨finProd u (down x), finProd_free hP ⟨_, hself x⟩⟩, fun x y ↦ ⟨fun hxy ↦ ?_,
    fun hxy ↦ ?_⟩⟩
  · refine finProd_mono u fun i hi ↦ ?_
    simp only [down, Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
    exact hi.trans hxy
  · have := mem_of_rk_finProd hP hA (rk_trans (rk_finProd u (hself x)) hxy)
    simpa [down] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end
end _Consolidated_003

-- Source: TbeOp0382/Cost.lean
section _Consolidated_004

/-!
# Triangle bounds against all ultrafilters

The first step uses the cofinality of the ultrapower of the natural numbers, as in
Alan Dow's *Two results on special points*, §2. A coloring of pairs in a successor cardinal
and one extra vertex for each possible assignment of bounds to the pairs give thresholds
which cannot be met by any system of bounds on edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Cardinal Filter Function Order Set

/-- A map from a regular well-order to a smaller set has a cofinal fiber. -/
private theorem cofinal_fiber {A I : Type} [LinearOrder A] (h : #I < cof A) (f : A → I) :
    ∃ i, IsCofinal {a | f a = i} := by
  by_contra! hn
  choose b hb using fun i => not_isCofinal_iff.mp (hn i)
  apply h.not_ge
  refine le_trans (cof_le (s := range b) ?_) mk_range_le
  exact fun a => ⟨b (f a), mem_range_self _, (hb (f a) a rfl).le⟩

/-- Color each ordered pair by a member of the given linear order. For any labeling
of vertices, some pair has a color bounding both vertex labels. -/
private theorem pair_bounds (L : Type) [LinearOrder L] [Nonempty L] [NoMaxOrder L] :
    ∃ (A : Type) (g : A → A → L), ∀ d : A → L, ∃ a b, d a ≤ g a b ∧ d b ≤ g a b := by
  classical
  let κ := cof L
  let I := κ.ord.ToType
  let A := (succ κ).ord.ToType
  have hκ : ℵ₀ ≤ κ := aleph0_le_cof
  have hI : #I = κ := mk_ord_toType _
  have hA : #A = succ κ := mk_ord_toType _
  have hreg : cof A = succ κ := (Ordinal.cof_toType _).trans (isRegular_succ hκ).cof_ord
  obtain ⟨S, hS, hcard⟩ := exists_cof_eq L
  obtain ⟨e⟩ := Cardinal.eq.mp (hI.trans hcard.symm)
  let s : I → L := fun i => e i
  have hsmall (i : I) : #(Iic i) < κ :=
    (mk_Iic_lt i (by rw [hI, Ordinal.type_toType]) (hI.symm ▸ hκ)).trans_eq hI
  have hbound (i : I) : ¬ IsCofinal (s '' Iic i) :=
    fun h => (hsmall i).not_ge ((cof_le h).trans mk_image_le)
  choose t ht using fun i => not_isCofinal_iff.mp (hbound i)
  have hemb (b : A) : Nonempty (Iio b ↪ I) := by
    apply (le_def _ _).mp
    rw [hI, ← lt_succ_iff]
    exact (mk_Iio_lt b (by rw [hA, Ordinal.type_toType])).trans_eq hA
  let j (b : A) := (hemb b).some
  let g : A → A → L := fun a b => if h : a < b then t (j b ⟨a, h⟩) else Classical.arbitrary L
  refine ⟨A, g, ?_⟩
  intro d
  have hlabel (a : A) : ∃ i, d a ≤ s i := by
    obtain ⟨y, hy, hdy⟩ := hS (d a)
    obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
    exact ⟨i, by simpa only [s, hi] using hdy⟩
  choose f hf using hlabel
  obtain ⟨i, hi⟩ := cofinal_fiber (by rw [hI, hreg]; exact lt_succ κ) f
  let H := {a | f a = i}
  have hcof : #I < cof H := by rw [cof_eq_of_isCofinal hi, hreg, hI]; exact lt_succ κ
  obtain ⟨u⟩ := (le_def I H).mp (hcof.le.trans (cof_le_cardinalMk H))
  obtain ⟨b, hb⟩ := (not_isCofinal_iff (s := range u)).mp
    (fun h => hcof.not_ge ((cof_le h).trans mk_range_le))
  let v : I → Iio b.val := fun r => ⟨(u r).val, hb (u r) (mem_range_self r)⟩
  have hv : Injective v :=
    fun _ _ h => u.injective (Subtype.ext (congrArg (fun z : Iio b.val => z.val) h))
  have hhigh : ∃ r, i ≤ j b.val (v r) := by
    by_contra! hl
    let w : I → Iic i := fun r => ⟨j b.val (v r), (hl r).le⟩
    have hw : Injective w := fun _ _ h =>
      hv ((j b.val).injective (congrArg Subtype.val h))
    exact (hsmall i).not_ge (hI.ge.trans (mk_le_of_injective hw))
  obtain ⟨r, hr⟩ := hhigh
  have hx : s i ≤ g (u r).val b.val := by
    rw [show g (u r).val b.val = t (j b.val (v r)) from dite_eq_left (v r).property]
    exact (ht _ _ (mem_image_of_mem s hr)).le
  have hconst (a : H) : d a.val ≤ s i :=
    (hf a.val).trans_eq (congrArg s a.property)
  exact ⟨_, _, (hconst (u r)).trans hx, (hconst b).trans hx⟩

private theorem ultrapower_pairs (U : Ultrafilter ℕ) :
    ∃ (A : Type) (g : A → A → ℕ → ℕ), ∀ d : A → ℕ → ℕ, ∃ a b,
      ∀ᶠ n in (U : Filter ℕ), d a n ≤ g a b n ∧ d b n ≤ g a b n := by
  classical
  let L := Germ (U : Filter ℕ) ℕ
  let : LinearOrder L :=
    { (inferInstance : PartialOrder L) with
      le_total := fun x y => Germ.inductionOn₂ x y fun f g =>
        Ultrafilter.eventually_or.mp (Eventually.of_forall fun n => le_total (f n) (g n))
      toDecidableLE := Classical.decRel _
      min := fun a b => if a ≤ b then a else b
      max := fun a b => if a ≤ b then b else a }
  let : NoMaxOrder L := by
    constructor
    intro x
    induction x using Germ.inductionOn with
    | h f =>
      refine ⟨↑(fun n => f n + 1), lt_of_not_ge ?_⟩
      intro h
      obtain ⟨n, hn⟩ := (Germ.coe_le.mp h).exists
      exact (Nat.lt_succ_self (f n)).not_ge hn
  obtain ⟨A, g, hg⟩ := pair_bounds L
  have hrep (x : L) : ∃ f : ℕ → ℕ, (f : L) = x :=
    Germ.inductionOn x fun f => ⟨f, rfl⟩
  choose r hr using hrep
  refine ⟨A, fun a b => r (g a b), fun d => ?_⟩
  obtain ⟨a, b, ha, hb⟩ := hg (fun a => ↑(d a))
  rw [← hr (g a b)] at ha hb
  exact ⟨a, b, (Germ.coe_le.mp ha).and (Germ.coe_le.mp hb)⟩

/-- In one set of vertices prescribe thresholds on triples at all levels. For any
ultrafilter on levels, even a principal one, and any candidate bounds on edges, there
is a triple on which the three bounds are simultaneously too small on a large set. -/
theorem triangle_bounds :
    ∃ (V : Type) (c : V → V → V → ℕ → ℕ),
      ∀ (U : Ultrafilter ℕ) (f : V → V → ℕ → ℕ), ∃ a b d,
        ∀ᶠ n in (U : Filter ℕ), f a b n < c a b d n ∧ f a d n < c a b d n ∧
          f b d n < c a b d n := by
  classical
  choose A g hg using ultrapower_pairs
  let B := Σ U, A U
  let F := B → B → ℕ → ℕ
  let V := B ⊕ (F × F)
  let c : V → V → V → ℕ → ℕ
    | .inl a, .inl b, .inr (r, h), n => max (r a b n) (h a b n) + 1
    | _, _, _, _ => 0
  refine ⟨V, c, fun U f => ?_⟩
  let ι : A U → B := Sigma.mk U
  have hinj : Injective ι := by
    intro a b h
    exact eq_of_heq ((Sigma.mk.inj h).2)
  have : Nonempty (A U) := (hg U (fun _ _ => 0)).nonempty
  let r : F := fun a b => g U (invFun ι a) (invFun ι b)
  let h : F := fun a b => f (.inl a) (.inl b)
  let d : V := .inr (r, h)
  obtain ⟨a, b, hab⟩ := hg U (fun a => f (.inl (ι a)) d)
  refine ⟨.inl (ι a), .inl (ι b), d, ?_⟩
  filter_upwards [hab] with n hn
  have hr : r (ι a) (ι b) n = g U a b n := by
    simp only [r, leftInverse_invFun hinj _]
  have heq : c (.inl (ι a)) (.inl (ι b)) d n = max (g U a b n) (h (ι a) (ι b) n) + 1 :=
    by rw [← hr]
  rw [heq]
  exact ⟨Nat.lt_succ_of_le (le_max_right _ _),
    Nat.lt_succ_of_le (hn.1.trans (le_max_left _ _)),
    Nat.lt_succ_of_le (hn.2.trans (le_max_left _ _))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382

end
end _Consolidated_004

-- Source: TbeOp0382/Labels.lean
section _Consolidated_005

/-!
# Compact spaces of edge labels

An edge takes values in the one-point compactification of the discrete naturals. Any
triangle must have at least one edge reaching its prescribed threshold. Finite patterns
are combined by assigning infinity on cross edges. This gives the countable chain
condition, and no particular edge is forced to take the value infinity on an open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Filter Set Topology Cardinal OpenProblems
open scoped _root_.OnePoint

/-- Finite labels strictly below a threshold. -/
def low (m : ℕ) : Set (OnePoint ℕ) := OnePoint.some '' Iio m

variable {W : Type}

/-- Labels on ordered pairs satisfying the triangle condition. -/
def allowed (c : W → W → W → ℕ) : Set (W × W → OnePoint ℕ) :=
  {x | ∀ i j k, ¬ (x (i, j) ∈ low (c i j k) ∧ x (i, k) ∈ low (c i j k) ∧
    x (j, k) ∈ low (c i j k))}

variable {c : W → W → W → ℕ}

instance : Nonempty (allowed c) :=
  ⟨⟨fun _ => ∞, fun _ _ _ h => OnePoint.infty_notMem_image_coe h.1⟩⟩

instance : CompactSpace (allowed c) := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  have hopen (e : W × W) (m : ℕ) : IsOpen {x : W × W → OnePoint ℕ | x e ∈ low m} :=
    (OnePoint.isOpen_image_coe.mpr (isOpen_discrete (Iio m))).preimage (continuous_apply e)
  let bad (i j k : W) := {x : W × W → OnePoint ℕ | x (i,j) ∈ low (c i j k) ∧
    x (i,k) ∈ low (c i j k) ∧ x (j,k) ∈ low (c i j k)}
  have h : allowed c = ⋂ i, ⋂ j, ⋂ k, (bad i j k)ᶜ := by
    ext x
    simp only [allowed, bad, mem_ofPred_eq, mem_iInter, mem_compl_iff]
  rw [h]
  exact isClosed_iInter fun i => isClosed_iInter fun j => isClosed_iInter fun k =>
    ((hopen (i,j) _).inter ((hopen (i,k) _).inter (hopen (j,k) _))).isClosed_compl

/-- Every open neighborhood is guaranteed by agreement on a finite vertex set.
Otherwise counterexamples would converge pointwise to the given point. -/
private theorem support {O : Set (W × W → OnePoint ℕ)} (hO : IsOpen O)
    {x : W × W → OnePoint ℕ} (hx : x ∈ O) :
    ∃ S : Set W, S.Finite ∧ ∀ y : W × W → OnePoint ℕ,
      (∀ i ∈ S, ∀ j ∈ S, y (i, j) = x (i, j)) → y ∈ O := by
  classical
  by_contra! h
  choose y hy hbad using fun s : Finset W => h s s.finite_toSet
  have ht : Tendsto y atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    rintro ⟨i, j⟩
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_ge_atTop ({i,j} : Finset W)] with s hs
    exact hy s i (hs (by simp)) j (hs (by simp))
  obtain ⟨s, hs⟩ := (ht.eventually (hO.eventually_mem hx)).exists
  exact hbad s hs

/-- Every coordinate can be made finite within a given nonempty open set. -/
theorem finite_label {O : Set (allowed c)} (hO : IsOpen O) {x : allowed c} (hx : x ∈ O)
    (e : W × W) : ∃ y ∈ O, y.val e ≠ ∞ := by
  classical
  obtain ⟨P, hP, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨A, hA, ha⟩ := support hP (show x.val ∈ P from hx)
  let S := insert e.1 (insert e.2 A)
  have hS : S.Finite := (hA.insert _).insert _
  let z (p : W × W) : OnePoint ℕ :=
    if p.1 ∈ S ∧ p.2 ∈ S then x.val p else ∞
  have hz : z ∈ P := by
    apply ha
    intro i hi j hj
    exact ite_eq_left ⟨by simp [S, hi], by simp [S, hj]⟩
  let y (n : ℕ) (p : W × W) : OnePoint ℕ :=
    if p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞ then ↑n else z p
  have ht : Tendsto y atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro p
    by_cases h : p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞
    · simp only [y, z, h.1, h.2.1, h.2.2, and_self, ite_true]
      rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    · simp only [y, ite_eq_right h]
      exact tendsto_const_nhds
  have hc : ∀ᶠ n in atTop, ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, c i j k ≤ n :=
    hS.eventually_all.mpr fun i _ => hS.eventually_all.mpr fun j _ =>
      hS.eventually_all.mpr fun k _ => eventually_ge_atTop (c i j k)
  obtain ⟨n, hn, hmem⟩ := (hc.and (ht.eventually (hP.eventually_mem hz))).exists
  have hlow {p : W × W} {m : ℕ} (h : y n p ∈ low m) :
      p.1 ∈ S ∧ p.2 ∈ S ∧ (m ≤ n → x.val p ∈ low m) := by
    by_cases hp : p.1 ∈ S ∧ p.2 ∈ S
    · refine ⟨hp.1, hp.2, fun hm => ?_⟩
      by_cases hinf : x.val p = ∞
      · simp only [y, ite_eq_left (show p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞ from
          ⟨hp.1, hp.2, hinf⟩)] at h
        obtain ⟨r, hr, heq⟩ := h
        exact False.elim (hm.not_gt (OnePoint.coe_injective heq ▸ (show r < m from hr)))
      · simpa only [y, hinf, and_false, ite_false, z, ite_eq_left hp] using h
    · have heq : y n p = ∞ := by
        simp only [y, z, ite_eq_right hp, ite_eq_right (show ¬ (p.1 ∈ S ∧ p.2 ∈ S ∧ x.val p = ∞)
          from fun h => hp ⟨h.1, h.2.1⟩)]
      rw [heq] at h
      exact False.elim (OnePoint.infty_notMem_image_coe h)
  have hy : y n ∈ allowed c := by
    intro i j k h
    obtain ⟨hi, hj, hij⟩ := hlow h.1
    obtain ⟨_, hk, hik⟩ := hlow h.2.1
    have hle := hn i hi j hj k hk
    exact x.property i j k ⟨hij hle, hik hle, (hlow h.2.2).2.2 hle⟩
  refine ⟨⟨y n, hy⟩, hmem, ?_⟩
  change y n e ≠ ∞
  by_cases he : x.val e = ∞ <;> simp [S, y, z, he]

/-- Amalgamate two records agreeing on their common vertices. Any triple supported
edge-by-edge by the two records lies wholly in one of them. -/
private theorem merge (A B : Set W) (x y : allowed c)
    (h : ∀ i ∈ A ∩ B, ∀ j ∈ A ∩ B, x.val (i, j) = y.val (i, j)) :
    ∃ z : allowed c, (∀ i ∈ A, ∀ j ∈ A, z.val (i, j) = x.val (i, j)) ∧
      (∀ i ∈ B, ∀ j ∈ B, z.val (i, j) = y.val (i, j)) := by
  classical
  let z (e : W × W) :=
    if e.1 ∈ A ∧ e.2 ∈ A then x.val e else
    if e.1 ∈ B ∧ e.2 ∈ B then y.val e else ∞
  have ha (i) (hi : i ∈ A) (j) (hj : j ∈ A) : z (i, j) = x.val (i, j) :=
    ite_eq_left ⟨hi, hj⟩
  have hb (i) (hi : i ∈ B) (j) (hj : j ∈ B) : z (i, j) = y.val (i, j) := by
    by_cases hp : i ∈ A ∧ j ∈ A
    · exact (ha i hp.1 j hp.2).trans (h i ⟨hp.1, hi⟩ j ⟨hp.2, hj⟩)
    · simp only [z, ite_eq_right hp, ite_eq_left (And.intro hi hj)]
  have hc {i j : W} {m : ℕ} (hl : z (i,j) ∈ low m) :
      (i ∈ A ∧ j ∈ A) ∨ (i ∈ B ∧ j ∈ B) := by
    by_contra! hn
    have he : z (i,j) = ∞ := by
      simp only [z, ite_eq_right (not_and.mpr hn.1), ite_eq_right (not_and.mpr hn.2)]
    rw [he] at hl
    exact OnePoint.infty_notMem_image_coe hl
  refine ⟨⟨z, ?_⟩, ha, hb⟩
  intro i j k hl
  have ht : (i ∈ A ∧ j ∈ A ∧ k ∈ A) ∨ (i ∈ B ∧ j ∈ B ∧ k ∈ B) := by
    have h₁ := hc hl.1
    have h₂ := hc hl.2.1
    have h₃ := hc hl.2.2
    tauto
  rcases ht with ⟨hi, hj, hk⟩ | ⟨hi, hj, hk⟩
  · rw [ha i hi j hj, ha i hi k hk, ha j hj k hk] at hl
    exact x.property i j k hl
  · rw [hb i hi j hj, hb i hi k hk, hb j hj k hk] at hl
    exact y.property i j k hl

/-- Add the family index as a tag to handle repeated supports before using the
Δ-system lemma. The level and all root labels, including infinity, form a countable
set of records. -/
private theorem compatible {I : Type} (hI : ¬ Countable I) (n : I → ℕ)
    (x : I → allowed c) (S : I → Set W) (hS : ∀ i, (S i).Finite) :
    ∃ i j, i ≠ j ∧ n i = n j ∧
      ∀ a ∈ S i ∩ S j, ∀ b ∈ S i ∩ S j, (x i).val (a, b) = (x j).val (a, b) := by
  classical
  let T (i : I) : Set (W ⊕ I) := insert (.inr i) (Sum.inl '' S i)
  have hT : Function.Injective T := by
    intro i j hij
    have hm : Sum.inr i ∈ T j := hij ▸ (mem_insert _ _ : Sum.inr i ∈ T i)
    simpa [T] using hm
  have hlarge : ¬(range T).Countable := by
    intro h
    have : Countable (range T) := h.to_subtype
    exact hI (hT.codRestrict (fun i => mem_range_self i)).countable
  have hfin : ∀ t ∈ range T, t.Finite := by
    rintro _ ⟨i, rfl⟩
    exact ((hS i).image _).insert _
  obtain ⟨C, hC, hunc, R, hR, hpair⟩ :=
    SetTheory.exists_uncountable_delta_system (range T) hfin hlarge
  choose u hu using fun t : C => hC t.property
  let D : Set W := Sum.inl ⁻¹' R
  have : Finite D := (hR.preimage Sum.inl_injective.injOn).to_subtype
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  let f (t : C) := (n (u t), fun a b : D => (x (u t)).val (a.val, b.val))
  have hbad : ¬ Function.Injective f :=
    fun hinj => hunc (countable_coe_iff.mp hinj.countable)
  unfold Function.Injective at hbad
  push Not at hbad
  obtain ⟨s, t, heq, hne⟩ := hbad
  have hp : T (u s) ∩ T (u t) = R := by
    rw [hu s, hu t]
    exact hpair _ s.property _ t.property (fun he => hne (Subtype.ext he))
  have hsub : S (u s) ∩ S (u t) ⊆ D := by
    intro a ha
    change Sum.inl a ∈ R
    rw [← hp]
    exact ⟨mem_insert_of_mem _ (mem_image_of_mem _ ha.1),
      mem_insert_of_mem _ (mem_image_of_mem _ ha.2)⟩
  refine ⟨u s, u t, fun he => hne (Subtype.ext ?_), congrArg Prod.fst heq, ?_⟩
  · rw [← hu s, ← hu t, he]
  · intro a ha b hb
    exact congrFun (congrFun (congrArg Prod.snd heq) ⟨a, hsub ha⟩) ⟨b, hsub hb⟩

/-- Countable cellularity of the sum of countably many copies of the label space. -/
theorem cellularity (c : W → W → W → ℕ) : topCellularity (ℕ × allowed c) ≤ ℵ₀ := by
  classical
  apply csSup_le'
  rintro _ ⟨F, hF, hdisj, rfl⟩
  apply mk_le_aleph0_iff.mpr
  by_contra h
  have hpoint (U : F) : ∃ n x, (n, x) ∈ U.val := by
    obtain ⟨⟨n,x⟩, hx⟩ := (hF _ U.property).2
    exact ⟨n, x, hx⟩
  choose n x hx using hpoint
  have hs (U : F) : ∃ S : Set W, S.Finite ∧ ∀ y : allowed c,
      (∀ i ∈ S, ∀ j ∈ S, y.val (i,j) = (x U).val (i,j)) → (n U, y) ∈ U.val := by
    have ho : IsOpen {y : allowed c | (n U, y) ∈ U.val} :=
      (hF _ U.property).1.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨O, hO, heq⟩ := isOpen_induced_iff.mp ho
    have hm : x U ∈ Subtype.val ⁻¹' O := by rw [heq]; exact hx U
    obtain ⟨S, hS, h⟩ := support hO (show (x U).val ∈ O from hm)
    refine ⟨S, hS, fun y hy => ?_⟩
    have hy' : y ∈ Subtype.val ⁻¹' O := h y.val hy
    rw [heq] at hy'
    exact hy'
  choose S hS hs' using hs
  obtain ⟨U, V, hne, hn, hroot⟩ := compatible h n x S hS
  obtain ⟨z, hz, hz'⟩ := merge (S U) (S V) (x U) (x V) hroot
  apply hne
  apply Subtype.ext
  apply pairwiseDisjoint_iff.mp hdisj U.property V.property
  exact ⟨(n U, z), hs' U z hz, by rw [hn]; exact hs' V z hz'⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382

end
end _Consolidated_005

-- Source: TbeOp0276.lean
section _Consolidated_006

/-!
# TBE-OP-0276: every finite partial order embeds in the Rudin–Keisler order

Hart and van Mill (Open problems on `βω`, Problem 61) ask whether every finite partially ordered
set embeds in the Rudin–Keisler order on the free ultrafilters on `ℕ`. N. L. Poliakov and
D. I. Saveliev, *On embedding of partially ordered sets in (βω, ≤RK)*, arXiv:2511.19354 (an
unrefereed preprint; version 4 was read), answer yes in ZFC (Theorem 3 with Lemma 4); they recall
that the answer was known under the continuum hypothesis, from work of Blass, even for countable
partial orders. If `u₀, …, uₙ₋₁` are weak P-points that are pairwise Rudin–Keisler incomparable,
the Fubini products over the lower sets of an `n`-element partial order give an embedding,
because a weak P-point below a Fubini product lies below one of its factors (their Theorem 2).

The paper takes the incomparable weak P-points from a theorem of Simon (not read). We prove the
finite case needed here ourselves (`Antichain`, `Incomparable`): a simultaneous version of
Kunen's linked-family construction of OK ultrafilters (`MultiRecursion`), reusing the library's
formalisation of that construction, yields `n` OK ultrafilters none of which is an image of
another, and OK ultrafilters are weak P-points. The product argument is in `Tensor`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

/-- Every finite partial order embeds in the Rudin–Keisler order on the free ultrafilters on `ℕ`
(Poliakov–Saveliev, answering Hart–van Mill, Problem 61). -/
theorem proved : BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder :=
  everyFinitePosetEmbeds_of_antichains exists_weakP_rk_antichain

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end
end _Consolidated_006
