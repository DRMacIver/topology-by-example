/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-!
# Pointed ccc and weak separation

A family witnessing failure of the pointed ccc has distinct points, so its open sets
witness weak separation of the range. Conversely, from any uncountable weakly separated
subspace we can select a witness indexed by the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PointedCccCosmic

open Set Cardinal CardinalInvariantsAndPartitions CompactaAndHomogeneity

/-- The two cosmicity problems TBE-OP-3762 and TBE-OP-0353 are equivalent. -/
theorem cosmic_iff :
    GruenhageMooreNoUncountableWeaklySeparatedCosmic ↔ TodorcevicPointedCccImpliesCosmic := by
  classical
  let W : Ordinal.{0} := Ordinal.omega 1
  let e : Iio W ≃o W.ToType := Ordinal.ToType.mk
  have hcard : #W.ToType = ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  constructor
  · intro h X _ hr ht hp
    apply h X hr ht
    rintro Y ⟨V, hV, hv⟩
    by_contra hn
    have hle : #W.ToType ≤ #Y := by
      rw [hcard, aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
      exact fun hy ↦ hn (Set.countable_coe_iff.mp hy)
    obtain ⟨f⟩ := hle
    obtain ⟨a, b, hab, ha, hb⟩ :=
      hp (fun i ↦ (f (e i)).val) (fun i ↦ V (f (e i))) (fun i ↦ hV _)
    exact (hv _ _ (fun he ↦ hab (e.injective (f.injective he)))).elim
      (fun hn ↦ hn ha) (fun hn ↦ hn hb)
  · intro h X _ hr ht hw
    apply h X hr ht
    intro x U hU
    by_contra hn
    have hi : Function.Injective x := by
      intro i j he
      by_contra hne
      exact hn ⟨i, j, hne, he.symm ▸ (hU j).2, he ▸ (hU i).2⟩
    have hweak : IsWeaklySeparated (range x) := by
      choose g hg using fun y : range x ↦ y.property
      refine ⟨fun y ↦ U (g y), fun y ↦ ⟨(hU _).1, hg y ▸ (hU (g y)).2⟩, ?_⟩
      intro y z hyz
      by_cases hy : y.val ∈ U (g z)
      · right
        intro hz
        exact hn ⟨g y, g z, fun he ↦ hyz (Subtype.ext
          ((hg y).symm.trans ((congrArg x he).trans (hg z)))), by rw [hg y]; exact hy,
          by rw [hg z]; exact hz⟩
      · exact Or.inl hy
    have hc : Countable (range x) := (hw _ hweak).to_subtype
    have hinj : Function.Injective (rangeFactorization x ∘ e.symm) :=
      (hi.codRestrict _).comp e.symm.injective
    have hc' : Countable W.ToType := hinj.countable
    exact aleph0_lt_aleph_one.not_ge (hcard ▸ mk_le_aleph0_iff.mpr hc')

end TopologyByExample.OpenProblems.Resolved.PointedCccCosmic
