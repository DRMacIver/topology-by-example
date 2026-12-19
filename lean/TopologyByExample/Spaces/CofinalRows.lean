/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The cofinal row topology

The nonempty open sets contain every sufficiently high row in a countable array.
Swaps with a point far out in the array witness failure of joint continuity of
composition for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CofinalRows

/-- Points of a countable array, with rows numbered by naturals. -/
structure Point where
  /-- The row of the point. -/
  row : ℕ
  /-- Its position in that row. -/
  col : ℤ
  deriving DecidableEq

instance : Nonempty Point := ⟨⟨0, 0⟩⟩

instance : Countable Point :=
  (show Injective (fun x : Point ↦ (x.row, x.col)) by
    rintro ⟨_, _⟩ ⟨_, _⟩ h
    simpa using h).countable

instance : TopologicalSpace Point where
  IsOpen U := U = ∅ ∨ ∃ N : ℕ, ∀ x : Point, N ≤ x.row → x ∈ U
  isOpen_univ := .inr ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨m, hm⟩
    · exact .inl (empty_inter _)
    rcases hV with rfl | ⟨n, hn⟩
    · exact .inl (inter_empty _)
    exact .inr ⟨max m n, fun x h ↦ ⟨hm x (le_trans (le_max_left _ _) h),
      hn x (le_trans (le_max_right _ _) h)⟩⟩
  isOpen_sUnion S hS := by
    rcases (sUnion S).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · exact .inl h
    obtain ⟨U, hU, hx⟩ := mem_sUnion.1 hx
    rcases hS U hU with rfl | ⟨m, hm⟩
    · exact (notMem_empty x hx).elim
    exact .inr ⟨m, fun y hy ↦ mem_sUnion.2 ⟨U, hU, hm y hy⟩⟩

instance : T1Space Point where
  t1 x := ⟨Or.inr ⟨x.row + 1, fun y hy h ↦
    (Nat.lt_irrefl _ : ¬x.row < x.row) ((show y = x from h) ▸ hy)⟩⟩

instance : PreirreducibleSpace Point := by
  refine ⟨fun U V hU hV hu hv ↦ ?_⟩
  rw [univ_inter] at hu hv ⊢
  obtain ⟨n, hn⟩ := Or.resolve_left hU hu.ne_empty
  obtain ⟨m, hm⟩ := Or.resolve_left hV hv.ne_empty
  exact ⟨⟨max n m, 0⟩, hn _ (le_max_left n m), hm _ (le_max_right n m)⟩

private theorem continuous_swap (a b : Point) : Continuous (Equiv.swap a b) := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | ⟨n, hn⟩
  · exact isOpen_empty
  refine Or.inr ⟨max n (max a.row b.row + 1), fun x hx ↦ ?_⟩
  rw [mem_preimage, Equiv.swap_apply_of_ne_of_ne
    (show x ≠ a by rintro rfl; omega) (show x ≠ b by rintro rfl; omega)]
  exact hn x (by omega)

private def swap (a b : Point) : Point ≃ₜ Point :=
  ⟨Equiv.swap a b, continuous_swap a b, continuous_swap a b⟩

/-- Two points of an open set can be interchanged inside that set. -/
theorem slh : StronglyLocallyHomogeneousSpace Point := by
  refine ⟨fun _ W hW hx ↦ ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  exact ⟨swap a b, Equiv.swap_apply_left _ _, fun z hz ↦ Equiv.swap_apply_of_ne_of_ne
    (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))⟩

private theorem continuous_shift (f : ℕ → ℤ) :
    Continuous (fun x : Point ↦ (⟨x.row, x.col + f x.row⟩ : Point)) := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | ⟨n, hn⟩
  · exact isOpen_empty
  exact Or.inr ⟨n, fun x hx ↦ hn _ hx⟩

private def shift (f : ℕ → ℤ) : Point ≃ₜ Point where
  toFun x := ⟨x.row, x.col + f x.row⟩
  invFun x := ⟨x.row, x.col + -f x.row⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_shift f
  continuous_invFun := continuous_shift (fun n ↦ -f n)

/-- Translation by one has no fixed point. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Point := by
  intro h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (shift fun _ ↦ 1)
  have : x.col + 1 = x.col := congrArg Point.col hx
  omega

/-- Translation by one has infinite order. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Point := by
  rintro ⟨h⟩
  let g := shift fun _ ↦ 1
  obtain ⟨n, hn, hg⟩ := h g
  let x : Point := ⟨0, 0⟩
  have key (k : ℕ) : (g^[k] x).col = k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [iterate_succ_apply']
      change (g^[k] x).col + 1 = _
      omega
  have he := key n
  rw [hg] at he
  change (0 : ℤ) = n at he
  omega

/-- Shifts chosen independently on the rows give uncountably many homeomorphisms. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Point := by
  rintro ⟨h⟩
  have inj : Injective shift := by
    intro f g e
    funext n
    have he : 0 + f n = 0 + g n :=
      congrArg (fun t : Point ≃ₜ Point ↦ (t ⟨n, 0⟩).col) e
    simpa using he
  classical
  have inc : Injective (fun s : Set ℕ ↦ fun n ↦ if n ∈ s then (1 : ℤ) else 0) := by
    intro s t he
    ext n
    have hn := congrFun he n
    by_cases hs : n ∈ s <;> by_cases ht : n ∈ t <;> simp_all
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk ℕ).trans_lt (Cardinal.cantor _)
  exact not_countable (α := Set ℕ) (inj.comp inc).countable

private theorem outside_compact {K : Set Point} (hK : IsCompact K) (n : ℕ) :
    ∃ x : Point, x.row = n ∧ x ∉ K := by
  let U (a : ℤ) := {x : Point | x.row ≠ n ∨ x.col = a}
  have hU (a : ℤ) : IsOpen (U a) := Or.inr ⟨n + 1, fun x hx ↦ .inl (by omega)⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hU (fun x _ ↦ mem_iUnion.2 ⟨x.col, .inr rfl⟩)
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset s
  refine ⟨⟨n, a⟩, rfl, fun hk ↦ ?_⟩
  obtain ⟨b, hb, hab⟩ := mem_iUnion₂.1 (hs hk)
  have h : a = b := Or.resolve_left hab (not_not.mpr rfl)
  exact ha (h.symm ▸ hb)

/-- No compact set can contain even one whole row. -/
theorem not_compact : ¬CompactSpace Point := by
  intro h
  obtain ⟨x, -, hx⟩ := outside_compact isCompact_univ 0
  exact hx trivial

/-- Composition is discontinuous at the pair of identity maps. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup Point := by
  let x : Point := ⟨0, 0⟩
  let c : Point := ⟨1, 0⟩
  have hxc : x ≠ c := by decide
  refine HomeoGroups.not_compactOpenHomeoGroup_of_composition x (W := {c}ᶜ)
    isClosed_singleton.isOpen_compl hxc ?_
  intro P hP ht
  have tail (z : Point) : ∃ n, ∀ y : Point, n ≤ y.row → ∀ p ∈ P, z ∈ p.1 → y ∈ p.2 := by
    let Q := {p ∈ P | z ∈ p.1}
    have hQ : Q.Finite := hP.subset (sep_subset _ _)
    have ho : IsOpen (⋂ p ∈ Q, p.2) := hQ.isOpen_biInter (fun p hp ↦ (ht p hp.1).2.1)
    have hz : z ∈ ⋂ p ∈ Q, p.2 := mem_iInter₂.2 fun p hp ↦ (ht p hp.1).2.2 hp.2
    obtain ⟨n, hn⟩ := Or.resolve_left ho (nonempty_of_mem hz).ne_empty
    exact ⟨n, fun y hy p hp hzp ↦ mem_iInter₂.1 (hn y hy) p ⟨hp, hzp⟩⟩
  obtain ⟨m, hm⟩ := tail x
  obtain ⟨n, hn⟩ := tail c
  have hk : IsCompact (⋃ p ∈ P, p.1) := hP.isCompact_biUnion fun p hp ↦ (ht p hp).1
  obtain ⟨y, he, hy⟩ := outside_compact hk (max m n)
  have aux (z : Point) (hz : ∀ p ∈ P, z ∈ p.1 → y ∈ p.2) :
      ∀ p ∈ P, MapsTo (swap z y) p.1 p.2 := by
    intro p hp a ha
    change Equiv.swap z y a ∈ p.2
    have hne : a ≠ y := by
      rintro rfl
      exact hy (mem_iUnion₂.2 ⟨p, hp, ha⟩)
    by_cases h : a = z
    · subst a
      rw [Equiv.swap_apply_left]
      exact hz p hp ha
    rw [Equiv.swap_apply_of_ne_of_ne h hne]
    exact (ht p hp).2.2 ha
  refine ⟨swap x y, swap c y, aux x (hm y (by omega)), aux c (hn y (by omega)), ?_⟩
  change Equiv.swap c y (Equiv.swap x y x) ∉ ({c}ᶜ : Set Point)
  simp

end TopologyByExample.CofinalRows
