/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Spaces.ConeDihedral.Properties
public import TopologyByExample.Spaces.CosetTopologyGroup.Space
public import TopologyByExample.Theorems.CompactOpenTranslates
public import TopologyByExample.Theorems.IncidenceExtensionOrbits
public import TopologyByExample.Theorems.LongCycles
public import TopologyByExample.Theorems.SquareCompactOpen
public import TopologyByExample.Theorems.TorsionLocalOrbits
public import TopologyByExample.Theorems.UltrafilterIncidenceActions
public import TopologyByExample.Theorems.UltrafilterIncidenceConvergence
import TopologyByExample.Spaces.ContactExtras
import TopologyByExample.Spaces.ContactLimits
import TopologyByExample.Spaces.SparseTwin011
import TopologyByExample.Theorems.CompactComponentSumRealisation
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.TreeIncidenceRealisation
import TopologyByExample.Theorems.UncountableIncidenceRealisation

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfiles`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeo2Dinf.lean
section _Consolidated_001

/-!
# Countable connected Hausdorff spaces via 2-way contact graphs of group actions

Given a countable group `G` acting faithfully and transitively on a countably infinite set `X`
preserving a connected irreflexive symmetric graph `Edge : X → X → Prop`, together with point
avoidance, a normal-cyclic discontinuity family, and an optional countable automorphism-killing
witness family, we inductively construct a coloring `c : X → Finset (Fin 4)` taking values in the
legal states that omit `{0, 2}` and either contain the neutral color `1` or are singletons
`{0}`, `{2}`, `{3}`.

The finite shift-test topology `τ_c` has basic open neighborhoods
`basic x T = {y | ∀ t ∈ T, c (t • y) ⊆ c (t • x)}`.
We prove that:
1. `(X, τ_c)` is Hausdorff and connected, with two-way closure contact on distinct pairs coinciding
   exactly with `Edge`, and `Homeo(X, τ_c) = G`.
2. A convergent sequence `convSeq n → x₀` isolates `Homeomorph.refl X` in
   `compactOpenHomeoTopology X`, giving `CompactOpenHomeoGroup X`.
3. Refining `τ_c` via `ThinTopology` along a countable `G`-invariant family of free ultrafilters
   preserves two-way closure contact and `Homeo(X, τ_thin) = G`, makes every compact subset finite,
   and witnesses discontinuity of composition at `(id, id)`, giving `¬CompactOpenHomeoGroup X`.

Instantiating this engine on `D_∞ ↷ ℤ` (solving `TBE-OP-6380` and `TBE-OP-6398`) and on
`(ℤ × D_∞) ↷ (ℤ × ℤ)` (solving `TBE-OP-6376` and `TBE-OP-6394`) resolves 4 D4 open
`HomeomorphismProfiles` problems.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeo2Dinf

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

/-! ### Part 4: Instantiation 1 — `D_∞ ↷ ℤ` (`TBE-OP-6380`, `TBE-OP-6398`) -/

private structure DInf where
  sgn : Bool
  shift : ℤ
  deriving DecidableEq

namespace DInf

private def mul (a b : DInf) : DInf :=
  ⟨xor a.sgn b.sgn, (if a.sgn then -b.shift else b.shift) + a.shift⟩

private def one : DInf := ⟨false, 0⟩

private def inv (a : DInf) : DInf :=
  ⟨a.sgn, if a.sgn then a.shift else -a.shift⟩

private instance : Group DInf where
  mul := mul
  one := one
  inv := inv
  mul_assoc a b c := by
    cases a with | mk sa xa =>
    cases b with | mk sb xb =>
    cases c with | mk sc xc =>
    change mul (mul ⟨sa, xa⟩ ⟨sb, xb⟩) ⟨sc, xc⟩ = mul ⟨sa, xa⟩ (mul ⟨sb, xb⟩ ⟨sc, xc⟩)
    cases sa <;> cases sb <;> cases sc <;> simp [mul] <;> ring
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

private instance : MulAction DInf ℤ where
  smul a x := (if a.sgn then -x else x) + a.shift
  one_smul x := by change (if false then -x else x) + 0 = x; simp only [Bool.false_eq_true,
      ↓reduceIte, add_zero]
  mul_smul a b x := by
    cases a with | mk sa xa =>
    cases b with | mk sb xb =>
    change (if xor sa sb then -x else x) + ((if sa then -xb else xb) + xa) =
      (if sa then -((if sb then -x else x) + xb) else (if sb then -x else x) + xb) + xa
    cases sa <;> cases sb <;> simp <;> ring

private theorem smul_def (a : DInf) (x : ℤ) :
    a • x = (if a.sgn then -x else x) + a.shift := rfl

private instance : Countable DInf :=
  Function.Injective.countable (f := fun a : DInf ↦ (a.sgn, a.shift)) fun a b h ↦ by
    cases a; cases b; simp_all only [Prod.mk.injEq]

private instance : Infinite DInf :=
  Infinite.of_injective (fun n : ℤ ↦ (⟨false, n⟩ : DInf)) fun _ _ h ↦ by injection h

private def trans (k : ℤ) : DInf := ⟨false, k⟩
private def refl (k : ℤ) : DInf := ⟨true, k⟩

private theorem trans_smul (k x : ℤ) : trans k • x = x + k := by simp only [trans, smul_def,
    Bool.false_eq_true, ↓reduceIte]
private theorem refl_smul (k x : ℤ) : refl k • x = -x + k := by simp only [refl, smul_def,
    ↓reduceIte]

private theorem trans_inv (k : ℤ) : (trans k)⁻¹ = trans (-k) := rfl
private theorem trans_mul (a b : ℤ) : trans a * trans b = trans (b + a) := by
  change DInf.mk (xor false false) ((if false then -b else b) + a) = DInf.mk false (b + a)
  simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]

private theorem trans_norm (t : DInf) (k : ℤ) :
    t * trans k = trans k * t ∨ t * trans k = (trans k)⁻¹ * t := by
  cases t with | mk s a =>
  cases s
  · left
    change DInf.mk false (k + a) = DInf.mk false (a + k)
    congr 1; ring
  · right
    change DInf.mk true (-k + a) = DInf.mk true (a + -k)
    congr 1; ring

end DInf

private def intEdge (x y : ℤ) : Prop := x - y = 1 ∨ y - x = 1

private theorem intEdge_smul (g : DInf) (x y : ℤ) :
    intEdge (g • x) (g • y) ↔ intEdge x y := by
  cases g with | mk s a =>
  cases s <;> (simp only [intEdge, DInf.smul_def, Bool.false_eq_true, ↓reduceIte]; omega)

private theorem intEdge_connected (P : ℤ → Prop) (h : ∀ x y, intEdge x y → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  have hstep : ∀ x : ℤ, P x ↔ P (x + 1) := fun x ↦ h x (x + 1) (Or.inr (by omega))
  have h0 : ∀ x : ℤ, P 0 ↔ P x := by
    intro x
    induction x using Int.induction_on with
    | zero => rfl
    | succ n ih => exact ih.trans (hstep n)
    | pred n ih =>
      have h2 : P (-(n : ℤ) - 1) ↔ P (-(n : ℤ)) := h _ _ (Or.inr (by omega))
      exact ih.trans h2.symm
  intro x y
  exact (h0 x).symm.trans (h0 y)

private theorem intEdge_aut_pos (f : ℤ ≃ ℤ) (hf : ∀ x y, intEdge (f x) (f y) ↔ intEdge x y)
    (h1 : f 1 = f 0 + 1) : ∀ x : ℤ, f x = x + f 0 := by
  have hnat : ∀ n : ℕ, f n = (n : ℤ) + f 0 ∧ f ((n + 1 : ℕ) : ℤ) = ((n + 1 : ℕ) : ℤ) + f 0 := by
    intro n
    induction n with
    | zero => exact ⟨by simp, by simp only [Nat.zero_add, Nat.cast_one]; omega⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      have hadj : intEdge (f ((n + 1 : ℕ) : ℤ)) (f ((n + 1 + 1 : ℕ) : ℤ)) :=
        (hf ((n + 1 : ℕ) : ℤ) ((n + 1 + 1 : ℕ) : ℤ)).mpr (Or.inr (by omega))
      rcases hadj with h | h
      · exfalso
        have heq : f ((n + 1 + 1 : ℕ) : ℤ) = f (n : ℤ) := by
          have h1' := ih.1; have h2' := ih.2; omega
        have := f.injective heq
        omega
      · have h2' := ih.2; omega
  have hneg : ∀ n : ℕ, f (-(n : ℤ)) = -(n : ℤ) + f 0 ∧
      f (-(n : ℤ) - 1) = -(n : ℤ) - 1 + f 0 := by
    intro n
    induction n with
    | zero =>
      refine ⟨by simp only [CharP.cast_eq_zero, neg_zero, zero_add], ?_⟩
      have hadj : intEdge (f 0) (f (-1)) := (hf 0 (-1)).mpr (Or.inl (by omega))
      rcases hadj with h | h
      · simp only [Nat.cast_zero, neg_zero, zero_sub]; omega
      · exfalso
        have heq : f (-1) = f 1 := by omega
        have := f.injective heq
        omega
    | succ n ih =>
      have hsub : -((n + 1 : ℕ) : ℤ) = -(n : ℤ) - 1 := by omega
      have hcurr : f (-((n + 1 : ℕ) : ℤ)) = -((n + 1 : ℕ) : ℤ) + f 0 := by
        rw [hsub]; exact ih.2
      refine ⟨hcurr, ?_⟩
      have hadj : intEdge (f (-((n + 1 : ℕ) : ℤ))) (f (-((n + 1 : ℕ) : ℤ) - 1)) :=
        (hf _ _).mpr (Or.inl (by omega))
      rcases hadj with h | h
      · omega
      · exfalso
        have heq : f (-((n + 1 : ℕ) : ℤ) - 1) = f (-(n : ℤ)) := by
          have := ih.1; omega
        have := f.injective heq
        omega
  intro x
  cases x with
  | ofNat n => exact (hnat n).1
  | negSucc n =>
    have h := (hneg n).2
    have heq : Int.negSucc n = -(n : ℤ) - 1 := by omega
    rw [heq]; exact h

private theorem intEdge_aut (f : ℤ ≃ ℤ) (hf : ∀ x y, intEdge (f x) (f y) ↔ intEdge x y) :
    ∃ g : DInf, ∀ x : ℤ, f x = g • x := by
  have h01 : intEdge (f 0) (f 1) := (hf 0 1).mpr (Or.inr rfl)
  rcases h01 with h1 | h1
  · let g : ℤ ≃ ℤ := f.trans (Equiv.neg ℤ)
    have hg : ∀ x y, intEdge (g x) (g y) ↔ intEdge x y := fun x y ↦ by
      have : intEdge (-f x) (-f y) ↔ intEdge (f x) (f y) := by simp [intEdge]; omega
      exact this.trans (hf x y)
    have hg1 : g 1 = g 0 + 1 := by change -f 1 = -f 0 + 1; omega
    have hall := intEdge_aut_pos g hg hg1
    refine ⟨DInf.refl (f 0), fun x ↦ ?_⟩
    have hx := hall x
    change -f x = x + -f 0 at hx
    rw [DInf.refl_smul]; omega
  · refine ⟨DInf.trans (f 0), fun x ↦ ?_⟩
    rw [DInf.trans_smul]
    exact intEdge_aut_pos f hf (by omega) x

private def DInfData : GraphActionData where
  G := DInf
  X := ℤ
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
    have h1 := hg 1
    cases g with | mk s a =>
    cases s
    · simp only [DInf.smul_def, Bool.false_eq_true, ↓reduceIte, zero_add] at h0
      exact congrArg (DInf.mk false) h0
    · simp only [DInf.smul_def, ↓reduceIte, neg_zero, zero_add] at h0 h1
      omega
  transitive x y := ⟨DInf.trans (y - x), by rw [DInf.trans_smul]; omega⟩
  Edge := intEdge
  edge_irrefl x h := by rcases h with h | h <;> omega
  edge_symm _ _ h := h.symm
  edge_smul := intEdge_smul
  connected := intEdge_connected
  avoid_pair D x y := by
    let R : ℤ := (D.sup (fun d : ℤ ↦ d.natAbs) : ℕ) + x.natAbs + y.natAbs + 10
    refine ⟨DInf.trans (3 * R), ?_, ?_, ?_, ?_⟩
    · intro h
      have hle : (x + 3 * R).natAbs ≤ D.sup (fun d : ℤ ↦ d.natAbs) :=
        Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) h
      rw [DInf.trans_smul] at h
      omega
    · intro h
      have hle : (y + 3 * R).natAbs ≤ D.sup (fun d : ℤ ↦ d.natAbs) :=
        Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) h
      rw [DInf.trans_smul] at h
      omega
    · intro d hd he
      have hle : d.natAbs ≤ D.sup (fun d : ℤ ↦ d.natAbs) :=
        Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      rw [DInf.trans_smul] at he
      rcases he with h | h <;> omega
    · intro d hd he
      have hle : d.natAbs ≤ D.sup (fun d : ℤ ↦ d.natAbs) :=
        Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      rw [DInf.trans_smul] at he
      rcases he with h | h <;> omega
  avoid_pt D T := by
    let R : ℤ :=
      (D.sup (fun d : ℤ ↦ d.natAbs) : ℕ) + (T.sup (fun t : DInf ↦ t.shift.natAbs) : ℕ) + 10
    refine ⟨3 * R, ?_, ?_, ?_, ?_⟩
    · intro t ht hmem
      have hd := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hmem
      have hs := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht
      cases t with | mk s a =>
      simp only at hs
      cases s <;> simp [DInf.smul_def] at hd ⊢ <;> omega
    · intro t ht d hd he
      have hdle := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      have hsle := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht
      cases t with | mk s a =>
      simp only at hsle
      cases s <;> simp [DInf.smul_def, intEdge] at he <;> omega
    · intro t₁ ht₁ t₂ ht₂ hne heq
      have h1 := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht₁
      have h2 := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht₂
      cases t₁ with | mk s₁ a₁ =>
      cases t₂ with | mk s₂ a₂ =>
      simp only at h1 h2
      cases s₁ <;> cases s₂ <;> simp [DInf.smul_def] at heq
      · exact hne (by congr 1)
      · omega
      · omega
      · exact hne (by congr 1)
    · intro t₁ ht₁ t₂ ht₂ he p
      have h1 := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht₁
      have h2 := Finset.le_sup (f := fun t : DInf ↦ t.shift.natAbs) ht₂
      cases t₁ with | mk s₁ a₁ =>
      cases t₂ with | mk s₂ a₂ =>
      simp only at h1 h2
      cases s₁ <;> cases s₂ <;> simp [DInf.smul_def, intEdge] at he ⊢ <;> omega
  discont_step D := by
    let R : ℤ := (D.sup (fun d : ℤ ↦ d.natAbs) : ℕ) + 10
    let u : ℤ := 10 * R
    let v : ℤ := 100 * R
    refine ⟨DInf.trans u, DInf.trans v, fun t ↦ DInf.trans_norm t u, fun t ↦ DInf.trans_norm t v,
      ?_, ?_, ?_, ?_, ?_⟩
    · intro d hd
      have hle := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      refine ⟨?_, ?_, ?_, ?_⟩ <;> intro hm <;>
        have h2 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hm <;>
        simp [DInf.trans_smul, DInf.trans_inv] at h2 <;> omega
    · intro d₁ hd₁ d₂ hd₂
      have h1 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd₁
      have h2 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd₂
      simp only [DInf.trans_smul, DInf.trans_inv]
      refine ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩
    · intro d hd
      have h1 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      simp only [DInf.trans_mul, DInf.trans_smul, DInf.trans_inv]
      refine ⟨by omega, by omega, by omega, by omega, by omega⟩
    · intro d₁ hd₁ d₂ hd₂
      have h1 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd₁
      have h2 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd₂
      simp only [DInf.trans_smul, DInf.trans_inv, intEdge]
      refine ⟨by omega, by omega, by omega, by omega, by omega,
        by omega, by omega, by omega, by omega, by omega⟩
    · intro d hd
      have h1 := Finset.le_sup (f := fun d : ℤ ↦ d.natAbs) hd
      simp only [DInf.trans_mul, DInf.trans_smul, DInf.trans_inv, intEdge]
      refine ⟨by omega, by omega, by omega, by omega, by omega⟩
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := Empty.elim i
  catch_all f hf _ hnot := by
    obtain ⟨g, hg⟩ := intEdge_aut f hf
    obtain ⟨x, hx⟩ := hnot g
    exact (hx (hg x)).elim
  kill_step i _ _ := Empty.elim i

private theorem dinf_profile {τ : TopologicalSpace ℤ} {P : DInfData.Paint}
    (hR : P.Realizes τ) :
    let _ := τ
    TopologyByExample.CountableHomeomorphismGroup ℤ ∧
    TopologyByExample.FinitelyManyOrbitsSpace ℤ ∧
    ¬TopologyByExample.AbelianHomeomorphismGroup ℤ ∧
    ¬TopologyByExample.TorsionHomeomorphismGroup ℤ ∧
    ¬TopologyByExample.HomeomorphismFixedPointProperty ℤ ∧
    T2Space ℤ ∧
    PreconnectedSpace ℤ ∧
    TopologyByExample.BihomogeneousSpace ℤ ∧
    ¬TopologyByExample.StronglyTwoHomogeneousSpace ℤ := by
  let _ := τ
  refine ⟨P.realizes_countableHomeo hR, P.realizes_finitelyManyOrbits hR, ?_, ?_, ?_,
    P.realizes_t2 hR, P.realizes_connected hR, ?_, ?_⟩
  · intro hab
    let h1 := P.realizesSmul hR (DInf.trans 1)
    let h2 := P.realizesSmul hR (DInf.refl 0)
    have hcomm := congrArg (fun f : ℤ ≃ₜ ℤ ↦ f 0) (hab.out h1 h2)
    change DInf.refl 0 • (DInf.trans 1 • (0 : ℤ)) = DInf.trans 1 • (DInf.refl 0 • (0 : ℤ)) at hcomm
    simp only [DInf.trans_smul, zero_add, DInf.refl_smul, Int.reduceNeg, add_zero, neg_zero,
        reduceCtorEq] at hcomm
  · intro htor
    let h1 : ℤ ≃ₜ ℤ := P.realizesSmul hR (DInf.trans 1)
    obtain ⟨n, hn, hiter⟩ := htor.out h1
    have hstep : ∀ k : ℕ, (h1 : ℤ → ℤ)^[k] 0 = (k : ℤ) := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [Function.iterate_succ_apply', ih]
        change (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ)
        omega
    have h0 := congrFun hiter 0
    simp only [id_eq, hstep] at h0
    omega
  · intro hfp
    obtain ⟨x, hx⟩ := hfp.out (P.realizesSmul hR (DInf.trans 1))
    change x + 1 = x at hx
    omega
  · refine ⟨fun x y ↦ ⟨P.realizesSmul hR (DInf.refl (x + y)), ?_, ?_⟩⟩
    · change -x + (x + y) = y; omega
    · change -y + (x + y) = x; omega
  · intro hs2h
    obtain ⟨h, h0, h1⟩ := hs2h.out 0 1 0 2 (by omega) (by omega)
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : DInf := g
    have g0 : g' • (0 : ℤ) = 0 := (hg (0 : ℤ)).symm.trans h0
    have g1 : g' • (1 : ℤ) = 2 := (hg (1 : ℤ)).symm.trans h1
    change (if g'.sgn then -(0 : ℤ) else 0) + g'.shift = 0 at g0
    change (if g'.sgn then -(1 : ℤ) else 1) + g'.shift = 2 at g1
    cases hs : g'.sgn
    · rw [hs] at g0 g1; simp only [Bool.false_eq_true, ↓reduceIte] at g0 g1; omega
    · rw [hs] at g0 g1; simp only [↓reduceIte] at g0 g1; omega

/-- TBE-OP-6398: `D_∞ ↷ ℤ` with the coarse 2-way contact graph topology (`+COG`). -/
public theorem tbe_op_6398 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100111001100001101000
    := by
  obtain ⟨P⟩ := DInfData.exists_paint
  have h := dinf_profile (P := P) P.coarse_realizes
  exact ⟨ℤ, P.coarseTop, h.1, h.2.1, h.2.2.1, h.2.2.2.1, P.coarse_compactOpenHomeoGroup,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

/-- TBE-OP-6380: `D_∞ ↷ ℤ` with the `ThinTopology` refinement (`-COG`). -/
public theorem tbe_op_6380 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100011001100001101000
    := by
  obtain ⟨P⟩ := DInfData.exists_paint
  obtain ⟨τ, hR, hnotcog⟩ := P.exists_thin_not_cohg
  have h := dinf_profile (P := P) hR
  exact ⟨ℤ, τ, h.1, h.2.1, h.2.2.1, h.2.2.2.1, hnotcog,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

/-! ### Part 5: Instantiation 2 — `(ℤ × D_∞) ↷ (ℤ × ℤ)` (`TBE-OP-6376`, `TBE-OP-6394`) -/

private structure ZDInf where
  dx : ℤ
  dy : DInf
  deriving DecidableEq

namespace ZDInf

private instance : Group ZDInf where
  mul a b := ⟨a.dx + b.dx, a.dy * b.dy⟩
  one := ⟨0, 1⟩
  inv a := ⟨-a.dx, a.dy⁻¹⟩
  mul_assoc a b c := by
    cases a with | mk xa ya =>
    cases b with | mk xb yb =>
    cases c with | mk xc yc =>
    change ZDInf.mk ((xa + xb) + xc) ((ya * yb) * yc) =
      ZDInf.mk (xa + (xb + xc)) (ya * (yb * yc))
    rw [add_assoc, mul_assoc]
  one_mul a := by
    cases a with | mk x y =>
    change ZDInf.mk (0 + x) (1 * y) = ZDInf.mk x y
    rw [zero_add, one_mul]
  mul_one a := by
    cases a with | mk x y =>
    change ZDInf.mk (x + 0) (y * 1) = ZDInf.mk x y
    rw [add_zero, mul_one]
  inv_mul_cancel a := by
    cases a with | mk x y =>
    change ZDInf.mk (-x + x) (y⁻¹ * y) = ZDInf.mk 0 1
    rw [neg_add_cancel, inv_mul_cancel]

private instance : MulAction ZDInf (ℤ × ℤ) where
  smul a p := (p.1 + a.dx, a.dy • p.2)
  one_smul p := by
    cases p
    change (_ + 0, (1 : DInf) • _) = _
    simp only [add_zero, one_smul]
  mul_smul a b p := by
    cases a; cases b; cases p
    change (_ + (_ + _), (_ * _) • _) = ((_ + _) + _, _ • (_ • _))
    simp only [mul_smul, Prod.mk.injEq, and_true]; ring

private theorem smul_def (a : ZDInf) (p : ℤ × ℤ) :
    a • p = (p.1 + a.dx, a.dy • p.2) := rfl

private instance : Countable ZDInf :=
  Function.Injective.countable (f := fun a : ZDInf ↦ (a.dx, a.dy)) fun a b h ↦ by
    cases a; cases b; simp_all only [Prod.mk.injEq]

private instance : Infinite ZDInf :=
  Infinite.of_injective (fun n : ℤ ↦ (⟨n, 1⟩ : ZDInf)) fun _ _ h ↦ by injection h

private def transX (k : ℤ) : ZDInf := ⟨k, 1⟩

private theorem transX_smul (k : ℤ) (p : ℤ × ℤ) :
    transX k • p = (p.1 + k, p.2) := by
  simp only [transX, smul_def, one_smul]

private theorem transX_inv (k : ℤ) : (transX k)⁻¹ = transX (-k) := by
  change ZDInf.mk (-k) (1⁻¹) = ZDInf.mk (-k) 1
  simp only [inv_one]

private theorem transX_mul (a b : ℤ) : transX a * transX b = transX (a + b) := by
  change ZDInf.mk (a + b) (1 * 1) = ZDInf.mk (a + b) 1
  simp only [mul_one]

private theorem transX_comm (t : ZDInf) (k : ℤ) : t * transX k = transX k * t := by
  cases t with | mk a g =>
  change ZDInf.mk (a + k) (g * 1) = ZDInf.mk (k + a) (1 * g)
  simp only [add_comm, mul_one, one_mul]

end ZDInf

private def gridEdge (p q : ℤ × ℤ) : Prop :=
  (p.2 = q.2 ∧ intEdge p.1 q.1) ∨
  (p.1 = q.1 ∧ (intEdge p.2 q.2 ∨ p.2 - q.2 = 2 ∨ q.2 - p.2 = 2))

private theorem gridEdge_irrefl (p : ℤ × ℤ) : ¬gridEdge p p := by
  rintro (⟨_, h | h⟩ | ⟨_, (h | h) | h | h⟩) <;> omega

private theorem gridEdge_symm (p q : ℤ × ℤ) (h : gridEdge p q) : gridEdge q p := by
  rcases h with ⟨h2, h1⟩ | ⟨h1, h2 | h2 | h2⟩
  · exact Or.inl ⟨h2.symm, h1.symm⟩
  · exact Or.inr ⟨h1.symm, Or.inl h2.symm⟩
  · exact Or.inr ⟨h1.symm, Or.inr (Or.inr h2)⟩
  · exact Or.inr ⟨h1.symm, Or.inr (Or.inl h2)⟩

private theorem gridEdge_smul (g : ZDInf) (p q : ℤ × ℤ) :
    gridEdge (g • p) (g • q) ↔ gridEdge p q := by
  cases g with | mk dx dy =>
  cases dy with | mk s a =>
  cases p with | mk x1 y1 =>
  cases q with | mk x2 y2 =>
  cases s <;> simp only [gridEdge, ZDInf.smul_def, DInf.smul_def, intEdge, Bool.false_eq_true,
    ↓reduceIte] <;> omega

private theorem gridEdge_connected (P : ℤ × ℤ → Prop)
    (h : ∀ p q, gridEdge p q → (P p ↔ P q)) : ∀ p q, P p ↔ P q := by
  have h1 : ∀ y x₁ x₂, P (x₁, y) ↔ P (x₂, y) := fun y ↦
    intEdge_connected (fun x ↦ P (x, y)) fun a b hab ↦ h (a, y) (b, y) (Or.inl ⟨rfl, hab⟩)
  have h2 : ∀ x y₁ y₂, P (x, y₁) ↔ P (x, y₂) := fun x ↦
    intEdge_connected (fun y ↦ P (x, y)) fun a b hab ↦ h (x, a) (x, b) (Or.inr ⟨rfl, Or.inl hab⟩)
  intro p q
  exact (h1 p.2 p.1 q.1).trans (h2 q.1 p.2 q.2)

private theorem gridEdge_horiz_iff (p q : ℤ × ℤ) :
    (gridEdge p q ∧ ¬∃ r : ℤ × ℤ, gridEdge p r ∧ gridEdge q r) ↔
    (p.2 = q.2 ∧ intEdge p.1 q.1) := by
  constructor
  · rintro ⟨he, hno⟩
    rcases he with hh | ⟨h1, hv⟩
    · exact hh
    · exfalso
      apply hno
      rcases hv with (h | h) | h | h
      · exact ⟨(p.1, p.2 + 1), Or.inr ⟨rfl, Or.inl (Or.inr (by omega))⟩,
          Or.inr ⟨h1.symm, Or.inr (Or.inr (by omega))⟩⟩
      · exact ⟨(p.1, q.2 + 1), Or.inr ⟨rfl, Or.inr (Or.inr (by omega))⟩,
          Or.inr ⟨h1.symm, Or.inl (Or.inr (by omega))⟩⟩
      · exact ⟨(p.1, q.2 + 1), Or.inr ⟨rfl, Or.inl (Or.inl (by omega))⟩,
          Or.inr ⟨h1.symm, Or.inl (Or.inr (by omega))⟩⟩
      · exact ⟨(p.1, p.2 + 1), Or.inr ⟨rfl, Or.inl (Or.inr (by omega))⟩,
          Or.inr ⟨h1.symm, Or.inl (Or.inl (by omega))⟩⟩
  · rintro ⟨hy, hx⟩
    refine ⟨Or.inl ⟨hy, hx⟩, ?_⟩
    rintro ⟨r, hr1, hr2⟩
    rcases hx with hx | hx <;>
      rcases hr1 with ⟨h1y, h1x | h1x⟩ | ⟨h1x, (h1y | h1y) | h1y | h1y⟩ <;>
      rcases hr2 with ⟨h2y, h2x | h2x⟩ | ⟨h2x, (h2y | h2y) | h2y | h2y⟩ <;> omega

private theorem gridEdge_vert1_iff (p q : ℤ × ℤ) :
    (gridEdge p q ∧ ∃ r₁ r₂ : ℤ × ℤ, r₁ ≠ r₂ ∧
      gridEdge p r₁ ∧ gridEdge q r₁ ∧ gridEdge p r₂ ∧ gridEdge q r₂) ↔
    (p.1 = q.1 ∧ intEdge p.2 q.2) := by
  constructor
  · rintro ⟨he, r₁, r₂, hrne, hp1, hq1, hp2, hq2⟩
    rcases he with ⟨hy, hx⟩ | ⟨hx, hv⟩
    · exfalso
      exact ((gridEdge_horiz_iff p q).mpr ⟨hy, hx⟩).2 ⟨r₁, hp1, hq1⟩
    · refine ⟨hx, ?_⟩
      rcases hv with h1 | h2 | h2
      · exact h1
      · exfalso
        have hmid : ∀ r : ℤ × ℤ, gridEdge p r → gridEdge q r → r = (p.1, q.2 + 1) := by
          intro r hrp hrq
          rcases hrp with ⟨hry, hrx | hrx⟩ | ⟨hrx, (hry | hry) | hry | hry⟩ <;>
            rcases hrq with ⟨hry', hrx' | hrx'⟩ | ⟨hrx', (hry' | hry') | hry' | hry'⟩ <;>
            first | omega | (ext <;> omega)
        exact hrne ((hmid r₁ hp1 hq1).trans (hmid r₂ hp2 hq2).symm)
      · exfalso
        have hmid : ∀ r : ℤ × ℤ, gridEdge p r → gridEdge q r → r = (p.1, p.2 + 1) := by
          intro r hrp hrq
          rcases hrp with ⟨hry, hrx | hrx⟩ | ⟨hrx, (hry | hry) | hry | hry⟩ <;>
            rcases hrq with ⟨hry', hrx' | hrx'⟩ | ⟨hrx', (hry' | hry') | hry' | hry'⟩ <;>
            first | omega | (ext <;> omega)
        exact hrne ((hmid r₁ hp1 hq1).trans (hmid r₂ hp2 hq2).symm)
  · rintro ⟨hx, hy⟩
    refine ⟨Or.inr ⟨hx, Or.inl hy⟩, ?_⟩
    rcases hy with hy | hy
    · refine ⟨(p.1, p.2 + 1), (p.1, q.2 - 1), by intro h; simp at h; omega,
        Or.inr ⟨rfl, Or.inl (Or.inr (by omega))⟩, Or.inr ⟨hx.symm, Or.inr (Or.inr (by omega))⟩,
        Or.inr ⟨rfl, Or.inr (Or.inl (by omega))⟩, Or.inr ⟨hx.symm, Or.inl (Or.inl (by omega))⟩⟩
    · refine ⟨(p.1, p.2 - 1), (p.1, q.2 + 1), by intro h; simp at h; omega,
        Or.inr ⟨rfl, Or.inl (Or.inl (by omega))⟩, Or.inr ⟨hx.symm, Or.inr (Or.inl (by omega))⟩,
        Or.inr ⟨rfl, Or.inr (Or.inr (by omega))⟩, Or.inr ⟨hx.symm, Or.inl (Or.inr (by omega))⟩⟩

private theorem gridEdge_aut (f : (ℤ × ℤ) ≃ (ℤ × ℤ))
    (hf : ∀ p q, gridEdge (f p) (f q) ↔ gridEdge p q) (hf0 : f (0, 0) = (0, 0)) :
    ∃ (sx sy : Bool), ∀ p : ℤ × ℤ,
      f p = (if sx then -p.1 else p.1, if sy then -p.2 else p.2) := by
  have hhoriz : ∀ p q, ((f p).2 = (f q).2 ∧ intEdge (f p).1 (f q).1) ↔
      (p.2 = q.2 ∧ intEdge p.1 q.1) := by
    intro p q
    rw [← gridEdge_horiz_iff, ← gridEdge_horiz_iff, hf p q]
    constructor
    · rintro ⟨he, hno⟩
      exact ⟨he, fun ⟨r, h1, h2⟩ ↦ hno ⟨f r, (hf _ _).mpr h1, (hf _ _).mpr h2⟩⟩
    · rintro ⟨he, hno⟩
      refine ⟨he, fun ⟨r, h1, h2⟩ ↦ hno ⟨f.symm r, (hf _ _).mp ?_, (hf _ _).mp ?_⟩⟩
      · simpa only [Equiv.apply_symm_apply] using h1
      · simpa only [Equiv.apply_symm_apply] using h2
  have hvert : ∀ p q, ((f p).1 = (f q).1 ∧ intEdge (f p).2 (f q).2) ↔
      (p.1 = q.1 ∧ intEdge p.2 q.2) := by
    intro p q
    rw [← gridEdge_vert1_iff, ← gridEdge_vert1_iff, hf p q]
    constructor
    · rintro ⟨he, r₁, r₂, hne, h1, h2, h3, h4⟩
      refine ⟨he, f.symm r₁, f.symm r₂, fun heq ↦ hne (f.symm.injective heq),
        (hf _ _).mp (by simpa using h1), (hf _ _).mp (by simpa using h2),
        (hf _ _).mp (by simpa using h3), (hf _ _).mp (by simpa using h4)⟩
    · rintro ⟨he, r₁, r₂, hne, h1, h2, h3, h4⟩
      exact ⟨he, f r₁, f r₂, fun heq ↦ hne (f.injective heq),
        (hf _ _).mpr h1, (hf _ _).mpr h2, (hf _ _).mpr h3, (hf _ _).mpr h4⟩
  have hsameY : ∀ y x₁ x₂, (f (x₁, y)).2 = (f (x₂, y)).2 := fun y ↦
    intEdge_connected (fun x ↦ (f (x, y)).2 = (f (0, y)).2)
      (fun a b hab ↦ by
        have h := ((hhoriz (a, y) (b, y)).mpr ⟨rfl, hab⟩).1
        rw [h]) |> fun h x₁ x₂ ↦ ((h x₁ 0).mpr rfl).trans ((h x₂ 0).mpr rfl).symm
  have hsameX : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x ↦
    intEdge_connected (fun y ↦ (f (x, y)).1 = (f (x, 0)).1)
      (fun a b hab ↦ by
        have h := ((hvert (x, a) (x, b)).mpr ⟨rfl, hab⟩).1
        rw [h]) |> fun h y₁ y₂ ↦ ((h y₁ 0).mpr rfl).trans ((h y₂ 0).mpr rfl).symm
  let fx : ℤ → ℤ := fun x ↦ (f (x, 0)).1
  let fy : ℤ → ℤ := fun y ↦ (f (0, y)).2
  have hsplit : ∀ p : ℤ × ℤ, f p = (fx p.1, fy p.2) := fun p ↦ by
    ext
    · exact hsameX p.1 p.2 0
    · exact hsameY p.2 p.1 0
  have hfx_inj : Function.Injective fx := fun x₁ x₂ h ↦ by
    have : f (x₁, 0) = f (x₂, 0) := by rw [hsplit, hsplit, h]
    exact congrArg Prod.fst (f.injective this)
  have hfy_inj : Function.Injective fy := fun y₁ y₂ h ↦ by
    have : f (0, y₁) = f (0, y₂) := by rw [hsplit, hsplit, h]
    exact congrArg Prod.snd (f.injective this)
  have hfx_surj : Function.Surjective fx := fun a ↦ by
    obtain ⟨p, hp⟩ := f.surjective (a, 0)
    refine ⟨p.1, ?_⟩
    have := congrArg Prod.fst (hsplit p ▸ hp)
    exact this
  have hfy_surj : Function.Surjective fy := fun b ↦ by
    obtain ⟨p, hp⟩ := f.surjective (0, b)
    refine ⟨p.2, ?_⟩
    have := congrArg Prod.snd (hsplit p ▸ hp)
    exact this
  let ex : ℤ ≃ ℤ := Equiv.ofBijective fx ⟨hfx_inj, hfx_surj⟩
  let ey : ℤ ≃ ℤ := Equiv.ofBijective fy ⟨hfy_inj, hfy_surj⟩
  have hex : ∀ a b, intEdge (ex a) (ex b) ↔ intEdge a b := fun a b ↦ by
    have h := hhoriz (a, 0) (b, 0)
    have hy : (f (a, 0)).2 = (f (b, 0)).2 := hsameY 0 a b
    change intEdge (f (a, 0)).1 (f (b, 0)).1 ↔ intEdge a b
    simpa only [hy, true_and] using h
  have hey : ∀ a b, intEdge (ey a) (ey b) ↔ intEdge a b := fun a b ↦ by
    have h := hvert (0, a) (0, b)
    have hx : (f (0, a)).1 = (f (0, b)).1 := hsameX 0 a b
    change intEdge (f (0, a)).2 (f (0, b)).2 ↔ intEdge a b
    simpa only [hx, true_and] using h
  obtain ⟨gx, hgx⟩ := intEdge_aut ex hex
  obtain ⟨gy, hgy⟩ := intEdge_aut ey hey
  have hx0 : gx.shift = 0 := by
    have h := hgx 0
    change (f (0, 0)).1 = (if gx.sgn then -0 else 0) + gx.shift at h
    simp only [hf0, neg_zero, ite_self, zero_add] at h
    exact h.symm
  have hy0 : gy.shift = 0 := by
    have h := hgy 0
    change (f (0, 0)).2 = (if gy.sgn then -0 else 0) + gy.shift at h
    simp only [hf0, neg_zero, ite_self, zero_add] at h
    exact h.symm
  refine ⟨gx.sgn, gy.sgn, fun p ↦ ?_⟩
  rw [hsplit p]
  have h1 := hgx p.1
  have h2 := hgy p.2
  change fx p.1 = (if gx.sgn then -p.1 else p.1) + gx.shift at h1
  change fy p.2 = (if gy.sgn then -p.2 else p.2) + gy.shift at h2
  rw [h1, h2, hx0, hy0, add_zero, add_zero]

private theorem zdinf_far_point (D : Finset (ℤ × ℤ)) (T : Finset ZDInf) :
    let R : ℤ := (D.sup (fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) : ℕ) +
      (T.sup (fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) : ℕ) + 10
    let w : ℤ × ℤ := (3 * R, 3 * R)
    (∀ t ∈ T, t • w ∉ D) ∧
    (∀ t ∈ T, ∀ d ∈ D, ¬gridEdge (t • w) d) ∧
    (∀ t₁ ∈ T, ∀ t₂ ∈ T, t₁ ≠ t₂ → t₁ • w ≠ t₂ • w) ∧
    (∀ t₁ ∈ T, ∀ t₂ ∈ T, gridEdge (t₁ • w) (t₂ • w) → ∀ p : ℤ × ℤ, gridEdge (t₁ • p) (t₂ • p)) := by
  intro R w
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro t ht hmem
    have hd := Finset.le_sup (f := fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) hmem
    have hs := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht
    simp only [w, ZDInf.smul_def] at hd; omega
  · intro t ht d hd he
    have hdle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) hd
    have hsle := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht
    cases t with | mk dx dy =>
    cases dy with | mk s a =>
    simp only at hsle
    cases s <;> rcases he with ⟨_, h | h⟩ | ⟨h, _⟩ <;>
      simp [w, ZDInf.smul_def, DInf.smul_def] at h <;> omega
  · intro t₁ ht₁ t₂ ht₂ hne heq
    have h1 := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht₁
    have h2 := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht₂
    cases t₁ with | mk dx₁ dy₁ =>
    cases t₂ with | mk dx₂ dy₂ =>
    cases dy₁ with | mk s₁ a₁ =>
    cases dy₂ with | mk s₂ a₂ =>
    simp only at h1 h2
    cases s₁ <;> cases s₂
    · have hx : 3 * R + dx₁ = 3 * R + dx₂ := congrArg Prod.fst heq
      have hy : 3 * R + a₁ = 3 * R + a₂ := congrArg Prod.snd heq
      have hdx : dx₁ = dx₂ := by omega
      have ha : a₁ = a₂ := by omega
      exact hne (by subst hdx ha; rfl)
    · have hy : 3 * R + a₁ = -(3 * R) + a₂ := congrArg Prod.snd heq
      omega
    · have hy : -(3 * R) + a₁ = 3 * R + a₂ := congrArg Prod.snd heq
      omega
    · have hx : 3 * R + dx₁ = 3 * R + dx₂ := congrArg Prod.fst heq
      have hy : -(3 * R) + a₁ = -(3 * R) + a₂ := congrArg Prod.snd heq
      have hdx : dx₁ = dx₂ := by omega
      have ha : a₁ = a₂ := by omega
      exact hne (by subst hdx ha; rfl)
  · intro t₁ ht₁ t₂ ht₂ he p
    have h1 := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht₁
    have h2 := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht₂
    cases t₁ with | mk dx₁ dy₁ =>
    cases t₂ with | mk dx₂ dy₂ =>
    cases dy₁ with | mk s₁ a₁ =>
    cases dy₂ with | mk s₂ a₂ =>
    simp only at h1 h2
    cases s₁ <;> cases s₂
    · rcases he with ⟨hy, hx | hx⟩ | ⟨hx, (hy | hy) | hy | hy⟩ <;>
        simp only [w, ZDInf.smul_def, DInf.smul_def, Bool.false_eq_true, ↓reduceIte] at hx hy
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inl (by simp only [ZDInf.smul_def, add_sub_add_left_eq_sub]; omega)⟩
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inr (by simp only [ZDInf.smul_def, add_sub_add_left_eq_sub]; omega)⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inl (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inl (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inr (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inr (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
    · exfalso
      rcases he with ⟨hy, _⟩ | ⟨_, (hy | hy) | hy | hy⟩ <;>
        simp only [w, ZDInf.smul_def, DInf.smul_def, Bool.false_eq_true, ↓reduceIte] at hy <;> omega
    · exfalso
      rcases he with ⟨hy, _⟩ | ⟨_, (hy | hy) | hy | hy⟩ <;>
        simp only [w, ZDInf.smul_def, DInf.smul_def, Bool.false_eq_true, ↓reduceIte] at hy <;> omega
    · rcases he with ⟨hy, hx | hx⟩ | ⟨hx, (hy | hy) | hy | hy⟩ <;>
        simp only [w, ZDInf.smul_def, DInf.smul_def, ↓reduceIte] at hx hy
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inl (by simp only [ZDInf.smul_def, add_sub_add_left_eq_sub]; omega)⟩
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inr (by simp only [ZDInf.smul_def, add_sub_add_left_eq_sub]; omega)⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inl (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inl (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inr (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp only [ZDInf.smul_def, add_right_inj]; omega,
          Or.inr (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩

private theorem zdinf_discont_step (D : Finset (ℤ × ℤ)) :
    ∃ a b : ZDInf,
      (∀ t : ZDInf, t * a = a * t ∨ t * a = a⁻¹ * t) ∧
      (∀ t : ZDInf, t * b = b * t ∨ t * b = b⁻¹ * t) ∧
      (∀ d ∈ D, a • d ∉ D ∧ a⁻¹ • d ∉ D ∧ b • d ∉ D ∧ b⁻¹ • d ∉ D) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        a • d₁ ≠ a⁻¹ • d₂ ∧ a • d₁ ≠ b • d₂ ∧ a • d₁ ≠ b⁻¹ • d₂ ∧
        a⁻¹ • d₁ ≠ b • d₂ ∧ a⁻¹ • d₁ ≠ b⁻¹ • d₂ ∧ b • d₁ ≠ b⁻¹ • d₂) ∧
      (∀ d ∈ D,
        (a * b) • (0, 0) ≠ d ∧ (a * b) • (0, 0) ≠ a • d ∧ (a * b) • (0, 0) ≠ a⁻¹ • d ∧
        (a * b) • (0, 0) ≠ b • d ∧ (a * b) • (0, 0) ≠ b⁻¹ • d) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D,
        ¬gridEdge (a • d₁) d₂ ∧ ¬gridEdge (a⁻¹ • d₁) d₂ ∧
        ¬gridEdge (b • d₁) d₂ ∧ ¬gridEdge (b⁻¹ • d₁) d₂ ∧
        ¬gridEdge (a • d₁) (a⁻¹ • d₂) ∧ ¬gridEdge (a • d₁) (b • d₂) ∧
        ¬gridEdge (a • d₁) (b⁻¹ • d₂) ∧ ¬gridEdge (a⁻¹ • d₁) (b • d₂) ∧
        ¬gridEdge (a⁻¹ • d₁) (b⁻¹ • d₂) ∧ ¬gridEdge (b • d₁) (b⁻¹ • d₂)) ∧
      (∀ d ∈ D,
        ¬gridEdge ((a * b) • (0, 0)) d ∧ ¬gridEdge ((a * b) • (0, 0)) (a • d) ∧
        ¬gridEdge ((a * b) • (0, 0)) (a⁻¹ • d) ∧ ¬gridEdge ((a * b) • (0, 0)) (b • d) ∧
        ¬gridEdge ((a * b) • (0, 0)) (b⁻¹ • d)) := by
  let R : ℤ := (D.sup (fun d : ℤ × ℤ ↦ d.1.natAbs) : ℕ) + 10
  let u : ℤ := 10 * R
  let v : ℤ := 100 * R
  have hno : ∀ p q : ℤ × ℤ, p.1 - q.1 ≥ 2 ∨ q.1 - p.1 ≥ 2 → ¬gridEdge p q := by
    intro p q h he
    rcases he with ⟨_, h1 | h1⟩ | ⟨h1, _⟩ <;> omega
  refine ⟨ZDInf.transX u, ZDInf.transX v,
    fun t ↦ Or.inl (ZDInf.transX_comm t u), fun t ↦ Or.inl (ZDInf.transX_comm t v),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro d hd
    have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd
    refine ⟨?_, ?_, ?_, ?_⟩ <;> intro hm <;>
      have h2 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hm <;>
      simp only [ZDInf.transX_smul, ZDInf.transX_inv] at h2 <;> omega
  · intro d₁ hd₁ d₂ hd₂
    have h1 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd₁
    have h2 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd₂
    rw [ZDInf.transX_inv, ZDInf.transX_inv]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      (intro heq; have hx := congrArg Prod.fst heq;
       simp only [ZDInf.transX_smul] at hx; omega)
  · intro d hd
    have h1 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd
    rw [ZDInf.transX_mul, ZDInf.transX_inv, ZDInf.transX_inv]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
      (intro heq; have hx := congrArg Prod.fst heq;
       simp only [ZDInf.transX_smul] at hx; omega)
  · intro d₁ hd₁ d₂ hd₂
    have h1 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd₁
    have h2 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd₂
    rw [ZDInf.transX_inv, ZDInf.transX_inv]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      (apply hno; simp only [ZDInf.transX_smul]; omega)
  · intro d hd
    have h1 := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd
    rw [ZDInf.transX_mul, ZDInf.transX_inv, ZDInf.transX_inv]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
      (apply hno; simp only [ZDInf.transX_smul]; omega)

private def ZDInfData : GraphActionData where
  G := ZDInf
  X := ℤ × ℤ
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
    have h1 := hg (0, 1)
    cases g with | mk dx dy =>
    cases dy with | mk s a =>
    cases s
    · have hdx : (0 : ℤ) + dx = 0 := congrArg Prod.fst h0
      have ha : (0 : ℤ) + a = 0 := congrArg Prod.snd h0
      change ZDInf.mk dx (DInf.mk false a) = ZDInf.mk 0 (DInf.mk false 0)
      congr 1
      · omega
      · congr 1; omega
    · have hy0 : -(0 : ℤ) + a = 0 := congrArg Prod.snd h0
      have hy1 : -(1 : ℤ) + a = 1 := congrArg Prod.snd h1
      omega
  transitive p q := ⟨⟨q.1 - p.1, DInf.trans (q.2 - p.2)⟩, by
    ext <;> simp [ZDInf.smul_def, DInf.trans_smul]⟩
  Edge := gridEdge
  edge_irrefl := gridEdge_irrefl
  edge_symm := gridEdge_symm
  edge_smul := gridEdge_smul
  connected := gridEdge_connected
  avoid_pair D p q := by
    let R : ℤ := (D.sup (fun d : ℤ × ℤ ↦ d.1.natAbs) : ℕ) + p.1.natAbs + q.1.natAbs + 10
    refine ⟨ZDInf.transX (3 * R), ?_, ?_, ?_, ?_⟩
    · intro h
      have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) h
      simp only [ZDInf.transX_smul] at hle; omega
    · intro h
      have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) h
      simp only [ZDInf.transX_smul] at hle; omega
    · intro d hd he
      have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd
      rcases he with ⟨_, h | h⟩ | ⟨h, _⟩ <;> simp [ZDInf.transX_smul] at h <;> omega
    · intro d hd he
      have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) hd
      rcases he with ⟨_, h | h⟩ | ⟨h, _⟩ <;> simp [ZDInf.transX_smul] at h <;> omega
  avoid_pt D T :=
    let R : ℤ := (D.sup (fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) : ℕ) +
      (T.sup (fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) : ℕ) + 10
    ⟨(3 * R, 3 * R), zdinf_far_point D T⟩
  discont_step := zdinf_discont_step
  KillIdx := Unit
  instCountKill := inferInstance
  Kills _ f := ∃ sy : Bool, ∀ p : ℤ × ℤ, f p = (-p.1, if sy then -p.2 else p.2)
  catch_all f hf hf0 hnot := by
    obtain ⟨sx, sy, hxy⟩ := gridEdge_aut f hf hf0
    cases sx
    · exfalso
      obtain ⟨p, hp⟩ := hnot ⟨0, ⟨sy, 0⟩⟩
      apply hp
      rw [hxy p]
      cases sy <;> simp [ZDInf.smul_def, DInf.smul_def]
    · exact ⟨(), sy, fun p ↦ by simpa only [↓reduceIte] using hxy p⟩
  kill_step _ D T := by
    let R : ℤ := (D.sup (fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) : ℕ) +
      (T.sup (fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) : ℕ) + 10
    have hfar := zdinf_far_point D T
    refine ⟨(3 * R, 3 * R), {(-3 * R, 3 * R), (-3 * R, -3 * R)},
      hfar.1, hfar.2.1, hfar.2.2.1, hfar.2.2.2, ?_, ?_, ?_⟩
    · intro v hv hmem
      have hd := Finset.le_sup (f := fun d : ℤ × ℤ ↦ max d.1.natAbs d.2.natAbs) hmem
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl <;> simp at hd <;> omega
    · intro v hv t ht heq
      have hs := Finset.le_sup (f := fun t : ZDInf ↦ max t.dx.natAbs t.dy.shift.natAbs) ht
      have hx := congrArg Prod.fst heq
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl <;> simp [ZDInf.smul_def] at hx <;> omega
    · intro f ⟨sy, hf⟩
      simp only [Finset.mem_insert, Finset.mem_singleton]
      cases sy
      · left; simpa only [Int.reduceNeg, neg_mul, Bool.false_eq_true,
          ↓reduceIte] using hf (3 * R, 3 * R)
      · right; simpa only [Int.reduceNeg, neg_mul, ↓reduceIte] using hf (3 * R, 3 * R)

private theorem zdinf_profile {τ : TopologicalSpace (ℤ × ℤ)} {P : ZDInfData.Paint}
    (hR : P.Realizes τ) :
    let _ := τ
    TopologyByExample.CountableHomeomorphismGroup (ℤ × ℤ) ∧
    TopologyByExample.FinitelyManyOrbitsSpace (ℤ × ℤ) ∧
    ¬TopologyByExample.AbelianHomeomorphismGroup (ℤ × ℤ) ∧
    ¬TopologyByExample.TorsionHomeomorphismGroup (ℤ × ℤ) ∧
    ¬TopologyByExample.HomeomorphismFixedPointProperty (ℤ × ℤ) ∧
    T2Space (ℤ × ℤ) ∧
    PreconnectedSpace (ℤ × ℤ) ∧
    TopologyByExample.HomogeneousSpace (ℤ × ℤ) ∧
    ¬TopologyByExample.BihomogeneousSpace (ℤ × ℤ) ∧
    ¬TopologyByExample.UniquelyHomogeneousSpace (ℤ × ℤ) := by
  let _ := τ
  refine ⟨P.realizes_countableHomeo hR, P.realizes_finitelyManyOrbits hR, ?_, ?_, ?_,
    P.realizes_t2 hR, P.realizes_connected hR, P.realizes_homogeneous hR, ?_, ?_⟩
  · intro hab
    let h1 : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) := P.realizesSmul hR ⟨0, DInf.trans 1⟩
    let h2 : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) := P.realizesSmul hR ⟨0, DInf.refl 0⟩
    have hcomm := congrArg (fun f : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) ↦ (f (0, 0)).2) (hab.out h1 h2)
    change DInf.refl 0 • (DInf.trans 1 • (0 : ℤ)) = DInf.trans 1 • (DInf.refl 0 • (0 : ℤ)) at hcomm
    simp only [DInf.trans_smul, zero_add, DInf.refl_smul, Int.reduceNeg, add_zero, neg_zero,
        reduceCtorEq] at hcomm
  · intro htor
    let h1 : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) := P.realizesSmul hR (ZDInf.transX 1)
    obtain ⟨n, hn, hiter⟩ := htor.out h1
    have hstep : ∀ k : ℕ, (h1 : ℤ × ℤ → ℤ × ℤ)^[k] (0, 0) = ((k : ℤ), 0) := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [Function.iterate_succ_apply', ih]
        ext
        · change (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ); omega
        · rfl
    have h0 := congrArg Prod.fst (congrFun hiter (0, 0))
    simp only [id_eq, hstep] at h0
    omega
  · intro hfp
    obtain ⟨p, hp⟩ := hfp.out (P.realizesSmul hR (ZDInf.transX 1))
    have h1 := congrArg Prod.fst hp
    change p.1 + 1 = p.1 at h1
    omega
  · intro hbi
    obtain ⟨h, h01, h10⟩ := hbi.out (0, 0) (1, 0)
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_smul hR h
    let g' : ZDInf := g
    have g01 : (g' • ((0, 0) : ℤ × ℤ)).1 = 1 := congrArg Prod.fst ((hg (0, 0)).symm.trans h01)
    have g10 : (g' • ((1, 0) : ℤ × ℤ)).1 = 0 := congrArg Prod.fst ((hg (1, 0)).symm.trans h10)
    simp only [ZDInf.smul_def] at g01 g10
    omega
  · intro huniq
    have h1 := huniq.out (0, 0) (0, 0)
    let r : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) := P.realizesSmul hR ⟨0, DInf.refl 0⟩
    have hrefl : r = Homeomorph.refl (ℤ × ℤ) := by
      have ha : r (0, 0) = (0, 0) := by
        change (0 + 0, DInf.refl 0 • (0 : ℤ)) = (0, 0)
        simp only [add_zero, DInf.refl_smul, neg_zero]
      have hb : Homeomorph.refl (ℤ × ℤ) (0, 0) = (0, 0) := rfl
      exact h1.unique ha hb
    have h01 := congrArg (fun f : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) ↦ (f (0, 1)).2) hrefl
    change DInf.refl 0 • (1 : ℤ) = (1 : ℤ) at h01
    simp only [DInf.refl_smul, Int.reduceNeg, add_zero, reduceCtorEq] at h01

/-- TBE-OP-6394: `(ℤ × D_∞) ↷ (ℤ × ℤ)` with the coarse 2-way contact graph topology (`+COG`). -/
public theorem tbe_op_6394 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100110001100001101000
    := by
  obtain ⟨P⟩ := ZDInfData.exists_paint
  have h := zdinf_profile (P := P) P.coarse_realizes
  exact ⟨ℤ × ℤ, P.coarseTop, h.1, h.2.1, h.2.2.1, h.2.2.2.1, P.coarse_compactOpenHomeoGroup,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2⟩

/-- TBE-OP-6376: `(ℤ × D_∞) ↷ (ℤ × ℤ)` with the `ThinTopology` refinement (`-COG`). -/
public theorem tbe_op_6376 :
    TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100010001100001101000
    := by
  obtain ⟨P⟩ := ZDInfData.exists_paint
  obtain ⟨τ, hR, hnotcog⟩ := P.exists_thin_not_cohg
  have h := zdinf_profile (P := P) hR
  exact ⟨ℤ × ℤ, τ, h.1, h.2.1, h.2.2.1, h.2.2.2.1, hnotcog,
    h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeo2Dinf

end
end _Consolidated_001

-- Source: CompactOpenTranslates.lean
section _Consolidated_002

/-!
# Two noncompact profiles with a compatible group structure

Strong local homogeneity and total separation give a clopen basis. The compact-open
group property then gives local compactness. A compact open neighbourhood of the
identity lets us apply the permutation argument to the group's translates
(`HomeoGroups.compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6332. The compatible group would be compact. -/
theorem op6332 : ¬ HomeomorphismProfile00001111101101011100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup hd)

/-- TBE-OP-6337. The same obstruction applies with countable dense homogeneity. -/
theorem op6337 : ¬ HomeomorphismProfile00001111101101111100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup hd)

end TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates

end
end _Consolidated_002

-- Source: ContactLimits.lean
section _Consolidated_003

/-!
# Translation actions with discontinuous compact-open composition

The four incidence models have infinite centres, so we can arrange pairs of
translations tending to the identity whose products fail one open-set test.
The connected examples have a global fixed point exactly when the apex is
present. In the disconnected examples the isolated points decide the
homeomorphism fixed-point property.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ContactLimits

open Spaces.ContactGraph HomeoGroups HomeomorphismProfiles
open Spaces.Incidence (Model cyclic cyclic_comm cyclic_order ternary ternary_comm ternary_torsion
  mixed mixed_noncomm mixed_order periodic periodic_noncomm periodic_order)

/-- TBE-OP-6369. Use the product of S₃ with ℤ without an apex. -/
public theorem op6369 : HomeomorphismProfile00100000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits mixed Empty
  exact ⟨V mixed Empty, t, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6372. Use the product of S₃ with ℤ with an apex. -/
public theorem op6372 : HomeomorphismProfile00100000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits mixed Unit
  exact ⟨V mixed Unit, t, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6368. Use the product of S₃ with ℤ with two isolated points. -/
public theorem op6368 : HomeomorphismProfile00100000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits mixed Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V mixed Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6371. Use the product of S₃ with ℤ with one isolated point. -/
public theorem op6371 : HomeomorphismProfile00100000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits mixed Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V mixed Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6405. Use a periodic nonabelian group without an apex. -/
public theorem op6405 : HomeomorphismProfile00101000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits periodic Empty
  exact ⟨V periodic Empty, t, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6408. Use a periodic nonabelian group with an apex. -/
public theorem op6408 : HomeomorphismProfile00101000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits periodic Unit
  exact ⟨V periodic Unit, t, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6404. Use a periodic nonabelian group with two isolated points. -/
public theorem op6404 : HomeomorphismProfile00101000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits periodic Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V periodic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6407. Use a periodic nonabelian group with one isolated point. -/
public theorem op6407 : HomeomorphismProfile00101000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits periodic Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V periodic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6437. Use the infinite cyclic group without an apex. -/
public theorem op6437 : HomeomorphismProfile00110000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits cyclic Empty
  exact ⟨V cyclic Empty, t, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6440. Use the infinite cyclic group with an apex. -/
public theorem op6440 : HomeomorphismProfile00110000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits cyclic Unit
  exact ⟨V cyclic Unit, t, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6436. Use the infinite cyclic group with two isolated points. -/
public theorem op6436 : HomeomorphismProfile00110000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits cyclic Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V cyclic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6439. Use the infinite cyclic group with one isolated point. -/
public theorem op6439 : HomeomorphismProfile00110000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits cyclic Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V cyclic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6453. Use an elementary abelian 3-group without an apex. -/
public theorem op6453 : HomeomorphismProfile00111000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits ternary Empty
  exact ⟨V ternary Empty, t, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6456. Use an elementary abelian 3-group with an apex. -/
public theorem op6456 : HomeomorphismProfile00111000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits ternary Unit
  exact ⟨V ternary Unit, t, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6452. Use an elementary abelian 3-group with two isolated points. -/
public theorem op6452 : HomeomorphismProfile00111000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits ternary Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V ternary Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6455. Use an elementary abelian 3-group with one isolated point. -/
public theorem op6455 : HomeomorphismProfile00111000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits ternary Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V ternary Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

end TopologyByExample.OpenProblems.Solutions.ContactLimits

end _Consolidated_003

-- Source: ContactProfiles.lean
section _Consolidated_004

/-!
# Countable translation groups on connected Hausdorff spaces

Use the contact graph construction for four groups, varying commutativity and
torsion independently. The extra apex is fixed by every homeomorphism. Omitting
it gives a free action. For disconnected examples add one isolated point or a
pair that can be swapped. Neither choice changes commutativity or torsion.

This file was written by Codex (OpenAI GPT-6.3 Astra) and adapted to the shared
construction by Codex (OpenAI GPT-6), both under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ContactProfiles

open Spaces.ContactGraph HomeoGroups HomeomorphismProfiles
open Spaces.Incidence (cyclic cyclic_comm cyclic_order ternary ternary_comm ternary_torsion
  mixed mixed_noncomm mixed_order periodic periodic_noncomm periodic_order)

/-- TBE-OP-6387. Use the product of S₃ with ℤ without an apex. -/
public theorem op6387 : HomeomorphismProfile00100100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  exact ⟨V mixed Empty, P.topology, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6390. Use the product of S₃ with ℤ with an apex. -/
public theorem op6390 : HomeomorphismProfile00100100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Unit
  let := P.topology
  have r := realize P
  exact ⟨V mixed Unit, P.topology, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6386. Use the product of S₃ with ℤ with two isolated points. -/
public theorem op6386 : HomeomorphismProfile00100100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V mixed Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6389. Use the product of S₃ with ℤ with one isolated point. -/
public theorem op6389 : HomeomorphismProfile00100100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V mixed Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6421. Use a periodic nonabelian group without an apex. -/
public theorem op6421 : HomeomorphismProfile00101100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  exact ⟨V periodic Empty, P.topology, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6424. Use a periodic nonabelian group with an apex. -/
public theorem op6424 : HomeomorphismProfile00101100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Unit
  let := P.topology
  have r := realize P
  exact ⟨V periodic Unit, P.topology, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6420. Use a periodic nonabelian group with two isolated points. -/
public theorem op6420 : HomeomorphismProfile00101100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V periodic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6423. Use a periodic nonabelian group with one isolated point. -/
public theorem op6423 : HomeomorphismProfile00101100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V periodic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6445. Use the infinite cyclic group without an apex. -/
public theorem op6445 : HomeomorphismProfile00110100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  exact ⟨V cyclic Empty, P.topology, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6448. Use the infinite cyclic group with an apex. -/
public theorem op6448 : HomeomorphismProfile00110100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Unit
  let := P.topology
  have r := realize P
  exact ⟨V cyclic Unit, P.topology, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6444. Use the infinite cyclic group with two isolated points. -/
public theorem op6444 : HomeomorphismProfile00110100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V cyclic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6447. Use the infinite cyclic group with one isolated point. -/
public theorem op6447 : HomeomorphismProfile00110100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V cyclic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6461. Use an elementary abelian 3-group without an apex. -/
public theorem op6461 : HomeomorphismProfile00111100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  exact ⟨V ternary Empty, P.topology, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6464. Use an elementary abelian 3-group with an apex. -/
public theorem op6464 : HomeomorphismProfile00111100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Unit
  let := P.topology
  have r := realize P
  exact ⟨V ternary Unit, P.topology, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6460. Use an elementary abelian 3-group with two isolated points. -/
public theorem op6460 : HomeomorphismProfile00111100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V ternary Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6463. Use an elementary abelian 3-group with one isolated point. -/
public theorem op6463 : HomeomorphismProfile00111100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V ternary Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

end TopologyByExample.OpenProblems.Solutions.ContactProfiles

end _Consolidated_004

-- Source: ExtendedIncidenceProfiles.lean
section _Consolidated_005

/-!
# Eight connected incidence spaces with two orbits

The group acting on the original points determines commutativity and torsion.
Adding one point gives a global fixed point. Adding two makes a fixed-point-free
homeomorphism possible by combining a nontrivial translation with a swap.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6385. The mixed model with two extra points. -/
theorem op6385 : HomeomorphismProfile00100100001000001001000 := by
  let A := mixed.actionZ (Fin 2)
  exact ⟨mixed.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.cogZ _, A.notHfpp,
    mixed.notT2Z _, mixed.preconnectedZ _, inferInstance, mixed.noncompactZ _,
    A.notOpenOrbits (mixed.not_open_extra _)⟩

/-- TBE-OP-6388. The mixed model with one extra point. -/
theorem op6388 : HomeomorphismProfile00100100001010001001000 := by
  let A := mixed.actionZ (Fin 1)
  exact ⟨mixed.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.cogZ _, A.hfpp,
    mixed.notT2Z _, mixed.preconnectedZ _, inferInstance, mixed.noncompactZ _,
    A.notOpenOrbits (mixed.not_open_extra _)⟩

/-- TBE-OP-6419. The periodic model with two extra points. -/
theorem op6419 : HomeomorphismProfile00101100001000001001000 := by
  let A := periodic.actionZ (Fin 2)
  exact ⟨periodic.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.cogZ _, A.notHfpp,
    periodic.notT2Z _, periodic.preconnectedZ _, inferInstance, periodic.noncompactZ _,
    A.notOpenOrbits (periodic.not_open_extra _)⟩

/-- TBE-OP-6422. The periodic model with one extra point. -/
theorem op6422 : HomeomorphismProfile00101100001010001001000 := by
  let A := periodic.actionZ (Fin 1)
  exact ⟨periodic.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.cogZ _, A.hfpp,
    periodic.notT2Z _, periodic.preconnectedZ _, inferInstance, periodic.noncompactZ _,
    A.notOpenOrbits (periodic.not_open_extra _)⟩

/-- TBE-OP-6443. The cyclic model with two extra points. -/
theorem op6443 : HomeomorphismProfile00110100001000001001000 := by
  let A := cyclic.actionZ (Fin 2)
  exact ⟨cyclic.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 cyclic_comm, A.aperiodic cyclic_order, cyclic.cogZ _, A.notHfpp,
    cyclic.notT2Z _, cyclic.preconnectedZ _, inferInstance, cyclic.noncompactZ _,
    A.notOpenOrbits (cyclic.not_open_extra _)⟩

/-- TBE-OP-6446. The cyclic model with one extra point. -/
theorem op6446 : HomeomorphismProfile00110100001010001001000 := by
  let A := cyclic.actionZ (Fin 1)
  exact ⟨cyclic.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 cyclic_comm, A.aperiodic cyclic_order, cyclic.cogZ _, A.hfpp,
    cyclic.notT2Z _, cyclic.preconnectedZ _, inferInstance, cyclic.noncompactZ _,
    A.notOpenOrbits (cyclic.not_open_extra _)⟩

/-- TBE-OP-6459. The ternary model with two extra points. -/
theorem op6459 : HomeomorphismProfile00111100001000001001000 := by
  let A := ternary.actionZ (Fin 2)
  exact ⟨ternary.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 ternary_comm, A.periodic ternary_torsion, ternary.cogZ _, A.notHfpp,
    ternary.notT2Z _, ternary.preconnectedZ _, inferInstance, ternary.noncompactZ _,
    A.notOpenOrbits (ternary.not_open_extra _)⟩

/-- TBE-OP-6462. The ternary model with one extra point. -/
theorem op6462 : HomeomorphismProfile00111100001010001001000 := by
  let A := ternary.actionZ (Fin 1)
  exact ⟨ternary.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 ternary_comm, A.periodic ternary_torsion, ternary.cogZ _, A.hfpp,
    ternary.notT2Z _, ternary.preconnectedZ _, inferInstance, ternary.noncompactZ _,
    A.notOpenOrbits (ternary.not_open_extra _)⟩

end TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles

end
end _Consolidated_005

-- Source: IncidenceProfiles.lean
section _Consolidated_006

/-!
# Three noncompact uniquely homogeneous spaces

The refinement preserves the translation action and has no other homeomorphisms.
We use the existing models for three countable torsion groups. Countable dense
homogeneity would force the space to be discrete, contradicting non-Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.IncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6252. Use the product of the symmetric group on three letters with
the countable elementary abelian 2-group. -/
public theorem op6252 : HomeomorphismProfile00101110011100001001000 := by
  refine ⟨periodic.Y, inferInstance, periodic.sharpY, periodic.noncompactY, periodic.notT2Y,
    inferInstance, periodic.countableHomeomorphismGroup_Y, ?_, periodic.torsion_Y periodic_order,
    periodic.cogY, periodic.not_cdh_Y⟩
  intro h
  obtain ⟨a, b, hn⟩ := periodic_noncomm
  have he := DFunLike.congr_fun (h.out (periodic.leftY b) (periodic.leftY a)) (periodic.pt 1)
  have he' : a * (b * 1) = b * (a * 1) := congrArg (fun x ↦ (periodic.old x).val) he
  exact hn (by simpa only [mul_one] using he')

/-- TBE-OP-6263. The elementary abelian 3-group is not Boolean. -/
public theorem op6263 : HomeomorphismProfile00111110011100001001000 := by
  refine ⟨ternary.Y, inferInstance, ternary.sharpY, ternary.noncompactY, ternary.notT2Y,
    inferInstance, ternary.countableHomeomorphismGroup_Y, ternary.abelian_Y ternary_comm,
    ternary.torsion_Y ternary_torsion, ?_, ternary.cogY, ternary.not_cdh_Y⟩
  intro h
  apply ternary.nonbool ternary_nonbool
  constructor
  intro x y
  obtain ⟨f, hf, hg⟩ := h.out x y
  obtain ⟨a, rfl⟩ := ternary.leftY_surjective f
  exact ⟨left ternary.S a, hf, hg⟩

/-- TBE-OP-6265. In the Boolean group the translation from x to y also takes y to x. -/
public theorem op6265 : HomeomorphismProfile00111111011100001001000 := by
  have hc : AbelianHomeomorphismGroup boolean.Y := boolean.abelian_Y (mul_comm (G := V 2))
  have hb : BihomogeneousSpace boolean.Y := by
    constructor
    intro x y
    let b := (boolean.old y).val * (boolean.old x).val⁻¹
    refine ⟨boolean.leftY b, Point.ext ?_, Point.ext ?_⟩
    · exact show b * (boolean.old x).val = (boolean.old y).val by simp only [inv_mul_cancel_right,
        b]
    change b * (boolean.old y).val = (boolean.old x).val
    rw [← boolean_inv b]
    simp only [mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel, mul_one, b]
  exact ⟨boolean.Y, inferInstance, boolean.sharpY, boolean.noncompactY, boolean.notT2Y,
    inferInstance, boolean.countableHomeomorphismGroup_Y, hc,
    HomeoGroups.bihomogeneous_abelian_torsion, hb, boolean.cogY, boolean.not_cdh_Y⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceProfiles

end _Consolidated_006

-- Source: IncidenceSquares.lean
section _Consolidated_007

/-!
# Six homogeneous squares of incidence spaces

The two factors have the same labelled blocks. Minimal infinite closed
irreducible subsets recover the rows and columns, so a homeomorphism can
only translate each coordinate and possibly swap them. This adds a
nontrivial stabilizer while keeping the group countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Topology TopologyByExample.HomeoGroups

namespace TopologyByExample.OpenProblems.Solutions.IncidenceSquares

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6375. Square the cyclic model with the ultrafilter block topology. -/
public theorem op6375 : HomeomorphismProfile00100010001100001001000 := by
  let A := cyclic.actionW (Fin 0)
  have := A.sharp
  have := cyclic.preconnectedW (Fin 0)
  have ht := cyclic.notT2W (Fin 0)
  have h : HomeoGroups.RigidSquare (cyclic.W (Fin 0)) := square_rigid cyclic.neighboursW
  exact ⟨cyclic.W (Fin 0) × cyclic.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    (fun htors ↦ A.aperiodic cyclic_order (h.torsion_iff.mp htors)),
    square_not_cog (fun _ h ↦ cyclic.compactW (Fin 0) h) (cyclic.notCogW (Fin 0)),
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (cyclic.noncompactW (Fin 0)),
    h.homogeneous, (fun hb ↦ A.nonbool cyclic_exists_inv_ne (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6393. Square the cyclic model with the cofinite block topology. -/
public theorem op6393 : HomeomorphismProfile00100110001100001001000 := by
  let A := Model.coreAction cyclic
  have := A.sharp
  have := cyclic.preconnectedY
  have ht := cyclic.notT2Y
  have h : HomeoGroups.RigidSquare (cyclic.Y) := square_rigid cyclic.neighboursY
  exact ⟨cyclic.Y × cyclic.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    (fun htors ↦ A.aperiodic cyclic_order (h.torsion_iff.mp htors)),
    square_discrete cyclic.discreteY h,
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (cyclic.noncompactY),
    h.homogeneous, (fun hb ↦ A.nonbool cyclic_exists_inv_ne (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6411. Square the ternary model with the ultrafilter block topology. -/
public theorem op6411 : HomeomorphismProfile00101010001100001001000 := by
  let A := ternary.actionW (Fin 0)
  have := A.sharp
  have := ternary.preconnectedW (Fin 0)
  have ht := ternary.notT2W (Fin 0)
  have h : HomeoGroups.RigidSquare (ternary.W (Fin 0)) := square_rigid ternary.neighboursW
  exact ⟨ternary.W (Fin 0) × ternary.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic ternary_torsion),
    square_not_cog (fun _ h ↦ ternary.compactW (Fin 0) h) (ternary.notCogW (Fin 0)),
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (ternary.noncompactW (Fin 0)),
    h.homogeneous, (fun hb ↦ A.nonbool ternary_nonbool (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6415. Square the boolean model with the ultrafilter block topology. -/
public theorem op6415 : HomeomorphismProfile00101011001100001001000 := by
  let A := boolean.actionW (Fin 0)
  have := A.sharp
  have := boolean.preconnectedW (Fin 0)
  have ht := boolean.notT2W (Fin 0)
  have h : HomeoGroups.RigidSquare (boolean.W (Fin 0)) := square_rigid boolean.neighboursW
  exact ⟨boolean.W (Fin 0) × boolean.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic boolean_torsion),
    square_not_cog (fun _ h ↦ boolean.compactW (Fin 0) h) (boolean.notCogW (Fin 0)),
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (boolean.noncompactW (Fin 0)),
    h.bihomogeneous_iff.mpr (A.bihomogeneous boolean_inv), h.notStronglyTwo,
    h.notSlh ht⟩

/-- TBE-OP-6427. Square the ternary model with the cofinite block topology. -/
public theorem op6427 : HomeomorphismProfile00101110001100001001000 := by
  let A := Model.coreAction ternary
  have := A.sharp
  have := ternary.preconnectedY
  have ht := ternary.notT2Y
  have h : HomeoGroups.RigidSquare (ternary.Y) := square_rigid ternary.neighboursY
  exact ⟨ternary.Y × ternary.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic ternary_torsion),
    square_discrete ternary.discreteY h,
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (ternary.noncompactY),
    h.homogeneous, (fun hb ↦ A.nonbool ternary_nonbool (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6431. Square the boolean model with the cofinite block topology. -/
public theorem op6431 : HomeomorphismProfile00101111001100001001000 := by
  let A := Model.coreAction boolean
  have := A.sharp
  have := boolean.preconnectedY
  have ht := boolean.notT2Y
  have h : HomeoGroups.RigidSquare (boolean.Y) := square_rigid boolean.neighboursY
  exact ⟨boolean.Y × boolean.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic boolean_torsion),
    square_discrete boolean.discreteY h,
    h.notHfpp, not_t2Space_prod_of_left ht, inferInstance, inferInstance,
    not_compactSpace_prod_of_left (boolean.noncompactY),
    h.bihomogeneous_iff.mpr (A.bihomogeneous boolean_inv), h.notStronglyTwo,
    h.notSlh ht⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceSquares

end _Consolidated_007

-- Source: IncidenceSums.lean
section _Consolidated_008

/-!
# Separating the open orbits of incidence spaces

Take the noncompact uncountable uniquely homogeneous incidence products as first
summands and add one or two isolated points, or countably many compact incidence
spaces, to separate the open orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.IncidenceSums

open HomeoGroups HomeomorphismProfiles Spaces.Incidence

private theorem baseW (M : Model) (cdh : Prop) {ab : Prop}
    (ha : AbelianHomeomorphismGroup (M.W (Fin 0)) ↔ ab)
    (ht : TorsionHomeomorphismGroup (M.W (Fin 0))) :
    NoncompactUniquelyHomogeneousProfile ab False cdh := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := M.uncountableProductProfile_W cdh
  exact ⟨Z, z, h, c.not.mpr (M.noncompactW (Fin 0)), nt, t₁, u, a.trans ha, t.mpr ht,
    iff_false_intro (r (fun _ hk ↦ M.compactW (Fin 0) hk) (M.notCogW (Fin 0))), d⟩

private theorem baseY (M : Model) (cdh : Prop) {ab : Prop}
    (ha : AbelianHomeomorphismGroup M.Y ↔ ab) (ht : TorsionHomeomorphismGroup M.Y) :
    NoncompactUniquelyHomogeneousProfile ab True cdh := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := M.uncountableProductProfile_Y cdh
  exact ⟨Z, z, h, c.not.mpr M.noncompactY, nt, t₁, u, a.trans ha, t.mpr ht,
    iff_true_intro (k M.discreteY), d⟩

private theorem base6184 : NoncompactUniquelyHomogeneousProfile False False False :=
  baseW periodic False (iff_false_intro ((periodic.actionW (Fin 0)).noncomm periodic_noncomm))
    ((periodic.actionW (Fin 0)).periodic periodic_order)

/-- TBE-OP-6579. Add two isolated points to the witness for 6184. -/
theorem op6579 : HomeomorphismProfile00001000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6587. Add one isolated point to the witness for 6184. -/
theorem op6587 : HomeomorphismProfile00001000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6188 : NoncompactUniquelyHomogeneousProfile False False True :=
  baseW periodic True (iff_false_intro ((periodic.actionW (Fin 0)).noncomm periodic_noncomm))
    ((periodic.actionW (Fin 0)).periodic periodic_order)

/-- TBE-OP-6581. Add two isolated points to the witness for 6188. -/
theorem op6581 : HomeomorphismProfile00001000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6589. Add one isolated point to the witness for 6188. -/
theorem op6589 : HomeomorphismProfile00001000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6192 : NoncompactUniquelyHomogeneousProfile False True False :=
  baseY periodic False (iff_false_intro ((Model.coreAction periodic).noncomm periodic_noncomm))
    ((Model.coreAction periodic).periodic periodic_order)

/-- TBE-OP-6607. Add two isolated points to the witness for 6192. -/
theorem op6607 : HomeomorphismProfile00001100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6615. Add one isolated point to the witness for 6192. -/
theorem op6615 : HomeomorphismProfile00001100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6197 : NoncompactUniquelyHomogeneousProfile False True True :=
  baseY periodic True (iff_false_intro ((Model.coreAction periodic).noncomm periodic_noncomm))
    ((Model.coreAction periodic).periodic periodic_order)

/-- TBE-OP-6609. Add two isolated points to the witness for 6197. -/
theorem op6609 : HomeomorphismProfile00001100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6617. Add one isolated point to the witness for 6197. -/
theorem op6617 : HomeomorphismProfile00001100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6221 : NoncompactUniquelyHomogeneousProfile True False False :=
  baseW boolean False (iff_true_intro ((boolean.actionW (Fin 0)).comm01 (mul_comm (G := V 2))))
    ((boolean.actionW (Fin 0)).periodic boolean_torsion)

/-- TBE-OP-6631. Add two isolated points to the witness for 6221. -/
theorem op6631 : HomeomorphismProfile00011000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6635. Add one isolated point to the witness for 6221. -/
theorem op6635 : HomeomorphismProfile00011000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

/-- TBE-OP-6623. Add countably many compact components to the witness for 6221. -/
theorem op6623 : HomeomorphismProfile00011000000100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6221).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mp⟩

/-- TBE-OP-6627. Add compact components and a fixed point to the witness for 6221. -/
theorem op6627 : HomeomorphismProfile00011000000110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6221).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mp⟩

private theorem base6224 : NoncompactUniquelyHomogeneousProfile True False True :=
  baseW boolean True (iff_true_intro ((boolean.actionW (Fin 0)).comm01 (mul_comm (G := V 2))))
    ((boolean.actionW (Fin 0)).periodic boolean_torsion)

/-- TBE-OP-6633. Add two isolated points to the witness for 6224. -/
theorem op6633 : HomeomorphismProfile00011000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6637. Add one isolated point to the witness for 6224. -/
theorem op6637 : HomeomorphismProfile00011000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

/-- TBE-OP-6625. Add countably many compact components to the witness for 6224. -/
theorem op6625 : HomeomorphismProfile00011000000100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6224).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6629. Add compact components and a fixed point to the witness for 6224. -/
theorem op6629 : HomeomorphismProfile00011000000110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6224).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6236 : NoncompactUniquelyHomogeneousProfile True True False :=
  baseY boolean False (iff_true_intro ((Model.coreAction boolean).comm01 (mul_comm (G := V 2))))
    ((Model.coreAction boolean).periodic boolean_torsion)

/-- TBE-OP-6643. Add two isolated points to the witness for 6236. -/
theorem op6643 : HomeomorphismProfile00011100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6647. Add one isolated point to the witness for 6236. -/
theorem op6647 : HomeomorphismProfile00011100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6240 : NoncompactUniquelyHomogeneousProfile True True True :=
  baseY boolean True (iff_true_intro ((Model.coreAction boolean).comm01 (mul_comm (G := V 2))))
    ((Model.coreAction boolean).periodic boolean_torsion)

/-- TBE-OP-6645. Add two isolated points to the witness for 6240. -/
theorem op6645 : HomeomorphismProfile00011100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6649. Add one isolated point to the witness for 6240. -/
theorem op6649 : HomeomorphismProfile00011100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceSums

end
end _Consolidated_008

-- Source: Op6246Cone.lean
section _Consolidated_009

/-!
# TBE-OP-6246: a compact `T₁` uniquely homogeneous space without a compact-open group

The cone-dihedral space `Pt = ℤ × D∞` (see `TopologyByExample.ConeDihedral`) is a compact `T₁`,
non-Hausdorff, uniquely homogeneous space with countable, nonabelian, non-torsion homeomorphism
group, which is not a topological group in the compact-open topology and is not countable dense
homogeneous. This gives an alternative proof of the profile `00100010011100001011000` of the
homeomorphism-groups study, which was already resolved by a different witness (credited to #659).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.ConeDihedral

/-- TBE-OP-6246: there is a compact `T₁`, non-Hausdorff, uniquely homogeneous space with
countable, nonabelian, non-torsion homeomorphism group which is not a topological group in the
compact-open topology and is not countable dense homogeneous. -/
theorem homeomorphismProfile00100010011100001011000 :
    OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100010011100001011000 :=
  ⟨Pt, inferInstance, inferInstance, inferInstance, not_t2Space, inferInstance, inferInstance,
    not_abelianHomeomorphismGroup, not_torsionHomeomorphismGroup, not_compactOpenHomeoGroup,
    not_countableDenseHomogeneousSpace⟩

end TopologyByExample.ConeDihedral

end
end _Consolidated_009

-- Source: SeparableProfiles.lean
section _Consolidated_010

/-!
# Disconnected metrizable strongly 2-homogeneous spaces with torsion homeomorphism groups

Failure of countable dense homogeneity supplies a countable dense set. Strong
2-homogeneity transports one clopen separation to any pair of distinct points.
The torsion assumption then forces strong local homogeneity
(`HomeoGroups.slh_of_stronglyTwoHomogeneous_separable_metrizable_torsion_not_connected`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SeparableProfiles

open HomeoGroups HomeomorphismProfiles

private theorem obstruction {X : Type} [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X]
    [StronglyTwoHomogeneousSpace X] [TorsionHomeomorphismGroup X] (hd : ¬ PreconnectedSpace X)
    (hc : ¬ CountableDenseHomogeneousSpace X) : StronglyLocallyHomogeneousSpace X := by
  have : TopologicalSpace.SeparableSpace X := by
    by_contra hn
    exact hc ⟨fun D _ hD hdense _ _ ↦ (hn ⟨D, hD, hdense⟩).elim⟩
  exact slh_of_stronglyTwoHomogeneous_separable_metrizable_torsion_not_connected hd

/-- TBE-OP-6269. The given space would be strongly locally homogeneous. -/
theorem op6269 : ¬ HomeomorphismProfile00001011101100001100100 := by
  rintro ⟨X, _, htwo, ht, _, _, hd, hm, _, _, _, hn, hc, _⟩
  exact hn (obstruction hd hc)

/-- TBE-OP-6297. The given space would be strongly locally homogeneous. -/
theorem op6297 : ¬ HomeomorphismProfile00001011101110001100100 := by
  rintro ⟨X, _, htwo, ht, _, _, hd, hm, _, _, _, hn, hc⟩
  exact hn (obstruction hd hc)

end TopologyByExample.OpenProblems.Solutions.SeparableProfiles

end
end _Consolidated_010

-- Source: SmallTranslations.lean
section _Consolidated_011

/-!
# Metrizable group profiles with a torsion homeomorphism group

Disconnectedness and the action on pairs give total separation. The small translation
argument then forces a metrizable group with periodic homeomorphisms to be finite
(`HomeoGroups.finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SmallTranslations

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6273. The disconnected metrizable group profile without CDH is impossible. -/
theorem not_6273 : ¬ HomeomorphismProfile00001011101100011100100 := by
  rintro ⟨X, t, h2, ht, hc, _, hd, hm, _, _, _, _, _, hg⟩
  have := finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected hd
  exact hc Finite.compactSpace

/-- TBE-OP-6282. The disconnected metrizable group profile with CDH is impossible. -/
theorem not_6282 : ¬ HomeomorphismProfile00001011101100111100100 := by
  rintro ⟨X, t, h2, ht, hc, _, hd, hm, _, _, _, _, _, hg⟩
  have := finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected hd
  exact hc Finite.compactSpace

end TopologyByExample.OpenProblems.Solutions.SmallTranslations

end
end _Consolidated_011

-- Source: TbeOp6221/Final.lean
section _Consolidated_012

/-!
# TBE-OP-6221: an alternative witness

TBE-OP-6221 was first resolved by Evgenii Pavlov, whose solution and credit are
`TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6221` (a product with an
uncountable compact Boolean incidence space). The library modules
`TopologyByExample.Spaces.CosetTopologyGroup.*` give an independent, single-space witness:
the Boolean group `A^ℕ`, `A = F₂[x, x⁻¹]`, carrying a coset topology whose closed sets
are intersections of finite unions of cosets of coordinate subgroups and edge-labelled subgroups of
an asymmetric graph, together with product-nowhere-dense sets. Its homeomorphisms are exactly the
translations, every compact set is finite and the space is hyperconnected. It is kept as a second
example and earns no separate credit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open TopologyByExample.CosetTopologyGroup

/-- TBE-OP-6221 has a positive answer. -/
theorem proved : HomeomorphismProfiles.HomeomorphismProfile00011011011100001001000 := by
  have h := concrete_rigid
  exact ⟨Tau concrete.setup, inferInstance, concrete.setup.uniquelyHomogeneous h,
    concrete.setup.not_compactSpace, concrete.setup.not_t2, concrete.setup.t1,
    concrete.setup.notCountableHomeo h, concrete.setup.abelian h, concrete.setup.torsion h,
    concrete.setup.bihomogeneous h, concrete.setup.not_compactOpenHomeoGroup h,
    concrete.setup.not_cdh h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6221

end
end _Consolidated_012

-- Source: TorsionLocalOrbits.lean
section _Consolidated_013

/-!
# Impossible profiles with infinitely many open orbits

All these profiles require a T₁ space with strong local homogeneity, a torsion
homeomorphism group and infinitely many orbits. The first three conditions contradict
the fourth independently of the remaining properties.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6567. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6567 : ¬ HomeomorphismProfile00001000000101001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6568. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6568 : ¬ HomeomorphismProfile00001000000101001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6569. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6569 : ¬ HomeomorphismProfile00001000000101101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6570. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6570 : ¬ HomeomorphismProfile00001000000101101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6575. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6575 : ¬ HomeomorphismProfile00001000000111001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6576. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6576 : ¬ HomeomorphismProfile00001000000111001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6577. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6577 : ¬ HomeomorphismProfile00001000000111101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6578. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6578 : ¬ HomeomorphismProfile00001000000111101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6597. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6597 : ¬ HomeomorphismProfile00001100000101001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6598. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6598 : ¬ HomeomorphismProfile00001100000101001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6599. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6599 : ¬ HomeomorphismProfile00001100000101101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6600. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6600 : ¬ HomeomorphismProfile00001100000101101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6603. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6603 : ¬ HomeomorphismProfile00001100000111001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6604. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6604 : ¬ HomeomorphismProfile00001100000111001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6605. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6605 : ¬ HomeomorphismProfile00001100000111101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6606. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6606 : ¬ HomeomorphismProfile00001100000111101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

end TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits

end
end _Consolidated_013

-- Source: TotallySeparatedProfiles.lean
section _Consolidated_014

/-!
# Disconnected strongly 2-homogeneous spaces with continuous group operations

The action separates every pair of points by a clopen set. Continuity of the group
operations forces local compactness, which then gives strong local homogeneity
(`HomeoGroups.slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6312. The compact-open group and action force strong local homogeneity. -/
theorem op6312 : ¬ HomeomorphismProfile00001111101100001100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6313. The compact-open group and action force strong local homogeneity. -/
theorem op6313 : ¬ HomeomorphismProfile00001111101100001100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6316. The compact-open group and action force strong local homogeneity. -/
theorem op6316 : ¬ HomeomorphismProfile00001111101100011100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6317. The compact-open group and action force strong local homogeneity. -/
theorem op6317 : ¬ HomeomorphismProfile00001111101100011100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6321. The compact-open group and action force strong local homogeneity. -/
theorem op6321 : ¬ HomeomorphismProfile00001111101100101100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6322. The compact-open group and action force strong local homogeneity. -/
theorem op6322 : ¬ HomeomorphismProfile00001111101100101100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6325. The compact-open group and action force strong local homogeneity. -/
theorem op6325 : ¬ HomeomorphismProfile00001111101100111100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6326. The compact-open group and action force strong local homogeneity. -/
theorem op6326 : ¬ HomeomorphismProfile00001111101100111100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6340. The compact-open group and action force strong local homogeneity. -/
theorem op6340 : ¬ HomeomorphismProfile00001111101110001100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6341. The compact-open group and action force strong local homogeneity. -/
theorem op6341 : ¬ HomeomorphismProfile00001111101110001100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6345. The compact-open group and action force strong local homogeneity. -/
theorem op6345 : ¬ HomeomorphismProfile00001111101110101100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6346. The compact-open group and action force strong local homogeneity. -/
theorem op6346 : ¬ HomeomorphismProfile00001111101110101100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

end TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles

end
end _Consolidated_014

-- Source: TreeProfiles.lean
section _Consolidated_015

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Apply the tree incidence realisation to each model: the fan space itself gives
the countable case, and its products with the separable and nonseparable
compact Boolean factors give the uncountable cases.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TreeProfiles

open HomeoGroups Spaces.Incidence Axes BoundedAxes HomeomorphismProfiles

/-- TBE-OP-6246. Countable space with the mixed model in direction zero. -/
theorem op6246 : HomeomorphismProfile00100010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mp⟩

/-- TBE-OP-6170. Uncountable separable space with the mixed model in direction zero. -/
theorem op6170 : HomeomorphismProfile00000010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mp⟩

/-- TBE-OP-6173. Nonseparable space with the mixed model in direction zero. -/
theorem op6173 : HomeomorphismProfile00000010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_mixed_not_abelian,
    t.not.mpr fanSpace_mixed_not_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6250. Countable space with the periodic model in direction zero. -/
theorem op6250 : HomeomorphismProfile00101010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mp⟩

/-- TBE-OP-6185. Uncountable separable space with the periodic model in direction zero. -/
theorem op6185 : HomeomorphismProfile00001010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mp⟩

/-- TBE-OP-6189. Nonseparable space with the periodic model in direction zero. -/
theorem op6189 : HomeomorphismProfile00001010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr fanSpace_periodic_not_abelian,
    t.mpr fanSpace_periodic_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6254. Countable space with the cyclic model in direction zero. -/
theorem op6254 : HomeomorphismProfile00110010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_countable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mp⟩

/-- TBE-OP-6202. Uncountable separable space with the cyclic model in direction zero. -/
theorem op6202 : HomeomorphismProfile00010010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_separable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mp⟩

/-- TBE-OP-6204. Nonseparable space with the cyclic model in direction zero. -/
theorem op6204 : HomeomorphismProfile00010010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := compactTreeProfile_nonseparable cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_cyclic_abelian,
    t.not.mpr fanSpace_cyclic_not_torsion, nc, d.mpr trivial⟩

/-- TBE-OP-6258. Countable space with the ternary model in direction zero. -/
theorem op6258 : HomeomorphismProfile00111010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_countable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6214. Uncountable separable space with the ternary model in direction zero. -/
theorem op6214 : HomeomorphismProfile00011010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_separable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6218. Nonseparable space with the ternary model in direction zero. -/
theorem op6218 : HomeomorphismProfile00011010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_nonseparable ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_ternary_abelian,
    t.mpr fanSpace_ternary_torsion,
    b.not.mpr fanSpace_ternary_not_bihomogeneous, nc, d.mpr trivial⟩

/-- TBE-OP-6261. Countable space with the boolean model in direction zero. -/
theorem op6261 : HomeomorphismProfile00111011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_countable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6222. Uncountable separable space with the boolean model in direction zero. -/
theorem op6222 : HomeomorphismProfile00011011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_separable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mp⟩

/-- TBE-OP-6225. Nonseparable space with the boolean model in direction zero. -/
theorem op6225 : HomeomorphismProfile00011011011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := compactTreeProfile_nonseparable boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr fanSpace_boolean_abelian,
    t.mpr fanSpace_boolean_torsion, b.mpr fanSpace_boolean_bihomogeneous, nc, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.TreeProfiles

end
end _Consolidated_015

-- Source: UltrafilterIncidenceProfiles.lean
section _Consolidated_016

/-!
# Eleven profiles where the compact-open topology fails the group condition

Use the ultrafilter incidence topology with zero, one or two extra points.
The same translation groups as for the cofinite construction act on the core.
All compact subsets are now finite. The translation subgroup fails Hausdorff
separation, even though the whole space of homeomorphisms is T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6249. The periodic model with no extra points. -/
theorem op6249 : HomeomorphismProfile00101010011100001001000 := by
  let A := periodic.actionW (Fin 0)
  exact ⟨periodic.W (Fin 0), inferInstance, A.sharp, periodic.noncompactW _, periodic.notT2W _,
    inferInstance, A.countHomeo, A.noncomm periodic_noncomm,
    A.periodic periodic_order,
    periodic.notCogW _, periodic.not_cdh_W_zero⟩

/-- TBE-OP-6257. The ternary model with no extra points. -/
theorem op6257 : HomeomorphismProfile00111010011100001001000 := by
  let A := ternary.actionW (Fin 0)
  exact ⟨ternary.W (Fin 0), inferInstance, A.sharp, ternary.noncompactW _, ternary.notT2W _,
    inferInstance, A.countHomeo, A.comm01 ternary_comm,
    A.periodic ternary_torsion, A.nonbool ternary_nonbool,
    ternary.notCogW _, ternary.not_cdh_W_zero⟩

/-- TBE-OP-6260. The boolean model with no extra points. -/
theorem op6260 : HomeomorphismProfile00111011011100001001000 := by
  let A := boolean.actionW (Fin 0)
  have hc : AbelianHomeomorphismGroup (boolean.W (Fin 0)) := A.comm01 (mul_comm (G := V 2))
  have hb : BihomogeneousSpace (boolean.W (Fin 0)) := A.bihomogeneous boolean_inv
  exact ⟨boolean.W (Fin 0), inferInstance, A.sharp, boolean.noncompactW _, boolean.notT2W _,
    inferInstance, A.countHomeo, hc,
    HomeoGroups.bihomogeneous_abelian_torsion, hb,
    boolean.notCogW _, boolean.not_cdh_W_zero⟩

/-- TBE-OP-6367. The mixed model with two extra points. -/
theorem op6367 : HomeomorphismProfile00100000001000001001000 := by
  let A := mixed.actionW (Fin 2)
  exact ⟨mixed.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.notCogW _, A.notHfpp,
    mixed.notT2W _, mixed.preconnectedW _, inferInstance, mixed.noncompactW _,
    A.notOpenOrbits (mixed.not_open_extraW _)⟩

/-- TBE-OP-6370. The mixed model with one extra point. -/
theorem op6370 : HomeomorphismProfile00100000001010001001000 := by
  let A := mixed.actionW (Fin 1)
  exact ⟨mixed.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.notCogW _, A.hfpp,
    mixed.notT2W _, mixed.preconnectedW _, inferInstance, mixed.noncompactW _,
    A.notOpenOrbits (mixed.not_open_extraW _)⟩

/-- TBE-OP-6403. The periodic model with two extra points. -/
theorem op6403 : HomeomorphismProfile00101000001000001001000 := by
  let A := periodic.actionW (Fin 2)
  exact ⟨periodic.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.notCogW _, A.notHfpp,
    periodic.notT2W _, periodic.preconnectedW _, inferInstance, periodic.noncompactW _,
    A.notOpenOrbits (periodic.not_open_extraW _)⟩

/-- TBE-OP-6406. The periodic model with one extra point. -/
theorem op6406 : HomeomorphismProfile00101000001010001001000 := by
  let A := periodic.actionW (Fin 1)
  exact ⟨periodic.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.notCogW _, A.hfpp,
    periodic.notT2W _, periodic.preconnectedW _, inferInstance, periodic.noncompactW _,
    A.notOpenOrbits (periodic.not_open_extraW _)⟩

/-- TBE-OP-6435. The cyclic model with two extra points. -/
theorem op6435 : HomeomorphismProfile00110000001000001001000 := by
  let A := cyclic.actionW (Fin 2)
  exact ⟨cyclic.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 cyclic_comm, A.aperiodic cyclic_order, cyclic.notCogW _, A.notHfpp,
    cyclic.notT2W _, cyclic.preconnectedW _, inferInstance, cyclic.noncompactW _,
    A.notOpenOrbits (cyclic.not_open_extraW _)⟩

/-- TBE-OP-6438. The cyclic model with one extra point. -/
theorem op6438 : HomeomorphismProfile00110000001010001001000 := by
  let A := cyclic.actionW (Fin 1)
  exact ⟨cyclic.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 cyclic_comm, A.aperiodic cyclic_order, cyclic.notCogW _, A.hfpp,
    cyclic.notT2W _, cyclic.preconnectedW _, inferInstance, cyclic.noncompactW _,
    A.notOpenOrbits (cyclic.not_open_extraW _)⟩

/-- TBE-OP-6451. The ternary model with two extra points. -/
theorem op6451 : HomeomorphismProfile00111000001000001001000 := by
  let A := ternary.actionW (Fin 2)
  exact ⟨ternary.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 ternary_comm, A.periodic ternary_torsion, ternary.notCogW _, A.notHfpp,
    ternary.notT2W _, ternary.preconnectedW _, inferInstance, ternary.noncompactW _,
    A.notOpenOrbits (ternary.not_open_extraW _)⟩

/-- TBE-OP-6454. The ternary model with one extra point. -/
theorem op6454 : HomeomorphismProfile00111000001010001001000 := by
  let A := ternary.actionW (Fin 1)
  exact ⟨ternary.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 ternary_comm, A.periodic ternary_torsion, ternary.notCogW _, A.hfpp,
    ternary.notT2W _, ternary.preconnectedW _, inferInstance, ternary.noncompactW _,
    A.notOpenOrbits (ternary.not_open_extraW _)⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles

end
end _Consolidated_016

-- Source: UncountableIncidence.lean
section _Consolidated_017

/-!
# Uncountable uniquely homogeneous incidence spaces

Apply the uncountable product realisation to the compact, cofinite block and
ultrafilter block incidence spaces of the models, choosing the separable or the
nonseparable Boolean factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UncountableIncidence

open Set TopologicalSpace HomeoGroups Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6176. The separable factor with the compact mixed model. -/
theorem op6176 : HomeomorphismProfile00000110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := mixed.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (mixed.compactSpace_X), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (mixed.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6180. The nonseparable factor with the compact mixed model. -/
theorem op6180 : HomeomorphismProfile00000110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := mixed.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (mixed.compactSpace_X), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (mixed.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6193. The separable factor with the compact periodic model. -/
theorem op6193 : HomeomorphismProfile00001110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (periodic.compactSpace_X), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (periodic.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6198. The nonseparable factor with the compact periodic model. -/
theorem op6198 : HomeomorphismProfile00001110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (periodic.compactSpace_X), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (periodic.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6207. The separable factor with the compact cyclic model. -/
theorem op6207 : HomeomorphismProfile00010110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cyclic.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (cyclic.compactSpace_X), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (cyclic.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6210. The nonseparable factor with the compact cyclic model. -/
theorem op6210 : HomeomorphismProfile00010110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cyclic.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (cyclic.compactSpace_X), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (cyclic.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6229. The separable factor with the compact ternary model. -/
theorem op6229 : HomeomorphismProfile00011110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (ternary.compactSpace_X), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (ternary.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6233. The nonseparable factor with the compact ternary model. -/
theorem op6233 : HomeomorphismProfile00011110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (ternary.compactSpace_X), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (ternary.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6237. The separable factor with the compact boolean model. -/
theorem op6237 : HomeomorphismProfile00011111011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (boolean.compactSpace_X), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp boolean_torsion),
    b.mpr (bihomogeneous boolean_inv),
    k (boolean.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6241. The nonseparable factor with the compact boolean model. -/
theorem op6241 : HomeomorphismProfile00011111011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (boolean.compactSpace_X), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp boolean_torsion),
    b.mpr (bihomogeneous boolean_inv),
    k (boolean.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6184. The separable factor with the ultrafilter periodic model. -/
theorem op6184 : HomeomorphismProfile00001010011100001001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := periodic.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6188. The nonseparable factor with the ultrafilter periodic model. -/
theorem op6188 : HomeomorphismProfile00001010011100101001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := periodic.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6213. The separable factor with the ultrafilter ternary model. -/
theorem op6213 : HomeomorphismProfile00011010011100001001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := ternary.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6217. The nonseparable factor with the ultrafilter ternary model. -/
theorem op6217 : HomeomorphismProfile00011010011100101001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := ternary.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6221. The separable factor with the ultrafilter boolean model. -/
theorem op6221 : HomeomorphismProfile00011011011100001001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := boolean.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6224. The nonseparable factor with the ultrafilter boolean model. -/
theorem op6224 : HomeomorphismProfile00011011011100101001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := boolean.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6192. The separable factor with the cofinite block periodic model. -/
theorem op6192 : HomeomorphismProfile00001110011100001001000 := by
  let A := Model.coreAction periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mp⟩

/-- TBE-OP-6197. The nonseparable factor with the cofinite block periodic model. -/
theorem op6197 : HomeomorphismProfile00001110011100101001000 := by
  let A := Model.coreAction periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mpr trivial⟩

/-- TBE-OP-6228. The separable factor with the cofinite block ternary model. -/
theorem op6228 : HomeomorphismProfile00011110011100001001000 := by
  let A := Model.coreAction ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mp⟩

/-- TBE-OP-6232. The nonseparable factor with the cofinite block ternary model. -/
theorem op6232 : HomeomorphismProfile00011110011100101001000 := by
  let A := Model.coreAction ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mpr trivial⟩

/-- TBE-OP-6236. The separable factor with the cofinite block boolean model. -/
theorem op6236 : HomeomorphismProfile00011111011100001001000 := by
  let A := Model.coreAction boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mp⟩

/-- TBE-OP-6240. The nonseparable factor with the cofinite block boolean model. -/
theorem op6240 : HomeomorphismProfile00011111011100101001000 := by
  let A := Model.coreAction boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.UncountableIncidence

end
end _Consolidated_017
