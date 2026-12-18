/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SparseTwin011
import TopologyByExample.Spaces.VanMill.Main
import TopologyByExample.Theorems.TinyBundle063

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart04`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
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

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeo2VanMillThin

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

/-- Input data for the bi-invariant 2-way contact Cayley graph engine on a countable group `G`. -/
private structure RegularGraphData where
  G : Type
  [instGroup : Group G]
  [instDecEq : DecidableEq G]
  [instCount : Countable G]
  [instInf : Infinite G]
  IsGen : G → Prop
  one_not_gen : ¬IsGen 1
  gen_inv : ∀ g, IsGen g → IsGen g⁻¹
  gen_conj : ∀ g p, IsGen (p⁻¹ * g * p) ↔ IsGen g
  connected : ∀ (P : G → Prop), (∀ x y, IsGen (x⁻¹ * y) → (P x ↔ P y)) → ∀ x y, P x ↔ P y
  Reserved : Set G
  one_not_reserved : (1 : G) ∉ Reserved
  avoid_pair : ∀ (D : Finset G) (x y : G), ∃ t : G,
    t * x ∉ D ∧ t * y ∉ D ∧ t * x ∉ Reserved ∧ t * y ∉ Reserved ∧
    (∀ d ∈ D, ¬IsGen (d⁻¹ * (t * x))) ∧ (∀ d ∈ D, ¬IsGen (d⁻¹ * (t * y)))
  avoid_pt : ∀ (D T : Finset G), ∃ w : G,
    (∀ t ∈ T, t * w ∉ D) ∧ (∀ t ∈ T, t * w ∉ Reserved) ∧
    (∀ t ∈ T, ∀ d ∈ D, ¬IsGen (d⁻¹ * (t * w)))
  discont_step : ∀ (D : Finset G), ∃ a b : G,
    (∀ t : G, t * a = a * t) ∧ (∀ t : G, t * b = b * t) ∧
    a * b ∉ D ∧ a * b ∉ Reserved ∧
    (∀ d ∈ D, a * d ∉ D ∧ b * d ∉ D ∧ a * d ∉ Reserved ∧ b * d ∉ Reserved ∧
      a * d ≠ a * b ∧ b * d ≠ a * b ∧ ¬IsGen (d⁻¹ * (a * b))) ∧
    (∀ d₁ ∈ D, ∀ d₂ ∈ D, a * d₁ ≠ b * d₂ ∧
      ¬IsGen (d₁⁻¹ * (a * d₂)) ∧ ¬IsGen (d₁⁻¹ * (b * d₂)) ∧
      ¬IsGen ((a * d₁)⁻¹ * (b * d₂)))
  KillIdx : Type
  [instCountKill : Countable KillIdx]
  Kills : KillIdx → (G ≃ G) → Prop
  catch_all : ∀ (f : G ≃ G),
    (∀ x y : G, IsGen ((f x)⁻¹ * f y) ↔ IsGen (x⁻¹ * y)) → f 1 = 1 → f ≠ Equiv.refl G →
    ∃ i : KillIdx, Kills i f
  kill_step : ∀ (i : KillIdx) (D T : Finset G), ∃ (w : G) (C : Finset G),
    (∀ t ∈ T, t * w ∉ D) ∧ (∀ t ∈ T, t * w ∉ Reserved) ∧
    (∀ t ∈ T, ∀ d ∈ D, ¬IsGen (d⁻¹ * (t * w))) ∧
    (∀ v ∈ C, v ∉ D) ∧ (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ Reserved) ∧
    (∀ f : G ≃ G, Kills i f → f w ∈ C)

attribute [instance] RegularGraphData.instGroup RegularGraphData.instDecEq
  RegularGraphData.instCount RegularGraphData.instInf RegularGraphData.instCountKill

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


private theorem step_discont (H : RegularGraphData) (st : H.State) (D : Finset H.G) :
    ∃ (st' : H.State) (a b : H.G), st.Extends st' ∧
      (∀ t : H.G, t * a = a * t) ∧ (∀ t : H.G, t * b = b * t) ∧
      (∀ d ∈ D, d ∈ st'.dom ∧ a * d ∈ st'.dom ∧ b * d ∈ st'.dom ∧
        st'.val (a * d) = st'.val d ∧ st'.val (b * d) = st'.val d) ∧
      a * b ∈ st'.dom ∧ st'.val (a * b) = {1} := by
  classical
  obtain ⟨st0, hext0, hD0, _⟩ := H.step_ensure st D
  obtain ⟨a, b, ha_c, hb_c, habD, habR, hd1, hd2⟩ := H.discont_step st0.dom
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
private def doTask (H : RegularGraphData) (st : H.State) (t : H.Task) :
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
    have hd := H.step_discont st D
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
    (enumT : ℕ → H.Task) (henumT : ∀ (t : H.Task) (N : ℕ), ∃ k ≥ N, enumT k = t)
    (seq : ℕ → H.State) (hseq_succ : ∀ k, seq (k + 1) = (H.doTask (seq k) (enumT k)).val)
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

private theorem exists_paint (H : RegularGraphData) : Nonempty (H.Paint) := by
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
  let seq : ℕ → H.State := Nat.rec H.initState fun k st ↦ (H.doTask st (enumT k)).val
  have hstep_ext : ∀ k, (seq k).Extends (seq (k + 1)) :=
    fun k ↦ (H.doTask (seq k) (enumT k)).property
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
      change (H.doTask (seq k) (enumT k)).val = _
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
      change (H.doTask (seq k) (enumT k)).val = _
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
      change (H.doTask (seq k) (enumT k)).val = _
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
      change (H.doTask (seq k) (enumT k)).val = _
      rw [hk]; simp only [doTask, ht, ↓reduceDIte, exists_and_left]
    obtain ⟨z, _, hdom, hval⟩ := hstep.choose_spec
    refine ⟨z, fun t htT ↦ ?_⟩
    obtain ⟨hx, hy, hz⟩ := hdom t htT
    rw [hc_eq (k + 1) _ (hseq ▸ hz), hc_eq (k + 1) _ (hseq ▸ hx),
      hc_eq (k + 1) _ (hseq ▸ hy), hseq]
    exact hval t htT
  have hclose_wit := H.exists_paint_close enumT henumT seq (fun _ ↦ rfl) hmono c hc_eq hdom_all
  have hdis_ex : ∀ D : Finset H.G, ∃ a b : H.G,
      (∀ t : H.G, t * a = a * t ∧ t * b = b * t) ∧
      (∀ d ∈ D, c (a * d) = c d ∧ c (b * d) = c d) ∧
      c (a * b) = {1} := by
    intro D
    obtain ⟨k, _, hk⟩ := henumT (Task.discont D) 0
    have hstep := H.step_discont (seq k) D
    have hseq : seq (k + 1) = hstep.choose := by
      change (H.doTask (seq k) (enumT k)).val = _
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
      change (H.doTask (seq k) (enumT k)).val = _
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

/-! ### Part 4: Instantiation 1 — `Multiplicative ℤ` (`TBE-OP-6203`) -/

section InstInt

private abbrev IntG : Type := Multiplicative ℤ

private instance : Countable IntG := inferInstanceAs (Countable ℤ)
private instance : Infinite IntG := inferInstanceAs (Infinite ℤ)

private def intIsGen (g : IntG) : Prop :=
  Multiplicative.toAdd g = 1 ∨ Multiplicative.toAdd g = -1

private theorem int_aut_dichotomy (f : IntG ≃ IntG)
    (hE : ∀ x y : IntG, intIsGen ((f x)⁻¹ * f y) ↔ intIsGen (x⁻¹ * y))
    (h1 : f 1 = 1) :
    f = Equiv.refl IntG ∨ ∀ x : IntG, Multiplicative.toAdd (f x) = -(Multiplicative.toAdd x) := by
  have hstep : ∀ x y : IntG,
      (Multiplicative.toAdd (f y) = Multiplicative.toAdd (f x) + 1 ∨
        Multiplicative.toAdd (f y) = Multiplicative.toAdd (f x) - 1) ↔
      (Multiplicative.toAdd y = Multiplicative.toAdd x + 1 ∨
        Multiplicative.toAdd y = Multiplicative.toAdd x - 1) := by
    intro x y
    have h := hE x y
    simp only [intIsGen, toAdd_mul, toAdd_inv] at h
    constructor <;> intro hm
    · rcases h.mp (by omega) with h' | h' <;> omega
    · rcases h.mpr (by omega) with h' | h' <;> omega
  have hf0 : Multiplicative.toAdd (f (Multiplicative.ofAdd 0)) = 0 := by
    change Multiplicative.toAdd (f 1) = 0; rw [h1]; rfl
  have hf1_or : Multiplicative.toAdd (f (Multiplicative.ofAdd 1)) = 1 ∨
      Multiplicative.toAdd (f (Multiplicative.ofAdd 1)) = -1 := by
    have h := (hstep (Multiplicative.ofAdd 0) (Multiplicative.ofAdd 1)).mpr (Or.inl (by simp))
    rw [hf0] at h
    rcases h with h | h <;> [left; right] <;> omega
  have hbranch : ∀ s : ℤ, (s = 1 ∨ s = -1) →
      Multiplicative.toAdd (f (Multiplicative.ofAdd 1)) = s →
      ∀ x : IntG, Multiplicative.toAdd (f x) = s * Multiplicative.toAdd x := by
    intro s hs h1s
    have hnat : ∀ n : ℕ, Multiplicative.toAdd (f (Multiplicative.ofAdd (n : ℤ))) = s * n := by
      intro n
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        match n with
        | 0 => simpa only [CharP.cast_eq_zero, ofAdd_zero, mul_zero, toAdd_eq_zero] using hf0
        | 1 => simpa only [Nat.cast_one, mul_one] using h1s
        | k + 2 =>
          have hk1 := ih (k + 1) (by omega)
          have hk0 := ih k (by omega)
          have hadj := (hstep (Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ))
            (Multiplicative.ofAdd ((k + 2 : ℕ) : ℤ))).mpr (Or.inl (by
              simp only [toAdd_ofAdd]; push_cast; omega))
          rw [hk1] at hadj
          have hne : f (Multiplicative.ofAdd ((k + 2 : ℕ) : ℤ)) ≠
              f (Multiplicative.ofAdd (k : ℤ)) := by
            intro heq
            have := f.injective heq
            have h0 := congrArg Multiplicative.toAdd this
            simp only [toAdd_ofAdd] at h0
            omega
          have hne' : Multiplicative.toAdd (f (Multiplicative.ofAdd ((k + 2 : ℕ) : ℤ))) ≠
              s * k := by
            intro heq
            apply hne
            apply Multiplicative.toAdd.injective
            rw [heq, hk0]
          rcases hs with rfl | rfl <;> rcases hadj with h | h <;> push_cast at * <;> omega
    have hneg1 : Multiplicative.toAdd (f (Multiplicative.ofAdd (-1))) = -s := by
      have hadj := (hstep (Multiplicative.ofAdd 0) (Multiplicative.ofAdd (-1))).mpr
        (Or.inr (by simp))
      rw [hf0] at hadj
      have hne : Multiplicative.toAdd (f (Multiplicative.ofAdd (-1))) ≠ s := by
        intro heq
        have hfeq : f (Multiplicative.ofAdd (-1)) = f (Multiplicative.ofAdd 1) :=
          Multiplicative.toAdd.injective (heq.trans h1s.symm)
        have h0 := congrArg Multiplicative.toAdd (f.injective hfeq)
        simp only [Int.reduceNeg, ofAdd_neg, toAdd_inv, toAdd_ofAdd, reduceCtorEq] at h0
      rcases hs with rfl | rfl <;> rcases hadj with h | h <;> omega
    have hneg : ∀ n : ℕ, Multiplicative.toAdd (f (Multiplicative.ofAdd (-(n : ℤ)))) = -(s * n) := by
      intro n
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        match n with
        | 0 => simpa only [CharP.cast_eq_zero, neg_zero, ofAdd_zero, mul_zero,
            toAdd_eq_zero] using hf0
        | 1 => simpa only [Nat.cast_one, Int.reduceNeg, ofAdd_neg, mul_one] using hneg1
        | k + 2 =>
          have hk1 := ih (k + 1) (by omega)
          have hk0 := ih k (by omega)
          have hadj := (hstep (Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ)))
            (Multiplicative.ofAdd (-((k + 2 : ℕ) : ℤ)))).mpr (Or.inr (by
              simp only [toAdd_ofAdd]; push_cast; omega))
          rw [hk1] at hadj
          have hne : Multiplicative.toAdd (f (Multiplicative.ofAdd (-((k + 2 : ℕ) : ℤ)))) ≠
              -(s * k) := by
            intro heq
            have hfeq : f (Multiplicative.ofAdd (-((k + 2 : ℕ) : ℤ))) =
                f (Multiplicative.ofAdd (-(k : ℤ))) :=
              Multiplicative.toAdd.injective (heq.trans hk0.symm)
            have h0 := congrArg Multiplicative.toAdd (f.injective hfeq)
            simp only [toAdd_ofAdd] at h0
            omega
          rcases hs with rfl | rfl <;> rcases hadj with h | h <;> push_cast at * <;> omega
    intro x
    obtain ⟨m, hm | hm⟩ := Int.eq_nat_or_neg (Multiplicative.toAdd x)
    · have hx : x = Multiplicative.ofAdd (m : ℤ) := Multiplicative.toAdd.injective (by
        simp only [hm, toAdd_ofAdd])
      rw [hx]; simpa only [toAdd_ofAdd] using hnat m
    · have hx : x = Multiplicative.ofAdd (-(m : ℤ)) := Multiplicative.toAdd.injective (by
        simp only [hm, ofAdd_neg, toAdd_inv, toAdd_ofAdd])
      rw [hx]; simpa only [ofAdd_neg, toAdd_inv, toAdd_ofAdd, mul_neg] using hneg m
  rcases hf1_or with h | h
  · left
    ext x
    have := hbranch 1 (Or.inl rfl) h x
    simpa only [Equiv.refl_apply, EmbeddingLike.apply_eq_iff_eq, one_mul] using this
  · right
    intro x
    have := hbranch (-1) (Or.inr rfl) h x
    simpa only [Int.reduceNeg, neg_mul, one_mul] using this

private def intGraphData : RegularGraphData where
  G := IntG
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstance
  instInf := inferInstance
  IsGen := intIsGen
  one_not_gen := by simp only [intIsGen, toAdd_one, zero_ne_one, Int.reduceNeg, zero_eq_neg,
      one_ne_zero, or_self, not_false_eq_true]
  gen_inv := fun g hg ↦ by
    rcases hg with h | h <;> [right; left] <;> simp [toAdd_inv, h]
  gen_conj := fun g p ↦ by simp only [intIsGen, inv_mul_cancel_comm, Int.reduceNeg]
  connected := fun P hP x y ↦ by
    have hstep : ∀ n : ℤ, P (Multiplicative.ofAdd n) ↔ P (Multiplicative.ofAdd 0) := by
      have hpos : ∀ k : ℕ, P (Multiplicative.ofAdd (k : ℤ)) ↔ P (Multiplicative.ofAdd 0) := by
        intro k
        induction k with
        | zero => rfl
        | succ k ih =>
          have he : intIsGen ((Multiplicative.ofAdd (k : ℤ))⁻¹ *
              Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ)) := by
            left; simp only [Nat.cast_add, Nat.cast_one, ofAdd_add, inv_mul_cancel_left,
                toAdd_ofAdd]
          exact (hP _ _ he).symm.trans ih
      have hneg : ∀ k : ℕ, P (Multiplicative.ofAdd (-(k : ℤ))) ↔ P (Multiplicative.ofAdd 0) := by
        intro k
        induction k with
        | zero => rfl
        | succ k ih =>
          have he : intIsGen ((Multiplicative.ofAdd (-(k : ℤ)))⁻¹ *
              Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ))) := by
            right; simp only [ofAdd_neg, inv_inv, Nat.cast_add, Nat.cast_one, neg_add_rev,
                Int.reduceNeg, ofAdd_add, mul_inv_cancel_comm_assoc, toAdd_inv, toAdd_ofAdd]
          exact (hP _ _ he).symm.trans ih
      intro n
      obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg n
      · exact hpos k
      · exact hneg k
    have hx : x = Multiplicative.ofAdd (Multiplicative.toAdd x) := (ofAdd_toAdd x).symm
    have hy : y = Multiplicative.ofAdd (Multiplicative.toAdd y) := (ofAdd_toAdd y).symm
    rw [hx, hy]
    exact (hstep _).trans (hstep _).symm
  Reserved := ∅
  one_not_reserved := Set.notMem_empty _
  avoid_pair := fun D x y ↦ by
    let B : ℤ := (D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs) : ℕ) +
      (Multiplicative.toAdd x).natAbs + (Multiplicative.toAdd y).natAbs + 5
    refine ⟨Multiplicative.ofAdd B, ?_, ?_, Set.notMem_empty _, Set.notMem_empty _, ?_, ?_⟩
    · intro hm
      have hle := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have h1 : Multiplicative.toAdd (Multiplicative.ofAdd B * x) = B + Multiplicative.toAdd x := by
        simp only [toAdd_mul, toAdd_ofAdd]
      omega
    · intro hm
      have hle := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have h1 : Multiplicative.toAdd (Multiplicative.ofAdd B * y) = B + Multiplicative.toAdd y := by
        simp only [toAdd_mul, toAdd_ofAdd]
      omega
    · intro d hd hg
      have hle := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
      rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro d hd hg
      have hle := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
      rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
  avoid_pt := fun D T ↦ by
    let B : ℤ := (D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs) : ℕ) +
      (T.sup (fun t ↦ (Multiplicative.toAdd t).natAbs) : ℕ) + 5
    refine ⟨Multiplicative.ofAdd B, ?_, fun _ _ ↦ Set.notMem_empty _, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      have h1 : Multiplicative.toAdd (t * Multiplicative.ofAdd B) = Multiplicative.toAdd t + B := by
        simp only [toAdd_mul, toAdd_ofAdd]
      omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega

  discont_step := fun D ↦ by
    let M : ℕ := D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs)
    let B : ℤ := 4 * (M : ℤ) + 20
    let a : IntG := Multiplicative.ofAdd B
    let b : IntG := Multiplicative.ofAdd (10 * B)
    refine ⟨a, b, fun t ↦ mul_comm t a, fun t ↦ mul_comm t b, ?_, Set.notMem_empty _, ?_, ?_⟩
    · intro hm
      have hle := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have h1 : Multiplicative.toAdd (a * b) = 11 * B := by simp [a, b, toAdd_mul]; ring
      omega
    · intro d hd
      have hle := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) hd
      refine ⟨?_, ?_, Set.notMem_empty _, Set.notMem_empty _, ?_, ?_, ?_⟩
      · intro hm
        have hle2 := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) hm
        have h1 : Multiplicative.toAdd (a * d) = B + Multiplicative.toAdd d := by
          simp only [toAdd_mul, toAdd_ofAdd, a]
        omega
      · intro hm
        have hle2 := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) hm
        have h1 : Multiplicative.toAdd (b * d) = 10 * B + Multiplicative.toAdd d := by
          simp only [toAdd_mul, toAdd_ofAdd, b]
        omega
      · intro heq
        have h0 := congrArg Multiplicative.toAdd heq
        simp only [a, b, toAdd_mul, toAdd_ofAdd] at h0; omega
      · intro heq
        have h0 := congrArg Multiplicative.toAdd heq
        simp only [a, b, toAdd_mul, toAdd_ofAdd] at h0; omega
      · rintro (h | h) <;> simp only [a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro d₁ hd₁ d₂ hd₂
      have hle1 := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) hd₁
      have hle2 := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) hd₂
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro heq
        have h0 := congrArg Multiplicative.toAdd heq
        simp only [a, b, toAdd_mul, toAdd_ofAdd] at h0; omega
      · rintro (h | h) <;> simp only [a, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
      · rintro (h | h) <;> simp only [b, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
      · rintro (h | h) <;> simp only [a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega

  KillIdx := Unit
  instCountKill := inferInstance
  Kills := fun _ f ↦ ∀ x : IntG, Multiplicative.toAdd (f x) = -(Multiplicative.toAdd x)
  catch_all := fun f hE h1 hne ↦ by
    rcases int_aut_dichotomy f hE h1 with rfl | hneg
    · exact (hne rfl).elim
    · exact ⟨(), hneg⟩
  kill_step := fun _ D T ↦ by
    let B : ℤ := (D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs) : ℕ) +
      (T.sup (fun t ↦ (Multiplicative.toAdd t).natAbs) : ℕ) + 5
    refine ⟨Multiplicative.ofAdd B, {Multiplicative.ofAdd (-B)}, ?_,
      fun _ _ ↦ Set.notMem_empty _, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      have h1 : Multiplicative.toAdd (t * Multiplicative.ofAdd B) = Multiplicative.toAdd t + B := by
        simp only [toAdd_mul, toAdd_ofAdd]
      omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have h1 : (Multiplicative.toAdd (Multiplicative.ofAdd (-B))).natAbs = B.natAbs := by simp
      omega
    · intro v hv t ht hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      have h1 := congrArg Multiplicative.toAdd hvt
      simp only [toAdd_mul, toAdd_ofAdd] at h1
      omega
    · intro f hf
      rw [Finset.mem_singleton]
      apply Multiplicative.toAdd.injective
      simpa only [ofAdd_neg, toAdd_inv, toAdd_ofAdd] using hf (Multiplicative.ofAdd B)


/-- `TBE-OP-6203`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
abelian nontorsion non-COG homeomorphism group and not CDH, via `VanMill.Carrier × (ℤ, τ_thin)`.
-/
public theorem tbe_op_6203 : HomeomorphismProfile00010010011100001101000 := by
  obtain ⟨P⟩ := intGraphData.exists_paint
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  have hAb : AbelianHomeomorphismGroup (VM × intGraphData.G) :=
    (vmProd_thin_abelian_iff hR).mpr fun a b ↦ mul_comm (G := IntG) a b
  have hNotTor : ¬TorsionHomeomorphismGroup (VM × intGraphData.G) := by
    intro htor
    obtain ⟨n, hn, heq⟩ := (vmProd_thin_torsion_iff hR).mp htor (Multiplicative.ofAdd (1 : ℤ))
    have h0 := congrArg Multiplicative.toAdd (show (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 from heq)
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at h0
    omega
  exact ⟨VM × intGraphData.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    hAb, hNotTor, hNotCOG, hNotCDH⟩

end InstInt

/-! ### Part 5: Explicit triangle-free tree on `ℕ` with degree `5 * n + 10` -/

section NatTree

private def childStart : ℕ → ℕ
  | 0 => 1
  | n + 1 => childStart n + (if n = 0 then 10 else 5 * n + 9)

private theorem childStart_lt_succ (n : ℕ) : childStart n < childStart (n + 1) := by
  simp only [childStart]; split_ifs <;> omega

private theorem childStart_strictMono : StrictMono childStart :=
  strictMono_nat_of_lt_succ childStart_lt_succ

private theorem lt_childStart (n : ℕ) : n < childStart n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [childStart]; split_ifs <;> omega

private def isChild (p c : ℕ) : Prop :=
  childStart p ≤ c ∧ c < childStart (p + 1)

private instance (p c : ℕ) : Decidable (isChild p c) := by
  unfold isChild; infer_instance

private theorem isChild_lt {p c : ℕ} (h : isChild p c) : p < c :=
  lt_of_lt_of_le (lt_childStart p) h.1

private theorem isChild_unique {p₁ p₂ c : ℕ} (h1 : isChild p₁ c) (h2 : isChild p₂ c) :
    p₁ = p₂ := by
  rcases h1 with ⟨h1a, h1b⟩
  rcases h2 with ⟨h2a, h2b⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : childStart (p₁ + 1) ≤ childStart p₂ := childStart_strictMono.monotone hlt
    omega
  · have hle : childStart (p₂ + 1) ≤ childStart p₁ := childStart_strictMono.monotone hgt
    omega

private theorem exists_parent {c : ℕ} (hc : 0 < c) : ∃ p : ℕ, isChild p c := by
  have hex : ∃ n : ℕ, c < childStart (n + 1) := ⟨c, lt_of_lt_of_le (lt_childStart c)
    (le_of_lt (childStart_lt_succ c))⟩
  let p := Nat.find hex
  have hp_spec : c < childStart (p + 1) := Nat.find_spec hex
  refine ⟨p, ?_, hp_spec⟩
  cases hp : p with
  | zero => exact hc
  | succ k =>
    have hnot : ¬(c < childStart (k + 1)) :=
      Nat.find_min hex (show k < Nat.find hex by omega)
    omega

private def treeAdj (i j : ℕ) : Prop :=
  isChild i j ∨ isChild j i

private instance (i j : ℕ) : Decidable (treeAdj i j) := by
  unfold treeAdj; infer_instance

private theorem treeAdj_irrefl (n : ℕ) : ¬treeAdj n n := by
  rintro (h | h) <;> exact Nat.lt_irrefl n (isChild_lt h)

private theorem treeAdj_symm {i j : ℕ} (h : treeAdj i j) : treeAdj j i :=
  h.symm

private theorem treeAdj_ne {i j : ℕ} (h : treeAdj i j) : i ≠ j :=
  fun heq ↦ treeAdj_irrefl i (heq ▸ h)

private theorem treeAdj_triangle_free {i j k : ℕ}
    (hij : treeAdj i j) (hjk : treeAdj j k) (hik : treeAdj i k) : False := by
  rcases hij with h1 | h1 <;> rcases hjk with h2 | h2 <;> rcases hik with h3 | h3
  · exact Nat.ne_of_lt (isChild_lt h1) (isChild_unique h3 h2)
  · have := isChild_lt h1; have := isChild_lt h2; have := isChild_lt h3; omega
  · exact Nat.ne_of_lt (isChild_lt h3) (isChild_unique h1 h2)
  · exact Nat.ne_of_gt (isChild_lt h3) (isChild_unique h1 h2)
  · exact Nat.ne_of_lt (isChild_lt h1) (isChild_unique h2 h3)
  · exact Nat.ne_of_lt (isChild_lt h2) (isChild_unique h1 h3)
  · have := isChild_lt h1; have := isChild_lt h2; have := isChild_lt h3; omega
  · exact Nat.ne_of_gt (isChild_lt h2) (isChild_unique h1 h3)

private theorem treeAdj_connected (P : ℕ → Prop)
    (hP : ∀ i j, treeAdj i j → (P i ↔ P j)) (n : ℕ) : P n ↔ P 0 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · rfl
    · obtain ⟨p, hp⟩ := exists_parent hpos
      exact (hP p n (Or.inl hp)).symm.trans (ih p (isChild_lt hp))

private def treeNbrs (n : ℕ) : Finset ℕ :=
  Finset.Ico (childStart n) (childStart (n + 1)) ∪
    (Finset.range n).filter (fun p ↦ isChild p n)

private theorem mem_treeNbrs_iff (n m : ℕ) : m ∈ treeNbrs n ↔ treeAdj n m := by
  simp only [treeNbrs, Finset.mem_union, Finset.mem_Ico, Finset.mem_filter, Finset.mem_range,
    treeAdj]
  constructor
  · rintro (h | ⟨_, h⟩)
    · exact Or.inl h
    · exact Or.inr h
  · rintro (h | h)
    · exact Or.inl h
    · exact Or.inr ⟨isChild_lt h, h⟩

private theorem card_treeNbrs (n : ℕ) : (treeNbrs n).card = 5 * n + 10 := by
  have hdisj : Disjoint (Finset.Ico (childStart n) (childStart (n + 1)))
      ((Finset.range n).filter (fun p ↦ isChild p n)) := by
    rw [Finset.disjoint_left]
    intro m hm1 hm2
    rw [Finset.mem_Ico] at hm1
    rw [Finset.mem_filter, Finset.mem_range] at hm2
    have := lt_childStart n
    omega
  rw [treeNbrs, Finset.card_union_of_disjoint hdisj, Nat.card_Ico]
  cases n with
  | zero =>
    simp only [childStart, ↓reduceIte, Nat.reduceAdd, Nat.add_one_sub_one, Finset.range_zero,
        Finset.filter_empty, Finset.card_empty, add_zero, mul_zero, zero_add]
  | succ k =>
    obtain ⟨p, hp⟩ := exists_parent (Nat.succ_pos k)
    have hfilt : (Finset.range (k + 1)).filter (fun q ↦ isChild q (k + 1)) = {p} := by
      ext q
      simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
      exact ⟨fun ⟨_, hq⟩ ↦ isChild_unique hq hp, fun hq ↦ hq ▸ ⟨isChild_lt hp, hp⟩⟩
    rw [hfilt, Finset.card_singleton]
    simp only [childStart, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte]
    omega

private theorem not_treeAdj_1_2 : ¬treeAdj 1 2 := by decide
private theorem not_treeAdj_1_3 : ¬treeAdj 1 3 := by decide
private theorem not_treeAdj_2_3 : ¬treeAdj 2 3 := by decide

end NatTree

/-! ### Part 6: Common Finsupp helpers and `Z2Vec` (`TBE-OP-6238`) -/

section InstZ2

private abbrev Z2A : Type := ℕ →₀ ZMod 2
private abbrev Z2G : Type := Multiplicative Z2A

private theorem card_support_single_le {α M : Type*} [Zero M] (a : α) (b : M) :
    (Finsupp.single a b).support.card ≤ 1 :=
  (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)

private theorem single_ne {α M : Type*} [Zero M] {a a' : α} {b : M} (h : a ≠ a') :
    Finsupp.single a b a' = 0 :=
  Finsupp.single_eq_of_ne h.symm

private theorem countable_finsupp_nat {α : Type} [Zero α] [Countable α] :
    Countable (ℕ →₀ α) := by
  classical
  let enc : (ℕ →₀ α) → Finset (ℕ × α) := fun v ↦ v.support.image fun n ↦ (n, v n)
  refine Function.Injective.countable (f := enc) fun u v huv ↦ ?_
  ext n
  by_cases hu : n ∈ u.support
  · have hmem : (n, u n) ∈ enc v := huv ▸ Finset.mem_image.mpr ⟨n, hu, rfl⟩
    obtain ⟨m, _, hm⟩ := Finset.mem_image.mp hmem
    obtain ⟨rfl, hv⟩ := Prod.mk.inj hm
    exact hv.symm
  · have hu0 : u n = 0 := Finsupp.notMem_support_iff.mp hu
    by_cases hv : n ∈ v.support
    · have hmem : (n, v n) ∈ enc u := huv.symm ▸ Finset.mem_image.mpr ⟨n, hv, rfl⟩
      obtain ⟨m, hm, hmeq⟩ := Finset.mem_image.mp hmem
      obtain ⟨rfl, _⟩ := Prod.mk.inj hmeq
      exact (hu hm).elim
    · exact hu0.trans (Finsupp.notMem_support_iff.mp hv).symm

private instance : Countable Z2G := countable_finsupp_nat (α := ZMod 2)

private instance : Infinite Z2G :=
  Infinite.of_injective (fun n : ℕ ↦ Multiplicative.ofAdd (Finsupp.single n (1 : ZMod 2)))
    fun m n h ↦ by
      have h0 := congrArg (fun v : Z2A ↦ v m) (Multiplicative.ofAdd.injective h)
      by_contra hne
      simp only [Finsupp.single_eq_same, single_ne (Ne.symm hne), one_ne_zero] at h0

private def z2e (n : ℕ) : Z2A := Finsupp.single n (1 : ZMod 2)

private theorem z2_add_self (v : Z2A) : v + v = 0 := by
  ext n; simp only [Finsupp.add_apply, Finsupp.zero_apply]
  have : ∀ a : ZMod 2, a + a = 0 := by decide
  exact this (v n)

private theorem z2_sub_eq_add (u v : Z2A) : u - v = u + v := by
  ext n; simp only [Finsupp.sub_apply, Finsupp.add_apply]
  have : ∀ a b : ZMod 2, a - b = a + b := by decide
  exact this (u n) (v n)

private theorem z2_neg_eq_self (v : Z2A) : -v = v := by
  ext n; simp only [Finsupp.neg_apply]
  have : ∀ a : ZMod 2, -a = a := by decide
  exact this (v n)

private theorem z2e_ne_zero (n : ℕ) : z2e n ≠ 0 := by
  intro h
  have := congrArg (fun v : Z2A ↦ v n) h
  simp only [z2e, Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at this

private theorem z2e_inj {i j : ℕ} (h : z2e i = z2e j) : i = j := by
  by_contra hne
  have := congrArg (fun v : Z2A ↦ v i) h
  simp only [z2e, Finsupp.single_eq_same, single_ne (Ne.symm hne), one_ne_zero] at this

private theorem z2_pair_ne_zero {i j : ℕ} (hij : i ≠ j) : z2e i + z2e j ≠ 0 := by
  intro h
  have := congrArg (fun v : Z2A ↦ v i) h
  simp only [z2e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same, single_ne hij.symm,
      add_zero, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at this

private theorem z2_pair_ne_single {i j k : ℕ} (hij : i ≠ j) : z2e i + z2e j ≠ z2e k := by
  intro h
  by_cases hik : i = k
  · subst hik
    have := congrArg (fun v : Z2A ↦ v j) h
    simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same, zero_add,
        one_ne_zero] at this
  · have := congrArg (fun v : Z2A ↦ v i) h
    simp [z2e, Finsupp.single_eq_same, single_ne hij.symm,
      single_ne (Ne.symm hik)] at this

private theorem z2_pair_eq_pair {i j a b : ℕ} (hij : i ≠ j) (hab : a ≠ b)
    (h : z2e i + z2e j = z2e a + z2e b) : (i = a ∧ j = b) ∨ (i = b ∧ j = a) := by
  have hi : (z2e a + z2e b) i = 1 := by
    rw [← h]; simp only [z2e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
        single_ne hij.symm, add_zero]
  have hj : (z2e a + z2e b) j = 1 := by
    rw [← h]; simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same,
        zero_add]
  by_cases hia : i = a
  · subst hia
    by_cases hjb : j = b
    · exact Or.inl ⟨rfl, hjb⟩
    · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, single_ne (Ne.symm hjb),
        add_zero, zero_ne_one] at hj
  · by_cases hib : i = b
    · subst hib
      by_cases hja : j = a
      · exact Or.inr ⟨rfl, hja⟩
      · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hja), single_ne hij,
          add_zero, zero_ne_one] at hj
    · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hia),
        single_ne (Ne.symm hib), add_zero, zero_ne_one] at hi

private def z2IsGenA (v : Z2A) : Prop :=
  (∃ n : ℕ, v = z2e n) ∨ (∃ i j : ℕ, treeAdj i j ∧ v = z2e i + z2e j)

private theorem z2IsGenA_support_le_two {v : Z2A} (hv : z2IsGenA v) : v.support.card ≤ 2 := by
  rcases hv with ⟨n, rfl⟩ | ⟨i, j, _, rfl⟩
  · exact (card_support_single_le n 1).trans (by omega)
  · calc
      (z2e i + z2e j).support.card ≤ (z2e i).support.card + (z2e j).support.card :=
        (Finset.card_le_card Finsupp.support_add).trans (Finset.card_union_le _ _)
      _ ≤ 1 + 1 := add_le_add (card_support_single_le i 1)
          (card_support_single_le j 1)
      _ = 2 := rfl

private theorem z2_cn_single (n : ℕ) :
    {u : Z2A | z2IsGenA u ∧ z2IsGenA (u + z2e n)} =
      ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A) := by
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_union,
    Finset.mem_image, mem_treeNbrs_iff]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨m, rfl⟩ | ⟨i, j, hij, rfl⟩
    · by_cases hmn : m = n
      · subst hmn; rw [z2_add_self] at hun
        rcases hun with ⟨k, hk⟩ | ⟨a, b, hab, hk⟩
        · exact (z2e_ne_zero k hk.symm).elim
        · exact (z2_pair_ne_zero (treeAdj_ne hab) hk.symm).elim
      · rcases hun with ⟨k, hk⟩ | ⟨a, b, hab, hk⟩
        · exact (z2_pair_ne_single hmn hk).elim
        · rcases z2_pair_eq_pair hmn (treeAdj_ne hab) hk with
            ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact Or.inl ⟨m, treeAdj_symm hab, rfl⟩
          · exact Or.inl ⟨m, hab, rfl⟩
    · have hij_ne : i ≠ j := treeAdj_ne hij
      by_cases hin : i = n
      · subst hin
        exact Or.inr ⟨j, hij, rfl⟩
      · by_cases hjn : j = n
        · subst hjn
          exact Or.inr ⟨i, treeAdj_symm hij, add_comm (z2e j) (z2e i)⟩
        · exfalso
          have hsupp : 3 ≤ (z2e i + z2e j + z2e n).support.card := by
            have hsub : ({i, j, n} : Finset ℕ) ⊆ (z2e i + z2e j + z2e n).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl <;>
                simp [z2e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne hij_ne.symm, single_ne hin,
                  single_ne (Ne.symm hin), single_ne hjn,
                  single_ne (Ne.symm hjn)]
            have hcard : ({i, j, n} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hjn]
              simp only [Finset.mem_insert, hij_ne, Finset.mem_singleton, hin, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
  · rintro (⟨m, hnm, rfl⟩ | ⟨m, hnm, rfl⟩)
    · exact ⟨Or.inl ⟨m, rfl⟩, Or.inr ⟨m, n, treeAdj_symm hnm, rfl⟩⟩
    · refine ⟨Or.inr ⟨n, m, hnm, rfl⟩, Or.inl ⟨m, ?_⟩⟩
      rw [add_right_comm, z2_add_self, zero_add]

private theorem z2_cn_single_card (n : ℕ) :
    ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A).card =
      10 * n + 20 := by
  have hdisj : Disjoint ((treeNbrs n).image z2e) ((treeNbrs n).image (fun m ↦ z2e n + z2e m)) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hv1
    obtain ⟨m, hm, heq⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    exact z2_pair_ne_single hnm heq
  have hinj1 : Injective z2e := fun _ _ h ↦ z2e_inj h
  have hinj2 : Injective (fun m ↦ z2e n + z2e m) := fun a b h ↦ z2e_inj (add_left_cancel h)
  rw [Finset.card_union_of_disjoint hdisj, Finset.card_image_of_injective _ hinj1,
    Finset.card_image_of_injective _ hinj2, card_treeNbrs]
  omega

private theorem z2_cn_pair {i j : ℕ} (hij : treeAdj i j) :
    {u : Z2A | z2IsGenA u ∧ z2IsGenA (u + (z2e i + z2e j))} =
      ({z2e i, z2e j} : Finset Z2A) := by
  have hij_ne : i ≠ j := treeAdj_ne hij
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨k, rfl⟩ | ⟨a, b, hab, rfl⟩
    · by_cases hki : k = i
      · exact Or.inl (congrArg z2e hki)
      · by_cases hkj : k = j
        · exact Or.inr (congrArg z2e hkj)
        · exfalso
          have hsupp : 3 ≤ (z2e k + (z2e i + z2e j)).support.card := by
            have hsub : ({k, i, j} : Finset ℕ) ⊆ (z2e k + (z2e i + z2e j)).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl <;>
                simp [z2e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne hij_ne.symm, single_ne hki,
                  single_ne (Ne.symm hki), single_ne hkj,
                  single_ne (Ne.symm hkj)]
            have hcard : ({k, i, j} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hij_ne]
              simp only [Finset.mem_insert, hki, Finset.mem_singleton, hkj, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
    · exfalso
      have hab_ne : a ≠ b := treeAdj_ne hab
      have hcase : ∀ (x y : ℕ), treeAdj x y → (x = i ∧ y ≠ j) →
          ¬z2IsGenA (z2e x + z2e y + (z2e i + z2e j)) := by
        rintro x y hxy ⟨rfl, hyj⟩ hgen
        have heq : z2e x + z2e y + (z2e x + z2e j) = z2e y + z2e j := by
          rw [add_assoc, add_left_comm (z2e y) (z2e x), ← add_assoc, z2_add_self, zero_add]
        rw [heq] at hgen
        rcases hgen with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
        · exact z2_pair_ne_single hyj hk
        · rcases z2_pair_eq_pair hyj (treeAdj_ne hpq) hk with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact treeAdj_triangle_free (treeAdj_symm hxy) hij hpq
          · exact treeAdj_triangle_free (treeAdj_symm hxy) hij (treeAdj_symm hpq)
      by_cases hai : a = i
      · by_cases hbj : b = j
        · subst hai hbj
          rw [z2_add_self] at hun
          rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
          · exact z2e_ne_zero k hk.symm
          · exact z2_pair_ne_zero (treeAdj_ne hpq) hk.symm
        · exact hcase a b hab ⟨hai, hbj⟩ hun
      · by_cases hbi : b = i
        · by_cases haj : a = j
          · subst hbi haj
            rw [add_comm (z2e a) (z2e b), z2_add_self] at hun
            rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
            · exact z2e_ne_zero k hk.symm
            · exact z2_pair_ne_zero (treeAdj_ne hpq) hk.symm
          · rw [add_comm (z2e a) (z2e b)] at hun
            exact hcase b a (treeAdj_symm hab) ⟨hbi, haj⟩ hun
        · by_cases haj : a = j
          · rw [add_comm (z2e i) (z2e j)] at hun
            have hcase' : ∀ (x y : ℕ), treeAdj x y → (x = j ∧ y ≠ i) →
                ¬z2IsGenA (z2e x + z2e y + (z2e j + z2e i)) := by
              rintro x y hxy ⟨rfl, hyi⟩ hgen
              have heq : z2e x + z2e y + (z2e x + z2e i) = z2e y + z2e i := by
                rw [add_assoc, add_left_comm (z2e y) (z2e x), ← add_assoc, z2_add_self, zero_add]
              rw [heq] at hgen
              rcases hgen with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
              · exact z2_pair_ne_single hyi hk
              · rcases z2_pair_eq_pair hyi (treeAdj_ne hpq) hk with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact treeAdj_triangle_free (treeAdj_symm hxy) (treeAdj_symm hij) hpq
                · exact treeAdj_triangle_free (treeAdj_symm hxy) (treeAdj_symm hij)
                    (treeAdj_symm hpq)
            exact hcase' a b hab ⟨haj, hbi⟩ hun
          · by_cases hbj : b = j
            · rw [add_comm (z2e a) (z2e b), add_comm (z2e i) (z2e j)] at hun
              have heq : z2e b + z2e a + (z2e j + z2e i) = z2e a + z2e i := by
                rw [hbj, add_assoc, add_left_comm (z2e a) (z2e j), ← add_assoc, z2_add_self,
                  zero_add]
              rw [heq] at hun
              rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
              · exact z2_pair_ne_single hai hk
              · rcases z2_pair_eq_pair hai (treeAdj_ne hpq) hk with
                  ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact treeAdj_triangle_free (hbj ▸ hab) (treeAdj_symm hij) hpq
                · exact treeAdj_triangle_free (hbj ▸ hab) (treeAdj_symm hij) (treeAdj_symm hpq)
            · have hsupp : 3 ≤ (z2e a + z2e b + (z2e i + z2e j)).support.card := by
                have hsub : ({a, b, i} : Finset ℕ) ⊆ (z2e a + z2e b + (z2e i + z2e j)).support := by
                  intro x hx
                  rw [Finsupp.mem_support_iff]
                  simp only [Finset.mem_insert, Finset.mem_singleton] at hx
                  rcases hx with rfl | rfl | rfl <;>
                    simp [z2e, Finsupp.single_eq_same, single_ne hab_ne,
                      single_ne hab_ne.symm, single_ne hai,
                      single_ne (Ne.symm hai), single_ne hbi,
                      single_ne (Ne.symm hbi), single_ne (Ne.symm haj),
                      single_ne (Ne.symm hbj), single_ne hij_ne.symm]
                have hcard : ({a, b, i} : Finset ℕ).card = 3 := by
                  rw [Finset.card_insert_of_notMem, Finset.card_pair hbi]
                  simp only [Finset.mem_insert, hab_ne, Finset.mem_singleton, hai, or_self,
                      not_false_eq_true]
                exact hcard.symm.le.trans (Finset.card_le_card hsub)
              exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
  · rintro (rfl | rfl)
    · refine ⟨Or.inl ⟨i, rfl⟩, Or.inl ⟨j, ?_⟩⟩
      rw [← add_assoc, z2_add_self, zero_add]
    · refine ⟨Or.inl ⟨j, rfl⟩, Or.inl ⟨i, ?_⟩⟩
      rw [add_comm (z2e i) (z2e j), ← add_assoc, z2_add_self, zero_add]


private def z2MaxCoord (S : Finset Z2G) : ℕ :=
  S.sup fun g ↦ (Multiplicative.toAdd g).support.sup id

private theorem z2_fresh_support_ge_three {u : Z2A} {N : ℕ}
    (hu : ∀ k ∈ u.support, k < N) :
    3 ≤ (u + (z2e N + z2e (N + 1) + z2e (N + 2))).support.card := by
  have hsub : ({N, N + 1, N + 2} : Finset ℕ) ⊆
      (u + (z2e N + z2e (N + 1) + z2e (N + 2))).support := by
    intro x hx
    rw [Finsupp.mem_support_iff]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    have hu0 : u x = 0 := by
      by_contra h
      have hlt := hu x (Finsupp.mem_support_iff.mpr h)
      rcases hx with rfl | rfl | rfl <;> omega
    rcases hx with rfl | rfl | rfl <;>
      simp [hu0, z2e, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
  have hcard : ({N, N + 1, N + 2} : Finset ℕ).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair] <;> simp
  exact hcard.symm.le.trans (Finset.card_le_card hsub)


end InstZ2

/-! ### Part 6: Instantiation 2 — `ℕ →₀ ZMod 3` (`TBE-OP-6215`) -/

section InstZ3

private abbrev Z3A : Type := ℕ →₀ ZMod 3
private abbrev Z3G : Type := Multiplicative Z3A

private instance : Countable Z3G := countable_finsupp_nat (α := ZMod 3)

private instance : Infinite Z3G :=
  Infinite.of_injective (fun n : ℕ ↦ Multiplicative.ofAdd (Finsupp.single n (1 : ZMod 3)))
    fun m n h ↦ by
      have h0 := congrArg (fun v : Z3A ↦ v m) (Multiplicative.ofAdd.injective h)
      by_contra hne
      simp only [Finsupp.single_eq_same, single_ne (Ne.symm hne), one_ne_zero] at h0

private def z3e (n : ℕ) (c : ZMod 3) : Z3A := Finsupp.single n c

private theorem z3_three_nsmul (v : Z3A) : 3 • v = 0 := by
  ext n; simp only [Finsupp.coe_smul, Pi.smul_apply, Finsupp.zero_apply]
  have : ∀ a : ZMod 3, 3 • a = 0 := by decide
  exact this (v n)

private theorem z3_nonzero_cases {c : ZMod 3} (hc : c ≠ 0) : c = 1 ∨ c = 2 := by
  fin_cases c
  · exact (hc rfl).elim
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem z3e_ne_zero {n : ℕ} {c : ZMod 3} (hc : c ≠ 0) : z3e n c ≠ 0 := by
  intro h
  have := congrArg (fun v : Z3A ↦ v n) h
  exact hc (by simpa only [z3e, Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] using this)

private theorem z3e_eq_iff {i j : ℕ} {a b : ZMod 3} (ha : a ≠ 0) (hb : b ≠ 0) :
    z3e i a = z3e j b ↔ i = j ∧ a = b := by
  constructor
  · intro h
    by_cases hij : i = j
    · subst hij
      have h0 := congrArg (fun v : Z3A ↦ v i) h
      exact ⟨rfl, by simpa only [z3e, Finsupp.single_eq_same] using h0⟩
    · have h0 := congrArg (fun v : Z3A ↦ v i) h
      exact (ha (by simpa [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hij)] using h0)).elim
  · rintro ⟨rfl, rfl⟩; rfl

private theorem z3_pair_ne_zero {i j : ℕ} {c : ZMod 3} (hij : i ≠ j) (hc : c ≠ 0) :
    z3e i c + z3e j c ≠ 0 := by
  intro h
  have := congrArg (fun v : Z3A ↦ v i) h
  exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij.symm] using this)

private theorem z3_pair_ne_single {i j k : ℕ} {a b : ZMod 3} (hij : i ≠ j) (ha : a ≠ 0) :
    z3e i a + z3e j a ≠ z3e k b := by
  intro h
  by_cases hik : i = k
  · subst hik
    have := congrArg (fun v : Z3A ↦ v j) h
    exact ha (by simpa [z3e, Finsupp.single_eq_same, single_ne hij] using this)
  · have := congrArg (fun v : Z3A ↦ v i) h
    exact ha <| by
      simpa [z3e, Finsupp.single_eq_same, single_ne hij.symm, single_ne (Ne.symm hik)] using this

private theorem z3_pair_eq_pair {i j a b : ℕ} {c d : ZMod 3}
    (hij : i ≠ j) (hab : a ≠ b) (hc : c ≠ 0) (_hd : d ≠ 0)
    (h : z3e i c + z3e j c = z3e a d + z3e b d) :
    c = d ∧ ((i = a ∧ j = b) ∨ (i = b ∧ j = a)) := by
  have hi : (z3e a d + z3e b d) i = c := by
    rw [← h]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
        single_ne hij.symm, add_zero]
  have hj : (z3e a d + z3e b d) j = c := by
    rw [← h]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same,
        zero_add]
  by_cases hia : i = a
  · subst hia
    have hcd : d = c := by simpa [z3e, Finsupp.single_eq_same, single_ne hab.symm] using hi
    by_cases hjb : j = b
    · exact ⟨hcd.symm, Or.inl ⟨rfl, hjb⟩⟩
    · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij, single_ne (Ne.symm hjb),
        add_zero] at hj
      exact (hc hj.symm).elim
  · by_cases hib : i = b
    · subst hib
      have hcd : d = c := by simpa [z3e, Finsupp.single_eq_same, single_ne hab] using hi
      by_cases hja : j = a
      · exact ⟨hcd.symm, Or.inr ⟨rfl, hja⟩⟩
      · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hja), single_ne hij,
          add_zero] at hj
        exact (hc hj.symm).elim
    · simp [z3e, single_ne (Ne.symm hia), single_ne (Ne.symm hib)] at hi
      exact (hc hi.symm).elim

private def z3IsGenA (v : Z3A) : Prop :=
  (∃ (n : ℕ) (c : ZMod 3), c ≠ 0 ∧ v = z3e n c) ∨
  (∃ (i j : ℕ) (c : ZMod 3), treeAdj i j ∧ c ≠ 0 ∧ v = z3e i c + z3e j c)

private theorem z3IsGenA_neg {v : Z3A} (hv : z3IsGenA v) : z3IsGenA (-v) := by
  rcases hv with ⟨n, c, hc, rfl⟩ | ⟨i, j, c, hij, hc, rfl⟩
  · left
    refine ⟨n, -c, neg_ne_zero.mpr hc, ?_⟩
    simp only [z3e, Finsupp.single_neg]
  · right
    refine ⟨i, j, -c, hij, neg_ne_zero.mpr hc, ?_⟩
    ext k; simp only [Finsupp.neg_apply, Finsupp.add_apply, z3e, Finsupp.single_apply]
    split_ifs <;> ring

private theorem z3IsGenA_support_le_two {v : Z3A} (hv : z3IsGenA v) : v.support.card ≤ 2 := by
  rcases hv with ⟨n, c, _, rfl⟩ | ⟨i, j, c, _, _, rfl⟩
  · exact (card_support_single_le n c).trans (by omega)
  · calc
      (z3e i c + z3e j c).support.card ≤ (z3e i c).support.card + (z3e j c).support.card :=
        (Finset.card_le_card Finsupp.support_add).trans (Finset.card_union_le _ _)
      _ ≤ 1 + 1 := add_le_add (card_support_single_le i c)
          (card_support_single_le j c)
      _ = 2 := rfl

private theorem z3_cn_single (n : ℕ) (c : ZMod 3) (hc : c ≠ 0) :
    {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - z3e n c)} =
      ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)) ∪
        (treeNbrs n).image (fun m ↦ z3e n c + z3e m c) : Finset Z3A) := by
  have h2c : -c - c = c := by rcases z3_nonzero_cases hc with rfl | rfl <;> decide
  have h2c' : c + c = -c := by rcases z3_nonzero_cases hc with rfl | rfl <;> decide
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_union, Finset.mem_singleton,
    Finset.mem_image, mem_treeNbrs_iff]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨m, d, hd, rfl⟩ | ⟨i, j, d, hij, hd, rfl⟩
    · by_cases hmn : m = n
      · subst hmn
        rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
        · rw [sub_self] at hun
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
          · exact (z3e_ne_zero ha hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hij) ha hk.symm).elim
        · exact Or.inl (Or.inl (by rfl))
        · exact Or.inl (Or.inl (by rfl))
        · rw [sub_self] at hun
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
          · exact (z3e_ne_zero ha hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hij) ha hk.symm).elim
      · have hsub : z3e m d - z3e n c = z3e m d + z3e n (-c) := by simp only [z3e, sub_eq_add_neg,
          Finsupp.single_neg]
        rw [hsub] at hun
        rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
        · exfalso
          by_cases hmk : m = k
          · subst hmk
            have h0 := congrArg (fun v : Z3A ↦ v n) hk
            exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hmn] using h0)
          · have h0 := congrArg (fun v : Z3A ↦ v m) hk
            exact hd <| by
              simpa [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hmn),
                single_ne (Ne.symm hmk)] using h0
        · have hij_ne : i ≠ j := treeAdj_ne hij
          have hm_val : (z3e i a + z3e j a) m = d := by
            rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hmn)]
          have hn_val : (z3e i a + z3e j a) n = -c := by
            rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hmn]
          by_cases hmi : m = i
          · subst hmi
            have hda : a = d := by
              simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using hm_val
            by_cases hnj : n = j
            · subst hnj
              have hca : a = -c := by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using hn_val
              exact Or.inl (Or.inr ⟨m, treeAdj_symm hij, by rw [← hda, hca]⟩)
            · exfalso
              exact hc (by simpa [z3e, single_ne hmn, single_ne (Ne.symm hnj)] using hn_val)
          · by_cases hmj : m = j
            · subst hmj
              have hda : a = d := by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using hm_val
              by_cases hni : n = i
              · subst hni
                have hca : a = -c := by
                  simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using hn_val
                exact Or.inl (Or.inr ⟨m, hij, by rw [← hda, hca]⟩)
              · exfalso
                exact hc (by simpa [z3e, single_ne (Ne.symm hni), single_ne hmn] using hn_val)
            · exfalso
              simp [z3e, single_ne (Ne.symm hmi),
                single_ne (Ne.symm hmj)] at hm_val
              exact hd hm_val.symm
    · have hij_ne : i ≠ j := treeAdj_ne hij
      by_cases hin : i = n
      · subst hin
        have hsub : z3e i d + z3e j d - z3e i c = z3e i (d - c) + z3e j d := by
          ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
          split_ifs <;> ring
        rw [hsub] at hun
        by_cases hdc : d = c
        · subst hdc; exact Or.inr ⟨j, hij, rfl⟩
        · exfalso
          have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
          have hdc_ne_d : d - c ≠ d := fun h ↦ hc (sub_eq_self.mp h)
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
          · by_cases hjk : j = k
            · subst hjk
              have h0 := congrArg (fun v : Z3A ↦ v i) hk
              exact hdc' <| by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using h0
            · have h0 := congrArg (fun v : Z3A ↦ v j) hk
              exact hd <| by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne (Ne.symm hjk)] using h0
          · have hpq_ne : p ≠ q := treeAdj_ne hpq
            have hi_v : (z3e p a + z3e q a) i = d - c := by
              rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm]
            have hj_v : (z3e p a + z3e q a) j = d := by
              rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne]
            have ha1 : a = d - c := by
              by_cases hip : i = p
              · subst hip; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hi_v
              · by_cases hiq : i = q
                · subst hiq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hi_v
                · simp [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] at hi_v
                  exact (hdc' hi_v.symm).elim
            have ha2 : a = d := by
              by_cases hjp : j = p
              · subst hjp; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hj_v
              · by_cases hjq : j = q
                · subst hjq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hj_v
                · simp [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] at hj_v
                  exact (hd hj_v.symm).elim
            exact hdc_ne_d (ha1.symm.trans ha2)
      · by_cases hjn : j = n
        · subst hjn
          have hsub : z3e i d + z3e j d - z3e j c = z3e j (d - c) + z3e i d := by
            ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
            split_ifs <;> ring
          rw [hsub] at hun
          by_cases hdc : d = c
          · subst hdc; exact Or.inr ⟨i, treeAdj_symm hij, add_comm (z3e j d) (z3e i d)⟩
          · exfalso
            have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
            have hdc_ne_d : d - c ≠ d := fun h ↦ hc (sub_eq_self.mp h)
            rcases hun with ⟨k, a, ha, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
            · by_cases hik : i = k
              · subst hik
                have h0 := congrArg (fun v : Z3A ↦ v j) hk
                exact hdc' <| by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using h0
              · have h0 := congrArg (fun v : Z3A ↦ v i) hk
                exact hd <| by
                  simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                    single_ne (Ne.symm hik)] using h0
            · have hpq_ne : p ≠ q := treeAdj_ne hpq
              have hj_v : (z3e p a + z3e q a) j = d - c := by
                rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne]
              have hi_v : (z3e p a + z3e q a) i = d := by
                rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm]
              have ha1 : a = d - c := by
                by_cases hjp : j = p
                · subst hjp; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hj_v
                · by_cases hjq : j = q
                  · subst hjq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hj_v
                  · simp [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] at hj_v
                    exact (hdc' hj_v.symm).elim
              have ha2 : a = d := by
                by_cases hip : i = p
                · subst hip; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hi_v
                · by_cases hiq : i = q
                  · subst hiq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hi_v
                  · simp [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] at hi_v
                    exact (hd hi_v.symm).elim
              exact hdc_ne_d (ha1.symm.trans ha2)
        · exfalso
          have hsupp : 3 ≤ (z3e i d + z3e j d - z3e n c).support.card := by
            have hsub : ({i, j, n} : Finset ℕ) ⊆ (z3e i d + z3e j d - z3e n c).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl
              · simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                  single_ne (Ne.symm hin), hd]
              · simp [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne (Ne.symm hjn), hd]
              · simp [z3e, Finsupp.single_eq_same, single_ne hin,
                  single_ne hjn, hc]
            have hcard : ({i, j, n} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hjn]
              simp only [Finset.mem_insert, hij_ne, Finset.mem_singleton, hin, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)
  · rintro ((rfl | ⟨m, hnm, rfl⟩) | ⟨m, hnm, rfl⟩)
    · refine ⟨Or.inl ⟨n, -c, neg_ne_zero.mpr hc, rfl⟩, Or.inl ⟨n, c, hc, ?_⟩⟩
      ext k; simp only [Finsupp.sub_apply, z3e, Finsupp.single_apply]
      split_ifs; exacts [h2c, by ring]
    · refine ⟨Or.inl ⟨m, -c, neg_ne_zero.mpr hc, rfl⟩,
        Or.inr ⟨m, n, -c, treeAdj_symm hnm, neg_ne_zero.mpr hc, ?_⟩⟩
      simp only [z3e, Finsupp.single_neg, sub_eq_add_neg]
    · refine ⟨Or.inr ⟨n, m, c, hnm, hc, rfl⟩, Or.inl ⟨m, c, hc, ?_⟩⟩
      simp only [add_sub_cancel_left]

private theorem z3_cn_single_card (n : ℕ) (c : ZMod 3) (hc : c ≠ 0) :
    ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)) ∪
      (treeNbrs n).image (fun m ↦ z3e n c + z3e m c) : Finset Z3A).card = 10 * n + 21 := by
  have hnc : -c ≠ 0 := neg_ne_zero.mpr hc
  have hd1 : Disjoint ({z3e n (-c)} : Finset Z3A) ((treeNbrs n).image (fun m ↦ z3e m (-c))) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain rfl := Finset.mem_singleton.mp hv1
    obtain ⟨m, hm, heq⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    exact hnm ((z3e_eq_iff hnc hnc).mp heq.symm).1
  have hd2 : Disjoint ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)))
      ((treeNbrs n).image (fun m ↦ z3e n c + z3e m c)) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    rcases Finset.mem_union.mp hv1 with h1 | h2
    · exact z3_pair_ne_single hnm hc (Finset.mem_singleton.mp h1)
    · obtain ⟨k, _, hk⟩ := Finset.mem_image.mp h2
      exact z3_pair_ne_single hnm hc hk.symm
  have hinj1 : Injective (fun m ↦ z3e m (-c)) := fun _ _ h ↦ ((z3e_eq_iff hnc hnc).mp h).1
  have hinj2 : Injective (fun m ↦ z3e n c + z3e m c) :=
    fun _ _ h ↦ ((z3e_eq_iff hc hc).mp (add_left_cancel h)).1
  rw [Finset.card_union_of_disjoint hd2, Finset.card_union_of_disjoint hd1, Finset.card_singleton,
    Finset.card_image_of_injective _ hinj1, Finset.card_image_of_injective _ hinj2, card_treeNbrs]
  omega

private theorem z3_cn_pair_one_shared {c d : ZMod 3} (hc : c ≠ 0) (hd : d ≠ 0)
    {x y z : ℕ} (hxy : treeAdj x y) (hxz : treeAdj x z) (hyz : y ≠ z) :
    ¬z3IsGenA (z3e x d + z3e y d - (z3e x c + z3e z c)) := by
  intro hgen
  have hxy_ne : x ≠ y := treeAdj_ne hxy
  have hxz_ne : x ≠ z := treeAdj_ne hxz
  by_cases hdc : d = c
  · subst hdc
    have hsub : z3e x d + z3e y d - (z3e x d + z3e z d) = z3e y d + z3e z (-d) := by
      ext k; simp only [Finsupp.sub_apply, Finsupp.add_apply, z3e, Finsupp.single_apply]
      split_ifs <;> ring
    rw [hsub] at hgen
    rcases hgen with ⟨k, e, _, hk⟩ | ⟨p, q, e, hpq, _, hk⟩
    · by_cases hyk : y = k
      · subst hyk
        have h0 := congrArg (fun v : Z3A ↦ v z) hk
        exact hd (by simpa [z3e, Finsupp.single_eq_same, single_ne hyz] using h0)
      · have h0 := congrArg (fun v : Z3A ↦ v y) hk
        exact hd <| by
          simpa [z3e, Finsupp.single_eq_same, single_ne hyz.symm,
            single_ne (Ne.symm hyk)] using h0
    · have hpq_ne : p ≠ q := treeAdj_ne hpq
      have hy_v : (z3e p e + z3e q e) y = d := by
        rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hyz.symm]
      have hz_v : (z3e p e + z3e q e) z = -d := by
        rw [← hk]; simp only [z3e, Finsupp.single_neg, Finsupp.coe_add, Finsupp.coe_neg,
            Pi.add_apply, single_ne hyz, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
      have he1 : e = d := by
        by_cases hyp : y = p
        · subst hyp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
            single_ne hpq_ne.symm, add_zero] using hy_v
        · by_cases hyq : y = q
          · subst hyq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
              Finsupp.single_eq_same, zero_add] using hy_v
          · exact (hd <| by
              simpa [z3e, single_ne (Ne.symm hyp), single_ne (Ne.symm hyq)] using hy_v.symm).elim
      have he2 : e = -d := by
        by_cases hzp : z = p
        · subst hzp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
            single_ne hpq_ne.symm, add_zero] using hz_v
        · by_cases hzq : z = q
          · subst hzq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
              Finsupp.single_eq_same, zero_add] using hz_v
          · exact (hd <| by
              simpa [z3e, single_ne (Ne.symm hzp), single_ne (Ne.symm hzq)] using hz_v).elim
      have hdn : d ≠ -d := by rcases z3_nonzero_cases hd with rfl | rfl <;> decide
      exact hdn (he1.symm.trans he2)
  · have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
    have hsupp : 3 ≤ (z3e x d + z3e y d - (z3e x c + z3e z c)).support.card := by
      have hsub : ({x, y, z} : Finset ℕ) ⊆
          (z3e x d + z3e y d - (z3e x c + z3e z c)).support := by
        intro k hk
        rw [Finsupp.mem_support_iff]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl | rfl
        · simp [z3e, Finsupp.single_eq_same, single_ne hxy_ne.symm,
            single_ne hxz_ne.symm, hdc']
        · simp [z3e, Finsupp.single_eq_same, single_ne hxy_ne,
            single_ne hyz.symm, hd]
        · simp [z3e, Finsupp.single_eq_same, single_ne hxz_ne,
            single_ne hyz, hc]
      have hcard : ({x, y, z} : Finset ℕ).card = 3 := by
        rw [Finset.card_insert_of_notMem, Finset.card_pair hyz]; simp only [Finset.mem_insert,
            hxy_ne, Finset.mem_singleton, hxz_ne, or_self, not_false_eq_true]
      exact hcard.symm.le.trans (Finset.card_le_card hsub)
    exact absurd (hsupp.trans (z3IsGenA_support_le_two hgen)) (by omega)

private theorem z3_cn_pair_card_le {i j : ℕ} {c : ZMod 3} (hij : treeAdj i j) (hc : c ≠ 0) :
    {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - (z3e i c + z3e j c))} ⊆
      ({z3e i c, z3e j c, z3e i (-c) + z3e j (-c)} : Finset Z3A) := by
  have hij_ne : i ≠ j := treeAdj_ne hij
  intro u ⟨hu, hun⟩
  simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  rcases hu with ⟨k, d, hd, rfl⟩ | ⟨a, b, d, hab, hd, rfl⟩
  · by_cases hki : k = i
    · subst hki
      by_cases hdc : d = c
      · exact Or.inl (by rw [hdc])
      · exfalso
        have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
        have hsub : z3e k d - (z3e k c + z3e j c) = z3e k (d - c) + z3e j (-c) := by
          ext x; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
          split_ifs <;> ring
        rw [hsub] at hun
        have hne_val : d - c ≠ -c := fun h ↦ hd (by linear_combination h)
        rcases hun with ⟨m, a, ha, hm⟩ | ⟨p, q, a, hpq, ha, hm⟩
        · by_cases hkm : k = m
          · subst hkm
            have h0 := congrArg (fun v : Z3A ↦ v j) hm
            exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using h0)
          · have h0 := congrArg (fun v : Z3A ↦ v k) hm
            exact hdc' <| by
              simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                single_ne (Ne.symm hkm)] using h0
        · have hpq_ne : p ≠ q := treeAdj_ne hpq
          have hk_v : (z3e p a + z3e q a) k = d - c := by
            rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                Finsupp.single_eq_same, Pi.neg_apply, single_ne hij_ne.symm, neg_zero, add_zero]
          have hj_v : (z3e p a + z3e q a) j = -c := by
            rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply, single_ne hij_ne,
                sub_self, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
          have ha1 : a = d - c := by
            by_cases hkp : k = p
            · subst hkp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                single_ne hpq_ne.symm, add_zero] using hk_v
            · by_cases hkq : k = q
              · subst hkq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                  Finsupp.single_eq_same, zero_add] using hk_v
              · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hkp),
                  single_ne (Ne.symm hkq), add_zero] at hk_v
                exact (hdc' hk_v.symm).elim
          have ha2 : a = -c := by
            by_cases hjp : j = p
            · subst hjp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                single_ne hpq_ne.symm, add_zero] using hj_v
            · by_cases hjq : j = q
              · subst hjq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                  Finsupp.single_eq_same, zero_add] using hj_v
              · exact (hc <| by
                  simpa [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] using hj_v).elim
          exact hne_val (ha1.symm.trans ha2)
    · by_cases hkj : k = j
      · subst hkj
        by_cases hdc : d = c
        · exact Or.inr (Or.inl (by rw [hdc]))
        · exfalso
          have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
          have hsub : z3e k d - (z3e i c + z3e k c) = z3e k (d - c) + z3e i (-c) := by
            ext x; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
            split_ifs <;> ring
          rw [hsub] at hun
          have hne_val : d - c ≠ -c := fun h ↦ hd (by linear_combination h)
          rcases hun with ⟨m, a, ha, hm⟩ | ⟨p, q, a, hpq, ha, hm⟩
          · by_cases hkm : k = m
            · subst hkm
              have h0 := congrArg (fun v : Z3A ↦ v i) hm
              exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using h0)
            · have h0 := congrArg (fun v : Z3A ↦ v k) hm
              exact hdc' (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                               single_ne (Ne.symm hkm)] using h0)
          · have hpq_ne : p ≠ q := treeAdj_ne hpq
            have hk_v : (z3e p a + z3e q a) k = d - c := by
              rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                  Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                  Finsupp.single_eq_same, Pi.neg_apply, single_ne hij_ne, neg_zero, add_zero]
            have hi_v : (z3e p a + z3e q a) i = -c := by
              rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                  Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                  single_ne hij_ne.symm, sub_self, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
            have ha1 : a = d - c := by
              by_cases hkp : k = p
              · subst hkp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                  single_ne hpq_ne.symm, add_zero] using hk_v
              · by_cases hkq : k = q
                · subst hkq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                    Finsupp.single_eq_same, zero_add] using hk_v
                · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hkp),
                    single_ne (Ne.symm hkq), add_zero] at hk_v
                  exact (hdc' hk_v.symm).elim
            have ha2 : a = -c := by
              by_cases hip : i = p
              · subst hip; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                  single_ne hpq_ne.symm, add_zero] using hi_v
              · by_cases hiq : i = q
                · subst hiq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                    Finsupp.single_eq_same, zero_add] using hi_v
                · exact (hc <| by
                    simpa [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] using hi_v).elim
            exact hne_val (ha1.symm.trans ha2)
      · exfalso
        have hsupp : 3 ≤ (z3e k d - (z3e i c + z3e j c)).support.card := by
          have hsub : ({k, i, j} : Finset ℕ) ⊆ (z3e k d - (z3e i c + z3e j c)).support := by
            intro x hx
            rw [Finsupp.mem_support_iff]
            simp only [Finset.mem_insert, Finset.mem_singleton] at hx
            rcases hx with rfl | rfl | rfl
            · simp [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hki),
                single_ne (Ne.symm hkj), hd]
            · simp [z3e, Finsupp.single_eq_same, single_ne hki,
                single_ne hij_ne.symm, hc]
            · simp [z3e, Finsupp.single_eq_same, single_ne hkj,
                single_ne hij_ne, hc]
          have hcard : ({k, i, j} : Finset ℕ).card = 3 := by
            rw [Finset.card_insert_of_notMem, Finset.card_pair hij_ne]; simp only [
                Finset.mem_insert, hki, Finset.mem_singleton, hkj, or_self, not_false_eq_true]
          exact hcard.symm.le.trans (Finset.card_le_card hsub)
        exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)
  · have hab_ne : a ≠ b := treeAdj_ne hab
    by_cases hsame : (a = i ∧ b = j) ∨ (a = j ∧ b = i)
    · rcases hsame with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · by_cases hdc : d = c
        · subst hdc; rw [sub_self] at hun
          rcases hun with ⟨k, e, he, hk⟩ | ⟨p, q, e, hpq, he, hk⟩
          · exact (z3e_ne_zero he hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hpq) he hk.symm).elim
        · have hdneg : d = -c := by
            rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
            · exact (hdc rfl).elim
            · decide
            · decide
            · exact (hdc rfl).elim
          exact Or.inr (Or.inr (by rw [hdneg]))
      · by_cases hdc : d = c
        · subst hdc; rw [add_comm (z3e a d) (z3e b d), sub_self] at hun
          rcases hun with ⟨k, e, he, hk⟩ | ⟨p, q, e, hpq, he, hk⟩
          · exact (z3e_ne_zero he hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hpq) he hk.symm).elim
        · have hdneg : d = -c := by
            rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
            · exact (hdc rfl).elim
            · decide
            · decide
            · exact (hdc rfl).elim
          exact Or.inr (Or.inr (by rw [hdneg, add_comm]))
    · exfalso
      by_cases hai : a = i
      · subst hai
        have hbj : b ≠ j := fun h ↦ hsame (Or.inl ⟨rfl, h⟩)
        exact z3_cn_pair_one_shared hc hd hab hij hbj hun
      · by_cases hbi : b = i
        · subst hbi
          have haj : a ≠ j := fun h ↦ hsame (Or.inr ⟨h, rfl⟩)
          rw [add_comm (z3e a d) (z3e b d)] at hun
          exact z3_cn_pair_one_shared hc hd (treeAdj_symm hab) hij haj hun
        · by_cases haj : a = j
          · subst haj
            rw [add_comm (z3e i c) (z3e a c)] at hun
            exact z3_cn_pair_one_shared hc hd hab (treeAdj_symm hij) hbi hun
          · by_cases hbj : b = j
            · subst hbj
              rw [add_comm (z3e a d) (z3e b d), add_comm (z3e i c) (z3e b c)] at hun
              exact z3_cn_pair_one_shared hc hd (treeAdj_symm hab) (treeAdj_symm hij) hai hun
            · have hsupp : 3 ≤ (z3e a d + z3e b d - (z3e i c + z3e j c)).support.card := by
                have hsub : ({a, b, i} : Finset ℕ) ⊆
                    (z3e a d + z3e b d - (z3e i c + z3e j c)).support := by
                  intro k hk
                  rw [Finsupp.mem_support_iff]
                  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
                  rcases hk with rfl | rfl | rfl
                  · simp [z3e, Finsupp.single_eq_same, single_ne hab_ne.symm,
                      single_ne (Ne.symm hai), single_ne (Ne.symm haj), hd]
                  · simp [z3e, Finsupp.single_eq_same, single_ne hab_ne,
                      single_ne (Ne.symm hbi), single_ne (Ne.symm hbj), hd]
                  · simp [z3e, Finsupp.single_eq_same, single_ne hai,
                      single_ne hbi,
                      single_ne hij_ne.symm, hc]
                have hcard : ({a, b, i} : Finset ℕ).card = 3 := by
                  rw [Finset.card_insert_of_notMem, Finset.card_pair hbi]; simp only [
                      Finset.mem_insert, hab_ne, Finset.mem_singleton, hai, or_self,
                      not_false_eq_true]
                exact hcard.symm.le.trans (Finset.card_le_card hsub)
              exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)

private theorem z3_aut_on_basis (f : Z3A ≃ Z3A)
    (hE : ∀ x y : Z3A, z3IsGenA (x - y) ↔ z3IsGenA (f x - f y))
    (h0 : f 0 = 0) :
    (∀ n : ℕ, f (z3e n 1) = z3e n 1) ∨ (∀ n : ℕ, f (z3e n 1) = z3e n (-1)) := by
  have h1ne : (1 : ZMod 3) ≠ 0 := by decide
  have hmap_pm : ∀ (n : ℕ) (c : ZMod 3), c ≠ 0 →
      ∃ d : ZMod 3, d ≠ 0 ∧ f (z3e n c) = z3e n d := by
    intro n c hc
    have hgen : z3IsGenA (f (z3e n c)) := by
      have h1 : z3IsGenA (z3e n c - 0) := by rw [sub_zero]; exact Or.inl ⟨n, c, hc, rfl⟩
      simpa only [h0, sub_zero] using (hE (z3e n c) 0).mp h1
    have hbij : Set.BijOn f {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - z3e n c)}
        {v : Z3A | z3IsGenA v ∧ z3IsGenA (v - f (z3e n c))} := by
      refine ⟨fun u ⟨h1, h2⟩ ↦ ⟨by simpa [h0] using (hE u 0).mp (by simpa using h1),
        (hE u (z3e n c)).mp h2⟩, f.injective.injOn, fun v ⟨h1, h2⟩ ↦ ?_⟩
      refine ⟨f.symm v, ⟨?_, ?_⟩, f.apply_symm_apply v⟩
      · simpa [h0] using (hE (f.symm v) 0).mpr (by simpa [h0] using h1)
      · exact (hE (f.symm v) (z3e n c)).mpr (by simpa only [Equiv.apply_symm_apply] using h2)
    rcases hgen with ⟨m, d, hd, hm⟩ | ⟨i, j, d, hij, hd, hm⟩
    · rw [hm] at hbij
      rw [z3_cn_single n c hc, z3_cn_single m d hd] at hbij
      have hcard := Set.BijOn.ncard_eq hbij
      rw [Set.ncard_coe_finset, Set.ncard_coe_finset,
        z3_cn_single_card n c hc, z3_cn_single_card m d hd] at hcard
      have : n = m := by omega
      exact ⟨d, hd, this ▸ hm⟩
    · exfalso
      rw [hm, z3_cn_single n c hc] at hbij
      have hle : ({u : Z3A | z3IsGenA u ∧ z3IsGenA (u - (z3e i d + z3e j d))}).ncard ≤ 3 := by
        calc
          _ ≤ ({z3e i d, z3e j d, z3e i (-d) + z3e j (-d)} : Finset Z3A).card := by
            rw [← Set.ncard_coe_finset]
            exact Set.ncard_le_ncard (z3_cn_pair_card_le hij hd) (Finset.finite_toSet _)
          _ ≤ 3 := by
            refine (Finset.card_insert_le _ _).trans ?_
            have := Finset.card_insert_le (z3e j d) {z3e i (-d) + z3e j (-d)}
            simp only [Finset.card_singleton, Nat.reduceAdd] at this; omega
      have hcard := Set.BijOn.ncard_eq hbij
      rw [Set.ncard_coe_finset, z3_cn_single_card n c hc] at hcard
      omega
  have hedge_sign : ∀ i j : ℕ, treeAdj i j → ∀ c : ZMod 3, c ≠ 0 →
      (f (z3e i 1) = z3e i c ↔ f (z3e j 1) = z3e j c) := by
    intro i j hij c hc
    have hij_ne : i ≠ j := treeAdj_ne hij
    have hdiff_gen : z3IsGenA (z3e i 1 - z3e j 1) → False := by
      intro hg
      have hsub : z3e i 1 - z3e j 1 = z3e i 1 + z3e j 2 := by
        ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
        split_ifs <;> decide
      rw [hsub] at hg
      rcases hg with ⟨k, a, _, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
      · by_cases hik : i = k
        · subst hik
          have h0 := congrArg (fun v : Z3A ↦ v j) hk
          have h20 : (2 : ZMod 3) = 0 := by
            simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij_ne,
                Finsupp.single_eq_same, zero_add] using h0
          exact absurd h20 (by decide)
        · have h0 := congrArg (fun v : Z3A ↦ v i) hk
          simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
            single_ne (Ne.symm hik)] at h0
      · have hpq_ne : p ≠ q := treeAdj_ne hpq
        have hi_v : (z3e p a + z3e q a) i = 1 := by
          rw [← hk]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hij_ne.symm, add_zero]
        have hj_v : (z3e p a + z3e q a) j = 2 := by
          rw [← hk]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij_ne,
              Finsupp.single_eq_same, zero_add]
        have ha1 : a = 1 := by
          by_cases hip : i = p
          · subst hip; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hpq_ne.symm, add_zero] using hi_v
          · by_cases hiq : i = q
            · subst hiq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                Finsupp.single_eq_same, zero_add] using hi_v
            · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hip),
                single_ne (Ne.symm hiq), add_zero, zero_ne_one] at hi_v
        have ha2 : a = 2 := by
          by_cases hjp : j = p
          · subst hjp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hpq_ne.symm, add_zero] using hj_v
          · by_cases hjq : j = q
            · subst hjq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                Finsupp.single_eq_same, zero_add] using hj_v
            · have h02 : (0 : ZMod 3) = 2 := by
                simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hjp),
                    single_ne (Ne.symm hjq), add_zero] using hj_v
              exact absurd h02 (by decide)
        exact absurd (ha1.symm.trans ha2) (by decide)
    obtain ⟨di, hdi, hfi⟩ := hmap_pm i 1 h1ne
    obtain ⟨dj, hdj, hfj⟩ := hmap_pm j 1 h1ne
    have hdidj : di = dj := by
      by_contra hne
      have hneg : dj = -di := by
        rcases z3_nonzero_cases hdi with rfl | rfl <;> rcases z3_nonzero_cases hdj with rfl | rfl
        · exact (hne rfl).elim
        · decide
        · decide
        · exact (hne rfl).elim
      have hgen : z3IsGenA (f (z3e i 1) - f (z3e j 1)) := by
        rw [hfi, hfj, hneg]
        refine Or.inr ⟨i, j, di, hij, hdi, ?_⟩
        simp only [z3e, Finsupp.single_neg, sub_eq_add_neg, neg_neg]
      exact hdiff_gen ((hE (z3e i 1) (z3e j 1)).mpr hgen)
    rw [hfi, hfj, hdidj]
    simp only [z3e_eq_iff hdj hc, true_and]
  obtain ⟨d0, hd0, hf0⟩ := hmap_pm 0 1 h1ne
  rcases z3_nonzero_cases hd0 with rfl | rfl
  · left
    intro n
    exact (treeAdj_connected (fun k ↦ f (z3e k 1) = z3e k 1)
      (fun i j hij ↦ hedge_sign i j hij 1 h1ne) n).mpr hf0
  · right
    intro n
    have h2 : (2 : ZMod 3) = -1 := by decide
    rw [← h2]
    exact (treeAdj_connected (fun k ↦ f (z3e k 1) = z3e k 2)
      (fun i j hij ↦ hedge_sign i j hij 2 (by decide)) n).mpr hf0

private theorem z3_aut_dichotomy (f : Z3G ≃ Z3G)
    (hE : ∀ x y : Z3G, z3IsGenA (Multiplicative.toAdd ((f x)⁻¹ * f y)) ↔
      z3IsGenA (Multiplicative.toAdd (x⁻¹ * y)))
    (h1 : f 1 = 1) :
    f = Equiv.refl Z3G ∨ ∀ x : Z3G, Multiplicative.toAdd (f x) = -(Multiplicative.toAdd x) := by
  let fA : Z3A ≃ Z3A := (Multiplicative.ofAdd.trans f).trans Multiplicative.toAdd
  have hfA_E : ∀ x y : Z3A, z3IsGenA (x - y) ↔ z3IsGenA (fA x - fA y) := by
    intro x y
    have h := (hE (Multiplicative.ofAdd y) (Multiplicative.ofAdd x)).symm
    have h1' : Multiplicative.toAdd ((Multiplicative.ofAdd y)⁻¹ * Multiplicative.ofAdd x) =
        x - y := by
      simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd, sub_eq_neg_add]
    have h2' : Multiplicative.toAdd
        ((f (Multiplicative.ofAdd y))⁻¹ * f (Multiplicative.ofAdd x)) = fA x - fA y := by
      simp only [toAdd_mul, toAdd_inv, Equiv.trans_apply, sub_eq_neg_add, fA]
    rwa [h1', h2'] at h
  have hfA_0 : fA 0 = 0 := by change Multiplicative.toAdd (f 1) = 0; rw [h1]; rfl
  have hlocal : ∀ x : Z3A,
      (∀ n : ℕ, fA (x + z3e n 1) = fA x + z3e n 1) ∨
      (∀ n : ℕ, fA (x + z3e n 1) = fA x - z3e n 1) := by
    intro x
    let gA : Z3A ≃ Z3A :=
      { toFun := fun u ↦ fA (x + u) - fA x
        invFun := fun v ↦ fA.symm (v + fA x) - x
        left_inv := fun u ↦ by simp only [sub_add_cancel, Equiv.symm_apply_apply,
            add_sub_cancel_left]
        right_inv := fun v ↦ by simp [add_sub_cancel, add_sub_cancel_right] }
    have hg0 : gA 0 = 0 := by simp only [Equiv.coe_fn_mk, add_zero, sub_self, gA]
    have hgE : ∀ u v : Z3A, z3IsGenA (u - v) ↔ z3IsGenA (gA u - gA v) := by
      intro u v
      have h1' : (x + u) - (x + v) = u - v := by abel
      have h2' : gA u - gA v = fA (x + u) - fA (x + v) := by
        change (fA (x + u) - fA x) - (fA (x + v) - fA x) = fA (x + u) - fA (x + v)
        abel
      rw [h2', ← h1']
      exact hfA_E (x + u) (x + v)
    rcases z3_aut_on_basis gA hgE hg0 with hpos | hneg
    · left
      intro n
      have := hpos n
      change fA (x + z3e n 1) - fA x = z3e n 1 at this
      exact eq_add_of_sub_eq' this
    · right
      intro n
      have := hneg n
      change fA (x + z3e n 1) - fA x = z3e n (-1) at this
      have hne1 : z3e n (-1) = -z3e n 1 := by simp only [z3e, Finsupp.single_neg]
      rw [hne1] at this
      rw [sub_eq_add_neg]
      exact eq_add_of_sub_eq' this
  let sgn : Z3A → Bool := fun x ↦ decide (fA (x + z3e 0 1) = fA x + z3e 0 1)
  have hsgn_spec : ∀ x : Z3A, ∀ n : ℕ,
      fA (x + z3e n 1) = if sgn x then fA x + z3e n 1 else fA x - z3e n 1 := by
    intro x n
    rcases hlocal x with hpos | hneg
    · have ht : sgn x = true := by simp only [hpos 0, decide_true, sgn]
      simp only [hpos n, ht, ↓reduceIte]
    · have hf : sgn x = false := by
        simp only [sgn, decide_eq_false_iff_not]
        intro heq
        have h0 := hneg 0
        rw [h0] at heq
        have h2 : z3e 0 (2 : ZMod 3) = 0 := by
          have := sub_eq_zero.mpr heq
          have hsub : fA x - z3e 0 1 - (fA x + z3e 0 1) = -(z3e 0 1 + z3e 0 1) := by abel
          rw [hsub] at this
          have h2' : z3e 0 1 + z3e 0 1 = z3e 0 (2 : ZMod 3) := by
            ext k; simp only [Finsupp.add_apply, z3e, Finsupp.single_apply]
            split_ifs <;> decide
          rw [h2'] at this
          exact neg_eq_zero.mp this
        exact z3e_ne_zero (by decide : (2 : ZMod 3) ≠ 0) h2
      simp only [hneg n, hf, Bool.false_eq_true, ↓reduceIte]
  have hsgn_step : ∀ (x : Z3A) (n : ℕ), sgn (x + z3e n 1) = sgn x := by
    intro x n
    by_contra hne
    have h2 : fA (x + z3e n 1 + z3e n 1) = fA x := by
      rw [hsgn_spec (x + z3e n 1) n, hsgn_spec x n]
      cases hb : sgn x <;> cases hb' : sgn (x + z3e n 1)
      · exact (hne (hb'.trans hb.symm)).elim
      · simp only [↓reduceIte, Bool.false_eq_true, sub_add_cancel]
      · simp only [Bool.false_eq_true, ↓reduceIte, add_sub_cancel_right]
      · exact (hne (hb'.trans hb.symm)).elim
    have h2' : x + z3e n 1 + z3e n 1 = x := fA.injective h2
    have hz : z3e n 1 + z3e n 1 = 0 := by
      have h3 : x + (z3e n 1 + z3e n 1) = x + 0 := by rwa [← add_assoc, add_zero]
      exact add_left_cancel h3
    have h0 := congrArg (fun v : Z3A ↦ v n) hz
    have h1 : (1 : ZMod 3) + 1 = 0 := by simpa only [z3e, Finsupp.coe_add, Pi.add_apply,
        Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] using h0
    exact absurd h1 (by decide)
  have hz3_two : ∀ n : ℕ, Finsupp.single n (2 : ZMod 3) = z3e n 1 + z3e n 1 := fun n ↦ by
    ext k; simp only [Finsupp.add_apply, z3e, Finsupp.single_apply]; split_ifs <;> decide
  have hsgn_const : ∀ x : Z3A, sgn x = sgn 0 := by
    intro x
    induction x using Finsupp.induction with
    | zero => rfl
    | single_add n c v _ hc ih =>
      rcases z3_nonzero_cases hc with rfl | rfl
      · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hsgn_step v n, ih]
      · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
          rw [hz3_two n]; abel
        rw [h2, hsgn_step, hsgn_step, ih]
  have hstep_all : ∀ x n, fA (x + z3e n 1) = if sgn 0 then fA x + z3e n 1 else fA x - z3e n 1 := by
    intro x n; rw [hsgn_spec x n, hsgn_const x]
  cases h0s : sgn 0
  · right
    have hall : ∀ x : Z3A, fA x = -x := by
      intro x
      induction x using Finsupp.induction with
      | zero => simp only [hfA_0, neg_zero]
      | single_add n c v _ hc ih =>
        rcases z3_nonzero_cases hc with rfl | rfl
        · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hstep_all v n,
            h0s, ih]
          simp only [Bool.false_eq_true, ↓reduceIte, sub_eq_add_neg, neg_add]
        · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
            rw [hz3_two n]; abel
          rw [h2, hstep_all, hstep_all, h0s, ih]
          simp only [Bool.false_eq_true, ↓reduceIte]
          abel
    intro x
    exact hall (Multiplicative.toAdd x)
  · left
    have hall : ∀ x : Z3A, fA x = x := by
      intro x
      induction x using Finsupp.induction with
      | zero => exact hfA_0
      | single_add n c v _ hc ih =>
        rcases z3_nonzero_cases hc with rfl | rfl
        · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hstep_all v n,
            h0s, ih]
          simp only [↓reduceIte]
        · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
            rw [hz3_two n]; abel
          rw [h2, hstep_all, hstep_all, h0s, ih]
          simp only [↓reduceIte]
    exact Equiv.ext fun x ↦
      Multiplicative.toAdd.injective (by simpa [fA] using hall (Multiplicative.toAdd x))

private def z3MaxCoord (S : Finset Z3G) : ℕ :=
  S.sup fun g ↦ (Multiplicative.toAdd g).support.sup id

private theorem z3_fresh_support_ge_three {u : Z3A} {N : ℕ}
    (hu : ∀ k ∈ u.support, k < N) :
    3 ≤ (u + (z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1)).support.card := by
  have hsub : ({N, N + 1, N + 2} : Finset ℕ) ⊆
      (u + (z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1)).support := by
    intro x hx
    rw [Finsupp.mem_support_iff]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    have hu0 : u x = 0 := by
      by_contra h
      have hlt := hu x (Finsupp.mem_support_iff.mpr h)
      rcases hx with rfl | rfl | rfl <;> omega
    rcases hx with rfl | rfl | rfl <;>
      simp [hu0, z3e, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
  have hcard : ({N, N + 1, N + 2} : Finset ℕ).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair] <;> simp
  exact hcard.symm.le.trans (Finset.card_le_card hsub)

private theorem z3_discont_step (D : Finset Z3G) :
    ∃ a b : Z3G,
      (∀ t : Z3G, t * a = a * t) ∧ (∀ t : Z3G, t * b = b * t) ∧
      a * b ∉ D ∧ a * b ∉ (∅ : Set Z3G) ∧
      (∀ d ∈ D, a * d ∉ D ∧ b * d ∉ D ∧ a * d ∉ (∅ : Set Z3G) ∧ b * d ∉ (∅ : Set Z3G) ∧
        a * d ≠ a * b ∧ b * d ≠ a * b ∧ ¬z3IsGenA (Multiplicative.toAdd (d⁻¹ * (a * b)))) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D, a * d₁ ≠ b * d₂ ∧
        ¬z3IsGenA (Multiplicative.toAdd (d₁⁻¹ * (a * d₂))) ∧
        ¬z3IsGenA (Multiplicative.toAdd (d₁⁻¹ * (b * d₂))) ∧
        ¬z3IsGenA (Multiplicative.toAdd ((a * d₁)⁻¹ * (b * d₂)))) := by
  let N : ℕ := z3MaxCoord D + 1
  let aA : Z3A := z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1
  let bA : Z3A := z3e (N + 3) 1 + z3e (N + 4) 1 + z3e (N + 5) 1
  let a : Z3G := Multiplicative.ofAdd aA
  let b : Z3G := Multiplicative.ofAdd bA
  have hD_lt : ∀ d ∈ D, ∀ k ∈ (Multiplicative.toAdd d).support, k < N := fun d hd k hk ↦ by
    have hle : k ≤ z3MaxCoord D := (Finset.le_sup (f := id) hk).trans
      (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hd)
    omega
  have hD_zero : ∀ d ∈ D, ∀ m ≥ N, Multiplicative.toAdd d m = 0 := fun d hd m hm ↦ by
    by_contra h
    have := hD_lt d hd m (Finsupp.mem_support_iff.mpr h); omega
  have haA_lt : ∀ k ∈ aA.support, k < N + 3 := fun k hk ↦ by
    have h0 : aA k ≠ 0 := Finsupp.mem_support_iff.mp hk
    by_contra hge
    have h1 : aA k = 0 := by
      simp [aA, z3e, single_ne (show N ≠ k by omega),
        single_ne (show N + 1 ≠ k by omega), single_ne (show N + 2 ≠ k by omega)]
    exact h0 h1
  refine ⟨a, b, fun t ↦ mul_comm t a, fun t ↦ mul_comm t b, ?_, Set.notMem_empty _, ?_, ?_⟩
  · intro hm
    have h0 := hD_zero (a * b) hm N (le_refl N)
    simp only [ofAdd_add, z3e, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
        Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero, not_false_eq_true,
        Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, a, b, aA, bA] at h0
  · intro d hd
    have hdN : Multiplicative.toAdd d N = 0 := hD_zero d hd N (le_refl N)
    have hdN3 : Multiplicative.toAdd d (N + 3) = 0 := hD_zero d hd (N + 3) (by omega)
    refine ⟨?_, ?_, Set.notMem_empty _, Set.notMem_empty _, ?_, ?_, ?_⟩
    · intro hm
      have h0 := hD_zero (a * d) hm N (le_refl N)
      simp only [ofAdd_add, z3e, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
          Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero, not_false_eq_true,
          Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, hdN, a, aA] at h0
    · intro hm
      have h0 := hD_zero (b * d) hm (N + 3) (by omega)
      simp only [ofAdd_add, z3e, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
          Finsupp.single_eq_same, ne_eq, Nat.add_left_cancel_iff, Nat.reduceEqDiff,
          not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, hdN3, one_ne_zero, b, bA] at h0
    · intro heq
      have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g (N + 3)) heq
      simp [a, b, aA, bA, z3e, toAdd_mul, hdN3, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro heq
      have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g N) heq
      simp [a, b, aA, bA, z3e, toAdd_mul, hdN, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro hg
      have hlt : ∀ k ∈ (-Multiplicative.toAdd d + aA).support, k < N + 3 := fun k hk ↦ by
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1; exact (hD_lt d hd k hk1).trans (by omega)
        · exact haA_lt k hk2
      have heq : Multiplicative.toAdd (d⁻¹ * (a * b)) = (-Multiplicative.toAdd d + aA) + bA := by
        simp only [a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd ((z3_fresh_support_ge_three hlt).trans (z3IsGenA_support_le_two hg)) (by omega)
  · intro d₁ hd₁ d₂ hd₂
    have hd1N : Multiplicative.toAdd d₁ N = 0 := hD_zero d₁ hd₁ N (le_refl N)
    have hd2N : Multiplicative.toAdd d₂ N = 0 := hD_zero d₂ hd₂ N (le_refl N)
    have h12_lt : ∀ k ∈ (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂).support, k < N :=
      fun k hk ↦ by
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1; exact hD_lt d₁ hd₁ k hk1
        · exact hD_lt d₂ hd₂ k hk2
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro heq
      have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g N) heq
      simp [a, b, aA, bA, z3e, toAdd_mul, hd1N, hd2N, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro hg
      have heq : Multiplicative.toAdd (d₁⁻¹ * (a * d₂)) =
          (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂) + aA := by
        simp only [a, toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd
        ((z3_fresh_support_ge_three h12_lt).trans (z3IsGenA_support_le_two hg)) (by omega)
    · intro hg
      have hlt3 : ∀ k ∈ (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂).support,
          k < N + 3 := fun k hk ↦ (h12_lt k hk).trans (by omega)
      have heq : Multiplicative.toAdd (d₁⁻¹ * (b * d₂)) =
          (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂) + bA := by
        simp only [b, toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd
        ((z3_fresh_support_ge_three hlt3).trans (z3IsGenA_support_le_two hg)) (by omega)
    · intro hg
      have hlt3 : ∀ k ∈ (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂ - aA).support,
          k < N + 3 := fun k hk ↦ by
        rw [sub_eq_add_neg] at hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · exact (h12_lt k hk1).trans (by omega)
        · rw [Finsupp.support_neg] at hk2; exact haA_lt k hk2
      have heq : Multiplicative.toAdd ((a * d₁)⁻¹ * (b * d₂)) =
          (-Multiplicative.toAdd d₁ + Multiplicative.toAdd d₂ - aA) + bA := by
        simp only [a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd
        ((z3_fresh_support_ge_three hlt3).trans (z3IsGenA_support_le_two hg)) (by omega)


private def z3GraphData : RegularGraphData where
  G := Z3G
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstance
  instInf := inferInstance
  IsGen := fun g ↦ z3IsGenA (Multiplicative.toAdd g)
  one_not_gen := by
    rintro (⟨n, c, hc, h⟩ | ⟨i, j, c, hij, hc, h⟩)
    · exact z3e_ne_zero hc h.symm
    · exact z3_pair_ne_zero (treeAdj_ne hij) hc h.symm
  gen_inv := fun g hg ↦ by simpa only [toAdd_inv] using z3IsGenA_neg hg
  gen_conj := fun g p ↦ by simp only [inv_mul_cancel_comm]
  connected := fun P hP x y ↦ by
    have h0 : ∀ v : Z3A, P (Multiplicative.ofAdd v) ↔ P 1 := by
      intro v
      induction v using Finsupp.induction with
      | zero => rfl
      | single_add n c u _ hc ih =>
        have he : z3IsGenA (Multiplicative.toAdd
            ((Multiplicative.ofAdd u)⁻¹ * Multiplicative.ofAdd (Finsupp.single n c + u))) := by
          left; refine ⟨n, c, hc, ?_⟩
          simp only [ofAdd_add, inv_mul_cancel_comm_assoc, toAdd_ofAdd, z3e]
        exact (hP _ _ he).symm.trans ih
    have hx : x = Multiplicative.ofAdd (Multiplicative.toAdd x) := (ofAdd_toAdd x).symm
    have hy : y = Multiplicative.ofAdd (Multiplicative.toAdd y) := (ofAdd_toAdd y).symm
    rw [hx, hy]
    exact (h0 _).trans (h0 _).symm
  Reserved := ∅
  one_not_reserved := Set.notMem_empty _
  avoid_pair := fun D x y ↦ by
    let N : ℕ := max (z3MaxCoord D) (z3MaxCoord {x, y}) + 1
    let wA : Z3A := z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1
    refine ⟨Multiplicative.ofAdd wA, ?_, ?_, Set.notMem_empty _, Set.notMem_empty _, ?_, ?_⟩
    · intro hm
      have hN : (Multiplicative.toAdd (Multiplicative.ofAdd wA * x)) N = 1 := by
        have hx0 : Multiplicative.toAdd x N = 0 := by
          by_contra h
          have h1 : N ≤ z3MaxCoord {x, y} :=
            (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
              (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id)
                (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]))
          omega
        simp [wA, z3e, toAdd_mul, hx0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
      have hle : N ≤ z3MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hm)
      omega
    · intro hm
      have hN : (Multiplicative.toAdd (Multiplicative.ofAdd wA * y)) N = 1 := by
        have hy0 : Multiplicative.toAdd y N = 0 := by
          by_contra h
          have h1 : N ≤ z3MaxCoord {x, y} :=
            (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
              (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id)
                (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true]))
          omega
        simp [wA, z3e, toAdd_mul, hy0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
      have hle : N ≤ z3MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hm)
      omega
    · intro d hd hg
      have hlt : ∀ k ∈ (-Multiplicative.toAdd d + Multiplicative.toAdd x).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1
          have hle : k ≤ z3MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hd)
          omega
        · have hle : k ≤ z3MaxCoord {x, y} := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id)
              (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]))
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (Multiplicative.ofAdd wA * x)) =
          (-Multiplicative.toAdd d + Multiplicative.toAdd x) + wA := by
        simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd ((z3_fresh_support_ge_three hlt).trans (z3IsGenA_support_le_two hg)) (by omega)
    · intro d hd hg
      have hlt : ∀ k ∈ (-Multiplicative.toAdd d + Multiplicative.toAdd y).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1
          have hle : k ≤ z3MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hd)
          omega
        · have hle : k ≤ z3MaxCoord {x, y} := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id)
              (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true]))
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (Multiplicative.ofAdd wA * y)) =
          (-Multiplicative.toAdd d + Multiplicative.toAdd y) + wA := by
        simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd ((z3_fresh_support_ge_three hlt).trans (z3IsGenA_support_le_two hg)) (by omega)
  avoid_pt := fun D T ↦ by
    let N : ℕ := max (z3MaxCoord D) (z3MaxCoord T) + 1
    let wA : Z3A := z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1
    refine ⟨Multiplicative.ofAdd wA, ?_, fun _ _ ↦ Set.notMem_empty _, ?_⟩
    · intro t ht hm
      have hN : (Multiplicative.toAdd (t * Multiplicative.ofAdd wA)) N = 1 := by
        have ht0 : Multiplicative.toAdd t N = 0 := by
          by_contra h
          have h1 : N ≤ z3MaxCoord T :=
            (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
              (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) ht)
          omega
        simp [wA, z3e, toAdd_mul, ht0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
      have hle : N ≤ z3MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hm)
      omega
    · intro t ht d hd hg
      have hlt : ∀ k ∈ (-Multiplicative.toAdd d + Multiplicative.toAdd t).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1
          have hle : k ≤ z3MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hd)
          omega
        · have hle : k ≤ z3MaxCoord T := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) ht)
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (t * Multiplicative.ofAdd wA)) =
          (-Multiplicative.toAdd d + Multiplicative.toAdd t) + wA := by
        simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd ((z3_fresh_support_ge_three hlt).trans (z3IsGenA_support_le_two hg)) (by omega)

  discont_step := z3_discont_step
  KillIdx := Unit
  instCountKill := inferInstance
  Kills := fun _ f ↦ ∀ x : Z3G, Multiplicative.toAdd (f x) = -(Multiplicative.toAdd x)
  catch_all := fun f hE h1 hne ↦ by
    rcases z3_aut_dichotomy f hE h1 with rfl | hneg
    · exact (hne rfl).elim
    · exact ⟨(), hneg⟩
  kill_step := fun _ D T ↦ by
    let N : ℕ := max (z3MaxCoord D) (z3MaxCoord T) + 1
    let wA : Z3A := z3e N 1 + z3e (N + 1) 1 + z3e (N + 2) 1
    refine ⟨Multiplicative.ofAdd wA, {Multiplicative.ofAdd (-wA)}, ?_,
      fun _ _ ↦ Set.notMem_empty _, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hN : (Multiplicative.toAdd (t * Multiplicative.ofAdd wA)) N = 1 := by
        have ht0 : Multiplicative.toAdd t N = 0 := by
          by_contra h
          have h1 : N ≤ z3MaxCoord T :=
            (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
              (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) ht)
          omega
        simp [wA, z3e, toAdd_mul, ht0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
      have hle : N ≤ z3MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hm)
      omega
    · intro t ht d hd hg
      have hlt : ∀ k ∈ (-Multiplicative.toAdd d + Multiplicative.toAdd t).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · rw [Finsupp.support_neg] at hk1
          have hle : k ≤ z3MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hd)
          omega
        · have hle : k ≤ z3MaxCoord T := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) ht)
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (t * Multiplicative.ofAdd wA)) =
          (-Multiplicative.toAdd d + Multiplicative.toAdd t) + wA := by
        simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd]; abel
      rw [heq] at hg
      exact absurd ((z3_fresh_support_ge_three hlt).trans (z3IsGenA_support_le_two hg)) (by omega)
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hN : (Multiplicative.toAdd (Multiplicative.ofAdd (-wA))) N = 2 := by
        have h1 : (Multiplicative.toAdd (Multiplicative.ofAdd (-wA))) N = -(1 : ZMod 3) := by
          simp [wA, z3e, Finsupp.single_eq_same, Finsupp.single_eq_of_ne]
        rw [h1]; decide
      have hle : N ≤ z3MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) hm)
      omega
    · intro v hv t ht hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have ht0 : Multiplicative.toAdd t N = 0 := by
        by_contra h
        have h1 : N ≤ z3MaxCoord T :=
          (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
            (Finset.le_sup (f := fun g : Z3G ↦ (Multiplicative.toAdd g).support.sup id) ht)
        omega
      have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g N) hvt
      have h1 : (-(1 : ZMod 3)) = 1 := by
        simpa [wA, z3e, toAdd_mul, ht0, Finsupp.single_eq_same, Finsupp.single_eq_of_ne] using h0
      exact absurd h1 (by decide)
    · intro f hf
      rw [Finset.mem_singleton]
      apply Multiplicative.toAdd.injective
      simpa only [ofAdd_neg, toAdd_inv, toAdd_ofAdd] using hf (Multiplicative.ofAdd wA)

private theorem z3G_pow_three (g : Z3G) : g ^ 3 = 1 :=
  Multiplicative.toAdd.injective (by rw [toAdd_pow, toAdd_one]; exact z3_three_nsmul _)

/-- `TBE-OP-6215`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
abelian torsion (not bihomogeneous) non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (ℕ →₀ ZMod 3, τ_thin)`. -/
public theorem tbe_op_6215 : HomeomorphismProfile00011010011100001101000 := by
  obtain ⟨P⟩ := z3GraphData.exists_paint
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  have hAb : AbelianHomeomorphismGroup (VM × z3GraphData.G) :=
    (vmProd_thin_abelian_iff hR).mpr fun a b ↦ mul_comm (G := Z3G) a b
  have hTor : TorsionHomeomorphismGroup (VM × z3GraphData.G) :=
    (vmProd_thin_torsion_iff hR).mpr fun g ↦ ⟨3, by decide, z3G_pow_three g⟩
  have hNotBih : ¬BihomogeneousSpace (VM × z3GraphData.G) := by
    intro hbih
    have h := (vmProd_thin_bihom_iff hR).mp hbih (Multiplicative.ofAdd (z3e 0 1))
    have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g 0)
      (show Multiplicative.ofAdd (z3e 0 1) * Multiplicative.ofAdd (z3e 0 1) = 1 from h)
    have h1 : (1 : ZMod 3) + 1 = 0 := by simpa [z3e, toAdd_mul] using h0
    exact absurd h1 (by decide)
  exact ⟨VM × z3GraphData.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    hAb, hTor, hNotBih, hNotCOG, hNotCDH⟩

end InstZ3

/-! ### Part 7: Instantiation 3 — `Equiv.Perm (Fin 3) × (ℕ →₀ ZMod 2)` (`TBE-OP-6186`) -/

section InstS3Z2

private abbrev S3 : Type := Equiv.Perm (Fin 3)
private abbrev S3Z2G : Type := S3 × Z2G

private def isTransp (σ : S3) : Prop :=
  σ ≠ 1 ∧ σ * σ = 1

private instance (σ : S3) : Decidable (isTransp σ) := by
  unfold isTransp; infer_instance

private theorem isTransp_conj (σ τ : S3) : isTransp (τ⁻¹ * σ * τ) ↔ isTransp σ := by
  decide +revert

private theorem isTransp_mul_not_transp {σ τ : S3} (hσ : isTransp σ) (hτ : isTransp τ) :
    ¬isTransp (σ * τ) := by
  revert σ τ; decide

private theorem s3_order_div_6 (σ : S3) : σ ^ 6 = 1 := by
  revert σ; decide

private theorem s3_nonabelian : ∃ σ τ : S3, σ * τ ≠ τ * σ :=
  ⟨Equiv.swap 0 1, Equiv.swap 0 2, by decide⟩

private def s3TranspSet : Finset S3 :=
  Finset.univ.filter isTransp

private theorem card_s3TranspSet : s3TranspSet.card = 3 := by decide

private theorem s3_gen_by_transp (σ : S3) :
    ∃ l : List S3, (∀ τ ∈ l, isTransp τ) ∧ l.prod = σ := by
  let s01 : S3 := Equiv.swap 0 1
  let s02 : S3 := Equiv.swap 0 2
  let s12 : S3 := Equiv.swap 1 2
  have hmem : σ = 1 ∨ σ = s01 ∨ σ = s02 ∨ σ = s12 ∨ σ = s01 * s02 ∨ σ = s02 * s01 := by
    revert σ; decide
  rcases hmem with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨[], by simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true], rfl⟩
  · exact ⟨[s01], by intro τ hτ; rw [List.mem_singleton.mp hτ]; decide, by simp⟩
  · exact ⟨[s02], by intro τ hτ; rw [List.mem_singleton.mp hτ]; decide, by simp⟩
  · exact ⟨[s12], by intro τ hτ; rw [List.mem_singleton.mp hτ]; decide, by simp⟩
  · exact ⟨[s01, s02], fun τ hτ ↦ by
      rcases List.mem_cons.mp hτ with rfl | hτ
      · decide
      · rw [List.mem_singleton.mp hτ]; decide, by simp⟩
  · exact ⟨[s02, s01], fun τ hτ ↦ by
      rcases List.mem_cons.mp hτ with rfl | hτ
      · decide
      · rw [List.mem_singleton.mp hτ]; decide, by simp⟩

private theorem z2_not_gen_add_12 {a b : ℕ} (ha : a = 1 ∨ a = 2) (hb : b = 1 ∨ b = 2) :
    ¬z2IsGenA (z2e a + z2e b) := by
  intro hg
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · rw [z2_add_self] at hg
    rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2e_ne_zero n hn.symm
    · exact z2_pair_ne_zero (treeAdj_ne hij) hij'.symm
  · rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2_pair_ne_single (by decide : (1 : ℕ) ≠ 2) hn
    · rcases z2_pair_eq_pair (by decide : (1 : ℕ) ≠ 2) (treeAdj_ne hij) hij' with
        ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact not_treeAdj_1_2 hij
      · exact not_treeAdj_1_2 (treeAdj_symm hij)
  · rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2_pair_ne_single (by decide : (2 : ℕ) ≠ 1) hn
    · rcases z2_pair_eq_pair (by decide : (2 : ℕ) ≠ 1) (treeAdj_ne hij) hij' with
        ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact not_treeAdj_1_2 (treeAdj_symm hij)
      · exact not_treeAdj_1_2 hij
  · rw [z2_add_self] at hg
    rcases hg with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact z2e_ne_zero n hn.symm
    · exact z2_pair_ne_zero (treeAdj_ne hij) hij'.symm

private def s3z2IsGen (p : S3Z2G) : Prop :=
  (p.1 = 1 ∧ z2IsGenA (Multiplicative.toAdd p.2)) ∨
  (isTransp p.1 ∧ (Multiplicative.toAdd p.2 = 0 ∨
    Multiplicative.toAdd p.2 = z2e 1 ∨ Multiplicative.toAdd p.2 = z2e 2))

private theorem s3z2IsGen_inv {p : S3Z2G} (hp : s3z2IsGen p) : s3z2IsGen p⁻¹ := by
  have hneg2 : Multiplicative.toAdd p.2⁻¹ = Multiplicative.toAdd p.2 := by
    rw [toAdd_inv]; exact z2_neg_eq_self _
  rcases hp with ⟨h1, h2⟩ | ⟨ht, h2⟩
  · left; exact ⟨by simp [h1], by simpa [hneg2] using h2⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, by simpa [hneg2] using h2⟩

private theorem s3z2IsGen_conj (p q : S3Z2G) : s3z2IsGen (q⁻¹ * p * q) ↔ s3z2IsGen p := by
  have h2 : Multiplicative.toAdd (q⁻¹ * p * q).2 = Multiplicative.toAdd p.2 := by
    simp only [Prod.snd_mul, Prod.snd_inv, inv_mul_cancel_comm]
  have h1 : (q⁻¹ * p * q).1 = q.1⁻¹ * p.1 * q.1 := rfl
  simp only [s3z2IsGen, h1, h2, isTransp_conj]
  constructor <;> rintro (⟨he, hv⟩ | ⟨ht, hv⟩)
  · left; exact ⟨by
      have := congrArg (fun x ↦ q.1 * x * q.1⁻¹) he
      simpa only [mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one] using this, hv⟩
  · right; exact ⟨ht, hv⟩
  · left; exact ⟨by simp only [he, mul_one, inv_mul_cancel], hv⟩
  · right; exact ⟨ht, hv⟩

private theorem s3z2IsGen_support_le_two {p : S3Z2G} (hp : s3z2IsGen p) :
    (Multiplicative.toAdd p.2).support.card ≤ 2 := by
  rcases hp with ⟨_, h2⟩ | ⟨_, h2 | h2 | h2⟩
  · exact z2IsGenA_support_le_two h2
  · rw [h2]; simp only [Finsupp.support_zero, Finset.card_empty, zero_le]
  · rw [h2]; exact (card_support_single_le 1 1).trans (by omega)
  · rw [h2]; exact (card_support_single_le 2 1).trans (by omega)

private theorem s3z2_cn_single_card (n : ℕ) :
    20 + 10 * n ≤
      ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}).ncard ∧
    ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}).ncard ≤
      26 + 10 * n := by
  let A : Finset S3Z2G :=
    ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m)).image
      (fun v ↦ ((1 : S3), Multiplicative.ofAdd v))
  let B : Finset S3Z2G :=
    s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 1)),
      (σ, Multiplicative.ofAdd (z2e 2))}
  have hA_sub : (A : Set S3Z2G) ⊆
      {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} := by
    intro q hq
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hq
    have hv' : z2IsGenA v ∧ z2IsGenA (v + z2e n) := by
      have hmem : v ∈ ({u : Z2A | z2IsGenA u ∧ z2IsGenA (u + z2e n)} : Set Z2A) := by
        rw [z2_cn_single n]; exact hv
      exact hmem
    have hneg2 : -(v : Z2A) = v := z2_neg_eq_self v
    exact ⟨Or.inl ⟨rfl, by simpa using hv'.1⟩, Or.inl ⟨by simp, by
      simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd, hneg2]
      exact hv'.2⟩⟩
  have h_sub_AB : {q : S3Z2G | s3z2IsGen q ∧
      s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ⊆
      ((A ∪ B : Finset S3Z2G) : Set S3Z2G) := by
    intro q ⟨hq1, hq2⟩
    simp only [Finset.coe_union, Set.mem_union, Finset.mem_coe]
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · left
      have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := z2_neg_eq_self _
      have hq2' : z2IsGenA (Multiplicative.toAdd q.2 + z2e n) := by
        rcases hq2 with ⟨_, h⟩ | ⟨ht, _⟩
        · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, toAdd_ofAdd] using h
        · simp only [isTransp, Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, mul_one, ne_eq,
            not_true_eq_false, and_true] at ht
      have hmem : Multiplicative.toAdd q.2 ∈
          ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A) := by
        rw [← Finset.mem_coe, ← z2_cn_single n]
        exact ⟨hq1_2, hq2'⟩
      exact Finset.mem_image.mpr
        ⟨Multiplicative.toAdd q.2, hmem, Prod.ext hq1_1.symm (ofAdd_toAdd q.2)⟩
    · right
      refine Finset.mem_biUnion.mpr ⟨q.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht⟩, ?_⟩
      rcases hq1_2 with h0 | h1 | h2
      · have hqeq : q = (q.1, (1 : Z2G)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h0))
        rw [hqeq]; exact Finset.mem_insert_self _ _
      · have hqeq : q = (q.1, Multiplicative.ofAdd (z2e 1)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h1))
        rw [hqeq]; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
      · have hqeq : q = (q.1, Multiplicative.ofAdd (z2e 2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
        rw [hqeq]
        exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
  have hA_card : A.card = 10 * n + 20 := by
    have hinj : Injective (fun v : Z2A ↦ ((1 : S3), Multiplicative.ofAdd v)) :=
      fun _ _ h ↦ Multiplicative.ofAdd.injective (congrArg Prod.snd h)
    rw [Finset.card_image_of_injective _ hinj, z2_cn_single_card n]
  have hB_card : B.card ≤ 9 := by
    calc
      B.card ≤ ∑ _σ ∈ s3TranspSet, 3 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦ by
        refine (Finset.card_insert_le _ _).trans ?_
        have := Finset.card_insert_le (α := S3Z2G)
        exact Nat.add_le_add_right ((Finset.card_insert_le _ _).trans (by simp)) 1)
      _ = 9 := by simp only [Finset.sum_const, card_s3TranspSet, Nat.nsmul_eq_mul, Nat.reduceMul]
  have hB_tight : ({q : S3Z2G | s3z2IsGen q ∧
      s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).ncard ≤ 6 := by
    let B' : Finset S3Z2G :=
      if n = 1 then s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 1))}
      else if n = 2 then
        s3TranspSet.biUnion fun σ ↦ {(σ, (1 : Z2G)), (σ, Multiplicative.ofAdd (z2e 2))}
      else ∅
    have hsub : {q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G) ⊆ B' := by
      intro q ⟨⟨hq1, hq2⟩, hqB⟩
      obtain ⟨σ, hσ, hqσ⟩ := Finset.mem_biUnion.mp hqB
      have ht : isTransp σ := (Finset.mem_filter.mp hσ).2
      have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := by
        exact z2_neg_eq_self _
      have hq1_eq : q.1 = σ := by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hqσ
        rcases hqσ with rfl | rfl | rfl <;> rfl
      have hq2_cases : Multiplicative.toAdd q.2 + z2e n = 0 ∨
          Multiplicative.toAdd q.2 + z2e n = z2e 1 ∨
          Multiplicative.toAdd q.2 + z2e n = z2e 2 := by
        rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
        · exfalso; have hinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right ht.2
          exact ht.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hq1_eq, hinv, mul_one] using h1)
        · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, toAdd_ofAdd] using h2
      simp only [Finset.mem_insert, Finset.mem_singleton] at hqσ
      rcases hqσ with rfl | rfl | rfl
      · rcases hq2_cases with h | h | h
        · exact (z2e_ne_zero n (by simpa only [toAdd_one, zero_add] using h)).elim
        · have hn1 : n = 1 := z2e_inj (by simpa only [toAdd_one, zero_add] using h)
          subst hn1; simp only [B', ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr ⟨σ, hσ, Finset.mem_insert_self _ _⟩
        · have hn2 : n = 2 := z2e_inj (by simpa only [toAdd_one, zero_add] using h)
          subst hn2; simp only [B', OfNat.ofNat_ne_one, ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr ⟨σ, hσ, Finset.mem_insert_self _ _⟩
      · rcases hq2_cases with h | h | h
        · have hn1 : n = 1 := by
            by_contra hne; exact z2_pair_ne_zero (Ne.symm hne) (by simpa only [toAdd_ofAdd] using h)
          subst hn1; simp only [B', ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr
            ⟨σ, hσ, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
        · have h0 : z2e n = 0 := by simpa using add_left_cancel (a := z2e 1) (by simpa using h)
          exact (z2e_ne_zero n h0).elim
        · exfalso
          by_cases hn1 : n = 1
          · subst hn1; simp only [toAdd_ofAdd, z2_add_self] at h; exact z2e_ne_zero 2 h.symm
          · exact z2_pair_ne_single (Ne.symm hn1) (by simpa only [toAdd_ofAdd] using h)
      · rcases hq2_cases with h | h | h
        · have hn2 : n = 2 := by
            by_contra hne; exact z2_pair_ne_zero (Ne.symm hne) (by simpa only [toAdd_ofAdd] using h)
          subst hn2; simp only [B', OfNat.ofNat_ne_one, ↓reduceIte, Finset.mem_coe]
          exact Finset.mem_biUnion.mpr
            ⟨σ, hσ, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
        · exfalso
          by_cases hn2 : n = 2
          · subst hn2; simp only [toAdd_ofAdd, z2_add_self] at h; exact z2e_ne_zero 1 h.symm
          · exact z2_pair_ne_single (Ne.symm hn2) (by simpa only [toAdd_ofAdd] using h)
        · have h0 : z2e n = 0 := by simpa using add_left_cancel (a := z2e 2) (by simpa using h)
          exact (z2e_ne_zero n h0).elim
    have hB'_card : B'.card ≤ 6 := by
      unfold B'; split_ifs
      · calc
          _ ≤ ∑ _σ ∈ s3TranspSet, 2 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦
            (Finset.card_insert_le _ _).trans (by simp))
          _ = 6 := by simp only [Finset.sum_const, card_s3TranspSet, Nat.nsmul_eq_mul,
              Nat.reduceMul]
      · calc
          _ ≤ ∑ _σ ∈ s3TranspSet, 2 := Finset.card_biUnion_le.trans (Finset.sum_le_sum fun _ _ ↦
            (Finset.card_insert_le _ _).trans (by simp))
          _ = 6 := by simp only [Finset.sum_const, card_s3TranspSet, Nat.nsmul_eq_mul,
              Nat.reduceMul]
      · simp only [Finset.card_empty, zero_le]
    calc
      _ ≤ (B' : Set S3Z2G).ncard := Set.ncard_le_ncard hsub (Finset.finite_toSet _)
      _ = B'.card := Set.ncard_coe_finset B'
      _ ≤ 6 := hB'_card
  constructor
  · calc
      20 + 10 * n = A.card := by omega
      _ = (A : Set S3Z2G).ncard := (Set.ncard_coe_finset A).symm
      _ ≤ _ := Set.ncard_le_ncard hA_sub ((Finset.finite_toSet (A ∪ B)).subset h_sub_AB)
  · have hsplit : {q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ⊆
        (A : Set S3Z2G) ∪ ({q : S3Z2G | s3z2IsGen q ∧
          s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)) := by
      intro q hq
      rcases Finset.mem_union.mp (Finset.mem_coe.mp (h_sub_AB hq)) with hqA | hqB
      · exact Or.inl hqA
      · exact Or.inr ⟨hq, hqB⟩
    have hfin1 : (A : Set S3Z2G).Finite := Finset.finite_toSet A
    have hfin2 : ({q : S3Z2G | s3z2IsGen q ∧
        s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).Finite :=
      (Finset.finite_toSet B).subset Set.inter_subset_right
    calc
      _ ≤ ((A : Set S3Z2G) ∪ ({q : S3Z2G | s3z2IsGen q ∧
            s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G))).ncard :=
        Set.ncard_le_ncard hsplit (hfin1.union hfin2)
      _ ≤ (A : Set S3Z2G).ncard + ({q : S3Z2G | s3z2IsGen q ∧
            s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))} ∩ (B : Set S3Z2G)).ncard :=
        Set.ncard_union_le _ _
      _ = A.card + _ := by rw [Set.ncard_coe_finset]
      _ ≤ (10 * n + 20) + 6 := by omega
      _ = 26 + 10 * n := by omega

private theorem s3z2_cn_transp {σ : S3} (hσ : isTransp σ) :
    {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (σ, 1))} =
      ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
        (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} : Finset S3Z2G) := by
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
  ext q
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    have hneg2 : -(Multiplicative.toAdd q.2) = Multiplicative.toAdd q.2 := by
      exact z2_neg_eq_self _
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero,
          hneg2] at h2
        rcases h2 with h0 | h1 | h2
        · rcases hq1_2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
          · exact (z2e_ne_zero n (h0.symm.trans hn).symm).elim
          · exact (z2_pair_ne_zero (treeAdj_ne hij)
              (h0.symm.trans hij').symm).elim
        · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h1)))
        · exact Or.inr (Or.inl
            (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h2))))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc
            q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero,
          hneg2] at h2
        rcases hq1_2 with h0 | h1 | h2'
        · rw [h0] at h2
          rcases h2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
          · exact (z2e_ne_zero n hn.symm).elim
          · exact (z2_pair_ne_zero (treeAdj_ne hij) hij'.symm).elim
        · exact Or.inr (Or.inr (Or.inl
            (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h1)))))
        · exact Or.inr (Or.inr (Or.inr
            (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h2')))))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨Or.inl ⟨rfl, Or.inl ⟨1, rfl⟩⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inl (by
        simp [toAdd_inv, z2_neg_eq_self]))⟩⟩
    · exact ⟨Or.inl ⟨rfl, Or.inl ⟨2, rfl⟩⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inr (by
        simp [toAdd_inv, z2_neg_eq_self]))⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inl (by simp))⟩, Or.inl ⟨by simp [hσinv, hσ.2], Or.inl ⟨1, by
        simp [toAdd_inv, z2_neg_eq_self]⟩⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inr (by simp))⟩, Or.inl ⟨by simp [hσinv, hσ.2], Or.inl ⟨2, by
        simp [toAdd_inv, z2_neg_eq_self]⟩⟩⟩

private theorem s3z2_cn_other_le_two {p : S3Z2G} (hp : s3z2IsGen p)
    (hnotSingle : ∀ n : ℕ, p ≠ (1, Multiplicative.ofAdd (z2e n)))
    (hnotTransp : ∀ σ : S3, isTransp σ → p ≠ (σ, 1)) :
    ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)}).ncard ≤ 2 := by
  have hneg2 : ∀ v : Z2A, -v = v := fun v ↦ by
    exact z2_neg_eq_self _
  rcases hp with ⟨hp1, hp2⟩ | ⟨ht, hp2⟩
  · rcases hp2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
    · exact (hnotSingle n (Prod.ext hp1 (Multiplicative.toAdd.injective (by simpa using hn)))).elim
    · have hsub : {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)} ⊆
          ({(1, Multiplicative.ofAdd (z2e i)),
            (1, Multiplicative.ofAdd (z2e j))} : Finset S3Z2G) := by
        intro q ⟨hq1, hq2⟩
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨htq, hq1_2⟩
        · have hq2' : z2IsGenA (Multiplicative.toAdd q.2 + (z2e i + z2e j)) := by
            rcases hq2 with ⟨_, h⟩ | ⟨ht2, _⟩
            · simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, hij'] using h
            · simp only [isTransp, Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, hp1, mul_one, ne_eq,
                not_true_eq_false, and_true] at ht2
          have hmem : Multiplicative.toAdd q.2 ∈ ({z2e i, z2e j} : Finset Z2A) := by
            rw [← Finset.mem_coe, ← z2_cn_pair hij]
            exact ⟨hq1_2, hq2'⟩
          rcases Finset.mem_insert.mp hmem with h | h
          · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h)))
          · exact Or.inr (Prod.ext hq1_1 (Multiplicative.toAdd.injective
              (by simpa only [toAdd_ofAdd] using Finset.mem_singleton.mp h)))
        · exfalso
          have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right htq.2
          rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
          · exact htq.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hqinv, hp1, mul_one] using h1)
          · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2, hij'] at h2
            have hij_ne : i ≠ j := treeAdj_ne hij
            rcases hq1_2 with h0 | h1 | h2'
            · rw [h0, zero_add] at h2
              rcases h2 with hz | hz | hz
              · exact z2_pair_ne_zero hij_ne hz
              · exact z2_pair_ne_single hij_ne hz
              · exact z2_pair_ne_single hij_ne hz
            · rw [h1] at h2
              rcases h2 with hz | hz | hz
              · have hsum : z2e i + z2e j = z2e 1 := by
                  calc
                    z2e i + z2e j = z2e 1 + (z2e 1 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 1 + 0 := by rw [hz]
                    _ = z2e 1 := add_zero _
                exact z2_pair_ne_single hij_ne hsum
              · exact z2_pair_ne_zero hij_ne
                  (by simpa using add_left_cancel (a := z2e 1) (by simpa using hz))
              · have hsum : z2e i + z2e j = z2e 1 + z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 1 + (z2e 1 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 1 + z2e 2 := by rw [hz]
                rcases z2_pair_eq_pair hij_ne (by decide) hsum with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact not_treeAdj_1_2 hij
                · exact not_treeAdj_1_2 (treeAdj_symm hij)
            · rw [h2'] at h2
              rcases h2 with hz | hz | hz
              · have hsum : z2e i + z2e j = z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 2 + (z2e 2 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 2 + 0 := by rw [hz]
                    _ = z2e 2 := add_zero _
                exact z2_pair_ne_single hij_ne hsum
              · have hsum : z2e i + z2e j = z2e 1 + z2e 2 := by
                  calc
                    z2e i + z2e j = z2e 2 + (z2e 2 + (z2e i + z2e j)) := by
                      rw [← add_assoc, z2_add_self, zero_add]
                    _ = z2e 2 + z2e 1 := by rw [hz]
                    _ = z2e 1 + z2e 2 := add_comm _ _
                rcases z2_pair_eq_pair hij_ne (by decide) hsum with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact not_treeAdj_1_2 hij
                · exact not_treeAdj_1_2 (treeAdj_symm hij)
              · exact z2_pair_ne_zero hij_ne
                  (by simpa using add_left_cancel (a := z2e 2) (by simpa using hz))
      calc
        _ ≤ ({(1, Multiplicative.ofAdd (z2e i)),
              (1, Multiplicative.ofAdd (z2e j))} : Finset S3Z2G).card := by
          rw [← Set.ncard_coe_finset]
          exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
        _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)
  · have hke : ∀ k : ℕ, (k = 1 ∨ k = 2) → Multiplicative.toAdd p.2 = z2e k →
        ({q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)}).ncard ≤ 2 := by
      intro k hk12 hk'
      have hsub : {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * p)} ⊆
          ({(1, p.2), (p.1, 1)} : Finset S3Z2G) := by
        intro q ⟨hq1, hq2⟩
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨htq, hq1_2⟩
        · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
          · exact (ht.1 (by simpa [hq1_1] using h1)).elim
          · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2] at h2
            rcases h2 with h0 | h1 | h2'
            · have heq : Multiplicative.toAdd q.2 = Multiplicative.toAdd p.2 := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = 0 + Multiplicative.toAdd p.2 := by rw [h0]
                  _ = Multiplicative.toAdd p.2 := zero_add _
              exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective heq))
            · exfalso
              have hsum : Multiplicative.toAdd q.2 = z2e 1 + z2e k := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = z2e 1 + z2e k := by rw [h1, hk']
              exact z2_not_gen_add_12 (Or.inl rfl) hk12 (hsum ▸ hq1_2)
            · exfalso
              have hsum : Multiplicative.toAdd q.2 = z2e 2 + z2e k := by
                calc
                  Multiplicative.toAdd q.2 = Multiplicative.toAdd q.2 + Multiplicative.toAdd p.2 +
                      Multiplicative.toAdd p.2 := by rw [add_assoc, z2_add_self, add_zero]
                  _ = z2e 2 + z2e k := by rw [h2', hk']
              exact z2_not_gen_add_12 (Or.inr rfl) hk12 (hsum ▸ hq1_2)
        · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right htq.2
          rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
          · have hqeq : q.1 = p.1 := by
              simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
              calc
                q.1 = q.1 * (p.1 * p.1) := by rw [ht.2, mul_one]
                _ = (q.1 * p.1) * p.1 := (mul_assoc _ _ _).symm
                _ = p.1 := by rw [h1, one_mul]
            simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, hneg2] at h2
            rcases hq1_2 with h0 | h1 | h2'
            · exact Or.inr (Prod.ext hqeq (Multiplicative.toAdd.injective (by simpa using h0)))
            · rw [h1, hk'] at h2; exact (z2_not_gen_add_12 (Or.inl rfl) hk12 h2).elim
            · rw [h2', hk'] at h2; exact (z2_not_gen_add_12 (Or.inr rfl) hk12 h2).elim
          · exfalso
            simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
            exact isTransp_mul_not_transp htq ht ht2
      calc
        _ ≤ ({(1, p.2), (p.1, 1)} : Finset S3Z2G).card := by
          rw [← Set.ncard_coe_finset]
          exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
        _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)
    rcases hp2 with h0 | h1 | h2
    · exact (hnotTransp p.1 ht
        (Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h0)))).elim
    · exact hke 1 (Or.inl rfl) h1
    · exact hke 2 (Or.inr rfl) h2

private theorem s3z2_aut_classify (f : S3Z2G ≃ S3Z2G)
    (hE : ∀ x y : S3Z2G, s3z2IsGen ((f x)⁻¹ * f y) ↔ s3z2IsGen (x⁻¹ * y))
    (h1 : f 1 = 1) :
    ∃ α : S3 ≃ S3, α 1 = 1 ∧ ∀ (σ : S3) (v : Z2G), f (σ, v) = (α σ, v) := by
  have hfix_e_at : ∀ (g : S3Z2G ≃ S3Z2G),
      (∀ x y : S3Z2G, s3z2IsGen ((g x)⁻¹ * g y) ↔ s3z2IsGen (x⁻¹ * y)) →
      g 1 = 1 → ∀ n : ℕ,
        g (1, Multiplicative.ofAdd (z2e n)) = (1, Multiplicative.ofAdd (z2e n)) := by
    intro g hgE hg1 n
    have hgen : s3z2IsGen (g (1, Multiplicative.ofAdd (z2e n))) := by
      have := (hgE 1 (1, Multiplicative.ofAdd (z2e n))).mpr (by
        simp only [inv_one, one_mul]; exact Or.inl ⟨rfl, Or.inl ⟨n, rfl⟩⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hbij : Set.BijOn g
        {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (1, Multiplicative.ofAdd (z2e n)))}
        {r : S3Z2G | s3z2IsGen r ∧ s3z2IsGen (r⁻¹ * g (1, Multiplicative.ofAdd (z2e n)))} := by
      refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
        have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
        (hgE q _).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
      refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
      · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
      · exact (hgE (g.symm r) _).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
    have hcard_eq := Set.BijOn.ncard_eq hbij
    have ⟨hlo, hhi⟩ := s3z2_cn_single_card n
    by_cases hS : ∃ m : ℕ, g (1, Multiplicative.ofAdd (z2e n)) = (1, Multiplicative.ofAdd (z2e m))
    · obtain ⟨m, hm⟩ := hS
      rw [hm] at hcard_eq ⊢
      have ⟨hlo', hhi'⟩ := s3z2_cn_single_card m
      have : n = m := by omega
      rw [this]
    · push Not at hS
      by_cases hT : ∃ σ : S3, isTransp σ ∧ g (1, Multiplicative.ofAdd (z2e n)) = (σ, 1)
      · obtain ⟨σ, hσ, hm⟩ := hT
        rw [hm, s3z2_cn_transp hσ, Set.ncard_coe_finset] at hcard_eq
        have hle4 : ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
            (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} :
              Finset S3Z2G).card ≤ 4 := by
          refine (Finset.card_insert_le _ _).trans ?_
          refine Nat.add_le_add_right ((Finset.card_insert_le _ _).trans ?_) 1
          exact Nat.add_le_add_right ((Finset.card_insert_le _ _).trans (by simp)) 1
        omega
      · push Not at hT
        have hle2 := s3z2_cn_other_le_two hgen hS hT
        omega
  have htransp_at : ∀ (g : S3Z2G ≃ S3Z2G),
      (∀ x y : S3Z2G, s3z2IsGen ((g x)⁻¹ * g y) ↔ s3z2IsGen (x⁻¹ * y)) →
      g 1 = 1 → ∀ σ : S3, isTransp σ → ∃ τ : S3, isTransp τ ∧ g (σ, 1) = (τ, 1) := by
    intro g hgE hg1 σ hσ
    have hgen : s3z2IsGen (g (σ, 1)) := by
      have := (hgE 1 (σ, 1)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inr ⟨hσ, Or.inl rfl⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hbij : Set.BijOn g
        {q : S3Z2G | s3z2IsGen q ∧ s3z2IsGen (q⁻¹ * (σ, 1))}
        {r : S3Z2G | s3z2IsGen r ∧ s3z2IsGen (r⁻¹ * g (σ, 1))} := by
      refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
        have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
        (hgE q _).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
      refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
      · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
      · exact (hgE (g.symm r) _).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
    have hcard_eq := Set.BijOn.ncard_eq hbij
    have h4 : ({(1, Multiplicative.ofAdd (z2e 1)), (1, Multiplicative.ofAdd (z2e 2)),
        (σ, Multiplicative.ofAdd (z2e 1)), (σ, Multiplicative.ofAdd (z2e 2))} :
          Finset S3Z2G).card = 4 := by
      have h12 : Multiplicative.ofAdd (z2e 1) ≠ Multiplicative.ofAdd (z2e 2) := fun h ↦
        absurd (z2e_inj (Multiplicative.ofAdd.injective h)) (by decide)
      rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair]
      · simp only [ne_eq, Prod.mk.injEq, h12, and_false, not_false_eq_true]
      · simp only [Finset.mem_insert, Prod.mk.injEq, hσ.1.symm, EmbeddingLike.apply_eq_iff_eq,
          false_and, Finset.mem_singleton, and_true, or_self, not_false_eq_true]
      · simp only [Finset.mem_insert, Prod.mk.injEq, h12, and_false, hσ.1.symm, and_true,
          Finset.mem_singleton, and_self, or_self, not_false_eq_true]
    rw [s3z2_cn_transp hσ, Set.ncard_coe_finset, h4] at hcard_eq
    by_cases hT : ∃ τ : S3, isTransp τ ∧ g (σ, 1) = (τ, 1)
    · exact hT
    · push Not at hT
      by_cases hS : ∃ m : ℕ, g (σ, 1) = (1, Multiplicative.ofAdd (z2e m))
      · obtain ⟨m, hm⟩ := hS
        rw [hm] at hcard_eq
        have ⟨hlo, _⟩ := s3z2_cn_single_card m
        omega
      · push Not at hS
        have hle2 := s3z2_cn_other_le_two hgen hS hT
        omega
  have hshift_e : ∀ (x : S3Z2G) (n : ℕ),
      f (x * (1, Multiplicative.ofAdd (z2e n))) = f x * (1, Multiplicative.ofAdd (z2e n)) := by
    intro x n
    let gx : S3Z2G ≃ S3Z2G :=
      (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, gx]
    have hgxE : ∀ u v : S3Z2G, s3z2IsGen ((gx u)⁻¹ * gx v) ↔ s3z2IsGen (u⁻¹ * v) := by
      intro u v
      have h1' : (gx u)⁻¹ * gx v = (f (x * u))⁻¹ * f (x * v) := by
        simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
            mul_inv_cancel_left, gx]
      have h2' : (x * u)⁻¹ * (x * v) = u⁻¹ * v := by simp only [mul_inv_rev, mul_assoc,
          inv_mul_cancel_left]
      rw [h1', hE, h2']
    have hfix := hfix_e_at gx hgxE hgx1 n
    change (f x)⁻¹ * f (x * (1, Multiplicative.ofAdd (z2e n))) = (1, Multiplicative.ofAdd (z2e n))
      at hfix
    exact eq_mul_of_inv_mul_eq hfix
  have hshift_z2 : ∀ (σ : S3) (v : Z2G), f (σ, v) = f (σ, 1) * (1, v) := by
    intro σ v
    have hA : ∀ u : Z2A,
        f (σ, Multiplicative.ofAdd u) = f (σ, 1) * (1, Multiplicative.ofAdd u) := by
      intro u
      induction u using Finsupp.induction with
      | zero => simp only [ofAdd_zero, left_eq_mul, Prod.mk_eq_one, and_self]
      | single_add n c w _ hc ih =>
        have hc1 : c = 1 := by fin_cases c; exacts [(hc rfl).elim, rfl]
        subst hc1
        have hmul : (σ, Multiplicative.ofAdd (Finsupp.single n 1 + w)) =
            (σ, Multiplicative.ofAdd w) * (1, Multiplicative.ofAdd (z2e n)) := by
          ext
          · simp only [Prod.mk_mul_mk, mul_one]
          · simp only [add_comm, ofAdd_add, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
              z2e, Prod.mk_mul_mk, mul_one]
        rw [hmul, hshift_e, ih, mul_assoc]
        ext
        · simp only [Prod.mk_mul_mk, mul_one, Prod.fst_mul, ofAdd_add]
        · simp only [z2e, Prod.mk_mul_mk, mul_one, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, add_comm,
            Finsupp.coe_add, Pi.add_apply, ofAdd_add]
    simpa only [ofAdd_toAdd] using hA (Multiplicative.toAdd v)
  have hs3_pres : ∀ σ : S3, (f (σ, 1)).2 = 1 := by
    have hstep_t : ∀ (σ τ : S3), isTransp τ → (f (σ, 1)).2 = 1 → (f (σ * τ, 1)).2 = 1 := by
      intro σ τ hτ hσ2
      let gx : S3Z2G ≃ S3Z2G :=
        (Equiv.mulLeft (σ, 1)).trans (f.trans (Equiv.mulLeft (f (σ, 1))⁻¹))
      have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
          inv_mul_cancel, gx]
      have hgxE : ∀ u v : S3Z2G, s3z2IsGen ((gx u)⁻¹ * gx v) ↔ s3z2IsGen (u⁻¹ * v) := by
        intro u v
        have h1' : (gx u)⁻¹ * gx v = (f ((σ, 1) * u))⁻¹ * f ((σ, 1) * v) := by
          simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
              mul_inv_cancel_left, gx]
        have h2' : ((σ, 1) * u)⁻¹ * ((σ, 1) * v) = u⁻¹ * v := by
          rw [mul_inv_rev, mul_assoc, ← mul_assoc _ (σ, (1 : Z2G)), inv_mul_cancel, one_mul]
        rw [h1', hE, h2']
      obtain ⟨ρ, _, hρ⟩ := htransp_at gx hgxE hgx1 τ hτ
      have heq : f (σ * τ, 1) = f (σ, 1) * (ρ, 1) := by
        have h' : (f (σ, 1))⁻¹ * f (σ * τ, 1) = (ρ, 1) := by simpa [gx] using hρ
        exact eq_mul_of_inv_mul_eq h'
      rw [heq]; simp only [Prod.snd_mul, hσ2, mul_one]
    have hbase : (f (1, 1)).2 = 1 := by change (f 1).2 = 1; rw [h1]; rfl
    intro σ
    obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
    induction l using List.reverseRecOn with
    | nil => exact hbase
    | append_singleton l τ ih =>
      rw [List.prod_append, List.prod_singleton]
      exact hstep_t l.prod τ (hl τ (by simp)) (ih fun a ha ↦ hl a (by simp [ha]))
  let αFun : S3 → S3 := fun σ ↦ (f (σ, 1)).1
  have hα_inj : Injective αFun := fun σ₁ σ₂ h ↦ by
    have heq : f (σ₁, 1) = f (σ₂, 1) := Prod.ext h ((hs3_pres σ₁).trans (hs3_pres σ₂).symm)
    exact congrArg Prod.fst (f.injective heq)
  let α : S3 ≃ S3 := Equiv.ofBijective αFun (Finite.injective_iff_bijective.mp hα_inj)
  refine ⟨α, ?_, fun σ v ↦ ?_⟩
  · change (f (1, 1)).1 = 1; change (f 1).1 = 1; rw [h1]; rfl
  · rw [hshift_z2 σ v]
    refine Prod.ext ?_ ?_
    · change (f (σ, 1)).1 * 1 = (f (σ, 1)).1; simp only [mul_one]
    · change (f (σ, 1)).2 * v = v; rw [hs3_pres σ, one_mul]

private def s3z2MaxCoord (S : Finset S3Z2G) : ℕ :=
  S.sup fun p ↦ (Multiplicative.toAdd p.2).support.sup id

private theorem s3z2_avoid_pair (D : Finset S3Z2G) (x y : S3Z2G) :
    ∃ t : S3Z2G, t * x ∉ D ∧ t * y ∉ D ∧
      t * x ∉ {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} ∧ t * y ∉ {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} ∧
      (∀ d ∈ D, ¬s3z2IsGen (d⁻¹ * (t * x))) ∧ (∀ d ∈ D, ¬s3z2IsGen (d⁻¹ * (t * y))) := by
  let N : ℕ := max (s3z2MaxCoord D) (s3z2MaxCoord {x, y}) + 1
  let wA : Z2A := z2e N + z2e (N + 1) + z2e (N + 2)
  let w : S3Z2G := (1, Multiplicative.ofAdd wA)
  have hxN : Multiplicative.toAdd (w * x).2 N = 1 := by
    have hx0 : Multiplicative.toAdd x.2 N = 0 := by
      by_contra h
      have h1 : N ≤ s3z2MaxCoord {x, y} :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id)
            (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]))
      omega
    simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
        Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero, not_false_eq_true,
        Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, hx0, w, wA]
  have hyN : Multiplicative.toAdd (w * y).2 N = 1 := by
    have hy0 : Multiplicative.toAdd y.2 N = 0 := by
      by_contra h
      have h1 : N ≤ s3z2MaxCoord {x, y} :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id)
            (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true]))
      omega
    simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
        Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero, not_false_eq_true,
        Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, hy0, w, wA]
  refine ⟨w, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hm
    have hle : N ≤ s3z2MaxCoord D :=
      (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hxN]; decide))).trans
        (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hm)
    omega
  · intro hm
    have hle : N ≤ s3z2MaxCoord D :=
      (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hyN]; decide))).trans
        (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hm)
    omega
  · intro hr; rw [hr.2] at hxN; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply,
      zero_ne_one] at hxN
  · intro hr; rw [hr.2] at hyN; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply,
      zero_ne_one] at hyN
  · intro d hd hg
    have hlt : ∀ k ∈ (Multiplicative.toAdd d.2 + Multiplicative.toAdd x.2).support, k < N := by
      intro k hk
      rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
      · have hle : k ≤ s3z2MaxCoord D := (Finset.le_sup (f := id) hk1).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hd)
        omega
      · have hle : k ≤ s3z2MaxCoord {x, y} := (Finset.le_sup (f := id) hk2).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id)
            (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]))
        omega
    have heq : Multiplicative.toAdd (d⁻¹ * (w * x)).2 =
        (Multiplicative.toAdd d.2 + Multiplicative.toAdd x.2) + wA := by
      simp only [Prod.snd_mul, Prod.snd_inv, w, toAdd_mul, toAdd_inv, toAdd_ofAdd]
      rw [← sub_eq_neg_add, z2_sub_eq_add]; abel
    have hle2 := s3z2IsGen_support_le_two hg
    rw [heq] at hle2
    exact absurd ((z2_fresh_support_ge_three hlt).trans hle2) (by omega)
  · intro d hd hg
    have hlt : ∀ k ∈ (Multiplicative.toAdd d.2 + Multiplicative.toAdd y.2).support, k < N := by
      intro k hk
      rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
      · have hle : k ≤ s3z2MaxCoord D := (Finset.le_sup (f := id) hk1).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hd)
        omega
      · have hle : k ≤ s3z2MaxCoord {x, y} := (Finset.le_sup (f := id) hk2).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id)
            (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true]))
        omega
    have heq : Multiplicative.toAdd (d⁻¹ * (w * y)).2 =
        (Multiplicative.toAdd d.2 + Multiplicative.toAdd y.2) + wA := by
      simp only [Prod.snd_mul, Prod.snd_inv, w, toAdd_mul, toAdd_inv, toAdd_ofAdd]
      rw [← sub_eq_neg_add, z2_sub_eq_add]; abel
    have hle2 := s3z2IsGen_support_le_two hg
    rw [heq] at hle2
    exact absurd ((z2_fresh_support_ge_three hlt).trans hle2) (by omega)


private theorem s3z2_discont_step (D : Finset S3Z2G) :
    ∃ a b : S3Z2G,
      (∀ t : S3Z2G, t * a = a * t) ∧ (∀ t : S3Z2G, t * b = b * t) ∧
      a * b ∉ D ∧ a * b ∉ {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} ∧
      (∀ d ∈ D, a * d ∉ D ∧ b * d ∉ D ∧
        a * d ∉ {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} ∧ b * d ∉ {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1} ∧
        a * d ≠ a * b ∧ b * d ≠ a * b ∧ ¬s3z2IsGen (d⁻¹ * (a * b))) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D, a * d₁ ≠ b * d₂ ∧
        ¬s3z2IsGen (d₁⁻¹ * (a * d₂)) ∧ ¬s3z2IsGen (d₁⁻¹ * (b * d₂)) ∧
        ¬s3z2IsGen ((a * d₁)⁻¹ * (b * d₂))) := by
  let N : ℕ := s3z2MaxCoord D + 1
  let aA : Z2A := z2e N + z2e (N + 1) + z2e (N + 2)
  let bA : Z2A := z2e (N + 3) + z2e (N + 4) + z2e (N + 5)
  let a : S3Z2G := (1, Multiplicative.ofAdd aA)
  let b : S3Z2G := (1, Multiplicative.ofAdd bA)
  have hD_lt : ∀ d ∈ D, ∀ k ∈ (Multiplicative.toAdd d.2).support, k < N := fun d hd k hk ↦ by
    have hle : k ≤ s3z2MaxCoord D := (Finset.le_sup (f := id) hk).trans
      (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hd)
    omega
  have hD_zero : ∀ d ∈ D, ∀ m ≥ N, Multiplicative.toAdd d.2 m = 0 := fun d hd m hm ↦ by
    by_contra h
    have := hD_lt d hd m (Finsupp.mem_support_iff.mpr h); omega
  have haA_lt : ∀ k ∈ aA.support, k < N + 3 := fun k hk ↦ by
    have h0 : aA k ≠ 0 := Finsupp.mem_support_iff.mp hk
    by_contra hge
    have h1 : aA k = 0 := by
      simp [aA, z2e, single_ne (show N ≠ k by omega),
        single_ne (show N + 1 ≠ k by omega), single_ne (show N + 2 ≠ k by omega)]
    exact h0 h1
  have habN : Multiplicative.toAdd (a * b).2 N = 1 := by
    simp only [z2e, ofAdd_add, Prod.mk_mul_mk, mul_one, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add,
        Pi.add_apply, Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero,
        not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, a, aA, b, bA]
  refine ⟨a, b, fun t ↦ Prod.ext (by simp [a]) (mul_comm t.2 _),
    fun t ↦ Prod.ext (by simp [b]) (mul_comm t.2 _), ?_, ?_, ?_, ?_⟩
  · intro hm
    have h0 := hD_zero (a * b) hm N (le_refl N)
    rw [habN] at h0; exact absurd h0 (by decide)
  · intro hr; rw [hr.2] at habN; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply,
      zero_ne_one] at habN
  · intro d hd
    have hdN : Multiplicative.toAdd d.2 N = 0 := hD_zero d hd N (le_refl N)
    have hdN3 : Multiplicative.toAdd d.2 (N + 3) = 0 := hD_zero d hd (N + 3) (by omega)
    have hadN : Multiplicative.toAdd (a * d).2 N = 1 := by
      simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add,
          Pi.add_apply, Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero,
          not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, hdN, a, aA]
    have hbdN3 : Multiplicative.toAdd (b * d).2 (N + 3) = 1 := by
      simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add,
          Pi.add_apply, Finsupp.single_eq_same, ne_eq, Nat.add_left_cancel_iff, Nat.reduceEqDiff,
          not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, hdN3, b, bA]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro hm; have h0 := hD_zero (a * d) hm N (le_refl N)
      rw [hadN] at h0; exact absurd h0 (by decide)
    · intro hm; have h0 := hD_zero (b * d) hm (N + 3) (by omega)
      rw [hbdN3] at h0; exact absurd h0 (by decide)
    · intro hr; rw [hr.2] at hadN; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply,
        zero_ne_one] at hadN
    · intro hr; rw [hr.2] at hbdN3; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply,
        zero_ne_one] at hbdN3
    · intro heq
      have h0 := congrArg (fun p : S3Z2G ↦ Multiplicative.toAdd p.2 (N + 3)) heq
      simp [a, b, aA, bA, z2e, toAdd_mul, hdN3, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro heq
      have h0 := congrArg (fun p : S3Z2G ↦ Multiplicative.toAdd p.2 N) heq
      simp [a, b, aA, bA, z2e, toAdd_mul, hdN, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro hg
      have hlt : ∀ k ∈ (Multiplicative.toAdd d.2 + aA).support, k < N + 3 := fun k hk ↦ by
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · exact (hD_lt d hd k hk1).trans (by omega)
        · exact haA_lt k hk2
      have heq : Multiplicative.toAdd (d⁻¹ * (a * b)).2 = (Multiplicative.toAdd d.2 + aA) + bA := by
        simp only [Prod.snd_mul, Prod.snd_inv, a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd,
          z2_neg_eq_self]
        abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three hlt).trans hle2) (by omega)
  · intro d₁ hd₁ d₂ hd₂
    have hd1N : Multiplicative.toAdd d₁.2 N = 0 := hD_zero d₁ hd₁ N (le_refl N)
    have hd2N : Multiplicative.toAdd d₂.2 N = 0 := hD_zero d₂ hd₂ N (le_refl N)
    have h12_lt : ∀ k ∈ (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2).support, k < N :=
      fun k hk ↦ by
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · exact hD_lt d₁ hd₁ k hk1
        · exact hD_lt d₂ hd₂ k hk2
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro heq
      have h0 := congrArg (fun p : S3Z2G ↦ Multiplicative.toAdd p.2 N) heq
      simp [a, b, aA, bA, z2e, toAdd_mul, hd1N, hd2N, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne] at h0
    · intro hg
      have heq : Multiplicative.toAdd (d₁⁻¹ * (a * d₂)).2 =
          (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2) + aA := by
        simp only [Prod.snd_mul, Prod.snd_inv, a, toAdd_mul, toAdd_inv, toAdd_ofAdd, z2_neg_eq_self]
        abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three h12_lt).trans hle2) (by omega)
    · intro hg
      have hlt3 : ∀ k ∈ (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2).support,
          k < N + 3 := fun k hk ↦ (h12_lt k hk).trans (by omega)
      have heq : Multiplicative.toAdd (d₁⁻¹ * (b * d₂)).2 =
          (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2) + bA := by
        simp only [Prod.snd_mul, Prod.snd_inv, b, toAdd_mul, toAdd_inv, toAdd_ofAdd, z2_neg_eq_self]
        abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three hlt3).trans hle2) (by omega)
    · intro hg
      have hlt3 : ∀ k ∈ (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2 + aA).support,
          k < N + 3 := fun k hk ↦ by
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · exact (h12_lt k hk1).trans (by omega)
        · exact haA_lt k hk2
      have heq : Multiplicative.toAdd ((a * d₁)⁻¹ * (b * d₂)).2 =
          (Multiplicative.toAdd d₁.2 + Multiplicative.toAdd d₂.2 + aA) + bA := by
        simp only [Prod.snd_mul, Prod.snd_inv, a, b, toAdd_mul, toAdd_inv, toAdd_ofAdd,
          z2_neg_eq_self]
        abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three hlt3).trans hle2) (by omega)

private def s3z2GraphData : RegularGraphData where
  G := S3Z2G
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstance
  instInf := inferInstance
  IsGen := s3z2IsGen
  one_not_gen := by
    rintro (⟨_, h2⟩ | ⟨ht, _⟩)
    · rcases h2 with ⟨n, hn⟩ | ⟨i, j, hij, hij'⟩
      · exact z2e_ne_zero n hn.symm
      · exact z2_pair_ne_zero (treeAdj_ne hij) hij'.symm
    · exact ht.1 rfl
  gen_inv := fun _ h ↦ s3z2IsGen_inv h
  gen_conj := s3z2IsGen_conj
  connected := fun P hP x y ↦ by
    have hz2 : ∀ (σ : S3) (v : Z2G), P (σ, v) ↔ P (σ, 1) := by
      intro σ v
      have hA : ∀ u : Z2A, P (σ, Multiplicative.ofAdd u) ↔ P (σ, 1) := by
        intro u
        induction u using Finsupp.induction with
        | zero => rfl
        | single_add n c w _ hc ih =>
          have hc1 : c = 1 := by fin_cases c; exacts [(hc rfl).elim, rfl]
          subst hc1
          have he : s3z2IsGen ((σ, Multiplicative.ofAdd w)⁻¹ *
              (σ, Multiplicative.ofAdd (Finsupp.single n 1 + w))) := by
            left; refine ⟨by simp, Or.inl ⟨n, ?_⟩⟩
            simp only [Prod.inv_mk, ofAdd_add, Prod.mk_mul_mk, inv_mul_cancel,
                inv_mul_cancel_comm_assoc, toAdd_ofAdd, z2e]
          exact (hP _ _ he).symm.trans ih
      simpa only [ofAdd_toAdd] using hA (Multiplicative.toAdd v)
    have hs3 : ∀ σ : S3, P (σ, 1) ↔ P (1, 1) := by
      intro σ
      obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
      induction l using List.reverseRecOn with
      | nil => rfl
      | append_singleton l τ ih =>
        rw [List.prod_append, List.prod_singleton]
        have he : s3z2IsGen ((l.prod, (1 : Z2G))⁻¹ * (l.prod * τ, 1)) := by
          right; exact ⟨by simpa using hl τ (by simp), Or.inl (by simp)⟩
        exact (hP _ _ he).symm.trans (ih fun a ha ↦ hl a (by simp [ha]))
    exact ((hz2 x.1 x.2).trans (hs3 x.1)).trans ((hz2 y.1 y.2).trans (hs3 y.1)).symm
  Reserved := {p : S3Z2G | p.1 ≠ 1 ∧ p.2 = 1}
  one_not_reserved := fun h ↦ h.1 rfl
  avoid_pair := s3z2_avoid_pair
  avoid_pt := fun D T ↦ by
    let N : ℕ := max (s3z2MaxCoord D) (s3z2MaxCoord T) + 1
    let wA : Z2A := z2e N + z2e (N + 1) + z2e (N + 2)
    let w : S3Z2G := (1, Multiplicative.ofAdd wA)
    have htN : ∀ t ∈ T, Multiplicative.toAdd (t * w).2 N = 1 := by
      intro t ht
      have ht0 : Multiplicative.toAdd t.2 N = 0 := by
        by_contra h
        have h1 : N ≤ s3z2MaxCoord T :=
          (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) ht)
        omega
      simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add,
          Pi.add_apply, ht0, Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero,
          not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, zero_add, w,
          wA]
    refine ⟨w, ?_, ?_, ?_⟩
    · intro t ht hm
      have hle : N ≤ s3z2MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [htN t ht]; decide))).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hm)
      omega
    · intro t ht hr
      have := htN t ht
      rw [hr.2] at this; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply, zero_ne_one] at this
    · intro t ht d hd hg
      have hlt : ∀ k ∈ (Multiplicative.toAdd d.2 + Multiplicative.toAdd t.2).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · have hle : k ≤ s3z2MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hd)
          omega
        · have hle : k ≤ s3z2MaxCoord T := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) ht)
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (t * w)).2 =
          (Multiplicative.toAdd d.2 + Multiplicative.toAdd t.2) + wA := by
        simp only [Prod.snd_mul, Prod.snd_inv, w, toAdd_mul, toAdd_inv, toAdd_ofAdd]
        rw [← sub_eq_neg_add, z2_sub_eq_add]; abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three hlt).trans hle2) (by omega)

  discont_step := s3z2_discont_step

  KillIdx := {α : S3 ≃ S3 // α 1 = 1 ∧ α ≠ Equiv.refl S3}
  instCountKill := inferInstance
  Kills := fun α f ↦ ∀ (σ : S3) (v : Z2G), f (σ, v) = (α.val σ, v)
  catch_all := fun f hE h1 hne ↦ by
    obtain ⟨α, hα1, hα⟩ := s3z2_aut_classify f hE h1
    have hαne : α ≠ Equiv.refl S3 := by
      intro heq; subst heq; apply hne
      exact Equiv.ext fun ⟨σ, v⟩ ↦ hα σ v
    exact ⟨⟨α, hα1, hαne⟩, hα⟩
  kill_step := fun α D T ↦ by
    have hne : ∃ σ₀ : S3, α.val σ₀ ≠ σ₀ := by
      by_contra! hall
      exact α.property.2 (Equiv.ext hall)
    obtain ⟨σ₀, hσ₀⟩ := hne
    let N : ℕ := max (s3z2MaxCoord D) (s3z2MaxCoord T) + 1
    let wA : Z2A := z2e N + z2e (N + 1) + z2e (N + 2)
    let w : S3Z2G := (σ₀, Multiplicative.ofAdd wA)
    have htN : ∀ t ∈ T, Multiplicative.toAdd (t * w).2 N = 1 := by
      intro t ht
      have ht0 : Multiplicative.toAdd t.2 N = 0 := by
        by_contra h
        have h1 : N ≤ s3z2MaxCoord T :=
          (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr h)).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) ht)
        omega
      simp only [z2e, ofAdd_add, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add,
          Pi.add_apply, ht0, Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero,
          not_false_eq_true, Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, zero_add, w,
          wA]
    refine ⟨w, {(α.val σ₀, Multiplicative.ofAdd wA)}, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hle : N ≤ s3z2MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [htN t ht]; decide))).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hm)
      omega
    · intro t ht hr
      have := htN t ht
      rw [hr.2] at this; simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply, zero_ne_one] at this
    · intro t ht d hd hg
      have hlt : ∀ k ∈ (Multiplicative.toAdd d.2 + Multiplicative.toAdd t.2).support, k < N := by
        intro k hk
        rcases Finset.mem_union.mp (Finsupp.support_add hk) with hk1 | hk2
        · have hle : k ≤ s3z2MaxCoord D := (Finset.le_sup (f := id) hk1).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hd)
          omega
        · have hle : k ≤ s3z2MaxCoord T := (Finset.le_sup (f := id) hk2).trans
            (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) ht)
          omega
      have heq : Multiplicative.toAdd (d⁻¹ * (t * w)).2 =
          (Multiplicative.toAdd d.2 + Multiplicative.toAdd t.2) + wA := by
        simp only [Prod.snd_mul, Prod.snd_inv, w, toAdd_mul, toAdd_inv, toAdd_ofAdd]
        rw [← sub_eq_neg_add, z2_sub_eq_add]; abel
      have hle2 := s3z2IsGen_support_le_two hg
      rw [heq] at hle2
      exact absurd ((z2_fresh_support_ge_three hlt).trans hle2) (by omega)
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hN : Multiplicative.toAdd (Multiplicative.ofAdd wA) N = 1 := by
        simp only [z2e, ofAdd_add, toAdd_mul, toAdd_ofAdd, Finsupp.coe_add, Pi.add_apply,
            Finsupp.single_eq_same, ne_eq, Nat.left_eq_add, one_ne_zero, not_false_eq_true,
            Finsupp.single_eq_of_ne, add_zero, OfNat.ofNat_ne_zero, wA]
      have hle : N ≤ s3z2MaxCoord D :=
        (Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr (by rw [hN]; decide))).trans
          (Finset.le_sup (f := fun p : S3Z2G ↦ (Multiplicative.toAdd p.2).support.sup id) hm)
      omega
    · intro v hv t _ hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have h1 : α.val σ₀ = t.1 * σ₀ := congrArg Prod.fst hvt
      have h2 : Multiplicative.ofAdd wA = t.2 * Multiplicative.ofAdd wA := congrArg Prod.snd hvt
      refine ⟨fun ht1 ↦ hσ₀ (by rw [h1, ht1, one_mul]), ?_⟩
      have h3 := congrArg (· * (Multiplicative.ofAdd wA)⁻¹) h2
      simpa only [mul_inv_cancel_right, mul_inv_cancel] using h3.symm
    · intro f hf
      rw [Finset.mem_singleton]
      exact hf σ₀ (Multiplicative.ofAdd wA)


/-- `TBE-OP-6186`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
nonabelian torsion non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (Equiv.Perm (Fin 3) × (ℕ →₀ ZMod 2), τ_thin)`. -/
public theorem tbe_op_6186 : HomeomorphismProfile00001010011100001101000 := by
  obtain ⟨P⟩ := s3z2GraphData.exists_paint
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  have hNotAb : ¬AbelianHomeomorphismGroup (VM × s3z2GraphData.G) := by
    intro hab
    obtain ⟨σ, τ₀, hne⟩ := s3_nonabelian
    have h := (vmProd_thin_abelian_iff hR).mp hab (σ, (1 : Z2G)) (τ₀, (1 : Z2G))
    exact hne (congrArg Prod.fst h)
  have hTor : TorsionHomeomorphismGroup (VM × s3z2GraphData.G) :=
    (vmProd_thin_torsion_iff hR).mpr fun ⟨σ, v⟩ ↦ ⟨6, by decide, Prod.ext (s3_order_div_6 σ) (by
      apply Multiplicative.toAdd.injective
      change 6 • Multiplicative.toAdd v = 0
      rw [show (6 : ℕ) = 2 * 3 by rfl, mul_nsmul, two_nsmul, z2_add_self, smul_zero])⟩
  exact ⟨VM × s3z2GraphData.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    hNotAb, hTor, hNotCOG, hNotCDH⟩

end InstS3Z2

/-! ### Part 8: Instantiation 4 — `Equiv.Perm (Fin 3) × ℤ` (`TBE-OP-6171`) -/

section InstS3Int

private abbrev S3IntG : Type := S3 × IntG

private instance : Countable S3IntG := inferInstance
private instance : Infinite S3IntG :=
  Infinite.of_injective (fun z : IntG ↦ ((1 : S3), z)) fun _ _ h ↦ congrArg Prod.snd h

private def s3IntIsGen (p : S3IntG) : Prop :=
  (p.1 = 1 ∧ (Multiplicative.toAdd p.2 = 1 ∨ Multiplicative.toAdd p.2 = -1)) ∨
  (isTransp p.1 ∧ (Multiplicative.toAdd p.2 = 0 ∨
    Multiplicative.toAdd p.2 = 1 ∨ Multiplicative.toAdd p.2 = -1))

private theorem s3IntIsGen_inv {p : S3IntG} (hp : s3IntIsGen p) : s3IntIsGen p⁻¹ := by
  rcases hp with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
  · left; exact ⟨by simp [h1], Or.inr (by simp [toAdd_inv, h2])⟩
  · left; exact ⟨by simp [h1], Or.inl (by simp [toAdd_inv, h2])⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inl (by simp [toAdd_inv, h2])⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inr (Or.inr (by simp [toAdd_inv, h2]))⟩
  · right
    have hinv : p.1⁻¹ = p.1 := inv_eq_of_mul_eq_one_right ht.2
    exact ⟨by simpa [hinv] using ht, Or.inr (Or.inl (by simp [toAdd_inv, h2]))⟩

private theorem s3IntIsGen_conj (p q : S3IntG) : s3IntIsGen (q⁻¹ * p * q) ↔ s3IntIsGen p := by
  have h2 : Multiplicative.toAdd (q⁻¹ * p * q).2 = Multiplicative.toAdd p.2 := by simp only [
      Prod.snd_mul, Prod.snd_inv, inv_mul_cancel_comm]
  have h1 : (q⁻¹ * p * q).1 = q.1⁻¹ * p.1 * q.1 := rfl
  simp only [s3IntIsGen, h1, h2, isTransp_conj]
  constructor <;> rintro (⟨he, hv⟩ | ⟨ht, hv⟩)
  · left; exact ⟨by
      have := congrArg (fun x ↦ q.1 * x * q.1⁻¹) he
      simpa only [mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one] using this, hv⟩
  · right; exact ⟨ht, hv⟩
  · left; exact ⟨by simp only [he, mul_one, inv_mul_cancel], hv⟩
  · right; exact ⟨ht, hv⟩

private theorem s3Int_cn_zstep (s : ℤ) (hs : s = 1 ∨ s = -1) :
    {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (1, Multiplicative.ofAdd s))} =
      (s3TranspSet.biUnion fun σ ↦
        {(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG) := by
  ext q
  simp only [s3TranspSet, Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_biUnion,
    Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · exfalso
      rcases hq2 with ⟨_, h2⟩ | ⟨ht2, _⟩
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        rcases hs with rfl | rfl <;> rcases hq1_2 with h | h <;> rcases h2 with h' | h' <;> omega
      · exact ht2.1 (by simp only [Prod.fst_mul, Prod.fst_inv, hq1_1, inv_one, mul_one])
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exfalso; exact ht.1 (by simpa only [Prod.fst_mul, Prod.fst_inv, hqinv, mul_one] using h1)
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        refine ⟨q.1, ht, ?_⟩
        rcases hs with rfl | rfl <;> rcases hq1_2 with h | h | h <;> rcases h2 with h' | h' | h'
        all_goals try omega
        · left; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · right; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · left; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
        · right; exact Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h))
  · rintro ⟨σ, hσ, rfl | rfl⟩
    · have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
      refine ⟨Or.inr ⟨hσ, Or.inl rfl⟩, Or.inr ⟨by simpa [hσinv] using hσ, ?_⟩⟩
      rcases hs with rfl | rfl
      · right; left; simp only [Prod.inv_mk, inv_one, Prod.mk_mul_mk, mul_one, one_mul, toAdd_ofAdd]
      · right; right; simp only [Prod.inv_mk, inv_one, Int.reduceNeg, ofAdd_neg, Prod.mk_mul_mk,
          mul_one, one_mul, toAdd_inv, toAdd_ofAdd]
    · have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
      refine ⟨Or.inr ⟨hσ, ?_⟩, Or.inr ⟨by simpa [hσinv] using hσ, Or.inl (by simp)⟩⟩
      rcases hs with rfl | rfl
      · right; left; simp only [toAdd_ofAdd]
      · right; right; simp only [Int.reduceNeg, ofAdd_neg, toAdd_inv, toAdd_ofAdd]

private theorem s3Int_cn_zstep_card (s : ℤ) (hs : s = 1 ∨ s = -1) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (1, Multiplicative.ofAdd s))}).ncard = 6 := by
  rw [s3Int_cn_zstep s hs, Set.ncard_coe_finset]
  have hdisj : (s3TranspSet : Set S3).PairwiseDisjoint
      (fun σ ↦ ({(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG)) := by
    intro σ₁ _ σ₂ _ hne
    rw [Function.onFun, Finset.disjoint_left]
    intro x hx1 hx2
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx1 hx2
    rcases hx1 with rfl | rfl <;> rcases hx2 with h | h <;> exact hne (congrArg Prod.fst h)
  rw [Finset.card_biUnion hdisj]
  have hpair : ∀ σ ∈ s3TranspSet,
      ({(σ, (1 : IntG)), (σ, Multiplicative.ofAdd s)} : Finset S3IntG).card = 2 := fun σ _ ↦ by
    apply Finset.card_pair
    intro h
    have h0 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) h
    simp only [toAdd_one, toAdd_ofAdd] at h0
    rcases hs with rfl | rfl <;> omega
  rw [Finset.sum_congr rfl hpair, Finset.sum_const, smul_eq_mul, card_s3TranspSet]

private theorem s3Int_cn_transp {σ : S3} (hσ : isTransp σ) :
    {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, 1))} =
      ({(1, Multiplicative.ofAdd 1), (1, Multiplicative.ofAdd (-1)),
        (σ, Multiplicative.ofAdd 1), (σ, Multiplicative.ofAdd (-1))} : Finset S3IntG) := by
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσ.2
  ext q
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hq1, hq2⟩
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, _⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · rcases hq1_2 with h | h
        · exact Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h)))
        · exact Or.inr (Or.inl (Prod.ext hq1_1 (Multiplicative.toAdd.injective (by simpa using h))))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_one, add_zero] at h2
        rcases h2 with h | h
        · exact Or.inr (Or.inr (Or.inr (Prod.ext hqeq
            (Multiplicative.toAdd.injective (by simp only [toAdd_ofAdd]; omega)))))
        · exact Or.inr (Or.inr (Or.inl (Prod.ext hqeq
            (Multiplicative.toAdd.injective (by simp only [toAdd_ofAdd]; omega)))))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨Or.inl ⟨rfl, Or.inl rfl⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inr (by simp))⟩⟩
    · exact ⟨Or.inl ⟨rfl, Or.inr rfl⟩, Or.inr ⟨by simpa using hσ, Or.inr (Or.inl (by simp))⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inl rfl)⟩,
        Or.inl ⟨by simp [hσinv, hσ.2], Or.inr (by simp)⟩⟩
    · exact ⟨Or.inr ⟨hσ, Or.inr (Or.inr rfl)⟩,
        Or.inl ⟨by simp [hσinv, hσ.2], Or.inl (by simp)⟩⟩

private theorem s3Int_cn_transp_card {σ : S3} (hσ : isTransp σ) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, 1))}).ncard = 4 := by
  rw [s3Int_cn_transp hσ, Set.ncard_coe_finset]
  have h1m : Multiplicative.ofAdd (1 : ℤ) ≠ (Multiplicative.ofAdd (1 : ℤ))⁻¹ := fun h ↦ by
    have h0 := congrArg Multiplicative.toAdd h; simp only [toAdd_ofAdd, toAdd_inv, Int.reduceNeg,
        reduceCtorEq] at h0
  rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair]
  · simp only [Int.reduceNeg, ofAdd_neg, ne_eq, Prod.mk.injEq, h1m, and_false, not_false_eq_true]
  · simp only [Int.reduceNeg, ofAdd_neg, Finset.mem_insert, Prod.mk.injEq, hσ.1.symm, false_and,
      Finset.mem_singleton, and_true, or_self, not_false_eq_true]
  · simp only [Int.reduceNeg, ofAdd_neg, Finset.mem_insert, Prod.mk.injEq, h1m, and_false,
      hσ.1.symm, and_true, Finset.mem_singleton, and_self, or_self, not_false_eq_true]

private theorem s3Int_cn_diag_le_two {σ : S3} (hσ : isTransp σ) {s : ℤ} (hs : s = 1 ∨ s = -1) :
    ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, Multiplicative.ofAdd s))}).ncard ≤ 2 := by
  have hsub : {q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * (σ, Multiplicative.ofAdd s))} ⊆
      ({(1, Multiplicative.ofAdd s), (σ, (1 : IntG))} : Finset S3IntG) := by
    intro q ⟨hq1, hq2⟩
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
    rcases hq1 with ⟨hq1_1, hq1_2⟩ | ⟨ht, hq1_2⟩
    · rcases hq2 with ⟨h1, _⟩ | ⟨_, h2⟩
      · exact (hσ.1 (by simpa [hq1_1] using h1)).elim
      · simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        left
        refine Prod.ext hq1_1 (Multiplicative.toAdd.injective (by
          simp only [toAdd_ofAdd]
          rcases hs with rfl | rfl <;> rcases hq1_2 with h | h <;>
            rcases h2 with h' | h' | h' <;> omega))
    · have hqinv : q.1⁻¹ = q.1 := inv_eq_of_mul_eq_one_right ht.2
      rcases hq2 with ⟨h1, h2⟩ | ⟨ht2, _⟩
      · have hqeq : q.1 = σ := by
          simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at h1
          calc q.1 = q.1 * (σ * σ) := by rw [hσ.2, mul_one]
            _ = (q.1 * σ) * σ := (mul_assoc _ _ _).symm
            _ = σ := by rw [h1, one_mul]
        simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        right
        refine Prod.ext hqeq (Multiplicative.toAdd.injective (by
          simp only [toAdd_one]
          rcases hs with rfl | rfl <;> rcases hq1_2 with h | h | h <;>
            rcases h2 with h' | h' <;> omega))
      · exfalso
        simp only [Prod.fst_mul, Prod.fst_inv, hqinv] at ht2
        exact isTransp_mul_not_transp ht hσ ht2
  calc
    _ ≤ ({(1, Multiplicative.ofAdd s), (σ, (1 : IntG))} : Finset S3IntG).card := by
      rw [← Set.ncard_coe_finset]
      exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
    _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)

private theorem s3Int_aut_preserves_types (g : S3IntG ≃ S3IntG)
    (hgE : ∀ x y : S3IntG, s3IntIsGen ((g x)⁻¹ * g y) ↔ s3IntIsGen (x⁻¹ * y))
    (hg1 : g 1 = 1) :
    (∀ s : ℤ, (s = 1 ∨ s = -1) →
      g (1, Multiplicative.ofAdd s) = (1, Multiplicative.ofAdd 1) ∨
      g (1, Multiplicative.ofAdd s) = (1, Multiplicative.ofAdd (-1))) ∧
    (∀ σ : S3, isTransp σ → ∃ τ : S3, isTransp τ ∧ g (σ, 1) = (τ, 1)) := by
  have hbij_gen : ∀ p : S3IntG,
      ({q : S3IntG | s3IntIsGen q ∧ s3IntIsGen (q⁻¹ * p)}).ncard =
      ({r : S3IntG | s3IntIsGen r ∧ s3IntIsGen (r⁻¹ * g p)}).ncard := fun p ↦ by
    apply Set.BijOn.ncard_eq
    refine ⟨fun q ⟨hq1, hq2⟩ ↦ ⟨by
      have := (hgE 1 q).mpr (by simpa using hq1); simpa [hg1] using this,
      (hgE q p).mpr hq2⟩, g.injective.injOn, fun r ⟨hr1, hr2⟩ ↦ ?_⟩
    refine ⟨g.symm r, ⟨?_, ?_⟩, g.apply_symm_apply r⟩
    · have := (hgE 1 (g.symm r)).mp (by simpa [hg1] using hr1); simpa using this
    · exact (hgE (g.symm r) p).mp (by simpa only [Equiv.apply_symm_apply] using hr2)
  constructor
  · intro s hs
    have hgen : s3IntIsGen (g (1, Multiplicative.ofAdd s)) := by
      have := (hgE 1 (1, Multiplicative.ofAdd s)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inl ⟨rfl, hs⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hcard := hbij_gen (1, Multiplicative.ofAdd s)
    rw [s3Int_cn_zstep_card s hs] at hcard
    rcases hgen with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
    · left; exact Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
    · right; exact Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) = ((g (1, Multiplicative.ofAdd s)).1, 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      rw [heq, s3Int_cn_transp_card ht] at hcard; omega
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) =
          ((g (1, Multiplicative.ofAdd s)).1, Multiplicative.ofAdd 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inl rfl)
      rw [heq] at hcard; omega
    · exfalso
      have heq : g (1, Multiplicative.ofAdd s) =
          ((g (1, Multiplicative.ofAdd s)).1, Multiplicative.ofAdd (-1)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inr rfl)
      rw [heq] at hcard; omega
  · intro σ hσ
    have hgen : s3IntIsGen (g (σ, 1)) := by
      have := (hgE 1 (σ, 1)).mpr (by
        simp only [inv_one, one_mul]; exact Or.inr ⟨hσ, Or.inl rfl⟩)
      simpa only [hg1, inv_one, one_mul] using this
    have hcard := hbij_gen (σ, 1)
    rw [s3Int_cn_transp_card hσ] at hcard
    rcases hgen with ⟨h1, h2 | h2⟩ | ⟨ht, h2 | h2 | h2⟩
    · exfalso
      have heq : g (σ, 1) = (1, Multiplicative.ofAdd 1) :=
        Prod.ext h1 (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      rw [heq, s3Int_cn_zstep_card 1 (Or.inl rfl)] at hcard; omega
    · exfalso
      have heq : g (σ, 1) = (1, Multiplicative.ofAdd (-1)) :=
        Prod.ext h1 (Multiplicative.toAdd.injective (by simpa using h2))
      rw [heq, s3Int_cn_zstep_card (-1) (Or.inr rfl)] at hcard; omega
    · exact ⟨(g (σ, 1)).1, ht, Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))⟩
    · exfalso
      have heq : g (σ, 1) = ((g (σ, 1)).1, Multiplicative.ofAdd 1) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inl rfl)
      rw [heq] at hcard; omega
    · exfalso
      have heq : g (σ, 1) = ((g (σ, 1)).1, Multiplicative.ofAdd (-1)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using h2))
      have hle := s3Int_cn_diag_le_two ht (Or.inr rfl)
      rw [heq] at hcard; omega

private theorem int_inj_step_linear (gZ : IntG → IntG) (hgZ_inj : Injective gZ)
    (hgZ0 : Multiplicative.toAdd (gZ 1) = 0)
    (hgZ_step : ∀ z : IntG, ∀ d : ℤ, (d = 1 ∨ d = -1) →
      Multiplicative.toAdd (gZ (z * Multiplicative.ofAdd d)) =
        Multiplicative.toAdd (gZ z) + 1 ∨
      Multiplicative.toAdd (gZ (z * Multiplicative.ofAdd d)) =
        Multiplicative.toAdd (gZ z) - 1) :
    ∃ s : ℤ, (s = 1 ∨ s = -1) ∧
      ∀ z : IntG, Multiplicative.toAdd (gZ z) = s * Multiplicative.toAdd z := by
  have hgZ1 : Multiplicative.toAdd (gZ (Multiplicative.ofAdd 1)) = 1 ∨
      Multiplicative.toAdd (gZ (Multiplicative.ofAdd 1)) = -1 := by
    have h := hgZ_step 1 1 (Or.inl rfl)
    rw [one_mul, hgZ0] at h
    rcases h with h | h <;> [left; right] <;> omega
  have hbranch : ∀ s : ℤ, (s = 1 ∨ s = -1) →
      Multiplicative.toAdd (gZ (Multiplicative.ofAdd 1)) = s →
      ∀ z : IntG, Multiplicative.toAdd (gZ z) = s * Multiplicative.toAdd z := by
    intro s hs h1s
    have hnat : ∀ n : ℕ, Multiplicative.toAdd (gZ (Multiplicative.ofAdd (n : ℤ))) = s * n := by
      intro n
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        match n with
        | 0 => simpa only [CharP.cast_eq_zero, ofAdd_zero, mul_zero, toAdd_eq_zero] using hgZ0
        | 1 => simpa only [Nat.cast_one, mul_one] using h1s
        | k + 2 =>
          have hk1 := ih (k + 1) (by omega)
          have hk0 := ih k (by omega)
          have hstep := hgZ_step (Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ)) 1 (Or.inl rfl)
          have hmul : Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ) * Multiplicative.ofAdd 1 =
              Multiplicative.ofAdd ((k + 2 : ℕ) : ℤ) :=
            Multiplicative.toAdd.injective (by simp; omega)
          rw [hmul, hk1] at hstep
          have hne : Multiplicative.toAdd (gZ (Multiplicative.ofAdd ((k + 2 : ℕ) : ℤ))) ≠
              s * k := by
            intro heq
            have h0 := congrArg Multiplicative.toAdd
              (hgZ_inj (Multiplicative.toAdd.injective (heq.trans hk0.symm)))
            simp only [toAdd_ofAdd] at h0; omega
          rcases hs with rfl | rfl <;> rcases hstep with h | h <;> push_cast at * <;> omega
    have hneg1 : Multiplicative.toAdd (gZ (Multiplicative.ofAdd (-1))) = -s := by
      have hstep := hgZ_step 1 (-1) (Or.inr rfl)
      rw [one_mul, hgZ0] at hstep
      have hne : Multiplicative.toAdd (gZ (Multiplicative.ofAdd (-1))) ≠ s := by
        intro heq
        have h0 := congrArg Multiplicative.toAdd
          (hgZ_inj (Multiplicative.toAdd.injective (heq.trans h1s.symm)))
        simp only [Int.reduceNeg, ofAdd_neg, toAdd_inv, toAdd_ofAdd, reduceCtorEq] at h0
      rcases hs with rfl | rfl <;> rcases hstep with h | h <;> omega
    have hneg : ∀ n : ℕ, Multiplicative.toAdd (gZ (Multiplicative.ofAdd (-(n : ℤ)))) =
        -(s * n) := by
      intro n
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        match n with
        | 0 => simpa only [CharP.cast_eq_zero, neg_zero, ofAdd_zero, mul_zero,
            toAdd_eq_zero] using hgZ0
        | 1 => simpa only [Nat.cast_one, Int.reduceNeg, ofAdd_neg, mul_one] using hneg1
        | k + 2 =>
          have hk1 := ih (k + 1) (by omega)
          have hk0 := ih k (by omega)
          have hstep := hgZ_step (Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ))) (-1) (Or.inr rfl)
          have hmul : Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ)) * Multiplicative.ofAdd (-1) =
              Multiplicative.ofAdd (-((k + 2 : ℕ) : ℤ)) :=
            Multiplicative.toAdd.injective (by simp; omega)
          rw [hmul, hk1] at hstep
          have hne : Multiplicative.toAdd (gZ (Multiplicative.ofAdd (-((k + 2 : ℕ) : ℤ)))) ≠
              -(s * k) := by
            intro heq
            have h0 := congrArg Multiplicative.toAdd
              (hgZ_inj (Multiplicative.toAdd.injective (heq.trans hk0.symm)))
            simp only [toAdd_ofAdd] at h0; omega
          rcases hs with rfl | rfl <;> rcases hstep with h | h <;> push_cast at * <;> omega
    intro z
    obtain ⟨m, hm | hm⟩ := Int.eq_nat_or_neg (Multiplicative.toAdd z)
    · have hz : z = Multiplicative.ofAdd (m : ℤ) := Multiplicative.toAdd.injective (by simp [hm])
      rw [hz]; simpa only [toAdd_ofAdd] using hnat m
    · have hz : z = Multiplicative.ofAdd (-(m : ℤ)) :=
        Multiplicative.toAdd.injective (by simp only [hm, ofAdd_neg, toAdd_inv, toAdd_ofAdd])
      rw [hz]; simpa only [ofAdd_neg, toAdd_inv, toAdd_ofAdd, mul_neg] using hneg m
  rcases hgZ1 with h | h
  · exact ⟨1, Or.inl rfl, hbranch 1 (Or.inl rfl) h⟩
  · exact ⟨-1, Or.inr rfl, hbranch (-1) (Or.inr rfl) h⟩

private theorem s3Int_aut_classify (f : S3IntG ≃ S3IntG)
    (hE : ∀ x y : S3IntG, s3IntIsGen ((f x)⁻¹ * f y) ↔ s3IntIsGen (x⁻¹ * y))
    (h1 : f 1 = 1) :
    ∃ (α : S3 ≃ S3) (s : Bool), α 1 = 1 ∧
      ∀ (σ : S3) (z : IntG), f (σ, z) = (α σ, if s then z else z⁻¹) := by
  have hshift_at : ∀ x : S3IntG,
      (∀ s : ℤ, (s = 1 ∨ s = -1) →
        f (x * (1, Multiplicative.ofAdd s)) = f x * (1, Multiplicative.ofAdd 1) ∨
        f (x * (1, Multiplicative.ofAdd s)) = f x * (1, Multiplicative.ofAdd (-1))) ∧
      (∀ σ : S3, isTransp σ → ∃ τ : S3, isTransp τ ∧ f (x * (σ, 1)) = f x * (τ, 1)) := by
    intro x
    let gx : S3IntG ≃ S3IntG := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hgx1 : gx 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, gx]
    have hgxE : ∀ u v : S3IntG, s3IntIsGen ((gx u)⁻¹ * gx v) ↔ s3IntIsGen (u⁻¹ * v) := by
      intro u v
      have h1' : (gx u)⁻¹ * gx v = (f (x * u))⁻¹ * f (x * v) := by
        simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, mul_assoc,
            mul_inv_cancel_left, gx]
      have h2' : (x * u)⁻¹ * (x * v) = u⁻¹ * v := by
        rw [mul_inv_rev, mul_assoc, ← mul_assoc _ x, inv_mul_cancel, one_mul]
      rw [h1', hE, h2']
    obtain ⟨hz, ht⟩ := s3Int_aut_preserves_types gx hgxE hgx1
    refine ⟨fun s hs ↦ ?_, fun σ hσ ↦ ?_⟩
    · rcases hz s hs with h | h
      · left; exact eq_mul_of_inv_mul_eq h
      · right; exact eq_mul_of_inv_mul_eq h
    · obtain ⟨τ, hτ, h⟩ := ht σ hσ
      exact ⟨τ, hτ, eq_mul_of_inv_mul_eq h⟩
  have hz_fiber : ∀ σ : S3, ∃ s : ℤ, (s = 1 ∨ s = -1) ∧
      ∀ z : IntG, f (σ, z) = f (σ, 1) * (1, Multiplicative.ofAdd (s * Multiplicative.toAdd z)) := by
    intro σ
    have h1_eq : ∀ z : IntG, (f (σ, z)).1 = (f (σ, 1)).1 := by
      have hstep : ∀ n : ℤ, (f (σ, Multiplicative.ofAdd n)).1 = (f (σ, 1)).1 := by
        have hpos : ∀ k : ℕ, (f (σ, Multiplicative.ofAdd (k : ℤ))).1 = (f (σ, 1)).1 := by
          intro k
          induction k with
          | zero => rfl
          | succ k ih =>
            have hmul : (σ, Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ)) =
                (σ, Multiplicative.ofAdd (k : ℤ)) * (1, Multiplicative.ofAdd 1) :=
              Prod.ext (mul_one σ).symm (Multiplicative.toAdd.injective (by simp))
            rw [hmul]
            rcases (hshift_at _).1 1 (Or.inl rfl) with h | h <;> rw [h] <;> simp [ih]
        have hneg : ∀ k : ℕ, (f (σ, Multiplicative.ofAdd (-(k : ℤ)))).1 = (f (σ, 1)).1 := by
          intro k
          induction k with
          | zero => rfl
          | succ k ih =>
            have hmul : (σ, Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ))) =
                (σ, Multiplicative.ofAdd (-(k : ℤ))) * (1, Multiplicative.ofAdd (-1)) :=
              Prod.ext (mul_one σ).symm (Multiplicative.toAdd.injective (by
                change -((k + 1 : ℕ) : ℤ) = -(k : ℤ) + (-1 : ℤ)
                push_cast; omega))
            rw [hmul]
            rcases (hshift_at _).1 (-1) (Or.inr rfl) with h | h <;>
              rw [h, Prod.fst_mul, mul_one, ih]
        intro n
        obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg n
        · exact hpos k
        · exact hneg k
      intro z
      simpa only [ofAdd_toAdd] using hstep (Multiplicative.toAdd z)
    let gZ : IntG → IntG := fun z ↦ (f (σ, 1)).2⁻¹ * (f (σ, z)).2
    have hgZ_inj : Injective gZ := fun z₁ z₂ h ↦ by
      have h2 : (f (σ, z₁)).2 = (f (σ, z₂)).2 := mul_left_cancel h
      have h1' : (f (σ, z₁)).1 = (f (σ, z₂)).1 := (h1_eq z₁).trans (h1_eq z₂).symm
      exact congrArg Prod.snd (f.injective (Prod.ext h1' h2))
    have hgZ_step : ∀ z : IntG, ∀ d : ℤ, (d = 1 ∨ d = -1) →
        Multiplicative.toAdd (gZ (z * Multiplicative.ofAdd d)) =
          Multiplicative.toAdd (gZ z) + 1 ∨
        Multiplicative.toAdd (gZ (z * Multiplicative.ofAdd d)) =
          Multiplicative.toAdd (gZ z) - 1 := fun z d hd ↦ by
      have hmul : (σ, z * Multiplicative.ofAdd d) = (σ, z) * (1, Multiplicative.ofAdd d) :=
        Prod.ext (mul_one σ).symm rfl
      have h := (hshift_at (σ, z)).1 d hd
      rw [← hmul] at h
      rcases h with h | h
      · left; have h2 := congrArg Prod.snd h
        simp only [gZ, h2, Prod.snd_mul, toAdd_mul, toAdd_inv, toAdd_ofAdd]; ring
      · right; have h2 := congrArg Prod.snd h
        simp only [gZ, h2, Prod.snd_mul, toAdd_mul, toAdd_inv, toAdd_ofAdd]; ring
    have hgZ0 : Multiplicative.toAdd (gZ 1) = 0 := by simp only [inv_mul_cancel, toAdd_one, gZ]
    obtain ⟨s, hs, hgs⟩ := int_inj_step_linear gZ hgZ_inj hgZ0 hgZ_step
    refine ⟨s, hs, fun z ↦ Prod.ext (by simp only [h1_eq z, Prod.fst_mul, mul_one]) ?_⟩
    have h2 : (f (σ, 1)).2⁻¹ * (f (σ, z)).2 = Multiplicative.ofAdd (s * Multiplicative.toAdd z) :=
      Multiplicative.toAdd.injective (by simpa [gZ] using hgs z)
    exact eq_mul_of_inv_mul_eq h2
  choose sOf hsOf_pm hsOf_eq using hz_fiber
  have hs3_pres : ∀ σ : S3, (f (σ, 1)).2 = 1 ∧ sOf σ = sOf 1 := by
    have hstep_t : ∀ (σ τ : S3), isTransp τ → (f (σ, 1)).2 = 1 ∧ sOf σ = sOf 1 →
        (f (σ * τ, 1)).2 = 1 ∧ sOf (σ * τ) = sOf 1 := by
      intro σ τ hτ ⟨hσ2, hσs⟩
      obtain ⟨ρ, hρ, hstep0⟩ := (hshift_at (σ, 1)).2 τ hτ
      have hmul0 : (σ, (1 : IntG)) * (τ, 1) = (σ * τ, 1) := Prod.ext rfl (mul_one 1)
      rw [hmul0] at hstep0
      have h2_eq : (f (σ * τ, 1)).2 = 1 := by rw [hstep0]; simp only [Prod.snd_mul, hσ2, mul_one]
      refine ⟨h2_eq, ?_⟩
      obtain ⟨ρ', _, hstep1⟩ := (hshift_at (σ, Multiplicative.ofAdd (1 : ℤ))).2 τ hτ
      have hmul1 : ((σ, Multiplicative.ofAdd (1 : ℤ)) : S3IntG) * (τ, 1) =
          (σ * τ, Multiplicative.ofAdd (1 : ℤ)) := Prod.ext rfl (mul_one _)
      rw [hmul1] at hstep1
      have hsnd := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) hstep1
      rw [hsOf_eq (σ * τ) (Multiplicative.ofAdd 1), hsOf_eq σ (Multiplicative.ofAdd 1)] at hsnd
      simp only [Prod.snd_mul, hσ2, h2_eq, one_mul, mul_one, toAdd_ofAdd] at hsnd
      rw [hsnd, hσs]
    have hbase : (f (1, 1)).2 = 1 ∧ sOf 1 = sOf 1 :=
      ⟨by change (f 1).2 = 1; rw [h1]; rfl, rfl⟩
    intro σ
    obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
    induction l using List.reverseRecOn with
    | nil => exact hbase
    | append_singleton l τ ih =>
      rw [List.prod_append, List.prod_singleton]
      exact hstep_t l.prod τ (hl τ (by simp)) (ih fun a ha ↦ hl a (by simp [ha]))
  let αFun : S3 → S3 := fun σ ↦ (f (σ, 1)).1
  have hα_inj : Injective αFun := fun σ₁ σ₂ h ↦ by
    have heq : f (σ₁, 1) = f (σ₂, 1) :=
      Prod.ext h ((hs3_pres σ₁).1.trans (hs3_pres σ₂).1.symm)
    exact congrArg Prod.fst (f.injective heq)
  let α : S3 ≃ S3 := Equiv.ofBijective αFun (Finite.injective_iff_bijective.mp hα_inj)
  refine ⟨α, decide (sOf 1 = 1), by change (f 1).1 = 1; rw [h1]; rfl, fun σ z ↦ ?_⟩
  rw [hsOf_eq σ z, (hs3_pres σ).2]
  refine Prod.ext (by simp only [Prod.fst_mul, mul_one, Equiv.ofBijective_apply, α, αFun]) ?_
  simp only [Prod.snd_mul, (hs3_pres σ).1, one_mul]
  rcases hsOf_pm 1 with hpos | hneg
  · rw [hpos]; simp only [decide_true, ↓reduceIte, one_mul, ofAdd_toAdd]
  · rw [hneg]
    have hne : ((-1 : ℤ) = 1) = False := by decide
    simp only [hne, decide_false, Bool.false_eq_true, ↓reduceIte]
    exact Multiplicative.toAdd.injective (by simp)

private theorem s3Int_avoid_pair (D : Finset S3IntG) (x y : S3IntG) :
    ∃ t : S3IntG, t * x ∉ D ∧ t * y ∉ D ∧
      t * x ∉ {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} ∧ t * y ∉ {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} ∧
      (∀ d ∈ D, ¬s3IntIsGen (d⁻¹ * (t * x))) ∧ (∀ d ∈ D, ¬s3IntIsGen (d⁻¹ * (t * y))) := by
  let B : ℤ := (((D.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) +
    (Multiplicative.toAdd x.2).natAbs +
    (Multiplicative.toAdd y.2).natAbs + 10
  let t : S3IntG := (1, Multiplicative.ofAdd B)
  refine ⟨t, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hm
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
    have h1 : Multiplicative.toAdd (t * x).2 = B + Multiplicative.toAdd x.2 := by
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, t]
    omega
  · intro hm
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
    have h1 : Multiplicative.toAdd (t * y).2 = B + Multiplicative.toAdd y.2 := by
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, t]
    omega
  · intro hr
    have h1 : Multiplicative.toAdd (t * x).2 = 0 := by rw [hr.2]; rfl
    simp only [t, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
  · intro hr
    have h1 : Multiplicative.toAdd (t * y).2 = 0 := by rw [hr.2]; rfl
    simp only [t, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
  · intro d hd hg
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
    rcases hg with ⟨_, h | h⟩ | ⟨_, h | h | h⟩ <;>
      simp only [t, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
  · intro d hd hg
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
    rcases hg with ⟨_, h | h⟩ | ⟨_, h | h | h⟩ <;>
      simp only [t, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega

private theorem s3Int_discont_step (D : Finset S3IntG) :
    ∃ a b : S3IntG,
      (∀ t : S3IntG, t * a = a * t) ∧ (∀ t : S3IntG, t * b = b * t) ∧
      a * b ∉ D ∧ a * b ∉ {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} ∧
      (∀ d ∈ D, a * d ∉ D ∧ b * d ∉ D ∧
        a * d ∉ {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} ∧ b * d ∉ {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1} ∧
        a * d ≠ a * b ∧ b * d ≠ a * b ∧ ¬s3IntIsGen (d⁻¹ * (a * b))) ∧
      (∀ d₁ ∈ D, ∀ d₂ ∈ D, a * d₁ ≠ b * d₂ ∧
        ¬s3IntIsGen (d₁⁻¹ * (a * d₂)) ∧ ¬s3IntIsGen (d₁⁻¹ * (b * d₂)) ∧
        ¬s3IntIsGen ((a * d₁)⁻¹ * (b * d₂))) := by
  let B : ℤ := 4 * (((D.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) + 20
  let a : S3IntG := (1, Multiplicative.ofAdd B)
  let b : S3IntG := (1, Multiplicative.ofAdd (10 * B))
  refine ⟨a, b, fun t ↦ Prod.ext (by simp [a]) (mul_comm t.2 _),
    fun t ↦ Prod.ext (by simp [b]) (mul_comm t.2 _), ?_, ?_, ?_, ?_⟩
  · intro hm
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
    have h1 : Multiplicative.toAdd (a * b).2 = 11 * B := by simp [a, b, toAdd_mul]; ring
    omega
  · intro hr
    have h1 : Multiplicative.toAdd (a * b).2 = 0 := by rw [hr.2]; rfl
    simp only [a, b, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
  · intro d hd
    have hle := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro hm
      have hle2 := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have h1 : Multiplicative.toAdd (a * d).2 = B + Multiplicative.toAdd d.2 := by
        simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, a]
      omega
    · intro hm
      have hle2 := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have h1 : Multiplicative.toAdd (b * d).2 = 10 * B + Multiplicative.toAdd d.2 := by
        simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, b]
      omega
    · intro hr
      have h1 : Multiplicative.toAdd (a * d).2 = 0 := by rw [hr.2]; rfl
      simp only [a, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
    · intro hr
      have h1 : Multiplicative.toAdd (b * d).2 = 0 := by rw [hr.2]; rfl
      simp only [b, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
    · intro heq
      have h0 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) heq
      simp only [a, b, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h0; omega
    · intro heq
      have h0 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) heq
      simp only [a, b, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h0; omega
    · rintro (⟨_, h | h⟩ | ⟨_, h | h | h⟩) <;>
        simp only [a, b, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;>
        omega
  · intro d₁ hd₁ d₂ hd₂
    have hle1 := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd₁
    have hle2 := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd₂
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro heq
      have h0 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) heq
      simp only [a, b, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h0; omega
    · rintro (⟨_, h | h⟩ | ⟨_, h | h | h⟩) <;>
        simp only [a, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · rintro (⟨_, h | h⟩ | ⟨_, h | h | h⟩) <;>
        simp only [b, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · rintro (⟨_, h | h⟩ | ⟨_, h | h | h⟩) <;>
        simp only [a, b, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;>
        omega

private def s3IntGraphData : RegularGraphData where
  G := S3IntG
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstance
  instInf := inferInstance
  IsGen := s3IntIsGen
  one_not_gen := by
    rintro (⟨_, h | h⟩ | ⟨ht, _⟩)
    · simp only [Prod.snd_one, toAdd_one, zero_ne_one] at h
    · simp only [Prod.snd_one, toAdd_one, Int.reduceNeg, zero_eq_neg, one_ne_zero] at h
    · exact ht.1 rfl
  gen_inv := fun _ h ↦ s3IntIsGen_inv h
  gen_conj := s3IntIsGen_conj
  connected := fun P hP x y ↦ by
    have hz : ∀ (σ : S3) (z : IntG), P (σ, z) ↔ P (σ, 1) := by
      intro σ z
      have hpos : ∀ k : ℕ, P (σ, Multiplicative.ofAdd (k : ℤ)) ↔ P (σ, 1) := by
        intro k
        induction k with
        | zero => rfl
        | succ k ih =>
          have he : s3IntIsGen ((σ, Multiplicative.ofAdd (k : ℤ))⁻¹ *
              (σ, Multiplicative.ofAdd ((k + 1 : ℕ) : ℤ))) :=
            Or.inl ⟨by simp, Or.inl (by simp)⟩
          exact (hP _ _ he).symm.trans ih
      have hneg : ∀ k : ℕ, P (σ, Multiplicative.ofAdd (-(k : ℤ))) ↔ P (σ, 1) := by
        intro k
        induction k with
        | zero => rfl
        | succ k ih =>
          have he : s3IntIsGen ((σ, Multiplicative.ofAdd (-(k : ℤ)))⁻¹ *
              (σ, Multiplicative.ofAdd (-((k + 1 : ℕ) : ℤ)))) :=
            Or.inl ⟨by simp, Or.inr (by simp)⟩
          exact (hP _ _ he).symm.trans ih
      obtain ⟨k, hk | hk⟩ := Int.eq_nat_or_neg (Multiplicative.toAdd z)
      · have hz' : z = Multiplicative.ofAdd (k : ℤ) := Multiplicative.toAdd.injective (by simp [hk])
        rw [hz']; exact hpos k
      · have hz' : z = Multiplicative.ofAdd (-(k : ℤ)) :=
          Multiplicative.toAdd.injective (by simp only [hk, ofAdd_neg, toAdd_inv, toAdd_ofAdd])
        rw [hz']; exact hneg k
    have hs3 : ∀ σ : S3, P (σ, 1) ↔ P (1, 1) := by
      intro σ
      obtain ⟨l, hl, rfl⟩ := s3_gen_by_transp σ
      induction l using List.reverseRecOn with
      | nil => rfl
      | append_singleton l τ ih =>
        rw [List.prod_append, List.prod_singleton]
        have he : s3IntIsGen ((l.prod, (1 : IntG))⁻¹ * (l.prod * τ, 1)) :=
          Or.inr ⟨by simpa using hl τ (by simp), Or.inl (by simp)⟩
        exact (hP _ _ he).symm.trans (ih fun a ha ↦ hl a (by simp [ha]))
    exact ((hz x.1 x.2).trans (hs3 x.1)).trans ((hz y.1 y.2).trans (hs3 y.1)).symm
  Reserved := {p : S3IntG | p.1 ≠ 1 ∧ p.2 = 1}
  one_not_reserved := fun h ↦ h.1 rfl
  avoid_pair := s3Int_avoid_pair
  avoid_pt := fun D T ↦ by
    let B : ℤ := (((D.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) +
      (((T.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) + 10
    let w : S3IntG := (1, Multiplicative.ofAdd B)
    refine ⟨w, ?_, ?_, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = Multiplicative.toAdd t.2 + B := by
        simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    · intro t ht hr
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = 0 := by rw [hr.2]; rfl
      simp only [w, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      rcases hg with ⟨_, h | h⟩ | ⟨_, h | h | h⟩ <;>
        simp only [w, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
  discont_step := s3Int_discont_step
  KillIdx := {p : (S3 ≃ S3) × Bool // p.1 1 = 1 ∧ (p.1 ≠ Equiv.refl S3 ∨ p.2 = false)}
  instCountKill := inferInstance
  Kills := fun k f ↦ ∀ (σ : S3) (z : IntG), f (σ, z) = (k.val.1 σ, if k.val.2 then z else z⁻¹)
  catch_all := fun f hE h1 hne ↦ by
    obtain ⟨α, s, hα1, hα⟩ := s3Int_aut_classify f hE h1
    have hor : α ≠ Equiv.refl S3 ∨ s = false := by
      by_contra hnot
      push Not at hnot
      obtain ⟨rfl, hs⟩ := hnot
      have hst : s = true := by cases s <;> simp_all
      apply hne
      exact Equiv.ext fun ⟨σ, z⟩ ↦ by simpa only [Equiv.refl_apply, hst, ↓reduceIte] using hα σ z
    exact ⟨⟨(α, s), hα1, hor⟩, hα⟩
  kill_step := fun k D T ↦ by
    let B : ℤ := (((D.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) +
      (((T.sup fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) : ℕ) : ℤ) + 10
    have hσ_ex : ∃ σ₀ : S3, k.val.2 = false ∨ k.val.1 σ₀ ≠ σ₀ := by
      rcases k.property.2 with hαne | hs
      · by_contra! hall
        exact hαne (Equiv.ext fun σ ↦ (hall σ).2)
      · exact ⟨1, Or.inl hs⟩
    obtain ⟨σ₀, hσ₀⟩ := hσ_ex
    let w : S3IntG := (σ₀, Multiplicative.ofAdd B)
    let v0 : S3IntG := (k.val.1 σ₀,
      if k.val.2 then Multiplicative.ofAdd B else (Multiplicative.ofAdd B)⁻¹)
    refine ⟨w, {v0}, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = Multiplicative.toAdd t.2 + B := by
        simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    · intro t ht hr
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 : Multiplicative.toAdd (t * w).2 = 0 := by rw [hr.2]; rfl
      simp only [w, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h1; omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hd
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      rcases hg with ⟨_, h | h⟩ | ⟨_, h | h | h⟩ <;>
        simp only [w, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hleD := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) hm
      have h1 : (Multiplicative.toAdd v0.2).natAbs = B.natAbs := by
        dsimp only [v0]; split_ifs <;> simp
      omega
    · intro v hv t ht hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have hleT := Finset.le_sup (f := fun p : S3IntG ↦ (Multiplicative.toAdd p.2).natAbs) ht
      have h1 := congrArg Prod.fst hvt
      have h2 := congrArg (fun p : S3IntG ↦ Multiplicative.toAdd p.2) hvt
      rcases hσ₀ with hfalse | hαne
      · exfalso
        simp only [v0, w, hfalse, Bool.false_eq_true, ↓reduceIte, Prod.snd_mul,
          toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
        omega
      · cases hs : k.val.2
        · exfalso
          simp only [v0, w, hs, Bool.false_eq_true, ↓reduceIte, Prod.snd_mul,
            toAdd_mul, toAdd_inv, toAdd_ofAdd] at h2
          omega
        · simp only [v0, w, hs, ↓reduceIte, Prod.snd_mul, toAdd_mul, toAdd_ofAdd] at h2
          have ht2 : t.2 = 1 := Multiplicative.toAdd.injective (by
            change Multiplicative.toAdd t.2 = 0; linarith)
          refine ⟨fun ht1 ↦ hαne (by simpa [v0, w, ht1] using h1), ht2⟩
    · intro f hf
      rw [Finset.mem_singleton]
      exact hf σ₀ (Multiplicative.ofAdd B)

/-- `TBE-OP-6171`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with uncountable
nonabelian nontorsion non-COG homeomorphism group and not CDH, via
`VanMill.Carrier × (Equiv.Perm (Fin 3) × ℤ, τ_thin)`. -/
public theorem tbe_op_6171 : HomeomorphismProfile00000010011100001101000 := by
  obtain ⟨P⟩ := s3IntGraphData.exists_paint
  obtain ⟨τ, hR, hUH, hNotCpt, hT2, hNotMetr, hNotCntH, hNotCOG, hNotCDH⟩ :=
    vmProd_thin_core_props P
  let _ := τ
  have hNotAb : ¬AbelianHomeomorphismGroup (VM × s3IntGraphData.G) := by
    intro hab
    obtain ⟨σ, τ₀, hne⟩ := s3_nonabelian
    have h := (vmProd_thin_abelian_iff hR).mp hab (σ, (1 : IntG)) (τ₀, (1 : IntG))
    exact hne (congrArg Prod.fst h)
  have hNotTor : ¬TorsionHomeomorphismGroup (VM × s3IntGraphData.G) := by
    intro htor
    obtain ⟨n, hn, heq⟩ := (vmProd_thin_torsion_iff hR).mp htor ((1 : S3), Multiplicative.ofAdd 1)
    have h0 := congrArg Multiplicative.toAdd
      (show (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 from congrArg Prod.snd heq)
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at h0
    omega
  exact ⟨VM × s3IntGraphData.G, inferInstance, hUH, hNotCpt, hT2, hNotMetr, hNotCntH,
    hNotAb, hNotTor, hNotCOG, hNotCDH⟩

end InstS3Int

end TopologyByExample.OpenProblems.Solutions.AgyHomeo2VanMillThin

end
end _Consolidated_001
