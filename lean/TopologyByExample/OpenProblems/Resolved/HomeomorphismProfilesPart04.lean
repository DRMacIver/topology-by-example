/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Integers
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.PermBinary
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.PermIntegers
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Ternary
import TopologyByExample.Spaces.SparseTwin011
import TopologyByExample.Spaces.VanMill.Main
import TopologyByExample.Theorems.TinyBundle063

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart04`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The graph data, the tree, the four example graphs and the facts about permutations
were factored out by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

-- Source: AgyHomeo2VanMillThin.lean
section _Consolidated_001

/-!
# Uniquely homogeneous non-compact non-metrizable Hausdorff non-CDH non-COG spaces via
# `VanMill.Carrier × (G, τ_thin)`

This file proves four D4 `HomeomorphismProfiles` open problems (`TBE-OP-6171`, `TBE-OP-6186`,
`TBE-OP-6203`, `TBE-OP-6215`): noncompact, nonmetrizable, Hausdorff, uniquely homogeneous,
non-CDH spaces whose compact-open homeomorphism group fails to be a topological group (`-COG`),
realizing four uncountable homeomorphism group classes:

- `TBE-OP-6171`: nonabelian nontorsion (`VanMill.Carrier × (Equiv.Perm (Fin 3) × ℤ, τ_thin)`).
- `TBE-OP-6186`: nonabelian torsion
  (`VanMill.Carrier × (Equiv.Perm (Fin 3) × (ℕ →₀ ZMod 2), τ_thin)`).
- `TBE-OP-6203`: abelian nontorsion (`VanMill.Carrier × (ℤ, τ_thin)`).
- `TBE-OP-6215`: abelian torsion, not bihomogeneous (`VanMill.Carrier × (ℕ →₀ ZMod 3, τ_thin)`).

The second factor `(G, τ_thin)` is constructed via a 4-color 2-way contact Cayley graph engine
refined by `ThinTopology` so that every compact subset of `(G, τ_thin)` is finite while central
discontinuity nets `disA D, disB D → 1` have `disA D * disB D` escaping `{x | c x ⊆ {0}}`.
To split `Homeo(VanMill.Carrier × G)` without discrete `Homeo(G)`, we prove in ZFC using
`VanMill.exists_univ_of_countable_overlaps` that every continuous map from `VanMill.Carrier`
into a countable `T₁` space is constant.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov, who reviews it and is responsible for it.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.Spaces TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Solutions.Cayley

/-! ### Part 1: 4-color 2-way contact graph engine for countable groups -/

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
  unfold pick1; split_ifs
  · exact legal_sing0
  · exact legal_sing2
  · exact legal_sing3
  · exact legal_sing1

private theorem pick1_subset {A : Finset (Fin 4)} (hA : Legal A) : pick1 A ⊆ A := by
  unfold pick1; split_ifs with h0 h2 h3
  · rw [h0]
  · rw [h2]
  · rw [h3]
  · rcases hA.2.2 with h1 | rfl | rfl | rfl
    · exact Finset.singleton_subset_iff.mpr h1
    · exact (h0 rfl).elim
    · exact (h2 rfl).elim
    · exact (h3 rfl).elim

private theorem pick1_sing1 : pick1 {1} = {1} := by decide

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

namespace RegularGraphData

variable {H : RegularGraphData}

private def Edge (H : RegularGraphData) (x y : H.G) : Prop :=
  H.IsGen (x⁻¹ * y)

private theorem edge_irrefl (H : RegularGraphData) (x : H.G) : ¬H.Edge x x := by
  simpa only [Edge, inv_mul_cancel] using H.one_not_gen

private theorem edge_symm (H : RegularGraphData) {x y : H.G} (h : H.Edge x y) : H.Edge y x := by
  have h1 := H.gen_inv _ h
  simpa only [Edge, mul_inv_rev, inv_inv] using h1

private theorem edge_mul_left (H : RegularGraphData) (g x y : H.G) :
    H.Edge (g * x) (g * y) ↔ H.Edge x y := by
  simp only [Edge, mul_inv_rev, mul_assoc, inv_mul_cancel_left]

private theorem edge_mul_right (H : RegularGraphData) (x y p : H.G) :
    H.Edge (x * p) (y * p) ↔ H.Edge x y := by
  change H.IsGen ((x * p)⁻¹ * (y * p)) ↔ H.IsGen (x⁻¹ * y)
  have heq : (x * p)⁻¹ * (y * p) = p⁻¹ * (x⁻¹ * y) * p := by
    simp only [mul_inv_rev, mul_assoc]
  rw [heq]
  exact H.gen_conj (x⁻¹ * y) p

private def Compat (H : RegularGraphData) (c : H.G → Finset (Fin 4)) : Prop :=
  ∀ p q : H.G, H.Edge p q →
    (0 : Fin 4) ∈ c p → (2 : Fin 4) ∈ c q →
    ¬(isContactSing (c p) ∨ isContactSing (c q))

private structure State (H : RegularGraphData) where
  dom : Finset H.G
  val : H.G → Finset (Fin 4)
  one_mem : (1 : H.G) ∈ dom
  val_one : val 1 = {0}
  val_outside : ∀ x, x ∉ dom → val x = {1}
  val_reserved : ∀ x ∈ H.Reserved, val x = {1}
  legal : ∀ x, Legal (val x)
  compat : H.Compat val

private def State.Extends (st₁ st₂ : H.State) : Prop :=
  st₁.dom ⊆ st₂.dom ∧ ∀ x ∈ st₁.dom, st₂.val x = st₁.val x

private theorem State.extends_refl (st : H.State) : st.Extends st :=
  ⟨Finset.Subset.rfl, fun _ _ ↦ rfl⟩

private theorem State.extends_trans {s₁ s₂ s₃ : H.State}
    (h12 : s₁.Extends s₂) (h23 : s₂.Extends s₃) : s₁.Extends s₃ :=
  ⟨h12.1.trans h23.1, fun x hx ↦ (h23.2 x (h12.1 hx)).trans (h12.2 x hx)⟩

private def initState (H : RegularGraphData) : H.State :=
  { dom := {1}
    val := fun x ↦ if x = 1 then {0} else {1}
    one_mem := Finset.mem_singleton_self 1
    val_one := by simp only [↓reduceIte, Fin.isValue]
    val_outside := fun x hx ↦ by
      have hne : x ≠ 1 := by simpa only [ne_eq, Finset.mem_singleton] using hx
      simp only [hne, ↓reduceIte, Fin.isValue]
    val_reserved := fun x hx ↦ by
      have hne : x ≠ 1 := fun h ↦ H.one_not_reserved (h ▸ hx)
      simp only [hne, ↓reduceIte, Fin.isValue]
    legal := fun x ↦ by split_ifs; exacts [legal_sing0, legal_sing1]
    compat := fun p q _ _ hq _ ↦ by
      change (2 : Fin 4) ∈ (if q = 1 then ({0} : Finset (Fin 4)) else {1}) at hq
      split_ifs at hq <;> simp at hq }

private theorem extend_isolated (H : RegularGraphData) (st : H.State)
    (P : Finset H.G) (newVal : H.G → Finset (Fin 4))
    (hdisj : ∀ x ∈ P, x ∉ st.dom)
    (hres : ∀ x ∈ P, x ∈ H.Reserved → newVal x = {1})
    (hnoEdge : ∀ x ∈ P, ∀ d ∈ st.dom, H.Edge x d → newVal x = {1})
    (hleg : ∀ x ∈ P, Legal (newVal x))
    (hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q))) :
    ∃ st' : H.State, st.Extends st' ∧ st'.dom = st.dom ∪ P ∧ ∀ x ∈ P, st'.val x = newVal x := by
  classical
  let f : H.G → Finset (Fin 4) := fun x ↦ if x ∈ P then newVal x else st.val x
  have h1P : (1 : H.G) ∉ P := fun h ↦ hdisj 1 h st.one_mem
  refine ⟨{
    dom := st.dom ∪ P
    val := f
    one_mem := Finset.mem_union_left P st.one_mem
    val_one := by simp only [h1P, ↓reduceIte, st.val_one, Fin.isValue, f]
    val_outside := fun x hx ↦ by
      rw [Finset.mem_union] at hx; push Not at hx
      simp only [hx.2, ↓reduceIte, st.val_outside x hx.1, Fin.isValue, f]
    val_reserved := fun x hx ↦ by
      by_cases hxP : x ∈ P
      · simp only [hxP, ↓reduceIte, hres x hxP hx, Fin.isValue, f]
      · simp only [hxP, ↓reduceIte, st.val_reserved x hx, Fin.isValue, f]
    legal := fun x ↦ by
      by_cases hxP : x ∈ P
      · simp only [hxP, ↓reduceIte, hleg x hxP, f]
      · simp only [hxP, ↓reduceIte, st.legal x, f]
    compat := fun p q he h0 h2 hsing ↦ by
      by_cases hp : p ∈ P <;> by_cases hq : q ∈ P
      · simp only [f, hp, hq, ↓reduceIte] at h0 h2 hsing
        exact hcompP p hp q hq he h0 h2 hsing
      · simp only [f, hp, hq, ↓reduceIte] at h0 h2 hsing
        by_cases hqd : q ∈ st.dom
        · rw [hnoEdge p hp q hqd he] at h0; simp only [Fin.isValue, Finset.mem_singleton,
            zero_ne_one] at h0
        · rw [st.val_outside q hqd] at h2; simp only [Fin.isValue, Finset.mem_singleton,
            Fin.reduceEq] at h2
      · simp only [f, hp, hq, ↓reduceIte] at h0 h2 hsing
        by_cases hpd : p ∈ st.dom
        · rw [hnoEdge q hq p hpd (H.edge_symm he)] at h2; simp only [Fin.isValue,
            Finset.mem_singleton, Fin.reduceEq] at h2
        · rw [st.val_outside p hpd] at h0; simp only [Fin.isValue, Finset.mem_singleton,
            zero_ne_one] at h0
      · simp only [f, hp, hq, ↓reduceIte] at h0 h2 hsing
        exact st.compat p q he h0 h2 hsing
  }, ⟨Finset.subset_union_left, fun x hx ↦ by
    have hxP : x ∉ P := fun h ↦ hdisj x h hx
    simp only [hxP, ↓reduceIte, f]⟩, rfl, fun x hx ↦ by simp only [hx, ↓reduceIte, f]⟩

private theorem step_ensure (H : RegularGraphData) (st : H.State) (S : Finset H.G) :
    ∃ st' : H.State, st.Extends st' ∧ S ⊆ st'.dom ∧ ∀ x, st'.val x = st.val x := by
  classical
  refine ⟨{
    dom := st.dom ∪ S
    val := st.val
    one_mem := Finset.mem_union_left S st.one_mem
    val_one := st.val_one
    val_outside := fun x hx ↦ st.val_outside x (fun h ↦ hx (Finset.mem_union_left S h))
    val_reserved := st.val_reserved
    legal := st.legal
    compat := st.compat
  }, ⟨Finset.subset_union_left, fun _ _ ↦ rfl⟩, Finset.subset_union_right, fun _ ↦ rfl⟩

private theorem step_t2 (H : RegularGraphData) (st : H.State) {x y : H.G} (hxy : x ≠ y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ st'.val (t * x) = {0} ∧ st'.val (t * y) = {3} := by
  classical
  obtain ⟨t, htxD, htyD, htxR, htyR, htxE, htyE⟩ := H.avoid_pair st.dom x y
  have hne : t * x ≠ t * y := fun h ↦ hxy (mul_left_cancel h)
  let P : Finset H.G := {t * x, t * y}
  let newVal : H.G → Finset (Fin 4) := fun v ↦ if v = t * x then {0} else {3}
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro _ _ _ _ _ _ h2
    simp only [newVal] at h2
    split_ifs at h2 <;> simp at h2
  obtain ⟨st', hext, hdom, hval⟩ := H.extend_isolated st P newVal
    (fun v hv ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl <;> assumption)
    (fun v hv hvR ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl
      · exact (htxR hvR).elim
      · exact (htyR hvR).elim)
    (fun v hv d hd he ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl
      · exact (htxE d hd (H.edge_symm he)).elim
      · exact (htyE d hd (H.edge_symm he)).elim)
    (fun v _ ↦ by simp only [newVal]; split_ifs; exacts [legal_sing0, legal_sing3])
    hcompP
  have hsubP : P ⊆ st'.dom := hdom.symm ▸ Finset.subset_union_right
  refine ⟨st', t, hext, hsubP (by simp [P]), hsubP (by simp [P]), ?_, ?_⟩
  · rw [hval (t * x) (by simp [P])]; simp [newVal]
  · rw [hval (t * y) (by simp [P])]; simp [newVal, hne.symm]

private theorem step_sep (H : RegularGraphData) (st : H.State) {x y : H.G}
    (hxy : x ≠ y) (hno : ¬H.Edge x y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ st'.val (t * x) = {0} ∧ st'.val (t * y) = {2} := by
  classical
  obtain ⟨t, htxD, htyD, htxR, htyR, htxE, htyE⟩ := H.avoid_pair st.dom x y
  have hne : t * x ≠ t * y := fun h ↦ hxy (mul_left_cancel h)
  have hnoT : ¬H.Edge (t * x) (t * y) := by rwa [H.edge_mul_left]
  let P : Finset H.G := {t * x, t * y}
  let newVal : H.G → Finset (Fin 4) := fun v ↦ if v = t * x then {0} else {2}
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq he h0 h2 _
    simp only [P, Finset.mem_insert, Finset.mem_singleton] at hp hq
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
    · exact H.edge_irrefl _ he
    · exact hnoT he
    · simp only [Fin.isValue, hne.symm, ↓reduceIte, Finset.mem_singleton, Fin.reduceEq,
        newVal] at h0
    · exact H.edge_irrefl _ he
  obtain ⟨st', hext, hdom, hval⟩ := H.extend_isolated st P newVal
    (fun v hv ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl <;> assumption)
    (fun v hv hvR ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl
      · exact (htxR hvR).elim
      · exact (htyR hvR).elim)
    (fun v hv d hd he ↦ by
      simp only [P, Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl
      · exact (htxE d hd (H.edge_symm he)).elim
      · exact (htyE d hd (H.edge_symm he)).elim)
    (fun v _ ↦ by simp only [newVal]; split_ifs; exacts [legal_sing0, legal_sing2])
    hcompP
  have hsubP : P ⊆ st'.dom := hdom.symm ▸ Finset.subset_union_right
  refine ⟨st', t, hext, hsubP (by simp [P]), hsubP (by simp [P]), ?_, ?_⟩
  · rw [hval (t * x) (by simp [P])]; simp [newVal]
  · rw [hval (t * y) (by simp [P])]; simp [newVal, hne.symm]

private theorem step_meet (H : RegularGraphData) (st : H.State) (x y : H.G) (T : Finset H.G)
    (hedge : H.Edge x y) :
    ∃ (st' : H.State) (z : H.G), st.Extends st' ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ t * z ∈ st'.dom) ∧
      (∀ t ∈ T, st'.val (t * z) = meet2 (st'.val (t * x)) (st'.val (t * y))) := by
  classical
  let pre : Finset H.G := T.image (· * x) ∪ T.image (· * y)
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st pre
  obtain ⟨z, hdisj, hres, hnoE⟩ := H.avoid_pt st0.dom T
  let P : Finset H.G := T.image (· * z)
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    meet2 (st0.val ((v * z⁻¹) * x)) (st0.val ((v * z⁻¹) * y))
  have hnewVal_eq : ∀ t : H.G, newVal (t * z) = meet2 (st0.val (t * x)) (st0.val (t * y)) := by
    intro t; simp only [mul_inv_cancel_right, newVal]
  have hlegP : ∀ v ∈ P, Legal (newVal v) := by
    intro v hv
    obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp hv
    rw [hnewVal_eq t]
    refine meet2_legal ?_
    rintro ⟨h0 | h0, h2 | h2⟩
    · rw [h0] at h2; exact absurd h2 (by decide)
    · exact st0.compat _ _ ((H.edge_mul_left t x y).mpr hedge)
        (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
    · exact st0.compat _ _ (H.edge_symm ((H.edge_mul_left t x y).mpr hedge))
        (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
    · rw [h0] at h2; exact absurd h2 (by decide)
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq _ _ _ hsing
    obtain ⟨t₁, _, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨t₂, _, rfl⟩ := Finset.mem_image.mp hq
    rw [hnewVal_eq t₁, hnewVal_eq t₂] at hsing
    rcases hsing with h | h
    · exact not_isContactSing_meet2 _ _ h
    · exact not_isContactSing_meet2 _ _ h
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htT)
    (fun u hu huR ↦ by
      obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
      exact (hres t htT huR).elim)
    (fun u hu d hd he ↦ by
      obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
      exact (hnoE t htT d hd (H.edge_symm he)).elim)
    hlegP hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, z, State.extends_trans hext0 hext1, fun t htT ↦ ?_, fun t htT ↦ ?_⟩
  · have hx0 : t * x ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    have hy0 : t * y ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    exact ⟨hext1.1 hx0, hext1.1 hy0, hsubP (Finset.mem_image.mpr ⟨t, htT, rfl⟩)⟩
  · have hx0 : t * x ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    have hy0 : t * y ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    rw [hext1.2 _ hx0, hext1.2 _ hy0,
      hval (t * z) (Finset.mem_image.mpr ⟨t, htT, rfl⟩), hnewVal_eq t]

private def MatchDominates (c : H.G → Finset (Fin 4)) (z x : H.G) (T : Finset H.G) : Prop :=
  ∀ u ∈ T, (1 : Fin 4) ∈ c (u * z) ∧
    (c (u * x) = {0} → (0 : Fin 4) ∈ c (u * z)) ∧
    (c (u * x) = {2} → (2 : Fin 4) ∈ c (u * z)) ∧
    (c (u * x) = {3} → (3 : Fin 4) ∈ c (u * z))

private theorem step_close (H : RegularGraphData) (st : H.State) (z x : H.G) (S T : Finset H.G)
    (hmatch : MatchDominates st.val z x T) :
    ∃ (st' : H.State) (w : H.G), st.Extends st' ∧
      (∀ u ∈ S ∪ T, u * w ∈ st'.dom) ∧
      (∀ s ∈ S, s * z ∈ st'.dom ∧ st'.val (s * w) ⊆ st'.val (s * z)) ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val (t * x)) := by
  classical
  let pre : Finset H.G := S.image (· * z) ∪ T.image (· * x)
  obtain ⟨st0, hext0, hpre, hval0⟩ := H.step_ensure st pre
  have hmatch0 : MatchDominates st0.val z x T := by simpa only [MatchDominates, hval0,
      Fin.isValue] using hmatch
  let U : Finset H.G := S ∪ T
  obtain ⟨w, hdisj, hres, hnoE⟩ := H.avoid_pt st0.dom U
  let P : Finset H.G := U.image (· * w)
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    let u := v * w⁻¹
    if u ∈ T then pick1 (st0.val (u * x)) else pick1 (st0.val (u * z))
  have hnewVal_eq : ∀ u : H.G, newVal (u * w) =
      if u ∈ T then pick1 (st0.val (u * x)) else pick1 (st0.val (u * z)) := by
    intro u; simp only [mul_inv_cancel_right, newVal]
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq he h0 h2 _
    obtain ⟨u₁, _, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨u₂, _, rfl⟩ := Finset.mem_image.mp hq
    have htx : H.Edge (u₁ * x) (u₂ * x) :=
      (H.edge_mul_right u₁ u₂ x).mpr ((H.edge_mul_right u₁ u₂ w).mp he)
    have htz : H.Edge (u₁ * z) (u₂ * z) :=
      (H.edge_mul_right u₁ u₂ z).mpr ((H.edge_mul_right u₁ u₂ w).mp he)
    rw [hnewVal_eq u₁] at h0
    rw [hnewVal_eq u₂] at h2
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
    (fun u hu huR ↦ by
      obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu
      exact (hres t htU huR).elim)
    (fun u hu d hd he ↦ by
      obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu
      exact (hnoE t htU d hd (H.edge_symm he)).elim)
    (fun v hv ↦ by
      obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hv
      rw [hnewVal_eq u]; split_ifs <;> exact pick1_legal _)
    hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, w, State.extends_trans hext0 hext1,
    fun u hu ↦ hsubP (Finset.mem_image.mpr ⟨u, hu, rfl⟩), fun s hs ↦ ?_, fun t ht ↦ ?_⟩
  · have hsz0 : s * z ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨s, hs, rfl⟩))
    refine ⟨hext1.1 hsz0, ?_⟩
    rw [hext1.2 _ hsz0, hval (s * w) (Finset.mem_image.mpr ⟨s, Finset.mem_union_left _ hs, rfl⟩),
      hnewVal_eq s]
    by_cases hsT : s ∈ T
    · simp only [hsT, ↓reduceIte]
      unfold pick1; split_ifs with h0 h2 h3
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.1 h0)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.1 h2)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.2 h3)
      · exact Finset.singleton_subset_iff.mpr (hmatch0 s hsT).1
    · simp only [hsT, ↓reduceIte]
      exact pick1_subset (st0.legal _)
  · have htx0 : t * x ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))
    refine ⟨hext1.1 htx0, ?_⟩
    rw [hext1.2 _ htx0, hval (t * w) (Finset.mem_image.mpr ⟨t, Finset.mem_union_right _ ht, rfl⟩),
      hnewVal_eq t]
    simp only [ht, ↓reduceIte]
    exact pick1_subset (st0.legal _)


private theorem step_discont (H : RegularGraphData)
    (hEsc : HasEscapingProducts H.IsGen H.Reserved) (st : H.State) (D : Finset H.G) :
    ∃ (st' : H.State) (a b : H.G), st.Extends st' ∧
      (∀ t : H.G, t * a = a * t) ∧ (∀ t : H.G, t * b = b * t) ∧
      (∀ d ∈ D, d ∈ st'.dom ∧ a * d ∈ st'.dom ∧ b * d ∈ st'.dom ∧
        st'.val (a * d) = st'.val d ∧ st'.val (b * d) = st'.val d) ∧
      a * b ∈ st'.dom ∧ st'.val (a * b) = {1} := by
  classical
  obtain ⟨st0, hext0, hD0, _⟩ := H.step_ensure st D
  obtain ⟨a, b, ha_c, hb_c, habD, habR, hd1, hd2⟩ := hEsc st0.dom
  let A : Finset H.G := st0.dom.image (a * ·)
  let B : Finset H.G := st0.dom.image (b * ·)
  let p0 : H.G := a * b
  let P : Finset H.G := A ∪ B ∪ {p0}
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if v ∈ A then st0.val (a⁻¹ * v)
    else if v ∈ B then st0.val (b⁻¹ * v)
    else {1}
  have hA_val : ∀ d ∈ st0.dom, newVal (a * d) = st0.val d := fun d hd ↦ by
    have hm : a * d ∈ A := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    simp only [Fin.isValue, hm, ↓reduceIte, inv_mul_cancel_left, newVal]
  have hB_val : ∀ d ∈ st0.dom, newVal (b * d) = st0.val d := fun d hd ↦ by
    have hnA : b * d ∉ A := by
      intro hm
      obtain ⟨d₁, hd₁, heq⟩ := Finset.mem_image.mp hm
      exact (hd2 d₁ hd₁ d hd).1 heq
    have hmB : b * d ∈ B := Finset.mem_image.mpr ⟨d, hd, rfl⟩
    simp only [Fin.isValue, hnA, ↓reduceIte, hmB, inv_mul_cancel_left, newVal]
  have hp0_val : newVal p0 = {1} := by
    have hnA : p0 ∉ A := by
      intro hm
      obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp hm
      exact (hd1 d hd).2.2.2.2.1 heq
    have hnB : p0 ∉ B := by
      intro hm
      obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp hm
      exact (hd1 d hd).2.2.2.2.2.1 heq
    simp only [Fin.isValue, hnA, ↓reduceIte, hnB, newVal]
  have hmemP : ∀ x ∈ P, (∃ d ∈ st0.dom, x = a * d) ∨ (∃ d ∈ st0.dom, x = b * d) ∨ x = p0 := by
    intro x hx
    simp only [P, A, B, Finset.mem_union, Finset.mem_image, Finset.mem_singleton] at hx
    rcases hx with ((⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩) | rfl)
    · exact Or.inl ⟨d, hd, rfl⟩
    · exact Or.inr (Or.inl ⟨d, hd, rfl⟩)
    · exact Or.inr (Or.inr rfl)
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun x hx ↦ by
      rcases hmemP x hx with ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | rfl
      · exact (hd1 d hd).1
      · exact (hd1 d hd).2.1
      · exact habD)
    (fun x hx hxR ↦ by
      rcases hmemP x hx with ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | rfl
      · exact ((hd1 d hd).2.2.1 hxR).elim
      · exact ((hd1 d hd).2.2.2.1 hxR).elim
      · exact (habR hxR).elim)
    (fun x hx d hd he ↦ by
      rcases hmemP x hx with ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
      · exact ((hd2 d hd d₂ hd₂).2.1 (H.edge_symm he)).elim
      · exact ((hd2 d hd d₂ hd₂).2.2.1 (H.edge_symm he)).elim
      · exact ((hd1 d hd).2.2.2.2.2.2 (H.edge_symm he)).elim)
    (fun x hx ↦ by
      rcases hmemP x hx with ⟨d, hd, rfl⟩ | ⟨d, hd, rfl⟩ | rfl
      · rw [hA_val d hd]; exact st0.legal d
      · rw [hB_val d hd]; exact st0.legal d
      · rw [hp0_val]; exact legal_sing1)
    (fun p hp q hq he h0 h2 hsing ↦ by
      rcases hmemP p hp with ⟨d₁, hd₁, rfl⟩ | ⟨d₁, hd₁, rfl⟩ | rfl
      · rcases hmemP q hq with ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · rw [hA_val d₁ hd₁] at h0 hsing; rw [hA_val d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_mul_left a d₁ d₂).mp he) h0 h2 hsing
        · exact (hd2 d₁ hd₁ d₂ hd₂).2.2.2 he
        · rw [hp0_val] at h2; simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h2
      · rcases hmemP q hq with ⟨d₂, hd₂, rfl⟩ | ⟨d₂, hd₂, rfl⟩ | rfl
        · exact (hd2 d₂ hd₂ d₁ hd₁).2.2.2 (H.edge_symm he)
        · rw [hB_val d₁ hd₁] at h0 hsing; rw [hB_val d₂ hd₂] at h2 hsing
          exact st0.compat d₁ d₂ ((H.edge_mul_left b d₁ d₂).mp he) h0 h2 hsing
        · rw [hp0_val] at h2; simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h2
      · rw [hp0_val] at h0; simp only [Fin.isValue, Finset.mem_singleton, zero_ne_one] at h0)
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, a, b, State.extends_trans hext0 hext1, ha_c, hb_c, fun d hdD ↦ ?_,
    hsubP (Finset.mem_union_right _ (Finset.mem_singleton_self p0)), ?_⟩
  · have hd0 : d ∈ st0.dom := hD0 hdD
    have hmA : a * d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩))
    have hmB : b * d ∈ P :=
      Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨d, hd0, rfl⟩))
    refine ⟨hext1.1 hd0, hsubP hmA, hsubP hmB, ?_, ?_⟩
    · rw [hext1.2 d hd0, hval _ hmA, hA_val d hd0]
    · rw [hext1.2 d hd0, hval _ hmB, hB_val d hd0]
  · rw [hval p0 (Finset.mem_union_right _ (Finset.mem_singleton_self p0)), hp0_val]

private theorem step_kill (H : RegularGraphData) (st : H.State) (i : H.KillIdx) (T : Finset H.G) :
    ∃ (st' : H.State) (w : H.G), st.Extends st' ∧
      (∀ t ∈ T, t ∈ st'.dom ∧ t * w ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val t) ∧
      (∀ f : H.G ≃ H.G, H.Kills i f → f w ∈ st'.dom ∧ st'.val (f w) = {1}) := by
  classical
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st T
  obtain ⟨w, C, hdisj, hres, hnoE, hCdisj, hCres, hCatch⟩ := H.kill_step i st0.dom T
  let Q : Finset H.G := T.image (· * w)
  let P : Finset H.G := Q ∪ C
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if v ∈ Q then pick1 (st0.val (v * w⁻¹)) else {1}
  have hnewVal_Q : ∀ t ∈ T, newVal (t * w) = pick1 (st0.val t) := by
    intro t htT
    have hmem : t * w ∈ Q := Finset.mem_image.mpr ⟨t, htT, rfl⟩
    simp only [Fin.isValue, hmem, ↓reduceIte, mul_inv_cancel_right, newVal]
  have hnewVal_C : ∀ v ∈ C, newVal v = {1} := by
    intro v hvC
    by_cases hvQ : v ∈ Q
    · obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hvQ
      rw [hnewVal_Q t htT, st0.val_reserved t (hCres _ hvC t htT rfl)]
      exact pick1_sing1
    · simp only [Fin.isValue, hvQ, ↓reduceIte, newVal]
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, H.Edge p q →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q →
      ¬(isContactSing (newVal p) ∨ isContactSing (newVal q)) := by
    intro p hp q hq he h0 h2 _
    have hpQ : p ∈ Q := by
      by_contra h
      simp only [newVal, h, ↓reduceIte] at h0; simp only [Fin.isValue, Finset.mem_singleton,
          zero_ne_one] at h0
    have hqQ : q ∈ Q := by
      by_contra h
      simp only [newVal, h, ↓reduceIte] at h2; simp only [Fin.isValue, Finset.mem_singleton,
          Fin.reduceEq] at h2
    obtain ⟨u₁, hu₁, rfl⟩ := Finset.mem_image.mp hpQ
    obtain ⟨u₂, hu₂, rfl⟩ := Finset.mem_image.mp hqQ
    have ht0 : H.Edge u₁ u₂ := (H.edge_mul_right u₁ u₂ w).mp he
    rw [hnewVal_Q u₁ hu₁, zero_mem_pick1_iff] at h0
    rw [hnewVal_Q u₂ hu₂, two_mem_pick1_iff] at h2
    exact st0.compat _ _ ht0 (by simp [h0]) (by simp [h2]) (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun v hv ↦ by
      rcases Finset.mem_union.mp hv with hvQ | hvC
      · obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hvQ; exact hdisj t htT
      · exact hCdisj v hvC)
    (fun v hv hvR ↦ by
      rcases Finset.mem_union.mp hv with hvQ | hvC
      · obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hvQ; exact (hres t htT hvR).elim
      · exact hnewVal_C v hvC)
    (fun v hv d hd he ↦ by
      rcases Finset.mem_union.mp hv with hvQ | hvC
      · obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hvQ
        exact (hnoE t htT d hd (H.edge_symm he)).elim
      · exact hnewVal_C v hvC)
    (fun v hv ↦ by
      rcases Finset.mem_union.mp hv with hvQ | hvC
      · obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hvQ
        rw [hnewVal_Q t htT]; exact pick1_legal _
      · rw [hnewVal_C v hvC]; exact legal_sing1)
    hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, w, State.extends_trans hext0 hext1, fun t htT ↦ ?_, fun f hf ↦ ?_⟩
  · have ht0 : t ∈ st0.dom := hpre htT
    refine ⟨hext1.1 ht0,
      hsubP (Finset.mem_union_left C (Finset.mem_image.mpr ⟨t, htT, rfl⟩)), ?_⟩
    rw [hext1.2 _ ht0,
      hval (t * w) (Finset.mem_union_left C (Finset.mem_image.mpr ⟨t, htT, rfl⟩)),
      hnewVal_Q t htT]
    exact pick1_subset (st0.legal _)
  · have hmem : f w ∈ P := Finset.mem_union_right Q (hCatch f hf)
    exact ⟨hsubP hmem, (hval _ hmem).trans (hnewVal_C _ (hCatch f hf))⟩


/-! ### Part 2: Inductive construction of `Paint` and `ThinTopology` realization -/

private inductive Task (H : RegularGraphData) where
  | dom (x : H.G)
  | t2 (x y : H.G)
  | sep (x y : H.G)
  | meet (x y : H.G) (T : Finset H.G)
  | close (z x : H.G) (S T : Finset H.G)
  | discont (D : Finset H.G)
  | kill (i : H.KillIdx) (T : Finset H.G)

private theorem countable_task (H : RegularGraphData) : Countable (H.Task) := by
  let f : H.Task →
      H.G ⊕ (H.G × H.G) ⊕ (H.G × H.G) ⊕ (H.G × H.G × Finset H.G) ⊕
      (H.G × H.G × Finset H.G × Finset H.G) ⊕ Finset H.G ⊕ (H.KillIdx × Finset H.G) := fun t ↦
    match t with
    | .dom x => Sum.inl x
    | .t2 x y => Sum.inr (Sum.inl (x, y))
    | .sep x y => Sum.inr (Sum.inr (Sum.inl (x, y)))
    | .meet x y T => Sum.inr (Sum.inr (Sum.inr (Sum.inl (x, y, T))))
    | .close z x S T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl (z, x, S, T)))))
    | .discont D => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl D)))))
    | .kill i T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (i, T))))))
  refine Function.Injective.countable (f := f) fun a b h ↦ ?_
  cases a <;> cases b <;>
    simp only [f, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq, reduceCtorEq] at h
  · rw [h]
  · obtain ⟨rfl, rfl⟩ := h; rfl
  · obtain ⟨rfl, rfl⟩ := h; rfl
  · obtain ⟨rfl, rfl, rfl⟩ := h; rfl
  · obtain ⟨rfl, rfl, rfl, rfl⟩ := h; rfl
  · rw [h]
  · obtain ⟨rfl, rfl⟩ := h; rfl

open Classical in
private def doTask (H : RegularGraphData)
    (hEsc : HasEscapingProducts H.IsGen H.Reserved) (st : H.State) (t : H.Task) :
    {st' : H.State // st.Extends st'} :=
  match t with
  | .dom x =>
    have h := H.step_ensure st {x}
    ⟨h.choose, h.choose_spec.1⟩
  | .t2 x y =>
    if hxy : x ≠ y then
      have h := H.step_t2 st hxy
      ⟨h.choose, h.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .sep x y =>
    if h : x ≠ y ∧ ¬H.Edge x y then
      have hs := H.step_sep st h.1 h.2
      ⟨hs.choose, hs.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .meet x y T =>
    if ht : H.Edge x y then
      have hm := H.step_meet st x y T ht
      ⟨hm.choose, hm.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .close z x S T =>
    if h : (∀ s ∈ S, s * z ∈ st.dom) ∧ (∀ t ∈ T, t * x ∈ st.dom) ∧
        MatchDominates st.val z x T then
      have hc := H.step_close st z x S T h.2.2
      ⟨hc.choose, hc.choose_spec.choose_spec.1⟩
    else ⟨st, State.extends_refl st⟩
  | .discont D =>
    have hd := H.step_discont hEsc st D
    ⟨hd.choose, hd.choose_spec.choose_spec.choose_spec.1⟩
  | .kill i T =>
    have hk := H.step_kill st i T
    ⟨hk.choose, hk.choose_spec.choose_spec.1⟩

private structure Paint (H : RegularGraphData) where
  c : H.G → Finset (Fin 4)
  val_one : c 1 = {0}
  legal : ∀ x, Legal (c x)
  compat : H.Compat c
  t2_wit : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {3}
  sep_wit : ∀ x y : H.G, x ≠ y → ¬H.Edge x y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2}
  meet_wit : ∀ (x y : H.G) (T : Finset H.G), H.Edge x y →
    ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet2 (c (t * x)) (c (t * y))
  close_wit : ∀ (z x : H.G) (S T : Finset H.G), MatchDominates c z x T →
    ∃ w : H.G, (∀ s ∈ S, c (s * w) ⊆ c (s * z)) ∧ (∀ t ∈ T, c (t * w) ⊆ c (t * x))
  disA : Finset H.G → H.G
  disB : Finset H.G → H.G
  dis_comm : ∀ (D : Finset H.G) (t : H.G), t * disA D = disA D * t ∧ t * disB D = disB D * t
  dis_eq : ∀ (D : Finset H.G), ∀ d ∈ D, c (disA D * d) = c d ∧ c (disB D * d) = c d
  dis_escape : ∀ D : Finset H.G, c (disA D * disB D) = {1}
  killW : H.KillIdx → Finset H.G → H.G
  kill_sub : ∀ (i : H.KillIdx) (T : Finset H.G), ∀ t ∈ T, c (t * killW i T) ⊆ c t
  kill_escape : ∀ (i : H.KillIdx) (T : Finset H.G), ∀ f : H.G ≃ H.G, H.Kills i f →
    c (f (killW i T)) = {1}

private theorem exists_paint_close (H : RegularGraphData)
    (hEsc : HasEscapingProducts H.IsGen H.Reserved)
    (enumT : ℕ → H.Task) (henumT : ∀ (t : H.Task) (N : ℕ), ∃ k ≥ N, enumT k = t)
    (seq : ℕ → H.State) (hseq_succ : ∀ k, seq (k + 1) = (H.doTask hEsc (seq k) (enumT k)).val)
    (hmono : ∀ {a b}, a ≤ b → (seq a).Extends (seq b))
    (c : H.G → Finset (Fin 4))
    (hc_eq : ∀ k x, x ∈ (seq k).dom → c x = (seq k).val x)
    (hdom_all : ∀ x : H.G, ∃ k, x ∈ (seq k).dom) :
    ∀ (z x : H.G) (S T : Finset H.G), MatchDominates c z x T →
      ∃ w : H.G, (∀ s ∈ S, c (s * w) ⊆ c (s * z)) ∧ (∀ t ∈ T, c (t * w) ⊆ c (t * x)) := by
  intro z x S T hmatch
  classical
  have hfin_dom : ∀ F : Finset H.G, ∃ k : ℕ, ∀ v ∈ F, v ∈ (seq k).dom := by
    intro F
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
    | insert a F _ ih =>
      obtain ⟨k1, hk1⟩ := ih
      obtain ⟨k2, hk2⟩ := hdom_all a
      refine ⟨max k1 k2, fun v hv ↦ ?_⟩
      rcases Finset.mem_insert.mp hv with rfl | hvF
      · exact (hmono (le_max_right k1 k2)).1 hk2
      · exact (hmono (le_max_left k1 k2)).1 (hk1 v hvF)
  obtain ⟨k1, hk1⟩ := hfin_dom (S.image (· * z) ∪ T.image (· * x) ∪ T.image (· * z))
  obtain ⟨m, hm_ge, hm⟩ := henumT (Task.close z x S T) k1
  have hSdom' : ∀ s ∈ S, s * z ∈ (seq m).dom := fun s hs ↦
    (hmono hm_ge).1 (hk1 _ (Finset.mem_union_left _
      (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨s, hs, rfl⟩))))
  have hTdom' : ∀ t ∈ T, t * x ∈ (seq m).dom := fun t ht ↦
    (hmono hm_ge).1 (hk1 _ (Finset.mem_union_left _
      (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))
  have hTzdom' : ∀ t ∈ T, t * z ∈ (seq m).dom := fun t ht ↦
    (hmono hm_ge).1 (hk1 _ (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩)))
  have hmatch_m : MatchDominates (seq m).val z x T := fun u hu ↦ by
    have h1 := hc_eq m (u * z) (hTzdom' u hu)
    have h2 := hc_eq m (u * x) (hTdom' u hu)
    have hm' := hmatch u hu
    rwa [h1, h2] at hm'
  have hcond : (∀ s ∈ S, s * z ∈ (seq m).dom) ∧ (∀ t ∈ T, t * x ∈ (seq m).dom) ∧
      MatchDominates (seq m).val z x T := ⟨hSdom', hTdom', hmatch_m⟩
  have hstep := H.step_close (seq m) z x S T hmatch_m
  have hseq : seq (m + 1) = hstep.choose := by
    rw [hseq_succ m, hm]
    simp only [doTask]
    rw [dite_eq_left_of_eq_true (eq_true hcond)]
  obtain ⟨w, _, hwdom, hSw, hTw⟩ := hstep.choose_spec
  refine ⟨w, fun s hs ↦ ?_, fun t ht ↦ ?_⟩
  · have h1 := hSw s hs
    rw [hc_eq (m + 1) (s * w) (hseq ▸ hwdom s (Finset.mem_union_left _ hs)),
      hc_eq (m + 1) (s * z) (hseq ▸ h1.1), hseq]
    exact h1.2
  · have h1 := hTw t ht
    rw [hc_eq (m + 1) (t * w) (hseq ▸ hwdom t (Finset.mem_union_right _ ht)),
      hc_eq (m + 1) (t * x) (hseq ▸ h1.1), hseq]
    exact h1.2

private theorem exists_paint (H : RegularGraphData)
    (hEsc : HasEscapingProducts H.IsGen H.Reserved) : Nonempty (H.Paint) := by
  classical
  have : Countable H.Task := H.countable_task
  have : Nonempty H.Task := ⟨Task.dom 1⟩
  obtain ⟨eTN, heTN⟩ := exists_surjective_nat (H.Task × ℕ)
  let enumT : ℕ → H.Task := fun k ↦ (eTN k).1
  have henumT : ∀ (t : H.Task) (N : ℕ), ∃ k ≥ N, enumT k = t := by
    intro t N
    have hinf : {k : ℕ | enumT k = t}.Infinite := by
      refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (heTN (t, n)).choose) ?_ ?_
      · intro a b hab
        dsimp only at hab
        have ha := (heTN (t, a)).choose_spec
        have hb := (heTN (t, b)).choose_spec
        rw [hab] at ha
        exact (Prod.mk.inj (ha.symm.trans hb)).2
      · intro n
        exact congrArg Prod.fst (heTN (t, n)).choose_spec
    obtain ⟨k, hk, hlt⟩ := hinf.exists_gt N
    exact ⟨k, le_of_lt hlt, hk⟩
  let seq : ℕ → H.State := Nat.rec H.initState fun k st ↦ (H.doTask hEsc st (enumT k)).val
  have hstep_ext : ∀ k, (seq k).Extends (seq (k + 1)) :=
    fun k ↦ (H.doTask hEsc (seq k) (enumT k)).property
  have hmono : ∀ {a b}, a ≤ b → (seq a).Extends (seq b) := by
    intro a b hab
    induction b with
    | zero => obtain rfl := Nat.le_zero.mp hab; exact State.extends_refl _
    | succ b ih =>
      rcases Nat.eq_or_lt_of_le hab with rfl | hlt
      · exact State.extends_refl _
      · exact State.extends_trans (ih (Nat.lt_succ_iff.mp hlt)) (hstep_ext b)
  have hdom_all : ∀ x : H.G, ∃ k, x ∈ (seq k).dom := by
    intro x
    obtain ⟨k, _, hk⟩ := henumT (Task.dom x) 0
    refine ⟨k + 1, ?_⟩
    have hstep := H.step_ensure (seq k) {x}
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, Finset.singleton_subset_iff]
    rw [hseq]
    exact hstep.choose_spec.2.1 (Finset.mem_singleton_self x)
  let c : H.G → Finset (Fin 4) := fun x ↦ (seq (hdom_all x).choose).val x
  have hc_eq : ∀ k x, x ∈ (seq k).dom → c x = (seq k).val x := by
    intro k x hxk
    let m := (hdom_all x).choose
    have hxm : x ∈ (seq m).dom := (hdom_all x).choose_spec
    rcases le_total m k with hmk | hkm
    · exact ((hmono hmk).2 x hxm).symm
    · exact (hmono hkm).2 x hxk
  have hc_one : c 1 = {0} := by
    rw [hc_eq 0 1 H.initState.one_mem]; exact H.initState.val_one
  have hc_legal : ∀ x, Legal (c x) := fun x ↦ (seq _).legal x
  have hc_compat : H.Compat c := by
    intro p q he h0 h2 hsing
    obtain ⟨k1, hk1⟩ := hdom_all p
    obtain ⟨k2, hk2⟩ := hdom_all q
    let m := max k1 k2
    have hp : p ∈ (seq m).dom := (hmono (le_max_left k1 k2)).1 hk1
    have hq : q ∈ (seq m).dom := (hmono (le_max_right k1 k2)).1 hk2
    rw [hc_eq m p hp] at h0 hsing
    rw [hc_eq m q hq] at h2 hsing
    exact (seq m).compat p q he h0 h2 hsing
  have ht2_wit : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {3} := by
    intro x y hxy
    obtain ⟨k, _, hk⟩ := henumT (Task.t2 x y) 0
    have hstep := H.step_t2 (seq k) hxy
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ne_eq, hxy, not_false_eq_true, ↓reduceDIte, Fin.isValue,
          exists_and_left]
    obtain ⟨t, _, htx, hty, hvx, hvy⟩ := hstep.choose_spec
    exact ⟨t, by rw [hc_eq (k + 1) _ (hseq ▸ htx), hseq]; exact hvx,
      by rw [hc_eq (k + 1) _ (hseq ▸ hty), hseq]; exact hvy⟩
  have hsep_wit : ∀ x y : H.G, x ≠ y → ¬H.Edge x y →
      ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} := by
    intro x y hxy hno
    obtain ⟨k, _, hk⟩ := henumT (Task.sep x y) 0
    have hstep := H.step_sep (seq k) hxy hno
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ne_eq, hxy, not_false_eq_true, hno, and_self, ↓reduceDIte,
          Fin.isValue, exists_and_left]
    obtain ⟨t, _, htx, hty, hvx, hvy⟩ := hstep.choose_spec
    exact ⟨t, by rw [hc_eq (k + 1) _ (hseq ▸ htx), hseq]; exact hvx,
      by rw [hc_eq (k + 1) _ (hseq ▸ hty), hseq]; exact hvy⟩
  have hmeet_wit : ∀ (x y : H.G) (T : Finset H.G), H.Edge x y →
      ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet2 (c (t * x)) (c (t * y)) := by
    intro x y T ht
    obtain ⟨k, _, hk⟩ := henumT (Task.meet x y T) 0
    have hstep := H.step_meet (seq k) x y T ht
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ht, ↓reduceDIte, exists_and_left]
    obtain ⟨z, _, hdom, hval⟩ := hstep.choose_spec
    refine ⟨z, fun t htT ↦ ?_⟩
    obtain ⟨hx, hy, hz⟩ := hdom t htT
    rw [hc_eq (k + 1) _ (hseq ▸ hz), hc_eq (k + 1) _ (hseq ▸ hx),
      hc_eq (k + 1) _ (hseq ▸ hy), hseq]
    exact hval t htT
  have hclose_wit := H.exists_paint_close hEsc enumT henumT seq (fun _ ↦ rfl) hmono c hc_eq hdom_all
  have hdis_ex : ∀ D : Finset H.G, ∃ a b : H.G,
      (∀ t : H.G, t * a = a * t ∧ t * b = b * t) ∧
      (∀ d ∈ D, c (a * d) = c d ∧ c (b * d) = c d) ∧
      c (a * b) = {1} := by
    intro D
    obtain ⟨k, _, hk⟩ := henumT (Task.discont D) 0
    have hstep := H.step_discont hEsc (seq k) D
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask]
    obtain ⟨a, b, _, ha_c, hb_c, hDeq, hab_dom, hab_val⟩ := hstep.choose_spec
    refine ⟨a, b, fun t ↦ ⟨ha_c t, hb_c t⟩, fun d hdD ↦ ?_, ?_⟩
    · obtain ⟨hd, ha, hb, e1, e2⟩ := hDeq d hdD
      rw [hc_eq (k + 1) _ (hseq ▸ ha), hc_eq (k + 1) _ (hseq ▸ hd),
        hc_eq (k + 1) _ (hseq ▸ hb), hseq]
      exact ⟨e1, e2⟩
    · rw [hc_eq (k + 1) _ (hseq ▸ hab_dom), hseq]
      exact hab_val
  choose disA disB hdis_spec using hdis_ex
  have hkill_ex : ∀ (i : H.KillIdx) (T : Finset H.G), ∃ w : H.G,
      (∀ t ∈ T, c (t * w) ⊆ c t) ∧
      (∀ f : H.G ≃ H.G, H.Kills i f → c (f w) = {1}) := by
    intro i T
    obtain ⟨k, _, hk⟩ := henumT (Task.kill i T) 0
    have hstep := H.step_kill (seq k) i T
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask hEsc (seq k) (enumT k)).val = _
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
  exact ⟨{
    c := c
    val_one := hc_one
    legal := hc_legal
    compat := hc_compat
    t2_wit := ht2_wit
    sep_wit := hsep_wit
    meet_wit := hmeet_wit
    close_wit := hclose_wit
    disA := disA
    disB := disB
    dis_comm := fun D ↦ (hdis_spec D).1
    dis_eq := fun D ↦ (hdis_spec D).2.1
    dis_escape := fun D ↦ (hdis_spec D).2.2
    killW := killW
    kill_sub := fun i T ↦ (hkill_spec i T).1
    kill_escape := fun i T ↦ (hkill_spec i T).2
  }⟩

namespace Paint

variable {H : RegularGraphData} (P : H.Paint)

private def basic (x : H.G) (T : Finset H.G) : Set H.G :=
  {y | ∀ t ∈ T, P.c (t * y) ⊆ P.c (t * x)}

@[instance_reducible] private def coarseTop : TopologicalSpace H.G where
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

private theorem isOpen_basic (x : H.G) (T : Finset H.G) :
    @IsOpen H.G P.coarseTop (P.basic x T) :=
  fun _ hy ↦ ⟨T, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

private theorem isOpen_test (t : H.G) (S : Finset (Fin 4)) :
    @IsOpen H.G P.coarseTop {x : H.G | P.c (t * x) ⊆ S} :=
  fun _ hx ↦ ⟨{t}, fun _ hy ↦ (hy t (Finset.mem_singleton_self t)).trans hx⟩

private theorem isOpen_zeroTest : @IsOpen H.G P.coarseTop {x : H.G | P.c x ⊆ {0}} := by
  simpa only [one_mul] using P.isOpen_test 1 {0}

private theorem coarse_t2 : @T2Space H.G P.coarseTop := by
  let _ := P.coarseTop
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨t, hx, hy⟩ := P.t2_wit x y hxy
  refine ⟨{u | P.c (t * u) ⊆ {0}}, {u | P.c (t * u) ⊆ {3}},
    P.isOpen_test t {0}, P.isOpen_test t {3}, by simp [hx], by simp [hy], ?_⟩
  rw [Set.disjoint_left]
  intro z hz0 hz3
  obtain ⟨a, ha⟩ := (P.legal (t * z)).1
  have h0 : a = 0 := Finset.mem_singleton.mp (hz0 ha)
  have h3 : a = 3 := Finset.mem_singleton.mp (hz3 ha)
  exact absurd (h0.symm.trans h3) (by decide)

private theorem continuous_mulLeft_coarse (g : H.G) :
    @Continuous H.G H.G P.coarseTop P.coarseTop (g * ·) := by
  let _ := P.coarseTop
  rw [continuous_def]
  intro U hU x hx
  obtain ⟨T, hT⟩ := hU (g * x) hx
  refine ⟨T.image (· * g), fun y hy ↦ hT fun t ht ↦ ?_⟩
  have := hy (t * g) (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
  simpa only [mul_assoc] using this

private def mulLeftHomeo (g : H.G) :
    @Homeomorph H.G H.G P.coarseTop P.coarseTop :=
  let _ := P.coarseTop
  { toFun := (g * ·)
    invFun := (g⁻¹ * ·)
    left_inv := fun x ↦ inv_mul_cancel_left g x
    right_inv := fun x ↦ mul_inv_cancel_left g x
    continuous_toFun := P.continuous_mulLeft_coarse g
    continuous_invFun := P.continuous_mulLeft_coarse g⁻¹ }

@[simp] private theorem mulLeftHomeo_apply (g x : H.G) : P.mulLeftHomeo g x = g * x := rfl

private theorem mem_of_mem_closure_sing (t : H.G) (i : Fin 4) {z : H.G}
    (hz : z ∈ @closure H.G P.coarseTop {x : H.G | P.c (t * x) ⊆ {i}}) :
    i ∈ P.c (t * z) := by
  let _ := P.coarseTop
  have hmem := mem_closure_iff.mp hz {u | P.c (t * u) ⊆ P.c (t * z)}
    (P.isOpen_test t (P.c (t * z))) Finset.Subset.rfl
  obtain ⟨w, hw1, hw2⟩ := hmem
  obtain ⟨a, ha⟩ := (P.legal (t * w)).1
  have ha_eq : a = i := Finset.mem_singleton.mp (hw2 ha)
  exact ha_eq ▸ hw1 ha

private theorem coarse_touch2_iff {x y : H.G} (hxy : x ≠ y) :
    (∀ U V : Set H.G, @IsOpen H.G P.coarseTop U → @IsOpen H.G P.coarseTop V →
      x ∈ U → y ∈ V → (@closure H.G P.coarseTop U ∩ @closure H.G P.coarseTop V).Nonempty) ↔
    H.Edge x y := by
  let _ := P.coarseTop
  constructor
  · intro htouch
    by_contra hno
    obtain ⟨t, hx, hy⟩ := P.sep_wit x y hxy hno
    obtain ⟨z, hzU, hzV⟩ := htouch
      {u | P.c (t * u) ⊆ {0}} {u | P.c (t * u) ⊆ {2}}
      (P.isOpen_test t {0}) (P.isOpen_test t {2})
      (by simp [hx]) (by simp [hy])
    have h0 : (0 : Fin 4) ∈ P.c (t * z) := P.mem_of_mem_closure_sing t 0 hzU
    have h2 : (2 : Fin 4) ∈ P.c (t * z) := P.mem_of_mem_closure_sing t 2 hzV
    exact (P.legal (t * z)).2.1 (by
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
    refine ⟨z, mem_closure_iff.mpr fun W hW hzW ↦ ?_, mem_closure_iff.mpr fun W hW hzW ↦ ?_⟩
    · obtain ⟨S, hS⟩ := hW z hzW
      obtain ⟨w, hwS, hwT⟩ := P.close_wit z x S T hmatchX
      exact ⟨w, hS hwS, hTU fun t ht ↦ hwT t (Finset.mem_union_left _ ht)⟩
    · obtain ⟨S, hS⟩ := hW z hzW
      obtain ⟨w, hwS, hwT⟩ := P.close_wit z y S T hmatchY
      exact ⟨w, hS hwS, hTV fun t ht ↦ hwT t (Finset.mem_union_right _ ht)⟩


private structure Realizes (τ : TopologicalSpace H.G) : Prop where
  finer : τ ≤ P.coarseTop
  mul_cont : ∀ g : H.G, @Continuous H.G H.G τ τ (g * ·)
  touch_iff : ∀ x y : H.G, x ≠ y →
    ((∀ U V : Set H.G, @IsOpen H.G τ U → @IsOpen H.G τ V →
      x ∈ U → y ∈ V → (@closure H.G τ U ∩ @closure H.G τ V).Nonempty) ↔ H.Edge x y)
  kill_lim : ∀ i : H.KillIdx, ∃ (l : Filter (Finset H.G)), l.NeBot ∧
    @Tendsto _ _ (P.killW i) l (@nhds H.G τ 1)

private theorem realizes_t2 {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @T2Space H.G τ := by
  let _ := τ
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := P.coarse_t2.t2 hxy
  exact ⟨U, V, hR.finer U hU, hR.finer V hV, hxU, hyV, hdisj⟩

private theorem realizes_antiUrysohn {τ : TopologicalSpace H.G} (hR : P.Realizes τ)
    {Z : Type*} [TopologicalSpace Z] [T2Space Z] [RegularSpace Z]
    (φ : H.G → Z) (hφ : @Continuous H.G Z τ _ φ) (x y : H.G) : φ x = φ y := by
  let _ := τ
  have hstep : ∀ a b : H.G, H.Edge a b → φ a = φ b := by
    intro a b hab
    by_contra hne
    obtain ⟨U₀, V₀, hU₀, hV₀, haU₀, hbV₀, hdisj⟩ := t2_separation hne
    obtain ⟨K₁, hK₁nhds, hK₁cl, hK₁sub⟩ := exists_mem_nhds_isClosed_subset (hU₀.mem_nhds haU₀)
    obtain ⟨U₁, hU₁K, hU₁o, haU₁⟩ := mem_nhds_iff.mp hK₁nhds
    have hU₁cl : closure U₁ ⊆ U₀ := (closure_minimal hU₁K hK₁cl).trans hK₁sub
    obtain ⟨K₂, hK₂nhds, hK₂cl, hK₂sub⟩ := exists_mem_nhds_isClosed_subset (hV₀.mem_nhds hbV₀)
    obtain ⟨V₁, hV₁K, hV₁o, hbV₁⟩ := mem_nhds_iff.mp hK₂nhds
    have hV₁cl : closure V₁ ⊆ V₀ := (closure_minimal hV₁K hK₂cl).trans hK₂sub
    have hdisj_cl2 : Disjoint (closure U₁) (closure V₁) :=
      hdisj.mono hU₁cl hV₁cl
    have hab_ne : a ≠ b := fun h ↦ H.edge_irrefl a (h ▸ hab)
    obtain ⟨z, hz1, hz2⟩ := (hR.touch_iff a b hab_ne).mpr hab
      (φ ⁻¹' U₁) (φ ⁻¹' V₁) (hU₁o.preimage hφ) (hV₁o.preimage hφ) haU₁ hbV₁
    have hzU : φ z ∈ closure U₁ := closure_mono (image_preimage_subset φ U₁)
      (image_closure_subset_closure_image hφ ⟨z, hz1, rfl⟩)
    have hzV : φ z ∈ closure V₁ := closure_mono (image_preimage_subset φ V₁)
      (image_closure_subset_closure_image hφ ⟨z, hz2, rfl⟩)
    exact Set.disjoint_left.mp hdisj_cl2 hzU hzV
  exact (H.connected (fun u ↦ φ u = φ y)
    (fun a b hab ↦ by rw [hstep a b hab]) x y).mpr rfl

private theorem realizes_not_regular {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    ¬@RegularSpace H.G τ := by
  let _ := τ
  have : T2Space H.G := P.realizes_t2 hR
  intro hreg
  obtain ⟨y, hy⟩ := exists_ne (1 : H.G)
  exact hy (P.realizes_antiUrysohn hR id continuous_id y 1)

private theorem realizes_connected {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @PreconnectedSpace H.G τ := by
  let _ := τ
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  have hstep : ∀ a b : H.G, H.Edge a b → (a ∈ U ↔ b ∈ U) := by
    intro a b hab
    have hab_ne : a ≠ b := fun h ↦ H.edge_irrefl a (h ▸ hab)
    constructor
    · intro ha; by_contra hb
      obtain ⟨z, hz1, hz2⟩ := (hR.touch_iff a b hab_ne).mpr hab U Uᶜ
        hU.isOpen hU.isClosed.isOpen_compl ha hb
      rw [hU.isClosed.closure_eq] at hz1
      rw [hU.isOpen.isClosed_compl.closure_eq] at hz2
      exact hz2 hz1
    · intro hb; by_contra ha
      obtain ⟨z, hz1, hz2⟩ := (hR.touch_iff a b hab_ne).mpr hab Uᶜ U
        hU.isClosed.isOpen_compl hU.isOpen ha hb
      rw [hU.isOpen.isClosed_compl.closure_eq] at hz1
      rw [hU.isClosed.closure_eq] at hz2
      exact hz1 hz2
  exact (H.connected (fun u ↦ u ∈ U) hstep y x).mpr hx

private def realizesMul {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (g : H.G) :
    @Homeomorph H.G H.G τ τ where
  toFun := (g * ·)
  invFun := (g⁻¹ * ·)
  left_inv x := inv_mul_cancel_left g x
  right_inv x := mul_inv_cancel_left g x
  continuous_toFun := hR.mul_cont g
  continuous_invFun := hR.mul_cont g⁻¹

private theorem realizes_homeo_eq_mul {τ : TopologicalSpace H.G} (hR : P.Realizes τ)
    (e : @Homeomorph H.G H.G τ τ) :
    ∃ g : H.G, ∀ x : H.G, e x = g * x := by
  let _ := τ
  let g0 : H.G := (e 1)⁻¹
  let e' : H.G ≃ₜ H.G := e.trans (P.realizesMul hR g0)
  have he'1 : e' 1 = 1 := by change (e 1)⁻¹ * e 1 = 1; exact inv_mul_cancel _
  have he'_edge : ∀ x y : H.G, H.Edge (e' x) (e' y) ↔ H.Edge x y := by
    intro x y
    by_cases hxy : x = y
    · subst hxy; simp only [H.edge_irrefl]
    · have hne : e' x ≠ e' y := fun h ↦ hxy (e'.injective h)
      rw [← hR.touch_iff (e' x) (e' y) hne, ← hR.touch_iff x y hxy]
      constructor
      · intro h U V hU hV hx hy
        obtain ⟨z, hzU, hzV⟩ := h (e' '' U) (e' '' V) (e'.isOpenMap U hU) (e'.isOpenMap V hV)
          ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
        have hzU' : z ∈ e' '' @closure H.G τ U := (e'.image_closure U).symm ▸ hzU
        have hzV' : z ∈ e' '' @closure H.G τ V := (e'.image_closure V).symm ▸ hzV
        obtain ⟨u, hu, rfl⟩ := hzU'
        obtain ⟨v, hv, heq⟩ := hzV'
        exact ⟨u, hu, (e'.injective heq) ▸ hv⟩
      · intro h U V hU hV hx hy
        obtain ⟨z, hzU, hzV⟩ := h (e' ⁻¹' U) (e' ⁻¹' V) (hU.preimage e'.continuous)
          (hV.preimage e'.continuous) hx hy
        have hzU' : z ∈ e' ⁻¹' @closure H.G τ U := (e'.preimage_closure U).symm ▸ hzU
        have hzV' : z ∈ e' ⁻¹' @closure H.G τ V := (e'.preimage_closure V).symm ▸ hzV
        exact ⟨e' z, hzU', hzV'⟩
  by_cases hid : e'.toEquiv = Equiv.refl H.G
  · refine ⟨e 1, fun x ↦ ?_⟩
    have hx : e' x = x := congrArg (fun f : H.G ≃ H.G ↦ f x) hid
    change (e 1)⁻¹ * e x = x at hx
    exact eq_mul_of_inv_mul_eq hx
  · exfalso
    obtain ⟨i, hi⟩ := H.catch_all e'.toEquiv he'_edge he'1 hid
    obtain ⟨l, hl, hlim⟩ := hR.kill_lim i
    let U : Set H.G := {x | P.c x ⊆ {0}}
    have hU_open : IsOpen U := hR.finer U P.isOpen_zeroTest
    have hU_mem : U ∈ 𝓝 (e' 1) := hU_open.mem_nhds (by simp [U, he'1, P.val_one])
    have hev : ∀ᶠ T in l, e' (P.killW i T) ∈ U := (e'.continuous.tendsto 1).comp hlim hU_mem
    obtain ⟨T, hT⟩ := hl.nonempty_of_mem hev
    have hsub : P.c (e'.toEquiv (P.killW i T)) ⊆ {0} := hT
    rw [P.kill_escape i T e'.toEquiv hi] at hsub
    have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
    exact absurd h10 (by decide)

private theorem coarse_realizes : P.Realizes P.coarseTop := by
  let _ := P.coarseTop
  refine ⟨le_rfl, P.continuous_mulLeft_coarse, fun x y hxy ↦ P.coarse_touch2_iff hxy, fun i ↦ ?_⟩
  refine ⟨atTop, inferInstance, ?_⟩
  rw [tendsto_nhds]
  intro U hU h0U
  obtain ⟨T, hT⟩ := hU 1 h0U
  filter_upwards [eventually_ge_atTop T] with S hTS
  exact hT fun t ht ↦ by simpa only [mul_one] using P.kill_sub i S t (hTS ht)

private theorem exists_thin_realizes :
    ∃ (τ : TopologicalSpace H.G) (_ : P.Realizes τ) (lX : Ultrafilter (Finset H.G)),
      (∀ K : Set H.G, @IsCompact H.G τ K → K.Finite) ∧
      (∀ x : H.G, @Tendsto _ _ (fun D ↦ P.disA D * x) (lX : Filter (Finset H.G))
        (@nhds H.G τ x)) ∧
      (∀ x : H.G, @Tendsto _ _ (fun D ↦ P.disB D * x) (lX : Filter (Finset H.G))
        (@nhds H.G τ x)) := by
  classical
  let _ := P.coarseTop
  have : T2Space H.G := P.coarse_t2
  have : PreconnectedSpace H.G := P.realizes_connected P.coarse_realizes
  have : Nontrivial H.G := inferInstance
  obtain ⟨B, hBcnt, hBfree, hBhits⟩ := ThinTopology.exists_hits H.G
  let lX : Ultrafilter (Finset H.G) := Ultrafilter.of (atTop : Filter (Finset H.G))
  have hlX_le : (lX : Filter (Finset H.G)) ≤ atTop := Ultrafilter.of_le _
  let traceDisA (x : H.G) : Ultrafilter H.G := lX.map fun D ↦ P.disA D * x
  let traceDisB (x : H.G) : Ultrafilter H.G := lX.map fun D ↦ P.disB D * x
  let traceKill (i : H.KillIdx) : Ultrafilter H.G := lX.map (P.killW i)
  let Dset : Set (Ultrafilter H.G) := range traceDisA ∪ range traceDisB ∪ range traceKill
  have hDcnt : Dset.Countable :=
    ((countable_range _).union (countable_range _)).union (countable_range _)
  let S : Set (Ultrafilter H.G) := B ∪ {u ∈ Dset | (u : Filter H.G) ≤ cofinite}
  have hScnt : S.Countable := hBcnt.union (hDcnt.mono fun _ h ↦ h.1)
  let F : Set (Ultrafilter H.G) := ⋃ g : H.G, (fun u : Ultrafilter H.G ↦ u.map (g * ·)) '' S
  have hSsub : S ⊆ F := fun u hu ↦ mem_iUnion.mpr ⟨1, u, hu, by
    have hfun : (fun x : H.G ↦ (1 : H.G) * x) = id := funext (one_mul)
    rw [hfun]; exact Ultrafilter.map_id u⟩
  have hFcnt : F.Countable := countable_iUnion fun _ ↦ hScnt.image _
  have hFfree : ThinTopology.Free F := by
    intro u hu
    obtain ⟨g, v, hv, rfl⟩ := mem_iUnion.mp hu
    have hvfree : (v : Filter H.G) ≤ cofinite := hv.elim (hBfree v) And.right
    exact (mul_right_injective g).tendsto_cofinite.mono_left hvfree
  have hFhits : ThinTopology.Hits F := fun U hU hne ↦ by
    obtain ⟨u, hu, huU⟩ := hBhits U hU hne
    exact ⟨u, hSsub (Or.inl hu), huU⟩
  have hpt_disA : ∀ x : H.G, Tendsto (fun D ↦ P.disA D * x) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨T, hT⟩ := hU x hxU
    let T' : Finset H.G := T.image (· * x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htxD : t * x ∈ D := hTD (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    have hEq : t * (P.disA D * x) = P.disA D * (t * x) := by
      rw [← mul_assoc, (P.dis_comm D t).1, mul_assoc]
    rw [hEq, (P.dis_eq D (t * x) htxD).1]
  have hpt_disB : ∀ x : H.G, Tendsto (fun D ↦ P.disB D * x) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨T, hT⟩ := hU x hxU
    let T' : Finset H.G := T.image (· * x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htxD : t * x ∈ D := hTD (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    have hEq : t * (P.disB D * x) = P.disB D * (t * x) := by
      rw [← mul_assoc, (P.dis_comm D t).2, mul_assoc]
    rw [hEq, (P.dis_eq D (t * x) htxD).2]
  have hpt_kill : ∀ i : H.KillIdx, Tendsto (P.killW i) atTop (𝓝 1) := by
    intro i
    rw [tendsto_nhds]
    intro U hU h0U
    obtain ⟨T, hT⟩ := hU 1 h0U
    filter_upwards [eventually_ge_atTop T] with D hTD
    exact hT fun t ht ↦ by simpa only [mul_one] using P.kill_sub i D t (hTD ht)
  have hfiner : ThinTopology.topology F ≤ P.coarseTop := fun _ hU ↦ ThinTopology.isOpen F hU
  have hmul : ∀ g : H.G, @Continuous H.G H.G (ThinTopology.topology F) (ThinTopology.topology F)
      (g * ·) := by
    intro g
    refine ThinTopology.continuous F (P.continuous_mulLeft_coarse g) fun u hu ↦ ?_
    obtain ⟨h, v, hv, rfl⟩ := mem_iUnion.mp hu
    refine mem_iUnion.mpr ⟨g * h, v, hv, ?_⟩
    dsimp only
    rw [Ultrafilter.map_map]
    congr 1
    funext x
    exact mul_assoc g h x
  have htouch : ∀ x y : H.G, x ≠ y →
      ((∀ U V : Set H.G, @IsOpen H.G (ThinTopology.topology F) U →
        @IsOpen H.G (ThinTopology.topology F) V →
        x ∈ U → y ∈ V → (@closure H.G (ThinTopology.topology F) U ∩
          @closure H.G (ThinTopology.topology F) V).Nonempty) ↔ H.Edge x y) := by
    intro x y hxy
    rw [← ThinTopology.touch_iff F hFhits x y]
    exact P.coarse_touch2_iff hxy
  have htrace_le : ∀ (u : Ultrafilter H.G) (x : H.G),
      u ∈ Dset → (u : Filter H.G) ≤ 𝓝 x →
      (u : Filter H.G) ≤ @nhds H.G (ThinTopology.topology F) x := by
    intro u x huD hule
    rcases u.le_cofinite_or_eq_pure with hfree | ⟨y, rfl⟩
    · exact ThinTopology.le_nhds F (hSsub (Or.inr ⟨huD, hfree⟩)) hule
    · rw [Ultrafilter.coe_pure] at hule ⊢
      obtain rfl := pure_le_nhds_iff.mp hule
      exact @pure_le_nhds H.G (ThinTopology.topology F) _
  have hR : P.Realizes (ThinTopology.topology F) := by
    refine ⟨hfiner, hmul, htouch, fun i ↦ ⟨lX, inferInstance, ?_⟩⟩
    change ((traceKill i : Ultrafilter H.G) : Filter H.G) ≤ @nhds H.G (ThinTopology.topology F) 1
    refine htrace_le (traceKill i) 1 (Or.inr (mem_range_self i)) ?_
    rw [Ultrafilter.coe_map]
    exact (hpt_kill i).mono_left hlX_le
  refine ⟨ThinTopology.topology F, hR, lX,
    fun K hK ↦ ThinTopology.finite F hFcnt hFfree hK, fun x ↦ ?_, fun x ↦ ?_⟩
  · have h := htrace_le (traceDisA x) x (Or.inl (Or.inl (mem_range_self x)))
      (by rw [Ultrafilter.coe_map]; exact (hpt_disA x).mono_left hlX_le)
    rwa [Ultrafilter.coe_map] at h
  · have h := htrace_le (traceDisB x) x (Or.inl (Or.inr (mem_range_self x)))
      (by rw [Ultrafilter.coe_map]; exact (hpt_disB x).mono_left hlX_le)
    rwa [Ultrafilter.coe_map] at h

end Paint
end RegularGraphData

end TopologyByExample.OpenProblems.Solutions.Cayley

open TopologyByExample.OpenProblems.Solutions.Cayley

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeo2VanMillThin

/-! ### Part 3: Product splitting & `-COG` engine for `VanMill.Carrier × (H.G, τ)` -/

section VanMillProdThin

private abbrev VM : Type := TopologyByExample.VanMill.Carrier

/-- In ZFC, every continuous map from `VanMill.Carrier` into a countable `T₁` space is constant. -/
private theorem continuous_vanMill_to_countable_t1_const {Y : Type} [TopologicalSpace Y]
    [Countable Y] [T1Space Y] (φ : VM → Y) (hφ : Continuous φ) (x₁ x₂ : VM) :
    φ x₁ = φ x₂ := by
  let E : Y → Set VM := fun y ↦ φ ⁻¹' {y}
  have hE_closed : ∀ y, IsClosed (E y) := fun y ↦ isClosed_singleton.preimage hφ
  let F : Y → Set VanMill.Plane := fun y ↦ closure (Subtype.val '' E y)
  have hF_pre : ∀ y, Subtype.val ⁻¹' F y = E y := fun y ↦ by
    rw [← Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
      (hE_closed y).closure_eq]
  have hhit : ∀ K : Set VanMill.Plane, IsGδ K → ¬K.Countable →
      (K ∩ (VanMill.subgroup : Set VanMill.Plane)).Nonempty :=
    fun _ ↦ VanMill.meets_gdelta_of_meets_closed VanMill.hits
  have hsmall : ∀ K : Set VanMill.Plane, IsGδ K →
      (∀ x : VM, x.val ∉ K) → K.Countable := fun K hK hdisj ↦ by
    by_contra hu
    obtain ⟨x, hxK, hxS⟩ := hhit K hK hu
    exact hdisj ⟨x, hxS⟩ hxK
  have hmiss : (⋃ y, F y)ᶜ.Countable := by
    refine hsmall _ ?_ fun x hx ↦ ?_
    · rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun y ↦ isClosed_closure.isOpen_compl
    · exact hx (mem_iUnion.mpr ⟨φ x, subset_closure ⟨x, rfl, rfl⟩⟩)
  have hover : ∀ y₁ y₂, y₁ ≠ y₂ → (F y₁ ∩ F y₂).Countable := fun y₁ y₂ hne ↦ by
    refine hsmall _ (isClosed_closure.inter isClosed_closure).isGδ fun x hx ↦ ?_
    have h1 : x ∈ E y₁ := by rw [← hF_pre y₁]; exact hx.1
    have h2 : x ∈ E y₂ := by rw [← hF_pre y₂]; exact hx.2
    exact hne (h1.symm.trans h2)
  obtain ⟨y, hy⟩ := VanMill.exists_univ_of_countable_overlaps VanMill.dense_grid F
    (fun _ ↦ isClosed_closure) hmiss hover
  have hx : ∀ x : VM, φ x = y := fun x ↦ by
    have hmem : x ∈ Subtype.val ⁻¹' F y := by rw [hy]; trivial
    rwa [hF_pre y] at hmem
  exact (hx x₁).trans (hx x₂).symm

private def vmProdShift {H : RegularGraphData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) (a : VM) (g : H.G) :
    @Homeomorph (VM × H.G) (VM × H.G) (@instTopologicalSpaceProd _ _ _ τ)
      (@instTopologicalSpaceProd _ _ _ τ) := by
  let _ := τ
  exact (Homeomorph.addRight a).prodCongr (P.realizesMul hR g)

private theorem vmProdShift_apply {H : RegularGraphData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) (a : VM) (g : H.G) (p : VM × H.G) :
    vmProdShift hR a g p = (p.1 + a, g * p.2) := rfl

private theorem vm_thin_homeo_split {H : RegularGraphData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ)
    (e : @Homeomorph (VM × H.G) (VM × H.G) (@instTopologicalSpaceProd _ _ _ τ)
      (@instTopologicalSpaceProd _ _ _ τ)) :
    ∃ (a : VM) (g : H.G), ∀ p : VM × H.G, e p = (p.1 + a, g * p.2) := by
  let _ := τ
  have : T2Space H.G := P.realizes_t2 hR
  have h1_const : ∀ (x : VM) (y₁ y₂ : H.G), (e (x, y₁)).1 = (e (x, y₂)).1 := fun x y₁ y₂ ↦
    P.realizes_antiUrysohn hR (fun y ↦ (e (x, y)).1)
      (continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))) y₁ y₂
  have h1_inv_const : ∀ (x : VM) (y₁ y₂ : H.G), (e.symm (x, y₁)).1 = (e.symm (x, y₂)).1 :=
    fun x y₁ y₂ ↦ P.realizes_antiUrysohn hR (fun y ↦ (e.symm (x, y)).1)
      (continuous_fst.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id))) y₁ y₂
  let α : VM ≃ₜ VM :=
    { toFun := fun x ↦ (e (x, 1)).1
      invFun := fun x ↦ (e.symm (x, 1)).1
      left_inv := fun x ↦ by
        dsimp only
        rw [h1_inv_const (e (x, 1)).1 1 (e (x, 1)).2]
        exact congrArg Prod.fst (e.symm_apply_apply (x, 1))
      right_inv := fun x ↦ by
        dsimp only
        rw [h1_const (e.symm (x, 1)).1 1 (e.symm (x, 1)).2]
        exact congrArg Prod.fst (e.apply_symm_apply (x, 1))
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  obtain ⟨a, ha⟩ := TopologyByExample.VanMill.translations α
  have hfst : ∀ p : VM × H.G, (e p).1 = p.1 + a := fun ⟨x, y⟩ ↦
    (h1_const x y 1).trans (ha x)
  have hfib_homeo : ∀ x : VM, ∃ g : H.G, ∀ y : H.G, (e (x, y)).2 = g * y := fun x ↦ by
    let φ : H.G ≃ₜ H.G :=
      { toFun := fun y ↦ (e (x, y)).2
        invFun := fun y ↦ (e.symm (α x, y)).2
        left_inv := fun y ↦ by
          dsimp only
          have hpair : (α x, (e (x, y)).2) = e (x, y) := Prod.ext (h1_const x 1 y) rfl
          rw [hpair]; exact congrArg Prod.snd (e.symm_apply_apply (x, y))
        right_inv := fun y ↦ by
          dsimp only
          have hpair : (x, (e.symm (α x, y)).2) = e.symm (α x, y) := by
            refine Prod.ext ?_ rfl
            rw [h1_inv_const (α x) y 1]
            exact (α.left_inv x).symm
          rw [hpair]; exact congrArg Prod.snd (e.apply_symm_apply (α x, y))
        continuous_toFun :=
          continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
        continuous_invFun :=
          continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
    exact P.realizes_homeo_eq_mul hR φ
  have hgx_const : ∀ x : VM, (e (x, 1)).2 = (e (0, 1)).2 := fun x ↦
    continuous_vanMill_to_countable_t1_const (fun u ↦ (e (u, 1)).2)
      (continuous_snd.comp (e.continuous.comp (continuous_id.prodMk continuous_const))) x 0
  refine ⟨a, (e (0, 1)).2, fun ⟨x, y⟩ ↦ Prod.ext (hfst (x, y)) ?_⟩
  obtain ⟨gx, hgx⟩ := hfib_homeo x
  have hgx_eq : gx = (e (0, 1)).2 := by
    have h1 := hgx 1
    rw [mul_one] at h1
    exact h1.symm.trans (hgx_const x)
  rw [hgx y, hgx_eq]

private theorem vmProd_thin_not_cog {H : RegularGraphData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (lX : Ultrafilter (Finset H.G))
    (hfin : ∀ K : Set H.G, @IsCompact H.G τ K → K.Finite)
    (hthinA : ∀ x : H.G, @Tendsto _ _ (fun D ↦ P.disA D * x) (lX : Filter (Finset H.G))
      (@nhds H.G τ x))
    (hthinB : ∀ x : H.G, @Tendsto _ _ (fun D ↦ P.disB D * x) (lX : Filter (Finset H.G))
      (@nhds H.G τ x)) :
    let _ := τ
    ¬CompactOpenHomeoGroup (VM × H.G) := by
  dsimp only
  let _ := τ
  let _ : TopologicalSpace ((VM × H.G) ≃ₜ (VM × H.G)) := compactOpenHomeoTopology (VM × H.G)
  intro hcohg
  have hcomp_lim : ∀ (f : Finset H.G → H.G),
      (∀ y : H.G, Tendsto (fun D ↦ f D * y) (lX : Filter (Finset H.G)) (𝓝 y)) →
      Tendsto (fun D ↦ vmProdShift hR 0 (f D)) (lX : Filter (Finset H.G))
        (𝓝 (Homeomorph.refl (VM × H.G))) := by
    intro f hf
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK W hW hmap
    have hrect : ∀ p : K, ∃ U : Set VM, ∃ V : Set H.G,
        IsOpen U ∧ IsOpen V ∧ p.val.1 ∈ U ∧ p.val.2 ∈ V ∧ U ×ˢ V ⊆ W := fun p ↦ by
      obtain ⟨U, V, hUo, hVo, hxU, hyV, hsub⟩ :=
        isOpen_prod_iff.mp hW p.val.1 p.val.2 (hmap p.property)
      exact ⟨U, V, hUo, hVo, hxU, hyV, hsub⟩
    choose U V hUo hVo hxU hyV hsub using hrect
    have hcov : K ⊆ ⋃ p : K, U p ×ˢ V p := fun q hq ↦
      mem_iUnion.mpr ⟨⟨q, hq⟩, ⟨hxU ⟨q, hq⟩, hyV ⟨q, hq⟩⟩⟩
    obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover (fun p : K ↦ U p ×ˢ V p)
      (fun p ↦ (hUo p).prod (hVo p)) hcov
    have hK2_fin : (Prod.snd '' K).Finite := hfin _ (hK.image continuous_snd)
    let pairs : Set (K × H.G) := {q | q.1 ∈ F ∧ q.2 ∈ Prod.snd '' K ∧ q.2 ∈ V q.1}
    have hpairs_fin : pairs.Finite :=
      ((Finset.finite_toSet F).prod hK2_fin).subset fun _ h ↦ ⟨h.1, h.2.1⟩
    have hev : ∀ᶠ D in (lX : Filter (Finset H.G)), ∀ q ∈ pairs, f D * q.2 ∈ V q.1 := by
      apply (eventually_all_finite hpairs_fin).mpr
      intro q hq
      exact (hf q.2).eventually ((hVo q.1).mem_nhds hq.2.2)
    filter_upwards [hev] with D hD
    intro x hxK
    obtain ⟨p, hpF, hxU', hyV'⟩ := mem_iUnion₂.mp (hFcov hxK)
    have hq_mem : (p, x.2) ∈ pairs := ⟨hpF, ⟨x, hxK, rfl⟩, hyV'⟩
    have hfx : f D * x.2 ∈ V p := hD (p, x.2) hq_mem
    have hpt : (x.1 + 0, f D * x.2) ∈ U p ×ˢ V p := ⟨by simpa only [add_zero] using hxU', hfx⟩
    exact hsub p hpt
  have htendA := hcomp_lim P.disA hthinA
  have htendB := hcomp_lim P.disB hthinB
  have hcomp := (hcohg.continuous_comp.tendsto _).comp (htendB.prodMk_nhds htendA)
  rw [nhds_induced, tendsto_comap_iff] at hcomp
  let U0 : Set H.G := {x : H.G | P.c x ⊆ {0}}
  have hU0 : IsOpen U0 := hR.finer U0 P.isOpen_zeroTest
  have hW : IsOpen ((univ : Set VM) ×ˢ U0) := isOpen_univ.prod hU0
  have h0W : ((0 : VM), (1 : H.G)) ∈ (univ : Set VM) ×ˢ U0 := ⟨trivial, by simp [U0, P.val_one]⟩
  have hm := ContinuousMap.tendsto_nhds_compactOpen.mp hcomp
    {((0 : VM), (1 : H.G))} isCompact_singleton _ hW
    (fun _ hy ↦ by obtain rfl := mem_singleton_iff.mp hy; exact h0W)
  obtain ⟨D, hD⟩ := hm.exists
  have hmem := (hD (mem_singleton _)).2
  change P.c (P.disA D * (P.disB D * 1)) ⊆ {0} at hmem
  rw [mul_one, P.dis_escape D] at hmem
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hmem (by decide)
  exact absurd h10 (by decide)

private theorem vmProd_thin_core_props {H : RegularGraphData} (P : H.Paint) :
    ∃ τ : TopologicalSpace H.G, P.Realizes τ ∧
      let _ := τ
      UniquelyHomogeneousSpace (VM × H.G) ∧
      ¬CompactSpace (VM × H.G) ∧
      T2Space (VM × H.G) ∧
      ¬TopologicalSpace.MetrizableSpace (VM × H.G) ∧
      ¬CountableHomeomorphismGroup (VM × H.G) ∧
      ¬CompactOpenHomeoGroup (VM × H.G) ∧
      ¬CountableDenseHomogeneousSpace (VM × H.G) := by
  obtain ⟨τ, hR, lX, hfin, hthinA, hthinB⟩ := P.exists_thin_realizes
  refine ⟨τ, hR, ?_⟩
  let _ := τ
  have hT2G : T2Space H.G := P.realizes_t2 hR
  have hT2 : T2Space (VM × H.G) := inferInstance
  have hNotReg : ¬RegularSpace (VM × H.G) := by
    intro hreg
    have hind : Topology.IsInducing (fun y : H.G ↦ ((0 : VM), y)) :=
      Topology.IsInducing.of_comp (continuous_const.prodMk continuous_id)
        continuous_snd Topology.IsInducing.id
    exact P.realizes_not_regular hR hind.regularSpace
  have hNotCpt : ¬CompactSpace (VM × H.G) := fun hc ↦ hNotReg inferInstance
  have hNotMetr : ¬TopologicalSpace.MetrizableSpace (VM × H.G) := fun hm ↦ hNotReg inferInstance
  have hUH : UniquelyHomogeneousSpace (VM × H.G) := by
    refine ⟨fun p q ↦ ?_⟩
    refine ⟨vmProdShift hR (q.1 - p.1) (q.2 * p.2⁻¹), ?_, ?_⟩
    · exact Prod.ext (add_sub_cancel p.1 q.1) (inv_mul_cancel_right q.2 p.2)
    · intro e he
      obtain ⟨a, g, hag⟩ := vm_thin_homeo_split hR e
      have h1 : p.1 + a = q.1 := congrArg Prod.fst ((hag p).symm.trans he)
      have h2 : g * p.2 = q.2 := congrArg Prod.snd ((hag p).symm.trans he)
      have ha : a = q.1 - p.1 := eq_sub_of_add_eq' h1
      have hg : g = q.2 * p.2⁻¹ := eq_mul_inv_of_mul_eq h2
      exact Homeomorph.ext fun u ↦ (hag u).trans (by rw [ha, hg]; rfl)
  have hNotCntH : ¬CountableHomeomorphismGroup (VM × H.G) := by
    intro hcnt
    have : Countable ((VM × H.G) ≃ₜ (VM × H.G)) := hcnt.out
    have hinj : Injective (fun a : VM ↦ vmProdShift hR a 1) := fun a₁ a₂ h ↦ by
      have h0 := congrArg (fun f : (VM × H.G) ≃ₜ (VM × H.G) ↦ (f (0, 1)).1) h
      simpa only [vmProdShift_apply, zero_add, mul_one] using h0
    have hcntVM : Countable VM := hinj.countable
    apply TopologyByExample.VanMill.uncountable_group
    refine ⟨?_⟩
    have hsurj : Surjective (fun a : VM ↦ Homeomorph.addRight a) := fun e ↦ by
      obtain ⟨a, ha⟩ := TopologyByExample.VanMill.translations e
      exact ⟨a, Homeomorph.ext fun x ↦ (ha x).symm⟩
    exact hsurj.countable
  have hNotCOG : ¬CompactOpenHomeoGroup (VM × H.G) :=
    vmProd_thin_not_cog hR lX hfin hthinA hthinB
  have hNotCDH : ¬CountableDenseHomogeneousSpace (VM × H.G) := by
    intro hcdh
    have hsep : SeparableSpace (VM × H.G) := inferInstance
    have hdisc : DiscreteTopology (VM × H.G) := separable_cdh_uniquelyHomogeneous_discrete
    have : RegularSpace (VM × H.G) := inferInstance
    exact hNotReg this
  exact ⟨hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩

private theorem vmProd_thin_abelian_iff {H : RegularGraphData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    let _ := τ
    AbelianHomeomorphismGroup (VM × H.G) ↔ ∀ g₁ g₂ : H.G, g₁ * g₂ = g₂ * g₁ := by
  let _ := τ
  constructor
  · intro hab g₁ g₂
    have hc := congrArg (fun f : (VM × H.G) ≃ₜ (VM × H.G) ↦ (f (0, 1)).2)
      (hab.out (vmProdShift hR 0 g₂) (vmProdShift hR 0 g₁))
    simpa only [Homeomorph.trans_apply, vmProdShift_apply, add_zero, mul_one] using hc
  · intro hcomm
    refine ⟨fun e₁ e₂ ↦ ?_⟩
    obtain ⟨a₁, g₁, h₁⟩ := vm_thin_homeo_split hR e₁
    obtain ⟨a₂, g₂, h₂⟩ := vm_thin_homeo_split hR e₂
    refine Homeomorph.ext fun p ↦ Prod.ext ?_ ?_
    · change (e₂ (e₁ p)).1 = (e₁ (e₂ p)).1
      rw [h₁, h₂, h₂, h₁]; exact add_right_comm p.1 a₁ a₂
    · change (e₂ (e₁ p)).2 = (e₁ (e₂ p)).2
      rw [h₁, h₂, h₂, h₁, ← mul_assoc, ← mul_assoc, hcomm g₂ g₁]

private theorem vmProd_thin_torsion_iff {H : RegularGraphData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    let _ := τ
    TorsionHomeomorphismGroup (VM × H.G) ↔ ∀ g : H.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  let _ := τ
  have hiter : ∀ (a : VM) (g : H.G) (e : (VM × H.G) ≃ₜ (VM × H.G)),
      (∀ p, e p = (p.1 + a, g * p.2)) → ∀ (k : ℕ) (p : VM × H.G),
      (e : VM × H.G → VM × H.G)^[k] p = (p.1 + k • a, g ^ k * p.2) := by
    intro a g e he k
    induction k with
    | zero => intro p; simp only [iterate_zero, id_eq, zero_nsmul, add_zero, pow_zero, one_mul,
        Prod.mk.eta]
    | succ k ih =>
      intro p
      rw [iterate_succ_apply', ih p, he]
      refine Prod.ext ?_ ?_
      · rw [add_nsmul, one_nsmul, add_assoc]
      · rw [pow_succ', mul_assoc]
  constructor
  · intro htor g
    obtain ⟨n, hpos, hn⟩ := htor.out (vmProdShift hR 0 g)
    refine ⟨n, hpos, ?_⟩
    have h0 := congrArg Prod.snd (congrFun hn (0, 1))
    rw [hiter 0 g _ (vmProdShift_apply hR 0 g) n (0, 1)] at h0
    simpa only [mul_one, id_eq] using h0
  · intro htor
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨a, g, hag⟩ := vm_thin_homeo_split hR e
    obtain ⟨n, hpos, hgn⟩ := htor g
    refine ⟨2 * n, by omega, funext fun p ↦ ?_⟩
    rw [hiter a g e hag (2 * n) p]
    refine Prod.ext ?_ ?_
    · change p.1 + (2 * n) • a = p.1
      rw [mul_nsmul, two_nsmul, TopologyByExample.VanMill.boolean, smul_zero, add_zero]
    · change g ^ (2 * n) * p.2 = p.2
      rw [mul_comm, pow_mul, hgn, one_pow, one_mul]

private theorem vmProd_thin_bihom_iff {H : RegularGraphData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    let _ := τ
    BihomogeneousSpace (VM × H.G) ↔ ∀ g : H.G, g * g = 1 := by
  let _ := τ
  constructor
  · intro hbih g
    obtain ⟨e, he1, he2⟩ := hbih.out (0, 1) (0, g)
    obtain ⟨a, h, hag⟩ := vm_thin_homeo_split hR e
    have h1 : h * 1 = g := congrArg Prod.snd ((hag (0, 1)).symm.trans he1)
    have h2 : h * g = 1 := congrArg Prod.snd ((hag (0, g)).symm.trans he2)
    rw [mul_one] at h1
    rwa [h1] at h2
  · intro hsq
    refine ⟨fun p q ↦ ⟨vmProdShift hR (p.1 + q.1) (q.2 * p.2⁻¹), ?_, ?_⟩⟩
    · rw [vmProdShift_apply]
      refine Prod.ext ?_ ?_
      · rw [← add_assoc, TopologyByExample.VanMill.boolean, zero_add]
      · exact inv_mul_cancel_right q.2 p.2
    · rw [vmProdShift_apply]
      refine Prod.ext ?_ ?_
      · rw [add_comm p.1 q.1, ← add_assoc, TopologyByExample.VanMill.boolean, zero_add]
      · have hinv : ∀ x : H.G, x⁻¹ = x := fun x ↦ inv_eq_of_mul_eq_one_right (hsq x)
        have hcomm : ∀ x y : H.G, x * y = y * x := fun x y ↦ by
          have := hsq (x * y)
          calc
            x * y = (x * y)⁻¹ := (hinv (x * y)).symm
            _ = y⁻¹ * x⁻¹ := mul_inv_rev x y
            _ = y * x := by rw [hinv, hinv]
        rw [hinv p.2, hcomm q.2 p.2, mul_assoc, hsq q.2, mul_one]

end VanMillProdThin

/-! ### The four group examples -/

/-- `TBE-OP-6203`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
abelian nontorsion non-COG homeomorphism group and not CDH, via `VanMill.Carrier × (ℤ, τ_thin)`.
-/
public theorem tbe_op_6203 : HomeomorphismProfile00010010011100001101000 := by
  obtain ⟨H, hEsc, hab, htor⟩ := exists_integer_graph
  obtain ⟨P⟩ := H.exists_paint hEsc
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  exact ⟨VM × H.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    (vmProd_thin_abelian_iff hR).mpr hab, (vmProd_thin_torsion_iff hR).not.mpr htor,
    hNotCOG, hNotCDH⟩

/-- `TBE-OP-6215`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
abelian torsion (not bihomogeneous) non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (ℕ →₀ ZMod 3, τ_thin)`. -/
public theorem tbe_op_6215 : HomeomorphismProfile00011010011100001101000 := by
  obtain ⟨H, hEsc, hab, htor, hsq⟩ := exists_ternary_graph
  obtain ⟨P⟩ := H.exists_paint hEsc
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  exact ⟨VM × H.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    (vmProd_thin_abelian_iff hR).mpr hab, (vmProd_thin_torsion_iff hR).mpr htor,
    (vmProd_thin_bihom_iff hR).not.mpr hsq, hNotCOG, hNotCDH⟩

/-- `TBE-OP-6186`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
nonabelian torsion non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (Equiv.Perm (Fin 3) × (ℕ →₀ ZMod 2), τ_thin)`. -/
public theorem tbe_op_6186 : HomeomorphismProfile00001010011100001101000 := by
  obtain ⟨H, hEsc, hab, htor⟩ := exists_perm_binary_graph
  obtain ⟨P⟩ := H.exists_paint hEsc
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  exact ⟨VM × H.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    (vmProd_thin_abelian_iff hR).not.mpr hab, (vmProd_thin_torsion_iff hR).mpr htor,
    hNotCOG, hNotCDH⟩

/-- `TBE-OP-6171`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
nonabelian nontorsion non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (Equiv.Perm (Fin 3) × ℤ, τ_thin)`. -/
public theorem tbe_op_6171 : HomeomorphismProfile00000010011100001101000 := by
  obtain ⟨H, hEsc, hab, htor⟩ := exists_perm_integer_graph
  obtain ⟨P⟩ := H.exists_paint hEsc
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  exact ⟨VM × H.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    (vmProd_thin_abelian_iff hR).not.mpr hab, (vmProd_thin_torsion_iff hR).not.mpr htor,
    hNotCOG, hNotCDH⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeo2VanMillThin

end
end _Consolidated_001
