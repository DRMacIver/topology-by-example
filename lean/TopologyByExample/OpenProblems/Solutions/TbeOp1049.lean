/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Tactic.DeriveFintype

/-!
# TBE-OP-1049: linearly many pairwise complementary `T₀` topologies on a finite set

We prove `proved : PearlNewClassicWatsonLinearLowerBoundFiniteT0`, a positive answer to Watson's
Problem 2 in the New Classic Problems section of Pearl's *Topology Proceedings* problem list
(p. 103): with `ε = 1 / 20`, every `n`-element set with `n ≥ 2` carries at least `ε · n` pairwise
complementary `T₀` topologies (two topologies are complementary when their join is discrete and
their meet is indiscrete).

For `n ≥ 10` put `k = ⌊n / 10⌋` and use the points `a(j, s)`, `b(j, s)` (`j < k`) and `c(t, s)`
(`t < 3k`), `s ∈ Bool`, plus `n - 10k` filler points. For each `i < k` the `i`-th topology is the
Alexandrov topology (upper sets) of a partial order with two strands, each with a least point
(`a(i, s)`), a greatest point (`b(i, 1 - s)`) and three middle levels whose comparabilities are
governed by the keys `i + 2 * j` and `j + 2 * i`. A case analysis (`exclusive`) shows that every
strict comparison occurs in at most one of the orders, so the join of two of the topologies is
discrete; the paths `b(i, s) → c(j + 2i, s) → a(j, s) → a(i, s)` show that a nonempty set open in
two of them is everything, so their meet is indiscrete. For `2 ≤ n < 10` a single discrete
topology suffices.

For sufficiently large sizes, Brown and Watson, *Mutually complementary partial orders*,
Discrete Math. 113 (1993), 27–39, give a lower bound of order n/log n and an upper
bound of 0.486n.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1049

private inductive Point (k r : ℕ) where
  | a (j : Fin k) (s : Bool)
  | b (j : Fin k) (s : Bool)
  | c (j : Fin (3 * k)) (s : Bool)
  | extra (j : Fin r)
  deriving DecidableEq, Fintype

private def strand {k r} (i : Fin k) : Point k r → Bool
  | .a _ s => s
  | .b j s => if i = j then !s else s
  | .c _ s => s
  | .extra _ => false

private def level {k r} (i : Fin k) : Point k r → ℕ
  | .a j _ => if i = j then 0 else 3
  | .b j _ => if i = j then 4 else 1
  | .c .. | .extra .. => 2

private def key {k r} (i : Fin k) : Point k r → Option ℕ
  | .a j _ => some (j.val + 2 * i.val)
  | .b j _ => some (i.val + 2 * j.val)
  | .c j _ => some j.val
  | .extra _ => none

private def Step {k r} (i : Fin k) (x y : Point k r) : Prop :=
  strand i x = strand i y ∧ level i x < level i y ∧
    (level i x = 0 ∨ level i y = 4 ∨ key i x = key i y)

private def Rel {k r} (i : Fin k) (x y : Point k r) : Prop := x = y ∨ Step i x y

private theorem level_le {k r} (i : Fin k) (x : Point k r) : level i x ≤ 4 := by
  cases x <;> simp only [level] <;> (try split) <;> decide

private theorem rel_trans {k r} {i : Fin k} {x y z : Point k r} :
    Rel i x y → Rel i y z → Rel i x z := by
  rintro (rfl | ⟨h₁, h₂, h₃⟩) (rfl | ⟨h₄, h₅, h₆⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨h₄, h₅, h₆⟩
  · exact Or.inr ⟨h₁, h₂, h₃⟩
  refine Or.inr ⟨h₁.trans h₄, h₂.trans h₅, ?_⟩
  have := level_le i z
  grind

private theorem exclusive {k r} {i j : Fin k} (hij : i ≠ j) (x y : Point k r) :
    Step i x y → Step j x y → False := by
  have hne : i.val ≠ j.val := fun e => hij (Fin.ext e)
  cases x <;> cases y <;>
    simp only [Step, strand, level, key, Option.some.injEq] <;>
    (try split_ifs) <;> grind

private theorem from_bottom {k r} (i : Fin k) (x : Point k r) :
    Rel i (.a i (strand i x)) x := by
  cases x with
  | a j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | b j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | c j s => simp [Rel, Step, strand, level]
  | extra j => simp [Rel, Step, strand, level]

private theorem to_top {k r} (i : Fin k) (x : Point k r) :
    Rel i x (.b i (!(strand i x))) := by
  cases x with
  | a j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | b j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | c j s => simp [Rel, Step, strand, level]
  | extra j => simp [Rel, Step, strand, level]

private def bridge {k} (i j : Fin k) : Fin (3 * k) := ⟨i.val + 2 * j.val, by omega⟩

private theorem top_to_bridge {k r} {i j : Fin k} (hij : i ≠ j) (s : Bool) :
    Rel j (.b i s : Point k r) (.c (bridge j i) s) := by
  simp [Rel, Step, strand, level, key, bridge, Ne.symm hij]

private theorem bridge_to_bottom {k r} {i j : Fin k} (hij : i ≠ j) (s : Bool) :
    Rel i (.c (bridge j i) s : Point k r) (.a j s) := by
  simp [Rel, Step, strand, level, key, bridge, hij]

private theorem all_of_both {k r} {i j : Fin k} (hij : i ≠ j) (U : Set (Point k r))
    (hi : ∀ x ∈ U, ∀ y, Rel i x y → y ∈ U) (hj : ∀ x ∈ U, ∀ y, Rel j x y → y ∈ U)
    (hne : U.Nonempty) : U = univ := by
  obtain ⟨x, hx⟩ := hne
  have cross (s : Bool) (ht : Point.b i s ∈ U) : Point.a i s ∈ U := by
    have hc := hj _ ht _ (top_to_bridge hij s)
    have ha := hi _ hc _ (bridge_to_bottom hij s)
    exact hj _ ha _ (from_bottom j (Point.a i s))
  have first := cross _ (hi _ hx _ (to_top i x))
  have second := cross _ (hi _ first _ (to_top i _))
  apply eq_univ_of_forall
  intro y
  apply hi _ _ _ (from_bottom i y)
  change Point.a i (!!(strand i x)) ∈ U at second
  cases hs : strand i x <;> cases ht : strand i y <;> simp_all

@[instance_reducible] private def topology {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) :
    TopologicalSpace α where
  IsOpen U := ∀ x ∈ U, ∀ y, Rel i (e x) (e y) → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx y h := ⟨hU x hx.1 y h, hV x hx.2 y h⟩
  isOpen_sUnion _ h x hx y hxy := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact mem_sUnion.mpr ⟨U, hU, h _ hU _ hxU _ hxy⟩

private def cone {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) (x : α) : Set α :=
  {y | Rel i (e x) (e y)}

private theorem open_cone {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) (x : α) :
    @IsOpen α (topology e i) (cone e i x) := fun _ h _ h' => rel_trans h h'

private theorem t0 {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) :
    @T0Space α (topology e i) := by
  let := topology e i
  constructor
  intro x y h
  have hxy := (inseparable_iff_forall_isOpen.mp h _ (open_cone e i x)).mp (Or.inl rfl)
  have hyx := (inseparable_iff_forall_isOpen.mp h _ (open_cone e i y)).mpr (Or.inl rfl)
  apply e.injective
  rcases hxy with he | ⟨_, hlt, _⟩
  · exact he
  rcases hyx with he | ⟨_, hgt, _⟩
  · exact he.symm
  exact (lt_asymm hlt hgt).elim

private theorem complement {α : Type} {k r} (e : α ≃ Point k r) {i j : Fin k} (hij : i ≠ j) :
    topology e i ⊓ topology e j = ⊥ ∧ topology e i ⊔ topology e j = ⊤ := by
  constructor
  · apply eq_bot_of_singletons_open
    intro x
    have heq : cone e i x ∩ cone e j x = {x} := by
      ext y
      constructor
      · rintro ⟨he | hi, he' | hj⟩
        · exact (e.injective he).symm
        · exact (e.injective he).symm
        · exact (e.injective he').symm
        · exact (exclusive hij _ _ hi hj).elim
      · rintro rfl
        exact ⟨Or.inl rfl, Or.inl rfl⟩
    rw [← heq]
    let := topology e i ⊓ topology e j
    exact ((open_cone e i x).mono inf_le_left).inter ((open_cone e j x).mono inf_le_right)
  · apply top_unique
    intro U hU
    rcases U.eq_empty_or_nonempty with h | hne
    · exact (isOpen_top_iff U).mpr (Or.inl h)
    apply (isOpen_top_iff U).mpr ∘ Or.inr
    have h := all_of_both hij (e.symm ⁻¹' U)
      (fun x hx y hxy => hU.1 _ hx _ (by simpa using hxy))
      (fun x hx y hxy => hU.2 _ hx _ (by simpa using hxy)) (hne.preimage e.symm.surjective)
    exact eq_univ_of_forall fun x => by
      have := eq_univ_iff_forall.mp h (e x)
      simpa using this

private theorem point_card (k r : ℕ) : Fintype.card (Point k r) = 10 * k + r := by
  let e : Point k r ≃ ((Fin k × Bool) ⊕ (Fin k × Bool) ⊕ (Fin (3 * k) × Bool) ⊕ Fin r) :=
    { toFun := fun
        | .a j s => .inl (j, s)
        | .b j s => .inr (.inl (j, s))
        | .c j s => .inr (.inr (.inl (j, s)))
        | .extra j => .inr (.inr (.inr j))
      invFun := fun
        | .inl (j, s) => .a j s
        | .inr (.inl (j, s)) => .b j s
        | .inr (.inr (.inl (j, s))) => .c j s
        | .inr (.inr (.inr j)) => .extra j
      left_inv := by rintro (_ | _ | _ | _) <;> rfl
      right_inv := by rintro (⟨_, _⟩ | ⟨_, _⟩ | ⟨_, _⟩ | _) <;> rfl }
  rw [Fintype.card_congr e]
  simp
  omega

/-- Every finite set of size at least two has at least a twentieth as many pairwise
complementary T₀ topologies as points. -/
theorem proved : PearlTopologyProceedings1.PearlNewClassicWatsonLinearLowerBoundFiniteT0 := by
  refine ⟨1 / 20, by norm_num, ?_⟩
  intro n hn
  by_cases h : n < 10
  · refine ⟨1, fun _ => ⊥, ?_, fun _ => ?_, ?_⟩
    · have : (n : ℝ) < 10 := by exact_mod_cast h
      norm_num
      linarith
    · let : TopologicalSpace (Fin n) := ⊥
      have : DiscreteTopology (Fin n) := ⟨rfl⟩
      infer_instance
    · intro i j hij
      exact (hij (Subsingleton.elim i j)).elim
  · let k := n / 10
    let r := n % 10
    let e : Fin n ≃ Point k r := (Fintype.equivFinOfCardEq (by
      rw [point_card]
      exact Nat.div_add_mod n 10)).symm
    refine ⟨k, topology e, ?_, t0 e, fun _ _ => complement e⟩
    have hk : n ≤ 20 * k := by dsimp [k]; omega
    have : (n : ℝ) ≤ 20 * (k : ℝ) := by exact_mod_cast hk
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1049
