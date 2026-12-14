/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.WeightCardinality

/-!
# Countable dense homogeneity in the cofinite topology

On an uncountable set with the cofinite topology the countable dense sets are
precisely the countably infinite subsets. Every bijection between two of them
extends to a permutation of the whole space, hence to a homeomorphism.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CdhCofinite

/-- Any two countable dense subsets of an uncountable cofinite space are equivalent. -/
theorem cofinite_cdh {X : Type*} [Uncountable X] :
    CountableDenseHomogeneousSpace (CofiniteTopology X) where
  out A B hA hdA hB hdB := by
    have hx : ℵ₀ < #(CofiniteTopology X) :=
      (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable X)).trans_eq
        (mk_congr CofiniteTopology.of)
    have card (S : Set (CofiniteTopology X)) (hc : S.Countable) (hd : Dense S) : #S = ℵ₀ := by
      have hi : S.Infinite := by
        intro hf
        have he : S = Set.univ := hf.isClosed.closure_eq.symm.trans hd.closure_eq
        apply hx.not_ge
        simpa only [he, mk_univ] using le_aleph0_iff_set_countable.mpr hc
      have := hc.to_subtype
      have := hi.to_subtype
      exact mk_eq_aleph0 S
    obtain ⟨e⟩ := Cardinal.eq.mp ((card A hA hdA).trans (card B hB hdB).symm)
    let i : A ↪ CofiniteTopology X := ⟨fun x ↦ e x, Subtype.val_injective.comp e.injective⟩
    obtain ⟨f, hf⟩ := extend_function_of_lt i ((card A hA hdA).trans_lt hx) ⟨Equiv.refl _⟩
    let g : CofiniteTopology X ≃ₜ CofiniteTopology X :=
      ⟨f, CofiniteTopology.continuous_of_injective f.injective,
        CofiniteTopology.continuous_of_injective f.symm.injective⟩
    refine ⟨g, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨x, hxA, rfl⟩
      change f (⟨x, hxA⟩ : A) ∈ B
      rw [hf]
      exact (e ⟨x, hxA⟩).property
    · intro y hy
      refine ⟨_, (e.symm ⟨y, hy⟩).property, ?_⟩
      exact (hf (e.symm ⟨y, hy⟩)).trans
        (congrArg Subtype.val (e.apply_symm_apply ⟨y, hy⟩))

private abbrev R := CofiniteTopology ℝ

private theorem not_unique : ¬UniqueSequentialLimitsSpace R := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne R
  have hu := CofiniteTopology.tendsto_of_injective (Infinite.natEmbedding R).injective
  exact hxy (h.eq_of_tendsto (hu x) (hu y))

private theorem not_semiregular : ¬SemiregularSpace R := by
  intro h
  have : PreirreducibleSpace R := CofiniteTopology.preirreducibleSpace
  exact not_subsingleton_iff_nontrivial.mpr (inferInstance : Nontrivial R)
    (subsingleton_iff_indiscreteTopology.mpr
      indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace)

private abbrev Large := Set (Set ℝ)

private theorem large_card : 2 ^ 𝔠 < #Large := by
  rw [← mk_real, ← mk_set]
  exact (Cardinal.cantor _).trans_eq mk_set.symm

private instance : Uncountable Large :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans (Cardinal.cantor _)).trans large_card)

private theorem large_bound : ¬ #(CofiniteTopology Large) ≤ 2 ^ 𝔠 :=
  (large_card.trans_eq (mk_congr CofiniteTopology.of)).not_ge

/-- TBE-OP-7158. -/
theorem op7158 : Curated100Frontier7158 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7161. -/
theorem op7161 : Curated100Frontier7161 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7246. -/
theorem op7246 : Curated100Frontier7246 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun h ↦ by
      have := h.1
      exact CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7339. -/
theorem op7339 : Curated100Frontier7339 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7362. -/
theorem op7362 : Curated100Frontier7362 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7418. -/
theorem op7418 : Curated100Frontier7418 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    not_unique⟩

/-- TBE-OP-7423. -/
theorem op7423 : Curated100Frontier7423 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    DomainTheorySeedValues.cofiniteReal_not_kcSpace⟩

/-- TBE-OP-7545. -/
theorem op7545 : Curated100Frontier7545 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7546. -/
theorem op7546 : Curated100Frontier7546 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_kcSpace kcSpace_of_kcSquare⟩

/-- TBE-OP-7551. -/
theorem op7551 : Curated100Frontier7551 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_kcSpace kcSpace_of_kcSquare⟩

/-- TBE-OP-7557. -/
theorem op7557 : Curated100Frontier7557 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7559. -/
theorem op7559 : Curated100Frontier7559 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    DomainTheorySeedValues.cofiniteReal_not_kcSpace⟩

/-- TBE-OP-7564. -/
theorem op7564 : Curated100Frontier7564 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7618. -/
theorem op7618 : Curated100Frontier7618 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7668. -/
theorem op7668 : Curated100Frontier7668 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace⟩

/-- TBE-OP-7703. -/
theorem op7703 : Curated100Frontier7703 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦
      DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace wellFilteredSpace_of_soberSpace⟩

/-- TBE-OP-7831. -/
theorem op7831 : Curated100Frontier7831 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-7880. -/
theorem op7880 : Curated100Frontier7880 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    not_unique⟩

/-- TBE-OP-8036. -/
theorem op8036 : Curated100Frontier8036 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace⟩

/-- TBE-OP-8282. -/
theorem op8282 : Curated100Frontier8282 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    large_bound⟩

/-- TBE-OP-8417. -/
theorem op8417 : Curated100Frontier8417 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-8650. -/
theorem op8650 : Curated100Frontier8650 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_firstCountableTopology inferInstance⟩

/-- TBE-OP-8741. -/
theorem op8741 : Curated100Frontier8741 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    not_semiregular⟩

/-- TBE-OP-8755. -/
theorem op8755 : Curated100Frontier8755 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    large_bound⟩

/-- TBE-OP-8800. -/
theorem op8800 : Curated100Frontier8800 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

/-- TBE-OP-9099. -/
theorem op9099 : Curated100Frontier9099 :=
  ⟨CofiniteTopology Large, inferInstance, cofinite_cdh, CofiniteTopology.separableSpace,
    fun h ↦ large_bound h.mk_le_two_power⟩

/-- TBE-OP-9121. -/
theorem op9121 : Curated100Frontier9121 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    CofiniteReal.not_firstCountableTopology⟩

/-- TBE-OP-9446. -/
theorem op9446 : Curated100Frontier9446 :=
  ⟨R, inferInstance, cofinite_cdh, CofiniteTopology.hereditarilySeparableSpace,
    fun _ ↦ CofiniteReal.not_t2Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CdhCofinite
