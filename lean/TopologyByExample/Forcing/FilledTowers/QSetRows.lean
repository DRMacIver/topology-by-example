/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.JointProfiles.Profiles
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.RandomTreeIteration.QSet
import all TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Catching
import TopologyByExample.Forcing.FilledTowers.Category
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.Nice

/-!
# An uncountable `Q`-set and a nontrivial automorphism

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses tower forcings at the stages which are not
successors. At the other stages it uses all posets of size `ℵ₁` with a linked colouring and, if
desired, all Souslin trees. In the last model the reals of the first model form an uncountable
`Q`-set, and some automorphism of the subsets of `ω` modulo finite sets is not given by a self-map
of `ω`. The numbers `cov(ℳ)` and `non(ℳ)` are larger than `ℵ₁`. The Cohen reals have long constant
runs, also when they carry labels, and the iteration preserves this. Hence `𝔟 = 𝔰 = ℵ₁`.

If no Souslin trees are used, then the free stages are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- An extension of a model `M₀` of the generalised continuum hypothesis with an uncountable `Q`-set
and a nontrivial automorphism. If the parameter `s` is false, then the Souslin trees of `M₀` are
preserved; if it is true, then there are no Souslin trees. -/
private theorem exists_qset_automorphism_model (s : Prop) (M₀ : CTM.{u})
    (hGCH₀ : GCHIn M₀.carrier) : ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
      (s → ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      (¬ s → ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn N.carrier T) := by
  obtain ⟨G₀, hG₀, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  have hsub₀ : M₀.carrier ⊆ (M₀.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC M₀.carrier (addOne M₀) := cohenPoset_hasCCC aleph1In_mem
  have h1₀ : aleph1In (M₀.extend _ hG₀).carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ _ hccc₀ hG₀
  have hGCH := ccc_small_preserves_gchIn M₀ (addOne M₀) hccc₀
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)) hGCH₀ hG₀
  have hd := cohenData_in hG₀
  have hesc := cohenData_escapes hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  have hdW := cohenData_W hG₀
  have hdL := cohenData_L hG₀
  have hdZ := cohenData_Z hG₀
  have hdF := cohenData_F hG₀
  have hTree₀ : ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
      IsBinarySouslinTreeIn (M₀.extend _ hG₀).carrier T := fun T hT hST ↦
    cohenPoset_preserves_binarySouslinTree M₀ aleph1In_mem hG₀ hT hST
  generalize cohenData hG₀ = d at *
  generalize M₀.extend _ hG₀ = M at *
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  have hCH₀ := gchIn_implies_chIn hGCH₀
  have hωω := prod_mem hω₀ hω₀
  have hFc₀ : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hFc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    rw [hdF]
    exact (isCountableIn_prod hωω (b3FinSubsetsIn_mem hω₀)
      (hasInjectionIn_card_prod_self hω₀ (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
      (b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        isCountableIn_omega)).in_larger_model hsub₀
  have hW : d.W = aleph1In M.carrier := hdW.trans h1₀.symm
  have hI := prod_mem (hsub₀ hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨D, B, hDT, ok, hD, ht, hB, hRet⟩ := MixedTower.exists_nice_book (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier))
    (I := ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
        forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem h1, hI, omega_mem, empty_mem M.carrier,
        prod_mem hd.W hI⟩)
  have hr : B.Ready d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) s := by
    refine ⟨hd, hW, ?_, ?_, ?_, hI, Book.Returns.values hRet⟩
    · rw [hdZ, h1₀]
      exact HasInjectionIn.in_larger_model hCH₀ hsub₀
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hGCH hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  -- The Cohen reals still have long runs.
  have hTemp : MixedTower.TemperedAt D B d
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ hβT hg K hK
    obtain ⟨c, hc, e, he, -, h⟩ := hB β hβ hβT hg K hK
    exact .inr (h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2)
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have h := MixedTower.catchesLabelled_extend ok hD ht hd hW (hsub₀ hj) hJ (fun O hO ↦ ?_)
        (fun y hy k hk ↦ ?_) (hsub₀ hωω) hFc hTemp (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ spined_runs (N := M.carrier) (W := d.W))
        (hW ▸ hesc.catchesLabelled_runs hd hk hb) _ B.index_top G hG
      · rw [h1N, ← hW] at *
        exact h.catches hr.zero_label hr.zero_finite
      · rw [hdF, mem_finSubsetsIn_iff hω₀] at hO
        obtain ⟨hOω, hOf⟩ := hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · rw [hdZ] at hy
        rw [hdF, mem_finSubsetsIn_iff hω₀]
        refine ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
        have hi := (ZFSet.mem_sdiff.mp hi).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    rw [hdL] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  refine ⟨M.extend _ hG, hsub₀.trans hMN, hc, hp,
    ⟨cantorRealsIn M₀.carrier, hMN (hsub₀ hX₀), fun h ↦ ?_, ?_⟩, hr.not_meagreCoveringEqAleph1In hG,
    MixedTower.not_meagreUniformity hG hDT ok hD ht,
    hruns.boundingNumberEqAleph1In (hMN hd.l) hlf,
    hruns.splittingNumberEqAleph1In (hMN hd.l) hlf,
    MixedTower.nontrivialAutomorphismIn hG hDT ok hD ht,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG, fun hs T hT hST ↦ ?_⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (hsub₀.trans hMN)
    rw [← h1₀, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (hsub₀ hX₀)) omega_mem hinj h)
  · refine hr.isQSetIn hG hsub₀ hdZ hdF hX₀ (fun _ h ↦ h) ?_
    rw [h1₀]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω₀) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH₀).in_larger_model hsub₀
  · refine MixedTower.keeps_souslin ok ht
      (fun β hβ hβT hg K hK ↦ ?_) B.index_top (hsub₀ hT) (hTree₀ T hT hST) hG
    obtain ⟨c, hc, e, he, -, h⟩ := hB β hβ hβT hg K hK
    obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [hW] at hcf hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC

/-- **Cell 7 with an uncountable `Q`-set.** Some countable transitive model of `𝔠 = ℵ₂` has this
profile and a nontrivial automorphism of the subsets of `ω` modulo finite sets. The argument says
whether there are no Souslin trees. -/
theorem exists_nontrivialAutomorphism_qset (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hp, hQ, hcov, hn, hb, hs, ha, h1, h2⟩ :=
    exists_qset_automorphism_model (sh = true) M₀ hGCH
  have hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier :=
    ⟨h1, fun h ↦ by_contra fun h' ↦ h ⟨T, hsub hT, h2 h' T hT hST⟩⟩
  refine ⟨N, holds_withQSet ?_ hT hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs), hc, ha⟩
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_nontrivialAutomorphism_qset

end TopologyByExample.Forcing
