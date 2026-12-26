/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.TightnessKept.Steps
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.Runs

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

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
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

/-- The iteration over a model `M` prepared by adding Cohen reals to `M₀`. Each stage is nice or
locally compatible. In every extension `𝔠 = ℵ₂` and `𝔟 = 𝔰 = ℵ₁`, the numbers `cov(ℳ)` and `non(ℳ)`
are larger than `ℵ₁`, the reals of `M₀` form an uncountable `Q`-set, and there are no Souslin trees
if and only if `sh` holds. -/
theorem exists_narrow_book {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : Pattern.Prepared M₀ M d)
    (sh : Bool) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier))
          (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) sh (M.extend _ hK).carrier
          (B.rel hβ K) ∨
        ∃ J ∈ (M.extend _ hK).carrier, ∃ V ∈ (M.extend _ hK).carrier,
          IsCountableIn (M.extend _ hK).carrier J ∧
            LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) J V) ∧
      (∀ G (hG : IsGeneric (B.poset B.index_top) G), ContinuumEqAleph2In (M.extend _ hG).carrier) ∧
      (Pattern.splitBD true true true).CodeAt (M := M) sh (B.poset B.index_top) := by
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hW := h.index
  have hω := omega_mem (M := M₀.carrier)
  have hωω := prod_mem hω hω
  have hFc := h.countable hωω
    (hasInjectionIn_card_prod_self hω (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have hI := prod_mem (h.sub hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hRet, hB, hm⟩ := exists_nice_or_narrow M h.gch hd hW hI sh
  have hr := h.ready hI hRet
  have hTemp : B.TemperedAt d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, -⟩
    · exact .inr (h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2)
    · exact .inl ⟨c, hc, h⟩
  refine ⟨B, fun β hβ K hK ↦ (hB β hβ K hK).imp_right (·.1),
    fun G hG ↦ (hr.cardinals h.gch hG).1, h.codeAt hr hFc fun G hG ↦ ?_⟩
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have hc := Book.catchesLabelled_extend hd hW hj hJ (fun O hO ↦ ?_)
        (fun y hy k hk ↦ ?_) (h.sub hωω) hFc hTemp (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ spined_runs (N := M.carrier) (W := d.W))
        (hW ▸ h.escapes.catchesLabelled_runs hd hk hb) _ B.index_top G hG
      · rw [h1N, ← hW] at *
        exact hc.catches hr.zero_label hr.zero_finite
      · rw [h.finite, mem_finSubsetsIn_iff hω] at hO
        obtain ⟨hOω, hOf⟩ := hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · rw [h.labels] at hy
        rw [h.finite, mem_finSubsetsIn_iff hω]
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
    rw [h.points] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  refine ⟨iff_of_true rfl (hruns.splittingNumberEqAleph1In (hMN hd.l) hlf),
    hruns.boundingNumberEqAleph1In (hMN hd.l) hlf, iff_of_true rfl (hm G hG).1,
    fun hs T hT hST ↦ ?_⟩
  refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
    (fun β hβ hg K hK ↦ ?_) B.index_top hG hT hST
  rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, hC⟩
  · obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [hW] at hcf hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
  · exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc h.func fun n _ A hA hAn ↦
      hC {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff h1).mp hA).2 n hAn

/-- A model with an uncountable `Q`-set in which `𝔟 = 𝔰 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_qset_narrow (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨M₀, M, d, h⟩ := Pattern.exists_prepared.{u}
  obtain ⟨B, -, hc, hB⟩ := exists_narrow_book h sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  exact ⟨M.extend _ hG, hB.holds hG, hc G hG⟩

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set. The
argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_qset_narrow (sh : Bool) :
    (withQSet true false true true true false false sh).Realised.{u} :=
  let ⟨N, h, _⟩ := exists_qset_narrow sh
  ⟨N, h⟩

end TopologyByExample.Forcing
