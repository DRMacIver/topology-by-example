/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman (adapted portions). All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman (adapted portions)
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Data.Set.Countable
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Data.Nat.Pairing
import Mathlib.Basic.Finite.Prod
import Mathlib.Logic.Equiv.List
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Choose

/-!
# A transitive periodic action which cannot swap every pair

Use the word on ℕ × ℕ assigning letter i to position (i,j). Allow finitary
permutations of its positions. Every finite set of positions can be made
monochromatic, so every permutation fixes some word. Cycling three different
letters once produces a word which no permutation can swap with the original.

The subgroup `moves` is adapted from Lucas Wiman's solution of TBE-OP-1499.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

@[expose] public section

/-- Positions of an infinite word, indexed by the initial letter and its occurrence. -/
abbrev Site := ℕ × ℕ

/-- Permutations changing finitely many positions, as for TBE-OP-1499. -/
def moves : Subgroup (Equiv.Perm Site) where
  carrier := {f | {a | f a ≠ a}.Finite}
  one_mem' := by simp
  mul_mem' {f g} hf hg := by
    refine (Set.Finite.union hf hg).subset fun a ha ↦ ?_
    by_contra hn
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
    exact ha (by rw [Equiv.Perm.mul_apply, hn.2, hn.1])
  inv_mem' {f} hf := by
    refine hf.subset fun a ha h ↦ ?_
    exact ha (by rw [Equiv.Perm.inv_eq_iff_eq]; exact h.symm)

/-- The group of finitary changes of positions. -/
abbrev G := ↥moves

private def support (g : G) := {s | g.val s ≠ s}

private noncomputable def graph (g : G) : Finset (Site × Site) :=
  ((show (support g).Finite from g.property).image (fun s ↦ (s, g.val s))).toFinset

private theorem mem_graph (g : G) (s t : Site) :
    (s,t) ∈ graph g ↔ g.val s ≠ s ∧ g.val s = t := by
  simp only [graph, Finite.mem_toFinset, mem_image, Prod.mk.injEq, support, mem_ofPred_eq]
  constructor
  · rintro ⟨x, hx, rfl, rfl⟩; exact ⟨hx, rfl⟩
  · exact fun h ↦ ⟨s, h.1, rfl, h.2⟩

instance : Countable G := by
  refine Function.Injective.countable (f := graph) ?_
  intro f g h
  apply Subtype.ext
  ext s : 1
  by_cases hf : f.val s = s
  · by_contra hn
    have hg : g.val s ≠ s := fun e ↦ hn (hf.trans e.symm)
    have hm := (mem_graph g s _).mpr ⟨hg, rfl⟩
    rw [← h] at hm
    exact ((mem_graph f s _).mp hm).1 hf
  · have hm := (mem_graph f s _).mpr ⟨hf, rfl⟩
    rw [h] at hm
    exact ((mem_graph g s _).mp hm).2.symm

theorem periodic (g : G) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  rw [← isOfFinOrder_iff_pow_eq_one]
  by_contra hn
  have hi := injective_pow_iff_not_isOfFinOrder.mpr hn
  have outside (n : ℕ) (s : Site) (hs : s ∉ support g) : (g ^ n).val s = s := by
    have h : g.val s = s := not_not.mp hs
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ]; exact (congrArg (g ^ n).val h).trans ih
  let : Finite (support g) := (show (support g).Finite from g.property).to_subtype
  let p (n : ℕ) (s : support g) : support g := ⟨(g ^ n).val s, by
    by_contra hout
    exact hout (((g ^ n).val.injective (outside n _ hout)).symm ▸ s.property)⟩
  have hp : Function.Injective p := by
    intro n m he
    apply hi
    apply Subtype.ext
    ext s : 1
    by_cases hs : s ∈ support g
    · exact congrArg Subtype.val (congrFun he ⟨s, hs⟩)
    exact (outside n s hs).trans (outside m s hs).symm
  exact Infinite.not_finite (Finite.of_injective p hp)

private def swap (x y : Site) : G :=
  ⟨Equiv.swap x y, (finite_singleton y |>.insert x).subset fun s hs ↦ by
    by_contra h
    rw [mem_insert_iff, mem_singleton_iff, not_or] at h
    exact hs (Equiv.swap_apply_of_ne_of_ne h.1 h.2)⟩

/-- Reorder the letters of the original word at finitely many positions. -/
private theorem patch (s : Finset Site) (f : Site → ℕ) :
    ∃ g : G, ∀ a ∈ s, (g.val a).1 = f a := by
  induction s using Finset.induction_on with
  | empty => exact ⟨1, by simp⟩
  | @insert a s ha ih =>
    obtain ⟨g, hg⟩ := ih
    obtain ⟨j, hj⟩ := ((s.finite_toSet.image g.val).image Prod.snd).exists_notMem
    let b : Site := (f a, j)
    refine ⟨swap (g.val a) b * g, ?_⟩
    intro x hx
    change (Equiv.swap (g.val a) b (g.val x)).1 = _
    rcases Finset.mem_insert.mp hx with rfl | hx
    · rw [Equiv.swap_apply_left]
    have hxa : g.val x ≠ g.val a := fun e ↦ ha (g.val.injective e ▸ hx)
    have hxb : g.val x ≠ b := fun e ↦ hj ⟨b, ⟨x, hx, e⟩, rfl⟩
    rw [Equiv.swap_apply_of_ne_of_ne hxa hxb, hg x hx]

/-- The orbit of the word assigning letter i at every position (i,j). -/
abbrev Word := ↥(range (fun g : G ↦ fun s : Site ↦ (g.val s).1))

instance : Countable Word := (countable_range _).to_subtype

private def word (g : G) : Word := ⟨_, mem_range_self g⟩

instance : MulAction G Word where
  smul g x := ⟨fun s ↦ x.val ((g⁻¹).val s), by
    obtain ⟨k, hk⟩ := x.property
    exact ⟨k * g⁻¹, by rw [← hk]; rfl⟩⟩
  one_smul _ := rfl
  mul_smul g h x := by
    apply Subtype.ext
    change (fun s ↦ x.val (((g * h)⁻¹).val s)) = _
    rw [mul_inv_rev]
    rfl

theorem trans (x y : Word) : ∃ g : G, g • x = y := by
  obtain ⟨a, ha⟩ := x.property
  obtain ⟨b, hb⟩ := y.property
  refine ⟨(a⁻¹ * b)⁻¹, Subtype.ext ?_⟩
  change (fun s ↦ x.val ((((a⁻¹ * b)⁻¹)⁻¹).val s)) = y.val
  rw [inv_inv, ← ha, ← hb]
  change (fun s ↦ ((a * (a⁻¹ * b)).val s).1) = _
  rw [mul_inv_cancel_left]

theorem fixed (g : G) : ∃ x : Word, g • x = x := by
  have hs : (support g).Finite := g.property
  obtain ⟨k, hk⟩ := patch hs.toFinset (fun _ ↦ 0)
  refine ⟨word k, Subtype.ext (funext fun s ↦ ?_)⟩
  change (k.val ((g⁻¹).val s)).1 = (k.val s).1
  by_cases h : (g⁻¹).val s = s
  · rw [h]
  have h' : g.val ((g⁻¹).val s) = s := g.val.apply_symm_apply s
  rw [hk _ (hs.mem_toFinset.mpr (show g.val _ ≠ _ by rwa [h', ne_comm])),
      hk s (hs.mem_toFinset.mpr (fun he ↦ h (g.val.injective (h'.trans he.symm))))]

/-- One position reads (0,1) across these words, but no position reads (1,0). -/
theorem unswappable : ∃ x y : Word, ∀ g : G, g • x = y → g • y ≠ x := by
  let k := swap (0,0) (1,0) * swap (1,0) (2,0)
  have ha : (k.val (0,0)).1 = 1 := by decide
  have hb (j : ℕ) : (k.val (1,j)).1 ≠ 0 := by
    cases j with
    | zero => decide
    | succ j =>
      change (Equiv.swap ((0,0) : Site) (1,0) (Equiv.swap (1,0) (2,0) (1,j+1))).1 ≠ 0
      simp [Equiv.swap_apply_def]
  refine ⟨word 1, word k, fun g h e ↦ ?_⟩
  let z := (g⁻¹).val (0,0)
  have hz : z.1 = 1 := (congrArg (fun w : Word ↦ w.val (0,0)) h).trans ha
  have he : (k.val z).1 = 0 := congrArg (fun w : Word ↦ w.val (0,0)) e
  apply hb z.2
  rw [← hz]
  exact he

/-- Identification of letters zero and one in each position. -/
def paired (x y : Word) : Prop := ∀ s, x.val s - 1 = y.val s - 1

theorem paired_ne : ∃ x y : Word, x ≠ y ∧ paired x y := by
  let k := swap (0,0) (1,0)
  refine ⟨word 1, word k, ?_, ?_⟩
  · intro he
    have h : (0 : ℕ) = 1 := congrArg (fun w : Word ↦ w.val (0,0)) he
    exact zero_ne_one h
  intro s
  change s.1 - 1 = (Equiv.swap ((0,0) : Site) (1,0) s).1 - 1
  by_cases hs : s = (0,0)
  · rw [hs, Equiv.swap_apply_left]; rfl
  by_cases ht : s = (1,0)
  · rw [ht, Equiv.swap_apply_right]; rfl
  rw [Equiv.swap_apply_of_ne_of_ne hs ht]

/-- Distinct letters on increasing finite blocks still separate every permutation
eventually, even after identifying the two lowest letters. -/
theorem sparse_paired : ∃ D : Set Word, D.Infinite ∧
    ∀ g : G, g ≠ 1 → {x ∈ D | paired (g • x) x}.Finite := by
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat Site
  have small (n : ℕ) : (i ⁻¹' Iic n).Finite := (finite_Iic n).preimage hi.injOn
  let a : Site := (0, 0)
  have pick (n : ℕ) : ∃ w : Word, ∀ s : Site, i s ≤ n ∨ s = a →
      w.val s - 1 = Nat.pair n (i s) := by
    obtain ⟨k, hk⟩ := patch (insert a (small n).toFinset) (fun s ↦ Nat.pair n (i s) + 1)
    refine ⟨word k, fun s hs ↦ ?_⟩
    change (k.val s).1 - 1 = _
    rw [hk s, Nat.add_sub_cancel]
    rw [Finset.mem_insert, Finite.mem_toFinset]
    exact hs.symm
  choose w hw using pick
  have inj : Function.Injective w := by
    intro n m he
    have h := (hw n a (.inr rfl)).symm.trans
      ((congrArg (fun z : Word ↦ z.val a - 1) he).trans (hw m a (.inr rfl)))
    simpa using congrArg (fun k ↦ (Nat.unpair k).1) h
  refine ⟨range w, infinite_range_of_injective inj, ?_⟩
  intro g hg
  obtain ⟨s, hs⟩ : ∃ s, (g⁻¹).val s ≠ s := by
    by_contra! h
    exact hg (inv_eq_one.mp (Subtype.ext (Equiv.ext h)))
  apply ((finite_Iic (max (i s) (i ((g⁻¹).val s)))).image w).subset
  rintro _ ⟨⟨n, rfl⟩, he⟩
  refine ⟨n, show n ≤ _ from le_of_not_gt fun hn ↦ ?_, rfl⟩
  have he' : (w n).val ((g⁻¹).val s) - 1 = (w n).val s - 1 := he s
  rw [hw n _ (.inl (max_lt_iff.mp hn).2.le), hw n _ (.inl (max_lt_iff.mp hn).1.le)] at he'
  exact hs (hi (by simpa using congrArg (fun k ↦ (Nat.unpair k).2) he'))

theorem sparse_fixed : ∃ D : Set Word, D.Infinite ∧
    ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite := by
  obtain ⟨D, hd, hf⟩ := sparse_paired
  refine ⟨D, hd, fun g hg ↦ (hf g hg).subset ?_⟩
  exact fun x hx ↦ ⟨hx.1, by rw [hx.2]; exact fun _ ↦ rfl⟩

end

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
