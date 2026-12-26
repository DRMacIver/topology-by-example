/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.CompactnessFails.LabelBook
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.MixedIteration.Book
import all TopologyByExample.Forcing.QSetIteration.Apply
import all TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Filters and `Q`-sets from the iteration with labels

Consider the iteration of `TopologyByExample.Forcing.CompactnessFails.LabelBook`, where every name
for a relation on `ω₁` occurs cofinally often.

* `Frame.IsLabelled.exists_filter`: in the final model, a poset of size at most `ℵ₁` whose copies on
  `ω₁` are settled has a filter which meets any `ℵ₁` given dense sets.
* `Frame.IsLabelled.isQSetIn`: the reals of a small inner model form a `Q`-set if the labels are its
  sets of natural numbers.

The proofs are adapted from `TopologyByExample.Forcing.MixedIteration.Book` and
`TopologyByExample.Forcing.QSetIteration.SeparatingPoset`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel HechlerSouslin

namespace Frame

private theorem below_mem {N : Set ZFSet.{u}} [TransitiveModel N] {o H R : ZFSet.{u}} (ho : o ∈ N)
    (hH : H ∈ N) (hR : R ∈ N) :
    ZFSet.sep (fun a ↦ ∃ ξ ∈ H, ZFSet.pair ξ a ∈ R) o ∈ N :=
  sep_mem_of_definable (by zfdef) ho

private theorem section_mem {N : Set ZFSet.{u}} [TransitiveModel N] {o E γ : ZFSet.{u}} (ho : o ∈ N)
    (hE : E ∈ N) (hγ : γ ∈ N) : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ E) o ∈ N :=
  sep_mem_of_definable (by zfdef) ho

namespace IsLabelled

variable {M : CTM.{u}} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book}
  {raw t L : ZFSet.{u}} {d : EscapeData.{u}} (h : IsLabelled hb hbf raw t d L)
  (hdW : d.W = aleph1In M.carrier) (hL : L ∈ M.carrier)
  {T : ForcingPoset M.carrier} (hTP : T.P = t)
  (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') (hT : HasCCC M.carrier T)
  (hhit : ∀ F ∈ smallNames M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
    ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply raw α = F)
  {G : Set ZFSet.{u}} (hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
    (ZFSet.mem_insert _ _)) G)
include h hdW hL hTP hTc hT hhit

/-- Each relation on `ω₁` in the final model is used at a late stage. -/
theorem exists_stage_of_relation {S : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {β : ZFSet.{u}}
    (hβ : β ∈ (wide M.carrier).L) :
    ∃ α, ∃ hα : α ∈ (wide M.carrier).L, β ∈ α ∧
      Labelled (M.extend _ ((wide M.carrier).isGeneric_stage hb hbf hα hG)).carrier
        (aleph1In M.carrier) t d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) L S
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book α) (genericSet ((wide M.carrier).before hb hbf hα)
          ((wide M.carrier).res G α))) ∧
      S ∈ (M.extend _ ((wide M.carrier).isGeneric_stage hb hbf hα hG)).carrier := by
  let I := wide M.carrier
  obtain ⟨F, hF, β', hβ', he⟩ := exists_smallName hb hbf (h.ccc hdW hL hTP hTc hT) hG hS hSs
  have ho : ZFSet.IsOrdinal I.L := I.L_ord
  have hu : β ∪ β' ∈ I.L := union_mem_of_isOrdinal ho hβ hβ'
  obtain ⟨α, hα, hγα, hrα⟩ := hhit F hF _ hu
  have hle {γ : ZFSet.{u}} (hγ : γ ∈ I.L) (hs : γ ⊆ β ∪ β') : γ ∈ α := by
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hα) with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hs (h ▸ hγα : β ∪ β' ∈ γ))).elim
    · exact (ZFSet.mem_asymm hγα (hs h)).elim
  have he' := he α hα (hle hβ' fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  have hK := I.isGeneric_stage hb hbf hα hG
  refine ⟨α, hα, hle hβ fun _ h ↦ ZFSet.mem_union.mpr (.inl h), ?_, ?_⟩
  · have := (h α hα).2 _ hK
    rwa [hrα, he'] at this
  · have := I.eval_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
      (F := F) (ZFSet.mem_sep.mp hF).1 (genericSet_mem_genericExtension _ hK.toIsFilter)
    rwa [he'] at this

/-- **Filters for settled posets.** In the final model consider a poset of size at most `ℵ₁`
whose copies on `ω₁` are settled. It has a filter which meets any `ℵ₁` given dense
sets. -/
theorem exists_filter {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hZ : d.Z ∈ M.carrier) (hZ1 : HasInjectionIn M.carrier d.Z (aleph1In M.carrier))
    (hadm : ∀ π ∈ (M.extend _ hG).carrier, ∀ l ∈ (M.extend _ hG).carrier,
      l ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ZFSet.IsFunc (aleph1In M.carrier) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In M.carrier, apply π ξ = p) →
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      Settled (M.extend _ hG).carrier (aleph1In M.carrier) t d
        (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) l)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  let I := wide M.carrier
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have hcc := h.ccc hdW hL hTP hTc hT
  have h1N : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ (hcc _ _) hG
  have h1 := aleph1In_mem (M := M.carrier)
  have h11 := prod_mem h1 h1
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  -- add the whole poset to the family
  obtain ⟨π, hπ, l, hl, E, hE, hπf, hπ0, hπs, hls, hlπ, hEs, hEd, hED⟩ :=
    FilteredBook.exists_transfer (N := N) Q hQ (𝒟 := 𝒟 ∪ {Q.P})
      (union_mem h𝒟 (singleton_mem Q.P_mem)) (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
        rfl))) (hasInjectionIn_union_aleph1 h𝒟 (singleton_mem Q.P_mem) h𝒟i
        (hasInjectionIn_trans (singleton_mem Q.P_mem) omega_mem aleph1In_mem
          (isCountableIn_singleton Q.P_mem)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))) fun D hD ↦ by
        rcases ZFSet.mem_union.mp hD with hD | hD
        · exact h𝒟d D hD
        · rw [ZFSet.mem_singleton.mp hD]
          exact fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
  rw [h1N] at hπf hπs hls hlπ hEs hEd hED
  have hA := hadm π hπ l hl hls hπf hπ0 hπs hlπ
  obtain ⟨hrefl, htop, htrans⟩ := hA.preorder hdW h0
  -- the witnesses for the relation
  let V := aleph1In M.carrier ∪ d.Z
  have hVM : V ∈ M.carrier := union_mem h1 hZ
  have hX := prod_mem h1 hVM
  have hXi : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) V) (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In h1 hVM
      (hasInjectionIn_refl h1) (hasInjectionIn_union_aleph1 h1 hZ (hasInjectionIn_refl h1) hZ1)
  have hXs {A Y : ZFSet.{u}} (hA : A ⊆ ZFSet.prod (aleph1In M.carrier) Y) (hY : Y ⊆ V) :
      A ⊆ ZFSet.prod (aleph1In M.carrier) V := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hA hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hY hb⟩
  obtain ⟨c, hcN, hcX, e, heN, heX, hset⟩ : ∃ c ∈ N, c ⊆ ZFSet.prod (aleph1In M.carrier) V ∧
      ∃ e ∈ N, e ⊆ ZFSet.prod (aleph1In M.carrier) V ∧ ∀ K : Set ZFSet.{u}, K ⊆ N → c ∈ K →
        e ∈ K → Settled K (aleph1In M.carrier) t d
          (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) l := by
    rcases hA with hA | ⟨c, hc, e, he, hce⟩
    · exact ⟨∅, empty_mem N, ZFSet.empty_subset _, ∅, empty_mem N, ZFSet.empty_subset _,
        fun K hK _ _ ↦ .inl (hA.anti hK)⟩
    · have hL := (hce.2.resolve_right fun h ↦ h.1).1
      have h1' := hL.colour.1
      have h2' := hL.label.1
      rw [hdW] at h1' h2'
      exact ⟨c, hc, hXs h1' fun _ h ↦ ZFSet.mem_union.mpr (.inl (omega_subset_aleph1In h)), e, he,
        hXs h2' fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun K hK h1 h2 ↦
          .inr ⟨c, h1, e, h2, hce.anti hK⟩⟩
  -- the stage which contains `E` and the witnesses
  have hFN : ({E} ∪ ({c} ∪ {e}) : ZFSet.{u}) ∈ N :=
    union_mem (singleton_mem hE) (union_mem (singleton_mem hcN) (singleton_mem heN))
  have h1i {x : ZFSet.{u}} (hx : x ∈ N) : HasInjectionIn N {x} (aleph1In N) :=
    hasInjectionIn_trans (singleton_mem hx) omega_mem aleph1In_mem (isCountableIn_singleton hx)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hFm {x : ZFSet.{u}} : x ∈ ({E} ∪ ({c} ∪ {e}) : ZFSet.{u}) ↔ x = E ∨ x = c ∨ x = e := by
    simp [ZFSet.mem_union]
  obtain ⟨β, hβ, hFβ⟩ := I.exists_stage hb hbf rfl (hcc _ _) hG hX hXi hFN (fun x hx ↦ by
      rcases hFm.mp hx with rfl | rfl | rfl
      exacts [hXs hEs fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hcX, heX])
    (hasInjectionIn_union_aleph1 (singleton_mem hE) (union_mem (singleton_mem hcN)
      (singleton_mem heN)) (h1i hE) (hasInjectionIn_union_aleph1 (singleton_mem hcN)
        (singleton_mem heN) (h1i hcN) (h1i heN)))
  obtain ⟨α, hα, hβα, hm, hlK⟩ := h.exists_stage_of_relation hdW hL hTP hTc hT hhit hG hl hls hβ
  have hK := I.isGeneric_stage hb hbf hα hG
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hKN : (M.extend _ hK).carrier ⊆ N := I.stage_subset_final hb hbf hα hG
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  have hβK : (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier ⊆
      (M.extend _ hK).carrier := I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs (I.isGeneric_stage hb hbf hβ hG) hK (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩)
  have hEK : E ∈ (M.extend _ hK).carrier := hβK (hFβ E (hFm.mpr (.inl rfl)))
  have hR : I.eval (apply book α) (genericSet (I.before hb hbf hα) (I.res G α)) =
      pad (aleph1In M.carrier) l I.W := by
    rcases hm with ⟨-, h'⟩ | ⟨h', -⟩
    exacts [h', (h' (hset _ hKN (hβK (hFβ c (hFm.mpr (.inr (.inl rfl)))))
      (hβK (hFβ e (hFm.mpr (.inr (.inr rfl))))))).elim]
  obtain ⟨H, hH, hHs, hHd, hHm⟩ := I.exists_stage_filter hb hbf isLimitOrdinal_aleph2In.2.2 hα
    (h.good hdW hα) hG hR.symm
  have hoW : aleph1In M.carrier ⊆ I.W := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  have hpad {ξ a : ZFSet.{u}} (ha : a ∈ aleph1In M.carrier) :
      ZFSet.pair ξ a ∈ pad (aleph1In M.carrier) l I.W ↔
        ξ ∈ I.W ∧ ZFSet.pair (ret (aleph1In M.carrier) ξ) a ∈ l := by
    rw [pair_mem_pad h0, ret_of_mem ha]
    exact and_congr_right fun _ ↦ and_iff_right (hoW ha)
  let H' := ZFSet.sep (fun a ↦ ∃ ξ ∈ H, ZFSet.pair ξ a ∈ pad (aleph1In M.carrier) l I.W)
    (aleph1In M.carrier)
  have hH' : H' ∈ N := below_mem (hsN h1) hH (pad_mem (hsN h1) hl (hsN I.W_mem))
  obtain ⟨ξ₀, hξ₀, -⟩ := hHm I.W (hsK I.W_mem) fun ξ hξ ↦ ⟨ξ, hξ, hξ, (pair_mem_pad h0).mpr
    ⟨hξ, hξ, hrefl _ (ret_mem h0)⟩⟩
  obtain ⟨H₁, hH₁, h3, h4, h5, h6, h7⟩ := b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH'
    ZFSet.sep_subset (ZFSet.mem_sep.mpr ⟨h0, ξ₀, hξ₀, (hpad h0).mpr ⟨hHs hξ₀,
      htop _ (ret_mem h0)⟩⟩) (fun a ha b hb ↦ by
        obtain ⟨ha, ξ, hξ, hξa⟩ := ZFSet.mem_sep.mp ha
        obtain ⟨hb, η, hη, hηb⟩ := ZFSet.mem_sep.mp hb
        obtain ⟨ζ, hζ, h1, h2⟩ := hHd ξ hξ η hη
        have hr := ret_mem (a := ζ) h0
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, ζ, hζ, (hpad hr).mpr ⟨hHs hζ, hrefl _ hr⟩⟩,
          htrans _ hr _ (ret_mem h0) _ ha ((pair_mem_pad h0).mp h1).2.2 ((hpad ha).mp hξa).2,
          htrans _ hr _ (ret_mem h0) _ hb ((pair_mem_pad h0).mp h2).2.2 ((hpad hb).mp hηb).2⟩)
    fun γ hγ ↦ by
      obtain ⟨η, hη, hηE⟩ := hHm _ (section_mem (hsK h1) hEK (hsK (trans h1 hγ))) fun ξ hξ ↦ by
        obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ _ (ret_mem (a := ξ) h0)
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hoW hη, (pair_mem_pad h0).mpr
          ⟨hoW hη, hξ, by rwa [ret_of_mem hη]⟩⟩
      obtain ⟨hη1, hηE⟩ := ZFSet.mem_sep.mp hηE
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, η, hη, (hpad hη1).mpr ⟨hHs hη, by
        rw [ret_of_mem hη1]; exact hrefl _ hη1⟩⟩, hηE⟩
  exact ⟨H₁, hH₁, h3, h4, h5, h6, fun D hD ↦ h7 D (ZFSet.mem_union.mpr (.inl hD))⟩

/-- **Filters for linked posets.** In the final model a poset of size at most `ℵ₁` with a linked
colouring has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter_linked (hd : d.In M.carrier)
    (hZ1 : HasInjectionIn M.carrier d.Z (aleph1In M.carrier))
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    {c e : ZFSet.{u}} (hc : c ∈ (M.extend _ hG).carrier) (he : e ∈ (M.extend _ hG).carrier)
    (hQL : LinkedPoset d Q c e) {J Δ : ZFSet.{u}} (hJ : J ∈ (M.extend _ hG).carrier)
    (hJ1 : HasInjectionIn (M.extend _ hG).carrier J (aleph1In (M.extend _ hG).carrier))
    (hΔ : Δ ∈ (M.extend _ hG).carrier)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ j ∈ J, ∃ q ∈ H, ZFSet.pair j q ∈ Δ := by
  let N := (M.extend _ hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h.ccc hdW hL hTP hTc hT _ _) hG
  have hR : Definable2 N (fun j A ↦ ∀ q ∈ Q.P, q ∈ A ↔ ZFSet.pair j q ∈ Δ) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 1 0 4))).toDefinable2
      (M := N) [Q.P, Δ] (by simpa using ⟨Q.P_mem, hΔ⟩)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hJ (powersetIn_mem Q.P_mem) hR
    fun j hj ↦ ⟨ZFSet.sep (fun q ↦ ZFSet.pair j q ∈ Δ) Q.P, (mem_powersetIn Q.P_mem).mpr
      ⟨sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [j, Δ]
        (by simpa using ⟨trans hJ hj, hΔ⟩)).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem, ZFSet.sep_subset⟩,
          fun q hq ↦ by simp [ZFSet.mem_sep, hq]⟩
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨H, hH, hHQ, h1, h2, h3, h4⟩ := h.exists_filter hdW hL hTP hTc hT hhit hG hQ hd.Z hZ1
    (fun π hπ l hl hls hπf hπ0 hπs hlπ ↦ by
      rw [← hdW] at hls hπf hπs hlπ
      obtain ⟨R, -, hRs, hRl, c', hc', -, e', he', -, hn⟩ := exists_pullback (N := N)
        (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := ∅) (s := False)
        (hd.mono hsN) (hdW.trans h1N.symm) (fun A hA ↦ by
          rw [hdW]
          exact (mem_finSubsetsIn_iff aleph1In_mem).mp hA) (empty_mem N) Q (hQL.hasCCC hc)
        (.inl ⟨c, hc, e, he, hQL⟩) hπ hπf hπ0 hπs
      have hRe : R = l := by
        ext z
        constructor
        · intro hz
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hRs hz)
          exact (hlπ a ha b hb).mpr ((hRl a ha b hb).mp hz)
        · intro hz
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hls hz)
          exact (hRl a ha b hb).mpr ((hlπ a ha b hb).mp hz)
      exact .inr ⟨c', hc', e', he', hRe ▸ hn⟩) (ran_mem hg)
    (hasInjectionIn_trans (ran_mem hg) hJ aleph1In_mem (hasInjectionIn_ran_of_func hJ hg hgf) hJ1)
    fun D hD p hp ↦ by
      obtain ⟨j, hj⟩ := mem_ran.mp hD
      obtain ⟨hjJ, -⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hj)
      have hDj := hgs j hjJ
      rw [apply_eq_of_mem hgi hj] at hDj
      obtain ⟨q, hq, hjq⟩ := hdense j hjJ p hp
      exact ⟨q, (hDj q hq.mem_left).mpr hjq, hq⟩
  refine ⟨H, hH, hHQ, h1, h2, h3, fun j hj ↦ ?_⟩
  have hj' := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hj)
  obtain ⟨q, hq, hD⟩ := h4 _ (mem_ran.mpr ⟨j, hj'⟩)
  exact ⟨q, hq, (hgs j hj q (hHQ hq)).mp hD⟩

/-- **A `Q`-set.** If the labels are the sets of natural numbers in an inner model, then each small
set of reals of that model is a `Q`-set in the final model. -/
theorem isQSetIn (hd : d.In M.carrier)
    (hZ1 : HasInjectionIn M.carrier d.Z (aleph1In M.carrier))
    {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] (hM₀ : M₀ ⊆ M.carrier)
    (hZ : d.Z = powersetIn M₀ ZFSet.omega) (hF : d.F = b3FinSubsetsIn M₀ ZFSet.omega)
    {X : ZFSet.{u}} (hX : X ∈ M₀) (hXC : X ⊆ cantorRealsIn M₀)
    (hX1 : HasInjectionIn M.carrier X (aleph1In M.carrier)) :
    IsQSetIn (M.extend _ hG).carrier X := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hMN₀ := hM₀.trans hMN
  have hXC' : X ⊆ cantorRealsIn (M.extend _ hG).carrier := fun x hx ↦
    let h := mem_cantorRealsIn.mp (hXC hx); mem_cantorRealsIn.mpr ⟨hMN₀ h.1, h.2⟩
  refine ⟨hXC', fun Y hY hYX ↦ ?_⟩
  have hW : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hW₀ : ZFSet.omega.{u} ∈ M₀ := omega_mem
  have hS₀ : rndBinSeqs.{u} ∈ M₀ := rndBinSeqs_mem
  have h1 := aleph1In_mem (M := (M.extend _ hG).carrier)
  have h1c := isCardinalIn_aleph1In (M := (M.extend _ hG).carrier)
  have hω1 : ZFSet.omega ⊆ aleph1In (M.extend _ hG).carrier := omega_subset_alephNatIn 1
  have h1e : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h.ccc hdW hL hTP hTc hT _ _) hG
  obtain ⟨g, hh, hhi⟩ : IsCountableIn M₀ (ZFSet.prod ZFSet.omega rndBinSeqs.{u}) :=
    isCountableIn_prod hW₀ hS₀ isCountableIn_omega isCountableIn_rndBinSeqs
  have hdN := hd.mono hMN
  have hWX₀ := prod_mem hW₀ hX
  obtain ⟨c, hc, e, he, hcL⟩ := exists_linked hY hdN (hMN₀ hh) hhi (by
      rw [hF]
      ext a
      rw [mem_finSubsetsIn_iff hW₀, mem_finSubsetsIn_iff hW]) fun E hE ↦ by
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff (prod_mem hW hY)).mp hE
    have hE1' : E ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hE1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hYX hx⟩
    have hE₀ : E ∈ M₀ := trans (b3FinSubsetsIn_mem hWX₀)
      ((mem_finSubsetsIn_iff hWX₀).mpr ⟨hE1', hE2⟩)
    have hWS₀ := prod_mem hW₀ hS₀
    rw [hZ, mem_powersetIn hW₀]
    refine ⟨?_, ZFSet.sep_subset⟩
    have hR : Definable1 M₀ (fun m ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs.{u},
        (∃ q ∈ ZFSet.prod ZFSet.omega rndBinSeqs.{u}, q = ZFSet.pair n s ∧ ZFSet.pair q m ∈ g) ∧
          ∃ x ∈ X, ZFSet.pair n x ∈ E ∧ s ⊆ x) :=
      ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 0 3 7))).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and
          (PureDelta0.subset 1 0)))))).toDefinable1 (M := M₀)
            [ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega rndBinSeqs, g, X, E]
              (by simp [hW₀, hS₀, hWS₀, hh, hX, hE₀])).of_iff fun _ _ ↦ Iff.rfl
    refine sep_mem_of_definable (hR.of_iff fun ρ _ ↦ ?_) hW₀
    refine exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun s ↦ and_congr_right
        fun hs ↦ and_congr ⟨fun ⟨q, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr
          ⟨hn, hs⟩, rfl, h⟩⟩ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h⟩ ↦
            ⟨x, (ZFSet.pair_mem_prod.mp (hE1' h.1)).2, h⟩⟩
  have hX1' : HasInjectionIn (M.extend _ hG).carrier X (aleph1In (M.extend _ hG).carrier) :=
    h1e ▸ hX1.in_larger_model hMN
  have hXN := hMN₀ hX
  have hω1i := hasInjectionIn_of_subset hW hω1
  have hY1 := hasInjectionIn_trans hY hXN h1 (hasInjectionIn_of_subset hY hYX) hX1'
  have hWX1 := hasInjectionIn_prod_of_bounds h1 h1c hω1 hW hXN hω1i hX1'
  have hP1 : HasInjectionIn (M.extend _ hG).carrier (sepPoset _ Y hY).P
      (aleph1In (M.extend _ hG).carrier) :=
    hasInjectionIn_trans (sepPoset _ Y hY).P_mem (prod_mem sepA_mem (sepB_mem hY)) h1
      (hasInjectionIn_of_subset (sepPoset _ Y hY).P_mem fun z hz ↦ by
        obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩)
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 sepA_mem (sepB_mem hY)
        (b3_hasInjectionIn_finSubsetsIn (prod_mem hW rndBinSeqs_mem) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hW rndBinSeqs_mem hω1i
            (hasInjectionIn_trans rndBinSeqs_mem hW h1 isCountableIn_rndBinSeqs hω1i)))
        (b3_hasInjectionIn_finSubsetsIn (prod_mem hW hY) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hW hY hω1i hY1)))
  have hJP := prod_mem (prod_mem hW hXN) (sepP_mem hY)
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := h.exists_filter_linked hdW hL hTP hTc hT hhit hG hd hZ1
    (Q := sepPoset _ Y hY) hP1 hc he hcL (prod_mem hW hXN) hWX1
    (sep_mem_of_definable (definable1_sepDense hXN hY) hJP) (by
      intro j hj p hp
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp hj
      obtain ⟨q, hq, h⟩ := exists_sepDense hY hYX hXC' hn hx hp
      exact ⟨q, hq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hq.mem_left⟩, h⟩⟩)
  refine exists_closed_sets hY hH hHP hHd fun n hn x hx ↦ ?_
  obtain ⟨q, hq, h⟩ := hHm _ (ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩)
  exact ⟨q, hq, (ZFSet.mem_sep.mp h).2⟩

end IsLabelled

end Frame

end TopologyByExample.Forcing
