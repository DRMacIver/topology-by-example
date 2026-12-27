/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.FilteredReals.Internal
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.SouslinFree.Model
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FilteredReals.MildIterations
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Souslin's hypothesis with a filtration of the reals

Iterate countable posets and Souslin trees with finite supports in `ω₂` steps over the constructible
universe. In the last model there is no Souslin tree and no uncountable `Q`-set, the first Cohen
reals remain nonmeagre, and `cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. The subsets of `ω` have a filtration of
length `ω₂` with countable traces. The iteration is the one of
`TopologyByExample.Forcing.SouslinFree.Model`, with questions about all finite binary sequences and
all natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- A relation which settles all questions in a set settles those in each subset. -/
private theorem settles_subset {N : Set ZFSet.{u}} {W I J R : ZFSet.{u}} (h : Settles N W I R)
    (hJ : J ⊆ I) : Settles N W J R := by
  intro E hE hEs hm ζ hζ
  obtain ⟨ζ', hζ', hle, h⟩ := h E hE (fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hEs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hJ hb⟩) (fun ζ hζ η hη hle i _ hi ↦
      hm ζ hζ η hη hle i (ZFSet.pair_mem_prod.mp (hEs hi)).2 hi) ζ hζ
  exact ⟨ζ', hζ', hle, fun i hi ↦ h i (hJ hi)⟩

/-- There is a model of Souslin's hypothesis without uncountable `Q`-sets in which
`non(ℳ) = ℵ₁`, `cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`, and in which the subsets of `ω` have a
filtration of length `ω₂` with countable traces. -/
theorem exists_ctm_noSouslin_noQSet_tracedFiltration :
    ∃ N : CTM.{u}, ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      TracedFiltrationIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  let d := plainData M.carrier
  let I : ZFSet.{u} := rndBinSeqs ∪ ZFSet.omega
  have hW := aleph1In_mem (M := M.carrier)
  have hS := rndBinSeqs_mem (M := M.carrier)
  have hSc := isCountableIn_rndBinSeqs (M := M.carrier)
  have hI : I ∈ M.carrier := union_mem hS omega_mem
  have hIc : IsCountableIn M.carrier I :=
    isCountableIn_union hS omega_mem hSc isCountableIn_omega
  have hSI : rndBinSeqs.{u} ⊆ I := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hωI : ZFSet.omega.{u} ⊆ I := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hd : d.In M.carrier := plainData_in
  have h1W : ({∅} : ZFSet.{u}) ⊆ aleph1In M.carrier := fun x hx ↦
    (ZFSet.mem_singleton.mp hx) ▸ omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨B, hBn, hBr⟩ := Book.exists_nice (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH True (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hW, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _, prod_mem hW hI⟩)
  have hready : B.Ready d I True :=
    { data := hd
      index := rfl
      small := hasInjectionIn_of_subset hd.Z h1W
      zero_label := ZFSet.mem_singleton.mpr rfl
      zero_finite := ZFSet.mem_singleton.mpr rfl
      questions := hI
      returns := Book.Returns.values hBr }
  have hmild (J : ZFSet.{u}) (hJ : J ⊆ I) : B.Mild J := fun β hβ hg K hK ↦ by
    obtain ⟨c, hc, e, -, -, h⟩ := hBn β hβ hg K hK
    exact h.imp (fun h ↦ ⟨c, hc, coloured_of_linked h.1⟩) fun h ↦ settles_subset h.2 hJ
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  -- Every earlier stage is a submodel in which the continuum hypothesis holds.
  have hstage {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  have hcatch {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {r E : ZFSet.{u}}
      (hE : ∀ e ∈ E, e ⊆ rndBinSeqs) (hr : r ∈ (M.extend _ (hstage hγ)).carrier)
      (h : Catches (aleph1In M.carrier) r E (M.extend _ (hstage hγ)).carrier) :
      Catches (aleph1In M.carrier) r E N.carrier :=
    Book.catches_extend hS hSc (hmild _ hSI) hE (B.index_lt hγ) (hstage hγ) hr h _
      (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  have hstage1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (M.extend _ (hstage hγ)).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) (hstage hγ)
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have hnon : MeagreUniformityEqAleph1In N.carrier := by
    obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones (B.chIn_stage hCH h0 (hstage h0))
    rw [hstage1 h0] at hxf hc
    have hKN := Book.extend_mono B.index_top (B.index_lt h0)
      (isOrdinal_aleph2In.isTransitive _ h0) hG (hstage h0)
    have h := hcatch h0 (fun _ ↦ subset_of_mem_cones)
      (segments_mem (hstage1 h0 ▸ aleph1In_mem) hx) hc
    refine Catches.meagreUniformityEqAleph1In (x := x) (hKN hx) ?_ (h1.symm ▸ h)
    rw [h1]
    refine ⟨fun z hz ↦ ?_, hxf.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hKN hy, hyf⟩⟩
  have hQ : ¬ ExistsQSetIn N.carrier := by
    rintro ⟨X, hX, hXu, hXQ⟩
    obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
    have hr := segments_mem (N := N.carrier) aleph1In_mem hx
    rw [h1] at hr
    obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [segments (aleph1In M.carrier) x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hr, _, prod_mem hW hS, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hS (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hS omega_mem hW hSc
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
    have hrK := h (hstage hγ) _ (List.mem_singleton.mpr rfl)
    have hKN := Book.extend_mono B.index_top (B.index_lt hγ)
      (isOrdinal_aleph2In.isTransitive _ hγ) hG (hstage hγ)
    obtain ⟨A, hA, hAW, hAu, hc⟩ := exists_catches_rowsOff (B.chIn_stage hCH hγ (hstage hγ))
      rndBinSeqs_mem isCountableIn_rndBinSeqs hrK
    rw [hstage1 hγ] at hAW hAu hc
    have h := hcatch hγ (fun _ ↦ subset_of_mem_rowsOff) hrK hc
    exact Catches.not_isQSetIn hx hxi (hKN hA) (h1.symm ▸ hAW) (h1.symm ▸ hAu) (h1.symm ▸ h) hXQ
  obtain ⟨hc, hp⟩ := hready.cardinals hGCH hG
  exact ⟨N, hready.not_existsBinarySouslinTreeIn trivial hIc hG, hQ, hnon,
    hready.not_meagreCoveringEqAleph1In hG, hc, hp,
    Book.tracedFiltrationIn hCH (hmild _ hωI) hG⟩

/-- The profile with `𝔰 = 𝔟 = non(ℳ) = ℵ₁`, `𝔡 = cov(ℳ) = 2^ℵ₁ = 𝔠 = ℵ₂`, Souslin's hypothesis and
no uncountable `Q`-set, together with a filtration of the reals of length `ω₂` with countable
traces. -/
theorem UniverseProfile.exists_noSouslin_cohen_tracedFiltration : ∃ N : CTM.{u},
    (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ TracedFiltrationIn N.carrier := by
  obtain ⟨M, hST, hQ, hn, hcov, hc, hp, hA⟩ := exists_ctm_noSouslin_noQSet_tracedFiltration.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, holds_withoutTree ?_ hST hQ, hc, hA⟩
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing
