/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ThinTopology
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Order.Filter.AtTopBot.Finset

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
  simp [meet2]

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
    val_x0 := by simp
    val_outside := fun x hx ↦ by
      have hne : x ≠ H.x0 := by simpa using hx
      simp [hne]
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
        simp [f, h0P, st.val_x0]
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
  have hmx : t • x ∈ P := by simp [P]
  have hmy : t • y ∈ P := by simp [P]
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
        · simp at h2
        · rfl
      subst hp'; subst hq'
      exact hno ((H.edge_smul t x y).mp ht))
  have hsubP : P ⊆ st'.dom := hdomP.symm ▸ Finset.subset_union_right
  have hmx : t • x ∈ P := by simp [P]
  have hmy : t • y ∈ P := by simp [P]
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
  have hmatch0 : MatchDominates st0.val z x T := by simpa [MatchDominates, hval0] using hmatch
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
    have h1T : u₁ ∈ T := by by_contra h; simp only [h, ↓reduceIte] at h0; simp at h0
    have h2T : u₂ ∈ T := by by_contra h; simp only [h, ↓reduceIte] at h2; simp at h2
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
    simp [newVal, hm]
  have hA2 : ∀ d ∈ st0.dom, newVal (a⁻¹ • d) = st0.val d := fun d hd ↦ by
    have hm : a⁻¹ • d ∈ A2 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    have hn1 : a⁻¹ • d ∉ A1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).1 heq
    simp [newVal, hn1, hm]
  have hB1 : ∀ d ∈ st0.dom, newVal (b • d) = st0.val d := fun d hd ↦ by
    have hm : b • d ∈ B1 := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    have hn1 : b • d ∉ A1 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.1 heq
    have hn2 : b • d ∉ A2 := by
      rintro h; obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp h
      exact (hpairNe d₁ hd₁ d hd).2.2.2.1 heq
    simp [newVal, hn1, hn2, hm]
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
    simp [newVal, hn1, hn2, hn3, hm]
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
    simp [newVal, hn1, hn2, hn3, hn4]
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
      · rw [hp0_val] at h0; simp at h0)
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
  simp [k]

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
    rw [hseq_succ k, hk]; simp [doTask, hmatch_k]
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
    simp [c, hno]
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
      rw [hk]; simp [doTask, hxy]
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
      rw [hk]; simp [doTask, hcond]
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
      rw [hk]; simp [doTask, ht]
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
    · subst hxy; simp [H.edge_irrefl]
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
        · simp [U, P.val_x0]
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
            simpa [k, P.enumG_zero] using this)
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
  have h0U : H.x0 ∈ {x : H.X | P.c x ⊆ {0}} := by simp [P.val_x0]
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
  one_smul x := by change (if false then -x else x) + 0 = x; simp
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
    cases a; cases b; simp_all

private instance : Infinite DInf :=
  Infinite.of_injective (fun n : ℤ ↦ (⟨false, n⟩ : DInf)) fun _ _ h ↦ by injection h

private def trans (k : ℤ) : DInf := ⟨false, k⟩
private def refl (k : ℤ) : DInf := ⟨true, k⟩

private theorem trans_smul (k x : ℤ) : trans k • x = x + k := by simp [trans, smul_def]
private theorem refl_smul (k x : ℤ) : refl k • x = -x + k := by simp [refl, smul_def]

private theorem trans_inv (k : ℤ) : (trans k)⁻¹ = trans (-k) := rfl
private theorem trans_mul (a b : ℤ) : trans a * trans b = trans (b + a) := by
  change DInf.mk (xor false false) ((if false then -b else b) + a) = DInf.mk false (b + a)
  simp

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
      refine ⟨by simp, ?_⟩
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
    simp [DInf.trans_smul, DInf.refl_smul] at hcomm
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
    simp
  mul_smul a b p := by
    cases a; cases b; cases p
    change (_ + (_ + _), (_ * _) • _) = ((_ + _) + _, _ • (_ • _))
    simp [mul_smul]; ring

private theorem smul_def (a : ZDInf) (p : ℤ × ℤ) :
    a • p = (p.1 + a.dx, a.dy • p.2) := rfl

private instance : Countable ZDInf :=
  Function.Injective.countable (f := fun a : ZDInf ↦ (a.dx, a.dy)) fun a b h ↦ by
    cases a; cases b; simp_all

private instance : Infinite ZDInf :=
  Infinite.of_injective (fun n : ℤ ↦ (⟨n, 1⟩ : ZDInf)) fun _ _ h ↦ by injection h

private def transX (k : ℤ) : ZDInf := ⟨k, 1⟩

private theorem transX_smul (k : ℤ) (p : ℤ × ℤ) :
    transX k • p = (p.1 + k, p.2) := by
  simp [transX, smul_def]

private theorem transX_inv (k : ℤ) : (transX k)⁻¹ = transX (-k) := by
  change ZDInf.mk (-k) (1⁻¹) = ZDInf.mk (-k) 1
  simp

private theorem transX_mul (a b : ℤ) : transX a * transX b = transX (a + b) := by
  change ZDInf.mk (a + b) (1 * 1) = ZDInf.mk (a + b) 1
  simp

private theorem transX_comm (t : ZDInf) (k : ℤ) : t * transX k = transX k * t := by
  cases t with | mk a g =>
  change ZDInf.mk (a + k) (g * 1) = ZDInf.mk (k + a) (1 * g)
  simp [add_comm]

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
      · simpa using h1
      · simpa using h2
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
    simp [hf0] at h
    exact h.symm
  have hy0 : gy.shift = 0 := by
    have h := hgy 0
    change (f (0, 0)).2 = (if gy.sgn then -0 else 0) + gy.shift at h
    simp [hf0] at h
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
          Or.inl (by simp [ZDInf.smul_def]; omega)⟩
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inr (by simp [ZDInf.smul_def]; omega)⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inl (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inl (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inr (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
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
          Or.inl (by simp [ZDInf.smul_def]; omega)⟩
      · exact Or.inl ⟨by simp [ZDInf.smul_def, DInf.smul_def]; omega,
          Or.inr (by simp [ZDInf.smul_def]; omega)⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inl (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inl (Or.inr (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
          Or.inr (Or.inl (by simp [ZDInf.smul_def, DInf.smul_def]; omega))⟩
      · exact Or.inr ⟨by simp [ZDInf.smul_def]; omega,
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
      simp [ZDInf.transX_smul] at hle; omega
    · intro h
      have hle := Finset.le_sup (f := fun d : ℤ × ℤ ↦ d.1.natAbs) h
      simp [ZDInf.transX_smul] at hle; omega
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
    · exact ⟨(), sy, fun p ↦ by simpa using hxy p⟩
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
      · left; simpa using hf (3 * R, 3 * R)
      · right; simpa using hf (3 * R, 3 * R)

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
    simp [DInf.trans_smul, DInf.refl_smul] at hcomm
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
        simp [DInf.refl_smul]
      have hb : Homeomorph.refl (ℤ × ℤ) (0, 0) = (0, 0) := rfl
      exact h1.unique ha hb
    have h01 := congrArg (fun f : (ℤ × ℤ) ≃ₜ (ℤ × ℤ) ↦ (f (0, 1)).2) hrefl
    change DInf.refl 0 • (1 : ℤ) = (1 : ℤ) at h01
    simp [DInf.refl_smul] at h01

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
