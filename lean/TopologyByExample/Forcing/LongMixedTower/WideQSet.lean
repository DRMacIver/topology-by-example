/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.LongMixedTower.WideMixed
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Filters and `Q`-sets from the mixed iteration

Consider a mixed iteration of length `ω₂` in which every name for a relation on `ω₁` occurs
cofinally often.

* `Frame.IsMixed.existsQSetIn`: the final model has an uncountable `Q`-set.
* `Frame.IsMixed.exists_filter`: in the final model, a poset of size at most `ℵ₁` whose copies on
  `ω₁` are admissible has a filter which meets any `ℵ₁` given dense sets.

The proofs are adapted from `TopologyByExample.Forcing.HechlerQSet.Separate` and
`TopologyByExample.Forcing.MixedIteration.Book`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel HechlerSouslin

namespace Frame

section

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The extension by an earlier stage is contained in the final model. -/
theorem stage_subset_final {β : ZFSet.{u}} (hβ : β ∈ I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier ⊆ (M.extend _ hG).carrier :=
  I.extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
    (I.L_ord.isTransitive _ hβ) (I.isGeneric_stage hb hbf hβ hG) hG rfl

/-- The generic filter of the iterand at `β` in the final model. -/
theorem exists_stage_filter (hlim : ∀ β ∈ I.L, insert β β ∈ I.L) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) {R : ZFSet.{u}}
    (hR : R = I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      ∀ D ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier,
        (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D := by
  have hα := hlim β hβ
  have hr : I.res (I.res G (insert β β)) β = I.res G β := by
    ext p
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
      (trans I.L_mem hα) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
  have hKα := I.isGeneric_stage hb hbf hα hG
  have key (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K) (he : K = I.res G β)
      (h : ∃ H ∈ (M.extend _ hKα).carrier, H ⊆ I.W ∧
        (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ I.eval (apply book β) (genericSet
          (I.before hb hbf hβ) K) ∧ ZFSet.pair ζ η ∈
            I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) ∧
        ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈
          I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) → ∃ ξ ∈ H, ξ ∈ D) :
      ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
        (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
        ∀ D ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier,
          (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D := by
    subst he hR
    obtain ⟨H, hH, h⟩ := h
    exact ⟨H, I.stage_subset_final hb hbf hα hG hH, h⟩
  have hK : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) :=
    hr ▸ I.isGeneric_stage hb hbf hβ hG
  exact key _ hK hr (I.stage_generic (hβ := hβ) (hα := ZFSet.mem_insert_of_mem _ hα) hgood hKα hK)

end

private theorem below_mem {N : Set ZFSet.{u}} [TransitiveModel N] {o H R : ZFSet.{u}} (ho : o ∈ N)
    (hH : H ∈ N) (hR : R ∈ N) :
    ZFSet.sep (fun a ↦ ∃ ξ ∈ H, ZFSet.pair ξ a ∈ R) o ∈ N :=
  sep_mem_of_definable (by zfdef) ho

private theorem section_mem {N : Set ZFSet.{u}} [TransitiveModel N] {o E γ : ZFSet.{u}} (ho : o ∈ N)
    (hE : E ∈ N) (hγ : γ ∈ N) : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ E) o ∈ N :=
  sep_mem_of_definable (by zfdef) ho

namespace IsMixed

variable {M : CTM.{u}} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book}
  {raw B t : ZFSet.{u}} (h : IsMixed hb hbf raw B t)
  (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw) (hB : B ∈ M.carrier)
  {T : ForcingPoset M.carrier} (hTP : T.P = t)
  (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') (hT : HasCCC M.carrier T)
  (hhit : ∀ F ∈ smallNames M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
    ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply raw α = F)
  {G : Set ZFSet.{u}} (hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
    (ZFSet.mem_insert _ _)) G)
include h hrf hB hTP hTc hT hhit

/-- Each relation on `ω₁` in the final model is used at a late stage. -/
private theorem exists_stage_of_relation {S : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {β : ZFSet.{u}}
    (hβ : β ∈ (wide M.carrier).L) :
    ∃ α, ∃ hα : α ∈ (wide M.carrier).L, β ∈ α ∧
      Mixed (M.extend _ ((wide M.carrier).isGeneric_stage hb hbf hα hG)).carrier
        (aleph1In M.carrier) B t S (wide M.carrier).W
        ((wide M.carrier).eval (apply book α) (genericSet ((wide M.carrier).before hb hbf hα)
          ((wide M.carrier).res G α))) ∧
      S ∈ (M.extend _ ((wide M.carrier).isGeneric_stage hb hbf hα hG)).carrier := by
  let I := wide M.carrier
  obtain ⟨F, hF, β', hβ', he⟩ := exists_smallName hb hbf (h.ccc hrf hB hTP hTc hT) hG hS hSs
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

omit hB in
/-- **An uncountable `Q`-set.** If `B` lists the codes of `ℵ₁` reals, then the set of these reals is
a `Q`-set in the final model. -/
theorem existsQSetIn {x i : ZFSet.{u}} (hB : Avoid.Codes M.carrier x i B) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let I := wide M.carrier
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h.ccc hrf hB.B_mem hTP hTc hT _ _) hG
  have h1M := aleph1In_mem (M := M.carrier)
  have hw1 : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_aleph1In
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := hw1 ZFSet.omega_zero
  have hxN := hsub hB.x_mem
  have hxF := isFunction_of_isFunc hB.func
  refine ⟨ran x, ran_mem hxN, fun hc ↦ not_isCountableIn_aleph1In (M := N) ?_, fun y hy ↦ ?_,
    fun A hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hsub h1M) (ran_mem hxN) ⟨x, hxN, ⟨fun z hz ↦ ?_,
      hB.func.2⟩, fun a ha b hb y _ h h' ↦ hB.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hB.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hB.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hsub hyM, hyf⟩
  have hxa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply x ξ) ∈ x := by
    obtain ⟨y, hy, -⟩ := hB.func.2 ξ hξ
    rwa [apply_eq_of_mem hxF hy]
  -- the relation which codes `A`
  let S := ZFSet.pairSep (fun z ξ ↦ z = ∅ ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ x) (aleph1In M.carrier)
    (aleph1In M.carrier)
  have hS : S ∈ N := pairSep_mem ((((PureDelta0.isEmpty 0).and (PureDelta0.bex 2
    (PureDelta0.pair_mem 2 0 4))).toDefinable2 (M := N) [A, x]
      (by simpa using ⟨hA, hxN⟩)).of_iff fun _ _ ↦ Iff.rfl) (hsub h1M) (hsub h1M)
  have hSm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :
      ZFSet.pair ∅ ξ ∈ S ↔ apply x ξ ∈ A := by
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨h0, hξ, rfl, _, h, hxa hξ⟩⟩
    rintro ⟨-, -, -, y, hy, hp⟩
    rwa [apply_eq_of_mem hxF hp]
  by_cases hS0 : S = ∅
  · refine ⟨∅, empty_mem N, isCountableIn_empty, fun y hy ↦ iff_of_false (fun hyA ↦ ?_) ?_⟩
    · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
      have hξ1 := (ZFSet.pair_mem_prod.mp (hB.func.1 hξ)).1
      exact ZFSet.notMem_empty _ (hS0 ▸ (hSm hξ1).mpr (apply_eq_of_mem hxF hξ ▸ hyA))
    · rintro ⟨T, hT, -⟩
      exact ZFSet.notMem_empty _ hT
  obtain ⟨α, hα, -, hm, hSK⟩ := h.exists_stage_of_relation hrf hB.B_mem hTP hTc hT hhit hG hS
    Filling.pairSep_subset I.zero
  have hK := I.isGeneric_stage hb hbf hα hG
  rcases hm with ⟨h', -⟩ | ⟨-, hA, -⟩ | ⟨-, -, e, heK, hc⟩
  · exact (hS0 h').elim
  · have := hA.refl _ (hw1 (zfNat_mem_omega 1))
    exact (empty_ne_zfNat_one (pair_mem_pairSep.mp this).2.2.1.symm).elim
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hKN : (M.extend _ hK).carrier ⊆ N := I.stage_subset_final hb hbf hα hG
  obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.exists_stage_filter hb hbf
    isLimitOrdinal_aleph2In.2.2 hα (h.good hα) hG rfl
  have hBK := hsK hB.B_mem
  have hW := hsK I.W_mem
  refine hB.exists_family hsub (Avoid.values_mem (hKN (Avoid.small_mem hBK hSK)) (hKN heK) hH)
    fun ξ hξ ↦ ?_
  rw [← hSm hξ]
  refine ⟨Avoid.not_often_values hc hBK hSK hW heK hHO hdir hgen, fun hno ↦ ?_⟩
  by_contra hξS
  refine hno (Avoid.often_values hc hBK hSK hW heK (hsK (trans h1M hξ)) hgen (hB.often hξ)
    fun η hη ↦ hB.almost_disjoint hξ (pair_mem_pairSep.mp hη).2.1 fun he ↦ hξS (he ▸ hη))

/-- **Filters for admissible posets.** In the final model consider a poset of size at most `ℵ₁`
whose copies on `ω₁` are admissible for the tree. It has a filter which meets any `ℵ₁` given dense
sets. -/
theorem exists_filter {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hadm : ∀ π ∈ (M.extend _ hG).carrier, ∀ l : ZFSet.{u},
      ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In (M.extend _ hG).carrier, apply π ξ = p) →
      (∀ ξ ∈ aleph1In (M.extend _ hG).carrier, ∀ η ∈ aleph1In (M.extend _ hG).carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      Admissible (M.extend _ hG).carrier t (aleph1In (M.extend _ hG).carrier) l)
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
  have hcc := h.ccc hrf hB hTP hTc hT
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
  have hA : Admissible N t (aleph1In N) l := hadm π hπ l hπf hπ0 hπs hlπ
  rw [h1N] at hπf hπs hls hlπ hEs hEd hED hA
  -- the stage which contains `E`
  obtain ⟨β, hβ, hEβ⟩ := I.exists_stage hb hbf rfl (hcc _ _) hG h11
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
    (F := {E}) (singleton_mem hE) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hEs)
    (hasInjectionIn_trans (singleton_mem hE) omega_mem aleph1In_mem (isCountableIn_singleton hE)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hEβ := hEβ E (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨α, hα, hβα, hm, hlK⟩ := h.exists_stage_of_relation hrf hB hTP hTc hT hhit hG hl hls hβ
  have hK := I.isGeneric_stage hb hbf hα hG
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hKN : (M.extend _ hK).carrier ⊆ N := I.stage_subset_final hb hbf hα hG
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  have hEK : E ∈ (M.extend _ hK).carrier := I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs (I.isGeneric_stage hb hbf hβ hG) hK (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩) hEβ
  have hl0 : l ≠ ∅ := by
    rintro rfl
    exact ZFSet.notMem_empty _ (hA.refl ∅ h0)
  have hR : I.eval (apply book α) (genericSet (I.before hb hbf hα) (I.res G α)) =
      pad (aleph1In M.carrier) l I.W := by
    rcases hm with ⟨h', -⟩ | ⟨-, -, h'⟩ | ⟨-, h', -⟩
    exacts [(hl0 h').elim, h', (h' (hA.anti hKN)).elim]
  obtain ⟨H, hH, hHs, hHd, hHm⟩ := I.exists_stage_filter hb hbf isLimitOrdinal_aleph2In.2.2 hα
    (h.good hα) hG hR.symm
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
    ⟨hξ, hξ, hA.refl _ (ret_mem h0)⟩⟩
  obtain ⟨H₁, hH₁, h3, h4, h5, h6, h7⟩ := b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH'
    ZFSet.sep_subset (ZFSet.mem_sep.mpr ⟨h0, ξ₀, hξ₀, (hpad h0).mpr ⟨hHs hξ₀,
      hA.top _ (ret_mem h0) _ h0 rfl⟩⟩) (fun a ha b hb ↦ by
        obtain ⟨ha, ξ, hξ, hξa⟩ := ZFSet.mem_sep.mp ha
        obtain ⟨hb, η, hη, hηb⟩ := ZFSet.mem_sep.mp hb
        obtain ⟨ζ, hζ, h1, h2⟩ := hHd ξ hξ η hη
        have hr := ret_mem (a := ζ) h0
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, ζ, hζ, (hpad hr).mpr ⟨hHs hζ, hA.refl _ hr⟩⟩,
          hA.trans _ hr _ (ret_mem h0) _ ha ((pair_mem_pad h0).mp h1).2.2 ((hpad ha).mp hξa).2,
          hA.trans _ hr _ (ret_mem h0) _ hb ((pair_mem_pad h0).mp h2).2.2 ((hpad hb).mp hηb).2⟩)
    fun γ hγ ↦ by
      obtain ⟨η, hη, hηE⟩ := hHm _ (section_mem (hsK h1) hEK (hsK (trans h1 hγ))) fun ξ hξ ↦ by
        obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ _ (ret_mem (a := ξ) h0)
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hoW hη, (pair_mem_pad h0).mpr
          ⟨hoW hη, hξ, by rwa [ret_of_mem hη]⟩⟩
      obtain ⟨hη1, hηE⟩ := ZFSet.mem_sep.mp hηE
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, η, hη, (hpad hη1).mpr ⟨hHs hη, by
        rw [ret_of_mem hη1]; exact hA.refl _ hη1⟩⟩, hηE⟩
  exact ⟨H₁, hH₁, h3, h4, h5, h6, fun D hD ↦ h7 D (ZFSet.mem_union.mpr (.inl hD))⟩

end IsMixed

end Frame

end TopologyByExample.Forcing
