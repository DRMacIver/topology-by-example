/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Chain
public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.Submodels.SkolemClub
import TopologyByExample.Forcing.SplittingCompacta.Extension
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A family of hulls capturing all reading tables

For a fixed table take the hull of the parameters and ω₁. Code this hull by countable
ordinals and choose a sequence inverting these codes on the part below ω₂. A function on ω₁
bounds the codes of the hulls of initial segments. By continuity, the codes in the hull of
a limit cut closed under this function lie below that cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book

section
variable {V : Set ZFSet.{u}} [TransitiveModel V] {A X e H R p F : ZFSet.{u}}

local notation "κ" => aleph2In V
local notation "W" => aleph1In V

private theorem inverse (hx : X ∈ V) (he : e ∈ V) (hi : IsInjection X W e) :
    ∃ a ∈ V, ZFSet.IsFunc W κ a ∧ ∀ i ∈ X, i ∈ κ → ZFSet.pair (apply e i) i ∈ a := by
  have hκ : κ ∈ V := aleph2In_mem
  obtain ⟨a, ha, haf, h⟩ := exists_selector_of_definable (P := fun ξ i ↦
    ∀ j ∈ X, j ∈ κ → apply e j = ξ → i = j) aleph1In_mem hκ (by zfdef) (by
      intro ξ _
      by_cases hw : ∃ j ∈ X, j ∈ κ ∧ apply e j = ξ
      · obtain ⟨i, hix, hik, rfl⟩ := hw
        exact ⟨i, hik, fun j hj _ hj' ↦ hi.apply_inj hix hj hj'.symm⟩
      exact ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero,
        fun j hj hjk hj' ↦ (hw ⟨j, hj, hjk, hj'⟩).elim⟩)
  refine ⟨a, ha, haf, fun i hiX hiκ ↦ ?_⟩
  have hξ := apply_mem_codomain hi.1 hiX
  exact (pair_mem_iff_apply_eq haf hξ).mpr (h _ hξ _ hiX hiκ rfl)

private theorem captures_of_hulls (hA : A ∈ V) (hR : R ∈ V) (hw : IsStrictWellOrder A R)
    (hoA : W ⊆ A) (hp : p ∈ V) (hpA : p ⊆ A) (hc : IsCountableIn V p) (hf : F ∈ p)
    (hH : ∀ δ ∈ W, skolemHull A R (p ∪ δ) ∈ H) : Captures V H F := by
  let K (δ : ZFSet.{u}) := skolemHull A R (p ∪ δ)
  have ho : W ∈ V := aleph1In_mem
  have hs {δ} (hδ : δ ⊆ W) : p ∪ δ ⊆ A := fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (hpA ·) fun h ↦ hoA (hδ h)
  have hsub {δ} (hδ : δ ∈ W) : δ ⊆ W := isOrdinal_aleph1In.isTransitive _ hδ
  have hX : K W ∈ V := skolemHull_mem hA hR (union_mem hp ho)
  obtain ⟨e, he, hi⟩ := hasInjectionIn_skolemHull hA hR (union_mem hp ho)
    (hs subset_rfl) hw ho isCardinalIn_aleph1In omega_subset_aleph1In
    (hasInjectionIn_union_aleph1 hp ho (hasInjectionIn_trans hp omega_mem ho hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) (hasInjectionIn_refl ho))
  obtain ⟨a, ha, haf, hai⟩ := inverse hX he hi
  obtain ⟨P, hP, hp'⟩ : ∃ P, Definable2 V P ∧ ∀ Y L, P Y L ↔ L = skolemHull A R Y :=
    ⟨_, definable2_skolemHull hA hR, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨g, hg, hgf, hgi⟩ := exists_selector_of_definable ho ho (P := fun ξ η ↦
    ∃ L ∈ V, P (p ∪ ξ) L ∧ ∀ i ∈ L, apply e i ∈ η) (by zfdef [hP]) (by
      intro ξ hξ
      have hv := union_mem hp (trans ho hξ)
      have hk : K ξ ∈ V := skolemHull_mem hA hR hv
      have hks : K ξ ⊆ K W := skolemHull_mono (hs (hsub hξ)) (hs subset_rfl) fun _ h ↦
        ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp_right (hsub hξ ·))
      have hkc : IsCountableIn V (K ξ) := isCountableIn_skolemHull hA hR hv
        (hs (hsub hξ)) hw (isCountableIn_union hp (trans ho hξ) hc
          (isCountableIn_of_mem_aleph1In hξ))
      obtain ⟨η, hη, hb⟩ := SplittingCompacta.exists_bound (R := fun i j ↦ apply e i = j)
        (by zfdef) hk hkc fun _ h ↦ ⟨_, apply_mem_codomain hi.1 (hks h), rfl⟩
      refine ⟨η, hη, _, hk, (hp' _ _).mpr rfl, fun i h ↦ ?_⟩
      obtain ⟨_, hj, rfl⟩ := hb i h
      exact hj)
  refine ⟨a, ha, haf, g, hg, hgf, fun δ hδ hn hl hgδ ↦ ?_⟩
  have hb : p ∪ δ ⊆ K δ := skolemHull_subset_base (hs (hsub hδ))
  refine ⟨K δ, hH _ hδ, hb (ZFSet.mem_union.mpr (.inl hf)),
    fun _ h ↦ hb (ZFSet.mem_union.mpr (.inr h)), fun i h ↦ ?_⟩
  obtain ⟨hiK, hiκ⟩ := ZFSet.mem_inter.mp h
  have hiX : i ∈ K W := skolemHull_mono (hs (hsub hδ)) (hs subset_rfl)
    (fun _ h ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp_right (hsub hδ ·))) hiK
  obtain ⟨ξ, hξ, hiξ⟩ := (mem_skolemHull_union_iff hpA (fun _ h ↦ hoA (hsub hδ h))
    (isOrdinal_aleph1In.mem hδ) hn hl).mp hiK
  obtain ⟨L, _, hL, hb⟩ := hgi ξ (hsub hδ hξ)
  rw [(hp' _ _).mp hL] at hb
  exact ⟨_, (isOrdinal_aleph1In.mem hδ).isTransitive _ (hgδ _ hξ) (hb i hiξ), hai i hiX hiκ⟩

end

/-- A single family of countable submodels suffices for all tables from a ground set. -/
theorem exists_hulls {M : CTM.{u}} (B : Book M) {A f U : ZFSet.{u}} (ha : A ∈ M.carrier)
    (hf : f ∈ M.carrier) (hu : U ∈ M.carrier) :
    ∃ H ∈ M.carrier, (∀ K ∈ H, f ∈ K ∧ ∃ θ, B.Submodel A θ K) ∧
      ∀ F ∈ U, Captures M.carrier H F := by
  obtain ⟨z, hz, hp⟩ := B.submodel_parameter ha [f] (by simp [hf])
  obtain ⟨θ, hθ, hr, h1, hb⟩ := exists_regular_uncountable_cardinal_with (upair_mem hz hu)
  let D := heredCardLtIn M.carrier θ
  have hd : D ∈ M.carrier := heredCardLtIn_mem hθ
  have ht : ZFSet.IsTransitive D := heredCardLtIn_isTransitive hθ hr.1
  have hzD : z ∈ D := ht _ hb (by simp)
  have huD : U ∈ D := ht _ hb (by simp)
  have hoD : aleph1In M.carrier ⊆ D := fun _ h ↦
    ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans h h1)
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hd
  obtain ⟨P, hP, hp'⟩ : ∃ P, Definable2 M.carrier P ∧ ∀ X K, P X K ↔ K = skolemHull D R X :=
    ⟨_, definable2_skolemHull hd hR, fun _ _ ↦ Iff.rfl⟩
  let H := ZFSet.sep (fun K ↦ ∃ X ∈ cntSubsetsIn M.carrier D, z ∈ X ∧ P X K)
    (powersetIn M.carrier D)
  have hc := cntSubsetsIn_mem hd
  have hH : H ∈ M.carrier := sep_mem_of_definable (by zfdef [hP]) (powersetIn_mem hd)
  refine ⟨H, hH, fun K hk ↦ ?_, fun F hF ↦ ?_⟩
  · obtain ⟨_, X, hx, hzX, hpX⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨hx, hs, hc⟩ := (mem_cntSubsetsIn hd).mp hx
    rw [(hp' _ _).mp hpX]
    have hm := PPointLimit.model_hull hθ hr h1 hR hw hx hs hc
    have h := hp θ _ hm (skolemHull_subset_base hs hzX)
    exact ⟨h.2 _ (by simp), θ, h.1⟩
  have hv := trans hu hF
  have hFD : F ∈ D := ht _ huD hF
  have hs : ({z, F} : ZFSet.{u}) ⊆ D := by
    intro x hx
    simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact hzD
    exact hFD
  refine captures_of_hulls hd hR hw hoD (upair_mem hz hv) hs (isCountableIn_upair hz hv)
    (by simp) (fun δ hδ ↦ ?_)
  have hδV := trans aleph1In_mem hδ
  have hX := union_mem (upair_mem hz hv) hδV
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hd).mpr
    ⟨skolemHull_mem hd hR hX, skolemHull_subset_ambient⟩, _,
    (mem_cntSubsetsIn hd).mpr ⟨hX, fun _ h ↦ ?_, isCountableIn_union (upair_mem hz hv) hδV
      (isCountableIn_upair hz hv) (isCountableIn_of_mem_aleph1In hδ)⟩,
    ZFSet.mem_union.mpr (.inl (by simp)), (hp' _ _).mpr rfl⟩
  exact (ZFSet.mem_union.mp h).elim (hs ·) fun h ↦ hoD (isOrdinal_aleph1In.isTransitive _ hδ h)

end TopologyByExample.Forcing.FreeBook
