/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Cell
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.Miller.Uniformity
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SplittingCompacta.RandomModels
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Universes with a Souslin tree and no uncountable Q-set

This file proves that combinations of the thirteen properties occur. A profile is determined by
its values of `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)`, `non(ℳ)`, Borel's conjecture and the partition of Cantor
space into closed sets, together with one of three possibilities for `2^ℵ₁` and `Q`-sets and the
existence of a Souslin tree. Here there is a Souslin tree and there are no uncountable `Q`-sets.
If `2^ℵ₁ > 𝔠` the latter is automatic. Otherwise, force with one of two Souslin trees whose product
is ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- The profile with a Souslin tree and no uncountable `Q`-set, in which CH fails, `𝔱 = ℵ₁`, and
the remaining values are given. The arguments say whether `2^ℵ₁ > 𝔠`, whether `𝔰 = ℵ₁`, whether `𝔟`,
`𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`, and whether Borel's conjecture holds and
Cantor space is a union of `ℵ₁` disjoint nonempty closed sets. -/
@[expose] def withTree (power s b d c n borel partition : Bool) : UniverseProfile where
  ch := false
  largePower := power
  smallSplitting := s
  largeTower := false
  largeBounding := b
  largeDominating := d
  largeCovering := c
  largeUniformity := n
  noQSet := true
  borel := borel
  martin := false
  souslinHypothesis := false
  closedPartition := partition

/-- The profile `withTree` with Souslin's hypothesis in place of a Souslin tree. -/
@[expose] def withoutTree (power s b d c n borel partition : Bool) : UniverseProfile :=
  { withTree power s b d c n borel partition with souslinHypothesis := true }

/-- The profile with an uncountable `Q`-set, in which CH fails, `𝔱 = ℵ₁`, and the remaining values
are given as in `withTree`. The last argument says whether there are no Souslin trees. -/
@[expose] def withQSet (s b d c n borel partition sh : Bool) : UniverseProfile :=
  { withTree false s b d c n borel partition with noQSet := false, souslinHypothesis := sh }

variable {s b d c n B P : Bool}

/-- If `𝔱 > ℵ₁` there is an uncountable `Q`-set. -/
theorem tower {M : Set ZFSet.{u}} [TransitiveModel M] (h : ¬ ExistsQSetIn M) :
    TowerNumberEqAleph1In M := by
  by_contra ht
  exact h (existsQSetIn_of_not_towerNumberEqAleph1In ht)

/-- A model with a Souslin tree and `2^ℵ₁ > 𝔠` realises the profile of its cell. -/
theorem realised_of_power (M : CTM.{u}) (h : (withTree true s b d c n B P).Cell M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    (withTree true s b d c n B P).Realised.{u} := by
  have hQ : ¬ ExistsQSetIn M.carrier := fun hQ ↦
    h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  exact ⟨M, h.holds hT hQ (tower hQ) rfl rfl rfl rfl⟩

/-- A model with a pair of Souslin trees whose product is ccc has an extension which realises
the profile of its cell. -/
theorem realised_of_pair (M : CTM.{u}) (h : (withTree false s b d c n B P).Cell M.carrier)
    (hT : SouslinPairIn M.carrier) (hB : B = true → b = true) (hP : P = false → d = true) :
    (withTree false s b d c n B P).Realised.{u} := by
  obtain ⟨N, hN⟩ := hT.exists_extension
  refine ⟨N, (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (tower hN.noQSet) rfl rfl rfl rfl⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

/-- A cell only concerns the cardinal conditions, Borel's conjecture and the partition. -/
theorem holds_of_cell {v : UniverseProfile} {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : v.Cell M) (hT : v.souslinHypothesis ↔ ¬ ExistsBinarySouslinTreeIn M)
    (hQ : v.noQSet ↔ ¬ ExistsQSetIn M) (ht : TowerNumberEqAleph1In M)
    (h1 : v.largeTower = false) (h2 : v.martin = false) : v.Holds M where
  ch := h.ch
  largePower := h.largePower
  smallSplitting := h.smallSplitting
  largeTower := by simp [h1, ht]
  largeBounding := h.largeBounding
  largeDominating := h.largeDominating
  largeCovering := h.largeCovering
  largeUniformity := h.largeUniformity
  noQSet := hQ
  borel := h.borel
  martin := by
    simpa [h2] using fun h ↦ martinAxiomAleph1In_implies_not_towerNumberEqAleph1In h ht
  souslinHypothesis := hT
  closedPartition := h.closedPartition

/-- A model with neither a Souslin tree nor an uncountable `Q`-set realises the profile of its
cell. -/
theorem realised_withoutTree {power : Bool} (M : CTM.{u})
    (h : (withoutTree power s b d c n B P).Cell M.carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn M.carrier) (hQ : ¬ ExistsQSetIn M.carrier) :
    (withoutTree power s b d c n B P).Realised.{u} :=
  ⟨M, holds_of_cell h (by simp [withoutTree, hT]) (by simp [withoutTree, withTree, hQ]) (tower hQ)
    rfl rfl⟩

/-- A model with an uncountable `Q`-set and `𝔱 = ℵ₁` realises the profile of its cell. -/
theorem realised_withQSet {sh : Bool} (M : CTM.{u}) (h : (withQSet s b d c n B P sh).Cell M.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn M.carrier) (hQ : ExistsQSetIn M.carrier)
    (ht : TowerNumberEqAleph1In M.carrier) : (withQSet s b d c n B P sh).Realised.{u} :=
  ⟨M, holds_of_cell h hT (by simp [withQSet, hQ]) ht rfl rfl⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_all_large :
    (withTree false false true true true true false false).Realised.{u} := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, ht, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ (hN M.carrier subset_rfl rfl hWT) (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture fails, with `2^ℵ₁ = 𝔠`. -/
theorem realised_random_bounding :
    (withTree false true true true false true false false).Realised.{u} := by
  obtain ⟨M, hW, hc, hp, hMA, hCH, -, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)
  obtain ⟨G, hG, hT, hR, hpN⟩ := exists_random_souslinPair M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hdN := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hBN := randomPoset_not_borelIn M _ _ hG hB
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine realised_of_pair _ ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture fails, with `2^ℵ₁ > 𝔠`. -/
theorem realised_random_bounding_power :
    (withTree true true true true false true false false).Realised.{u} := by
  obtain ⟨N, hR, hb, hd, hp, hB, -⟩ :=
    SplittingCompacta.exists_ctm_random_over_large_bounding_large_power_not_borelIn_splitting.{u}
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine realised_of_power N ?_ hR.souslin
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_random_cohen :
    (withTree false true false true false true false false).Realised.{u} := by
  obtain ⟨M, hW, hc, hp, -, hb, hd, -⟩ := exists_ctm_cohen_souslinPair.{u}
  obtain ⟨G, hG, hT, hR, hpN⟩ := exists_random_souslinPair M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb
  have hdN := mt (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp hd
  have hBN := not_borelIn_of_boundingNumberEqAleph1In hbN
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine realised_of_pair _ ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_random_cohen_power :
    (withTree true true false true false true false false).Realised.{u} := by
  obtain ⟨N, hR, hb, hd, hp⟩ := exists_ctm_random_over_cohen_large_power.{u}
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine realised_of_power N ?_ hR.souslin
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_cohen : (withTree false true false true true false false false).Realised.{u} := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hs, hb, hd, hcov, hn⟩ := exists_ctm_cohen_souslinPair.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ (hN M.carrier subset_rfl rfl hWT) (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_cohen_power :
    (withTree true true false true true false false false).Realised.{u} := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hp' := not_powerAleph1EqContinuumIn_of_extension M _ hG
    (ccc_alephNatIn_eq M P (cohenPoset_hasCCC aleph2In_mem) hG) hc.2 hp
  have hs := cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG
  have hd := cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power _ ?_ ⟨T, subset_genericExtension P hG.one_mem hT,
    cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS⟩
  constructor <;> simp [withTree, P, *]

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_fsRandom :
    (withTree false true false true true true false false).Realised.{u} := by
  obtain ⟨M, hT, hc, hp, hcov, hn, hd, hb, hs⟩ := exists_ctm_fsRandom_souslinPair.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_fsRandom_power :
    (withTree true true false true true true false false).Realised.{u} := by
  obtain ⟨M, hc, hp, hcov, hn, hd, hb, hs, -, hT⟩ := exists_ctm_fsRandom_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power M ?_ hT
  constructor <;> simp [withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture holds, with `2^ℵ₁ = 𝔠`. -/
theorem realised_laver : (withTree false true true true false true true false).Realised.{u} := by
  obtain ⟨M, hT, hc, hp, hb, hS, hA⟩ := exists_ctm_laver_souslinPair.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := BorelIn.of_sparseAgreement hA
  have hs := hS.splittingNumberEqAleph1In
  have hcov : MeagreCoveringEqAleph1In M.carrier := by
    by_contra h
    exact not_borelIn_of_not_meagreCoveringEqAleph1In h hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_pair M ?_ hT (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture holds, with `2^ℵ₁ > 𝔠`. -/
theorem realised_laver_power :
    (withTree true true true true false true true false).Realised.{u} := by
  obtain ⟨M, hc, hp, hb, hS, hA, hT⟩ := exists_ctm_laver_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := BorelIn.of_sparseAgreement hA
  have hs := hS.splittingNumberEqAleph1In
  have hcov : MeagreCoveringEqAleph1In M.carrier := by
    by_contra h
    exact not_borelIn_of_not_meagreCoveringEqAleph1In h hB
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power M ?_ hT
  constructor <;> simp [withTree, *]

/-- The Miller iteration over CH has `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. -/
private theorem miller_cell (M : CTM.{u}) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (millerIterPoset M) G) (p : Bool)
    (hp : p ↔ ¬ PowerAleph1EqContinuumIn (M.extend (millerIterPoset M) hG).carrier) :
    (withTree p true false true false false false false).Cell
      (M.extend (millerIterPoset M) hG).carrier := by
  have h := millerPrinciplesIn_miller M hCH hG
  have h0 := h.2.2.not_chIn
  have hd := h.2.2.not_dominatingNumberEqAleph1In
  have hb := h.1.boundingNumberEqAleph1In
  have hcov := h.1.meagreCoveringEqAleph1In
  have hn := miller_meagreUniformityEqAleph1In M hCH hG
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_miller :
    (withTree false true false true false false false false).Realised.{u} := by
  obtain ⟨M, G, hG, hCH, hT, hc, hp⟩ := exists_ctm_miller_souslinPair.{u}
  exact realised_of_pair _ (miller_cell M hCH hG false (by simp [hp])) hT (by simp) (by simp)

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_miller_power :
    (withTree true true false true false false false false).Realised.{u} := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hp' := not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
    (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG)
    (csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG) hp
  exact realised_of_power _ (miller_cell M hCH hG true (by simp [hp']))
    ⟨T, subset_genericExtension _ hG.one_mem hT, millerIter_preserves_binarySouslinTree M hT hTS hG⟩

/-- The profile of Martin's axiom at `ℵ₁`. -/
@[expose] def martinAxiom : UniverseProfile where
  ch := false
  largePower := false
  smallSplitting := false
  largeTower := true
  largeBounding := true
  largeDominating := true
  largeCovering := true
  largeUniformity := true
  noQSet := false
  borel := false
  martin := true
  souslinHypothesis := true
  closedPartition := false

/-- Martin's axiom at `ℵ₁` decides all the other properties. -/
theorem holds_martinAxiom {M : Set ZFSet.{u}} [TransitiveModel M] (h : MartinAxiomAleph1In M) :
    martinAxiom.Holds M := by
  have h0 : ¬ CHIn M := fun hCH ↦ chIn_implies_not_martinAxiomAleph1In hCH h
  have hQ := existsQSetIn_of_martinAxiomAleph1In h
  have hp := hQ.powerAleph1EqContinuumIn
  have ht := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In h
  have hs := martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In h
  have hb := martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In h
  have hd := martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In h
  have hc := martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In h
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hT := martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [martinAxiom, *]

/-- Martin's axiom at `ℵ₁` is realised. -/
theorem realised_martinAxiom : martinAxiom.Realised.{u} :=
  let ⟨M, hM⟩ := exists_ctm_martinAxiomAleph1.{u}
  ⟨M, holds_martinAxiom hM⟩

/-- The profile of CH, where `sh` says whether there are no Souslin trees. -/
@[expose] def continuumHypothesis (sh : Bool) : UniverseProfile where
  ch := true
  largePower := true
  smallSplitting := true
  largeTower := false
  largeBounding := false
  largeDominating := false
  largeCovering := false
  largeUniformity := false
  noQSet := true
  borel := false
  martin := false
  souslinHypothesis := sh
  closedPartition := true

/-- CH decides all the other properties except Souslin's hypothesis. -/
theorem holds_continuumHypothesis {M : Set ZFSet.{u}} [TransitiveModel M] (h : CHIn M) (sh : Bool)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn M) : (continuumHypothesis sh).Holds M := by
  have hp := chIn_implies_not_powerAleph1EqContinuumIn h
  have hQ := mt ExistsQSetIn.powerAleph1EqContinuumIn hp
  have ht := chIn_implies_towerNumberEqAleph1In h
  have hs := chIn_implies_splittingNumberEqAleph1In h
  have hb := chIn_implies_boundingNumberEqAleph1In h
  have hd := chIn_implies_dominatingNumberEqAleph1In h
  have hc := chIn_implies_meagreCoveringEqAleph1In h
  have hn := existsLuzinSetIn_implies_meagreUniformityEqAleph1In (chIn_implies_existsLuzinSetIn h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hM := chIn_implies_not_martinAxiomAleph1In h
  have hP := closedPartitionIn_of_chIn h
  constructor <;> simp [continuumHypothesis, *]

/-- CH with a Souslin tree is realised. -/
theorem realised_continuumHypothesis_tree : (continuumHypothesis false).Realised.{u} := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hT := diamondIn_implies_existsBinarySouslinTreeIn hD
  exact ⟨M, holds_continuumHypothesis (gchIn_implies_chIn hGCH) false (by simp [hT])⟩

/-- The profile of `𝔱 > ℵ₁` without `MA(ℵ₁)`, where `sh` says whether there are no Souslin trees. -/
@[expose] def largeTowerNumber (sh : Bool) : UniverseProfile :=
  { martinAxiom with martin := false, souslinHypothesis := sh }

/-- If `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁` and `MA(ℵ₁)` fails, then only Souslin's hypothesis is undecided. -/
theorem holds_largeTowerNumber {M : Set ZFSet.{u}} [TransitiveModel M]
    (ht : ¬ TowerNumberEqAleph1In M) (hc : ¬ MeagreCoveringEqAleph1In M)
    (hM : ¬ MartinAxiomAleph1In M) (sh : Bool) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn M) :
    (largeTowerNumber sh).Holds M := by
  have h0 := mt chIn_implies_towerNumberEqAleph1In ht
  have hQ := existsQSetIn_of_not_towerNumberEqAleph1In ht
  have hp := hQ.powerAleph1EqContinuumIn
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hb := mt boundingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [largeTowerNumber, martinAxiom, *]

/-- `𝔱 > ℵ₁` with a Souslin tree is realised. -/
theorem realised_largeTowerNumber_tree : (largeTowerNumber false).Realised.{u} := by
  obtain ⟨M, hT, hMA, hCH, -, -, -, -, -, ht, -, hM, -⟩ :=
    exists_ctm_model7a_st_ma_sigma_centred.{u}
  exact ⟨M, holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH) hM false
      (by simp [hT])⟩

end TopologyByExample.Forcing.UniverseProfile
