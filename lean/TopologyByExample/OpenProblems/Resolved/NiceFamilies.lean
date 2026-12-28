/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.SetTheory.Ordinal.Family
import Mathlib.Order.OrderIsoNat

/-!
# Families of sets which decide everything

A family of nonempty subsets of a set `X` is called nice if two members which meet have a common
refinement in the family, if every member can be refined so that it is contained in a given subset
of `X` or disjoint from it, and if every function from `X` to the natural numbers is constant on a
refinement of a given member. An example is given by the nonempty open sets of a Baire space in
which every set with empty interior is nowhere dense.

The sets which contain no member of the family form an ideal, and the generic ultrapowers for this
ideal are well founded. We express this without any reference to generic filters: the functions
from `X` to a well-ordered set have ranks, which are functions from `X` to the ordinals that are
constant on members of the family below any given member, and outside a set of the ideal a smaller
value of a function belongs to a smaller value of its rank.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

universe u v w

namespace TopologyByExample.OpenProblems.Resolved.NiceFamilies

variable {X : Type u} {α : Type v} {β : Type w}

/-- A family of nonempty sets which decides every set and every function to the natural numbers. -/
structure Nice (τ : Set (Set X)) : Prop where
  /-- The family is not empty. -/
  nonempty : τ.Nonempty
  /-- The members are not empty. -/
  nonempty_of_mem : ∀ U ∈ τ, U.Nonempty
  /-- Two members which meet have a common refinement. -/
  inter : ∀ U ∈ τ, ∀ V ∈ τ, (U ∩ V).Nonempty → ∃ W ∈ τ, W ⊆ U ∩ V
  /-- Every set is decided below every member. -/
  decide : ∀ A : Set X, ∀ U ∈ τ, ∃ V ∈ τ, V ⊆ U ∧ (V ⊆ A ∨ V ⊆ Aᶜ)
  /-- Every function to the natural numbers is constant somewhere below every member. -/
  nat : ∀ g : X → ℕ, ∀ U ∈ τ, ∃ V ∈ τ, V ⊆ U ∧ ∃ n, ∀ y ∈ V, g y = n

/-- A null set contains no member of the family. -/
@[expose] def Null (τ : Set (Set X)) (N : Set X) : Prop := ∀ V ∈ τ, ¬ V ⊆ N

/-- A local function is constant somewhere below every member of the family. -/
@[expose] def Local (τ : Set (Set X)) (g : X → α) : Prop :=
  ∀ U ∈ τ, ∃ V ∈ τ, V ⊆ U ∧ ∃ a, ∀ y ∈ V, g y = a

variable {τ : Set (Set X)}

theorem Local.comp {g : X → α} (h : Local τ g) (F : α → β) : Local τ fun y => F (g y) := by
  intro U hU
  obtain ⟨V, hV, hVU, a, ha⟩ := h U hU
  exact ⟨V, hV, hVU, F a, fun y hy => congrArg F (ha y hy)⟩

theorem Local.prod {f : X → α} {g : X → β} (hf : Local τ f) (hg : Local τ g) :
    Local τ fun y => (f y, g y) := by
  intro U hU
  obtain ⟨V, hV, hVU, a, ha⟩ := hf U hU
  obtain ⟨W, hW, hWV, b, hb⟩ := hg V hV
  exact ⟨W, hW, hWV.trans hVU, (a, b), fun y hy => Prod.ext (ha y (hWV hy)) (hb y hy)⟩

theorem local_const (a : α) : Local τ fun _ => a :=
  fun U hU => ⟨U, hU, subset_rfl, a, fun _ _ => rfl⟩

theorem local_list {l : List (X → α)} (h : ∀ g ∈ l, Local τ g) :
    Local τ fun y => l.map fun g => g y := by
  induction l with
  | nil => exact local_const _
  | cons g l ih =>
    exact ((h g List.mem_cons_self).prod (ih fun g' hg' => h g' (List.mem_cons_of_mem _ hg'))).comp
      fun p => p.1 :: p.2

open Classical in
/-- The function `g` where it is constant on a member of the family, and `d` elsewhere. -/
@[expose] noncomputable def localize (τ : Set (Set X)) (d : α) (g : X → α) : X → α := fun y =>
  if ∃ V ∈ τ, y ∈ V ∧ ∃ a, ∀ z ∈ V, g z = a then g y else d

theorem localize_eq {d : α} {g : X → α} {V : Set X} (hV : V ∈ τ) {a : α} (ha : ∀ z ∈ V, g z = a)
    {y : X} (hy : y ∈ V) : localize τ d g y = g y :=
  ite_eq_left ⟨V, hV, hy, a, ha⟩

theorem Nice.local_localize (h : Nice τ) (d : α) (g : X → α) : Local τ (localize τ d g) := by
  intro U hU
  by_cases h1 : ∃ V ∈ τ, V ⊆ U ∧ ∃ a, ∀ z ∈ V, g z = a
  · obtain ⟨V, hV, hVU, a, ha⟩ := h1
    exact ⟨V, hV, hVU, a, fun y hy => (localize_eq hV ha hy).trans (ha y hy)⟩
  · refine ⟨U, hU, subset_rfl, d, fun y hy => ite_eq_right ?_⟩
    rintro ⟨V, hV, hyV, a, ha⟩
    obtain ⟨W, hW, hWUV⟩ := h.inter U hU V hV ⟨y, hy, hyV⟩
    exact h1 ⟨W, hW, hWUV.trans inter_subset_left, a, fun z hz => ha z (hWUV hz).2⟩

theorem Null.mono {M N : Set X} (h : Null τ N) (hMN : M ⊆ N) : Null τ M :=
  fun V hV hVM => h V hV (hVM.trans hMN)

theorem Nice.exists_disjoint (h : Nice τ) {N : Set X} (hN : Null τ N) {U : Set X} (hU : U ∈ τ) :
    ∃ V ∈ τ, V ⊆ U ∧ ∀ y ∈ V, y ∉ N := by
  obtain ⟨V, hV, hVU, h1 | h1⟩ := h.decide N U hU
  · exact (hN V hV h1).elim
  · exact ⟨V, hV, hVU, h1⟩

/-- The null sets form a countably complete ideal. -/
theorem Nice.null_iUnion {ι : Type*} [Countable ι] (h : Nice τ) {N : ι → Set X}
    (hN : ∀ i, Null τ (N i)) : Null τ (⋃ i, N i) := by
  classical
  intro U hU hUN
  obtain ⟨e, he⟩ := exists_injective_nat ι
  have h1 (y : X) : ∃ n, y ∈ U → ∃ i, e i = n ∧ y ∈ N i := by
    by_cases hy : y ∈ U
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUN hy)
      exact ⟨e i, fun _ => ⟨i, rfl, hi⟩⟩
    · exact ⟨0, fun h => absurd h hy⟩
  choose g hg using h1
  obtain ⟨V, hV, hVU, n, hn⟩ := h.nat g U hU
  obtain ⟨y₀, hy₀⟩ := h.nonempty_of_mem V hV
  obtain ⟨i, hi, -⟩ := hg y₀ (hVU hy₀)
  refine hN i V hV fun y hy => ?_
  obtain ⟨j, hj, hj'⟩ := hg y (hVU hy)
  rwa [he (hj.trans ((hn y hy).trans ((hn y₀ hy₀).symm.trans hi.symm)))] at hj'

/-- The members below a given one form a nice family. -/
theorem Nice.below (h : Nice τ) {U : Set X} (hU : U ∈ τ) : Nice {V ∈ τ | V ⊆ U} where
  nonempty := ⟨U, hU, subset_rfl⟩
  nonempty_of_mem V hV := h.nonempty_of_mem V hV.1
  inter V hV W hW hVW := by
    obtain ⟨Z, hZ, hZ'⟩ := h.inter V hV.1 W hW.1 hVW
    exact ⟨Z, ⟨hZ, (hZ'.trans inter_subset_left).trans hV.2⟩, hZ'⟩
  decide A V hV := by
    obtain ⟨Z, hZ, hZV, hZA⟩ := h.decide A V hV.1
    exact ⟨Z, ⟨hZ, hZV.trans hV.2⟩, hZV, hZA⟩
  nat g V hV := by
    obtain ⟨Z, hZ, hZV, hZg⟩ := h.nat g V hV.1
    exact ⟨Z, ⟨hZ, hZV.trans hV.2⟩, hZV, hZg⟩

section Rank

variable {Y Λ : Type u} [LinearOrder Λ] {σ : Set (Set Y)}

/-- The set `V` forces that the function `f` has rank at most `ξ`. -/
private def Forces (σ : Set (Set Y)) (ξ : Ordinal.{u}) (f : Y → Λ) (V : Set Y) : Prop :=
  ∀ g : Y → Λ, ∀ V' ∈ σ, V' ⊆ V → (∀ y ∈ V', g y < f y) →
    ∃ η, ∃ _ : η < ξ, ∃ W ∈ σ, W ⊆ V' ∧ Forces σ η g W
termination_by ξ

private theorem Forces.mono {ξ : Ordinal.{u}} {f : Y → Λ} {V W : Set Y} (h : Forces σ ξ f V)
    (hW : W ⊆ V) : Forces σ ξ f W := by
  rw [Forces] at h ⊢
  exact fun g V' hV' hV'W => h g V' hV' (hV'W.trans hW)

private def Unranked (σ : Set (Set Y)) (f : Y → Λ) (U : Set Y) : Prop :=
  ∀ V ∈ σ, V ⊆ U → ∀ ξ, ¬ Forces σ ξ f V

/-- A function without rank has a smaller one without rank. -/
private theorem exists_smaller {f : Y → Λ} {U : Set Y} (hU : U ∈ σ) (hf : Unranked σ f U) :
    ∃ g : Y → Λ, ∃ V ∈ σ, V ⊆ U ∧ (∀ y ∈ V, g y < f y) ∧ Unranked σ g V := by
  classical
  by_contra! h1
  let ρ (p : (Y → Λ) × Set Y) : Ordinal.{u} :=
    if h : ∃ ξ, Forces σ ξ p.1 p.2 then h.choose else 0
  obtain ⟨Θ, hΘ⟩ := Ordinal.bddAbove_of_small (s := range ρ)
  refine hf U hU subset_rfl (Order.succ Θ) ?_
  rw [Forces]
  intro g V hV hVU hgf
  have h2 := h1 g V hV hVU hgf
  simp only [Unranked, not_forall, not_not] at h2
  obtain ⟨W, hW, hWV, ξ, hξ⟩ := h2
  have h3 : ∃ ξ, Forces σ ξ g W := ⟨ξ, hξ⟩
  refine ⟨ρ (g, W), Order.lt_succ_of_le (hΘ (mem_range_self _)), W, hW, hWV, ?_⟩
  simp only [ρ, dite_eq_left h3]
  exact h3.choose_spec

private theorem exists_smaller' (h : Nice σ) {f : Y → Λ} {U : Set Y} (hf : Unranked σ f U) :
    ∃ g : Y → Λ, Null σ {y ∈ U | ¬ g y < f y} ∧ Unranked σ g U := by
  classical
  let 𝒮 : Set (Set (Set Y)) := {𝒱 | (∀ V ∈ 𝒱, V ∈ σ ∧ V ⊆ U ∧ ∃ g : Y → Λ,
    (∀ y ∈ V, g y < f y) ∧ Unranked σ g V) ∧ 𝒱.PairwiseDisjoint id}
  obtain ⟨𝒱, h𝒱⟩ := zorn_subset 𝒮 fun c hc hc' => by
    refine ⟨⋃₀ c, ⟨fun V hV => ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · obtain ⟨s, hs, hV⟩ := mem_sUnion.mp hV
      exact (hc hs).1 V hV
    · exact (pairwiseDisjoint_sUnion hc'.directedOn).mpr fun s hs => (hc hs).2
  have hex (V : Set Y) : ∃ g : Y → Λ, V ∈ 𝒱 → (∀ y ∈ V, g y < f y) ∧ Unranked σ g V := by
    by_cases hV : V ∈ 𝒱
    · obtain ⟨g, hg⟩ := (h𝒱.prop.1 V hV).2.2
      exact ⟨g, fun _ => hg⟩
    · exact ⟨f, fun h => absurd h hV⟩
  choose G hG using hex
  let g (y : Y) : Λ := if H : ∃ V ∈ 𝒱, y ∈ V then G H.choose y else f y
  have hg {V : Set Y} (hV : V ∈ 𝒱) {y : Y} (hy : y ∈ V) : g y = G V y := by
    have H : ∃ V ∈ 𝒱, y ∈ V := ⟨V, hV, hy⟩
    simp only [g, dite_eq_left H]
    rw [h𝒱.prop.2.elim H.choose_spec.1 hV (not_disjoint_iff.mpr ⟨y, H.choose_spec.2, hy⟩)]
  have hmeet {V : Set Y} (hV : V ∈ σ) (hVU : V ⊆ U) : ∃ O ∈ 𝒱, (V ∩ O).Nonempty := by
    by_contra! h1
    obtain ⟨g', W, hW, hWV, hW1, hW2⟩ := exists_smaller hV fun Z hZ hZV => hf Z hZ (hZV.trans hVU)
    have h2 : insert W 𝒱 ∈ 𝒮 := by
      refine ⟨?_, h𝒱.prop.2.insert fun O hO _ => ?_⟩
      · rintro Z (rfl | hZ)
        · exact ⟨hW, hWV.trans hVU, g', hW1, hW2⟩
        · exact h𝒱.prop.1 Z hZ
      · exact disjoint_iff_inter_eq_empty.mpr (subset_empty_iff.mp
          ((inter_subset_inter_left O hWV).trans (h1 O hO).subset))
    have h3 : W ∈ 𝒱 := h𝒱.le_of_ge h2 (subset_insert _ _) (mem_insert _ _)
    obtain ⟨y, hy⟩ := h.nonempty_of_mem W hW
    exact eq_empty_iff_forall_notMem.mp (h1 W h3) y ⟨hWV hy, hy⟩
  refine ⟨g, fun V hV hVN => ?_, fun V hV hVU ξ hξ => ?_⟩
  · obtain ⟨O, hO, y, hyV, hyO⟩ := hmeet hV fun y hy => (hVN hy).1
    refine (hVN hyV).2 ?_
    rw [hg hO hyO]
    exact (hG O hO).1 y hyO
  · obtain ⟨O, hO, hVO⟩ := hmeet hV hVU
    obtain ⟨W, hW, hWVO⟩ := h.inter V hV O (h𝒱.prop.1 O hO).1 hVO
    refine (hG O hO).2 W hW (hWVO.trans inter_subset_right) ξ ?_
    have h1 := hξ.mono (hWVO.trans inter_subset_left)
    rw [Forces] at h1 ⊢
    refine fun g' V' hV' hV'W hlt => h1 g' V' hV' hV'W fun y hy => ?_
    rw [hg hO (hWVO (hV'W hy)).2]
    exact hlt y hy

private theorem not_unranked [WellFoundedLT Λ] (h : Nice σ) {f : Y → Λ} {U : Set Y} (hU : U ∈ σ) :
    ¬ Unranked σ f U := by
  intro hf
  choose G hG1 hG2 using fun f : {f : Y → Λ // Unranked σ f U} => exists_smaller' h f.property
  let g : ℕ → {f : Y → Λ // Unranked σ f U} := Nat.rec ⟨f, hf⟩ fun _ p => ⟨G p, hG2 p⟩
  have h1 := h.null_iUnion fun n => hG1 (g n)
  obtain ⟨y, hy, hy'⟩ := not_subset.mp (h1 U hU)
  have h2 (n : ℕ) : (g (n + 1)).val y < (g n).val y := by
    by_contra h3
    exact hy' (mem_iUnion.mpr ⟨n, hy, h3⟩)
  exact not_strictAnti_of_wellFoundedLT (fun n => (g n).val y) (strictAnti_nat_of_succ_lt h2)

/-- Functions to a well-ordered set have local ranks. -/
theorem exists_rank (h : Nice σ) (Λ : Type u) [LinearOrder Λ] [WellFoundedLT Λ] :
    ∃ (Θ : Ordinal.{u}) (R : (Y → Λ) → Y → Ordinal.{u}), (∀ f y, R f y < Θ) ∧
      (∀ f, Local σ (R f)) ∧ ∀ f g, Null σ {y | g y < f y ∧ ¬ R g y < R f y} := by
  let R (f : Y → Λ) (y : Y) : Ordinal.{u} := sInf {ξ | ∃ V ∈ σ, y ∈ V ∧ Forces σ ξ f V}
  have hR {f : Y → Λ} {y : Y} {V : Set Y} {ξ : Ordinal.{u}} (hV : V ∈ σ) (hy : y ∈ V)
      (hξ : Forces σ ξ f V) : R f y ≤ ξ := csInf_le' ⟨V, hV, hy, hξ⟩
  have key (f : Y → Λ) (U : Set Y) (hU : U ∈ σ) :
      ∃ V ∈ σ, V ⊆ U ∧ ∃ ξ, Forces σ ξ f V ∧ ∀ y ∈ V, R f y = ξ := by
    have h1 := not_unranked h hU (f := f)
    simp only [Unranked, not_forall, not_not] at h1
    let S : Set Ordinal.{u} := {ξ | ∃ V ∈ σ, V ⊆ U ∧ Forces σ ξ f V}
    have hS : S.Nonempty := by
      obtain ⟨V, hV, hVU, ξ, hξ⟩ := h1
      exact ⟨ξ, V, hV, hVU, hξ⟩
    obtain ⟨V, hV, hVU, hξ⟩ := csInf_mem hS
    refine ⟨V, hV, hVU, _, hξ, fun y hy => (hR hV hy hξ).antisymm ?_⟩
    obtain ⟨W, hW, hyW, hη⟩ := csInf_mem (s := {ξ | ∃ V ∈ σ, y ∈ V ∧ Forces σ ξ f V})
      ⟨_, V, hV, hy, hξ⟩
    obtain ⟨Z, hZ, hZ'⟩ := h.inter V hV W hW ⟨y, hy, hyW⟩
    exact csInf_le' ⟨Z, hZ, (hZ'.trans inter_subset_left).trans hVU,
      hη.mono (hZ'.trans inter_subset_right)⟩
  obtain ⟨Θ, hΘ⟩ := Ordinal.bddAbove_of_small (s := range fun p : (Y → Λ) × Y => R p.1 p.2)
  refine ⟨Order.succ Θ, R, fun f y => Order.lt_succ_of_le (hΘ ⟨(f, y), rfl⟩), fun f U hU => ?_,
    fun f g U hU hUN => ?_⟩
  · obtain ⟨V, hV, hVU, ξ, -, hξ⟩ := key f U hU
    exact ⟨V, hV, hVU, ξ, hξ⟩
  · obtain ⟨V, hV, hVU, ξ, hξ, hξ'⟩ := key f U hU
    rw [Forces] at hξ
    obtain ⟨η, hη, W, hW, hWV, hηW⟩ := hξ g V hV subset_rfl fun y hy => (hUN (hVU hy)).1
    obtain ⟨y, hy⟩ := h.nonempty_of_mem W hW
    refine (hUN (hVU (hWV hy))).2 ?_
    rw [hξ' y (hWV hy)]
    exact (hR hW hy hηW).trans_lt hη

end Rank

/-- Every countable set is contained in a countable set which is closed under countably many
operations. -/
theorem exists_countable_closure {ι : Type*} [Countable ι] {S : Set α} (hS : S.Countable)
    (F : ι → List α → α) : ∃ G : Set α, S ⊆ G ∧ G.Countable ∧
      ∀ i, ∀ l : List α, (∀ g ∈ l, g ∈ G) → F i l ∈ G := by
  let step (A : Set α) : Set α := A ∪ ⋃ i, F i '' {l | ∀ g ∈ l, g ∈ A}
  have hstep {A : Set α} (hA : A.Countable) : (step A).Countable := by
    refine hA.union (countable_iUnion fun i => Countable.image ?_ _)
    have := hA.to_subtype
    refine (countable_range fun l : List A => l.map Subtype.val).mono fun l hl => ?_
    exact ⟨l.attachWith _ hl, List.attachWith_map_subtype_val _⟩
  let A (n : ℕ) : Set α := step^[n] S
  have hA (n : ℕ) : A (n + 1) = step (A n) := Function.iterate_succ_apply' step n S
  have hmono : Monotone A := monotone_nat_of_le_succ fun n => by
    rw [hA]
    exact subset_union_left
  refine ⟨⋃ n, A n, subset_iUnion A 0, countable_iUnion fun n => ?_, fun i l hl => ?_⟩
  · induction n with
    | zero => exact hS
    | succ n ih =>
      rw [hA]
      exact hstep ih
  · have h1 : ∃ n, ∀ g ∈ l, g ∈ A n := by
      clear hstep
      induction l with
      | nil => exact ⟨0, by simp⟩
      | cons g l ih =>
        obtain ⟨n, hn⟩ := ih fun g' hg' => hl g' (List.mem_cons_of_mem _ hg')
        obtain ⟨m, hm⟩ := mem_iUnion.mp (hl g List.mem_cons_self)
        refine ⟨max m n, fun g' hg' => ?_⟩
        rcases List.mem_cons.mp hg' with rfl | hg'
        · exact hmono (le_max_left m n) hm
        · exact hmono (le_max_right m n) (hn g' hg')
    obtain ⟨n, hn⟩ := h1
    refine mem_iUnion.mpr ⟨n + 1, ?_⟩
    rw [hA]
    exact .inr (mem_iUnion.mpr ⟨i, l, hn, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.NiceFamilies
