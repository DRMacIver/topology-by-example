/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import TopologyByExample.Theorems.TinyBundle067

/-!
# Closing off first-countable spaces under countable operations

In a first-countable Hausdorff space we close a set under sequence limits
and a prescribed operation. Starting with a point, the resulting closed
set has at most continuum many points.

* For Dow's problem we adjoin witnesses outside countable unions of basic
  neighbourhoods. Initial compactness at the continuum makes the resulting
  closed set compact, so it must be the whole space.
* For Nyikos's two manifold questions we include a chart about every point
  we have already reached. The resulting set is also open. Connectedness
  gives the cardinal bound, hence also the weight bound, in ZFC.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.SmallClosedSets

open Set Filter Topology TopologicalSpace Cardinal Opit1SetTheoretic

variable {X : Type} [TopologicalSpace X]

/-- Add sequence limits to the operations of the countable-arity closing-off lemma. -/
private theorem close_under [T2Space X] [FirstCountableTopology X]
    (x : X) (F : (ℕ → X) → Set X) (hF : ∀ s, #(F s) ≤ 𝔠) :
    ∃ H : Set X, x ∈ H ∧ IsClosed H ∧ #H ≤ 𝔠 ∧
      ∀ s : ℕ → X, (∀ n, s n ∈ H) → F s ⊆ H := by
  have : Nonempty X := ⟨x⟩
  let G (s : ℕ → X) := insert (limUnder atTop s) (F s)
  have hG (s : ℕ → X) : #(G s) ≤ 𝔠 :=
    mk_insert_le.trans ((add_le_add (hF s) le_rfl).trans_eq (add_one_eq aleph0_le_continuum))
  obtain ⟨H, hx, hc, h⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 G hG x
  refine ⟨H, hx, IsSeqClosed.isClosed ?_, hc, fun s hs ↦ (subset_insert _ _).trans (h s hs)⟩
  intro s p hs hp
  exact hp.limUnder_eq ▸ h s hs (mem_insert _ _)

/-- Every closed set of size at most the continuum is compact if open covers of
that size admit finite subcovers. -/
private theorem compact_small
    (h : ∀ B : Set (Set X), #B ≤ 𝔠 → (∀ U ∈ B, IsOpen U) → ⋃₀ B = Set.univ →
      ∃ D ⊆ B, D.Finite ∧ ⋃₀ D = Set.univ)
    {H : Set X} (hH : IsClosed H) (hc : #H ≤ 𝔠) : IsCompact H := by
  classical
  refine isCompact_of_finite_subcover ?_
  intro ι U ho hu
  choose i hi using fun x : H ↦ mem_iUnion.mp (hu x.property)
  let B := insert Hᶜ (range (U ∘ i))
  have hb : #B ≤ 𝔠 := mk_insert_le.trans
    ((add_le_add (mk_range_le.trans hc) le_rfl).trans_eq (add_one_eq aleph0_le_continuum))
  have hop : ∀ V ∈ B, IsOpen V := by
    rintro _ (rfl | ⟨x, rfl⟩)
    · exact hH.isOpen_compl
    · exact ho _
  have hcov : ⋃₀ B = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ H
    · exact mem_sUnion.mpr ⟨U (i ⟨x, hx⟩),
        mem_insert_of_mem _ ⟨⟨x, hx⟩, rfl⟩, hi ⟨x, hx⟩⟩
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, hx⟩
  obtain ⟨D, hd, hfin, hD⟩ := h B hb hop hcov
  let E := D ∩ range U
  have : Fintype E := (hfin.subset (inter_subset_left (t := range U))).fintype
  choose j hj using fun V : E ↦ V.property.2
  refine ⟨Finset.univ.image j, fun x hx ↦ ?_⟩
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp (show x ∈ ⋃₀ D by rw [hD]; trivial)
  have hVU : V ∈ range U := by
    rcases hd hV with rfl | ⟨y, rfl⟩
    · exact (hxV hx).elim
    · exact mem_range_self (i y)
  let W : E := ⟨V, hV, hVU⟩
  refine mem_iUnion₂.mpr ⟨j W, Finset.mem_image_of_mem j (Finset.mem_univ _), ?_⟩
  rw [hj]
  exact hxV

/-- Dow's CH obstruction in its cardinal form. -/
private theorem compact_of_initialContinuum [T2Space X] [FirstCountableTopology X]
    (h : ∀ B : Set (Set X), #B ≤ 𝔠 → (∀ U ∈ B, IsOpen U) → ⋃₀ B = Set.univ →
      ∃ D ⊆ B, D.Finite ∧ ⋃₀ D = Set.univ) : CompactSpace X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl => infer_instance
  | inr hn =>
    obtain ⟨x₀⟩ := hn
    choose U ho hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
    let V (s : ℕ → X) (i : ℕ → ℕ) := ⋃ n, U (s n) (i n)
    let out (s : ℕ → X) (i : ℕ → ℕ) :=
      if he : (V s i)ᶜ.Nonempty then he.choose else x₀
    have hout (s : ℕ → X) : #(range (out s)) ≤ 𝔠 := by
      refine mk_range_le.trans_eq ?_
      rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
    obtain ⟨H, hx, hclosed, hsize, hkeep⟩ :=
      close_under x₀ (fun s ↦ range (out s)) hout
    have hc := compact_small h hclosed hsize
    suffices H = Set.univ by exact ⟨this ▸ hc⟩
    refine eq_univ_of_forall fun y ↦ ?_
    by_contra hy
    have hsep (x : H) : ∃ i, U x.val i ⊆ ({y} : Set X)ᶜ :=
      (hb x.val).mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
        (show x.val ≠ y from fun he ↦ hy (he ▸ x.property)))
    choose j hj using hsep
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun x : H ↦ U x.val (j x))
      (fun x ↦ (ho _ _).2)
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (ho _ _).1⟩)
    obtain ⟨a, ha, _⟩ := mem_iUnion₂.mp (ht hx)
    have : Nonempty (↥t) := ⟨⟨a, ha⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (↥t)
    let s (n : ℕ) : X := (e n).val.val
    let i (n : ℕ) := j (e n).val
    have hyV : y ∉ V s i := fun hmem ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
      exact hj (e n).val hn rfl
    have houtH : out s i ∈ H := hkeep s (fun n ↦ (e n).val.property) (mem_range_self i)
    have houtV : out s i ∉ V s i := by
      have hne : (V s i)ᶜ.Nonempty := ⟨y, hyV⟩
      simpa only [out, dite_eq_left hne, mem_compl_iff] using hne.choose_spec
    obtain ⟨z, hz, hmem⟩ := mem_iUnion₂.mp (ht houtH)
    obtain ⟨n, hn⟩ := he ⟨z, hz⟩
    exact houtV (mem_iUnion.mpr ⟨n, by simpa only [s, i, hn] using hmem⟩)

/-- TBE-OP-0126 has no witness under CH. -/
public theorem no_dow_example (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ VaughanDowFirstCountableInitiallyAlephOneCompactNoncompact := by
  rintro ⟨X, t, hT, hF, hn, h⟩
  exact hn (compact_of_initialContinuum fun B hb ↦ h B (hb.trans_eq ch))

/-- The weight bound for a connected Hausdorff manifold needs no covering condition. -/
private theorem manifold_weight [T2Space X] [ConnectedSpace X] {n : ℕ}
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) :
    topWeight X ≤ 𝔠 := by
  choose U ho hx he using h
  have : FirstCountableTopology X := by
    constructor
    intro x
    have : FirstCountableTopology (U x) := (he x).some.isEmbedding.firstCountableTopology
    rw [← map_nhds_subtypeVal_eq_nhds (hx x) ((ho x).mem_nhds (hx x))]
    infer_instance
  have hu (x : X) : #(U x) ≤ 𝔠 := by
    rw [Cardinal.mk_congr (he x).some.toEquiv, mk_arrow, lift_id, lift_id, mk_real]
    exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨H, hxH, hc, hsize, hU⟩ :=
    close_under x (fun s ↦ U (s 0)) (fun s ↦ hu _)
  have hop : IsOpen H := isOpen_iff_mem_nhds.mpr fun z hz ↦
    mem_of_superset ((ho z).mem_nhds (hx z)) (hU (fun _ ↦ z) (fun _ ↦ hz))
  have heq := IsClopen.eq_univ ⟨hc, hop⟩ ⟨x, hxH⟩
  rw [heq, mk_univ] at hsize
  obtain ⟨B, hB, hb⟩ := (firstCountable_cardAtMostContinuum_weightAtMostContinuum hsize).out
  exact (csInf_le' (s := {κ : Cardinal | ∃ b : Set (Set X), IsTopologicalBasis b ∧ #b = κ})
    ⟨B, hB, rfl⟩).trans hb

/-- TBE-OP-0529 has no witness under CH. -/
public theorem no_countablyCompact_manifold (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ NyikosManifoldCountablyCompactWeightGtAlephOne := by
  rintro ⟨n, X, t, hT, hc, _, hw, h⟩
  exact hw.not_ge ((manifold_weight h).trans_eq ch)

/-- TBE-OP-0736 has no witness under CH. -/
public theorem no_pseudocompact_manifold (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ NyikosPseudocompactManifoldWeightGtAlephOne := by
  rintro ⟨n, X, t, hT, hc, _, hw, h⟩
  exact hw.not_ge ((manifold_weight h).trans_eq ch)

assert_standard_axioms no_dow_example
assert_standard_axioms no_countablyCompact_manifold
assert_standard_axioms no_pseudocompact_manifold

end TopologyByExample.OpenProblems.Resolved.SmallClosedSets
