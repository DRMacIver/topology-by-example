/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniformisingRows.ProductMartin
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Posets which contain copies of themselves

Let `Q` be a poset of an inner model `V`, and let `e` be a set of triples `((m, p), r)`, to be read
as "`r` is stronger than the `m`-th copy of `p`". If the first two copies do not interfere, then
the chain condition for a product `U × Q` implies the one for `S × (U × Q)`, for all sufficiently
closed parts `S` of `Q`. If in addition some copy of `p` is compatible with `q` for all `p` and `q`,
then the forcing axiom `ProductMartin` for `U × Q` makes all parts of size `ℵ₁` `σ`-centred.

* `restrictTo`: the restriction of a poset to a set of conditions.
* `Copies`, `IsPart`: the assumptions on `e` and `S`.
* `Copies.hasCCC_prod`: the chain condition.
* `Copies.isSigmaCentredIn`: the parts are `σ`-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

/-- If `S` is a finite set and each member of `S` is related to a member of a filter `H`, then one
member of `H` is related to all members of `S`. -/
theorem exists_mem_filter_forall {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {H : ZFSet.{u}} (h1 : Q.one ∈ H) (hd : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q)
    {K : ZFSet.{u} → ZFSet.{u} → Prop} (hK : ∀ p r r', K p r → Q.Le r' r → K p r')
    {S : Set ZFSet.{u}} (hS : S.Finite) (h : ∀ p ∈ S, ∃ r ∈ H, K p r) :
    ∃ r ∈ H, ∀ p ∈ S, K p r := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, h1, fun _ h ↦ h.elim⟩
  | insert _ _ ih =>
    obtain ⟨r, hr, hrK⟩ := ih fun p hp ↦ h p (Set.mem_insert_of_mem _ hp)
    obtain ⟨q, hq, hqK⟩ := h _ (Set.mem_insert _ _)
    obtain ⟨t, ht, htr, htq⟩ := hd r hr q hq
    refine ⟨t, ht, fun p hp ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hp with rfl | hp
    exacts [hK _ _ _ hqK htq, hK _ _ _ (hrK p hp) htr]

section Sub

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The restriction of the order of a poset to a set of conditions. -/
@[expose] noncomputable def restrictTo (Q : ForcingPoset N) (S : ZFSet.{u}) (hS : S ∈ N)
    (hSP : S ⊆ Q.P) (h1 : Q.one ∈ S) : ForcingPoset N where
  P := S
  le := ZFSet.sep (· ∈ Q.le) (ZFSet.prod S S)
  one := Q.one
  P_mem := hS
  le_mem := sep_mem_of_definable (DefinablePred.mem_const Q.le_mem 0) (prod_mem hS hS)
  one_mem := Q.one_mem
  one_mem_P := h1
  le_subset := ZFSet.sep_subset
  le_refl p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, Q.le_refl p (hSP hp)⟩
  le_trans p q r hpq hqr := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp hqr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h1).1,
      (ZFSet.pair_mem_prod.mp h3).2⟩, Q.le_trans h2 h4⟩
  le_one p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h1⟩, Q.le_one p (hSP hp)⟩

theorem restrictTo_le_iff {Q : ForcingPoset N} {S p q : ZFSet.{u}} {hS : S ∈ N}
    {hSP : S ⊆ Q.P} {h1 : Q.one ∈ S} :
    (restrictTo Q S hS hSP h1).Le p q ↔ p ∈ S ∧ q ∈ S ∧ Q.Le p q := by
  change ZFSet.pair p q ∈ ZFSet.sep (· ∈ Q.le) (ZFSet.prod S S) ↔ _
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  rfl

end Sub

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- The set `e` consists of triples `((m, p), r)` such that `r` is stronger than the `m`-th copy of
the condition `p` of `Q`. -/
structure Copies (Q : ForcingPoset V) (e : ZFSet.{u}) : Prop where
  mono : ∀ m p r r', ZFSet.pair (ZFSet.pair m p) r ∈ e → Q.Le r' r →
    ZFSet.pair (ZFSet.pair m p) r' ∈ e
  two : ∀ p ∈ Q.P, ∀ q ∈ Q.P, ∃ r ∈ Q.P, ZFSet.pair (ZFSet.pair (zfNat 0) p) r ∈ e ∧
    ZFSet.pair (ZFSet.pair (zfNat 1) q) r ∈ e
  dense : ∀ p ∈ Q.P, ∀ q ∈ Q.P, ∃ m ∈ ZFSet.omega, ∃ r, Q.Le r q ∧
    ZFSet.pair (ZFSet.pair m p) r ∈ e
  back : ∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ∃ p' ∈ Q.P, ∀ p ∈ Q.P,
    ZFSet.pair (ZFSet.pair m p) r ∈ e → Q.Le p' p

/-- The set `S` of conditions is a part of `Q`: each condition of `Q` has a restriction to `S`, and
this is compatible with copies. -/
structure IsPart (Q : ForcingPoset V) (e S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  subset : S ⊆ Q.P
  one : Q.one ∈ S
  reduce : ∀ r ∈ Q.P, ∃ r' ∈ S, (∀ p ∈ S, Q.Le r p → Q.Le r' p) ∧ ∀ m, ∀ p ∈ S,
    ZFSet.pair (ZFSet.pair m p) r ∈ e → ZFSet.pair (ZFSet.pair m p) r' ∈ e

variable {Q U : ForcingPoset V} {e S : ZFSet.{u}}

/-- The poset of the conditions in a part. -/
@[expose] noncomputable def IsPart.poset (h : IsPart Q e S) : ForcingPoset V :=
  restrictTo Q S h.mem h.subset h.one

theorem IsPart.le_iff (h : IsPart Q e S) {p q : ZFSet.{u}} :
    h.poset.Le p q ↔ p ∈ S ∧ q ∈ S ∧ Q.Le p q := restrictTo_le_iff

/-- Two conditions of a part which are compatible in `Q` are compatible in the part. -/
theorem IsPart.compat (h : IsPart Q e S) {p q : ZFSet.{u}} (hp : p ∈ S) (hq : q ∈ S)
    (hpq : Q.Compat p q) : h.poset.Compat p q := by
  obtain ⟨r, hr, h1, h2⟩ := hpq
  obtain ⟨r', hr', hle, -⟩ := h.reduce r hr
  exact ⟨r', hr', h.le_iff.mpr ⟨hr', hp, hle p hp h1⟩, h.le_iff.mpr ⟨hr', hq, hle q hq h2⟩⟩

/-- **The chain condition.** If `U × Q` is ccc in `N`, then so is `S × (U × Q)`. -/
theorem Copies.hasCCC_prod (he : e ∈ V) (h : Copies Q e) (hS : IsPart Q e S) (hVN : V ⊆ N)
    (hc : HasCCC N ((b3ProdPoset U Q).lift hVN)) :
    HasCCC N (b3ProdPoset (hS.poset.lift hVN) ((b3ProdPoset U Q).lift hVN)) := by
  have hR : Definable2 N (fun x y ↦ ∃ q ∈ S, ∃ a ∈ (b3ProdPoset U Q).P, ∃ t ∈ U.P, ∃ p ∈ Q.P,
      ∃ r ∈ Q.P, x = ZFSet.pair q a ∧ a = ZFSet.pair t p ∧ y = ZFSet.pair t r ∧
        ZFSet.pair (ZFSet.pair (zfNat 0) q) r ∈ e ∧ ZFSet.pair (ZFSet.pair (zfNat 1) p) r ∈ e) :=
    ((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 9
      ((PureDelta0.isPair 4 3 5).and ((PureDelta0.isPair 2 1 3).and ((PureDelta0.isPair 2 0 6).and
        ((PureDelta0.tripleMem 12 4 0 11).and
          (PureDelta0.tripleMem 13 1 0 11)))))))))).toDefinable2 (M := N)
            [S, (b3ProdPoset U Q).P, U.P, Q.P, e, zfNat 0, zfNat 1] (by
              simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
              exact ⟨hVN hS.mem, hVN (b3ProdPoset U Q).P_mem, hVN U.P_mem, hVN Q.P_mem, hVN he,
                trans omega_mem (zfNat_mem_omega 0), trans omega_mem (zfNat_mem_omega 1)⟩)).of_iff
                  fun _ _ ↦ Iff.rfl
  refine hasCCC_of_reflects hc hR (fun x hx ↦ ?_) ?_
  · obtain ⟨q, hq, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨r, hr, h1, h2⟩ := h.two q (hS.subset hq) p hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, hr⟩, q, hq, _, ha, t, ht, p, hp, r, hr, rfl, rfl, rfl,
      h1, h2⟩
  · rintro x - x' - y - y' - ⟨q, hq, a, ha, t, ht, p, hp, r, hr, rfl, rfl, rfl, h1, h2⟩
      ⟨q', hq', a', ha', t', ht', p', hp', r', hr', rfl, rfl, rfl, h1', h2'⟩ hyy
    obtain ⟨htt, s, hs, hsr, hsr'⟩ :=
      (b3ProdPoset_compat_iff (P := U) (Q := Q) ht hr ht' hr').mp hyy
    refine (b3ProdPoset_compat_iff (P := hS.poset.lift hVN) (Q := (b3ProdPoset U Q).lift hVN)
      hq ha hq' ha').mpr ⟨hS.compat hq hq' ?_,
        (b3ProdPoset_compat_iff (P := U) (Q := Q) ht hp ht' hp').mpr ⟨htt, ?_⟩⟩
    · obtain ⟨z, hz, hle⟩ := h.back _ (zfNat_mem_omega 0) s hs
      exact ⟨z, hz, hle q (hS.subset hq) (h.mono _ _ _ _ h1 hsr),
        hle q' (hS.subset hq') (h.mono _ _ _ _ h1' hsr')⟩
    · obtain ⟨z, hz, hle⟩ := h.back _ (zfNat_mem_omega 1) s hs
      exact ⟨z, hz, hle p hp (h.mono _ _ _ _ h2 hsr), hle p' hp' (h.mono _ _ _ _ h2' hsr')⟩

/-- A poset of `V` is a reduct of itself. -/
theorem isReduct_lift (Q : ForcingPoset V) (hVN : V ⊆ N) : IsReduct Q (Q.lift hVN) :=
  ⟨fun _ h ↦ h, fun _ _ h ↦ h, fun r hr ↦ ⟨r, hr, fun _ _ h ↦ h⟩⟩

variable {T : ForcingPoset V} {I : ZFSet.{u}} {s : Prop}

/-- A filter on a part of size `ℵ₁` which meets `ℵ₁` definable dense sets. -/
theorem IsPart.exists_filter (hS : IsPart Q e S) (hM : ProductMartin V N T I s)
    (hc : HasCCC N (b3ProdPoset (hS.poset.lift hM.subset) (T.lift hM.subset)))
    (hSi : HasInjectionIn V S (aleph1In V)) {J : ZFSet.{u}} (hJ : J ∈ N)
    (hJi : HasInjectionIn N J (aleph1In N)) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 N R) (hd : ∀ j ∈ J, ∀ p ∈ S, ∃ q ∈ S, Q.Le q p ∧ R j q) :
    ∃ H ∈ N, H ⊆ S ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ j ∈ J, ∃ q ∈ H, R j q := by
  obtain ⟨H, hH, h1, h2, -, h3, h4⟩ := hM.exists_filter (Q := hS.poset.lift hM.subset)
    (hM.aleph1 ▸ hSi.in_larger_model hM.subset) hc (.inl ⟨_, isReduct_lift _ hM.subset, hSi⟩) hJ hJi
    hR fun j hj p hp ↦ by
      obtain ⟨q, hq, hqp, hjq⟩ := hd j hj p hp
      exact ⟨q, hS.le_iff.mpr ⟨hq, hp, hqp⟩, hjq⟩
  refine ⟨H, hH, h1, h2, fun p hp q hq ↦ ?_, h4⟩
  obtain ⟨r, hr, h, h'⟩ := h3 p hp q hq
  exact ⟨r, hr, (hS.le_iff.mp h).2.2, (hS.le_iff.mp h').2.2⟩

/-- **The parts are `σ`-centred.** -/
theorem Copies.isSigmaCentredIn (he : e ∈ V) (h : Copies Q e) (hS : IsPart Q e S)
    (hM : ProductMartin V N T I s)
    (hc : HasCCC N (b3ProdPoset (hS.poset.lift hM.subset) (T.lift hM.subset)))
    (hSi : HasInjectionIn V S (aleph1In V)) :
    nsvIsSigmaCentredIn N (hS.poset.lift hM.subset) := by
  have hVN := hM.subset
  have hSN := hVN hS.mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hR : Definable2 N (fun p r ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair m p) r ∈ e) :=
    ((PureDelta0.bex 2 (PureDelta0.tripleMem 0 1 2 4)).toDefinable2 (M := N) [ZFSet.omega, e]
      (by simp [hω, hVN he])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHS, h1, hd, hm⟩ := hS.exists_filter hM hc hSi hSN
    (hM.aleph1 ▸ hSi.in_larger_model hVN) hR fun p hp q hq ↦ by
      obtain ⟨m, hm, r, hrq, hr⟩ := h.dense p (hS.subset hp) q (hS.subset hq)
      obtain ⟨r', hr', hle, hrr⟩ := hS.reduce r hrq.mem_left
      exact ⟨r', hr', hle q hq hrq, m, hm, hrr m p hp hr⟩
  obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable (M := N) hSN hω
    (P := fun p m ↦ ∃ r ∈ H, ZFSet.pair (ZFSet.pair m p) r ∈ e)
      (((PureDelta0.bex 2 (PureDelta0.tripleMem 2 1 0 4)).toDefinable2 (M := N) [H, e]
        (by simp [hH, hVN he])).of_iff fun _ _ ↦ Iff.rfl) fun p hp ↦ by
          obtain ⟨r, hr, m, hm, h⟩ := hm p hp
          exact ⟨m, hm, r, hr, h⟩
  refine ⟨f, hf, hff, fun n hn F hF hFn ↦ ?_⟩
  rw [nsvFinSubsetsIn_eq (hS.poset.lift hVN).P_mem,
    mem_finSubsetsIn_iff (hS.poset.lift hVN).P_mem] at hF
  obtain ⟨r, hr, hrF⟩ := exists_mem_filter_forall (Q := Q) h1 hd
    (K := fun p r ↦ ZFSet.pair (ZFSet.pair n p) r ∈ e) (fun p r r' ↦ h.mono n p r r') hF.2
      fun p hp ↦ by
        have h := hfe p (hF.1 hp)
        rwa [apply_eq_of_mem (isFunction_of_isFunc hff) (hFn p hp)] at h
  obtain ⟨z, hz, hle⟩ := h.back n hn r (hS.subset (hHS hr))
  obtain ⟨z', hz', hle', -⟩ := hS.reduce z hz
  exact ⟨z', hz', fun p hp ↦ hS.le_iff.mpr
    ⟨hz', hF.1 hp, hle' p (hF.1 hp) (hle p (hS.subset (hF.1 hp)) (hrF p hp))⟩⟩

end TopologyByExample.Forcing
