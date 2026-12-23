/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Coding
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.CanjarBook
import TopologyByExample.Forcing.FilledTowers.Unbounded
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import all TopologyByExample.Forcing.CanjarQSet.Model
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# An uncountable `Q`-set, a large splitting number and a nontrivial automorphism

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses tower forcings at the stages which are not
successors. At the other stages it uses all posets of size `ℵ₁` with a linked colouring, the posets
given by ultrafilters that keep a family of functions unbounded with labels and, if desired, all
Souslin trees. In the last model the reals of the first model form an uncountable `Q`-set, the
family shows that `𝔟 = ℵ₁`, and `𝔰` and `cov(ℳ)` are larger than `ℵ₁`. Hence `𝔡` and `non(ℳ)` are
also larger than `ℵ₁`. Some automorphism of the subsets of `ω` modulo finite sets is not given by a
self-map of `ω`.

If no Souslin trees are used, then the free stages are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile CanjarIteration CanjarQSet

/-- A finite set of natural numbers in a model is bounded. -/
private theorem finite_bounded {N : Set ZFSet.{u}} [TransitiveModel N] {O : ZFSet.{u}}
    (hω : ZFSet.omega.{u} ∈ N) (hO : O ∈ b3FinSubsetsIn N ZFSet.omega) :
    ∃ k ∈ ZFSet.omega.{u}, O ⊆ k := by
  obtain ⟨hOω, hOf⟩ := (mem_finSubsetsIn_iff hω).mp hO
  obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
    (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
  refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))

/-- The part of a natural number outside a set is a finite set in every model. -/
private theorem finite_sdiff {N : Set ZFSet.{u}} [TransitiveModel N] {k y : ZFSet.{u}}
    (hω : ZFSet.omega.{u} ∈ N) (hk : k ∈ ZFSet.omega.{u}) :
    k \ y ∈ b3FinSubsetsIn N ZFSet.omega := by
  refine (mem_finSubsetsIn_iff hω).mpr ⟨fun i hi ↦
    isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
  have hi := (ZFSet.mem_sdiff.mp hi).1
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
  exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. If the parameter `s` is
false, then it preserves the Souslin trees of `M₀`; if it is true, then the last model has no
Souslin trees. -/
private theorem exists_canjar_automorphism_model (s : Prop) (M₀ : CTM.{u})
    (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      NontrivialAutomorphismIn N.carrier ∧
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
  have hCH := gchIn_implies_chIn hGCH
  have hωω := prod_mem hω₀ hω₀
  have hFc₀ : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega.{u}) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hFc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    rw [hdF]
    exact (isCountableIn_prod hωω (b3FinSubsetsIn_mem hω₀)
      (hasInjectionIn_card_prod_self hω₀ (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
        hFc₀).in_larger_model hsub₀
  have hW : d.W = aleph1In M.carrier := hdW.trans h1₀.symm
  have hI := prod_mem (hsub₀ hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ := exists_labelled_family hCH hd hW
    (fun x hx ↦ by
      rw [hdL] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) hesc
    (hdF ▸ hFc₀.in_larger_model hsub₀)
  obtain ⟨D, hDT, ok, hD⟩ := MixedTower.exists_code hCH MixedTower.limitStages_mem
    MixedTower.limitStages_subset (fun _ ↦ MixedTower.exists_limitStage_above)
      fun _ ↦ MixedTower.exists_prev
  obtain ⟨B, ht, hB, hRet, hBl⟩ := MixedTower.exists_nice_canjar_book hsub₀ hGCH ok hDT hd hW hdZ
    hdF hI s hA hinc hdown hmono
  have hr : B.Ready d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) s := by
    refine ⟨hd, hW, ?_, ?_, ?_, hI, Book.Returns.values hRet⟩
    · rw [hdZ, h1₀]
      exact HasInjectionIn.in_larger_model hCH₀ hsub₀
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := MixedTower.unbounded_extend ok hD ht hd hW (hsub₀ hj) hJ hr.zero_finite
    (fun O hO ↦ finite_bounded hω₀ (hdF ▸ hO)) (fun y hy k hk ↦ hdF ▸ finite_sdiff hω₀ hk) hFc hA
    hinc (fun k _ ↦ MixedTower.spined_starts hdown) (fun β hβ hβT K hK ↦ by
      rcases hB β hβ hβT with h | h
      · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
        exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
      · exact .inr (.inr fun hu ↦ (h K hK hu).keep)) hAu
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hGCH hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  refine ⟨M.extend _ hG, hsub₀.trans hMN, hc, hp, ⟨cantorRealsIn M₀.carrier, hMN (hsub₀ hX₀),
    fun h ↦ ?_, ?_⟩, hr.not_meagreCoveringEqAleph1In hG,
    boundingNumberEqAleph1In hMN h1N ?_ hT hTf hAT, not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG, MixedTower.nontrivialAutomorphismIn hG hDT ok hD ht,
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
  · -- forget the labels
    intro D hD htot
    have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
    have hF0 : ({∅} : ZFSet.{u}) ∈ (M.extend _ hG).carrier := singleton_mem (empty_mem _)
    have hD' : ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        x = ZFSet.pair n (ZFSet.pair v ∅) ∧ ZFSet.pair n v ∈ D)
          (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ (M.extend _ hG).carrier := by
      have h0 := empty_mem (M.extend _ hG).carrier
      refine sep_mem' (prod_mem hω (prod_mem hω hF0)) ?_
      definable_terms
    obtain ⟨ρ, hρ, h⟩ := hunb _ B.index_top G hG _ hD'
    refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, v, hv, ⟨O, -, -, hO⟩, hA⟩ := h ∅ hr.zero_label (fun n hn ↦ by
      obtain ⟨v, hv, h⟩ := htot n hn
      exact ⟨v, hv, ∅, hr.zero_finite, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
          ⟨hv, ZFSet.mem_singleton.mpr rfl⟩⟩, n, hn, v, hv, rfl, h⟩⟩) m hm
    obtain ⟨-, n', -, v', -, he, h⟩ := ZFSet.mem_sep.mp hO
    obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp he
    subst h2 h3
    exact ⟨n, hn, hmn, v, hv, h, hA⟩
  · obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK (hunb _ (B.index_lt hα) K hK)).stage⟩
  · refine MixedTower.keeps_souslin ok ht
      (fun β hβ hβT hg K hK ↦ ?_) B.index_top (hsub₀ hT) (hTree₀ T hT hST) hG
    rcases hB β hβ hβT with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact (h K hK (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

/-- **Cell 3 with an uncountable `Q`-set.** Some countable transitive model of `𝔠 = ℵ₂` has this
profile and a nontrivial automorphism of the subsets of `ω` modulo finite sets. The argument says
whether there are no Souslin trees. -/
theorem exists_nontrivialAutomorphism_qset_largeSplitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hp, hQ, hcov, hb, hs, ha, h1, h2⟩ :=
    exists_canjar_automorphism_model (sh = true) M₀ hGCH
  have hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier :=
    ⟨h1, fun h ↦ by_contra fun h' ↦ h ⟨T, hsub hT, h2 h' T hT hST⟩⟩
  refine ⟨N, holds_withQSet ?_ hT hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb), hc, ha⟩
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_nontrivialAutomorphism_qset_largeSplitting

end TopologyByExample.Forcing
