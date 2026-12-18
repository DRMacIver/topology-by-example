/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SparseTwin011

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeo2TorsionBihom.lean
section _Consolidated_001

/-!
# Countable connected Hausdorff torsion bihomogeneous & homogeneous spaces

Instantiates the 4-color 2-way contact graph realization engine (`GraphActionData`) on two
countable non-abelian torsion group actions without the fixed-point property:

1. `D3 := (ℕ →₀ ZMod 3) ⋊ {±1}` acting on `Z3Vec := ℕ →₀ ZMod 3` with a rigid Cayley graph
   `IsGen = {±e_n} ∪ {±(e_i + e_j) | natAdj i j}` where `natAdj i j` gives strictly increasing
   finite vertex degrees `natDeg n ≥ 2`. Every element of `D3` has order dividing `6`, the action
   is bihomogeneous and not strongly 2-homogeneous, and `Aut(Z3Vec, z3Edge) = D3`. This yields
   `TBE-OP-6432` (`+CompactOpenHomeoGroup`) and `TBE-OP-6416` (`¬CompactOpenHomeoGroup`).

2. `(Z3Vec × D3) ↷ (Z3Vec × Z3Vec)` with the product Cayley graph `prodZ3Edge` and a single
   killing witness eliminating the 6 non-`Z3Vec × D3` automorphisms fixing `(0, 0)` (negation on
   the first factor and coordinate swaps). Every element has order dividing `6`, the action is
   homogeneous, neither bihomogeneous nor uniquely homogeneous, and has no fixed-point property.
   This yields `TBE-OP-6428` (`+CompactOpenHomeoGroup`) and `TBE-OP-6412`
   (`¬CompactOpenHomeoGroup`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeo2TorsionBihom

open TopologyByExample.Spaces

/-! ### Part 1: 4-color 2-way contact graph engine for countable group actions -/

private def Legal (A : Finset (Fin 4)) : Prop :=
  A.Nonempty ∧ ¬({0, 2} ⊆ A) ∧ ((1 : Fin 4) ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3})

private def isContactSing (A : Finset (Fin 4)) : Prop :=
  A = {0} ∨ A = {2}

private def pick1 (A : Finset (Fin 4)) : Finset (Fin 4) :=
  if A = {0} then {0}
  else if A = {2} then {2}
  else if A = {3} then {3}
  else {1}

private def meet2 (A B : Finset (Fin 4)) : Finset (Fin 4) :=
  {1} ∪ (if A = {0} ∨ B = {0} then {0} else ∅) ∪
        (if A = {2} ∨ B = {2} then {2} else ∅) ∪
        (if A = {3} ∨ B = {3} then {3} else ∅)

private theorem legal_sing0 : Legal {0} :=
  ⟨⟨0, by decide⟩, by decide, Or.inr (Or.inl rfl)⟩

private theorem legal_sing1 : Legal {1} :=
  ⟨⟨1, by decide⟩, by decide, Or.inl (by decide)⟩

private theorem legal_sing2 : Legal {2} :=
  ⟨⟨2, by decide⟩, by decide, Or.inr (Or.inr (Or.inl rfl))⟩

private theorem legal_sing3 : Legal {3} :=
  ⟨⟨3, by decide⟩, by decide, Or.inr (Or.inr (Or.inr rfl))⟩

private theorem pick1_legal (A : Finset (Fin 4)) : Legal (pick1 A) := by
  unfold pick1
  split_ifs
  · exact legal_sing0
  · exact legal_sing2
  · exact legal_sing3
  · exact legal_sing1

private theorem pick1_subset {A : Finset (Fin 4)} (hA : Legal A) : pick1 A ⊆ A := by
  unfold pick1
  split_ifs with h0 h2 h3
  · rw [h0]
  · rw [h2]
  · rw [h3]
  · rcases hA.2.2 with h1 | rfl | rfl | rfl
    · exact Finset.singleton_subset_iff.mpr h1
    · exact (h0 rfl).elim
    · exact (h2 rfl).elim
    · exact (h3 rfl).elim

private theorem zero_mem_pick1_iff (A : Finset (Fin 4)) : (0 : Fin 4) ∈ pick1 A ↔ A = {0} := by
  unfold pick1; split_ifs <;> simp_all

private theorem two_mem_pick1_iff (A : Finset (Fin 4)) : (2 : Fin 4) ∈ pick1 A ↔ A = {2} := by
  unfold pick1; split_ifs <;> simp_all

private theorem one_mem_meet2 (A B : Finset (Fin 4)) : (1 : Fin 4) ∈ meet2 A B := by
  simp only [meet2, Fin.isValue, Finset.singleton_union, Finset.insert_union, Finset.union_assoc,
      Finset.mem_insert, Finset.mem_union, true_or]

private theorem not_isContactSing_meet2 (A B : Finset (Fin 4)) : ¬isContactSing (meet2 A B) := by
  have h1 := one_mem_meet2 A B
  rintro (h | h) <;> rw [h] at h1 <;> simp at h1

private theorem zero_mem_meet2_iff (A B : Finset (Fin 4)) :
    (0 : Fin 4) ∈ meet2 A B ↔ A = {0} ∨ B = {0} := by
  unfold meet2; split_ifs <;> simp_all

private theorem two_mem_meet2_iff (A B : Finset (Fin 4)) :
    (2 : Fin 4) ∈ meet2 A B ↔ A = {2} ∨ B = {2} := by
  unfold meet2; split_ifs <;> simp_all

private theorem three_mem_meet2_iff (A B : Finset (Fin 4)) :
    (3 : Fin 4) ∈ meet2 A B ↔ A = {3} ∨ B = {3} := by
  unfold meet2; split_ifs <;> simp_all

private theorem meet2_legal {A B : Finset (Fin 4)}
    (hno : ¬((A = {0} ∨ B = {0}) ∧ (A = {2} ∨ B = {2}))) : Legal (meet2 A B) := by
  refine ⟨⟨1, one_mem_meet2 A B⟩, fun hsub ↦ hno ?_, Or.inl (one_mem_meet2 A B)⟩
  exact ⟨(zero_mem_meet2_iff A B).mp (hsub (by decide)),
    (two_mem_meet2_iff A B).mp (hsub (by decide))⟩

/-- Input data for the 2-way contact graph topology engine on a countable group action `G ↷ X`. -/
private structure GraphActionData where
  G : Type
  X : Type
  instGroup : Group G
  instDecEqG : DecidableEq G
  instCountG : Countable G
  instInfG : Infinite G
  instDecEqX : DecidableEq X
  instCountX : Countable X
  instInfX : Infinite X
  instMulAction : MulAction G X
  x0 : X
  faithful : ∀ g : G, (∀ x : X, g • x = x) → g = 1
  transitive : ∀ x y : X, ∃ g : G, g • x = y
  Edge : X → X → Prop
  edge_irrefl : ∀ x, ¬Edge x x
  edge_symm : ∀ x y, Edge x y → Edge y x
  edge_smul : ∀ (g : G) (x y : X), Edge (g • x) (g • y) ↔ Edge x y
  connected : ∀ P : X → Prop, (∀ x y, Edge x y → (P x ↔ P y)) → ∀ x y, P x ↔ P y
  avoid_pair : ∀ (D : Finset X) (x y : X),
    ∃ t : G, t • x ∉ D ∧ t • y ∉ D ∧
      (∀ d ∈ D, ¬Edge (t • x) d) ∧ (∀ d ∈ D, ¬Edge (t • y) d)
  avoid_pt : ∀ (D : Finset X) (T : Finset G),
    ∃ w : X,
      (∀ t ∈ T, t • w ∉ D) ∧
      (∀ t ∈ T, ∀ d ∈ D, ¬Edge (t • w) d) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, t₁ ≠ t₂ → t₁ • w ≠ t₂ • w) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, Edge (t₁ • w) (t₂ • w) → ∀ p : X, Edge (t₁ • p) (t₂ • p))
  discont_step : ∀ (D : Finset X),
    ∃ a b : G,
      (∀ t : G, t * a = a * t ∨ t * a = a⁻¹ * t) ∧
      (∀ t : G, t * b = b * t ∨ t * b = b⁻¹ * t) ∧
      (∀ d ∈ D, a • d ∉ D ∧ a⁻¹ • d ∉ D ∧ b • d ∉ D ∧ b⁻¹ • d ∉ D) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        a • d₁ ≠ a⁻¹ • d₂ ∧ a • d₁ ≠ b • d₂ ∧ a • d₁ ≠ b⁻¹ • d₂ ∧
        a⁻¹ • d₁ ≠ b • d₂ ∧ a⁻¹ • d₁ ≠ b⁻¹ • d₂ ∧ b • d₁ ≠ b⁻¹ • d₂) ∧
      (∀ d ∈ D, (a * b) • x0 ≠ d ∧ (a * b) • x0 ≠ a • d ∧ (a * b) • x0 ≠ a⁻¹ • d ∧
        (a * b) • x0 ≠ b • d ∧ (a * b) • x0 ≠ b⁻¹ • d) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        ¬Edge (a • d₁) d₂ ∧ ¬Edge (a⁻¹ • d₁) d₂ ∧ ¬Edge (b • d₁) d₂ ∧ ¬Edge (b⁻¹ • d₁) d₂ ∧
        ¬Edge (a • d₁) (a⁻¹ • d₂) ∧ ¬Edge (a • d₁) (b • d₂) ∧ ¬Edge (a • d₁) (b⁻¹ • d₂) ∧
        ¬Edge (a⁻¹ • d₁) (b • d₂) ∧ ¬Edge (a⁻¹ • d₁) (b⁻¹ • d₂) ∧ ¬Edge (b • d₁) (b⁻¹ • d₂)) ∧
      (∀ d ∈ D, ¬Edge ((a * b) • x0) d ∧ ¬Edge ((a * b) • x0) (a • d) ∧
        ¬Edge ((a * b) • x0) (a⁻¹ • d) ∧ ¬Edge ((a * b) • x0) (b • d) ∧
        ¬Edge ((a * b) • x0) (b⁻¹ • d))
  KillIdx : Type
  instCountKill : Countable KillIdx
  Kills : KillIdx → (X ≃ X) → Prop
  catch_all : ∀ f : X ≃ X,
    (∀ x y, Edge (f x) (f y) ↔ Edge x y) →
    f x0 = x0 → (∀ g : G, ∃ x : X, f x ≠ g • x) → ∃ i : KillIdx, Kills i f
  kill_step : ∀ (i : KillIdx) (D : Finset X) (T : Finset G),
    ∃ (w : X) (C : Finset X),
      (∀ t ∈ T, t • w ∉ D) ∧
      (∀ t ∈ T, ∀ d ∈ D, ¬Edge (t • w) d) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, t₁ ≠ t₂ → t₁ • w ≠ t₂ • w) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, Edge (t₁ • w) (t₂ • w) → ∀ p : X, Edge (t₁ • p) (t₂ • p)) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v ≠ t • w) ∧
      (∀ f : X ≃ X, Kills i f → f w ∈ C)

attribute [instance] GraphActionData.instGroup GraphActionData.instDecEqG
  GraphActionData.instCountG GraphActionData.instInfG GraphActionData.instDecEqX
  GraphActionData.instCountX GraphActionData.instInfX GraphActionData.instMulAction
  GraphActionData.instCountKill

namespace GraphActionData

variable {H : GraphActionData}

private def Compat (H : GraphActionData) (c : H.X → Finset (Fin 4)) : Prop :=
  ∀ p q : H.X, H.Edge p q →
    (0 : Fin 4) ∈ c p → (2 : Fin 4) ∈ c q →
    ¬(isContactSing (c p) ∨ isContactSing (c q))

private structure State (H : GraphActionData) where
  dom : Finset H.X
  val : H.X → Finset (Fin 4)
  x0_mem : H.x0 ∈ dom
  val_x0 : val H.x0 = {0}
  val_outside : ∀ x, x ∉ dom → val x = {1}
  legal : ∀ x, Legal (val x)
  compat : H.Compat val

private def State.Extends (st₁ st₂ : H.State) : Prop :=
  st₁.dom ⊆ st₂.dom ∧ ∀ x ∈ st₁.dom, st₂.val x = st₁.val x

private theorem State.extends_refl (st : H.State) : st.Extends st :=
  ⟨Finset.Subset.rfl, fun _ _ ↦ rfl⟩

private theorem State.extends_trans {s₁ s₂ s₃ : H.State}
    (h12 : s₁.Extends s₂) (h23 : s₂.Extends s₃) : s₁.Extends s₃ :=
  ⟨h12.1.trans h23.1, fun x hx ↦ (h23.2 x (h12.1 hx)).trans (h12.2 x hx)⟩

private def initState (H : GraphActionData) : H.State :=
  { dom := {H.x0}
    val := fun x ↦ if x = H.x0 then {0} else {1}
    x0_mem := Finset.mem_singleton_self H.x0
    val_x0 := by simp only [↓reduceIte, Fin.isValue]
    val_outside := fun x hx ↦ by
      have hne : x ≠ H.x0 := by simpa only [ne_eq, Finset.mem_singleton] using hx
      simp only [hne, ↓reduceIte, Fin.isValue]
    legal := fun x ↦ by split_ifs; exacts [legal_sing0, legal_sing1]
    compat := fun p q _ _ hq _ ↦ by
      change (2 : Fin 4) ∈ (if q = H.x0 then ({0} : Finset (Fin 4)) else {1}) at hq
      split_ifs at hq <;> simp at hq }

private theorem extend_isolated (H : GraphActionData) (st : H.State)
    (P : Finset H.X) (newVal : H.X → Finset (Fin 4))
    (hdisj : ∀ x ∈ P, x ∉ st.dom)
    (hnoEdge : ∀ x ∈ P, ∀ d ∈ st.dom, ¬H.Edge x d)
    (hleg : ∀ x ∈ P, Legal (newVal x))
    (hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q))) :
    ∃ st' : H.State, st.Extends st' ∧ st'.dom = st.dom ∪ P ∧ ∀ x ∈ P, st'.val x = newVal x := by
  classical
  let f : H.X → Finset (Fin 4) := fun x ↦ if x ∈ P then newVal x else st.val x
  have hf_outside : ∀ x, x ∉ st.dom ∪ P → f x = {1} := fun x hx ↦ by
    simp only [Finset.mem_union, not_or] at hx
    simp only [f, ite_eq_right_iff.mpr fun h ↦ (hx.2 h).elim]
    exact st.val_outside x hx.1
  have hmem_of_sep : ∀ x, ((0 : Fin 4) ∈ f x ∨ (2 : Fin 4) ∈ f x) →
      x ∈ st.dom ∨ x ∈ P := fun x hx ↦ by
    by_contra hnot
    rw [not_or] at hnot
    have heq : f x = {1} := hf_outside x (by simp [hnot.1, hnot.2])
    rw [heq] at hx
    rcases hx with h | h <;> simp at h
  refine ⟨
    { dom := st.dom ∪ P
      val := f
      x0_mem := Finset.mem_union_left P st.x0_mem
      val_x0 := by
        have h0P : H.x0 ∉ P := fun h ↦ hdisj H.x0 h st.x0_mem
        simp only [h0P, ↓reduceIte, st.val_x0, Fin.isValue, f]
      val_outside := hf_outside
      legal := fun x ↦ by
        dsimp only [f]
        split_ifs with hx
        · exact hleg x hx
        · exact st.legal x
      compat := fun p q ht hp hq hsing ↦ ?_ },
    ⟨Finset.subset_union_left, fun x hx ↦ ite_eq_right_iff.mpr fun hP ↦ (hdisj x hP hx).elim⟩,
    rfl,
    fun x hx ↦ ite_eq_left_iff.mpr fun h ↦ (h hx).elim⟩
  have hpM := hmem_of_sep p (Or.inl hp)
  have hqM := hmem_of_sep q (Or.inr hq)
  rcases hpM with hpD | hpP <;> rcases hqM with hqD | hqP
  · have hp' : p ∉ P := fun h ↦ hdisj p h hpD
    have hq' : q ∉ P := fun h ↦ hdisj q h hqD
    simp only [f, hp', hq', ↓reduceIte] at hp hq hsing
    exact st.compat p q ht hp hq hsing
  · exact hnoEdge q hqP p hpD (H.edge_symm _ _ ht)
  · exact hnoEdge p hpP q hqD ht
  · simp only [f, hpP, hqP, ↓reduceIte] at hp hq hsing
    exact hcompP p hpP q hqP ht hp hq hsing

private theorem step_ensure (H : GraphActionData) (st : H.State) (F : Finset H.X) :
    ∃ st' : H.State, st.Extends st' ∧ F ⊆ st'.dom ∧ ∀ x, st'.val x = st.val x := by
  classical
  refine ⟨
    { dom := st.dom ∪ F
      val := st.val
      x0_mem := Finset.mem_union_left F st.x0_mem
      val_x0 := st.val_x0
      val_outside := fun x hx ↦ st.val_outside x fun h ↦ hx (Finset.mem_union_left F h)
      legal := st.legal
      compat := st.compat },
    ⟨Finset.subset_union_left, fun _ _ ↦ rfl⟩,
    Finset.subset_union_right,
    fun _ ↦ rfl⟩

private theorem step_t2 (H : GraphActionData) (st : H.State) {x y : H.X} (hxy : x ≠ y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t • x ∈ st'.dom ∧ t • y ∈ st'.dom ∧
      st'.val (t • x) = {0} ∧ st'.val (t • y) = {3} := by
  classical
  obtain ⟨t, htxD, htyD, htxE, htyE⟩ := H.avoid_pair st.dom x y
  let P : Finset H.X := {t • x, t • y}
  let newVal : H.X → Finset (Fin 4) := fun u ↦ if u = t • x then {0} else {3}
  have hne : t • x ≠ t • y := fun h ↦ hxy ((MulAction.injective t) h)
  obtain ⟨st', hext, hdomP, hval⟩ := H.extend_isolated st P newVal
    (fun u hu ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl <;> assumption)
    (fun u hu d hd ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl; exacts [htxE d hd, htyE d hd])
    (fun u _ ↦ by dsimp only [newVal]; split_ifs; exacts [legal_sing0, legal_sing3])
    (fun _ _ _ _ _ _ h2 _ ↦ by dsimp only [newVal] at h2; split_ifs at h2 <;> simp at h2)
  have hsubP : P ⊆ st'.dom := hdomP.symm ▸ Finset.subset_union_right
  have hmx : t • x ∈ P := by simp only [Finset.mem_insert, Finset.mem_singleton,
      smul_left_cancel_iff, true_or, P]
  have hmy : t • y ∈ P := by simp only [Finset.mem_insert, smul_left_cancel_iff,
      Finset.mem_singleton, or_true, P]
  refine ⟨st', t, hext, hsubP hmx, hsubP hmy, ?_, ?_⟩
  · simpa [newVal] using hval _ hmx
  · simpa [newVal, hne.symm] using hval _ hmy

private theorem step_sep (H : GraphActionData) (st : H.State) {x y : H.X}
    (hxy : x ≠ y) (hno : ¬H.Edge x y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t • x ∈ st'.dom ∧ t • y ∈ st'.dom ∧
      st'.val (t • x) = {0} ∧ st'.val (t • y) = {2} := by
  classical
  obtain ⟨t, htxD, htyD, htxE, htyE⟩ := H.avoid_pair st.dom x y
  let P : Finset H.X := {t • x, t • y}
  let newVal : H.X → Finset (Fin 4) := fun u ↦ if u = t • x then {0} else {2}
  have hne : t • x ≠ t • y := fun h ↦ hxy ((MulAction.injective t) h)
  obtain ⟨st', hext, hdomP, hval⟩ := H.extend_isolated st P newVal
    (fun u hu ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl <;> assumption)
    (fun u hu d hd ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl; exacts [htxE d hd, htyE d hd])
    (fun u _ ↦ by dsimp only [newVal]; split_ifs; exacts [legal_sing0, legal_sing2])
    (fun p hp q hq ht h0 h2 _ ↦ by
      have hp' : p = t • x := by dsimp only [newVal] at h0; split_ifs at h0 <;> simp_all
      have hq' : q = t • y := by
        simp only [P, Finset.mem_insert, Finset.mem_singleton] at hq
        dsimp only [newVal] at h2
        rcases hq with rfl | rfl
        · simp only [↓reduceIte, Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h2
        · rfl
      subst hp'; subst hq'
      exact hno ((H.edge_smul t x y).mp ht))
  have hsubP : P ⊆ st'.dom := hdomP.symm ▸ Finset.subset_union_right
  have hmx : t • x ∈ P := by simp only [Finset.mem_insert, Finset.mem_singleton,
      smul_left_cancel_iff, true_or, P]
  have hmy : t • y ∈ P := by simp only [Finset.mem_insert, smul_left_cancel_iff,
      Finset.mem_singleton, or_true, P]
  refine ⟨st', t, hext, hsubP hmx, hsubP hmy, ?_, ?_⟩
  · simpa [newVal] using hval _ hmx
  · simpa [newVal, hne.symm] using hval _ hmy

private theorem step_meet (H : GraphActionData) (st : H.State) {x y : H.X}
    (ht : H.Edge x y) (T : Finset H.G) :
    ∃ (st' : H.State) (z : H.X), st.Extends st' ∧
      (∀ t ∈ T, t • x ∈ st'.dom ∧ t • y ∈ st'.dom ∧ t • z ∈ st'.dom) ∧
      ∀ t ∈ T, st'.val (t • z) = meet2 (st'.val (t • x)) (st'.val (t • y)) := by
  classical
  let pre : Finset H.X := T.image (· • x) ∪ T.image (· • y)
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st pre
  obtain ⟨z, hdisj, hnoE, hinj, _⟩ := H.avoid_pt st0.dom T
  let P : Finset H.X := T.image (· • z)
  have huniq : ∀ u ∈ P, ∃! t : H.G, t ∈ T ∧ t • z = u := by
    intro u hu
    obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
    exact ⟨t, ⟨htT, rfl⟩, fun t' ⟨ht'T, heq⟩ ↦ by
      by_contra hne
      exact hinj t' ht'T t htT hne heq⟩
  let newVal : H.X → Finset (Fin 4) := fun u ↦
    if hu : u ∈ P then
      let t := (huniq u hu).choose
      meet2 (st0.val (t • x)) (st0.val (t • y))
    else {1}
  have hnewVal_eq : ∀ t ∈ T, newVal (t • z) = meet2 (st0.val (t • x)) (st0.val (t • y)) := by
    intro t htT
    have hmem : t • z ∈ P := Finset.mem_image.mpr ⟨t, htT, rfl⟩
    simp only [newVal, hmem, ↓reduceDIte]
    have hspec := (huniq (t • z) hmem).choose_spec
    have heq : (huniq (t • z) hmem).choose = t := (hspec.2 t ⟨htT, rfl⟩).symm
    rw [heq]
  have hleg : ∀ u ∈ P, Legal (newVal u) := by
    intro u hu
    obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
    rw [hnewVal_eq t htT]
    apply meet2_legal
    rintro ⟨h0, h2⟩
    have htt : H.Edge (t • x) (t • y) := (H.edge_smul t x y).mpr ht
    rcases h0 with h0 | h0 <;> rcases h2 with h2 | h2
    · rw [h0] at h2; exact absurd h2 (by decide)
    · exact st0.compat _ _ htt (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
    · exact st0.compat _ _ (H.edge_symm _ _ htt) (by simp [h0]) (by simp [h2])
        (Or.inl (Or.inl h0))
    · rw [h0] at h2; exact absurd h2 (by decide)
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htT)
    (fun u hu d hd ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hnoE t htT d hd)
    hleg
    (fun p hp q hq _ _ _ hsing ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hq
      rw [hnewVal_eq t₁ ht₁, hnewVal_eq t₂ ht₂] at hsing
      rcases hsing with h | h
      · exact not_isContactSing_meet2 _ _ h
      · exact not_isContactSing_meet2 _ _ h)
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, z, State.extends_trans hext0 hext1, fun t htT ↦ ?_, fun t htT ↦ ?_⟩
  · have hx0 : t • x ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    have hy0 : t • y ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    exact ⟨hext1.1 hx0, hext1.1 hy0, hsubP (Finset.mem_image.mpr ⟨t, htT, rfl⟩)⟩
  · have hx0 : t • x ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    have hy0 : t • y ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    rw [hext1.2 _ hx0, hext1.2 _ hy0]
    rw [hval (t • z) (Finset.mem_image.mpr ⟨t, htT, rfl⟩), hnewVal_eq t htT]

private def MatchDominates (c : H.X → Finset (Fin 4)) (z x : H.X) (T : Finset H.G) : Prop :=
  ∀ u ∈ T, (1 : Fin 4) ∈ c (u • z) ∧
    (c (u • x) = {0} → (0 : Fin 4) ∈ c (u • z)) ∧
    (c (u • x) = {2} → (2 : Fin 4) ∈ c (u • z)) ∧
    (c (u • x) = {3} → (3 : Fin 4) ∈ c (u • z))

private theorem step_close (H : GraphActionData) (st : H.State) (z x : H.X) (S T : Finset H.G)
    (hmatch : MatchDominates st.val z x T) :
    ∃ (st' : H.State) (w : H.X), st.Extends st' ∧
      (∀ u ∈ S ∪ T, u • w ∈ st'.dom) ∧
      (∀ s ∈ S, s • z ∈ st'.dom ∧ st'.val (s • w) ⊆ st'.val (s • z)) ∧
      (∀ t ∈ T, t • x ∈ st'.dom ∧ st'.val (t • w) ⊆ st'.val (t • x)) := by
  classical
  let pre : Finset H.X := S.image (· • z) ∪ T.image (· • x)
  obtain ⟨st0, hext0, hpre, hval0⟩ := H.step_ensure st pre
  have hmatch0 : MatchDominates st0.val z x T := by simpa only [MatchDominates, hval0,
      Fin.isValue] using hmatch
  let U : Finset H.G := S ∪ T
  obtain ⟨w, hdisj, hnoE, hinj, hedge⟩ := H.avoid_pt st0.dom U
  let P : Finset H.X := U.image (· • w)
  have huniq : ∀ v ∈ P, ∃! u : H.G, u ∈ U ∧ u • w = v := by
    intro v hv
    obtain ⟨u, huU, rfl⟩ := Finset.mem_image.mp hv
    exact ⟨u, ⟨huU, rfl⟩, fun u' ⟨hu'U, heq⟩ ↦ by
      by_contra hne
      exact hinj u' hu'U u huU hne heq⟩
  let newVal : H.X → Finset (Fin 4) := fun v ↦
    if hv : v ∈ P then
      let u := (huniq v hv).choose
      if u ∈ T then pick1 (st0.val (u • x)) else pick1 (st0.val (u • z))
    else {1}
  have hnewVal_eq : ∀ u ∈ U, newVal (u • w) =
      if u ∈ T then pick1 (st0.val (u • x)) else pick1 (st0.val (u • z)) := by
    intro u huU
    have hmem : u • w ∈ P := Finset.mem_image.mpr ⟨u, huU, rfl⟩
    simp only [newVal, hmem, ↓reduceDIte]
    have hspec := (huniq (u • w) hmem).choose_spec
    have heq : (huniq (u • w) hmem).choose = u := (hspec.2 u ⟨huU, rfl⟩).symm
    rw [heq]
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq ht h0 h2 _
    obtain ⟨u₁, hu₁, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨u₂, hu₂, rfl⟩ := Finset.mem_image.mp hq
    have htx : H.Edge (u₁ • x) (u₂ • x) := hedge u₁ hu₁ u₂ hu₂ ht x
    have htz : H.Edge (u₁ • z) (u₂ • z) := hedge u₁ hu₁ u₂ hu₂ ht z
    rw [hnewVal_eq u₁ hu₁] at h0
    rw [hnewVal_eq u₂ hu₂] at h2
    by_cases h1T : u₁ ∈ T <;> by_cases h2T : u₂ ∈ T
    · simp only [h1T, ↓reduceIte, zero_mem_pick1_iff] at h0
      simp only [h2T, ↓reduceIte, two_mem_pick1_iff] at h2
      exact st0.compat _ _ htx (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
    · simp only [h1T, ↓reduceIte, zero_mem_pick1_iff] at h0
      simp only [h2T, ↓reduceIte, two_mem_pick1_iff] at h2
      exact st0.compat _ _ htz ((hmatch0 u₁ h1T).2.1 h0) (by simp [h2]) (Or.inr (Or.inr h2))
    · simp only [h1T, ↓reduceIte, zero_mem_pick1_iff] at h0
      simp only [h2T, ↓reduceIte, two_mem_pick1_iff] at h2
      exact st0.compat _ _ htz (by simp [h0]) ((hmatch0 u₂ h2T).2.2.1 h2) (Or.inl (Or.inl h0))
    · simp only [h1T, ↓reduceIte, zero_mem_pick1_iff] at h0
      simp only [h2T, ↓reduceIte, two_mem_pick1_iff] at h2
      exact st0.compat _ _ htz (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htU)
    (fun u hu d hd ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hnoE t htU d hd)
    (fun v hv ↦ by
      obtain ⟨u, huU, rfl⟩ := Finset.mem_image.mp hv
      rw [hnewVal_eq u huU]
      split_ifs <;> exact pick1_legal _)
    hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, w, State.extends_trans hext0 hext1,
    fun u hu ↦ hsubP (Finset.mem_image.mpr ⟨u, hu, rfl⟩), fun s hs ↦ ?_, fun t ht ↦ ?_⟩
  · have hsz0 : s • z ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨s, hs, rfl⟩))
    refine ⟨hext1.1 hsz0, ?_⟩
    rw [hext1.2 _ hsz0]
    have hsw := hval (s • w) (Finset.mem_image.mpr ⟨s, Finset.mem_union_left _ hs, rfl⟩)
    rw [hnewVal_eq s (Finset.mem_union_left _ hs)] at hsw
    rw [hsw]
    by_cases hsT : s ∈ T
    · simp only [hsT, ↓reduceIte]
      unfold pick1
      split_ifs with h0 h2 h3
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.1 h0)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.1 h2)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.2 h3)
      · exact Finset.singleton_subset_iff.mpr (hmatch0 s hsT).1
    · simp only [hsT, ↓reduceIte]
      exact pick1_subset (st0.legal _)
  · have htx0 : t • x ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))
    refine ⟨hext1.1 htx0, ?_⟩
    rw [hext1.2 _ htx0]
    have htw := hval (t • w) (Finset.mem_image.mpr ⟨t, Finset.mem_union_right _ ht, rfl⟩)
    simp only [hnewVal_eq t (Finset.mem_union_right _ ht), ht, ↓reduceIte] at htw
    rw [htw]
    exact pick1_subset (st0.legal _)

private theorem step_conv (H : GraphActionData) (st : H.State) (T : Finset H.G) {g : H.G}
    (hgT : g ∉ T) :
    ∃ (st' : H.State) (a : H.X), st.Extends st' ∧
      (∀ t ∈ T, t • H.x0 ∈ st'.dom ∧ t • a ∈ st'.dom ∧ st'.val (t • a) ⊆ st'.val (t • H.x0)) ∧
      g • a ∈ st'.dom ∧ st'.val (g • a) = {1} := by
  classical
  let pre : Finset H.X := T.image (· • H.x0)
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st pre
  let U : Finset H.G := insert g T
  obtain ⟨a, hdisj, hnoE, hinj, hedge⟩ := H.avoid_pt st0.dom U
  let P : Finset H.X := U.image (· • a)
  have huniq : ∀ v ∈ P, ∃! u : H.G, u ∈ U ∧ u • a = v := by
    intro v hv
    obtain ⟨u, huU, rfl⟩ := Finset.mem_image.mp hv
    exact ⟨u, ⟨huU, rfl⟩, fun u' ⟨hu'U, heq⟩ ↦ by
      by_contra hne
      exact hinj u' hu'U u huU hne heq⟩
  let newVal : H.X → Finset (Fin 4) := fun v ↦
    if hv : v ∈ P then
      let u := (huniq v hv).choose
      if u ∈ T then pick1 (st0.val (u • H.x0)) else {1}
    else {1}
  have hnewVal_eq : ∀ u ∈ U, newVal (u • a) =
      if u ∈ T then pick1 (st0.val (u • H.x0)) else {1} := by
    intro u huU
    have hmem : u • a ∈ P := Finset.mem_image.mpr ⟨u, huU, rfl⟩
    simp only [newVal, hmem, ↓reduceDIte]
    have hspec := (huniq (u • a) hmem).choose_spec
    have heq : (huniq (u • a) hmem).choose = u := (hspec.2 u ⟨huU, rfl⟩).symm
    rw [heq]
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq ht h0 h2 _
    obtain ⟨u₁, hu₁, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨u₂, hu₂, rfl⟩ := Finset.mem_image.mp hq
    have ht0 : H.Edge (u₁ • H.x0) (u₂ • H.x0) := hedge u₁ hu₁ u₂ hu₂ ht H.x0
    rw [hnewVal_eq u₁ hu₁] at h0
    rw [hnewVal_eq u₂ hu₂] at h2
    have h1T : u₁ ∈ T := by by_contra h; simp only [h, ↓reduceIte] at h0; simp only [Fin.isValue,
        Finset.mem_singleton, zero_ne_one] at h0
    have h2T : u₂ ∈ T := by by_contra h; simp only [h, ↓reduceIte] at h2; simp only [Fin.isValue,
        Finset.mem_singleton, Fin.reduceEq] at h2
    simp only [h1T, ↓reduceIte, zero_mem_pick1_iff] at h0
    simp only [h2T, ↓reduceIte, two_mem_pick1_iff] at h2
    exact st0.compat _ _ ht0 (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htU)
    (fun u hu d hd ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hnoE t htU d hd)
    (fun v hv ↦ by
      obtain ⟨u, huU, rfl⟩ := Finset.mem_image.mp hv
      rw [hnewVal_eq u huU]
      split_ifs
      · exact pick1_legal _
      · exact legal_sing1)
    hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, a, State.extends_trans hext0 hext1, fun t htT ↦ ?_,
    hsubP (Finset.mem_image.mpr ⟨g, Finset.mem_insert_self g T, rfl⟩), ?_⟩
  · have ht0 : t • H.x0 ∈ st0.dom := hpre (Finset.mem_image.mpr ⟨t, htT, rfl⟩)
    refine ⟨hext1.1 ht0, hsubP (Finset.mem_image.mpr ⟨t, Finset.mem_insert_of_mem htT, rfl⟩), ?_⟩
    rw [hext1.2 _ ht0, hval (t • a) (Finset.mem_image.mpr ⟨t, Finset.mem_insert_of_mem htT, rfl⟩),
      hnewVal_eq t (Finset.mem_insert_of_mem htT)]
    simp only [htT, ↓reduceIte]
    exact pick1_subset (st0.legal _)
  · rw [hval (g • a) (Finset.mem_image.mpr ⟨g, Finset.mem_insert_self g T, rfl⟩),
      hnewVal_eq g (Finset.mem_insert_self g T)]
    simp only [hgT, ↓reduceIte]

private theorem step_discont (H : GraphActionData) (st : H.State) (D : Finset H.X) :
    ∃ (st' : H.State) (a b : H.G), st.Extends st' ∧
      (∀ t : H.G, t * a = a * t ∨ t * a = a⁻¹ * t) ∧
      (∀ t : H.G, t * b = b * t ∨ t * b = b⁻¹ * t) ∧
      (∀ d ∈ D, d ∈ st'.dom ∧ a • d ∈ st'.dom ∧ a⁻¹ • d ∈ st'.dom ∧
        b • d ∈ st'.dom ∧ b⁻¹ • d ∈ st'.dom ∧
        st'.val (a • d) = st'.val d ∧ st'.val (a⁻¹ • d) = st'.val d ∧
        st'.val (b • d) = st'.val d ∧ st'.val (b⁻¹ • d) = st'.val d) ∧
      (a * b) • H.x0 ∈ st'.dom ∧ st'.val ((a * b) • H.x0) = {1} := by
  classical
  obtain ⟨st0, hext0, hD0, _⟩ := H.step_ensure st D
  obtain ⟨a, b, ha_norm, hb_norm, hdisjD, hpairNe, habNe, hnoE, habNoE⟩ := H.discont_step st0.dom
  let A1 : Finset H.X := st0.dom.image (a • ·)
  let A2 : Finset H.X := st0.dom.image (a⁻¹ • ·)
  let B1 : Finset H.X := st0.dom.image (b • ·)
  let B2 : Finset H.X := st0.dom.image (b⁻¹ • ·)
  let p0 : H.X := (a * b) • H.x0
  let P : Finset H.X := A1 ∪ A2 ∪ B1 ∪ B2 ∪ {p0}
  let newVal : H.X → Finset (Fin 4) := fun v ↦
    if v ∈ A1 then st0.val (a⁻¹ • v)
    else if v ∈ A2 then st0.val (a • v)
    else if v ∈ B1 then st0.val (b⁻¹ • v)
    else if v ∈ B2 then st0.val (b • v)
    else {1}
  have hA1 : ∀ d ∈ st0.dom, newVal (a • d) = st0.val d := fun d hd ↦ by
    have hm : a • d ∈ A1 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    simp only [Fin.isValue, hm, ↓reduceIte, inv_smul_smul, newVal]
  have hA2 : ∀ d ∈ st0.dom, newVal (a⁻¹ • d) = st0.val d := fun d hd ↦ by
    have hm : a⁻¹ • d ∈ A2 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    have hn1 : a⁻¹ • d ∉ A1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).1 heq
    simp only [Fin.isValue, hn1, ↓reduceIte, hm, smul_inv_smul, newVal]
  have hB1 : ∀ d ∈ st0.dom, newVal (b • d) = st0.val d := fun d hd ↦ by
    have hm : b • d ∈ B1 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    have hn1 : b • d ∉ A1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.1 heq
    have hn2 : b • d ∉ A2 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.2.2.1 heq
    simp only [Fin.isValue, hn1, ↓reduceIte, hn2, hm, inv_smul_smul, newVal]
  have hB2 : ∀ d ∈ st0.dom, newVal (b⁻¹ • d) = st0.val d := fun d hd ↦ by
    have hm : b⁻¹ • d ∈ B2 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    have hn1 : b⁻¹ • d ∉ A1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.2.1 heq
    have hn2 : b⁻¹ • d ∉ A2 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.2.2.2.1 heq
    have hn3 : b⁻¹ • d ∉ B1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.2.2.2.2 heq
    simp only [Fin.isValue, hn1, ↓reduceIte, hn2, hn3, hm, smul_inv_smul, newVal]
  have hp0_val : newVal p0 = {1} := by
    have hn1 : p0 ∉ A1 := by
      rintro h; obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp h
      exact (habNe d hd).2.1 heq.symm
    have hn2 : p0 ∉ A2 := by
      rintro h; obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp h
      exact (habNe d hd).2.2.1 heq.symm
    have hn3 : p0 ∉ B1 := by
      rintro h; obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp h
      exact (habNe d hd).2.2.2.1 heq.symm
    have hn4 : p0 ∉ B2 := by
      rintro h; obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp h
      exact (habNe d hd).2.2.2.2 heq.symm
    simp only [Fin.isValue, hn1, ↓reduceIte, hn2, hn3, hn4, newVal]
  have hmemP : ∀ x ∈ P, (∃ d ∈ st0.dom, x = a • d) ∨ (∃ d ∈ st0.dom, x = a⁻¹ • d) ∨
      (∃ d ∈ st0.dom, x = b • d) ∨ (∃ d ∈ st0.dom, x = b⁻¹ • d) ∨ x = p0 := by
    intro x hx
    simp only [P, A1, A2, B1, B2, Finset.mem_union, Finset.mem_image, Finset.mem_singleton] at hx
    rcases hx with ((((⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩) | ⟨d, hd, rfl⟩) | ⟨d, hd, rfl⟩) | rfl)
    · exact Or.inl ⟨d, hd, rfl⟩
    · exact Or.inr (Or.inl ⟨d, hd, rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨d, hd, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨d, hd, rfl⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun x hx ↦ by
      rcases hmemP x hx with ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | rfl
      · exact (hdisjD d hd).1
      · exact (hdisjD d hd).2.1
      · exact (hdisjD d hd).2.2.1
      · exact (hdisjD d hd).2.2.2
      · intro hpD; exact (habNe p0 hpD).1 rfl)
    (fun x hx d₂ hd₂ ↦ by
      rcases hmemP x hx with ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | rfl
      · exact (hnoE d₁ hd₁ d₂ hd₂).1
      · exact (hnoE d₁ hd₁ d₂ hd₂).2.1
      · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.1
      · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.1
      · exact (habNoE d₂ hd₂).1)
    (fun x hx ↦ by
      rcases hmemP x hx with ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | rfl
      · rw [hA1 d hd]; exact st0.legal d
      · rw [hA2 d hd]; exact st0.legal d
      · rw [hB1 d hd]; exact st0.legal d
      · rw [hB2 d hd]; exact st0.legal d
      · rw [hp0_val]; exact legal_sing1)
    (fun p hp q hq ht h0 h2 hsing ↦ by
      rcases hmemP p hp with
        ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | rfl
      · rcases hmemP q hq with
          ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · rw [hA1 d₁ hd₁] at h0 hsing; rw [hA1 d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_smul a d₁ d₂).mp ht) h0 h2 hsing
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.1 ht
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.2.1 ht
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.2.2.1 ht
        · exact (habNoE d₁ hd₁).2.1 (H.edge_symm _ _ ht)
      · rcases hmemP q hq with
          ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.1 (H.edge_symm _ _ ht)
        · rw [hA2 d₁ hd₁] at h0 hsing; rw [hA2 d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_smul a⁻¹ d₁ d₂).mp ht) h0 h2 hsing
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.2.2.2.1 ht
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.2.2.2.2.1 ht
        · exact (habNoE d₁ hd₁).2.2.1 (H.edge_symm _ _ ht)
      · rcases hmemP q hq with
          ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.2.1 (H.edge_symm _ _ ht)
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.2.2.2.1 (H.edge_symm _ _ ht)
        · rw [hB1 d₁ hd₁] at h0 hsing; rw [hB1 d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_smul b d₁ d₂).mp ht) h0 h2 hsing
        · exact (hnoE d₁ hd₁ d₂ hd₂).2.2.2.2.2.2.2.2.2 ht
        · exact (habNoE d₁ hd₁).2.2.2.1 (H.edge_symm _ _ ht)
      · rcases hmemP q hq with
          ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.2.2.1 (H.edge_symm _ _ ht)
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.2.2.2.2.1 (H.edge_symm _ _ ht)
        · exact (hnoE d₂ hd₂ d₁ hd₁).2.2.2.2.2.2.2.2.2 (H.edge_symm _ _ ht)
        · rw [hB2 d₁ hd₁] at h0 hsing; rw [hB2 d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_smul b⁻¹ d₁ d₂).mp ht) h0 h2 hsing
        · exact (habNoE d₁ hd₁).2.2.2.2 (H.edge_symm _ _ ht)
      · rw [hp0_val] at h0; simp only [Fin.isValue, Finset.mem_singleton, zero_ne_one] at h0)
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, a, b, State.extends_trans hext0 hext1, ha_norm, hb_norm, fun d hdD ↦ ?_,
    hsubP (Finset.mem_union_right _ (Finset.mem_singleton_self p0)), ?_⟩
  · have hd0 : d ∈ st0.dom := hD0 hdD
    have hm1 : a • d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_union_left _
        (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩))))
    have hm2 : a⁻¹ • d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_union_left _
        (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩))))
    have hm3 : b • d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_left _
        (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩)))
    have hm4 : b⁻¹ • d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩))
    refine ⟨hext1.1 hd0, hsubP hm1, hsubP hm2, hsubP hm3, hsubP hm4, ?_, ?_, ?_, ?_⟩
    · rw [hext1.2 d hd0, hval _ hm1, hA1 d hd0]
    · rw [hext1.2 d hd0, hval _ hm2, hA2 d hd0]
    · rw [hext1.2 d hd0, hval _ hm3, hB1 d hd0]
    · rw [hext1.2 d hd0, hval _ hm4, hB2 d hd0]
  · rw [hval p0 (Finset.mem_union_right _ (Finset.mem_singleton_self p0)), hp0_val]

private theorem step_kill (H : GraphActionData) (st : H.State) (i : H.KillIdx) (T : Finset H.G) :
    ∃ (st' : H.State) (w : H.X), st.Extends st' ∧
      (∀ t ∈ T, t • H.x0 ∈ st'.dom ∧ t • w ∈ st'.dom ∧ st'.val (t • w) ⊆ st'.val (t • H.x0)) ∧
      ∀ f : H.X ≃ H.X, H.Kills i f → f w ∈ st'.dom ∧ st'.val (f w) = {1} := by
  classical
  let pre : Finset H.X := T.image (· • H.x0)
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st pre
  obtain ⟨w, C, hdisj, hnoE, hinj, hedge, hCdisj, hCne, hCatch⟩ := H.kill_step i st0.dom T
  let P : Finset H.X := T.image (· • w)
  have huniq : ∀ v ∈ P, ∃! t : H.G, t ∈ T ∧ t • w = v := by
    intro v hv
    obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hv
    exact ⟨t, ⟨htT, rfl⟩, fun t' ⟨ht'T, heq⟩ ↦ by
      by_contra hne
      exact hinj t' ht'T t htT hne heq⟩
  let newVal : H.X → Finset (Fin 4) := fun v ↦
    if hv : v ∈ P then
      let t := (huniq v hv).choose
      pick1 (st0.val (t • H.x0))
    else {1}
  have hnewVal_eq : ∀ t ∈ T, newVal (t • w) = pick1 (st0.val (t • H.x0)) := by
    intro t htT
    have hmem : t • w ∈ P := Finset.mem_image.mpr ⟨t, htT, rfl⟩
    simp only [newVal, hmem, ↓reduceDIte]
    have hspec := (huniq (t • w) hmem).choose_spec
    have heq : (huniq (t • w) hmem).choose = t := (hspec.2 t ⟨htT, rfl⟩).symm
    rw [heq]
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq ht h0 h2 _
    obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hq
    have ht0 : H.Edge (t₁ • H.x0) (t₂ • H.x0) := hedge t₁ ht₁ t₂ ht₂ ht H.x0
    rw [hnewVal_eq t₁ ht₁, zero_mem_pick1_iff] at h0
    rw [hnewVal_eq t₂ ht₂, two_mem_pick1_iff] at h2
    exact st0.compat _ _ ht0 (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htT)
    (fun u hu d hd ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hnoE t htT d hd)
    (fun v hv ↦ by
      obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hv
      rw [hnewVal_eq t htT]; exact pick1_legal _)
    hcompP
  obtain ⟨st2, hext2, hCdom, hval2⟩ := H.step_ensure st1 C
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st2, w, State.extends_trans hext0 (State.extends_trans hext1 hext2), fun t htT ↦ ?_,
    fun f hf ↦ ?_⟩
  · have ht0 : t • H.x0 ∈ st0.dom := hpre (Finset.mem_image.mpr ⟨t, htT, rfl⟩)
    refine ⟨hext2.1 (hext1.1 ht0), hext2.1 (hsubP (Finset.mem_image.mpr ⟨t, htT, rfl⟩)), ?_⟩
    rw [hval2, hval2, hext1.2 _ ht0, hval (t • w) (Finset.mem_image.mpr ⟨t, htT, rfl⟩),
      hnewVal_eq t htT]
    exact pick1_subset (st0.legal _)
  · have hfwC : f w ∈ C := hCatch f hf
    refine ⟨hCdom hfwC, ?_⟩
    rw [hval2]
    apply st1.val_outside
    rw [hdomP]
    simp only [Finset.mem_union, not_or]
    refine ⟨hCdisj _ hfwC, fun hm ↦ ?_⟩
    obtain ⟨t, htT, heq⟩ := Finset.mem_image.mp hm
    exact hCne _ hfwC t htT heq.symm

/-! ### Part 2: Inductive construction of the global coloring `Paint` -/

private structure Paint (H : GraphActionData) where
  c : H.X → Finset (Fin 4)
  val_x0 : c H.x0 = {0}
  legal : ∀ x, Legal (c x)
  compat : H.Compat c
  t2_wit : ∀ x y : H.X, x ≠ y → ∃ t : H.G, c (t • x) = {0} ∧ c (t • y) = {3}
  sep_wit : ∀ x y : H.X, x ≠ y → ¬H.Edge x y → ∃ t : H.G, c (t • x) = {0} ∧ c (t • y) = {2}
  meet_wit : ∀ (x y : H.X) (T : Finset H.G), H.Edge x y →
    ∃ z : H.X, ∀ t ∈ T, c (t • z) = meet2 (c (t • x)) (c (t • y))
  close_wit : ∀ (z x : H.X) (S T : Finset H.G), MatchDominates c z x T →
    ∃ w : H.X, (∀ s ∈ S, c (s • w) ⊆ c (s • z)) ∧ (∀ t ∈ T, c (t • w) ⊆ c (t • x))
  enumG : ℕ ≃ H.G
  enumG_zero : enumG 0 = 1
  convSeq : ℕ → H.X
  conv_sub : ∀ (n : ℕ), ∀ t ∈ (Finset.range (n + 1)).image enumG,
    c (t • convSeq n) ⊆ c (t • H.x0)
  conv_escape : ∀ n : ℕ, c (enumG (n + 1) • convSeq n) = {1}
  disA : Finset H.X → H.G
  disB : Finset H.X → H.G
  dis_norm : ∀ (D : Finset H.X) (t : H.G),
    (t * disA D = disA D * t ∨ t * disA D = (disA D)⁻¹ * t) ∧
    (t * disB D = disB D * t ∨ t * disB D = (disB D)⁻¹ * t)
  dis_eq : ∀ (D : Finset H.X), ∀ d ∈ D,
    c (disA D • d) = c d ∧ c ((disA D)⁻¹ • d) = c d ∧
    c (disB D • d) = c d ∧ c ((disB D)⁻¹ • d) = c d
  dis_escape : ∀ D : Finset H.X, c ((disA D * disB D) • H.x0) = {1}
  killW : H.KillIdx → Finset H.G → H.X
  kill_sub : ∀ (i : H.KillIdx) (T : Finset H.G), ∀ t ∈ T,
    c (t • killW i T) ⊆ c (t • H.x0)
  kill_escape : ∀ (i : H.KillIdx) (T : Finset H.G) (f : H.X ≃ H.X),
    H.Kills i f → c (f (killW i T)) = {1}

private inductive Task (H : GraphActionData) : Type
  | t2 (x y : H.X)
  | sep (x y : H.X)
  | meet (x y : H.X) (T : Finset H.G)
  | close (z x : H.X) (S T : Finset H.G)
  | conv (n : ℕ)
  | discont (D : Finset H.X)
  | kill (i : H.KillIdx) (T : Finset H.G)

private theorem task_countable (H : GraphActionData) : Countable (Task H) := by
  let f : Task H →
      (H.X × H.X) ⊕ (H.X × H.X) ⊕ (H.X × H.X × Finset H.G) ⊕
      (H.X × H.X × Finset H.G × Finset H.G) ⊕ ℕ ⊕ Finset H.X ⊕ (H.KillIdx × Finset H.G)
    | .t2 x y => Sum.inl (x, y)
    | .sep x y => Sum.inr (Sum.inl (x, y))
    | .meet x y T => Sum.inr (Sum.inr (Sum.inl (x, y, T)))
    | .close z x S T => Sum.inr (Sum.inr (Sum.inr (Sum.inl (z, x, S, T))))
    | .conv n => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl n))))
    | .discont D => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl D)))))
    | .kill i T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (i, T))))))
  refine Function.Injective.countable (f := f) ?_
  intro a b hab
  cases a <;> cases b <;> simp [f] at hab <;> simp_all

private theorem exists_enumG_zero (H : GraphActionData) :
    ∃ e : ℕ ≃ H.G, e 0 = 1 := by
  classical
  obtain ⟨e0⟩ := nonempty_equiv_of_countable (α := ℕ) (β := H.G)
  let k := e0.symm 1
  refine ⟨(Equiv.swap 0 k).trans e0, ?_⟩
  simp only [Equiv.trans_apply, Equiv.swap_apply_left, Equiv.apply_symm_apply, k]

open Classical in
private noncomputable def doTask (H : GraphActionData) (eG : ℕ ≃ H.G) (st : H.State) :
    Task H → {st' : H.State // st.Extends st'}
  | .t2 x y =>
    if h : x ≠ y then
      let hstep := H.step_t2 st h
      ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .sep x y =>
    if h : x ≠ y ∧ ¬H.Edge x y then
      let hstep := H.step_sep st h.1 h.2
      ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .meet x y T =>
    if h : H.Edge x y then
      let hstep := H.step_meet st h T
      ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .close z x S T =>
    if h : MatchDominates st.val z x T then
      let hstep := H.step_close st z x S T h
      ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .conv n =>
    let T : Finset H.G := (Finset.range (n + 1)).image eG
    let g : H.G := eG (n + 1)
    have hgT : g ∉ T := by
      intro hm
      obtain ⟨k, hk, heq⟩ := Finset.mem_image.mp hm
      have hklt : k < n + 1 := Finset.mem_range.mp hk
      have hkeq : k = n + 1 := eG.injective heq
      omega
    let hstep := H.step_conv st T hgT
    ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩
  | .discont D =>
    let hstep := H.step_discont st D
    ⟨hstep.choose, hstep.choose_spec.choose_spec.choose_spec.1⟩
  | .kill i T =>
    let hstep := H.step_kill st i T
    ⟨hstep.choose, hstep.choose_spec.choose_spec.1⟩

private theorem exists_paint_close (H : GraphActionData) (eG : ℕ ≃ H.G)
    (enumT : ℕ → H.Task) (henumT : Function.Surjective enumT)
    (seq : ℕ → H.State)
    (hseq_succ : ∀ k, seq (k + 1) = (H.doTask eG (seq k) (enumT k)).val)
    (hmono : ∀ {m n}, m ≤ n → (seq m).Extends (seq n))
    (c : H.X → Finset (Fin 4))
    (hc_eq : ∀ (n : ℕ) (x : H.X), x ∈ (seq n).dom → c x = (seq n).val x)
    (hc_out : ∀ x : H.X, (∀ n, x ∉ (seq n).dom) → c x = {1})
    (z x : H.X) (S T : Finset H.G) (hmatch : MatchDominates c z x T) :
    ∃ w : H.X, (∀ s ∈ S, c (s • w) ⊆ c (s • z)) ∧ (∀ t ∈ T, c (t • w) ⊆ c (t • x)) := by
  classical
  have hdom_all : ∃ N : ℕ, ∀ u ∈ T,
      (c (u • x) ≠ {1} → u • x ∈ (seq N).dom) ∧ (c (u • z) ≠ {1} → u • z ∈ (seq N).dom) := by
    have h1 : ∀ u ∈ T, ∃ n : ℕ,
        (c (u • x) ≠ {1} → u • x ∈ (seq n).dom) ∧
        (c (u • z) ≠ {1} → u • z ∈ (seq n).dom) := by
      intro u _
      have hx : ∃ nx, c (u • x) ≠ {1} → u • x ∈ (seq nx).dom := by
        by_cases h : ∃ n, u • x ∈ (seq n).dom
        · obtain ⟨n, hn⟩ := h; exact ⟨n, fun _ ↦ hn⟩
        · push Not at h; exact ⟨0, fun hne ↦ (hne (hc_out _ h)).elim⟩
      have hz : ∃ nz, c (u • z) ≠ {1} → u • z ∈ (seq nz).dom := by
        by_cases h : ∃ n, u • z ∈ (seq n).dom
        · obtain ⟨n, hn⟩ := h; exact ⟨n, fun _ ↦ hn⟩
        · push Not at h; exact ⟨0, fun hne ↦ (hne (hc_out _ h)).elim⟩
      obtain ⟨nx, hnx⟩ := hx
      obtain ⟨nz, hnz⟩ := hz
      exact ⟨max nx nz, fun h ↦ (hmono (le_max_left nx nz)).1 (hnx h),
        fun h ↦ (hmono (le_max_right nx nz)).1 (hnz h)⟩
    choose f hf using h1
    refine ⟨T.attach.sup (fun u ↦ f u.val u.property), fun u hu ↦ ?_⟩
    have hle : f u hu ≤ T.attach.sup (fun v ↦ f v.val v.property) :=
      Finset.le_sup (f := fun v : {v // v ∈ T} ↦ f v.val v.property) (Finset.mem_attach T ⟨u, hu⟩)
    exact ⟨fun h ↦ (hmono hle).1 ((hf u hu).1 h), fun h ↦ (hmono hle).1 ((hf u hu).2 h)⟩
  obtain ⟨N, hN⟩ := hdom_all
  have hinf_S : ∀ M : ℕ, ∃ k ≥ M, ∃ S0 : Finset H.G, S ⊆ S0 ∧
      enumT k = Task.close z x S0 T := by
    intro M
    let used : Finset (Finset H.G) :=
      (Finset.range M).image fun j ↦ match enumT j with
        | Task.close _ _ S0 _ => S0
        | _ => ∅
    have hbig : ∃ S0 : Finset H.G, S ⊆ S0 ∧ S0 ∉ used := by
      let bigG : Finset H.G := S ∪ used.biUnion id
      obtain ⟨g, hg⟩ := Infinite.exists_notMem_finset bigG
      refine ⟨insert g S, Finset.subset_insert g S, fun hm ↦ hg ?_⟩
      exact Finset.mem_union_right _
        (Finset.mem_biUnion.mpr ⟨insert g S, hm, Finset.mem_insert_self g S⟩)
    obtain ⟨S0, hSS0, hS0not⟩ := hbig
    obtain ⟨k, hk⟩ := henumT (Task.close z x S0 T)
    refine ⟨k, ?_, S0, hSS0, hk⟩
    by_contra hlt
    push Not at hlt
    apply hS0not
    refine Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr hlt, ?_⟩
    rw [hk]
  obtain ⟨k, hkN, S0, hSS0, hk⟩ := hinf_S N
  have hmatch_k : MatchDominates (seq k).val z x T := by
    intro u hu
    have hcu : c (u • x) = (seq k).val (u • x) := by
      by_cases h1 : c (u • x) = {1}
      · by_cases hm : u • x ∈ (seq k).dom
        · exact hc_eq k _ hm
        · rw [h1, (seq k).val_outside _ hm]
      · exact hc_eq k _ ((hmono hkN).1 ((hN u hu).1 h1))
    have hcz : c (u • z) = (seq k).val (u • z) := by
      by_cases h1 : c (u • z) = {1}
      · by_cases hm : u • z ∈ (seq k).dom
        · exact hc_eq k _ hm
        · rw [h1, (seq k).val_outside _ hm]
      · exact hc_eq k _ ((hmono hkN).1 ((hN u hu).2 h1))
    simpa only [← hcu, ← hcz] using hmatch u hu
  have hstep := H.step_close (seq k) z x S0 T hmatch_k
  have hseq : seq (k + 1) = hstep.choose := by
    rw [hseq_succ k, hk]; simp only [doTask, hmatch_k, ↓reduceDIte, Finset.mem_union,
        exists_and_left]
  obtain ⟨w, _, hdomW, hSsub, hTsub⟩ := hstep.choose_spec
  refine ⟨w, fun s hs ↦ ?_, fun t ht ↦ ?_⟩
  · have hs0 : s ∈ S0 := hSS0 hs
    have hsw : s • w ∈ (seq (k + 1)).dom := hseq ▸ hdomW s (Finset.mem_union_left _ hs0)
    obtain ⟨hsz, hsub⟩ := hSsub s hs0
    rw [hc_eq (k + 1) _ hsw, hc_eq (k + 1) _ (hseq ▸ hsz), hseq]
    exact hsub
  · have htw : t • w ∈ (seq (k + 1)).dom := hseq ▸ hdomW t (Finset.mem_union_right _ ht)
    obtain ⟨htx, hsub⟩ := hTsub t ht
    rw [hc_eq (k + 1) _ htw, hc_eq (k + 1) _ (hseq ▸ htx), hseq]
    exact hsub

private theorem exists_paint (H : GraphActionData) : Nonempty (H.Paint) := by
  classical
  obtain ⟨eG, heG0⟩ := H.exists_enumG_zero
  have : Countable (Task H) := H.task_countable
  have hne : Nonempty (Task H) := ⟨Task.conv 0⟩
  obtain ⟨enumT, henumT⟩ := exists_surjective_nat (Task H)
  let seq : ℕ → H.State := fun n ↦
    Nat.rec H.initState (fun k st ↦ (H.doTask eG st (enumT k)).val) n
  have hstep_ext : ∀ k, (seq k).Extends (seq (k + 1)) :=
    fun k ↦ (H.doTask eG (seq k) (enumT k)).property
  have hmono : ∀ {m n}, m ≤ n → (seq m).Extends (seq n) := by
    intro m n hmn
    induction hmn with
    | refl => exact State.extends_refl _
    | step _ ih => exact State.extends_trans ih (hstep_ext _)
  let c : H.X → Finset (Fin 4) := fun x ↦
    if h : ∃ n, x ∈ (seq n).dom then (seq h.choose).val x else {1}
  have hc_eq : ∀ (n : ℕ) (x : H.X), x ∈ (seq n).dom → c x = (seq n).val x := by
    intro n x hx
    have hex : ∃ m, x ∈ (seq m).dom := ⟨n, hx⟩
    simp only [c, hex, ↓reduceDIte]
    let m := hex.choose
    have hm : x ∈ (seq m).dom := hex.choose_spec
    rcases le_total m n with hmn | hnm
    · exact ((hmono hmn).2 x hm).symm
    · exact (hmono hnm).2 x hx
  have hc_out : ∀ x : H.X, (∀ n, x ∉ (seq n).dom) → c x = {1} := by
    intro x hx
    have hno : ¬∃ n, x ∈ (seq n).dom := fun ⟨n, hn⟩ ↦ hx n hn
    simp only [Fin.isValue, hno, ↓reduceDIte, c]
  have hc_x0 : c H.x0 = {0} := by
    rw [hc_eq 0 H.x0 (seq 0).x0_mem]
    exact (seq 0).val_x0
  have hc_legal : ∀ x, Legal (c x) := by
    intro x
    by_cases h : ∃ n, x ∈ (seq n).dom
    · obtain ⟨n, hn⟩ := h
      rw [hc_eq n x hn]
      exact (seq n).legal x
    · push Not at h
      rw [hc_out x h]
      exact legal_sing1
  have hc_compat : H.Compat c := by
    intro p q ht hp hq hsing
    have hmem_of : ∀ x, ((0 : Fin 4) ∈ c x ∨ (2 : Fin 4) ∈ c x) → ∃ n, x ∈ (seq n).dom := by
      intro x hx
      by_contra hno
      push Not at hno
      rw [hc_out x hno] at hx
      rcases hx with h | h <;> simp at h
    obtain ⟨n₁, hn₁⟩ := hmem_of p (Or.inl hp)
    obtain ⟨n₂, hn₂⟩ := hmem_of q (Or.inr hq)
    let N := max n₁ n₂
    have hpN : p ∈ (seq N).dom := (hmono (le_max_left n₁ n₂)).1 hn₁
    have hqN : q ∈ (seq N).dom := (hmono (le_max_right n₁ n₂)).1 hn₂
    rw [hc_eq N p hpN] at hp hsing
    rw [hc_eq N q hqN] at hq hsing
    exact (seq N).compat p q ht hp hq hsing
  have ht2_wit : ∀ x y : H.X, x ≠ y → ∃ t : H.G, c (t • x) = {0} ∧ c (t • y) = {3} := by
    intro x y hxy
    obtain ⟨k, hk⟩ := henumT (Task.t2 x y)
    have hstep := H.step_t2 (seq k) hxy
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ne_eq, hxy, not_false_eq_true, ↓reduceDIte, Fin.isValue,
          exists_and_left]
    obtain ⟨t, _, htx, hty, hvx, hvy⟩ := hstep.choose_spec
    refine ⟨t, ?_, ?_⟩
    · rw [hc_eq (k + 1) (t • x) (hseq ▸ htx), hseq]; exact hvx
    · rw [hc_eq (k + 1) (t • y) (hseq ▸ hty), hseq]; exact hvy
  have hsep_wit : ∀ x y : H.X, x ≠ y → ¬H.Edge x y →
      ∃ t : H.G, c (t • x) = {0} ∧ c (t • y) = {2} := by
    intro x y hxy hno
    obtain ⟨k, hk⟩ := henumT (Task.sep x y)
    have hcond : x ≠ y ∧ ¬H.Edge x y := ⟨hxy, hno⟩
    have hstep := H.step_sep (seq k) hxy hno
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ne_eq, hcond, not_false_eq_true, and_self, ↓reduceDIte,
          Fin.isValue, exists_and_left]
    obtain ⟨t, _, htx, hty, hvx, hvy⟩ := hstep.choose_spec
    refine ⟨t, ?_, ?_⟩
    · rw [hc_eq (k + 1) (t • x) (hseq ▸ htx), hseq]; exact hvx
    · rw [hc_eq (k + 1) (t • y) (hseq ▸ hty), hseq]; exact hvy
  have hmeet_wit : ∀ (x y : H.X) (T : Finset H.G), H.Edge x y →
      ∃ z : H.X, ∀ t ∈ T, c (t • z) = meet2 (c (t • x)) (c (t • y)) := by
    intro x y T ht
    obtain ⟨k, hk⟩ := henumT (Task.meet x y T)
    have hstep := H.step_meet (seq k) ht T
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ht, ↓reduceDIte, exists_and_left]
    obtain ⟨z, _, hdom, hval⟩ := hstep.choose_spec
    refine ⟨z, fun t htT ↦ ?_⟩
    obtain ⟨hx, hy, hz⟩ := hdom t htT
    rw [hc_eq (k + 1) _ (hseq ▸ hz), hc_eq (k + 1) _ (hseq ▸ hx),
      hc_eq (k + 1) _ (hseq ▸ hy), hseq]
    exact hval t htT
  have hclose_wit : ∀ (z x : H.X) (S T : Finset H.G), MatchDominates c z x T →
      ∃ w : H.X, (∀ s ∈ S, c (s • w) ⊆ c (s • z)) ∧ (∀ t ∈ T, c (t • w) ⊆ c (t • x)) :=
    H.exists_paint_close eG enumT henumT seq (fun _ ↦ rfl) hmono c hc_eq hc_out
  have hconv_ex : ∀ n : ℕ, ∃ a : H.X,
      (∀ t ∈ (Finset.range (n + 1)).image eG, c (t • a) ⊆ c (t • H.x0)) ∧
      c (eG (n + 1) • a) = {1} := by
    intro n
    obtain ⟨k, hk⟩ := henumT (Task.conv n)
    let T : Finset H.G := (Finset.range (n + 1)).image eG
    have hgT : eG (n + 1) ∉ T := by
      intro hm
      obtain ⟨j, hj, heq⟩ := Finset.mem_image.mp hm
      have hjlt : j < n + 1 := Finset.mem_range.mp hj
      have hjeq : j = n + 1 := eG.injective heq
      omega
    have hstep := H.step_conv (seq k) T hgT
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask]
    obtain ⟨a, _, hTsub, hga_dom, hga_val⟩ := hstep.choose_spec
    refine ⟨a, fun t htT ↦ ?_, ?_⟩
    · obtain ⟨ht0, hta, hsub⟩ := hTsub t htT
      rw [hc_eq (k + 1) _ (hseq ▸ hta), hc_eq (k + 1) _ (hseq ▸ ht0), hseq]
      exact hsub
    · rw [hc_eq (k + 1) _ (hseq ▸ hga_dom), hseq]
      exact hga_val
  choose convSeq hconv_spec using hconv_ex
  have hdis_ex : ∀ D : Finset H.X, ∃ a b : H.G,
      (∀ t : H.G, (t * a = a * t ∨ t * a = a⁻¹ * t) ∧ (t * b = b * t ∨ t * b = b⁻¹ * t)) ∧
      (∀ d ∈ D, c (a • d) = c d ∧ c (a⁻¹ • d) = c d ∧ c (b • d) = c d ∧ c (b⁻¹ • d) = c d) ∧
      c ((a * b) • H.x0) = {1} := by
    intro D
    obtain ⟨k, hk⟩ := henumT (Task.discont D)
    have hstep := H.step_discont (seq k) D
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask]
    obtain ⟨a, b, _, ha_norm, hb_norm, hDeq, hab_dom, hab_val⟩ := hstep.choose_spec
    refine ⟨a, b, fun t ↦ ⟨ha_norm t, hb_norm t⟩, fun d hdD ↦ ?_, ?_⟩
    · obtain ⟨hd, ha1, ha2, hb1, hb2, e1, e2, e3, e4⟩ := hDeq d hdD
      rw [hc_eq (k + 1) _ (hseq ▸ ha1), hc_eq (k + 1) _ (hseq ▸ hd),
        hc_eq (k + 1) _ (hseq ▸ ha2), hc_eq (k + 1) _ (hseq ▸ hb1),
        hc_eq (k + 1) _ (hseq ▸ hb2), hseq]
      exact ⟨e1, e2, e3, e4⟩
    · rw [hc_eq (k + 1) _ (hseq ▸ hab_dom), hseq]
      exact hab_val
  choose disA disB hdis_spec using hdis_ex
  have hkill_ex : ∀ (i : H.KillIdx) (T : Finset H.G), ∃ w : H.X,
      (∀ t ∈ T, c (t • w) ⊆ c (t • H.x0)) ∧
      (∀ f : H.X ≃ H.X, H.Kills i f → c (f w) = {1}) := by
    intro i T
    obtain ⟨k, hk⟩ := henumT (Task.kill i T)
    have hstep := H.step_kill (seq k) i T
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask eG (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask]
    obtain ⟨w, _, hTsub, hCatch⟩ := hstep.choose_spec
    refine ⟨w, fun t htT ↦ ?_, fun f hf ↦ ?_⟩
    · obtain ⟨ht0, htw, hsub⟩ := hTsub t htT
      rw [hc_eq (k + 1) _ (hseq ▸ htw), hc_eq (k + 1) _ (hseq ▸ ht0), hseq]
      exact hsub
    · obtain ⟨hdom, hval⟩ := hCatch f hf
      rw [hc_eq (k + 1) _ (hseq ▸ hdom), hseq]
      exact hval
  choose killW hkill_spec using hkill_ex
  exact ⟨
    { c := c
      val_x0 := hc_x0
      legal := hc_legal
      compat := hc_compat
      t2_wit := ht2_wit
      sep_wit := hsep_wit
      meet_wit := hmeet_wit
      close_wit := hclose_wit
      enumG := eG
      enumG_zero := heG0
      convSeq := convSeq
      conv_sub := fun n ↦ (hconv_spec n).1
      conv_escape := fun n ↦ (hconv_spec n).2
      disA := disA
      disB := disB
      dis_norm := fun D ↦ (hdis_spec D).1
      dis_eq := fun D ↦ (hdis_spec D).2.1
      dis_escape := fun D ↦ (hdis_spec D).2.2
      killW := killW
      kill_sub := fun i T ↦ (hkill_spec i T).1
      kill_escape := fun i T ↦ (hkill_spec i T).2 }⟩

/-! ### Part 3: Coarse topology `τ_c`, `+COG`, and `ThinTopology` `-COG` -/

namespace Paint

variable {H : GraphActionData} (P : H.Paint)

private def basic (x : H.X) (T : Finset H.G) : Set H.X :=
  {y | ∀ t ∈ T, P.c (t • y) ⊆ P.c (t • x)}

@[instance_reducible] private def coarseTop : TopologicalSpace H.X where
  IsOpen U := ∀ x ∈ U, ∃ T : Finset H.G, P.basic x T ⊆ U
  isOpen_univ _ _ := ⟨∅, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hU hV x hx := by
    classical
    obtain ⟨T, hT⟩ := hU x hx.1
    obtain ⟨S, hS⟩ := hV x hx.2
    exact ⟨T ∪ S, fun y hy ↦ ⟨hT fun t ht ↦ hy t (Finset.mem_union_left _ ht),
      hS fun t ht ↦ hy t (Finset.mem_union_right _ ht)⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨T, hT⟩ := hs U hU x hxU
    exact ⟨T, hT.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_basic (x : H.X) (T : Finset H.G) :
    @IsOpen H.X P.coarseTop (P.basic x T) :=
  fun _ hy ↦ ⟨T, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

private theorem mem_basic_self (x : H.X) (T : Finset H.G) : x ∈ P.basic x T :=
  fun _ _ ↦ Finset.Subset.rfl

private theorem isOpen_test (t : H.G) (S : Finset (Fin 4)) :
    @IsOpen H.X P.coarseTop {x : H.X | P.c (t • x) ⊆ S} :=
  fun _ hx ↦ ⟨{t}, fun _ hy ↦ (hy t (Finset.mem_singleton_self t)).trans hx⟩

private theorem isOpen_zeroTest : @IsOpen H.X P.coarseTop {x : H.X | P.c x ⊆ {0}} := by
  simpa only [one_smul] using P.isOpen_test 1 {0}

private theorem coarse_t2 : @T2Space H.X P.coarseTop := by
  let _ := P.coarseTop
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨t, hx, hy⟩ := P.t2_wit x y hxy
  refine ⟨{u | P.c (t • u) ⊆ {0}}, {u | P.c (t • u) ⊆ {3}},
    P.isOpen_test t {0}, P.isOpen_test t {3}, by simp [hx], by simp [hy], ?_⟩
  rw [Set.disjoint_left]
  intro z hz0 hz3
  obtain ⟨a, ha⟩ := (P.legal (t • z)).1
  have h0 : a = 0 := Finset.mem_singleton.mp (hz0 ha)
  have h3 : a = 3 := Finset.mem_singleton.mp (hz3 ha)
  exact absurd (h0.symm.trans h3) (by decide)

private theorem continuous_smul_coarse (g : H.G) :
    @Continuous H.X H.X P.coarseTop P.coarseTop (g • ·) := by
  let _ := P.coarseTop
  rw [continuous_def]
  intro U hU x hx
  obtain ⟨T, hT⟩ := hU (g • x) hx
  refine ⟨T.image (· * g), fun y hy ↦ hT fun t ht ↦ ?_⟩
  have := hy (t * g) (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
  simpa only [mul_smul] using this

private theorem mem_of_mem_closure_sing (t : H.G) (i : Fin 4) {z : H.X}
    (hz : z ∈ @closure H.X P.coarseTop {x : H.X | P.c (t • x) ⊆ {i}}) :
    i ∈ P.c (t • z) := by
  let _ := P.coarseTop
  have hmem := mem_closure_iff.mp hz {u | P.c (t • u) ⊆ P.c (t • z)}
    (P.isOpen_test t (P.c (t • z))) Finset.Subset.rfl
  obtain ⟨w, hw1, hw2⟩ := hmem
  obtain ⟨a, ha⟩ := (P.legal (t • w)).1
  have ha_eq : a = i := Finset.mem_singleton.mp (hw2 ha)
  exact ha_eq ▸ hw1 ha

private theorem coarse_touch2_iff {x y : H.X} (hxy : x ≠ y) :
    (∀ U V : Set H.X, @IsOpen H.X P.coarseTop U → @IsOpen H.X P.coarseTop V →
      x ∈ U → y ∈ V → (@closure H.X P.coarseTop U ∩ @closure H.X P.coarseTop V).Nonempty) ↔
    H.Edge x y := by
  let _ := P.coarseTop
  constructor
  · intro htouch
    by_contra hno
    obtain ⟨t, hx, hy⟩ := P.sep_wit x y hxy hno
    obtain ⟨z, hzU, hzV⟩ := htouch
      {u | P.c (t • u) ⊆ {0}} {u | P.c (t • u) ⊆ {2}}
      (P.isOpen_test t {0}) (P.isOpen_test t {2})
      (by simp [hx]) (by simp [hy])
    have h0 : (0 : Fin 4) ∈ P.c (t • z) := P.mem_of_mem_closure_sing t 0 hzU
    have h2 : (2 : Fin 4) ∈ P.c (t • z) := P.mem_of_mem_closure_sing t 2 hzV
    exact (P.legal (t • z)).2.1 (by
      intro a ha
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha
      rcases ha with rfl | rfl <;> assumption)
  · intro hedge U V hU hV hxU hyV
    obtain ⟨TU, hTU⟩ := hU x hxU
    obtain ⟨TV, hTV⟩ := hV y hyV
    let T : Finset H.G := TU ∪ TV
    obtain ⟨z, hz⟩ := P.meet_wit x y T hedge
    have hmatchX : MatchDominates P.c z x T := fun u hu ↦ by
      rw [hz u hu]
      exact ⟨one_mem_meet2 _ _,
        fun h0 ↦ (zero_mem_meet2_iff _ _).mpr (Or.inl h0),
        fun h2 ↦ (two_mem_meet2_iff _ _).mpr (Or.inl h2),
        fun h3 ↦ (three_mem_meet2_iff _ _).mpr (Or.inl h3)⟩
    have hmatchY : MatchDominates P.c z y T := fun u hu ↦ by
      rw [hz u hu]
      exact ⟨one_mem_meet2 _ _,
        fun h0 ↦ (zero_mem_meet2_iff _ _).mpr (Or.inr h0),
        fun h2 ↦ (two_mem_meet2_iff _ _).mpr (Or.inr h2),
        fun h3 ↦ (three_mem_meet2_iff _ _).mpr (Or.inr h3)⟩
    refine ⟨z, ?_, ?_⟩
    · rw [mem_closure_iff]
      intro W hW hzW
      obtain ⟨S, hS⟩ := hW z hzW
      obtain ⟨w, hwS, hwT⟩ := P.close_wit z x S T hmatchX
      exact ⟨w, hS hwS, hTU fun t ht ↦ hwT t (Finset.mem_union_left _ ht)⟩
    · rw [mem_closure_iff]
      intro W hW hzW
      obtain ⟨S, hS⟩ := hW z hzW
      obtain ⟨w, hwS, hwT⟩ := P.close_wit z y S T hmatchY
      exact ⟨w, hS hwS, hTV fun t ht ↦ hwT t (Finset.mem_union_right _ ht)⟩

private structure Realizes (τ : TopologicalSpace H.X) : Prop where
  finer : τ ≤ P.coarseTop
  smul_cont : ∀ g : H.G, @Continuous H.X H.X τ τ (g • ·)
  touch_iff : ∀ x y : H.X, x ≠ y →
    ((∀ U V : Set H.X, @IsOpen H.X τ U → @IsOpen H.X τ V →
      x ∈ U → y ∈ V → (@closure H.X τ U ∩ @closure H.X τ V).Nonempty) ↔ H.Edge x y)
  kill_lim : ∀ i : H.KillIdx, ∃ l : Filter (Finset H.G), l.NeBot ∧
    Tendsto (P.killW i) l (@nhds H.X τ H.x0)

private theorem realizes_t2 {τ : TopologicalSpace H.X} (hR : P.Realizes τ) :
    @T2Space H.X τ := by
  let _ := P.coarseTop
  have h2 := P.coarse_t2
  refine @T2Space.mk H.X τ fun x y hxy ↦ ?_
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
  exact ⟨U, V, hR.finer U hU, hR.finer V hV, hx, hy, hd⟩

private theorem realizes_connected {τ : TopologicalSpace H.X} (hR : P.Realizes τ) :
    @PreconnectedSpace H.X τ := by
  let _ := τ
  rw [preconnectedSpace_iff_clopen]
  intro s hs
  by_cases hne : s.Nonempty
  · right
    obtain ⟨x₀, hx₀⟩ := hne
    have hconst : ∀ x y : H.X, (x ∈ s ↔ y ∈ s) := H.connected (fun x ↦ x ∈ s) fun x y hedge ↦ by
      have hxy : x ≠ y := fun h ↦ H.edge_irrefl x (h ▸ hedge)
      have hcl1 : @closure H.X τ s = s := hs.1.closure_eq
      have hcl2 : @closure H.X τ sᶜ = sᶜ := hs.2.isClosed_compl.closure_eq
      constructor <;> intro hmem
      · by_contra hnot
        obtain ⟨z, hz1, hz2⟩ := (hR.touch_iff x y hxy).mpr hedge s sᶜ
          hs.2 hs.1.isOpen_compl hmem hnot
        rw [hcl1] at hz1
        rw [hcl2] at hz2
        exact hz2 hz1
      · by_contra hnot
        obtain ⟨z, hz1, hz2⟩ := (hR.touch_iff x y hxy).mpr hedge sᶜ s
          hs.1.isOpen_compl hs.2 hnot hmem
        rw [hcl2] at hz1
        rw [hcl1] at hz2
        exact hz1 hz2
    exact eq_univ_of_forall fun y ↦ (hconst x₀ y).mp hx₀
  · left
    exact not_nonempty_iff_eq_empty.mp hne

private def realizesSmul {τ : TopologicalSpace H.X} (hR : P.Realizes τ) (g : H.G) :
    @Homeomorph H.X H.X τ τ where
  toFun := (g • ·)
  invFun := (g⁻¹ • ·)
  left_inv x := inv_smul_smul g x
  right_inv x := smul_inv_smul g x
  continuous_toFun := hR.smul_cont g
  continuous_invFun := hR.smul_cont g⁻¹

private theorem realizes_homeo_eq_smul {τ : TopologicalSpace H.X} (hR : P.Realizes τ)
    (e : @Homeomorph H.X H.X τ τ) :
    ∃ g : H.G, ∀ x : H.X, e x = g • x := by
  let _ := τ
  obtain ⟨g0, hg0⟩ := H.transitive (e H.x0) H.x0
  let e' : H.X ≃ₜ H.X := e.trans (P.realizesSmul hR g0)
  have he'0 : e' H.x0 = H.x0 := by
    change g0 • e H.x0 = H.x0
    exact hg0
  have he'_edge : ∀ x y : H.X, H.Edge (e' x) (e' y) ↔ H.Edge x y := by
    intro x y
    by_cases hxy : x = y
    · subst hxy; simp only [H.edge_irrefl]
    · have hne : e' x ≠ e' y := fun h ↦ hxy (e'.injective h)
      rw [← hR.touch_iff (e' x) (e' y) hne, ← hR.touch_iff x y hxy]
      constructor
      · intro h U V hU hV hx hy
        obtain ⟨z, hzU, hzV⟩ := h (e' '' U) (e' '' V) (e'.isOpenMap U hU) (e'.isOpenMap V hV)
          ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
        have hzU' : z ∈ e' '' @closure H.X τ U := (e'.image_closure U).symm ▸ hzU
        have hzV' : z ∈ e' '' @closure H.X τ V := (e'.image_closure V).symm ▸ hzV
        obtain ⟨u, hu, rfl⟩ := hzU'
        obtain ⟨v, hv, heq⟩ := hzV'
        exact ⟨u, hu, (e'.injective heq) ▸ hv⟩
      · intro h U V hU hV hx hy
        obtain ⟨z, hzU, hzV⟩ := h (e' ⁻¹' U) (e' ⁻¹' V) (hU.preimage e'.continuous)
          (hV.preimage e'.continuous) hx hy
        have hzU' : z ∈ e' ⁻¹' @closure H.X τ U := (e'.preimage_closure U).symm ▸ hzU
        have hzV' : z ∈ e' ⁻¹' @closure H.X τ V := (e'.preimage_closure V).symm ▸ hzV
        exact ⟨e' z, hzU', hzV'⟩
  by_contra hnot
  have hnot' : ∀ g : H.G, ∃ x : H.X, e' x ≠ g • x := by
    intro g
    by_contra hall
    push Not at hall
    apply hnot
    refine ⟨g0⁻¹ * g, fun x ↦ ?_⟩
    have hx := hall x
    change g0 • e x = g • x at hx
    rw [mul_smul, ← hx, inv_smul_smul]
  obtain ⟨i, hi⟩ := H.catch_all e'.toEquiv he'_edge he'0 hnot'
  obtain ⟨l, hl, hlim⟩ := hR.kill_lim i
  let U : Set H.X := {x | P.c x ⊆ {0}}
  have hU_open : IsOpen U := hR.finer U P.isOpen_zeroTest
  have hU_mem : U ∈ 𝓝 (e' H.x0) := hU_open.mem_nhds (by simp [U, he'0, P.val_x0])
  have hev : ∀ᶠ T in l, e' (P.killW i T) ∈ U := (e'.continuous.tendsto H.x0).comp hlim hU_mem
  obtain ⟨T, hT⟩ := hl.nonempty_of_mem hev
  have hsub : P.c (e'.toEquiv (P.killW i T)) ⊆ {0} := hT
  rw [P.kill_escape i T e'.toEquiv hi] at hsub
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
  exact absurd h10 (by decide)

private theorem realizes_countableHomeo {τ : TopologicalSpace H.X} (hR : P.Realizes τ) :
    @TopologyByExample.CountableHomeomorphismGroup H.X τ := by
  let _ := τ
  refine ⟨?_⟩
  have hsurj : Function.Surjective (P.realizesSmul hR) := by
    intro e
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR e
    exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
  exact hsurj.countable

private theorem realizes_homogeneous {τ : TopologicalSpace H.X} (hR : P.Realizes τ) :
    @TopologyByExample.HomogeneousSpace H.X τ := by
  let _ := τ
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨g, hg⟩ := H.transitive x y
  exact ⟨P.realizesSmul hR g, hg⟩

private theorem realizes_finitelyManyOrbits {τ : TopologicalSpace H.X} (hR : P.Realizes τ) :
    @TopologyByExample.FinitelyManyOrbitsSpace H.X τ := by
  let _ := τ
  rw [TopologyByExample.finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{H.x0}, Set.finite_singleton H.x0, fun x ↦ ?_⟩
  obtain ⟨g, hg⟩ := H.transitive H.x0 x
  exact ⟨H.x0, Set.mem_singleton H.x0, P.realizesSmul hR g, hg⟩

private theorem coarse_realizes : P.Realizes P.coarseTop := by
  let _ := P.coarseTop
  refine ⟨le_rfl, P.continuous_smul_coarse, fun x y hxy ↦ P.coarse_touch2_iff hxy, fun i ↦ ?_⟩
  refine ⟨atTop, inferInstance, ?_⟩
  rw [tendsto_nhds]
  intro U hU h0U
  obtain ⟨T, hT⟩ := hU H.x0 h0U
  filter_upwards [eventually_ge_atTop T] with S hTS
  exact hT fun t ht ↦ P.kill_sub i S t (hTS ht)

private theorem coarse_compactOpenHomeoGroup :
    @TopologyByExample.CompactOpenHomeoGroup H.X P.coarseTop := by
  let _ := P.coarseTop
  let _ : TopologicalSpace (H.X ≃ₜ H.X) := TopologyByExample.compactOpenHomeoTopology H.X
  have hconv : Tendsto P.convSeq atTop (𝓝 H.x0) := by
    rw [tendsto_nhds]
    intro U hU h0U
    obtain ⟨T, hT⟩ := hU H.x0 h0U
    let N : ℕ := T.sup P.enumG.symm
    filter_upwards [eventually_ge_atTop N] with n hn
    apply hT
    intro t ht
    apply P.conv_sub n t
    refine Finset.mem_image.mpr ⟨P.enumG.symm t, ?_, P.enumG.apply_symm_apply t⟩
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le ((Finset.le_sup (f := P.enumG.symm) ht).trans hn))
  let K : Set H.X := insert H.x0 (range P.convSeq)
  have hK : IsCompact K := hconv.isCompact_insert_range
  let U : Set H.X := {x : H.X | P.c x ⊆ {0}}
  have hU : IsOpen U := P.isOpen_zeroTest
  have hopen1 : IsOpen ({Homeomorph.refl H.X} : Set (H.X ≃ₜ H.X)) := by
    have hEq : ({Homeomorph.refl H.X} : Set (H.X ≃ₜ H.X)) =
        Homeomorph.toContinuousMap ⁻¹' {f : C(H.X, H.X) | MapsTo f K U} := by
      ext e
      simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro rfl x (rfl | ⟨n, rfl⟩)
        · simp only [Fin.isValue, Finset.subset_singleton_iff, Homeomorph.toContinuousMap_refl,
            ContinuousMap.id_apply, mem_ofPred_eq, P.val_x0, Finset.singleton_nonempty,
            Finset.Nonempty.ne_empty, or_true, U]
        · have h1m : (1 : H.G) ∈ (Finset.range (n + 1)).image P.enumG :=
            Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (Nat.succ_pos n), P.enumG_zero⟩
          have hsub := P.conv_sub n 1 h1m
          change P.c (P.convSeq n) ⊆ {0}
          simpa only [one_smul, P.val_x0] using hsub
      · intro hmap
        obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul P.coarse_realizes e
        by_cases hg1 : g = 1
        · subst hg1
          exact Homeomorph.ext fun x ↦ (hg x).trans (one_smul H.G x)
        · exfalso
          let k := P.enumG.symm g
          have hk0 : k ≠ 0 := fun h ↦ hg1 (by
            have := congrArg P.enumG h
            simpa only [Equiv.apply_symm_apply, P.enumG_zero, k] using this)
          obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hk0
          have hg_eq : P.enumG (n + 1) = g := by
            rw [← Nat.succ_eq_add_one, ← hn]; exact P.enumG.apply_symm_apply g
          have hmem : e (P.convSeq n) ∈ U := hmap (Or.inr ⟨n, rfl⟩)
          rw [hg (P.convSeq n), ← hg_eq] at hmem
          have hsub : P.c (P.enumG (n + 1) • P.convSeq n) ⊆ {0} := hmem
          rw [P.conv_escape n] at hsub
          have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
          exact absurd h10 (by decide)
    rw [hEq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage continuous_induced_dom
  have hdisc : DiscreteTopology (H.X ≃ₜ H.X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hcont : Continuous (fun e : H.X ≃ₜ H.X ↦ e.trans f.symm) := by
      rw [continuous_induced_rng]
      change Continuous (fun e : H.X ≃ₜ H.X ↦ f.symm.toContinuousMap.comp e.toContinuousMap)
      exact (ContinuousMap.continuous_postcomp f.symm.toContinuousMap).comp continuous_induced_dom
    have hEq : ({f} : Set (H.X ≃ₜ H.X)) =
        (fun e : H.X ≃ₜ H.X ↦ e.trans f.symm) ⁻¹' {Homeomorph.refl H.X} := by
      ext e
      simp only [mem_singleton_iff, mem_preimage]
      constructor
      · rintro rfl; exact Homeomorph.ext fun x ↦ e.symm_apply_apply x
      · intro h
        exact Homeomorph.ext fun x ↦ f.symm.injective
          ((congrArg (fun k : H.X ≃ₜ H.X ↦ k x) h).trans (f.symm_apply_apply x).symm)
    rw [hEq]
    exact hopen1.preimage hcont
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

private theorem exists_thin_not_cohg :
    ∃ τ : TopologicalSpace H.X, P.Realizes τ ∧ ¬@TopologyByExample.CompactOpenHomeoGroup H.X τ := by
  classical
  let _ := P.coarseTop
  have : T2Space H.X := P.coarse_t2
  have : PreconnectedSpace H.X := P.realizes_connected P.coarse_realizes
  have : Nontrivial H.X := inferInstance
  obtain ⟨B, hBcnt, hBfree, hBhits⟩ := ThinTopology.exists_hits H.X
  let lX : Ultrafilter (Finset H.X) := Ultrafilter.of (atTop : Filter (Finset H.X))
  have hlX_le : (lX : Filter (Finset H.X)) ≤ atTop := Ultrafilter.of_le _
  let lG : Ultrafilter (Finset H.G) := Ultrafilter.of (atTop : Filter (Finset H.G))
  have hlG_le : (lG : Filter (Finset H.G)) ≤ atTop := Ultrafilter.of_le _
  let traceDisA (x : H.X) : Ultrafilter H.X := lX.map fun D ↦ P.disA D • x
  let traceDisB (x : H.X) : Ultrafilter H.X := lX.map fun D ↦ P.disB D • x
  let traceKill (i : H.KillIdx) : Ultrafilter H.X := lG.map (P.killW i)
  let Dset : Set (Ultrafilter H.X) := range traceDisA ∪ range traceDisB ∪ range traceKill
  have hDcnt : Dset.Countable :=
    ((countable_range _).union (countable_range _)).union (countable_range _)
  let S : Set (Ultrafilter H.X) := B ∪ {u ∈ Dset | (u : Filter H.X) ≤ cofinite}
  have hScnt : S.Countable := hBcnt.union (hDcnt.mono fun _ h ↦ h.1)
  let F : Set (Ultrafilter H.X) := ⋃ g : H.G, (fun u : Ultrafilter H.X ↦ u.map (g • ·)) '' S
  have hSsub : S ⊆ F := fun u hu ↦ mem_iUnion.mpr ⟨1, u, hu, by
    have hfun : (fun x : H.X ↦ (1 : H.G) • x) = id := funext (one_smul H.G)
    rw [hfun]; exact Ultrafilter.map_id u⟩
  have hFcnt : F.Countable := countable_iUnion fun _ ↦ hScnt.image _
  have hFfree : ThinTopology.Free F := by
    intro u hu
    obtain ⟨g, v, hv, rfl⟩ := mem_iUnion.mp hu
    have hvfree : (v : Filter H.X) ≤ cofinite := hv.elim (hBfree v) And.right
    exact (MulAction.injective g).tendsto_cofinite.mono_left hvfree
  have hFhits : ThinTopology.Hits F := fun U hU hne ↦ by
    obtain ⟨u, hu, huU⟩ := hBhits U hU hne
    exact ⟨u, hSsub (Or.inl hu), huU⟩
  have hpt_disA : ∀ x : H.X, Tendsto (fun D ↦ P.disA D • x) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨T, hT⟩ := hU x hxU
    let T' : Finset H.X := T.image (· • x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htxD : t • x ∈ D := hTD (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    rcases (P.dis_norm D t).1 with hc | hc
    · have hEq : t • (P.disA D • x) = P.disA D • (t • x) := by
        rw [← mul_smul, hc, mul_smul]
      rw [hEq, (P.dis_eq D (t • x) htxD).1]
    · have hEq : t • (P.disA D • x) = (P.disA D)⁻¹ • (t • x) := by
        rw [← mul_smul, hc, mul_smul]
      rw [hEq, (P.dis_eq D (t • x) htxD).2.1]
  have hpt_disB : ∀ x : H.X, Tendsto (fun D ↦ P.disB D • x) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨T, hT⟩ := hU x hxU
    let T' : Finset H.X := T.image (· • x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htxD : t • x ∈ D := hTD (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    rcases (P.dis_norm D t).2 with hc | hc
    · have hEq : t • (P.disB D • x) = P.disB D • (t • x) := by
        rw [← mul_smul, hc, mul_smul]
      rw [hEq, (P.dis_eq D (t • x) htxD).2.2.1]
    · have hEq : t • (P.disB D • x) = (P.disB D)⁻¹ • (t • x) := by
        rw [← mul_smul, hc, mul_smul]
      rw [hEq, (P.dis_eq D (t • x) htxD).2.2.2]
  have hpt_kill : ∀ i : H.KillIdx, Tendsto (P.killW i) atTop (𝓝 H.x0) := by
    intro i
    rw [tendsto_nhds]
    intro U hU h0U
    obtain ⟨T, hT⟩ := hU H.x0 h0U
    filter_upwards [eventually_ge_atTop T] with D hTD
    exact hT fun t ht ↦ P.kill_sub i D t (hTD ht)
  have hfiner : ThinTopology.topology F ≤ P.coarseTop := fun _ hU ↦ ThinTopology.isOpen F hU
  have hsmul : ∀ g : H.G, @Continuous H.X H.X (ThinTopology.topology F) (ThinTopology.topology F)
      (g • ·) := by
    intro g
    refine ThinTopology.continuous F (P.continuous_smul_coarse g) fun u hu ↦ ?_
    obtain ⟨h, v, hv, rfl⟩ := mem_iUnion.mp hu
    refine mem_iUnion.mpr ⟨g * h, v, hv, ?_⟩
    dsimp only
    rw [Ultrafilter.map_map]
    congr 1
    funext x
    exact mul_smul g h x
  have htouch : ∀ x y : H.X, x ≠ y →
      ((∀ U V : Set H.X, @IsOpen H.X (ThinTopology.topology F) U →
        @IsOpen H.X (ThinTopology.topology F) V →
        x ∈ U → y ∈ V → (@closure H.X (ThinTopology.topology F) U ∩
          @closure H.X (ThinTopology.topology F) V).Nonempty) ↔ H.Edge x y) := by
    intro x y hxy
    rw [← ThinTopology.touch_iff F hFhits x y]
    exact P.coarse_touch2_iff hxy
  have htrace_le : ∀ (u : Ultrafilter H.X) (x : H.X),
      u ∈ Dset → (u : Filter H.X) ≤ 𝓝 x →
      (u : Filter H.X) ≤ @nhds H.X (ThinTopology.topology F) x := by
    intro u x huD hule
    rcases u.le_cofinite_or_eq_pure with hfree | ⟨y, rfl⟩
    · exact ThinTopology.le_nhds F (hSsub (Or.inr ⟨huD, hfree⟩)) hule
    · rw [Ultrafilter.coe_pure] at hule ⊢
      obtain rfl := pure_le_nhds_iff.mp hule
      exact @pure_le_nhds H.X (ThinTopology.topology F) _
  have hR : P.Realizes (ThinTopology.topology F) := by
    refine ⟨hfiner, hsmul, htouch, fun i ↦ ⟨lG, inferInstance, ?_⟩⟩
    change ((traceKill i : Ultrafilter H.X) : Filter H.X) ≤ @nhds H.X (ThinTopology.topology F) H.x0
    refine htrace_le (traceKill i) H.x0 (Or.inr (mem_range_self i)) ?_
    rw [Ultrafilter.coe_map]
    exact (hpt_kill i).mono_left hlG_le
  have hcompact_fin : ∀ K : Set H.X, @IsCompact H.X (ThinTopology.topology F) K → K.Finite :=
    fun K hK ↦ ThinTopology.finite F hFcnt hFfree hK
  have hthin_disA : ∀ x : H.X,
      @Tendsto _ _ (fun D ↦ P.disA D • x) (lX : Filter (Finset H.X))
        (@nhds H.X (ThinTopology.topology F) x) := fun x ↦ by
    have h := htrace_le (traceDisA x) x (Or.inl (Or.inl (mem_range_self x)))
      (by rw [Ultrafilter.coe_map]; exact (hpt_disA x).mono_left hlX_le)
    rwa [Ultrafilter.coe_map] at h
  have hthin_disB : ∀ x : H.X,
      @Tendsto _ _ (fun D ↦ P.disB D • x) (lX : Filter (Finset H.X))
        (@nhds H.X (ThinTopology.topology F) x) := fun x ↦ by
    have h := htrace_le (traceDisB x) x (Or.inl (Or.inr (mem_range_self x)))
      (by rw [Ultrafilter.coe_map]; exact (hpt_disB x).mono_left hlX_le)
    rwa [Ultrafilter.coe_map] at h
  have hU0 : @IsOpen H.X (ThinTopology.topology F) {x | P.c x ⊆ {0}} :=
    ThinTopology.isOpen F P.isOpen_zeroTest
  refine ⟨ThinTopology.topology F, hR, fun hcohg ↦ ?_⟩
  let _ := ThinTopology.topology F
  let _ : TopologicalSpace (H.X ≃ₜ H.X) := TopologyByExample.compactOpenHomeoTopology H.X
  have hcomp_lim : ∀ (f : Finset H.X → H.G),
      (∀ x : H.X, Tendsto (fun D ↦ f D • x) (lX : Filter (Finset H.X)) (𝓝 x)) →
      Tendsto (fun D ↦ P.realizesSmul hR (f D)) (lX : Filter (Finset H.X))
        (𝓝 (Homeomorph.refl H.X)) := by
    intro f hf
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU hmap
    change ∀ᶠ D in (lX : Filter (Finset H.X)), ∀ x ∈ K, f D • x ∈ U
    apply (eventually_all_finite (hcompact_fin K hK)).mpr
    exact fun x hx ↦ (hf x).eventually (hU.mem_nhds (hmap hx))
  have htendA := hcomp_lim P.disA hthin_disA
  have htendB := hcomp_lim P.disB hthin_disB
  have hcomp := (hcohg.continuous_comp.tendsto _).comp (htendB.prodMk_nhds htendA)
  rw [nhds_induced, tendsto_comap_iff] at hcomp
  have h0U : H.x0 ∈ {x : H.X | P.c x ⊆ {0}} := by simp only [Fin.isValue,
      Finset.subset_singleton_iff, mem_ofPred_eq, P.val_x0, Finset.singleton_nonempty,
      Finset.Nonempty.ne_empty, or_true]
  have hm := ContinuousMap.tendsto_nhds_compactOpen.mp hcomp {H.x0} isCompact_singleton _ hU0
    (fun _ hy ↦ by obtain rfl := mem_singleton_iff.mp hy; exact h0U)
  obtain ⟨D, hD⟩ := hm.exists
  have hsub : P.c ((P.disA D * P.disB D) • H.x0) ⊆ {0} := by
    rw [mul_smul]
    exact hD (mem_singleton H.x0)
  rw [P.dis_escape D] at hsub
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
  exact absurd h10 (by decide)

end Paint
end GraphActionData


/-! ### Part 4: Rigid Cayley graph on `ℕ →₀ ZMod 3` and `D3` (`TBE-OP-6416`, `TBE-OP-6432`) -/

private abbrev Z3Vec := ℕ →₀ ZMod 3

private def e (n : ℕ) : Z3Vec := Finsupp.single n (1 : ZMod 3)

private theorem z3_add_self (a : ZMod 3) : a + a = -a := by fin_cases a <;> decide
private theorem z3_three_add (a : ZMod 3) : a + a + a = 0 := by fin_cases a <;> decide
private theorem z3_one_ne_zero : (1 : ZMod 3) ≠ 0 := by decide
private theorem z3_one_ne_neg_one : (1 : ZMod 3) ≠ -1 := by decide
private theorem z3_neg_one_ne_zero : (-1 : ZMod 3) ≠ 0 := by decide
private theorem z3_cases (a : ZMod 3) : a = 0 ∨ a = 1 ∨ a = -1 := by
  fin_cases a
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

private theorem e_apply_self (n : ℕ) : e n n = 1 := Finsupp.single_eq_same
private theorem e_apply_ne {n m : ℕ} (h : n ≠ m) : e n m = 0 := Finsupp.single_eq_of_ne h.symm

private theorem z3vec_add_self (x : Z3Vec) : x + x = -x := by
  ext n; exact z3_add_self (x n)

private theorem z3vec_three_add (x : Z3Vec) : x + x + x = 0 := by
  ext n; exact z3_three_add (x n)

private instance : Countable Z3Vec :=
  Function.Injective.countable
    (f := fun x : Z3Vec ↦ x.support.image fun n ↦ (n, x n)) fun x y h ↦ by
    dsimp only at h
    ext n
    by_cases hx : x n = 0
    · by_contra hne
      have hy : (n, y n) ∈ y.support.image (fun m ↦ (m, y m)) :=
        Finset.mem_image.mpr ⟨n, Finsupp.mem_support_iff.mpr (by rw [← hx]; exact Ne.symm hne), rfl⟩
      rw [← h] at hy
      obtain ⟨m, _, hpair⟩ := Finset.mem_image.mp hy
      have hmn : m = n := congrArg Prod.fst hpair
      have hval : x m = y n := congrArg Prod.snd hpair
      rw [hmn, hx] at hval
      exact hne (hx.trans hval)
    · have hmem : (n, x n) ∈ x.support.image (fun m ↦ (m, x m)) :=
        Finset.mem_image.mpr ⟨n, Finsupp.mem_support_iff.mpr hx, rfl⟩
      rw [h] at hmem
      obtain ⟨m, _, hpair⟩ := Finset.mem_image.mp hmem
      have hmn : m = n := congrArg Prod.fst hpair
      have hval : y m = x n := congrArg Prod.snd hpair
      rw [hmn] at hval
      exact hval.symm

private instance : Infinite Z3Vec :=
  Infinite.of_injective e fun i j h ↦ by
    by_contra hne
    have hval := congrArg (fun f : Z3Vec ↦ f i) h
    rw [e_apply_self, e_apply_ne (Ne.symm hne)] at hval
    exact z3_one_ne_zero hval

private def natAdj (i j : ℕ) : Prop :=
  (i < j ∧ j ≤ 2 * i + 2) ∨ (j < i ∧ i ≤ 2 * j + 2)

private instance : DecidableRel natAdj := fun _ _ ↦ inferInstanceAs (Decidable (_ ∨ _))

private theorem natAdj_irrefl (i : ℕ) : ¬natAdj i i := by
  unfold natAdj; omega

private theorem natAdj_symm {i j : ℕ} (h : natAdj i j) : natAdj j i := by
  rcases h with h | h
  · exact Or.inr h
  · exact Or.inl h

private theorem natAdj_ne {i j : ℕ} (h : natAdj i j) : i ≠ j := by
  rintro rfl; exact natAdj_irrefl i h

private theorem natAdj_succ (i : ℕ) : natAdj i (i + 1) := Or.inl ⟨by omega, by omega⟩

private def natNbrs (i : ℕ) : Finset ℕ :=
  (Finset.range (2 * i + 3)).filter (fun j ↦ natAdj i j)

private theorem mem_natNbrs {i j : ℕ} : j ∈ natNbrs i ↔ natAdj i j := by
  simp only [natNbrs, Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
  intro h
  rcases h with ⟨_, h2⟩ | ⟨h1, _⟩ <;> omega

private def natDeg (i : ℕ) : ℕ := (natNbrs i).card

private theorem natDeg_ge_two (i : ℕ) : 2 ≤ natDeg i := by
  have hsub : ({i + 1, i + 2} : Finset ℕ) ⊆ natNbrs i := by
    intro k hk
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    rw [mem_natNbrs]
    rcases hk with rfl | rfl
    · exact Or.inl ⟨by omega, by omega⟩
    · exact Or.inl ⟨by omega, by omega⟩
  have hcard : ({i + 1, i + 2} : Finset ℕ).card = 2 := by
    rw [Finset.card_pair (by omega)]
  exact hcard ▸ Finset.card_le_card hsub

private theorem natDeg_strictMono : StrictMono natDeg := by
  refine strictMono_nat_of_lt_succ fun i ↦ ?_
  have hsub : (natNbrs i).image (· + 1) ⊂ natNbrs (i + 1) := by
    rw [Finset.ssubset_iff_subset_ne]
    refine ⟨?_, ?_⟩
    · intro k hk
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hk
      rw [mem_natNbrs] at hj ⊢
      rcases hj with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inl ⟨by omega, by omega⟩
      · exact Or.inr ⟨by omega, by omega⟩
    · intro heq
      have hmem : 2 * i + 4 ∈ natNbrs (i + 1) := by
        rw [mem_natNbrs]; exact Or.inl ⟨by omega, by omega⟩
      rw [← heq] at hmem
      obtain ⟨j, hj, hjeq⟩ := Finset.mem_image.mp hmem
      rw [mem_natNbrs] at hj
      rcases hj with ⟨_, h2⟩ | ⟨h1, _⟩ <;> omega
  have hlt := Finset.card_lt_card hsub
  rwa [Finset.card_image_of_injective _ (fun _ _ h ↦ by omega)] at hlt

private def IsGen (s : Z3Vec) : Prop :=
  (∃ n : ℕ, s = e n ∨ s = -e n) ∨
  (∃ i j : ℕ, natAdj i j ∧ (s = e i + e j ∨ s = -(e i + e j)))

private theorem isGen_e (n : ℕ) : IsGen (e n) := Or.inl ⟨n, Or.inl rfl⟩
private theorem isGen_neg_e (n : ℕ) : IsGen (-e n) := Or.inl ⟨n, Or.inr rfl⟩
private theorem isGen_pair {i j : ℕ} (h : natAdj i j) : IsGen (e i + e j) :=
  Or.inr ⟨i, j, h, Or.inl rfl⟩
private theorem isGen_neg_pair {i j : ℕ} (h : natAdj i j) : IsGen (-(e i + e j)) :=
  Or.inr ⟨i, j, h, Or.inr rfl⟩

private theorem isGen_neg {s : Z3Vec} (h : IsGen s) : IsGen (-s) := by
  rcases h with ⟨n, rfl | rfl⟩ | ⟨i, j, hij, rfl | rfl⟩
  · exact isGen_neg_e n
  · rw [neg_neg]; exact isGen_e n
  · exact isGen_neg_pair hij
  · rw [neg_neg]; exact isGen_pair hij

private theorem isGen_neg_iff {s : Z3Vec} : IsGen (-s) ↔ IsGen s :=
  ⟨fun h ↦ by simpa only [neg_neg] using isGen_neg h, isGen_neg⟩

private theorem isGen_ne_zero {s : Z3Vec} (h : IsGen s) : s ≠ 0 := by
  intro h0
  subst h0
  rcases h with ⟨n, hn | hn⟩ | ⟨i, j, hij, hij' | hij'⟩
  · have := congrArg (fun f : Z3Vec ↦ f n) hn
    simp only [Finsupp.coe_zero, Pi.zero_apply, e_apply_self, zero_ne_one] at this
  · have := congrArg (fun f : Z3Vec ↦ f n) hn
    simp only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_neg, Pi.neg_apply, e_apply_self,
        zero_eq_neg, one_ne_zero] at this
  · have := congrArg (fun f : Z3Vec ↦ f i) hij'
    simp only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_add, Pi.add_apply, e_apply_self,
        e_apply_ne (natAdj_ne hij).symm, add_zero, zero_ne_one] at this
  · have := congrArg (fun f : Z3Vec ↦ f i) hij'
    simp only [Finsupp.coe_zero, Pi.zero_apply, neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg,
        Pi.add_apply, Pi.neg_apply, e_apply_ne (natAdj_ne hij).symm, neg_zero, e_apply_self,
        zero_add, zero_eq_neg, one_ne_zero] at this

private theorem isGen_same_sign {s : Z3Vec} (h : IsGen s) :
    (∀ k, s k = 0 ∨ s k = 1) ∨ (∀ k, s k = 0 ∨ s k = -1) := by
  rcases h with ⟨n, rfl | rfl⟩ | ⟨i, j, hij, rfl | rfl⟩
  · left; intro k; by_cases hk : n = k
    · subst hk; right; exact e_apply_self n
    · left; exact e_apply_ne hk
  · right; intro k; by_cases hk : n = k
    · subst hk; right; simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self]
    · left; simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_ne hk, neg_zero]
  · left; intro k
    have hne := natAdj_ne hij
    by_cases hi : i = k
    · subst hi; right; simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, e_apply_ne hne.symm,
        add_zero]
    · by_cases hj : j = k
      · subst hj; right; simp only [Finsupp.coe_add, Pi.add_apply, e_apply_ne hi, e_apply_self,
          zero_add]
      · left; simp only [Finsupp.coe_add, Pi.add_apply, e_apply_ne hi, e_apply_ne hj, add_zero]
  · right; intro k
    have hne := natAdj_ne hij
    by_cases hi : i = k
    · subst hi; right; simp only [neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
        Pi.neg_apply, e_apply_ne hne.symm, neg_zero, e_apply_self, zero_add]
    · by_cases hj : j = k
      · subst hj; right; simp only [neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
          Pi.neg_apply, e_apply_self, e_apply_ne hi, neg_zero, add_zero]
      · left; simp only [neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
          e_apply_ne hj, neg_zero, e_apply_ne hi, add_zero]

private theorem not_isGen_of_opp_signs {s : Z3Vec} {i j : ℕ} (hi : s i = 1) (hj : s j = -1) :
    ¬IsGen s := by
  intro h
  rcases isGen_same_sign h with hpos | hneg
  · rcases hpos j with h0 | h1
    · rw [hj] at h0; exact z3_neg_one_ne_zero h0
    · rw [hj] at h1; exact z3_one_ne_neg_one h1.symm
  · rcases hneg i with h0 | h1
    · rw [hi] at h0; exact z3_one_ne_zero h0
    · rw [hi] at h1; exact z3_one_ne_neg_one h1

private theorem not_isGen_of_three_nz {s : Z3Vec} {a b c : ℕ}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : s a ≠ 0) (hb : s b ≠ 0) (hc : s c ≠ 0) : ¬IsGen s := by
  intro h
  rcases h with ⟨n, rfl | rfl⟩ | ⟨i, j, _, rfl | rfl⟩
  · have ha' : n = a := by by_contra hne; exact ha (e_apply_ne hne)
    have hb' : n = b := by by_contra hne; exact hb (e_apply_ne hne)
    exact hab (ha'.symm.trans hb')
  · have ha' : n = a := by by_contra hne; exact ha (by simp [e_apply_ne hne])
    have hb' : n = b := by by_contra hne; exact hb (by simp [e_apply_ne hne])
    exact hab (ha'.symm.trans hb')
  · have ha' : i = a ∨ j = a := by
      by_contra hno; push Not at hno; exact ha (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    have hb' : i = b ∨ j = b := by
      by_contra hno; push Not at hno; exact hb (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    have hc' : i = c ∨ j = c := by
      by_contra hno; push Not at hno; exact hc (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;> rcases hc' with rfl | rfl <;>
      first | exact hab rfl | exact hac rfl | exact hbc rfl
  · have ha' : i = a ∨ j = a := by
      by_contra hno; push Not at hno; exact ha (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    have hb' : i = b ∨ j = b := by
      by_contra hno; push Not at hno; exact hb (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    have hc' : i = c ∨ j = c := by
      by_contra hno; push Not at hno; exact hc (by simp [e_apply_ne hno.1, e_apply_ne hno.2])
    rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;> rcases hc' with rfl | rfl <;>
      first | exact hab rfl | exact hac rfl | exact hbc rfl

private theorem isGen_sum_pair_adj {n k : ℕ} (hnk : n ≠ k) (h : IsGen (e n + e k)) :
    natAdj n k := by
  rcases h with ⟨m, hm | hm⟩ | ⟨i, j, hij, hij' | hij'⟩
  · exfalso
    have h1 := congrArg (fun f : Z3Vec ↦ f n) hm
    have h2 := congrArg (fun f : Z3Vec ↦ f k) hm
    have hmn : m = n := by
      by_contra hne; simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, e_apply_ne hnk.symm,
          add_zero, e_apply_ne hne, one_ne_zero] at h1
    have hmk : m = k := by
      by_contra hne; simp only [Finsupp.coe_add, Pi.add_apply, e_apply_ne hnk, e_apply_self,
          zero_add, e_apply_ne hne, one_ne_zero] at h2
    exact hnk (hmn.symm.trans hmk)
  · exfalso
    have h1 := congrArg (fun f : Z3Vec ↦ f n) hm
    simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply, e_apply_self,
      e_apply_ne hnk.symm, add_zero] at h1
    by_cases hmn : m = n
    · subst hmn; rw [e_apply_self] at h1; exact z3_one_ne_neg_one h1
    · rw [e_apply_ne hmn, neg_zero] at h1; exact z3_one_ne_zero h1
  · have h1 : i = n ∨ j = n := by
      by_contra hno; push Not at hno
      have hv := congrArg (fun f : Z3Vec ↦ f n) hij'
      simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, e_apply_ne hnk.symm, add_zero,
          e_apply_ne hno.1, e_apply_ne hno.2, one_ne_zero] at hv
    have h2 : i = k ∨ j = k := by
      by_contra hno; push Not at hno
      have hv := congrArg (fun f : Z3Vec ↦ f k) hij'
      simp only [Finsupp.coe_add, Pi.add_apply, e_apply_ne hnk, e_apply_self, zero_add,
          e_apply_ne hno.1, e_apply_ne hno.2, add_zero, one_ne_zero] at hv
    rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
    · exact (hnk rfl).elim
    · exact hij
    · exact natAdj_symm hij
    · exact (hnk rfl).elim
  · exfalso
    have h1 := congrArg (fun f : Z3Vec ↦ f n) hij'
    have hne := natAdj_ne hij
    simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply, e_apply_self,
      e_apply_ne hnk.symm, add_zero] at h1
    by_cases hin : i = n
    · subst hin; rw [e_apply_self, e_apply_ne hne.symm, add_zero] at h1
      exact z3_one_ne_neg_one h1
    · by_cases hjn : j = n
      · subst hjn; rw [e_apply_self, e_apply_ne hin, zero_add] at h1
        exact z3_one_ne_neg_one h1
      · rw [e_apply_ne hin, e_apply_ne hjn, add_zero, neg_zero] at h1
        exact z3_one_ne_zero h1

private def cnSet (s : Z3Vec) : Set Z3Vec := {a : Z3Vec | IsGen a ∧ IsGen (s - a)}

private def cnFinE (n : ℕ) : Finset Z3Vec :=
  insert (-e n) (((natNbrs n).image (fun k ↦ -e k)) ∪ ((natNbrs n).image (fun k ↦ e n + e k)))

private theorem cnSet_e (n : ℕ) : cnSet (e n) = (cnFinE n : Set Z3Vec) := by
  ext a
  simp only [cnSet, mem_ofPred_eq, cnFinE, Finset.coe_insert, Finset.coe_union, Finset.coe_image,
    mem_insert_iff, mem_union, mem_image, Finset.mem_coe, mem_natNbrs]
  constructor
  · rintro ⟨ha, hsub⟩
    rcases ha with ⟨k, rfl | rfl⟩ | ⟨i, j, hij, rfl | rfl⟩
    · exfalso
      by_cases hkn : k = n
      · subst hkn; exact isGen_ne_zero hsub (sub_self _)
      · exact not_isGen_of_opp_signs (i := n) (j := k)
          (by simp only [Finsupp.coe_sub, Pi.sub_apply, e_apply_self, e_apply_ne hkn, sub_zero])
          (by simp [e_apply_self, e_apply_ne (Ne.symm hkn)]) hsub
    · by_cases hkn : k = n
      · subst hkn; exact Or.inl rfl
      · right; left
        refine ⟨k, isGen_sum_pair_adj (Ne.symm hkn) ?_, rfl⟩
        simpa only [sub_neg_eq_add] using hsub
    · have hne := natAdj_ne hij
      by_cases hni : n = i
      · subst hni; right; right; exact ⟨j, hij, rfl⟩
      · by_cases hnj : n = j
        · subst hnj; right; right; exact ⟨i, natAdj_symm hij, add_comm _ _⟩
        · exfalso
          exact not_isGen_of_opp_signs (i := n) (j := i)
            (by simp [e_apply_self, e_apply_ne (Ne.symm hni), e_apply_ne (Ne.symm hnj)])
            (by simp [e_apply_self, e_apply_ne hni, e_apply_ne hne.symm]) hsub
    · exfalso
      have hne := natAdj_ne hij
      by_cases hni : n = i
      · subst hni
        exact not_isGen_of_opp_signs (i := j) (j := n)
          (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne])
          (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm, z3_add_self]) hsub
      · by_cases hnj : n = j
        · subst hnj
          exact not_isGen_of_opp_signs (i := i) (j := n)
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm])
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne, z3_add_self]) hsub
        · exact not_isGen_of_three_nz hni hnj hne
            (by simp [e_apply_self, e_apply_ne (Ne.symm hni), e_apply_ne (Ne.symm hnj)])
            (by simp [e_apply_self, e_apply_ne hni, e_apply_ne hne.symm])
            (by simp [e_apply_self, e_apply_ne hnj, e_apply_ne hne]) hsub
  · rintro (rfl | ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩)
    · refine ⟨isGen_neg_e n, ?_⟩
      rw [sub_neg_eq_add, z3vec_add_self]; exact isGen_neg_e n
    · refine ⟨isGen_neg_e k, ?_⟩
      rw [sub_neg_eq_add]; exact isGen_pair hk
    · refine ⟨isGen_pair hk, ?_⟩
      have heq : e n - (e n + e k) = -e k := by abel
      rw [heq]; exact isGen_neg_e k

private theorem cnFinE_card (n : ℕ) : (cnFinE n).card = 1 + 2 * natDeg n := by
  have h1 : ∀ k ∈ natNbrs n, -e k ≠ -e n := by
    intro k hk h
    have hne := natAdj_ne (mem_natNbrs.mp hk)
    have hv := congrArg (fun f : Z3Vec ↦ f k) h
    simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self, e_apply_ne hne, neg_zero, neg_eq_zero,
        one_ne_zero] at hv
  have h2 : ∀ k ∈ natNbrs n, e n + e k ≠ -e n := by
    intro k hk h
    have hne := natAdj_ne (mem_natNbrs.mp hk)
    have hv := congrArg (fun f : Z3Vec ↦ f k) h
    simp only [Finsupp.coe_add, Pi.add_apply, e_apply_ne hne, e_apply_self, zero_add,
        Finsupp.coe_neg, Pi.neg_apply, neg_zero, one_ne_zero] at hv
  have h3 : Disjoint ((natNbrs n).image (fun k ↦ -e k))
      ((natNbrs n).image (fun k ↦ e n + e k)) := by
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    obtain ⟨k₁, _, rfl⟩ := Finset.mem_image.mp hx1
    obtain ⟨k₂, hk₂, heq⟩ := Finset.mem_image.mp hx2
    have hne := natAdj_ne (mem_natNbrs.mp hk₂)
    have hv := congrArg (fun f : Z3Vec ↦ f n) heq
    by_cases hkn : k₁ = n
    · subst hkn
      simp only [Finsupp.coe_neg, Finsupp.coe_add, Pi.neg_apply, Pi.add_apply,
        e_apply_self, e_apply_ne hne.symm, add_zero] at hv
      exact z3_one_ne_neg_one hv
    · simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, e_apply_ne hne.symm, add_zero,
        Finsupp.coe_neg, Pi.neg_apply, e_apply_ne hkn, neg_zero, one_ne_zero] at hv
  have hnot : -e n ∉ ((natNbrs n).image (fun k ↦ -e k)) ∪
      ((natNbrs n).image (fun k ↦ e n + e k)) := by
    simp only [Finset.mem_union, Finset.mem_image, not_or, not_exists, not_and]
    exact ⟨h1, h2⟩
  have hinj1 : Function.Injective (fun k : ℕ ↦ -e k) := by
    intro a b h; by_contra hne
    have hv := congrArg (fun f : Z3Vec ↦ f a) h
    simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self, e_apply_ne (Ne.symm hne), neg_zero,
        neg_eq_zero, one_ne_zero] at hv
  have hinj2 : Function.Injective (fun k : ℕ ↦ e n + e k) := by
    intro a b h; by_contra hne
    have h' : e a = e b := add_left_cancel h
    have hv := congrArg (fun f : Z3Vec ↦ f a) h'
    simp only [e_apply_self, e_apply_ne (Ne.symm hne), one_ne_zero] at hv
  rw [cnFinE, Finset.card_insert_of_notMem hnot, Finset.card_union_of_disjoint h3,
    Finset.card_image_of_injective _ hinj1, Finset.card_image_of_injective _ hinj2]
  change natDeg n + natDeg n + 1 = 1 + 2 * natDeg n
  omega

private def cnFinPair (i j : ℕ) : Finset Z3Vec := {e i, e j, -(e i + e j)}

private theorem cnSet_pair {i j : ℕ} (hij : natAdj i j) :
    cnSet (e i + e j) = (cnFinPair i j : Set Z3Vec) := by
  have hne := natAdj_ne hij
  ext a
  simp only [cnSet, mem_ofPred_eq, cnFinPair, Finset.coe_insert, Finset.coe_singleton,
    mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨ha, hsub⟩
    rcases ha with ⟨k, rfl | rfl⟩ | ⟨u, v, huv, rfl | rfl⟩
    · by_cases hki : k = i
      · subst hki; exact Or.inl rfl
      · by_cases hkj : k = j
        · subst hkj; exact Or.inr (Or.inl rfl)
        · exfalso
          exact not_isGen_of_opp_signs (i := i) (j := k)
            (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hki])
            (by simp [e_apply_self, e_apply_ne (Ne.symm hki), e_apply_ne (Ne.symm hkj)]) hsub
    · exfalso
      by_cases hki : k = i
      · subst hki
        exact not_isGen_of_opp_signs (i := j) (j := k)
          (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne])
          (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm, z3_add_self]) hsub
      · by_cases hkj : k = j
        · subst hkj
          exact not_isGen_of_opp_signs (i := i) (j := k)
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm])
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne, z3_add_self]) hsub
        · exact not_isGen_of_three_nz hne (Ne.symm hki) (Ne.symm hkj)
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm, e_apply_ne hki])
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne, e_apply_ne hkj])
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne (Ne.symm hki),
              e_apply_ne (Ne.symm hkj)]) hsub
    · exfalso
      have huv_ne := natAdj_ne huv
      by_cases hui : u = i
      · subst u
        by_cases hvj : v = j
        · subst v; exact isGen_ne_zero hsub (sub_self _)
        · exact not_isGen_of_opp_signs (i := j) (j := v)
            (by simp [e_apply_self, e_apply_ne hvj])
            (by simp [e_apply_self, e_apply_ne (Ne.symm hvj)]) hsub
      · by_cases huj : u = j
        · subst u
          by_cases hvi : v = i
          · subst v
            have h0 : e i + e j - (e j + e i) = 0 := by abel
            exact isGen_ne_zero hsub h0
          · exact not_isGen_of_opp_signs (i := i) (j := v)
              (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hvi])
              (by simp [e_apply_self, e_apply_ne (Ne.symm hvi), e_apply_ne huv_ne]) hsub
        · by_cases hvi : v = i
          · subst v
            exact not_isGen_of_opp_signs (i := j) (j := u)
              (by simp [e_apply_self, e_apply_ne hne, e_apply_ne huj])
              (by simp [e_apply_self, e_apply_ne (Ne.symm hui), e_apply_ne (Ne.symm huj)]) hsub
          · exact not_isGen_of_opp_signs (i := i) (j := u)
              (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hui, e_apply_ne hvi])
              (by simp [e_apply_self, e_apply_ne (Ne.symm hui), e_apply_ne (Ne.symm huj),
                e_apply_ne huv_ne.symm]) hsub
    · have huv_ne := natAdj_ne huv
      by_cases hui : u = i
      · subst u
        by_cases hvj : v = j
        · subst v; exact Or.inr (Or.inr rfl)
        · exfalso
          exact not_isGen_of_opp_signs (i := j) (j := i)
            (by simp [e_apply_self, e_apply_ne hne, e_apply_ne hvj])
            (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm, e_apply_ne huv_ne.symm,
              z3_add_self]) hsub
      · by_cases huj : u = j
        · subst u
          by_cases hvi : v = i
          · subst v; right; right; rw [add_comm]
          · exfalso
            exact not_isGen_of_opp_signs (i := i) (j := j)
              (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hvi])
              (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne, e_apply_ne huv_ne.symm,
                z3_add_self]) hsub
        · exfalso
          by_cases hvi : v = i
          · subst v
            exact not_isGen_of_opp_signs (i := j) (j := i)
              (by simp [e_apply_self, e_apply_ne hne, e_apply_ne huj])
              (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne.symm, e_apply_ne huv_ne,
                z3_add_self]) hsub
          · by_cases hvj : v = j
            · subst v
              exact not_isGen_of_opp_signs (i := i) (j := j)
                (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hui])
                (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne hne, e_apply_ne huv_ne,
                  z3_add_self]) hsub
            · exact not_isGen_of_three_nz hne (Ne.symm hui) (Ne.symm huj)
                (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hui, e_apply_ne hvi])
                (by simp [e_apply_self, e_apply_ne hne, e_apply_ne huj, e_apply_ne hvj])
                (by simp [sub_neg_eq_add, e_apply_self, e_apply_ne (Ne.symm hui),
                  e_apply_ne (Ne.symm huj), e_apply_ne huv_ne.symm]) hsub
  · rintro (rfl | rfl | rfl)
    · refine ⟨isGen_e i, ?_⟩
      have heq : e i + e j - e i = e j := by abel
      rw [heq]; exact isGen_e j
    · refine ⟨isGen_e j, ?_⟩
      have heq : e i + e j - e j = e i := by abel
      rw [heq]; exact isGen_e i
    · refine ⟨isGen_neg_pair hij, ?_⟩
      rw [sub_neg_eq_add, z3vec_add_self]; exact isGen_neg_pair hij

private theorem cnFinPair_card {i j : ℕ} (hij : natAdj i j) : (cnFinPair i j).card = 3 := by
  have hne := natAdj_ne hij
  have h1 : e i ≠ e j := fun h ↦ by
    have hv := congrArg (fun f : Z3Vec ↦ f i) h
    simp only [e_apply_self, e_apply_ne hne.symm, one_ne_zero] at hv
  have h2 : e i ≠ -(e i + e j) := fun h ↦ by
    have hv := congrArg (fun f : Z3Vec ↦ f j) h
    simp only [e_apply_ne hne, neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
        Pi.neg_apply, e_apply_self, neg_zero, add_zero, zero_eq_neg, one_ne_zero] at hv
  have h3 : e j ≠ -(e i + e j) := fun h ↦ by
    have hv := congrArg (fun f : Z3Vec ↦ f i) h
    simp only [e_apply_ne hne.symm, neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
        Pi.neg_apply, neg_zero, e_apply_self, zero_add, zero_eq_neg, one_ne_zero] at hv
  have hnot : e i ∉ ({e j, -(e i + e j)} : Finset Z3Vec) := by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or]; exact ⟨h1, h2⟩
  rw [cnFinPair, Finset.card_insert_of_notMem hnot, Finset.card_pair h3]

private theorem cnSet_neg (s : Z3Vec) : cnSet (-s) = (fun x : Z3Vec ↦ -x) '' cnSet s := by
  ext a
  simp only [cnSet, mem_ofPred_eq, mem_image]
  constructor
  · intro ⟨h1, h2⟩
    refine ⟨-a, ⟨isGen_neg h1, ?_⟩, neg_neg a⟩
    have heq : s - (-a) = -(-s - a) := by abel
    rw [heq]; exact isGen_neg h2
  · rintro ⟨b, ⟨h1, h2⟩, rfl⟩
    refine ⟨isGen_neg h1, ?_⟩
    have heq : -s - (-b) = -(s - b) := by abel
    rw [heq]; exact isGen_neg h2

private theorem cnSet_ncard_e (n : ℕ) : (cnSet (e n)).ncard = 1 + 2 * natDeg n := by
  rw [cnSet_e, Set.ncard_coe_finset, cnFinE_card]

private theorem cnSet_ncard_neg_e (n : ℕ) : (cnSet (-e n)).ncard = 1 + 2 * natDeg n := by
  rw [cnSet_neg, Set.ncard_image_of_injective _ neg_injective, cnSet_ncard_e]

private theorem cnSet_ncard_pair {i j : ℕ} (hij : natAdj i j) :
    (cnSet (e i + e j)).ncard = 3 := by
  rw [cnSet_pair hij, Set.ncard_coe_finset, cnFinPair_card hij]

private theorem cnSet_ncard_neg_pair {i j : ℕ} (hij : natAdj i j) :
    (cnSet (-(e i + e j))).ncard = 3 := by
  rw [cnSet_neg, Set.ncard_image_of_injective _ neg_injective, cnSet_ncard_pair hij]

private theorem cnSet_ncard_eq_implies_e {s : Z3Vec} (hs : IsGen s) {n : ℕ}
    (hcard : (cnSet s).ncard = 1 + 2 * natDeg n) : s = e n ∨ s = -e n := by
  have hge5 : 5 ≤ 1 + 2 * natDeg n := by have := natDeg_ge_two n; omega
  rcases hs with ⟨m, rfl | rfl⟩ | ⟨i, j, hij, rfl | rfl⟩
  · rw [cnSet_ncard_e] at hcard
    have hm : m = n := natDeg_strictMono.injective (by omega)
    subst hm; exact Or.inl rfl
  · rw [cnSet_ncard_neg_e] at hcard
    have hm : m = n := natDeg_strictMono.injective (by omega)
    subst hm; exact Or.inr rfl
  · rw [cnSet_ncard_pair hij] at hcard; omega
  · rw [cnSet_ncard_neg_pair hij] at hcard; omega

private theorem common_gen_same_sign {i j : ℕ} (hij : natAdj i j) :
    ∃ v : Z3Vec, IsGen v ∧ IsGen (v - e i) ∧ IsGen (v - e j) :=
  ⟨e i + e j, isGen_pair hij,
    by rw [show e i + e j - e i = e j by abel]; exact isGen_e j,
    by rw [show e i + e j - e j = e i by abel]; exact isGen_e i⟩

private theorem no_common_gen_opp {i j : ℕ} (hij : natAdj i j) :
    ¬∃ v : Z3Vec, IsGen v ∧ IsGen (v - e i) ∧ IsGen (v + e j) := by
  have hne := natAdj_ne hij
  rintro ⟨v, hv, hvi, hvj⟩
  have hmem : v ∈ cnSet (e i) := ⟨hv, by
    have : e i - v = -(v - e i) := by abel
    rw [this]; exact isGen_neg hvi⟩
  rw [cnSet_e] at hmem
  simp only [cnFinE, Finset.coe_insert, Finset.coe_union, Finset.coe_image, mem_insert_iff,
    mem_union, mem_image, Finset.mem_coe, mem_natNbrs] at hmem
  rcases hmem with rfl | ⟨k, _, rfl⟩ | ⟨k, hk, rfl⟩
  · exact not_isGen_of_opp_signs (i := j) (j := i)
      (by simp [e_apply_self, e_apply_ne hne])
      (by simp [e_apply_self, e_apply_ne hne.symm]) hvj
  · by_cases hkj : k = j
    · subst hkj; exact isGen_ne_zero hvj (neg_add_cancel _)
    · exact not_isGen_of_opp_signs (i := j) (j := k)
        (by simp [e_apply_self, e_apply_ne hkj])
        (by simp [e_apply_self, e_apply_ne (Ne.symm hkj)]) hvj
  · have hki := (natAdj_ne hk).symm
    by_cases hkj : k = j
    · subst hkj
      exact not_isGen_of_opp_signs (i := i) (j := k)
        (by simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, e_apply_ne hki, add_zero])
        (by simp [e_apply_self, e_apply_ne hki.symm, add_assoc, z3_add_self]) hvj
    · exact not_isGen_of_three_nz hne hki.symm (Ne.symm hkj)
        (by simp [e_apply_self, e_apply_ne hne.symm, e_apply_ne hki])
        (by simp [e_apply_self, e_apply_ne hne, e_apply_ne hkj])
        (by simp [e_apply_self, e_apply_ne hki.symm, e_apply_ne (Ne.symm hkj)]) hvj

private def z3Edge (x y : Z3Vec) : Prop := IsGen (x - y)

private theorem z3Edge_irrefl (x : Z3Vec) : ¬z3Edge x x := by
  intro h; exact isGen_ne_zero h (sub_self x)

private theorem z3Edge_symm {x y : Z3Vec} (h : z3Edge x y) : z3Edge y x := by
  have heq : y - x = -(x - y) := by abel
  unfold z3Edge; rw [heq]; exact isGen_neg h

private theorem z3Edge_connected (P : Z3Vec → Prop) (h : ∀ x y, z3Edge x y → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  have hstep : ∀ (x : Z3Vec) (n : ℕ) (a : ZMod 3), P x ↔ P (x + Finsupp.single n a) := by
    intro x n a
    rcases z3_cases a with rfl | rfl | rfl
    · simp only [Finsupp.single_zero, add_zero]
    · exact h x (x + e n) (by
        have heq : x - (x + e n) = -e n := by abel
        unfold z3Edge; rw [heq]; exact isGen_neg_e n)
    · have hneg : x + Finsupp.single n (-1 : ZMod 3) = x - e n := by
        rw [sub_eq_add_neg]; simp only [Finsupp.single_neg, e]
      rw [hneg]
      exact h x (x - e n) (by
        have heq : x - (x - e n) = e n := by abel
        unfold z3Edge; rw [heq]; exact isGen_e n)
  have h0 : ∀ x : Z3Vec, P 0 ↔ P x := by
    intro x
    induction x using Finsupp.induction with
    | zero => rfl
    | single_add n a f _ _ ih =>
      rw [add_comm]
      exact ih.trans (hstep f n a)
  intro x y
  exact (h0 x).symm.trans (h0 y)

private theorem z3Edge_aut_zero_basis (f : Z3Vec ≃ Z3Vec)
    (hf : ∀ x y, z3Edge (f x) (f y) ↔ z3Edge x y) (hf0 : f 0 = 0) :
    ∃ sgn : Bool, ∀ n : ℕ,
      f (e n) = (if sgn then -e n else e n) ∧ f (-e n) = (if sgn then e n else -e n) := by
  have hf_gen : ∀ s : Z3Vec, IsGen (f s) ↔ IsGen s := by
    intro s
    have := hf s 0
    simpa only [z3Edge, hf0, sub_zero] using this
  have hf_cn : ∀ s : Z3Vec, cnSet (f s) = f '' cnSet s := by
    intro s
    ext b
    simp only [cnSet, mem_ofPred_eq, mem_image]
    constructor
    · intro ⟨hb1, hb2⟩
      refine ⟨f.symm b, ⟨?_, ?_⟩, f.apply_symm_apply b⟩
      · exact (hf_gen _).mp (by simpa only [Equiv.apply_symm_apply] using hb1)
      · have h2 : z3Edge (f s) (f (f.symm b)) := by simpa only [z3Edge,
          Equiv.apply_symm_apply] using hb2
        exact (hf s (f.symm b)).mp h2
    · rintro ⟨a, ⟨ha1, ha2⟩, rfl⟩
      exact ⟨(hf_gen a).mpr ha1, (hf s a).mpr ha2⟩
  have hbase : ∀ n : ℕ, f (e n) = e n ∨ f (e n) = -e n := by
    intro n
    apply cnSet_ncard_eq_implies_e ((hf_gen _).mpr (isGen_e n))
    rw [hf_cn, Set.ncard_image_of_injective _ f.injective, cnSet_ncard_e]
  have hneg : ∀ n : ℕ, f (-e n) = -f (e n) := by
    intro n
    have hmem : f (-e n) = e n ∨ f (-e n) = -e n := by
      apply cnSet_ncard_eq_implies_e ((hf_gen _).mpr (isGen_neg_e n))
      rw [hf_cn, Set.ncard_image_of_injective _ f.injective, cnSet_ncard_neg_e]
    have hne : f (-e n) ≠ f (e n) := fun heq ↦ by
      have h' := f.injective heq
      have hv := congrArg (fun v : Z3Vec ↦ v n) h'
      simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self] at hv
      exact z3_one_ne_neg_one hv.symm
    rcases hbase n with h1 | h1 <;> rcases hmem with h2 | h2
    · exact (hne (h2.trans h1.symm)).elim
    · rw [h1, h2]
    · rw [h1, h2, neg_neg]
    · exact (hne (h2.trans h1.symm)).elim
  have hsame : ∀ n : ℕ, (f (e n) = e n ↔ f (e (n + 1)) = e (n + 1)) := by
    intro n
    have hadj := natAdj_succ n
    obtain ⟨v, hv, hvn, hvn1⟩ := common_gen_same_sign hadj
    have hfv : IsGen (f v) := (hf_gen v).mpr hv
    have hfvn : IsGen (f v - f (e n)) := (hf v (e n)).mpr hvn
    have hfvn1 : IsGen (f v - f (e (n + 1))) := (hf v (e (n + 1))).mpr hvn1
    constructor
    · intro hn
      rcases hbase (n + 1) with h1 | h1
      · exact h1
      · exfalso
        rw [hn] at hfvn; rw [h1, sub_neg_eq_add] at hfvn1
        exact no_common_gen_opp hadj ⟨f v, hfv, hfvn, hfvn1⟩
    · intro hn1
      rcases hbase n with h0 | h0
      · exact h0
      · exfalso
        rw [h0, sub_neg_eq_add] at hfvn; rw [hn1] at hfvn1
        exact no_common_gen_opp (natAdj_symm hadj) ⟨f v, hfv, hfvn1, hfvn⟩
  rcases hbase 0 with h0 | h0
  · refine ⟨false, fun n ↦ ?_⟩
    have hn : f (e n) = e n := by
      induction n with
      | zero => exact h0
      | succ k ih => exact (hsame k).mp ih
    simp only [hn, Bool.false_eq_true, ↓reduceIte, hneg n, and_self]
  · refine ⟨true, fun n ↦ ?_⟩
    have hn : f (e n) = -e n := by
      induction n with
      | zero => exact h0
      | succ k ih =>
        rcases hbase (k + 1) with hpos | hneg'
        · exfalso
          have hk := (hsame k).mpr hpos
          rw [ih] at hk
          have hv := congrArg (fun v : Z3Vec ↦ v k) hk
          simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self] at hv
          exact z3_one_ne_neg_one hv.symm
        · exact hneg'
    simp only [hn, ↓reduceIte, hneg n, neg_neg, and_self]

private theorem z3Edge_aut_zero (f : Z3Vec ≃ Z3Vec)
    (hf : ∀ x y, z3Edge (f x) (f y) ↔ z3Edge x y) (hf0 : f 0 = 0) :
    ∃ sgn : Bool, ∀ x : Z3Vec, f x = if sgn then -x else x := by
  have hloc : ∀ x : Z3Vec, ∃ sgn : Bool, ∀ n : ℕ,
      f (x + e n) = f x + (if sgn then -e n else e n) ∧
      f (x - e n) = f x + (if sgn then e n else -e n) := by
    intro x
    let fx : Z3Vec ≃ Z3Vec :=
      { toFun := fun y ↦ f (y + x) - f x
        invFun := fun y ↦ f.symm (y + f x) - x
        left_inv := fun y ↦ by simp only [sub_add_cancel, Equiv.symm_apply_apply,
            add_sub_cancel_right]
        right_inv := fun y ↦ by simp }
    have hfx : ∀ a b, z3Edge (fx a) (fx b) ↔ z3Edge a b := by
      intro a b
      have h1 : fx a - fx b = f (a + x) - f (b + x) := by
        change (f (a + x) - f x) - (f (b + x) - f x) = _; abel
      have h2 : (a + x) - (b + x) = a - b := by abel
      change IsGen (fx a - fx b) ↔ IsGen (a - b)
      rw [h1, ← h2]
      exact hf (a + x) (b + x)
    have hfx0 : fx 0 = 0 := by change f (0 + x) - f x = 0; simp only [zero_add, sub_self]
    obtain ⟨sgn, hsgn⟩ := z3Edge_aut_zero_basis fx hfx hfx0
    refine ⟨sgn, fun n ↦ ?_⟩
    obtain ⟨h1, h2⟩ := hsgn n
    constructor
    · change f (e n + x) - f x = _ at h1
      rw [add_comm] at h1
      have := congrArg (· + f x) h1
      simpa only [add_comm, add_sub_cancel] using this
    · change f (-e n + x) - f x = _ at h2
      have hsub : -e n + x = x - e n := by abel
      rw [hsub] at h2
      have := congrArg (· + f x) h2
      simpa only [add_comm, add_sub_cancel] using this
  choose sgn hsgn using hloc
  have hsgn_step : ∀ (x : Z3Vec) (n : ℕ), sgn (x + e n) = sgn x := by
    intro x n
    have h1 := (hsgn x n).1
    have h2 := (hsgn (x + e n) n).1
    have h3 := (hsgn x n).2
    have hsum : x + e n + e n = x - e n := by
      rw [add_assoc, z3vec_add_self, sub_eq_add_neg]
    rw [hsum, h3, h1] at h2
    have hv := congrArg (fun v : Z3Vec ↦ v n) h2
    cases hs1 : sgn x <;> cases hs2 : sgn (x + e n)
    · rfl
    · rw [hs1, hs2] at hv
      simp only [Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
        Pi.neg_apply, e_apply_self] at hv
      have : (-1 : ZMod 3) = 0 := by
        have := congrArg (fun t ↦ t - f x n) hv
        simp only [add_sub_cancel_left, add_assoc, add_neg_cancel, add_zero, sub_self, neg_eq_zero,
            one_ne_zero] at this
      exact (z3_neg_one_ne_zero this).elim
    · rw [hs1, hs2] at hv
      simp only [Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
        Pi.neg_apply, e_apply_self] at hv
      have : (1 : ZMod 3) = 0 := by
        have := congrArg (fun t ↦ t - f x n) hv
        simp only [add_sub_cancel_left, add_assoc, neg_add_cancel, add_zero, sub_self,
            one_ne_zero] at this
      exact (z3_one_ne_zero this).elim
    · rfl
  have hsgn_const : ∀ x : Z3Vec, sgn x = sgn 0 := by
    intro x
    induction x using Finsupp.induction with
    | zero => rfl
    | single_add n a g _ _ ih =>
      rcases z3_cases a with rfl | rfl | rfl
      · simpa only [Finsupp.single_zero, zero_add] using ih
      · rw [add_comm]; exact (hsgn_step g n).trans ih
      · have heq : Finsupp.single n (-1 : ZMod 3) + g = (g + e n) + e n := by
          rw [add_assoc, z3vec_add_self, add_comm]
          simp only [Finsupp.single_neg, e]
        rw [heq, hsgn_step, hsgn_step, ih]
  refine ⟨sgn 0, fun x ↦ ?_⟩
  induction x using Finsupp.induction with
  | zero => simp only [hf0, neg_zero, ite_self]
  | single_add n a g _ _ ih =>
    rcases z3_cases a with rfl | rfl | rfl
    · simpa only [Finsupp.single_zero, zero_add] using ih
    · rw [add_comm]
      have hstep := (hsgn g n).1
      rw [hsgn_const g, ih] at hstep
      change f (g + e n) = _
      rw [hstep]
      cases sgn 0
      · simp only [Bool.false_eq_true, ↓reduceIte, e]
      · simp only [↓reduceIte, e, neg_add_rev]; abel
    · have hstep := (hsgn g n).2
      rw [hsgn_const g, ih] at hstep
      have heq : Finsupp.single n (-1 : ZMod 3) + g = g - e n := by
        rw [sub_eq_add_neg, add_comm]; simp only [Finsupp.single_neg, e]
      rw [heq, hstep]
      cases sgn 0
      · simp only [Bool.false_eq_true, ↓reduceIte, e]; abel
      · simp only [↓reduceIte, e, neg_sub]; abel

private structure D3 where
  sgn : Bool
  shift : Z3Vec
  deriving DecidableEq

namespace D3

private def mul (a b : D3) : D3 :=
  ⟨xor a.sgn b.sgn, (if a.sgn then -b.shift else b.shift) + a.shift⟩

private def one : D3 := ⟨false, 0⟩

private def inv (a : D3) : D3 :=
  ⟨a.sgn, if a.sgn then a.shift else -a.shift⟩

private instance : Group D3 where
  mul := mul
  one := one
  inv := inv
  mul_assoc a b c := by
    cases a with | mk sa xa =>
    cases b with | mk sb xb =>
    cases c with | mk sc xc =>
    change mul (mul ⟨sa, xa⟩ ⟨sb, xb⟩) ⟨sc, xc⟩ = mul ⟨sa, xa⟩ (mul ⟨sb, xb⟩ ⟨sc, xc⟩)
    cases sa <;> cases sb <;> cases sc <;> simp [mul] <;> abel
  one_mul a := by
    cases a with | mk s x =>
    change mul one ⟨s, x⟩ = ⟨s, x⟩
    cases s <;> simp [mul, one]
  mul_one a := by
    cases a with | mk s x =>
    change mul ⟨s, x⟩ one = ⟨s, x⟩
    cases s <;> simp [mul, one]
  inv_mul_cancel a := by
    cases a with | mk s x =>
    change mul (inv ⟨s, x⟩) ⟨s, x⟩ = one
    cases s <;> simp [mul, one, inv]

private instance : MulAction D3 Z3Vec where
  smul a x := (if a.sgn then -x else x) + a.shift
  one_smul x := by change (if false then -x else x) + 0 = x; simp only [Bool.false_eq_true,
      ↓reduceIte, add_zero]
  mul_smul a b x := by
    cases a with | mk sa xa =>
    cases b with | mk sb xb =>
    change (if xor sa sb then -x else x) + ((if sa then -xb else xb) + xa) =
      (if sa then -((if sb then -x else x) + xb) else (if sb then -x else x) + xb) + xa
    cases sa <;> cases sb <;> simp <;> abel

private theorem smul_def (a : D3) (x : Z3Vec) :
    a • x = (if a.sgn then -x else x) + a.shift := rfl

private instance : Countable D3 :=
  Function.Injective.countable (f := fun a : D3 ↦ (a.sgn, a.shift)) fun a b h ↦ by
    cases a; cases b; simp_all only [Prod.mk.injEq]

private instance : Infinite D3 :=
  Infinite.of_injective (fun n : ℕ ↦ (⟨false, e n⟩ : D3)) fun i j h ↦ by
    have h' : e i = e j := by injection h
    by_contra hne
    have hv := congrArg (fun v : Z3Vec ↦ v i) h'
    rw [e_apply_self, e_apply_ne (Ne.symm hne)] at hv
    exact z3_one_ne_zero hv

private def trans (a : Z3Vec) : D3 := ⟨false, a⟩
private def refl (a : Z3Vec) : D3 := ⟨true, a⟩

private theorem trans_smul (a x : Z3Vec) : trans a • x = x + a := by
  change (if false then -x else x) + a = x + a; simp only [Bool.false_eq_true, ↓reduceIte]

private theorem refl_smul (a x : Z3Vec) : refl a • x = -x + a := by
  change (if true then -x else x) + a = -x + a; simp only [↓reduceIte]

private theorem trans_inv (a : Z3Vec) : (trans a)⁻¹ = trans (-a) := by
  change D3.mk false (if false then a else -a) = D3.mk false (-a); simp only [Bool.false_eq_true,
      ↓reduceIte]

private theorem trans_mul (a b : Z3Vec) : trans a * trans b = trans (a + b) := by
  change D3.mk (xor false false) ((if false then -b else b) + a) = D3.mk false (a + b)
  simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, add_comm]

private theorem trans_norm (t : D3) (a : Z3Vec) :
    t * trans a = trans a * t ∨ t * trans a = (trans a)⁻¹ * t := by
  cases t with | mk s b =>
  cases s
  · left
    change D3.mk false (a + b) = D3.mk false (b + a)
    congr 1; abel
  · right
    change D3.mk true (-a + b) = D3.mk true (b + -a)
    congr 1; abel

private theorem pow_six (g : D3) : g ^ 6 = 1 := by
  cases g with | mk s a =>
  cases s
  · have h3 : (D3.mk false a) ^ 3 = 1 := by
      rw [pow_succ, pow_succ, pow_one]
      change D3.mk false (a + (a + a)) = D3.mk false 0
      congr 1; rw [← add_assoc]; exact z3vec_three_add a
    calc (D3.mk false a) ^ 6 = ((D3.mk false a) ^ 3) ^ 2 := by rw [← pow_mul]
      _ = 1 := by rw [h3, one_pow]
  · have h2 : (D3.mk true a) ^ 2 = 1 := by
      rw [pow_two]
      change D3.mk false (-a + a) = D3.mk false 0
      simp only [neg_add_cancel]
    calc (D3.mk true a) ^ 6 = ((D3.mk true a) ^ 2) ^ 3 := by rw [← pow_mul]
      _ = 1 := by rw [h2, one_pow]

end D3

private theorem z3Edge_smul (g : D3) (x y : Z3Vec) :
    z3Edge (g • x) (g • y) ↔ z3Edge x y := by
  cases g with | mk s a =>
  cases s
  · have heq : (x + a) - (y + a) = x - y := by abel
    change IsGen ((x + a) - (y + a)) ↔ IsGen (x - y)
    rw [heq]
  · have heq : (-x + a) - (-y + a) = -(x - y) := by abel
    change IsGen ((-x + a) - (-y + a)) ↔ IsGen (x - y)
    rw [heq, isGen_neg_iff]

private def vecBound (x : Z3Vec) : ℕ :=
  x.support.sup id + 1

private theorem apply_eq_zero_of_ge_bound {x : Z3Vec} {k : ℕ} (hk : vecBound x ≤ k) :
    x k = 0 := by
  by_contra hnz
  have hmem : k ∈ x.support := Finsupp.mem_support_iff.mpr hnz
  have hle : k ≤ x.support.sup id := Finset.le_sup (f := id) hmem
  unfold vecBound at hk
  omega

private def block3 (N : ℕ) : Z3Vec := e N + e (N + 1) + e (N + 2)

private theorem block3_apply (N k : ℕ) :
    block3 N k = if k = N ∨ k = N + 1 ∨ k = N + 2 then 1 else 0 := by
  unfold block3
  by_cases h0 : k = N
  · subst k; simp [e_apply_self, e_apply_ne (by omega : N + 1 ≠ N),
      e_apply_ne (by omega : N + 2 ≠ N)]
  · by_cases h1 : k = N + 1
    · subst k; simp [e_apply_self, e_apply_ne (by omega : N ≠ N + 1),
        e_apply_ne (by omega : N + 2 ≠ N + 1)]
    · by_cases h2 : k = N + 2
      · subst k; simp [e_apply_self, e_apply_ne (by omega : N ≠ N + 2),
          e_apply_ne (by omega : N + 1 ≠ N + 2)]
      · simp [h0, h1, h2, e_apply_ne (Ne.symm h0), e_apply_ne (Ne.symm h1),
          e_apply_ne (Ne.symm h2)]

private theorem not_isGen_block3_shift {x : Z3Vec} {N : ℕ} (hN : vecBound x ≤ N) :
    ¬IsGen (block3 N + x) ∧ ¬IsGen (-block3 N + x) ∧ block3 N + x ≠ 0 ∧ -block3 N + x ≠ 0 := by
  have hx0 : x N = 0 := apply_eq_zero_of_ge_bound (by omega)
  have hx1 : x (N + 1) = 0 := apply_eq_zero_of_ge_bound (by omega)
  have hx2 : x (N + 2) = 0 := apply_eq_zero_of_ge_bound (by omega)
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
      (by omega) (by omega) (by omega)
      (by simp [block3_apply, hx0])
      (by simp [block3_apply, hx1])
      (by simp [block3_apply, hx2])
  · exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
      (by omega) (by omega) (by omega)
      (by simp [block3_apply, hx0])
      (by simp [block3_apply, hx1])
      (by simp [block3_apply, hx2])
  · intro h0
    have hv := congrArg (fun v : Z3Vec ↦ v N) h0
    simp only [Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
        OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hx0, add_zero, Finsupp.coe_zero,
        Pi.zero_apply] at hv
  · intro h0
    have hv := congrArg (fun v : Z3Vec ↦ v N) h0
    simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply, block3_apply,
        Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hx0,
        add_zero, Finsupp.coe_zero, Pi.zero_apply, neg_eq_zero] at hv

private theorem d3_discont_step (D : Finset Z3Vec) :
    ∃ a b : D3,
      (∀ t : D3, t * a = a * t ∨ t * a = a⁻¹ * t) ∧
      (∀ t : D3, t * b = b * t ∨ t * b = b⁻¹ * t) ∧
      (∀ d ∈ D, a • d ∉ D ∧ a⁻¹ • d ∉ D ∧ b • d ∉ D ∧ b⁻¹ • d ∉ D) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        a • d₁ ≠ a⁻¹ • d₂ ∧ a • d₁ ≠ b • d₂ ∧ a • d₁ ≠ b⁻¹ • d₂ ∧
        a⁻¹ • d₁ ≠ b • d₂ ∧ a⁻¹ • d₁ ≠ b⁻¹ • d₂ ∧ b • d₁ ≠ b⁻¹ • d₂) ∧
      (∀ d ∈ D,
        (a * b) • (0 : Z3Vec) ≠ d ∧ (a * b) • (0 : Z3Vec) ≠ a • d ∧
        (a * b) • (0 : Z3Vec) ≠ a⁻¹ • d ∧ (a * b) • (0 : Z3Vec) ≠ b • d ∧
        (a * b) • (0 : Z3Vec) ≠ b⁻¹ • d) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        ¬z3Edge (a • d₁) d₂ ∧ ¬z3Edge (a⁻¹ • d₁) d₂ ∧
        ¬z3Edge (b • d₁) d₂ ∧ ¬z3Edge (b⁻¹ • d₁) d₂ ∧
        ¬z3Edge (a • d₁) (a⁻¹ • d₂) ∧ ¬z3Edge (a • d₁) (b • d₂) ∧
        ¬z3Edge (a • d₁) (b⁻¹ • d₂) ∧ ¬z3Edge (a⁻¹ • d₁) (b • d₂) ∧
        ¬z3Edge (a⁻¹ • d₁) (b⁻¹ • d₂) ∧ ¬z3Edge (b • d₁) (b⁻¹ • d₂)) ∧
      (∀ d ∈ D,
        ¬z3Edge ((a * b) • (0 : Z3Vec)) d ∧ ¬z3Edge ((a * b) • (0 : Z3Vec)) (a • d) ∧
        ¬z3Edge ((a * b) • (0 : Z3Vec)) (a⁻¹ • d) ∧ ¬z3Edge ((a * b) • (0 : Z3Vec)) (b • d) ∧
        ¬z3Edge ((a * b) • (0 : Z3Vec)) (b⁻¹ • d)) := by
  let N : ℕ := D.sup vecBound + 1
  let u : Z3Vec := block3 N
  let v : Z3Vec := block3 (N + 3)
  have hD0 : ∀ d ∈ D, ∀ k ≥ N, d k = 0 := fun d hd k hk ↦
    apply_eq_zero_of_ge_bound (le_trans (Finset.le_sup (f := vecBound) hd) (by omega))
  have hno_u : ∀ x : Z3Vec, (∀ k ≥ N, k < N + 3 → x k = 0) →
      (¬IsGen (u + x) ∧ ¬IsGen (-u + x) ∧ u + x ≠ 0 ∧ -u + x ≠ 0) := by
    intro x hx
    refine ⟨not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
      (by omega) (by omega) (by omega)
      (by simp [u, block3_apply, hx N (by omega) (by omega)])
      (by simp [u, block3_apply, hx (N + 1) (by omega) (by omega)])
      (by simp [u, block3_apply, hx (N + 2) (by omega) (by omega)]),
      not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
        (by omega) (by omega) (by omega)
        (by simp [u, block3_apply, hx N (by omega) (by omega)])
        (by simp [u, block3_apply, hx (N + 1) (by omega) (by omega)])
        (by simp [u, block3_apply, hx (N + 2) (by omega) (by omega)]),
      fun h0 ↦ by
        have hv := congrArg (fun f : Z3Vec ↦ f N) h0
        simp [u, block3_apply, hx N (by omega) (by omega)] at hv,
      fun h0 ↦ by
        have hv := congrArg (fun f : Z3Vec ↦ f N) h0
        simp [u, block3_apply, hx N (by omega) (by omega)] at hv⟩
  have hno_v : ∀ x : Z3Vec, (∀ k ≥ N + 3, k < N + 6 → x k = 0) →
      (¬IsGen (v + x) ∧ ¬IsGen (-v + x) ∧ v + x ≠ 0 ∧ -v + x ≠ 0) := by
    intro x hx
    refine ⟨not_isGen_of_three_nz (a := N + 3) (b := N + 4) (c := N + 5)
      (by omega) (by omega) (by omega)
      (by simp [v, block3_apply, hx (N + 3) (by omega) (by omega)])
      (by simp [v, block3_apply, hx (N + 4) (by omega) (by omega)])
      (by simp [v, block3_apply, hx (N + 5) (by omega) (by omega)]),
      not_isGen_of_three_nz (a := N + 3) (b := N + 4) (c := N + 5)
        (by omega) (by omega) (by omega)
        (by simp [v, block3_apply, hx (N + 3) (by omega) (by omega)])
        (by simp [v, block3_apply, hx (N + 4) (by omega) (by omega)])
        (by simp [v, block3_apply, hx (N + 5) (by omega) (by omega)]),
      fun h0 ↦ by
        have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h0
        simp [v, block3_apply, hx (N + 3) (by omega) (by omega)] at hv,
      fun h0 ↦ by
        have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h0
        simp [v, block3_apply, hx (N + 3) (by omega) (by omega)] at hv⟩
  have hv_on_u : ∀ k ≥ N, k < N + 3 → v k = 0 := fun k h1 h2 ↦ by
    simp only [block3_apply, ite_eq_right_iff, one_ne_zero, imp_false, not_or, v]; omega
  have hu_on_v : ∀ k ≥ N + 3, k < N + 6 → u k = 0 := fun k h1 h2 ↦ by
    simp only [block3_apply, ite_eq_right_iff, one_ne_zero, imp_false, not_or, u]; omega
  refine ⟨D3.trans u, D3.trans v, fun t ↦ D3.trans_norm t u, fun t ↦ D3.trans_norm t v,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro d hd
    rw [D3.trans_inv, D3.trans_inv, D3.trans_smul, D3.trans_smul, D3.trans_smul, D3.trans_smul]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hm; have hv := hD0 _ hm N (by omega)
      simp [u, block3_apply, hD0 d hd N (by omega)] at hv
    · intro hm; have hv := hD0 _ hm N (by omega)
      simp [u, block3_apply, hD0 d hd N (by omega)] at hv
    · intro hm; have hv := hD0 _ hm (N + 3) (by omega)
      simp [v, block3_apply, hD0 d hd (N + 3) (by omega)] at hv
    · intro hm; have hv := hD0 _ hm (N + 3) (by omega)
      simp [v, block3_apply, hD0 d hd (N + 3) (by omega)] at hv
  · intro d₁ hd₁ d₂ hd₂
    simp only [D3.trans_inv, D3.trans_smul]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        u, block3_apply, true_or, ↓reduceIte, hD0 d₁ hd₁ N (by omega),
        hD0 d₂ hd₂ N (by omega), zero_add] at hv
      exact z3_one_ne_neg_one hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD0 d₁ hd₁ N (by omega), hD0 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD0 d₁ hd₁ N (by omega), hD0 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD0 d₁ hd₁ N (by omega), hD0 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD0 d₁ hd₁ N (by omega), hD0 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h
      simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        v, block3_apply, true_or, ↓reduceIte, hD0 d₁ hd₁ (N + 3) (by omega),
        hD0 d₂ hd₂ (N + 3) (by omega), zero_add] at hv
      exact z3_one_ne_neg_one hv
  · intro d hd
    simp only [D3.trans_mul, D3.trans_inv, D3.trans_smul, zero_add]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp only [Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
          OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hv_on_u N (by omega) (by omega),
          add_zero, hD0 d hd N (by omega), u] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h
      simp [v, block3_apply, hu_on_v (N + 3) (by omega) (by omega),
        hD0 d hd (N + 3) (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h
      simp [v, block3_apply, hu_on_v (N + 3) (by omega) (by omega),
        hD0 d hd (N + 3) (by omega)] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp only [Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
          OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hv_on_u N (by omega) (by omega),
          add_zero, hD0 d hd N (by omega), u] at hv
    · intro h; have hv := congrArg (fun f : Z3Vec ↦ f N) h
      simp only [Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
          OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hv_on_u N (by omega) (by omega),
          add_zero, Finsupp.coe_neg, hD0 d hd N (by omega), Pi.neg_apply, neg_zero, u] at hv
  · intro d₁ hd₁ d₂ hd₂
    simp only [D3.trans_inv, D3.trans_smul]
    have hdiff_u : ∀ k ≥ N, k < N + 3 → (d₁ - d₂) k = 0 := fun k h1 _ ↦ by
      simp only [Finsupp.coe_sub, Pi.sub_apply, hD0 d₁ hd₁ k h1, hD0 d₂ hd₂ k h1, sub_self]
    have hdiff_v : ∀ k ≥ N + 3, k < N + 6 → (d₁ - d₂) k = 0 := fun k h1 _ ↦ by
      simp only [Finsupp.coe_sub, Pi.sub_apply, hD0 d₁ hd₁ k (by omega), hD0 d₂ hd₂ k (by omega),
          sub_self]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · have heq : d₁ + u - d₂ = u + (d₁ - d₂) := by abel
      unfold z3Edge; rw [heq]; exact (hno_u _ hdiff_u).1
    · have heq : d₁ + -u - d₂ = -u + (d₁ - d₂) := by abel
      unfold z3Edge; rw [heq]; exact (hno_u _ hdiff_u).2.1
    · have heq : d₁ + v - d₂ = v + (d₁ - d₂) := by abel
      unfold z3Edge; rw [heq]; exact (hno_v _ hdiff_v).1
    · have heq : d₁ + -v - d₂ = -v + (d₁ - d₂) := by abel
      unfold z3Edge; rw [heq]; exact (hno_v _ hdiff_v).2.1
    · have heq : d₁ + u - (d₂ + -u) = -u + (d₁ - d₂) := by
        calc d₁ + u - (d₂ + -u) = (u + u) + (d₁ - d₂) := by abel
          _ = -u + (d₁ - d₂) := by rw [z3vec_add_self]
      unfold z3Edge; rw [heq]; exact (hno_u _ hdiff_u).2.1
    · have heq : d₁ + u - (d₂ + v) = u + (d₁ - d₂ - v) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hD0 d₁ hd₁ k h1, hD0 d₂ hd₂ k h1, hv_on_u k h1 h2]).1
    · have heq : d₁ + u - (d₂ + -v) = u + (d₁ - d₂ + v) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hD0 d₁ hd₁ k h1, hD0 d₂ hd₂ k h1, hv_on_u k h1 h2]).1
    · have heq : d₁ + -u - (d₂ + v) = -u + (d₁ - d₂ - v) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hD0 d₁ hd₁ k h1, hD0 d₂ hd₂ k h1, hv_on_u k h1 h2]).2.1
    · have heq : d₁ + -u - (d₂ + -v) = -u + (d₁ - d₂ + v) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hD0 d₁ hd₁ k h1, hD0 d₂ hd₂ k h1, hv_on_u k h1 h2]).2.1
    · have heq : d₁ + v - (d₂ + -v) = -v + (d₁ - d₂) := by
        calc d₁ + v - (d₂ + -v) = (v + v) + (d₁ - d₂) := by abel
          _ = -v + (d₁ - d₂) := by rw [z3vec_add_self]
      unfold z3Edge; rw [heq]; exact (hno_v _ hdiff_v).2.1
  · intro d hd
    simp only [D3.trans_mul, D3.trans_inv, D3.trans_smul, zero_add]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · have heq : u + v - d = u + (v - d) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hv_on_u k h1 h2, hD0 d hd k h1]).1
    · have heq : u + v - (d + u) = v + (-d) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_v _ fun k h1 _ ↦ by simp [hD0 d hd k (by omega)]).1
    · have heq : u + v - (d + -u) = v + (u + u - d) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_v _ fun k h1 h2 ↦ by simp [hu_on_v k h1 h2, hD0 d hd k (by omega)]).1
    · have heq : u + v - (d + v) = u + (-d) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 _ ↦ by simp [hD0 d hd k h1]).1
    · have heq : u + v - (d + -v) = u + (v + v - d) := by abel
      unfold z3Edge; rw [heq]
      exact (hno_u _ fun k h1 h2 ↦ by simp [hv_on_u k h1 h2, hD0 d hd k h1]).1

private def D3Data : GraphActionData where
  G := D3
  X := Z3Vec
  instGroup := inferInstance
  instDecEqG := inferInstance
  instCountG := inferInstance
  instInfG := inferInstance
  instDecEqX := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  instMulAction := inferInstance
  x0 := 0
  faithful g hg := by
    have h0 := hg 0
    have h1 := hg (e 0)
    cases g with | mk s a =>
    cases s
    · simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte, zero_add] at h0
      subst h0; rfl
    · simp only [D3.smul_def, ↓reduceIte, neg_zero, zero_add] at h0 h1
      subst h0; simp only [add_zero] at h1
      have hv := congrArg (fun v : Z3Vec ↦ v 0) h1
      simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self] at hv
      exact (z3_one_ne_neg_one hv.symm).elim
  transitive x y := ⟨D3.trans (y - x), by simp only [D3.trans_smul, add_sub_cancel]⟩
  Edge := z3Edge
  edge_irrefl := z3Edge_irrefl
  edge_symm := fun _ _ h ↦ z3Edge_symm h
  edge_smul := z3Edge_smul
  connected := z3Edge_connected
  avoid_pair D p q := by
    let N : ℕ := max (D.sup vecBound) (max (vecBound p) (vecBound q)) + 1
    refine ⟨D3.trans (block3 N), ?_, ?_, ?_, ?_⟩
    · intro hm
      have h1 := apply_eq_zero_of_ge_bound (x := p) (k := N) (by omega)
      have h2 := apply_eq_zero_of_ge_bound (x := D3.trans (block3 N) • p) (k := N)
        (le_trans (Finset.le_sup (f := vecBound) hm) (by omega))
      simp only [D3.trans_smul, Finsupp.coe_add, Pi.add_apply, h1, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, zero_add] at h2
    · intro hm
      have h1 := apply_eq_zero_of_ge_bound (x := q) (k := N) (by omega)
      have h2 := apply_eq_zero_of_ge_bound (x := D3.trans (block3 N) • q) (k := N)
        (le_trans (Finset.le_sup (f := vecBound) hm) (by omega))
      simp only [D3.trans_smul, Finsupp.coe_add, Pi.add_apply, h1, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, zero_add] at h2
    · intro d hd
      have heq : D3.trans (block3 N) • p - d = block3 N + (p - d) := by
        rw [D3.trans_smul]; abel
      unfold z3Edge; rw [heq]
      have hpd : vecBound (p - d) ≤ N := by
        have hN1 : vecBound d ≤ N := le_trans (Finset.le_sup (f := vecBound) hd) (by omega)
        have hN2 : vecBound p ≤ N := by omega
        have hle : (p - d).support.sup id ≤ max (p.support.sup id) (d.support.sup id) := by
          apply Finset.sup_le; intro k hk
          by_cases hp : p k = 0
          · have hd' : d k ≠ 0 := fun h ↦ by simp only [Finsupp.mem_support_iff, Finsupp.coe_sub,
              Pi.sub_apply, hp, h, sub_self, ne_eq, not_true_eq_false] at hk
            exact le_trans (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hd'))
              (le_max_right _ _)
          · exact le_trans (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hp))
              (le_max_left _ _)
        unfold vecBound at hN1 hN2 ⊢; omega
      exact (not_isGen_block3_shift hpd).1
    · intro d hd
      have heq : D3.trans (block3 N) • q - d = block3 N + (q - d) := by
        rw [D3.trans_smul]; abel
      unfold z3Edge; rw [heq]
      have hqd : vecBound (q - d) ≤ N := by
        have hN1 : vecBound d ≤ N := le_trans (Finset.le_sup (f := vecBound) hd) (by omega)
        have hN2 : vecBound q ≤ N := by omega
        have hle : (q - d).support.sup id ≤ max (q.support.sup id) (d.support.sup id) := by
          apply Finset.sup_le; intro k hk
          by_cases hq : q k = 0
          · have hd' : d k ≠ 0 := fun h ↦ by simp only [Finsupp.mem_support_iff, Finsupp.coe_sub,
              Pi.sub_apply, hq, h, sub_self, ne_eq, not_true_eq_false] at hk
            exact le_trans (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hd'))
              (le_max_right _ _)
          · exact le_trans (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hq))
              (le_max_left _ _)
        unfold vecBound at hN1 hN2 ⊢; omega
      exact (not_isGen_block3_shift hqd).1
  avoid_pt D T := by
    let N : ℕ := max (D.sup vecBound) (T.sup (fun t : D3 ↦ vecBound t.shift)) + 1
    have hD0 : ∀ d ∈ D, ∀ k ≥ N, d k = 0 := fun d hd k hk ↦
      apply_eq_zero_of_ge_bound (le_trans (Finset.le_sup (f := vecBound) hd) (by omega))
    have hT0 : ∀ t ∈ T, ∀ k ≥ N, t.shift k = 0 := fun t ht k hk ↦
      apply_eq_zero_of_ge_bound (le_trans (Finset.le_sup (f := fun t : D3 ↦ vecBound t.shift) ht)
        (by omega))
    refine ⟨block3 N, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hv := hD0 _ hm N (by omega)
      cases t with | mk s a =>
      cases s <;> simp [D3.smul_def, block3_apply, hT0 _ ht N (by omega)] at hv
    · intro t ht d hd
      cases t with | mk s a =>
      cases s
      · have heq : D3.mk false a • block3 N - d = block3 N + (a - d) := by
          simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte]; abel
        unfold z3Edge; rw [heq]
        exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT0 _ ht N (by omega), hD0 d hd N (by omega)])
          (by simp [block3_apply, hT0 _ ht (N + 1) (by omega), hD0 d hd (N + 1) (by omega)])
          (by simp [block3_apply, hT0 _ ht (N + 2) (by omega), hD0 d hd (N + 2) (by omega)])
      · have heq : D3.mk true a • block3 N - d = -block3 N + (a - d) := by
          simp only [D3.smul_def, ↓reduceIte]; abel
        unfold z3Edge; rw [heq]
        exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT0 _ ht N (by omega), hD0 d hd N (by omega)])
          (by simp [block3_apply, hT0 _ ht (N + 1) (by omega), hD0 d hd (N + 1) (by omega)])
          (by simp [block3_apply, hT0 _ ht (N + 2) (by omega), hD0 d hd (N + 2) (by omega)])
    · intro t₁ ht₁ t₂ ht₂ hne heq
      cases t₁ with | mk s₁ a₁ =>
      cases t₂ with | mk s₂ a₂ =>
      cases s₁ <;> cases s₂
      · simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte] at heq
        exact hne (by congr 1; exact add_left_cancel heq)
      · have hv := congrArg (fun f : Z3Vec ↦ f N) heq
        simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg,
          Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
          hT0 _ ht₁ N (by omega), hT0 _ ht₂ N (by omega), add_zero] at hv
        exact z3_one_ne_neg_one hv
      · have hv := congrArg (fun f : Z3Vec ↦ f N) heq
        simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg,
          Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
          hT0 _ ht₁ N (by omega), hT0 _ ht₂ N (by omega), add_zero] at hv
        exact z3_one_ne_neg_one hv.symm
      · simp only [D3.smul_def, ↓reduceIte] at heq
        exact hne (by congr 1; exact add_left_cancel heq)
    · intro t₁ ht₁ t₂ ht₂ he p
      cases t₁ with | mk s₁ a₁ =>
      cases t₂ with | mk s₂ a₂ =>
      cases s₁ <;> cases s₂
      · have h1 : D3.mk false a₁ • block3 N - D3.mk false a₂ • block3 N = a₁ - a₂ := by
          simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte]; abel
        have h2 : D3.mk false a₁ • p - D3.mk false a₂ • p = a₁ - a₂ := by
          simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte]; abel
        unfold z3Edge at he ⊢; rw [h2, ← h1]; exact he
      · exfalso
        have h1 : D3.mk false a₁ • block3 N - D3.mk true a₂ • block3 N = -block3 N + (a₁ - a₂) := by
          simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte]
          calc block3 N + a₁ - (-block3 N + a₂) = (block3 N + block3 N) + (a₁ - a₂) := by abel
            _ = -block3 N + (a₁ - a₂) := by rw [z3vec_add_self]
        unfold z3Edge at he; rw [h1] at he
        exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT0 _ ht₁ N (by omega), hT0 _ ht₂ N (by omega)])
          (by simp [block3_apply, hT0 _ ht₁ (N + 1) (by omega), hT0 _ ht₂ (N + 1) (by omega)])
          (by simp [block3_apply, hT0 _ ht₁ (N + 2) (by omega), hT0 _ ht₂ (N + 2) (by omega)]) he
      · exfalso
        have h1 : D3.mk true a₁ • block3 N - D3.mk false a₂ • block3 N = block3 N + (a₁ - a₂) := by
          simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte]
          calc -block3 N + a₁ - (block3 N + a₂) = -(block3 N + block3 N) + (a₁ - a₂) := by abel
            _ = block3 N + (a₁ - a₂) := by rw [z3vec_add_self, neg_neg]
        unfold z3Edge at he; rw [h1] at he
        exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT0 _ ht₁ N (by omega), hT0 _ ht₂ N (by omega)])
          (by simp [block3_apply, hT0 _ ht₁ (N + 1) (by omega), hT0 _ ht₂ (N + 1) (by omega)])
          (by simp [block3_apply, hT0 _ ht₁ (N + 2) (by omega), hT0 _ ht₂ (N + 2) (by omega)]) he
      · have h1 : D3.mk true a₁ • block3 N - D3.mk true a₂ • block3 N = a₁ - a₂ := by
          simp only [D3.smul_def, ↓reduceIte]; abel
        have h2 : D3.mk true a₁ • p - D3.mk true a₂ • p = a₁ - a₂ := by
          simp only [D3.smul_def, ↓reduceIte]; abel
        unfold z3Edge at he ⊢; rw [h2, ← h1]; exact he
  discont_step := d3_discont_step
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf0 hnot := by
    exfalso
    obtain ⟨sgn, hsgn⟩ := z3Edge_aut_zero f hf hf0
    obtain ⟨x, hx⟩ := hnot ⟨sgn, 0⟩
    apply hx
    rw [hsgn x]
    cases sgn <;> simp [D3.smul_def]
  kill_step i _ _ := i.elim

private theorem d3_profile {τ : TopologicalSpace Z3Vec} {P : D3Data.Paint}
    (hR : P.Realizes τ) :
    let _ := τ
    TopologyByExample.CountableHomeomorphismGroup Z3Vec ∧
    TopologyByExample.FinitelyManyOrbitsSpace Z3Vec ∧
    ¬TopologyByExample.AbelianHomeomorphismGroup Z3Vec ∧
    TopologyByExample.TorsionHomeomorphismGroup Z3Vec ∧
    ¬TopologyByExample.HomeomorphismFixedPointProperty Z3Vec ∧
    T2Space Z3Vec ∧
    PreconnectedSpace Z3Vec ∧
    TopologyByExample.BihomogeneousSpace Z3Vec ∧
    ¬TopologyByExample.StronglyTwoHomogeneousSpace Z3Vec := by
  let _ := τ
  refine ⟨P.realizes_countableHomeo hR, P.realizes_finitelyManyOrbits hR, ?_, ?_, ?_,
    P.realizes_t2 hR, P.realizes_connected hR, ?_, ?_⟩
  · intro hab
    let h1 := P.realizesSmul hR (D3.trans (e 0))
    let h2 := P.realizesSmul hR (D3.refl 0)
    have hcomm := congrArg (fun f : Z3Vec ≃ₜ Z3Vec ↦ (f 0) 0) (hab.out h1 h2)
    change (D3.refl 0 • (D3.trans (e 0) • (0 : Z3Vec))) 0 =
      (D3.trans (e 0) • (D3.refl 0 • (0 : Z3Vec))) 0 at hcomm
    simp only [D3.trans_smul, zero_add, D3.refl_smul, add_zero, Finsupp.coe_neg, Pi.neg_apply,
        e_apply_self, neg_zero] at hcomm
    exact z3_one_ne_neg_one hcomm.symm
  · refine ⟨fun h ↦ ?_⟩
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : D3 := g
    have hiter : ∀ k : ℕ, ∀ x : Z3Vec, (h : Z3Vec → Z3Vec)^[k] x = (g' ^ k) • x := by
      intro k
      induction k with
      | zero => intro x; simp only [iterate_zero, id_eq, pow_zero, one_smul]
      | succ k ih =>
        intro x
        rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
        exact hg (g' ^ k • x)
    refine ⟨6, by omega, funext fun x ↦ ?_⟩
    rw [hiter 6 x, D3.pow_six g', one_smul]; rfl
  · intro hfp
    obtain ⟨x, hx⟩ := hfp.out (P.realizesSmul hR (D3.trans (e 0)))
    have hv := congrArg (fun v : Z3Vec ↦ v 0) hx
    change (x + e 0) 0 = x 0 at hv
    simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self] at hv
    have : (1 : ZMod 3) = 0 := by
      have := congrArg (fun t ↦ t - x 0) hv; simp only [add_sub_cancel_left, sub_self,
          one_ne_zero] at this
    exact z3_one_ne_zero this
  · refine ⟨fun x y ↦ ⟨P.realizesSmul hR (D3.refl (x + y)), ?_, ?_⟩⟩
    · change -x + (x + y) = y; abel
    · change -y + (x + y) = x; abel
  · intro hs2h
    have hne01 : (0 : Z3Vec) ≠ e 0 := fun h ↦ by
      have hv := congrArg (fun v : Z3Vec ↦ v 0) h; simp only [Finsupp.coe_zero, Pi.zero_apply,
          e_apply_self, zero_ne_one] at hv
    have hne02 : (0 : Z3Vec) ≠ e 1 := fun h ↦ by
      have hv := congrArg (fun v : Z3Vec ↦ v 1) h; simp only [Finsupp.coe_zero, Pi.zero_apply,
          e_apply_self, zero_ne_one] at hv
    obtain ⟨h, h0, h1⟩ := hs2h.out 0 (e 0) 0 (e 1) hne01 hne02
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : D3 := g
    have g0 : g' • (0 : Z3Vec) = 0 := (hg (0 : Z3Vec)).symm.trans h0
    have g1 : g' • e 0 = e 1 := (hg (e 0)).symm.trans h1
    change (if g'.sgn then -(0 : Z3Vec) else 0) + g'.shift = 0 at g0
    change (if g'.sgn then -e 0 else e 0) + g'.shift = e 1 at g1
    cases hs : g'.sgn
    · rw [hs] at g0 g1
      simp only [Bool.false_eq_true, ↓reduceIte, zero_add] at g0 g1
      rw [g0, add_zero] at g1
      have hv := congrArg (fun v : Z3Vec ↦ v 0) g1
      simp only [e_apply_self, e_apply_ne (by omega : 1 ≠ 0), one_ne_zero] at hv
    · rw [hs] at g0 g1
      simp only [↓reduceIte, neg_zero, zero_add] at g0 g1
      rw [g0, add_zero] at g1
      have hv := congrArg (fun v : Z3Vec ↦ v 0) g1
      simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self, e_apply_ne (by omega : 1 ≠ 0),
          neg_eq_zero, one_ne_zero] at hv

/-- TBE-OP-6432: `D3 ↷ (ℕ →₀ ZMod 3)` with the coarse 2-way contact graph topology (`+COG`). -/
public theorem tbe_op_6432 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101111001100001101000
    := by
  obtain ⟨P⟩ := D3Data.exists_paint
  have h := d3_profile (P := P) P.coarse_realizes
  exact ⟨Z3Vec, P.coarseTop, h.1, h.2.1, h.2.2.1, h.2.2.2.1, P.coarse_compactOpenHomeoGroup,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

/-- TBE-OP-6416: `D3 ↷ (ℕ →₀ ZMod 3)` with the `ThinTopology` refinement (`-COG`). -/
public theorem tbe_op_6416 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101011001100001101000
    := by
  obtain ⟨P⟩ := D3Data.exists_paint
  obtain ⟨τ, hR, hnotcog⟩ := P.exists_thin_not_cohg
  have h := d3_profile (P := P) hR
  exact ⟨Z3Vec, τ, h.1, h.2.1, h.2.2.1, h.2.2.2.1, hnotcog,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

/-! ### Part 5: Instantiation 2 — `(Z3Vec × D3) ↷ (Z3Vec × Z3Vec)` (`TBE-OP-6412`, `TBE-OP-6428`) -/

private structure AD3 where
  dx : Z3Vec
  dy : D3
  deriving DecidableEq

namespace AD3

private instance : Group AD3 where
  mul a b := ⟨a.dx + b.dx, a.dy * b.dy⟩
  one := ⟨0, 1⟩
  inv a := ⟨-a.dx, a.dy⁻¹⟩
  mul_assoc a b c := by
    cases a; cases b; cases c
    change AD3.mk ((_ + _) + _) ((_ * _) * _) = AD3.mk (_ + (_ + _)) (_ * (_ * _))
    rw [add_assoc, mul_assoc]
  one_mul a := by
    cases a
    change AD3.mk (0 + _) (1 * _) = _
    rw [zero_add, one_mul]
  mul_one a := by
    cases a
    change AD3.mk (_ + 0) (_ * 1) = _
    rw [add_zero, mul_one]
  inv_mul_cancel a := by
    cases a
    change AD3.mk (-_ + _) (_⁻¹ * _) = AD3.mk 0 1
    rw [neg_add_cancel, inv_mul_cancel]

private instance : MulAction AD3 (Z3Vec × Z3Vec) where
  smul g p := (p.1 + g.dx, g.dy • p.2)
  one_smul p := by
    cases p
    change (_ + 0, (1 : D3) • _) = _
    rw [add_zero, one_smul]
  mul_smul a b p := by
    cases a; cases b; cases p
    change (_ + (_ + _), (_ * _) • _) = ((_ + _) + _, _ • (_ • _))
    rw [mul_smul]
    congr 1; abel

private theorem smul_def (g : AD3) (p : Z3Vec × Z3Vec) :
    g • p = (p.1 + g.dx, g.dy • p.2) := rfl

private instance : Countable AD3 :=
  Function.Injective.countable (f := fun g : AD3 ↦ (g.dx, g.dy)) fun a b h ↦ by
    cases a; cases b; simp_all only [Prod.mk.injEq]

private instance : Infinite AD3 :=
  Infinite.of_injective (fun n : ℕ ↦ (⟨e n, 1⟩ : AD3)) fun i j h ↦ by
    have h' : e i = e j := by injection h
    by_contra hne
    have hv := congrArg (fun v : Z3Vec ↦ v i) h'
    rw [e_apply_self, e_apply_ne (Ne.symm hne)] at hv
    exact z3_one_ne_zero hv

private def transX (a : Z3Vec) : AD3 := ⟨a, 1⟩

private theorem transX_smul (a : Z3Vec) (p : Z3Vec × Z3Vec) :
    transX a • p = (p.1 + a, p.2) := by
  simp only [transX, smul_def, one_smul]

private theorem transX_inv (a : Z3Vec) : (transX a)⁻¹ = transX (-a) := by
  change AD3.mk (-a) (1⁻¹) = AD3.mk (-a) 1; simp only [inv_one]

private theorem transX_mul (a b : Z3Vec) : transX a * transX b = transX (a + b) := by
  change AD3.mk (a + b) (1 * 1) = AD3.mk (a + b) 1; simp only [mul_one]

private theorem transX_comm (t : AD3) (a : Z3Vec) : t * transX a = transX a * t := by
  cases t with | mk x y =>
  change AD3.mk (x + a) (y * 1) = AD3.mk (a + x) (1 * y)
  simp only [add_comm, mul_one, one_mul]

private theorem pow_six (g : AD3) : g ^ 6 = 1 := by
  cases g with | mk x y =>
  have hpow : ∀ k : ℕ, (AD3.mk x y) ^ k = AD3.mk (k • x) (y ^ k) := by
    intro k
    induction k with
    | zero => change AD3.mk 0 1 = AD3.mk (0 • x) (y ^ 0); simp only [zero_nsmul, pow_zero]
    | succ k ih =>
      rw [pow_succ, ih, pow_succ, succ_nsmul]
      rfl
  rw [hpow 6, D3.pow_six y]
  have hx3 : (3 : ℕ) • x = 0 := by
    rw [succ_nsmul, two_nsmul, z3vec_three_add]
  have hx6 : (6 : ℕ) • x = 0 := by
    have h6 : (6 : ℕ) • x = (3 : ℕ) • x + (3 : ℕ) • x := by rw [← add_nsmul]
    rw [h6, hx3, add_zero]
  rw [hx6]; rfl

end AD3

private def prodZ3Edge (p q : Z3Vec × Z3Vec) : Prop :=
  (p.2 = q.2 ∧ z3Edge p.1 q.1) ∨ (p.1 = q.1 ∧ z3Edge p.2 q.2)

private theorem prodZ3Edge_irrefl (p : Z3Vec × Z3Vec) : ¬prodZ3Edge p p := by
  rintro (⟨_, h⟩ | ⟨_, h⟩) <;> exact z3Edge_irrefl _ h

private theorem prodZ3Edge_symm {p q : Z3Vec × Z3Vec} (h : prodZ3Edge p q) :
    prodZ3Edge q p := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨h1.symm, z3Edge_symm h2⟩
  · exact Or.inr ⟨h1.symm, z3Edge_symm h2⟩

private theorem prodZ3Edge_smul (g : AD3) (p q : Z3Vec × Z3Vec) :
    prodZ3Edge (g • p) (g • q) ↔ prodZ3Edge p q := by
  cases g with | mk dx dy =>
  cases p with | mk x₁ y₁ =>
  cases q with | mk x₂ y₂ =>
  simp only [prodZ3Edge, AD3.smul_def, z3Edge_smul]
  have hx : z3Edge (x₁ + dx) (x₂ + dx) ↔ z3Edge x₁ x₂ := by
    have heq : (x₁ + dx) - (x₂ + dx) = x₁ - x₂ := by abel
    unfold z3Edge; rw [heq]
  have hy_eq : dy • y₁ = dy • y₂ ↔ y₁ = y₂ :=
    ⟨fun h ↦ by simpa only [inv_smul_smul] using congrArg (dy⁻¹ • ·) h, fun h ↦ by rw [h]⟩
  have hx_eq : x₁ + dx = x₂ + dx ↔ x₁ = x₂ := add_left_inj dx
  rw [hx, hx_eq, hy_eq]

private theorem prodZ3Edge_connected (P : Z3Vec × Z3Vec → Prop)
    (h : ∀ p q, prodZ3Edge p q → (P p ↔ P q)) : ∀ p q, P p ↔ P q := by
  have h1 : ∀ x₁ x₂ y, P (x₁, y) ↔ P (x₂, y) := fun x₁ x₂ y ↦
    z3Edge_connected (fun x ↦ P (x, y)) (fun a b hab ↦ h (a, y) (b, y) (Or.inl ⟨rfl, hab⟩)) x₁ x₂
  have h2 : ∀ x y₁ y₂, P (x, y₁) ↔ P (x, y₂) := fun x y₁ y₂ ↦
    z3Edge_connected (fun y ↦ P (x, y)) (fun a b hab ↦ h (x, a) (x, b) (Or.inr ⟨rfl, hab⟩)) y₁ y₂
  intro p q
  exact (h1 p.1 q.1 p.2).trans (h2 q.1 p.2 q.2)

private def pCN (p : Z3Vec × Z3Vec) : Set (Z3Vec × Z3Vec) :=
  {a | prodZ3Edge (0, 0) a ∧ prodZ3Edge p a}

private theorem prodZ3Edge_zero_iff (a : Z3Vec × Z3Vec) :
    prodZ3Edge (0, 0) a ↔ (a.2 = 0 ∧ IsGen a.1) ∨ (a.1 = 0 ∧ IsGen a.2) := by
  unfold prodZ3Edge z3Edge
  simp only [zero_sub, isGen_neg_iff, eq_comm (a := (0 : Z3Vec))]

private theorem pCN_left {s : Z3Vec} (hs : IsGen s) :
    pCN (s, 0) = (fun x : Z3Vec ↦ (x, (0 : Z3Vec))) '' cnSet s := by
  ext ⟨u, v⟩
  simp only [pCN, mem_ofPred_eq, mem_image, cnSet, Prod.mk.injEq]
  constructor
  · rintro ⟨h0, hs'⟩
    rw [prodZ3Edge_zero_iff] at h0
    rcases h0 with ⟨rfl, hu⟩ | ⟨rfl, hv⟩
    · rcases hs' with ⟨_, hsu⟩ | ⟨_, hv0⟩
      · exact ⟨u, ⟨hu, hsu⟩, rfl, rfl⟩
      · exact (z3Edge_irrefl 0 hv0).elim
    · exfalso
      rcases hs' with ⟨hv0, _⟩ | ⟨hs0, _⟩
      · exact isGen_ne_zero hv hv0.symm
      · exact isGen_ne_zero hs hs0
  · rintro ⟨x, ⟨hx, hsx⟩, rfl, rfl⟩
    exact ⟨(prodZ3Edge_zero_iff (x, 0)).mpr (Or.inl ⟨rfl, hx⟩), Or.inl ⟨rfl, hsx⟩⟩

private theorem pCN_right {s : Z3Vec} (hs : IsGen s) :
    pCN (0, s) = (fun y : Z3Vec ↦ ((0 : Z3Vec), y)) '' cnSet s := by
  ext ⟨u, v⟩
  simp only [pCN, mem_ofPred_eq, mem_image, cnSet, Prod.mk.injEq]
  constructor
  · rintro ⟨h0, hs'⟩
    rw [prodZ3Edge_zero_iff] at h0
    rcases h0 with ⟨rfl, hu⟩ | ⟨rfl, hv⟩
    · exfalso
      rcases hs' with ⟨hs0, _⟩ | ⟨hu0, _⟩
      · exact isGen_ne_zero hs hs0
      · exact isGen_ne_zero hu hu0.symm
    · rcases hs' with ⟨_, hu0⟩ | ⟨_, hsv⟩
      · exact (z3Edge_irrefl 0 hu0).elim
      · exact ⟨v, ⟨hv, hsv⟩, rfl, rfl⟩
  · rintro ⟨y, ⟨hy, hsy⟩, rfl, rfl⟩
    exact ⟨(prodZ3Edge_zero_iff (0, y)).mpr (Or.inr ⟨rfl, hy⟩), Or.inr ⟨rfl, hsy⟩⟩

private theorem pCN_ncard_left {s : Z3Vec} (hs : IsGen s) :
    (pCN (s, 0)).ncard = (cnSet s).ncard := by
  rw [pCN_left hs, Set.ncard_image_of_injective _ (fun _ _ h ↦ by injection h)]

private theorem pCN_ncard_right {s : Z3Vec} (hs : IsGen s) :
    (pCN (0, s)).ncard = (cnSet s).ncard := by
  rw [pCN_right hs, Set.ncard_image_of_injective _ (fun _ _ h ↦ by injection h)]

private theorem pCN_ncard_eq_implies {p : Z3Vec × Z3Vec} (hp : prodZ3Edge (0, 0) p) {n : ℕ}
    (hcard : (pCN p).ncard = 1 + 2 * natDeg n) :
    p = (e n, 0) ∨ p = (-e n, 0) ∨ p = (0, e n) ∨ p = (0, -e n) := by
  cases p with | mk x y =>
  rw [prodZ3Edge_zero_iff] at hp
  rcases hp with ⟨rfl, hx⟩ | ⟨rfl, hy⟩
  · rw [pCN_ncard_left hx] at hcard
    rcases cnSet_ncard_eq_implies_e hx hcard with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
  · rw [pCN_ncard_right hy] at hcard
    rcases cnSet_ncard_eq_implies_e hy hcard with rfl | rfl
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr rfl))

private theorem prodZ3Edge_no_cross {i j : ℕ} (p q : Z3Vec × Z3Vec)
    (hp : p = (e i, 0) ∨ p = (-e i, 0)) (hq : q = (0, e j) ∨ q = (0, -e j)) :
    ¬∃ a : Z3Vec × Z3Vec, prodZ3Edge (0, 0) a ∧ prodZ3Edge p a ∧ prodZ3Edge q a := by
  rintro ⟨a, h0a, hpa, hqa⟩
  have h1 : a.2 = 0 := by
    rcases hp with rfl | rfl
    · obtain ⟨x, _, hx⟩ := (pCN_left (isGen_e i)).subset ⟨h0a, hpa⟩
      exact (congrArg Prod.snd hx).symm
    · obtain ⟨x, _, hx⟩ := (pCN_left (isGen_neg_e i)).subset ⟨h0a, hpa⟩
      exact (congrArg Prod.snd hx).symm
  have h2 : a.1 = 0 := by
    rcases hq with rfl | rfl
    · obtain ⟨y, _, hy⟩ := (pCN_right (isGen_e j)).subset ⟨h0a, hqa⟩
      exact (congrArg Prod.fst hy).symm
    · obtain ⟨y, _, hy⟩ := (pCN_right (isGen_neg_e j)).subset ⟨h0a, hqa⟩
      exact (congrArg Prod.fst hy).symm
  have ha0 : a = (0, 0) := Prod.ext h2 h1
  exact prodZ3Edge_irrefl (0, 0) (ha0 ▸ h0a)

private theorem prodZ3Edge_step_axis (g : (Z3Vec × Z3Vec) ≃ (Z3Vec × Z3Vec))
    (hg : ∀ p q, prodZ3Edge (g p) (g q) ↔ prodZ3Edge p q) (hg0 : g (0, 0) = (0, 0))
    (i j : ℕ) (p q : Z3Vec × Z3Vec)
    (hcom : ∃ a, prodZ3Edge (0, 0) a ∧ prodZ3Edge p a ∧ prodZ3Edge q a)
    (hgq : g q = (e j, 0) ∨ g q = (-e j, 0) ∨ g q = (0, e j) ∨ g q = (0, -e j))
    (hij : natAdj i j) :
    (g p = (e i, 0) → g q = (e j, 0)) ∧
    (g p = (-e i, 0) → g q = (-e j, 0)) ∧
    (g p = (0, e i) → g q = (0, e j)) ∧
    (g p = (0, -e i) → g q = (0, -e j)) := by
  obtain ⟨a, h0a, hpa, hqa⟩ := hcom
  have hga : prodZ3Edge (0, 0) (g a) ∧ prodZ3Edge (g p) (g a) ∧ prodZ3Edge (g q) (g a) :=
    ⟨hg0 ▸ (hg (0, 0) a).mpr h0a, (hg p a).mpr hpa, (hg q a).mpr hqa⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hgp
    rcases hgq with hq | hq | hq | hq
    · exact hq
    · exfalso
      have ha1 : g a ∈ pCN (e i, 0) := by rw [← hgp]; exact ⟨hga.1, hga.2.1⟩
      rw [pCN_left (isGen_e i)] at ha1
      obtain ⟨v, ⟨hv, _⟩, hva⟩ := ha1
      rw [← hva, hgp, hq] at hga
      rcases hga.2.1 with ⟨_, hvi⟩ | ⟨_, h0⟩
      · rcases hga.2.2 with ⟨_, hvj⟩ | ⟨_, h0⟩
        · exact no_common_gen_opp hij ⟨v, hv, z3Edge_symm hvi,
            by have : v + e j = -(-e j - v) := by abel
               rw [this]; exact isGen_neg hvj⟩
        · exact z3Edge_irrefl 0 h0
      · exact z3Edge_irrefl 0 h0
    · exact (prodZ3Edge_no_cross (g p) (g q) (Or.inl hgp) (Or.inl hq) ⟨g a, hga⟩).elim
    · exact (prodZ3Edge_no_cross (g p) (g q) (Or.inl hgp) (Or.inr hq) ⟨g a, hga⟩).elim
  · intro hgp
    rcases hgq with hq | hq | hq | hq
    · exfalso
      have ha1 : g a ∈ pCN (-e i, 0) := by rw [← hgp]; exact ⟨hga.1, hga.2.1⟩
      rw [pCN_left (isGen_neg_e i)] at ha1
      obtain ⟨v, ⟨hv, _⟩, hva⟩ := ha1
      rw [← hva, hgp, hq] at hga
      rcases hga.2.1 with ⟨_, hvi⟩ | ⟨_, h0⟩
      · rcases hga.2.2 with ⟨_, hvj⟩ | ⟨_, h0⟩
        · exact no_common_gen_opp (natAdj_symm hij) ⟨v, hv, z3Edge_symm hvj,
            by have : v + e i = -(-e i - v) := by abel
               rw [this]; exact isGen_neg hvi⟩
        · exact z3Edge_irrefl 0 h0
      · exact z3Edge_irrefl 0 h0
    · exact hq
    · exact (prodZ3Edge_no_cross (g p) (g q) (Or.inr hgp) (Or.inl hq) ⟨g a, hga⟩).elim
    · exact (prodZ3Edge_no_cross (g p) (g q) (Or.inr hgp) (Or.inr hq) ⟨g a, hga⟩).elim
  · intro hgp
    rcases hgq with hq | hq | hq | hq
    · exact (prodZ3Edge_no_cross (g q) (g p) (Or.inl hq) (Or.inl hgp)
        ⟨g a, hga.1, hga.2.2, hga.2.1⟩).elim
    · exact (prodZ3Edge_no_cross (g q) (g p) (Or.inr hq) (Or.inl hgp)
        ⟨g a, hga.1, hga.2.2, hga.2.1⟩).elim
    · exact hq
    · exfalso
      have ha1 : g a ∈ pCN (0, e i) := by rw [← hgp]; exact ⟨hga.1, hga.2.1⟩
      rw [pCN_right (isGen_e i)] at ha1
      obtain ⟨v, ⟨hv, _⟩, hva⟩ := ha1
      rw [← hva, hgp, hq] at hga
      rcases hga.2.1 with ⟨_, h0⟩ | ⟨_, hvi⟩
      · exact z3Edge_irrefl 0 h0
      · rcases hga.2.2 with ⟨_, h0⟩ | ⟨_, hvj⟩
        · exact z3Edge_irrefl 0 h0
        · exact no_common_gen_opp hij ⟨v, hv, z3Edge_symm hvi,
            by have : v + e j = -(-e j - v) := by abel
               rw [this]; exact isGen_neg hvj⟩
  · intro hgp
    rcases hgq with hq | hq | hq | hq
    · exact (prodZ3Edge_no_cross (g q) (g p) (Or.inl hq) (Or.inr hgp)
        ⟨g a, hga.1, hga.2.2, hga.2.1⟩).elim
    · exact (prodZ3Edge_no_cross (g q) (g p) (Or.inr hq) (Or.inr hgp)
        ⟨g a, hga.1, hga.2.2, hga.2.1⟩).elim
    · exfalso
      have ha1 : g a ∈ pCN (0, -e i) := by rw [← hgp]; exact ⟨hga.1, hga.2.1⟩
      rw [pCN_right (isGen_neg_e i)] at ha1
      obtain ⟨v, ⟨hv, _⟩, hva⟩ := ha1
      rw [← hva, hgp, hq] at hga
      rcases hga.2.1 with ⟨_, h0⟩ | ⟨_, hvi⟩
      · exact z3Edge_irrefl 0 h0
      · rcases hga.2.2 with ⟨_, h0⟩ | ⟨_, hvj⟩
        · exact z3Edge_irrefl 0 h0
        · exact no_common_gen_opp (natAdj_symm hij) ⟨v, hv, z3Edge_symm hvj,
            by have : v + e i = -(-e i - v) := by abel
               rw [this]; exact isGen_neg hvi⟩
    · exact hq

private theorem prodZ3Edge_aut_zero_basis (f : (Z3Vec × Z3Vec) ≃ (Z3Vec × Z3Vec))
    (hf : ∀ p q, prodZ3Edge (f p) (f q) ↔ prodZ3Edge p q) (hf0 : f (0, 0) = (0, 0)) :
    ∃ sw sx sy : Bool, ∀ n : ℕ,
      (f (e n, 0) = if sw then (0, if sx then -e n else e n) else (if sx then -e n else e n, 0)) ∧
      (f (-e n, 0) = if sw then (0, if sx then e n else -e n) else (if sx then e n else -e n, 0)) ∧
      (f (0, e n) = if sw then (if sy then -e n else e n, 0) else (0, if sy then -e n else e n)) ∧
      (f (0, -e n) = if sw then (if sy then e n else -e n, 0) else (0, if sy then e n else -e n))
    := by
  have hf_pCN : ∀ p : Z3Vec × Z3Vec, pCN (f p) = f '' pCN p := by
    intro p
    ext b
    simp only [pCN, mem_ofPred_eq, mem_image]
    constructor
    · intro ⟨h1, h2⟩
      refine ⟨f.symm b, ⟨?_, ?_⟩, f.apply_symm_apply b⟩
      · exact (hf (0, 0) (f.symm b)).mp (by simpa only [hf0, Equiv.apply_symm_apply] using h1)
      · exact (hf p (f.symm b)).mp (by simpa only [Equiv.apply_symm_apply] using h2)
    · rintro ⟨a, ⟨h1, h2⟩, rfl⟩
      exact ⟨by rw [← hf0]; exact (hf (0, 0) a).mpr h1, (hf p a).mpr h2⟩
  have hmem_e : ∀ (n : ℕ) (p : Z3Vec × Z3Vec),
      (p = (e n, 0) ∨ p = (-e n, 0) ∨ p = (0, e n) ∨ p = (0, -e n)) →
      f p = (e n, 0) ∨ f p = (-e n, 0) ∨ f p = (0, e n) ∨ f p = (0, -e n) := by
    intro n p hp
    have h0p : prodZ3Edge (0, 0) p := by
      rw [prodZ3Edge_zero_iff]
      rcases hp with rfl | rfl | rfl | rfl
      · exact Or.inl ⟨rfl, isGen_e n⟩
      · exact Or.inl ⟨rfl, isGen_neg_e n⟩
      · exact Or.inr ⟨rfl, isGen_e n⟩
      · exact Or.inr ⟨rfl, isGen_neg_e n⟩
    have hcard : (pCN p).ncard = 1 + 2 * natDeg n := by
      rcases hp with rfl | rfl | rfl | rfl
      · rw [pCN_ncard_left (isGen_e n), cnSet_ncard_e]
      · rw [pCN_ncard_left (isGen_neg_e n), cnSet_ncard_neg_e]
      · rw [pCN_ncard_right (isGen_e n), cnSet_ncard_e]
      · rw [pCN_ncard_right (isGen_neg_e n), cnSet_ncard_neg_e]
    apply pCN_ncard_eq_implies (by rw [← hf0]; exact (hf (0, 0) p).mpr h0p)
    rw [hf_pCN, Set.ncard_image_of_injective _ f.injective, hcard]
  have hneg_pair : ∀ (n : ℕ) (p q : Z3Vec × Z3Vec),
      (p = (e n, 0) ∧ q = (-e n, 0)) ∨ (p = (0, e n) ∧ q = (0, -e n)) →
      f q = (-(f p).1, -(f p).2) := by
    intro n p q hpq
    have hp_or : p = (e n, 0) ∨ p = (-e n, 0) ∨ p = (0, e n) ∨ p = (0, -e n) := by
      rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp
    have hq_or : q = (e n, 0) ∨ q = (-e n, 0) ∨ q = (0, e n) ∨ q = (0, -e n) := by
      rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp
    have hedge : prodZ3Edge p q := by
      rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · left; refine ⟨rfl, ?_⟩
        unfold z3Edge; rw [sub_neg_eq_add, z3vec_add_self]; exact isGen_neg_e n
      · right; refine ⟨rfl, ?_⟩
        unfold z3Edge; rw [sub_neg_eq_add, z3vec_add_self]; exact isGen_neg_e n
    have hfe : prodZ3Edge (f p) (f q) := (hf p q).mpr hedge
    have hne : f p ≠ f q := fun h ↦ prodZ3Edge_irrefl (f p) (h ▸ hfe)
    have hfp := hmem_e n p hp_or
    have hfq := hmem_e n q hq_or
    have hne0 : e n ≠ 0 := isGen_ne_zero (isGen_e n)
    have hne_neg : -e n ≠ 0 := isGen_ne_zero (isGen_neg_e n)
    rcases hfp with hp1 | hp1 | hp1 | hp1 <;> rcases hfq with hq1 | hq1 | hq1 | hq1
    all_goals rw [hp1, hq1] at hfe hne ⊢
    · exact (hne rfl).elim
    · simp only [neg_zero]
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne0 h.symm
      · exact hne0 h
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne_neg h.symm
      · exact hne0 h
    · simp only [neg_neg, neg_zero]
    · exact (hne rfl).elim
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne0 h.symm
      · exact hne_neg h
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne_neg h.symm
      · exact hne_neg h
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne0 h
      · exact hne0 h.symm
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne0 h
      · exact hne_neg h.symm
    · exact (hne rfl).elim
    · simp only [neg_zero]
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne_neg h
      · exact hne0 h.symm
    · exfalso; rcases hfe with ⟨h, _⟩ | ⟨h, _⟩
      · exact hne_neg h
      · exact hne_neg h.symm
    · simp only [neg_zero, neg_neg]
    · exact (hne rfl).elim
  have hcommonL : ∀ n : ℕ, ∃ a, prodZ3Edge (0, 0) a ∧
      prodZ3Edge (e n, 0) a ∧ prodZ3Edge (e (n + 1), 0) a := fun n ↦ by
    obtain ⟨v, hv, h1, h2⟩ := common_gen_same_sign (natAdj_succ n)
    exact ⟨(v, 0), (prodZ3Edge_zero_iff (v, 0)).mpr (Or.inl ⟨rfl, hv⟩),
      Or.inl ⟨rfl, z3Edge_symm h1⟩, Or.inl ⟨rfl, z3Edge_symm h2⟩⟩
  have hcommonR : ∀ n : ℕ, ∃ a, prodZ3Edge (0, 0) a ∧
      prodZ3Edge (0, e n) a ∧ prodZ3Edge (0, e (n + 1)) a := fun n ↦ by
    obtain ⟨v, hv, h1, h2⟩ := common_gen_same_sign (natAdj_succ n)
    exact ⟨(0, v), (prodZ3Edge_zero_iff (0, v)).mpr (Or.inr ⟨rfl, hv⟩),
      Or.inr ⟨rfl, z3Edge_symm h1⟩, Or.inr ⟨rfl, z3Edge_symm h2⟩⟩
  have hne_e0 : (e 0, (0 : Z3Vec)) ≠ (0, e 0) := fun h ↦
    isGen_ne_zero (isGen_e 0) (congrArg Prod.fst h)
  have hne_ne0 : (-e 0, (0 : Z3Vec)) ≠ (0, e 0) := fun h ↦
    isGen_ne_zero (isGen_neg_e 0) (congrArg Prod.fst h)
  have hfe0L := hmem_e 0 (e 0, 0) (Or.inl rfl)
  have hfe0R := hmem_e 0 (0, e 0) (Or.inr (Or.inr (Or.inl rfl)))
  have hneg0L := hneg_pair 0 (e 0, 0) (-e 0, 0) (Or.inl ⟨rfl, rfl⟩)
  have hinj0 : f (e 0, 0) ≠ f (0, e 0) ∧ f (-e 0, 0) ≠ f (0, e 0) :=
    ⟨fun h ↦ hne_e0 (f.injective h), fun h ↦ hne_ne0 (f.injective h)⟩
  have hpropL : ∀ (m : ℕ),
      (f (e 0, 0) = (e 0, 0) → f (e m, 0) = (e m, 0)) ∧
      (f (e 0, 0) = (-e 0, 0) → f (e m, 0) = (-e m, 0)) ∧
      (f (e 0, 0) = (0, e 0) → f (e m, 0) = (0, e m)) ∧
      (f (e 0, 0) = (0, -e 0) → f (e m, 0) = (0, -e m)) := by
    intro m
    induction m with
    | zero => exact ⟨id, id, id, id⟩
    | succ k ih =>
      have hs := prodZ3Edge_step_axis f hf hf0 k (k + 1) _ _ (hcommonL k)
        (hmem_e (k + 1) _ (Or.inl rfl)) (natAdj_succ k)
      exact ⟨fun h ↦ hs.1 (ih.1 h), fun h ↦ hs.2.1 (ih.2.1 h),
        fun h ↦ hs.2.2.1 (ih.2.2.1 h), fun h ↦ hs.2.2.2 (ih.2.2.2 h)⟩
  have hpropR : ∀ (m : ℕ),
      (f (0, e 0) = (e 0, 0) → f (0, e m) = (e m, 0)) ∧
      (f (0, e 0) = (-e 0, 0) → f (0, e m) = (-e m, 0)) ∧
      (f (0, e 0) = (0, e 0) → f (0, e m) = (0, e m)) ∧
      (f (0, e 0) = (0, -e 0) → f (0, e m) = (0, -e m)) := by
    intro m
    induction m with
    | zero => exact ⟨id, id, id, id⟩
    | succ k ih =>
      have hs := prodZ3Edge_step_axis f hf hf0 k (k + 1) _ _ (hcommonR k)
        (hmem_e (k + 1) _ (Or.inr (Or.inr (Or.inl rfl)))) (natAdj_succ k)
      exact ⟨fun h ↦ hs.1 (ih.1 h), fun h ↦ hs.2.1 (ih.2.1 h),
        fun h ↦ hs.2.2.1 (ih.2.2.1 h), fun h ↦ hs.2.2.2 (ih.2.2.2 h)⟩
  rcases hfe0L with hL | hL | hL | hL <;> rcases hfe0R with hR | hR | hR | hR
  · exact (hinj0.1 (hL.trans hR.symm)).elim
  · rw [hL] at hneg0L; exact (hinj0.2 (by simpa only [hR, neg_zero] using hneg0L)).elim
  · refine ⟨false, false, false, fun n ↦ ?_⟩
    have hLn := (hpropL n).1 hL; have hRn := (hpropR n).2.2.1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · refine ⟨false, false, true, fun n ↦ ?_⟩
    have hLn := (hpropL n).1 hL; have hRn := (hpropR n).2.2.2 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · rw [hL] at hneg0L; exact (hinj0.2 (by simpa only [hR, neg_neg, neg_zero] using hneg0L)).elim
  · exact (hinj0.1 (hL.trans hR.symm)).elim
  · refine ⟨false, true, false, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.1 hL; have hRn := (hpropR n).2.2.1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · refine ⟨false, true, true, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.1 hL; have hRn := (hpropR n).2.2.2 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · refine ⟨true, false, false, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.2.1 hL; have hRn := (hpropR n).1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · refine ⟨true, false, true, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.2.1 hL; have hRn := (hpropR n).2.1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · exact (hinj0.1 (hL.trans hR.symm)).elim
  · rw [hL] at hneg0L; exact (hinj0.2 (by simpa only [hR, neg_zero] using hneg0L)).elim
  · refine ⟨true, true, false, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.2.2 hL; have hRn := (hpropR n).1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · refine ⟨true, true, true, fun n ↦ ?_⟩
    have hLn := (hpropL n).2.2.2 hL; have hRn := (hpropR n).2.1 hR
    have hLn' := hneg_pair n (e n, 0) (-e n, 0) (Or.inl ⟨rfl, rfl⟩)
    have hRn' := hneg_pair n (0, e n) (0, -e n) (Or.inr ⟨rfl, rfl⟩)
    exact ⟨by simpa using hLn, by simpa [hLn] using hLn',
      by simpa using hRn, by simpa [hRn] using hRn'⟩
  · rw [hL] at hneg0L; exact (hinj0.2 (by simpa only [hR, neg_zero, neg_neg] using hneg0L)).elim
  · exact (hinj0.1 (hL.trans hR.symm)).elim

private theorem prodZ3Edge_aut_local (f : (Z3Vec × Z3Vec) ≃ (Z3Vec × Z3Vec))
    (hf : ∀ p q, prodZ3Edge (f p) (f q) ↔ prodZ3Edge p q) (p : Z3Vec × Z3Vec) :
    ∃ sw sx sy : Bool, ∀ n : ℕ,
      f (p.1 + e n, p.2) =
        f p + (if sw then (0, if sx then -e n else e n) else (if sx then -e n else e n, 0)) ∧
      f (p.1 - e n, p.2) =
        f p + (if sw then (0, if sx then e n else -e n) else (if sx then e n else -e n, 0)) ∧
      f (p.1, p.2 + e n) =
        f p + (if sw then (if sy then -e n else e n, 0) else (0, if sy then -e n else e n)) ∧
      f (p.1, p.2 - e n) =
        f p + (if sw then (if sy then e n else -e n, 0) else (0, if sy then e n else -e n)) := by
  let fp : (Z3Vec × Z3Vec) ≃ (Z3Vec × Z3Vec) :=
    { toFun := fun q ↦ f (q + p) - f p
      invFun := fun q ↦ f.symm (q + f p) - p
      left_inv := fun q ↦ by simp only [sub_add_cancel, Equiv.symm_apply_apply,
          add_sub_cancel_right]
      right_inv := fun q ↦ by simp }
  have hfp : ∀ a b, prodZ3Edge (fp a) (fp b) ↔ prodZ3Edge a b := by
    intro a b
    have hsub1 : (fp a).1 - (fp b).1 = (f (a + p)).1 - (f (b + p)).1 := by
      change ((f (a + p)).1 - (f p).1) - ((f (b + p)).1 - (f p).1) = _; abel
    have hsub2 : (fp a).2 - (fp b).2 = (f (a + p)).2 - (f (b + p)).2 := by
      change ((f (a + p)).2 - (f p).2) - ((f (b + p)).2 - (f p).2) = _; abel
    have heq1 : (fp a).1 = (fp b).1 ↔ (f (a + p)).1 = (f (b + p)).1 :=
      sub_left_inj
    have heq2 : (fp a).2 = (fp b).2 ↔ (f (a + p)).2 = (f (b + p)).2 :=
      sub_left_inj
    have ha1 : (a + p).1 - (b + p).1 = a.1 - b.1 := by
      change (a.1 + p.1) - (b.1 + p.1) = _; abel
    have ha2 : (a + p).2 - (b + p).2 = a.2 - b.2 := by
      change (a.2 + p.2) - (b.2 + p.2) = _; abel
    have hae1 : (a + p).1 = (b + p).1 ↔ a.1 = b.1 := add_left_inj p.1
    have hae2 : (a + p).2 = (b + p).2 ↔ a.2 = b.2 := add_left_inj p.2
    have hleft : prodZ3Edge (fp a) (fp b) ↔ prodZ3Edge (f (a + p)) (f (b + p)) := by
      unfold prodZ3Edge z3Edge; rw [hsub1, hsub2, heq1, heq2]
    have hright : prodZ3Edge (a + p) (b + p) ↔ prodZ3Edge a b := by
      unfold prodZ3Edge z3Edge; rw [ha1, ha2, hae1, hae2]
    exact hleft.trans ((hf (a + p) (b + p)).trans hright)
  have hfp0 : fp (0, 0) = (0, 0) := by
    change f ((0, 0) + p) - f p = (0, 0)
    have hz : ((0 : Z3Vec), (0 : Z3Vec)) + p = p := Prod.ext (zero_add _) (zero_add _)
    rw [hz, sub_self]
    rfl
  obtain ⟨sw, sx, sy, hbas⟩ := prodZ3Edge_aut_zero_basis fp hfp hfp0
  refine ⟨sw, sx, sy, fun n ↦ ?_⟩
  obtain ⟨h1, h2, h3, h4⟩ := hbas n
  refine ⟨?_, ?_, ?_, ?_⟩
  · have h1' : f (p.1 + e n, p.2) - f p =
        (if sw then (0, if sx then -e n else e n) else (if sx then -e n else e n, 0)) := by
      have hsum : (e n, (0 : Z3Vec)) + p = (p.1 + e n, p.2) :=
        Prod.ext (add_comm _ _) (zero_add _)
      simpa [fp, hsum] using h1
    have h' := congrArg (· + f p) h1'
    simpa only [add_comm, add_sub_cancel] using h'
  · have h2' : f (p.1 - e n, p.2) - f p =
        (if sw then (0, if sx then e n else -e n) else (if sx then e n else -e n, 0)) := by
      have hsub : (-e n, (0 : Z3Vec)) + p = (p.1 - e n, p.2) :=
        Prod.ext (by change -e n + p.1 = p.1 - e n; abel) (zero_add _)
      simpa [fp, hsub] using h2
    have h' := congrArg (· + f p) h2'
    simpa only [add_comm, add_sub_cancel] using h'
  · have h3' : f (p.1, p.2 + e n) - f p =
        (if sw then (if sy then -e n else e n, 0) else (0, if sy then -e n else e n)) := by
      have hsum : ((0 : Z3Vec), e n) + p = (p.1, p.2 + e n) :=
        Prod.ext (zero_add _) (add_comm _ _)
      simpa [fp, hsum] using h3
    have h' := congrArg (· + f p) h3'
    simpa only [add_comm, add_sub_cancel] using h'
  · have h4' : f (p.1, p.2 - e n) - f p =
        (if sw then (if sy then e n else -e n, 0) else (0, if sy then e n else -e n)) := by
      have hsub : ((0 : Z3Vec), -e n) + p = (p.1, p.2 - e n) :=
        Prod.ext (zero_add _) (by change -e n + p.2 = p.2 - e n; abel)
      simpa [fp, hsub] using h4
    have h' := congrArg (· + f p) h4'
    simpa only [add_comm, add_sub_cancel] using h'

private theorem prodZ3Edge_aut_zero (f : (Z3Vec × Z3Vec) ≃ (Z3Vec × Z3Vec))
    (hf : ∀ p q, prodZ3Edge (f p) (f q) ↔ prodZ3Edge p q) (hf0 : f (0, 0) = (0, 0)) :
    ∃ sw sx sy : Bool, ∀ p : Z3Vec × Z3Vec,
      f p = if sw then (if sy then -p.2 else p.2, if sx then -p.1 else p.1)
            else (if sx then -p.1 else p.1, if sy then -p.2 else p.2) := by
  choose sw sx sy hstep using prodZ3Edge_aut_local f hf
  have hstepX : ∀ (p : Z3Vec × Z3Vec) (n : ℕ),
      sw (p.1 + e n, p.2) = sw p ∧ sx (p.1 + e n, p.2) = sx p := by
    intro p n
    have h1 := (hstep p n).1
    have h2 := (hstep (p.1 + e n, p.2) n).1
    have h3 := (hstep p n).2.1
    have hsum : p.1 + e n + e n = p.1 - e n := by
      rw [add_assoc, z3vec_add_self, sub_eq_add_neg]
    rw [hsum, h3, h1] at h2
    have hd : ∀ (a b c : Z3Vec × Z3Vec), a + b = a + c → b = c := fun a b c ↦ add_left_cancel
    rw [add_assoc] at h2
    have h2' := hd _ _ _ h2
    have hv1 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.1 n) h2'
    have hv2 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.2 n) h2'
    cases hsw1 : sw p <;> cases hsw2 : sw (p.1 + e n, p.2) <;>
      cases hsx1 : sx p <;> cases hsx2 : sx (p.1 + e n, p.2)
    all_goals rw [hsw1, hsw2, hsx1, hsx2] at hv1 hv2
    all_goals simp only [Bool.false_eq_true, ↓reduceIte, Prod.fst_add, Prod.snd_add,
      Finsupp.coe_add, Finsupp.coe_neg, Finsupp.coe_zero, Pi.add_apply, Pi.neg_apply,
      Pi.zero_apply, e_apply_self, add_zero, zero_add] at hv1 hv2
    all_goals first | exact ⟨rfl, rfl⟩ | (exfalso; revert hv1 hv2; decide)
  have hstepY : ∀ (p : Z3Vec × Z3Vec) (n : ℕ),
      sw (p.1, p.2 + e n) = sw p ∧ sy (p.1, p.2 + e n) = sy p := by
    intro p n
    have h1 := (hstep p n).2.2.1
    have h2 := (hstep (p.1, p.2 + e n) n).2.2.1
    have h3 := (hstep p n).2.2.2
    have hsum : p.2 + e n + e n = p.2 - e n := by
      rw [add_assoc, z3vec_add_self, sub_eq_add_neg]
    rw [hsum, h3, h1] at h2
    rw [add_assoc] at h2
    have h2' := add_left_cancel h2
    have hv1 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.1 n) h2'
    have hv2 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.2 n) h2'
    cases hsw1 : sw p <;> cases hsw2 : sw (p.1, p.2 + e n) <;>
      cases hsy1 : sy p <;> cases hsy2 : sy (p.1, p.2 + e n)
    all_goals rw [hsw1, hsw2, hsy1, hsy2] at hv1 hv2
    all_goals simp only [Bool.false_eq_true, ↓reduceIte, Prod.fst_add, Prod.snd_add,
      Finsupp.coe_add, Finsupp.coe_neg, Finsupp.coe_zero, Pi.add_apply, Pi.neg_apply,
      Pi.zero_apply, e_apply_self, add_zero, zero_add] at hv1 hv2
    all_goals first | exact ⟨rfl, rfl⟩ | (exfalso; revert hv1 hv2; decide)
  have hcross : ∀ (p : Z3Vec × Z3Vec) (n : ℕ),
      sy (p.1 + e n, p.2) = sy p ∧ sx (p.1, p.2 + e n) = sx p := by
    intro p n
    have h1 := (hstep p n).1
    have h2 := (hstep (p.1 + e n, p.2) n).2.2.1
    have h3 := (hstep p n).2.2.1
    have h4 := (hstep (p.1, p.2 + e n) n).1
    rw [h1] at h2; rw [h3] at h4
    have heq := h2.symm.trans h4
    rw [add_assoc, add_assoc] at heq
    have heq' := add_left_cancel heq
    have hswX := (hstepX p n).1
    have hswY := (hstepY p n).1
    rw [hswX, hswY] at heq'
    have hv1 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.1 n) heq'
    have hv2 := congrArg (fun v : Z3Vec × Z3Vec ↦ v.2 n) heq'
    cases hsw : sw p <;> cases hsx1 : sx p <;> cases hsx2 : sx (p.1, p.2 + e n) <;>
      cases hsy1 : sy p <;> cases hsy2 : sy (p.1 + e n, p.2)
    all_goals rw [hsw, hsx1, hsx2, hsy1, hsy2] at hv1 hv2
    all_goals simp only [Bool.false_eq_true, ↓reduceIte, Prod.fst_add, Prod.snd_add,
      Finsupp.coe_neg, Pi.neg_apply, e_apply_self, add_zero, zero_add] at hv1 hv2
    all_goals first | exact ⟨rfl, rfl⟩ | (exfalso; revert hv1 hv2; decide)
  have hconstX : ∀ (x y : Z3Vec),
      sw (x, y) = sw (0, y) ∧ sx (x, y) = sx (0, y) ∧ sy (x, y) = sy (0, y) := by
    intro x y
    induction x using Finsupp.induction with
    | zero => exact ⟨rfl, rfl, rfl⟩
    | single_add n a g _ _ ih =>
      rcases z3_cases a with rfl | rfl | rfl
      · simpa only [Finsupp.single_zero, zero_add] using ih
      · rw [add_comm]
        exact ⟨(hstepX (g, y) n).1.trans ih.1, (hstepX (g, y) n).2.trans ih.2.1,
          (hcross (g, y) n).1.trans ih.2.2⟩
      · have heq : Finsupp.single n (-1 : ZMod 3) + g = (g + e n) + e n := by
          rw [add_assoc, z3vec_add_self, add_comm]; simp only [Finsupp.single_neg, e]
        rw [heq]
        exact ⟨(hstepX (g + e n, y) n).1.trans ((hstepX (g, y) n).1.trans ih.1),
          (hstepX (g + e n, y) n).2.trans ((hstepX (g, y) n).2.trans ih.2.1),
          (hcross (g + e n, y) n).1.trans ((hcross (g, y) n).1.trans ih.2.2)⟩
  have hconstY : ∀ y : Z3Vec,
      sw (0, y) = sw (0, 0) ∧ sx (0, y) = sx (0, 0) ∧ sy (0, y) = sy (0, 0) := by
    intro y
    induction y using Finsupp.induction with
    | zero => exact ⟨rfl, rfl, rfl⟩
    | single_add n a g _ _ ih =>
      rcases z3_cases a with rfl | rfl | rfl
      · simpa only [Finsupp.single_zero, zero_add] using ih
      · rw [add_comm]
        exact ⟨(hstepY (0, g) n).1.trans ih.1, (hcross (0, g) n).2.trans ih.2.1,
          (hstepY (0, g) n).2.trans ih.2.2⟩
      · have heq : Finsupp.single n (-1 : ZMod 3) + g = (g + e n) + e n := by
          rw [add_assoc, z3vec_add_self, add_comm]; simp only [Finsupp.single_neg, e]
        rw [heq]
        exact ⟨(hstepY (0, g + e n) n).1.trans ((hstepY (0, g) n).1.trans ih.1),
          (hcross (0, g + e n) n).2.trans ((hcross (0, g) n).2.trans ih.2.1),
          (hstepY (0, g + e n) n).2.trans ((hstepY (0, g) n).2.trans ih.2.2)⟩
  have hconst : ∀ p : Z3Vec × Z3Vec,
      sw p = sw (0, 0) ∧ sx p = sx (0, 0) ∧ sy p = sy (0, 0) := fun ⟨x, y⟩ ↦
    ⟨(hconstX x y).1.trans (hconstY y).1, (hconstX x y).2.1.trans (hconstY y).2.1,
      (hconstX x y).2.2.trans (hconstY y).2.2⟩
  refine ⟨sw (0, 0), sx (0, 0), sy (0, 0), fun ⟨x, y⟩ ↦ ?_⟩
  have hf_zero_y : ∀ y : Z3Vec, f (0, y) =
      if sw (0, 0) then (if sy (0, 0) then -y else y, 0)
      else (0, if sy (0, 0) then -y else y) := by
    intro y
    induction y using Finsupp.induction with
    | zero => cases sw (0, 0) <;> cases sy (0, 0) <;> simp [hf0]
    | single_add n a g _ _ ih =>
      rcases z3_cases a with rfl | rfl | rfl
      · simpa only [Finsupp.single_zero, zero_add] using ih
      · rw [add_comm]
        have hs := (hstep (0, g) n).2.2.1
        rw [(hconst (0, g)).1, (hconst (0, g)).2.2, ih] at hs
        change f (0, g + e n) = _
        rw [hs]
        cases sw (0, 0) <;> cases sy (0, 0) <;> ext <;> simp [e] <;> abel
      · have hs := (hstep (0, g) n).2.2.2
        rw [(hconst (0, g)).1, (hconst (0, g)).2.2, ih] at hs
        have heq : Finsupp.single n (-1 : ZMod 3) + g = g - e n := by
          rw [sub_eq_add_neg, add_comm]; simp only [Finsupp.single_neg, e]
        rw [heq, hs]
        cases sw (0, 0) <;> cases sy (0, 0) <;> ext <;> simp [e] <;> abel
  induction x using Finsupp.induction with
  | zero =>
    rw [hf_zero_y y]
    cases sw (0, 0) <;> cases sx (0, 0) <;> cases sy (0, 0) <;> simp
  | single_add n a g _ _ ih =>
    rcases z3_cases a with rfl | rfl | rfl
    · simpa only [Finsupp.single_zero, zero_add] using ih
    · rw [add_comm]
      have hs := (hstep (g, y) n).1
      rw [(hconst (g, y)).1, (hconst (g, y)).2.1, ih] at hs
      change f (g + e n, y) = _
      rw [hs]
      cases sw (0, 0) <;> cases sx (0, 0) <;> cases sy (0, 0) <;> ext <;> simp [e] <;> abel
    · have hs := (hstep (g, y) n).2.1
      rw [(hconst (g, y)).1, (hconst (g, y)).2.1, ih] at hs
      have heq : Finsupp.single n (-1 : ZMod 3) + g = g - e n := by
        rw [sub_eq_add_neg, add_comm]; simp only [Finsupp.single_neg, e]
      rw [heq, hs]
      cases sw (0, 0) <;> cases sx (0, 0) <;> cases sy (0, 0) <;> ext <;> simp [e] <;> abel

private theorem ad3_far_point (D : Finset (Z3Vec × Z3Vec)) (T : Finset AD3) :
    let N : ℕ := max (D.sup (fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2)))
      (T.sup (fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift))) + 1
    let w : Z3Vec × Z3Vec := (block3 N, block3 (N + 3))
    (∀ t ∈ T, t • w ∉ D) ∧
    (∀ t ∈ T, ∀ d ∈ D, ¬prodZ3Edge (t • w) d) ∧
    (∀ t₁ ∈ T, ∀ t₂ ∈ T, t₁ ≠ t₂ → t₁ • w ≠ t₂ • w) ∧
    (∀ t₁ ∈ T, ∀ t₂ ∈ T, prodZ3Edge (t₁ • w) (t₂ • w) →
      ∀ p : Z3Vec × Z3Vec, prodZ3Edge (t₁ • p) (t₂ • p)) := by
  intro N w
  have hD1 : ∀ d ∈ D, ∀ k ≥ N, d.1 k = 0 := fun d hd k hk ↦
    apply_eq_zero_of_ge_bound (le_trans (le_max_left _ _)
      (le_trans (Finset.le_sup (f := fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2)) hd)
        (by omega)))
  have hD2 : ∀ d ∈ D, ∀ k ≥ N, d.2 k = 0 := fun d hd k hk ↦
    apply_eq_zero_of_ge_bound (le_trans (le_max_right _ _)
      (le_trans (Finset.le_sup (f := fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2)) hd)
        (by omega)))
  have hT1 : ∀ t ∈ T, ∀ k ≥ N, t.dx k = 0 := fun t ht k hk ↦
    apply_eq_zero_of_ge_bound (le_trans (le_max_left _ _)
      (le_trans (Finset.le_sup (f := fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift)) ht)
        (by omega)))
  have hT2 : ∀ t ∈ T, ∀ k ≥ N, t.dy.shift k = 0 := fun t ht k hk ↦
    apply_eq_zero_of_ge_bound (le_trans (le_max_right _ _)
      (le_trans (Finset.le_sup (f := fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift)) ht)
        (by omega)))
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro t ht hm
    have hv := hD1 _ hm N (by omega)
    simp only [AD3.smul_def, Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add,
        one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hT1 t ht N (by omega),
        add_zero, w] at hv
  · intro t ht d hd he
    rcases he with ⟨hy, _⟩ | ⟨hx, _⟩
    · have hv := congrArg (fun v : Z3Vec ↦ v (N + 3)) hy
      cases t with | mk dx dy =>
      cases dy with | mk s a =>
      cases s <;>
        simp [w, AD3.smul_def, D3.smul_def, block3_apply,
          hT2 _ ht (N + 3) (by omega), hD2 d hd (N + 3) (by omega)] at hv
    · have hv := congrArg (fun v : Z3Vec ↦ v N) hx
      simp only [AD3.smul_def, Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, hT1 t ht N (by omega),
          add_zero, hD1 d hd N (by omega), w] at hv
  · intro t₁ ht₁ t₂ ht₂ hne heq
    cases t₁ with | mk dx₁ dy₁ =>
    cases t₂ with | mk dx₂ dy₂ =>
    cases dy₁ with | mk s₁ a₁ =>
    cases dy₂ with | mk s₂ a₂ =>
    have hx := congrArg Prod.fst heq
    have hy := congrArg Prod.snd heq
    simp only [w, AD3.smul_def] at hx hy
    have hdx : dx₁ = dx₂ := add_left_cancel hx
    cases s₁ <;> cases s₂
    · simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte] at hy
      have ha : a₁ = a₂ := add_left_cancel hy
      exact hne (by subst hdx ha; rfl)
    · have hv := congrArg (fun v : Z3Vec ↦ v (N + 3)) hy
      simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg,
        Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
        hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega), add_zero] at hv
      exact z3_one_ne_neg_one hv
    · have hv := congrArg (fun v : Z3Vec ↦ v (N + 3)) hy
      simp only [D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add, Finsupp.coe_neg,
        Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
        hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega), add_zero] at hv
      exact z3_one_ne_neg_one hv.symm
    · simp only [D3.smul_def, ↓reduceIte] at hy
      have ha : a₁ = a₂ := add_left_cancel hy
      exact hne (by subst hdx ha; rfl)
  · intro t₁ ht₁ t₂ ht₂ he p
    cases t₁ with | mk dx₁ dy₁ =>
    cases t₂ with | mk dx₂ dy₂ =>
    cases dy₁ with | mk s₁ a₁ =>
    cases dy₂ with | mk s₂ a₂ =>
    cases s₁ <;> cases s₂
    · rcases he with ⟨hy, hx⟩ | ⟨hx, hy⟩
      · simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte] at hy hx
        have ha : a₁ = a₂ := add_left_cancel hy
        have hdiff : block3 N + dx₁ - (block3 N + dx₂) = p.1 + dx₁ - (p.1 + dx₂) := by abel
        left; refine ⟨?_, ?_⟩
        · simp only [ha, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte]
        · unfold z3Edge at hx ⊢; simp only [AD3.smul_def]; rwa [← hdiff]
      · simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte] at hy hx
        have hdx : dx₁ = dx₂ := add_left_cancel hx
        have hdiff : block3 (N + 3) + a₁ - (block3 (N + 3) + a₂) = p.2 + a₁ - (p.2 + a₂) := by abel
        right; refine ⟨?_, ?_⟩
        · simp only [hdx, AD3.smul_def]
        · unfold z3Edge at hy ⊢; simp only [AD3.smul_def, D3.smul_def, Bool.false_eq_true,
            ↓reduceIte]; rwa [← hdiff]
    · exfalso
      rcases he with ⟨hy, _⟩ | ⟨_, hy⟩
      · have hv := congrArg (fun v : Z3Vec ↦ v (N + 3)) hy
        simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add,
          Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
          hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega), add_zero] at hv
        exact z3_one_ne_neg_one hv
      · have h1 : (AD3.mk dx₁ (D3.mk false a₁) • w).2 - (AD3.mk dx₂ (D3.mk true a₂) • w).2 =
            -block3 (N + 3) + (a₁ - a₂) := by
          simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte]
          calc block3 (N + 3) + a₁ - (-block3 (N + 3) + a₂)
              = (block3 (N + 3) + block3 (N + 3)) + (a₁ - a₂) := by abel
            _ = -block3 (N + 3) + (a₁ - a₂) := by rw [z3vec_add_self]
        unfold z3Edge at hy; rw [h1] at hy
        exact not_isGen_of_three_nz (a := N + 3) (b := N + 4) (c := N + 5)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega)])
          (by simp [block3_apply, hT2 _ ht₁ (N + 4) (by omega), hT2 _ ht₂ (N + 4) (by omega)])
          (by simp [block3_apply, hT2 _ ht₁ (N + 5) (by omega), hT2 _ ht₂ (N + 5) (by omega)]) hy
    · exfalso
      rcases he with ⟨hy, _⟩ | ⟨_, hy⟩
      · have hv := congrArg (fun v : Z3Vec ↦ v (N + 3)) hy
        simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte, Finsupp.coe_add,
          Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply, block3_apply, true_or,
          hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega), add_zero] at hv
        exact z3_one_ne_neg_one hv.symm
      · have h1 : (AD3.mk dx₁ (D3.mk true a₁) • w).2 - (AD3.mk dx₂ (D3.mk false a₂) • w).2 =
            block3 (N + 3) + (a₁ - a₂) := by
          simp only [w, AD3.smul_def, D3.smul_def, Bool.false_eq_true, ↓reduceIte]
          calc -block3 (N + 3) + a₁ - (block3 (N + 3) + a₂)
              = -(block3 (N + 3) + block3 (N + 3)) + (a₁ - a₂) := by abel
            _ = block3 (N + 3) + (a₁ - a₂) := by rw [z3vec_add_self, neg_neg]
        unfold z3Edge at hy; rw [h1] at hy
        exact not_isGen_of_three_nz (a := N + 3) (b := N + 4) (c := N + 5)
          (by omega) (by omega) (by omega)
          (by simp [block3_apply, hT2 _ ht₁ (N + 3) (by omega), hT2 _ ht₂ (N + 3) (by omega)])
          (by simp [block3_apply, hT2 _ ht₁ (N + 4) (by omega), hT2 _ ht₂ (N + 4) (by omega)])
          (by simp [block3_apply, hT2 _ ht₁ (N + 5) (by omega), hT2 _ ht₂ (N + 5) (by omega)]) hy
    · rcases he with ⟨hy, hx⟩ | ⟨hx, hy⟩
      · simp only [w, AD3.smul_def, D3.smul_def, ↓reduceIte] at hy hx
        have ha : a₁ = a₂ := add_left_cancel hy
        have hdiff : block3 N + dx₁ - (block3 N + dx₂) = p.1 + dx₁ - (p.1 + dx₂) := by abel
        left; refine ⟨?_, ?_⟩
        · simp only [ha, AD3.smul_def, D3.smul_def, ↓reduceIte]
        · unfold z3Edge at hx ⊢; simp only [AD3.smul_def]; rwa [← hdiff]
      · simp only [w, AD3.smul_def, D3.smul_def, ↓reduceIte] at hy hx
        have hdx : dx₁ = dx₂ := add_left_cancel hx
        have hdiff : -block3 (N + 3) + a₁ - (-block3 (N + 3) + a₂) = -p.2 + a₁ - (-p.2 + a₂) := by
          abel
        right; refine ⟨?_, ?_⟩
        · simp only [hdx, AD3.smul_def]
        · unfold z3Edge at hy ⊢; simp only [AD3.smul_def, D3.smul_def, ↓reduceIte]; rwa [← hdiff]

private theorem ad3_discont_step (D : Finset (Z3Vec × Z3Vec)) :
    ∃ a b : AD3,
      (∀ t : AD3, t * a = a * t ∨ t * a = a⁻¹ * t) ∧
      (∀ t : AD3, t * b = b * t ∨ t * b = b⁻¹ * t) ∧
      (∀ d ∈ D, a • d ∉ D ∧ a⁻¹ • d ∉ D ∧ b • d ∉ D ∧ b⁻¹ • d ∉ D) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        a • d₁ ≠ a⁻¹ • d₂ ∧ a • d₁ ≠ b • d₂ ∧ a • d₁ ≠ b⁻¹ • d₂ ∧
        a⁻¹ • d₁ ≠ b • d₂ ∧ a⁻¹ • d₁ ≠ b⁻¹ • d₂ ∧ b • d₁ ≠ b⁻¹ • d₂) ∧
      (∀ d ∈ D,
        (a * b) • (0, 0) ≠ d ∧ (a * b) • (0, 0) ≠ a • d ∧ (a * b) • (0, 0) ≠ a⁻¹ • d ∧
        (a * b) • (0, 0) ≠ b • d ∧ (a * b) • (0, 0) ≠ b⁻¹ • d) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        ¬prodZ3Edge (a • d₁) d₂ ∧ ¬prodZ3Edge (a⁻¹ • d₁) d₂ ∧
        ¬prodZ3Edge (b • d₁) d₂ ∧ ¬prodZ3Edge (b⁻¹ • d₁) d₂ ∧
        ¬prodZ3Edge (a • d₁) (a⁻¹ • d₂) ∧ ¬prodZ3Edge (a • d₁) (b • d₂) ∧
        ¬prodZ3Edge (a • d₁) (b⁻¹ • d₂) ∧ ¬prodZ3Edge (a⁻¹ • d₁) (b • d₂) ∧
        ¬prodZ3Edge (a⁻¹ • d₁) (b⁻¹ • d₂) ∧ ¬prodZ3Edge (b • d₁) (b⁻¹ • d₂)) ∧
      (∀ d ∈ D,
        ¬prodZ3Edge ((a * b) • (0, 0)) d ∧ ¬prodZ3Edge ((a * b) • (0, 0)) (a • d) ∧
        ¬prodZ3Edge ((a * b) • (0, 0)) (a⁻¹ • d) ∧ ¬prodZ3Edge ((a * b) • (0, 0)) (b • d) ∧
        ¬prodZ3Edge ((a * b) • (0, 0)) (b⁻¹ • d)) := by
  let N : ℕ := D.sup (fun p : Z3Vec × Z3Vec ↦ vecBound p.1) + 1
  let u : Z3Vec := block3 N
  let v : Z3Vec := block3 (N + 3)
  have hD1 : ∀ d ∈ D, ∀ k ≥ N, d.1 k = 0 := fun d hd k hk ↦
    apply_eq_zero_of_ge_bound
      (le_trans (Finset.le_sup (f := fun p : Z3Vec × Z3Vec ↦ vecBound p.1) hd) (by omega))
  have hv_on_u : ∀ k ≥ N, k < N + 3 → v k = 0 := fun k h1 h2 ↦ by
    simp only [block3_apply, ite_eq_right_iff, one_ne_zero, imp_false, not_or, v]; omega
  have hu_on_v : ∀ k ≥ N + 3, k < N + 6 → u k = 0 := fun k h1 h2 ↦ by
    simp only [block3_apply, ite_eq_right_iff, one_ne_zero, imp_false, not_or, u]; omega
  have hno_edge : ∀ p q : Z3Vec × Z3Vec,
      (∃ a b c : ℕ, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
        (p.1 - q.1) a ≠ 0 ∧ (p.1 - q.1) b ≠ 0 ∧ (p.1 - q.1) c ≠ 0) →
      ¬prodZ3Edge p q := by
    intro p q ⟨a, b, c, hab, hac, hbc, ha, hb, hc⟩ he
    rcases he with ⟨_, h1⟩ | ⟨h1, _⟩
    · exact not_isGen_of_three_nz hab hac hbc ha hb hc h1
    · rw [h1, sub_self] at ha; exact ha rfl
  refine ⟨AD3.transX u, AD3.transX v,
    fun t ↦ Or.inl (AD3.transX_comm t u), fun t ↦ Or.inl (AD3.transX_comm t v),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro d hd
    rw [AD3.transX_inv, AD3.transX_inv, AD3.transX_smul, AD3.transX_smul,
      AD3.transX_smul, AD3.transX_smul]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hm; have hv := hD1 _ hm N (by omega)
      simp [u, block3_apply, hD1 d hd N (by omega)] at hv
    · intro hm; have hv := hD1 _ hm N (by omega)
      simp [u, block3_apply, hD1 d hd N (by omega)] at hv
    · intro hm; have hv := hD1 _ hm (N + 3) (by omega)
      simp [v, block3_apply, hD1 d hd (N + 3) (by omega)] at hv
    · intro hm; have hv := hD1 _ hm (N + 3) (by omega)
      simp [v, block3_apply, hD1 d hd (N + 3) (by omega)] at hv
  · intro d₁ hd₁ d₂ hd₂
    simp only [AD3.transX_inv, AD3.transX_smul]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        u, block3_apply, true_or, ↓reduceIte, hD1 d₁ hd₁ N (by omega),
        hD1 d₂ hd₂ N (by omega), zero_add] at hv
      exact z3_one_ne_neg_one hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD1 d₁ hd₁ N (by omega), hD1 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD1 d₁ hd₁ N (by omega), hD1 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD1 d₁ hd₁ N (by omega), hD1 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp [u, block3_apply, hv_on_u N (by omega) (by omega),
        hD1 d₁ hd₁ N (by omega), hD1 d₂ hd₂ N (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 (N + 3)) h
      simp only [Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        v, block3_apply, true_or, ↓reduceIte, hD1 d₁ hd₁ (N + 3) (by omega),
        hD1 d₂ hd₂ (N + 3) (by omega), zero_add] at hv
      exact z3_one_ne_neg_one hv
  · intro d hd
    simp only [AD3.transX_mul, AD3.transX_inv, AD3.transX_smul]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp only [zero_add, Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
          hv_on_u N (by omega) (by omega), add_zero, hD1 d hd N (by omega), u] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 (N + 3)) h
      simp [v, block3_apply, hu_on_v (N + 3) (by omega) (by omega),
        hD1 d hd (N + 3) (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 (N + 3)) h
      simp [v, block3_apply, hu_on_v (N + 3) (by omega) (by omega),
        hD1 d hd (N + 3) (by omega)] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp only [zero_add, Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
          hv_on_u N (by omega) (by omega), add_zero, hD1 d hd N (by omega), u] at hv
    · intro h; have hv := congrArg (fun p : Z3Vec × Z3Vec ↦ p.1 N) h
      simp only [zero_add, Finsupp.coe_add, Pi.add_apply, block3_apply, Nat.left_eq_add,
          one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
          hv_on_u N (by omega) (by omega), add_zero, Finsupp.coe_neg, hD1 d hd N (by omega),
          Pi.neg_apply, neg_zero, u] at hv
  · intro d₁ hd₁ d₂ hd₂
    simp only [AD3.transX_inv, AD3.transX_smul]
    have hbu : ∀ (c : ZMod 3), c ≠ 0 →
        ∀ p q : Z3Vec × Z3Vec, (∀ k ≥ N, k < N + 3 → (p.1 - q.1) k = c) → ¬prodZ3Edge p q :=
      fun c hc p q hpq ↦ hno_edge p q ⟨N, N + 1, N + 2, by omega, by omega, by omega,
        by rw [hpq N (by omega) (by omega)]; exact hc,
        by rw [hpq (N + 1) (by omega) (by omega)]; exact hc,
        by rw [hpq (N + 2) (by omega) (by omega)]; exact hc⟩
    have hbv : ∀ (c : ZMod 3), c ≠ 0 →
        ∀ p q : Z3Vec × Z3Vec, (∀ k ≥ N + 3, k < N + 6 → (p.1 - q.1) k = c) → ¬prodZ3Edge p q :=
      fun c hc p q hpq ↦ hno_edge p q ⟨N + 3, N + 4, N + 5, by omega, by omega, by omega,
        by rw [hpq (N + 3) (by omega) (by omega)]; exact hc,
        by rw [hpq (N + 4) (by omega) (by omega)]; exact hc,
        by rw [hpq (N + 5) (by omega) (by omega)]; exact hc⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact hbu 1 z3_one_ne_zero _ _ fun k h1 h2 ↦ by
        simp [u, block3_apply, hD1 d₁ hd₁ k h1, hD1 d₂ hd₂ k h1]; omega
    · exact hbu (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        simp [u, block3_apply, hD1 d₁ hd₁ k h1, hD1 d₂ hd₂ k h1]; omega
    · exact hbv 1 z3_one_ne_zero _ _ fun k h1 h2 ↦ by
        simp [v, block3_apply, hD1 d₁ hd₁ k (by omega), hD1 d₂ hd₂ k (by omega)]; omega
    · exact hbv (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        simp [v, block3_apply, hD1 d₁ hd₁ k (by omega), hD1 d₂ hd₂ k (by omega)]; omega
    · exact hbu (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply, Pi.add_apply,
            hD1 d₁ hd₁ k h1, block3_apply, hk, ↓reduceIte, zero_add, hD1 d₂ hd₂ k h1, Pi.neg_apply,
            sub_neg_eq_add, z3_add_self, u]
    · exact hbu 1 z3_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply, Pi.add_apply, hD1 d₁ hd₁ k h1,
            block3_apply, hk, ↓reduceIte, zero_add, hD1 d₂ hd₂ k h1, hv_on_u k h1 h2, add_zero,
            sub_zero, u]
    · exact hbu 1 z3_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply, Pi.add_apply,
            hD1 d₁ hd₁ k h1, block3_apply, hk, ↓reduceIte, zero_add, hD1 d₂ hd₂ k h1, Pi.neg_apply,
            hv_on_u k h1 h2, neg_zero, add_zero, sub_zero, u]
    · exact hbu (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply, Pi.add_apply,
            hD1 d₁ hd₁ k h1, Pi.neg_apply, block3_apply, hk, ↓reduceIte, zero_add, hD1 d₂ hd₂ k h1,
            hv_on_u k h1 h2, add_zero, sub_zero, u]
    · exact hbu (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply, Pi.add_apply,
            hD1 d₁ hd₁ k h1, Pi.neg_apply, block3_apply, hk, ↓reduceIte, zero_add, hD1 d₂ hd₂ k h1,
            hv_on_u k h1 h2, neg_zero, add_zero, sub_zero, u]
    · exact hbv (-1) z3_neg_one_ne_zero _ _ fun k h1 h2 ↦ by
        have hk : k = N + 3 ∨ k = N + 4 ∨ k = N + 5 := by omega
        simp only [Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply, Pi.add_apply,
            hD1 d₁ hd₁ k (by omega), block3_apply, hk, ↓reduceIte, zero_add,
            hD1 d₂ hd₂ k (by omega), Pi.neg_apply, sub_neg_eq_add, z3_add_self, v]
  · intro d hd
    simp only [AD3.transX_mul, AD3.transX_inv, AD3.transX_smul]
    have hbu : ∀ p q : Z3Vec × Z3Vec, (∀ k ≥ N, k < N + 3 → (p.1 - q.1) k = 1) → ¬prodZ3Edge p q :=
      fun p q hpq ↦ hno_edge p q ⟨N, N + 1, N + 2, by omega, by omega, by omega,
        by rw [hpq N (by omega) (by omega)]; exact z3_one_ne_zero,
        by rw [hpq (N + 1) (by omega) (by omega)]; exact z3_one_ne_zero,
        by rw [hpq (N + 2) (by omega) (by omega)]; exact z3_one_ne_zero⟩
    have hbv : ∀ p q : Z3Vec × Z3Vec,
        (∀ k ≥ N + 3, k < N + 6 → (p.1 - q.1) k = 1) → ¬prodZ3Edge p q :=
      fun p q hpq ↦ hno_edge p q ⟨N + 3, N + 4, N + 5, by omega, by omega, by omega,
        by rw [hpq (N + 3) (by omega) (by omega)]; exact z3_one_ne_zero,
        by rw [hpq (N + 4) (by omega) (by omega)]; exact z3_one_ne_zero,
        by rw [hpq (N + 5) (by omega) (by omega)]; exact z3_one_ne_zero⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact hbu _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [zero_add, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply, Pi.add_apply,
            block3_apply, hk, ↓reduceIte, hv_on_u k h1 h2, add_zero, hD1 d hd k h1, sub_zero, u]
    · exact hbv _ _ fun k h1 h2 ↦ by
        have hk : k = N + 3 ∨ k = N + 4 ∨ k = N + 5 := by omega
        simp only [zero_add, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply, Pi.add_apply,
            hu_on_v k h1 h2, block3_apply, hk, ↓reduceIte, hD1 d hd k (by omega), add_zero,
            sub_zero, v]
    · exact hbv _ _ fun k h1 h2 ↦ by
        have hk : k = N + 3 ∨ k = N + 4 ∨ k = N + 5 := by omega
        simp only [zero_add, Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply,
            Pi.add_apply, hu_on_v k h1 h2, block3_apply, hk, ↓reduceIte, hD1 d hd k (by omega),
            Pi.neg_apply, neg_zero, add_zero, sub_zero, v]
    · exact hbu _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [zero_add, add_sub_add_right_eq_sub, Finsupp.coe_sub, Pi.sub_apply, block3_apply,
            hk, ↓reduceIte, hD1 d hd k h1, sub_zero, u]
    · exact hbu _ _ fun k h1 h2 ↦ by
        have hk : k = N ∨ k = N + 1 ∨ k = N + 2 := by omega
        simp only [zero_add, Finsupp.coe_sub, Finsupp.coe_add, Finsupp.coe_neg, Pi.sub_apply,
            Pi.add_apply, block3_apply, hk, ↓reduceIte, hv_on_u k h1 h2, add_zero, hD1 d hd k h1,
            Pi.neg_apply, neg_zero, sub_zero, u]

private def AD3Data : GraphActionData where
  G := AD3
  X := Z3Vec × Z3Vec
  instGroup := inferInstance
  instDecEqG := inferInstance
  instCountG := inferInstance
  instInfG := inferInstance
  instDecEqX := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  instMulAction := inferInstance
  x0 := (0, 0)
  faithful g hg := by
    have h0 := hg (0, 0)
    have h1 := hg (0, e 0)
    cases g with | mk dx dy =>
    cases dy with | mk s a =>
    cases s
    · have hdx : (0 : Z3Vec) + dx = 0 := congrArg Prod.fst h0
      have ha : (0 : Z3Vec) + a = 0 := congrArg Prod.snd h0
      rw [zero_add] at hdx ha
      subst hdx ha; rfl
    · have ha : -(0 : Z3Vec) + a = 0 := congrArg Prod.snd h0
      have h1' : -e 0 + a = e 0 := congrArg Prod.snd h1
      rw [neg_zero, zero_add] at ha
      subst ha; rw [add_zero] at h1'
      have hv := congrArg (fun v : Z3Vec ↦ v 0) h1'
      simp only [Finsupp.coe_neg, Pi.neg_apply, e_apply_self] at hv
      exact (z3_one_ne_neg_one hv.symm).elim
  transitive p q := ⟨⟨q.1 - p.1, D3.trans (q.2 - p.2)⟩, by
    ext <;> simp [AD3.smul_def, D3.trans_smul]⟩
  Edge := prodZ3Edge
  edge_irrefl := prodZ3Edge_irrefl
  edge_symm := fun _ _ h ↦ prodZ3Edge_symm h
  edge_smul := prodZ3Edge_smul
  connected := prodZ3Edge_connected
  avoid_pair D p q := by
    let N : ℕ := max (D.sup (fun d : Z3Vec × Z3Vec ↦ vecBound d.1))
      (max (vecBound p.1) (vecBound q.1)) + 1
    have hD1 : ∀ d ∈ D, ∀ k ≥ N, d.1 k = 0 := fun d hd k hk ↦
      apply_eq_zero_of_ge_bound
        (le_trans (Finset.le_sup (f := fun d : Z3Vec × Z3Vec ↦ vecBound d.1) hd) (by omega))
    have hp1 : ∀ k ≥ N, p.1 k = 0 := fun k hk ↦ apply_eq_zero_of_ge_bound (by omega)
    have hq1 : ∀ k ≥ N, q.1 k = 0 := fun k hk ↦ apply_eq_zero_of_ge_bound (by omega)
    refine ⟨AD3.transX (block3 N), ?_, ?_, ?_, ?_⟩
    · intro hm; have hv := hD1 _ hm N (by omega)
      simp only [AD3.transX_smul, Finsupp.coe_add, Pi.add_apply, hp1 N (by omega), block3_apply,
          Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
          zero_add] at hv
    · intro hm; have hv := hD1 _ hm N (by omega)
      simp only [AD3.transX_smul, Finsupp.coe_add, Pi.add_apply, hq1 N (by omega), block3_apply,
          Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
          zero_add] at hv
    · intro d hd he
      rcases he with ⟨_, h1⟩ | ⟨h1, _⟩
      · exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [AD3.transX_smul, block3_apply, hp1 N (by omega), hD1 d hd N (by omega)])
          (by simp [AD3.transX_smul, block3_apply, hp1 (N + 1) (by omega),
            hD1 d hd (N + 1) (by omega)])
          (by simp [AD3.transX_smul, block3_apply, hp1 (N + 2) (by omega),
            hD1 d hd (N + 2) (by omega)]) h1
      · have hv := congrArg (fun v : Z3Vec ↦ v N) h1
        simp only [AD3.transX_smul, Finsupp.coe_add, Pi.add_apply, hp1 N (by omega), block3_apply,
            Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
            zero_add, hD1 d hd N (by omega)] at hv
    · intro d hd he
      rcases he with ⟨_, h1⟩ | ⟨h1, _⟩
      · exact not_isGen_of_three_nz (a := N) (b := N + 1) (c := N + 2)
          (by omega) (by omega) (by omega)
          (by simp [AD3.transX_smul, block3_apply, hq1 N (by omega), hD1 d hd N (by omega)])
          (by simp [AD3.transX_smul, block3_apply, hq1 (N + 1) (by omega),
            hD1 d hd (N + 1) (by omega)])
          (by simp [AD3.transX_smul, block3_apply, hq1 (N + 2) (by omega),
            hD1 d hd (N + 2) (by omega)]) h1
      · have hv := congrArg (fun v : Z3Vec ↦ v N) h1
        simp only [AD3.transX_smul, Finsupp.coe_add, Pi.add_apply, hq1 N (by omega), block3_apply,
            Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
            zero_add, hD1 d hd N (by omega)] at hv
  avoid_pt D T :=
    let N : ℕ := max (D.sup (fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2)))
      (T.sup (fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift))) + 1
    ⟨(block3 N, block3 (N + 3)), ad3_far_point D T⟩
  discont_step := ad3_discont_step
  KillIdx := Unit
  instCountKill := inferInstance
  Kills _ f :=
    (∃ sy : Bool, ∀ p : Z3Vec × Z3Vec, f p = (-p.1, if sy then -p.2 else p.2)) ∨
    (∃ sx sy : Bool, ∀ p : Z3Vec × Z3Vec,
      f p = (if sy then -p.2 else p.2, if sx then -p.1 else p.1))
  catch_all f hf hf0 hnot := by
    obtain ⟨sw, sx, sy, hxy⟩ := prodZ3Edge_aut_zero f hf hf0
    cases sw
    · cases sx
      · exfalso
        obtain ⟨p, hp⟩ := hnot ⟨0, ⟨sy, 0⟩⟩
        apply hp
        rw [hxy p]
        cases sy <;> simp [AD3.smul_def, D3.smul_def]
      · exact ⟨(), Or.inl ⟨sy, fun p ↦ by simpa only [Bool.false_eq_true, ↓reduceIte] using hxy p⟩⟩
    · exact ⟨(), Or.inr ⟨sx, sy, fun p ↦ by simpa only [↓reduceIte] using hxy p⟩⟩
  kill_step _ D T := by
    let N : ℕ := max (D.sup (fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2)))
      (T.sup (fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift))) + 1
    let u : Z3Vec := block3 N
    let v : Z3Vec := block3 (N + 3)
    have hfar := ad3_far_point D T
    have hD1 : ∀ d ∈ D, ∀ k ≥ N, d.1 k = 0 := fun d hd k hk ↦
      apply_eq_zero_of_ge_bound (le_trans (le_max_left _ _)
        (le_trans (Finset.le_sup (f := fun p : Z3Vec × Z3Vec ↦ max (vecBound p.1) (vecBound p.2))
          hd) (by omega)))
    have hT1 : ∀ t ∈ T, ∀ k ≥ N, t.dx k = 0 := fun t ht k hk ↦
      apply_eq_zero_of_ge_bound (le_trans (le_max_left _ _)
        (le_trans (Finset.le_sup (f := fun t : AD3 ↦ max (vecBound t.dx) (vecBound t.dy.shift)) ht)
          (by omega)))
    refine ⟨(u, v), {(-u, v), (-u, -v), (v, u), (v, -u), (-v, u), (-v, -u)},
      hfar.1, hfar.2.1, hfar.2.2.1, hfar.2.2.2, ?_, ?_, ?_⟩
    · intro x hx hm
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
      · have hv := hD1 _ hm N (by omega); simp [u, block3_apply] at hv
      · have hv := hD1 _ hm N (by omega); simp [u, block3_apply] at hv
      · have hv := hD1 _ hm (N + 3) (by omega); simp [v, block3_apply] at hv
      · have hv := hD1 _ hm (N + 3) (by omega); simp [v, block3_apply] at hv
      · have hv := hD1 _ hm (N + 3) (by omega); simp [v, block3_apply] at hv
      · have hv := hD1 _ hm (N + 3) (by omega); simp [v, block3_apply] at hv
    · intro x hx t ht heq
      have h1 := congrArg Prod.fst heq
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
      · have hv := congrArg (fun f : Z3Vec ↦ f N) h1
        simp only [Finsupp.coe_neg, Pi.neg_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
            OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, AD3.smul_def, Finsupp.coe_add,
            Pi.add_apply, hT1 t ht N (by omega), add_zero, u] at hv
        exact z3_one_ne_neg_one hv.symm
      · have hv := congrArg (fun f : Z3Vec ↦ f N) h1
        simp only [Finsupp.coe_neg, Pi.neg_apply, block3_apply, Nat.left_eq_add, one_ne_zero,
            OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, AD3.smul_def, Finsupp.coe_add,
            Pi.add_apply, hT1 t ht N (by omega), add_zero, u] at hv
        exact z3_one_ne_neg_one hv.symm
      · have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h1
        simp only [block3_apply, Nat.add_left_cancel_iff, Nat.left_eq_add, one_ne_zero,
            OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, AD3.smul_def, Finsupp.coe_add,
            Pi.add_apply, Nat.add_eq_left, OfNat.ofNat_ne_one, Nat.succ_ne_self,
            hT1 t ht (N + 3) (by omega), add_zero, v, u] at hv
      · have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h1
        simp only [block3_apply, Nat.add_left_cancel_iff, Nat.left_eq_add, one_ne_zero,
            OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte, AD3.smul_def, Finsupp.coe_add,
            Pi.add_apply, Nat.add_eq_left, OfNat.ofNat_ne_one, Nat.succ_ne_self,
            hT1 t ht (N + 3) (by omega), add_zero, v, u] at hv
      · have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h1
        simp only [Finsupp.coe_neg, Pi.neg_apply, block3_apply, Nat.add_left_cancel_iff,
            Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
            AD3.smul_def, Finsupp.coe_add, Pi.add_apply, Nat.add_eq_left, OfNat.ofNat_ne_one,
            Nat.succ_ne_self, hT1 t ht (N + 3) (by omega), add_zero, neg_eq_zero, v, u] at hv
      · have hv := congrArg (fun f : Z3Vec ↦ f (N + 3)) h1
        simp only [Finsupp.coe_neg, Pi.neg_apply, block3_apply, Nat.add_left_cancel_iff,
            Nat.left_eq_add, one_ne_zero, OfNat.ofNat_ne_zero, or_self, or_false, ↓reduceIte,
            AD3.smul_def, Finsupp.coe_add, Pi.add_apply, Nat.add_eq_left, OfNat.ofNat_ne_one,
            Nat.succ_ne_self, hT1 t ht (N + 3) (by omega), add_zero, neg_eq_zero, v, u] at hv
    · intro f hf
      simp only [Finset.mem_insert, Finset.mem_singleton]
      rcases hf with ⟨sy, h⟩ | ⟨sx, sy, h⟩
      · cases sy
        · left; simpa only [Bool.false_eq_true, ↓reduceIte] using h (u, v)
        · right; left; simpa only [↓reduceIte] using h (u, v)
      · cases sx <;> cases sy
        · right; right; left; simpa only [Bool.false_eq_true, ↓reduceIte] using h (u, v)
        · right; right; right; right; left; simpa only [↓reduceIte,
            Bool.false_eq_true] using h (u, v)
        · right; right; right; left; simpa only [Bool.false_eq_true, ↓reduceIte] using h (u, v)
        · right; right; right; right; right; simpa only [↓reduceIte] using h (u, v)

private theorem ad3_profile {τ : TopologicalSpace (Z3Vec × Z3Vec)} {P : AD3Data.Paint}
    (hR : P.Realizes τ) :
    let _ := τ
    TopologyByExample.CountableHomeomorphismGroup (Z3Vec × Z3Vec) ∧
    TopologyByExample.FinitelyManyOrbitsSpace (Z3Vec × Z3Vec) ∧
    ¬TopologyByExample.AbelianHomeomorphismGroup (Z3Vec × Z3Vec) ∧
    TopologyByExample.TorsionHomeomorphismGroup (Z3Vec × Z3Vec) ∧
    ¬TopologyByExample.HomeomorphismFixedPointProperty (Z3Vec × Z3Vec) ∧
    T2Space (Z3Vec × Z3Vec) ∧
    PreconnectedSpace (Z3Vec × Z3Vec) ∧
    TopologyByExample.HomogeneousSpace (Z3Vec × Z3Vec) ∧
    ¬TopologyByExample.BihomogeneousSpace (Z3Vec × Z3Vec) ∧
    ¬TopologyByExample.UniquelyHomogeneousSpace (Z3Vec × Z3Vec) := by
  let _ := τ
  refine ⟨P.realizes_countableHomeo hR, P.realizes_finitelyManyOrbits hR, ?_, ?_, ?_,
    P.realizes_t2 hR, P.realizes_connected hR, P.realizes_homogeneous hR, ?_, ?_⟩
  · intro hab
    let h1 : (Z3Vec × Z3Vec) ≃ₜ (Z3Vec × Z3Vec) := P.realizesSmul hR ⟨0, D3.trans (e 0)⟩
    let h2 : (Z3Vec × Z3Vec) ≃ₜ (Z3Vec × Z3Vec) := P.realizesSmul hR ⟨0, D3.refl 0⟩
    have hcomm := congrArg (fun f : (Z3Vec × Z3Vec) ≃ₜ (Z3Vec × Z3Vec) ↦ (f (0, 0)).2 0)
      (hab.out h1 h2)
    change (D3.refl 0 • (D3.trans (e 0) • (0 : Z3Vec))) 0 =
      (D3.trans (e 0) • (D3.refl 0 • (0 : Z3Vec))) 0 at hcomm
    simp only [D3.trans_smul, zero_add, D3.refl_smul, add_zero, Finsupp.coe_neg, Pi.neg_apply,
        e_apply_self, neg_zero] at hcomm
    exact z3_one_ne_neg_one hcomm.symm
  · refine ⟨fun h ↦ ?_⟩
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : AD3 := g
    have hiter : ∀ k : ℕ, ∀ p : Z3Vec × Z3Vec,
        (h : Z3Vec × Z3Vec → Z3Vec × Z3Vec)^[k] p = (g' ^ k) • p := by
      intro k
      induction k with
      | zero => intro p; simp only [iterate_zero, id_eq, pow_zero, one_smul]
      | succ k ih =>
        intro p
        rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
        exact hg (g' ^ k • p)
    refine ⟨6, by omega, funext fun p ↦ ?_⟩
    rw [hiter 6 p, AD3.pow_six g', one_smul]; rfl
  · intro hfp
    obtain ⟨p, hp⟩ := hfp.out (P.realizesSmul hR (AD3.transX (e 0)))
    have hv := congrArg (fun q : Z3Vec × Z3Vec ↦ q.1 0) hp
    change (p.1 + e 0) 0 = p.1 0 at hv
    simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self] at hv
    have : (1 : ZMod 3) = 0 := by
      have := congrArg (fun t ↦ t - p.1 0) hv; simp only [add_sub_cancel_left, sub_self,
          one_ne_zero] at this
    exact z3_one_ne_zero this
  · intro hbi
    obtain ⟨h, h01, h10⟩ := hbi.out (0, 0) (e 0, 0)
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : AD3 := g
    have g01 : (g' • ((0, 0) : Z3Vec × Z3Vec)).1 = e 0 :=
      congrArg Prod.fst ((hg (0, 0)).symm.trans h01)
    have g10 : (g' • ((e 0, 0) : Z3Vec × Z3Vec)).1 = 0 :=
      congrArg Prod.fst ((hg (e 0, 0)).symm.trans h10)
    simp only [AD3.smul_def, zero_add] at g01 g10
    rw [g01] at g10
    have hv := congrArg (fun v : Z3Vec ↦ v 0) g10
    simp only [Finsupp.coe_add, Pi.add_apply, e_apply_self, Finsupp.coe_zero, Pi.zero_apply] at hv
    exact z3_neg_one_ne_zero (z3_add_self 1 ▸ hv)
  · intro huniq
    have h1 := huniq.out (0, 0) (0, 0)
    let r : (Z3Vec × Z3Vec) ≃ₜ (Z3Vec × Z3Vec) := P.realizesSmul hR ⟨0, D3.refl 0⟩
    have hrefl : r = Homeomorph.refl (Z3Vec × Z3Vec) := by
      have ha : r (0, 0) = (0, 0) := by
        change ((0 : Z3Vec) + 0, D3.refl 0 • (0 : Z3Vec)) = (0, 0)
        simp only [add_zero, D3.refl_smul, neg_zero]
      have hb : Homeomorph.refl (Z3Vec × Z3Vec) (0, 0) = (0, 0) := rfl
      exact h1.unique ha hb
    have h01 := congrArg (fun f : (Z3Vec × Z3Vec) ≃ₜ (Z3Vec × Z3Vec) ↦ (f (0, e 0)).2 0) hrefl
    change (D3.refl 0 • e 0) 0 = e 0 0 at h01
    simp only [D3.refl_smul, add_zero, Finsupp.coe_neg, Pi.neg_apply, e_apply_self] at h01
    exact z3_one_ne_neg_one h01.symm

/-- TBE-OP-6428: `(Z3Vec × D3) ↷ (Z3Vec × Z3Vec)` with the coarse contact topology (`+COG`). -/
public theorem tbe_op_6428 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101110001100001101000
    := by
  obtain ⟨P⟩ := AD3Data.exists_paint
  have h := ad3_profile (P := P) P.coarse_realizes
  exact ⟨Z3Vec × Z3Vec, P.coarseTop, h.1, h.2.1, h.2.2.1, h.2.2.2.1,
    P.coarse_compactOpenHomeoGroup, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2⟩

/-- TBE-OP-6412: `(Z3Vec × D3) ↷ (Z3Vec × Z3Vec)` with the `ThinTopology` refinement (`-COG`). -/
public theorem tbe_op_6412 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101010001100001101000
    := by
  obtain ⟨P⟩ := AD3Data.exists_paint
  obtain ⟨τ, hR, hnotcog⟩ := P.exists_thin_not_cohg
  have h := ad3_profile (P := P) hR
  exact ⟨Z3Vec × Z3Vec, τ, h.1, h.2.1, h.2.2.1, h.2.2.2.1, hnotcog,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeo2TorsionBihom

end
end _Consolidated_001
