/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Bases
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Connected.Basic

/-!
# Cuts of a separable product

A disconnection of a dense subspace is seen on a countable set of coordinates.
We keep the least level essential for the disconnection. The coordinates below
that level impose no constraints on a point needed to meet the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

variable {I X : Type} [TopologicalSpace X]

/-- The two sides of a cut are complementary regular open sets. -/
def Cut (I X : Type) [TopologicalSpace X] :=
  {p : Set (I → X) × Set (I → X) //
    p.1 = (closure p.2)ᶜ ∧ p.2 = (closure p.1)ᶜ ∧ p.1.Nonempty ∧ p.2.Nonempty}

namespace Cut

variable (C : Cut I X)

/-- The first open side. -/
def left : Set (I → X) := C.val.1

/-- The second open side. -/
def right : Set (I → X) := C.val.2

/-- The left side lies outside the closure of the right side and fills its complement. -/
theorem left_eq : C.left = (closure C.right)ᶜ := C.property.1

/-- The right side lies outside the closure of the left side and fills its complement. -/
theorem right_eq : C.right = (closure C.left)ᶜ := C.property.2.1

/-- The cut has a nonempty left side. -/
theorem left_ne : C.left.Nonempty := C.property.2.2.1

/-- The cut has a nonempty right side. -/
theorem right_ne : C.right.Nonempty := C.property.2.2.2

/-- The left side is open. -/
theorem left_open : IsOpen C.left := by rw [C.left_eq]; exact isClosed_closure.isOpen_compl

/-- The right side is open. -/
theorem right_open : IsOpen C.right := by rw [C.right_eq]; exact isClosed_closure.isOpen_compl

/-- The two sides do not intersect. -/
theorem disjoint : Disjoint C.left C.right := by
  rw [C.left_eq]
  exact disjoint_left.mpr fun _ hx hy ↦ hx (subset_closure hy)

/-- Changing a single coordinate can move a point across the cut. -/
def essential : Set I :=
  {i | ∃ x ∈ C.left, ∃ y ∈ C.right, ∀ j, j ≠ i → x j = y j}

/-- Interchanging the sides preserves essential coordinates. -/
def swap : Cut I X :=
  ⟨(C.right, C.left), C.right_eq, C.left_eq, C.right_ne, C.left_ne⟩

/-- Inessential changes preserve the left side. -/
theorem change_one {x y : I → X} (hx : x ∈ C.left) (i : I) (hi : i ∉ C.essential)
    (he : ∀ j, j ≠ i → x j = y j) : y ∈ C.left := by
  classical
  rw [C.left_eq]
  intro hy
  let f (z : I → X) (j : I) := if j = i then x i else z j
  have hf : Continuous f := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp [f, hj, continuous_const]
    · simpa [f, hj] using continuous_apply (A := fun _ : I ↦ X) j
  have hfx : f y = x := by
    ext j
    by_cases hj : j = i
    · simp [f, hj]
    · simp [f, hj, he j hj]
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy (f ⁻¹' C.left) (C.left_open.preimage hf)
    (show f y ∈ C.left from hfx.symm ▸ hx)
  exact hi ⟨f z, hz, z, hz', fun j hj ↦ ite_eq_right hj⟩

private theorem agrees_finite {x y : I → X} (hx : x ∈ C.left)
    (he : EqOn x y C.essential) (F : Finset I) :
    ∃ z ∈ C.left, EqOn z y (↑F ∪ C.essential) := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨x, hx, by simpa using he⟩
  | @insert i F _ ih =>
    obtain ⟨z, hz, hez⟩ := ih
    by_cases hi : i ∈ C.essential
    · refine ⟨z, hz, hez.mono ?_⟩
      simp only [Finset.coe_insert, insert_union]
      exact insert_subset (Or.inr hi) Subset.rfl
    let w (j : I) := if j = i then y i else z j
    refine ⟨w, C.change_one hz i hi (fun j hj ↦ (ite_eq_right hj).symm), ?_⟩
    rw [Finset.coe_insert, insert_union]
    intro j hj
    by_cases hji : j = i
    · simp [w, hji]
    exact (ite_eq_right hji).trans (hez (hj.resolve_left hji))

/-- Both sides are determined by the essential coordinates. -/
theorem left_mem {x y : I → X} (hx : x ∈ C.left) (he : EqOn x y C.essential) :
    y ∈ C.left := by
  rw [C.left_eq]
  intro hy
  classical
  let f (z : I → X) (j : I) := if h : j ∈ C.essential then z j else x j
  have hf : Continuous f := by
    apply continuous_pi
    intro j
    by_cases h : j ∈ C.essential
    · simpa [f, h] using continuous_apply (A := fun _ : I ↦ X) j
    · simp [f, h, continuous_const]
  have hfy : f y = x := by
    ext j
    by_cases h : j ∈ C.essential
    · simp [f, h, he h]
    · simp [f, h]
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy (f ⁻¹' C.left) (C.left_open.preimage hf)
    (show f y ∈ C.left from hfy.symm ▸ hx)
  obtain ⟨P, V, hV, hPV⟩ := isOpen_pi_iff.mp C.right_open z hz'
  obtain ⟨w, hw, hw'⟩ := C.agrees_finite (x := f z) (y := z) hz
    (fun _ h ↦ by simp [f, h]) P
  exact disjoint_left.mp C.disjoint hw <| hPV fun j hj ↦
    (hw' (Or.inl hj)).symm ▸ (hV j hj).2

/-- At least one coordinate is essential. -/
theorem essential_nonempty : C.essential.Nonempty := by
  obtain ⟨x, hx⟩ := C.left_ne
  obtain ⟨y, hy⟩ := C.right_ne
  by_contra he
  exact disjoint_left.mp C.disjoint
    (C.left_mem (y := y) hx fun i hi ↦ (he ⟨i, hi⟩).elim) hy

/-- A least essential level is attained. -/
theorem minimal (level : I → ℕ) :
    ∃ i ∈ C.essential, ∀ j ∈ C.essential, level i ≤ level j := by
  obtain ⟨_, ⟨i, hi, rfl⟩, h⟩ :=
    Nat.lt_wfRel.wf.has_min (level '' C.essential) (C.essential_nonempty.image _)
  exact ⟨i, hi, fun j hj ↦ le_of_not_gt (h _ (mem_image_of_mem level hj))⟩

/-- Countably many coordinates suffice in a separable product. -/
theorem essential_countable {d : ℕ → I → X} (hd : DenseRange d) :
    C.essential.Countable := by
  classical
  let D := {n | d n ∈ C.left}
  choose F W hW hsub using fun n : D ↦ isOpen_pi_iff.mp C.left_open _ n.prop
  refine (countable_iUnion fun n : D ↦ (F n).finite_toSet.countable).mono ?_
  rintro i ⟨x, hx, y, hy, hxy⟩
  let f (z : I → X) (j : I) := if j = i then y i else z j
  have hf : Continuous f := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp [f, hj, continuous_const]
    · simpa [f, hj] using continuous_apply (A := fun _ : I ↦ X) j
  have hfx : f x = y := by
    ext j
    by_cases hj : j = i
    · simp [f, hj]
    · simp [f, hj, hxy j hj]
  obtain ⟨n, hn, hn'⟩ := hd.exists_mem_open (C.left_open.inter (C.right_open.preimage hf))
    ⟨x, hx, show f x ∈ C.right from hfx.symm ▸ hy⟩
  refine mem_iUnion.mpr ⟨⟨n, hn⟩, ?_⟩
  by_contra hi
  refine disjoint_left.mp C.disjoint (show f (d n) ∈ C.left from ?_) hn'
  apply hsub ⟨n, hn⟩
  intro j hj
  have hji : j ≠ i := by rintro rfl; exact hi hj
  exact (show f (d n) j = d n j from ite_eq_right hji).symm ▸ (hW ⟨n, hn⟩ j hj).2

private theorem right_of_trace {d : ℕ → I → X} (hd : DenseRange d) {A B : Cut I X}
    (h : d ⁻¹' A.left ⊆ d ⁻¹' B.left) : B.right ⊆ A.right := by
  rw [A.right_eq]
  intro x hx hcl
  obtain ⟨_, hy⟩ := mem_closure_iff.mp hcl B.right B.right_open hx
  obtain ⟨n, hn, hn'⟩ := hd.exists_mem_open (B.right_open.inter A.left_open) ⟨_, hy⟩
  exact disjoint_left.mp B.disjoint (h hn') hn

/-- A separable product has at most continuum many cuts. -/
theorem cardinal_bound {d : ℕ → I → X} (hd : DenseRange d) : #(Cut I X) ≤ 𝔠 := by
  have hinj : Injective fun A : Cut I X ↦ d ⁻¹' A.left := by
    intro A B h
    have hr := Subset.antisymm (right_of_trace hd (A := B) (B := A) h.ge)
      (right_of_trace hd (A := A) (B := B) h.le)
    have hl := A.left_eq.trans ((congrArg (fun S ↦ (closure S)ᶜ) hr).trans B.left_eq.symm)
    exact Subtype.ext (Prod.ext hl hr)
  exact (mk_le_of_injective hinj).trans (by simp)

end Cut

/-- Meeting the boundaries of cuts suffices for connectedness of a dense subspace. -/
theorem preconnected_of_cuts {G : Set (I → X)} (hd : Dense G)
    (h : ∀ C : Cut I X, ∃ x ∈ G, x ∉ C.left ∧ x ∉ C.right) : IsPreconnected G := by
  rintro U V hU hV hcov ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
  by_contra hn
  have hdis : Disjoint U V := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨w, hw, hwU, hwV⟩ := hd.exists_mem_open (hU.inter hV) ⟨z, hz, hz'⟩
    exact hn ⟨w, hw, hwU, hwV⟩
  let A := (closure V)ᶜ
  let B := (closure A)ᶜ
  have hUA : U ⊆ A := fun _ hu hv ↦ disjoint_left.mp (hdis.closure_right hU) hu hv
  have hVB : V ⊆ B := fun _ hv ha ↦
    disjoint_left.mp ((show Disjoint A V from
      disjoint_left.mpr fun _ h₁ h₂ ↦ h₁ (subset_closure h₂)).closure_left hV) ha hv
  have hA : A = (closure B)ᶜ := by
    refine Subset.antisymm (fun z hz hb ↦ ?_) (compl_subset_compl.mpr (closure_mono hVB))
    have ho : IsOpen A := isClosed_closure.isOpen_compl
    obtain ⟨_, h₁, h₂⟩ := mem_closure_iff.mp hb A ho hz
    exact h₂ (subset_closure h₁)
  obtain ⟨z, hz, hza, hzb⟩ :=
    h ⟨(A, B), hA, rfl, ⟨x, hUA hxU⟩, ⟨y, hVB hyV⟩⟩
  exact (hcov hz).elim (fun hu ↦ hza (hUA hu)) (fun hv ↦ hzb (hVB hv))

end TopologyByExample.BiconnectedGroups
