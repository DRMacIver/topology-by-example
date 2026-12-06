/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.v_alpha_set_by_recursion: the stages of the cumulative hierarchy by recursion

The item applies the transfinite recursion theorem to the class function `F` of the cumulative hierarchy,
which is the glossary's `cumulativeStep`. It makes three claims. First, there is a class function `G` on
the ordinals that satisfies the recursion `G α = F (G|α)` at every ordinal `α`, and it is unique on the
ordinals. Second, every class function with this recursion sends each ordinal `α` to the stage `V_α`,
which is the glossary's `vLevel α`. Third, each stage `V_α` is a set. The first claim is the transfinite
recursion theorem (item 3.7) for `cumulativeStep`; here it is obtained from the glossary's operator of
`∈`-recursion, `transfiniteRec`. The restriction
`G|α` is the glossary's `ZFSet.graph α G`. The stage `V_α` is indexed by an ordinal, so each claim about it
carries the hypothesis that `α` is an ordinal. The class of ordinals is quantified through the predicate
`IsOrdinal`. Each claim is a claim about pure sets, so it is stated on `ZFSet.{u}`. The third claim is a
set-level statement: the class of members of `V_α` is a set. The book derives it from the Axiom Schema of
Replacement, but in the glossary's `ZFSet` it holds by construction, so no separate hypothesis is needed.

The identification of the recursion's solution with the stages is stated for every class function
satisfying the recursion on the ordinals. By the uniqueness claim this covers the book's `G`.

Nothing in this item is left unformalized: the item has no deferred part.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of a class function over a set is a
set-level function on that set, with values in the range of the graph. -/
private theorem isFunc_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunc α (ZFSet.ran (ZFSet.graph α G)) (ZFSet.graph α G) := by
  refine ⟨fun p hp => ?_, fun z hz => ⟨G z, ZFSet.mem_graph.2 ⟨z, hz, rfl⟩, fun w hw => ?_⟩⟩
  · obtain ⟨a, ha, rfl⟩ := ZFSet.mem_graph.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨ha, ZFSet.mem_ran_iff.2 ⟨a, ZFSet.mem_graph.2 ⟨a, ha, rfl⟩⟩⟩
  · obtain ⟨a, ha, hpa⟩ := ZFSet.mem_graph.1 hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 hpa
    subst h1
    exact h2

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the domain of the graph of `G` over `α` is `α`. -/
private theorem dom_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.dom (ZFSet.graph α G) = α :=
  ZFSet.dom_eq_of_isFunc (isFunc_graph α G)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of a class function over a set is a
set-level function. -/
private theorem isFunction_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunction (ZFSet.graph α G) :=
  ⟨α, _, isFunc_graph α G⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the value of the graph of `G` over `α` at a member
`a` of `α` is `G a`. -/
private theorem app_graph {α : ZFSet.{u}} (G : ZFSet.{u} → ZFSet.{u}) {a : ZFSet.{u}} (ha : a ∈ α) :
    ZFSet.app (ZFSet.graph α G) a = G a :=
  ZFSet.app_eq_of_pair_mem (isFunc_graph α G) (ZFSet.mem_graph.2 ⟨a, ha, rfl⟩)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of any class function over the empty set is
empty. -/
private theorem graph_empty (G : ZFSet.{u} → ZFSet.{u}) : ZFSet.graph ∅ G = ∅ := by
  ext p
  simp [ZFSet.mem_graph]

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the image of `α` under the graph of `G` over `α` is
the set of values `G a` with `a ∈ α`. -/
private theorem mem_funImage_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) {y : ZFSet.{u}} :
    y ∈ ZFSet.funImage (ZFSet.graph α G) α ↔ ∃ a ∈ α, G a = y := by
  rw [ZFSet.mem_funImage]
  constructor
  · rintro ⟨a, -, hp⟩
    obtain ⟨b, hb, hpb⟩ := ZFSet.mem_graph.1 hp
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 hpb
    subst h1
    exact ⟨a, hb, h2.symm⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, ZFSet.mem_graph.2 ⟨a, ha, rfl⟩⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the union of the image of `α` under the stage
function is the stage `V_α`, when `α` is a limit ordinal. -/
private theorem sUnion_funImage_graph {α : ZFSet.{u}} (hlim : IsLimitOrdinal α) :
    ZFSet.sUnion (ZFSet.funImage (ZFSet.graph α vLevel) α) = vLevel α := by
  rw [vLevel_of_isLimitOrdinal hlim]
  ext z
  rw [ZFSet.mem_sUnion, ZFSet.mem_iUnion]
  constructor
  · rintro ⟨w, hw, hz⟩
    obtain ⟨a, ha, rfl⟩ := (mem_funImage_graph α vLevel).1 hw
    exact ⟨⟨a, ha⟩, hz⟩
  · rintro ⟨β, hz⟩
    exact ⟨vLevel β.1, (mem_funImage_graph α vLevel).2 ⟨β.1, β.2, rfl⟩, hz⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: a set is a member of its successor. -/
private theorem self_mem_succ (β : ZFSet.{u}) : β ∈ ZFSet.succ β := by
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.mem_insert_iff.2 (Or.inl rfl)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the union of the successor of an ordinal `β` is `β`. -/
private theorem sUnion_succ_of_isOrdinal {β : ZFSet.{u}} (hβ : β.IsOrdinal) :
    ZFSet.sUnion (ZFSet.succ β) = β := by
  ext z
  rw [ZFSet.mem_sUnion, ZFSet.succ_eq_insert]
  constructor
  · rintro ⟨w, hw, hz⟩
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw'
    · exact hz
    · exact hβ.isTransitive.mem_trans hz hw'
  · intro hz
    exact ⟨β, ZFSet.mem_insert_iff.2 (Or.inl rfl), hz⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the stage function satisfies the recursion of the
cumulative hierarchy at every ordinal: `V_α = F(V|α)`. -/
private theorem vLevel_recursion (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    vLevel α = cumulativeStep (ZFSet.graph α vLevel) := by
  have hdom : ZFSet.dom (ZFSet.graph α vLevel) = α := dom_graph α vLevel
  unfold cumulativeStep stepFun
  rw [ite_eq_right (not_not.2 (isFunction_graph α vLevel)), hdom]
  by_cases hα0 : α = ∅
  · subst hα0
    rw [graph_empty, ite_eq_left rfl, vLevel_zero]
  · have hne : ZFSet.graph α vLevel ≠ ∅ := by
      intro h
      apply hα0
      calc α = ZFSet.dom (ZFSet.graph α vLevel) := hdom.symm
        _ = ZFSet.dom ∅ := by rw [h]
        _ = ∅ := by
          ext z
          simp [ZFSet.mem_dom_iff]
    rw [ite_eq_right hne]
    by_cases hsuc : IsSuccessorOrdinal α
    · obtain ⟨_, β, hβ, rfl⟩ := hsuc
      rw [sUnion_succ_of_isOrdinal hβ, ite_eq_left ⟨rfl, hβ⟩, app_graph vLevel (self_mem_succ β),
        vLevel_succ]
    · have hlim : IsLimitOrdinal α := ⟨hα, hsuc⟩
      have hnot : ¬ (α = ZFSet.succ (ZFSet.sUnion α) ∧ (ZFSet.sUnion α).IsOrdinal) :=
        fun h => hsuc ⟨hα, ZFSet.sUnion α, h.2, h.1⟩
      rw [ite_eq_right hnot, ite_eq_left ⟨hlim, hα0⟩, sUnion_funImage_graph hlim]

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: two class functions satisfying the recursion at the
ordinals agree at every ordinal. This is uniqueness by `∈`-induction on ordinals. -/
private theorem recursion_unique {G G' : ZFSet.{u} → ZFSet.{u}}
    (hG : ∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G))
    (hG' : ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = cumulativeStep (ZFSet.graph α G')) :
    ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = G α := by
  intro α
  refine ZFSet.mem_wf.induction (C := fun α : ZFSet.{u} => α.IsOrdinal → G' α = G α) α ?_
  intro α ih hα
  rw [hG' α hα, hG α hα]
  congr 1
  ext p
  rw [ZFSet.mem_graph, ZFSet.mem_graph]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, by rw [ih a ha (hα.mem ha)]⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, by rw [ih a ha (hα.mem ha)]⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. There is a class function `G` on the ordinals satisfying
the recursion `G α = F (G|α)` with `F` the cumulative hierarchy step, and any class function with the same
recursion agrees with `G` on the ordinals. -/
theorem cumulative_recursion_exists_unique :
    ∃ G : ZFSet.{u} → ZFSet.{u},
      (∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G)) ∧
        ∀ G' : ZFSet.{u} → ZFSet.{u},
          (∀ α : ZFSet.{u}, α.IsOrdinal → G' α = cumulativeStep (ZFSet.graph α G')) →
            ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = G α := by
  refine ⟨transfiniteRec cumulativeStep, fun α _ => transfiniteRec_eq cumulativeStep α, ?_⟩
  intro G' hG'
  exact recursion_unique (G := transfiniteRec cumulativeStep)
    (fun α _ => transfiniteRec_eq cumulativeStep α) hG'

/-- Halbeisen 3.S.v_alpha_set_by_recursion. Every class function `G` satisfying the recursion
`G α = F (G|α)` at the ordinals sends each ordinal `α` to the stage `V_α`. -/
theorem recursion_value_eq_vLevel (G : ZFSet.{u} → ZFSet.{u})
    (hG : ∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G))
    (α : ZFSet.{u}) (hα : α.IsOrdinal) : G α = vLevel α :=
  (recursion_unique (G' := vLevel) hG (fun β hβ => vLevel_recursion β hβ) α hα).symm

/-- Halbeisen 3.S.v_alpha_set_by_recursion. For each ordinal `α`, the stage `V_α` is a set: the class of
its members is the coercion of a set. -/
theorem vLevel_isSetClass (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    IsSetClass.{u} {x : ZFSet.{u} | x ∈ vLevel α} := by
  have _ := hα
  exact ⟨vLevel α, by ext x; simp⟩

end Halbeisen
