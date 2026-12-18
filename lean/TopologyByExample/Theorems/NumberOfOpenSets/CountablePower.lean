/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NumberOfOpenSets.Directed
public import TopologyByExample.Theorems.SparseTwin011

/-!
# Countable powers of the number of open subsets

The compact Hausdorff case of Shelah, Sh:233, Conclusion 2.13(2): if the weight-and-spread
inequality of Lemma 2.14 holds, then the number of open subsets of an infinite compact Hausdorff
space is a fixed point of countable exponentiation.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Set Function
namespace TopologyByExample.ShelahAssembly

open ShelahDirected ShelahReduction
variable {X : Type} [TopologicalSpace X]

/-- The supremum of the numbers of subsets of discrete subspaces. -/
noncomputable def discreteSubsetPowers (X : Type) [TopologicalSpace X] :=
  ⨆ D : DSet X, (2 : Cardinal) ^ #D.val

/-- Every subset of a discrete subspace is the trace of an open set. -/
theorem discrete_power_le_open (D : DSet X) : 2 ^ #D.val ≤ #{U : Set X | IsOpen U} := by
  let restrict (u : ShelahOpenCount.O X) := (Subtype.val : D.val → X) ⁻¹' u.val
  have hs : Surjective restrict := by
    intro t
    have hsub : Subtype.val '' t ⊆ D.val := by rintro _ ⟨z,_,rfl⟩; exact z.property
    obtain ⟨w,hw,hc⟩ := isDiscrete_iff_forall_subset_exists_isOpen.mp D.property _ hsub
    refine ⟨⟨w,hw⟩,?_⟩
    ext z
    constructor
    · intro hz
      obtain ⟨y,hy,he⟩ := (show z.val ∈ Subtype.val '' t from
          hc ▸ (show _ ∈ w ∩ D.val from ⟨hz,z.property⟩))
      exact Subtype.ext he ▸ hy
    · intro hz
      have h : z.val ∈ Subtype.val '' t := ⟨z,hz,rfl⟩
      rw [← hc] at h
      exact h.1
  exact mk_set.symm.le.trans (mk_le_of_surjective hs)

/-- The weight and spread assertion required from Shelah, Sh:233, Lemma 2.14. -/
def WeightSpread (X : Type) [TopologicalSpace X] : Prop :=
  discretePowers X ≤ discreteSubsetPowers X

/-- The weight-and-spread inequality and countable directedness of discrete sizes make the
number of open sets of an infinite compact Hausdorff space a fixed point of `· ^ ℵ₀`. -/
theorem of_weight_spread (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [Infinite X]
    (hw : WeightSpread X) (hc : CountablyDirected X) :
    (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} := by
  have : Nonempty (DSet X) := ⟨(countable_discrete (X := X)).choose⟩
  by_contra hh
  have hbad :=
    lt_of_le_of_ne (self_le_power (#{U : Set X | IsOpen U}) one_le_aleph0) (Ne.symm hh)
  obtain ⟨A,_,_,hb,hs⟩ := ShelahOpenCount.critical_sequence (ShelahOpenCount.continuum_bound X) hbad
  let L := ⨆ n, #(A n)
  have hcL : L ≤ discretePowers X := by
    by_contra! h
    obtain ⟨n,hn⟩ := exists_lt_of_lt_ciSup h
    exact hh (of_discrete_powers X ((power_le_power_right hn.le).trans (hb n).2))
  have hex (n : ℕ) : ∃ D : DSet X, #(A n) < 2 ^ #D.val := by
    apply exists_lt_of_lt_ciSup
    have hlt : #(A n) < L := by
      apply lt_of_le_of_ne (le_ciSup bddAbove_of_small _)
      intro he
      exact hs.not_ge (he ▸ (hb n).2)
    exact hlt.trans_le (hcL.trans hw)
  choose D hd using hex
  obtain ⟨E,hE⟩ := hc D
  have hLE : L ≤ 2 ^ #E.val := ciSup_le fun n =>
      (hd n).le.trans (power_le_power_left two_ne_zero (hE n))
  have hi : ℵ₀ ≤ #E.val := by
    by_contra! h
    have hp : (2 : Cardinal) ^ #E.val < ℵ₀ := power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) h
    exact hp.not_ge (((hb 0).1.trans (le_ciSup bddAbove_of_small 0)).trans hLE)
  apply hs.not_ge
  calc
    L ^ ℵ₀ ≤ (2 ^ #E.val) ^ ℵ₀ := power_le_power_right hLE
    _ = 2 ^ #E.val := by rw [← power_mul,mul_comm,aleph0_mul_eq hi]
    _ ≤ _ := discrete_power_le_open E

/-- In an infinite compact Hausdorff space satisfying the weight-and-spread inequality, the
number of open sets is a fixed point of countable exponentiation. -/
theorem countable_power_of_weightSpread (X : Type) [TopologicalSpace X] [T2Space X]
    [CompactSpace X] [Infinite X]
    (hw : WeightSpread X) : (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} :=
  of_weight_spread X hw <| directed_of_free_set_sequence
    fun Z F κ hi hF _ r hr reg bounds sup =>
      TopologyByExample.Hajnal.countable_cofinal_free_set Z F κ hi hF r hr reg bounds sup

end TopologyByExample.ShelahAssembly
