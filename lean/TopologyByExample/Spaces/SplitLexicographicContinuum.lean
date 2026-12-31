/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.SparseTwin083

/-!
# Split lexicographic continuum

Replace each point of the connected lexicographic cube by an adjacent
pair. The lower copies of a dense set and the two endpoints are dense.
Every base needs a different member at each of the inserted jumps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.SplitLexicographicContinuum

/-- The connected jump quotient of the lexicographic binary cube. -/
abbrev Base := ConnectedLexicographicCubeKappa.Space

/-- Split each point of the base order into a lower and an upper copy. -/
abbrev Space := Base ×ₗ Bool

instance : TopologicalSpace Space := Preorder.topology Space

instance : OrderTopology Space := ⟨rfl⟩

/-- The two-point fibres and the base order are complete. -/
theorem completelyOrderable :
    ∃ o : CompleteLinearOrder Space, @OrderTopology Space _ o.toLinearOrder.toPreorder :=
  ⟨ProdLex.instCompleteLinearOrder, inferInstance⟩

/-- The order topology is compact. -/
theorem compactSpace : CompactSpace Space :=
  compactSpace_of_completeLinearOrder

/-- The lower copy of a point. -/
private def lower (x : Base) : Space := toLex (x, false)

/-- The upper copy of a point. -/
private def upper (x : Base) : Space := toLex (x, true)

private theorem pair_lt (x : Base) : lower x < upper x :=
  Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, show false < true by decide⟩)

/-- The two copies of the least element are distinct. -/
theorem nontrivial : Nontrivial Space := ⟨_, _, (pair_lt ⊥).ne⟩

private theorem dense_lift {D : Set Base} (hd : Dense D) :
    Dense (lower '' D ∪ {lower ⊥, upper ⊤}) := by
  intro p
  rw [mem_closure_iff]
  intro U hu hp
  obtain ⟨⟨x, b⟩, rfl⟩ := toLex.surjective p
  cases b with
  | false =>
    by_cases hx : x = ⊥
    · subst x
      exact ⟨_, hp, .inr (.inl rfl)⟩
    have hl : lower ⊥ < lower x := Prod.Lex.toLex_lt_toLex.mpr (.inl (bot_lt_iff_ne_bot.mpr hx))
    obtain ⟨l, hlx, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hu.mem_nhds hp) ⟨_, hl⟩
    obtain ⟨⟨a, c⟩, rfl⟩ := toLex.surjective l
    have ha : a < x := (Prod.Lex.toLex_lt_toLex.mp hlx).resolve_right fun h ↦ by
      have : c < false := h.2
      cases c <;> contradiction
    obtain ⟨y, hy, hay, hyx⟩ := hd.exists_between ha
    exact ⟨_, hsub ⟨Prod.Lex.toLex_lt_toLex.mpr (.inl hay),
      Prod.Lex.toLex_le_toLex.mpr (.inl hyx)⟩, .inl (mem_image_of_mem _ hy)⟩
  | true =>
    by_cases hx : x = ⊤
    · subst x
      exact ⟨_, hp, .inr (.inr rfl)⟩
    have hr : upper x < upper ⊤ := Prod.Lex.toLex_lt_toLex.mpr (.inl (lt_top_iff_ne_top.mpr hx))
    obtain ⟨r, hxr, hsub⟩ := exists_Ico_subset_of_mem_nhds (hu.mem_nhds hp) ⟨_, hr⟩
    obtain ⟨⟨a, c⟩, rfl⟩ := toLex.surjective r
    have ha : x < a := (Prod.Lex.toLex_lt_toLex.mp hxr).resolve_right fun h ↦ by
      have : true < c := h.2
      cases c <;> contradiction
    obtain ⟨y, hy, hxy, hya⟩ := hd.exists_between ha
    exact ⟨_, hsub ⟨Prod.Lex.toLex_le_toLex.mpr (.inl hxy),
      Prod.Lex.toLex_lt_toLex.mpr (.inl hya)⟩, .inl (mem_image_of_mem _ hy)⟩

/-- The split order retains density at most the continuum. -/
theorem densityAtMostContinuum : Cardinals.density Space ≤ 𝔠 := by
  have hw := Cardinals.weight_le_continuum_iff.mpr
    ConnectedLexicographicCubeKappa.weightAtMostContinuum
  obtain ⟨D, hd, hc⟩ := Cardinals.exists_dense_mk_le_density Base
  have hs : #D ≤ 𝔠 := hc.trans ((Cardinals.density_le_weight Base).trans hw)
  have he : #({lower ⊥, upper ⊤} : Set Space) ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (by simp)).trans aleph0_le_continuum
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, dense_lift hd, ?_⟩
  exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hs) he).trans_eq
    (add_eq_self aleph0_le_continuum))

/-- Distinct jumps require distinct basic open sets. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  choose U hu hx hs using fun x : Base ↦
    hb.exists_subset_of_mem_open (show lower x ∈ Iio (upper x) from pair_lt x) isOpen_Iio
  have hne {x y : Base} (hlt : x < y) : U x ≠ U y := by
    intro he
    have hy : lower y ∈ U x := he.symm ▸ hx y
    have hgt : upper x < lower y := Prod.Lex.toLex_lt_toLex.mpr (.inl hlt)
    exact hgt.not_ge (le_of_lt (hs x hy))
  have hi : Function.Injective (fun x ↦ (⟨U x, hu x⟩ : B)) := by
    intro x y he
    have he' : U x = U y := congrArg Subtype.val he
    exact le_antisymm (le_of_not_gt fun h ↦ hne h he'.symm) (le_of_not_gt fun h ↦ hne h he')
  exact ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
    ((mk_le_of_injective hi).trans hc)

end TopologyByExample.SplitLexicographicContinuum

end
