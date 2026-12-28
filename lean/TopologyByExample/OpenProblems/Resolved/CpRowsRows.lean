/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Piecewise

/-!
# Local Boolean tests on a tower of Cantor sets

On an interval of levels we may change Cantor addresses by a continuous surjection.
All nonconstant Boolean tests remain nonconstant, even when we insist on mapping
finitely many addresses to a single point.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

open OrdinalCombinatorics

/-- Levels below the first uncountable ordinal. -/
abbrev Level := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal as a bottom level. -/
local instance levelOrderBot : OrderBot Level := WellFoundedLT.toOrderBot Level

/-- Cantor addresses. -/
abbrev Bits := ℕ → Bool

/-- A point of the tower. -/
abbrev Col := Level × Bits

/-- A Boolean observation with both outcomes possible. -/
abbrev Test := {t : Bits → Bool // Continuous t ∧ Surjective t}

instance : Countable Test := by
  have : Countable (Clopens Bits) := Clopens.countable_iff_secondCountable.mpr inferInstance
  have hc : IsClopen ({true} : Set Bool) := ⟨isClosed_singleton, isOpen_discrete _⟩
  let p : Test → Clopens Bits := fun t ↦ ⟨_, hc.preimage t.prop.1⟩
  refine Injective.countable (f := p) fun t u h ↦ Subtype.ext (funext fun x ↦ ?_)
  exact Bool.eq_iff_iff.mpr (show x ∈ p t ↔ x ∈ p u by rw [h])

/-- A continuous Cantor surjection may collapse a prescribed finite set. -/
theorem collapse (F : Finset Bits) (s : Bits) :
    ∃ H : Bits → Bits, Continuous H ∧ Surjective H ∧ ∀ x ∈ F, H x = s := by
  classical
  let n := F.card
  let e := Fintype.equivFin F
  let A := {x : Bits | ∀ y : F, x (e y) ≠ y.val (e y)}
  have ha : IsClopen A := by
    simp only [A, ofPred_forall]
    exact isClopen_iInter_of_finite fun y ↦
      (show IsClopen ({y.val (e y)}ᶜ : Set Bool) from
        IsClopen.compl ⟨isClosed_singleton, isOpen_discrete _⟩).preimage (continuous_apply _)
  let H : Bits → Bits := fun x ↦ if x ∈ A then fun i ↦ x (i + n) else s
  refine ⟨H, continuous_if ?_ (continuous_pi fun i ↦ continuous_apply (i + n)).continuousOn
    continuousOn_const, ?_, ?_⟩
  · intro y hy
    change y ∈ frontier A at hy
    rw [ha.frontier_eq] at hy
    exact hy.elim
  · intro z
    let x : Bits := fun i ↦ if h : i < Fintype.card F then
      !(e.symm ⟨i, h⟩).val i else z (i - n)
    have hx : x ∈ A := by
      intro y
      simp only [x, (e y).isLt, ↓reduceDIte, Fin.eta, Equiv.symm_apply_apply]
      cases y.val (e y) <;> decide
    refine ⟨x, ?_⟩
    simp only [H, hx, ↓reduceIte]
    funext i
    simp [x, n]
  · intro x hx
    have hn : x ∉ A := fun h ↦ h ⟨x, hx⟩ rfl
    exact ite_eq_right hn

/-- Above some earlier cut, including the indicated level. -/
def Near (c : Level) (P : Col → Prop) : Prop :=
  ∃ r : Level, (r < c ∨ c = ⊥) ∧ ∀ x : Col, x.1 ≤ c → (r < x.1 ∨ x.1 = c) → P x

variable {c : Level} {P Q : Col → Prop}

/-- Restrict a local assertion. -/
theorem Near.mono (h : Near c P) (f : ∀ x, x.1 ≤ c → P x → Q x) : Near c Q := by
  obtain ⟨r, hr, hp⟩ := h
  exact ⟨r, hr, fun x hx ht ↦ f x hx (hp x hx ht)⟩

/-- Intersect two tails. -/
theorem Near.and (h : Near c P) (k : Near c Q) : Near c (fun x ↦ P x ∧ Q x) := by
  obtain ⟨r, hr, hp⟩ := h
  obtain ⟨s, hs, hq⟩ := k
  refine ⟨max r s, ?_, fun x hx ht ↦ ⟨hp x hx ?_, hq x hx ?_⟩⟩
  · exact or_iff_not_imp_right.mpr fun hc ↦ max_lt (hr.resolve_right hc) (hs.resolve_right hc)
  · exact ht.imp_left (fun h ↦ (max_lt_iff.mp h).1)
  · exact ht.imp_left (fun h ↦ (max_lt_iff.mp h).2)

/-- An earlier cut misses a tail. -/
theorem near_gt {r : Level} (h : r < c) : Near c (fun x ↦ r < x.1) :=
  ⟨r, .inl h, fun _ _ hx ↦ hx.elim id (fun e ↦ h.trans_eq e.symm)⟩

/-- Address maps, one for each level. -/
abbrev System := Level → Col → Bits

/-- Locally a surjective transformation of the address at level c. -/
def Fits (G : System) (c : Level) (g : Col → Bits) : Prop :=
  ∃ H : Bits → Bits, Continuous H ∧ Surjective H ∧ Near c (fun x ↦ g x = H (G c x))

/-- A locally admissible Boolean row. -/
def LocalRow (G : System) (c : Level) (w : Col → Bool) : Prop :=
  ∃ t : Test, Near c (fun x ↦ w x = t.val (G c x))

/-- Rows through a given level, extended by zero. -/
def rows (G : System) (a : Level) : Set (Col → Bool) :=
  {w | (∀ c ≤ a, LocalRow G c w) ∧ ∀ x : Col, a < x.1 → w x = false}

/-- Truncate at the indicated height. -/
def cut (a : Level) (w : Col → Bool) (x : Col) := if x.1 ≤ a then w x else false

variable {G : System} {g : Col → Bits} {w : Col → Bool} {a : Level}

/-- A change of address preserves Boolean tests. -/
theorem Fits.test (h : Fits G c g) (t : Test) : LocalRow G c (t.val ∘ g) := by
  obtain ⟨H, hc, hs, he⟩ := h
  exact ⟨⟨_, t.prop.1.comp hc, t.prop.2.comp hs⟩,
    he.mono fun _ _ hx ↦ congrArg t.val hx⟩

/-- Truncation preserves admissibility. -/
theorem cut_mem (h : ∀ c ≤ a, LocalRow G c w) : cut a w ∈ rows G a := by
  refine ⟨fun c hc ↦ ?_, fun _ hx ↦ ite_eq_right hx.not_ge⟩
  obtain ⟨t, ht⟩ := h c hc
  exact ⟨t, ht.mono fun x hx he ↦ (ite_eq_left (hx.trans hc)).trans he⟩

/-- Each level introduces only countably many rows. -/
theorem countable_rows (G : System) (a : Level) : (rows G a).Countable := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let f (t : Test) := cut a (t.val ∘ G a)
    let join (r : Level) (u : Col → Bool) (t : Test) (x : Col) :=
      if x.1 ≤ r then u x else f t x
    refine ((countable_range f).union ((to_countable (Iio a)).biUnion fun r hr ↦
      (ih r hr).biUnion fun u _ ↦ countable_range (join r u))).mono ?_
    intro w hw
    obtain ⟨t, r, hr, hp⟩ := hw.1 a le_rfl
    have he (x : Col) (hx : r < x.1 ∨ x.1 = a) : f t x = w x := by
      by_cases h : x.1 ≤ a
      · exact (ite_eq_left h).trans (hp x h hx).symm
      · exact (ite_eq_right h).trans (hw.2 x (lt_of_not_ge h)).symm
    rcases hr with hr | ha
    · right
      refine mem_iUnion₂.mpr ⟨r, hr, mem_iUnion₂.mpr ⟨cut r w,
        cut_mem (fun i hi ↦ hw.1 i (hi.trans hr.le)), t, funext fun x ↦ ?_⟩⟩
      by_cases hx : x.1 ≤ r
      · simp [join, cut, hx]
      · exact (ite_eq_right hx).trans (he x (.inl (lt_of_not_ge hx)))
    · left
      refine ⟨t, funext fun x ↦ ?_⟩
      by_cases hx : x.1 ≤ a
      · exact he x (.inr (le_antisymm hx (ha.symm ▸ bot_le)))
      · exact (ite_eq_right hx).trans (hw.2 x (lt_of_not_ge hx)).symm

end TopologyByExample.OpenProblems.Resolved.DiamondCp
