/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4380.General
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.Order.UpperLowerSetTopology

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
  · simp at hx
  · simp at hx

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
    simp
  · rcases z with (⟨a, b⟩ | a) | _
    · have := hz _ ⟨b + 1, rfl⟩
      simp at this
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
    · simp at hmz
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
    simp
  · rcases z with (⟨a, b⟩ | a) | _ | _ | _
    · have := hz ⟨b + 1, rfl⟩
      simp at this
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
    simp at this
  · -- `s = t2`: every point of `F` lies below `t1`
    have := hlub t1 fun x hx => by
      have h₁ := hub x hx
      have h₂ := hne' x hx
      rcases x with _ | _ | _ | _ <;> simp at h₁ h₂ ⊢
    simp at this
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
        simp at this
    · have := hlub t2 fun x hx => by
        rcases x with _ | _ | _ | _
        all_goals simp_all
      simp at this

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
