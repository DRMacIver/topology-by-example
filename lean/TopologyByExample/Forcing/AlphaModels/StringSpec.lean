/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.SummableReals
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import all TopologyByExample.Forcing.AlphaModels.RealPoset
import all TopologyByExample.Forcing.AlphaModels.SummableReals

/-!
# The poset of strings as an iterand with countable support

A `σ`-centred poset of sets of natural numbers which is given by bounded formulas can be used in
iterations with countable support (`RealPoset.spec`). We apply this to the poset of strings. It adds
a dominating real, a Cohen real, and an infinite set of strings which is almost disjoint from each
set of the ground model that has at most one string of each length.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight RandomGuess Hechler CreatureQSet ProperIteration

namespace RealPoset

variable (Q : RealPoset.{u}) (M : CTM.{u})

private theorem subset_base {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega) : x ⊆ base.{u} :=
  fun _ hz ↦ ZFSet.mem_union.mpr (.inr (h hz))

/-- The poset, in terms of bounded formulas for subsets of a countable set. -/
theorem exists_bounded : ∃ D : BoundedPoset M,
    (∀ x, D.Cond x ↔ ∃ U : Set ℕ, x = natSet U ∧ Q.Cond U) ∧
      ∀ U V : Set ℕ, D.Order (natSet U) (natSet V) ↔ Q.Cond U ∧ Q.Cond V ∧ Q.Le U V := by
  obtain ⟨C, L, hC, hL, hCi, hLi⟩ := Q.exists_formulas
  let env : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega | _ => primSet
  let C' (ρ : ℕ → ZFSet.{u}) : Prop := ρ 0 ⊆ ρ 1 ∧ C (asg (ρ 1) (ρ 2) (ρ 0) (ρ 0))
  let L' (ρ : ℕ → ZFSet.{u}) : Prop := L (asg (ρ 2) (ρ 3) (ρ 0) (ρ 1))
  have h1 {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) (a b c d : ℕ) :
      PureDelta0 fun ρ ↦ F (asg (ρ a) (ρ b) (ρ c) (ρ d)) := by
    refine (hF.reindex fun | 0 => a | 1 => c | 2 => d | 3 => b | _ => a).of_iff fun ρ ↦
      iff_of_eq (congrArg F ?_)
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => rfl
  have hC' {x : ZFSet.{u}} : C' (envCons x env) ↔ ∃ U : Set ℕ, x = natSet U ∧ Q.Cond U := by
    constructor
    · rintro ⟨h, hx⟩
      obtain ⟨U, rfl⟩ := exists_natSet (show x ⊆ ZFSet.omega from h)
      exact ⟨U, rfl, (hCi U U).mp hx⟩
    · rintro ⟨U, rfl, h⟩
      exact ⟨natSet_subset U, (hCi U U).mpr h⟩
  have hL' (U V : Set ℕ) : L' (envCons (natSet U) (envCons (natSet V) env)) ↔ Q.Le U V := hLi U V
  have h0 : C' (envCons ∅ env) := hC'.mpr ⟨∅, natSet_empty.symm, Q.empty⟩
  let D : BoundedPoset M :=
    { env := env
      env_mem := by
        rintro (_ | _)
        exacts [omega_mem, primSet_mem]
      C := C'
      C_def := (PureDelta0.subset 0 1).and (h1 hC 1 2 0 0)
      L := L'
      L_def := h1 hL 2 3 0 1
      refl := fun x _ h ↦ by
        obtain ⟨U, rfl, hU⟩ := hC'.mp h
        exact (hL' U U).mpr (Q.refl hU)
      trans := fun x _ y _ z _ hx hy hz h h' ↦ by
        obtain ⟨U, rfl, hU⟩ := hC'.mp hx
        obtain ⟨V, rfl, hV⟩ := hC'.mp hy
        obtain ⟨W, rfl, hW⟩ := hC'.mp hz
        exact (hL' U W).mpr (Q.trans hU hV hW ((hL' U V).mp h) ((hL' V W).mp h'))
      empty := h0
      le_empty := fun x _ h ↦ by
        obtain ⟨U, rfl, hU⟩ := hC'.mp h
        have := (hL' U ∅).mpr (Q.le_empty hU)
        rwa [natSet_empty] at this }
  have hc (x) : D.Cond x ↔ ∃ U : Set ℕ, x = natSet U ∧ Q.Cond U := by
    refine ⟨fun h ↦ hC'.mp h.2, fun h ↦ ⟨?_, hC'.mpr h⟩⟩
    obtain ⟨U, rfl, -⟩ := h
    exact subset_base (natSet_subset U)
  have hn {U : Set ℕ} : D.Cond (natSet U) ↔ Q.Cond U := by
    refine (hc _).trans ⟨?_, fun h ↦ ⟨U, rfl, h⟩⟩
    rintro ⟨V, h, hV⟩
    rwa [natSet_injective h]
  exact ⟨D, hc, fun U V ↦ and_congr hn (and_congr hn (hL' U V))⟩

/-- Bounded formulas for the poset. -/
def bounded : BoundedPoset M := (Q.exists_bounded M).choose

variable {Q M} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)

/-- The poset given by the formulas is a copy of the poset. -/
theorem exists_isRealCopy_bounded : ∃ e ∈ V, IsRealCopy Q V ((Q.bounded M).poset hV).le
    ((Q.bounded M).poset hV).P e := by
  obtain ⟨hc, ho⟩ := (Q.exists_bounded M).choose_spec
  let P := (Q.bounded M).poset hV
  have hP : P.P ∈ V := P.P_mem
  have hm {x : ZFSet.{u}} : x ∈ P.P ↔ x ∈ V ∧ ∃ U : Set ℕ, x = natSet U ∧ Q.Cond U :=
    (BoundedPoset.mem_poset hV).trans (and_congr_right fun _ ↦ hc x)
  let e := ZFSet.pairSep (fun x y ↦ x = y) P.P P.P
  have he {x y : ZFSet.{u}} : ZFSet.pair x y ∈ e ↔ x ∈ P.P ∧ x = y := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨x', hx, y', -, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hx, h'⟩
    · rintro ⟨hx, rfl⟩
      exact ⟨x, hx, x, hx, rfl, rfl⟩
  refine ⟨e, pairSep_mem (by zfdef) hP hP, fun ξ hξ ↦ ?_, fun G hG hGc ↦ ?_, ?_,
    fun ξ hξ η hη G hG U hU hGc hUc h1 h2 ↦ ?_⟩
  · obtain ⟨hx, U, rfl, hU⟩ := hm.mp hξ
    exact ⟨U, hx, hU, he.mpr ⟨hξ, rfl⟩⟩
  · have h : natSet G ∈ P.P := hm.mpr ⟨hG, G, rfl, hGc⟩
    exact ⟨_, h, he.mpr ⟨h, rfl⟩⟩
  · exact he.mpr ⟨P.one_mem_P, rfl⟩
  · obtain ⟨-, rfl⟩ := he.mp h1
    obtain ⟨-, rfl⟩ := he.mp h2
    refine (BoundedPoset.poset_le hV).trans ⟨fun h ↦ ((ho G U).mp h.2.2).2.2, fun h ↦
      ⟨hG, hU, (ho G U).mpr ⟨hGc, hUc, h⟩⟩⟩

/-- The poset satisfies the countable chain condition. -/
theorem hasCCC_bounded : HasCCC V ((Q.bounded M).poset hV) := by
  obtain ⟨e, he, h⟩ := exists_isRealCopy_bounded (Q := Q) hV
  exact isSigmaCentredIn_implies_hasCCC _ (h.isSigmaCentredIn rfl rfl he)

section Spec

variable (Q) (M) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **A `σ`-centred poset of sets of natural numbers as an iterand.** -/
def spec : CSIterSpec M κ := (Q.bounded M).spec hκ ho

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_isPicIn : Supplies (Q.spec M hκ ho) fun N P ↦ IsPicIn N.carrier P :=
  (Q.bounded M).supplies hκ ho fun _ hN ↦ BoundedPoset.isPicIn_poset hN
    (isProperIn_of_hasCCC _ (hasCCC_bounded hN))

/-- The iterands are copies of the poset with the countable chain condition. -/
theorem supplies_isRealCopy : Supplies (Q.spec M hκ ho) fun N P ↦ HasCCC N.carrier P ∧
    ∃ e ∈ N.carrier, IsRealCopy Q N.carrier P.le P.P e :=
  (Q.bounded M).supplies hκ ho fun _ hN ↦ ⟨hasCCC_bounded hN, exists_isRealCopy_bounded hN⟩

end Spec

end RealPoset

namespace SummableLaver

open Encodable

variable {N : CTM.{u}} {P : ForcingPoset N.carrier} {e : ZFSet.{u}}

/-- The sequence of strings given by a generic filter. -/
private theorem exists_generic_strings (he : e ∈ N.carrier)
    (hc : IsRealCopy summablePoset N.carrier P.le P.P e) {H : Set ZFSet.{u}}
    (hH : IsGeneric P H) :
    ∃ g : ℕ → Str, (Ar (reals (N.extend P hH).carrier) fun p : ℕ × Str ↦ g p.1 = p.2) ∧
      ∃ S, IsStems (reals N.carrier) S ∧ IsLimit S g := by
  obtain ⟨h1, h2, h3, h4⟩ := genericSet_spec hH
  have hNK : N.carrier ⊆ (N.extend P hH).carrier := subset_genericExtension _ hH.one_mem
  have h := isStems hc P.P_mem he h2 h3 h4
  have h𝒦 : ArithClosed (reals (N.extend P hH).carrier) := arithClosed_reals
  obtain ⟨g, hg⟩ := h.exists_limit arithClosed_reals
  refine ⟨g, ?_, _, h, hg⟩
  have hS := stems_mem hNK h1 he
  have : Ar (reals (N.extend P hH).carrier) fun p : ℕ × Str ↦ ∃ s : List Str,
      s ∈ stems N.carrier (genericSet P H) e ∧ s[p.1]? = some p.2 := by arith h𝒦 [hS]
  refine this.of_iff fun ⟨n, k⟩ ↦ ⟨fun ⟨s, hs, hk⟩ ↦ hg.eq s hs n k hk, fun hk ↦ ?_⟩
  obtain ⟨s, hs, hn⟩ := hg.long n
  refine ⟨s, hs, ?_⟩
  have h1 := List.getElem?_eq_getElem hn
  rw [h1, ← hk, hg.eq s hs n _ h1]

/-- The poset of strings adds a dominating real. -/
theorem addsDominating_of_copy (he : e ∈ N.carrier)
    (hc : IsRealCopy summablePoset N.carrier P.le P.P e) : AddsDominating N P := by
  intro H hH
  obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic_strings he hc hH
  have h𝒦 : ArithClosed (reals (N.extend P hH).carrier) := arithClosed_reals
  obtain ⟨h, hh, hhg⟩ := exists_omegaFun (f := fun n ↦ (g n).length) (by
    obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (N.extend P hH).carrier) Q ∧
        ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals (N.extend P hH).carrier) fun p : ℕ × ℕ ↦ ∃ k : Str, Q (p.1, k) ∧
        k.length = p.2 := by arith h𝒦 [hQ]
    simp only [← hQi] at this
    exact this.of_iff fun p ↦ by simp)
  refine ⟨h, hh, fun f hf ↦ ?_⟩
  obtain ⟨f', hfa, hf'⟩ := exists_fun_of_mem (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hf).2
  obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg hfa
  refine ⟨zfNat m, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hmn : m ≤ n := by
    by_contra hlt
    exact ZFSet.mem_irrefl _ (hmn (zfNat_mem_iff.mpr (not_le.mp hlt)))
  rw [hhg, hf']
  exact (isOrdinal_omega.mem (zfNat_mem_omega _)).isTransitive _ (zfNat_mem_iff.mpr (hm n hmn))

/-- The poset of strings adds a Cohen real. -/
theorem addsCohen_of_copy (he : e ∈ N.carrier)
    (hc : IsRealCopy summablePoset N.carrier P.le P.P e) : AddsCohen N P := by
  intro H hH
  obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic_strings he hc hH
  have h𝒦 : ArithClosed (reals (N.extend P hH).carrier) := arithClosed_reals
  obtain ⟨c, hc, hcs⟩ := exists_point (V := (N.extend P hH).carrier)
    (x := fun i ↦ hd (g i)) (by
      obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (N.extend P hH).carrier) Q ∧
        ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals (N.extend P hH).carrier) fun n : ℕ ↦ ∃ k : Str, Q (n, k) ∧
          hd k = true := by arith h𝒦 [hQ, primrec_hd]
      simp only [← hQi] at this
      exact this.of_iff fun p ↦ by simp)
  refine ⟨c, hc, fun T hT hTn hcT ↦ ?_⟩
  obtain ⟨n, hn⟩ := hS.exists_seg_notMem arithClosed_reals hSg (T := {s | toSet s ∈ T})
    (ar_toSet hT) fun s ↦ by
    obtain ⟨t, ht, hst, htT⟩ := hTn.2 _ (toSet_mem s)
    obtain ⟨t, rfl⟩ := exists_toSet ht
    exact ⟨t, toSet_subset.mp hst, htT⟩
  exact hn (hcT _ (toSet_mem _) ((hcs _).mpr (by simp)))

/-- The poset adds an infinite set which is almost disjoint from all those sets of the model which
consist of codes of strings with different lengths. -/
def AddsEscaping (N : CTM.{u}) (P : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric P H), ∃ A ∈ reals (N.extend P hH).carrier, A.Infinite ∧
    ∀ T ∈ reals N.carrier, (∀ s : Str, encode s ∈ T → ∀ t : Str, encode t ∈ T →
      s.length = t.length → s = t) → (A ∩ T).Finite

/-- The poset of strings adds such a set. -/
theorem addsEscaping_of_copy (he : e ∈ N.carrier)
    (hc : IsRealCopy summablePoset N.carrier P.le P.P e) : AddsEscaping N P := by
  intro H hH
  obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic_strings he hc hH
  have h𝒦 : ArithClosed (reals (N.extend P hH).carrier) := arithClosed_reals
  refine ⟨{n | ∃ i : ℕ, n = encode (g i)}, ?_, ?_, fun T hT hTu ↦ ?_⟩
  · obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (N.extend P hH).carrier) Q ∧
      ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals (N.extend P hH).carrier) fun n : ℕ ↦ ∃ (i : ℕ) (k : Str), Q (i, k) ∧
        n = encode k := by arith h𝒦 [hQ]
    simp only [← hQi, exists_eq_left'] at this
    simpa [Ar] using this
  · obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg (f := fun n ↦ n)
      (Ar.eq arithClosed_reals .fst .snd)
    intro hfin
    obtain ⟨B, hB⟩ := ((hfin.preimage
      (encode_injective (α := Str)).injOn).image List.length).bddAbove
    have h1 := hm (max m B) (le_max_left _ _)
    have h2 := hB ⟨g (max m B), ⟨_, rfl⟩, rfl⟩
    exact absurd (h1.trans_le h2) (le_max_right _ _).not_gt
  · obtain ⟨m, hm⟩ := hS.eventually_avoids arithClosed_reals hSg (T := {s | encode s ∈ T}) (by
      have h1 : Ar (reals N.carrier) fun n : ℕ ↦ n ∈ T := by simpa [Ar] using hT
      exact h1.comp arithClosed_reals (f := fun s : Str ↦ encode s) .encode) hTu
    refine ((Set.finite_Iio m).image fun i ↦ encode (g i)).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, not_le.mp fun h ↦ hm i h hi, rfl⟩

/-- If such sets are added cofinally often, then any `ℵ₁` thin sets of strings can be escaped. -/
theorem escapesIn_of_cofinally {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic spec) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    (h : Cofinally spec AddsEscaping) : EscapesIn (M.extend _ hG).carrier := by
  intro D hD hDω hD1
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hCH hG h hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) hD
    (fun X hX ↦ ((mem_powersetIn omega_mem).mp (hDω hX)).2) hD1
  obtain ⟨A, hA, hAi, hAT⟩ := hΦ H hH
  exact ⟨A, hsub hA, hAi, fun T hT ↦ hAT T (hN _ hT)⟩

end SummableLaver

end TopologyByExample.Forcing
