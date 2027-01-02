/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Dominating
public import TopologyByExample.Cardinals.TinyBundle005
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The π-character of the remainder as an obstruction

For a free ultrafilter the test families are precisely local π-bases
consisting of basic clopen sets, when the dual ideal is used as the
cofinite row ideal. The Bell–Kunen lower bound now applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open StoneCechRemainder Cardinals Timing.Ultra Filter

/-- Small test families give small local π-bases at the corresponding ultrafilter. -/
theorem pi_base (p : StoneCechRemainder) {J : Set (Set ℕ)}
    (hi : ∀ Z ∈ J, Z.Infinite)
    (he : ∀ E ∈ dual p.val, ∃ Z ∈ J, (Z ∩ E).Finite) :
    Sapirovskii.IsLocalPiBase p (basicSet '' J) := by
  constructor
  · rintro _ ⟨Z, hz, rfl⟩
    exact ⟨(isClopen_basicSet Z).isOpen, basic_nonempty_of_infinite (hi Z hz)⟩
  intro U hu hp
  obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hp hu
  obtain ⟨Z, hz, h⟩ := he Aᶜ (Ultrafilter.compl_notMem_iff.mpr ha)
  exact ⟨_, mem_image_of_mem _ hz, ((basic_subset_iff _ _).mpr (by rwa [sdiff_eq])).trans hs⟩

/-- A represented maximal ideal gives a π-base of size at most 𝔡. -/
theorem local_pi_le (p : StoneCechRemainder) {F : Set (ℕ → ℕ)} (he : dual p.val = bounded F) :
    ∃ B, Sapirovskii.IsLocalPiBase p B ∧ #B ≤ dominatingNumber := by
  have hn : Set.univ ∉ dual p.val := fun h ↦ h univ_mem
  rw [he] at hn
  obtain ⟨J, hc, hi, hh⟩ := dominating_tests hn
  rw [← he] at hh
  exact ⟨_, pi_base p (J := J) (fun _ hz ↦ (hi _ hz).2) hh, mk_image_le.trans hc⟩

/-- If every ideal is representable, πχ(ℕ*) ≤ 𝔡. -/
theorem pi_le_of_universal (h : ∀ B : Set (Set ℕ), WeakLaw B → ∃ F, B = bounded F) :
    piCharacter StoneCechRemainder ≤ dominatingNumber := by
  apply (piCharacter_le_iff aleph0_lt_dominatingNumber.le).mpr
  intro p
  have hp : SetTheory.IsFreeUltrafilter p.val :=
    fun A ha ↦ Ultrafilter.compl_notMem_iff.mp (notMem_of_finite p (mem_cofinite.mp ha))
  obtain ⟨_, he⟩ := h _ (weak hp)
  exact local_pi_le p he

/-- Two necessary cardinal conditions on universality for triples. -/
theorem necessary (h : ∀ B H T : Set (Set ℕ), Nested B H T →
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Displays x B H T) :
    pseudoIntersectionNumber = boundingNumber ∧
      (𝔠 : Cardinal.{0}).ord.cof ≤ dominatingNumber := by
  have hb := universal_iff.mp h
  exact ⟨p_eq_b_of_all_cofinite fun I hi ↦ rows_iff.mpr (hb I hi),
    Standard.remainder_piCharacter.trans (pi_le_of_universal hb)⟩

/-- Necessary conditions for the question about optimal triples below the
continuum. If the continuum is regular the dominating number must equal it. -/
theorem optimal_necessary (hp : pseudoIntersectionNumber < 𝔠)
    (h : ∀ B H T : Set (Set ℕ), Nested B H T →
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Optimal x B H T) :
    pseudoIntersectionNumber = boundingNumber ∧ boundingNumber < 𝔠 ∧
      (𝔠 : Cardinal.{0}).ord.cof ≤ dominatingNumber ∧
      ((𝔠 : Cardinal.{0}).IsRegular → dominatingNumber = 𝔠) := by
  obtain ⟨he, hd⟩ := necessary fun B H T hn ↦ by
    obtain ⟨X, t, x, -, ho⟩ := h B H T hn
    exact ⟨X, t, x, ho.displays⟩
  exact ⟨he, he.symm.trans_lt hp, hd, fun hr ↦
    le_antisymm dominatingNumber_le_continuum (hr.cof_ord ▸ hd)⟩

end RowGraphs

end TopologyByExample.Alpha
