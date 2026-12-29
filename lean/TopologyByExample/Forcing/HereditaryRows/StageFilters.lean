/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.CompanionBook
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.ProperIteration.Alternate
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Generic filters of the stages

In the last model of the iteration of companions there are no Souslin trees, and for each relation
on `ω₁` there is an uncountable set which is free or all of whose finite subsets have upper bounds.

* `Book.exists_late_companion`: each relation on `ω₁` is used at some stage whose model contains a
  given set of pairs of countable ordinals.
* `Book.exists_stage_filter`: the filters added by the stages.
* `Book.not_existsBinarySouslinTreeIn`, `Book.freeOrBoundedIn`: the two properties.

This file was written by Claude (Anthropic's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FreePoset
open FilteredBook (exists_max)

section Sets

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}

private theorem indices_mem {𝒟 i P π : ZFSet.{u}} (hW : W ∈ N) (h𝒟 : 𝒟 ∈ N) (hi : i ∈ N)
    (hP : P ∈ N) (hπ : π ∈ N) :
    ZFSet.sep (fun z ↦ ∃ γ ∈ W, ∃ ξ ∈ W, z = ZFSet.pair γ ξ ∧ ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i ∧
      ∃ p ∈ P, p ∈ D ∧ ZFSet.pair ξ p ∈ π) (ZFSet.prod W W) ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem hW hW)

theorem members_mem {H A P e : ZFSet.{u}} (hW : W ∈ N) (hH : H ∈ N) (hA : A ∈ N)
    (hP : P ∈ N) (he : e ∈ N) : ZFSet.sep (fun x ↦ ∃ ξ ∈ H, ∃ s ∈ A, ∃ F ∈ P,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧ x ∈ s) W ∈ N :=
  sep_mem_of_definable (by zfdef) hW

end Sets

namespace Book

variable {M : CTM.{u}} {B : Book M} {I L : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Every relation on `ω₁` is used at arbitrarily late stages. -/
@[expose] def UsesAll (B : Book M) (I L : ZFSet.{u}) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ B.UsesCompanion I L F hα

/-- At arbitrarily late stages, each listed relation `S` gets a companion order `R`
with `Q V R S` in the intermediate model `V`. -/
@[expose] def SchedulesCompanions (B : Book M)
    (Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Q (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K)

variable {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- Use a relation from the last model at some stage whose model already contains
the relation and a given subset of a ground set of size at most `ℵ₁`. -/
theorem SchedulesCompanions.exists_stage_subset (hlate : B.SchedulesCompanions Q)
    (hG : IsGeneric (B.poset B.index_top) G)
    {S X Y : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier)
    (hY : Y ∈ M.carrier) (hi : HasInjectionIn M.carrier Y (aleph1In M.carrier)) (hXs : X ⊆ Y) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∃ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
      S ∈ (M.extend _ hK).carrier ∧ X ∈ (M.extend _ hK).carrier ∧
        Q (M.extend _ hK).carrier (B.rel hα (B.res G α)) S := by
  have hW := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  obtain ⟨F, hF, -, hFS⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func
      B.index_top (fsIter_hasCCC M B.mem B.func _ B.index_top) hG hS hSs
  obtain ⟨β, hβ, hFs⟩ := fsNicePreorder_support_bound hF
  have hWW : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) :=
    hasInjectionIn_card_prod_self hW isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [S, X] fun Z hZ ↦ by
    rcases List.mem_cons.mp hZ with rfl | hZ
    · exact ⟨hS, _, prod_mem hW hW, hWW, hSs⟩
    · obtain rfl := List.mem_singleton.mp hZ
      exact ⟨hX, _, hY, hi, hXs⟩
  obtain ⟨δ, hδ, hβδ, hγδ⟩ := exists_max hβ hγ
  obtain ⟨α, hα, hδα, hc⟩ := hlate F hF δ hδ
  have hδα' := (ho.mem hα).isTransitive _ hδα
  have hK {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (ho.isTransitive _ hγ) hG
  have hm {Y : ZFSet.{u}} (hY : Y ∈ [S, X]) : Y ∈ (M.extend _ (hK hα)).carrier :=
    Book.stage_mono (B.index_lt hα) (B.index_lt hγ) (fun _ h ↦ hδα' (hγδ h)) (hK hα) (hK hγ)
      (h (hK hγ) Y hY)
  have he : B.listed (B.index_lt hα) F (B.res G α) = S :=
    (FilteredBook.evalRel_eq B.mem B.func hα hβ (fun _ h ↦ hδα' (hβδ h)) hFs hG (hK hα)
      rfl).trans hFS
  exact ⟨α, hα, hK hα, hm (.head _), hm (.tail _ (.head _)), he ▸ hc _ (hK hα)⟩

/-- Use a relation from the last model at some stage whose model already contains
the relation and another specified set of pairs of countable ordinals. -/
theorem SchedulesCompanions.exists_stage (hlate : B.SchedulesCompanions Q)
    (hG : IsGeneric (B.poset B.index_top) G)
    {S X : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∃ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
      S ∈ (M.extend _ hK).carrier ∧ X ∈ (M.extend _ hK).carrier ∧
        Q (M.extend _ hK).carrier (B.rel hα (B.res G α)) S :=
  hlate.exists_stage_subset hG hS hSs hX (prod_mem aleph1In_mem aleph1In_mem)
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hXs

/-- Each relation `S` on `ω₁` in the last model is used at some stage whose model contains `S` and a
given set `X` of pairs of countable ordinals. -/
theorem exists_late_companion (hB : B.UsesAll I L) (hG : IsGeneric (B.poset B.index_top) G)
    {S X : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∃ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
      S ∈ (M.extend _ hK).carrier ∧ X ∈ (M.extend _ hK).carrier ∧
        Companion (M.extend _ hK).carrier I L (B.rel hα (B.res G α)) S :=
  SchedulesCompanions.exists_stage (Q := fun V _ ↦ Companion V I L) hB hG hS hSs hX hXs

/-- A good stage adds a filter on `ω₁` for its relation, which meets all dense sets in the model of
the stage. -/
theorem exists_stage_filter (hG : IsGeneric (B.poset B.index_top) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hgood : B.Good α)
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α)) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ aleph1In M.carrier ∧ ∅ ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ B.rel hα (B.res G α) ∧
        ZFSet.pair ζ η ∈ B.rel hα (B.res G α)) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ζ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧
        ZFSet.pair η ζ ∈ B.rel hα (B.res G α)) → ∃ ξ ∈ H, ξ ∈ D := by
  obtain ⟨hH, hHW, hH0, -, hHd, -⟩ := fsIter_stage_filter_basic M B.mem B.func hα hgood hG
  refine ⟨_, hH, hHW, hH0, hHd, fun D hD hdense ↦ ?_⟩
  have hα1 := B.index_succ hα
  have hs := B.index_subset hα1
  have hG1 := res_generic B.index_top hα1 hs hG
  have hαs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hKe : B.res (B.res G (insert α α)) α = B.res G α := res_res hα1 (B.index_lt hα) hαs
  have hK' : IsGeneric (B.poset (B.index_lt hα)) (B.res (B.res G (insert α α)) α) := hKe.symm ▸ hK
  have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hK').carrier := by
    change genericExtension _ _ _ ⊆ genericExtension _ _ _
    rw [hKe]
  obtain ⟨q, hq, hqd, hqD⟩ := exists_top_mem hα hG1 hK' (hsub hD) (by rwa [hKe])
  obtain ⟨hξ, hqp⟩ := dom_apply hα1 hq.2 hqd
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hξ, q, (mem_genericSet hG.subset).mpr hq.1, hqp⟩, hqD⟩

/-- **No Souslin tree is left.** -/
theorem not_existsBinarySouslinTreeIn (hB : B.UsesAll I L)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = aleph1In M.carrier := B.aleph1_stage B.index_top hG
  have hW := aleph1In_mem (M := N)
  rintro ⟨T, hTN, hT⟩
  obtain ⟨𝒟, h𝒟, ⟨i, hi, hif, hii⟩, h𝒟d, hno⟩ := hT.exists_not_filter hTN
  let Q := souslinTreePoset T hTN hT
  -- With no labels the pulled back relation is settling.
  let d : EscapeData.{u} := ⟨aleph1In N, ZFSet.prod (aleph1In N) {∅}, {∅}, ∅, ∅⟩
  have hd : d.In N := ⟨hW, prod_mem hW singleton_empty_mem, singleton_empty_mem, empty_mem N,
    empty_mem N, isFunc_const _⟩
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := transfer_sc_surj Q (souslinTree_empty_and_inj hTN hT).2
  obtain ⟨R, hR, hRs, hRm, c, -, -, e, -, -, hn⟩ := exists_pullback (d := d) (Fn := ∅) (s := True)
    hd rfl (fun A hA ↦ (ZFSet.notMem_empty _ hA).elim) (hMN hI) Q
      (souslinTreePoset_hasCCC T hTN hT) (.inr ⟨trivial, settlingPoset_souslinTree hTN hT (hMN hI)
        (let ⟨i, hi, h⟩ := hIc; ⟨i, hMN hi, h⟩)⟩) hπ hπf hπ0 hπs
  have hset : IsSettlingOrder N (aleph1In N) I R := by
    refine ⟨hn.1, ?_⟩
    rcases hn.2 with ⟨h, -⟩ | ⟨-, h⟩
    · obtain ⟨z, hz, -⟩ := h.label.2 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
      exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2).elim
    · exact h
  have hQP : Q.P ∈ N := Q.P_mem
  let X := ZFSet.sep (fun z ↦ ∃ γ ∈ aleph1In N, ∃ ξ ∈ aleph1In N, z = ZFSet.pair γ ξ ∧
    ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i ∧ ∃ p ∈ Q.P, p ∈ D ∧ ZFSet.pair ξ p ∈ π)
      (ZFSet.prod (aleph1In N) (aleph1In N))
  have hX : X ∈ N := indices_mem hW h𝒟 hi hQP hπ
  obtain ⟨α, hα, hK, hRK, hXK, hc⟩ := exists_late_companion hB hG hR (h1 ▸ hRs) hX
    (h1 ▸ ZFSet.sep_subset)
  have hKN := extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have h1K := B.aleph1_stage (B.index_lt hα) hK
  have hrel : B.rel hα (B.res G α) = R := hc.eq_of_isSettlingOrder (by
    rw [h1K, ← h1]
    exact ⟨⟨hset.1.refl, hset.1.top, hset.1.trans, fun A hA ↦ hset.1.bounded A (hKN hA)⟩,
      fun E hE ↦ hset.2 E (hKN hE)⟩)
  obtain ⟨H, hH, hHW, hH0, hHd, hHm⟩ := exists_stage_filter hG hα (hgood α hα) hK
  rw [hrel] at hHd hHm
  rw [← h1] at hHW hHm
  obtain ⟨H', hH', hHP, -, -, hd', hHH⟩ := exists_push hπ hπf hπ0 hRm hH hHW hH0 hHd
  refine hno H' hH' hHP hd' fun D hD ↦ ?_
  obtain ⟨γ, hγ, -⟩ := hif.2 D hD
  have hγW := (ZFSet.pair_mem_prod.mp (hif.1 hγ)).2
  have hγK := TransitiveModel.trans (M := (M.extend _ hK).carrier) aleph1In_mem
    ((h1K.trans h1.symm).symm ▸ hγW :
    γ ∈ aleph1In (M.extend _ hK).carrier)
  have hWK : aleph1In N ∈ (M.extend _ hK).carrier := (h1K.trans h1.symm) ▸ aleph1In_mem
  have hπi := isFunction_of_isFunc hπf
  obtain ⟨ξ, hξ, hξD⟩ := hHm (ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ X) (aleph1In N)) (by
    generalize X = X at hXK
    exact sep_mem_of_definable (by zfdef) hWK) fun ζ hζ ↦ by
      obtain ⟨p, hpD, hp⟩ := h𝒟d D hD _ (apply_mem_codomain hπf hζ)
      obtain ⟨η, hη, rfl⟩ := hπs p hp.mem_left
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hη⟩, γ, hγW,
        η, hη, rfl, D, hD, hγ, _, hp.mem_left, hpD, pair_apply_mem hπi
          (dom_eq_of_isFunc hπf ▸ hη)⟩⟩, hη, (hRm η hη ζ hζ).mpr hp⟩
  obtain ⟨-, γ', -, ξ', -, he, D', hD', hγ', p, hp, hpD, hξp⟩ :=
    ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hξD).2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain rfl := hii D' hD' D hD _ hγW hγ' hγ
  exact ⟨p, apply_eq_of_mem hπi hξp ▸ hHH _ hξ, hpD⟩

/-- A stage using the free set order of a thin relation adds an uncountable free set. -/
theorem exists_free_set (hG : IsGeneric (B.poset B.index_top) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hgood : B.Good α)
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    {S e : ZFSet.{u}} (hT : Thin (M.extend _ hK).carrier S) (he : e ∈ (M.extend _ hK).carrier)
    (hc : IsCopy (freeParts (M.extend _ hK).carrier S) (promises (M.extend _ hK).carrier S)
      (B.rel hα (B.res G α)) (aleph1In (M.extend _ hK).carrier) e) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In (M.extend _ hG).carrier ∧
      ¬IsCountableIn (M.extend _ hG).carrier A ∧ ∀ x ∈ A, ∀ y ∈ A, x ∈ y → ZFSet.pair x y ∉ S := by
  let N := (M.extend _ hG).carrier
  have h1 : aleph1In N = aleph1In M.carrier := B.aleph1_stage B.index_top hG
  have hW := aleph1In_mem (M := N)
  have hKN := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have h1K := B.aleph1_stage (B.index_lt hα) hK
  have hSK := hT.mem
  obtain ⟨H, hH, hHW, -, hHd, hHm⟩ := Book.exists_stage_filter hG hα hgood hK
  rw [← h1K] at hHW hHm
  have hWK := aleph1In_mem (M := (M.extend _ hK).carrier)
  have hFr := freeParts_mem hSK
  have hPm := promises_mem hSK
  let A := ZFSet.sep (fun x ↦ ∃ ξ ∈ H, ∃ s ∈ freeParts (M.extend _ hK).carrier S,
    ∃ F ∈ promises (M.extend _ hK).carrier S, ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧ x ∈ s)
      (aleph1In N)
  have hA : A ∈ N := members_mem hW hH (hKN hFr) (hKN hPm) (hKN he)
  refine ⟨A, hA, ZFSet.sep_subset, SubOstaszewski.not_isCountableIn_of_unbounded hA
    ZFSet.sep_subset fun γ hγ ↦ ?_,
    fun a ha b hb hab h ↦ ?_⟩
  · have hγ' : γ ∈ aleph1In (M.extend _ hK).carrier := h1K.symm ▸ h1 ▸ hγ
    have hγK := TransitiveModel.trans (M := (M.extend _ hK).carrier) hWK hγ'
    obtain ⟨ξ, hξ, hξD⟩ := hHm (ZFSet.sep (fun q ↦ ∃ s ∈ freeParts (M.extend _ hK).carrier S,
      ∃ F ∈ promises (M.extend _ hK).carrier S, ZFSet.pair q (ZFSet.pair s F) ∈ e ∧
        ∃ a ∈ s, γ ∈ a) (aleph1In (M.extend _ hK).carrier)) (by
          generalize freeParts (M.extend _ hK).carrier S = Fr at hFr
          generalize promises (M.extend _ hK).carrier S = Pm at hPm
          exact sep_mem_of_definable (by zfdef) hWK) fun ζ hζ ↦ by
            obtain ⟨q, hq, hle, h⟩ := hc.exists_above hT hγ' hζ
            exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hq, hle⟩
    obtain ⟨-, s, hs, F, hF, hξe, a, ha, hγa⟩ := ZFSet.mem_sep.mp hξD
    have haW : a ∈ aleph1In N := h1.symm ▸ h1K ▸ (mem_freeParts.mp hs).2.1 ha
    exact ⟨a, ZFSet.mem_sep.mpr ⟨haW, ξ, hξ, s, hs, F, hF, hξe, ha⟩, hγa⟩
  · obtain ⟨-, ξ, hξ, s, hs, F, hF, hξe, ha⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, η, hη, t, ht, P, hP, hηe, hb⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨ζ, hζ, h2, h3⟩ := hHd ξ hξ η hη
    obtain ⟨r, hr, E, hE, hζe⟩ := hc.total ζ (hHW hζ)
    have hs' := ((hc.le_iff ζ (hHW hζ) ξ (hHW hξ) r hr s hs E hE F hF hζe hξe).mp h2).1
    have ht' := ((hc.le_iff ζ (hHW hζ) η (hHW hη) r hr t ht E hE P hP hζe hηe).mp h3).1
    exact (mem_freeParts.mp hr).2.2.2 a (hs' ha) b (ht' hb) hab h

/-- **Free or bounded sets.** Schedule the free set order of each nonempty thin relation. -/
theorem SchedulesCompanions.freeOrBoundedIn (hB : B.SchedulesCompanions Q)
    (hfree : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R S}, Q V R S →
      aleph1In V = aleph1In M.carrier → S ≠ ∅ → Thin V S →
        ∃ e ∈ V, IsCopy (freeParts V S) (promises V S) R (aleph1In V) e)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hG : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hG).carrier := by
  have h1 := B.aleph1_stage B.index_top hG
  refine freeOrBoundedIn_of_thin fun S hS h0 ↦ ?_
  have hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := hS.sub p hp
    exact h1 ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨α, hα, hK, hSK, -, hc⟩ := hB.exists_stage hG hS.mem hSs hS.mem hSs
  have hKN := extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have h1K := B.aleph1_stage (B.index_lt hα) hK
  have hT : Thin (M.extend _ hK).carrier S := hS.anti hKN (h1.trans h1K.symm) hSK
  obtain ⟨e, he, hc⟩ := hfree hc h1K h0 hT
  exact exists_free_set hG hα (hgood α hα) hK hT he hc

/-- Free or bounded sets for the iteration using all companions. -/
theorem freeOrBoundedIn (hB : B.UsesAll I L) (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hG : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hG).carrier :=
  SchedulesCompanions.freeOrBoundedIn (Q := fun V _ ↦ Companion V I L) hB
    (fun hc _ ↦ hc.exists_isCopy) hgood hG

end Book

end TopologyByExample.Forcing
