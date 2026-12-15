/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Spaces.OmegaOne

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
        have hcov : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) = sᶜ := by ext x; simp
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
      have hs_eq : (s : ℝ) = (Nat.sqrt n : ℝ) + 1 := by simp [s]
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
            · refine ⟨β₂, ?_, by simp⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (ih β₂.val β₂.property).2 β₁.val hlt
              · rw [hEq]; simp
            · refine ⟨β₁, by simp, ?_⟩
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact (ih β₁.val β₁.property).2 β₂.val hlt
              · rw [hEq]; simp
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
          · rw [hEq]; simp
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
        · refine ⟨β₂, ?_, by simp⟩
          rcases lt_or_eq_of_le hle with hlt | hEq
          · exact (hseq_ok β₂.val).2 β₁.val hlt
          · rw [hEq]; simp
        · refine ⟨β₁, by simp, ?_⟩
          rcases lt_or_eq_of_le hle with hlt | hEq
          · exact (hseq_ok β₁.val).2 β₂.val hlt
          · rw [hEq]; simp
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
    | nil => simp at hs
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
        | nil => simp at hs
        | cons b t =>
          have ht : t.length = k := by simpa using hs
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
    simpa [Rat.dist_eq, Real.dist_eq] using Metric.mem_ball.mp hy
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
      | nil => simp at hs
      | cons b₁ s₁ =>
        cases t with
        | nil => simp at ht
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
      have hslen : s.length = n := by simp [s, k]; omega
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
      | nil => simp at hslen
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
    | nil => simp at htlen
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
      have heqt : t = false :: s' := by simp [t, s', List.replicate_succ]
      have hs'len : m ≤ s'.length := by simp [s']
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
    | zero => simp [εSeq, recSt]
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
        simpa [Rat.dist_eq, Real.dist_eq] using this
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
        simpa [Rat.dist_eq, Real.dist_eq] using Metric.mem_ball.mp hy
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
        exact ⟨⟨u, hu⟩, by simp [fsU]⟩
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
