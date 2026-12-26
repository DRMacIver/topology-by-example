/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Isomorphism
public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
import all TopologyByExample.Forcing.PartitionForcing.Hereditary

/-!
# The size of the forcing with symmetric systems

* `hered_card`: if `2 ^ ℵ₁ = ℵ₂`, then `H(ℵ₂)` has at most `ℵ₂` elements.
* `symPoset_mem_heredCardLtIn`: if `2 ^ ℵ₁ = ℵ₂`, then the forcing with symmetric systems has at
  most `ℵ₂` hereditary elements, that is, it belongs to `H(θ)` for each regular cardinal `θ > ℵ₂`.
* `infPoset_mem_heredCardLtIn`: under the continuum hypothesis the same holds for the poset of
  infinite sets modulo finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel ProperIteration PartitionForcing Sys

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ x : ZFSet.{u}}

/-- A set has at most as many subsets as a set of at least the same size. -/
theorem powersetIn_card_mono {X Y : ZFSet.{u}} (hX : X ∈ V) (hY : Y ∈ V)
    (h : HasInjectionIn V X Y) : HasInjectionIn V (powersetIn V X) (powersetIn V Y) := by
  obtain ⟨f, hf, hff, hfi⟩ := h
  have hfn := isFunction_of_isFunc hff
  have hPX := powersetIn_mem hX
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := fun A B ↦ ∀ y ∈ Y,
    y ∈ B ↔ ∃ x ∈ A, ZFSet.pair x y ∈ f) hPX (powersetIn_mem hY) (by zfdef) fun A hA ↦ by
      have hA := trans hPX hA
      exact ⟨ZFSet.sep (fun y ↦ ∃ x ∈ A, ZFSet.pair x y ∈ f) Y, (mem_powersetIn hY).mpr
        ⟨sep_mem_of_definable (by zfdef) hY, ZFSet.sep_subset⟩, fun y hy ↦
          ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩⟩
  have key {A A' : ZFSet.{u}} (hA : A ∈ powersetIn V X) (hA' : A' ∈ powersetIn V X)
      (he : apply F A = apply F A') : A ⊆ A' := fun x hx ↦ by
    have hxX := ((mem_powersetIn hX).mp hA).2 hx
    have hp := pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hxX)
    have hy := apply_mem_codomain hff hxX
    obtain ⟨x', hx', h⟩ := (hFs A' hA' _ hy).mp (he ▸ (hFs A hA _ hy).mpr ⟨x, hx, hp⟩)
    exact hfi x hxX x' (((mem_powersetIn hX).mp hA').2 hx') _ hy hp h ▸ hx'
  refine ⟨F, hF, hFf, fun A hA A' hA' c _ h h' ↦ ?_⟩
  have hn := isFunction_of_isFunc hFf
  have he := (apply_eq_of_mem hn h).trans (apply_eq_of_mem hn h').symm
  exact (key hA hA' he).antisymm (key hA' hA he.symm)

/-- If `2 ^ ℵ₁ = ℵ₂`, then `H(ℵ₂)` has at most `ℵ₂` elements. -/
theorem hered_card (hP : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)) :
    HasInjectionIn V (hered V) (aleph2In V) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := aleph2In_mem (M := V)
  have h11 := prod_mem h1 h1
  have htc := definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hinj := definable_isInjection (V := V)
  have hA := powersetIn_mem h11
  have hB := powersetIn_mem h1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := Code V) small_mem
    (prod_mem hA hB) (by unfold Code; zfdef [htc, htm, hinj]) (fun x hx ↦ by
      obtain ⟨e, he, hei⟩ := small_size hx
      have hxV := trans small_mem hx
      have htx := tc_mem hxV
      have hr : ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
          ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V) ∈ V := pairSep_mem (by zfdef) h1 h1
      have hm : ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V) ∈ V :=
        sep_mem_of_definable (by zfdef) h1
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h11).mpr ⟨hr, ?_⟩,
        (mem_powersetIn h1).mpr ⟨hm, ZFSet.sep_subset⟩⟩, e, he, hei, _, hr, _, hm, rfl, ?_, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
      · intro ξ hξ η hη
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, -, _, -, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact h'
        · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
      · exact fun ξ hξ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩)
  have hi : HasInjectionIn V (Small V) (ZFSet.prod (powersetIn V
      (ZFSet.prod (aleph1In V) (aleph1In V))) (powersetIn V (aleph1In V))) := by
    refine ⟨F, hF, hFf, fun x hx x' hx' c hc h h' ↦ ?_⟩
    have hn := isFunction_of_isFunc hFf
    have hs := hFs x hx
    have hs' := hFs x' hx'
    rw [apply_eq_of_mem hn h] at hs
    rw [apply_eq_of_mem hn h'] at hs'
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hs.subset hs' h, fun h ↦ hs'.subset hs h⟩
  refine hasInjectionIn_trans small_mem (prod_mem hA hB) h2 hi
    (hasInjectionIn_trans (prod_mem hA hB) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hA hB h2 h2 (hasInjectionIn_trans hA hB h2
        (powersetIn_card_mono h11 h1 ?_) hP) hP) ?_)
  · exact hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  · exact hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)

variable (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h2θ : aleph2In V ∈ θ)

include hθ hr h2θ

/-- The members of `H(ℵ₂)` belong to `H(θ)`. -/
theorem hered_subset_heredCardLtIn : hered V ⊆ heredCardLtIn V θ := fun x hx ↦ by
  obtain ⟨hxV, κ, hκ, h⟩ := (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mp hx
  exact (mem_heredCardLtIn hθ hr.1).mpr ⟨hxV, κ, hr.1.1.isTransitive _ h2θ hκ, h⟩

/-- **The size of the forcing with symmetric systems.** -/
theorem symPoset_mem_heredCardLtIn (E : Sys V)
    (hP : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)) :
    (symPoset E).P ∈ heredCardLtIn V θ := by
  have hsub := hered_subset_heredCardLtIn hθ hr h2θ
  have hω : ZFSet.omega ∈ θ := hr.1.1.isTransitive _ h2θ omega_mem_aleph2
  have pair {a b} := pair_mem_heredCardLtIn (x := a) (y := b) hθ hr hω
  have prod {a b} := prod_mem_heredCardLtIn (a := a) (b := b) hθ hr hω
  have sub {a b : ZFSet.{u}} (ha : a ∈ V) (h : a ⊆ b) (hb : b ∈ heredCardLtIn V θ) :=
    subset_mem_heredCardLtIn_of_mem hθ hr.1 ha hb h
  have hH : hered V ∈ heredCardLtIn V θ :=
    mem_heredCardLtIn_of_subset hθ hr hω hered_mem hsub ⟨_, h2θ, hered_card hP⟩
  have hF : fins V ∈ heredCardLtIn V θ := hsub fins_mem_hered
  have hS : E.S.P ∈ heredCardLtIn V θ := hsub E.small
  have hC : E.conds ∈ heredCardLtIn V θ := by
    refine sub E.conds_mem (fun z hz ↦ ?_) hH
    obtain ⟨p, -, rfl⟩ := mem_conds.mp hz
    have hpV := trans E.conds_mem hz
    refine hered_of_countable hpV (fun c hc ↦ ?_) (isCountableIn_of_isFiniteIn hpV
      ((mem_b3FinSubsetsIn E.elts_mem).mp (codes_mem_fin p)).2.2)
    obtain ⟨a, -, rfl⟩ := mem_codes.mp hc
    exact hered_pair a.isModel.mem_hered (hered_trans aleph1_mem_hered a.point_mem)
  have hW := (exists_extends E).choose_spec
  have hT : E.param ∈ heredCardLtIn V θ :=
    pair (hsub aleph1_mem_hered) (pair hH (pair (sub E.Φ_mem E.Φ_func.1 (prod (prod (prod
      (omega_mem_heredCardLtIn hθ hr.1 hω) hH) hH) hH)) (pair hF (pair hS (pair hC (pair
        (sub hW.1 hW.2.1 (prod hC (prod hC hF))) (pair (prod hF hS) (pair (prod hC hF)
          (prod hC hS)))))))))
  exact prod hC (singleton_mem_heredCardLtIn hθ hr hω hT)

/-- **The size of the poset of infinite sets modulo finite sets.** -/
theorem infPoset_mem_heredCardLtIn (hCH : CHIn V) : (infPoset V).P ∈ heredCardLtIn V θ := by
  have hi := infs_mem (V := V)
  have hPω := powersetIn_mem (omega_mem (M := V))
  refine hered_subset_heredCardLtIn hθ hr h2θ (hered_of_subset hi (fun a ha ↦ ?_)
    (hasInjectionIn_trans hi hPω aleph1In_mem (hasInjectionIn_of_subset hi infs_sub) hCH))
  exact hered_subset (hered_trans aleph1_mem_hered omega_mem_aleph1In) (trans hi ha)
    (infs_omega ha)

omit h2θ in
/-- If the conditions of a poset belong to `H(θ)`, then its order and its largest condition do. -/
theorem le_mem_heredCardLtIn (hω : ZFSet.omega ∈ θ) {Q : ForcingPoset V}
    (hQ : Q.P ∈ heredCardLtIn V θ) : Q.le ∈ heredCardLtIn V θ ∧ Q.one ∈ heredCardLtIn V θ :=
  ⟨subset_mem_heredCardLtIn_of_mem hθ hr.1 Q.le_mem (prod_mem_heredCardLtIn hθ hr hω hQ hQ)
    Q.le_subset, heredCardLtIn_isTransitive hθ hr.1 _ hQ Q.one_mem_P⟩

end TopologyByExample.SymmetricSystems
