/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Timing
public import TopologyByExample.Theorems.AlphaTriple.Realization
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Maximal ideals and tests of the α-properties

Every proper ideal is contained in the dual ideal of a free
ultrafilter. A Katětov reduction out of such a maximal ideal
determines the entire ideal by taking preimages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter TallIdeal

namespace TopologyByExample.Alpha.Timing.Ultra

open Choice SetTheory Triple

/-- The dual ideal of an ultrafilter. -/
def dual (p : Ultrafilter ℕ) : Set (Set ℕ) := {A | A ∉ p}

/-- Rudin–Keisler reducibility on ultrafilters on the naturals. -/
def RK (q p : Ultrafilter ℕ) : Prop := ∃ f : ℕ → ℕ, p.map f = q

variable {p q : Ultrafilter ℕ} {I J : Set (Set ℕ)}

/-- A free ultrafilter contains no finite set. -/
theorem notMem_finite (hp : IsFreeUltrafilter p) {A : Set ℕ} (ha : A.Finite) :
    A ∉ p :=
  Ultrafilter.compl_mem_iff_notMem.mp (hp ha.compl_mem_cofinite)

/-- The dual of a free ultrafilter is a proper ideal containing Fin. -/
theorem law (hp : IsFreeUltrafilter p) : Law (dual p) :=
  ⟨fun h ↦ h univ_mem, fun hs ht hm ↦ ht (mem_of_superset hm hs),
    fun hs ht hm ↦ (Ultrafilter.union_mem_iff.mp hm).elim hs ht, notMem_finite hp⟩

/-- The same laws in a form allowing the full ideal as well. -/
theorem weak (hp : IsFreeUltrafilter p) : WeakLaw (dual p) :=
  ⟨(law hp).lower, (law hp).union, (law hp).finite⟩

/-- Every infinite set has an infinite subset outside an ultrafilter. -/
theorem tall (q : Ultrafilter ℕ) : Tall (dual q) :=
  fun _ ha ↦ exists_infinite_subset_notMem ha q

/-- No proper ideal extends a dual ideal strictly. -/
theorem maximal (hj : Law J) (h : dual p ⊆ J) : J = dual p := by
  refine Subset.antisymm ?_ h
  intro A ha hm
  exact hj.proper (hj.lower (by rw [union_compl_self]) (hj.union ha (h
    (show Aᶜ ∈ dual p from Ultrafilter.compl_notMem_iff.mpr hm))))

/-- Extend any proper ideal to a dual ideal. -/
theorem extend (hi : Law I) : ∃ p, IsFreeUltrafilter p ∧ I ⊆ dual p := by
  obtain ⟨p, hp, he⟩ := avoiding_ultrafilter hi
  exact ⟨p, hp, fun A ↦ he A⟩

/-- The positive sets of the dual ideal are exactly the ultrafilter. -/
theorem positive (p : Ultrafilter ℕ) : (· ∉ dual p) = (· ∈ p) :=
  funext fun _ ↦ propext not_not

/-- If a maximal ideal reduces to J then it is exactly the family
of sets whose preimages belong to J. -/
theorem reduction_eq (hj : Law J) {f : ℕ → ℕ}
    (h : ∀ A ∈ dual q, f ⁻¹' A ∈ J) : dual q = {A | f ⁻¹' A ∈ J} := by
  ext A
  refine ⟨h A, fun ha hm ↦ ?_⟩
  have he := hj.union ha (h Aᶜ (Ultrafilter.compl_notMem_iff.mpr hm))
  rw [preimage_compl, union_compl_self] at he
  exact hj.proper he

/-- For maximal ideals, Katětov reducibility is Rudin–Keisler
reducibility of the corresponding ultrafilters. -/
theorem below_iff : Below (dual q) (dual p) ↔ RK q p := by
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f, Ultrafilter.eq_of_le ?_⟩
    intro A ha
    exact by_contra fun hn ↦ hf Aᶜ (Ultrafilter.compl_notMem_iff.mpr ha)
      (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  rintro ⟨f, rfl⟩
  exact ⟨f, fun _ h ↦ h⟩

end TopologyByExample.Alpha.Timing.Ultra
