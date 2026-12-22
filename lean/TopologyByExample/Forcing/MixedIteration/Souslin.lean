/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Book
public import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Destroying Souslin trees in an iteration

A filter on a Souslin tree which meets the `ℵ₁` dense sets of nodes above each level gives a
cofinal branch, which a Souslin tree does not have. Hence a finite-support iteration of length
`ω₂` which uses names for all Souslin trees has none in its final model.

A Souslin tree of the final model already belongs to an earlier stage, because it is coded by a
relation on `ω₁`. It is a Souslin tree there, because an uncountable antichain in the smaller model
remains uncountable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace IsBinarySouslinTreeIn

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

/-- Some family of `ℵ₁` dense sets of a Souslin tree is not met by any filter. -/
theorem exists_not_filter (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) :
    ∃ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) ∧
      (∀ D ∈ 𝒟, (b3SouslinTreePoset T hTN hT).IsDense D) ∧
      ∀ H ∈ N, H ⊆ T →
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (b3SouslinTreePoset T hTN hT).Le r p ∧
          (b3SouslinTreePoset T hTN hT).Le r q) →
        ¬ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  obtain ⟨h0, -⟩ := souslinTree_empty_and_inj hTN hT
  have hle (s t : ZFSet.{u}) := b3SouslinTreePoset_le_iff hTN hT (s := s) (t := t)
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, h𝒟m⟩ := souslinTree_dense_family hTN hT h0
  refine ⟨𝒟, h𝒟, h𝒟i, h𝒟d, fun H hH hHT hd hm ↦ ?_⟩
  have hfun {s : ZFSet.{u}} (hs : s ∈ H) : ∃ α ∈ aleph1In N, ZFSet.IsFunc α (zfNat.{u} 2) s :=
    hT.1 s (hHT hs)
  have hlev (α : ZFSet.{u}) (hα : α ∈ aleph1In N) : ∃ s ∈ H, α ∈ dom s := by
    obtain ⟨s, hs, hsD⟩ := hm _ (h𝒟m α hα)
    exact ⟨s, hs, (ZFSet.mem_sep.mp hsD).2⟩
  have hB : ZFSet.IsFunc (aleph1In N) (zfNat.{u} 2) (ZFSet.sUnion H) := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨γ, hγ, hsf⟩ := hfun hs
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ hξ, hb⟩
    · obtain ⟨s, hs, hαs⟩ := hlev α hα
      obtain ⟨b, hb⟩ := mem_dom.mp hαs
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hs, hb⟩, fun c hc ↦ ?_⟩
      obtain ⟨t, ht, hc⟩ := ZFSet.mem_sUnion.mp hc
      obtain ⟨r, hr, hrs, hrt⟩ := hd s hs t ht
      obtain ⟨_, -, hrf⟩ := hfun hr
      exact (isFunction_of_isFunc hrf).2 _ _ _ (((hle _ _).mp hrt).2.2 hc)
        (((hle _ _).mp hrs).2.2 hb)
  refine souslinTree_no_cofinal_branch hTN hT (sUnion_mem hH) hB fun α hα ↦ ?_
  obtain ⟨s, hs, hαs⟩ := hlev α hα
  have he : restrict (ZFSet.sUnion H) α =
      ZFSet.sep (fun p ↦ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
    obtain ⟨δ, hδ, hsf⟩ := hfun hs
    have hαδ : α ∈ δ := dom_eq_of_isFunc hsf ▸ hαs
    ext z
    rw [mem_restrict, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, γ, hγ, b, rfl⟩
      obtain ⟨c, hc, -⟩ := hsf.2 γ ((isOrdinal_aleph1In.mem hδ).isTransitive _ hαδ hγ)
      obtain rfl := (isFunction_of_isFunc hB).2 _ _ _ hz (ZFSet.mem_sUnion.mpr ⟨s, hs, hc⟩)
      exact ⟨hc, γ, hγ, b, (ZFSet.pair_mem_prod.mp (hsf.1 hc)).2, rfl⟩
    · rintro ⟨hz, γ, hγ, b, -, rfl⟩
      exact ⟨ZFSet.mem_sUnion.mpr ⟨s, hs, hz⟩, γ, hγ, b, rfl⟩
  exact he ▸ hT.2.2.1 s (hHT hs) α hαs

/-- A Souslin tree is a Souslin tree in each smaller model with the same
first uncountable cardinal. -/
theorem anti {N' : Set ZFSet.{u}} [TransitiveModel N'] (hs : N ⊆ N')
    (h1 : aleph1In N' = aleph1In N) (hT : IsBinarySouslinTreeIn N' T) :
    IsBinarySouslinTreeIn N T := by
  obtain ⟨h2, h3, h4, h5, h6, h7⟩ := hT
  rw [h1] at h2 h6
  refine ⟨h2, h3, h4, h5, h6, fun A hA hAT ha ↦ ?_⟩
  by_contra hc
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  refine not_isCountableIn_aleph1In (M := N') ?_
  rw [h1]
  exact hasInjectionIn_trans (hs aleph1In_mem) (hs hA) omega_mem ⟨i, hs hi, hii⟩
    (h7 A (hs hA) hAT ha)

end IsBinarySouslinTreeIn

namespace FilteredBook

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- Suppose the book uses each name which satisfies `A` at all late stages, and that every order
on `ω₁` induced by a map onto a Souslin tree of the final model has such a name which is
admissible. Then the final model has no Souslin tree. -/
theorem not_existsBinarySouslinTreeIn {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α → A α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G)
    (hname : ∀ T ∈ (M.extend _ hG).carrier,
      @IsBinarySouslinTreeIn (M.extend _ hG).carrier (M.extend _ hG).model T →
      ∀ π ∈ (M.extend _ hG).carrier, ∀ l ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) T π → apply π ∅ = ∅ →
      (∀ p ∈ T, ∃ ξ ∈ aleph1In M.carrier, apply π ξ = p) →
      l ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ l ↔ apply π η ⊆ apply π ξ) →
      ∃ F ∈ fsNicePreorders M.carrier, ∃ α₀ ∈ aleph2In M.carrier,
        ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          A α (fsIterLe M.carrier book α) F ∧
          FSStageGood M.carrier α (fsIterLe M.carrier book α) F ∧
          fsEvalRel M.carrier F (genericSet (stage M hb hbf hα)
            {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = l) :
    ¬ @ExistsBinarySouslinTreeIn (M.extend _ hG).carrier (M.extend _ hG).model := by
  have hNT : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
  rintro ⟨T, hTN, hT⟩
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
  obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := exists_filter hb hbf hhit hG
    (b3SouslinTreePoset T hTN hT) (h1 ▸ (souslinTree_empty_and_inj hTN hT).2)
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ hname T hTN hT π hπ l hl hπf hπ0 hπs hls
      fun ξ hξ η hη ↦ (hlπ ξ hξ η hη).trans ((b3SouslinTreePoset_le_iff hTN hT).trans
        ⟨fun h ↦ h.2.2, fun h ↦ ⟨apply_mem_codomain hπf hξ, apply_mem_codomain hπf hη, h⟩⟩))
    h𝒟 (h1 ▸ h𝒟i) h𝒟d
  exact hno H hH hHT hHd hHm

/-- Each relation on `ω₁` in the final model belongs to the extensions by all late stages. -/
theorem exists_stage_mem {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G) {X : ZFSet.{u}}
    (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α →
      X ∈ (M.extend _ (isGeneric_stage M hb hbf hα hG)).carrier := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨F, hF, hFτ⟩ := exists_nice hb hbf hτ hτn
  obtain ⟨β, hβ, hFs⟩ := fsNicePreorder_support_bound hF
  refine ⟨β, hβ, fun α hα hβα ↦ ?_⟩
  have hK := isGeneric_stage M hb hbf hα hG
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  rw [← hFτ G hG hXs, ← evalRel_eq hb hbf hα hβ hβα hFs hG hK rfl]
  exact fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
    (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- A Souslin tree of the final model belongs to the extensions by all late stages, and is a
Souslin tree there. -/
theorem exists_stage_souslinTree {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G)
    {T : ZFSet.{u}} (hTN : T ∈ (M.extend _ hG).carrier)
    (hT : @IsBinarySouslinTreeIn (M.extend _ hG).carrier (M.extend _ hG).model T) :
    ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α →
      T ∈ (M.extend _ (isGeneric_stage M hb hbf hα hG)).carrier ∧
      @IsBinarySouslinTreeIn (M.extend _ (isGeneric_stage M hb hbf hα hG)).carrier
        (M.extend _ (isGeneric_stage M hb hbf hα hG)).model T := by
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = w := ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have h2w : zfNat.{u} 2 ⊆ w := fun x hx ↦ omega_subset_aleph1In
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hdd : ZFSet.prod w (zfNat 2) ∈ M.carrier :=
    prod_mem hw (trans omega_mem (zfNat_mem_omega 2))
  -- code the entries of the nodes by countable ordinals
  obtain ⟨c, hc, hcf, hci⟩ : HasInjectionIn M.carrier (ZFSet.prod w (zfNat 2)) w :=
    hasInjectionIn_trans hdd (prod_mem hw hw) hw
      (hasInjectionIn_of_subset hdd fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, h2w hb⟩)
      (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨h0, hTi⟩ := souslinTree_empty_and_inj hTN hT
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn hTN aleph1In_mem h0 hTi
  rw [h1] at hπf hπs
  have hπi := isFunction_of_isFunc hπf
  have hTw {t : ZFSet.{u}} (ht : t ∈ T) : t ⊆ ZFSet.prod w (zfNat 2) := fun z hz ↦ by
    obtain ⟨α, hα, htf⟩ := hT.1 t ht
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨
      isOrdinal_aleph1In.isTransitive _ (show α ∈ w from h1 ▸ hα) ha, hb⟩
  let R (ξ η : ZFSet.{u}) := ∃ t ∈ T, ZFSet.pair ξ t ∈ π ∧ ∃ z ∈ t, ZFSet.pair z η ∈ c
  have hR : Definable2 N R :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 0
      (PureDelta0.pair_mem 0 3 6)))).toDefinable2 (M := N) [T, π, c]
      (by simp [show T ∈ N from hTN, show π ∈ N from hπ, hsN hc])).of_iff fun _ _ ↦ Iff.rfl
  let X := ZFSet.pairSep R w w
  have hXmem {ξ η : ZFSet.{u}} : ZFSet.pair ξ η ∈ X ↔ ξ ∈ w ∧ η ∈ w ∧ R ξ η := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, η, hb, rfl, h⟩⟩
  obtain ⟨β, hβ, hβX⟩ := exists_stage_mem hb hbf hG
    (pairSep_mem (M := N) hR (hsN hw) (hsN hw)) fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨β, hβ, fun α hα hβα ↦ ?_⟩
  have hK := isGeneric_stage M hb hbf hα hG
  let K := (M.extend _ hK).carrier
  have hKT : TransitiveModel K := (M.extend _ hK).model
  have hsK : M.carrier ⊆ K := subset_genericExtension _ hK.one_mem
  have hKN : K ⊆ N := fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _)
    (ZFSet.mem_insert_of_mem _ hα) (isOrdinal_aleph2In.isTransitive _ hα) hK hG rfl
  have hXK : X ∈ K := hβX α hα hβα
  -- recover the nodes from their codes
  let S (t ξ : ZFSet.{u}) := ∀ z ∈ ZFSet.prod w (zfNat 2),
    z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X
  have hnode {ξ t z : ZFSet.{u}} (ht : ZFSet.pair ξ t ∈ π) (hz : z ∈ ZFSet.prod w (zfNat 2)) :
      z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X := by
    obtain ⟨hξ, htT⟩ := ZFSet.pair_mem_prod.mp (hπf.1 ht)
    constructor
    · intro hzt
      obtain ⟨η, hη, -⟩ := hcf.2 z hz
      have hηw := (ZFSet.pair_mem_prod.mp (hcf.1 hη)).2
      exact ⟨η, hηw, hη, hXmem.mpr ⟨hξ, hηw, t, htT, ht, z, hzt, hη⟩⟩
    · rintro ⟨η, hηw, hη, h⟩
      obtain ⟨-, -, t', ht'T, ht', z', hz', hη'⟩ := hXmem.mp h
      obtain rfl := hπi.2 _ _ _ ht ht'
      exact hci z hz z' (hTw ht'T hz') η hηw hη hη' ▸ hz'
  have hTK : T ∈ K := by
    have hpow := powersetIn_mem (M := K) (hsK hdd)
    have he : T = ZFSet.sep (fun t ↦ ∃ ξ ∈ w, S t ξ)
        (powersetIn K (ZFSet.prod w (zfNat 2))) := by
      ext t
      rw [ZFSet.mem_sep, mem_powersetIn (hsK hdd)]
      constructor
      · intro ht
        obtain ⟨ξ, hξ, hξt⟩ := hπs t ht
        have hn := fun z hz ↦ hnode (z := z) hξt hz
        refine ⟨⟨?_, hTw ht⟩, ξ, hξ, hn⟩
        have he : t = ZFSet.sep (fun z ↦ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X)
            (ZFSet.prod w (zfNat 2)) := ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨hTw ht h, (hn z (hTw ht h)).mp h⟩, fun h ↦ (hn z h.1).mpr h.2⟩
        rw [he]
        exact sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.pair_mem 4 0 5))).toDefinable1 (M := K) [w, c, ξ, X]
          (by simp [hsK hw, hsK hc, hsK (trans hw hξ), hXK])).of_iff fun _ _ ↦ Iff.rfl) (hsK hdd)
      · rintro ⟨⟨-, ht⟩, ξ, hξ, h⟩
        obtain ⟨t', ht', -⟩ := hπf.2 ξ hξ
        have ht'T := (ZFSet.pair_mem_prod.mp (hπf.1 ht')).2
        have : t = t' := ZFSet.ext fun z ↦
          ⟨fun hz ↦ (hnode ht' (ht hz)).mpr ((h z (ht hz)).mp hz),
            fun hz ↦ (h z (hTw ht'T hz)).mpr ((hnode ht' (hTw ht'T hz)).mp hz)⟩
        exact this ▸ ht'T
    rw [he]
    have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∀ z ∈ ρ 2, z ∈ ρ 0 ↔
        ∃ η ∈ ρ 1, ZFSet.pair z η ∈ ρ 3 ∧ ZFSet.pair ξ η ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 0 2).iff (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 2 0 7)))))
    exact sep_mem_of_definable ((hS.toDefinable1 (M := K) [w, ZFSet.prod w (zfNat 2), c, X]
      (by simp [hsK hw, hsK hdd, hsK hc, hXK])).of_iff fun _ _ ↦ Iff.rfl) hpow
  have h1K : aleph1In K = w := ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hK
  exact ⟨hTK, IsBinarySouslinTreeIn.anti hKN (h1.trans h1K.symm) hT⟩

end FilteredBook

end TopologyByExample.Forcing
