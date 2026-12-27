/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Diagram
public import TopologyByExample.Forcing.Cichon.Diagram.Labels

/-!
# Finite diagrams with prescribed values and exact inclusions

Make one choice of real name for each position in the diagram.
The forcing at every other position can recover that real exactly
when it is above the original position. Thus even repetitions of an
identical tuple of cardinals can be kept incomparable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open Labelled

variable {I : Type} [PartialOrder I]

/-- A diagram with a witness for every missing inclusion. -/
structure Marked (p : I → Targets.{u} 4) (F : I → CompleteSubalgebra B)
    (z : ∀ i, RealName (F i)) : Prop where
  /-- Larger positions retain the previous names. -/
  mono : Monotone F
  /-- The unlabelled cardinal data. -/
  realizes : ∀ i, Realization (F i) (p i)
  /-- The marker from i differs from every real name at j if i is not below j. -/
  outside : ∀ i j, ¬ i ≤ j → ∀ y : RealName (F j),
    realEq (mapReal (F i).incl (z i)) (mapReal (F j).incl y) = ⊥

variable {p : I → Targets.{u} 4} {F : I → CompleteSubalgebra B} {z : ∀ i, RealName (F i)}

theorem Marked.le_iff [Nontrivial B] (h : Marked p F z) (i j : I) : F i ≤ F j ↔ i ≤ j := by
  refine ⟨fun hle => ?_, fun hij => h.mono hij⟩
  by_contra hij
  obtain ⟨y, hy⟩ := (le_iff_names _ _).mp hle (Set.mem_range_self (z i))
  have he := h.outside i j hij y
  rw [hy, realEq_refl] at he
  exact top_ne_bot he

/-- The order embedding of complete subalgebras underlying the diagram. -/
def Marked.embedding [Nontrivial B] (h : Marked p F z) : I ↪o CompleteSubalgebra B where
  toFun := F
  inj' i j he := le_antisymm ((h.le_iff i j).mp he.le) ((h.le_iff j i).mp he.ge)
  map_rel_iff' := h.le_iff _ _

variable [Fintype I] {D : Type u} {κ : Cardinal.{u}}

/-- Make all choices simultaneously, retaining any preassigned small
collection of names at each position. -/
theorem Universal.marked (h : Universal B κ) (hc : BooleanCCC B) (hk : ℵ₀ ≤ κ)
    (ha : Avoidance.supply κ (Fintype.card I) ≤ #D) (x : D → RealName B)
    (hx : Pairwise fun i j => realEq (x i) (x j) = ⊥)
    (hp : ∀ i, (p i).c ≤ κ) (hm : Monotone fun i => (p i).c)
    (s : I → Set (RealName B)) (hs : ∀ i, #(s i) ≤ (p i).c) :
    ∃ (F : I → CompleteSubalgebra B) (z : ∀ i, RealName (F i)), Marked p F z ∧
      ∀ i, s i ⊆ Set.range (mapReal (F i).incl) := by
  classical
  let q (a : Labelled I D) := p a.index
  let r (a : Labelled I D) := x (a.label ⟨a.index, le_rfl⟩)
  let t (a : Labelled I D) := {r a} ∪ s a.index
  have ht (a : Labelled I D) : #(t a) ≤ (q a).c :=
    Size.union (q a).c_uncountable.le
      (by rw [mk_singleton]; exact one_lt_aleph0.le.trans (q a).c_uncountable.le)
      (hs a.index)
  obtain ⟨G, hmG, hG⟩ := h.diagram q (fun a => hp a.index)
    (fun a b hab => hm (strictMono_index.monotone hab)) (fun a => Cardinal.lift_le.mpr
      ((lt_aleph0_of_finite _).le.trans (q a).c_uncountable.le)) t ht
  obtain ⟨l, hl⟩ := Avoidance.choose hk ha (forbidden x G)
    (forbidden_bound G hc hx hk fun a => (hG a).1.size.trans (hp _))
    (forbidden_independent G x)
  let F := G ∘ atIndex l
  have hF (i : I) : x (l i) ∈ Set.range (mapReal (F i).incl) :=
    (hG (atIndex l i)).2 (Or.inl rfl)
  choose z hz using hF
  refine ⟨F, z, ⟨hmG.comp (monotone_atIndex l), fun i => (hG (atIndex l i)).1,
    fun i j hij y => ?_⟩, fun i _ hy => (hG (atIndex l i)).2 (Or.inr hy)⟩
  rw [hz]
  exact label_outside G hl i j hij y

/-- Every finite partial order of targets with nondecreasing continuum is
realized by exactly that pattern of inclusions under one ccc algebra.
At each vertex one real witnesses all missing inclusions out of it. -/
theorem finite_diagram {J : Type} [PartialOrder J] [Finite J] (q : J → Targets.{u} 4)
    (hm : Monotone fun i => (q i).c) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧
        ∃ (F : J → CompleteSubalgebra B) (z : ∀ i, RealName (F i)), Marked q F z := by
  let _ := Fintype.ofFinite J
  obtain ⟨ρ, hρ⟩ := (Set.finite_range (fun i => (q i).c)).bddAbove
  let κ := max ℵ₀ ρ
  let D := (Avoidance.supply κ (Fintype.card J)).ord.ToType
  obtain ⟨B, _, hB, hc, hu, x, hx⟩ := universal_with_reals κ D
  have hp (i : J) : (q i).c ≤ κ := (hρ (Set.mem_range_self i)).trans (le_max_right _ _)
  obtain ⟨F, z, h, -⟩ := hu.marked hc (le_max_left _ _) (mk_ord_toType _).ge x hx
    hp hm (fun _ => ∅) (by simp)
  exact ⟨B, inferInstance, hB, hc, F, z, h⟩

end Cichon

end TopologyByExample.Forcing
