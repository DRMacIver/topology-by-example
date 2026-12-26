/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# An uncountable `Q`-set with small `𝔟` and `𝔰` and large covering and uniformity numbers

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses all posets of size `ℵ₁` with a linked colouring,
the posets of sequences that avoid narrow sets and, if desired, all Souslin trees. In the last model
the reals of the first model form an uncountable `Q`-set, and `cov(ℳ)` and `non(ℳ)` are larger than
`ℵ₁`. The Cohen reals have long constant runs, also when they carry labels, and the iteration
preserves this. Hence `𝔟 = 𝔰 = ℵ₁`.

If no Souslin trees are used, then all the posets are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- The runs of an escaping sequence catch the families of intervals, with labels. -/
private theorem EscapeData.Escapes.catchesLabelled_runs {N : Set ZFSet.{u}} [TransitiveModel N]
    {d : EscapeData.{u}} (hd : d.In N) (h : d.Escapes N) {k b : ZFSet.{u}}
    (hk : k ∈ ZFSet.omega) (hb : b ∈ zfNat.{u} 2) :
    CatchesLabelled d.W d.Z d.F (runs d.W d.l b) (starts N k) N := by
  intro Y hY hYs hu
  obtain ⟨η, y, hηy, s, hs, hdense⟩ := h.exists_dense hd hY hYs hu
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hn := zfNat_mem_omega.{u} (max k l)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨η, y, hηy, ZFSet.prod {zfNat (max k l)} ZFSet.omega, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (prod_mem hω hω)).mpr ⟨prod_mem (singleton_mem (trans hω hn)) hω,
      fun z hz ↦ ?_⟩, _, hn, zfNat_subset_iff.mpr (le_max_left k l), fun m hm ↦
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, fun z hz ↦ ?_⟩,
          fun O hO ha z hz ↦ ?_⟩
  all_goals obtain ⟨n, hn', m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  all_goals obtain rfl := ZFSet.mem_singleton.mp hn'
  · exact ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
  · exact ⟨m, hm, rfl⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨t, ht, hst, hmt, htc⟩ := exists_const_extension hs hb m
  obtain ⟨ξ, x, y', h1, h2, htx, h3⟩ := hdense O hO ha t ht hst
  refine ⟨ξ, y', h1, mem_runs.mpr ⟨(ZFSet.pair_mem_prod.mp (hYs h1)).1, hn, hm, x, h2,
    fun i hi hni ↦ htx (htc i (hmt hi) fun his ↦ ?_)⟩, h3⟩
  rw [hl] at his
  exact ZFSet.mem_irrefl _ (hni (zfNat_subset_iff.mpr (le_max_right k l) his))

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. Its first step gives a
model `M` with labels `d`, and each later stage is nice or locally compatible. If the parameter `s`
is false, then the iteration preserves the Souslin trees of `M₀`; if it is true, then the last model
has no Souslin trees. -/
private theorem exists_qset_model (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ (M : CTM.{u}) (d : EscapeData.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G),
      GCHIn M.carrier ∧ d.In M.carrier ∧ d.W = aleph1In M.carrier ∧
      IsCountableIn M.carrier d.F ∧ ∅ ∈ d.F ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier))
          (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) s (M.extend _ hK).carrier
          (B.rel hβ K) ∨
        ∃ J ∈ (M.extend _ hK).carrier, ∃ V ∈ (M.extend _ hK).carrier,
          IsCountableIn (M.extend _ hK).carrier J ∧
            LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) J V) ∧
      M₀.carrier ⊆ (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ExistsQSetIn (M.extend _ hG).carrier ∧ ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (s → ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      (¬ s → ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T) := by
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
  obtain ⟨B, hRet, hB, hm⟩ := exists_nice_or_narrow M hGCH hd hW hI s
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
  obtain ⟨hnon, hcov⟩ := hm G hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  -- The Cohen reals still have long runs.
  have hTemp : B.TemperedAt d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, -⟩
    · exact .inr (h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2)
    · exact .inl ⟨c, hc, h⟩
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have h := Book.catchesLabelled_extend hd hW (hsub₀ hj) hJ (fun O hO ↦ ?_)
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
  refine ⟨M, d, B, G, hG, hGCH, hd, hW, hdF ▸ hFc₀.in_larger_model hsub₀,
    hdF ▸ empty_mem_finSubsetsIn hω₀, fun β hβ K hK ↦ (hB β hβ K hK).imp_right (·.1),
    hsub₀.trans hMN, hc, hp,
    ⟨cantorRealsIn M₀.carrier, hMN (hsub₀ hX₀), fun h ↦ ?_, ?_⟩, hcov, hnon,
    hruns.boundingNumberEqAleph1In (hMN hd.l) hlf,
    hruns.splittingNumberEqAleph1In (hMN hd.l) hlf,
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
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, hC⟩
    · obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc h.func fun n _ A hA hAn ↦
        hC {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff h1).mp hA).2 n hAn

/-- There is a model with an uncountable `Q`-set and a Souslin tree in which `𝔟 = 𝔰 = ℵ₁`,
`cov(ℳ), non(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qset_smallBounding_souslinTree : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
    SplittingNumberEqAleph1In N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, _, _, G, hG, -, -, -, -, -, -, hsub, h1, h2, h3, h4, h5, h6, h7, -, h8⟩ :=
    exists_qset_model False M₀ hGCH
  exact ⟨M.extend _ hG, h1, h2, h3, h4, h5, h6, h7, T, hsub hT, h8 id T hT hST⟩

/-- There is a model with an uncountable `Q`-set and no Souslin tree in which `𝔟 = 𝔰 = ℵ₁`,
`cov(ℳ), non(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qset_smallBounding_noSouslin : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
    SplittingNumberEqAleph1In N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, _, _, G, hG, -, -, -, -, -, -, -, h1, h2, h3, h4, h5, h6, h7, h8, -⟩ :=
    exists_qset_model True M₀ hGCH
  exact ⟨M.extend _ hG, h1, h2, h3, h4, h5, h6, h7, h8 trivial⟩

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set. The
argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_qset_narrow (sh : Bool) :
    (withQSet true false true true true false false sh).Realised.{u} := by
  obtain ⟨N, hc, hp, hQ, hcov, hn, hb, hs, hT⟩ : ∃ N : CTM.{u},
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
    cases sh with
    | false =>
      obtain ⟨N, h1, h2, h3, h4, h5, h6, h7, h8⟩ := exists_ctm_qset_smallBounding_souslinTree.{u}
      exact ⟨N, h1, h2, h3, h4, h5, h6, h7, by simp [h8]⟩
    | true =>
      obtain ⟨N, h1, h2, h3, h4, h5, h6, h7, h8⟩ := exists_ctm_qset_smallBounding_noSouslin.{u}
      exact ⟨N, h1, h2, h3, h4, h5, h6, h7, by simp [h8]⟩
  refine realised_withQSet N ?_ hT hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
