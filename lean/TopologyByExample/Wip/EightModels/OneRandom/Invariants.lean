/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.OneRandom.Reading
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Wip.EightModels.OneRandom.Avoiding

/-!
# The splitting number after adding one random real

If the covering number of the ideal of meagre sets is `ℵ₁` in the ground model, then it is still
`ℵ₁` after adding one random real, and the splitting number and the tower number become `ℵ₁`. In
fact this holds for the extension by almost every sequence of coin tosses. The splitting family is
given by the sets of the `n` for which the bit with index `(n, f n)` of the random real is one,
where `f` runs through a family of `ℵ₁` functions of the ground model which avoids all slaloms of a
fixed width.

The theorem and its proof are those of the notes on models with one random real in pull request 1717
of this repository, by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel MeasureTheory PartitionTight RandomColumns Filter

variable (M : CTM.{u}) {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
    (pointFilter M omega_mem (fun _ h ↦ h) x))

/-- The random real belongs to the extension. -/
theorem ones_mem :
    {i | point x i = true} ∈ reals (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  have h := graph_mem M omega_mem (fun _ h ↦ h) hx
  have h1 : RandomColumns.bit.{u} true ∈ (model M omega_mem (fun _ h ↦ h) hx).carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  refine mem_reals (P := fun i ↦ ZFSet.pair i (RandomColumns.bit true) ∈ graph x ZFSet.omega)
    (by zfdef) fun i ↦ ?_
  rw [pair_mem_graph, and_iff_right (zfNat_mem_omega i)]
  exact bit_injective.eq_iff.trans eq_comm

private theorem subset_model : M.carrier ⊆ (model M omega_mem (fun _ h ↦ h) hx).carrier :=
  subset_genericExtension _ hx.one_mem

private theorem aleph1In_model :
    aleph1In M.carrier = aleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier :=
  (ccc_aleph1In_eq M _ (randomPoset_hasCCC omega_mem fun _ h ↦ h) hx).symm

/-- The covering number remains `ℵ₁`. -/
private theorem covering (hcov : MeagreCoveringEqAleph1In M.carrier)
    (ht : Typical (reals M.carrier) (point x)) :
    MeagreCoveringEqAleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  have h𝒱 := arithClosed_reals (V := M.carrier)
  have h𝒲 := arithClosed_reals (V := (model M omega_mem (fun _ h ↦ h) hx).carrier)
  obtain ⟨𝒜, h𝒜, -, hS⟩ := exists_avoiding hcov (h := fun n ↦ (n + 1) ^ 2)
    ((Primrec.nat_mul.comp .succ .succ).of_eq fun n ↦ (sq (n + 1)).symm)
    fun a b h ↦ Nat.pow_le_pow_left (Nat.succ_le_succ h) 2
  refine meagreCoveringEqAleph1In_of_small
    (h𝒜.mono (subset_model M hx) (aleph1In_model M hx)) fun g hg ↦ ?_
  obtain ⟨h, C, hh, hC, hgC⟩ := exists_hit M hx hg
  obtain ⟨S, hSV, hSc, hSf⟩ := ht.different h C hh hC
  obtain ⟨f, hf, hfS⟩ := hS S hSV hSc
  exact ⟨f, hf, hSf f ((ar_gr h𝒱).mpr (h𝒜.mem hf)) hfS g fun n i ↦
    (hgC _).symm.trans pair_mem_gr⟩

/-- The places where the point `Y` has the value one at the values of the function with graph
`A`. -/
private def trace (A Y : Set ℕ) : Set ℕ := {n | ∃ i : ℕ, Nat.pair n i ∈ A ∧ Nat.pair n i ∈ Y}

/-- The splitting number becomes `ℵ₁`. -/
private theorem splitting (hcov : MeagreCoveringEqAleph1In M.carrier)
    (ht : Typical (reals M.carrier) (point x)) :
    SplittingNumberEqAleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  have h𝒱 := arithClosed_reals (V := M.carrier)
  obtain ⟨𝒜, h𝒜, -, hS⟩ := exists_avoiding hcov (h := fun n ↦ 8 * (n + 1) ^ 4)
    ((Primrec.nat_mul.comp (.const 8) (Primrec.nat_mul.comp (Primrec.nat_mul.comp .succ .succ)
      (Primrec.nat_mul.comp .succ .succ))).of_eq fun n ↦ by simp only [Nat.succ_eq_add_one]; ring)
    fun a b h ↦ Nat.mul_le_mul_left 8 (Nat.pow_le_pow_left (Nat.succ_le_succ h) 4)
  have hφ : UAr (model M omega_mem (fun _ h ↦ h) hx).carrier
      fun A Y (n : ℕ) ↦ n ∈ trace A Y := by
    simp only [trace, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  refine splittingNumberEqAleph1In_of_small ((h𝒜.mono (subset_model M hx)
    (aleph1In_model M hx)).image hφ (ones_mem M hx)) fun A hA hAi ↦ ?_
  obtain ⟨h, C, hh, hC, hAC⟩ := exists_hit M hx hA
  obtain ⟨S, hSV, hSc, hSf⟩ := ht.split h C hh hC
  obtain ⟨f, hf, hfS⟩ := hS S hSV hSc
  have he : A = {n | Hit h C n (point x)} := Set.ext hAC
  have hs := hSf f ((ar_gr h𝒱).mpr (h𝒜.mem hf)) hfS (he ▸ hAi)
  have htr (n : ℕ) : n ∈ trace (gr f) {i | point x i = true} ↔
      point x (Nat.pair n (f n)) = true := by
    simp [trace]
  refine ⟨trace (gr f) {i | point x i = true}, ⟨_, hf, rfl⟩, (hs true).mono ?_, (hs false).mono ?_⟩
  · exact fun n hn ↦ ⟨(hAC n).mpr hn.1, (htr n).mpr hn.2⟩
  · refine fun n hn ↦ ⟨(hAC n).mpr hn.1, fun h ↦ ?_⟩
    have := ((htr n).mp h).symm.trans hn.2
    exact Bool.noConfusion this

/-- **One random real.** If the covering number of the ideal of meagre sets is `ℵ₁` in the ground
model, then in the extension by almost every sequence of coin tosses the covering number, the
splitting number and the tower number are `ℵ₁`. -/
theorem ae_invariants (hcov : MeagreCoveringEqAleph1In M.carrier) : ∀ᵐ x ∂coinMeasure,
    ∃ hx : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
      (pointFilter M omega_mem (fun _ h ↦ h) x),
      MeagreCoveringEqAleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier ∧
      SplittingNumberEqAleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier ∧
      TowerNumberEqAleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  filter_upwards [ae_generic_typical M] with x ⟨hx, ht⟩
  have hs := splitting M hx hcov ht
  exact ⟨hx, covering M hx hcov ht, hs,
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs⟩

end TopologyByExample.Forcing.OneRandom
