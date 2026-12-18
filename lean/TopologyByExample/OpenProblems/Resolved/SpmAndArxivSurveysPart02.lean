/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer002
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys
public import TopologyByExample.Theorems.Consolidated.GeneralLayer006
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveysPart02`

Consolidated from 19 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4380/Spaces.lean
section _Consolidated_001

/-!
# Johnstone's dcpo with extra tops: the spaces for TBE-OP-4380

Three posets built on Johnstone's dcpo `ℕ × (ℕ ∪ {∞})`, as in Section 3 of Lu–Wang–Wu–Zhao.

* `JPt`: Johnstone's dcpo. A point is `fin m n` (that is `(m, n)` with `n` finite) or `inf m`
  (that is `(m, ∞)`), and `(m₁, n₁) ≤ (m₂, n₂)` when `m₁ = m₂` and `n₁ ≤ n₂`, or `n₂ = ∞` and
  `n₁ ≤ m₂`.
* `PPt`: Johnstone's dcpo with a top adjoined, with the topology of all upper sets (the
  Alexandroff topology). This is the `T₀` space `(P, Υ(P))` of Proposition 3.8 of
  Lu–Wang–Wu–Zhao.
* `YPt`: Johnstone's dcpo with three new points `t1, t2, t3` above it, where `t1, t2 < t3` and
  `t1, t2` are incomparable, with the Scott topology. This is the space `(Y, σ(Y))` of Case 2 of
  Theorem 3.3 of Lu–Wang–Wu–Zhao.

The main facts are `YPt.isKBoundedSober` (the paper says only that this is easy to check; the
proof here is our own: a Scott-closed subset of `YPt` containing neither `t3` nor both of `t1, t2`
contains its supremum whenever it has one), and, for the Alexandroff space `PPt`, that the column
`(m, 0) < (m, 1) < ⋯` is an irreducible closed set with supremum `(m, ∞)`
(`PPt.isLUB_col` and its companions) and that a directed set avoiding the top is bounded in
Johnstone's dcpo (`PPt.exists_bound_of_directed`). The maps `PPt.toY c`, the identity on
Johnstone's dcpo sending the top to `c`, preserve existing suprema of irreducible closed sets
(`PPt.preservesIrreducibleSup_toY`).

The library's `TopologyByExample.JohnstoneDcpoSpace` is Johnstone's dcpo with its Scott
topology. Here only Johnstone's order is needed, inside the larger posets `PPt` and `YPt` with
their own topologies, so the separate inductive carrier `JPt` is used.

Reference (read directly): J. Lu, K. Wang, G. Wu, B. Zhao, *Nonexistence of k-bounded
sobrification*, arXiv:2011.11606 (preprint), Section 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4380

open SpmAndArxivSurveys

/-! ### Johnstone's dcpo -/

/-- Points of Johnstone's dcpo `ℕ × (ℕ ∪ {∞})`: `fin m n` is `(m, n)` and `inf m` is `(m, ∞)`. -/
inductive JPt : Type
  | fin (m n : ℕ)
  | inf (m : ℕ)
  deriving DecidableEq

namespace JPt

/-- Johnstone's order. -/
def le : JPt → JPt → Prop
  | fin m n, fin m' n' => m = m' ∧ n ≤ n'
  | fin m n, inf m' => m = m' ∨ n ≤ m'
  | inf _, fin _ _ => False
  | inf m, inf m' => m = m'

/-- Johnstone's order is reflexive. -/
theorem le_refl' (x : JPt) : le x x := by cases x <;> simp [le]

/-- Johnstone's order is transitive. -/
theorem le_trans' (x y z : JPt) (h₁ : le x y) (h₂ : le y z) : le x z := by
  cases x <;> cases y <;> cases z <;> simp only [le] at h₁ h₂ ⊢ <;> omega

/-- Johnstone's order is antisymmetric. -/
theorem le_antisymm' (x y : JPt) (h₁ : le x y) (h₂ : le y x) : x = y := by
  cases x <;> cases y <;> simp only [le, fin.injEq, inf.injEq] at h₁ h₂ ⊢ <;> omega

instance : PartialOrder JPt where
  le := le
  le_refl := le_refl'
  le_trans := le_trans'
  le_antisymm := le_antisymm'

/-- Comparison of two points with finite second coordinate. -/
@[simp] theorem fin_le_fin_iff {m n m' n' : ℕ} : fin m n ≤ fin m' n' ↔ m = m' ∧ n ≤ n' := Iff.rfl

/-- `(m, n) ≤ (m', ∞)` when `m = m'` or `n ≤ m'`. -/
@[simp] theorem fin_le_inf_iff {m n m' : ℕ} : fin m n ≤ inf m' ↔ m = m' ∨ n ≤ m' := Iff.rfl

/-- `(m, ∞)` is never below a point with finite second coordinate. -/
@[simp] theorem not_inf_le_fin {m m' n' : ℕ} : ¬ inf m ≤ fin m' n' := fun h => h

/-- The points `(m, ∞)` are pairwise incomparable. -/
@[simp] theorem inf_le_inf_iff {m m' : ℕ} : inf m ≤ inf m' ↔ m = m' := Iff.rfl

/-- The column of a point of Johnstone's dcpo. -/
def col : JPt → ℕ
  | fin m _ => m
  | inf m => m

/-- Every point lies below the top of its column. -/
theorem le_inf_col (x : JPt) : x ≤ inf x.col := by
  cases x <;> simp [col]

end JPt

open JPt

/-! ### Johnstone's dcpo with a top, Alexandroff topology -/

/-- Johnstone's dcpo with a top `top` adjoined. -/
inductive PPt : Type
  | j (x : JPt)
  | top

namespace PPt

/-- The order of `PPt`. -/
def le : PPt → PPt → Prop
  | j x, j y => x ≤ y
  | j _, top => True
  | top, j _ => False
  | top, top => True

instance : PartialOrder PPt where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> first | exact le_trans | simp
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;>
      first | (intro h₁ h₂; rw [le_antisymm h₁ h₂]) | simp

/-- The order on the copy of Johnstone's dcpo. -/
@[simp] theorem j_le_j {x y : JPt} : j x ≤ j y ↔ x ≤ y := Iff.rfl

/-- Every point of Johnstone's dcpo lies below the top. -/
@[simp] theorem j_le_top {x : JPt} : j x ≤ top := trivial

/-- The top lies below no point of Johnstone's dcpo. -/
@[simp] theorem not_top_le_j {x : JPt} : ¬ top ≤ j x := fun h => h

/-- `PPt` carries the Alexandroff topology: the open sets are the upper sets. -/
instance : TopologicalSpace PPt := Topology.upperSet PPt

instance : Topology.IsUpperSet PPt := ⟨rfl⟩

/-- The specialization order of `PPt` is its order. -/
theorem specLe_iff {x y : PPt} : SpecLe x y ↔ x ≤ y := by
  change x ∈ closure {y} ↔ _
  rw [IsUpperSet.closure_singleton]
  rfl

instance : T0Space PPt :=
  (t0Space_iff_inseparable PPt).2 fun x y h => Iic_injective <| by
    simpa only [inseparable_iff_closure_eq, IsUpperSet.closure_singleton] using h

/-- The column `(m, 0) < (m, 1) < ⋯` of Johnstone's dcpo, inside `PPt`. -/
def colSet (m : ℕ) : Set PPt := range fun k => j (fin m k)

/-- A column is nonempty. -/
theorem colSet_nonempty (m : ℕ) : (colSet m).Nonempty := ⟨_, 0, rfl⟩

/-- A column is closed in the Alexandroff space `PPt` (it is a lower set). -/
theorem isClosed_colSet (m : ℕ) : IsClosed (colSet m) := by
  rw [IsUpperSet.isClosed_iff_isLower]
  rintro _ x hx ⟨k, rfl⟩
  rcases x with (⟨a, b⟩ | a) | _
  · simp only [j_le_j, JPt.fin_le_fin_iff] at hx
    obtain ⟨rfl, -⟩ := hx
    exact ⟨b, rfl⟩
  · simp only [j_le_j, not_inf_le_fin] at hx
  · simp only [not_top_le_j] at hx

/-- A column is preirreducible in `PPt` (it is a chain). -/
theorem isPreirreducible_colSet (m : ℕ) : IsPreirreducible (colSet m) := by
  rintro u v hu hv ⟨_, ⟨k, rfl⟩, hku⟩ ⟨_, ⟨k', rfl⟩, hkv⟩
  rw [IsUpperSet.isOpen_iff_isUpperSet] at hu hv
  refine ⟨j (fin m (max k k')), ⟨_, rfl⟩, hu ?_ hku, hv ?_ hkv⟩ <;> simp

/-- In `PPt`, the supremum of the column `m` in the specialization order is `(m, ∞)`. -/
theorem isLUB_col (m : ℕ) :
    (∀ x ∈ colSet m, SpecLe x (j (inf m))) ∧
      ∀ z, (∀ x ∈ colSet m, SpecLe x z) → SpecLe (j (inf m)) z := by
  simp only [specLe_iff]
  refine ⟨?_, fun z hz => ?_⟩
  · rintro _ ⟨k, rfl⟩
    simp only [j_le_j, fin_le_inf_iff, true_or]
  · rcases z with (⟨a, b⟩ | a) | _
    · have := hz _ ⟨b + 1, rfl⟩
      simp only [j_le_j, fin_le_fin_iff, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero,
          and_false] at this
    · have := hz _ ⟨a + 1, rfl⟩
      simp only [j_le_j, JPt.fin_le_inf_iff] at this
      simp only [j_le_j, JPt.inf_le_inf_iff]
      omega
    · exact j_le_top

/-- A preirreducible subset of `PPt` is directed. -/
theorem directed_of_isPreirreducible {F : Set PPt} (hF : IsPreirreducible F) {x y : PPt}
    (hx : x ∈ F) (hy : y ∈ F) : ∃ z ∈ F, x ≤ z ∧ y ≤ z := by
  have hopen : ∀ a : PPt, IsOpen (Ici a) := fun a =>
    IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici a)
  obtain ⟨z, hz, hxz, hyz⟩ := hF _ _ (hopen x) (hopen y) ⟨x, hx, self_mem_Ici⟩ ⟨y, hy, self_mem_Ici⟩
  exact ⟨z, hz, hxz, hyz⟩

/-- A nonempty directed subset of `PPt` not containing the top is bounded by a point of
Johnstone's dcpo. -/
theorem exists_bound_of_directed {F : Set PPt} (htop : top ∉ F) (hne : F.Nonempty)
    (hdir : ∀ x ∈ F, ∀ y ∈ F, ∃ z ∈ F, x ≤ z ∧ y ≤ z) : ∃ u : JPt, ∀ x ∈ F, x ≤ j u := by
  by_cases h : ∃ m, j (inf m) ∈ F
  · obtain ⟨m, hm⟩ := h
    refine ⟨inf m, fun x hx => ?_⟩
    obtain ⟨z, hz, hxz, hmz⟩ := hdir x hx _ hm
    rcases z with (⟨a, b⟩ | a) | _
    · simp only [j_le_j, not_inf_le_fin] at hmz
    · simp only [j_le_j, JPt.inf_le_inf_iff] at hmz
      subst hmz
      exact hxz
    · exact absurd hz htop
  · push Not at h
    obtain ⟨x₀, hx₀⟩ := hne
    rcases x₀ with (⟨m, k⟩ | m) | _
    · refine ⟨inf m, fun x hx => ?_⟩
      obtain ⟨z, hz, h₀z, hxz⟩ := hdir _ hx₀ x hx
      rcases z with (⟨a, b⟩ | a) | _
      · simp only [j_le_j, JPt.fin_le_fin_iff] at h₀z
        obtain ⟨rfl, -⟩ := h₀z
        exact hxz.trans (by simp)
      · exact absurd hz (h a)
      · exact absurd hz htop
    · exact absurd hx₀ (h m)
    · exact absurd hx₀ htop

end PPt

/-! ### Johnstone's dcpo with three tops, Scott topology -/

/-- Johnstone's dcpo with three new points `t1, t2 < t3` above it. -/
inductive YPt : Type
  | j (x : JPt)
  | t1
  | t2
  | t3
  deriving DecidableEq

namespace YPt

/-- The order of `YPt`. -/
def le : YPt → YPt → Prop
  | j x, j y => x ≤ y
  | j _, t1 => True
  | j _, t2 => True
  | j _, t3 => True
  | t1, j _ => False
  | t1, t1 => True
  | t1, t2 => False
  | t1, t3 => True
  | t2, j _ => False
  | t2, t1 => False
  | t2, t2 => True
  | t2, t3 => True
  | t3, j _ => False
  | t3, t1 => False
  | t3, t2 => False
  | t3, t3 => True

instance : PartialOrder YPt where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> first | exact le_trans | simp
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;>
      first | (intro h₁ h₂; rw [le_antisymm h₁ h₂]) | simp

/-- The order on the copy of Johnstone's dcpo. -/
@[simp] theorem j_le_j {x y : JPt} : j x ≤ j y ↔ x ≤ y := Iff.rfl

/-- Johnstone's dcpo lies below `t1`. -/
@[simp] theorem j_le_t1 {x : JPt} : j x ≤ t1 := trivial

/-- Johnstone's dcpo lies below `t2`. -/
@[simp] theorem j_le_t2 {x : JPt} : j x ≤ t2 := trivial

/-- Johnstone's dcpo lies below `t3`. -/
@[simp] theorem j_le_t3 {x : JPt} : j x ≤ t3 := trivial

/-- `t1 ≤ t3`. -/
@[simp] theorem t1_le_t3 : t1 ≤ t3 := trivial

/-- `t2 ≤ t3`. -/
@[simp] theorem t2_le_t3 : t2 ≤ t3 := trivial

/-- `t1` lies below no point of Johnstone's dcpo. -/
@[simp] theorem not_t1_le_j {x : JPt} : ¬ t1 ≤ j x := fun h => h

/-- `t2` lies below no point of Johnstone's dcpo. -/
@[simp] theorem not_t2_le_j {x : JPt} : ¬ t2 ≤ j x := fun h => h

/-- `t3` lies below no point of Johnstone's dcpo. -/
@[simp] theorem not_t3_le_j {x : JPt} : ¬ t3 ≤ j x := fun h => h

/-- `t1` is not below `t2`. -/
@[simp] theorem not_t1_le_t2 : ¬ t1 ≤ t2 := fun h => h

/-- `t2` is not below `t1`. -/
@[simp] theorem not_t2_le_t1 : ¬ t2 ≤ t1 := fun h => h

/-- `t3` is not below `t1`. -/
@[simp] theorem not_t3_le_t1 : ¬ t3 ≤ t1 := fun h => h

/-- `t3` is not below `t2`. -/
@[simp] theorem not_t3_le_t2 : ¬ t3 ≤ t2 := fun h => h

/-- Every point lies below `t3`. -/
theorem le_t3 (y : YPt) : y ≤ t3 := by cases y <;> simp

/-- `YPt` carries the Scott topology. -/
instance : TopologicalSpace YPt := Topology.scott YPt univ

instance : Topology.IsScott YPt univ := ⟨rfl⟩

/-- The specialization order of `YPt` is its order. -/
theorem specLe_iff {x y : YPt} : SpecLe x y ↔ x ≤ y := by
  change x ∈ closure {y} ↔ _
  rw [IsScott.closure_singleton]
  rfl

/-- In `YPt`, the supremum of a column `(m, 0) < (m, 1) < ⋯` is `(m, ∞)`. -/
theorem isLUB_col (m : ℕ) : IsLUB (range fun k => j (fin m k)) (j (inf m)) := by
  refine ⟨?_, fun z hz => ?_⟩
  · rintro _ ⟨k, rfl⟩
    simp only [j_le_j, fin_le_inf_iff, true_or]
  · rcases z with (⟨a, b⟩ | a) | _ | _ | _
    · have := hz ⟨b + 1, rfl⟩
      simp only [j_le_j, fin_le_fin_iff, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero,
          and_false] at this
    · have := hz ⟨a + 1, rfl⟩
      simp only [j_le_j, JPt.fin_le_inf_iff] at this
      simp only [j_le_j, JPt.inf_le_inf_iff]
      omega
    all_goals simp

/-- A closed subset of `YPt` with a supremum contains it, provided it is preirreducible. -/
theorem mem_of_isLUB {F : Set YPt} (hne : F.Nonempty) (hcl : IsClosed F)
    (hirr : IsPreirreducible F) {s : YPt} (hub : ∀ x ∈ F, x ≤ s)
    (hlub : ∀ y, (∀ x ∈ F, x ≤ y) → s ≤ y) : s ∈ F := by
  have hlow := IsScott.isLowerSet_of_isClosed hcl
  have hdir := IsScott.dirSupClosed_of_isClosed hcl
  by_contra hsF
  have hne' : ∀ x ∈ F, x ≠ s := fun x hx h => hsF (h ▸ hx)
  rcases s with (⟨m, n⟩ | m) | _ | _ | _
  · -- `s = (m, n)`: every point of `F` lies below `(m, n - 1)`
    have key : ∀ x ∈ F, x ≤ j (fin m (n - 1)) ∧ 1 ≤ n := by
      intro x hx
      have h₁ := hub x hx
      have h₂ := hne' x hx
      rcases x with (⟨a, b⟩ | a) | _ | _ | _
      · simp only [j_le_j, JPt.fin_le_fin_iff] at h₁ ⊢
        obtain ⟨rfl, hb⟩ := h₁
        have : b ≠ n := fun h => h₂ (h ▸ rfl)
        omega
      all_goals simp at h₁
    obtain ⟨x₀, hx₀⟩ := hne
    have h₁ := hlub _ fun x hx => (key x hx).1
    have h₂ := (key x₀ hx₀).2
    simp only [j_le_j, JPt.fin_le_fin_iff] at h₁
    omega
  · -- `s = (m, ∞)`
    by_cases hcol : ∀ k, j (fin m k) ∈ F
    · refine hsF (hdir (d := range fun k => j (fin m k)) ?_ ⟨_, 0, rfl⟩ ?_ (isLUB_col m))
      · rintro _ ⟨k, rfl⟩
        exact hcol k
      · rintro _ ⟨k, rfl⟩ _ ⟨k', rfl⟩
        exact ⟨j (fin m (max k k')), ⟨_, rfl⟩, by simp, by simp⟩
    · push Not at hcol
      obtain ⟨k₀, hk₀⟩ := hcol
      have key : ∀ x ∈ F, x ≤ j (inf (m + k₀ + 1)) := by
        intro x hx
        have h₁ := hub x hx
        have h₂ := hne' x hx
        rcases x with (⟨a, b⟩ | a) | _ | _ | _
        · have hb : a = m → b < k₀ := by
            rintro rfl
            by_contra hb
            exact hk₀ (hlow (by simp; omega) hx)
          simp only [j_le_j, JPt.fin_le_inf_iff] at h₁ ⊢
          omega
        · simp only [j_le_j, JPt.inf_le_inf_iff] at h₁
          exact absurd (h₁ ▸ rfl) h₂
        all_goals simp at h₁
      have := hlub _ key
      simp only [j_le_j, JPt.inf_le_inf_iff] at this
      omega
  · -- `s = t1`: every point of `F` lies below `t2`
    have := hlub t2 fun x hx => by
      have h₁ := hub x hx
      have h₂ := hne' x hx
      rcases x with _ | _ | _ | _ <;> simp at h₁ h₂ ⊢
    simp only [not_t1_le_t2] at this
  · -- `s = t2`: every point of `F` lies below `t1`
    have := hlub t1 fun x hx => by
      have h₁ := hub x hx
      have h₂ := hne' x hx
      rcases x with _ | _ | _ | _ <;> simp at h₁ h₂ ⊢
    simp only [not_t2_le_t1] at this
  · -- `s = t3`
    by_cases h₁ : t1 ∈ F
    · by_cases h₂ : t2 ∈ F
      · -- `t1, t2 ∈ F`: contradicts preirreducibility
        obtain ⟨z, hz, hz₁, hz₂⟩ := hirr (Iic t2)ᶜ (Iic t1)ᶜ isClosed_Iic.isOpen_compl
          isClosed_Iic.isOpen_compl ⟨t1, h₁, by simp⟩ ⟨t2, h₂, by simp⟩
        rcases z with _ | _ | _ | _
        all_goals simp_all
      · have := hlub t1 fun x hx => by
          rcases x with _ | _ | _ | _
          all_goals simp_all
        simp only [not_t3_le_t1] at this
    · have := hlub t2 fun x hx => by
        rcases x with _ | _ | _ | _
        all_goals simp_all
      simp only [not_t3_le_t2] at this

/-- The Scott space `YPt` is `k`-bounded sober. -/
theorem isKBoundedSober : IsKBoundedSober YPt := by
  refine ⟨inferInstance, fun F hne hcl hirr hsup => ?_⟩
  obtain ⟨s, hub, hlub⟩ := hsup
  simp only [specLe_iff] at hub hlub
  have hs := mem_of_isLUB hne hcl hirr hub hlub
  have hlow := IsScott.isLowerSet_of_isClosed hcl
  refine ⟨s, ?_, fun x hx => ?_⟩
  · ext y
    rw [IsScott.closure_singleton]
    exact ⟨fun hy => hub y hy, fun hy => hlow hy hs⟩
  · simp only at hx
    rw [IsScott.closure_singleton] at hx
    have hxF : x ∈ F := hx ▸ (le_refl x)
    exact le_antisymm (hub x hxF) (hlub x fun y hy => (hx ▸ hy : y ∈ Iic x))

end YPt

/-! ### The maps from `PPt` to `YPt` -/

namespace PPt

/-- The map `PPt → YPt` that is the identity on Johnstone's dcpo and sends `top` to `c`. -/
def toY (c : YPt) : PPt → YPt
  | j x => YPt.j x
  | top => c

/-- The map `toY c` is monotone when `c` lies above Johnstone's dcpo. -/
theorem monotone_toY {c : YPt} (hc : ∀ x : JPt, YPt.j x ≤ c) : Monotone (toY c) := by
  intro a b hab
  rcases a with a | _ <;> rcases b with b | _
  · exact hab
  · exact hc a
  · exact absurd hab not_top_le_j
  · exact le_rfl

/-- The map `toY c` is continuous when `c` lies above Johnstone's dcpo. -/
theorem continuous_toY {c : YPt} (hc : ∀ x : JPt, YPt.j x ≤ c) : Continuous (toY c) := by
  rw [continuous_def]
  intro U hU
  rw [IsUpperSet.isOpen_iff_isUpperSet]
  intro a b hab ha
  exact (IsScott.isUpperSet_of_isOpen (D := univ) hU) (monotone_toY hc hab) ha

/-- The map `toY c` preserves existing suprema of nonempty irreducible closed sets. -/
theorem preservesIrreducibleSup_toY {c : YPt} (hc : ∀ x : JPt, YPt.j x ≤ c) :
    PreservesIrreducibleSup (toY c) := by
  refine ⟨continuous_toY hc, fun F s hne _ hirr hub hlub => ?_⟩
  simp only [specLe_iff, YPt.specLe_iff] at hub hlub ⊢
  refine ⟨?_, fun w hw => ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact monotone_toY hc (hub x hx)
  · by_cases htop : top ∈ F
    · have hs : s = top := by
        have := hub _ htop
        rcases s with s | _
        · exact absurd this not_top_le_j
        · rfl
      subst hs
      exact hw _ ⟨top, htop, rfl⟩
    · obtain ⟨u, hu⟩ := exists_bound_of_directed htop hne
        fun x hx y hy => directed_of_isPreirreducible hirr hx hy
      rcases s with s | _
      · rcases w with w | _ | _ | _
        · have : j s ≤ j w := hlub _ fun x hx => by
            rcases x with x | _
            · exact hw _ ⟨j x, hx, rfl⟩
            · exact absurd hx htop
          exact this
        all_goals simp [toY]
      · exact absurd (hlub _ hu) not_top_le_j

end PPt

end TopologyByExample.OpenProblems.Solutions.TbeOp4380

end
end _Consolidated_001

-- Source: TbeOp2270.lean
section _Consolidated_002

/-!
# TBE-OP-2270: the `d`-reflection preserves arbitrary products

Xu and Zhao (*Some open problems on well-filtered spaces and sober spaces*, arXiv:2005.00539,
Question 7.16, read directly) ask whether the `d`-reflection functor preserves arbitrary products
of `T₀` spaces, that is, whether a product of `d`-reflections `μ i : X i → R i` is a
`d`-reflection of the product. The answer is yes. X. Xu, *K-reflections of product spaces*,
Topology Appl. 289 (2021) 107571, reportedly treats this question; that paper was not read, and
the argument here does not come from it.

The product of `d`-spaces is a `d`-space. Given a continuous map `f` from `Π X i` into a
`d`-space, the set `fiberPi μ r = Π μ i⁻¹ (closure {r i})` has the image property for `d`-spaces
(`TopologyByExample.OpenProblems.Solutions.GenericPoints.hasImageProp_pi`), and the extension
of `f` sends `r` to the generic point of `f '' fiberPi μ r` (`exists_continuous_factor`). Any
continuous `g` with `g ∘ μ = f` must do the same (`isGen_of_comp_eq`), which gives uniqueness.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2270

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)] {R : ι → Type}
  [∀ i, TopologicalSpace (R i)] {μ : ∀ i, X i → R i}

/-- The product of the fibres `μ i⁻¹ (closure {r i})`. -/
def fiberPi (μ : ∀ i, X i → R i) (r : ∀ i, R i) : Set (∀ i, X i) :=
  pi univ fun i => μ i ⁻¹' closure {r i}

/-- The set `fiberPi μ r` has the image property for `d`-spaces. -/
theorem hasImageProp_fiberPi (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    (r : ∀ i, R i) : HasImageProp dClass (fiberPi μ r) :=
  hasImageProp_pi directedGenerics_monotoneConvergence
    (fun i => preimage_closure_nonempty (hμ i) (r i))
    fun i => hasImageProp_preimage_closure (hμ i) (r i)

/-- An open set of `Π R i` contains `r` exactly when it contains the image of some point of
`fiberPi μ r`. -/
theorem mem_open_iff (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {O : Set (∀ i, R i)} (hO : IsOpen O) (r : ∀ i, R i) :
    r ∈ O ↔ ∃ s ∈ fiberPi μ r, (fun i => μ i (s i)) ∈ O := by
  constructor
  · intro hr
    obtain ⟨I, W, hW, hIW⟩ := isOpen_pi_iff.1 hO r hr
    obtain ⟨s, hs, hsW⟩ := exists_mem_pi_inter (U := fun i => μ i ⁻¹' W i)
      (fun i => preimage_closure_nonempty (hμ i) (r i)) I
      fun i hi => (inter_preimage_nonempty_iff (hμ i) (hW i hi).1 (r i)).2 (hW i hi).2
    exact ⟨s, hs, hIW fun i hi => hsW i hi⟩
  · rintro ⟨s, hs, hsO⟩
    have : (fun i => μ i (s i)) ∈ closure ({r} : Set (∀ i, R i)) :=
      mem_closure_singleton_pi_iff.2 fun i => hs i (mem_univ i)
    exact mem_closure_singleton_iff.1 this O hO hsO

/-- The extension: a continuous map sending `r` to a generic point of `f '' fiberPi μ r`. -/
theorem exists_continuous_factor (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] (hZ : IsMonotoneConvergenceSpace Z) (f : (∀ i, X i) → Z)
    (hf : Continuous f) :
    ∃ g : (∀ i, R i) → Z, Continuous g ∧ ∀ r, IsGen (g r) (f '' fiberPi μ r) := by
  choose g hg using fun r => hasImageProp_fiberPi hμ r Z hZ f hf
  refine ⟨g, continuous_def.2 fun V hV => isOpen_iff_forall_mem_open.2 fun r hr => ?_, hg⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxV⟩ := (hg r V hV).1 hr
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 (hV.preimage hf) x hxV
  have hex : ∀ i ∈ I, ∃ W : Set (R i), IsOpen W ∧ μ i ⁻¹' W = u i := fun i hi =>
    exists_open_preimage_eq (hμ i) (hu i hi).1
  choose! W hW hWu using hex
  refine ⟨(I : Set ι).pi W, fun r' hr' => ?_, isOpen_set_pi I.finite_toSet fun i hi => hW i hi,
    fun i hi => ?_⟩
  · obtain ⟨y, hy, hyu⟩ := exists_mem_pi_inter (U := u)
      (fun i => preimage_closure_nonempty (hμ i) (r' i)) I fun i hi => by
        rw [← hWu i hi]
        exact (inter_preimage_nonempty_iff (hμ i) (hW i hi) (r' i)).2 (hr' i hi)
    exact (hg r' V hV).2 ⟨f y, mem_image_of_mem f hy, hIu fun i hi => hyu i hi⟩
  · refine (inter_preimage_nonempty_iff (hμ i) (hW i hi) (r i)).1 ⟨x i, hx i (mem_univ i), ?_⟩
    rw [hWu i hi]
    exact (hu i hi).2

/-- Any continuous `g` with `g ∘ μ = f` sends `r` to a generic point of `f '' fiberPi μ r`. -/
theorem isGen_of_comp_eq (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] {f : (∀ i, X i) → Z} {g : (∀ i, R i) → Z}
    (hg : Continuous g) (hgf : g ∘ (fun x i => μ i (x i)) = f) (r : ∀ i, R i) :
    IsGen (g r) (f '' fiberPi μ r) := by
  intro V hV
  change r ∈ g ⁻¹' V ↔ _
  rw [mem_open_iff hμ (hV.preimage hg) r, ← hgf]
  constructor
  · rintro ⟨s, hs, hsV⟩
    exact ⟨_, mem_image_of_mem _ hs, hsV⟩
  · rintro ⟨_, ⟨s, hs, rfl⟩, hsV⟩
    exact ⟨s, hs, hsV⟩

/-- The value `f x` is a generic point of `f '' fiberPi μ (μ x)`. -/
theorem isGen_map_self (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] {f : (∀ i, X i) → Z} (hf : Continuous f) (x : ∀ i, X i) :
    IsGen (f x) (f '' fiberPi μ (fun i => μ i (x i))) := by
  intro V hV
  refine ⟨fun h => ⟨f x, mem_image_of_mem f fun i _ => subset_closure rfl, h⟩, ?_⟩
  rintro ⟨_, ⟨y, hy, rfl⟩, hyV⟩
  have hyx : y ∈ closure ({x} : Set (∀ i, X i)) := mem_closure_singleton_pi_iff.2 fun i =>
    mem_closure_of_map_mem_closure (hμ i) (hy i (mem_univ i))
  have hfyx : f y ∈ closure ({f x} : Set Z) :=
    specializes_iff_mem_closure.1 ((specializes_iff_mem_closure.2 hyx).map hf)
  exact mem_closure_singleton_iff.1 hfyx V hV hyV

/-- A product of `d`-reflections is a `d`-reflection of the product. -/
theorem isReflectionIn_pi (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i)) :
    IsReflectionIn dClass (∀ i, X i) (∀ i, R i) (fun x i => μ i (x i)) := by
  refine ⟨isMonotoneConvergenceSpace_pi fun i => (hμ i).1,
    continuous_pi fun i => (hμ i).2.1.comp (continuous_apply i), fun Z _ hZ f hf => ?_⟩
  have : T0Space Z := hZ.1
  obtain ⟨g, hgc, hg⟩ := exists_continuous_factor hμ hZ f hf
  refine ⟨g, ⟨hgc, funext fun x => (hg _).eq (isGen_map_self hμ hf x)⟩, ?_⟩
  rintro g' ⟨hg'c, hg'f⟩
  exact funext fun r => (isGen_of_comp_eq hμ hg'c hg'f r).eq (hg r)

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-2270 is proved.** The `d`-reflection functor preserves arbitrary products: a
product of `d`-reflections is a `d`-reflection of the product. -/
theorem proved : XuZhaoDReflectionPreservesProducts := by
  intro ι X _ _ R _ μ hμ
  exact isReflectionIn_pi hμ

end TopologyByExample.OpenProblems.Solutions.TbeOp2270

end
end _Consolidated_002

-- Source: TbeOp3865.lean
section _Consolidated_003

/-!
# A product of two strong `d`-spaces that is not a strong `d`-space

Problem TBE-OP-3865 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.10) asks whether an arbitrary product of strong `d`-spaces is a strong `d`-space. Jin,
Miao and Li (arXiv:2109.11299, preprint, Example 3.2) answered no: their space `L` is a strong
`d`-space while `L × L` is not. This file formalizes that example, with the square written as the
function space `Bool → L`, which is how the question's arbitrary products are stated.

The space `L` is `Pt true ℕ` from `StrongD.Space`, which also proves
that it is a strong `d`-space. Here the failure for the square follows Claim 4 of Example 3.2,
reindexed from `0`: with `Uₙ = {βₘ | m ≤ n} ∪ {aᵢ | i ≥ n}` and `Vₙ = {aₘ | m ≤ n}`, the open set
`W = ⋃ₙ (Uₙ × Uₙ) ∪ ⋃ₙ (Uₙ × Vₙ)` contains `⋂ₙ ↑(n, 0) ∩ ↑(a, a)`, but no `↑(n, 0) ∩ ↑(a, a)` is
contained in `W`, since it contains `(aₙ, βₙ₊₁)`.

The arXiv version of the paper of Jin, Miao and Li was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3865

open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.StrongD
open Pt

/-- The space `L` of Jin–Miao–Li's Example 3.2. -/
abbrev L : Type := Pt true ℕ

/-- The open set `Uₙ = {βₘ | m ≤ n} ∪ {aᵢ | i ≥ n}` of `L`. -/
def U (n : ℕ) : Set L := {z | (∃ m ≤ n, z = top m) ∨ ∃ i, n ≤ i ∧ z = an i}

/-- The open set `Vₙ = {aₘ | m ≤ n}` of `L`. -/
def V (n : ℕ) : Set L := {z | ∃ m ≤ n, z = an m}

/-- `Uₙ` is open. -/
theorem isOpen_U (n : ℕ) : IsOpen (U n) := by
  refine ⟨fun x y hxy hx ↦ ?_, fun h ↦ ?_, Or.inl ⟨n, fun k hk ↦ Or.inr ⟨k, hk, rfl⟩⟩⟩
  · rcases hx with ⟨m, hm, rfl⟩ | ⟨i, hi, rfl⟩
    · exact Or.inl ⟨m, hm, top_maximal hxy⟩
    · exact Or.inr ⟨i, hi, an_maximal hxy⟩
  · rcases h with ⟨m, -, h⟩ | ⟨i, -, h⟩ <;> cases h

/-- `Vₙ` is open. -/
theorem isOpen_V (n : ℕ) : IsOpen (V n) := by
  refine ⟨fun x y hxy hx ↦ ?_, fun h ↦ ?_, Or.inr ⟨fun z hz ↦ ?_, fun h ↦ by cases h⟩⟩
  · obtain ⟨m, hm, rfl⟩ := hx
    exact ⟨m, hm, an_maximal hxy⟩
  · obtain ⟨m, -, h⟩ := h
    cases h
  · obtain ⟨m, -, rfl⟩ := hz
    exact ⟨m, rfl⟩

/-- The open set `W` of `L × L`, written as a set of functions `Bool → L` whose `false`
coordinate is the first one. -/
def W : Set (Bool → L) :=
  (⋃ n, (fun f ↦ f false) ⁻¹' U n ∩ (fun f ↦ f true) ⁻¹' U n) ∪
    ⋃ n, (fun f ↦ f false) ⁻¹' U n ∩ (fun f ↦ f true) ⁻¹' V n

/-- `W` is open. -/
theorem isOpen_W : IsOpen W := by
  refine IsOpen.union (isOpen_iUnion fun n ↦ ?_) (isOpen_iUnion fun n ↦ ?_)
  · exact ((isOpen_U n).preimage (continuous_apply false)).inter
      ((isOpen_U n).preimage (continuous_apply true))
  · exact ((isOpen_U n).preimage (continuous_apply false)).inter
      ((isOpen_V n).preimage (continuous_apply true))

/-- The directed sequence `(n, 0)`. -/
def d (n : ℕ) : Bool → L := fun b ↦ if b then nat 0 else nat n

/-- The specialization order of the square of `L`. -/
theorem specLe_pi_iff {f g : Bool → L} : SpecLe f g ↔ f false ≤ g false ∧ f true ≤ g true := by
  rw [specLe_pi, Bool.forall_bool, Pt.specLe_iff, Pt.specLe_iff]

/-- The square of `L` is not a strong `d`-space. -/
theorem not_isStrongDSpace_sq : ¬ IsStrongDSpace (Bool → L) := by
  rintro ⟨-, h⟩
  have hdir : DirectedOn SpecLe (range d) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨d (max m n), ⟨_, rfl⟩, ?_, ?_⟩ <;> rw [specLe_pi_iff] <;>
      refine ⟨nat_le_nat ?_, le_rfl⟩ <;> simp
  have hsub : {z : Bool → L | (∀ e ∈ range d, SpecLe e z) ∧ SpecLe (fun _ ↦ a) z} ⊆ W := by
    rintro z ⟨hz, hza⟩
    simp only [forall_mem_range, specLe_pi_iff] at hz hza
    obtain ⟨n, hn⟩ : ∃ n, z false = top n := by
      generalize hz0 : z false = z0 at hz hza
      cases z0 with
      | top n => exact ⟨n, rfl⟩
      | nat j =>
        have := (hz (j + 1)).1
        simp only [d, Bool.false_eq_true, ↓reduceIte, le_def, Le, add_le_iff_nonpos_right,
            nonpos_iff_eq_zero, one_ne_zero] at this
      | an j =>
        have := (hz (j + 1)).1
        simp only [d, Bool.false_eq_true, ↓reduceIte, le_def, Le, add_le_iff_nonpos_right,
            nonpos_iff_eq_zero, one_ne_zero] at this
      | _ => simp_all [d, le_def, Le]
    generalize hz1 : z true = z1 at hz hza
    cases z1 with
    | top m =>
      left
      refine mem_iUnion.2 ⟨max n m, ?_, ?_⟩
      · exact Or.inl ⟨n, le_max_left n m, hn⟩
      · exact Or.inl ⟨m, le_max_right n m, hz1⟩
    | an m =>
      by_cases hnm : n ≤ m
      · exact Or.inl (mem_iUnion.2 ⟨n, Or.inl ⟨n, le_rfl, hn⟩, Or.inr ⟨m, hnm, hz1⟩⟩)
      · exact Or.inr (mem_iUnion.2 ⟨n, Or.inl ⟨n, le_rfl, hn⟩, ⟨m, by omega, hz1⟩⟩)
    | _ => simp_all [d, le_def, Le]
  obtain ⟨_, ⟨n₀, rfl⟩, hn₀⟩ := h (range d) (fun _ ↦ a) W ⟨d 0, 0, rfl⟩ hdir isOpen_W hsub
  have hmem : (fun b ↦ if b then top (n₀ + 1) else an n₀ : Bool → L) ∈ W := by
    refine hn₀ ⟨?_, ?_⟩ <;> rw [specLe_pi_iff] <;> simp [d, le_def, Le]
  rcases hmem with hmem | hmem <;> obtain ⟨n, h₁, h₂⟩ := mem_iUnion.1 hmem
  · rcases h₁ with ⟨m, -, h₁⟩ | ⟨i, hi, h₁⟩
    · cases h₁
    · rcases h₂ with ⟨m, hm, h₂⟩ | ⟨j, -, h₂⟩
      · simp only [ite_true, top.injEq] at h₂
        simp only [Bool.false_eq_true, ite_false, an.injEq] at h₁
        omega
      · cases h₂
  · obtain ⟨m, -, h₂⟩ := h₂
    cases h₂

/-- **TBE-OP-3865** fails: the strong `d`-space `L` of Jin–Miao–Li's Example 3.2 has a square
`Bool → L` that is not a strong `d`-space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoArbitraryProductStrongDSpaces := fun h ↦
  not_isStrongDSpace_sq (h Bool (fun _ ↦ L) fun _ ↦ Pt.isStrongDSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3865

end
end _Consolidated_003

-- Source: TbeOp3870.lean
section _Consolidated_004

/-!
# A `T₀` space with no strong `d`-reflection

Problem TBE-OP-3870 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.12) asks whether the category of strong `d`-spaces is reflective in the category of
`T₀` spaces. Jin, Miao and Li (arXiv:2109.11299, preprint, Theorem 3.7 and Theorem 3.8) answered
no: the `T₀` space `Q` of their Example 3.5 has no strong `d`-reflection. This file formalizes
that theorem with the spaces `Q = Pt false Empty`, `P = Pt false Unit` and `M = Pt false Bool` of
`StrongD.Space`, where `P` and `M` are shown to be strong `d`-spaces. The negative answer is also
stated, with a different argument, by C. Shen, X. Xi and D. Zhao, *The reflectivity of some
categories of `T₀` spaces in domain theory*, Rocky Mountain J. Math. 54 (2024), Corollary 3.5
(numbering of the arXiv version arXiv:2110.01138, whose statement was read).

Suppose `μ : Q → R` is a reflection into a strong `d`-space `R`. The points `μ(n)` increase with
supremum `μ(ω)`, because `ω` lies in the closure of the chain. Applying the strong `d` property of
`R` to the directed set of the `μ(n)`, the point `μ(a)` and the empty open set gives a point `b`
above `μ(ω)` and `μ(a)`, since each `↑μ(n) ∩ ↑μ(a)` contains `μ(aₙ)`. The map `f* : R → P`
extending the inclusion `f : Q → P` is monotone, so `f*(b)` lies above `ω` and `a`, hence is the
top point `β` of `P`. Composing `f*` with the two maps `i, h : P → M` that send `β` to `β` and to
`α` and fix `Q` gives two continuous extensions of the inclusion `Q → M`. By uniqueness they
agree, so `β = i(f*(b)) = h(f*(b)) = α`, a contradiction.

The proof departs from the paper in two ways. The paper finds `b` in the closure of the image of
`μ`, using the complement of that closure as the open set, and then shows (its Claim 3) that `P`
is homeomorphic to the reflection; neither is needed for the contradiction, so here the open set
is empty and the homeomorphism is not constructed. The paper checks continuity of `h` in four
cases; here `i` and `h` are both instances of the relabelling map `Pt.map`, whose continuity is
proved once.

The arXiv version of the paper of Jin, Miao and Li was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3870

open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.StrongD
open Pt

/-- The space `Q` of Jin–Miao–Li's Example 3.5. -/
abbrev Q : Type := Pt false Empty

/-- The space `P` of Jin–Miao–Li's Example 3.4. -/
abbrev P : Type := Pt false Unit

/-- The space `M` of Jin–Miao–Li's Example 3.6; `top true` is `β` and `top false` is `α`. -/
abbrev M : Type := Pt false Bool

/-- Continuous maps preserve the specialization order. -/
theorem specLe_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {g : X → Y}
    (hg : Continuous g) {x y : X} (h : SpecLe x y) : SpecLe (g x) (g y) := by
  rw [SpecLe, ← specializes_iff_mem_closure] at h ⊢
  exact h.map hg

/-- The space `Q` has no strong `d`-reflection. -/
theorem not_isReflectionIn {R : Type} [TopologicalSpace R] (μ : Q → R) :
    ¬ IsReflectionIn (fun Y t ↦ @IsStrongDSpace Y t) Q R μ := by
  rintro ⟨hR, hμ, huniv⟩
  have hmono {x y : Q} (h : x ≤ y) : SpecLe (μ x) (μ y) := specLe_map hμ (Pt.specLe_iff.2 h)
  -- `μ(ω)` is the least upper bound of the `μ(n)`
  have hlub (z : R) (hz : ∀ i, SpecLe (μ (nat i)) z) : SpecLe (μ omega) z := by
    have hcl : IsClosed (μ ⁻¹' closure {z}) := isClosed_closure.preimage hμ
    have hsub : range nat ⊆ μ ⁻¹' closure {z} := range_subset_iff.2 hz
    exact closure_minimal hsub hcl omega_mem_closure
  -- a common upper bound `b` of `μ(ω)` and `μ(a)`
  obtain ⟨b, hb₁, hb₂⟩ : ∃ b, SpecLe (μ omega) b ∧ SpecLe (μ a) b := by
    by_contra hno
    push Not at hno
    have hdir : DirectedOn SpecLe (range (fun i ↦ μ (nat i))) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨_, ⟨max i j, rfl⟩, hmono (nat_le_nat (le_max_left i j)),
        hmono (nat_le_nat (le_max_right i j))⟩
    have hsub : {z : R | (∀ e ∈ range (fun i ↦ μ (nat i)), SpecLe e z) ∧ SpecLe (μ a) z} ⊆
        ∅ := by
      rintro z ⟨hz, hza⟩
      exact hno z (hlub z fun i ↦ hz _ ⟨i, rfl⟩) hza
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
      hR.2 (range fun i ↦ μ (nat i)) (μ a) ∅ ⟨μ (nat 0), 0, rfl⟩ hdir isOpen_empty hsub
    exact hn ⟨hmono (show (nat n : Q) ≤ an n from Nat.le_refl n),
      hmono (show a ≤ an n from trivial)⟩
  -- the extension `f*` of the inclusion `f : Q → P`
  have hP : IsStrongDSpace P := Pt.isStrongDSpace
  have hM : IsStrongDSpace M := Pt.isStrongDSpace
  obtain ⟨fs, ⟨hfs, hfsμ⟩, -⟩ := huniv P hP (map Empty.elim) (continuous_map _)
  have hfb : fs b = top () := by
    have h₁ := Pt.specLe_iff.1 (specLe_map hfs hb₁)
    have h₂ := Pt.specLe_iff.1 (specLe_map hfs hb₂)
    have e₁ : fs (μ omega) = omega := congrFun hfsμ omega
    have e₂ : fs (μ a) = a := congrFun hfsμ a
    rw [e₁] at h₁
    rw [e₂] at h₂
    generalize fs b = y at h₁ h₂
    cases y <;> simp_all [le_def, Le]
  -- two extensions of the inclusion `Q → M`
  have hg : Continuous (map (fine := false) (Empty.elim : Empty → Bool)) := continuous_map _
  obtain ⟨g₀, -, huniq⟩ := huniv M hM _ hg
  have hext (φ : Unit → Bool) : map φ ∘ fs = g₀ := by
    refine huniq _ ⟨(continuous_map φ).comp hfs, ?_⟩
    rw [Function.comp_assoc, hfsμ]
    funext x
    cases x with
    | top e => exact e.elim
    | _ => rfl
  have := congrFun ((hext fun _ ↦ true).trans (hext fun _ ↦ false).symm) b
  simp only [Function.comp_apply, map, hfb, top.injEq, Bool.true_eq_false] at this

/-- **TBE-OP-3870** fails: the strong `d`-spaces are not reflective in `T₀` spaces, since the
`T₀` space `Q` of Jin–Miao–Li's Example 3.5 has no strong `d`-reflection. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0 := fun h ↦ by
  obtain ⟨R, _, μ, hμ⟩ := h Q
  exact not_isReflectionIn μ hμ

end TopologyByExample.OpenProblems.Solutions.TbeOp3870

end
end _Consolidated_004

-- Source: TbeOp3308.lean
section _Consolidated_005

/-!
# TBE-OP-3308: an arithmetic sequence whose characterized subgroup of the circle is not `G_{δσ}`

We prove `SpmAndArxivSurveys.DikranjanImpieriArithmeticCharacterizedCircleNotGDeltaSigma`:
there is a strictly increasing sequence `u` of positive integers with `u n ∣ u (n + 1)` such
that the characterized subgroup `t_u(𝕋) = {z | z ^ u n → 1}` of the circle is not a countable
union of `G_δ` sets. The witness is `u n = 2 ^ (n (n + 3))`. The continuous map `toCircle` from
the Cantor space `ℕ → Bool` to the circle pulls `t_u(𝕋)` back to the set of `0`–`1` matrices
with finite rows, which is not `G_{δσ}`; a `G_{δσ}` decomposition of `t_u(𝕋)` would pull back
to one of that set.

*Source.* The question is D. Dikranjan and D. Impieri, *Questions on the Borel complexity of
characterized subgroups*, arXiv:1309.6228, Question 4.2 (b) (p. 12). The answer (yes) also
follows from P. Leonetti, *Complexity and Polishability of characterized subgroups on the unit
circle*, arXiv:2608.23801 (2026, preprint), Theorem 2.19 and Remark 3.11; that proof is not the
one used here. The argument formalized here (coding the set of `0`–`1` matrices with finite rows
into the circle, plus a Baire-category proof that this set is not `G_{δσ}`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FiniteRowsCoding

/-- The characterized subgroup of `useq` in the circle is not a countable union of `G_δ`
sets. -/
theorem not_gDeltaSigma_useq (G : ℕ → Set Circle) (hG : ∀ n, IsGδ (G n)) :
    {z : Circle | Tendsto (fun n => z ^ useq n) atTop (𝓝 1)} ≠ ⋃ n, G n := by
  intro hT
  refine finiteRows_ne_iUnion_isGδ (fun n => toCircle ⁻¹' G n)
    (fun n => (hG n).preimage continuous_toCircle) ?_
  rw [← preimage_iUnion, ← hT]
  ext x
  exact (tendsto_toCircle_pow_iff x).symm

end TopologyByExample.FiniteRowsCoding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3308

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.FiniteRowsCoding

/-- There is an arithmetic sequence `u` (strictly increasing, positive, `u n ∣ u (n + 1)`) whose
characterized subgroup of the circle is not `G_{δσ}`. -/
theorem proved : DikranjanImpieriArithmeticCharacterizedCircleNotGDeltaSigma :=
  ⟨useq, useq_strictMono, fun n => ⟨useq_pos n, useq_dvd_succ n⟩,
    fun ⟨G, hG, hT⟩ => not_gDeltaSigma_useq G hG hT⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3308

end
end _Consolidated_005

-- Source: TbeOp4380.lean
section _Consolidated_006

/-!
# `k`-bounded sober spaces are not reflective in `Top_k`

Problem TBE-OP-4380 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 7.21) asks whether the category of `k`-bounded sober spaces is reflective in the category
`Top_k` of `T₀` spaces and continuous maps preserving existing suprema of irreducible sets.
Lu, Wang, Wu and Zhao (*Nonexistence of k-bounded sobrification*, arXiv:2011.11606, preprint,
Proposition 3.8) answered no. This file formalizes their argument.

The space is Johnstone's dcpo with a top adjoined, `PPt`, with the Alexandroff topology. Suppose
`μ : PPt → R` were a reflection. Let `S` be the image under `μ` of Johnstone's dcpo `J`.

* `S` is preirreducible (`isPreirreducible_image`). Since `μ` preserves the supremum `(m, ∞)` of
  each column `(m, 0) < (m, 1) < ⋯` and `R` is `k`-bounded sober, an open set containing
  `μ (m, ∞)` contains some `μ (m, k)` (`exists_fin_mem`), and Johnstone's argument applies.
* If the closure of `S` has a supremum `s`, the reflection of the map `PPt → YPt` sending the top
  to `t1` would send `s` to a supremum of a set containing `(0, ∞)` and `(1, ∞)` lying below both
  `t1` and `t2`, which does not exist.
* Otherwise, as `μ top` is an upper bound of `S`, some upper bound `x₀` of `S` does not lie above
  `μ top`. Let `f̄` be the reflection of the map `PPt → YPt` sending the top to `t3`. Then
  `f̄ x₀` is not in `J`, and a second map `R → YPt` (`competitor`) agreeing with `f̄` where `f̄`
  takes values in `J`, sending the remaining points below `x₀` to a point `c ∈ {t1, t2}` other
  than `f̄ x₀` and all other points to `t3`, is continuous, extends the same map, and differs from
  `f̄` at `x₀`. Since every continuous map out of a `k`-bounded sober space preserves existing
  irreducible suprema (`preservesIrreducibleSup_of_continuous`), this contradicts uniqueness.

## Comparison with the source

The paper proves Proposition 3.8 by reference to its Theorem 3.3 (the same statement for
`Top_0`). The proof here follows that argument with these differences, all our own:

* The paper uses two target spaces, `X` (Johnstone's dcpo with two incomparable tops) in Case 1
  and `Y` (with `t1, t2 < t3`) in Case 2. Here `Y` serves both cases, since Johnstone's dcpo has no
  supremum in `Y` either.
* The paper's Subcases 1 and 2 of Case 2 use two different competing maps (`g ∘ f̄`, with `g`
  collapsing `t1, t2` to `t3`, and `f̂`). Here one map `competitor` handles both, by choosing
  `c ∈ {t1, t2}` different from `f̄ x₀`.
* The catalogue statement asks for uniqueness only among maps preserving irreducible suprema, and
  states that preservation for nonempty irreducible *closed* sets. The paper's appeal to its
  Propositions 2.4 and 2.6 is replaced by `preservesIrreducibleSup_of_continuous`. In a `T₀` space
  a set and its closure have the same upper bounds (`upperBound_closure_iff`), so the closed form
  is applied to the closure of `S`; this is the paper's Proposition 2.1 (4).
* The paper's claims that the Scott space `Y` is `k`-bounded sober ("easy to check") and that the
  maps `PPt → YPt` preserve irreducible suprema are proved in `TbeOp4380/Spaces`, with our own
  proofs.

The catalogue statement is reflectivity in `Top_k` written out objectwise: a `k`-bounded sober
`R` and a `Top_k` morphism `μ : X → R` through which every `Top_k` morphism into a `k`-bounded
sober space factors uniquely by a `Top_k` morphism. The paper's notion of preserving irreducible
suprema refers to all irreducible subsets and the catalogue's to irreducible closed sets; for
continuous maps the two agree, since a set and its closure have the same upper bounds and the image
of the closure lies in the closure of the image (`upperBound_closure_iff`,
`upperBound_image_closure`).

The arXiv version (v1) of the paper of Lu, Wang, Wu and Zhao, an unrefereed preprint, was read
directly, Sections 2 and 3 in full; no journal version of it was found. Question 7.21 of Xu and
Zhao (Topology Appl. 2021), who attribute the question to the paper of Lu, Wang, Wu and Zhao, was
also read directly.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4380

open SpmAndArxivSurveys JPt

/-- If a map `μ : PPt → R` into a `k`-bounded sober space preserves existing irreducible suprema,
then every open set containing `μ (m, ∞)` contains some `μ (m, k)`. -/
theorem exists_fin_mem {R : Type} [TopologicalSpace R] (hR : IsKBoundedSober R) {μ : PPt → R}
    (hμ : PreservesIrreducibleSup μ) {U : Set R} (hU : IsOpen U) {m : ℕ}
    (h : μ (PPt.j (inf m)) ∈ U) : ∃ k, μ (PPt.j (fin m k)) ∈ U := by
  obtain ⟨hub, hlub⟩ := PPt.isLUB_col m
  obtain ⟨hub', hlub'⟩ := hμ.2 _ _ (PPt.colSet_nonempty m) (PPt.isClosed_colSet m)
    (PPt.isPreirreducible_colSet m) hub hlub
  have hmem := mem_closure_of_isSup hR ((PPt.colSet_nonempty m).image μ)
    ((PPt.isPreirreducible_colSet m).image μ hμ.1.continuousOn) hub' hlub'
  obtain ⟨_, hU', _, ⟨k, rfl⟩, rfl⟩ := mem_closure_iff.mp hmem U hU h
  exact ⟨k, hU'⟩

/-- If a map `μ : PPt → R` into a `k`-bounded sober space preserves existing irreducible suprema,
then the image of Johnstone's dcpo is preirreducible. -/
theorem isPreirreducible_image {R : Type} [TopologicalSpace R] (hR : IsKBoundedSober R)
    {μ : PPt → R} (hμ : PreservesIrreducibleSup μ) : IsPreirreducible (μ '' range PPt.j) := by
  rintro u v hu hv ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, hxu⟩ ⟨_, ⟨_, ⟨y, rfl⟩, rfl⟩, hyv⟩
  have hup : ∀ {U : Set R}, IsOpen U → ∀ {a b : PPt}, a ≤ b → μ a ∈ U → μ b ∈ U :=
    fun hU _ _ hab ha => specLe_mem_of_isOpen hU (specLe_map hμ.1 (PPt.specLe_iff.2 hab)) ha
  obtain ⟨k, hk⟩ := exists_fin_mem hR hμ hu (hup hu (PPt.j_le_j.2 (le_inf_col x)) hxu)
  obtain ⟨k', hk'⟩ := exists_fin_mem hR hμ hv (hup hv (PPt.j_le_j.2 (le_inf_col y)) hyv)
  refine ⟨μ (PPt.j (inf (k + k'))), ⟨_, ⟨_, rfl⟩, rfl⟩, hup hu ?_ hk, hup hv ?_ hk'⟩ <;>
    simp only [PPt.j_le_j, fin_le_inf_iff] <;> omega

/-- Whether a point of `YPt` lies in Johnstone's dcpo. -/
def YPt.isJ : YPt → Bool
  | .j _ => true
  | _ => false

open Classical in
/-- The competing map of Case 2: equal to `fb` where `fb` takes values in Johnstone's dcpo, and
otherwise `c` below `x₀` and `t3` elsewhere. -/
noncomputable def competitor {R : Type} [TopologicalSpace R] (fb : R → YPt) (x₀ : R) (c : YPt) :
    R → YPt := fun x =>
  if (fb x).isJ then fb x else if SpecLe x x₀ then c else .t3

/-- The competing map is continuous whenever `fb` is and `c` is `t1` or `t2`. -/
theorem continuous_competitor {R : Type} [TopologicalSpace R] {fb : R → YPt} (hfb : Continuous fb)
    (x₀ : R) {c : YPt} (hc : c = .t1 ∨ c = .t2) : Continuous (competitor fb x₀ c) := by
  rw [continuous_iff_isClosed]
  intro B hB
  have hlow := IsScott.isLowerSet_of_isClosed hB
  by_cases h3 : YPt.t3 ∈ B
  · have : B = univ := eq_univ_of_forall fun y => hlow (YPt.le_t3 y) h3
    simp only [this, preimage_univ, isClosed_univ]
  have hJc : ∀ x : JPt, YPt.j x ≤ c := fun x => by rcases hc with rfl | rfl <;> simp
  have hc3 : c ≠ .t3 := by rcases hc with rfl | rfl <;> simp
  have heq : competitor fb x₀ c ⁻¹' B =
      fb ⁻¹' (B ∩ (Iic .t1 ∩ Iic .t2)) ∪ {x | c ∈ B ∧ SpecLe x x₀} := by
    ext x
    simp only [mem_preimage, competitor, mem_union, mem_inter_iff, mem_Iic, mem_ofPred_eq]
    rcases hfx : fb x with y | _ | _ | _
    · simp only [YPt.isJ, ite_true, YPt.j_le_t1, YPt.j_le_t2, and_true]
      exact ⟨Or.inl, fun h => h.elim id fun h' => hlow (hJc y) h'.1⟩
    all_goals
      by_cases hx : SpecLe x x₀ <;> simp [YPt.isJ, hx, h3]
  rw [heq]
  refine (hB.inter (isClosed_Iic.inter isClosed_Iic)).preimage hfb |>.union ?_
  by_cases hcB : c ∈ B
  · simp only [hcB, true_and]
    exact isClosed_closure
  · simp only [hcB, false_and, ofPred_false, isClosed_empty]

/-- **TBE-OP-4380** fails: the Alexandroff space of Johnstone's dcpo with a top adjoined has no
reflection into `k`-bounded sober spaces in `Top_k`. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK := by
  intro H
  obtain ⟨R, tR, μ, hR, hμ, hU⟩ := H PPt
  have hSne : (μ '' range PPt.j).Nonempty := ⟨_, ⟨_, ⟨fin 0 0, rfl⟩, rfl⟩⟩
  have hSirr : IsPreirreducible (μ '' range PPt.j) := isPreirreducible_image hR hμ
  have hinfS : ∀ m, μ (PPt.j (inf m)) ∈ μ '' range PPt.j := fun m => ⟨_, ⟨inf m, rfl⟩, rfl⟩
  by_cases hsup : ∃ s : R, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x s) ∧
      ∀ y : R, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x y) → SpecLe s y
  · -- Case 1: the closure of the image of Johnstone's dcpo has a supremum `s`.
    obtain ⟨s, hsub, hslub⟩ := hsup
    obtain ⟨g, ⟨hg, hgμ⟩, -⟩ := hU YPt YPt.isKBoundedSober (PPt.toY .t1)
      (PPt.preservesIrreducibleSup_toY fun _ => YPt.j_le_t1)
    have hgJ : ∀ x : JPt, g (μ (PPt.j x)) = YPt.j x := fun x => congrFun hgμ (PPt.j x)
    obtain ⟨hgub, hglub⟩ := hg.2 (closure _) s hSne.closure isClosed_closure hSirr.closure hsub
      hslub
    have hbound : ∀ w : YPt, (∀ x : JPt, YPt.j x ≤ w) → g s ≤ w := fun w hw =>
      YPt.specLe_iff.1 <| hglub w <| upperBound_image_closure hg.1 <| by
        rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        rw [hgJ]
        exact YPt.specLe_iff.2 (hw x)
    have hbelow : ∀ m, YPt.j (inf m) ≤ g s := fun m =>
      YPt.specLe_iff.1 (hgub _ ⟨_, subset_closure (hinfS m), hgJ _⟩)
    have h0 := hbelow 0
    have h1 := hbelow 1
    have ht1 := hbound .t1 fun _ => YPt.j_le_t1
    have ht2 := hbound .t2 fun _ => YPt.j_le_t2
    generalize g s = t at h0 h1 ht1 ht2
    rcases t with (⟨a, b⟩ | a) | _ | _ | _ <;> simp at h0 h1 ht1 ht2
    omega
  · -- Case 2: it has no supremum; `μ top` is an upper bound, so some upper bound `x₀` is not
    -- above `μ top`.
    have ha : ∀ x ∈ closure (μ '' range PPt.j), SpecLe x (μ PPt.top) :=
      upperBound_closure_iff.2 <| by
        rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        exact specLe_map hμ.1 (PPt.specLe_iff.2 PPt.j_le_top)
    obtain ⟨x₀, hx₀, hax₀⟩ : ∃ x₀, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x x₀) ∧
        ¬ SpecLe (μ PPt.top) x₀ := by
      by_contra hcon
      push Not at hcon
      exact hsup ⟨_, ha, hcon⟩
    obtain ⟨fb, ⟨hfb, hfbμ⟩, huniq⟩ := hU YPt YPt.isKBoundedSober (PPt.toY .t3)
      (PPt.preservesIrreducibleSup_toY fun _ => YPt.j_le_t3)
    have hfbJ : ∀ x : JPt, fb (μ (PPt.j x)) = YPt.j x := fun x => congrFun hfbμ (PPt.j x)
    have hfbtop : fb (μ PPt.top) = .t3 := congrFun hfbμ PPt.top
    -- `fb x₀` lies above `(0, ∞)` and `(1, ∞)`, so it is not in Johnstone's dcpo.
    have hx₀J : (fb x₀).isJ = false := by
      have hbelow : ∀ m, YPt.j (inf m) ≤ fb x₀ := fun m => by
        rw [← hfbJ]
        exact YPt.specLe_iff.1 (specLe_map hfb.1 (hx₀ _ (subset_closure (hinfS m))))
      have h0 := hbelow 0
      have h1 := hbelow 1
      generalize fb x₀ = t at h0 h1 ⊢
      rcases t with (⟨a, b⟩ | a) | _ | _ | _ <;> simp [YPt.isJ] at h0 h1 ⊢
      omega
    obtain ⟨c, hc, hcne⟩ : ∃ c : YPt, (c = .t1 ∨ c = .t2) ∧ c ≠ fb x₀ := by
      by_cases h : fb x₀ = .t1
      · exact ⟨.t2, Or.inr rfl, by simp only [h, ne_eq, reduceCtorEq, not_false_eq_true]⟩
      · exact ⟨.t1, Or.inl rfl, Ne.symm h⟩
    have hext : competitor fb x₀ c ∘ μ = PPt.toY .t3 := by
      funext p
      rcases p with x | _
      · simp only [Function.comp_apply, competitor, YPt.isJ, hfbJ, ↓reduceIte, PPt.toY]
      · simp only [Function.comp_apply, competitor, YPt.isJ, hfbtop, Bool.false_eq_true,
          ↓reduceIte, hax₀, PPt.toY]
    have heq := huniq _ ⟨preservesIrreducibleSup_of_continuous hR
      (continuous_competitor hfb.1 x₀ hc), hext⟩
    have hx := congrFun heq x₀
    simp only [competitor, hx₀J, Bool.false_eq_true, ite_false, specLe_refl, ite_true] at hx
    exact hcne hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4380

end
end _Consolidated_006

-- Source: TbeOp3104.lean
section _Consolidated_007

/-!
# Co-sober spaces do not form a reflective subcategory of `T₀` spaces

Problem TBE-OP-3104 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.8 of the arXiv version) asks whether the co-sober spaces form a reflective full
subcategory of the `T₀` spaces. C. Shen, X. Xi and D. Zhao, *The reflectivity of some categories
of `T₀` spaces in domain theory*, Rocky Mountain J. Math. 54 (2024), Corollary 3.3 (numbering of
the arXiv version arXiv:2110.01138, whose statement was read), answered no. Their argument shows
that a reflective full subcategory of the `T₀` spaces containing a space that is not `T₁` contains
every sober space, and applies this to Wen and Xu's sober space that is not co-sober (Isbell's
lattice with the lower topology). The Lean proof takes a different route, through the
kernel-retract counterexample of Xu, Xu, Ji and Qiu (arXiv:2611.01531, an unrefereed preprint,
read directly).

* `retract_homeomorph`: the standard fact that a reflective full subcategory is closed under
  retracts, in the form needed here. If `μ : A → R` is a reflection of `A` into a class `ℋ` and
  `A` is a retract of a space `Y` in `ℋ`, then `μ` is a homeomorphism. Indeed the inclusion
  `e : A → Y` factors as `f ∘ μ`; then `g = r ∘ f` satisfies `g ∘ μ = id`, so `μ ∘ g` and the
  identity of `R` both extend `μ`, and uniqueness gives `μ ∘ g = id`.
* `disproved`: van Douwen's space `Z` is a `T₀` space that is a retract of its co-sober chain
  extension; a co-sober reflection of `Z` would therefore be homeomorphic to `Z`, making `Z`
  co-sober, which it is not.

The closure of reflective subcategories under retracts is standard category theory; its
combination with the preprint's example is the agents' own and is not stated in either paper.
Of the paper of Shen, Xi and Zhao, the definitions (Definition 1.3, reflectivity; Definition 3.1,
co-sobriety) and Corollary 3.3 with the paragraph preceding it were read; the proof of their
general theorem was not checked.

## Main results

* `retract_homeomorph`, `disproved`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3104

open SpmAndArxivSurveys CoSober CoSober.KernelExample

/-- If `μ : A → R` is a reflection of `A` into a class `ℋ` and `A` is a retract of a space `Y`
in `ℋ`, then `μ` underlies a homeomorphism `A ≃ₜ R`. -/
theorem retract_homeomorph {ℋ : ∀ (Y : Type), TopologicalSpace Y → Prop} {A R Y : Type}
    [TopologicalSpace A] [TopologicalSpace R] [TopologicalSpace Y] {μ : A → R}
    (hμ : IsReflectionIn ℋ A R μ) (hY : ℋ Y ‹_›) {e : A → Y} {r : Y → A} (he : Continuous e)
    (hr : Continuous r) (hre : ∀ a, r (e a) = a) : Nonempty (A ≃ₜ R) := by
  obtain ⟨hR, hμc, huniv⟩ := hμ
  obtain ⟨f, ⟨hfc, hfμ⟩, -⟩ := huniv Y hY e he
  let g : R → A := r ∘ f
  have hgμ : ∀ a, g (μ a) = a := fun a ↦ by
    simp only [g, Function.comp_apply]
    rw [show f (μ a) = e a from congrFun hfμ a, hre]
  have hgc : Continuous g := hr.comp hfc
  have h₁ : μ ∘ g = id := (huniv R hR μ hμc).unique
    ⟨hμc.comp hgc, funext fun a ↦ by simp only [Function.comp_apply, hgμ]⟩ ⟨continuous_id, rfl⟩
  exact ⟨⟨⟨μ, g, hgμ, fun x ↦ congrFun h₁ x⟩, hμc, hgc⟩⟩

/-- **TBE-OP-3104** fails: van Douwen's space has no reflection into the co-sober spaces. -/
theorem disproved : ¬XuZhaoCoSoberReflectiveInTop0 := by
  intro h
  obtain ⟨R, _, μ, hμ⟩ := h Z
  obtain ⟨e⟩ := retract_homeomorph hμ isCoSoberSpace_Y (ChainExt.continuous_mu z₀)
    (ChainExt.continuous_proj z₀) fun _ ↦ rfl
  exact not_isCoSoberSpace_Z (isCoSoberSpace_of_homeomorph e.symm hμ.1)

end TopologyByExample.OpenProblems.Solutions.TbeOp3104

end
end _Consolidated_007

-- Source: TbeOp3867.lean
section _Consolidated_008

/-!
# A retract of a co-sober space need not be co-sober

Problem TBE-OP-3867 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.6) asks whether every retract of a co-sober space is co-sober. Xu, Xu, Ji and Qiu,
*Kernel retracts of co-sober spaces* (arXiv:2611.01531, an unrefereed preprint, read directly),
Corollary 8.2, answer no: van Douwen's space is a retract of its chain extension, which is
co-sober, through the inclusion `ChainExt.mu` and the projection `ChainExt.proj`.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3867

open CoSober CoSober.KernelExample

/-- **TBE-OP-3867** fails: van Douwen's space is a retract of its co-sober chain extension but is
not co-sober. -/
theorem disproved : ¬SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober := fun h ↦
  not_isCoSoberSpace_Z (h Y Z (ChainExt.proj z₀) (ChainExt.mu z₀) isCoSoberSpace_Y
    (ChainExt.continuous_proj z₀) (ChainExt.continuous_mu z₀) fun _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp3867

end
end _Consolidated_008

-- Source: TbeOp4381.lean
section _Consolidated_009

/-!
# The image of a co-sober space under a kernel operator need not be co-sober

Problem TBE-OP-4381 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.5) asks whether the image of a co-sober space under a continuous map `k` with
`k ∘ k = k` and `k x` below `x` in the specialization order, with the subspace topology, is
co-sober. Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces* (arXiv:2611.01531, an
unrefereed preprint, read directly), Theorem 8.1, answer no.

Their example adjoins an infinite chain to van Douwen's countable compact `T₁` space in which any
two nonempty open sets meet; the kernel operator collapses the chain onto a point of the seed
space, and its image is a copy of the seed space, which is not co-sober. The construction is
formalized in `CoSober.ChainExt` and instantiated in `CoSober.KernelExample`.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4381

open CoSober CoSober.KernelExample

/-- **TBE-OP-4381** fails: the chain extension of van Douwen's space is co-sober, but the range of
its continuous kernel operator is homeomorphic to van Douwen's space, which is not co-sober. -/
theorem disproved : ¬SpmAndArxivSurveys.XuZhaoKernelImageCoSober := fun h ↦
  ChainExt.not_isCoSoberSpace_range_kernel z₀ not_isCoSoberSpace_Z
    (h Y (ChainExt.kernel z₀) isCoSoberSpace_Y (ChainExt.continuous_kernel z₀)
      (ChainExt.specLe_kernel z₀) (ChainExt.kernel_kernel z₀))

end TopologyByExample.OpenProblems.Solutions.TbeOp4381

end
end _Consolidated_009

-- Source: SmythRat/Basic.lean
section _Consolidated_010

/-!
# Basic facts on the Smyth hyperspace `SmythCarrier Y`

For a topological space `Y`, the catalogue's `SmythCarrier Y` (nonempty compact saturated subsets
of `Y`) carries the upper Vietoris topology `smythTopology Y`, generated by the boxes
`□U = {K | K ⊆ U}` for `U` open in `Y`. We record:

* `SmythRat.exists_box_subset`: every open set containing `K` contains a box neighbourhood of `K`;
* `SmythRat.specLE_iff`: the specialisation order (`SpecLE`) is reverse inclusion;
* `SmythRat.t0Space`: the space is `T₀`.

These are standard facts, proved here directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.SmythRat

open SpmAndArxivSurveys

attribute [local instance] smythTopology

variable {Y : Type*} [TopologicalSpace Y]

/-- The box `□U = {K | K ⊆ U}`. -/
def box (U : Set Y) : Set (SmythCarrier Y) := {K | K.val ⊆ U}

/-- Boxes of open sets are open. -/
theorem isOpen_box {U : Set Y} (hU : IsOpen U) : IsOpen (box U) :=
  CoSober.Smyth.isOpen_smyth_basic hU

/-- Every open set containing `K` contains a box `□U` with `K ⊆ U` and `U` open. -/
theorem exists_box_subset {G : Set (SmythCarrier Y)} (hG : IsOpen G) {K : SmythCarrier Y}
    (hK : K ∈ G) : ∃ U : Set Y, IsOpen U ∧ K.val ⊆ U ∧ box U ⊆ G := by
  change TopologicalSpace.GenerateOpen _ G at hG
  induction hG generalizing K with
  | basic s hs =>
    obtain ⟨U, hU, rfl⟩ := hs
    exact ⟨U, hU, hK, fun _ h ↦ h⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨U, hU, hKU, hUs⟩ := ihs hK.1
    obtain ⟨V, hV, hKV, hVt⟩ := iht hK.2
    exact ⟨U ∩ V, hU.inter hV, subset_inter hKU hKV,
      fun L hL ↦ ⟨hUs (hL.trans inter_subset_left), hVt (hL.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hKs⟩ := hK
    obtain ⟨U, hU, hKU, hUs⟩ := ih s hs hKs
    exact ⟨U, hU, hKU, fun L hL ↦ ⟨s, hs, hUs hL⟩⟩

/-- The specialisation order of the Smyth hyperspace is reverse inclusion. -/
theorem specLE_iff {K L : SmythCarrier Y} : SpecLE K L ↔ L.val ⊆ K.val :=
  CoSober.Smyth.specLe_smyth_iff

/-- The Smyth hyperspace is `T₀`. -/
theorem t0Space : T0Space (SmythCarrier Y) := by
  refine ⟨fun K L h ↦ Subtype.ext (Subset.antisymm ?_ ?_)⟩
  · exact specLE_iff.1 (specializes_iff_mem_closure.1 h.specializes)
  · exact specLE_iff.1 (specializes_iff_mem_closure.1 h.specializes')

end TopologyByExample.OpenProblems.Solutions.SmythRat

end
end _Consolidated_010

-- Source: TbeOp3868.lean
section _Consolidated_011

/-!
# TBE-OP-3868: the Smyth power space of a co-sober space need not be co-sober

We disprove `SpmAndArxivSurveys.XuZhaoSmythPowerCoSober`, Question 9.4 of Xu and Zhao, which
asks whether the Smyth power space `P_S(X)` (nonempty compact saturated sets with the upper
Vietoris topology) of every co-sober space `X` is co-sober. The negative answer is due to
Xu, Xu, Ji and Qiu, *Smyth power space of a co-sober space is not always co-sober*
(arXiv:2608.02047, preprint), Theorem 5.3; Sections 4 and 5 of the preprint were read directly.

Their construction, formalized in `SmythBlocks` and `SmythPower`, takes a compact `T₁` space `M`
with at least two points which is `k`-irreducible in itself, builds from it a co-sober `T₁` space
`X`, and shows that the upper set in `P_S(X)` of the image of `M` is a `k`-irreducible compact
saturated set that is not the upper set of a point. The preprint takes for `M` van Douwen's
compact anti-Hausdorff Fréchet space with unique sequential limits (Theorem 5.2 there, from
E. K. van Douwen, Topology Appl. 51 (1993)), which is KC and therefore `k`-irreducible in itself
(Lemmas 4.6 and 4.7 there). We use the library's formalization of van Douwen's space together
with the KC property and `k`-irreducibility proved in `CoSober.VanDouwen`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3868

open TopologyByExample.OpenProblems Solutions.CoSober

/-- **TBE-OP-3868** fails: the block space built from van Douwen's space is co-sober, but its
Smyth power space is not (Xu, Xu, Ji and Qiu, Theorem 5.3, preprint). -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoSmythPowerCoSober :=
  Smyth.not_xuZhaoSmythPowerCoSober_of
    (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
    (CoSober.VanDouwen.isKIrr_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp3868

end
end _Consolidated_011

-- Source: TbeOp4138.lean
section _Consolidated_012

/-!
# A pointwise function space into a strong `d`-space that is not a strong `d`-space

Problem TBE-OP-4138 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.11) asks whether, for a `T₀` space `X` and a strong `d`-space `Y`, the space `C(X, Y)`
of continuous maps with the topology of pointwise convergence is a strong `d`-space.

It is not. Jin, Miao and Li (arXiv:2109.11299, preprint, Example 3.2) give a strong `d`-space `L`
whose square `L × L` is not a strong `d`-space; that example is formalized in
`TbeOp3865`. Take `X` to be the two-point discrete space. Every map out of a discrete space is
continuous, and the topology of pointwise convergence is the product topology, so `C(X, L)` is
homeomorphic to `L × L`. Being a strong `d`-space is invariant under homeomorphisms, which is
proved here, so `C(X, L)` is not a strong `d`-space.

Xu and Zhao pose the question for every `T₀` space `X`, so the two-point discrete space is an
admissible instance. The reduction from the function space to the square is a short argument
from Jin, Miao and Li's example; no published reference stating this answer was found. Jin, Miao
and Li answer the product and reflectivity questions for strong `d`-spaces (Xu and Zhao's
Questions 8.10 and 8.12) but do not discuss the function-space question. The arXiv versions of
both papers were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4138

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- The specialization preorder is preserved and reflected by a homeomorphism. -/
theorem specLe_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    {x y : X} : SpecLe (e x) (e y) ↔ SpecLe x y := by
  simp only [SpecLe, ← specializes_iff_mem_closure]
  exact e.isInducing.specializes_iff

/-- Being a strong `d`-space is invariant under homeomorphisms. -/
theorem IsStrongDSpace.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsStrongDSpace X) : IsStrongDSpace Y := by
  obtain ⟨hT0, h⟩ := hX
  refine ⟨e.symm.isEmbedding.t0Space, fun D y U hD hdir hU hsub ↦ ?_⟩
  have h1 : ∀ (a : Y) (z : X), SpecLe (e.symm a) z ↔ SpecLe a (e z) := fun a z ↦ by
    rw [← specLe_homeomorph e, e.apply_symm_apply]
  have h2 : ∀ (z : X) (a : Y), SpecLe z (e.symm a) ↔ SpecLe (e z) a := fun z a ↦ by
    rw [← specLe_homeomorph e, e.apply_symm_apply]
  obtain ⟨d, hd, hdU⟩ := h (e ⁻¹' D) (e.symm y) (e ⁻¹' U)
    (by obtain ⟨d, hd⟩ := hD; exact ⟨e.symm d, by simpa using hd⟩)
    (by
      intro a ha b hb
      obtain ⟨c, hc, hac, hbc⟩ := hdir _ ha _ hb
      refine ⟨e.symm c, by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hc, ?_, ?_⟩
      · rwa [h2]
      · rwa [h2])
    (hU.preimage e.continuous)
    (by
      rintro z ⟨hzD, hzy⟩
      refine hsub ⟨fun d hd ↦ ?_, (h1 y z).1 hzy⟩
      exact (h1 d z).1 (hzD (e.symm d) (by simpa using hd)))
  refine ⟨e d, hd, ?_⟩
  rintro z ⟨hdz, hyz⟩
  have : e.symm z ∈ e ⁻¹' U :=
    hdU ⟨(h2 d z).2 (by simpa using hdz), (h1 y (e.symm z)).2 (by simpa using hyz)⟩
  simpa only [mem_preimage, Homeomorph.apply_symm_apply] using this

/-- The topology of pointwise convergence on `C(X, Y)`. -/
abbrev pointwise (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace C(X, Y) :=
  TopologicalSpace.induced (fun f : C(X, Y) ↦ (f : X → Y)) inferInstance

/-- Out of a discrete space, `C(X, Y)` with the pointwise topology is homeomorphic to the
product `X → Y`. -/
noncomputable def homeomorphFn (X Y : Type) [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] : @Homeomorph C(X, Y) (X → Y) (pointwise X Y) _ :=
  letI := pointwise X Y
  (ContinuousMap.equivFnOfDiscrete (α := X) (β := Y)).toHomeomorphOfIsInducing ⟨rfl⟩

/-- **TBE-OP-4138** fails: for the strong `d`-space `L` of Jin–Miao–Li's Example 3.2, the space
`C(Bool, L)` with the topology of pointwise convergence is not a strong `d`-space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoPointwiseFunctionSpaceStrongDSpace := by
  intro h
  have hC := h Bool TbeOp3865.L StrongD.Pt.isStrongDSpace
  exact TbeOp3865.not_isStrongDSpace_sq
    (@IsStrongDSpace.of_homeomorph _ _ (pointwise Bool TbeOp3865.L) _ (homeomorphFn _ _) hC)

end TopologyByExample.OpenProblems.Solutions.TbeOp4138

end
end _Consolidated_012

-- Source: TbeOp1772.lean
section _Consolidated_013

/-!
# A totally imperfect Hurewicz set mapping onto Cantor space under CH

Szewczak, Weiss and Zdomskyy, “Small Hurewicz and Menger sets which have large continuous
images”, arXiv:2406.12609v2, Theorem 2.1(1), (3), (4), prove this under the weaker condition
cov(N) = 𝔟 = 𝔠. The present proof specializes to CH. It enumerates open covers directly and
uses a uniform estimate on their vertical sections to obtain the Hurewicz property. The
projection is onto because the recursion visits every fiber. Omitting a point of every
uncountable closed subset rules out embedded Cantor copies.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function Topology
open TopologyByExample.CardinalCharacteristics TopologyByExample.OpenProblems
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Under CH there is a totally imperfect Hurewicz subset of the real line mapping
continuously onto Cantor space. -/
theorem ch_hurewicz_onto_cantor : SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor := by
  classical
  intro hCH
  obtain ⟨μ, hprob, hatom⟩ := Parameters.exists_measure
  let : IsProbabilityMeasure μ := hprob
  let : NullSingletonClass μ := hatom
  obtain ⟨V, hV⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := Z) hCH
  obtain ⟨x, hx⟩ := Parameters.exists_points hCH
  obtain ⟨H, hu, hH⟩ := Parameters.exists_closed hCH
  obtain ⟨X, hsur, hmiss, hcap⟩ := select_set μ (fun a ↦ normalize (V a)) x H hu
  have hb (f : X → ℕ → ℕ) (hc : Continuous f) : IsEventuallyBounded (range f) :=
    bounded_images (fun W ↦ by obtain ⟨a, rfl⟩ := hV W; exact hcap a) f hc
  obtain ⟨b⟩ := Parameters.square_homeo
  let j : X → ℝ :=
    (Subtype.val : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm ∘ b ∘ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp (b.isEmbedding.comp IsEmbedding.subtypeVal))
  let S := range j
  let e : X ≃ₜ S := hj.toHomeomorph
  let : ZeroDimensionalSpace C := (zeroDimensionalSpace_pi_nat_iff (X := Bool)).mpr inferInstance
  let : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing
    (b.isInducing.comp (IsInducing.subtypeVal.comp e.symm.isInducing))
  refine ⟨S, ?_, image_hurewicz e hb, (fun s ↦ (e.symm s).val.1), ?_, ?_⟩
  · rintro ⟨f, hf⟩
    let t : C → Z := Subtype.val ∘ e.symm ∘ f
    have ht : IsEmbedding t := IsEmbedding.subtypeVal.comp (e.symm.isEmbedding.comp hf)
    have hunc : ¬ (range t).Countable := by
      intro hc
      have hcnt := hc.preimage ht.injective
      rw [preimage_range] at hcnt
      exact Parameters.not_countable_C (countable_univ_iff.mp hcnt)
    obtain ⟨a, ha⟩ := hH (range t) (isCompact_range ht.continuous).isClosed hunc
    apply hmiss a
    rw [ha]
    rintro _ ⟨z, rfl⟩
    exact (e.symm (f z)).property
  · exact continuous_fst.comp (continuous_subtypeVal.comp e.symm.continuous)
  · intro c
    obtain ⟨a, rfl⟩ := hx c
    obtain ⟨y, hy⟩ := hsur a
    exact ⟨e ⟨(x a, y), hy⟩, by simp only [Homeomorph.symm_apply_apply]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end
end _Consolidated_013

-- Source: TbeOp2873.lean
section _Consolidated_014

/-!
# TBE-OP-2873: a characterized subgroup of the circle that is not `G_{δσ}`

We prove `SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma`: there
is a sequence of integers `u` such that the characterized subgroup `t_u(𝕋) = {z | z ^ u n → 1}`
of the circle is not a countable union of `G_δ` sets. The integer sequence
`u n = 2 ^ (n (n + 3))` works; its characterized subgroup is the one shown not to be `G_{δσ}`
for TBE-OP-3308.

*Source.* The question is D. Dikranjan and D. Impieri, *Questions on the Borel complexity of
characterized subgroups*, arXiv:1309.6228, Question 4.2 (a) (p. 12). The answer (yes) also
follows from P. Leonetti, *Complexity and Polishability of characterized subgroups on the unit
circle*, arXiv:2608.23801 (2026, preprint), Theorem 2.19 and Remark 3.11; that proof is not the
one used here. The argument formalized here (coding the set of `0`–`1` matrices with finite rows
into the circle, plus a Baire-category proof that this set is not `G_{δσ}`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2873

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.FiniteRowsCoding

/-- There is a sequence of integers whose characterized subgroup of the circle is not
`G_{δσ}`. -/
theorem proved : DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma := by
  refine ⟨fun n => (useq n : ℤ), fun ⟨G, hG, hT⟩ => not_gDeltaSigma_useq G hG ?_⟩
  simpa only [zpow_natCast] using hT

end TopologyByExample.OpenProblems.Solutions.TbeOp2873

end
end _Consolidated_014

-- Source: SmythRat/Countable.lean
section _Consolidated_015

/-!
# Countability of the Smyth hyperspace

If `Y` is second countable, so is the Smyth hyperspace `SmythCarrier Y` with the upper Vietoris
topology `smythTopology Y`: the boxes `□V`, where `V` runs over the finite unions of members of a
countable basis of `Y`, form a countable subbasis generating the topology. Indeed, a compact set
`K` inside an open set `U` is covered by finitely many basic open sets contained in `U`, so every
box `□U` is the union of the boxes `□V ⊆ □U` of this countable family.

* `SmythRat.secondCountableTopology`: `SmythCarrier Y` is second countable;
* `SmythRat.firstCountableTopology`: `SmythCarrier Y` is first countable.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SmythRat

open SpmAndArxivSurveys

attribute [local instance] smythTopology

variable {Y : Type*} [TopologicalSpace Y]

/-- A compact set inside an open set is covered by finitely many members of a basis, all contained
in the open set. -/
theorem exists_finite_basis_cover {B : Set (Set Y)} (hB : IsTopologicalBasis B) {K U : Set Y}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ s ⊆ B, s.Finite ∧ K ⊆ ⋃₀ s ∧ ⋃₀ s ⊆ U := by
  have hcov : K ⊆ ⋃ v ∈ {v ∈ B | v ⊆ U}, id v := fun x hx ↦ by
    obtain ⟨v, hvB, hxv, hvU⟩ := hB.exists_subset_of_mem_open (hKU hx) hU
    exact mem_biUnion ⟨hvB, hvU⟩ hxv
  obtain ⟨s, hs, hsf, hKs⟩ :=
    hK.elim_finite_subcover_image (fun v (hv : v ∈ {v ∈ B | v ⊆ U}) ↦ hB.isOpen hv.1) hcov
  refine ⟨s, fun v hv ↦ (hs hv).1, hsf, ?_, sUnion_subset fun v hv ↦ (hs hv).2⟩
  simpa only [sUnion_eq_biUnion] using hKs

/-- The countable family of boxes `□V`, `V` a finite union of members of `B`. -/
def finiteUnionBoxes (B : Set (Set Y)) : Set (Set (SmythCarrier Y)) :=
  (fun s ↦ box (⋃₀ s)) '' {s | s.Finite ∧ s ⊆ B}

/-- For a basis `B`, the boxes of finite unions of members of `B` generate the upper Vietoris
topology. -/
theorem smythTopology_eq_generateFrom {B : Set (Set Y)} (hB : IsTopologicalBasis B) :
    smythTopology Y = generateFrom (finiteUnionBoxes B) := by
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨s, ⟨-, hsB⟩, rfl⟩
    exact isOpen_box (isOpen_sUnion fun v hv ↦ hB.isOpen (hsB hv))
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨U, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _ (generateFrom (finiteUnionBoxes B)) _).2 fun K hK ↦ ?_
    obtain ⟨s, hsB, hsf, hKs, hsU⟩ := exists_finite_basis_cover hB K.property.2.1 hU hK
    exact ⟨box (⋃₀ s), fun L hL ↦ hL.trans hsU,
      isOpen_generateFrom_of_mem ⟨s, ⟨hsf, hsB⟩, rfl⟩, hKs⟩

variable [SecondCountableTopology Y]

/-- The Smyth hyperspace of a second-countable space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology (SmythCarrier Y) := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis Y
  exact ⟨⟨finiteUnionBoxes B, (countable_ofPred_finite_subset hBc).image _,
    smythTopology_eq_generateFrom hB⟩⟩

/-- The Smyth hyperspace of a second-countable space is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (SmythCarrier Y) := by
  have := secondCountableTopology (Y := Y)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.SmythRat

end
end _Consolidated_015

-- Source: SmythRat/Rat.lean
section _Consolidated_016

/-!
# The Smyth hyperspace of the rationals is not core-compact, locally compact or Baire

Let `P = SmythCarrier ℚ` (the nonempty compact subsets of `ℚ`) with the upper Vietoris topology.

* `SmythRat.not_coreCompactSpace_of_forall_cover` and
  `SmythRat.not_locallyCompactSpace_of_forall_cover`: if every open neighbourhood `W` of some
  point admits an open cover of the whole space with no finite subfamily covering `W`, the space
  is neither core-compact nor locally compact.
* `SmythRat.exists_cover_no_finite_subcover`: the point `{0}` of `P` has this property. Given
  `W ⊇ □V`, choose a closed ball `C ⊆ V` (not compact, as compact subsets of `ℚ` have empty
  interior) and an open cover `(Oᵢ)` of `C` with no finite subcover; the boxes
  `□(⋃_{i ∈ s} Oᵢ ∪ Cᶜ)`, `s` finite, cover `P` and no finitely many of them cover `□V`.
* `SmythRat.not_coreCompactSpace`, `SmythRat.not_locallyCompactSpace`.
* `SmythRat.not_baireSpace`: the boxes `□(ℚ ∖ {r})`, `r ∈ ℚ`, are countably many dense open sets
  with empty intersection.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the form of the cover through a non-compact closed
ball (in place of a sequence of rationals converging to an irrational) is the agents' own. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.SmythRat

open SpmAndArxivSurveys

attribute [local instance] smythTopology

section General

variable {X : Type*} [TopologicalSpace X]

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not core-compact. -/
theorem not_coreCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ CoreCompactSpace X := by
  intro hc
  obtain ⟨V, hV, hxV, -, hwb⟩ := hc.exists_wayBelowOpen univ isOpen_univ x trivial
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h V hV hxV
  obtain ⟨ℱ, hℱ, hfin, hVℱ⟩ := hwb 𝒰 h𝒰o h𝒰
  exact hno ℱ hℱ hfin hVℱ

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not locally compact. -/
theorem not_locallyCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ LocallyCompactSpace X := by
  intro hl
  obtain ⟨s, hs, -, hsc⟩ := hl.local_compact_nhds x univ Filter.univ_mem
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h (interior s) isOpen_interior (mem_interior_iff_mem_nhds.2 hs)
  obtain ⟨ℱ, hℱ, hfin, hsℱ⟩ := hsc.elim_finite_subcover_image (c := id) h𝒰o
    (by simpa only [id_eq, ← sUnion_eq_biUnion] using (subset_univ s).trans h𝒰)
  exact hno ℱ hℱ hfin (interior_subset.trans (by simpa only [id_eq, ← sUnion_eq_biUnion] using hsℱ))

end General

/-- The point `{q}` of the Smyth hyperspace of `ℚ`. -/
def singletonPt (q : ℚ) : SmythCarrier ℚ :=
  ⟨{q}, singleton_nonempty q, isCompact_singleton, CoSober.isSaturatedSet_of_t1Space _⟩

instance : Nonempty (SmythCarrier ℚ) := ⟨singletonPt 0⟩

/-- Every open neighbourhood `W` of `{0}` in the Smyth hyperspace of `ℚ` admits an open cover of
the whole space with no finite subfamily covering `W`. -/
theorem exists_cover_no_finite_subcover (W : Set (SmythCarrier ℚ)) (hW : IsOpen W)
    (h0 : singletonPt 0 ∈ W) : ∃ 𝒰 : Set (Set (SmythCarrier ℚ)), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ := by
  obtain ⟨V, hV, h0V, hVW⟩ := exists_box_subset hW h0
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV 0 (h0V rfl)
  set C : Set ℚ := Metric.closedBall 0 (ε / 2) with hC
  have hCV : C ⊆ V := (Metric.closedBall_subset_ball (by linarith)).trans hεV
  have hCc : ¬ IsCompact C := by
    intro hc
    have h := Rat.interior_compact_eq_empty hc
    have : (0 : ℚ) ∈ interior C :=
      Metric.ball_subset_interior_closedBall (Metric.mem_ball_self (by linarith))
    simp only [h, mem_empty_iff_false] at this
  obtain ⟨ι, O, hOo, hCO, hno⟩ : ∃ (ι : Type) (O : ι → Set ℚ), (∀ i, IsOpen (O i)) ∧
      C ⊆ ⋃ i, O i ∧ ∀ t : Finset ι, ¬ C ⊆ ⋃ i ∈ t, O i := by
    by_contra! H
    exact hCc (isCompact_of_finite_subcover fun O hO hCO ↦ H _ O hO hCO)
  let f : Finset ι → Set (SmythCarrier ℚ) := fun s ↦ box ((⋃ i ∈ s, O i) ∪ Cᶜ)
  refine ⟨f '' univ, ?_, ?_, ?_⟩
  · rintro _ ⟨s, -, rfl⟩
    exact isOpen_box ((isOpen_biUnion fun i _ ↦ hOo i).union
      Metric.isClosed_closedBall.isOpen_compl)
  · intro K _
    have hKC : IsCompact (K.val ∩ C) := K.property.2.1.inter_right Metric.isClosed_closedBall
    obtain ⟨t, ht⟩ := hKC.elim_finite_subcover O hOo (inter_subset_right.trans hCO)
    refine ⟨f t, ⟨t, mem_univ _, rfl⟩, fun y hy ↦ ?_⟩
    by_cases hyC : y ∈ C
    · exact Or.inl (ht ⟨hy, hyC⟩)
    · exact Or.inr hyC
  · intro ℱ hℱ hfin hWℱ
    obtain ⟨S, -, hS, hWS⟩ := (exists_subset_image_finite_and (p := fun t ↦ W ⊆ ⋃₀ t)).1
      ⟨ℱ, hℱ, hfin, hWℱ⟩
    classical
    refine hno (hS.toFinset.sup id) fun c hc ↦ ?_
    have hmem : singletonPt c ∈ W := hVW (singleton_subset_iff.2 (hCV hc))
    obtain ⟨_, ⟨s, hsS, rfl⟩, hcs⟩ := hWS hmem
    rcases hcs rfl with hcO | hcC
    · obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 hcO
      refine mem_iUnion₂.2 ⟨i, ?_, hci⟩
      exact Finset.le_sup (f := id) (hS.mem_toFinset.2 hsS) hi
    · exact absurd hc hcC

/-- The Smyth hyperspace of `ℚ` is not core-compact. -/
theorem not_coreCompactSpace : ¬ TopologyByExample.CoreCompactSpace (SmythCarrier ℚ) :=
  not_coreCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- The Smyth hyperspace of `ℚ` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace (SmythCarrier ℚ) :=
  not_locallyCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- For `r ∈ ℚ`, the box `□(ℚ ∖ {r})` is dense in the Smyth hyperspace of `ℚ`. -/
theorem dense_box_compl_singleton (r : ℚ) : Dense (box ({r}ᶜ : Set ℚ)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨K, hK⟩ ↦ ?_
  obtain ⟨V, hV, hKV, hVU⟩ := exists_box_subset hU hK
  obtain ⟨v, hv⟩ := K.property.1
  obtain ⟨s, hsV, hsr⟩ :=
    (dense_compl_singleton r).inter_open_nonempty V hV ⟨v, hKV hv⟩
  exact ⟨singletonPt s, hVU (singleton_subset_iff.2 hsV), singleton_subset_iff.2 hsr⟩

/-- The Smyth hyperspace of `ℚ` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace (SmythCarrier ℚ) := by
  intro _
  have hd : Dense (⋂ r : ℚ, box ({r}ᶜ : Set ℚ)) :=
    dense_iInter_of_isOpen (fun r ↦ isOpen_box isClosed_singleton.isOpen_compl)
      dense_box_compl_singleton
  obtain ⟨K, hK⟩ := hd.nonempty
  obtain ⟨r, hr⟩ := K.property.1
  exact hK _ ⟨r, rfl⟩ hr rfl

end TopologyByExample.OpenProblems.Solutions.SmythRat

end
end _Consolidated_016

-- Source: SmythRat/Scott.lean
section _Consolidated_017

/-!
# The Smyth hyperspace of a metric space carries the Scott topology

For a metric space `Y`, the upper Vietoris topology on the Smyth hyperspace `SmythCarrier Y`
(nonempty compact subsets of `Y`, ordered by reverse inclusion) coincides with the Scott topology
of its specialisation order.

* Open sets are Scott open (this holds for any Hausdorff `Y`): if a filtered family `D` of
  nonempty compact sets has least upper bound `s` in an open set, then `s` lies in a box `□U`, the
  intersection of `D` is contained in `s ⊆ U`, and by compactness some member of `D` lies in `U`.
* Scott-open sets are open: if a Scott-open `G ∋ K` contained no box neighbourhood of `K`, pick
  `Lₙ ∉ G` inside the `1/(n+1)`-thickening of `K`. The sets `Mₙ = K ∪ ⋃_{j ≥ n} Lⱼ` are compact
  (`isCompact_union_iUnion_of_thickening`), decrease, and have intersection `K`
  (`iInter_union_iUnion_of_thickening_subset`), so `K` is their least upper bound; Scott openness
  puts some `Mₙ` in `G`, and then `Lₙ ⊆ Mₙ` is in `G` as well, a contradiction.

The main result is `SmythRat.scottTopologySpace`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.SmythRat

open SpmAndArxivSurveys

attribute [local instance] smythTopology

section T2

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- Open sets of the Smyth hyperspace of a Hausdorff space are Scott open for its specialisation
order. -/
theorem isScottOpenSpec_of_isOpen {G : Set (SmythCarrier Y)} (hG : IsOpen G) :
    IsScottOpenSpec G := by
  refine ⟨IsOpen.isSaturated hG, fun D hD hdir s hs hsG ↦ ?_⟩
  obtain ⟨U, hU, hsU, hUG⟩ := exists_box_subset hG hsG
  obtain ⟨d₀, hd₀⟩ := hD
  have : Nonempty D := ⟨⟨d₀, hd₀⟩⟩
  have hdir' : Directed (· ⊇ ·) fun d : D ↦ d.val.val := fun a b ↦ by
    obtain ⟨c, hc, hac, hbc⟩ := hdir a a.property b b.property
    exact ⟨⟨c, hc⟩, specLE_iff.1 hac, specLE_iff.1 hbc⟩
  have hI : (⋂ d : D, d.val.val).Nonempty :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hdir'
      (fun d ↦ d.val.property.1) (fun d ↦ d.val.property.2.1)
      (fun d ↦ d.val.property.2.1.isClosed)
  have hIc : IsCompact (⋂ d : D, d.val.val) :=
    d₀.property.2.1.of_isClosed_subset
      (isClosed_iInter fun d ↦ d.val.property.2.1.isClosed)
      (iInter_subset (fun d : D ↦ d.val.val) ⟨d₀, hd₀⟩)
  let I : SmythCarrier Y := ⟨_, hI, hIc, CoSober.isSaturatedSet_of_t1Space _⟩
  have hIs : I.val ⊆ s.val := specLE_iff.1 <| hs.2 I fun d hd ↦
    specLE_iff.2 (iInter_subset (fun d : D ↦ d.val.val) ⟨d, hd⟩)
  obtain ⟨d, hd⟩ :=
    exists_subset_nhds_of_isCompact hdir' (fun d ↦ d.val.property.2.1)
      (hU.mem_nhdsSet.2 (hIs.trans hsU))
  exact ⟨d.val, d.property, hUG hd⟩

end T2

variable {Y : Type*} [MetricSpace Y]

/-- If compact sets `Lⱼ` lie in the `1/(j+1)`-thickenings of a compact set `K`, then
`K ∪ ⋃_{j ≥ n} Lⱼ` is compact. -/
theorem isCompact_union_iUnion_of_thickening {K : Set Y} (hK : IsCompact K) {L : ℕ → Set Y}
    (hL : ∀ j, IsCompact (L j)) (hLK : ∀ j, L j ⊆ thickening (1 / ((j : ℝ) + 1)) K) (n : ℕ) :
    IsCompact (K ∪ ⋃ j ≥ n, L j) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hK.elim_finite_subcover U hU (subset_union_left.trans hcov)
  obtain ⟨δ, hδ, hδV⟩ := hK.exists_thickening_subset_open (isOpen_biUnion fun i _ ↦ hU i) ht₀
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  have hfin : IsCompact (⋃ j ∈ Finset.Ico n N, L j) :=
    (Finset.Ico n N).isCompact_biUnion fun j _ ↦ hL j
  obtain ⟨t₁, ht₁⟩ := hfin.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact hcov (Or.inr (mem_iUnion₂.2 ⟨j, (Finset.mem_Ico.1 hj).1, hxj⟩))
  refine ⟨t₀ ∪ t₁, ?_⟩
  rintro x (hx | hx)
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
  rcases lt_or_ge j N with hjN | hjN
  · obtain ⟨i, hi, hxi⟩ :=
      mem_iUnion₂.1 (ht₁ (mem_iUnion₂.2 ⟨j, Finset.mem_Ico.2 ⟨hj, hjN⟩, hxj⟩))
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hi, hxi⟩
  · have hle : 1 / ((j : ℝ) + 1) ≤ δ :=
      le_trans (by gcongr) hN.le
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hδV (thickening_mono hle K (hLK j hxj)))
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩

/-- If sets `Lⱼ` lie in the `1/(j+1)`-thickenings of a nonempty closed set `K`, then the
intersection over `n` of `K ∪ ⋃_{j ≥ n} Lⱼ` is contained in `K`. -/
theorem iInter_union_iUnion_of_thickening_subset {K : Set Y} (hK : IsClosed K)
    (hne : K.Nonempty) {L : ℕ → Set Y}
    (hLK : ∀ j, L j ⊆ thickening (1 / ((j : ℝ) + 1)) K) :
    ⋂ n, (K ∪ ⋃ j ≥ n, L j) ⊆ K := by
  intro x hx
  by_contra hxK
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt ((hK.notMem_iff_infDist_pos hne).1 hxK)
  rcases mem_iInter.1 hx N with h | h
  · exact hxK h
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
  have h₁ := (mem_thickening_iff_infDist_lt hne).1 (hLK j hxj)
  have h₂ : 1 / ((j : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
  linarith

/-- Scott-open sets of the Smyth hyperspace of a metric space are open. -/
theorem isOpen_of_isScottOpenSpec {G : Set (SmythCarrier Y)} (hG : IsScottOpenSpec G) :
    IsOpen G := by
  refine isOpen_iff_forall_mem_open.2 fun K hK ↦ ?_
  by_contra hno
  push Not at hno
  have hL : ∀ n : ℕ, ∃ L : SmythCarrier Y,
      L.val ⊆ thickening (1 / ((n : ℝ) + 1)) K.val ∧ L ∉ G := by
    intro n
    by_contra h
    push Not at h
    exact hno (box (thickening (1 / ((n : ℝ) + 1)) K.val)) (fun L hL ↦ h L hL)
      (isOpen_box isOpen_thickening) (self_subset_thickening (by positivity) _)
  choose L hLK hLG using hL
  let M : ℕ → SmythCarrier Y := fun n ↦
    ⟨K.val ∪ ⋃ j ≥ n, (L j).val, K.property.1.mono subset_union_left,
      isCompact_union_iUnion_of_thickening K.property.2.1 (fun j ↦ (L j).property.2.1) hLK n,
      CoSober.isSaturatedSet_of_t1Space _⟩
  have hanti : ∀ {m n : ℕ}, m ≤ n → (M n).val ⊆ (M m).val := fun hmn ↦
    union_subset_union_right _ (iUnion₂_mono' fun j hj ↦ ⟨j, hmn.trans hj, subset_rfl⟩)
  have hdir : DirectedOn SpecLE (range M) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨M (max i j), mem_range_self _, specLE_iff.2 (hanti (le_max_left i j)),
      specLE_iff.2 (hanti (le_max_right i j))⟩
  have hlub : IsSpecLUB (range M) K := by
    refine ⟨?_, fun u hu ↦ specLE_iff.2 ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact specLE_iff.2 subset_union_left
    · exact (subset_iInter fun n ↦ specLE_iff.1 (hu (M n) (mem_range_self n))).trans
        (iInter_union_iUnion_of_thickening_subset K.property.2.1.isClosed K.property.1 hLK)
  obtain ⟨_, ⟨n, rfl⟩, hnG⟩ := hG.2 (range M) (range_nonempty M) hdir K hlub hK
  refine hLG n (isSaturated_iff_forall_specLE.1 hG.1 _ hnG _ (specLE_iff.2 ?_))
  exact subset_union_of_subset_right
    (subset_iUnion₂ (s := fun j (_ : j ≥ n) ↦ (L j).val) n le_rfl) _

/-- The Smyth hyperspace of a metric space carries the Scott topology of its specialisation
order. -/
theorem scottTopologySpace : ScottTopologySpace (SmythCarrier Y) :=
  ⟨fun _ ↦ ⟨isScottOpenSpec_of_isOpen, isOpen_of_isScottOpenSpec⟩⟩

end TopologyByExample.OpenProblems.Solutions.SmythRat

end
end _Consolidated_017

-- Source: SmythRat/Sober.lean
section _Consolidated_018

/-!
# The Smyth hyperspace of a regular Hausdorff space is sober

Let `Y` be a regular Hausdorff space and `SmythCarrier Y` its Smyth hyperspace (nonempty compact
subsets of `Y`, with the upper Vietoris topology generated by the boxes `□U = {K | K ⊆ U}`).
We prove:

* `SmythRat.soberSpace`: `SmythCarrier Y` is sober;
* `SmythRat.wellFilteredSpace`: `SmythCarrier Y` is well-filtered.

For an irreducible closed set `F` of the hyperspace, let `H` be the family of open sets of `Y`
containing some member of `F` (`SmythRat.openFilter`). It is closed under finite intersections
(by irreducibility of `F`), and by regularity every member of `H` contains the closure of a
smaller member. Compactness then shows that every open set containing `A = ⋂ H` lies in `H`
(`SmythRat.mem_openFilter_of_sInter_subset`); hence `A` is nonempty and compact, `A ∈ F`, and
`A ⊆ L` for every `L ∈ F`. Since the specialisation order is reverse inclusion, `A` is a generic
point of `F`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.SmythRat

open SpmAndArxivSurveys

attribute [local instance] smythTopology

variable {Y : Type*} [TopologicalSpace Y] {F : Set (SmythCarrier Y)}

/-- For a set `F` of points of the Smyth hyperspace, the open sets of `Y` containing some member
of `F`. -/
def openFilter (F : Set (SmythCarrier Y)) : Set (Set Y) :=
  {U | IsOpen U ∧ ∃ K ∈ F, K.val ⊆ U}

/-- If `F` is nonempty, the whole space belongs to `openFilter F`. -/
theorem univ_mem_openFilter (hF : F.Nonempty) : univ ∈ openFilter F :=
  ⟨isOpen_univ, hF.some, hF.some_mem, subset_univ _⟩

/-- `openFilter F` is upward closed among open sets. -/
theorem openFilter_mono {U V : Set Y} (hU : U ∈ openFilter F) (hV : IsOpen V) (hUV : U ⊆ V) :
    V ∈ openFilter F :=
  let ⟨_, K, hK, hKU⟩ := hU
  ⟨hV, K, hK, hKU.trans hUV⟩

/-- If `F` is preirreducible, `openFilter F` is closed under binary intersections. -/
theorem inter_mem_openFilter (hF : IsPreirreducible F) {U V : Set Y} (hU : U ∈ openFilter F)
    (hV : V ∈ openFilter F) : U ∩ V ∈ openFilter F := by
  obtain ⟨hUo, K, hK, hKU⟩ := hU
  obtain ⟨hVo, L, hL, hLV⟩ := hV
  obtain ⟨M, hMF, hMU, hMV⟩ :=
    hF (box U) (box V) (isOpen_box hUo) (isOpen_box hVo) ⟨K, hK, hKU⟩ ⟨L, hL, hLV⟩
  exact ⟨hUo.inter hVo, M, hMF, subset_inter hMU hMV⟩

/-- If `F` is irreducible, `openFilter F` is closed under finite intersections. -/
theorem sInter_mem_openFilter (hF : IsIrreducible F) {s : Set (Set Y)} (hs : s.Finite)
    (hsH : s ⊆ openFilter F) : ⋂₀ s ∈ openFilter F := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa only [sInter_empty] using univ_mem_openFilter hF.nonempty
  | @insert V s _ _ ih =>
    rw [sInter_insert]
    exact inter_mem_openFilter hF.isPreirreducible (hsH (mem_insert _ _))
      (ih ((subset_insert _ _).trans hsH))

/-- In a regular space, every member of `openFilter F` contains the closure of another member. -/
theorem exists_closure_subset_of_mem_openFilter [RegularSpace Y] {U : Set Y}
    (hU : U ∈ openFilter F) : ∃ V ∈ openFilter F, closure V ⊆ U := by
  obtain ⟨hUo, K, hK, hKU⟩ := hU
  obtain ⟨V, hVo, hKV, hVU⟩ := K.property.2.1.exists_isOpen_closure_subset (hUo.mem_nhdsSet.2 hKU)
  exact ⟨V, ⟨hVo, K, hK, hKV⟩, hVU⟩

/-- In a regular space, for irreducible `F`, every open set containing `⋂₀ openFilter F` belongs
to `openFilter F`. -/
theorem mem_openFilter_of_sInter_subset [RegularSpace Y] (hF : IsIrreducible F) {U : Set Y}
    (hUo : IsOpen U) (hU : ⋂₀ openFilter F ⊆ U) : U ∈ openFilter F := by
  obtain ⟨K, hK⟩ := hF.nonempty
  have hcov : K.val ⊆ ⋃ V ∈ openFilter F, U ∪ (closure V)ᶜ := by
    intro x _
    by_cases hxU : x ∈ U
    · exact mem_biUnion (univ_mem_openFilter hF.nonempty) (Or.inl hxU)
    · obtain ⟨V, hV, hxV⟩ : ∃ V ∈ openFilter F, x ∉ V := by
        by_contra! h
        exact hxU (hU (mem_sInter.2 h))
      obtain ⟨W, hW, hWV⟩ := exists_closure_subset_of_mem_openFilter hV
      exact mem_biUnion hW (Or.inr fun hxW ↦ hxV (hWV hxW))
  obtain ⟨b, hbH, hb, hKb⟩ := K.property.2.1.elim_finite_subcover_image
    (fun V _ ↦ hUo.union isClosed_closure.isOpen_compl) hcov
  have hWo : IsOpen (U ∪ ⋃ V ∈ b, (closure V)ᶜ) :=
    hUo.union (isOpen_biUnion fun V _ ↦ isClosed_closure.isOpen_compl)
  have hKW : K.val ⊆ U ∪ ⋃ V ∈ b, (closure V)ᶜ := by
    refine hKb.trans (iUnion₂_subset fun V hV ↦ union_subset subset_union_left ?_)
    exact subset_union_of_subset_right
      (subset_biUnion_of_mem (u := fun V ↦ (closure V)ᶜ) hV) _
  refine openFilter_mono (inter_mem_openFilter hF.isPreirreducible ⟨hWo, K, hK, hKW⟩
    (sInter_mem_openFilter hF hb hbH)) hUo ?_
  rintro x ⟨hxU | hx, hxb⟩
  · exact hxU
  · obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.1 hx
    exact absurd (subset_closure (hxb V hV)) hxV

/-- In a regular space, for irreducible `F`, the set `⋂₀ openFilter F` is nonempty. -/
theorem sInter_openFilter_nonempty [RegularSpace Y] (hF : IsIrreducible F) :
    (⋂₀ openFilter F).Nonempty := by
  by_contra h
  obtain ⟨-, K, -, hK⟩ := mem_openFilter_of_sInter_subset hF isOpen_empty
    (not_nonempty_iff_eq_empty.1 h).subset
  exact K.property.1.ne_empty (subset_empty_iff.1 hK)

/-- In a regular space, for irreducible `F`, the set `⋂₀ openFilter F` is compact. -/
theorem isCompact_sInter_openFilter [RegularSpace Y] (hF : IsIrreducible F) :
    IsCompact (⋂₀ openFilter F) := by
  refine isCompact_of_finite_subcover fun U hUo hsub ↦ ?_
  obtain ⟨-, K, hK, hKU⟩ := mem_openFilter_of_sInter_subset hF (isOpen_iUnion hUo) hsub
  obtain ⟨t, ht⟩ := K.property.2.1.elim_finite_subcover U hUo hKU
  have hmem : (⋃ i ∈ t, U i) ∈ openFilter F := ⟨isOpen_biUnion fun i _ ↦ hUo i, K, hK, ht⟩
  exact ⟨t, sInter_subset_of_mem hmem⟩

/-- For irreducible `F` in the Smyth hyperspace of a regular `T₁` space, the point
`⋂₀ openFilter F` of the hyperspace (it is shown below to be a generic point of the closure
of `F`). -/
noncomputable def genericPt [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F) :
    SmythCarrier Y :=
  ⟨⋂₀ openFilter F, sInter_openFilter_nonempty hF, isCompact_sInter_openFilter hF,
    CoSober.isSaturatedSet_of_t1Space _⟩

/-- `genericPt hF` lies in `F` when `F` is closed. -/
theorem genericPt_mem [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F) (hFc : IsClosed F) :
    genericPt hF ∈ F := by
  by_contra h
  obtain ⟨U, hUo, hAU, hUF⟩ := exists_box_subset hFc.isOpen_compl h
  obtain ⟨-, K, hK, hKU⟩ := mem_openFilter_of_sInter_subset hF hUo hAU
  exact hUF hKU hK

/-- `genericPt hF` is contained in every member of `F`. -/
theorem genericPt_subset [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F) {L : SmythCarrier Y}
    (hL : L ∈ F) : (genericPt hF).val ⊆ L.val := by
  intro x hx
  by_contra hxL
  have hmem : ({x}ᶜ : Set Y) ∈ openFilter F :=
    ⟨isOpen_compl_singleton, L, hL, fun y hy hyx ↦ hxL (hyx ▸ hy)⟩
  exact hx _ hmem (mem_singleton x)

/-- `genericPt hF` is a generic point of the irreducible closed set `F`. -/
theorem isGenericPoint_genericPt [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F)
    (hFc : IsClosed F) : IsGenericPoint (genericPt hF) F := by
  refine isGenericPoint_def.2 (Subset.antisymm ?_ fun L hL ↦ ?_)
  · exact closure_minimal (singleton_subset_iff.2 (genericPt_mem hF hFc)) hFc
  · exact specLE_iff.2 (genericPt_subset hF hL)

/-- The Smyth hyperspace of a regular Hausdorff space is sober. -/
theorem soberSpace [T2Space Y] [RegularSpace Y] : SoberSpace (SmythCarrier Y) :=
  { sober := fun hF hFc ↦ ⟨_, isGenericPoint_genericPt hF hFc⟩
    toT0Space := t0Space }

/-- The Smyth hyperspace of a regular Hausdorff space is well-filtered. -/
theorem wellFilteredSpace [T2Space Y] [RegularSpace Y] : WellFilteredSpace (SmythCarrier Y) :=
  haveI := soberSpace (Y := Y)
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.SmythRat

end
end _Consolidated_018

-- Source: TbeOp2446.lean
section _Consolidated_019

/-!
# TBE-OP-2446: `F_σ` characterized subgroups of the circle are countable

For `u : ℕ → ℤ` with infinitely many nonzero terms, if the characterized subgroup
`t_u(𝕋) = {z ∈ 𝕋 | z ^ (u n) → 1}` is an `F_σ`-subset of the circle then it is countable.

The circle `Circle` is identified with the additive circle `ℝ / ℤ` by the homeomorphism
`x ↦ exp(2πix)`, which carries `n • x` to `z ^ n`; the statement for the additive circle is
`TopologyByExample.CharacterizedFSigma.charSet_countable`.

The question is Question 4.4 of D. Dikranjan and D. Impieri, *Questions on the Borel complexity
of characterized subgroups*, arXiv:1309.6228. The answer also follows from P. Leonetti,
*Complexity and Polishability of characterized subgroups on the unit circle*,
arXiv:2608.23801 (2026, preprint), Theorem 2.19 and the remark after it. The argument
formalized here (a Baire-category argument in the complete metric
`N(x) = max(‖x‖, sup_n ‖u n • x‖)` followed by a block-sum construction) was proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2446

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.CharacterizedFSigma

/-- An `F_σ` characterized subgroup `t_u(𝕋)` of the circle, for `u` not eventually zero, is
countable. -/
theorem proved : DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable := by
  intro u hu ⟨F, hF, hA⟩
  set A := {z : Circle | Tendsto (fun n => z ^ (u n)) atTop (𝓝 1)} with hAdef
  let e : UnitAddCircle ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
  have he : ∀ x, e x = AddCircle.toCircle x := AddCircle.homeomorphCircle_apply _
  have hpre : charSet u = e ⁻¹' A := by
    ext x
    change Tendsto (fun n => u n • x) atTop (𝓝 0) ↔ Tendsto (fun n => e x ^ (u n)) atTop (𝓝 1)
    have hcomp : (fun n => e x ^ (u n)) = e ∘ fun n => u n • x := by
      funext n
      simp only [he, Function.comp_apply, AddCircle.toCircle_zsmul]
    have h1 : (1 : Circle) = e 0 := by simp only [he, AddCircle.toCircle_zero]
    rw [hcomp, h1]
    exact e.isInducing.tendsto_nhds_iff
  have hH : charSet u = ⋃ m, e ⁻¹' F m := by rw [hpre, hA, preimage_iUnion]
  have hc := charSet_countable hu (fun m => (hF m).preimage e.continuous) hH
  rw [hpre] at hc
  simpa only [e.surjective.image_preimage] using hc.image e

end TopologyByExample.OpenProblems.Solutions.TbeOp2446

end
end _Consolidated_019
