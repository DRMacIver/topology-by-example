/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupExhaust
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Compactness.Compact

/-!
# Free families in the compact Boolean cube

We pass from the finitely supported matrix group to its compact completion.
The reserve condition uses continuous characters on this cube. Clearing a
point now costs at most one reserve row, even for points of infinite support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)


/-- The compact metrizable Boolean cube. -/
abbrev K := D → F

/-- A Boolean character, without a continuity requirement. -/
abbrev Char := K →+ F

/-- One nonzero entry in the matrix. -/
def unit (t : D) : K := fun s ↦ if t = s then 1 else 0

/-- The basis vectors from one row. -/
def row (n : ℕ) : Set K := range fun m ↦ unit (n, m)

/-- A coordinate functional on the cube. -/
def read (t : D) : Char where
  toFun x := x t
  map_zero' := rfl
  map_add' _ _ := rfl

theorem read_unit (s t : D) : read s (unit t) = if t = s then 1 else 0 := rfl

theorem unit_injective : Injective unit := by
  intro s t h
  by_contra hn
  have he := congrArg (read t) h
  simp only [read_unit, ite_eq_right hn, ↓reduceIte] at he
  exact (by decide : (0 : F) ≠ 1) he

theorem continuous_read (t : D) : Continuous (read t) := continuous_apply t

theorem null_units : Tendsto unit cofinite (𝓝 0) := by
  refine tendsto_pi_nhds.mpr fun t ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [show {t}ᶜ ∈ (cofinite : Filter D) by simp] with s hs
  exact (ite_eq_right (show s ≠ t from hs)).symm

/-- The masks still read a large set of basis rows after killing all of P. -/
def Free (P : Set K) : Prop :=
  ∃ R ∈ reserve, ∃ L : Pos R → Char, (∀ i, Continuous (L i)) ∧
    (∀ i, ∀ x ∈ P, L i x = 0) ∧ ∀ i j : Pos R, L i (unit j.val) = read i.val (unit j.val)

/-- Any finite union of members of the family satisfies the reserve condition. -/
def Good (A : Set (Set K)) : Prop := ∀ H ⊆ A, H.Finite → Free (⋃₀ H)

/-- A finite subfamily and finitely many extra points force vanishing on T. -/
def Controlled (A : Set (Set K)) (T : Set K) : Prop :=
  ∃ H ⊆ A, H.Finite ∧ ∃ E : Set K, E.Finite ∧
    ∀ c : Char, Continuous c → (∀ x ∈ ⋃₀ H ∪ E, c x = 0) → ∀ x ∈ T, c x = 0

variable {A : Set (Set K)} {P Q : Set K}

theorem Free.mono (h : Free Q) (hp : P ⊆ Q) : Free P := by
  obtain ⟨R, hr, L, hm, hk, he⟩ := h
  exact ⟨R, hr, L, hm, fun i x hx ↦ hk i x (hp hx), he⟩

theorem Free.insert (h : Free P) (x : K) : Free (insert x P) := by
  obtain ⟨R, hr, L, hm, hk, he⟩ := h
  by_cases hx : ∀ t, L t x = 0
  · refine ⟨R, hr, L, hm, ?_, he⟩
    rintro i y (rfl | hy)
    · exact hx i
    exact hk i y hy
  obtain ⟨a, ha⟩ := not_forall.mp hx
  let S := R \ {a.val.1}
  have hs : S ∈ reserve :=
    inter_mem hr (reserve_large (eventually_ne_atTop a.val.1))
  let j (i : Pos S) : Pos R := ⟨i.val, i.property.1⟩
  let M (i : Pos S) := if L (j i) x = 0 then L (j i) else L (j i) - L a
  refine ⟨S, hs, M, ?_, ?_, ?_⟩
  · intro i
    unfold M
    split
    · exact hm _
    exact (hm _).sub (hm _)
  · rintro i y (rfl | hy)
    · unfold M
      split
      · assumption
      next hn =>
        rw [AddMonoidHom.sub_apply, RamseyGroup.eq_one hn, RamseyGroup.eq_one ha, sub_self]
    unfold M
    split
    · exact hk _ _ hy
    rw [AddMonoidHom.sub_apply, hk _ _ hy, hk _ _ hy, sub_self]
  intro i k
  have hn : (j k).val ≠ a.val := fun he ↦ k.property.2 (congrArg Prod.fst he)
  change M i (unit (j k).val) = read (j i).val (unit (j k).val)
  unfold M
  split
  · exact he _ _
  rw [AddMonoidHom.sub_apply, he, he a, read_unit a.val, ite_eq_right hn, sub_zero]

theorem Free.finite (h : Free P) (hq : Q.Finite) : Free (P ∪ Q) := by
  induction Q, hq using Set.Finite.induction_on with
  | empty => simpa using h
  | @insert x S _ _ ih => rw [union_insert]; exact ih.insert x

theorem Free.misses_row (h : Free P) : ∃ n, Disjoint P (row n) := by
  obtain ⟨R, hr, L, _, hk, he⟩ := h
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hr
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro _ hx ⟨m, rfl⟩
  let i : Pos R := ⟨(n, m), hn⟩
  have h' := (hk i _ hx).symm.trans (he i i)
  simp only [read_unit, ↓reduceIte] at h'
  exact (by decide : (0 : F) ≠ 1) h'

theorem Good.controlled (hg : Good A) (h : Controlled A P) : Free P := by
  obtain ⟨H, ha, hh, E, he, ht⟩ := h
  obtain ⟨R, hr, L, hm, hk, hL⟩ := (hg H ha hh).finite he
  exact ⟨R, hr, L, hm, fun i ↦ ht _ (hm i) (hk i), hL⟩

theorem good_rows : Good (range row) := by
  intro H ha hh
  have hc : ∀ s : H, ∃ n, row n = s.val := fun s ↦ ha s.property
  choose n hn using hc
  have := hh.to_subtype
  have hr : (range n)ᶜ ∈ reserve :=
    reserve_large (by rw [← Nat.cofinite_eq_atTop]; exact (finite_range n).compl_mem_cofinite)
  refine ⟨_, hr, fun i ↦ read i.val, fun _ ↦ continuous_read _, ?_, fun _ _ ↦ rfl⟩
  intro i x hx
  obtain ⟨s, hs, hx⟩ := mem_sUnion.mp hx
  rw [← show row (n ⟨s, hs⟩) = s from hn _] at hx
  obtain ⟨m, rfl⟩ := hx
  rw [read_unit, ite_eq_right]
  exact fun he ↦ i.property ⟨⟨s, hs⟩, congrArg Prod.fst he⟩

end TopologyByExample.Alpha.CompactRamsey
