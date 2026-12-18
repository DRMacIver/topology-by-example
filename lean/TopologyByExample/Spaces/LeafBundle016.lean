/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.EngelkingIntegration

/-!
# `TopologyByExample.Spaces.LeafBundle016`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FiniteOrbitExamples
section _Consolidated_001

/-!
# Finite examples for homeomorphism actions

Two levels indexed by the same finite set can be joined by a matching or by every
possible edge. Permutations of the indices give automorphisms in either case.
In the matching case we can add an isolated point to force a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FiniteOrbitExamples

open FinitePoset Topology.IsUpperSet

private inductive Point (D E : Type) (full : Bool) where
  | lo (d : D)
  | hi (d : D)
  | extra (e : E)

open Point

variable {D E : Type} {c : Bool}

private instance [Finite D] [Finite E] : Finite (Point D E c) := by
  let := Fintype.ofFinite D
  let := Fintype.ofFinite E
  let f : D ⊕ D ⊕ E → Point D E c := Sum.elim lo (Sum.elim hi extra)
  apply Finite.of_surjective f
  rintro (d | d | e)
  · exact ⟨.inl d, rfl⟩
  · exact ⟨.inr (.inl d), rfl⟩
  · exact ⟨.inr (.inr e), rfl⟩

private instance : PartialOrder (Point D E c) where
  le x y := x = y ∨ ∃ i j : D, x = lo i ∧ y = hi j ∧ (c = true ∨ i = j)
  le_refl _ := Or.inl rfl
  le_trans := by
    rintro _ _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · exact h
    rcases h with rfl | ⟨_, _, h, _⟩
    · exact Or.inr ⟨_, _, rfl, rfl, by assumption⟩
    · cases h
  le_antisymm := by
    rintro _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · rfl
    rcases h with h | ⟨_, _, h, _⟩ <;> cases h

private instance : TopologicalSpace (Point D E c) := Topology.upperSet _

private instance : Topology.IsUpperSet (Point D E c) := ⟨rfl⟩

private instance : T0Space (Point D E c) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  exact le_antisymm (specializes_iff_le.mp h.ge) (specializes_iff_le.mp h.le)

private theorem lower_le (d : D) : (lo d : Point D E c) ≤ hi d :=
  Or.inr ⟨_, _, rfl, rfl, Or.inr rfl⟩

private theorem not_open (d : D) : ¬ OpenOrbitsSpace (Point D E c) := by
  intro h
  obtain ⟨e, he⟩ := (isOpen_iff_isUpperSet.mp (h.out (lo d))) (lower_le d)
    ⟨Homeomorph.refl _, rfl⟩
  have hle : e (lo d) ≤ e (hi d) := (preservesOrder_toEquiv e _ _).mpr (lower_le d)
  rw [he] at hle
  rcases hle with h' | ⟨_, _, h', _⟩
  · cases e.injective (he.trans h')
  · cases h'

private def move (p : Equiv.Perm D) : Point D E c → Point D E c
  | lo d => lo (p d)
  | hi d => hi (p d)
  | extra e => extra e

private def action (p : Equiv.Perm D) : Equiv.Perm (Point D E c) where
  toFun := move p
  invFun := move p.symm
  left_inv := by rintro (_ | _ | _) <;> simp [move]
  right_inv := by rintro (_ | _ | _) <;> simp [move]

private theorem preserves (p : Equiv.Perm D) :
    PreservesOrder (action (E := E) (c := c) p) := by
  have mono (q : Equiv.Perm D) : Monotone (move (E := E) (c := c) q) := by
    rintro _ _ (rfl | ⟨i, j, rfl, rfl, h⟩)
    · exact le_rfl
    · exact Or.inr ⟨_, _, rfl, rfl, h.imp_right (congrArg q)⟩
  intro x y
  refine ⟨fun h ↦ ?_, fun h ↦ mono p h⟩
  have h' : (action p).symm (action p x) ≤ (action p).symm (action p y) := mono p.symm h
  simpa only [Equiv.symm_apply_apply] using h'

private theorem nonabelian : ¬ AbelianHomeomorphismGroup (Point (Fin 3) E c) := by
  intro h
  have he := abelianHomeomorphismGroup_iff.mp h _ _ (preserves (Equiv.swap 0 1))
    (preserves (Equiv.swap 1 2)) (lo 0)
  change (lo ((Equiv.swap 0 1) ((Equiv.swap 1 2) 0)) : Point (Fin 3) E c) =
    lo ((Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) at he
  exact (by decide : (Equiv.swap (0 : Fin 3) 1) ((Equiv.swap 1 2) 0) ≠
    (Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) (Point.lo.inj he)

private theorem no_fixed (p : Equiv.Perm D) (hp : ∀ d, p d ≠ d) :
    ¬ HomeomorphismFixedPointProperty (Point D Empty c) := by
  intro h
  obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp h _ (preserves p)
  cases x with
  | lo d => exact hp d (Point.lo.inj hx)
  | hi d => exact hp d (Point.hi.inj hx)
  | extra e => exact e.elim

private theorem disconnected (i : D) (x : Point D E false) (hl : x ≠ lo i) (hh : x ≠ hi i) :
    ¬ PreconnectedSpace (Point D E false) := by
  let s : Set (Point D E false) := {y | y = lo i ∨ y = hi i}
  have hc : IsClopen s := by
    constructor
    · apply isClosed_iff_isLower.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : e = i := by simpa [s] using hx
        exact Or.inl (congrArg lo ((h.resolve_left (by decide)).trans hx))
    · apply isOpen_iff_isUpperSet.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : d = i := by simpa [s] using hx
        exact Or.inr (congrArg hi ((h.resolve_left (by decide)).symm.trans hx))
  intro h
  rcases preconnectedSpace_iff_clopen.mp h s hc with hs | hs
  · have : lo i ∈ s := Or.inl rfl
    rw [hs] at this
    exact this
  · have : x ∈ s := hs.symm ▸ Set.mem_univ x
    exact this.elim hl hh

private theorem connected (i : D) : PreconnectedSpace (Point D Empty true) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  have mem (a b : D) : lo a ∈ s ↔ hi b ∈ s := by
    have h : (lo a : Point D Empty true) ≤ hi b := Or.inr ⟨_, _, rfl, rfl, Or.inl rfl⟩
    exact ⟨isOpen_iff_isUpperSet.mp hs.2 h, isClosed_iff_isLower.mp hs.1 h⟩
  have all (x : Point D Empty true) : x ∈ s ↔ lo i ∈ s := by
    cases x with
    | lo a => exact (mem a i).trans (mem i i).symm
    | hi a => exact (mem i a).symm
    | extra e => exact e.elim
  by_cases h : lo i ∈ s
  · exact Or.inr (Set.eq_univ_of_forall fun x ↦ (all x).mpr h)
  · exact Or.inl (Set.eq_empty_of_forall_notMem fun x hx ↦ h ((all x).mp hx))

private def cycle : Equiv.Perm (Fin 3) := (Equiv.swap 0 1).trans (Equiv.swap 1 2)

/-- Three disjoint Sierpiński spaces. -/
theorem row_01101100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty false, inferInstance, inferInstance, nonabelian, not_open 0,
    no_fixed cycle (by decide), disconnected 0 (hi 1) (by simp) (by simp), inferInstance⟩

/-- Two three-element antichains, with each lower point below every upper point. -/
theorem row_01101100001000000011001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ HomeomorphismFixedPointProperty X ∧
      PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty true, inferInstance, inferInstance, nonabelian,
    no_fixed cycle (by decide), connected 0, inferInstance⟩

private theorem edge (e : Point D E false ≃ₜ Point D E false) (i : D) :
    ∃ j, e (lo i) = lo j ∧ e (hi i) = hi j := by
  have h : e (lo i) ≤ e (hi i) := (preservesOrder_toEquiv e _ _).mpr (lower_le i)
  rcases h with h | ⟨j, k, hj, hk, h⟩
  · cases e.injective h
  · obtain rfl := h.resolve_left (by decide)
    exact ⟨j, hj, hk⟩

private theorem fixed_extra [Subsingleton E] (e : Point D E false ≃ₜ Point D E false)
    (x : E) : e (extra x) = extra x := by
  cases hx : e (extra x) with
  | lo i =>
    obtain ⟨j, hj, _⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | hi i =>
    obtain ⟨j, _, hj⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | extra y => exact congrArg extra (Subsingleton.elim y x)

private theorem on_edges (e : Point D E false ≃ₜ Point D E false) :
    ∃ f : D → D, Function.Injective f ∧ ∀ i, e (lo i) = lo (f i) ∧ e (hi i) = hi (f i) := by
  obtain ⟨f, hf⟩ := Classical.axiomOfChoice (edge e)
  refine ⟨f, ?_, hf⟩
  intro i j h
  exact Point.lo.inj (e.injective ((hf i).1.trans ((congrArg lo h).trans (hf j).1.symm)))

private theorem abelian [Subsingleton E] : AbelianHomeomorphismGroup (Point Bool E false) := by
  constructor
  intro e g
  obtain ⟨f, hf, hfe⟩ := on_edges e
  obtain ⟨k, hk, hkg⟩ := on_edges g
  have comm : ∀ u v : Bool → Bool, Function.Injective u → Function.Injective v →
      ∀ i, v (u i) = u (v i) := by decide
  apply Homeomorph.ext
  intro x
  change g (e x) = e (g x)
  cases x with
  | lo d => rw [(hfe d).1, (hkg d).1, (hkg _).1, (hfe _).1, comm f k hf hk]
  | hi d => rw [(hfe d).2, (hkg d).2, (hkg _).2, (hfe _).2, comm f k hf hk]
  | extra x => rw [fixed_extra e, fixed_extra g, fixed_extra e]

/-- Three disjoint Sierpiński spaces and an isolated point. -/
theorem row_01101100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Unit false, inferInstance, inferInstance, nonabelian, not_open 0,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected 0 (extra ()) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces. -/
theorem row_01111100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point Bool Empty false, inferInstance, inferInstance, abelian, not_open false,
    no_fixed (Equiv.swap true false) (by decide),
    disconnected false (hi true) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces and an isolated point. -/
theorem row_01111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ RigidSpace X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Bool Unit false, inferInstance, inferInstance, ?_, abelian, not_open false,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected false (extra ()) (by simp) (by simp), inferInstance⟩
  intro h
  have he := rigidSpace_iff.mp h _ (preserves (Equiv.swap true false)) (lo true)
  exact (by decide : Equiv.swap true false true ≠ true) (Point.lo.inj he)

/-- One Sierpiński space and an isolated point. -/
theorem row_11111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ RigidSpace X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Unit Unit false, inferInstance, inferInstance, ?_,
    disconnected () (extra ()) (by simp) (by simp), inferInstance⟩
  constructor
  intro e
  apply Homeomorph.ext
  intro x
  obtain ⟨⟨⟩, hl, hh⟩ := edge e ()
  cases x with
  | lo i => exact hl
  | hi i => exact hh
  | extra i => exact fixed_extra e i

end TopologyByExample.FiniteOrbitExamples

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.IntegerShiftRigidSpace
section _Consolidated_002

/-!
# Integer-shift chain of rigid squares

A $\mathbb{Z}$-indexed chain of copies of `RigidSquare`, identifying the corner $(1,1)$ of copy
$m$ with the corner $(0,0)$ of copy $m + 1$. A point disconnects the chain into two non-compact
open sets if and only if it is one of the gluing points $g_m$. Hence every homeomorphism permutes
the gluing points and the open interiors of the copies; by rigidity of `RigidSquare` it restricts
to the canonical identification on each copy and is therefore an integer shift. Thus the space is
Hausdorff with $\operatorname{Homeo}(X) \cong \mathbb{Z}$ (countable, abelian, non-torsion).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Spaces.IntegerShiftRigidSpace

/-- The lower-left base corner `(0, 0)` of `RigidSquare`. -/
noncomputable def ptA : RigidSquare := RigidAttachment.baseIncl ((0 : I), (0 : I))

/-- The upper-right base corner `(1, 1)` of `RigidSquare`. -/
noncomputable def ptB : RigidSquare := RigidAttachment.baseIncl ((1 : I), (1 : I))

private theorem ptA_ne_ptB : ptA ≠ ptB := fun h ↦
  zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)

/-- Carrier of the `ℤ`-chain of rigid squares: each point has a unique representative
`(m, x)` with `x ≠ ptB`. -/
abbrev Point : Type := ℤ × {x : RigidSquare // x ≠ ptB}

/-- The `m`-th gluing point `[(m, ptA)] = [(m - 1, ptB)]`. -/
noncomputable def glue (m : ℤ) : Point := (m, ⟨ptA, ptA_ne_ptB⟩)

instance : Nonempty Point := ⟨glue 0⟩

instance : Nontrivial Point := ⟨⟨glue 0, glue 1, by simp [glue]⟩⟩

/-- Canonical inclusion of the `m`-th copy of `RigidSquare` into `Point`. -/
noncomputable def copy (m : ℤ) (x : RigidSquare) : Point := by
  classical
  exact if hx : x = ptB then glue (m + 1) else (m, ⟨x, hx⟩)

private theorem copy_ptA (m : ℤ) : copy m ptA = glue m := by
  simp only [copy, ptA_ne_ptB, ↓reduceDIte, ne_eq, glue]

private theorem copy_ptB (m : ℤ) : copy m ptB = glue (m + 1) := by
  simp only [copy, ↓reduceDIte]

private theorem copy_injective (m : ℤ) : Injective (copy m) := by
  intro x y hxy
  by_cases hx : x = ptB <;> by_cases hy : y = ptB
  · exact hx.trans hy.symm
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m + 1 = m := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m = m + 1 := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte] at hxy
    exact congrArg Subtype.val (congrArg Prod.snd hxy)

/-- Weak topology induced by the copies `copy m : RigidSquare → Point`. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ m : ℤ, IsOpen (copy m ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV m := (hU m).inter (hV m)
  isOpen_sUnion F hF m := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ hF U hU m

/-- `Point` is nonempty. -/
instance nonempty : Nonempty Point := ⟨glue 0⟩

/-- `Point` is nontrivial. -/
instance nontrivial : Nontrivial Point :=
  ⟨⟨glue 0, glue 1, fun h ↦ by
    have := congrArg Prod.fst h
    simp only [ne_eq, glue, zero_ne_one] at this⟩⟩

private theorem continuous_copy (m : ℤ) : Continuous (copy m) := by
  rw [continuous_def]
  intro U hU
  exact hU m

private theorem isOpen_interior_image (m : ℤ) {V : Set RigidSquare} (hV : IsOpen V)
    (hA : ptA ∉ V) (hB : ptB ∉ V) : IsOpen (copy m '' V) := by
  intro k
  by_cases hkm : k = m
  · subst hkm
    rw [preimage_image_eq _ (copy_injective k)]
    exact hV
  · convert isOpen_empty
    ext x
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro y hy hxy
    have hyB : y ≠ ptB := fun h ↦ hB (h ▸ hy)
    have hyA : y ≠ ptA := fun h ↦ hA (h ▸ hy)
    by_cases hxB : x = ptB
    · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
      exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
    · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
      exact hkm (congrArg Prod.fst hxy).symm

private theorem isOpen_glue_nbhd (m : ℤ) {U V : Set RigidSquare} (hU : IsOpen U) (hV : IsOpen V)
    (hUA : ptA ∈ U) (hUB : ptB ∉ U) (hVA : ptA ∉ V) (hVB : ptB ∈ V) :
    IsOpen (copy (m - 1) '' V ∪ copy m '' U) := by
  intro k
  by_cases hk1 : k = m - 1
  · subst hk1
    have hpre : copy (m - 1) ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = V := by
      ext x
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
        · exact (copy_injective (m - 1) hxy) ▸ hy
        · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
          by_cases hxB : x = ptB
          · exact hxB ▸ hVB
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            have := congrArg Prod.fst hxy; omega
      · intro hx; exact Or.inl ⟨x, hx, rfl⟩
    rw [hpre]; exact hV
  · by_cases hk2 : k = m
    · rw [hk2]
      have hpre : copy m ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = U := by
        ext x
        simp only [mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
          · by_cases hyB : y = ptB
            · subst hyB
              rw [copy_ptB, sub_add_cancel] at hxy
              have hxA : x = ptA := by
                rw [← copy_ptA m] at hxy
                exact (copy_injective m hxy).symm
              exact hxA ▸ hUA
            · by_cases hxB : x = ptB
              · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
                have := congrArg Prod.fst hxy; omega
              · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
                have := congrArg Prod.fst hxy; omega
          · exact (copy_injective m hxy) ▸ hy
        · intro hx; exact Or.inr ⟨x, hx, rfl⟩
      rw [hpre]; exact hU
    · convert isOpen_empty
      ext x
      simp only [mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false, not_or,
        not_exists, not_and]
      refine ⟨fun y hy hxy ↦ ?_, fun y hy hxy ↦ ?_⟩
      · have hyA : y ≠ ptA := fun h ↦ hVA (h ▸ hy)
        by_cases hyB : y = ptB
        · subst hyB; rw [copy_ptB, sub_add_cancel] at hxy
          by_cases hxB : x = ptB
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            have := congrArg Prod.fst hxy; omega
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            exact hk2 (congrArg Prod.fst hxy).symm
        · by_cases hxB : x = ptB
          · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
            exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            exact hk1 (congrArg Prod.fst hxy).symm
      · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
        by_cases hxB : x = ptB
        · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
          have := congrArg Prod.fst hxy; omega
        · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
          exact hk2 (congrArg Prod.fst hxy).symm

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  refine ⟨fun p q hpq ↦ ?_⟩
  rcases p with ⟨m, ⟨x, hxB⟩⟩
  rcases q with ⟨n, ⟨y, hyB⟩⟩
  by_cases hxA : x = ptA <;> by_cases hyA : y = ptA
  · subst hxA; subst hyA
    have hmn : m ≠ n := fun h ↦ hpq (Prod.ext h rfl)
    obtain ⟨U1, V1, hU1, hV1, hA1, hB1, hD1⟩ := t2_separation ptA_ne_ptB
    refine ⟨copy (m - 1) '' V1 ∪ copy m '' U1, copy (n - 1) '' V1 ∪ copy n '' U1,
      isOpen_glue_nbhd m hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      isOpen_glue_nbhd n hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      Or.inr ⟨ptA, hA1, copy_ptA m⟩, Or.inr ⟨ptA, hA1, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 hz2 ↦ ?_
    have hcopy_disj : ∀ k₁ k₂ u₁ u₂, u₁ ∈ U1 → u₂ ∈ U1 → copy k₁ u₁ = copy k₂ u₂ → k₁ = k₂ := by
      intro k₁ k₂ u₁ u₂ hu₁ hu₂ heq
      have h1 : u₁ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₁ (h ▸ hB1)
      have h2 : u₂ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₂ (h ▸ hB1)
      simp only [copy, h1, h2, ↓reduceDIte] at heq
      exact congrArg Prod.fst heq
    have hcopyV_disj : ∀ k₁ k₂ v₁ v₂, v₁ ∈ V1 → v₂ ∈ V1 → copy k₁ v₁ = copy k₂ v₂ → k₁ = k₂ := by
      intro k₁ k₂ v₁ v₂ hv₁ hv₂ heq
      have h1 : v₁ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₁
      have h2 : v₂ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₂
      by_cases hb1 : v₁ = ptB <;> by_cases hb2 : v₂ = ptB
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        have := congrArg Prod.fst heq; omega
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)).symm h2
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)) h1
      · simp only [copy, hb1, hb2, ↓reduceDIte] at heq
        exact congrArg Prod.fst heq
    have hcopyUV : ∀ k₁ k₂ u v, u ∈ U1 → v ∈ V1 → k₁ ≠ k₂ + 1 → copy k₁ u = copy k₂ v → False := by
      intro k₁ k₂ u v hu hv hne heq
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu (h ▸ hB1)
      have hvA : v ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv
      by_cases hvB : v = ptB
      · subst hvB; simp only [copy, huB, ↓reduceDIte, glue] at heq
        exact hne (congrArg Prod.fst heq)
      · simp only [copy, huB, hvB, ↓reduceDIte] at heq
        have huv : u = v := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD1 hu (huv ▸ hv)
    rcases hz1 with ⟨v₁, hv₁, rfl⟩ | ⟨u₁, hu₁, rfl⟩ <;>
    rcases hz2 with ⟨v₂, hv₂, heq⟩ | ⟨u₂, hu₂, heq⟩
    · exact hmn (by have := hcopyV_disj _ _ _ _ hv₁ hv₂ heq.symm; omega)
    · exact hcopyUV n (m - 1) u₂ v₁ hu₂ hv₁ (by omega) heq
    · exact hcopyUV m (n - 1) u₁ v₂ hu₁ hv₂ (by omega) heq.symm
    · exact hmn (hcopy_disj _ _ _ _ hu₁ hu₂ heq.symm)
  · subst hxA
    obtain ⟨U1, W1, hU1, hW1, hA1, hy1, hD1⟩ := t2_separation (Ne.symm hyA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hy2, hD2⟩ := t2_separation (Ne.symm hyB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy (m - 1) '' V ∪ copy m '' U, copy n '' W,
      isOpen_glue_nbhd m (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      isOpen_interior_image n (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA m⟩, ⟨y, ⟨hy1, hy2⟩, by simp [copy, hyB]⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 ⟨w, hw, hwz⟩ ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz1 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · subst hyA
    obtain ⟨U1, W1, hU1, hW1, hA1, hx1, hD1⟩ := t2_separation (Ne.symm hxA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hx2, hD2⟩ := t2_separation (Ne.symm hxB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy m '' W, copy (n - 1) '' V ∪ copy n '' U,
      isOpen_interior_image m (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      isOpen_glue_nbhd n (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      ⟨x, ⟨hx1, hx2⟩, by simp [copy, hxB]⟩, Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z ⟨w, hw, hwz⟩ hz2 ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz2 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · by_cases hmn : m = n
    · subst hmn
      have hxy : x ≠ y := fun h ↦ hpq (Prod.ext rfl (Subtype.ext h))
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
      let U' := U \ {ptA, ptB}
      let V' := V \ {ptA, ptB}
      have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        (isClosed_singleton).union isClosed_singleton
      refine ⟨copy m '' U', copy m '' V',
        isOpen_interior_image m (hU.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        isOpen_interior_image m (hV.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        ⟨x, ⟨hxU, by simp [hxA, hxB]⟩, by simp [copy, hxB]⟩,
        ⟨y, ⟨hyV, by simp [hyA, hyB]⟩, by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      exact Set.disjoint_left.1 hUV hu.1 ((copy_injective m heq.symm) ▸ hv.1)
    · have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        isClosed_singleton.union isClosed_singleton
      refine ⟨copy m '' ({ptA, ptB}ᶜ : Set RigidSquare), copy n '' ({ptA, ptB}ᶜ : Set RigidSquare),
        isOpen_interior_image m hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        isOpen_interior_image n hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        ⟨x, by simp [hxA, hxB], by simp [copy, hxB]⟩,
        ⟨y, by simp [hyA, hyB], by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      have huB : u ≠ ptB := fun h ↦ hu (Or.inr h)
      have hvB : v ≠ ptB := fun h ↦ hv (Or.inr h)
      simp only [copy, huB, hvB, ↓reduceDIte] at heq
      exact hmn (congrArg Prod.fst heq).symm

/-! ### The integer shift homeomorphism (infinite order) -/

/-- The `+1` shift homeomorphism `(m, x) ↦ (m + 1, x)`. -/
def shift : Point ≃ₜ Point where
  toFun p := (p.1 + 1, p.2)
  invFun p := (p.1 - 1, p.2)
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp
  continuous_toFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 + 1, p.2)) ⁻¹' U) = copy (m + 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB <;> simp [copy, glue, hx]
    rw [hpre]; exact hU (m + 1)
  continuous_invFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 - 1, p.2)) ⁻¹' U) = copy (m - 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB
      · simp only [ne_eq, hx, mem_preimage, copy, ↓reduceDIte, glue, add_sub_cancel_right,
          sub_add_cancel]
      · simp only [ne_eq, mem_preimage, copy, hx, ↓reduceDIte]
    rw [hpre]; exact hU (m - 1)

/-- `Point` does not have a torsion homeomorphism group: `shift` has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Point := by
  intro htor
  obtain ⟨n, hn, hpow⟩ := htor.out shift
  have hiter : ∀ k : ℕ, (shift : Point → Point)^[k] (glue 0) = glue k := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih]
      simp only [shift, ne_eq, glue, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Nat.cast_add,
          Nat.cast_one]
  have h1 := congrFun hpow (glue 0)
  rw [hiter n] at h1
  have h2 := congrArg Prod.fst h1
  simp only [ne_eq, glue, id_eq, Int.natCast_eq_zero] at h2
  omega

/-! ### Every homeomorphism is an integer shift (countability) -/

/-- Left half-chain `{p | p.1 < m}`. -/
private def leftHalf (m : ℤ) : Set Point := {p | p.1 < m}

/-- Right half-chain `{p | m ≤ p.1} \ {glue m}`. -/
private noncomputable def rightHalf (m : ℤ) : Set Point := {p | m ≤ p.1} \ {glue m}

private theorem isOpen_leftHalf (m : ℤ) : IsOpen (leftHalf m) := by
  intro k
  by_cases hk : k < m - 1
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega
  · by_cases hkeq : k = m - 1
    · subst hkeq
      have hpre : copy (m - 1) ⁻¹' leftHalf m = ({ptB}ᶜ : Set RigidSquare) := by
        ext x; by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega

private theorem isOpen_rightHalf (m : ℤ) : IsOpen (rightHalf m) := by
  intro k
  by_cases hk : m < k
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
  · by_cases hkeq : k = m
    · rw [hkeq]
      have hpre : copy m ⁻¹' rightHalf m = ({ptA}ᶜ : Set RigidSquare) := by
        ext x
        by_cases hx : x = ptB
        · subst hx
          simp only [mem_preimage, copy_ptB, rightHalf, mem_sdiff, mem_ofPred_eq,
            mem_singleton_iff, glue, mem_compl_iff, ptA_ne_ptB.symm, not_false_eq_true, iff_true]
          exact ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
        · simp only [rightHalf, ne_eq, glue, preimage_sdiff, preimage_ofPred_eq, copy, mem_sdiff,
            mem_ofPred_eq, hx, ↓reduceDIte, Std.le_refl, mem_preimage, mem_singleton_iff,
            Prod.mk.injEq, Subtype.mk.injEq, true_and, mem_compl_iff]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; exact Prod.ext (by omega) rfl
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; omega

private theorem not_isCompact_leftHalf (m : ℤ) : ¬IsCompact (leftHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ rightHalf (m - (n : ℤ) - 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_rightHalf _
  have hcov : leftHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
    have hlt : p.1 < m := hp
    have h1 : m - ((m - p.1).toNat : ℤ) = p.1 := by omega
    refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq
    simp only [ne_eq, glue, Int.ofNat_toNat] at this
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m - (N : ℤ) - 1) ∈ leftHalf m := by
    change m - (N : ℤ) - 1 < m; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
  omega

private theorem not_isCompact_rightHalf (m : ℤ) : ¬IsCompact (rightHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ leftHalf (m + (n : ℤ) + 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_leftHalf _
  have hcov : rightHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
    have hle : m ≤ p.1 := hp.1
    change p.1 < m + ((p.1 - m).toNat : ℤ) + 1
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m + (N : ℤ) + 1) ∈ rightHalf m := by
    refine ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq; simp only [ne_eq, glue] at this; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
  omega

/-- Topological invariant characterizing gluing points: `p` splits `Point \ {p}` into two
disjoint open sets whose closures are both non-compact. -/
private def IsCutIntoTwoNonCompact (p : Point) : Prop :=
  ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {p}ᶜ ∧
    ¬IsCompact (closure U) ∧ ¬IsCompact (closure V)

private theorem isCutIntoTwoNonCompact_glue (m : ℤ) : IsCutIntoTwoNonCompact (glue m) := by
  have hT2 : T2Space Point := t2Space
  refine ⟨leftHalf m, rightHalf m, isOpen_leftHalf m, isOpen_rightHalf m, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 fun p h1 h2 ↦ ?_
    have : p.1 < m := h1; have : m ≤ p.1 := h2.1; omega
  · ext p
    simp only [mem_union, leftHalf, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_compl_iff]
    constructor
    · rintro (h | ⟨_, h⟩) rfl
      · simp only [ne_eq, glue, lt_self_iff_false] at h
      · exact h rfl
    · intro hp
      by_cases h : p.1 < m
      · exact Or.inl h
      · exact Or.inr ⟨by omega, hp⟩
  · intro hc
    have hcl : IsClosed (insert (glue m) (leftHalf m)) := by
      have : (insert (glue m) (leftHalf m))ᶜ = rightHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h; refine ⟨?_, fun heq ↦ h (Or.inl heq)⟩
          have : ¬(p.1 < m) := fun hlt ↦ h (Or.inr hlt); omega
        · rintro ⟨hle, hne⟩ (rfl | hlt)
          · exact hne rfl
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_rightHalf m
    have hsub : closure (leftHalf m) ⊆ insert (glue m) (leftHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (leftHalf m) ⊆ ⋃ n : ℕ, rightHalf (m - (n : ℤ) - 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · refine mem_iUnion.2 ⟨0, by change m - (0 : ℤ) - 1 ≤ m; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
      · refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
        have hlt : p.1 < m := hp'
        refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp only [ne_eq, glue, Int.ofNat_toNat] at this; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ rightHalf (m - (n : ℤ) - 1))
      (fun n ↦ isOpen_rightHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m - (N : ℤ) - 1) ∈ closure (leftHalf m) :=
      subset_closure (by change m - (N : ℤ) - 1 < m; omega)
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
    omega
  · intro hc
    have hcl : IsClosed (insert (glue m) (rightHalf m)) := by
      have : (insert (glue m) (rightHalf m))ᶜ = leftHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h
          by_contra hge
          exact h (Or.inr ⟨by omega, fun heq ↦ h (Or.inl heq)⟩)
        · rintro hlt (rfl | ⟨hle, _⟩)
          · simp only [ne_eq, glue, lt_self_iff_false] at hlt
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_leftHalf m
    have hsub : closure (rightHalf m) ⊆ insert (glue m) (rightHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (rightHalf m) ⊆ ⋃ n : ℕ, leftHalf (m + (n : ℤ) + 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · exact mem_iUnion.2 ⟨0, by change m < m + (0 : ℤ) + 1; omega⟩
      · refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
        have hle : m ≤ p.1 := hp'.1
        change p.1 < m + ((p.1 - m).toNat : ℤ) + 1; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ leftHalf (m + (n : ℤ) + 1))
      (fun n ↦ isOpen_leftHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m + (N : ℤ) + 1) ∈ closure (rightHalf m) :=
      subset_closure ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ by
        have := congrArg Prod.fst heq; simp only [ne_eq, glue] at this; omega⟩
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
    omega

private theorem isPreconnected_copy (m : ℤ) : IsPreconnected (copy m '' univ) := by
  have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
  have : ConnectedSpace RigidSquare := inferInstance
  exact isPreconnected_univ.image _ (continuous_copy m).continuousOn

private theorem isPreconnected_leftClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (leftHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m - 1 - (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy (m - 1) '' univ := by
        ext p; simp only [image_univ, Nat.reduceAdd, Fin.val_eq_zero, CharP.cast_eq_zero, sub_zero,
            mem_iUnion, mem_range, Subtype.exists, Prod.exists, mem_Icc, exists_const, S]
      rw [this]; exact isPreconnected_copy (m - 1)
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m - 1 - ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m - 1 - (k : ℤ))) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptA, mem_univ _, copy_ptA _⟩
      · refine ⟨ptB, mem_univ _, ?_⟩
        rw [copy_ptB]; congr 1; omega
  have hunion : insert (glue m) (leftHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, leftHalf, mem_ofPred_eq, mem_iUnion, S]
    constructor
    · rintro (rfl | hp)
      · exact ⟨0, ⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩
      · refine ⟨(m - 1 - p.1).toNat, ⟨(m - 1 - p.1).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m - 1 - ((m - 1 - p.1).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp only [copy, ne_eq, p.2.property, ↓reduceDIte, Subtype.coe_eta, Prod.mk.eta]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        by_cases hi0 : i.val = 0
        · left; rw [hi0]; simp only [CharP.cast_eq_zero, sub_zero, sub_add_cancel]
        · right; change m - 1 - (i.val : ℤ) + 1 < m; omega
      · right; simp only [copy, hx, ↓reduceDIte]; omega
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem isPreconnected_rightClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (rightHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m + (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy m '' univ := by ext p; simp only [image_univ, Nat.reduceAdd,
          Fin.val_eq_zero, CharP.cast_eq_zero, add_zero, mem_iUnion, mem_range, Subtype.exists,
          Prod.exists, mem_Icc, exists_const, S]
      rw [this]; exact isPreconnected_copy m
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m + ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m + (k : ℤ) + 1)) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptB, mem_univ _, copy_ptB _⟩
      · refine ⟨ptA, mem_univ _, ?_⟩
        rw [copy_ptA]; congr 1; omega
  have hunion : insert (glue m) (rightHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_iUnion, S]
    constructor
    · rintro (rfl | ⟨hp, _⟩)
      · exact ⟨0, ⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩
      · refine ⟨(p.1 - m).toNat, ⟨(p.1 - m).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m + ((p.1 - m).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp only [copy, ne_eq, p.2.property, ↓reduceDIte, Subtype.coe_eta, Prod.mk.eta]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        right; refine ⟨by change m ≤ m + (i.val : ℤ) + 1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp only [ne_eq, glue] at this; omega
      · by_cases h0 : i.val = 0 ∧ x = ptA
        · left; rw [h0.1, h0.2, copy_ptA]; simp only [CharP.cast_eq_zero, add_zero]
        · right
          simp only [copy, hx, ↓reduceDIte]
          refine ⟨by omega, fun heq ↦ h0 ⟨?_, ?_⟩⟩
          · have hfst : m + (i.val : ℤ) = m := congrArg Prod.fst heq
            omega
          · exact congrArg Subtype.val (congrArg Prod.snd heq)
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem not_isCutIntoTwoNonCompact_of_ne_glue {m : ℤ} {x : RigidSquare}
    (hxA : x ≠ ptA) (hxB : x ≠ ptB) : ¬IsCutIntoTwoNonCompact (copy m x) := by
  rintro ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  let B : Set RigidSquare := range baseIncl \ {x}
  have hBconn : IsPreconnected B := by
    by_cases hxbase : x ∈ range baseIncl
    · obtain ⟨q, rfl⟩ := hxbase
      have himg : baseIncl '' ({q}ᶜ : Set (I × I)) = B := by
        ext y
        simp only [B, mem_image, mem_compl_iff, mem_singleton_iff, mem_sdiff, mem_range]
        constructor
        · rintro ⟨r, hrq, rfl⟩
          exact ⟨⟨r, rfl⟩, fun h ↦ hrq (congrArg RigidAttachment.baseRetract h)⟩
        · rintro ⟨⟨r, rfl⟩, hne⟩
          exact ⟨r, fun h ↦ hne (h ▸ rfl), rfl⟩
      rw [← himg]
      exact (RigidCompactCombAttachment.preconnected_punctured_product q).image _
        hbase_cont.continuousOn
    · have : B = range baseIncl := sdiff_singleton_eq_self hxbase
      rw [this]
      exact isPreconnected_range hbase_cont
  have hA_B : ptA ∈ B := ⟨⟨(0, 0), rfl⟩, hxA.symm⟩
  have hB_B : ptB ∈ B := ⟨⟨(1, 1), rfl⟩, hxB.symm⟩
  let C : Set Point :=
    (insert (glue m) (leftHalf m) ∪ copy m '' B) ∪ insert (glue (m + 1)) (rightHalf (m + 1))
  have hCconn : IsPreconnected C := by
    have h1 : IsPreconnected (insert (glue m) (leftHalf m) ∪ copy m '' B) :=
      (isPreconnected_leftClosed m).union (glue m) (mem_insert ..)
        ⟨ptA, hA_B, copy_ptA m⟩ (hBconn.image _ (continuous_copy m).continuousOn)
    exact h1.union (glue (m + 1)) (Or.inr ⟨ptB, hB_B, copy_ptB m⟩) (mem_insert ..)
      (isPreconnected_rightClosed (m + 1))
  have hCsub : C ⊆ {copy m x}ᶜ := by
    rintro p ((hp | ⟨y, hy, rfl⟩) | hp) heq
    · rcases hp with rfl | hp
      · exact hxA (copy_injective m ((copy_ptA m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : p.1 < m := hp
        omega
    · exact hy.2 (copy_injective m heq)
    · rcases hp with rfl | hp
      · exact hxB (copy_injective m ((copy_ptB m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : m + 1 ≤ p.1 := hp.1
        omega
  have hcomp_sub : Cᶜ ⊆ copy m '' univ := by
    intro p hp
    have h1 : ¬(p.1 < m) := fun hlt ↦ hp (Or.inl (Or.inl (Or.inr hlt)))
    have h2 : ¬(m + 1 ≤ p.1) := fun hge ↦ by
      by_cases hgl : p = glue (m + 1)
      · exact hp (Or.inr (Or.inl hgl))
      · exact hp (Or.inr (Or.inr ⟨hge, hgl⟩))
    have hpm : p.1 = m := by omega
    refine ⟨p.2.val, mem_univ _, ?_⟩
    simp only [copy, p.2.property, ↓reduceDIte]
    exact Prod.ext hpm.symm rfl
  have : T2Space Point := t2Space
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have hcopy_comp : IsCompact (copy m '' univ) := isCompact_univ.image (continuous_copy m)
  have hcopy_closed : IsClosed (copy m '' univ) := hcopy_comp.isClosed
  have hCU_or_CV : C ⊆ U ∨ C ⊆ V := by
    by_cases hCU : (C ∩ U).Nonempty
    · by_cases hCV : (C ∩ V).Nonempty
      · obtain ⟨z, -, hzU, hzV⟩ := hCconn U V hUo hVo (hCsub.trans hcov.symm.subset) hCU hCV
        exact absurd hzV (Set.disjoint_left.1 hUV hzU)
      · left; intro z hz
        rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
        · exact hzU
        · exact absurd ⟨z, hz, hzV⟩ hCV
    · right; intro z hz
      rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
      · exact absurd ⟨z, hz, hzU⟩ hCU
      · exact hzV
  rcases hCU_or_CV with hCU | hCV
  · apply hVn
    have hVsub : V ⊆ copy m '' univ := fun p hpV ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV (hCU hpC) hpV
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hVsub hcopy_closed)
  · apply hUn
    have hUsub : U ⊆ copy m '' univ := fun p hpU ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV hpU (hCV hpC)
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hUsub hcopy_closed)

private theorem isCutIntoTwoNonCompact_iff (p : Point) :
    IsCutIntoTwoNonCompact p ↔ ∃ m : ℤ, p = glue m := by
  constructor
  · intro hcut
    rcases p with ⟨m, ⟨x, hxB⟩⟩
    by_cases hxA : x = ptA
    · exact ⟨m, Prod.ext rfl (Subtype.ext hxA)⟩
    · exfalso
      have hcopy : copy m x = (m, ⟨x, hxB⟩) := by simp only [copy, hxB, ↓reduceDIte, ne_eq]
      exact not_isCutIntoTwoNonCompact_of_ne_glue hxA hxB (hcopy ▸ hcut)
  · rintro ⟨m, rfl⟩
    exact isCutIntoTwoNonCompact_glue m

private theorem homeomorph_glue (h : Point ≃ₜ Point) (m : ℤ) :
    ∃ n : ℤ, h (glue m) = glue n := by
  refine (isCutIntoTwoNonCompact_iff (h (glue m))).1 ?_
  obtain ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩ := isCutIntoTwoNonCompact_glue m
  refine ⟨h '' U, h '' V, h.isOpenMap U hUo, h.isOpenMap V hVo, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    exact Set.disjoint_left.1 hUV ha (h.injective heq ▸ hb)
  · ext p
    simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩) heq
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inl ha
        exact hmem (h.injective heq)
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inr ha
        exact hmem (h.injective heq)
    · intro hp
      have hmem : h.symm p ∈ U ∪ V := by
        rw [hcov]; intro heq; exact hp (by rw [← heq, h.apply_symm_apply])
      rcases hmem with hU | hV
      · exact Or.inl ⟨h.symm p, hU, h.apply_symm_apply p⟩
      · exact Or.inr ⟨h.symm p, hV, h.apply_symm_apply p⟩
  · intro hc
    have hcl : h '' closure U = closure (h '' U) := h.image_closure U
    rw [← hcl] at hc
    have hsub : closure U = h.symm '' (h '' closure U) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa only [Homeomorph.symm_apply_apply] using hq
    exact hUn (hsub ▸ hc.image h.symm.continuous)
  · intro hc
    have hcl : h '' closure V = closure (h '' V) := h.image_closure V
    rw [← hcl] at hc
    have hsub : closure V = h.symm '' (h '' closure V) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa only [Homeomorph.symm_apply_apply] using hq
    exact hVn (hsub ▸ hc.image h.symm.continuous)

private theorem isPreconnected_rigidSquare_diff_AB :
    IsPreconnected (({ptA, ptB}ᶜ : Set RigidSquare)) := by
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl := (continuous_id.prodMk continuous_const).subtype_mk _
  let B0 : Set (I × I) := ({((0 : I), (0 : I)), ((1 : I), (1 : I))}ᶜ : Set (I × I))
  have hB0 : IsPreconnected B0 := by
    let p0 : I × I := (0, 1)
    have hp0 : p0 ∈ B0 := by
      simp only [mem_compl_iff, mem_insert_iff, Prod.mk.injEq, one_ne_zero, and_false,
          mem_singleton_iff, zero_ne_one, and_true, or_self, not_false_eq_true, B0, p0]
    refine isPreconnected_of_forall p0 fun q hq ↦ ?_
    by_cases hq1 : q.1 = 0
    · -- Segment `{0} × I` minus `(0, 0)`: `q.2 > 0`
      have hq2 : q.2 ≠ 0 := fun h ↦ hq (Or.inl (Prod.ext hq1 h))
      let S : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
      refine ⟨S, ?_, ⟨rfl, one_ne_zero⟩, ⟨hq1, hq2⟩, ?_⟩
      · rintro ⟨a, b⟩ ⟨rfl, hb⟩ (h | h)
        · exact hb (congrArg Prod.snd h)
        · exact zero_ne_one (congrArg Prod.fst h)
      · have hI : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp only [mem_compl_iff, mem_singleton_iff, mem_Ioi, lt_iff_le_and_ne, zero_le,
                ne_eq, eq_comm, true_and]
          rw [this]; exact isPreconnected_Ioi
        exact isPreconnected_singleton.prod hI
    · -- Connect `p0 = (0, 1)` to `(q.1, 1)` along `I × {1}` (if `q.1 ≠ 1`), or to `(q.1, q.2)` via
      -- `{q.1} × I` minus `(1, 1)`
      by_cases hq1' : q.1 = 1
      · have hq2 : q.2 ≠ 1 := fun h ↦ hq (Or.inr (Prod.ext hq1' h))
        let S1 : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
        let S2 : Set (I × I) := (univ : Set I) ×ˢ ({q.2} : Set I)
        -- If `q.2 = 0`, connect `(0, 1) → (1/2, 1) → (1/2, 0) → (1, 0)`!
        let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
        have hmid0 : mid ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        have hmid1 : mid ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({mid} : Set I) ×ˢ univ
        let T3 : Set (I × I) := ({0}ᶜ : Set I) ×ˢ ({q.2} : Set I)
        have hI0 : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp only [mem_compl_iff, mem_singleton_iff, mem_Ioi, lt_iff_le_and_ne, zero_le,
                ne_eq, eq_comm, true_and]
          rw [this]; exact isPreconnected_Ioi
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        have hT12 : IsPreconnected (T1 ∪ T2) :=
          (hI1.prod isPreconnected_singleton).union (mid, 1) ⟨hmid1, rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)
        have hT123 : IsPreconnected ((T1 ∪ T2) ∪ T3) :=
          hT12.union (mid, q.2) (Or.inr ⟨rfl, trivial⟩) ⟨hmid0, rfl⟩
            (hI0.prod isPreconnected_singleton)
        refine ⟨(T1 ∪ T2) ∪ T3, ?_, Or.inl (Or.inl ⟨zero_ne_one, rfl⟩),
          Or.inr ⟨hq1, rfl⟩, hT123⟩
        rintro ⟨a, b⟩ ((⟨ha1, rfl⟩ | ⟨rfl, -⟩) | ⟨ha0, rfl⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hmid0 (congrArg Prod.fst h)
        · exact hmid1 (congrArg Prod.fst h)
        · exact ha0 (congrArg Prod.fst h)
        · exact hq2 (congrArg Prod.snd h)
      · let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({q.1} : Set I) ×ˢ univ
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        refine ⟨T1 ∪ T2, ?_, Or.inl ⟨zero_ne_one, rfl⟩, Or.inr ⟨rfl, trivial⟩,
          (hI1.prod isPreconnected_singleton).union (q.1, 1) ⟨hq1', rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)⟩
        rintro ⟨a, b⟩ (⟨ha1, rfl⟩ | ⟨rfl, -⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hq1 (congrArg Prod.fst h)
        · exact hq1' (congrArg Prod.fst h)
  have hB0_sub : baseIncl '' B0 ⊆ ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rintro _ ⟨q, hq, rfl⟩ (h | h)
    · exact hq (Or.inl (congrArg RigidAttachment.baseRetract h))
    · exact hq (Or.inr (congrArg RigidAttachment.baseRetract h))
  have hB0_img : IsPreconnected (baseIncl '' B0) := hB0.image _ hbase_cont.continuousOn
  -- Every point of `RigidSquare \ {ptA, ptB}` either lies in `baseIncl '' B0` or in the `n`-th
  -- attached `RigidSubtree n` rooted at `baseIncl (squareDenseSeq n) ∈ baseIncl '' B0`.
  have hcover : ({ptA, ptB}ᶜ : Set RigidSquare) =
      baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := by
    ext x
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union, mem_image, mem_iUnion,
      mem_univ, true_and]
    constructor
    · intro hx
      rcases x.property with h0 | ⟨n, h1, hsub⟩
      · left
        refine ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h0.symm)⟩
        rintro (h | h)
        · exact hx (Or.inl (Subtype.ext (Prod.ext h h0)))
        · exact hx (Or.inr (Subtype.ext (Prod.ext h h0)))
      · right
        exact ⟨n, ⟨x.val.2, hsub⟩, Subtype.ext (Prod.ext h1.symm rfl)⟩
    · rintro (⟨q, hq, rfl⟩ | ⟨n, z, rfl⟩)
      · exact hB0_sub ⟨q, hq, rfl⟩
      · rintro (h | h)
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
          linarith
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
          linarith
  rw [hcover]
  have htree : ∀ n : ℕ, IsPreconnected ((fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    isPreconnected_univ.image _
      ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).continuousOn
  have hbase_mem : ∀ n : ℕ,
      baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈ baseIncl '' B0 := fun n ↦ by
    refine ⟨RigidAttachmentsConstruction.squareDenseSeq n, ?_, rfl⟩
    rintro (h | h)
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
      linarith
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
      linarith
  have hmeet : ∀ n : ℕ, baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := fun n ↦
    ⟨RigidSubtree.root n, mem_univ _, rfl⟩
  have hstep : ∀ n : ℕ, IsPreconnected (baseIncl '' B0 ∪
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    hB0_img.union _ (hbase_mem n) (hmeet n) (htree n)
  have hun : baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ =
      ⋃ n : ℕ, (baseIncl '' B0 ∪ (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := by
    ext x
    simp only [mem_union, mem_iUnion]
    exact ⟨fun hx ↦ hx.elim (fun h ↦ ⟨0, Or.inl h⟩) (fun ⟨i, hi⟩ ↦ ⟨i, Or.inr hi⟩),
      fun ⟨i, hi⟩ ↦ hi.elim Or.inl (fun h ↦ Or.inr ⟨i, h⟩)⟩
  rw [hun, ← sUnion_range]
  exact isPreconnected_sUnion (baseIncl (0, 1)) _
    (by rintro _ ⟨n, rfl⟩; exact Or.inl ⟨(0, 1), by simp [B0], rfl⟩)
    (by rintro _ ⟨n, rfl⟩; exact hstep n)

private theorem isClosedEmbedding_copy (m : ℤ) : IsClosedEmbedding (copy m) := by
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have : T2Space Point := t2Space
  exact (continuous_copy m).isClosedEmbedding (copy_injective m)

private theorem closure_copy_interior (m : ℤ) :
    closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) = copy m '' univ := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hdense : Dense ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x ∈ ({ptA, ptB}ᶜ : Set RigidSquare)
    · exact ⟨x, hxU, hx⟩
    · have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
      have : ConnectedSpace RigidSquare := inferInstance
      have : Nontrivial RigidSquare := ⟨⟨ptA, ptB, ptA_ne_ptB⟩⟩
      -- Every nonempty open set in a connected T1 nontrivial space is infinite.
      have hinf : U.Infinite := by
        intro hfin
        have hcl : IsClosed U := hfin.isClosed
        have hclop : IsClopen U := ⟨hcl, hUo⟩
        have huniv := hclop.eq_univ ⟨x, hxU⟩
        have hfin_u : (univ : Set RigidSquare).Finite := huniv ▸ hfin
        have : Finite RigidSquare := Set.finite_univ_iff.mp hfin_u
        have hinf_I : Infinite I := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
        have hinf_R : Infinite RigidSquare :=
          Infinite.of_injective (fun t : I ↦ RigidAttachment.baseIncl ((0 : I), t))
            (fun a b h ↦ congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
        exact not_finite RigidSquare
      obtain ⟨y, hyU, hyAB⟩ := (hinf.sdiff (Set.toFinite ({ptA, ptB} : Set RigidSquare))).nonempty
      exact ⟨y, hyU, hyAB⟩
  have hcl : closure ({ptA, ptB}ᶜ : Set RigidSquare) = univ := hdense.closure_eq
  rw [(isClosedEmbedding_copy m).closure_image_eq, hcl]

private theorem homeomorph_is_shift (h : Point ≃ₜ Point) :
    ∃ k : ℤ, ∀ p : Point, h p = (p.1 + k, p.2) := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
    isClosed_singleton.union isClosed_singleton
  have hcopy_action : ∀ m : ℤ, ∃ σm : ℤ, ∀ x : RigidSquare, h (copy m x) = copy σm x := by
    intro m
    let mid : RigidSquare := RigidAttachment.baseIncl ((0 : I), (1 : I))
    have hmidA : mid ≠ ptA := fun h ↦
      one_ne_zero (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
    have hmidB : mid ≠ ptB := fun h ↦
      zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)
    have hmid_not_glue : ∀ k : ℤ, h (copy m mid) ≠ glue k := by
      intro k heq
      obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
      have h1 : copy m mid = glue l := by
        have := congrArg h.symm heq; rwa [h.symm_apply_apply, hl] at this
      exact not_isCutIntoTwoNonCompact_of_ne_glue hmidA hmidB
        (h1 ▸ isCutIntoTwoNonCompact_glue l)
    rcases hval : h (copy m mid) with ⟨σm, ⟨y0, hy0B⟩⟩
    have hy0A : y0 ≠ ptA := fun heq ↦
      hmid_not_glue σm (hval.trans (Prod.ext rfl (Subtype.ext heq)))
    have himg_sub : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
        copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
      have hconn : IsPreconnected (h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy m).continuousOn).image _
          h.continuous.continuousOn
      let W : Set Point := copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image σm hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_union : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h (copy m x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h (copy m x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
          have h1 : copy m x = glue l := by
            have := congrArg h.symm hgl; rwa [h.symm_apply_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = σm
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp only [hk, ↓reduceIte, ne_eq, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = σm
        · simp only [hkeq, ↓reduceIte, mem_empty_iff_false] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      exact hconn.subset_left_of_subset_union hWo hWcompl hdisj hsub_union
        ⟨h (copy m mid), ⟨copy m mid, ⟨mid, by simp [hmidA, hmidB], rfl⟩, rfl⟩,
          by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩⟩
    have himg_cl : h '' (copy m '' univ) ⊆ copy σm '' univ := by
      have := (h.image_closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
      rw [closure_copy_interior m] at this
      rw [← this]
      have hsub := closure_mono himg_sub
      rwa [closure_copy_interior σm] at hsub
    -- Same for `h.symm` on `σm` gives equality `h '' (copy m '' univ) = copy σm '' univ`!
    have himg_eq : h '' (copy m '' univ) = copy σm '' univ := by
      apply Subset.antisymm himg_cl
      have hconn_inv : IsPreconnected (h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy σm).continuousOn).image _
          h.symm.continuous.continuousOn
      let W : Set Point := copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image m hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_u : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h.symm (copy σm x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h.symm (copy σm x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h k
          have h1 : copy σm x = glue l := by
            have := congrArg h hgl; rwa [h.apply_symm_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = m
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp only [hk, ↓reduceIte, ne_eq, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = m
        · simp only [hkeq, ↓reduceIte, mem_empty_iff_false] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      have hinv_sub : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆ W :=
        hconn_inv.subset_left_of_subset_union hWo hWcompl hdisj hsub_u
          ⟨copy m mid, ⟨h (copy m mid),
            by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩,
            h.symm_apply_apply _⟩, ⟨mid, by simp [hmidA, hmidB], rfl⟩⟩
      have hinv_cl : h.symm '' (copy σm '' univ) ⊆ copy m '' univ := by
        have := (h.symm.image_closure (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
        rw [closure_copy_interior σm] at this
        rw [← this]
        have hsub := closure_mono hinv_sub
        rwa [closure_copy_interior m] at hsub
      intro p hp
      have hq : h.symm p ∈ copy m '' univ := hinv_cl ⟨p, hp, rfl⟩
      exact ⟨h.symm p, hq, h.apply_symm_apply p⟩
    -- Induce a self-homeomorphism of `RigidSquare`; rigidity forces it to be `id`!
    have hmem : ∀ x : RigidSquare, ∃ z : RigidSquare, h (copy m x) = copy σm z := by
      intro x
      have hx : h (copy m x) ∈ copy σm '' univ :=
        himg_eq ▸ ⟨copy m x, ⟨x, mem_univ _, rfl⟩, rfl⟩
      obtain ⟨z, -, hz⟩ := hx
      exact ⟨z, hz.symm⟩
    have hmem_inv : ∀ z : RigidSquare, ∃ x : RigidSquare, h.symm (copy σm z) = copy m x := by
      intro z
      have hz : copy σm z ∈ h '' (copy m '' univ) := himg_eq.symm ▸ ⟨z, mem_univ _, rfl⟩
      obtain ⟨p, ⟨x, -, rfl⟩, hp⟩ := hz
      exact ⟨x, by simpa only [hp] using h.symm_apply_apply (copy m x)⟩
    choose f hf using hmem
    choose g hg using hmem_inv
    let e : RigidSquare ≃ₜ RigidSquare :=
      { toFun := f
        invFun := g
        left_inv := fun x ↦ copy_injective m (by rw [← hg (f x), ← hf x, h.symm_apply_apply])
        right_inv := fun z ↦ copy_injective σm (by rw [← hf (g z), ← hg z, h.apply_symm_apply])
        continuous_toFun := (isClosedEmbedding_copy σm).isInducing.continuous_iff.2
          (by simpa only [comp_def, hf] using h.continuous.comp (continuous_copy m))
        continuous_invFun := (isClosedEmbedding_copy m).isInducing.continuous_iff.2
          (by simpa only [comp_def, hg] using h.symm.continuous.comp (continuous_copy σm)) }
    have hid : e = Homeomorph.refl RigidSquare := RigidSquare.rigidSpace.out e
    refine ⟨σm, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSquare ≃ₜ RigidSquare ↦ k x) hid
    simpa only [hfx] using hf x
  let shiftIdx : ℤ → ℤ := fun m ↦ (hcopy_action m).choose
  have hshiftIdx : ∀ m x, h (copy m x) = copy (shiftIdx m) x :=
    fun m ↦ (hcopy_action m).choose_spec
  have hstep : ∀ m : ℤ, shiftIdx (m + 1) = shiftIdx m + 1 := by
    intro m
    have h1 : h (copy m ptB) = copy (shiftIdx m) ptB := hshiftIdx m ptB
    have h2 : h (copy (m + 1) ptA) = copy (shiftIdx (m + 1)) ptA := hshiftIdx (m + 1) ptA
    rw [copy_ptB, copy_ptB] at h1
    rw [copy_ptA, copy_ptA] at h2
    have h3 : glue (shiftIdx m + 1) = glue (shiftIdx (m + 1)) := h1.symm.trans h2
    exact (congrArg Prod.fst h3).symm
  have hshiftIdx_eq : ∀ m : ℤ, shiftIdx m = m + shiftIdx 0 := by
    intro m
    induction m using Int.induction_on with
    | zero => simp only [zero_add]
    | succ n ih => rw [hstep n, ih]; omega
    | pred n ih =>
      have := hstep (-(n : ℤ) - 1)
      have h1 : -(n : ℤ) - 1 + 1 = -(n : ℤ) := by omega
      rw [h1] at this
      omega
  refine ⟨shiftIdx 0, fun ⟨m, ⟨x, hxB⟩⟩ ↦ ?_⟩
  have h1 := hshiftIdx m x
  rw [hshiftIdx_eq m] at h1
  simp only [copy, hxB, ↓reduceDIte] at h1
  exact h1

/-- The homeomorphism group of `Point` is countable (isomorphic to `ℤ`). -/
theorem countableHomeomorphismGroup : CountableHomeomorphismGroup Point := by
  refine ⟨?_⟩
  have hinj : Injective (fun h : Point ≃ₜ Point ↦ (homeomorph_is_shift h).choose) := by
    intro h₁ h₂ heq
    apply Homeomorph.ext
    intro p
    have h1 := (homeomorph_is_shift h₁).choose_spec p
    have h2 := (homeomorph_is_shift h₂).choose_spec p
    dsimp only at heq
    rw [h1, h2, heq]
  exact hinj.countable

end TopologyByExample.Spaces.IntegerShiftRigidSpace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LexicographicHomogeneous
section _Consolidated_003

/-!
# Homogeneity of the lexicographic integer power

Coordinatewise translation preserves the order at the first differing index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.LexicographicIntegerOmegaOne

/-- Coordinatewise translations act transitively in the lexicographic order topology. -/
theorem homogeneousSpace : HomogeneousSpace LexicographicIntegerOmegaOne := by
  refine ⟨fun x y ↦ ?_⟩
  let d : OmegaOne → ℤ := fun i ↦ y i - x i
  let e : LexicographicIntegerOmegaOne ≃ LexicographicIntegerOmegaOne :=
    { toFun := fun z ↦ toLex (fun i ↦ d i + z i)
      invFun := fun z ↦ toLex (fun i ↦ z i - d i)
      left_inv := fun z ↦ funext fun i ↦ add_sub_cancel_left (d i) (z i)
      right_inv := fun z ↦ funext fun i ↦ add_sub_cancel (d i) (z i) }
  have hm : StrictMono e := by
    rintro u v ⟨i, h, hi⟩
    exact ⟨i, fun j hj ↦ congrArg (d j + ·) (h j hj), add_lt_add_right hi _⟩
  let f : LexicographicIntegerOmegaOne ≃o LexicographicIntegerOmegaOne :=
    { toEquiv := e, map_rel_iff' := hm.le_iff_le }
  exact ⟨f.toHomeomorph, funext fun i ↦ sub_add_cancel (y i) (x i)⟩

end TopologyByExample.LexicographicIntegerOmegaOne

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.BoxComposition
section _Consolidated_004

/-!
# Composition on the homeomorphism group of the real box power

A compact subset meets only finitely many eventual-equality classes. An arbitrarily small
translation can therefore move zero to a class missed by the compact set. A second
homeomorphism fixes the compact set and changes the zeroth coordinate on a clopen
neighbourhood of that class. Their composition witnesses discontinuity at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.BoxRealPower

/-- A compact set of box sequences meets only finitely many eventual-equality classes. -/
theorem finite_image_toNabla {K : Set Space} (hK : IsCompact K) : (toNabla '' K).Finite := by
  have : PSpace Nabla := by
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hU, rfl⟩ := hs.eq_iInter_nat
    exact nabla_isOpen_iInter _ hU
  exact anticompactSpace_of_pSpace_of_t1Space.finite_of_isCompact _
    (hK.image isQuotientMap_toNabla.continuous)

private theorem escape {K W : Set Space} (hK : IsCompact K) (hW : IsOpen W) (hw : W.Nonempty) :
    ∃ y ∈ W, toNabla y ∉ toNabla '' K := by
  obtain ⟨b, hb⟩ := exists_block hW hw
  choose rep hrep using isQuotientMap_toNabla.surjective
  have hf := finite_image_toNabla hK
  choose v hv havoid using fun n ↦ (Ioo_infinite (b.lt n)).exists_notMem_finite
    (hf.image fun q ↦ (rep q).coord n)
  let y : Space := ⟨v⟩
  refine ⟨y, hb (b.open_subset_closed hv), fun hy ↦ ?_⟩
  have he : EventuallyEqual (rep (toNabla y)) y := Quotient.exact (hrep (toNabla y))
  obtain ⟨n, hn⟩ := he
  exact havoid n ⟨_, hy, hn n le_rfl⟩

private theorem shift {K : Set Space} (hK : IsCompact K) {y : Space}
    (hy : toNabla y ∉ toNabla '' K) :
    ∃ g : Space ≃ₜ Space, (∀ x ∈ K, g x = x) ∧ (g y).coord 0 = 2 := by
  obtain ⟨C, hc, hyC, sub⟩ := nabla_exists_isClopen_mem
    (finite_image_toNabla hK).isClosed.isOpen_compl hy
  let d := coordinateLine 0 0 (2 - y.coord 0)
  let v := C.indicator (fun _ ↦ d)
  have hv : Continuous v := hc.continuous_indicator continuous_const
  have hzero (q : Nabla) (n : ℕ) (hn : 1 ≤ n) : (v q).coord n = 0 := by
    by_cases h : q ∈ C
    · simp only [coordinateLine, h, indicator_of_mem, Function.update_of_ne (Nat.ne_of_gt hn), v, d]
      rfl
    · rw [show v q = 0 from indicator_of_notMem h _]
      rfl
  have hadd (x : Space) : toNabla (x + v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + (v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, add_zero]
  have hsub (x : Space) : toNabla (x + -v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + -(v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, neg_zero, add_zero]
  let g : Space ≃ₜ Space :=
    { toFun := fun x ↦ x + v (toNabla x)
      invFun := fun x ↦ x + -v (toNabla x)
      left_inv := fun x ↦ by dsimp only; rw [hadd, add_neg_cancel_right]
      right_inv := fun x ↦ by dsimp only; rw [hsub, neg_add_cancel_right]
      continuous_toFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous)
      continuous_invFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous).neg }
  refine ⟨g, fun x hx ↦ ?_, ?_⟩
  · have h : toNabla x ∉ C := fun hc ↦ sub hc ⟨x, hx, rfl⟩
    change x + v (toNabla x) = x
    rw [show v (toNabla x) = 0 from indicator_of_notMem h _, add_zero]
  · change y.coord 0 + (v (toNabla y)).coord 0 = 2
    simp only [coordinateLine, hyC, indicator_of_mem, Function.update_self, add_sub_cancel, v, d]

/-- The compact-open homeomorphism group of the countable box power of the real line
does not have continuous composition. -/
theorem not_continuous_comp :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    ¬Continuous (fun p : (Space ≃ₜ Space) × (Space ≃ₜ Space) ↦ p.1.trans p.2) := by
  intro t h
  have : T2Space Space := T2Space.of_injective_continuous
    (fun _ _ he ↦ Space.ext he) continuous_toProduct
  let U := (fun x : Space ↦ x.coord 0) ⁻¹' Iio (1 : ℝ)
  have hu : IsOpen U := isOpen_Iio.preimage (continuous_coord 0)
  have hz : (0 : Space) ∈ U := show (0 : ℝ) < 1 from zero_lt_one
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f {0} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hu).preimage continuous_induced_dom
  have hc := ho.preimage h
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd, sub⟩ :=
    hc (Homeomorph.refl Space) (Homeomorph.refl Space) (by simp [B, MapsTo, hz])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp hD
  rw [← he] at hd
  obtain ⟨K, V, hK, _, _, test⟩ := HomeoGroups.compactOpenControl 0 hs hd
  have ht : Continuous (fun y : Space ↦ Homeomorph.addLeft y) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_box_add
  have hi : Homeomorph.addLeft (0 : Space) = Homeomorph.refl Space := by ext; simp only [
      Homeomorph.coe_addLeft, zero_add, Homeomorph.refl_apply, id_eq]
  have hmem : Homeomorph.addLeft (0 : Space) ∈ A := hi.symm ▸ ha
  obtain ⟨y, hy, hyK⟩ := escape hK (hA.preimage ht) ⟨0, hmem⟩
  obtain ⟨g, hg, hgy⟩ := shift hK hyK
  have hgD : g ∈ D := by
    rw [← he]
    exact test g fun x hx ↦ .inl (hg x hx)
  have hfg : ((Homeomorph.addLeft y).trans g).toContinuousMap ∈
      {f : C(Space, Space) | MapsTo f {0} U} :=
    sub (show (Homeomorph.addLeft y, g) ∈ A ×ˢ D from ⟨hy, hgD⟩)
  have hlt : (g (y + 0)).coord 0 < 1 := hfg (mem_singleton _)
  rw [add_zero, hgy] at hlt
  norm_num at hlt

/-- The box power fails the compact-open group property. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space :=
  fun h ↦ not_continuous_comp h.continuous_comp

end TopologyByExample.BoxRealPower

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
section _Consolidated_005

/-!
# Hausdorff space with infinitely many open orbits and non-compact-open homeomorphism group

The disjoint union of the countable box power of `ℝ` (`BoxRealPower.Space`) with the countable
disjoint union $\bigsqcup_{n \in \mathbb{N}} \mathbb{R}^{\mathrm{IterSet}(n + 2)}$, where
$\mathrm{IterSet}(0) = \mathbb{N}$ and
$\mathrm{IterSet}(k + 1) = \mathrm{Set}(\mathrm{IterSet}(k))$.

Each summand $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ is a connected Hausdorff topological additive
group of cardinality $\beth_{n + 3}$, while `BoxRealPower.Space` is a homogeneous Hausdorff space
of cardinality $\beth_1 < \beth_3$. Hence every homeomorphism preserves `BoxRealPower.Space` and
each connected component $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ setwise, so the homeomorphism
orbits are precisely the clopen summands (infinitely many open orbits). Because the homeomorphism
group of `BoxRealPower.Space` embeds into that of the disjoint union in the compact-open topology,
the compact-open topology fails to make the homeomorphism group a topological group.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace

/-- Iterated power set of `ℕ`: `IterSet 0 = ℕ`, `IterSet (k + 1) = Set (IterSet k)`. -/
def IterSet : ℕ → Type
  | 0 => ℕ
  | k + 1 => Set (IterSet k)

private theorem mk_iterSet_lt_succ (k : ℕ) : #(IterSet k) < #(IterSet (k + 1)) := by
  change #(IterSet k) < #(Set (IterSet k))
  rw [Cardinal.mk_set]
  exact Cardinal.cantor _

private theorem mk_iterSet_strictMono : StrictMono (fun k ↦ #(IterSet k)) :=
  strictMono_nat_of_lt_succ mk_iterSet_lt_succ

private theorem aleph0_le_mk_iterSet (k : ℕ) : ℵ₀ ≤ #(IterSet k) := by
  have h0 : #(IterSet 0) = ℵ₀ := Cardinal.mk_nat
  rw [← h0]
  exact mk_iterSet_strictMono.monotone (Nat.zero_le k)

private theorem mk_iterSet_real_arrow (k : ℕ) : #(IterSet k → ℝ) = #(IterSet (k + 1)) := by
  rw [Cardinal.mk_arrow, Cardinal.mk_real, ← Cardinal.two_power_aleph0]
  simp only [Cardinal.lift_id]
  rw [← Cardinal.power_mul,
    Cardinal.mul_eq_right (aleph0_le_mk_iterSet k) (aleph0_le_mk_iterSet k)
      Cardinal.aleph0_ne_zero]
  change (2 : Cardinal) ^ #(IterSet k) = #(Set (IterSet k))
  rw [Cardinal.mk_set]

/-- The `n`-th connected homogeneous summand `IterSet (n + 2) → ℝ`. -/
abbrev RealPow (n : ℕ) : Type := IterSet (n + 2) → ℝ

/-- Carrier of the space: `BoxRealPower.Space ⊕ Σ n : ℕ, RealPow n`. -/
abbrev Point : Type := BoxRealPower.Space ⊕ (Σ n : ℕ, RealPow n)

instance : Nonempty Point := ⟨Sum.inl ⟨0⟩⟩

instance : Nontrivial Point := ⟨⟨Sum.inl ⟨0⟩, Sum.inr ⟨0, 0⟩, by intro h; cases h⟩⟩

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have : T2Space BoxRealPower.Space :=
    T2Space.of_injective_continuous (fun _ _ h ↦ BoxRealPower.Space.ext h)
      BoxRealPower.continuous_toProduct
  exact inferInstance

private theorem mk_boxRealPower : #(BoxRealPower.Space) = #(IterSet 1) := by
  have e : BoxRealPower.Space ≃ (ℕ → ℝ) :=
    { toFun := BoxRealPower.Space.coord
      invFun := BoxRealPower.Space.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  exact mk_iterSet_real_arrow 0

private theorem connectedComponent_inr (n : ℕ) (f : RealPow n) :
    connectedComponent (Sum.inr ⟨n, f⟩ : Point) =
      Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
  let S : Set Point := Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))
  have hSconn : IsPreconnected S :=
    (isPreconnected_univ.image _ continuous_sigmaMk.continuousOn).image _
      continuous_inr.continuousOn
  have hSopen : IsOpen S := by
    rw [isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' S = ∅ := by ext x; simp only [image_univ, range_sigmaMk,
        preimage_inl_image_inr, mem_empty_iff_false, S]
      rw [this]; exact isOpen_empty
    · have : Sum.inr ⁻¹' S = Sigma.mk n '' (univ : Set (RealPow n)) := by
        ext ⟨k, g⟩; simp only [image_univ, range_sigmaMk, mem_preimage, mem_image,
            mem_singleton_iff, Sum.inr.injEq, exists_eq_right, S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_univ; ext g; simp only [image_univ, range_sigmaMk, mem_preimage,
            mem_singleton_iff, mem_univ]
        · convert isOpen_empty; ext g; simp only [image_univ, range_sigmaMk, mem_preimage,
            mem_singleton_iff, hk, mem_empty_iff_false]
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' Sᶜ = univ := by ext x; simp only [image_univ, range_sigmaMk,
        preimage_compl, preimage_inl_image_inr, compl_empty, mem_univ, S]
      rw [this]; exact isOpen_univ
    · have : Sum.inr ⁻¹' Sᶜ = (Sigma.mk n '' (univ : Set (RealPow n)))ᶜ := by
        ext ⟨k, g⟩; simp only [image_univ, range_sigmaMk, preimage_compl, mem_compl_iff,
            mem_preimage, mem_image, mem_singleton_iff, Sum.inr.injEq, exists_eq_right, S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_empty; ext g; simp only [image_univ, range_sigmaMk,
            preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, not_true_eq_false,
            mem_empty_iff_false]
        · convert isOpen_univ; ext g; simp only [image_univ, range_sigmaMk, preimage_compl,
            mem_compl_iff, mem_preimage, mem_singleton_iff, hk, not_false_eq_true, mem_univ]
  have hmem : (Sum.inr ⟨n, f⟩ : Point) ∈ S := ⟨⟨n, f⟩, ⟨f, mem_univ _, rfl⟩, rfl⟩
  apply Subset.antisymm
  · exact isPreconnected_connectedComponent.subset_left_of_subset_union hSopen
      hSclosed.isOpen_compl disjoint_compl_right (union_compl_self S ▸ subset_univ _)
      ⟨_, mem_connectedComponent, hmem⟩
  · exact hSconn.subset_connectedComponent hmem

private theorem mk_connectedComponent_inr (n : ℕ) (f : RealPow n) :
    #(connectedComponent (Sum.inr ⟨n, f⟩ : Point)) = #(IterSet (n + 3)) := by
  rw [connectedComponent_inr n f]
  have hinj : Injective (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) :=
    fun _ _ h ↦ by cases h; rfl
  have heq : Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) =
      range (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) := by
    ext p; simp only [image_univ, range, mem_image, mem_ofPred_eq, exists_exists_eq_and]
  rw [heq, Cardinal.mk_range_eq _ hinj]
  exact mk_iterSet_real_arrow (n + 2)

private theorem mk_connectedComponent_inl_le (x : BoxRealPower.Space) :
    #(connectedComponent (Sum.inl x : Point)) ≤ #(IterSet 1) := by
  have hsub : connectedComponent (Sum.inl x : Point) ⊆
      range (Sum.inl : BoxRealPower.Space → Point) :=
    isPreconnected_connectedComponent.subset_left_of_subset_union isOpen_range_inl
      isClosed_range_inl.isOpen_compl disjoint_compl_right
      (union_compl_self _ ▸ subset_univ _)
      ⟨_, mem_connectedComponent, ⟨x, rfl⟩⟩
  calc #(connectedComponent (Sum.inl x : Point))
      ≤ #(range (Sum.inl : BoxRealPower.Space → Point)) := Cardinal.mk_le_mk_of_subset hsub
    _ = #(BoxRealPower.Space) := Cardinal.mk_range_eq Sum.inl Sum.inl_injective
    _ = #(IterSet 1) := mk_boxRealPower

private theorem homeomorph_image_connectedComponent (h : Point ≃ₜ Point) (p : Point) :
    h '' connectedComponent p = connectedComponent (h p) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image _
      h.continuous.continuousOn).subset_connectedComponent ⟨p, mem_connectedComponent, rfl⟩
  · intro y hy
    refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
    have := (isPreconnected_connectedComponent.image _
      h.symm.continuous.continuousOn).subset_connectedComponent
      ⟨h p, mem_connectedComponent, h.symm_apply_apply p⟩
    exact this ⟨y, hy, rfl⟩

private theorem mk_connectedComponent_homeomorph (h : Point ≃ₜ Point) (p : Point) :
    #(connectedComponent (h p)) = #(connectedComponent p) := by
  rw [← homeomorph_image_connectedComponent h p]
  exact Cardinal.mk_image_eq h.injective

private theorem homeomorph_inr_same_index (h : Point ≃ₜ Point) (n : ℕ) (f : RealPow n) :
    ∃ g : RealPow n, h (Sum.inr ⟨n, f⟩) = Sum.inr ⟨n, g⟩ := by
  have hmk := mk_connectedComponent_homeomorph h (Sum.inr ⟨n, f⟩)
  rw [mk_connectedComponent_inr] at hmk
  cases hval : h (Sum.inr ⟨n, f⟩) with
  | inl y =>
    rw [hval] at hmk
    have hle := mk_connectedComponent_inl_le y
    rw [hmk] at hle
    exact (not_lt_of_ge hle (mk_iterSet_strictMono (by omega : 1 < n + 3))).elim
  | inr p =>
    rcases p with ⟨m, g⟩
    rw [hval, mk_connectedComponent_inr] at hmk
    have hmn : m + 3 = n + 3 := mk_iterSet_strictMono.injective hmk
    have : m = n := by omega
    subst this
    exact ⟨g, rfl⟩

private theorem homeomorph_inl_inl (h : Point ≃ₜ Point) (x : BoxRealPower.Space) :
    ∃ y : BoxRealPower.Space, h (Sum.inl x) = Sum.inl y := by
  cases hval : h (Sum.inl x) with
  | inl y => exact ⟨y, rfl⟩
  | inr p =>
    rcases p with ⟨n, g⟩
    obtain ⟨f, hf⟩ := homeomorph_inr_same_index h.symm n g
    have : (Sum.inl x : Point) = Sum.inr ⟨n, f⟩ := by
      have := congrArg h.symm hval
      rw [h.symm_apply_apply, hf] at this
      exact this
    cases this

/-- Every `Homeo(Point)`-orbit is open (precisely the clopen summands). -/
theorem openOrbitsSpace : OpenOrbitsSpace Point := by
  refine ⟨fun p ↦ ?_⟩
  cases p with
  | inl x =>
    have horb : {q : Point | ∃ h : Point ≃ₜ Point, h (Sum.inl x) = q} =
        range (Sum.inl : BoxRealPower.Space → Point) := by
      ext q
      simp only [mem_ofPred_eq, mem_range]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨y, hy⟩ := homeomorph_inl_inl h x
        exact ⟨y, hy.symm⟩
      · rintro ⟨y, rfl⟩
        refine ⟨Homeomorph.sumCongr (Homeomorph.addRight (y - x)) (Homeomorph.refl _), ?_⟩
        simp only [Homeomorph.sumCongr, Homeomorph.homeomorph_mk_coe, Equiv.sumCongr_apply,
            Homeomorph.coe_toEquiv, Homeomorph.coe_addRight, Homeomorph.refl_apply, Sum.map_inl,
            add_sub_cancel]
    rw [horb]
    exact isOpen_range_inl
  | inr q =>
    rcases q with ⟨n, f⟩
    have horb : {r : Point | ∃ h : Point ≃ₜ Point, h (Sum.inr ⟨n, f⟩) = r} =
        Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
      ext r
      simp only [mem_ofPred_eq, mem_image, mem_univ, true_and]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨g, hg⟩ := homeomorph_inr_same_index h n f
        exact ⟨⟨n, g⟩, ⟨g, rfl⟩, hg.symm⟩
      · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
        let e : (Σ k : ℕ, RealPow k) ≃ₜ (Σ k : ℕ, RealPow k) :=
          { toFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u + (hk ▸ (g - f)) else u⟩
            invFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u - (hk ▸ (g - f)) else u⟩
            left_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp only [↓reduceDIte, add_sub_cancel_right]
              · simp only [hk, ↓reduceDIte]
            right_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp only [↓reduceDIte, sub_add_cancel]
              · simp only [hk, ↓reduceDIte]
            continuous_toFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.add continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk
            continuous_invFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.sub continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk }
        refine ⟨Homeomorph.sumCongr (Homeomorph.refl _) e, ?_⟩
        simp only [Homeomorph.sumCongr, Homeomorph.homeomorph_mk_coe, Equiv.sumCongr_apply,
            Homeomorph.coe_toEquiv, Homeomorph.refl_apply, Equiv.coe_fn_mk, Sum.map_inr,
            ↓reduceDIte, add_sub_cancel, e]
    rw [horb, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : (Sum.inl : BoxRealPower.Space → Point) ⁻¹'
          (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) = ∅ := by
        ext x; simp only [image_univ, range_sigmaMk, preimage_inl_image_inr, mem_empty_iff_false]
      rw [this]; exact isOpen_empty
    have : (Sum.inr : (Σ k, RealPow k) → Point) ⁻¹'
        (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) =
        Sigma.mk n '' (univ : Set (RealPow n)) := by ext ⟨k, g⟩; simp only [image_univ,
            range_sigmaMk, mem_preimage, mem_image, mem_singleton_iff, Sum.inr.injEq,
            exists_eq_right]
    rw [this]
    exact isOpen_sigma_iff.2 fun k ↦ by
      by_cases hk : k = n
      · subst hk; convert isOpen_univ; ext g; simp only [image_univ, range_sigmaMk, mem_preimage,
          mem_singleton_iff, mem_univ]
      · convert isOpen_empty; ext g; simp only [image_univ, range_sigmaMk, mem_preimage,
          mem_singleton_iff, hk, mem_empty_iff_false]

/-- `Point` has infinitely many `Homeo(Point)`-orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace Point := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid Point)) := h.out
  have hinj : Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid Point) (Sum.inr ⟨n, 0⟩)) := by
    intro m n hmn
    obtain ⟨e, he⟩ := Quotient.exact hmn
    obtain ⟨g, hg⟩ := homeomorph_inr_same_index e m 0
    have h1 : (Sum.inr ⟨m, g⟩ : Point) = Sum.inr ⟨n, 0⟩ := hg.symm.trans he
    injection h1 with h2
    injection h2
  have : Finite ℕ := Finite.of_injective _ hinj
  exact _root_.not_finite ℕ

/-- The compact-open topology on `Homeo(Point)` fails to make it a topological group,
inheriting the failure from the clopen summand `BoxRealPower.Space`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Point := by
  intro h
  apply BoxRealPower.not_compactOpenHomeoGroup
  let : TopologicalSpace (BoxRealPower.Space ≃ₜ BoxRealPower.Space) :=
    compactOpenHomeoTopology BoxRealPower.Space
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  let lift : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) → (Point ≃ₜ Point) :=
    fun f ↦ Homeomorph.sumCongr f (Homeomorph.refl _)
  have hAind : IsInducing (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.toContinuousMap) :=
    .induced _
  have hPind : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have hlift_cont : Continuous lift := by
    rw [continuous_iff_continuousAt]
    intro f
    rw [hPind.continuousAt_iff, ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    let KA : Set BoxRealPower.Space := Sum.inl ⁻¹' K
    let UA : Set BoxRealPower.Space := Sum.inl ⁻¹' U
    have hKA : IsCompact KA := Topology.IsClosedEmbedding.inl.isCompact_preimage hK
    have hUA : IsOpen UA := hU.preimage continuous_inl
    have hKUA : MapsTo f KA UA := fun x hx ↦ hKU (by exact hx)
    have hnhds : {g : BoxRealPower.Space ≃ₜ BoxRealPower.Space | MapsTo g KA UA} ∈ 𝓝 f := by
      have hopen : IsOpen {g : C(BoxRealPower.Space, BoxRealPower.Space) | MapsTo g KA UA} :=
        ContinuousMap.isOpen_setOfPred_mapsTo hKA hUA
      exact (hopen.preimage hAind.continuous).mem_nhds hKUA
    filter_upwards [hnhds] with g hg p hp
    cases p with
    | inl x => exact hg hp
    | inr y =>
      have := hKU hp
      simpa only [Homeomorph.sumCongr, comp_apply, Homeomorph.coe_toContinuousMap,
          Homeomorph.homeomorph_mk_coe, Equiv.sumCongr_apply, Homeomorph.coe_toEquiv,
          Homeomorph.refl_apply, Sum.map_inr, id_eq, lift] using this
  have hlift_ind : IsInducing lift := by
    rw [isInducing_iff_nhds]
    intro f
    apply le_antisymm (Filter.tendsto_iff_comap.1 hlift_cont.continuousAt)
    intro S hS
    rw [hAind.nhds_eq_comap, Filter.mem_comap] at hS
    obtain ⟨T, hT, hTS⟩ := hS
    have hT' : ∀ᶠ g : BoxRealPower.Space ≃ₜ BoxRealPower.Space in
        Filter.comap lift (𝓝 (lift f)), g.toContinuousMap ∈ T := by
      have hconv : Filter.Tendsto
          (fun g : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ g.toContinuousMap)
          (Filter.comap lift (𝓝 (lift f))) (𝓝 f.toContinuousMap) := by
        rw [ContinuousMap.tendsto_nhds_compactOpen]
        intro K hK U hU hKU
        have hK' : IsCompact (Sum.inl '' K : Set Point) := hK.image continuous_inl
        have hU' : IsOpen (Sum.inl '' U : Set Point) := Topology.IsOpenEmbedding.inl.isOpenMap U hU
        have hKU' : MapsTo (lift f) (Sum.inl '' K) (Sum.inl '' U) := by
          rintro _ ⟨x, hx, rfl⟩
          exact ⟨f x, hKU hx, rfl⟩
        have hmem : {e : Point ≃ₜ Point | MapsTo e (Sum.inl '' K) (Sum.inl '' U)} ∈ 𝓝 (lift f) :=
          ((ContinuousMap.isOpen_setOfPred_mapsTo hK' hU').preimage hPind.continuous).mem_nhds hKU'
        refine Filter.mem_comap.2 ⟨_, hmem, fun g hg x hx ↦ ?_⟩
        obtain ⟨y, hy, heq⟩ := hg ⟨x, hx, rfl⟩
        have : y = g x := Sum.inl_injective heq
        exact this ▸ hy
      exact hconv hT
    exact Filter.mem_of_superset hT' (fun g hg ↦ hTS hg)
  refine ⟨?_, ?_⟩
  · -- `continuous_comp`
    rw [hlift_ind.continuous_iff]
    have hcomp : lift ∘ (fun p : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ×
        (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ↦ p.1.trans p.2) =
        (fun p : (Point ≃ₜ Point) × (Point ≃ₜ Point) ↦ p.1.trans p.2) ∘
          Prod.map lift lift := by
      funext ⟨f, g⟩
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hcomp]
    exact h.continuous_comp.comp (hlift_cont.prodMap hlift_cont)
  · -- `continuous_symm`
    rw [hlift_ind.continuous_iff]
    have hinv : lift ∘ (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.symm) =
        (fun e : Point ≃ₜ Point ↦ e.symm) ∘ lift := by
      funext f
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hinv]
    exact h.continuous_symm.comp hlift_cont

end TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.OrdinalSupportHomeo
section _Consolidated_006

/-!
# Compact-open composition on the finite-support ordinal power

Swapping zero and one in finitely many coordinates gives points of the orbit of
the zero sequence. In every neighbourhood of zero these points escape any compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.FiniteSupportOrdinalPower

private theorem isolated (a : OmegaOne) (ha : IsOpen ({a} : Set OmegaOne)) :
    IsOpen ({(a : Coord)} : Set Coord) := by
  simpa only [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap _ ha

private theorem open_base : IsOpen ({base} : Set Coord) :=
  isolated ⊥ (by simp only [SuccOrder.isOpen_singleton_bot])

private theorem move_base : ∃ e : Coord ≃ₜ Coord, e base ≠ base := by
  classical
  let b : Coord := ((Order.succ (⊥ : OmegaOne) : OmegaOne) : Coord)
  have hb : IsOpen ({b} : Set Coord) :=
    isolated _ (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ _)
  have hc : Continuous (Equiv.swap base b : Coord → Coord) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ ({base, b} : Set Coord)
    · have ho : IsOpen ({y} : Set Coord) := by
        rcases hy with rfl | hy
        · exact open_base
        · exact (show y = b from hy).symm ▸ hb
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    · apply continuousAt_id.congr
      filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
        (show y ∈ ({base, b}ᶜ : Set Coord) from hy)] with z hz
      exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm
  refine ⟨⟨Equiv.swap base b, hc, by simpa [Equiv.symm_swap] using hc⟩, ?_⟩
  change Equiv.swap base b base ≠ base
  rw [Equiv.swap_apply_left]
  exact fun h ↦ (Order.lt_succ (⊥ : OmegaOne)).ne' (OnePoint.coe_injective h)

private noncomputable def origin : Space := ⟨fun _ ↦ base, 0, fun _ _ ↦ rfl⟩

private theorem escape_origin (K V : Set Space) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : Space ≃ₜ Space, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hW origin.val h
  let J := {i : ℕ // i ∉ I}
  let U : J → Set Space := fun i ↦ ev i.val ⁻¹' {base}
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U
    (fun i ↦ open_base.preimage (continuous_ev i.val)) (by
      intro x _
      obtain ⟨n, hn⟩ := x.property
      obtain ⟨i, hi⟩ := exists_gt (max n (I.sup id))
      have hi' : i ∉ I := fun h ↦ (max_lt_iff.mp hi).2.not_ge (Finset.le_sup (f := id) h)
      exact mem_iUnion.mpr ⟨⟨i, hi'⟩, hn i (max_lt_iff.mp hi).1.le⟩)
  let t := s.image (fun i ↦ i.val)
  obtain ⟨σ, hσ⟩ := move_base
  let e : (ℕ → Coord) ≃ₜ (ℕ → Coord) :=
    Homeomorph.piCongrRight (fun i ↦ if i ∈ t then σ else Homeomorph.refl Coord)
  have eval (x : ℕ → Coord) (i : ℕ) :
      e x i = (if i ∈ t then σ else Homeomorph.refl Coord) (x i) := rfl
  have preserves (x : ℕ → Coord) :
      (∃ n, ∀ i ≥ n, x i = base) ↔ ∃ n, ∀ i ≥ n, e x i = base := by
    have eq (i : ℕ) (hi : i > t.sup id) : e x i = x i := by
      rw [eval, ite_eq_right (show i ∉ t from fun h ↦ hi.not_ge (Finset.le_sup (f := id) h))]
      rfl
    constructor <;> rintro ⟨n, hn⟩ <;> refine ⟨max n (t.sup id + 1), fun i hi ↦ ?_⟩
    · exact (eq i (max_le_iff.mp hi).2).trans (hn i (max_le_iff.mp hi).1)
    · exact (eq i (max_le_iff.mp hi).2).symm.trans (hn i (max_le_iff.mp hi).1)
  refine ⟨e.subtype preserves, hsub ?_, ?_⟩
  · intro i hi
    have hit : i ∉ t := by
      intro h
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp h
      exact j.property hi
    change e origin.val i ∈ u i
    rw [eval, ite_eq_right hit]
    exact (hu i hi).2
  · intro hk
    obtain ⟨i, hi, hzero⟩ := mem_iUnion₂.mp (hs hk)
    change e origin.val i.val = base at hzero
    rw [eval, ite_eq_left (Finset.mem_image_of_mem _ hi)] at hzero
    exact hσ hzero

/-- Composition is discontinuous for the compact-open topology on the homeomorphism group. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.FiniteSupportOrdinalPower

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.SorgenfreyHomogeneous
section _Consolidated_007

/-!
# Homogeneity of the Sorgenfrey line

Every translation is a homeomorphism since translation by the opposite constant is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.SorgenfreyLine

/-- Translations act transitively on the Sorgenfrey line. -/
theorem homogeneousSpace : HomogeneousSpace SorgenfreyLine := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), ?_⟩⟩
  exact sub_add_cancel y x

end TopologyByExample.SorgenfreyLine

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.TranslationHomeoFixed
section _Consolidated_008

/-!
# Fixed-point-free translations

Rational translations along the axis preserve both projections of the irrational-slope
space up to the same translation. Integer translations preserve the three classes
defining Tangora's topology. In each case translation by one has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

namespace IrrationalSlope

private def shift (r : ℚ) (p : IrrationalSlope) : IrrationalSlope :=
  mk (p.x + r) p.y p.y_nonneg

private theorem continuous_shift (r : ℚ) : Continuous (shift r) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨ε, hε, h⟩ := isOpen_iff.mp hU (shift r p) hp
  refine ⟨ε, hε, fun q hq ↦ h ?_⟩
  rcases hq with rfl | ⟨hy, i, hi⟩
  · exact mem_nhd_self _ _
  refine Or.inr ⟨hy, i, ?_⟩
  have he : ((shift r q).x : ℝ) - (shift r p).proj i = (q.x : ℝ) - p.proj i := by
    cases i <;> simp [proj, shift] <;> ring
  rwa [he]

/-- Translate the first coordinate by a rational number. -/
def translation (r : ℚ) : IrrationalSlope ≃ₜ IrrationalSlope where
  toFun := shift r
  invFun := shift (-r)
  left_inv p := ext (by simp only [shift, x_mk, add_neg_cancel_right, y_mk]) rfl
  right_inv p := ext (by simp only [shift, x_mk, neg_add_cancel_right, y_mk]) rfl
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one moves every point of the irrational-slope space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty IrrationalSlope := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : p.x + 1 = p.x := congrArg x hp
  linarith

end IrrationalSlope

namespace Tangora

private theorem add_int_dyadic {x : ℝ} (hx : x ∈ dyadic) (k : ℤ) : x + k ∈ dyadic := by
  obtain ⟨m, n, rfl⟩ := hx
  refine ⟨m + k * 2 ^ n, n, ?_⟩
  push_cast
  field_simp

private theorem add_int_rational {x : ℝ} (hx : x ∈ rational) (k : ℤ) : x + k ∈ rational := by
  obtain ⟨q, rfl⟩ := hx
  exact ⟨q + k, by push_cast; rfl⟩

private theorem add_int_other {x : ℝ} (hx : x ∈ other) (k : ℤ) : x + k ∈ other := by
  refine ⟨add_int_rational hx.1 k, fun h ↦ hx.2 ?_⟩
  simpa only [Int.cast_neg, add_neg_cancel_right] using add_int_dyadic h (-k)

private theorem add_int_core {x y : ℝ} (hy : y ∈ core x) (k : ℤ) :
    y + k ∈ core (x + k) := by
  rcases core_cases x with h | h | h
  · rw [core_of_dyadic h] at hy
    rw [core_of_dyadic (add_int_dyadic h k)]
    exact add_int_dyadic hy k
  · rw [core_of_other h] at hy
    rw [core_of_other (add_int_other h k)]
    exact add_int_other hy k
  · rw [core_of_irrational h] at hy
    have h' : x + k ∉ rational := fun ht ↦ h (by simpa using add_int_rational ht (-k))
    rw [core_of_irrational h']
    rcases hy with rfl | hy
    · exact mem_insert _ _
    exact Or.inr (add_int_rational hy k)

private def shift (k : ℤ) (p : Tangora) : Tangora := toReal.symm (toReal p + k)

private theorem continuous_shift (k : ℤ) : Continuous (shift k) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  refine ((nhds_basis p).tendsto_iff (nhds_basis (shift k p))).mpr ?_
  rintro U ⟨hp, hU⟩
  refine ⟨(fun x : ℝ ↦ x + k) ⁻¹' U, ⟨hp, hU.preimage (continuous_id.add continuous_const)⟩, ?_⟩
  exact fun _ h ↦ ⟨h.1, add_int_core h.2 k⟩

/-- Integer translation on Tangora's space. -/
def translation (k : ℤ) : Tangora ≃ₜ Tangora where
  toFun := shift k
  invFun := shift (-k)
  left_inv p := toReal.injective (by simp [shift])
  right_inv p := toReal.injective (by simp [shift])
  continuous_toFun := continuous_shift k
  continuous_invFun := continuous_shift (-k)

/-- Translation by one moves every point of Tangora's space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Tangora := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : toReal p + (↑(1 : ℤ) : ℝ) = toReal p := congrArg toReal hp
  simp only [Int.cast_one, add_eq_left, one_ne_zero] at he

end Tangora

end TopologyByExample

end
end _Consolidated_008
