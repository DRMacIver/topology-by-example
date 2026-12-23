/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# An uncountable `Q`-set with small `𝔟` and a large splitting number

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses all posets of size `ℵ₁` with a linked colouring,
the posets given by ultrafilters that keep a family of functions unbounded with labels and, if
desired, all Souslin trees. In the last model the reals of the first model form an uncountable
`Q`-set, the family shows that `𝔟 = ℵ₁`, and `𝔰` and `cov(ℳ)` are larger than `ℵ₁`. Hence `𝔡` and
`non(ℳ)` are also larger than `ℵ₁`.

If no Souslin trees are used, then all the posets are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace CanjarQSet

open TransitiveModel CanjarIteration UniverseProfile

/-- If stages occur at arbitrarily late steps, then the splitting number is not `ℵ₁`. -/
private theorem not_splitting {M : CTM.{u}} {B : Book M} {Q A : ZFSet.{u}}
    (hB : ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q A (B.rel hα K))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rintro ⟨F, hF, hFs, hFi, hFu⟩
  obtain ⟨γ, hγ, hFγ⟩ := fsIter_aleph1_subset_stage M B.mem B.func hw
    (hasInjectionIn_of_subset hw omega_subset_aleph1In) hG hF
    (fun A hA ↦ (mem_powersetIn (hsub hw)).mpr ⟨TransitiveModel.trans hF hA, (hFs A hA).1⟩) hFi
  obtain ⟨α, hα, hγα, h⟩ := hB γ hγ
  have hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α) :=
    Book.res_generic B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG
  have hKγ : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  obtain ⟨hgood, -⟩ := stageGood M B.mem B.func hα h
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα hgood hG
  have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsubK
    (apply_mem_codomain B.func hα) (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    Book.extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  obtain ⟨x, hx, hxi, h⟩ := exists_unsplit (h _ hK) (hsubK aleph1In_mem) hR hNK
    ⟨hH, hHO, hdir, hgen⟩
  obtain ⟨A, hA, h1, h2⟩ := hFu x hx hxi
  refine h A ?_ (hFs A hA).1 h1 h2
  exact Book.stage_mono (B.index_lt hα) (B.index_lt hγ)
    ((isOrdinal_aleph2In.mem hα).isTransitive _ hγα) hK hKγ (hFγ A hA)

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. If the parameter `s` is
false, then it preserves the Souslin trees of `M₀`; if it is true, then the last model has no
Souslin trees. -/
private theorem exists_model (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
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
  obtain ⟨B, hRet, hB, hBl⟩ := exists_iteration hsub₀ hGCH hd hW hdZ hdF hI s hA hinc hdown hmono
  have hr : B.Ready d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) s := by
    refine ⟨hd, hW, ?_, ?_, ?_, hI, Book.Returns.values hRet⟩
    · rw [hdZ, h1₀]
      exact HasInjectionIn.in_larger_model hCH₀ hsub₀
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := unbounded_extend (B := B) hd hW (hsub₀ hj) hJ hr.zero_finite hFc hA hinc
    (fun β hβ K hK ↦ by
      rcases hB β hβ with h | h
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
        (fun γ hγ ↦ ?_) hG,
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
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact (h K hK (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

/-- There is a model with an uncountable `Q`-set in which `𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_ctm_qset_largeSplitting (sh : Prop) : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
    (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, h1, h2, h3, h4, h5, h6, h7, h8⟩ := exists_model sh M₀ hGCH
  exact ⟨N, h1, h2, h3, h4, h5, h6, h7, fun h ↦ by_contra fun hs ↦ h ⟨T, hsub hT, h8 hs T hT hST⟩⟩

end CanjarQSet

open UniverseProfile

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set. The
argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_qset_largeSplitting (sh : Bool) :
    (withQSet false false true true true false false sh).Realised.{u} := by
  obtain ⟨N, hc, hp, hQ, hcov, hb, hs, hT⟩ := CanjarQSet.exists_ctm_qset_largeSplitting.{u} sh
  refine realised_withQSet N ?_ hT hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree. -/
theorem UniverseProfile.realised_qset_largeSplitting_tree :
    (withQSet false false true true true false false false).Realised.{u} :=
  realised_qset_largeSplitting false

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin
trees. -/
theorem UniverseProfile.realised_qset_largeSplitting_noTree :
    (withQSet false false true true true false false true).Realised.{u} :=
  realised_qset_largeSplitting true

end TopologyByExample.Forcing
