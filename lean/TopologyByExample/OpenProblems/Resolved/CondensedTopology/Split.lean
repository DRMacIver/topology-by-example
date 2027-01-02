/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitCube
public import TopologyByExample.OpenProblems.CondensedTopology.Cardinals
import TopologyByExample.Spaces.UpperVietorisFinite
import Mathlib.Data.Rat.Encodable

/-!
# Open splitting and the minimum weight of compacta without convergent sequences

The tower with the stated restriction at cuts gives the lower bound on the
weight. For the upper bound on open splitting each stage needs to split just
the sequences coded at that stage. These are conditional results for TBE-OP-11791.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.OpenSplit

open Sapirovskii CompactaAndHomogeneity

variable {ι : Type} [LinearOrder ι]

/-- A subset of the integers recording the lower rational cuts of a sequence. -/
def realCode (f : ℕ → ℝ) : Set ℕ :=
  {k | ∃ (n : ℕ) (q : ℚ), k = Nat.pair n (Encodable.encode q) ∧ (q : ℝ) < f n}

private theorem mem_code {f : ℕ → ℝ} {n : ℕ} {q : ℚ} :
    Nat.pair n (Encodable.encode q) ∈ realCode f ↔ (q : ℝ) < f n := by
  refine ⟨?_, fun h ↦ ⟨n, q, rfl, h⟩⟩
  rintro ⟨m, r, h, hr⟩
  have he := congrArg Nat.unpair h
  rw [Nat.unpair_pair, Nat.unpair_pair, Prod.mk.injEq] at he
  rwa [he.1, Encodable.encode_injective he.2]

/-- The code uniquely determines the sequence. -/
theorem realCode_injective : Injective realCode := by
  have le {f g : ℕ → ℝ} (h : realCode f = realCode g) (n : ℕ) : f n ≤ g n := by
    by_contra! hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hlt
    exact hq.not_ge (mem_code.1 (h ▸ mem_code.2 hq') : (q : ℝ) < g n).le
  exact fun _ _ h ↦ funext fun n ↦ le_antisymm (le h n) (le h.symm n)

/-- Each stage has countably many open sets splitting all infinite sequences
whose codes occur in that stage. -/
def StageSplit (T : Tower ι) : Prop :=
  ∀ i, ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧
    ∀ f : ℕ → ℝ, Injective f → realCode f ∈ T.old i →
      ∃ n, (range f ∩ U n).Infinite ∧ (range f \ U n).Infinite

/-- Capture of individual codes suffices for the global family. -/
theorem StageSplit.family {T : Tower ι} (hs : StageSplit T) (hi : IsRegularIndex ι) :
    ∃ B : Set (Set ℝ), IsOpenSplittingFamily B ∧ #B ≤ #ι := by
  choose U ho hu using hs
  let u : ι × ℕ → Set ℝ := fun p ↦ U p.1 p.2
  refine ⟨range u, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨i, n⟩, rfl⟩
    exact ho i n
  · intro A ha
    let f : ℕ → ℝ := fun n ↦ (ha.natEmbedding A n).val
    have hf : Injective f := Subtype.val_injective.comp (ha.natEmbedding A).injective
    have hsub : range f ⊆ A := by
      rintro _ ⟨n, rfl⟩
      exact (ha.natEmbedding A n).property
    obtain ⟨i, h⟩ := T.capture (realCode f)
    obtain ⟨n, h1, h2⟩ := hu i f hf h
    exact ⟨U i n, ⟨(i, n), rfl⟩, h1.mono (inter_subset_inter_left _ hsub),
      h2.mono (sdiff_subset_sdiff_left hsub)⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' le_rfl hi.aleph0_lt.le).trans_eq (mul_eq_self hi.aleph0_lt.le)

/-- Traces of a smaller open splitting family would all be decided by
a single infinite tower set. Openness plays no role in this lower bound. -/
theorem Tower.le_family (T : Tower ι) (hi : IsRegularIndex ι)
    {B : Set (Set ℝ)} (hb : IsOpenSplittingFamily B) : #ι ≤ #B := by
  by_contra! hsmall
  let e : ℕ → ℝ := fun n ↦ n
  choose b h using fun V : B ↦ T.decides (e ⁻¹' V.val)
  obtain ⟨j, hj⟩ := hi.exists_gt_range hsmall b
  obtain ⟨V, hv, h1, h2⟩ := hb.2 (e '' T.S j)
    ((T.infinite j).image (show Injective e from Nat.cast_injective).injOn)
  have freq (A : Set ℝ) (ha : (e '' T.S j ∩ A).Infinite) :
      ∃ᶠ n in tailFilter (T.S j), e n ∈ A := by
    apply frequently_inf_principal.2
    apply Nat.frequently_atTop_iff_infinite.2
    apply Infinite.of_image e
    refine ha.mono ?_
    rintro _ ⟨⟨n, hn, rfl⟩, hmem⟩
    exact ⟨n, ⟨hn, hmem⟩, rfl⟩
  rcases h ⟨V, hv⟩ with hV | hV
  · exact (freq Vᶜ h2) ((eventually_mem_set.2 (hV j (hj _).le)).mono
      fun _ hn hv' ↦ hv' hn)
  exact freq V h1 (hV j (hj _).le)

/-- The open splitting number is exactly the length of a tower with
stagewise open splitting. -/
theorem StageSplit.eq {T : Tower ι} (hs : StageSplit T) (hi : IsRegularIndex ι) :
    openSplittingNumber = #ι := by
  obtain ⟨B, hb, hcard⟩ := hs.family hi
  have hn : {κ | ∃ C : Set (Set ℝ), IsOpenSplittingFamily C ∧ #C = κ}.Nonempty :=
    ⟨_, B, hb, rfl⟩
  refine le_antisymm (le_trans (b := #B) ?_ hcard) ?_
  · exact csInf_le' ⟨B, hb, rfl⟩
  obtain ⟨C, hc, he⟩ := csInf_mem hn
  exact (T.le_family hi hc).trans_eq he

/-- The collection of admissible weights is nonempty, with a witness at
weight at most the continuum. -/
theorem minWeight_le_continuum : minNoConvSeqWeight ≤ 𝔠 := by
  have : Infinite (Ultrafilter ℕ) :=
    Infinite.of_injective (pure : ℕ → Ultrafilter ℕ) Ultrafilter.pure_injective
  calc
    minNoConvSeqWeight ≤ topWeight (Ultrafilter ℕ) := csInf_le' ⟨Ultrafilter ℕ, inferInstance,
      inferInstance, inferInstance, this,
      UpperVietorisFinite.not_hasNontrivialConvergentSequence_betaNat, rfl⟩
    _ ≤ #(ultrafilterBasis ℕ) := Nyikos.topWeight_le ultrafilterBasis_is_basis
    _ ≤ #(Set ℕ) := mk_range_le
    _ = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]

variable [WellFoundedLT ι] {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)]
  [∀ n, WellFoundedLT (Λ n)]

/-- The minimum weight of a compactum without convergent sequences strictly
exceeds the length of the tower under the product bound. -/
theorem Tower.lt_minWeight (T : Tower ι) (hi : IsRegularIndex ι) (P : ProductBound (#ι) Λ) :
    #ι < minNoConvSeqWeight := by
  have : Infinite (Ultrafilter ℕ) :=
    Infinite.of_injective (pure : ℕ → Ultrafilter ℕ) Ultrafilter.pure_injective
  have h : {κ | ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      Infinite X ∧ ¬ HasNontrivialConvergentSequence X ∧ topWeight X = κ}.Nonempty :=
    ⟨_, Ultrafilter ℕ, inferInstance, inferInstance, inferInstance, this,
      UpperVietorisFinite.not_hasNontrivialConvergentSequence_betaNat, rfl⟩
  obtain ⟨X, _, _, _, _, hn, he⟩ := csInf_mem h
  exact lt_of_not_ge fun hw ↦ hn (T.hasSequence hi P (he.trans_le hw))

/-- The conditional implication for the exact positive side of TBE-OP-11791. -/
theorem of_tower (T : Tower ι) (hi : IsRegularIndex ι) (P : ProductBound (#ι) Λ)
    (hs : StageSplit T) : OpenSplittingLtMinNoConvSeqWeight :=
  (hs.eq hi).trans_lt (T.lt_minWeight hi P)

end TopologyByExample.OpenProblems.CondensedTopology.OpenSplit
