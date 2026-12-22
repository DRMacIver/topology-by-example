/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConsequences
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.MengerProductReal
import all TopologyByExample.Theorems.OmegaSelectionPowers

/-!
# Menger selection on ω-Lindelöf spaces under Menger productivity

Code each point by the open sets containing it. Taking all supersets of the
codes gives a metrizable Menger space, even when the coding map is discontinuous.
The exact codes then recover selections in the original covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- All enlargements of membership codes of a Menger space form a Menger space. -/
theorem Wins.menger_supersets (h : Wins .point .fin .sequence X)
    {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) :
    Wins .point .fin .sequence {b : ι → Bool | ∃ x, ∀ i, x ∈ U i → b i = true} := by
  let R := {z : X × (ι → Bool) | ∀ i, z.1 ∈ U i → z.2 i = true}
  have hc : IsClosed R := by
    unfold R
    rw [ofPred_forall]
    refine isClosed_iInter fun i ↦ ?_
    have he : Continuous (fun z : X × (ι → Bool) ↦ z.2 i) :=
      (continuous_apply i).comp continuous_snd
    rw [show {z : X × (ι → Bool) | z.1 ∈ U i → z.2 i = true} =
      (Prod.fst ⁻¹' U i)ᶜ ∪ {z : X × (ι → Bool) | z.2 i = true} from Set.ext fun _ ↦ imp_iff_not_or]
    exact ((ho i).preimage continuous_fst).isClosed_compl.union
      ((isClosed_discrete ({true} : Set Bool)).preimage he)
  let f : R → {b : ι → Bool | ∃ x, ∀ i, x ∈ U i → b i = true} :=
    fun z ↦ ⟨z.val.2, z.val.1, z.property⟩
  refine SatX3.wins_of_surjective (f := f) ?_ ?_
    ((SatX3.wins_prod_compact h).closed_subspace hc)
  · exact (continuous_snd.comp continuous_subtypeVal).subtype_mk _
  · rintro ⟨b, x, hx⟩
    exact ⟨⟨(x, b), hx⟩, rfl⟩

/-- Menger productivity on separable metrizable spaces upgrades ordinary
Menger selection to ω-Menger selection whenever ω-covers have countable
ω-subcovers. No separation hypothesis on the original space is required. -/
theorem MengerProductive.omega_of_countableSubcover (hp : MengerProductive)
    (hm : Wins .point .fin .sequence X) (hl : CountableSubcover .omega X) :
    Wins .omega .fin .sequence X := by
  classical
  apply of_responses
  intro U hu
  choose V hv hct hcov using fun n ↦ hl.out _ (hu n)
  have hne (n) : (V n).Nonempty := by
    obtain ⟨u, h, -⟩ := hcov n ∅ finite_empty
    exact ⟨u, h⟩
  choose W hw using fun n ↦ (hct n).exists_eq_range (hne n)
  have hW (n i : ℕ) : W n i ∈ U n := hv n (by rw [hw n]; exact mem_range_self i)
  let A (p : ℕ × ℕ) := W p.1 p.2
  let Y := {b : ℕ × ℕ → Bool | ∃ x, ∀ p, x ∈ A p → b p = true}
  have hY : Wins .omega .fin .sequence Y :=
    hp.omega_iff.mpr (hm.menger_supersets A fun p ↦ (hu _).2.1 _ (hW p.1 p.2))
  let B (n i : ℕ) := {y : Y | y.val (n, i) = true}
  have ho (n i : ℕ) : IsOpen (B n i) := by
    have he : Continuous (fun y : Y ↦ y.val (n, i)) :=
      (continuous_apply (n, i)).comp continuous_subtypeVal
    exact (isOpen_discrete ({true} : Set Bool)).preimage he
  choose x hx using fun y : Y ↦ y.property
  have hc (n : ℕ) (s : Set Y) (hs : s.Finite) : ∃ i, s ⊆ B n i := by
    obtain ⟨v, hv', hsub⟩ := hcov n (x '' s) (hs.image x)
    rw [hw n] at hv'
    obtain ⟨i, rfl⟩ := hv'
    exact ⟨i, fun y hy ↦ hx y (n, i) (hsub (mem_image_of_mem x hy))⟩
  obtain ⟨I, hi, hI⟩ := hY.select_omega_indexed B ho hc
  refine ⟨fun n ↦ W n '' I n, fun n ↦ ⟨image_subset_iff.mpr fun i _ ↦ hW n i,
    Set.Finite.image _ (hi n)⟩, fun s hs ↦ ?_⟩
  let code (a : X) : Y := ⟨fun p ↦ decide (a ∈ A p), a, fun _ h ↦ decide_eq_true h⟩
  obtain ⟨n, i, hi', hsub⟩ := hI (code '' s) (Set.Finite.image _ hs)
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi'⟩, fun a ha ↦
    of_decide_eq_true (hsub (mem_image_of_mem code ha))⟩

/-- In the Miller model every ω-Lindelöf Menger space is ω-Menger. -/
theorem omegaMenger_of_miller (h : SelectionPrinciples.MillerPrinciples)
    (hm : Wins .point .fin .sequence X) (hl : CountableSubcover .omega X) :
    Wins .omega .fin .sequence X :=
  (SelectionPrinciples.mengerProductive_of_miller h).omega_of_countableSubcover hm hl

end TopologyByExample.CoverGames
