/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book

/-!
# The set of stages with a first-order property

Whether the relation used at a stage of an iteration has a given first-order property in the model
of that stage is decided by the forcing relation. The set of all stages at which this is so for
every generic filter therefore belongs to the ground model.

* `Book.exists_stage_set`: this set.
* `exists_injection_of_unbounded`: an unbounded subset of `ω₂` has an injective sequence of length
  `ω₁` above each given ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The stages at which the relation used and the relation with the name `F` have a given
first-order property form a set of the ground model. -/
theorem Book.exists_stage_set {M : CTM.{u}} (B : Book M)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c F : ZFSet.{u}}
    (hc : c ∈ M.carrier) (hF : F ∈ fsNicePreorders M.carrier) :
    ∃ H ∈ M.carrier, ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∈ H ↔ ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
        (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) := by
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp : ZFSet.pair F c ∈ M.carrier := pair_mem (trans hNM hF) hc
  obtain ⟨W, hW, hWe⟩ : ∃ W ∈ M.carrier, ∀ α ∈ aleph2In M.carrier, ∀ l,
      ZFSet.pair α l ∈ W ↔ l = fsIterLe M.carrier B.f α := by
    refine ⟨_, fsIterLe_graph_mem B.mem B.func, fun α hα l ↦ ?_⟩
    rw [mem_wfRecGraph]
    constructor
    · rintro ⟨a, -, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · rintro rfl
      exact ⟨α, ZFSet.mem_insert_of_mem _ hα, rfl⟩
  let P (α : ZFSet.{u}) := ∃ l ∈ ran W, ∃ F' ∈ ran B.f, ZFSet.pair α l ∈ W ∧
    ZFSet.pair α F' ∈ B.f ∧ FSBook.Loc M.carrier θ (ZFSet.pair F c) α l ∅ F'
  have h0 := empty_mem M.carrier
  have hP : Definable1 M.carrier P :=
    (DefinablePred.bex_const trans (ran_mem hW) (DefinablePred.bex_const trans (ran_mem B.mem)
      ((Delta0Pred.pair_mem_const trans nonempty hW 2 1).toDefinable.and
        ((Delta0Pred.pair_mem_const trans nonempty B.mem 2 0).toDefinable.and
          (((FSBook.definable_loc θ hp 3 2 0 1).spec h0).of_iff fun _ _ ↦ Iff.rfl))))).of_iff
            fun _ _ ↦ Iff.rfl
  have hbi := isFunction_of_isFunc B.func
  refine ⟨_, sep_mem_of_definable hP aleph2In_mem, fun α hα ↦ ?_⟩
  have hb := pair_apply_mem hbi ((dom_eq_of_isFunc B.func).symm ▸ hα)
  have hbn := Book.name_mem (B := B) hα
  have h1 : P α ↔ FSBook.Loc M.carrier θ (ZFSet.pair F c) α (fsIterLe M.carrier B.f α) ∅
      (apply B.f α) := by
    constructor
    · rintro ⟨l, -, F', -, h1, h2, h3⟩
      rwa [(hWe α hα l).mp h1, hbi.2 _ _ _ h2 hb] at h3
    · intro h
      have hl := (hWe α hα _).mpr rfl
      exact ⟨_, mem_ran.mpr ⟨α, hl⟩, _, mem_ran.mpr ⟨α, hb⟩, hl, hb, h⟩
  rw [ZFSet.mem_sep, and_iff_right hα, h1, FSBook.loc_iff_realize M B.mem B.func hp hbn hα]
  refine forall₂_congr fun K hK ↦ ?_
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet (FSBook.before M B.mem B.func hα) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
  exact hθ _ (trans (M := (M.extend _ hK).carrier)) _ (hs (trans hNM hbn)) F
    (hs (trans hNM hF)) _ hG _ (hs aleph1In_mem) c (hs hc) (hs hp) _ (hE hbn) _ (hE hF)
    (FSBook.mem_evalRel_iff hbn) (FSBook.mem_evalRel_iff hF)

/-- An unbounded subset of `ω₂` has an injective sequence of length `ω₁` above each ordinal. -/
theorem exists_injection_of_unbounded {N : Set ZFSet.{u}} [TransitiveModel N] {H γ : ZFSet.{u}}
    (hH : H ∈ N) (hs : H ⊆ aleph2In N) (hu : ∀ γ ∈ aleph2In N, ∃ α ∈ H, γ ∈ α)
    (hγ : γ ∈ aleph2In N) : ∃ h ∈ N, IsInjection (aleph1In N) (aleph2In N) h ∧
      ∀ ξ ∈ aleph1In N, apply h ξ ∈ H ∧ γ ∈ apply h ξ := by
  have hγN : γ ∈ N := trans aleph2In_mem hγ
  have hm : ZFSet.sep (fun α ↦ γ ∈ α) H ∈ N :=
    sep_mem_of_definable (((PureDelta0.mem 1 0).toDefinable1 (M := N) [γ] (by simp [hγN])).of_iff
      fun _ _ ↦ Iff.rfl) hH
  obtain ⟨h, hh, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hm fun hc ↦ by
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hm
      (fun x hx ↦ hs (ZFSet.mem_sep.mp hx).1) (hasInjectionIn_trans hm omega_mem aleph1In_mem hc
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    obtain ⟨δ, hδ, h1, h2⟩ : ∃ δ ∈ aleph2In N, β ⊆ δ ∧ γ ⊆ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hβ)
        (isOrdinal_aleph2In.mem hγ) with h | rfl | h
      · exact ⟨γ, hγ, (isOrdinal_aleph2In.mem hγ).isTransitive _ h, fun _ h ↦ h⟩
      · exact ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩
      · exact ⟨β, hβ, fun _ h ↦ h, (isOrdinal_aleph2In.mem hβ).isTransitive _ h⟩
    obtain ⟨α, hα, hδα⟩ := hu δ hδ
    have hαo := isOrdinal_aleph2In.mem (hs hα)
    have hγα : γ ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hγ) hαo with h | rfl | h
      exacts [h, (ZFSet.mem_irrefl _ (h2 hδα)).elim, (ZFSet.mem_asymm hδα (h2 h)).elim]
    exact ZFSet.mem_asymm hδα (h1 (hb (ZFSet.mem_sep.mpr ⟨hα, hγα⟩)))
  have hsub : ZFSet.sep (fun α ↦ γ ∈ α) H ⊆ aleph2In N := fun x hx ↦ hs (ZFSet.mem_sep.mp hx).1
  refine ⟨h, hh, ⟨⟨fun z hz ↦ ?_, hi.1.2⟩, fun x hx y hy z _ h1 h2 ↦
    hi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hi.1.1 h1)).2 h1 h2⟩, fun ξ hξ ↦
      ZFSet.mem_sep.mp (apply_mem_codomain hi.1 hξ)⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hb⟩

end TopologyByExample.Forcing
