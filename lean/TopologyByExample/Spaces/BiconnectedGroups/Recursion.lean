/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Spaces.BiconnectedGroups.Recursion`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Cuts
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Traces
section _Consolidated_002

/-!
# A trace obstruction to splitting a connected group

Coordinates specify a colouring of a sequence and four independent sign requests.
Every large connected subset supplies points belonging to arbitrarily late stages.
In a connected partition one can therefore select a single coordinate where both
pieces have to cross a level set whose trace has just one colour.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- Stages are indexed by the initial ordinal of size continuum. -/
abbrev Stage := BernsteinRecursion.Index

/-- A request asks for a prescribed sign of one element at a given stage. -/
abbrev Request := Stage × ℝ × Bool

/-- A coordinate records a colouring, four requests and an arbitrary repetition index. -/
abbrev Coordinate := Set ℕ × Request × Request × Request × Request × ℝ

/-- At a stage only the first applicable request is binding. -/
def wish (i : Coordinate) (a : Stage) : Option (ℝ × Bool) :=
  if a = i.2.1.1 then some i.2.1.2
  else if a = i.2.2.1.1 then some i.2.2.1.2
  else if a = i.2.2.2.1.1 then some i.2.2.2.1.2
  else if a = i.2.2.2.2.1.1 then some i.2.2.2.2.1.2
  else none

/-- The prescribed strict inequality. -/
def Sign (b : Bool) (z : ℝ) : Prop := if b then 0 < z else z < 0

variable {X : Type} [TopologicalSpace X]

/-- A point honours all requests for its code except on countably many coordinates. -/
def Honours (f : X → ℝ) (x : Coordinate → X) (a : Stage) (r : ℝ) : Prop :=
  ∃ E : Set Coordinate, E.Countable ∧
    ∀ i ∉ E, ∀ b, wish i a = some (r, b) → Sign b (f (x i))

/-- Outside a small initial segment all points honour a request at a later stage. -/
def Rich (f : X → ℝ) (G : Set (Coordinate → X)) : Prop :=
  ∀ a : Stage, ∃ Y : Set (Coordinate → X), #Y < 𝔠 ∧
    ∀ x ∈ G, x ∉ Y → ∃ b : Stage, a < b ∧ ∃ r, Honours f x b r

/-- All points on a coordinate separator come from a single colour of the seed. -/
def Trace (f : X → ℝ) (d : ℕ → Coordinate → X) (G : Set (Coordinate → X)) : Prop :=
  ∀ i : Coordinate, ∃ c : Prop,
    ∀ x ∈ G, f (x i) = 0 → ∃ n, d n = x ∧ (n ∈ i.1 ↔ c)

/-- There are continuum many coordinates. -/
theorem cardinal_coordinate : #Coordinate = 𝔠 := by
  have h : #Stage = 𝔠 := BernsteinRecursion.cardinal_index
  have h' : #Request = 𝔠 := by
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, h, mk_real,
      mk_bool, mul_two, continuum_add_self, continuum_mul_self]
  simp only [Coordinate, mk_prod, lift_id, mk_set, mk_nat, two_power_aleph0, mk_real,
    h', continuum_mul_self]

/-- There is a starting stage. -/
theorem exists_stage : Nonempty Stage := by
  rw [← mk_ne_zero_iff, BernsteinRecursion.cardinal_index]
  exact continuum_pos.ne'

omit [TopologicalSpace X] in
private theorem Rich.point {f : X → ℝ} {G A : Set (Coordinate → X)} (h : Rich f G)
    (a : Stage) (hA : A ⊆ G) (hc : 𝔠 ≤ #A) :
    ∃ x ∈ A, ∃ b : Stage, a < b ∧ ∃ r, Honours f x b r := by
  obtain ⟨Y, hY, hlate⟩ := h a
  have hns : ¬A ⊆ Y := fun hsub ↦ hY.not_ge (hc.trans (mk_le_mk_of_subset hsub))
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hns
  exact ⟨x, hx, hlate x (hA hx) hx'⟩

/-- A nondegenerate connected subset has at least continuum cardinality. -/
theorem continuum_le_of_connected
    (hsep : ∀ x y : X, x ≠ y → ∃ f : X → ℝ, Continuous f ∧ f x ≠ f y)
    {S : Set (Coordinate → X)} (hs : IsPreconnected S) (hn : ¬S.Subsingleton) :
    𝔠 ≤ #S := by
  obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hn
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
  obtain ⟨f, hf, hne⟩ := hsep _ _ hi
  let g : (Coordinate → X) → ℝ := fun z ↦ f (z i)
  have hc : IsPreconnected (g '' S) :=
    hs.image _ (hf.comp (continuous_apply _)).continuousOn
  have bound (a b : Coordinate → X) (ha : a ∈ S) (hb : b ∈ S) (hab : g a < g b) :
      𝔠 ≤ #S := by
    rw [← mk_Icc_real hab]
    exact (mk_le_mk_of_subset (hc.Icc_subset (mem_image_of_mem g ha)
      (mem_image_of_mem g hb))).trans mk_image_le
  exact (lt_or_gt_of_ne hne).elim (bound x y hx hy) (bound y x hy hx)

private theorem crosses {f : X → ℝ} (hf : Continuous f)
    {S : Set (Coordinate → X)} (hs : IsPreconnected S)
    {x y : Coordinate → X} (hx : x ∈ S) (hy : y ∈ S) (i : Coordinate)
    (h₀ : Sign false (f (x i))) (h₁ : Sign true (f (y i))) :
    ∃ z ∈ S, f (z i) = 0 := by
  let g : (Coordinate → X) → ℝ := fun z ↦ f (z i)
  have hc : IsPreconnected (g '' S) :=
    hs.image _ (hf.comp (continuous_apply _)).continuousOn
  exact hc.Icc_subset (mem_image_of_mem g hx) (mem_image_of_mem g hy)
    ⟨le_of_lt (show g x < 0 from h₀), le_of_lt (show 0 < g y from h₁)⟩

/-- Two nondegenerate connected subsets meet at a seed point, provided that the
coordinate traces and sign requests have been realised. -/
theorem seed_intersection {f : X → ℝ} (hf : Continuous f)
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    {G A B : Set (Coordinate → X)} {d : ℕ → Coordinate → X} (ht : Trace f d G)
    (hr : Rich f G) (ha : A ⊆ G) (hb : B ⊆ G)
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hnA : ¬A.Subsingleton) (hnB : ¬B.Subsingleton) :
    ∃ n, d n ∈ A ∧ d n ∈ B := by
  have ca := continuum_le_of_connected hsep hA hnA
  have cb := continuum_le_of_connected hsep hB hnB
  obtain ⟨a₀⟩ := exists_stage
  obtain ⟨x, hx, a, -, r, E, hE, he⟩ := hr.point a₀ ha ca
  obtain ⟨y, hy, b, hab, s, F, hF, hh⟩ := hr.point a ha ca
  obtain ⟨z, hz, c, hbc, t, K, hK, hk⟩ := hr.point b hb cb
  obtain ⟨w, hw, e, hce, u, L, hL, hl⟩ := hr.point c hb cb
  let idx (p : ℝ) : Coordinate :=
    (d ⁻¹' A, (a, r, false), (b, s, true), (c, t, false), (e, u, true), p)
  have hi : Injective idx := fun _ _ h ↦ congrArg (fun i : Coordinate ↦ i.2.2.2.2.2) h
  have hc := (((hE.union hF).union hK).union hL).preimage hi
  obtain ⟨p, hp⟩ := not_subset.mp (show ¬(univ : Set ℝ) ⊆ idx ⁻¹' (E ∪ F ∪ K ∪ L)
    from fun h ↦ not_countable_univ (hc.mono h))
  have hn : idx p ∉ E ∪ F ∪ K ∪ L := hp.2
  simp only [mem_union, not_or] at hn
  obtain ⟨v, hv, hv'⟩ := crosses hf hA hx hy (idx p)
    (he _ hn.1.1.1 false (by simp [wish, idx]))
    (hh _ hn.1.1.2 true (by simp [wish, idx, hab.ne']))
  obtain ⟨v', hvb, hvb'⟩ := crosses hf hB hz hw (idx p)
    (hk _ hn.1.2 false (by simp [wish, idx, (hab.trans hbc).ne', hbc.ne']))
    (hl _ hn.2 true (by
      simp [wish, idx, ((hab.trans hbc).trans hce).ne', (hbc.trans hce).ne', hce.ne']))
  obtain ⟨P, hP⟩ := ht (idx p)
  obtain ⟨m, hm, hm'⟩ := hP _ (ha hv) hv'
  obtain ⟨n, hn, hn'⟩ := hP _ (hb hvb) hvb'
  exact ⟨n, hn'.mpr (hm'.mp (show d m ∈ A from hm.symm ▸ hv)), hn.symm ▸ hvb⟩

/-- The sign and trace hypotheses make the connected subspace biconnected. -/
theorem biconnected_of_trace {f : X → ℝ} (hf : Continuous f)
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    {G : Set (Coordinate → X)} {d : ℕ → Coordinate → X}
    (ht : Trace f d G) (hr : Rich f G) (hc : IsPreconnected G) :
    BiconnectedSpace G where
  toPreconnectedSpace := isPreconnected_iff_preconnectedSpace.mp hc
  partition_subsingleton A B hA hB hd _ := by
    by_contra! hn
    obtain ⟨n, ⟨x, hx, hxn⟩, ⟨y, hy, hyn⟩⟩ :=
      seed_intersection hf hsep ht hr
        (A := Subtype.val '' A) (B := Subtype.val '' B)
        (image_subset_iff.mpr fun z _ ↦ z.prop) (image_subset_iff.mpr fun z _ ↦ z.prop)
        (hA.image _ continuous_subtypeVal.continuousOn)
        (hB.image _ continuous_subtypeVal.continuousOn)
        (fun h ↦ hn.1.not_subsingleton fun _ ha _ hb ↦ Subtype.val_injective
          (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)))
        (fun h ↦ hn.2.not_subsingleton fun _ ha _ hb ↦ Subtype.val_injective
          (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)))
    exact disjoint_left.mp hd hx ((Subtype.ext (hyn.trans hxn.symm)) ▸ hy)

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Recursion
section _Consolidated_003

/-!
# Adjoining points of separating sets

Starting from a sequence of generators, we add one new generator at each stage
of a recursion of length continuum. A choice of signs in the free coordinates
lets us prescribe the behaviour of every new vector, up to countably many
exceptional coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

variable {X : Type} [TopologicalSpace X] [AddCommGroup X] [Module ℚ X]

/-- The current group of points. -/
abbrev Space (X : Type) [AddCommGroup X] [Module ℚ X] := Submodule ℚ (Coordinate → X)

/-- The candidate point avoids all unwanted occurrences of the level set. -/
def Fresh (f : X → ℝ) (H : Space X) (i : Coordinate) (x : X) : Prop :=
  ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → f (q • x + y i) ≠ 0

/-- The geometric extension conditions. They concern a single cut in a countable
subproduct and one free coordinate at a time. -/
structure Supply (f : X → ℝ) (d : ℕ → Coordinate → X) : Prop where
  /-- Values can be chosen freely on an open set at all unrestricted coordinates. -/
  free : ∀ (H : Space X), #H < 𝔠 → ∀ i, ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ x ∈ U, Fresh f H i x
  /-- A cut missing the group admits a fresh point on its essential coordinates. -/
  cut : ∀ (H : Space X), #H < 𝔠 → (∀ n, d n ∈ H) →
    ∀ C : Cut Coordinate X, (∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) →
      ∃ x, x ∉ C.left ∧ x ∉ C.right ∧ ∀ i ∈ C.essential, Fresh f H i (x i)

/-- An affine condition on a single new vector. -/
abbrev Instruction (H : Space X) := {q : ℚ // q ≠ 0} × H

omit [TopologicalSpace X] in
private theorem code_exists {H : Space X} (hH : #H < 𝔠) :
    Nonempty (Instruction H ↪ ℝ) := by
  change #(Instruction H) ≤ #ℝ
  rw [mk_real, Instruction, mk_prod, lift_id, lift_id]
  exact (mul_lt_of_lt aleph0_lt_continuum.le
    ((mk_le_aleph0).trans_lt aleph0_lt_continuum) hH).le

private theorem prescribed {f : X → ℝ} [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x))
    {H : Space X} (i : Coordinate) (a : Stage) (code : Instruction H ↪ ℝ) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, ∀ c : Instruction H, ∀ b,
      wish i a = some (code c, b) → Sign b (f (c.1.val • x + c.2.val i)) := by
  by_cases h : ∃ c : Instruction H, ∃ b, wish i a = some (code c, b)
  · obtain ⟨c, b, hc⟩ := h
    let g : X → X := fun x ↦ c.1.val • x + c.2.val i
    have hg : Continuous g := (continuous_id.const_smul _).add continuous_const
    refine ⟨{x | Sign b (f (g x))}, ?_, ?_, ?_⟩
    · cases b
      · exact isOpen_lt (hf.comp hg) continuous_const
      · exact isOpen_lt continuous_const (hf.comp hg)
    · obtain ⟨z, hz⟩ := hs b
      refine ⟨(c.1.val)⁻¹ • (z - c.2.val i), ?_⟩
      simpa only [mem_ofPred_eq, g, smul_inv_smul₀ c.1.prop, sub_add_cancel] using hz
    · intro x hx c' b' h'
      obtain ⟨he, rfl⟩ := Prod.mk.inj (Option.some.inj (hc.symm.trans h'))
      obtain rfl := code.injective he
      exact hx
  exact ⟨univ, isOpen_univ, univ_nonempty, fun _ _ c b hw ↦ (h ⟨c, b, hw⟩).elim⟩

/-- Meeting a prescribed cut at stage a, while respecting all requests for stage a. -/
theorem Supply.extend [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
    {f : X → ℝ} {d : ℕ → Coordinate → X}
    (h : Supply f d) (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x)) (H : Space X) (hH : #H < 𝔠) (hdH : ∀ n, d n ∈ H)
    (a : Stage) (C : Cut Coordinate X) :
    ∃ x, (∀ i, Fresh f H i (x i)) ∧
      (∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r) ∧
      ((∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right) ∨ (x ∉ C.left ∧ x ∉ C.right)) := by
  classical
  obtain ⟨code⟩ := code_exists hH
  choose U hopen hne hreq using fun i ↦ prescribed hf hs i a code
  choose p hp hpf using fun i ↦ h.free H hH i (U i) (hopen i) (hne i)
  have hhon (x : Coordinate → X) (he : ∀ i ∉ C.essential, x i = p i) :
      ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r := by
    intro y hy q hq
    let c : Instruction H := (⟨q, hq⟩, ⟨y, hy⟩)
    refine ⟨code c, C.essential, C.essential_countable hd, ?_⟩
    intro i hi b hb
    change Sign b (f (q • x i + y i))
    rw [he i hi]
    exact hreq i _ (hp i) c b hb
  by_cases hhit : ∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right
  · exact ⟨p, hpf, hhon p fun _ _ ↦ rfl, Or.inl hhit⟩
  have hmiss : ∀ z ∈ H, z ∈ C.left ∨ z ∈ C.right := by
    intro z hz
    by_contra! hn
    exact hhit ⟨z, hz, hn⟩
  obtain ⟨z, hz, hz', hzf⟩ := h.cut H hH hdH C hmiss
  let x (i : Coordinate) := if i ∈ C.essential then z i else p i
  have he : EqOn x z C.essential := fun _ hi ↦ ite_eq_left hi
  refine ⟨x, ?_, hhon x fun _ hi ↦ ite_eq_right hi, Or.inr
    ⟨fun hx ↦ hz (C.left_mem hx he), fun hx ↦ hz' (C.swap.left_mem hx ?_)⟩⟩
  · intro i
    by_cases hi : i ∈ C.essential
    · rw [he hi]
      exact hzf i hi
    · simpa [x, hi] using hpf i
  · rintro i ⟨v, hv, u, hu, he'⟩
    exact he ⟨u, hu, v, hv, fun j hj ↦ (he' j hj).symm⟩

/-- The vectors produced before stage a. -/
def prior (d : ℕ → Coordinate → X) (a : Stage) (p : ∀ b, b < a → Coordinate → X) :
    Space X := Submodule.span ℚ (range d ∪ range fun b : Iio a ↦ p b b.prop)

omit [TopologicalSpace X] in
/-- Every initial group has size strictly less than the continuum. -/
theorem prior_small (d : ℕ → Coordinate → X) (a : Stage)
    (p : ∀ b, b < a → Coordinate → X) : #(prior d a p) < 𝔠 := by
  let u := Sum.elim d (fun b : Iio a ↦ p b b.prop)
  have he : prior d a p = LinearMap.range (Finsupp.linearCombination ℚ u) := by
    rw [Finsupp.range_linearCombination]
    simp [prior, u, Set.Sum.elim_range]
  rw [he]
  change #(range (Finsupp.linearCombination ℚ u)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id]
  exact max_lt (add_lt_of_lt aleph0_lt_continuum.le
    (by simpa using aleph0_lt_continuum) (BernsteinRecursion.cardinal_initial _))
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Density at a boundary graph over the distinguished coordinate, together with
arbitrary open conditions on all other coordinates of the same or a higher level. -/
def WallDense (f : X → ℝ) (d : ℕ → Coordinate → X) (m : Coordinate → ℕ) : Prop :=
  ∀ i (J : Set Coordinate), i ∉ J → (∀ j ∈ J, m i ≤ m j) →
    ∀ U : Set X, IsOpen U → (∃ p ∈ U, f p = 0) →
    ∀ V : Set (J → X), IsOpen V → V.Nonempty →
      ∃ n, d n i ∈ U ∧ f (d n i) = 0 ∧ (fun j : J ↦ d n j.val) ∈ V

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_003
