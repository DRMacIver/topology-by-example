/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Patterns
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Wip.EightModels.Trees.Poset

/-!
# Patterns keep the countable chain condition

Let `W` be the extension of a countable transitive model `M` by a generic filter `H` for the
preparation, where `S` is countable. The members of `H`, ordered by extension, are a poset `T`
in `W`. We show that the product of `T` with a ccc poset `Z` of `M` is ccc in `W`.

Let `g` be generic for `T` over `W`. Then `g` is generic over `M` for the countable partial
functions ordered by extension. This poset is countably closed, so that `Z` is ccc in the extension
`N` of `M` by `g`. This model contains `W`. Let `h` be the union of `g`, and let `X` be a maximal
antichain of the product. For each finite change of `h`, the elements of `X` whose second
components are contained in the changed function have pairwise incompatible first components, and
so there are only countably many. By genericity their first components are predense in `Z`. In `N`
we close a countable set `D` under the domains of these second components, for all finite changes
of `h` in `D`. Each element of `X` agrees on `D` with a finite change of `h`, and it is compatible
with one of the elements obtained from this change. So it is equal to it, and `X` is countable in
`N`. The two models have the same `ω₁`.

* `extensionPoset`: a set of functions ordered by extension.
* `isCountableIn_of_patterns`: the countable chain condition for the product.

The statement is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels

/-! ### Sets ordered by extension -/

section Extension

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T p q κ S : ZFSet.{u}}

variable (N T) in
/-- A set of functions, ordered by extension. -/
noncomputable def extensionPoset (hT : T ∈ N) (h0 : ∅ ∈ T) : ForcingPoset N where
  P := T
  le := ZFSet.pairSep (fun q p ↦ p ⊆ q) T T
  one := ∅
  P_mem := hT
  le_mem := TransitiveModel.pairSep_mem (by zfdef) hT hT
  one_mem := empty_mem N
  one_mem_P := h0
  le_subset := pairSep_subset
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, h'.trans h⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, h0, ZFSet.empty_subset _⟩

theorem extensionPoset_P (hT : T ∈ N) (h0 : ∅ ∈ T) : (extensionPoset N T hT h0).P = T := by
  rw [extensionPoset]

theorem extensionPoset_le_iff (hT : T ∈ N) (h0 : ∅ ∈ T) :
    (extensionPoset N T hT h0).Le q p ↔ q ∈ T ∧ p ∈ T ∧ p ⊆ q := by
  rw [extensionPoset]
  exact pair_mem_pairSep

/-- The countable partial functions ordered by extension are countably closed. -/
theorem isCountablyClosedIn_partials (hκ : κ ∈ N) (hS : S ∈ N) : IsCountablyClosedIn N
    (extensionPoset N (cntPartialFunsIn N κ S) (cntPartialFunsIn_mem hκ hS)
      (empty_mem_partials hκ hS)) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := cntPartialFunsIn_mem hκ hS
  intro f hf hd
  rw [extensionPoset_P] at hf ⊢
  obtain ⟨hfM, hff⟩ := (mem_funsIn hw hP).mp hf
  have hfn := isFunction_of_isFunc hff
  have hfP {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : apply f n ∈ cntPartialFunsIn N κ S :=
    apply_mem_codomain hff hn
  have hanti (m n : ℕ) (h : m ≤ n) : apply f (zfNat.{u} m) ⊆ apply f (zfNat n) := by
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih =>
      exact ih.trans ((extensionPoset_le_iff hP _).mp (hd _ (zfNat_mem_omega n))).2.2
  have hq {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (ran f) ↔ ∃ n : ℕ, z ∈ apply f (zfNat n) := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨p, hp, hz⟩
      obtain ⟨n, hn⟩ := mem_ran.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hn)).1
      exact ⟨n, apply_eq_of_mem hfn hn ▸ hz⟩
    · rintro ⟨n, hz⟩
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hfn
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩, hz⟩
  have hqM : ZFSet.sUnion (ran f) ∈ N := sUnion_mem (ran_mem hfM)
  have hqP : ZFSet.sUnion (ran f) ∈ cntPartialFunsIn N κ S := by
    refine (mem_partials hκ hS).mpr ⟨hqM, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun ξ x y hx hy ↦ ?_⟩, ?_⟩
    · obtain ⟨n, hz⟩ := hq.mp hz
      exact ((mem_partials hκ hS).mp (hfP (zfNat_mem_omega n))).2.1 hz
    · obtain ⟨n, hz⟩ := hq.mp hz
      exact ((mem_partials hκ hS).mp (hfP (zfNat_mem_omega n))).2.2.1.1 z hz
    · obtain ⟨n, hx⟩ := hq.mp hx
      obtain ⟨m, hy⟩ := hq.mp hy
      exact ((mem_partials hκ hS).mp (hfP (zfNat_mem_omega (max n m)))).2.2.1.2 ξ x y
        (hanti n _ (le_max_left n m) hx) (hanti m _ (le_max_right n m) hy)
    · have hs : ZFSet.sep (fun ξ ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ cntPartialFunsIn N κ S,
          ZFSet.pair n p ∈ f ∧ ξ ∈ dom p) κ ∈ N := sep_mem_of_definable (by zfdef) hκ
      refine isCountableIn_of_subset (dom_mem hqM) hs (fun ξ hξ ↦ ?_)
        (CccPrecaliber.isCountableIn_biUnion hw hκ isCountableIn_omega
          (R := fun n ξ ↦ ∃ p ∈ cntPartialFunsIn N κ S, ZFSet.pair n p ∈ f ∧ ξ ∈ dom p)
          (by zfdef) fun n hn ↦ ?_)
      · obtain ⟨x, hx⟩ := mem_dom.mp hξ
        obtain ⟨n, hx⟩ := hq.mp hx
        have hn := zfNat_mem_omega.{u} n
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp
          (((mem_partials hκ hS).mp (hfP hn)).2.1 hx)).1, _, hn, _, hfP hn, pair_apply_mem hfn
            ((dom_eq_of_isFunc hff).symm ▸ hn), mem_dom.mpr ⟨x, hx⟩⟩
      · obtain ⟨h1, -, -, h4⟩ := (mem_partials hκ hS).mp (hfP hn)
        have hnM : n ∈ N := trans hw hn
        refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hκ) (dom_mem h1)
          (fun ξ hξ ↦ ?_) h4
        obtain ⟨-, p, -, hnp, h⟩ := ZFSet.mem_sep.mp hξ
        exact apply_eq_of_mem hfn hnp ▸ h
  refine ⟨_, hqP, fun n hn ↦ (extensionPoset_le_iff hP _).mpr ⟨hqP, hfP hn, fun z hz ↦ ?_⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact hq.mpr ⟨n, hz⟩

end Extension

/-! ### Closing a countable set -/

/-- All values of `t` belong to the finite function `e`, or they are values of `h` at arguments
outside the domain of `e`. -/
private def Sub (κ S h t e : ZFSet.{u}) : Prop := ∀ ξ ∈ κ, ∀ x ∈ S, ZFSet.pair ξ x ∈ t →
  ZFSet.pair ξ x ∈ e ∨ ZFSet.pair ξ x ∈ h ∧ ξ ∉ dom e

private theorem Sub.isFunction_union {κ S h t t' e : ZFSet.{u}} (he : IsFunction e)
    (hh : IsFunction h) (ht : IsFunction t) (ht' : IsFunction t') (hts : t ⊆ ZFSet.prod κ S)
    (hts' : t' ⊆ ZFSet.prod κ S) (h1 : Sub κ S h t e) (h2 : Sub κ S h t' e) :
    IsFunction (t ∪ t') := by
  refine EightModels.isFunction_union ht ht' fun ξ x y hx hy ↦ ?_
  obtain ⟨hξ, hxS⟩ := ZFSet.pair_mem_prod.mp (hts hx)
  obtain ⟨-, hyS⟩ := ZFSet.pair_mem_prod.mp (hts' hy)
  rcases h1 ξ hξ x hxS hx with h1 | ⟨h1, h1'⟩ <;> rcases h2 ξ hξ y hyS hy with h2 | ⟨h2, h2'⟩
  · exact he.2 ξ x y h1 h2
  · exact (h2' (mem_dom.mpr ⟨x, h1⟩)).elim
  · exact (h1' (mem_dom.mpr ⟨y, h2⟩)).elim
  · exact hh.2 ξ x y h1 h2

/-- The closing argument. The function `h` differs from each member of `T` at finitely many
arguments. The set `X` is an antichain, and the elements of `X` compatible with a given finite
change of `h` have predense first components. -/
private theorem countable_of_guess {N : Set ZFSet.{u}} [TransitiveModel N] {Z : ForcingPoset N}
    (hZ : HasCCC N Z) {κ S T X h : ZFSet.{u}} (hκ : κ ∈ N) (hS : S ∈ N) (hSc : IsCountableIn N S)
    (hT : T ∈ N) (hX : X ∈ N) (hh : h ∈ N) (hhf : IsFunction h)
    (hTf : ∀ t ∈ T, IsFunction t ∧ t ⊆ ZFSet.prod κ S ∧ IsCountableIn N (dom t))
    (hTh : ∀ t ∈ T, {ξ | ∃ x, ZFSet.pair ξ x ∈ t ∧ ZFSet.pair ξ x ∉ h}.Finite)
    (hXT : X ⊆ ZFSet.prod Z.P T)
    (hanti : ∀ z t z' t', ZFSet.pair z t ∈ X → ZFSet.pair z' t' ∈ X → Z.Compat z z' →
      IsFunction (t ∪ t') → ZFSet.pair z t = ZFSet.pair z' t')
    (hpre : ∀ e ∈ N, IsFunction e → e ⊆ ZFSet.prod κ S → IsFiniteIn N e → ∀ z ∈ Z.P,
      ∃ z' t', ZFSet.pair z' t' ∈ X ∧ Z.Compat z z' ∧ Sub κ S h t' e) : IsCountableIn N X := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hκS := prod_mem hκ hS
  have hZP := Z.P_mem
  have hfn := definable_isFunction (V := N)
  have hΦ := nsvFinSubsetsIn_mem (M := N) hκS
  set Φ := nsvFinSubsetsIn N (ZFSet.prod κ S)
  have hXp {z t : ZFSet.{u}} (h : ZFSet.pair z t ∈ X) : z ∈ Z.P ∧ t ∈ T :=
    ZFSet.pair_mem_prod.mp (hXT h)
  -- countably many elements for one finite change
  have hone (e : ZFSet.{u}) (he : e ∈ N) (hef : IsFunction e) : IsCountableIn N (ZFSet.sep
      (fun a ↦ ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧ Sub κ S h t e) X) := by
    have hB : ZFSet.sep (fun z ↦ ∃ t ∈ T, ZFSet.pair z t ∈ X ∧ Sub κ S h t e) Z.P ∈ N :=
      sep_mem_of_definable (by unfold Sub; zfdef) hZP
    have heq {z t z' t' : ZFSet.{u}} (h1 : ZFSet.pair z t ∈ X) (h2 : ZFSet.pair z' t' ∈ X)
        (h3 : Sub κ S h t e) (h4 : Sub κ S h t' e) (h5 : Z.Compat z z') :
        ZFSet.pair z t = ZFSet.pair z' t' := by
      obtain ⟨h6, h7, -⟩ := hTf t (hXp h1).2
      obtain ⟨h6', h7', -⟩ := hTf t' (hXp h2).2
      exact hanti z t z' t' h1 h2 h5 (h3.isFunction_union hef hhf h6 h6' h7 h7' h4)
    have hBc := hZ _ hB ⟨ZFSet.sep_subset, fun z hz z' hz' hne hc ↦ by
      obtain ⟨-, t, -, h1, h3⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨-, t', -, h2, h4⟩ := ZFSet.mem_sep.mp hz'
      exact hne (ZFSet.pair_inj.mp (heq h1 h2 h3 h4 hc)).1⟩
    refine CccPrecaliber.isCountableIn_of_injective (sep_mem_of_definable
      (by unfold Sub; zfdef) hX) hB hBc (R := fun z a ↦ ∃ t ∈ T, a = ZFSet.pair z t)
      (by zfdef) (fun a ha ↦ ?_) fun z hz a ha a' ha' ↦ ?_
    · obtain ⟨haX, z, hz, t, ht, rfl, h1⟩ := ZFSet.mem_sep.mp ha
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, t, ht, haX, h1⟩, t, ht, rfl⟩
    · rintro ⟨t, -, rfl⟩ ⟨t', -, rfl⟩
      obtain ⟨h1, _, hzP, _, -, he1, h3⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨h2, _, -, _, -, he2, h4⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact heq h1 h2 h3 h4 ⟨z, hzP, Z.le_refl z hzP, Z.le_refl z hzP⟩
  -- countably many elements for the finite changes on a countable set
  let Y (D : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun a ↦ ∃ e ∈ ZFSet.sep (fun e ↦ IsFunction e ∧
    dom e ⊆ D) Φ, ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧ Sub κ S h t e) X
  have hE {D : ZFSet.{u}} (hD : D ∈ N) :
      ZFSet.sep (fun e ↦ IsFunction e ∧ dom e ⊆ D) Φ ∈ N :=
    sep_mem_of_definable (by zfdef [hfn]) hΦ
  have hYN {D : ZFSet.{u}} (hD : D ∈ N) : Y D ∈ N := by
    have := hE hD
    exact sep_mem_of_definable (by unfold Sub; zfdef) hX
  have hY {D : ZFSet.{u}} (hD : D ∈ N) (hDc : IsCountableIn N D) : IsCountableIn N (Y D) := by
    have hDS := prod_mem hD hS
    refine CccPrecaliber.isCountableIn_biUnion (hE hD) hX ?_
      (R := fun e a ↦ ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧ Sub κ S h t e)
      (by unfold Sub; zfdef) fun e he ↦ ?_
    · refine isCountableIn_of_subset (hE hD) (nsvFinSubsetsIn_mem hDS) (fun e he ↦ ?_)
        (isCountableIn_nsvFinSubsetsIn hDS (Forcing.isCountableIn_prod hD hS hDc hSc))
      obtain ⟨he, -, hed⟩ := ZFSet.mem_sep.mp he
      obtain ⟨heN, hes, hef⟩ := (mem_nsvFinSubsetsIn hκS).mp he
      refine (mem_nsvFinSubsetsIn hDS).mpr ⟨heN, fun z hz ↦ ?_, hef⟩
      obtain ⟨ξ, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hes hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hed (mem_dom.mpr ⟨x, hz⟩), hx⟩
    · obtain ⟨he, hef, -⟩ := ZFSet.mem_sep.mp he
      exact hone e (trans hΦ he) hef
  -- the closure of a countable set
  have hcS := cntSubsetsIn_mem (M := N) hκ
  have h0 : ∅ ∈ cntSubsetsIn N κ :=
    (mem_cntSubsetsIn hκ).mpr ⟨empty_mem N, ZFSet.empty_subset _, isCountableIn_empty⟩
  obtain ⟨f, hf, -, hfs⟩ := exists_omega_chain_of_step (M := N) hcS h0
    (Step := fun _ D D' ↦ D ⊆ D' ∧ ∀ e ∈ Φ, IsFunction e → dom e ⊆ D → ∀ z ∈ Z.P, ∀ t ∈ T,
      ZFSet.pair z t ∈ X → Sub κ S h t e → dom t ⊆ D') (by unfold Sub; zfdef [hfn])
    fun _ _ D hD ↦ by
      obtain ⟨hDN, hDκ, hDc⟩ := (mem_cntSubsetsIn hκ).mp hD
      have hYD := hYN hDN
      have hd : ZFSet.sep (fun ξ ↦ ∃ a ∈ Y D, ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧ ξ ∈ dom t)
        κ ∈ N := sep_mem_of_definable (by zfdef) hκ
      refine ⟨D ∪ ZFSet.sep (fun ξ ↦ ∃ a ∈ Y D, ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧
        ξ ∈ dom t) κ, (mem_cntSubsetsIn hκ).mpr ⟨union_mem hDN hd, fun ξ hξ ↦ ?_,
          isCountableIn_union hDN hd hDc (CccPrecaliber.isCountableIn_biUnion hYD hκ (hY hDN hDc)
            (R := fun a ξ ↦ ∃ z ∈ Z.P, ∃ t ∈ T, a = ZFSet.pair z t ∧ ξ ∈ dom t) (by zfdef)
            fun a ha ↦ ?_)⟩, fun ξ hξ ↦ ZFSet.mem_union.mpr (.inl hξ),
          fun e he hef hed z hz t ht hzt hs ξ hξ ↦ ZFSet.mem_union.mpr (.inr ?_)⟩
      · exact (ZFSet.mem_union.mp hξ).elim (fun h ↦ hDκ h) fun h ↦ (ZFSet.mem_sep.mp h).1
      · obtain ⟨haX, e, -, z, hz, t, ht, rfl, -⟩ := ZFSet.mem_sep.mp ha
        have hzN := trans hZP hz
        have htN := trans hT ht
        have haN := pair_mem hzN htN
        refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hκ) (dom_mem htN)
          (fun ξ hξ ↦ ?_) (hTf t ht).2.2
        obtain ⟨-, z', -, t', -, he, hξ⟩ := ZFSet.mem_sep.mp hξ
        exact (ZFSet.pair_inj.mp he).2 ▸ hξ
      · obtain ⟨x, hx⟩ := mem_dom.mp hξ
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp ((hTf t ht).2.1 hx)).1, _,
          ZFSet.mem_sep.mpr ⟨hzt, e, ZFSet.mem_sep.mpr ⟨he, hef, hed⟩, z, hz, t, ht, rfl, hs⟩,
          z, hz, t, ht, rfl, hξ⟩
  obtain ⟨hfN, hff⟩ := (mem_funsIn hw hcS).mp hf
  have hfi := isFunction_of_isFunc hff
  have hmono (m n : ℕ) (hmn : m ≤ n) : apply f (zfNat.{u} m) ⊆ apply f (zfNat n) := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact ih.trans (hfs n).1
  set D := ZFSet.sep (fun ξ ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ E ∈ cntSubsetsIn N κ, ZFSet.pair n E ∈ f ∧
    ξ ∈ E) κ with hDdef
  have hDN : D ∈ N := sep_mem_of_definable (by zfdef) hκ
  have hDm {ξ : ZFSet.{u}} : ξ ∈ D ↔ ∃ n : ℕ, ξ ∈ apply f (zfNat n) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, n, hn, E, -, hnE, hξ⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, apply_eq_of_mem hfi hnE ▸ hξ⟩
    · rintro ⟨n, hξ⟩
      have hn := zfNat_mem_omega.{u} n
      have hE := apply_mem_codomain hff hn
      exact ⟨((mem_cntSubsetsIn hκ).mp hE).2.1 hξ, _, hn, _, hE,
        pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hn), hξ⟩
  have hDc : IsCountableIn N D := by
    refine CccPrecaliber.isCountableIn_biUnion hw hκ isCountableIn_omega
      (R := fun n ξ ↦ ∃ E ∈ cntSubsetsIn N κ, ZFSet.pair n E ∈ f ∧ ξ ∈ E) (by zfdef) fun n hn ↦ ?_
    obtain ⟨h1, -, h2⟩ := (mem_cntSubsetsIn hκ).mp (apply_mem_codomain hff hn)
    have hnN : n ∈ N := trans hw hn
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hκ) h1 (fun ξ hξ ↦ ?_) h2
    obtain ⟨-, E, -, hnE, hξ⟩ := ZFSet.mem_sep.mp hξ
    exact apply_eq_of_mem hfi hnE ▸ hξ
  refine isCountableIn_of_subset hX (hYN hDN) (fun a ha ↦ ?_) (hY hDN hDc)
  obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hXT ha)
  obtain ⟨htf, hts, -⟩ := hTf t ht
  have htN : t ∈ N := trans hT ht
  -- the changes of `h` in `D` which agree with `t`
  set e := ZFSet.sep (fun w ↦ w ∉ h ∧ ∃ ξ ∈ D, ∃ x ∈ S, w = ZFSet.pair ξ x) t with hedef
  have heN : e ∈ N := sep_mem_of_definable (by zfdef) htN
  have hem {ξ x : ZFSet.{u}} : ZFSet.pair ξ x ∈ e ↔
      ZFSet.pair ξ x ∈ t ∧ ZFSet.pair ξ x ∉ h ∧ ξ ∈ D := by
    refine ZFSet.mem_sep.trans (and_congr_right fun h1 ↦ and_congr_right fun _ ↦ ⟨?_, fun h2 ↦ ?_⟩)
    · rintro ⟨ξ', hξ, x', -, he⟩
      exact (ZFSet.pair_inj.mp he).1 ▸ hξ
    · exact ⟨ξ, h2, x, (ZFSet.pair_mem_prod.mp (hts h1)).2, rfl⟩
  have het : e ⊆ t := ZFSet.sep_subset
  have hef : IsFunction e := isFunction_mono htf het
  have hefin : {w | w ∈ e}.Finite := by
    refine ((hTh t ht).image fun ξ ↦ ZFSet.pair ξ (apply t ξ)).subset fun w hw ↦ ?_
    obtain ⟨ξ, x, rfl⟩ := hef.1 w hw
    obtain ⟨h1, h2, -⟩ := hem.mp hw
    exact ⟨ξ, ⟨x, h1, h2⟩, congrArg (ZFSet.pair ξ) (apply_eq_of_mem htf h1)⟩
  have hedom : ∃ n : ℕ, dom e ⊆ apply f (zfNat n) := by
    have hch : ∀ w : ZFSet.{u}, ∃ n : ℕ, ∀ ξ x, w = ZFSet.pair ξ x → w ∈ e →
        ξ ∈ apply f (zfNat n) := fun w ↦ by
      by_cases h1 : ∃ ξ x, w = ZFSet.pair ξ x ∧ w ∈ e
      · obtain ⟨ξ, x, rfl, h1⟩ := h1
        obtain ⟨n, hn⟩ := hDm.mp (hem.mp h1).2.2
        exact ⟨n, fun ξ' x' he _ ↦ (ZFSet.pair_inj.mp he).1 ▸ hn⟩
      · exact ⟨0, fun ξ x h2 h3 ↦ (h1 ⟨ξ, x, h2, h3⟩).elim⟩
    choose c hc using hch
    obtain ⟨n, hn⟩ := (hefin.image c).bddAbove
    refine ⟨n, fun ξ hξ ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_dom.mp hξ
    exact hmono _ n (hn ⟨_, hx, rfl⟩) (hc _ ξ x rfl hx)
  obtain ⟨n, hn⟩ := hedom
  have hes := het.trans hts
  have hefi := CohenSymmetry.finite_in heN hefin
  have heΦ : e ∈ Φ := (mem_nsvFinSubsetsIn hκS).mpr ⟨heN, hes, hefi⟩
  obtain ⟨z', t', h1, h2, h3⟩ := hpre e heN hef hes hefi z hz
  obtain ⟨hz', ht'⟩ := hXp h1
  obtain ⟨htf', hts', -⟩ := hTf t' ht'
  have hd' := (hfs n).2 e heΦ hef hn z' hz' t' ht' h1 h3
  have heq := hanti z t z' t' ha h1 h2 (EightModels.isFunction_union htf htf' fun ξ x y hx hy ↦ by
    obtain ⟨hξ, hyS⟩ := ZFSet.pair_mem_prod.mp (hts' hy)
    rcases h3 ξ hξ y hyS hy with h4 | ⟨h4, h5⟩
    · exact htf.2 ξ x y hx (het h4)
    · by_cases h6 : ZFSet.pair ξ x ∈ h
      · exact hhf.2 ξ x y h6 h4
      · exact (h5 (mem_dom.mpr ⟨x, hem.mpr ⟨hx, h6, hDm.mpr
          ⟨n + 1, hd' (mem_dom.mpr ⟨y, hy⟩)⟩⟩⟩)).elim)
  refine ZFSet.mem_sep.mpr ⟨ha, e, ZFSet.mem_sep.mpr ⟨heΦ, hef,
    hn.trans fun ξ hξ ↦ hDm.mpr ⟨n, hξ⟩⟩, z, hz, t, ht, rfl, ?_⟩
  exact (ZFSet.pair_inj.mp heq).2 ▸ h3

/-! ### The product with a ccc poset -/

section Product

variable {M : CTM.{u}} {κ S : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hS : S ∈ M.carrier}
  {H : Set ZFSet.{u}} {Z : ForcingPoset M.carrier} {X A : ZFSet.{u}}

/-- The case of a set `X` which meets all conditions of the product. -/
private theorem countable_of_predense (hSc : IsCountableIn M.carrier S) (hne : S.Nonempty)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (hZ : HasCCC M.carrier Z)
    (hX : X ∈ (M.extend _ hH).carrier)
    (hXT : X ⊆ ZFSet.prod Z.P (genericSet (patternForcing M.carrier κ S hκ hS) H))
    (hanti : ∀ z t z' t', ZFSet.pair z t ∈ X → ZFSet.pair z' t' ∈ X → Z.Compat z z' →
      IsFunction (t ∪ t') → ZFSet.pair z t = ZFSet.pair z' t')
    (hpre : ∀ z ∈ Z.P, ∀ t ∈ genericSet (patternForcing M.carrier κ S hκ hS) H,
      ∃ z' t', ZFSet.pair z' t' ∈ X ∧ Z.Compat z z' ∧ IsFunction (t ∪ t')) :
    IsCountableIn (M.extend _ hH).carrier X := by
  have hpat := isPatternsIn_genericSet hH hne
  have hm {t : ZFSet.{u}} : t ∈ genericSet (patternForcing M.carrier κ S hκ hS) H ↔ t ∈ H :=
    mem_genericSet hH.subset
  set T := genericSet (patternForcing M.carrier κ S hκ hS) H
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hTP {t : ZFSet.{u}} (h : t ∈ T) : t ∈ cntPartialFunsIn M.carrier κ S :=
    mem_partials_of_mem hH (hm.mp h)
  have hTm {t : ZFSet.{u}} (h : t ∈ T) := (mem_partials hκ hS).mp (hTP h)
  have h0 : ∅ ∈ T := empty_mem_genericSet hH
  have hover {s t : ZFSet.{u}} (hs : s ∈ T) (ht : t ∈ T) : over s t ∈ T := by
    obtain ⟨r, hr, h1, h2⟩ := exists_almost hH (hm.mp hs) (hm.mp ht)
    exact hm.mpr (mem_of_almost hH hr (over_mem_partials hκ hS (hTP hs) (hTP ht)) (h1.over_of h2))
  have hTM : T ∈ (M.extend _ hH).carrier := hpat.mem
  obtain ⟨g, hg, -⟩ := exists_generic (M.extend _ hH)
    (extensionPoset (M.extend _ hH).carrier T hTM h0) (ForcingPoset.one_mem_P _)
  have hgT {t : ZFSet.{u}} (h : t ∈ g) : t ∈ T := extensionPoset_P hTM h0 ▸ hg.subset h
  have hgle {q p : ZFSet.{u}} := extensionPoset_le_iff (q := q) (p := p) hTM h0
  have hdense {D : ZFSet.{u}} (hD : D ∈ (M.extend _ hH).carrier)
      (h : ∀ t ∈ T, ∃ d ∈ D, d ∈ T ∧ t ⊆ d) : ∃ s ∈ g, s ∈ D := by
    refine hg.meets_dense D hD fun p hp ↦ ?_
    rw [extensionPoset_P] at hp
    obtain ⟨d, hd, hdT, hpd⟩ := h p hp
    exact ⟨d, hd, hgle.mpr ⟨hdT, hp, hpd⟩⟩
  -- the filter is generic over the ground model
  have hP := cntPartialFunsIn_mem hκ hS
  have hP0 := empty_mem_partials hκ hS
  have hFle {q p : ZFSet.{u}} := extensionPoset_le_iff (q := q) (p := p) hP hP0
  have hF : IsGeneric (extensionPoset M.carrier (cntPartialFunsIn M.carrier κ S) hP hP0) g := by
    refine ⟨⟨fun t ht ↦ ?_, ?_, fun p q hp hq hpq ↦ ?_, fun p q hp hq ↦ ?_⟩, fun D hD hDd ↦ ?_⟩
    · exact (extensionPoset_P hP hP0).symm ▸ hTP (hgT ht)
    · have := hg.one_mem
      rw [extensionPoset] at this ⊢
      exact this
    · obtain ⟨h1, h2, h3⟩ := hFle.mp hpq
      have hqT : q ∈ T := hm.mpr (mem_of_almost hH (hm.mp (hgT hp)) h2
        (.of_subset (hTm (hgT hp)).2.2.1 h3))
      exact hg.upward hp ((extensionPoset_P hTM h0).symm ▸ hqT) (hgle.mpr ⟨hgT hp, hqT, h3⟩)
    · obtain ⟨r, hr, h1, h2⟩ := hg.directed hp hq
      exact ⟨r, hr, hFle.mpr ⟨hTP (hgT hr), hTP (hgT hp), (hgle.mp h1).2.2⟩,
        hFle.mpr ⟨hTP (hgT hr), hTP (hgT hq), (hgle.mp h2).2.2⟩⟩
    · refine hdense (hsub hD) fun t ht ↦ ?_
      have htM := (hTm ht).1
      have hdef : ZFSet.sep (fun d ↦ d ∈ D ∧ t ⊆ d) (cntPartialFunsIn M.carrier κ S) ∈
        M.carrier := sep_mem_of_definable (by zfdef) hP
      obtain ⟨d, hd, h1, -⟩ := hH.meets_denseBelow (hm.mp ht) hdef fun q _ hq ↦ by
        obtain ⟨hqP, -, hqt⟩ := (patternForcing_le_iff hκ hS).mp hq
        have hqf := ((mem_partials hκ hS).mp hqP).2.2.1
        have ho := over_mem_partials hκ hS (hTP ht) hqP
        obtain ⟨d, hdD, hdq⟩ := hDd (over t q) ((extensionPoset_P hP hP0).symm ▸ ho)
        obtain ⟨hdP, -, hdq⟩ := hFle.mp hdq
        refine ⟨d, ZFSet.mem_sep.mpr ⟨hdP, hdD, subset_over.trans hdq⟩,
          (patternForcing_le_iff hκ hS).mpr ⟨hdP, hqP, (Almost.of_subset
            ((mem_partials hκ hS).mp hdP).2.2.1 hdq).trans (.over_right hqf ?_)⟩⟩
        exact diff_comm (s := t) ▸ hqt.2
      obtain ⟨-, h1, h2⟩ := ZFSet.mem_sep.mp h1
      exact ⟨d, h1, hm.mpr hd, h2⟩
  have hcF := isCountablyClosedIn_partials hκ hS
  set F := extensionPoset M.carrier (cntPartialFunsIn M.carrier κ S) hP hP0
  have hsubN : M.carrier ⊆ (M.extend F hF).carrier := subset_genericExtension _ hF.one_mem
  have hgN : genericSet F g ∈ (M.extend F hF).carrier :=
    genericSet_mem_genericExtension _ hF.toIsFilter
  have hgm {t : ZFSet.{u}} : t ∈ genericSet F g ↔ t ∈ g := mem_genericSet hF.subset
  have hdomκ {t : ZFSet.{u}} (ht : t ∈ T) : dom t ⊆ κ := hpat.dom_subset t ht
  -- the filter covers all countable sets
  have hcov {t : ZFSet.{u}} (ht : t ∈ T) : ∃ s ∈ g, dom t ⊆ dom s := by
    have htM := hsub (hTm ht).1
    obtain ⟨s, hs, h⟩ := hdense (D := ZFSet.sep (fun s ↦ dom t ⊆ dom s) T)
      (sep_mem_of_definable (by zfdef) hTM) fun p hp ↦ by
        refine ⟨over p t, ZFSet.mem_sep.mpr ⟨hover hp ht, ?_⟩, hover hp ht, subset_over⟩
        rw [dom_over]
        exact fun ξ hξ ↦ ZFSet.mem_union.mpr (.inr hξ)
    exact ⟨s, hs, (ZFSet.mem_sep.mp h).2⟩
  -- the second model contains the first one
  have hTN : T ∈ (M.extend F hF).carrier := by
    have hle := hsubN (patternForcing M.carrier κ S hκ hS).le_mem
    have h : ZFSet.sep (fun t ↦ ∃ s ∈ genericSet F g,
        ZFSet.pair s t ∈ (patternForcing M.carrier κ S hκ hS).le) (cntPartialFunsIn M.carrier κ S) ∈
          (M.extend F hF).carrier := sep_mem_of_definable (by zfdef) (hsubN hP)
    convert h using 1
    ext t
    refine Iff.trans ⟨fun ht ↦ ?_, ?_⟩ ZFSet.mem_sep.symm
    · obtain ⟨s, hs, h1⟩ := hcov ht
      exact ⟨hTP ht, s, hgm.mpr hs, (patternForcing_le_iff hκ hS).mpr
        ⟨hTP (hgT hs), hTP ht, h1, hpat.coherent t ht s (hgT hs)⟩⟩
    · rintro ⟨ht, s, hs, h1⟩
      exact hm.mpr (mem_of_almost hH (hm.mp (hgT (hgm.mp hs))) ht
        ((patternForcing_le_iff hκ hS).mp h1).2.2)
  have hWN : (M.extend _ hH).carrier ⊆ (M.extend F hF).carrier :=
    genericExtension_subset_of_mem _ hH.subset hsubN hTN
  -- the union of the filter
  have hhN : ZFSet.sUnion (genericSet F g) ∈ (M.extend F hF).carrier := sUnion_mem hgN
  have hhm {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (genericSet F g) ↔ ∃ s ∈ g, z ∈ s := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun s ↦ and_congr_left fun _ ↦ hgm
  have hhf : IsFunction (ZFSet.sUnion (genericSet F g)) := by
    refine ⟨fun z hz ↦ ?_, fun ξ x y hx hy ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := hhm.mp hz
      exact (hTm (hgT hs)).2.2.1.1 z hz
    · obtain ⟨s, hs, hx⟩ := hhm.mp hx
      obtain ⟨t, ht, hy⟩ := hhm.mp hy
      obtain ⟨r, hr, h1, h2⟩ := hg.directed hs ht
      exact (hTm (hgT hr)).2.2.1.2 ξ x y ((hgle.mp h1).2.2 hx) ((hgle.mp h2).2.2 hy)
  have hup {C : ZFSet.{u}} (h : IsCountableIn M.carrier C) :
      IsCountableIn (M.extend F hF).carrier C := h.imp fun f hf ↦ ⟨hsubN hf.1, hf.2⟩
  have hXN : IsCountableIn (M.extend F hF).carrier X := by
    refine countable_of_guess (hcF.hasCCC_lift hF hZ) (hsubN hκ) (hsubN hS) (hup hSc) hTN
      (hWN hX) hhN hhf (fun t ht ↦ ⟨(hTm ht).2.2.1, (hTm ht).2.1, hup (hTm ht).2.2.2⟩)
      (fun t ht ↦ ?_) hXT hanti fun e heN hef hes hefi z hz ↦ ?_
    · obtain ⟨s, hs, h1⟩ := hcov ht
      refine (hpat.coherent t ht s (hgT hs)).subset ?_
      rintro ξ ⟨x, hx, hxh⟩
      obtain ⟨y, hy⟩ := mem_dom.mp (h1 (mem_dom.mpr ⟨x, hx⟩))
      exact ⟨x, y, hx, hy, fun h2 ↦ hxh (hhm.mpr ⟨s, hs, h2 ▸ hy⟩)⟩
    -- the finite change belongs to the family
    have hefin := CohenSymmetry.finite_out hefi
    obtain ⟨heM, -⟩ := countable_mem hcF hF (prod_mem hκ hS) heN hes
      (CccPrecaliber.isCountableIn_of_finite heN hefin)
    have hdfin : {ξ | ξ ∈ dom e}.Finite := by
      refine (hefin.image fun w ↦ ZFSet.sUnion (ZFSet.sep (fun ξ ↦ ∃ x, w = ZFSet.pair ξ x)
        (ZFSet.powerset (ZFSet.sUnion (dom e))))).subset fun ξ hξ ↦ ?_
      obtain ⟨x, hx⟩ := mem_dom.mp hξ
      refine ⟨_, hx, ZFSet.ext fun a ↦ ?_⟩
      simp only [ZFSet.mem_sUnion, ZFSet.mem_sep, ZFSet.mem_powerset]
      constructor
      · rintro ⟨ξ', ⟨-, x', he⟩, ha⟩
        exact (ZFSet.pair_inj.mp he).1 ▸ ha
      · exact fun ha ↦ ⟨ξ, ⟨fun b hb ↦ ZFSet.mem_sUnion.mpr ⟨ξ, hξ, hb⟩, x, rfl⟩, ha⟩
    have hdκ : dom e ⊆ κ := fun ξ hξ ↦ by
      obtain ⟨x, hx⟩ := mem_dom.mp hξ
      exact (ZFSet.pair_mem_prod.mp (hes hx)).1
    have hdc := CccPrecaliber.isCountableIn_of_finite (dom_mem heM) hdfin
    have heT : e ∈ T := by
      obtain ⟨s, hs, h1⟩ := exists_dom_supset hH hne (dom_mem heM) hdκ hdc
      exact hm.mpr (mem_of_almost hH hs ((mem_partials hκ hS).mpr ⟨heM, hes, hef, hdc⟩)
        ⟨h1, hdfin.subset fun ξ ⟨x, _, hx, _⟩ ↦ mem_dom.mpr ⟨x, hx⟩⟩)
    have heW := hsub heM
    have hκW := hsub hκ
    have hSW := hsub hS
    have hzW := hsub (trans Z.P_mem hz)
    have hZW := hsub Z.P_mem
    have hlW := hsub Z.le_mem
    have hE : ZFSet.sep (fun s ↦ dom e ⊆ dom s ∧ ∃ z' ∈ Z.P, ∃ t' ∈ T, ZFSet.pair z' t' ∈ X ∧
        (∃ r ∈ Z.P, ZFSet.pair r z ∈ Z.le ∧ ZFSet.pair r z' ∈ Z.le) ∧ ∀ ξ ∈ κ, ∀ x ∈ S,
          ZFSet.pair ξ x ∈ t' → ZFSet.pair ξ x ∈ e ∨ ZFSet.pair ξ x ∈ s ∧ ξ ∉ dom e) T ∈
        (M.extend _ hH).carrier := sep_mem_of_definable (by zfdef) hTM
    obtain ⟨s, hs, h1⟩ := hdense hE fun s₀ hs₀ ↦ by
      have hs₁ := hover hs₀ heT
      have hd₁ : dom e ⊆ dom (over s₀ e) := by
        rw [dom_over]
        exact fun ξ hξ ↦ ZFSet.mem_union.mpr (.inr hξ)
      set s₁ := over s₀ e
      obtain ⟨z', t', h1, h2, h3⟩ := hpre z hz _ (hover heT hs₁)
      obtain ⟨hz', ht'⟩ := ZFSet.pair_mem_prod.mp (hXT h1)
      have hs₂ := hover hs₁ ht'
      have hl : over e s₁ ⊆ over e s₁ ∪ t' := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      have hr {w : ZFSet.{u}} (h : w ∈ t') : w ∈ over e s₁ ∪ t' := ZFSet.mem_union.mpr (.inr h)
      refine ⟨over s₁ t', ZFSet.mem_sep.mpr ⟨hs₂, hd₁.trans (dom_mono subset_over), z', hz', t',
        ht', h1, h2, fun ξ _ x _ hx ↦ ?_⟩, hs₂, subset_over.trans subset_over⟩
      by_cases hξ : ξ ∈ dom e
      · obtain ⟨y, hy⟩ := mem_dom.mp hξ
        exact .inl (h3.2 ξ x y (hr hx) (hl (subset_over hy)) ▸ hy)
      · refine .inr ⟨?_, hξ⟩
        by_cases hξ' : ξ ∈ dom s₁
        · obtain ⟨y, hy⟩ := mem_dom.mp hξ'
          have := h3.2 ξ x y (hr hx) (hl (pair_mem_over.mpr (.inr ⟨hy, hξ⟩)))
          exact subset_over (this ▸ hy)
        · exact pair_mem_over.mpr (.inr ⟨hx, hξ'⟩)
    obtain ⟨-, -, z', hz', t', ht', h2, h3, h4⟩ := ZFSet.mem_sep.mp h1
    exact ⟨z', t', h2, h3, fun ξ hξ x hx h5 ↦ (h4 ξ hξ x hx h5).imp id fun h6 ↦
      ⟨hhm.mpr ⟨s, hs, h6.1⟩, h6.2⟩⟩
  -- the two models have the same `ω₁`
  by_contra hunc
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hunc
  rw [countablyClosed_aleph1In_eq M _ (isCountablyClosedIn_patternForcing hκ hS) hH,
    ← countablyClosed_aleph1In_eq M F hcF hF] at hfi
  exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (hWN hX)
    ⟨f, hWN hf, hfi⟩ hXN)

/-- **Patterns keep the countable chain condition.** Let `S` be countable and let `Z` be a ccc poset
of the ground model. In the extension by the preparation, a set of pairs of a condition of `Z` and
a pattern is countable, if no two of its elements have compatible first components and second
components whose union is a function. -/
theorem isCountableIn_of_patterns (hSc : IsCountableIn M.carrier S) (hne : S.Nonempty)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (hZ : HasCCC M.carrier Z)
    (hA : A ∈ (M.extend _ hH).carrier)
    (hAT : A ⊆ ZFSet.prod Z.P (genericSet (patternForcing M.carrier κ S hκ hS) H))
    (hanti : ∀ z t z' t', ZFSet.pair z t ∈ A → ZFSet.pair z' t' ∈ A → Z.Compat z z' →
      IsFunction (t ∪ t') → ZFSet.pair z t = ZFSet.pair z' t') :
    IsCountableIn (M.extend _ hH).carrier A := by
  have hpat := isPatternsIn_genericSet hH hne
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have h0 : ∅ ∈ genericSet (patternForcing M.carrier κ S hκ hS) H :=
    empty_mem_genericSet hH
  set T := genericSet (patternForcing M.carrier κ S hκ hS) H
  have hTM : T ∈ (M.extend _ hH).carrier := hpat.mem
  set E := extensionPoset (M.extend _ hH).carrier T hTM h0
  have hEP : E.P = T := extensionPoset_P hTM h0
  set Q := prodPoset (Z.lift hsub) E
  have hQP {z t : ZFSet.{u}} : ZFSet.pair z t ∈ Q.P ↔ z ∈ Z.P ∧ t ∈ T := by
    rw [← hEP]
    exact ZFSet.pair_mem_prod
  have hQe {p : ZFSet.{u}} (hp : p ∈ Q.P) : ∃ z ∈ Z.P, ∃ t ∈ T, p = ZFSet.pair z t := by
    obtain ⟨z, hz, t, ht, h⟩ := ZFSet.mem_prod.mp (show p ∈ ZFSet.prod Z.P E.P from hp)
    exact ⟨z, hz, t, hEP ▸ ht, h⟩
  have hc {z t z' t' : ZFSet.{u}} (hz : z ∈ Z.P) (hz' : z' ∈ Z.P) (ht : t ∈ T) (ht' : t' ∈ T) :
      Q.Compat (ZFSet.pair z t) (ZFSet.pair z' t') ↔ Z.Compat z z' ∧ IsFunction (t ∪ t') := by
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      obtain ⟨y, hy, s, hs, rfl⟩ := hQe hr
      obtain ⟨h1, h1'⟩ := prodPoset_le_iff.mp h1
      obtain ⟨h2, h2'⟩ := prodPoset_le_iff.mp h2
      refine ⟨⟨y, hy, h1, h2⟩, isFunction_mono (hpat.isFunction s hs) fun w hw ↦ ?_⟩
      exact (ZFSet.mem_union.mp hw).elim (fun h ↦ ((extensionPoset_le_iff hTM h0).mp h1').2.2 h)
        fun h ↦ ((extensionPoset_le_iff hTM h0).mp h2').2.2 h
    · rintro ⟨⟨y, hy, h1, h2⟩, hf⟩
      have hu := hpat.union t ht t' ht' hf
      exact ⟨ZFSet.pair y (t ∪ t'), hQP.mpr ⟨hy, hu⟩, prodPoset_le_iff.mpr ⟨h1,
        (extensionPoset_le_iff hTM h0).mpr ⟨hu, ht, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩,
          prodPoset_le_iff.mpr ⟨h2, (extensionPoset_le_iff hTM h0).mpr
            ⟨hu, ht', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩⟩
  have hAQ {a : ZFSet.{u}} (ha : a ∈ A) : a ∈ Q.P := by
    obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hAT ha)
    exact hQP.mpr ⟨hz, ht⟩
  have hAu {a a' : ZFSet.{u}} (ha : a ∈ A) (ha' : a' ∈ A) (h : Q.Compat a a') : a = a' := by
    obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hAT ha)
    obtain ⟨z', hz', t', ht', rfl⟩ := ZFSet.mem_prod.mp (hAT ha')
    obtain ⟨h1, h2⟩ := (hc hz hz' ht ht').mp h
    exact hanti z t z' t' ha ha' h1 h2
  have hQM := Q.P_mem
  have hle := definable_le Q
  -- a maximal antichain of conditions which decide the elements of `A`
  have hO : ZFSet.sep (fun p ↦ (∃ a ∈ A, Q.Le p a) ∨ ∀ a ∈ A, ∀ r ∈ Q.P, Q.Le r p → ¬ Q.Le r a)
    Q.P ∈ (M.extend _ hH).carrier := sep_mem_of_definable (by zfdef [hle]) hQM
  obtain ⟨X, hX, hXO, hXm⟩ := exists_max_antichain_in_subset Q hO ZFSet.sep_subset
  obtain ⟨hXM, hXQ, hXa⟩ := (mem_antichainsIn Q).mp hX
  have hXT : X ⊆ ZFSet.prod Z.P T := fun x hx ↦ by
    obtain ⟨z, hz, t, ht, rfl⟩ := hQe (hXQ hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hz, ht⟩
  have hmax {p : ZFSet.{u}} (hp : p ∈ Q.P) : ∃ x ∈ X, Q.Compat p x := by
    by_cases h : ∃ a ∈ A, Q.Compat p a
    · obtain ⟨a, ha, r, hr, h1, h2⟩ := h
      obtain ⟨x, hx, y, hy, h3, h4⟩ := hXm r (ZFSet.mem_sep.mpr ⟨hr, .inl ⟨a, ha, h2⟩⟩)
      exact ⟨x, hx, y, hy, h3.trans h1, h4⟩
    · exact hXm p (ZFSet.mem_sep.mpr ⟨hp, .inr fun a ha r hr h1 h2 ↦ h ⟨a, ha, r, hr, h1, h2⟩⟩)
  have hXc : IsCountableIn (M.extend _ hH).carrier X := by
    refine countable_of_predense hSc hne hH hZ hXM hXT (fun z t z' t' h h' h1 h2 ↦ ?_)
      fun z hz t ht ↦ ?_
    · obtain ⟨hz, ht⟩ := ZFSet.pair_mem_prod.mp (hXT h)
      obtain ⟨hz', ht'⟩ := ZFSet.pair_mem_prod.mp (hXT h')
      by_contra hne'
      exact hXa _ h _ h' hne' ((hc hz hz' ht ht').mpr ⟨h1, h2⟩)
    · obtain ⟨x, hx, h⟩ := hmax (hQP.mpr ⟨hz, ht⟩)
      obtain ⟨z', hz', t', ht', rfl⟩ := ZFSet.mem_prod.mp (hXT hx)
      exact ⟨z', t', hx, (hc hz hz' ht ht').mp h⟩
  refine CccPrecaliber.isCountableIn_of_injective hA hXM hXc
    (R := fun x a ↦ ∃ r ∈ Q.P, Q.Le r x ∧ Q.Le r a) (by zfdef [hle]) (fun a ha ↦ ?_)
    fun x hx a ha a' ha' ↦ ?_
  · obtain ⟨x, hx, r, hr, h1, h2⟩ := hmax (hAQ ha)
    exact ⟨x, hx, r, hr, h2, h1⟩
  · rintro ⟨r, hr, h1, h2⟩ ⟨r', hr', h1', h2'⟩
    rcases (ZFSet.mem_sep.mp (hXO hx)).2 with ⟨b, hb, h⟩ | h
    · exact (hAu ha hb ⟨r, hr, h2, h1.trans h⟩).trans (hAu hb ha' ⟨r', hr', h1'.trans h, h2'⟩)
    · exact (h a ha r hr h1 h2).elim

end Product

end TopologyByExample.EightModels.Trees
