/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Stream.Init
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Kulesza's space is not strongly zero-dimensional

The closed sets `A = {a : a 0 = 0, a 1 limit}` and `B = {a : a 0 = 0, a 1 non-limit, a 2 limit}`
of Kulesza's space are disjoint, and no clopen set separates them. The proof is a game-like
argument with regulators: a finite list `x` of non-limits is `P`-regular if some regulator
`f : List ω₁ → ω₁` forces every continuation `x ++ c` that obeys `f` (each move a non-limit above
the bound `f` assigns to the earlier moves) into `P`.

* An open set containing a point with no limit coordinate makes some prefix of it regular.
* A regular prefix of a closed set `P` forces a limit point `x ++ [α, α + n] ++ t` into `P`.
* For clopen `C`, if every one-step extension of `x` is regular for `C` or for `Cᶜ`, so is `x`; by
  a branch argument every nonempty prefix is regular for `C` or for `Cᶜ`.

Applied to `[0]`, the two cases put a point of `B` in `C` or a point of `A` in `Cᶜ`.

## Main results

* `not_clopenSeparated`: Kulesza's space is not `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-- The point `x ++ c` of `ω₁^ω`. -/
abbrev pt (x : List OmegaOne) (c : ℕ → OmegaOne) : ℕ → OmegaOne := Stream'.appendStream' x c

/-- A nonempty list of non-limits followed by a sequence of non-limits is a point of
Kulesza's set. -/
theorem pt_mem_kSet {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {c : ℕ → OmegaOne} (hc : ∀ i, ¬ IsSuccLimit (c i)) : pt x c ∈ kSet := by
  sorry

/-- The limit point `x ++ [α, α + n] ++ t`, `n = |x|`. -/
theorem limitPt_mem_kSet {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {α : OmegaOne} (hα : IsSuccLimit α) {t : ℕ → OmegaOne} (ht : ∀ j, LimPlus x.length (t j)) :
    pt (x ++ [α, succ^[x.length] α]) t ∈ kSet := by
  sorry

/-- Player II's moves obey the regulator `f`: each is a non-limit above the bound `f` assigns
to the moves so far. -/
def Obeys (f : List OmegaOne → OmegaOne) (c : ℕ → OmegaOne) : Prop :=
  ∀ i, ¬ IsSuccLimit (c i) ∧ f (List.ofFn fun j : Fin i => c j) < c i

/-- `x` is `P`-regular: some regulator forces every obedient continuation of `x` into `P`. -/
def Reg (P : Set KuleszaSpace) (x : List OmegaOne) : Prop :=
  ∃ f : List OmegaOne → OmegaOne, ∀ c, Obeys f c → ∀ h : pt x c ∈ kSet,
    (⟨pt x c, h⟩ : KuleszaSpace) ∈ P

/-- (R0) An open set containing a point with no limit coordinate makes some nonempty prefix of
the point regular. -/
theorem reg_of_isOpen {P : Set KuleszaSpace} (hP : IsOpen P) {b : KuleszaSpace}
    (hb : ∀ i, ¬ IsSuccLimit (b.val i)) (hbP : b ∈ P) :
    ∃ n, 0 < n ∧ Reg P (List.ofFn fun j : Fin n => b.val j) := by
  sorry

/-- (R0') Shifting a regulator: one obedient move keeps a prefix regular. -/
theorem reg_cons {P : Set KuleszaSpace} {x : List OmegaOne} {f : List OmegaOne → OmegaOne}
    (hf : ∀ c, Obeys f c → ∀ h : pt x c ∈ kSet, (⟨pt x c, h⟩ : KuleszaSpace) ∈ P)
    {β : OmegaOne} (hβ : ¬ IsSuccLimit β) (hβf : f [] < β) : Reg P (x ++ [β]) := by
  sorry

/-- (R1) A regular prefix forces a limit point into a closed set. -/
theorem exists_limitPt_mem {P : Set KuleszaSpace} (hP : IsClosed P) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) (hreg : Reg P x) :
    ∃ (α : OmegaOne) (t : ℕ → OmegaOne) (hα : IsSuccLimit α)
      (ht : ∀ j, LimPlus x.length (t j)),
      (⟨_, limitPt_mem_kSet hx hxs hα ht⟩ : KuleszaSpace) ∈ P := by
  sorry

/-- (Lemma B) If every one-step extension is regular for `C` or for `Cᶜ`, so is `x`. -/
theorem reg_of_forall_reg_append {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    (h : ∀ β, ¬ IsSuccLimit β → Reg C (x ++ [β]) ∨ Reg Cᶜ (x ++ [β])) :
    Reg C x ∨ Reg Cᶜ x := by
  sorry

/-- Every nonempty non-limit prefix is regular for `C` or `Cᶜ` (branch argument). -/
theorem reg_or_reg_compl {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) : Reg C x ∨ Reg Cᶜ x := by
  sorry

/-- The closed set `A`: first coordinate `0`, second coordinate a limit. -/
def setA : Set KuleszaSpace := {a | a.val 0 = ⊥ ∧ IsSuccLimit (a.val 1)}

/-- The closed set `B`: first coordinate `0`, second a non-limit, third a limit. -/
def setB : Set KuleszaSpace :=
  {a | a.val 0 = ⊥ ∧ ¬ IsSuccLimit (a.val 1) ∧ IsSuccLimit (a.val 2)}

/-- `A` is closed. -/
theorem isClosed_setA : IsClosed setA := by
  sorry

/-- `B` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  sorry

/-- `A` and `B` are disjoint. -/
theorem disjoint_setA_setB : Disjoint setA setB := by
  sorry

/-- No clopen set separates `A` from `B`. -/
theorem not_exists_isClopen_separating :
    ¬ ∃ C : Set KuleszaSpace, IsClopen C ∧ setA ⊆ C ∧ Disjoint C setB := by
  sorry

/-- Kulesza's space is not `ClopenSeparated`. -/
theorem not_clopenSeparated : ¬ ClopenSeparated KuleszaSpace := fun h =>
  not_exists_isClopen_separating (h _ _ isClosed_setA isClosed_setB disjoint_setA_setB)

end TopologyByExample.OpenProblems.Solutions.Kulesza
