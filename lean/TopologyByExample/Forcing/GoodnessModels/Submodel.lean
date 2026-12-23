/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.NoNewReals.NameChain
import all TopologyByExample.Forcing.SplittingCompacta.Extension

/-!
# A numbered union of elementary submodels, and their extensions by ccc posets

Let `X` be a countable set in a transitive model `V`. There are a set `L` with an injection `i` into
the countable ordinals and a closed unbounded set of `δ` such that the members of `L` with numbers
below `δ` form a countable elementary submodel of some `H(θ)` which contains `X` and has height `δ`.
So one subset of `ω₁` can code all these submodels, and a guess of this set below `δ` gives the
submodel of height `δ`.

For a ccc poset in such a submodel `K`, every condition is generic for `K`. Hence `K[G]` is an
elementary submodel of the generic extension, with the same height and without new members of
elements of `K`. If a set of conditions in `K` meets the generic filter, then it does so in a member
of `K`.

* `IsFiltration`, `exists_filtration`: the numbered union of submodels;
* `IsFiltration.exists_model`: a submodel whose height is in a given stationary set;
* `CccBase.extend`, `CccBase.height`, `CccBase.ground`: the submodel `K[G]`;
* `CccBase.exists_mem_generic`: conditions of the generic filter in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit

section Filtration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X L S i C θ : ZFSet.{u}}

/-- The injection `i` of `L` into the countable ordinals numbers a union of elementary submodels of
`H(θ)`: for each `δ ∈ C` the members of `L` with numbers below `δ` form a submodel which contains
`X` and has height `δ`. -/
structure IsFiltration (V : Set ZFSet.{u}) [TransitiveModel V] (θ X L i C : ZFSet.{u}) : Prop where
  /-- The numbering belongs to the model. -/
  mem : i ∈ V
  /-- It is an injection into the countable ordinals. -/
  injection : IsInjection L (aleph1In V) i
  /-- The set of heights belongs to the model. -/
  club_mem : C ∈ V
  /-- The set of heights is closed and unbounded. -/
  club : IsClubIn V C
  /-- The submodels. -/
  model : ∀ δ ∈ C, ∃ K, Model V θ K ∧ X ⊆ K ∧ Model.height V K = δ ∧
    ∀ x, x ∈ K ↔ ∃ ξ ∈ δ, ZFSet.pair x ξ ∈ i

/-- Every countable set is contained in the submodels of a filtration. -/
theorem exists_filtration (hX : X ∈ V) (hXc : IsCountableIn V X) :
    ∃ θ L i C, L ∈ V ∧ IsFiltration V θ X L i C := by
  have hO := aleph1In_mem (M := V)
  obtain ⟨θ, hθ, hr, h1θ, hXH⟩ := exists_regular_uncountable_cardinal_with (union_mem hX hO)
  set H := heredCardLtIn V θ with hHdef
  have hH : H ∈ V := heredCardLtIn_mem hθ
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hsub : X ∪ aleph1In V ⊆ H := hHt _ hXH
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem hH
  let hull (ξ : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (X ∪ ξ)
  have hsubξ {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : X ∪ ξ ⊆ H := fun x hx ↦
    hsub (ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right fun h ↦
      IndependentSplitting.mem_aleph1_trans h hξ))
  have hξV {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ξ ∈ V := trans hO hξ
  have hhV {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : hull ξ ∈ V :=
    skolemHull_mem_general hH hR (union_mem hX (hξV hξ))
  have hhc {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : IsCountableIn V (hull ξ) :=
    isCountableIn_skolemHull hH hR (union_mem hX (hξV hξ)) (hsubξ hξ) hWO
      (isCountableIn_union hX (hξV hξ) hXc (isCountableIn_of_mem_aleph1In hξ))
  have hmono {ξ η : ZFSet.{u}} (hη : η ∈ aleph1In V) (h : ξ ⊆ η) : hull ξ ⊆ hull η :=
    skolemHull_mono (fun x hx ↦ hsubξ hη (ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right
      fun h' ↦ h h'))) (hsubξ hη) fun x hx ↦
        ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right fun h' ↦ h h')
  have hsk := definable2_skolemHull hH hR
  have hdef : Definable2 V fun ξ y ↦ y = hull ξ := by
    have h1 : Definable2 V fun ξ y ↦ ∃ U ∈ V, U = X ∪ ξ ∧ y = skolemHull H R U := by
      tvdef [hsk]
    refine h1.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, union_mem hX (hρ _), rfl, h⟩⟩
    rintro ⟨_, -, rfl, h⟩
    exact h
  -- the union of the submodels is numbered by countable ordinals
  obtain ⟨F, hF, hFm⟩ := replacement_of_definable hdef hO fun ξ hξ ↦
    ⟨hull ξ, ⟨hhV hξ, rfl⟩, fun y hy ↦ hy.2⟩
  have hF1 {x : ZFSet.{u}} : x ∈ ZFSet.sUnion F ↔ ∃ ξ ∈ aleph1In V, x ∈ hull ξ := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hx⟩
      obtain ⟨-, ξ, hξ, rfl⟩ := (hFm y).mp hy
      exact ⟨ξ, hξ, hx⟩
    · rintro ⟨ξ, hξ, hx⟩
      exact ⟨_, (hFm _).mpr ⟨hhV hξ, ξ, hξ, rfl⟩, hx⟩
  have hFi : HasInjectionIn V F (aleph1In V) := by
    have h1 : Definable2 V fun y ξ ↦ y = hull ξ := hdef.reindex (fun | 0 => 1 | 1 => 0 | n => n)
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hF hO h1 fun y hy ↦
      let ⟨_, ξ, hξ, h⟩ := (hFm y).mp hy
      ⟨ξ, hξ, h⟩
    have hfF := isFunction_of_isFunc hff
    refine ⟨f, hf, hff, fun x hx y hy ξ _ h2 h3 ↦ ?_⟩
    rw [hfs x hx, hfs y hy, apply_eq_of_mem hfF h2, apply_eq_of_mem hfF h3]
  have hL : ZFSet.sUnion F ∈ V := sUnion_mem hF
  obtain ⟨i, hi, hij⟩ := hasInjectionIn_sUnion_of_aleph1 hF hFi fun y hy ↦ by
    obtain ⟨-, ξ, hξ, rfl⟩ := (hFm y).mp hy
    exact hasInjectionIn_trans (hhV hξ) omega_mem hO (hhc hξ)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hiF := isFunction_of_isFunc hij.1
  have hpair {x ξ : ZFSet.{u}} (h : ZFSet.pair x ξ ∈ i) := ZFSet.pair_mem_prod.mp (hij.1.1 h)
  -- closure points
  have hdef' : Definable2 V fun ξ β ↦ ∃ h ∈ V, h = hull ξ ∧ (∀ x ∈ h, ∃ η ∈ β, ZFSet.pair x η ∈ i) ∧
      (∀ x ∈ h, x ∈ aleph1In V → x ∈ β) ∧ ∃ h' ∈ V, h' = hull β ∧
        ∀ x ∈ ZFSet.sUnion F, ZFSet.pair x ξ ∈ i → x ∈ h' := by
    tvdef [hdef]
  obtain ⟨C, hC, hCc, hCs⟩ := IndependentSplitting.exists_club_closed hdef' fun ξ hξ ↦ by
    obtain ⟨β₁, hβ₁, h1⟩ := SplittingCompacta.exists_bound (V := V)
      (R := fun x η ↦ ZFSet.pair x η ∈ i) (by tvdef) (hhV hξ) (hhc hξ) fun x hx ↦ by
        obtain ⟨η, hη, -⟩ := hij.1.2 x (hF1.mpr ⟨ξ, hξ, hx⟩)
        exact ⟨η, (hpair hη).2, hη⟩
    have hs : hull ξ ∩ aleph1In V ∈ V := inter_mem (hhV hξ) hO
    obtain ⟨β₂, hβ₂, h2⟩ := exists_bound_of_isCountableIn_aleph1 hs
      (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) (isCountableIn_of_subset hs (hhV hξ)
        (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) (hhc hξ))
    obtain ⟨β₃, hβ₃, h3⟩ : ∃ β ∈ aleph1In V, ∀ x ∈ ZFSet.sUnion F, ZFSet.pair x ξ ∈ i →
        x ∈ hull β := by
      by_cases h : ∃ x ∈ ZFSet.sUnion F, ZFSet.pair x ξ ∈ i
      · obtain ⟨x, hx, hxi⟩ := h
        obtain ⟨β, hβ, hxβ⟩ := hF1.mp hx
        exact ⟨β, hβ, fun y hy hyi ↦ hij.2 x hx y hy ξ hξ hxi hyi ▸ hxβ⟩
      · exact ⟨_, hξ, fun x hx hxi ↦ (h ⟨x, hx, hxi⟩).elim⟩
    have hβ := union_mem_aleph1In (union_mem_aleph1In hβ₁ hβ₂) hβ₃
    refine ⟨_, hβ, _, hhV hξ, rfl, fun x hx ↦ ?_, fun x hx hxO ↦ ?_, _, hhV hβ, rfl,
      fun x hx hxi ↦ hmono hβ (fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)) (h3 x hx hxi)⟩
    · obtain ⟨η, hη, h⟩ := h1 x hx
      exact ⟨η, ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hη))), h⟩
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inr (h2 x (ZFSet.mem_inter.mpr ⟨hx, hxO⟩)))))
  refine ⟨θ, _, i, C, hL, hi, hij, hC, hCc, fun δ hδ ↦ ?_⟩
  have hδO := hCc.1 hδ
  obtain ⟨h0, hcl⟩ := hCs δ hδ
  have htr {α β : ZFSet.{u}} (hα : α ∈ β) (hβ : β ∈ δ) : α ∈ δ :=
    IndependentSplitting.mem_trans_aleph1 hδO hα hβ
  have hδ' {ξ : ZFSet.{u}} (hξ : ξ ∈ δ) : ξ ∈ aleph1In V :=
    IndependentSplitting.mem_aleph1_trans hξ hδO
  have hunion (x : ZFSet.{u}) : x ∈ hull δ ↔ ∃ ξ ∈ δ, x ∈ hull ξ := by
    have : Nonempty {ξ // ξ ∈ δ} := ⟨⟨∅, h0⟩⟩
    refine (skolemHull_directed_union (fun ξ : {ξ // ξ ∈ δ} ↦ X ∪ ξ.val)
      (fun ξ ↦ hsubξ (hδ' ξ.property)) (fun ξ η ↦ ?_) (fun x ↦ ?_) x).trans
        ⟨fun ⟨ξ, h⟩ ↦ ⟨ξ, ξ.property, h⟩, fun ⟨ξ, hξ, h⟩ ↦ ⟨⟨ξ, hξ⟩, h⟩⟩
    · have hle {ξ η : ZFSet.{u}} (hη : η ∈ δ) (h : ξ ∈ η) : X ∪ ξ ⊆ X ∪ η := fun x hx ↦
        ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right fun h' ↦
          IndependentSplitting.mem_trans_aleph1 (hδ' hη) h' h)
      rcases IndependentSplitting.lt_trichotomy_aleph1 (hδ' ξ.property) (hδ' η.property)
        with h | h | h
      · exact ⟨η, hle η.property h, fun _ h ↦ h⟩
      · exact ⟨η, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
      · exact ⟨ξ, fun _ h ↦ h, hle ξ.property h⟩
    · rw [ZFSet.mem_union]
      constructor
      · rintro (hx | hx)
        · exact ⟨⟨∅, h0⟩, ZFSet.mem_union.mpr (.inl hx)⟩
        · obtain ⟨β, hβ, h, -⟩ := hcl x hx
          exact ⟨⟨β, hβ⟩, ZFSet.mem_union.mpr (.inr h)⟩
      · rintro ⟨ξ, hx⟩
        exact (ZFSet.mem_union.mp hx).imp_right fun h ↦ htr h ξ.property
  have hbase := skolemHull_subset_base (R := R) (hsubξ hδO)
  refine ⟨hull δ, ⟨hθ, hr, h1θ, hhV hδO, hhc hδO, skolemHull_subset_ambient, fun φ ρ hρ ↦
    skolemHull_realize_iff hWO φ ρ hρ⟩, fun x hx ↦ hbase (ZFSet.mem_union.mpr (.inl hx)),
      ZFSet.ext fun x ↦ ?_, fun x ↦ ?_⟩
  · rw [ZFSet.mem_inter]
    constructor
    · rintro ⟨hx, hxO⟩
      obtain ⟨ξ, hξ, hx⟩ := (hunion x).mp hx
      obtain ⟨β, hβ, -, β', hβ', _, -, rfl, -, h, -⟩ := hcl ξ hξ
      exact htr (h x hx hxO) (htr hβ' hβ)
    · exact fun hx ↦ ⟨hbase (ZFSet.mem_union.mpr (.inr hx)), hδ' hx⟩
  · constructor
    · intro hx
      obtain ⟨ξ, hξ, hx⟩ := (hunion x).mp hx
      obtain ⟨β, hβ, -, β', hβ', _, -, rfl, h, -⟩ := hcl ξ hξ
      obtain ⟨η, hη, h⟩ := h x hx
      exact ⟨η, htr hη (htr hβ' hβ), h⟩
    · rintro ⟨ξ, hξ, hx⟩
      obtain ⟨β, hβ, -, β', hβ', _, -, -, -, -, _, -, rfl, h⟩ := hcl ξ hξ
      exact (hunion x).mpr ⟨β', htr hβ' hβ, h x (hpair hx).1 hx⟩

/-- Each stationary set contains the height of a submodel of the filtration. -/
theorem IsFiltration.exists_model (h : IsFiltration V θ X L i C) (hS : IsStationaryIn V S) :
    ∃ K, Model V θ K ∧ X ⊆ K ∧ Model.height V K ∈ S ∧
      ∀ x, x ∈ K ↔ ∃ ξ ∈ Model.height V K, ZFSet.pair x ξ ∈ i := by
  obtain ⟨δ, h1, h2⟩ := hS.2 C h.club_mem h.club
  obtain ⟨K, h3, h4, h5, h6⟩ := h.model δ h2
  exact ⟨K, h3, h4, h5 ▸ h1, h5 ▸ h6⟩

end Filtration

/-! ### Extensions of submodels by ccc posets -/

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {θ K A D x : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A countable elementary submodel which contains a ccc poset. -/
structure CccBase (P : ForcingPoset M.carrier) (θ K : ZFSet.{u}) : Prop where
  /-- The submodel. -/
  model : Model M.carrier θ K
  /-- The poset satisfies the countable chain condition. -/
  ccc : HasCCC M.carrier P
  /-- The set of conditions belongs to the submodel. -/
  P_mem : P.P ∈ K
  /-- The order belongs to the submodel. -/
  le_mem : P.le ∈ K
  /-- The largest condition belongs to the submodel. -/
  one_mem : P.one ∈ K
  /-- The cardinal `θ` is large. -/
  pow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ

namespace CccBase

/-- Each condition is generic for the submodel. -/
theorem isNGeneric (h : CccBase P θ K) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    IsNGenericIn M.carrier P K p := by
  refine ⟨hp, fun D hD hDs hDd r hr ↦ ?_⟩
  have hm := h.model
  obtain ⟨A, hA, hAm, hAD⟩ := elemSubmodel_exists_maxAntichain_in hm.mem hm.regular hm.elem.2.2 P
    h.P_mem h.le_mem hD hDs hDd
  have hAK := hm.countable_subset hA (h.ccc A (hm.trans hA) hAm.1)
  obtain ⟨a, ha, hc⟩ := hAm.2 r hr.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD ha, hAK ha⟩, hc⟩

variable (h : CccBase P θ K) (hG : IsGeneric P G)

include h hG

/-- The extension of the submodel is an elementary submodel. -/
theorem extend : Model (M.extend P hG).carrier θ (genericSubmodel P K G) :=
  NoNewReals.model_extend hG (ccc_aleph1In_eq M P h.ccc hG) h.model h.P_mem h.le_mem h.pow
    (h.isNGeneric P.one_mem_P) hG.one_mem

/-- Elements of the extension which belong to a member of the submodel are in the submodel. -/
theorem ground (hx : x ∈ genericSubmodel P K G) (hA : A ∈ K) (hxA : x ∈ A) : x ∈ K := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hx
  have hm := h.model
  exact genericSubmodel_val_mem_ground M P hm.mem hm.regular hm.omega h.pow hm.elem h.P_mem
    h.le_mem h.one_mem hA hτ hτn (h.isNGeneric P.one_mem_P) hG hG.one_mem hxA

/-- The submodel is contained in its extension. -/
theorem sub (hx : x ∈ K) : x ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, h.model.check_mem h.one_mem hx,
    isName_check P.one_mem_P x, val_check hG.one_mem x⟩

/-- The extension of the submodel has the same height. -/
theorem height : Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
    Model.height M.carrier K := by
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_inter, ccc_aleph1In_eq M P h.ccc hG]
  exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h.ground hG h1 (h.model.aleph1 h.P_mem) h2, h2⟩,
    fun ⟨h1, h2⟩ ↦ ⟨h.sub hG h1, h2⟩⟩

/-- If a set of conditions in the submodel meets the generic filter, then it does so in a member of
the submodel. -/
theorem exists_mem_generic (hD : D ∈ K) (hDP : D ⊆ P.P) (hDG : ∃ d ∈ D, d ∈ G) :
    ∃ d ∈ D, d ∈ G ∧ d ∈ K := by
  have hm := h.model
  have hDM := hm.trans hD
  have hPM := P.P_mem
  have hle := P.le_mem
  let E := ZFSet.sep (fun p ↦ (∃ d ∈ D, ZFSet.pair p d ∈ P.le) ∨
    ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ∀ d ∈ D, ZFSet.pair q d ∉ P.le) P.P
  have hE : E ∈ K := hm.sep h.P_mem (R := fun ρ ↦ (∃ d ∈ ρ 1, ZFSet.pair (ρ 0) d ∈ ρ 2) ∨
    ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 2 → ∀ d ∈ ρ 1, ZFSet.pair q d ∉ ρ 2)
      ((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or (PureDelta0.ball 3
        ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 4).not))))
      [D, P.le, P.P] (by simp [hD, h.le_mem, h.P_mem]) fun x _ ↦ Iff.rfl
  have hEd : P.IsDense E := fun p hp ↦ by
    by_cases h1 : ∃ q ∈ P.P, ZFSet.pair q p ∈ P.le ∧ ∃ d ∈ D, ZFSet.pair q d ∈ P.le
    · obtain ⟨q, hq, hqp, hd⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hd⟩, hqp⟩
    · push Not at h1
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h1⟩, P.le_refl p hp⟩
  obtain ⟨p, hpG, hp⟩ := generic_meets_dense_inter_submodel P hm.elem.1 (hm.trans hE) hE
    (fun x hx ↦ (ZFSet.mem_sep.mp hx).1) hEd (h.isNGeneric P.one_mem_P) hG hG.one_mem
  obtain ⟨hpE, hpK⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨d, hd, hdG⟩ := hDG
  rcases (ZFSet.mem_sep.mp hpE).2 with h1 | h1
  · obtain ⟨d', hd', h2, h3⟩ := hm.witness hD (P := fun d ↦ ZFSet.pair p d ∈ P.le)
      (R := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) (PureDelta0.pair_mem 1 0 2) [p, P.le]
      (by simp [hpK, h.le_mem]) (fun x _ ↦ Iff.rfl) h1
    exact ⟨d', h2, hG.upward hpG (hDP h2) h3, hd'⟩
  · obtain ⟨q, hq, hqp, hqd⟩ := hG.directed hpG hdG
    exact (h1 q (hG.subset hq) hqp d hd hqd).elim

end CccBase

end TopologyByExample.GoodnessModels
