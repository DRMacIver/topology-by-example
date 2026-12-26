/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Extend
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Layer006
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Partial functions which are not guessed by a countable model

Let `A` and `z` be sets of natural numbers. The pair `(A, z)` *escapes* a set `N` if no partial
function from the natural numbers to `{0, 1}` in `N` is defined on all of `A` and agrees there with
the characteristic function of `z`. We code this by the rows `{c₀ j, c₁ j}` for two injections with
disjoint ranges: the pair escapes an elementary submodel `N` if and only if the set of the numbers
`c₀ j`, for `j ∈ A \ z`, and `c₁ j`, for `j ∈ A ∩ z`, meets each set in `N` which meets all rows.

So the theorem on rows in countable support iterations applies. Let the iterands be proper and
preserve these rows. If a pair in the model of some stage escapes the generic extension of a
countable elementary submodel `N` of the ground model, then the generic filter of this stage extends
to a generic filter of each later stage, containing a given condition of `N`, for which the pair
still escapes the generic extension of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel RowHitting PPointLimit
open LaverHitting.Successor (stage)

/-- The pair `(A, z)` escapes `N`: no partial function in `N`, given by its domain `d` and the set
`e` of the arguments with value one, is defined on `A` and agrees there with `z`. -/
@[expose] def Escapes (N A z : ZFSet.{u}) : Prop :=
  ∀ d ∈ N, ∀ e ∈ N, d ⊆ ZFSet.omega → e ⊆ ZFSet.omega → ∃ j ∈ A, j ∈ d → ¬ (j ∈ e ↔ j ∈ z)

/-- Two injections on the natural numbers with disjoint ranges. -/
structure Digits (c₀ c₁ : ZFSet.{u}) : Prop where
  zero : IsInjection ZFSet.omega ZFSet.omega c₀
  one : IsInjection ZFSet.omega ZFSet.omega c₁
  ne : ∀ i j n, ZFSet.pair i n ∈ c₀ → ZFSet.pair j n ∉ c₁

/-- The poset preserves the rows given by each pair of injections with disjoint ranges. -/
@[expose] def KeepsEscape (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ c₀ c₁, Digits c₀ c₁ → RowPreservingFor V Q (c₀ ∪ c₁)

/-- A poset which preserves all rows preserves those of two injections. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.RowPreserving.keepsEscape {V : Set ZFSet.{u}}
    [TransitiveModel V] {Q : ForcingPoset V} (h : RowPreserving V Q) : KeepsEscape V Q :=
  fun _ _ _ ↦ h _

/-- The set of the codes of the values of `z` on `A`. -/
noncomputable def codes (c₀ c₁ A z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ j ∈ A, (j ∉ z ∧ ZFSet.pair j i ∈ c₀) ∨ (j ∈ z ∧ ZFSet.pair j i ∈ c₁))
    ZFSet.omega

theorem codes_mem {V : Set ZFSet.{u}} [TransitiveModel V] {c₀ c₁ A z : ZFSet.{u}} (h₀ : c₀ ∈ V)
    (h₁ : c₁ ∈ V) (hA : A ∈ V) (hz : z ∈ V) : codes c₀ c₁ A z ∈ V :=
  sep_mem_of_definable (by zfdef) omega_mem

/-- Two injections with disjoint ranges exist in every model. -/
theorem exists_digits (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ c₀ ∈ V, ∃ c₁ ∈ V, Digits c₀ c₁ := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨f, hf, hi⟩ := (hasInjectionIn_omega_prod_omega : HasInjectionIn V _ _)
  have hff := isFunction_of_isFunc hi.1
  let c (k : ℕ) := ZFSet.pairSep (fun j n ↦ ∀ v ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    v = ZFSet.pair j (zfNat k) → ZFSet.pair v n ∈ f) ZFSet.omega ZFSet.omega
  have hk (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have hp := prod_mem hω hω
  have hc (k : ℕ) : c k ∈ V := pairSep_mem (by have := hk k; zfdef) hω hω
  have hm {k : ℕ} {j n : ZFSet.{u}} : ZFSet.pair j n ∈ c k ↔
      j ∈ ZFSet.omega ∧ n ∈ ZFSet.omega ∧ ZFSet.pair (ZFSet.pair j (zfNat k)) n ∈ f := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hn, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj, hn, h _ (ZFSet.pair_mem_prod.mpr ⟨hj, zfNat_mem_omega k⟩) rfl⟩
    · rintro ⟨hj, hn, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨j, hj, n, hn, rfl, fun v _ hv ↦ hv ▸ h⟩
  have hin (k : ℕ) : IsInjection ZFSet.omega ZFSet.omega (c k) := by
    refine ⟨⟨fun x hx ↦ ?_, fun j hj ↦ ?_⟩, fun i hi' j hj n _ h h' ↦ ?_⟩
    · obtain ⟨j, hj, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩
    · have hv := ZFSet.pair_mem_prod.mpr ⟨hj, zfNat_mem_omega k⟩
      obtain ⟨n, hn, -⟩ := hi.1.2 _ hv
      exact ⟨n, hm.mpr ⟨hj, (ZFSet.pair_mem_prod.mp (hi.1.1 hn)).2, hn⟩, fun m h ↦
        hff.2 _ _ _ (hm.mp h).2.2 hn⟩
    · obtain ⟨hi₁, hn, h⟩ := hm.mp h
      obtain ⟨hj₁, -, h'⟩ := hm.mp h'
      exact (ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi₁, zfNat_mem_omega k⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hj₁, zfNat_mem_omega k⟩) n hn h h')).1
  refine ⟨c 0, hc 0, c 1, hc 1, hin 0, hin 1, fun i j n h h' ↦ ?_⟩
  obtain ⟨hi₁, hn, h⟩ := hm.mp h
  obtain ⟨hj₁, -, h'⟩ := hm.mp h'
  have := (ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi₁, zfNat_mem_omega 0⟩) _
    (ZFSet.pair_mem_prod.mpr ⟨hj₁, zfNat_mem_omega 1⟩) n hn h h')).2
  exact zero_ne_one (zfNat_injective this)

section Codes

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N c₀ c₁ A z : ZFSet.{u}}

/-- The rows are nonempty. -/
theorem Digits.nonemptyRows (h : Digits c₀ c₁) : NonemptyRows (c₀ ∪ c₁) := by
  refine ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h.zero.1.1 ·) (h.one.1.1 ·), fun m hm ↦ ?_⟩
  obtain ⟨i, hi, -⟩ := h.zero.1.2 m hm
  exact ⟨i, (ZFSet.pair_mem_prod.mp (h.zero.1.1 hi)).2, ZFSet.mem_union.mpr (.inl hi)⟩

/-- The coding set meets all suitable sets of an elementary submodel which the pair escapes. -/
theorem Escapes.hits (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega ∈ θ) (hN : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (h₀ : c₀ ∈ N)
    (h₁ : c₁ ∈ N) (hA : A ⊆ ZFSet.omega) (h : Escapes N A z) {W : ZFSet.{u}} (hW : W ∈ N)
    (hm : MeetsSet (c₀ ∪ c₁) W) : ∃ i ∈ W, i ∈ codes c₀ c₁ A z := by
  have hωN := elemSubmodel_omega_mem hθ hr hw hN.2.2 ⟨_, hW⟩
  have hl : ∀ x ∈ [c₀, c₁, W], x ∈ N := by simp [h₀, h₁, hW]
  let d := ZFSet.sep (fun j ↦ ¬ ((∃ i ∈ W, ZFSet.pair j i ∈ c₀) ∧ ∃ i ∈ W, ZFSet.pair j i ∈ c₁))
    ZFSet.omega
  let e := ZFSet.sep (fun j ↦ ∃ i ∈ W, ZFSet.pair j i ∈ c₀) ZFSet.omega
  have hd : d ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hN hωN
    ((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 2)).and
      (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))).not _ hl fun _ _ ↦ Iff.rfl
  have he : e ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hN hωN
    (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 2)) _ hl fun _ _ ↦ Iff.rfl
  obtain ⟨j, hj, hjd⟩ := h d hd e he ZFSet.sep_subset ZFSet.sep_subset
  have hjω := hA hj
  have hje : j ∈ e ↔ ∃ i ∈ W, ZFSet.pair j i ∈ c₀ := by simp [e, ZFSet.mem_sep, hjω]
  have hz (i) (hi : i ∈ W) (h : ZFSet.pair j i ∈ c₀) (hz : j ∉ z) :
      ∃ i ∈ W, i ∈ codes c₀ c₁ A z :=
    ⟨i, hi, ZFSet.mem_sep.mpr ⟨hm.1 hi, j, hj, .inl ⟨hz, h⟩⟩⟩
  have ho (i) (hi : i ∈ W) (h : ZFSet.pair j i ∈ c₁) (hz : j ∈ z) :
      ∃ i ∈ W, i ∈ codes c₀ c₁ A z :=
    ⟨i, hi, ZFSet.mem_sep.mpr ⟨hm.1 hi, j, hj, .inr ⟨hz, h⟩⟩⟩
  by_cases hd' : j ∈ d
  · have := hjd hd'
    rw [hje] at this
    obtain ⟨i, hi, hic⟩ := hm.2 j hjω
    by_cases hjz : j ∈ z
    · rcases ZFSet.mem_union.mp hic with hic | hic
      · exact (this (iff_of_true ⟨i, hi, hic⟩ hjz)).elim
      · exact ho i hi hic hjz
    · by_cases h0 : ∃ i ∈ W, ZFSet.pair j i ∈ c₀
      · obtain ⟨i, hi, hic⟩ := h0
        exact hz i hi hic hjz
      · exact (this (iff_of_false h0 hjz)).elim
  · obtain ⟨⟨i, hi, hic⟩, k, hk, hkc⟩ : (∃ i ∈ W, ZFSet.pair j i ∈ c₀) ∧
        ∃ i ∈ W, ZFSet.pair j i ∈ c₁ := by
      by_contra hn
      exact hd' (ZFSet.mem_sep.mpr ⟨hjω, hn⟩)
    by_cases hjz : j ∈ z
    exacts [ho k hk hkc hjz, hz i hi hic hjz]

/-- If the coding set meets all suitable sets of an elementary submodel, then the pair escapes the
submodel. -/
theorem escapes_of_hits (hc : Digits c₀ c₁) (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega ∈ θ) (hN : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (h₀ : c₀ ∈ N)
    (h₁ : c₁ ∈ N)
    (h : ∀ W ∈ N, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ codes c₀ c₁ A z) : Escapes N A z := by
  intro d hd e he _ _
  have hωN := elemSubmodel_omega_mem hθ hr hw hN.2.2 ⟨_, hd⟩
  -- The values which the partial function does not take.
  let W := ZFSet.sep (fun i ↦ ∃ j ∈ ZFSet.omega, (ZFSet.pair j i ∈ c₀ ∧ (j ∈ d → j ∈ e)) ∨
    (ZFSet.pair j i ∈ c₁ ∧ (j ∈ d → j ∉ e))) ZFSet.omega
  have hW : W ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hN hωN
    (PureDelta0.bex 5 (((PureDelta0.pair_mem 0 1 2).and ((PureDelta0.mem 0 4).imp
      (PureDelta0.mem 0 5))).or ((PureDelta0.pair_mem 0 1 3).and ((PureDelta0.mem 0 4).imp
        (PureDelta0.mem 0 5).not)))) [c₀, c₁, d, e, ZFSet.omega]
      (by simp [h₀, h₁, hd, he, hωN]) fun _ _ ↦ Iff.rfl
  obtain ⟨i, hi, hi'⟩ := h W hW ⟨ZFSet.sep_subset, fun j hj ↦ by
    obtain ⟨m, hm, -⟩ := hc.zero.1.2 j hj
    obtain ⟨n, hn, -⟩ := hc.one.1.2 j hj
    by_cases hje : j ∈ d → j ∈ e
    · exact ⟨m, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hc.zero.1.1 hm)).2, j, hj,
        .inl ⟨hm, hje⟩⟩, ZFSet.mem_union.mpr (.inl hm)⟩
    · exact ⟨n, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hc.one.1.1 hn)).2, j, hj,
        .inr ⟨hn, fun _ h ↦ hje fun _ ↦ h⟩⟩, ZFSet.mem_union.mpr (.inr hn)⟩⟩
  obtain ⟨hiω, j, hj, hj'⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨-, k, hk, hk'⟩ := ZFSet.mem_sep.mp hi'
  have key {c : ZFSet.{u}} (hc : IsInjection ZFSet.omega ZFSet.omega c)
      (h : ZFSet.pair j i ∈ c) (h' : ZFSet.pair k i ∈ c) : j = k :=
    hc.2 j hj k (ZFSet.pair_mem_prod.mp (hc.1.1 h')).1 i hiω h h'
  refine ⟨k, hk, fun hkd ↦ ?_⟩
  rcases hj' with ⟨h, hje⟩ | ⟨h, hje⟩ <;> rcases hk' with ⟨hkz, h'⟩ | ⟨hkz, h'⟩
  · obtain rfl := key hc.zero h h'
    exact fun hiff ↦ hkz (hiff.mp (hje hkd))
  · exact (hc.ne _ _ _ h h').elim
  · exact (hc.ne _ _ _ h' h).elim
  · obtain rfl := key hc.one h h'
    exact fun hiff ↦ hje hkd (hiff.mpr hkz)

end Codes

section Tail

variable {M : CTM.{u}} {κ α β θ N A z p q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hα : α ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- The submodel `N` contains two injections with disjoint ranges and the name for their rows. -/
structure HasDigits (N c₀ c₁ : ZFSet.{u}) : Prop extends Digits c₀ c₁ where
  mem_zero : c₀ ∈ N
  mem_one : c₁ ∈ N
  mem_table : constTable (c₀ ∪ c₁) ∈ N

/-- **Escaping pairs in the rest of an iteration.** Let all iterands be proper and preserve the rows
of two injections. If the generic filter `K` of stage `β` contains an `N`-generic condition, and a
pair in the model of this stage escapes the generic extension of `N`, then for each condition `p`
in `N` of a later stage whose restriction lies in `K` there is a generic filter of the later stage
which contains `p`, extends `K` and contains an `N`-generic condition, and for which the pair
escapes the generic extension of `N`. -/
theorem exists_generic_escapes (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {c₀ c₁ : ZFSet.{u}} (hc : HasDigits N c₀ c₁)
    (hm : Model M.carrier θ N) (hpow : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ)
    (hPN : (P S hα).P ∈ N) (hLN : (P S hα).le ∈ N) (hβα : β ⊆ α) (hβN : β ∈ N)
    (hK : IsGeneric (P S hβ) K) (hqK : q ∈ K) (hq : IsNGenericIn M.carrier (P S hβ) N q)
    (hA : A ∈ (M.extend _ hK).carrier) (hAω : A ⊆ ZFSet.omega) (hz : z ∈ (M.extend _ hK).carrier)
    (hesc : Escapes (genericSubmodel (P S hβ) N K) A z)
    (hpN : p ∈ N) (hp : p ∈ (P S hα).P) (hpK : restrict p β ∈ K) :
    ∃ G, IsGeneric (P S hα) G ∧ p ∈ G ∧ Unpredictable.upTo S hβ G = K ∧
      (∃ r ∈ G, IsNGenericIn M.carrier (P S hα) N r) ∧
        Escapes (genericSubmodel (P S hα) N G) A z := by
  have hw := hm.omega
  have he : c₀ ∪ c₁ ∈ M.carrier := union_mem (hm.trans hc.mem_zero) (hm.trans hc.mem_one)
  have hne := hc.nonemptyRows
  obtain ⟨hPβ, hLβ, hpowβ⟩ :=
    csIter_reflect_stage S hm.mem hm.regular hα hpow hm.elem hPN hLN hβ hβα hβN
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hw hm.elem.2.2 ⟨_, hPN⟩
  -- The generic extensions of the submodel are elementary submodels.
  have hel {a : ZFSet.{u}} (ha : a ∈ insert κ κ) (h1 : (P S ha).P ∈ N) (h2 : (P S ha).le ∈ N)
      (h3 : powersetIn M.carrier (P S ha).P ∈ heredCardLtIn M.carrier θ) {L : Set ZFSet.{u}}
      (hL : IsGeneric (P S ha) L) {r : ZFSet.{u}} (hr : r ∈ L)
      (hrg : IsNGenericIn M.carrier (P S ha) N r) :
      θ ∈ (M.extend _ hL).carrier ∧ IsRegularCardinalIn (M.extend _ hL).carrier θ ∧
        IsCountableElemSubmodel (M.extend _ hL).carrier (genericSubmodel (P S ha) N L)
          (heredCardLtIn (M.extend _ hL).carrier θ) ∧
        c₀ ∈ genericSubmodel (P S ha) N L ∧ c₁ ∈ genericSubmodel (P S ha) N L := by
    have hsub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (P S ha) N L :=
      (mem_genericSubmodel_iff _ hL.one_mem).mpr
        ⟨_, hm.check_mem h0N hx, isName_check (P S ha).one_mem_P _, val_check hL.one_mem x⟩
    exact ⟨subset_genericExtension _ hL.one_mem hm.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn M _ hm.mem hm.regular hw (hm.elem.2.2.1 h1) hL,
      elemSubmodel_generic_extension M _ hm.mem hm.regular hw h3 hm.elem h1 h2 hrg hL hr,
      hsub hc.mem_zero, hsub hc.mem_one⟩
  obtain ⟨hθK, hrK, heK, h0K, h1K⟩ := hel hβ hPβ hLβ hpowβ hK hqK hq
  -- A name for the coding set.
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hH : codes c₀ c₁ A z ∈ (M.extend _ hK).carrier :=
    codes_mem (hsK (hm.trans hc.mem_zero)) (hsK (hm.trans hc.mem_one)) hA hz
  obtain ⟨τ, hτ, hτn, hτv⟩ := hH
  have hh : ∀ W ∈ genericSubmodel (P S hβ) N K, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ val K τ := by
    intro W hW hmW
    rw [hτv]
    exact hesc.hits hθK hrK hw heK h0K h1K hAω hW hmW
  have hvc {L : Set ZFSet.{u}} (hL : IsGeneric (P S hβ) L) (x : ZFSet.{u}) :
      val L (check ∅ x) = x := val_check hL.one_mem x
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => τ
    | 1 => genericSubmodelName (P S hβ) N
    | 2 => check ∅ (c₀ ∪ c₁)
    | _ => check ∅ ZFSet.omega
  obtain ⟨q₁, hq₁, hf⟩ := exists_forces hK (ρ := ρ)
    (R := fun _ ρ ↦ ∀ X ∈ ρ 1, (X ⊆ ρ 3 ∧ ∀ m ∈ ρ 3, ∃ i ∈ X, ZFSet.pair m i ∈ ρ 2) →
      ∃ i ∈ X, i ∈ ρ 0)
    (PureDelta0.ball 1 (((PureDelta0.subset 0 4).and
      (.ball 4 (.bex 1 (PureDelta0.pair_mem 1 0 5)))).imp
        (.bex 0 (PureDelta0.mem 0 2)))).toPureFormula
    (by
      rintro (_ | _ | _ | _)
      exacts [hτ, genericSubmodelName_mem _ hm.elem.1, check_mem (empty_mem _) he,
        check_mem (empty_mem _) omega_mem])
    (by
      rintro (_ | _ | _ | _)
      exacts [hτn, isName_genericSubmodelName _ N, isName_check (P S hβ).one_mem_P _,
        isName_check (P S hβ).one_mem_P _])
    (by simp only [Function.comp_apply, ρ, hvc hK]; exact hh)
  obtain ⟨q₂, hq₂, hq₂q, hq₂q₁⟩ := hK.directed hqK hq₁
  have hq₂P := hK.subset hq₂
  have hg₂ : IsNGenericIn M.carrier (P S hβ) N q₂ :=
    ⟨hq₂P, fun D hD hs hd v hv ↦ hq.2 D hD hs hd v (hv.trans hq₂q)⟩
  have hhit : HitAt M (P S hβ) N (constTable (c₀ ∪ c₁)) τ q₂ := by
    intro L hL hqL W hW hmW
    have := hf L hL (hL.upward hqL (hK.subset hq₁) hq₂q₁)
    simp only [Function.comp_apply, ρ, hvc hL] at this
    exact this W hW ((meetsRows_constTable hL.one_mem).mp hmW)
  have hrows : Rows S hβ N (constTable (c₀ ∪ c₁)) := by
    refine ⟨hc.mem_table, fun c m i hc ↦ by
      rw [(pair_constTable.mp hc).1]; exact (P S hβ).one_mem_P, fun R hR m hm ↦ ?_⟩
    obtain ⟨i, hi, hie⟩ := hne.2 m hm
    exact ⟨i, hi, R, .refl hR, _, (P S hβ).one_mem_P, (P S hβ).le_one R hR,
      pair_constTable.mpr ⟨rfl, hie⟩⟩
  -- Extend the master condition.
  have hext : ConditionalExtension M S (constTable (c₀ ∪ c₁)) hα :=
    conditionalExtension_of_rows S hproper hlim (fun γ hγ L hL e' hev ↦ by
      rw [evaluates_constTable hne hL.one_mem hev]
      exact hrow γ hγ L hL _ _ hc.toDigits) hα
  obtain ⟨r, ⟨hrq, hrg, hrp⟩, hrh⟩ := hext hm.mem hm.regular hm.large hpow hm.elem hPN hLN hβ
    hβα hβN hrows hq₂P hg₂ hτ hτn hhit hpN hp
  obtain ⟨G, hG, hrG, hGK⟩ := Unpredictable.exists_generic_extending hβα hK hrg.1 (hrq ▸ hq₂)
  have hpG : p ∈ G := by
    have hpG : restrict p β ∈ Unpredictable.upTo S hβ G := hGK.symm ▸ hpK
    obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hrG hpG.2
    exact hG.upward hv hp (hrp v (hG.subset hv) hvr hvp)
  refine ⟨G, hG, hpG, hGK, ⟨r, hrG, hrg⟩, ?_⟩
  obtain ⟨hθG, hrG', heG, h0G, h1G⟩ := hel hα hPN hLN hpow hG hrG hrg
  refine escapes_of_hits hc.toDigits hθG hrG' hw heG h0G h1G fun W hW hmW ↦ ?_
  have hv : val G τ = codes c₀ c₁ A z := by
    rw [← hτv]
    refine Unpredictable.val_congr (fun x hx ↦ ?_) hτn
    rw [← hGK]
    exact ⟨fun h ↦ ⟨hx, h⟩, And.right⟩
  exact hv ▸ hrh G hG hrG W hW ((meetsRows_constTable hG.one_mem).mpr hmW)

end Tail

end TopologyByExample.Forcing.TrivialInPowerRows
