/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import all TopologyByExample.OpenProblems.Resolved.SparseUltrafilter

/-!
# Separating finite-to-one images of free ultrafilters

Under `𝔱 = 𝔠`, an enumeration of the maps on the naturals gives a descending chain
of infinite sets that separates any free ultrafilter extending it from a fixed
ultrafilter. In particular the antecedent of the implications in TBE-OP-0723 and
TBE-OP-0942 fails under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.NearCoherenceTower

open PorterWoodsMonkSetTheory SparseUltrafilter

private def Separates (U : Ultrafilter ℕ) (f : ℕ → ℕ) (T : Set ℕ) : Prop :=
  (∀ n, (f ⁻¹' {n}).Finite) → ∃ A : Set ℕ, f ⁻¹' A ∉ U ∧ T ⊆ f ⁻¹' A

private theorem thinAway (U : Ultrafilter ℕ) (f : ℕ → ℕ) {S : Set ℕ} (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ (S \ T).Infinite ∧ Separates U f T := by
  by_cases hf : ∀ n, (f ⁻¹' {n}).Finite
  · have hi : (f '' S).Infinite := by
      intro h
      apply hs
      refine (h.biUnion fun n _ => hf n).subset fun x hx => ?_
      exact mem_iUnion₂.mpr ⟨f x, mem_image_of_mem f hx, rfl⟩
    obtain ⟨A, hA, h₁, h₂⟩ := exists_infinite_subset_infinite_sdiff hi
    have hleft : (S ∩ f ⁻¹' A).Infinite := by
      intro h
      apply h₁
      exact (h.image f).subset fun y hy => by
        obtain ⟨x, hx, rfl⟩ := hA hy
        exact ⟨x, ⟨hx, hy⟩, rfl⟩
    have hright : (S \ f ⁻¹' A).Infinite := by
      intro h
      apply h₂
      refine (h.image f).subset ?_
      rintro _ ⟨⟨x, hx, rfl⟩, hy⟩
      exact ⟨x, ⟨hx, hy⟩, rfl⟩
    by_cases hu : f ⁻¹' A ∈ U
    · refine ⟨_, sdiff_subset, hright, hleft.mono ?_, fun _ =>
        ⟨Aᶜ, ?_, fun _ hx => hx.2⟩⟩
      · exact fun _ hx => ⟨hx.1, fun h => h.2 hx.2⟩
      exact fun h => (Ultrafilter.compl_mem_iff_notMem.mp h) hu
    refine ⟨S ∩ f ⁻¹' A, inter_subset_left, hleft, hright.mono ?_,
      fun _ => ⟨A, hu, inter_subset_right⟩⟩
    exact fun _ hx => ⟨hx.1, fun h => hx.2 h.2⟩
  obtain ⟨T, ht, hi, hd⟩ := exists_infinite_subset_infinite_sdiff hs
  exact ⟨T, ht, hi, hd, fun h => (hf h).elim⟩

private theorem extendAway {ι : Type} [LinearOrder ι] [WellFoundedLT ι] (hι : #ι < towerNumber)
    (U : Ultrafilter ℕ) (f : ℕ → ℕ) (A : ι → Set ℕ) (ha : Descending A) :
    ∃ T : Set ℕ, T.Infinite ∧ Separates U f T ∧ ∀ i, T ⊆* A i ∧ (A i \ T).Infinite := by
  have hp : ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* A i := by
    by_contra! hn
    apply hι.not_ge
    refine towerNumber_le_mk (T := A) ⟨ha.1, ?_, fun i j h => (ha.2 i j h).2, hn⟩
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact .rfl
    exact (ha.2 i j h).1
  obtain ⟨S, hs, hsub⟩ := hp
  obtain ⟨T, ht, hi, hd, hsep⟩ := thinAway U f hs
  exact ⟨T, hi, hsep, fun i =>
    ⟨AlmostSubset.subset_trans ht (hsub i), (hsub i).infinite_sdiff hd⟩⟩

/-- Near coherence fails whenever `𝔱 = 𝔠`. -/
public theorem not_ncf (h : towerNumber = 𝔠) : ¬ NCFProp := by
  classical
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  have hI : #I = 𝔠 := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (I ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by
    rw [hI, ← power_def ℕ ℕ, mk_nat, aleph0_power_aleph0])
  have : Nonempty I := ⟨e.symm id⟩
  let U : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hsmall (i : I) : #(Iio i) < towerNumber := by
    exact (mk_Iio_lt i (by rw [hI, Ordinal.type_toType])).trans_le (hI.trans h.symm).le
  choose! g hg hsep hdec using fun i (s : Iio i → Set ℕ) (hs : Descending s) =>
    extendAway (hsmall i) U (e i) s hs
  let A : I → Set ℕ := wellFounded_lt.fix fun i rec => g i fun j => rec j.val j.property
  have spec (i : I) : (A i).Infinite ∧ Separates U (e i) (A i) ∧
      ∀ j < i, A i ⊆* A j ∧ (A j \ A i).Infinite := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      have hs : Descending (fun j : Iio i => A j.val) :=
        ⟨fun j => (ih _ j.property).1, fun j k hjk => (ih _ k.property).2.2 _ hjk⟩
      have he : A i = g i (fun j => A j.val) := WellFounded.fix_eq _ _ _
      rw [he]
      exact ⟨hg i _ hs, hsep i _ hs, fun j hj => hdec i _ hs ⟨j, hj⟩⟩
  have ha : Descending A := ⟨fun i => (spec i).1, fun i j hij => (spec j).2.2 i hij⟩
  obtain ⟨V, hv, hm⟩ := free_extension ha
  intro hn
  obtain ⟨f, hf, heq⟩ := hn U V (Ultrafilter.of_le _) hv
  obtain ⟨i, rfl⟩ := e.surjective f
  obtain ⟨B, hb, hsub⟩ := (spec i).2.1 hf
  exact hb ((heq B).mpr (mem_of_superset (hm i) hsub))

/-- TBE-OP-0723 holds under CH because near coherence fails there. -/
public theorem dichotomy_of_ch (h : CHProp) :
    NearCoherenceOfFiltersImpliesFilterDichotomy :=
  fun hn => (not_ncf ((towerNumber_eq_aleph_one_of_ch h).trans h.symm) hn).elim

/-- TBE-OP-0942 holds under CH because near coherence fails there. -/
public theorem groupwise_of_ch (h : CHProp) :
    NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity :=
  fun hn => (not_ncf ((towerNumber_eq_aleph_one_of_ch h).trans h.symm) hn).elim

end TopologyByExample.OpenProblems.Resolved.NearCoherenceTower
