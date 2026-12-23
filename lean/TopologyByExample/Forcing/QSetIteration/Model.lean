/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Universe.QSet
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Universe.QSet

/-!
# An uncountable `Q`-set with `cov(ℳ) > ℵ₁` and `non(ℳ) = ℵ₁`

Start with a model of `GCH`, add `ω₁` Cohen reals, and iterate `ω₂` times with finite supports,
using all posets of size `ℵ₁` which have a countable directed colouring with a linking label. In
the last model the reals of the first model form an uncountable `Q`-set, `cov(ℳ) = 𝔠 = ℵ₂`, and
the `ω₁` Cohen reals are not meagre, so that `non(ℳ) = ℵ₁`.

* `exists_qset_iteration`: the iteration with its data, from which further properties of the last
  model can be derived.
* `exists_ctm_qset_souslinTree`: the posets are `σ`-centred, so a Souslin tree of the first model
  is preserved.
* `exists_ctm_qset_not_souslinTree`: if the iteration also uses all Souslin trees, then the last
  model has none. Souslin trees add no reals, so they do not affect the rest of the argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A countable poset has a linked colouring, with an injective colouring and constant labels. -/
private theorem exists_linked_of_countable {N : Set ZFSet.{u}} [TransitiveModel N]
    {d : EscapeData.{u}} (hd : d.In N) (hZ : ∅ ∈ d.Z) (hF : ∅ ∈ d.F) (Q : ForcingPoset N)
    (hQ : IsCountableIn N Q.P) : ∃ c ∈ N, ∃ e ∈ N, LinkedPoset d Q c e := by
  obtain ⟨c, hc, hcf, hci⟩ := hQ
  have hem {p z : ZFSet.{u}} : ZFSet.pair p z ∈ ZFSet.pairSep (fun _ z ↦ z = ∅) Q.P d.Z ↔
      p ∈ Q.P ∧ z = ∅ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hp, rfl⟩
      exact ⟨p, hp, ∅, hZ, rfl, rfl⟩
  have he : Definable2 N (fun _ z ↦ z = ∅) :=
    ((PureDelta0.eq 1 2).toDefinable2 (M := N) [∅] (by simp [empty_mem N])).of_iff
      fun _ _ ↦ Iff.rfl
  refine ⟨c, hc, _, pairSep_mem he Q.P_mem hd.Z, hcf, ⟨fun z hz ↦ ?_, fun p hp ↦ ⟨∅,
    hem.mpr ⟨hp, rfl⟩, fun z hz ↦ (hem.mp hz).2⟩⟩, fun n hn p hp q hq hpn hqn ↦ ?_,
      fun p q hpq n hn hqn z _ _ ↦ ⟨∅, hF, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun r hr hrn _ _ _ _ ↦ ?_⟩⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain rfl := hci p hp q hq n hn hpn hqn
    exact ⟨p, hp, hpn, Q.le_refl p hp, Q.le_refl p hp⟩
  · obtain rfl := hci q hpq.mem_right r hr n hn hqn hrn
    exact ⟨p, hpq.mem_left, Q.le_refl p hpq.mem_left, hpq⟩

/-- A Souslin tree settles all questions in a countable set. -/
private theorem souslinTree_settling {N : Set ZFSet.{u}} [TransitiveModel N] {S I : ZFSet.{u}}
    (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) (hI : I ∈ N) (hc : IsCountableIn N I) :
    SettlingPoset I (b3SouslinTreePoset S hS hT) := by
  intro E hE hmono p hp
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hS hT
  have hP : Definable2 N (fun i x ↦ ZFSet.pair x i ∈ E) :=
    ((PureDelta0.pair_mem 1 0 2).toDefinable2 (M := N) [E] (by simp [hE])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hpx, h⟩ := hT.exists_settling hS hI hc hP
    (fun i hi y hy z hz hyz h ↦ hmono z y (hle.mpr ⟨hz, hy, hyz⟩) i hi h) hp
  exact ⟨x, hle.mpr ⟨hx, hp, hpx⟩, fun i hi ↦ (h i hi).imp id fun h r hr ↦
    h r (hle.mp hr).1 (hle.mp hr).2.2⟩

/-- A filter on a Souslin tree does not meet all levels. -/
private theorem souslinTree_no_filter {N : Set ZFSet.{u}} [TransitiveModel N] {T H : ZFSet.{u}}
    (hT : T ∈ N) (hST : IsBinarySouslinTreeIn N T) (hH : H ∈ N) (hHT : H ⊆ T)
    (hdir : ∀ s ∈ H, ∀ t ∈ H, ∃ r ∈ H, s ⊆ r ∧ t ⊆ r)
    (hmeet : ∀ α ∈ aleph1In N, ∃ s ∈ H, α ∈ dom s) : False := by
  have hfun {s : ZFSet.{u}} (hs : s ∈ H) : IsFunction s :=
    let ⟨_, _, h⟩ := hST.1 s (hHT hs); isFunction_of_isFunc h
  have huniq {s t a b c : ZFSet.{u}} (hs : s ∈ H) (ht : t ∈ H) (h : ZFSet.pair a b ∈ s)
      (h' : ZFSet.pair a c ∈ t) : b = c := by
    obtain ⟨r, hr, hsr, htr⟩ := hdir s hs t ht
    exact (hfun hr).2 a b c (hsr h) (htr h')
  have hB : ZFSet.IsFunc (aleph1In N) (zfNat 2) (ZFSet.sUnion H) := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨s, hs, hzs⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨γ, hγ, hsf⟩ := hST.1 s (hHT hs)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ hξ, hb⟩
    · obtain ⟨s, hs, hα⟩ := hmeet α hα
      obtain ⟨b, hb⟩ := mem_dom.mp hα
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hs, hb⟩, fun c hc ↦ ?_⟩
      obtain ⟨t, ht, hc⟩ := ZFSet.mem_sUnion.mp hc
      exact huniq ht hs hc hb
  refine souslinTree_no_cofinal_branch hT hST (sUnion_mem hH) hB fun α hα ↦ ?_
  obtain ⟨s, hs, hαs⟩ := hmeet α hα
  convert hST.2.2.1 s (hHT hs) α hαs using 1
  obtain ⟨γ, hγ, hsf⟩ := hST.1 s (hHT hs)
  have hαγ : α ∈ γ := dom_eq_of_isFunc hsf ▸ hαs
  ext z
  constructor
  · intro hz
    obtain ⟨hzB, δ, hδ, b, rfl⟩ := mem_restrict.mp hz
    obtain ⟨t, ht, hbt⟩ := ZFSet.mem_sUnion.mp hzB
    obtain ⟨c, hc, -⟩ := hsf.2 δ ((isOrdinal_aleph1In.mem hγ).isTransitive _ hαγ hδ)
    obtain rfl := huniq ht hs hbt hc
    exact ZFSet.mem_sep.mpr ⟨hc, δ, hδ, b, (ZFSet.pair_mem_prod.mp (hsf.1 hc)).2, rfl⟩
  · intro hz
    obtain ⟨hzs, δ, hδ, b, -, rfl⟩ := ZFSet.mem_sep.mp hz
    exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hs, hzs⟩, δ, hδ, b, rfl⟩

namespace Book.Ready

variable {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}} {s : Prop}
  {G : Set ZFSet.{u}}

/-- The last model satisfies `cov(ℳ) > ℵ₁`. -/
theorem not_meagreCoveringEqAleph1In (hr : B.Ready d I s)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  refine not_meagreCoveringEqAleph1In_of_countable_forcing fun P hP D hD hD1 hdense ↦ ?_
  obtain ⟨c, hc, e, he, hL⟩ :=
    exists_linked_of_countable (hr.data.mono hMN) hr.zero_label hr.zero_finite P hP
  have hR : Definable2 (M.extend _ hG).carrier (fun j q ↦ q ∈ j) :=
    ((PureDelta0.mem 1 0).toDefinable2 (M := (M.extend _ hG).carrier) [] (by simp)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHP, hH1, hHu, hHd, hHm⟩ := hr.exists_filter hG P (hL.hasCCC hc)
    (hasInjectionIn_trans P.P_mem hω h1 hP
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    (.inl ⟨c, hc, e, he, hL⟩) hD hD1 (pairSep_mem hR hD P.P_mem) fun j hj p hp ↦ by
      obtain ⟨q, hq, hqp⟩ := hdense j hj p hp
      exact ⟨q, hqp, ZFSet.mem_pairSep.mpr ⟨j, hj, q, hqp.mem_left, rfl, hq⟩⟩
  refine ⟨H, hH, hHP, hH1, hHu, hHd, fun j hj ↦ ?_⟩
  obtain ⟨q, hq, hjq⟩ := hHm j hj
  obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp hjq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨q, hq, h⟩

/-- If settling relations are used, then the last model has no Souslin trees. -/
theorem not_existsBinarySouslinTreeIn (hr : B.Ready d I s) (hs : s) (hI : IsCountableIn M.carrier I)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hT, hST⟩
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hT hST
  have hIN : IsCountableIn (M.extend _ hG).carrier I := hI.in_larger_model hMN
  have hR : Definable2 (M.extend _ hG).carrier (fun α t ↦ α ∈ dom t) :=
    ((PureDelta0.mem_dom 0 1).toDefinable2 (M := (M.extend _ hG).carrier) [] (by simp)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := hr.exists_filter hG (b3SouslinTreePoset T hT hST)
    (b3SouslinTreePoset_hasCCC T hT hST) (souslinTree_empty_and_inj hT hST).2
    (.inr ⟨hs, souslinTree_settling hT hST (hMN hr.questions) hIN⟩) h1
    (hasInjectionIn_of_subset h1 fun _ h ↦ h) (pairSep_mem hR h1 hT) fun α hα t ht ↦ by
      have hα1 := isLimitOrdinal_aleph1In.2.2 α hα
      obtain ⟨γ, hγ, htf⟩ := hST.1 t ht
      obtain ⟨β, hβ, hαβ, hγβ⟩ : ∃ β ∈ aleph1In (M.extend _ hG).carrier, α ∈ β ∧ γ ⊆ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hγ) with h | h | h
        · exact ⟨γ, hγ, (isOrdinal_aleph1In.mem hγ).isTransitive _ h (ZFSet.mem_insert _ _),
            fun _ h ↦ h⟩
        · exact ⟨γ, hγ, h ▸ ZFSet.mem_insert _ _, fun _ h ↦ h⟩
        · exact ⟨_, hα1, ZFSet.mem_insert _ _, (isOrdinal_aleph1In.mem hα1).isTransitive _ h⟩
      obtain ⟨r, hr, hrd, htr⟩ := hST.2.2.2.2.1 t ht β hβ (dom_eq_of_isFunc htf ▸ hγβ)
      exact ⟨r, hle.mpr ⟨hr, ht, htr⟩, ZFSet.mem_pairSep.mpr ⟨α, hα, r, hr, rfl, hrd ▸ hαβ⟩⟩
  refine souslinTree_no_filter hT hST hH hHP (fun s hs t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨r, hr, h, h'⟩ := hHd s hs t ht
    exact ⟨r, hr, (hle.mp h).2.2, (hle.mp h').2.2⟩
  · obtain ⟨q, hq, hαq⟩ := hHm α hα
    obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp hαq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨q, hq, h⟩

/-- The cardinal arithmetic of the last model. -/
theorem cardinals (hr : B.Ready d I s) (hGCH : GCHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M _
    (fsIter_hasCCC M B.mem B.func _ B.index_top) hasInjectionIn_fsDomain_aleph2 hGCH hG
  have hP := powersetIn_mem (omega_mem (M := (M.extend _ hG).carrier))
  have h2 : HasInjectionIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem fun h ↦
      hr.not_meagreCoveringEqAleph1In hG (chIn_implies_meagreCoveringEqAleph1In h)
  exact ⟨⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 h2⟩

end Book.Ready

/-- A poset on `ω₁` with centred colour classes is `σ`-centred. -/
private theorem isSigmaCentredIn_of_colours {N M : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel M] (Q : ForcingPoset N) (hQ : Q.P ∈ M) {c : ZFSet.{u}} (hc : c ∈ N)
    (hcf : ZFSet.IsFunc Q.P ZFSet.omega c)
    (h : CentredColours Q.P (b3FinSubsetsIn M Q.P) Q.le c) : IsSigmaCentredIn N Q := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hR : Definable2 N (fun n C ↦ ∀ ξ ∈ Q.P, ξ ∈ C ↔ ZFSet.pair ξ n ∈ c) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 0 1 4))).toDefinable2
      (M := N) [Q.P, c] (by simp [Q.P_mem, hc])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hω (powersetIn_mem Q.P_mem) hR
    fun n hn ↦ ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair ξ n ∈ c) Q.P, (mem_powersetIn Q.P_mem).mpr
      ⟨sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N) [n, c]
        (by simp [trans hω hn, hc])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem, ZFSet.sep_subset⟩,
          fun ξ hξ ↦ by simp [ZFSet.mem_sep, hξ]⟩
  have hFF := isFunction_of_isFunc hFf
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran_of_func hω hF hFf, fun C hC ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_ran.mp hC
    obtain ⟨hnω, hCP⟩ := ZFSet.pair_mem_prod.mp (hFf.1 hn)
    have hCP := ((mem_powersetIn Q.P_mem).mp hCP).2
    have hCn := hFR n hnω
    rw [apply_eq_of_mem hFF hn] at hCn
    refine ⟨hCP, fun A hA hAC hAf ↦ h n hnω A ?_ fun ξ hξ ↦ (hCn ξ (hCP (hAC hξ))).mp (hAC hξ)⟩
    exact b3_finSubset_mem_ground hQ hA (fun _ h ↦ hCP (hAC h)) hAf
  · obtain ⟨n, hn, -⟩ := hcf.2 p hp
    have hnω := (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
    exact ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hFF (dom_eq_of_isFunc hFf ▸ hnω)⟩,
      (hFR n hnω p hp).mpr hn⟩

/-- **The iteration over a model `M₀` of `GCH`, with its data.** The model `M` is the extension of
`M₀` by `ω₁` Cohen reals, with the data `d` of the corresponding escaping sequence, and `B` is a
bookkeeping function over `M` each value of which is linked or settles all questions. The labels
are the sets of natural numbers of `M₀`. If the parameter `s` is false, then the iteration preserves
the Souslin trees of `M₀`; if it is true, then the last model has no Souslin trees. -/
theorem exists_qset_iteration (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ (M : CTM.{u}) (d : EscapeData.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G),
      (M₀.carrier ⊆ M.carrier ∧ GCHIn M.carrier ∧ d.Z = powersetIn M₀.carrier ZFSet.omega ∧
        d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega ∧ (∃ j ∈ M.carrier, IsJoin d j) ∧
        B.Ready d (ZFSet.prod rndBinSeqs d.F) s ∧ B.Tame d (ZFSet.prod rndBinSeqs d.F)) ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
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
  have hS₀ : rndBinSeqs.{u} ∈ M₀.carrier := rndBinSeqs_mem
  have hF₀ := b3FinSubsetsIn_mem hω₀
  have hFc₀ : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F) := by
    rw [hdF]
    exact (isCountableIn_prod hS₀ hF₀ isCountableIn_rndBinSeqs hFc₀).in_larger_model hsub₀
  have hW : d.W = aleph1In M.carrier := hdW.trans h1₀.symm
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hNice, hRet⟩ := Book.exists_nice (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := ZFSet.prod rndBinSeqs d.F) M hGCH s
      (by
        simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
          forall_eq]
        exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem h1, hI, omega_mem, empty_mem M.carrier,
          prod_mem hd.W hI⟩)
  have hr : B.Ready d (ZFSet.prod rndBinSeqs d.F) s := by
    refine ⟨hd, hW, ?_, ?_, ?_, hI, Book.Returns.values hRet⟩
    · rw [hdZ, h1₀]
      exact HasInjectionIn.in_larger_model hCH₀ hsub₀
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  have hTame : B.Tame d (ZFSet.prod rndBinSeqs d.F) := by
    intro β hβ hg K hK
    obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg K hK
    exact h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hGCH hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  refine ⟨M, d, B, G, hG, ⟨hsub₀, hGCH, hdZ, hdF, ⟨j, hsub₀ hj, hJ⟩, hr, hTame⟩, hc, hp,
    ⟨cantorRealsIn M₀.carrier, hMN (hsub₀ hX₀), fun h ↦ ?_, ?_⟩,
    hr.not_meagreCoveringEqAleph1In hG, ?_, fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG,
    fun hs T hT hST ↦ ?_⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (hsub₀.trans hMN)
    rw [← h1₀, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (hsub₀ hX₀)) omega_mem hinj h)
  · refine hr.isQSetIn hG hsub₀ hdZ hdF hX₀ (fun _ h ↦ h) ?_
    rw [h1₀]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω₀) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH₀).in_larger_model hsub₀
  · have h := Book.escapes_extend hd hW (hsub₀ hj) hJ hFc hTame hesc _ B.index_top G hG
    refine h.meagreUniformityEqAleph1In (hd.mono hMN) (hW.trans h1N.symm) ?_ hr.zero_label
      hr.zero_finite
    rw [hdL]
    exact fun x hx ↦ have h := mem_cantorRealsIn.mp hx; mem_cantorRealsIn.mpr ⟨hMN h.1, h.2⟩
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)
    obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg K hK
    obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [hW] at hcf hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set, `cov(ℳ) > ℵ₁`,
`non(ℳ) = ℵ₁` and a Souslin tree. -/
theorem exists_ctm_qset_souslinTree : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    MeagreUniformityEqAleph1In N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, B, G, hG, ⟨hsub, -⟩, h1, h2, h3, h4, h5, -, h6⟩ :=
    exists_qset_iteration False M₀ hGCH
  exact ⟨_, h1, h2, h3, h4, h5, T, subset_genericExtension _ hG.one_mem (hsub hT),
    h6 id T hT hST⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set, `cov(ℳ) > ℵ₁`,
`non(ℳ) = ℵ₁` and no Souslin tree. -/
theorem exists_ctm_qset_not_souslinTree : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    MeagreUniformityEqAleph1In N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, B, G, hG, -, h1, h2, h3, h4, h5, h6, -⟩ := exists_qset_iteration True M₀ hGCH
  exact ⟨_, h1, h2, h3, h4, h5, h6 trivial⟩

end TopologyByExample.Forcing
