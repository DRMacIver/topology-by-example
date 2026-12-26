/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpJapaneseBase
public import TopologyByExample.OpenProblems.Resolved.CpJapaneseRoots
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Separation.GDelta
import Mathlib.Tactic.NormNum

/-!
# Japanese pointwise function spaces have countable pseudocharacter

This answers Problems 88 and 90 from V. V. Tkachuk, *Sixteen years of
Cₚ-theory*, Questions and Answers in General Topology 35 (2017).

For each coordinate take a sequence of tests with decreasing geometric
thresholds. If the domain were nonseparable, we could choose one test at
each level, with the supports disjoint outside a countable root and the
tested points outside its closure. A uniformly convergent sum of bump
functions vanishes on the root and exceeds every chosen threshold at
the tested point. The finite detection property of the supports then
gives a contradiction.

The last step of `op3509` follows `small_pseudocharacter` in Deklan Webster's
solution of TBE-OP-0831.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpJapanese

open QagtPartQ2

variable {X : Type} [TopologicalSpace X]

private noncomputable def a (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

private theorem pos (n : ℕ) : 0 < a n := pow_pos (by norm_num) n

private theorem bumps [T35Space X] (R : Set X) (x : ℕ → X)
    (hx : ∀ n, x n ∉ closure R) :
    ∃ f : CpSpace X, (∀ y ∈ R, f.val y = 0) ∧ ∀ n, a n ≤ f.val (x n) := by
  choose u hu hz hone using fun n ↦ CompletelyRegularSpace.completely_regular_isOpen (x n)
    (closure R)ᶜ isClosed_closure.isOpen_compl (hx n)
  let term (n : ℕ) (y : X) := a n * (1 - (u n y).val)
  have hc (n : ℕ) : Continuous (term n) :=
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hu n)))
  have hs : Summable a :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hn (n : ℕ) (y : X) : 0 ≤ term n y :=
    mul_nonneg (pos n).le (sub_nonneg.mpr (u n y).property.2)
  have hb (n : ℕ) (y : X) : ‖term n y‖ ≤ a n := by
    rw [Real.norm_of_nonneg (hn n y)]
    exact mul_le_of_le_one_right (pos n).le (sub_le_self _ (u n y).property.1)
  refine ⟨⟨_, continuous_tsum hc hs hb⟩, fun y hy ↦ ?_, fun n ↦ ?_⟩
  · have he (n : ℕ) : u n y = 1 := hone n (show y ∈ ((closure R)ᶜ)ᶜ from
      fun h ↦ h (subset_closure hy))
    change ∑' n, term n y = 0
    simp [term, he]
  have hs' : Summable (fun k ↦ term k (x n)) :=
    Summable.of_norm_bounded hs fun k ↦ hb k (x n)
  have he : term n (x n) = a n := by simp [term, hz]
  exact he.ge.trans (hs'.le_tsum n fun k _ ↦ hn k _)

/-- A Tychonoff space with a Japanese pointwise function space is separable. -/
public theorem separable [T35Space X] (h : IsJapaneseSpace (CpSpace X)) :
    SeparableSpace X := by
  obtain ⟨S, hs⟩ := supports h (Prod.snd : ℕ × X → X)
    (fun i ↦ a i.1 / 2) (fun i ↦ half_pos (pos i.1))
  by_contra hn
  obtain ⟨R, x, _, hx, hp⟩ := petals hn (fun n y ↦ S (n, y))
  obtain ⟨f, hz, hf⟩ := bumps R x hx
  obtain ⟨F, hF⟩ := hs f
  choose y hy hm hne using fun n ↦ hF (n, x n) ((half_lt_self (pos n)).trans_le (hf n))
  have hne' (n m : ℕ) (hnm : n < m) : y n ≠ y m := fun e ↦
    hne n (hz _ (hp n m hnm _ (hm n) (e.symm ▸ hm m)))
  have hi : Function.Injective (fun n ↦ (⟨y n, hy n⟩ : ↥F)) := by
    intro n m h
    have he : y n = y m := congrArg Subtype.val h
    exact le_antisymm (not_lt.mp fun h ↦ hne' m n h he.symm) (not_lt.mp fun h ↦ hne' n m h he)
  exact Infinite.not_finite (Finite.of_injective _ hi)

private theorem singleton [SeparableSpace X] (f : CpSpace X) : IsGδ ({f} : Set (CpSpace X)) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc.to_subtype
  let p (g : CpSpace X) (x : D) := g.val x
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have hp : Continuous p := continuous_pi fun x ↦ (continuous_apply x.val).comp hi.continuous
  have he : ({f} : Set (CpSpace X)) = p ⁻¹' {p f} := by
    ext g
    refine ⟨fun e ↦ congrArg p (mem_singleton_iff.mp e), fun h ↦ ?_⟩
    exact Subtype.ext (hd.denseRange_subtypeVal.equalizer g.property f.property
      (show p g = p f from h))
  rw [he]
  exact (IsGδ.singleton _).preimage hp

/-- TBE-OP-3509. A Japanese Cₚ(X) has countable pseudocharacter. -/
public theorem op3509 : TkachukCpJapaneseCountablePseudocharacter := by
  intro X _ ht h
  have := separable h
  refine ciSup_le' fun f ↦ ?_
  obtain ⟨T, ho, hc, he⟩ := singleton f
  exact le_trans (csInf_le' (show #T ∈ {κ : Cardinal | ∃ U : Set (Set (CpSpace X)),
      (∀ V ∈ U, IsOpen V) ∧ ⋂₀ U = {f} ∧ #U = κ} from ⟨T, ho, he.symm, rfl⟩)) hc.le_aleph0

/-- TBE-OP-3886. In particular this holds over a Lindelöf Σ-space. -/
public theorem op3886 : TkachukLindelofSigmaCpJapaneseCountablePseudocharacter :=
  fun X _ h ↦ op3509 X h.1

end TopologyByExample.OpenProblems.Resolved.CpJapanese
