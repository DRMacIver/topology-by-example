/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SparseTwin011
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeoContactGroups.lean
section _Consolidated_001

/-!
# Homogeneous countable connected Hausdorff spaces via 3-hypergraph contact topologies

Given a countably infinite group `G` equipped with a bi-invariant connected irreflexive symmetric
3-hypergraph `Touch : G → G → G → Prop`, commuting avoidance, and an optional automorphism-killing
witness family, we inductively construct a coloring `c : G → Finset (Fin 4)` taking values in the
ten legal states that omit `{0, 2, 3}` and either are singletons `{0}, {2}, {3}` or contain the
neutral color `1`.

The finite left-shift topology `τ_c` has basic open neighborhoods
`basic x T = {y | ∀ t ∈ T, c (t * y) ⊆ c (t * x)}`.
We prove that:
1. `(G, τ_c)` is Hausdorff, connected, noncompact, nonmetrizable, and not CDH.
2. Three-way closure contact on pairwise distinct triples coincides with `Touch`.
3. Every homeomorphism is a left translation (`Homeo(G, τ_c) = G`), with a convergent sequence
   `a n → 1` isolating `id` in `compactOpenHomeoTopology` (`CompactOpenHomeoGroup`) while paired
   sequences `u D, v D → 1` with `u D * v D ∉ U` obstruct `AdmitsTopologicalGroupStructure`.
4. Refining `τ_c` via `ThinTopology` along a `G`-invariant countable family of free ultrafilters
   protecting the limits of `u D, v D` and the kill witnesses preserves three-way closure contact
   and makes every compact set finite, yielding `¬CompactOpenHomeoGroup` while keeping
   `Homeo(G, τ_thin) = G`.

Instantiating this engine on `ℤ`, `S₃ × ℤ`, `⨁ ℤ/2`, `⨁ ℤ/3`, and `⨁ S₃`, together with disjoint
sums and isolated-point extensions, resolves 26 open `HomeomorphismProfiles` problems (10 D4 +
16 D3).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

open TopologyByExample.Spaces TopologyByExample.OpenProblems.HomeomorphismProfiles

/-! ### Part 1: Bi-invariant 3-hypergraph contact engine -/

private theorem if_true_of {p : Prop} [Decidable p] {α : Type*} {a b : α} (h : p) :
    (if p then a else b) = a := by split_ifs; rfl

private theorem if_false_of {p : Prop} [Decidable p] {α : Type*} {a b : α} (h : ¬p) :
    (if p then a else b) = b := by split_ifs; rfl

private def Legal (A : Finset (Fin 4)) : Prop :=
  A.Nonempty ∧ ¬({0, 2, 3} ⊆ A) ∧ ((1 : Fin 4) ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3})

private def isSepSing (A : Finset (Fin 4)) : Prop :=
  A = {0} ∨ A = {2} ∨ A = {3}

private def pick1 (A : Finset (Fin 4)) : Finset (Fin 4) :=
  if A = {0} then {0}
  else if A = {2} then {2}
  else if A = {3} then {3}
  else {1}

private def meet3 (A B C : Finset (Fin 4)) : Finset (Fin 4) :=
  {1} ∪ (if A = {0} ∨ B = {0} ∨ C = {0} then {0} else ∅) ∪
        (if A = {2} ∨ B = {2} ∨ C = {2} then {2} else ∅) ∪
        (if A = {3} ∨ B = {3} ∨ C = {3} then {3} else ∅)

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

private theorem pick1_sing1 : pick1 {1} = {1} := by decide

private theorem zero_mem_pick1_iff (A : Finset (Fin 4)) : (0 : Fin 4) ∈ pick1 A ↔ A = {0} := by
  unfold pick1; split_ifs <;> simp_all

private theorem two_mem_pick1_iff (A : Finset (Fin 4)) : (2 : Fin 4) ∈ pick1 A ↔ A = {2} := by
  unfold pick1; split_ifs <;> simp_all

private theorem three_mem_pick1_iff (A : Finset (Fin 4)) : (3 : Fin 4) ∈ pick1 A ↔ A = {3} := by
  unfold pick1; split_ifs <;> simp_all

private theorem one_mem_meet3 (A B C : Finset (Fin 4)) : (1 : Fin 4) ∈ meet3 A B C := by
  simp [meet3]

private theorem not_isSepSing_meet3 (A B C : Finset (Fin 4)) : ¬isSepSing (meet3 A B C) := by
  have h1 := one_mem_meet3 A B C
  rintro (h | h | h) <;> rw [h] at h1 <;> simp at h1

private theorem zero_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (0 : Fin 4) ∈ meet3 A B C ↔ A = {0} ∨ B = {0} ∨ C = {0} := by
  unfold meet3; split_ifs <;> simp_all

private theorem two_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (2 : Fin 4) ∈ meet3 A B C ↔ A = {2} ∨ B = {2} ∨ C = {2} := by
  unfold meet3; split_ifs <;> simp_all

private theorem three_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (3 : Fin 4) ∈ meet3 A B C ↔ A = {3} ∨ B = {3} ∨ C = {3} := by
  unfold meet3; split_ifs <;> simp_all

private theorem meet3_legal {A B C : Finset (Fin 4)}
    (hno : ¬((A = {0} ∨ B = {0} ∨ C = {0}) ∧ (A = {2} ∨ B = {2} ∨ C = {2}) ∧
      (A = {3} ∨ B = {3} ∨ C = {3}))) : Legal (meet3 A B C) := by
  refine ⟨⟨1, one_mem_meet3 A B C⟩, fun hsub ↦ hno ?_, Or.inl (one_mem_meet3 A B C)⟩
  exact ⟨(zero_mem_meet3_iff A B C).mp (hsub (by decide)),
    (two_mem_meet3_iff A B C).mp (hsub (by decide)),
    (three_mem_meet3_iff A B C).mp (hsub (by decide))⟩

/-- Input data for the homogeneous 3-hypergraph contact topology engine. -/
private structure BiHyperData where
  G : Type
  instGroup : Group G
  instDecEq : DecidableEq G
  instCount : Countable G
  instInf : Infinite G
  Touch : G → G → G → Prop
  touch_ne : ∀ x y z, Touch x y z → x ≠ y ∧ x ≠ z ∧ y ≠ z
  touch_symm12 : ∀ x y z, Touch x y z → Touch y x z
  touch_symm23 : ∀ x y z, Touch x y z → Touch x z y
  touch_left : ∀ g x y z, Touch (g * x) (g * y) (g * z) ↔ Touch x y z
  touch_right : ∀ g x y z, Touch (x * g) (y * g) (z * g) ↔ Touch x y z
  connected : ∀ P : G → Prop,
    (∀ x y, (∃ z, Touch x y z) → (P x ↔ P y)) → ∀ x y, P x ↔ P y
  Reserved : Set G
  one_not_mem_reserved : (1 : G) ∉ Reserved
  avoid_comm : ∀ (D T : Finset G),
    ∃ w : G, (∀ t ∈ T, t * w = w * t) ∧
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬Touch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬Touch (t * w) d₁ d₂)
  KillIdx : Type
  instCountKill : Countable KillIdx
  Kills : KillIdx → (G ≃ G) → Prop
  catch_all : ∀ f : G ≃ G,
    (∀ x y z, Touch (f x) (f y) (f z) ↔ Touch x y z) →
    f 1 = 1 → f ≠ Equiv.refl G → ∃ i : KillIdx, Kills i f
  kill_step : ∀ (i : KillIdx) (D T : Finset G),
    ∃ (w : G) (C : Finset G),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬Touch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬Touch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ Reserved) ∧
      (∀ f : G ≃ G, Kills i f → f w ∈ C)

attribute [instance] BiHyperData.instGroup BiHyperData.instDecEq BiHyperData.instCount
  BiHyperData.instInf BiHyperData.instCountKill

namespace BiHyperData

variable {H : BiHyperData}

private theorem touch_perm (H : BiHyperData) {x y z : H.G} (h : H.Touch x y z) :
    H.Touch x y z ∧ H.Touch x z y ∧ H.Touch y x z ∧
    H.Touch y z x ∧ H.Touch z x y ∧ H.Touch z y x := by
  have h1 := H.touch_symm23 _ _ _ h
  have h2 := H.touch_symm12 _ _ _ h
  have h3 := H.touch_symm23 _ _ _ h2
  have h4 := H.touch_symm12 _ _ _ h1
  have h5 := H.touch_symm23 _ _ _ h4
  exact ⟨h, h1, h2, h3, h4, h5⟩

private def Compat (H : BiHyperData) (c : H.G → Finset (Fin 4)) : Prop :=
  ∀ p q r : H.G, H.Touch p q r →
    (0 : Fin 4) ∈ c p → (2 : Fin 4) ∈ c q → (3 : Fin 4) ∈ c r →
    ¬(isSepSing (c p) ∨ isSepSing (c q) ∨ isSepSing (c r))

private structure State (H : BiHyperData) where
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

private def initState (H : BiHyperData) : H.State :=
  { dom := {1}
    val := fun x ↦ if x = 1 then {0} else {1}
    one_mem := Finset.mem_singleton_self 1
    val_one := by simp only [↓reduceIte, Fin.isValue]
    val_outside := fun x hx ↦ by
      have hne : x ≠ 1 := by simpa using hx
      simp only [hne, ↓reduceIte, Fin.isValue]
    val_reserved := fun x hx ↦ by
      have hne : x ≠ 1 := fun h ↦ H.one_not_mem_reserved (h ▸ hx)
      simp only [hne, ↓reduceIte, Fin.isValue]
    legal := fun x ↦ by split_ifs; exacts [legal_sing0, legal_sing1]
    compat := fun p q r _ _ hq _ ↦ by
      change (2 : Fin 4) ∈ (if q = 1 then ({0} : Finset (Fin 4)) else {1}) at hq
      split_ifs at hq <;> simp at hq }

private theorem extend_isolated (H : BiHyperData) (st : H.State)
    (P : Finset H.G) (newVal : H.G → Finset (Fin 4))
    (hdisj : ∀ x ∈ P, x ∉ st.dom)
    (hres : ∀ x ∈ P, x ∉ H.Reserved)
    (hno21 : ∀ x ∈ P, ∀ y ∈ P, ∀ d ∈ st.dom, ¬H.Touch x y d)
    (hno12 : ∀ x ∈ P, ∀ d₁ ∈ st.dom, ∀ d₂ ∈ st.dom, ¬H.Touch x d₁ d₂)
    (hleg : ∀ x ∈ P, Legal (newVal x))
    (hcompP : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, H.Touch p q r →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q → (3 : Fin 4) ∈ newVal r →
      ¬(isSepSing (newVal p) ∨ isSepSing (newVal q) ∨ isSepSing (newVal r))) :
    ∃ st' : H.State, st.Extends st' ∧ st'.dom = st.dom ∪ P ∧ ∀ x ∈ P, st'.val x = newVal x := by
  classical
  let f : H.G → Finset (Fin 4) := fun x ↦ if x ∈ P then newVal x else st.val x
  have hf_outside : ∀ x, x ∉ st.dom ∪ P → f x = {1} := fun x hx ↦ by
    simp only [Finset.mem_union, not_or] at hx
    simp only [f, if_false_of hx.2]
    exact st.val_outside x hx.1
  have hmem_of_sep : ∀ x, ((0 : Fin 4) ∈ f x ∨ (2 : Fin 4) ∈ f x ∨ (3 : Fin 4) ∈ f x) →
      x ∈ st.dom ∨ x ∈ P := fun x hx ↦ by
    by_contra hnot
    rw [not_or] at hnot
    have heq : f x = {1} := hf_outside x (by simp [hnot.1, hnot.2])
    rw [heq] at hx
    rcases hx with h | h | h <;> simp at h
  refine ⟨
    { dom := st.dom ∪ P
      val := f
      one_mem := Finset.mem_union_left P st.one_mem
      val_one := by
        have h1P : (1 : H.G) ∉ P := fun h ↦ hdisj 1 h st.one_mem
        simp only [h1P, ↓reduceIte, st.val_one, Fin.isValue, f]
      val_outside := hf_outside
      val_reserved := fun x hx ↦ by
        have hxP : x ∉ P := fun h ↦ hres x h hx
        simp only [hxP, ↓reduceIte, st.val_reserved x hx, Fin.isValue, f]
      legal := fun x ↦ by
        dsimp only [f]
        split_ifs with hx
        · exact hleg x hx
        · exact st.legal x
      compat := fun p q r ht hp hq hr hsing ↦ ?_ },
    ⟨Finset.subset_union_left, fun x hx ↦ if_false_of fun hP ↦ hdisj x hP hx⟩,
    rfl,
    fun x hx ↦ if_true_of hx⟩
  have hpM := hmem_of_sep p (Or.inl hp)
  have hqM := hmem_of_sep q (Or.inr (Or.inl hq))
  have hrM := hmem_of_sep r (Or.inr (Or.inr hr))
  have htp := H.touch_perm ht
  rcases hpM with hpD | hpP <;> rcases hqM with hqD | hqP <;> rcases hrM with hrD | hrP
  · have hp' : p ∉ P := fun h ↦ hdisj p h hpD
    have hq' : q ∉ P := fun h ↦ hdisj q h hqD
    have hr' : r ∉ P := fun h ↦ hdisj r h hrD
    simp only [f, if_false_of hp', if_false_of hq', if_false_of hr'] at hp hq hr hsing
    exact st.compat p q r ht hp hq hr hsing
  · exact hno12 r hrP p hpD q hqD htp.2.2.2.2.1
  · exact hno12 q hqP p hpD r hrD htp.2.2.1
  · exact hno21 q hqP r hrP p hpD htp.2.2.2.1
  · exact hno12 p hpP q hqD r hrD ht
  · exact hno21 p hpP r hrP q hqD htp.2.1
  · exact hno21 p hpP q hqP r hrD ht
  · simp only [f, if_true_of hpP, if_true_of hqP, if_true_of hrP] at hp hq hr hsing
    exact hcompP p hpP q hqP r hrP ht hp hq hr hsing

private theorem step_ensure (H : BiHyperData) (st : H.State) (F : Finset H.G) :
    ∃ st' : H.State, st.Extends st' ∧ F ⊆ st'.dom ∧ ∀ x, st'.val x = st.val x := by
  classical
  refine ⟨
    { dom := st.dom ∪ F
      val := st.val
      one_mem := Finset.mem_union_left F st.one_mem
      val_one := st.val_one
      val_outside := fun x hx ↦ st.val_outside x fun h ↦ hx (Finset.mem_union_left F h)
      val_reserved := st.val_reserved
      legal := st.legal
      compat := st.compat },
    ⟨Finset.subset_union_left, fun _ _ ↦ rfl⟩,
    Finset.subset_union_right,
    fun _ ↦ rfl⟩

private theorem step_sep (H : BiHyperData) (st : H.State) {x y z : H.G}
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hno : ¬H.Touch x y z) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ t * z ∈ st'.dom ∧
      st'.val (t * x) = {0} ∧ st'.val (t * y) = {2} ∧ st'.val (t * z) = {3} := by
  classical
  let T : Finset H.G := {x, y, z}
  obtain ⟨w, hcomm, hdisj, hres, h21, h12⟩ := H.avoid_comm st.dom T
  have hwx : x * w = w * x := hcomm x (by simp [T])
  have hwy : y * w = w * y := hcomm y (by simp [T])
  have hwz : z * w = w * z := hcomm z (by simp [T])
  let P : Finset H.G := T.image (· * w)
  have hPeq : P = {w * x, w * y, w * z} := by
    ext u; simp [P, T, hwx, hwy, hwz]
  let newVal : H.G → Finset (Fin 4) := fun u ↦
    if u = w * x then {0} else if u = w * y then {2} else {3}
  have hne_xy : w * x ≠ w * y := fun h ↦ hxy (mul_left_cancel h)
  have hne_xz : w * x ≠ w * z := fun h ↦ hxz (mul_left_cancel h)
  have hne_yz : w * y ≠ w * z := fun h ↦ hyz (mul_left_cancel h)
  obtain ⟨st', hext, hdomP, hval⟩ := H.extend_isolated st P newVal
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t ht)
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hres t ht)
    (fun u hu v hv d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hv
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t ht d₁ hd₁ d₂ hd₂)
    (fun u _ ↦ by
      dsimp only [newVal]; split_ifs
      · exact legal_sing0
      · exact legal_sing2
      · exact legal_sing3)
    (fun p _ q _ r hr ht h0 h2 h3 _ ↦ by
      have hp' : p = w * x := by
        dsimp only [newVal] at h0; split_ifs at h0 <;> simp_all
      have hq' : q = w * y := by
        dsimp only [newVal] at h2; split_ifs at h2 <;> simp_all
      have hr' : r = w * z := by
        rw [hPeq] at hr
        simp only [Finset.mem_insert, Finset.mem_singleton] at hr
        dsimp only [newVal] at h3
        rcases hr with rfl | rfl | rfl
        · simp only [↓reduceIte, Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h3
        · simp only [hne_xy.symm, ↓reduceIte, Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h3
        · rfl
      subst hp'; subst hq'; subst hr'
      exact hno ((H.touch_left w x y z).mp ht))
  have hmx : w * x ∈ P := by rw [hPeq]; simp only [Finset.mem_insert, mul_right_inj,
      Finset.mem_singleton, true_or]
  have hmy : w * y ∈ P := by rw [hPeq]; simp only [Finset.mem_insert, mul_right_inj,
      Finset.mem_singleton, true_or, or_true]
  have hmz : w * z ∈ P := by rw [hPeq]; simp only [Finset.mem_insert, mul_right_inj,
      Finset.mem_singleton, or_true]
  have hsubP : P ⊆ st'.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st', w, hext, hsubP hmx, hsubP hmy, hsubP hmz, ?_, ?_, ?_⟩
  · simpa [newVal] using hval _ hmx
  · simpa [newVal, hne_xy.symm] using hval _ hmy
  · simpa [newVal, hne_xz.symm, hne_yz.symm] using hval _ hmz

private theorem step_t2 (H : BiHyperData) (st : H.State) {x y : H.G} (hxy : x ≠ y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧
      st'.val (t * x) = {0} ∧ st'.val (t * y) = {2} := by
  classical
  let T : Finset H.G := {x, y}
  obtain ⟨w, hcomm, hdisj, hres, h21, h12⟩ := H.avoid_comm st.dom T
  have hwx : x * w = w * x := hcomm x (by simp [T])
  have hwy : y * w = w * y := hcomm y (by simp [T])
  let P : Finset H.G := T.image (· * w)
  have hPeq : P = {w * x, w * y} := by ext u; simp [P, T, hwx, hwy]
  let newVal : H.G → Finset (Fin 4) := fun u ↦ if u = w * x then {0} else {2}
  have hne_xy : w * x ≠ w * y := fun h ↦ hxy (mul_left_cancel h)
  obtain ⟨st', hext, hdomP, hval⟩ := H.extend_isolated st P newVal
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t ht)
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hres t ht)
    (fun u hu v hv d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hv
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t ht d₁ hd₁ d₂ hd₂)
    (fun u _ ↦ by dsimp only [newVal]; split_ifs; exacts [legal_sing0, legal_sing2])
    (fun _ _ _ _ _ _ _ _ _ h3 _ ↦ by dsimp only [newVal] at h3; split_ifs at h3 <;> simp at h3)
  have hmx : w * x ∈ P := by rw [hPeq]; simp only [Finset.mem_insert, Finset.mem_singleton,
      mul_right_inj, true_or]
  have hmy : w * y ∈ P := by rw [hPeq]; simp only [Finset.mem_insert, mul_right_inj,
      Finset.mem_singleton, or_true]
  have hsubP : P ⊆ st'.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st', w, hext, hsubP hmx, hsubP hmy, ?_, ?_⟩
  · simpa [newVal] using hval _ hmx
  · simpa [newVal, hne_xy.symm] using hval _ hmy

private theorem step_meet (H : BiHyperData) (st : H.State) {x y v : H.G}
    (ht : H.Touch x y v) (T : Finset H.G) :
    ∃ (st' : H.State) (z : H.G), st.Extends st' ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ t * v ∈ st'.dom ∧ t * z ∈ st'.dom) ∧
      ∀ t ∈ T, st'.val (t * z) = meet3 (st'.val (t * x)) (st'.val (t * y)) (st'.val (t * v)) := by
  classical
  let pre : Finset H.G := T.image (· * x) ∪ T.image (· * y) ∪ T.image (· * v)
  obtain ⟨st0, hext0, hpre, _⟩ := H.step_ensure st pre
  obtain ⟨z, _, hdisj, hres, h21, h12⟩ := H.avoid_comm st0.dom T
  let P : Finset H.G := T.image (· * z)
  let newVal : H.G → Finset (Fin 4) := fun u ↦
    meet3 (st0.val (u * z⁻¹ * x)) (st0.val (u * z⁻¹ * y)) (st0.val (u * z⁻¹ * v))
  have hleg : ∀ u ∈ P, Legal (newVal u) := by
    intro u hu
    obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
    dsimp only [newVal]
    rw [mul_inv_cancel_right]
    apply meet3_legal
    rintro ⟨h0, h2, h3⟩
    have htt : H.Touch (t * x) (t * y) (t * v) := (H.touch_left t x y v).mpr ht
    have htp := H.touch_perm htt
    rcases h0 with h0 | h0 | h0 <;> rcases h2 with h2 | h2 | h2 <;> rcases h3 with h3 | h3 | h3
    all_goals try (rw [h0] at h2; exact absurd h2 (by decide))
    all_goals try (rw [h0] at h3; exact absurd h3 (by decide))
    all_goals try (rw [h2] at h3; exact absurd h3 (by decide))
    · exact st0.compat _ _ _ htp.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · exact st0.compat _ _ _ htp.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · exact st0.compat _ _ _ htp.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · exact st0.compat _ _ _ htp.2.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · exact st0.compat _ _ _ htp.2.2.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · exact st0.compat _ _ _ htp.2.2.2.2.2 (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htT)
    (fun u hu ↦ by obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu; exact hres t htT)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, htT, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t htT d₁ hd₁ d₂ hd₂)
    hleg
    (fun _ _ _ _ _ _ _ _ _ _ hsing ↦ by
      rcases hsing with h | h | h
      · exact not_isSepSing_meet3 _ _ _ h
      · exact not_isSepSing_meet3 _ _ _ h
      · exact not_isSepSing_meet3 _ _ _ h)
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, z, State.extends_trans hext0 hext1, fun t htT ↦ ?_, fun t htT ↦ ?_⟩
  · have hx0 : t * x ∈ st0.dom := hpre (Finset.mem_union_left _ (Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩)))
    have hy0 : t * y ∈ st0.dom := hpre (Finset.mem_union_left _ (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩)))
    have hv0 : t * v ∈ st0.dom := hpre (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    exact ⟨hext1.1 hx0, hext1.1 hy0, hext1.1 hv0, hsubP (Finset.mem_image.mpr ⟨t, htT, rfl⟩)⟩
  · have hx0 : t * x ∈ st0.dom := hpre (Finset.mem_union_left _ (Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩)))
    have hy0 : t * y ∈ st0.dom := hpre (Finset.mem_union_left _ (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩)))
    have hv0 : t * v ∈ st0.dom := hpre (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨t, htT, rfl⟩))
    rw [hext1.2 _ hx0, hext1.2 _ hy0, hext1.2 _ hv0]
    simpa [newVal] using hval (t * z) (Finset.mem_image.mpr ⟨t, htT, rfl⟩)

private def MatchDominates (c : H.G → Finset (Fin 4)) (z x : H.G) (T : Finset H.G) : Prop :=
  ∀ u ∈ T, (1 : Fin 4) ∈ c (u * z) ∧
    (c (u * x) = {0} → (0 : Fin 4) ∈ c (u * z)) ∧
    (c (u * x) = {2} → (2 : Fin 4) ∈ c (u * z)) ∧
    (c (u * x) = {3} → (3 : Fin 4) ∈ c (u * z))

private theorem step_close (H : BiHyperData) (st : H.State) (z x : H.G) (S T : Finset H.G)
    (hmatch : MatchDominates st.val z x T) :
    ∃ (st' : H.State) (w : H.G), st.Extends st' ∧
      (∀ u ∈ S ∪ T, u * w ∈ st'.dom) ∧
      (∀ s ∈ S, s * z ∈ st'.dom ∧ st'.val (s * w) ⊆ st'.val (s * z)) ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val (t * x)) := by
  classical
  let pre : Finset H.G := S.image (· * z) ∪ T.image (· * x)
  obtain ⟨st0, hext0, hpre, hval0⟩ := H.step_ensure st pre
  have hmatch0 : MatchDominates st0.val z x T := by simpa [MatchDominates, hval0] using hmatch
  let U : Finset H.G := S ∪ T
  obtain ⟨w, _, hdisj, hres, h21, h12⟩ := H.avoid_comm st0.dom U
  let P : Finset H.G := U.image (· * w)
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if v * w⁻¹ ∈ T then pick1 (st0.val (v * w⁻¹ * x)) else pick1 (st0.val (v * w⁻¹ * z))
  have hcompP : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, H.Touch p q r →
      (0 : Fin 4) ∈ newVal p → (2 : Fin 4) ∈ newVal q → (3 : Fin 4) ∈ newVal r →
      ¬(isSepSing (newVal p) ∨ isSepSing (newVal q) ∨ isSepSing (newVal r)) := by
    intro p hp q hq r hr ht h0 h2 h3 _
    obtain ⟨u₁, hu₁, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨u₂, hu₂, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨u₃, hu₃, rfl⟩ := Finset.mem_image.mp hr
    have htu : H.Touch u₁ u₂ u₃ := (H.touch_right w u₁ u₂ u₃).mp ht
    have htx : H.Touch (u₁ * x) (u₂ * x) (u₃ * x) := (H.touch_right x u₁ u₂ u₃).mpr htu
    have htz : H.Touch (u₁ * z) (u₂ * z) (u₃ * z) := (H.touch_right z u₁ u₂ u₃).mpr htu
    simp only [newVal, mul_inv_cancel_right] at h0 h2 h3
    by_cases h1T : u₁ ∈ T <;> by_cases h2T : u₂ ∈ T <;> by_cases h3T : u₃ ∈ T
    · rw [if_true_of h1T, zero_mem_pick1_iff] at h0
      rw [if_true_of h2T, two_mem_pick1_iff] at h2
      rw [if_true_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htx (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
    · rw [if_true_of h1T, zero_mem_pick1_iff] at h0
      rw [if_true_of h2T, two_mem_pick1_iff] at h2
      rw [if_false_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz ((hmatch0 u₁ h1T).2.1 h0) ((hmatch0 u₂ h2T).2.2.1 h2)
        (by simp [h3]) (Or.inr (Or.inr (Or.inr (Or.inr h3))))
    · rw [if_true_of h1T, zero_mem_pick1_iff] at h0
      rw [if_false_of h2T, two_mem_pick1_iff] at h2
      rw [if_true_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz ((hmatch0 u₁ h1T).2.1 h0) (by simp [h2])
        ((hmatch0 u₃ h3T).2.2.2 h3) (Or.inr (Or.inl (Or.inr (Or.inl h2))))
    · rw [if_true_of h1T, zero_mem_pick1_iff] at h0
      rw [if_false_of h2T, two_mem_pick1_iff] at h2
      rw [if_false_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz ((hmatch0 u₁ h1T).2.1 h0) (by simp [h2]) (by simp [h3])
        (Or.inr (Or.inl (Or.inr (Or.inl h2))))
    · rw [if_false_of h1T, zero_mem_pick1_iff] at h0
      rw [if_true_of h2T, two_mem_pick1_iff] at h2
      rw [if_true_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz (by simp [h0]) ((hmatch0 u₂ h2T).2.2.1 h2)
        ((hmatch0 u₃ h3T).2.2.2 h3) (Or.inl (Or.inl h0))
    · rw [if_false_of h1T, zero_mem_pick1_iff] at h0
      rw [if_true_of h2T, two_mem_pick1_iff] at h2
      rw [if_false_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz (by simp [h0]) ((hmatch0 u₂ h2T).2.2.1 h2) (by simp [h3])
        (Or.inl (Or.inl h0))
    · rw [if_false_of h1T, zero_mem_pick1_iff] at h0
      rw [if_false_of h2T, two_mem_pick1_iff] at h2
      rw [if_true_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz (by simp [h0]) (by simp [h2]) ((hmatch0 u₃ h3T).2.2.2 h3)
        (Or.inl (Or.inl h0))
    · rw [if_false_of h1T, zero_mem_pick1_iff] at h0
      rw [if_false_of h2T, two_mem_pick1_iff] at h2
      rw [if_false_of h3T, three_mem_pick1_iff] at h3
      exact st0.compat _ _ _ htz (by simp [h0]) (by simp [h2]) (by simp [h3])
        (Or.inl (Or.inl h0))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htU)
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hres t htU)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t htU d₁ hd₁ d₂ hd₂)
    (fun u _ ↦ by dsimp only [newVal]; split_ifs <;> exact pick1_legal _)
    hcompP
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, w, State.extends_trans hext0 hext1,
    fun u hu ↦ hsubP (Finset.mem_image.mpr ⟨u, hu, rfl⟩), fun s hs ↦ ?_, fun t ht ↦ ?_⟩
  · have hsz0 : s * z ∈ st0.dom :=
      hpre (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨s, hs, rfl⟩))
    refine ⟨hext1.1 hsz0, ?_⟩
    rw [hext1.2 _ hsz0]
    have hsw := hval (s * w) (Finset.mem_image.mpr ⟨s, Finset.mem_union_left _ hs, rfl⟩)
    simp only [newVal, mul_inv_cancel_right] at hsw
    rw [hsw]
    by_cases hsT : s ∈ T
    · rw [if_true_of hsT]
      unfold pick1
      split_ifs with h0 h2 h3
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.1 h0)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.1 h2)
      · exact Finset.singleton_subset_iff.mpr ((hmatch0 s hsT).2.2.2 h3)
      · exact Finset.singleton_subset_iff.mpr (hmatch0 s hsT).1
    · rw [if_false_of hsT]
      exact pick1_subset (st0.legal _)
  · have htx0 : t * x ∈ st0.dom :=
      hpre (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))
    refine ⟨hext1.1 htx0, ?_⟩
    rw [hext1.2 _ htx0]
    have htw := hval (t * w) (Finset.mem_image.mpr ⟨t, Finset.mem_union_right _ ht, rfl⟩)
    simp only [newVal, mul_inv_cancel_right, if_true_of ht] at htw
    rw [htw]
    exact pick1_subset (st0.legal _)

private theorem step_conv (H : BiHyperData) (st : H.State) (T : Finset H.G) {g : H.G}
    (hgT : g ∉ T) :
    ∃ (st' : H.State) (a : H.G), st.Extends st' ∧
      (∀ t ∈ T, t ∈ st'.dom ∧ t * a ∈ st'.dom ∧ st'.val (t * a) ⊆ st'.val t) ∧
      g * a ∈ st'.dom ∧ st'.val (g * a) = {1} := by
  classical
  obtain ⟨st0, hext0, hTdom, _⟩ := H.step_ensure st T
  let U : Finset H.G := insert g T
  obtain ⟨a, _, hdisj, hres, h21, h12⟩ := H.avoid_comm st0.dom U
  let P : Finset H.G := U.image (· * a)
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if v * a⁻¹ ∈ T then pick1 (st0.val (v * a⁻¹)) else {1}
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t htU)
    (fun u hu ↦ by obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu; exact hres t htU)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, htU, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t htU d₁ hd₁ d₂ hd₂)
    (fun u _ ↦ by dsimp only [newVal]; split_ifs; exacts [pick1_legal _, legal_sing1])
    (fun p hp q hq r hr ht h0 h2 h3 _ ↦ by
      obtain ⟨u₁, _, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨u₂, _, rfl⟩ := Finset.mem_image.mp hq
      obtain ⟨u₃, _, rfl⟩ := Finset.mem_image.mp hr
      simp only [newVal, mul_inv_cancel_right] at h0 h2 h3
      split_ifs at h0 with h1T
      · split_ifs at h2 with h2T
        · split_ifs at h3 with h3T
          · rw [zero_mem_pick1_iff] at h0
            rw [two_mem_pick1_iff] at h2
            rw [three_mem_pick1_iff] at h3
            exact st0.compat u₁ u₂ u₃ ((H.touch_right a u₁ u₂ u₃).mp ht)
              (by simp [h0]) (by simp [h2]) (by simp [h3]) (Or.inl (Or.inl h0))
          · simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h3
        · simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h2
      · simp at h0)
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  refine ⟨st1, a, State.extends_trans hext0 hext1, fun t ht ↦ ?_,
    hsubP (Finset.mem_image.mpr ⟨g, Finset.mem_insert_self g T, rfl⟩), ?_⟩
  · have ht0 : t ∈ st0.dom := hTdom ht
    refine ⟨hext1.1 ht0, hsubP (Finset.mem_image.mpr ⟨t, Finset.mem_insert_of_mem ht, rfl⟩), ?_⟩
    rw [hext1.2 _ ht0]
    have hta := hval (t * a) (Finset.mem_image.mpr ⟨t, Finset.mem_insert_of_mem ht, rfl⟩)
    simp only [newVal, mul_inv_cancel_right, if_true_of ht] at hta
    rw [hta]
    exact pick1_subset (st0.legal t)
  · have hga := hval (g * a) (Finset.mem_image.mpr ⟨g, Finset.mem_insert_self g T, rfl⟩)
    simpa [newVal, mul_inv_cancel_right, hgT] using hga

private theorem step_discont (H : BiHyperData) (st : H.State) (D : Finset H.G) :
    ∃ (st' : H.State) (a b : H.G), st.Extends st' ∧
      (∀ d ∈ D, d * a = a * d ∧ d * b = b * d) ∧
      (∀ d ∈ D, d ∈ st'.dom ∧ d * a ∈ st'.dom ∧ d * b ∈ st'.dom ∧
        st'.val (d * a) = st'.val d ∧ st'.val (d * b) = st'.val d) ∧
      a * b ∈ st'.dom ∧ st'.val (a * b) = {1} := by
  classical
  let D1 : Finset H.G := insert 1 D
  obtain ⟨st0, hext0, hDdom, _⟩ := H.step_ensure st D1
  obtain ⟨a, hcommA, hdisjA, hresA, h21A, h12A⟩ := H.avoid_comm st0.dom D1
  let PA : Finset H.G := D1.image (· * a)
  let newValA : H.G → Finset (Fin 4) := fun v ↦ st0.val (v * a⁻¹)
  obtain ⟨st1, hext1, hdomPA, hvalA⟩ := H.extend_isolated st0 PA newValA
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hdisjA t ht)
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hresA t ht)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21A t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu
      exact h12A t ht d₁ hd₁ d₂ hd₂)
    (fun _ _ ↦ st0.legal _)
    (fun p hp q hq r hr ht h0 h2 h3 hsing ↦ by
      obtain ⟨u₁, _, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨u₂, _, rfl⟩ := Finset.mem_image.mp hq
      obtain ⟨u₃, _, rfl⟩ := Finset.mem_image.mp hr
      simp only [newValA, mul_inv_cancel_right] at h0 h2 h3 hsing
      exact st0.compat u₁ u₂ u₃ ((H.touch_right a u₁ u₂ u₃).mp ht) h0 h2 h3 hsing)
  have hsubPA : PA ⊆ st1.dom := hdomPA.symm ▸ Finset.subset_union_right
  have haNotD1 : a ∉ D1 := fun h ↦ by
    have h1a : (1 : H.G) * a ∉ st0.dom := hdisjA 1 (Finset.mem_insert_self 1 D)
    rw [one_mul] at h1a
    exact h1a (hDdom h)
  let U : Finset H.G := insert a D1
  obtain ⟨b, hcommB, hdisjB, hresB, h21B, h12B⟩ := H.avoid_comm st1.dom U
  let PB : Finset H.G := U.image (· * b)
  let newValB : H.G → Finset (Fin 4) := fun v ↦
    if v * b⁻¹ ∈ D1 then st1.val (v * b⁻¹) else {1}
  obtain ⟨st2, hext2, hdomPB, hvalB⟩ := H.extend_isolated st1 PB newValB
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hdisjB t ht)
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hresB t ht)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21B t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu
      exact h12B t ht d₁ hd₁ d₂ hd₂)
    (fun _ _ ↦ by dsimp only [newValB]; split_ifs; exacts [st1.legal _, legal_sing1])
    (fun p hp q hq r hr ht h0 h2 h3 hsing ↦ by
      obtain ⟨u₁, _, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨u₂, _, rfl⟩ := Finset.mem_image.mp hq
      obtain ⟨u₃, _, rfl⟩ := Finset.mem_image.mp hr
      simp only [newValB, mul_inv_cancel_right] at h0 h2 h3 hsing
      split_ifs at h0 with h1D
      · split_ifs at h2 with h2D
        · split_ifs at h3 with h3D
          · simp only [if_true_of h1D, if_true_of h2D, if_true_of h3D] at hsing
            exact st1.compat u₁ u₂ u₃ ((H.touch_right b u₁ u₂ u₃).mp ht) h0 h2 h3 hsing
          · simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h3
        · simp only [Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at h2
      · simp at h0)
  have hsubPB : PB ⊆ st2.dom := hdomPB.symm ▸ Finset.subset_union_right
  refine ⟨st2, a, b, State.extends_trans hext0 (State.extends_trans hext1 hext2),
    fun d hd ↦ ⟨hcommA d (Finset.mem_insert_of_mem hd),
      hcommB d (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hd))⟩,
    fun d hd ↦ ?_,
    hsubPB (Finset.mem_image.mpr ⟨a, Finset.mem_insert_self a D1, rfl⟩), ?_⟩
  · have hd1 : d ∈ D1 := Finset.mem_insert_of_mem hd
    have hd0 : d ∈ st0.dom := hDdom hd1
    have hda1 : d * a ∈ st1.dom := hsubPA (Finset.mem_image.mpr ⟨d, hd1, rfl⟩)
    have hdb2 : d * b ∈ st2.dom :=
      hsubPB (Finset.mem_image.mpr ⟨d, Finset.mem_insert_of_mem hd1, rfl⟩)
    refine ⟨hext2.1 (hext1.1 hd0), hext2.1 hda1, hdb2, ?_, ?_⟩
    · rw [hext2.2 _ hda1, hext2.2 _ (hext1.1 hd0), hext1.2 _ hd0]
      simpa [newValA] using hvalA (d * a) (Finset.mem_image.mpr ⟨d, hd1, rfl⟩)
    · rw [hext2.2 _ (hext1.1 hd0)]
      have hb := hvalB (d * b) (Finset.mem_image.mpr ⟨d, Finset.mem_insert_of_mem hd1, rfl⟩)
      simpa [newValB, mul_inv_cancel_right, hd1] using hb
  · have hab := hvalB (a * b) (Finset.mem_image.mpr ⟨a, Finset.mem_insert_self a D1, rfl⟩)
    simpa [newValB, mul_inv_cancel_right, haNotD1] using hab

private theorem step_kill (H : BiHyperData) (st : H.State) (i : H.KillIdx) (T : Finset H.G) :
    ∃ (st' : H.State) (w : H.G) (C : Finset H.G), st.Extends st' ∧
      (∀ t ∈ T, t ∈ st'.dom ∧ t * w ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val t) ∧
      (∀ v ∈ C, v ∈ st'.dom ∧ st'.val v = {1}) ∧
      (∀ f : H.G ≃ H.G, H.Kills i f → f w ∈ C) := by
  classical
  obtain ⟨st0, hext0, hTdom, _⟩ := H.step_ensure st T
  obtain ⟨w, C, hdisj, hres, h21, h12, hCdisj, hCres, hCcatch⟩ := H.kill_step i st0.dom T
  let P : Finset H.G := T.image (· * w)
  let newVal : H.G → Finset (Fin 4) := fun v ↦ pick1 (st0.val (v * w⁻¹))
  obtain ⟨st1, hext1, hdomP, hval⟩ := H.extend_isolated st0 P newVal
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hdisj t ht)
    (fun u hu ↦ by obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu; exact hres t ht)
    (fun u hu u' hu' d hd ↦ by
      obtain ⟨t₁, ht₁, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨t₂, ht₂, rfl⟩ := Finset.mem_image.mp hu'
      exact h21 t₁ ht₁ t₂ ht₂ d hd)
    (fun u hu d₁ hd₁ d₂ hd₂ ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hu
      exact h12 t ht d₁ hd₁ d₂ hd₂)
    (fun _ _ ↦ pick1_legal _)
    (fun p hp q hq r hr ht h0 h2 h3 _ ↦ by
      obtain ⟨u₁, _, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨u₂, _, rfl⟩ := Finset.mem_image.mp hq
      obtain ⟨u₃, _, rfl⟩ := Finset.mem_image.mp hr
      simp only [newVal, mul_inv_cancel_right, zero_mem_pick1_iff, two_mem_pick1_iff,
        three_mem_pick1_iff] at h0 h2 h3
      exact st0.compat u₁ u₂ u₃ ((H.touch_right w u₁ u₂ u₃).mp ht)
        (by simp [h0]) (by simp [h2]) (by simp [h3]) (Or.inl (Or.inl h0)))
  have hsubP : P ⊆ st1.dom := hdomP.symm ▸ Finset.subset_union_right
  obtain ⟨st2, hext2, hCdom, hval2⟩ := H.step_ensure st1 C
  refine ⟨st2, w, C, State.extends_trans hext0 (State.extends_trans hext1 hext2),
    fun t ht ↦ ?_, fun v hv ↦ ?_, hCcatch⟩
  · have ht0 : t ∈ st0.dom := hTdom ht
    have htw1 : t * w ∈ st1.dom := hsubP (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    refine ⟨hext2.1 (hext1.1 ht0), hext2.1 htw1, ?_⟩
    rw [hval2, hval2, hext1.2 _ ht0]
    have htw := hval (t * w) (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
    simp only [newVal, mul_inv_cancel_right] at htw
    rw [htw]
    exact pick1_subset (st0.legal t)
  · refine ⟨hCdom hv, ?_⟩
    rw [hval2]
    by_cases hvP : v ∈ P
    · obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hvP
      have htRes : t ∈ H.Reserved := hCres (t * w) hv t ht rfl
      have htv := hval (t * w) hvP
      simp only [newVal, mul_inv_cancel_right, st0.val_reserved t htRes, pick1_sing1] at htv
      exact htv
    · exact st1.val_outside v (by rw [hdomP, Finset.mem_union]; push Not; exact ⟨hCdisj v hv, hvP⟩)

/-- Full coloring produced by the inductive construction on `H.G`. -/
private structure Paint (H : BiHyperData) where
  c : H.G → Finset (Fin 4)
  legal : ∀ x, Legal (c x)
  val_one : c 1 = {0}
  sep : ∀ x y z : H.G, x ≠ y → x ≠ z → y ≠ z → ¬H.Touch x y z →
    ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} ∧ c (t * z) = {3}
  t2 : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2}
  meet : ∀ x y v : H.G, H.Touch x y v → ∀ T : Finset H.G,
    ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet3 (c (t * x)) (c (t * y)) (c (t * v))
  close : ∀ z x : H.G, ∀ S T : Finset H.G, MatchDominates c z x T →
    ∃ w : H.G, (∀ s ∈ S, c (s * w) ⊆ c (s * z)) ∧ (∀ t ∈ T, c (t * w) ⊆ c (t * x))
  enumG : ℕ ≃ H.G
  enumG_zero : enumG 0 = 1
  convSeq : ℕ → H.G
  conv_sub : ∀ n : ℕ, ∀ t ∈ (Finset.range (n + 1)).image enumG, c (t * convSeq n) ⊆ c t
  conv_escape : ∀ n : ℕ, c (enumG (n + 1) * convSeq n) = {1}
  disA : Finset H.G → H.G
  disB : Finset H.G → H.G
  dis_comm : ∀ D : Finset H.G, ∀ d ∈ D, d * disA D = disA D * d ∧ d * disB D = disB D * d
  dis_eq : ∀ D : Finset H.G, ∀ d ∈ D, c (d * disA D) = c d ∧ c (d * disB D) = c d
  dis_prod : ∀ D : Finset H.G, c (disA D * disB D) = {1}
  killW : H.KillIdx → Finset H.G → H.G
  kill_sub : ∀ i : H.KillIdx, ∀ T : Finset H.G, ∀ t ∈ T, c (t * killW i T) ⊆ c t
  kill_hit : ∀ i : H.KillIdx, ∀ T : Finset H.G, ∀ f : H.G ≃ H.G,
    H.Kills i f → c (f (killW i T)) = {1}

private inductive Task (H : BiHyperData) : Type
  | ensure : H.G → Task H
  | sep : H.G → H.G → H.G → Task H
  | t2 : H.G → H.G → Task H
  | meet : H.G → H.G → H.G → Finset H.G → Task H
  | close : H.G → H.G → Finset H.G → Finset H.G → Task H
  | conv : ℕ → Task H
  | discont : Finset H.G → Task H
  | kill : H.KillIdx → Finset H.G → Task H

private theorem task_countable (H : BiHyperData) : Countable (Task H) := by
  let f : Task H →
      H.G ⊕ (H.G × H.G × H.G) ⊕ (H.G × H.G) ⊕ (H.G × H.G × H.G × Finset H.G) ⊕
      (H.G × H.G × Finset H.G × Finset H.G) ⊕ ℕ ⊕ Finset H.G ⊕ (H.KillIdx × Finset H.G)
    | .ensure x => Sum.inl x
    | .sep x y z => Sum.inr (Sum.inl (x, y, z))
    | .t2 x y => Sum.inr (Sum.inr (Sum.inl (x, y)))
    | .meet x y v T => Sum.inr (Sum.inr (Sum.inr (Sum.inl (x, y, v, T))))
    | .close z x S T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl (z, x, S, T)))))
    | .conv n => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl n)))))
    | .discont D => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl D))))))
    | .kill i T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (i, T)))))))
  have hinj : Injective f := by
    intro a b hab
    cases a <;> cases b <;> simp [f] at hab <;> simp_all
  exact Function.Injective.countable hinj

private theorem exists_enumG_zero (H : BiHyperData) :
    ∃ e : ℕ ≃ H.G, e 0 = 1 := by
  classical
  obtain ⟨e0⟩ := nonempty_equiv_of_countable (α := ℕ) (β := H.G)
  let k := e0.symm 1
  refine ⟨(Equiv.swap 0 k).trans e0, ?_⟩
  simp only [Equiv.trans_apply, Equiv.swap_apply_left, Equiv.apply_symm_apply, k]

open scoped Classical in
private def paintAdvance (H : BiHyperData) (enumG : ℕ ≃ H.G) (st : H.State) (tk : Task H) :
    {st' : H.State // st.Extends st'} :=
  match tk with
  | .ensure x =>
    let h := H.step_ensure st {x}
    ⟨h.choose, h.choose_spec.1⟩
  | .sep x y z =>
    if h : x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ ¬H.Touch x y z then
      let ex := H.step_sep st h.1 h.2.1 h.2.2.1 h.2.2.2
      ⟨ex.choose, ex.choose_spec.choose_spec.1⟩
    else ⟨st, st.extends_refl⟩
  | .t2 x y =>
    if h : x ≠ y then
      let ex := H.step_t2 st h
      ⟨ex.choose, ex.choose_spec.choose_spec.1⟩
    else ⟨st, st.extends_refl⟩
  | .meet x y v T =>
    if h : H.Touch x y v then
      let ex := H.step_meet st h T
      ⟨ex.choose, ex.choose_spec.choose_spec.1⟩
    else ⟨st, st.extends_refl⟩
  | .close z x S T =>
    if h : MatchDominates st.val z x T then
      let ex := H.step_close st z x S T h
      ⟨ex.choose, ex.choose_spec.choose_spec.1⟩
    else ⟨st, st.extends_refl⟩
  | .conv n =>
    let T : Finset H.G := (Finset.range (n + 1)).image enumG
    have hnot : enumG (n + 1) ∉ T := by
      intro hm
      obtain ⟨k, hk, heq⟩ := Finset.mem_image.mp hm
      have := enumG.injective heq
      have := Finset.mem_range.mp hk
      omega
    let ex := H.step_conv st T hnot
    ⟨ex.choose, ex.choose_spec.choose_spec.1⟩
  | .discont D =>
    let ex := H.step_discont st D
    ⟨ex.choose, ex.choose_spec.choose_spec.choose_spec.1⟩
  | .kill i T =>
    let ex := H.step_kill st i T
    ⟨ex.choose, ex.choose_spec.choose_spec.choose_spec.1⟩

private theorem exists_paint (H : BiHyperData) : Nonempty (H.Paint) := by
  classical
  obtain ⟨enumG, henum0⟩ := H.exists_enumG_zero
  have : Countable (Task H) := H.task_countable
  have : Nonempty (Task H) := ⟨.conv 0⟩
  have : Infinite (Task H × ℕ) := inferInstance
  obtain ⟨sched⟩ := nonempty_equiv_of_countable (α := ℕ) (β := Task H × ℕ)
  let advance := H.paintAdvance enumG
  let seq : ℕ → H.State := Nat.rec H.initState fun n st ↦ (advance st (sched n).1).val
  have hstep : ∀ n : ℕ, (seq n).Extends (seq (n + 1)) := fun n ↦
    (advance (seq n) (sched n).1).property
  have hmono : ∀ {m n : ℕ}, m ≤ n → (seq m).Extends (seq n) := by
    intro m n hmn
    induction hmn with
    | refl => exact (seq m).extends_refl
    | @step k _ ih => exact State.extends_trans ih (hstep k)
  have hcover : ∀ x : H.G, ∃ n : ℕ, x ∈ (seq n).dom := by
    intro x
    let n := sched.symm (.ensure x, 0)
    have hsn : (sched n).1 = .ensure x := by simp only [Equiv.apply_symm_apply, n]
    refine ⟨n + 1, ?_⟩
    change x ∈ (advance (seq n) (sched n).1).val.dom
    rw [hsn]
    dsimp only [advance, BiHyperData.paintAdvance]
    exact (H.step_ensure (seq n) {x}).choose_spec.2.1 (Finset.mem_singleton_self x)
  let c : H.G → Finset (Fin 4) := fun x ↦ (seq (hcover x).choose).val x
  have hc_eq : ∀ {n : ℕ} {x : H.G}, x ∈ (seq n).dom → c x = (seq n).val x := by
    intro n x hx
    dsimp only [c]
    let m := (hcover x).choose
    have hm : x ∈ (seq m).dom := (hcover x).choose_spec
    rcases le_total m n with hmn | hnm
    · exact ((hmono hmn).2 x hm).symm
    · exact (hmono hnm).2 x hx
  have hlegal : ∀ x, Legal (c x) := fun x ↦ (seq (hcover x).choose).legal x
  have hval_one : c 1 = {0} := by
    rw [hc_eq (n := 0) (seq 0).one_mem]
    exact (seq 0).val_one
  have hc_st : ∀ (m : ℕ) {st : H.State}, seq m = st → ∀ x ∈ st.dom, c x = st.val x := by
    intro m st hst x hx
    subst hst
    exact hc_eq hx
  have hsep : ∀ x y z : H.G, x ≠ y → x ≠ z → y ≠ z → ¬H.Touch x y z →
      ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} ∧ c (t * z) = {3} := by
    intro x y z hxy hxz hyz hno
    let n := sched.symm (.sep x y z, 0)
    have hsn : (sched n).1 = .sep x y z := by simp only [Equiv.apply_symm_apply, n]
    have hcond : x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ ¬H.Touch x y z := ⟨hxy, hxz, hyz, hno⟩
    let ex := H.step_sep (seq n) hxy hxz hyz hno
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; dsimp only [advance, BiHyperData.paintAdvance]; split_ifs; rfl
    obtain ⟨hx, hy, hz, h0, h2, h3⟩ := ex.choose_spec.choose_spec.2
    exact ⟨ex.choose_spec.choose, (hc_st (n + 1) hseq1 _ hx).trans h0,
      (hc_st (n + 1) hseq1 _ hy).trans h2, (hc_st (n + 1) hseq1 _ hz).trans h3⟩
  have ht2 : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} := by
    intro x y hxy
    let n := sched.symm (.t2 x y, 0)
    have hsn : (sched n).1 = .t2 x y := by simp only [Equiv.apply_symm_apply, n]
    let ex := H.step_t2 (seq n) hxy
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; dsimp only [advance, BiHyperData.paintAdvance]; split_ifs; rfl
    obtain ⟨hx, hy, h0, h2⟩ := ex.choose_spec.choose_spec.2
    exact ⟨ex.choose_spec.choose, (hc_st (n + 1) hseq1 _ hx).trans h0,
      (hc_st (n + 1) hseq1 _ hy).trans h2⟩
  have hmeet : ∀ x y v : H.G, H.Touch x y v → ∀ T : Finset H.G,
      ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet3 (c (t * x)) (c (t * y)) (c (t * v)) := by
    intro x y v ht T
    let n := sched.symm (.meet x y v T, 0)
    have hsn : (sched n).1 = .meet x y v T := by simp only [Equiv.apply_symm_apply, n]
    let ex := H.step_meet (seq n) ht T
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; dsimp only [advance, BiHyperData.paintAdvance]; split_ifs; rfl
    obtain ⟨hdoms, hvals⟩ := ex.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, fun t htT ↦ ?_⟩
    obtain ⟨hx, hy, hv, hz⟩ := hdoms t htT
    rw [hc_st (n + 1) hseq1 _ hz, hc_st (n + 1) hseq1 _ hx, hc_st (n + 1) hseq1 _ hy,
      hc_st (n + 1) hseq1 _ hv]
    exact hvals t htT
  have hclose : ∀ z x : H.G, ∀ S T : Finset H.G, MatchDominates c z x T →
      ∃ w : H.G, (∀ s ∈ S, c (s * w) ⊆ c (s * z)) ∧ (∀ t ∈ T, c (t * w) ⊆ c (t * x)) := by
    intro z x S T hmatch
    let F : Finset H.G := T.image (· * z) ∪ T.image (· * x)
    let M : ℕ := F.sup fun u ↦ (hcover u).choose
    have hFdom : ∀ u ∈ F, u ∈ (seq M).dom := fun u hu ↦
      (hmono (Finset.le_sup (f := fun u ↦ (hcover u).choose) hu)).1 (hcover u).choose_spec
    have hinf : ({k : ℕ | M ≤ sched.symm (.close z x S T, k)}).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty] at h
      have hsub : range (fun k : ℕ ↦ sched.symm (.close z x S T, k)) ⊆ Iio M := by
        rintro _ ⟨k, rfl⟩
        by_contra hge
        have hmem : k ∈ {k : ℕ | M ≤ sched.symm (.close z x S T, k)} :=
          not_lt.mp (by simpa [mem_Iio] using hge)
        rw [h] at hmem
        exact hmem
      have hinf_r : (range (fun k : ℕ ↦ sched.symm (.close z x S T, k))).Infinite :=
        infinite_range_of_injective fun a b hab ↦
          congrArg Prod.snd (sched.symm.injective hab)
      exact hinf_r ((finite_Iio M).subset hsub)
    obtain ⟨k, hk⟩ := hinf
    let n := sched.symm (.close z x S T, k)
    have hMn : M ≤ n := hk
    have hsn : (sched n).1 = .close z x S T := by simp only [Equiv.apply_symm_apply, n]
    have hmatchn : MatchDominates (seq n).val z x T := by
      intro u hu
      have huz : u * z ∈ (seq n).dom :=
        (hmono hMn).1 (hFdom _ (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨u, hu, rfl⟩)))
      have hux : u * x ∈ (seq n).dom :=
        (hmono hMn).1 (hFdom _ (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨u, hu, rfl⟩)))
      rw [← hc_eq huz, ← hc_eq hux]
      exact hmatch u hu
    let ex := H.step_close (seq n) z x S T hmatchn
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; dsimp only [advance, BiHyperData.paintAdvance]; split_ifs; rfl
    obtain ⟨hwdom, hS, hT⟩ := ex.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, fun s hs ↦ ?_, fun t ht ↦ ?_⟩
    · have hsw := hwdom s (Finset.mem_union_left _ hs)
      obtain ⟨hsz, hsub⟩ := hS s hs
      rw [hc_st (n + 1) hseq1 _ hsw, hc_st (n + 1) hseq1 _ hsz]
      exact hsub
    · have htw := hwdom t (Finset.mem_union_right _ ht)
      obtain ⟨htx, hsub⟩ := hT t ht
      rw [hc_st (n + 1) hseq1 _ htw, hc_st (n + 1) hseq1 _ htx]
      exact hsub
  have hconv : ∀ m : ℕ, ∃ a : H.G,
      (∀ t ∈ (Finset.range (m + 1)).image enumG, c (t * a) ⊆ c t) ∧
      c (enumG (m + 1) * a) = {1} := by
    intro m
    let n := sched.symm (.conv m, 0)
    have hsn : (sched n).1 = .conv m := by simp only [Equiv.apply_symm_apply, n]
    let T : Finset H.G := (Finset.range (m + 1)).image enumG
    have hnot : enumG (m + 1) ∉ T := by
      intro hm
      obtain ⟨k, hk, heq⟩ := Finset.mem_image.mp hm
      have := enumG.injective heq
      have := Finset.mem_range.mp hk
      omega
    let ex := H.step_conv (seq n) T hnot
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; rfl
    obtain ⟨hT, hga_dom, hga_val⟩ := ex.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, fun t ht ↦ ?_, (hc_st (n + 1) hseq1 _ hga_dom).trans hga_val⟩
    obtain ⟨htd, htad, hsub⟩ := hT t ht
    rw [hc_st (n + 1) hseq1 _ htad, hc_st (n + 1) hseq1 _ htd]
    exact hsub
  choose convSeq hconv_sub hconv_esc using hconv
  have hdis : ∀ D : Finset H.G, ∃ a b : H.G,
      (∀ d ∈ D, d * a = a * d ∧ d * b = b * d) ∧
      (∀ d ∈ D, c (d * a) = c d ∧ c (d * b) = c d) ∧
      c (a * b) = {1} := by
    intro D
    let n := sched.symm (.discont D, 0)
    have hsn : (sched n).1 = .discont D := by simp only [Equiv.apply_symm_apply, n]
    let ex := H.step_discont (seq n) D
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; rfl
    obtain ⟨hcomm, hD, hab_dom, hab_val⟩ := ex.choose_spec.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, ex.choose_spec.choose_spec.choose, hcomm, fun d hd ↦ ?_,
      (hc_st (n + 1) hseq1 _ hab_dom).trans hab_val⟩
    obtain ⟨hd0, hda, hdb, heqa, heqb⟩ := hD d hd
    rw [hc_st (n + 1) hseq1 _ hda, hc_st (n + 1) hseq1 _ hdb, hc_st (n + 1) hseq1 _ hd0]
    exact ⟨heqa, heqb⟩
  choose disA disB hdis_comm hdis_eq hdis_prod using hdis
  have hkill : ∀ (i : H.KillIdx) (T : Finset H.G), ∃ w : H.G,
      (∀ t ∈ T, c (t * w) ⊆ c t) ∧
      (∀ f : H.G ≃ H.G, H.Kills i f → c (f w) = {1}) := by
    intro i T
    let n := sched.symm (.kill i T, 0)
    have hsn : (sched n).1 = .kill i T := by simp only [Equiv.apply_symm_apply, n]
    let ex := H.step_kill (seq n) i T
    have hseq1 : seq (n + 1) = ex.choose := by
      change (advance (seq n) (sched n).1).val = ex.choose
      rw [hsn]; rfl
    obtain ⟨hT, hC, hcatch⟩ := ex.choose_spec.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, fun t ht ↦ ?_, fun f hf ↦ ?_⟩
    · obtain ⟨htd, htwd, hsub⟩ := hT t ht
      rw [hc_st (n + 1) hseq1 _ htwd, hc_st (n + 1) hseq1 _ htd]
      exact hsub
    · obtain ⟨hcd, hcval⟩ := hC _ (hcatch f hf)
      exact (hc_st (n + 1) hseq1 _ hcd).trans hcval
  choose killW hkill_sub hkill_hit using hkill
  exact ⟨⟨c, hlegal, hval_one, hsep, ht2, hmeet, hclose, enumG, henum0, convSeq, hconv_sub,
    hconv_esc, disA, disB, hdis_comm, hdis_eq, hdis_prod, killW, hkill_sub, hkill_hit⟩⟩

namespace Paint

variable {H : BiHyperData} (P : H.Paint)

private def basic (x : H.G) (T : Finset H.G) : Set H.G :=
  {y | ∀ t ∈ T, P.c (t * y) ⊆ P.c (t * x)}

@[instance_reducible] private def coarseTop : TopologicalSpace H.G where
  IsOpen U := ∀ x ∈ U, ∃ T : Finset H.G, P.basic x T ⊆ U
  isOpen_univ _ _ := ⟨∅, subset_univ _⟩
  isOpen_inter _ _ hU hV x hx := by
    obtain ⟨T₁, h₁⟩ := hU x hx.1
    obtain ⟨T₂, h₂⟩ := hV x hx.2
    classical
    refine ⟨T₁ ∪ T₂, fun y hy ↦ ⟨h₁ fun t ht ↦ hy t (Finset.mem_union_left _ ht),
      h₂ fun t ht ↦ hy t (Finset.mem_union_right _ ht)⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨T, hT⟩ := hs U hU x hxU
    exact ⟨T, hT.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_coarse_iff {U : Set H.G} :
    @IsOpen _ P.coarseTop U ↔ ∀ x ∈ U, ∃ T : Finset H.G, P.basic x T ⊆ U := Iff.rfl

private theorem isOpen_basic (x : H.G) (T : Finset H.G) :
    @IsOpen _ P.coarseTop (P.basic x T) :=
  fun _ hy ↦ ⟨T, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

private theorem mem_basic_self (x : H.G) (T : Finset H.G) : x ∈ P.basic x T :=
  fun _ _ ↦ Finset.Subset.rfl

private theorem isOpen_test (t : H.G) (S : Finset (Fin 4)) :
    @IsOpen _ P.coarseTop {x : H.G | P.c (t * x) ⊆ S} :=
  fun _ hx ↦ ⟨{t}, fun _ hy ↦ (hy t (Finset.mem_singleton_self t)).trans hx⟩

private theorem isOpen_zeroTest : @IsOpen _ P.coarseTop {x : H.G | P.c x ⊆ {0}} := by
  simpa only [one_mul] using P.isOpen_test 1 {0}

private theorem coarse_t2 : @T2Space H.G P.coarseTop := by
  let _ := P.coarseTop
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨t, hx, hy⟩ := P.t2 x y hxy
  refine ⟨{w | P.c (t * w) ⊆ {0}}, {w | P.c (t * w) ⊆ {2}}, P.isOpen_test t {0},
    P.isOpen_test t {2}, by simp [hx], by simp [hy], Set.disjoint_left.mpr fun z hz0 hz2 ↦ ?_⟩
  obtain ⟨i, hi⟩ := (P.legal (t * z)).1
  have h0 : i = 0 := Finset.mem_singleton.mp (hz0 hi)
  have h2 : i = 2 := Finset.mem_singleton.mp (hz2 hi)
  exact absurd (h0.symm.trans h2) (by decide)

private theorem continuous_mulLeft (g : H.G) :
    @Continuous H.G H.G P.coarseTop P.coarseTop (fun x ↦ g * x) := by
  classical
  let _ := P.coarseTop
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨T, hT⟩ := hU (g * x) hx
  refine ⟨T.image (· * g), fun y hy ↦ hT fun t ht ↦ ?_⟩
  have hty := hy (t * g) (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
  simpa only [mul_assoc] using hty

private def mulLeftHomeo (g : H.G) : @Homeomorph H.G H.G P.coarseTop P.coarseTop := by
  let _ := P.coarseTop
  exact
    { toFun := fun x ↦ g * x
      invFun := fun x ↦ g⁻¹ * x
      left_inv := fun x ↦ inv_mul_cancel_left g x
      right_inv := fun x ↦ mul_inv_cancel_left g x
      continuous_toFun := P.continuous_mulLeft g
      continuous_invFun := P.continuous_mulLeft g⁻¹ }

private theorem mem_of_mem_closure_sing (t : H.G) (i : Fin 4) {z : H.G}
    (hz : z ∈ @closure _ P.coarseTop {w : H.G | P.c (t * w) ⊆ {i}}) : i ∈ P.c (t * z) := by
  let _ := P.coarseTop
  by_contra hnot
  have hsub : P.c (t * z) ⊆ {i}ᶜ := fun j hj ↦ Finset.mem_compl.mpr fun hj' ↦
    hnot (Finset.mem_singleton.mp hj' ▸ hj)
  obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz _ (P.isOpen_test t ({i}ᶜ)) hsub
  obtain ⟨j, hj⟩ := (P.legal (t * w)).1
  have hj1 : j ∉ ({i} : Finset (Fin 4)) := Finset.mem_compl.mp (hw1 hj)
  exact hj1 (hw2 hj)

/-- Three-way closure contact on pairwise distinct triples coincides with `H.Touch` in `τ_c`. -/
private theorem coarse_touch3_iff {x y v : H.G} (hxy : x ≠ y) (hxv : x ≠ v) (hyv : y ≠ v) :
    H.Touch x y v ↔ ∀ U V W : Set H.G,
      @IsOpen _ P.coarseTop U → @IsOpen _ P.coarseTop V → @IsOpen _ P.coarseTop W →
      x ∈ U → y ∈ V → v ∈ W →
      (@closure _ P.coarseTop U ∩ @closure _ P.coarseTop V ∩
        @closure _ P.coarseTop W).Nonempty := by
  let _ := P.coarseTop
  constructor
  · intro ht U V W hU hV hW hx hy hv
    obtain ⟨T₁, hT₁⟩ := hU x hx
    obtain ⟨T₂, hT₂⟩ := hV y hy
    obtain ⟨T₃, hT₃⟩ := hW v hv
    classical
    let T : Finset H.G := T₁ ∪ T₂ ∪ T₃
    obtain ⟨z, hz⟩ := P.meet x y v ht T
    have hcl : ∀ (p : H.G) (A : Set H.G), P.basic p T ⊆ A →
        MatchDominates P.c z p T → z ∈ closure A := by
      intro p A hA hmd
      rw [mem_closure_iff]
      intro O hO hzO
      obtain ⟨S, hS⟩ := hO z hzO
      obtain ⟨w, hwS, hwT⟩ := P.close z p S T hmd
      exact ⟨w, hS hwS, hA hwT⟩
    have hmd_x : MatchDominates P.c z x T := fun u hu ↦ by
      rw [hz u hu]
      exact ⟨one_mem_meet3 _ _ _,
        fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inl h),
        fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inl h),
        fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inl h)⟩
    have hmd_y : MatchDominates P.c z y T := fun u hu ↦ by
      rw [hz u hu]
      exact ⟨one_mem_meet3 _ _ _,
        fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h)),
        fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h)),
        fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h))⟩
    have hmd_v : MatchDominates P.c z v T := fun u hu ↦ by
      rw [hz u hu]
      exact ⟨one_mem_meet3 _ _ _,
        fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h)),
        fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h)),
        fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h))⟩
    refine ⟨z, ⟨?_, ?_⟩, ?_⟩
    · exact hcl x U (fun w hw ↦ hT₁ fun t ht' ↦ hw t (Finset.mem_union_left _
        (Finset.mem_union_left _ ht'))) hmd_x
    · exact hcl y V (fun w hw ↦ hT₂ fun t ht' ↦ hw t (Finset.mem_union_left _
        (Finset.mem_union_right _ ht'))) hmd_y
    · exact hcl v W (fun w hw ↦ hT₃ fun t ht' ↦ hw t (Finset.mem_union_right _ ht')) hmd_v
  · intro hall
    by_contra hno
    obtain ⟨t, hx, hy, hv⟩ := P.sep x y v hxy hxv hyv hno
    obtain ⟨z, ⟨hzx, hzy⟩, hzv⟩ := hall
      {w | P.c (t * w) ⊆ {0}} {w | P.c (t * w) ⊆ {2}} {w | P.c (t * w) ⊆ {3}}
      (P.isOpen_test t {0}) (P.isOpen_test t {2}) (P.isOpen_test t {3})
      (by simp [hx]) (by simp [hy]) (by simp [hv])
    have h0 := P.mem_of_mem_closure_sing t 0 hzx
    have h2 := P.mem_of_mem_closure_sing t 2 hzy
    have h3 := P.mem_of_mem_closure_sing t 3 hzv
    apply (P.legal (t * z)).2.1
    intro i hi
    simp only [Finset.mem_insert, Finset.mem_singleton] at hi
    rcases hi with rfl | rfl | rfl
    · exact h0
    · exact h2
    · exact h3

/-- Any topology `τ` finer than `τ_c` that preserves `touch3_iff`, `mulLeft`, and the kill-witness
limits realizes `Homeo(H.G, τ) = H.G` as left translations! -/
private structure Realizes (τ : TopologicalSpace H.G) : Prop where
  finer : ∀ U, @IsOpen _ P.coarseTop U → @IsOpen _ τ U
  mulLeft_cont : ∀ g : H.G, @Continuous _ _ τ τ (fun x ↦ g * x)
  touch3 : ∀ x y v : H.G, x ≠ y → x ≠ v → y ≠ v →
    (H.Touch x y v ↔ ∀ U V W : Set H.G,
      @IsOpen _ τ U → @IsOpen _ τ V → @IsOpen _ τ W → x ∈ U → y ∈ V → v ∈ W →
      (@closure _ τ U ∩ @closure _ τ V ∩ @closure _ τ W).Nonempty)
  kill_lim : ∀ i : H.KillIdx, ∃ l : Filter (Finset H.G), l.NeBot ∧
    @Tendsto _ _ (P.killW i) l (@nhds _ τ 1)
  dis_lim : ∃ l : Filter (Finset H.G), l.NeBot ∧
    @Tendsto _ _ P.disA l (@nhds _ τ 1) ∧ @Tendsto _ _ P.disB l (@nhds _ τ 1)

private theorem realizes_t2 {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @T2Space H.G τ := by
  have h2 := P.coarse_t2
  refine @T2Space.mk H.G τ fun x y hxy ↦ ?_
  obtain ⟨U, V, hU, hV, hx, hy, hdisj⟩ := @t2_separation H.G P.coarseTop h2 x y hxy
  exact ⟨U, V, hR.finer U hU, hR.finer V hV, hx, hy, hdisj⟩

private theorem realizes_connected {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @PreconnectedSpace H.G τ := by
  let _ := τ
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  have hstep : ∀ x y : H.G, (∃ z : H.G, H.Touch x y z) → (x ∈ U ↔ y ∈ U) := by
    rintro x y ⟨z, ht⟩
    obtain ⟨hxy, hxz, hyz⟩ := H.touch_ne x y z ht
    have imp : ∀ a b c : H.G, H.Touch a b c → a ∈ U → b ∈ U := by
      intro a b c habc ha
      by_contra hb
      obtain ⟨hab, hac, hbc⟩ := H.touch_ne a b c habc
      obtain ⟨w, ⟨hw1, hw2⟩, _⟩ := (hR.touch3 a b c hab hac hbc).mp habc
        U Uᶜ Set.univ hU.isOpen hU.isClosed.isOpen_compl isOpen_univ ha hb trivial
      change w ∈ closure U at hw1
      change w ∈ closure Uᶜ at hw2
      rw [hU.isClosed.closure_eq] at hw1
      rw [hU.isOpen.isClosed_compl.closure_eq] at hw2
      exact hw2 hw1
    exact ⟨imp x y z ht, imp y x z (H.touch_symm12 x y z ht)⟩
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  · exact Or.inr (eq_univ_of_forall fun y ↦ (H.connected (· ∈ U) hstep x y).mp hx)

private def realizesMulLeft {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (g : H.G) :
    @Homeomorph H.G H.G τ τ := by
  let _ := τ
  exact
    { toFun := fun x ↦ g * x
      invFun := fun x ↦ g⁻¹ * x
      left_inv := fun x ↦ inv_mul_cancel_left g x
      right_inv := fun x ↦ mul_inv_cancel_left g x
      continuous_toFun := hR.mulLeft_cont g
      continuous_invFun := hR.mulLeft_cont g⁻¹ }

private theorem realizes_homeo_eq_mulLeft {τ : TopologicalSpace H.G} (hR : P.Realizes τ)
    (e : @Homeomorph H.G H.G τ τ) : ∃ g : H.G, ∀ x : H.G, e x = g * x := by
  let _ := τ
  let g := e 1
  let f : H.G ≃ₜ H.G := e.trans (P.realizesMulLeft hR g⁻¹)
  have hf1 : f 1 = 1 := by simp [f, realizesMulLeft, g]
  have hf_touch : ∀ x y z : H.G, H.Touch (f x) (f y) (f z) ↔ H.Touch x y z := by
    have fwd : ∀ (φ : H.G ≃ₜ H.G) (x y z : H.G), H.Touch x y z → H.Touch (φ x) (φ y) (φ z) := by
      intro φ x y z ht
      obtain ⟨hxy, hxz, hyz⟩ := H.touch_ne x y z ht
      apply (hR.touch3 (φ x) (φ y) (φ z) (φ.injective.ne hxy) (φ.injective.ne hxz)
        (φ.injective.ne hyz)).mpr
      intro U V W hU hV hW hx hy hz
      obtain ⟨w, ⟨hw1, hw2⟩, hw3⟩ := (hR.touch3 x y z hxy hxz hyz).mp ht
        (φ ⁻¹' U) (φ ⁻¹' V) (φ ⁻¹' W) (hU.preimage φ.continuous) (hV.preimage φ.continuous)
        (hW.preimage φ.continuous) hx hy hz
      rw [← φ.preimage_closure] at hw1 hw2 hw3
      exact ⟨φ w, ⟨hw1, hw2⟩, hw3⟩
    intro x y z
    refine ⟨fun h ↦ ?_, fwd f x y z⟩
    have := fwd f.symm (f x) (f y) (f z) h
    simpa using this
  have hfid : f.toEquiv = Equiv.refl H.G := by
    by_contra hne
    obtain ⟨i, hi⟩ := H.catch_all f.toEquiv hf_touch hf1 hne
    obtain ⟨l, hlne, hlt⟩ := hR.kill_lim i
    have hU : IsOpen {x : H.G | P.c x ⊆ {0}} := hR.finer _ P.isOpen_zeroTest
    have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp [P.val_one]
    have hft : Tendsto (fun T ↦ f (P.killW i T)) l (𝓝 (f 1)) :=
      (f.continuous.tendsto 1).comp hlt
    rw [hf1] at hft
    obtain ⟨T, hT⟩ := (hft.eventually (hU.mem_nhds h1U)).exists
    have hhit : P.c (f (P.killW i T)) = {1} := P.kill_hit i T f.toEquiv hi
    have hsub : P.c (f (P.killW i T)) ⊆ {0} := hT
    rw [hhit] at hsub
    have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
    exact absurd h10 (by decide)
  refine ⟨g, fun x ↦ ?_⟩
  have hfx : f x = x := congrArg (fun φ : H.G ≃ H.G ↦ φ x) hfid
  have : g⁻¹ * e x = x := hfx
  exact (eq_inv_mul_iff_mul_eq.mp this.symm).symm

private theorem realizes_uniquelyHomogeneous {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @UniquelyHomogeneousSpace H.G τ := by
  let _ := τ
  refine ⟨fun x y ↦ ⟨P.realizesMulLeft hR (y * x⁻¹), ?_, fun e he ↦ ?_⟩⟩
  · change y * x⁻¹ * x = y; exact inv_mul_cancel_right y x
  · obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR e
    have hgx : g * x = y := (hg x).symm.trans he
    have hg' : g = y * x⁻¹ := eq_mul_inv_of_mul_eq hgx
    refine Homeomorph.ext fun z ↦ ?_
    rw [hg z, hg']; rfl

private theorem realizes_countableHomeo {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @CountableHomeomorphismGroup H.G τ := by
  let _ := τ
  refine ⟨?_⟩
  have hsurj : Surjective (P.realizesMulLeft hR) := fun e ↦ by
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR e
    exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
  exact hsurj.countable

private theorem realizes_not_metrizable {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    ¬@MetrizableSpace H.G τ := by
  let _ := τ
  intro hmet
  let _ := metrizableSpaceMetric H.G
  have hconn := P.realizes_connected hR
  obtain ⟨x, hx⟩ := exists_ne (1 : H.G)
  have hd : 0 < dist (1 : H.G) x := dist_pos.mpr hx.symm
  have himg : Icc (0 : ℝ) (dist (1 : H.G) x) ⊆ range (fun y : H.G ↦ dist (1 : H.G) y) := by
    have hpre : IsPreconnected (range (fun y : H.G ↦ dist (1 : H.G) y)) := by
      rw [← Set.image_univ]
      exact isPreconnected_univ.image _ (continuous_const.dist continuous_id).continuousOn
    exact hpre.Icc_subset ⟨1, dist_self 1⟩ ⟨x, rfl⟩
  have hcnt : (Icc (0 : ℝ) (dist (1 : H.G) x)).Countable :=
    (countable_range (fun y : H.G ↦ dist (1 : H.G) y)).mono himg
  have hle : Cardinal.mk (Icc (0 : ℝ) (dist (1 : H.G) x)) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hcnt.to_subtype
  rw [Cardinal.mk_Icc_real hd] at hle
  exact not_le.mpr Cardinal.aleph0_lt_continuum hle

private theorem realizes_not_compact {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    ¬@CompactSpace H.G τ := by
  let _ := τ
  have := P.realizes_t2 hR
  have := P.realizes_connected hR
  intro hcp
  obtain ⟨x, hx⟩ := exists_ne (1 : H.G)
  obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (Set.disjoint_singleton.mpr hx.symm)
  have himg : Icc (0 : ℝ) 1 ⊆ range f := by
    have hpre : IsPreconnected (range f) := by
      rw [← Set.image_univ]
      exact isPreconnected_univ.image _ f.continuous.continuousOn
    exact hpre.Icc_subset ⟨1, hf0 (mem_singleton 1)⟩ ⟨x, hf1 (mem_singleton x)⟩
  have hcnt : (Icc (0 : ℝ) 1).Countable := (countable_range f).mono himg
  have hle : Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hcnt.to_subtype
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact not_le.mpr Cardinal.aleph0_lt_continuum hle

private theorem realizes_no_isolated {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (x : H.G) :
    ¬@IsOpen _ τ {x} := by
  let _ := τ
  have := P.realizes_t2 hR
  have hconn := P.realizes_connected hR
  intro hopen
  have hcl : IsClopen ({x} : Set H.G) := ⟨isClosed_singleton, hopen⟩
  rcases preconnectedSpace_iff_clopen.mp hconn {x} hcl with hem | huniv
  · exact (Set.singleton_nonempty x).ne_empty hem
  · obtain ⟨y, hy⟩ := exists_ne x
    have : y ∈ ({x} : Set H.G) := huniv.symm ▸ mem_univ y
    exact hy this

private theorem realizes_not_cdh {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    ¬@CountableDenseHomogeneousSpace H.G τ := by
  let _ := τ
  intro hcdh
  have hdense_compl : Dense ({(1 : H.G)}ᶜ : Set H.G) := by
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hyU⟩
    by_cases hy : y = 1
    · subst hy
      by_contra h
      push Not at h
      have hEq : U = {1} := Subset.antisymm (fun z hz ↦ by
        by_contra hz1
        exact (Set.ext_iff.mp h z).mp ⟨hz, hz1⟩) (singleton_subset_iff.mpr hyU)
      exact P.realizes_no_isolated hR 1 (hEq ▸ hU)
    · exact ⟨y, hyU, hy⟩
  obtain ⟨e, he⟩ := hcdh.out Set.univ ({(1 : H.G)}ᶜ) (to_countable _) dense_univ
    (to_countable _) hdense_compl
  have h1 : (1 : H.G) ∈ e '' Set.univ := by rw [Set.image_univ, e.surjective.range_eq]; trivial
  rw [he] at h1
  exact h1 rfl

private theorem realizes_not_admitsGroup {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    ¬@AdmitsTopologicalGroupStructure H.G τ := by
  let _ := τ
  rintro ⟨grp, tgrp⟩
  let _ : Group H.G := H.instGroup
  let e₀ : H.G := @One.one H.G grp.toOne
  let mulG : H.G → H.G → H.G := @Mul.mul H.G grp.toMul
  let invG : H.G → H.G := @Inv.inv H.G grp.toInv
  have hcont_mul : Continuous (fun p : H.G × H.G ↦ mulG p.1 p.2) :=
    @continuous_mul H.G τ grp.toMul tgrp.toContinuousMul
  have hmul_eq : ∀ x y : H.G, mulG x y = x * e₀⁻¹ * y := by
    intro x
    let Lx : H.G ≃ₜ H.G :=
      { toFun := fun y ↦ mulG x y
        invFun := fun y ↦ mulG (invG x) y
        left_inv := fun y ↦ @inv_mul_cancel_left H.G grp x y
        right_inv := fun y ↦ @mul_inv_cancel_left H.G grp x y
        continuous_toFun := hcont_mul.comp (continuous_const.prodMk continuous_id)
        continuous_invFun := hcont_mul.comp (continuous_const.prodMk continuous_id) }
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR Lx
    have hge : g * e₀ = x := by
      have h1 : mulG x e₀ = g * e₀ := hg e₀
      have h2 : mulG x e₀ = x := @mul_one H.G grp.toMulOneClass x
      exact h1.symm.trans h2
    have hg' : g = x * e₀⁻¹ := eq_mul_inv_of_mul_eq hge
    intro y
    have h3 : mulG x y = g * y := hg y
    rw [h3, hg']
  obtain ⟨l, hlne, hla, hlb⟩ := hR.dis_lim
  have hea : Tendsto (fun D ↦ e₀ * P.disA D) l (𝓝 e₀) := by
    simpa only [Function.comp_def, mul_one] using ((hR.mulLeft_cont e₀).tendsto 1).comp hla
  have heb : Tendsto (fun D ↦ e₀ * P.disB D) l (𝓝 e₀) := by
    simpa only [Function.comp_def, mul_one] using ((hR.mulLeft_cont e₀).tendsto 1).comp hlb
  have hprod : Tendsto (fun D ↦ mulG (e₀ * P.disA D) (e₀ * P.disB D)) l (𝓝 (mulG e₀ e₀)) :=
    (hcont_mul.tendsto (e₀, e₀)).comp (hea.prodMk_nhds heb)
  have hmul_e0 : mulG e₀ e₀ = e₀ := @mul_one H.G grp.toMulOneClass e₀
  rw [hmul_e0] at hprod
  have hprod' : Tendsto (fun D ↦ P.disA D * P.disB D) l (𝓝 1) := by
    have hcomp := ((hR.mulLeft_cont e₀⁻¹).tendsto e₀).comp hprod
    have hfun : (fun D ↦ e₀⁻¹ * mulG (e₀ * P.disA D) (e₀ * P.disB D)) =
        fun D ↦ P.disA D * P.disB D := by
      funext D
      rw [hmul_eq]
      group
    simpa only [Function.comp_def, hfun, inv_mul_cancel] using hcomp
  have hU : IsOpen {x : H.G | P.c x ⊆ {0}} := hR.finer _ P.isOpen_zeroTest
  have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp [P.val_one]
  obtain ⟨D, hD⟩ := (hprod'.eventually (hU.mem_nhds h1U)).exists
  have hsub : P.c (P.disA D * P.disB D) ⊆ {0} := hD
  rw [P.dis_prod D] at hsub
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
  exact absurd h10 (by decide)

/-- The coarse topology `τ_c` realizes `P` AND has discrete compact-open homeomorphism group! -/
private theorem coarse_realizes : P.Realizes P.coarseTop := by
  let _ := P.coarseTop
  have hkill : ∀ i : H.KillIdx,
      Tendsto (P.killW i) (atTop : Filter (Finset H.G)) (𝓝 1) := by
    intro i
    rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, hT⟩ := hU 1 h1U
    filter_upwards [eventually_ge_atTop T] with S hTS
    apply hT
    intro t ht
    rw [mul_one]
    exact P.kill_sub i S t (hTS ht)
  have hdisA : Tendsto P.disA (atTop : Filter (Finset H.G)) (𝓝 1) := by
    rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, hT⟩ := hU 1 h1U
    filter_upwards [eventually_ge_atTop T] with D hTD
    apply hT
    intro t ht
    rw [mul_one, (P.dis_eq D t (hTD ht)).1]
  have hdisB : Tendsto P.disB (atTop : Filter (Finset H.G)) (𝓝 1) := by
    rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, hT⟩ := hU 1 h1U
    filter_upwards [eventually_ge_atTop T] with D hTD
    apply hT
    intro t ht
    rw [mul_one, (P.dis_eq D t (hTD ht)).2]
  exact ⟨fun _ h ↦ h, P.continuous_mulLeft, fun x y v h1 h2 h3 ↦ P.coarse_touch3_iff h1 h2 h3,
    fun i ↦ ⟨atTop, inferInstance, hkill i⟩, ⟨atTop, inferInstance, hdisA, hdisB⟩⟩

private theorem coarse_compactOpenHomeoGroup :
    @CompactOpenHomeoGroup H.G P.coarseTop := by
  let _ := P.coarseTop
  let _ : TopologicalSpace (H.G ≃ₜ H.G) := compactOpenHomeoTopology H.G
  have hconv : Tendsto P.convSeq atTop (𝓝 1) := by
    rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, hT⟩ := hU 1 h1U
    let N : ℕ := T.sup P.enumG.symm
    filter_upwards [eventually_ge_atTop N] with n hn
    apply hT
    intro t ht
    rw [mul_one]
    apply P.conv_sub n t
    refine Finset.mem_image.mpr ⟨P.enumG.symm t, ?_, P.enumG.apply_symm_apply t⟩
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le ((Finset.le_sup (f := P.enumG.symm) ht).trans hn))
  let K : Set H.G := insert 1 (range P.convSeq)
  have hK : IsCompact K := hconv.isCompact_insert_range
  let U : Set H.G := {x : H.G | P.c x ⊆ {0}}
  have hU : IsOpen U := P.isOpen_zeroTest
  have hopen1 : IsOpen ({Homeomorph.refl H.G} : Set (H.G ≃ₜ H.G)) := by
    have hEq : ({Homeomorph.refl H.G} : Set (H.G ≃ₜ H.G)) =
        Homeomorph.toContinuousMap ⁻¹' {f : C(H.G, H.G) | MapsTo f K U} := by
      ext e
      simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro rfl x (rfl | ⟨n, rfl⟩)
        · simp [U, P.val_one]
        · have h1m : (1 : H.G) ∈ (Finset.range (n + 1)).image P.enumG :=
            Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (Nat.succ_pos n), P.enumG_zero⟩
          have hsub := P.conv_sub n 1 h1m
          change P.c (P.convSeq n) ⊆ {0}
          simpa only [one_mul, P.val_one] using hsub
      · intro hmap
        obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft P.coarse_realizes e
        by_cases hg1 : g = 1
        · subst hg1
          exact Homeomorph.ext fun x ↦ (hg x).trans (one_mul x)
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
          have hsub : P.c (P.enumG (n + 1) * P.convSeq n) ⊆ {0} := hmem
          rw [P.conv_escape n] at hsub
          have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
          exact absurd h10 (by decide)
    rw [hEq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage continuous_induced_dom
  have hdisc : DiscreteTopology (H.G ≃ₜ H.G) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hcont : Continuous (fun e : H.G ≃ₜ H.G ↦ e.trans f.symm) := by
      rw [continuous_induced_rng]
      change Continuous (fun e : H.G ≃ₜ H.G ↦ f.symm.toContinuousMap.comp e.toContinuousMap)
      exact (ContinuousMap.continuous_postcomp f.symm.toContinuousMap).comp continuous_induced_dom
    have hEq : ({f} : Set (H.G ≃ₜ H.G)) =
        (fun e : H.G ≃ₜ H.G ↦ e.trans f.symm) ⁻¹' {Homeomorph.refl H.G} := by
      ext e
      simp only [mem_singleton_iff, mem_preimage]
      constructor
      · rintro rfl; exact Homeomorph.ext fun x ↦ e.symm_apply_apply x
      · intro h
        exact Homeomorph.ext fun x ↦ f.symm.injective
          ((congrArg (fun k : H.G ≃ₜ H.G ↦ k x) h).trans (f.symm_apply_apply x).symm)
    rw [hEq]
    exact hopen1.preimage hcont
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

/-- Refined `ThinTopology` on `H.G`: every compact set is finite, `P.Realizes thinTop`, AND
`¬CompactOpenHomeoGroup (H.G, thinTop)`. -/
private theorem exists_thin_not_cohg :
    ∃ τ : TopologicalSpace H.G, P.Realizes τ ∧ ¬@CompactOpenHomeoGroup H.G τ := by
  classical
  let _ := P.coarseTop
  have h2 := P.coarse_t2
  have hconn := P.realizes_connected P.coarse_realizes
  have hnt : Nontrivial H.G := inferInstance
  obtain ⟨B, hBcnt, hBfree, hBhits⟩ := ThinTopology.exists_hits H.G
  let l : Ultrafilter (Finset H.G) := Ultrafilter.of (atTop : Filter (Finset H.G))
  have hl_le : (l : Filter (Finset H.G)) ≤ atTop := Ultrafilter.of_le _
  let traceDisA (x : H.G) : Ultrafilter H.G := l.map fun D ↦ P.disA D * x
  let traceDisB (x : H.G) : Ultrafilter H.G := l.map fun D ↦ P.disB D * x
  let traceKill (i : H.KillIdx) : Ultrafilter H.G := l.map (P.killW i)
  let Dset : Set (Ultrafilter H.G) :=
    range traceDisA ∪ range traceDisB ∪ range traceKill
  have hDcnt : Dset.Countable :=
    ((countable_range _).union (countable_range _)).union (countable_range _)
  let S : Set (Ultrafilter H.G) := B ∪ {u ∈ Dset | (u : Filter H.G) ≤ cofinite}
  have hScnt : S.Countable := hBcnt.union (hDcnt.mono fun _ h ↦ h.1)
  let F : Set (Ultrafilter H.G) := ⋃ g : H.G, (fun u : Ultrafilter H.G ↦ u.map (g * ·)) '' S
  have hSsub : S ⊆ F := fun u hu ↦ mem_iUnion.mpr ⟨1, u, hu, by
    have hfun : (fun x : H.G ↦ (1 : H.G) * x) = id := funext one_mul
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
    let T' : Finset H.G := T ∪ T.image (· * x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htD : t ∈ D := hTD (Finset.mem_union_left _ ht)
    have htxD : t * x ∈ D := hTD (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))
    have hcomm1 : t * P.disA D = P.disA D * t := (P.dis_comm D t htD).1
    have hcomm2 : (t * x) * P.disA D = P.disA D * (t * x) := (P.dis_comm D (t * x) htxD).1
    have hEq : t * (P.disA D * x) = (t * x) * P.disA D := by
      rw [← mul_assoc, hcomm1, mul_assoc, ← hcomm2]
    rw [hEq, (P.dis_eq D (t * x) htxD).1]
  have hpt_disB : ∀ x : H.G, Tendsto (fun D ↦ P.disB D * x) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨T, hT⟩ := hU x hxU
    let T' : Finset H.G := T ∪ T.image (· * x)
    filter_upwards [eventually_ge_atTop T'] with D hTD
    apply hT
    intro t ht
    have htD : t ∈ D := hTD (Finset.mem_union_left _ ht)
    have htxD : t * x ∈ D := hTD (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))
    have hcomm1 : t * P.disB D = P.disB D * t := (P.dis_comm D t htD).2
    have hcomm2 : (t * x) * P.disB D = P.disB D * (t * x) := (P.dis_comm D (t * x) htxD).2
    have hEq : t * (P.disB D * x) = (t * x) * P.disB D := by
      rw [← mul_assoc, hcomm1, mul_assoc, ← hcomm2]
    rw [hEq, (P.dis_eq D (t * x) htxD).2]
  have hpt_kill : ∀ i : H.KillIdx, Tendsto (P.killW i) atTop (𝓝 1) := by
    intro i
    rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, hT⟩ := hU 1 h1U
    filter_upwards [eventually_ge_atTop T] with D hTD
    apply hT
    intro t ht
    rw [mul_one]
    exact P.kill_sub i D t (hTD ht)
  have hfin : ∀ K : Set H.G, @IsCompact _ (ThinTopology.topology F) K → K.Finite :=
    fun K hK ↦ ThinTopology.finite F hFcnt hFfree hK
  have hmul : ∀ g : H.G,
      @Continuous _ _ (ThinTopology.topology F) (ThinTopology.topology F) (fun x ↦ g * x) :=
    fun g ↦ by
      refine ThinTopology.continuous F (P.continuous_mulLeft g) fun u hu ↦ ?_
      obtain ⟨b, v, hv, rfl⟩ := mem_iUnion.mp hu
      refine mem_iUnion.mpr ⟨g * b, v, hv, ?_⟩
      rw [Ultrafilter.map_map]
      exact congrArg (fun φ ↦ v.map φ) (funext fun x ↦ mul_assoc g b x)
  have hprotect : ∀ u ∈ Dset, ∀ x : H.G, (u : Filter H.G) ≤ 𝓝 x →
      (u : Filter H.G) ≤ @nhds _ (ThinTopology.topology F) x := by
    intro u hu x hux
    rcases u.le_cofinite_or_eq_pure with hfree | ⟨y, rfl⟩
    · exact ThinTopology.le_nhds F (hSsub (Or.inr ⟨hu, hfree⟩)) hux
    · rw [Ultrafilter.coe_pure] at hux ⊢
      obtain rfl := pure_le_nhds_iff.mp hux
      exact @pure_le_nhds _ (ThinTopology.topology F) _
  have htouch3 : ∀ x y v : H.G, x ≠ y → x ≠ v → y ≠ v →
      (H.Touch x y v ↔ ∀ U V W : Set H.G,
        @IsOpen _ (ThinTopology.topology F) U →
        @IsOpen _ (ThinTopology.topology F) V →
        @IsOpen _ (ThinTopology.topology F) W → x ∈ U → y ∈ V → v ∈ W →
        (@closure _ (ThinTopology.topology F) U ∩
         @closure _ (ThinTopology.topology F) V ∩
         @closure _ (ThinTopology.topology F) W).Nonempty) := by
    intro x y v hxy hxv hyv
    rw [P.coarse_touch3_iff hxy hxv hyv]
    constructor
    · intro h U V W hU hV hW hx hy hv
      obtain ⟨U₀, S₁, hU₀, hxU₀, hS₁, _, hsub1⟩ := (ThinTopology.isOpen_iff F).mp hU x hx
      obtain ⟨V₀, S₂, hV₀, hyV₀, hS₂, _, hsub2⟩ := (ThinTopology.isOpen_iff F).mp hV y hy
      obtain ⟨W₀, S₃, hW₀, hvW₀, hS₃, _, hsub3⟩ := (ThinTopology.isOpen_iff F).mp hW v hv
      obtain ⟨z, ⟨hz1, hz2⟩, hz3⟩ := h U₀ V₀ W₀ hU₀ hV₀ hW₀ hxU₀ hyV₀ hvW₀
      rw [← ThinTopology.closure_eq F hFhits hU₀ hS₁] at hz1
      rw [← ThinTopology.closure_eq F hFhits hV₀ hS₂] at hz2
      rw [← ThinTopology.closure_eq F hFhits hW₀ hS₃] at hz3
      exact ⟨z,
        ⟨@closure_mono _ (ThinTopology.topology F) _ _ hsub1 _ hz1,
         @closure_mono _ (ThinTopology.topology F) _ _ hsub2 _ hz2⟩,
        @closure_mono _ (ThinTopology.topology F) _ _ hsub3 _ hz3⟩
    · intro h U V W hU hV hW hx hy hv
      obtain ⟨z, ⟨hz1, hz2⟩, hz3⟩ := h U V W (ThinTopology.isOpen F hU)
        (ThinTopology.isOpen F hV) (ThinTopology.isOpen F hW) hx hy hv
      have hcl_sub : ∀ A : Set H.G,
          @closure _ (ThinTopology.topology F) A ⊆ closure A := fun A a ha ↦ by
        rw [mem_closure_iff]
        intro O hO haO
        exact (@mem_closure_iff _ (ThinTopology.topology F) _ _).mp ha O
          (ThinTopology.isOpen F hO) haO
      exact ⟨z, ⟨hcl_sub U hz1, hcl_sub V hz2⟩, hcl_sub W hz3⟩
  have hthin_disA : ∀ x : H.G,
      @Tendsto _ _ (fun D ↦ P.disA D * x) (l : Filter (Finset H.G))
        (@nhds _ (ThinTopology.topology F) x) := fun x ↦
    hprotect (traceDisA x) (Or.inl (Or.inl (mem_range_self x))) x
      ((hpt_disA x).mono_left hl_le)
  have hthin_disB : ∀ x : H.G,
      @Tendsto _ _ (fun D ↦ P.disB D * x) (l : Filter (Finset H.G))
        (@nhds _ (ThinTopology.topology F) x) := fun x ↦
    hprotect (traceDisB x) (Or.inl (Or.inr (mem_range_self x))) x
      ((hpt_disB x).mono_left hl_le)
  have hthin_kill : ∀ i : H.KillIdx,
      @Tendsto _ _ (P.killW i) (l : Filter (Finset H.G))
        (@nhds _ (ThinTopology.topology F) 1) := fun i ↦
    hprotect (traceKill i) (Or.inr (mem_range_self i)) 1 ((hpt_kill i).mono_left hl_le)
  have hU_thin : @IsOpen _ (ThinTopology.topology F) {x : H.G | P.c x ⊆ {0}} :=
    ThinTopology.isOpen F P.isOpen_zeroTest
  have hR : P.Realizes (ThinTopology.topology F) :=
    ⟨fun _ hU ↦ ThinTopology.isOpen F hU, hmul, htouch3,
      fun i ↦ ⟨l, inferInstance, hthin_kill i⟩,
      ⟨l, inferInstance,
        by simpa only [mul_one] using hthin_disA 1,
        by simpa only [mul_one] using hthin_disB 1⟩⟩
  refine ⟨ThinTopology.topology F, hR, ?_⟩
  intro hcog
  let _ := ThinTopology.topology F
  let _ : TopologicalSpace (H.G ≃ₜ H.G) := compactOpenHomeoTopology H.G
  have hcomp_lim : ∀ (f : Finset H.G → H.G),
      (∀ x : H.G, Tendsto (fun D ↦ f D * x) (l : Filter (Finset H.G)) (𝓝 x)) →
      Tendsto (fun D ↦ P.realizesMulLeft hR (f D)) (l : Filter (Finset H.G))
        (𝓝 (Homeomorph.refl H.G)) := by
    intro f hf
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU hmap
    change ∀ᶠ D in (l : Filter (Finset H.G)), ∀ x ∈ K, f D * x ∈ U
    apply (eventually_all_finite (hfin K hK)).mpr
    exact fun x hx ↦ (hf x).eventually (hU.mem_nhds (hmap hx))
  have h1 := hcomp_lim P.disA hthin_disA
  have h2 := hcomp_lim P.disB hthin_disB
  have hcomp := (hcog.continuous_comp.tendsto _).comp (h2.prodMk_nhds h1)
  rw [nhds_induced, tendsto_comap_iff] at hcomp
  have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp [P.val_one]
  have hm := ContinuousMap.tendsto_nhds_compactOpen.mp hcomp {1} isCompact_singleton _ hU_thin
    (fun _ hy ↦ by obtain rfl := mem_singleton_iff.mp hy; exact h1U)
  obtain ⟨D, hD⟩ := hm.exists
  have hmem : P.disA D * (P.disB D * 1) ∈ {x : H.G | P.c x ⊆ {0}} := hD (mem_singleton 1)
  rw [mul_one] at hmem
  have hsub : P.c (P.disA D * P.disB D) ⊆ {0} := hmem
  rw [P.dis_prod D] at hsub
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
  exact absurd h10 (by decide)

end Paint

end BiHyperData

/-! ### Part 2: Five concrete `BiHyperData` instances -/

/-! #### Instance 1: `ℤ` (`Multiplicative ℤ`) -/

private def zTouch (a b c : Multiplicative ℤ) : Prop :=
  let x := Multiplicative.toAdd a
  let y := Multiplicative.toAdd b
  let z := Multiplicative.toAdd c
  x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ ∃ k : ℤ, ({x, y, z} : Finset ℤ) = {k, k + 1, k + 3}

private theorem zTouch_pair_iff (x y : ℤ) :
    (∃ z : ℤ, zTouch (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)
      (Multiplicative.ofAdd z)) ↔ (x ≠ y ∧ |y - x| ≤ 3) := by
  simp only [zTouch, toAdd_ofAdd]
  constructor
  · rintro ⟨z, hxy, _, _, k, heq⟩
    have hx : x ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
        Finset.mem_singleton, true_or]
    have hy : y ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
        Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
    refine ⟨hxy, abs_le.mpr ?_⟩
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> omega
  · rintro ⟨hxy, hle⟩
    have habs := abs_le.mp hle
    have hcases : y - x = 1 ∨ y - x = 2 ∨ y - x = 3 ∨
        y - x = -1 ∨ y - x = -2 ∨ y - x = -3 := by omega
    rcases hcases with h | h | h | h | h | h
    · refine ⟨x + 3, hxy, by omega, by omega, x, ?_⟩
      have hy : y = x + 1 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]
    · refine ⟨x - 1, hxy, by omega, by omega, x - 1, ?_⟩
      have hy : y = x + 2 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨x + 1, hxy, by omega, by omega, x, ?_⟩
      have hy : y = x + 3 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y + 3, hxy, by omega, by omega, y, ?_⟩
      have hx : x = y + 1 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y - 1, hxy, by omega, by omega, y - 1, ?_⟩
      have hx : x = y + 2 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y + 1, hxy, by omega, by omega, y, ?_⟩
      have hx : x = y + 3 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega

private theorem int_line_iso (g : ℤ ≃ ℤ) (hg0 : g 0 = 0)
    (hg_adj : ∀ x y : ℤ, |g y - g x| = 1 ↔ |y - x| = 1) :
    (∀ n : ℤ, g n = n) ∨ (∀ n : ℤ, g n = -n) := by
  have hbase : ∀ (φ : ℤ ≃ ℤ), φ 0 = 0 → φ 1 = 1 →
      (∀ x y : ℤ, |φ y - φ x| = 1 ↔ |y - x| = 1) → ∀ n : ℤ, φ n = n := by
    intro φ h0 h1 hadj
    have hstep_pos : ∀ n : ℤ, φ n = n → φ (n - 1) = n - 1 → φ (n + 1) = n + 1 := by
      intro n hn hnm1
      have ha : |φ (n + 1) - φ n| = 1 := (hadj n (n + 1)).mpr (by
        rw [add_sub_cancel_left]; decide)
      rw [hn, abs_eq (by omega : (0 : ℤ) ≤ 1)] at ha
      have hne : φ (n + 1) ≠ φ (n - 1) := φ.injective.ne (by omega)
      omega
    have hstep_neg : ∀ n : ℤ, φ n = n → φ (n + 1) = n + 1 → φ (n - 1) = n - 1 := by
      intro n hn hnp1
      have ha : |φ (n - 1) - φ n| = 1 := (hadj n (n - 1)).mpr (by
        rw [sub_sub_cancel_left]; decide)
      rw [hn, abs_eq (by omega : (0 : ℤ) ≤ 1)] at ha
      have hne : φ (n - 1) ≠ φ (n + 1) := φ.injective.ne (by omega)
      omega
    have hpos : ∀ k : ℕ, φ (k : ℤ) = (k : ℤ) ∧ φ ((k + 1 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨h0, by simpa using h1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_pos ((k + 1 : ℕ) : ℤ) ih.2 (by simpa using ih.1)
        push_cast at this ⊢; exact this
    have hm1 : φ (-1) = -1 := hstep_neg 0 h0 h1
    have hneg : ∀ k : ℕ, φ (-(k : ℤ)) = -(k : ℤ) ∧
        φ (-((k + 1 : ℕ) : ℤ)) = -((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using h0, by simpa using hm1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_neg (-((k + 1 : ℕ) : ℤ)) ih.2 (by
          have heq : -((k + 1 : ℕ) : ℤ) + 1 = -(k : ℤ) := by omega
          rw [heq]; exact ih.1)
        have heq : -((k + 1 : ℕ) : ℤ) - 1 = -((k + 2 : ℕ) : ℤ) := by omega
        rwa [heq] at this
    intro n
    cases n with
    | ofNat k => exact (hpos k).1
    | negSucc k =>
      have heq : Int.negSucc k = -((k + 1 : ℕ) : ℤ) := by omega
      rw [heq]; exact (hneg k).2
  have hg1 : g 1 = 1 ∨ g 1 = -1 := by
    have := (hg_adj 0 1).mpr (by decide)
    rw [hg0, sub_zero, abs_eq (by omega : (0 : ℤ) ≤ 1)] at this
    exact this
  rcases hg1 with h1 | h1
  · exact Or.inl (hbase g hg0 h1 hg_adj)
  · right
    let g' : ℤ ≃ ℤ := g.trans (Equiv.neg ℤ)
    have hg' : ∀ n : ℤ, g' n = n := hbase g' (by simp [g', hg0]) (by simp [g', h1])
      fun x y ↦ by
        simp only [g', Equiv.trans_apply, Equiv.neg_apply]
        have habs : |-g y - -g x| = |g y - g x| := by
          rw [sub_neg_eq_add, add_comm, ← sub_eq_add_neg, abs_sub_comm]
        rw [habs]
        exact hg_adj x y
    intro n
    have := hg' n
    change -g n = n at this
    omega

private theorem zTouch_rigid (f : Multiplicative ℤ ≃ Multiplicative ℤ)
    (hf : ∀ a b c, zTouch (f a) (f b) (f c) ↔ zTouch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative ℤ) := by
  let g : ℤ ≃ ℤ :=
    { toFun := fun n ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd n))
      invFun := fun n ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd n))
      left_inv := fun n ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun n ↦ by simp }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hg_touch : ∀ x y z : ℤ,
      zTouch (Multiplicative.ofAdd (g x)) (Multiplicative.ofAdd (g y))
        (Multiplicative.ofAdd (g z)) ↔
      zTouch (Multiplicative.ofAdd x) (Multiplicative.ofAdd y) (Multiplicative.ofAdd z) :=
    fun x y z ↦ by
      simpa [g] using hf (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)
        (Multiplicative.ofAdd z)
  have hg_pair : ∀ x y : ℤ, (g x ≠ g y ∧ |g y - g x| ≤ 3) ↔ (x ≠ y ∧ |y - x| ≤ 3) := by
    intro x y
    rw [← zTouch_pair_iff, ← zTouch_pair_iff]
    constructor
    · rintro ⟨w, hw⟩
      refine ⟨g.symm w, (hg_touch x y (g.symm w)).mp ?_⟩
      simpa using hw
    · rintro ⟨z, hz⟩
      exact ⟨g z, (hg_touch x y z).mpr hz⟩
  have hcard : ∀ x y : ℤ, x ≠ y → |y - x| ≤ 3 →
      (((Finset.Icc (x - 3) (x + 3)).filter
        fun w ↦ w ≠ x ∧ w ≠ y ∧ |w - x| ≤ 3 ∧ |w - y| ≤ 3).card = 4 ↔ |y - x| = 1) := by
    intro x y hne hle
    let S (d : ℤ) : Finset ℤ :=
      (Finset.Icc (-3 : ℤ) 3).filter fun u ↦ u ≠ 0 ∧ u ≠ d ∧ |u| ≤ 3 ∧ |u - d| ≤ 3
    have hbij : ((Finset.Icc (x - 3) (x + 3)).filter
        fun w ↦ w ≠ x ∧ w ≠ y ∧ |w - x| ≤ 3 ∧ |w - y| ≤ 3).card = (S (y - x)).card := by
      refine Finset.card_bij (fun w _ ↦ w - x) ?_ ?_ ?_
      · intro w hw
        simp only [Finset.mem_filter, Finset.mem_Icc, S] at hw ⊢
        refine ⟨⟨by omega, by omega⟩, by omega, by omega, hw.2.2.2.1, ?_⟩
        simpa [sub_sub_sub_cancel_right] using hw.2.2.2.2
      · intro a _ b _ hab; omega
      · intro u hu
        simp only [Finset.mem_filter, Finset.mem_Icc, S] at hu
        refine ⟨u + x, ?_, by omega⟩
        simp only [Finset.mem_filter, Finset.mem_Icc]
        refine ⟨⟨by omega, by omega⟩, by omega, by omega, ?_, ?_⟩
        · simpa using hu.2.2.2.1
        · have : u + x - y = u - (y - x) := by omega
          rw [this]; exact hu.2.2.2.2
    rw [hbij]
    have habs := abs_le.mp hle
    have hcases : y - x = 1 ∨ y - x = 2 ∨ y - x = 3 ∨
        y - x = -1 ∨ y - x = -2 ∨ y - x = -3 := by omega
    rcases hcases with h | h | h | h | h | h <;> rw [h] <;> decide
  have hg_adj : ∀ x y : ℤ, |g y - g x| = 1 ↔ |y - x| = 1 := by
    have fwd : ∀ (φ : ℤ ≃ ℤ),
        (∀ x y, (φ x ≠ φ y ∧ |φ y - φ x| ≤ 3) ↔ (x ≠ y ∧ |y - x| ≤ 3)) →
        ∀ x y : ℤ, |y - x| = 1 → |φ y - φ x| = 1 := by
      intro φ hφ x y hxy
      have habs := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp hxy
      have hne : x ≠ y := by omega
      have hle : |y - x| ≤ 3 := by rw [hxy]; decide
      have hφxy := (hφ x y).mpr ⟨hne, hle⟩
      rw [← hcard (φ x) (φ y) hφxy.1 hφxy.2]
      have h4 := (hcard x y hne hle).mpr hxy
      rw [← h4]
      refine Finset.card_bij (fun w _ ↦ φ.symm w) ?_ (fun _ _ _ _ h ↦ φ.symm.injective h) ?_
      · intro w hw
        simp only [Finset.mem_filter, Finset.mem_Icc] at hw ⊢
        have hwx := (hφ x (φ.symm w)).mp
          (by simpa using ⟨hw.2.1.symm, hw.2.2.2.1⟩)
        have hwy := (hφ y (φ.symm w)).mp
          (by simpa using ⟨hw.2.2.1.symm, hw.2.2.2.2⟩)
        have hwx_le := abs_le.mp hwx.2
        exact ⟨⟨by omega, by omega⟩, hwx.1.symm, hwy.1.symm, hwx.2, hwy.2⟩
      · intro u hu
        simp only [Finset.mem_filter, Finset.mem_Icc] at hu
        refine ⟨φ u, ?_, φ.symm_apply_apply u⟩
        simp only [Finset.mem_filter, Finset.mem_Icc]
        have hux := (hφ x u).mpr ⟨hu.2.1.symm, hu.2.2.2.1⟩
        have huy := (hφ y u).mpr ⟨hu.2.2.1.symm, hu.2.2.2.2⟩
        have hux_le := abs_le.mp hux.2
        exact ⟨⟨by omega, by omega⟩, hux.1.symm, huy.1.symm, hux.2, huy.2⟩
    intro x y
    refine ⟨fun h ↦ ?_, fwd g hg_pair x y⟩
    have hinv : ∀ a b, (g.symm a ≠ g.symm b ∧ |g.symm b - g.symm a| ≤ 3) ↔
        (a ≠ b ∧ |b - a| ≤ 3) :=
      fun a b ↦ by simpa using (hg_pair (g.symm a) (g.symm b)).symm
    simpa using fwd g.symm hinv (g x) (g y) h
  rcases int_line_iso g hg0 hg_adj with hid | hneg
  · ext x
    simpa [g] using hid (Multiplicative.toAdd x)
  · exfalso
    have h013 : zTouch (Multiplicative.ofAdd (0 : ℤ)) (Multiplicative.ofAdd 1)
        (Multiplicative.ofAdd 3) := by
      simp only [zTouch, toAdd_ofAdd]
      exact ⟨by omega, by omega, by omega, 0, by decide⟩
    have himg := (hg_touch 0 1 3).mpr h013
    rw [hneg 0, hneg 1, hneg 3] at himg
    simp only [zTouch, toAdd_ofAdd] at himg
    obtain ⟨_, _, _, k, heq⟩ := himg
    have h0 : (0 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp
    have h1 : (-1 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp
    have h3 : (-3 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h0 h1 h3
    omega

private def ZData : BiHyperData where
  G := Multiplicative ℤ
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := Countable.of_equiv ℤ Multiplicative.ofAdd
  instInf := inferInstance
  Touch := zTouch
  touch_ne a b c h := by
    refine ⟨fun heq ↦ h.1 (congrArg Multiplicative.toAdd heq),
      fun heq ↦ h.2.1 (congrArg Multiplicative.toAdd heq),
      fun heq ↦ h.2.2.1 (congrArg Multiplicative.toAdd heq)⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, k, heq⟩ := h
    refine ⟨h1.symm, h3, h2, k, ?_⟩
    rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_left_comm]
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, k, heq⟩ := h
    refine ⟨h2, h1, h3.symm, k, ?_⟩
    rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_comm]
  touch_left g a b c := by
    simp only [zTouch, toAdd_mul, ne_eq, add_right_inj]
    constructor
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k - Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (Multiplicative.toAdd g + w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + k, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  touch_right g a b c := by
    simp only [zTouch, toAdd_mul, ne_eq, add_left_inj]
    constructor
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k - Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w + Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k + Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  connected P hP a b := by
    have hstep : ∀ n : ℤ, P (Multiplicative.ofAdd n) ↔ P (Multiplicative.ofAdd (n + 1)) := fun n ↦
      hP _ _ ⟨Multiplicative.ofAdd (n + 3), by
        simp only [zTouch, toAdd_ofAdd]
        exact ⟨by omega, by omega, by omega, n, rfl⟩⟩
    have h0 : ∀ n : ℤ, P (Multiplicative.ofAdd n) ↔ P (Multiplicative.ofAdd 0) := by
      intro n
      induction n using Int.induction_on with
      | zero => rfl
      | succ k ih => exact (hstep k).symm.trans ih
      | pred k ih =>
        have := hstep (-↑k - 1)
        have heq : (-↑k - 1 : ℤ) + 1 = -↑k := by omega
        rw [heq] at this
        exact this.trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) + 10
    let w : Multiplicative ℤ := Multiplicative.ofAdd (M : ℤ)
    have hfar : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ Multiplicative.toAdd (t * w) - Multiplicative.toAdd d := by
      intro t ht d hd
      have ht_le : (Multiplicative.toAdd t).natAbs ≤
          T.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) :=
        Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).natAbs) ht
      have hd_le : (Multiplicative.toAdd d).natAbs ≤
          D.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) :=
        Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).natAbs) hd
      simp only [toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun _ _ h ↦ h, fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ d₂ _ htouch ↦ ?_⟩
    · have hswap : zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, k, heq⟩ := htouch
        exact ⟨h2, h1, h3.symm, k, by rw [← heq]; ext u; simp [or_comm]⟩
      have hpair := (zTouch_pair_iff (Multiplicative.toAdd (t₁ * w)) (Multiplicative.toAdd d)).mp
        ⟨Multiplicative.toAdd (t₂ * w), by simpa using hswap⟩
      have habs := abs_le.mp hpair.2
      have := hfar t₁ ht₁ d hd
      omega
    · have hpair := (zTouch_pair_iff (Multiplicative.toAdd (t * w)) (Multiplicative.toAdd d₁)).mp
        ⟨Multiplicative.toAdd d₂, by simpa using htouch⟩
      have habs := abs_le.mp hpair.2
      have := hfar t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (zTouch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim

/-! #### Shared pairwise-degree helpers -/

private theorem card_witness_eq {α : Type*} {R : α → α → α → Prop}
    (f : α ≃ α) (hf : ∀ a b c, R (f a) (f b) (f c) ↔ R a b c)
    {x y : α} {S T : Finset α}
    (hS : ∀ w, w ∈ S ↔ R x y w) (hT : ∀ w, w ∈ T ↔ R (f x) (f y) w) :
    S.card = T.card := by
  refine Finset.card_bij (fun w _ ↦ f w) ?_ (fun _ _ _ _ h ↦ f.injective h) ?_
  · intro w hw; exact (hT _).mpr ((hf x y w).mpr ((hS w).mp hw))
  · intro u hu
    refine ⟨f.symm u, (hS _).mpr ?_, f.apply_symm_apply u⟩
    have := (hT u).mp hu
    rwa [← f.apply_symm_apply u, hf] at this

private theorem not_card_witness_le {α : Type*} {R : α → α → α → Prop}
    (f : α ≃ α) (hf : ∀ a b c, R (f a) (f b) (f c) ↔ R a b c)
    {x y : α} {S T : Finset α}
    (hS : ∀ w ∈ S, R x y w) (hT : ∀ w, R (f x) (f y) w → w ∈ T)
    (hlt : T.card < S.card) : False := by
  have hle : S.card ≤ T.card :=
    Finset.card_le_card_of_injOn f (fun w hw ↦ hT (f w) ((hf x y w).mpr (hS w hw)))
      (fun _ _ _ _ h ↦ f.injective h)
  omega

private theorem countable_finsupp_nat {α : Type*} [Countable α] [Zero α] :
    Countable (ℕ →₀ α) := by
  classical
  refine Function.Injective.countable
    (f := fun g : ℕ →₀ α ↦ g.support.image fun k ↦ (k, g k)) ?_
  intro g₁ g₂ h
  dsimp only at h
  ext k
  by_cases h1 : g₁ k = 0
  · by_cases h2 : g₂ k = 0
    · exact h1.trans h2.symm
    · have hmem : (k, g₂ k) ∈ g₂.support.image fun n ↦ (n, g₂ n) :=
        Finset.mem_image.mpr ⟨k, Finsupp.mem_support_iff.mpr h2, rfl⟩
      rw [← h] at hmem
      obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
      obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
      exact absurd (hv.symm.trans h1) h2
  · have hmem : (k, g₁ k) ∈ g₁.support.image fun n ↦ (n, g₁ n) :=
      Finset.mem_image.mpr ⟨k, Finsupp.mem_support_iff.mpr h1, rfl⟩
    rw [h] at hmem
    obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
    obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
    exact hv.symm

private def kIdx (n j : ℕ) : ℕ := (n + 3) ^ 2 + j

private theorem kIdx_inj {n₁ j₁ n₂ j₂ : ℕ} (h₁ : j₁ < n₁ + 3) (h₂ : j₂ < n₂ + 3)
    (heq : kIdx n₁ j₁ = kIdx n₂ j₂) : n₁ = n₂ ∧ j₁ = j₂ := by
  unfold kIdx at heq
  have hn : n₁ = n₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt <;> nlinarith
  subst hn
  exact ⟨rfl, by omega⟩

private theorem lt_two_mul_kIdx (n j : ℕ) : n < 2 * kIdx n j := by
  unfold kIdx; nlinarith

/-! #### Instance 2: `⨁ ℤ/2` (`Multiplicative (ℕ →₀ ZMod 2)`) -/

private abbrev B2 := ℕ →₀ ZMod 2

private def e2 (n : ℕ) : B2 := Finsupp.single n (1 : ZMod 2)

private theorem b2_add_self (x : B2) : x + x = 0 := by
  ext n; simp only [Finsupp.coe_add, Pi.add_apply, Finsupp.coe_zero, Pi.zero_apply]
  generalize x n = a; fin_cases a <;> decide

private theorem zmod2_eq_one {a : ZMod 2} (h : a ≠ 0) : a = 1 := by
  fin_cases a
  · exact (h rfl).elim
  · rfl

private theorem b2_eq_e2_of_card_one {v : B2} (h : v.support.card = 1) : ∃ n, v = e2 n := by
  obtain ⟨n, hn⟩ := Finset.card_eq_one.mp h
  refine ⟨n, ?_⟩
  ext k
  by_cases hkn : k = n
  · subst hkn
    have hmem : k ∈ v.support := by rw [hn]; simp only [Finset.mem_singleton]
    simp only [zmod2_eq_one (Finsupp.mem_support_iff.mp hmem), e2, Finsupp.single_eq_same]
  · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
      not_false_eq_true]
    simp only [Finsupp.mem_support_iff, not_not] at hnot
    simp only [hnot, e2, ne_eq, Ne.symm hkn, not_false_eq_true, Finsupp.single_eq_of_ne']

private def b2Edge (u v w : B2) : Prop :=
  ∃ (g : B2) (n j : ℕ), j < n + 3 ∧
    ({u, v, w} : Finset B2) = {g, g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)}

private def b2Touch (a b c : Multiplicative B2) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ b2Edge (Multiplicative.toAdd a) (Multiplicative.toAdd b)
    (Multiplicative.toAdd c)

private theorem b2_triple_supp {n j : ℕ} :
    (e2 n).support = {n} ∧
    (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : (e2 n).support = {n} := Finsupp.support_single n (by decide)
  have h2 : (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e2, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm1 : 2 * kIdx n j = m <;> by_cases hm2 : 2 * kIdx n j + 1 = m <;>
      simp_all; omega
  have h3 : (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e2, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm0 : n = m <;> by_cases hm1 : 2 * kIdx n j = m <;>
      by_cases hm2 : 2 * kIdx n j + 1 = m <;> simp_all <;> omega
  exact ⟨h1, h2, h3⟩

private theorem b2_triple_cards {n j : ℕ} :
    (e2 n).support.card = 1 ∧
    (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support.card = 2 ∧
    (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support.card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h2, h3⟩ := @b2_triple_supp n j
  rw [h1, h2, h3]
  refine ⟨by simp, ?_, ?_⟩
  · rw [Finset.card_pair (by omega)]
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem b2_pair_cases {g u v w : B2} {n j : ℕ}
    (hne : u ≠ v)
    (heq : ({u, v, w} : Finset B2) =
      {g, g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)}) :
    (u + v = e2 n ∧ ({u, v} : Finset B2) = {g, g + e2 n} ∧
      w = g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) ∨
    (u + v = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) ∧
      ({u, v} : Finset B2) = {g, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} ∧
      w = g + e2 n) ∨
    (u + v = e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) ∧
      ({u, v} : Finset B2) = {g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} ∧
      w = g) := by
  set A := g
  set B := g + e2 n
  set C := g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  have hlt := lt_two_mul_kIdx n j
  have hAB : A + B = e2 n := by simp only [← add_assoc, b2_add_self, zero_add, A, B]
  have hAC : A + C = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
    simp only [← add_assoc, b2_add_self, zero_add, A, C]
  have hBC : B + C = e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
    have : (g + e2 n) + (g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        (g + g) + e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by abel
    rw [this, b2_add_self, zero_add]
  have hu : u ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hw : w ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  have hA : A ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hw hA hB hC
  have hneAB : A ≠ B := fun h ↦ by
    have := congrArg (fun x ↦ A + x) h; rw [b2_add_self, hAB] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).1, zero_ne_one] at hc
  have hneAC : A ≠ C := fun h ↦ by
    have := congrArg (fun x ↦ A + x) h; rw [b2_add_self, hAC] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.1,
        OfNat.zero_ne_ofNat] at hc
  have hneBC : B ≠ C := fun h ↦ by
    have := congrArg (fun x ↦ B + x) h; rw [b2_add_self, hBC] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.2,
        OfNat.zero_ne_ofNat] at hc
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left; refine ⟨hAB, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; left; refine ⟨hAC, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · left; refine ⟨by rw [add_comm, hAB], by rw [Finset.pair_comm], ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; refine ⟨hBC, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; left; refine ⟨by rw [add_comm, hAC], by rw [Finset.pair_comm], ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; refine ⟨by rw [add_comm, hBC], by rw [Finset.pair_comm], ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem b2_deg_en (n : ℕ) :
    let S : Finset B2 :=
      ((Finset.range (n + 3)).image fun j ↦ e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) ∪
      ((Finset.range (n + 3)).image fun j ↦ e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1))
    (∀ w, w ∈ S ↔ b2Edge 0 (e2 n) w) ∧ S.card = 2 * (n + 3) := by
  intro S
  set S₁ := (Finset.range (n + 3)).image fun j ↦ e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  set S₂ := (Finset.range (n + 3)).image fun j ↦ e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  have hne : (0 : B2) ≠ e2 n := fun h ↦ by
    have := congrArg (fun x : B2 ↦ x.support.card) h
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).1,
        zero_ne_one] at this
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h1
        exact ⟨0, n, j, Finset.mem_range.mp hj, by simp⟩
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h2
        refine ⟨e2 n, n, j, Finset.mem_range.mp hj, ?_⟩
        rw [b2_add_self, Finset.insert_comm]
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b2_pair_cases hne heq with ⟨hsum, hpair, rfl⟩ | ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩
      · rw [zero_add] at hsum
        have hm : n = m := by
          have := congrArg (fun x : B2 ↦ x.support) hsum
          rw [(@b2_triple_supp n 0).1, (@b2_triple_supp m 0).1] at this
          exact Finset.singleton_injective this
        subst hm
        have hg : g = 0 ∨ g = e2 n := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        rcases hg with rfl | rfl
        · exact Finset.mem_union_left _ (Finset.mem_image.mpr
            ⟨j, Finset.mem_range.mpr hj, by simp⟩)
        · exact Finset.mem_union_right _ (Finset.mem_image.mpr
            ⟨j, Finset.mem_range.mpr hj, rfl⟩)
      · exfalso
        rw [zero_add] at hsum
        have := congrArg (fun x : B2 ↦ x.support.card) hsum
        rw [(@b2_triple_cards n 0).1, (@b2_triple_cards m j).2.1] at this
        omega
      · exfalso
        rw [zero_add] at hsum
        have := congrArg (fun x : B2 ↦ x.support.card) hsum
        rw [(@b2_triple_cards n 0).1, (@b2_triple_cards m j).2.2] at this
        omega
  · have hdisj : Disjoint S₁ S₂ := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨j₁, _, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨j₂, _, h2⟩ := Finset.mem_image.mp hx2
      have := congrArg (fun y : B2 ↦ y.support.card) h2
      rw [(@b2_triple_cards n j₁).2.1, (@b2_triple_cards n j₂).2.2] at this
      omega
    have hcard1 : S₁.card = n + 3 := by
      rw [Finset.card_image_of_injOn, Finset.card_range]
      intro j₁ hj₁ j₂ hj₂ heq
      have hsupp := congrArg (fun y : B2 ↦ y.support) heq
      rw [(@b2_triple_supp n j₁).2.1, (@b2_triple_supp n j₂).2.1] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hk : kIdx n j₁ = kIdx n j₂ := by omega
      exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2
    have hcard2 : S₂.card = n + 3 := by
      rw [Finset.card_image_of_injOn, Finset.card_range]
      intro j₁ hj₁ j₂ hj₂ heq
      have hsupp := congrArg (fun y : B2 ↦ y.support) heq
      rw [(@b2_triple_supp n j₁).2.2, (@b2_triple_supp n j₂).2.2] at hsupp
      have hlt₁ := lt_two_mul_kIdx n j₁
      have hlt₂ := lt_two_mul_kIdx n j₂
      have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false, or_true]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hk : kIdx n j₁ = kIdx n j₂ := by omega
      exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2
    rw [Finset.card_union_of_disjoint hdisj, hcard1, hcard2]
    omega

private theorem b2_deg_other {v : B2} (hv0 : v ≠ 0) (hv1 : v.support.card ≠ 1) :
    ∃ T : Finset B2, (∀ w, b2Edge 0 v w → w ∈ T) ∧ T.card ≤ 2 := by
  by_cases hex : ∃ w, b2Edge 0 v w
  · obtain ⟨w₀, g₀, n₀, j₀, hj₀, heq₀⟩ := hex
    rcases b2_pair_cases hv0.symm heq₀ with ⟨hsum₀, _, _⟩ | ⟨hsum₀, _, _⟩ | ⟨hsum₀, _, _⟩
    · exfalso; rw [zero_add] at hsum₀
      exact hv1 (by rw [hsum₀]; exact (@b2_triple_cards n₀ j₀).1)
    · refine ⟨{e2 n₀, v + e2 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b2_pair_cases hv0.symm heq with ⟨hsum, _, _⟩ | ⟨hsum, hpair, rfl⟩ | ⟨hsum, _, _⟩
      · exfalso; rw [zero_add] at hsum
        exact hv1 (by rw [hsum]; exact (@b2_triple_cards n j).1)
      · rw [zero_add] at hsum hsum₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b2_triple_supp n j).2.1, ← (@b2_triple_supp n₀ j₀).2.1, ← hsum, hsum₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        have hg : g = 0 ∨ g = v := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        rcases hg with rfl | rfl <;> simp
      · exfalso; rw [zero_add] at hsum hsum₀
        have := congrArg (fun x : B2 ↦ x.support.card) (hsum₀.symm.trans hsum)
        rw [(@b2_triple_cards n₀ j₀).2.1, (@b2_triple_cards n j).2.2] at this
        omega
    · refine ⟨{e2 n₀, e2 (2 * kIdx n₀ j₀) + e2 (2 * kIdx n₀ j₀ + 1)}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b2_pair_cases hv0.symm heq with ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩ | ⟨hsum, hpair, hw⟩
      · exfalso; rw [zero_add] at hsum
        exact hv1 (by rw [hsum]; exact (@b2_triple_cards n j).1)
      · exfalso; rw [zero_add] at hsum hsum₀
        have := congrArg (fun x : B2 ↦ x.support.card) (hsum₀.symm.trans hsum)
        rw [(@b2_triple_cards n₀ j₀).2.2, (@b2_triple_cards n j).2.1] at this
        omega
      · rw [zero_add] at hsum hsum₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b2_triple_supp n j).2.2, ← (@b2_triple_supp n₀ j₀).2.2, ← hsum, hsum₀]
        have hlt := lt_two_mul_kIdx n j
        have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have hmin1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        have hmin2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) :=
          hsupp.symm ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmin1 hmin2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        have hk : kIdx n j = kIdx n j₀ := by omega
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ hk
        have h0mem : (0 : B2) ∈
            ({g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} : Finset B2) :=
          hpair ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at h0mem
        rcases h0mem with h | h
        · have hg : g = e2 n := by
            have := congrArg (fun x ↦ x + e2 n) h
            simpa [add_assoc, b2_add_self] using this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
        · have hg : g = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
            have := congrArg (fun x ↦ x + (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1))) h
            have hlhs : g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) +
                (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) = g := by
              rw [add_assoc g, add_assoc g, b2_add_self, add_zero]
            rw [hlhs, zero_add] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · refine ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp⟩

private theorem b2Edge_ne {u v w : B2} (h : b2Edge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨a, n, j, _, heq⟩ := h
  have hne1 : a ≠ a + e2 n := fun he ↦ by
    have := congrArg (fun z ↦ a + z) he
    rw [b2_add_self, ← add_assoc, b2_add_self, zero_add] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).1,
        zero_ne_one] at this
  have hne2 : a ≠ a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := fun he ↦ by
    have := congrArg (fun z ↦ a + z) he
    have hlhs : a + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
      rw [← add_assoc, ← add_assoc, b2_add_self, zero_add]
    rw [b2_add_self, hlhs] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.1,
        OfNat.zero_ne_ofNat] at this
  have hne3 : a + e2 n ≠ a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := fun he ↦ by
    have := congrArg (fun z ↦ (a + e2 n) + z) he
    have hlhs : (a + e2 n) + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
      have : (a + e2 n) + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
          (a + a) + e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by abel
      rw [this, b2_add_self, zero_add]
    rw [b2_add_self, hlhs] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.2,
        OfNat.zero_ne_ofNat] at this
  have h3 : ({u, v, w} : Finset B2).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset B2).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset B2).card ≤ 2 := by
      have he' : ({u, v, u} : Finset B2) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he']; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset B2).card ≤ 2 := by
      have he' : ({u, v, v} : Finset B2) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he']; exact Finset.card_le_two
    omega

private theorem b2Touch_rigid (f : Multiplicative B2 ≃ Multiplicative B2)
    (hf : ∀ a b c, b2Touch (f a) (f b) (f c) ↔ b2Touch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative B2) := by
  let g : B2 ≃ B2 :=
    { toFun := fun x ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd x))
      invFun := fun x ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd x))
      left_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun x ↦ by simp }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hEdge_trans : ∀ d u v w : B2, b2Edge (d + u) (d + v) (d + w) ↔ b2Edge u v w := by
    intro d u v w
    have hdd : ∀ p : B2, d + (d + p) = p := fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, d + p = q ↔ p = d + q := fun p q ↦
      ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor <;> rintro ⟨a, n, j, hj, heq⟩ <;> refine ⟨d + a, n, j, hj, ?_⟩ <;>
      (ext x; have hx := Finset.ext_iff.mp heq (d + x)
       simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
       simpa [add_assoc, hinj, hdd] using hx)
  have hg_edge : ∀ u v w : B2, b2Edge (g u) (g v) (g w) ↔ b2Edge u v w := by
    intro u v w
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := b2Edge_ne h
      exact ((hf _ _ _).mp ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
        fun he ↦ h2 (congrArg Multiplicative.toAdd he),
        fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := b2Edge_ne h
      exact ((hf _ _ _).mpr ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
        fun he ↦ h2 (congrArg Multiplicative.toAdd he),
        fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩).2.2.2
  have hstep : ∀ x : B2, ∀ n : ℕ, g (x + e2 n) = g x + e2 n := by
    intro x n
    let φ : B2 ≃ B2 := (Equiv.addLeft x).trans (g.trans (Equiv.addLeft (g x)))
    have hφ_edge : ∀ a b c, b2Edge (φ a) (φ b) (φ c) ↔ b2Edge a b c := fun a b c ↦ by
      change b2Edge (g x + g (x + a)) (g x + g (x + b)) (g x + g (x + c)) ↔ b2Edge a b c
      rw [hEdge_trans, hg_edge, hEdge_trans]
    have hφ0 : φ 0 = 0 := by simp only [Equiv.trans_apply, Equiv.coe_addLeft, add_zero,
        b2_add_self, φ]
    set v := φ (e2 n)
    have hv0 : v ≠ 0 := by
      rw [← hφ0]
      exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z : B2 ↦ z.support.card) h
        simp only [(@b2_triple_cards n 0).1, Finsupp.support_zero, Finset.card_empty,
            one_ne_zero] at this
    have hv1 : v.support.card = 1 := by
      by_contra hne1
      obtain ⟨T, hT, hTle⟩ := b2_deg_other hv0 hne1
      obtain ⟨hS, hScard⟩ := b2_deg_en n
      exact not_card_witness_le φ hφ_edge (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa [hφ0, v] using hw)) (by omega)
    obtain ⟨m, hm⟩ := b2_eq_e2_of_card_one hv1
    have hcard_eq : 2 * (n + 3) = 2 * (m + 3) := by
      obtain ⟨hSn, hcn⟩ := b2_deg_en n
      obtain ⟨hSm, hcm⟩ := b2_deg_en m
      rw [← hcn, ← hcm]
      exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
    have hnm : n = m := by omega
    subst hnm
    have hgx : g x + g (x + e2 n) = e2 n := hm
    have := congrArg (fun z ↦ g x + z) hgx
    simpa [← add_assoc, b2_add_self] using this
  have hgid : ∀ x : B2, g x = x := by
    intro x
    induction x using Finsupp.induction with
    | zero => exact hg0
    | single_add a b f ha hb ih =>
      have hb1 : b = 1 := zmod2_eq_one hb
      subst hb1
      rw [add_comm]
      change g (f + e2 a) = f + e2 a
      rw [hstep f a, ih]
  exact Equiv.ext fun x ↦ by simpa [g] using hgid (Multiplicative.toAdd x)

private def BoolSumData : BiHyperData where
  G := Multiplicative B2
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @Countable.of_equiv B2 _ countable_finsupp_nat Multiplicative.ofAdd
  instInf := Infinite.of_injective (fun n ↦ Multiplicative.ofAdd (e2 n)) fun m n h ↦ by
    have := congrArg (fun x ↦ (Multiplicative.toAdd x).support) h
    simp only [toAdd_ofAdd, (@b2_triple_supp m 0).1, (@b2_triple_supp n 0).1] at this
    exact Finset.singleton_injective this
  Touch := b2Touch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, hj, by rw [← heq]; ext x; simp [or_left_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, hj, by rw [← heq]; ext x; simp [or_comm]⟩
  touch_left g a b c := by
    simp only [b2Touch, toAdd_mul, ne_eq, mul_right_inj]
    have hdd : ∀ p : B2, Multiplicative.toAdd g + (Multiplicative.toAdd g + p) = p :=
      fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, Multiplicative.toAdd g + p = q ↔ p = Multiplicative.toAdd g + q :=
      fun p q ↦ ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor
    · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa [add_assoc, hinj, hdd] using hx
    · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa [add_assoc, hinj, hdd] using hx
  touch_right g a b c := by
    have h1 : a * g = g * a := mul_comm a g
    have h2 : b * g = g * b := mul_comm b g
    have h3 : c * g = g * c := mul_comm c g
    rw [h1, h2, h3]
    simp only [b2Touch, toAdd_mul, ne_eq, mul_right_inj]
    have hdd : ∀ p : B2, Multiplicative.toAdd g + (Multiplicative.toAdd g + p) = p :=
      fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, Multiplicative.toAdd g + p = q ↔ p = Multiplicative.toAdd g + q :=
      fun p q ↦ ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor
    · rintro ⟨ha, hb, hc, u, n, j, hj, heq⟩
      refine ⟨ha, hb, hc, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa [add_assoc, hinj, hdd] using hx
    · rintro ⟨ha, hb, hc, u, n, j, hj, heq⟩
      refine ⟨ha, hb, hc, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa [add_assoc, hinj, hdd] using hx
  connected P hP a b := by
    have hstep : ∀ x : B2, ∀ n : ℕ,
        P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd (x + e2 n)) := by
      intro x n
      refine hP _ _ ⟨Multiplicative.ofAdd (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)), ?_⟩
      have hne1 : x ≠ x + e2 n := fun h ↦ by
        have := congrArg (fun z ↦ x + z) h
        rw [b2_add_self, ← add_assoc, b2_add_self, zero_add] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).1,
            zero_ne_one] at this
      have hne2 : x ≠ x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := fun h ↦ by
        have := congrArg (fun z ↦ x + z) h
        have hlhs : x + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
            e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by
          rw [← add_assoc, ← add_assoc, b2_add_self, zero_add]
        rw [b2_add_self, hlhs] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).2.1,
            OfNat.zero_ne_ofNat] at this
      have hne3 : x + e2 n ≠ x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := fun h ↦ by
        have := congrArg (fun z ↦ (x + e2 n) + z) h
        have hlhs : (x + e2 n) + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
            e2 n + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by
          have : (x + e2 n) + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
              (x + x) + e2 n + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by abel
          rw [this, b2_add_self, zero_add]
        rw [b2_add_self, hlhs] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).2.2,
            OfNat.zero_ne_ofNat] at this
      exact ⟨fun h ↦ hne1 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne2 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne3 (congrArg Multiplicative.toAdd h),
        x, n, 0, by omega, rfl⟩
    have h0 : ∀ x : B2, P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd 0) := by
      intro x
      induction x using Finsupp.induction with
      | zero => rfl
      | single_add n b f _ hb ih =>
        have hb1 : b = 1 := zmod2_eq_one hb
        subst hb1
        rw [add_comm]
        exact (hstep f n).symm.trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) + 1
    let w0 : B2 := e2 M + e2 (M + 1) + e2 (M + 2) + e2 (M + 3)
    let w : Multiplicative B2 := Multiplicative.ofAdd w0
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
        4 ≤ (Multiplicative.toAdd (t * w) + Multiplicative.toAdd d).support.card := by
      intro t ht d hd
      have ht_lt : ∀ k ∈ (Multiplicative.toAdd t).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd t).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd t).support.sup id + 1 ≤
            T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) ht
        omega
      have hd_lt : ∀ k ∈ (Multiplicative.toAdd d).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd d).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd d).support.sup id + 1 ≤
            D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) hd
        omega
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆
          (Multiplicative.toAdd (t * w) + Multiplicative.toAdd d).support := by
        intro k hk
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        have htk : Multiplicative.toAdd t k = 0 := by
          by_contra h; exact absurd (ht_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        have hdk : Multiplicative.toAdd d k = 0 := by
          by_contra h; exact absurd (hd_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        rw [Finsupp.mem_support_iff]
        simp only [toAdd_mul, toAdd_ofAdd, w, w0, Finsupp.coe_add, Pi.add_apply, htk, hdk,
          zero_add, add_zero, e2, Finsupp.single_apply]
        rcases hk with rfl | rfl | rfl | rfl <;> split_ifs <;> first | omega | decide
      have h4 : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp),
          Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
      exact h4 ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : Multiplicative B2, b2Touch a b c →
        (Multiplicative.toAdd a + Multiplicative.toAdd b).support.card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, _, heq⟩
      have hne : Multiplicative.toAdd a ≠ Multiplicative.toAdd b :=
        fun h ↦ hab (Multiplicative.toAdd.injective h)
      rcases b2_pair_cases hne heq with ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩
      · rw [hsum, (@b2_triple_cards n j).1]; omega
      · rw [hsum, (@b2_triple_cards n j).2.1]; omega
      · rw [hsum, (@b2_triple_cards n j).2.2]
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ ?_, fun _ _ h ↦ h,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have := hcard4 t ht (t * w) hm
      rw [b2_add_self, Finsupp.support_zero, Finset.card_empty] at this
      omega
    · have hswap : b2Touch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, hj, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (b2Touch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim

/-! #### Instance 3: `⨁ ℤ/3` (`Multiplicative (ℕ →₀ ZMod 3)`) -/

private abbrev B3 := ℕ →₀ ZMod 3

private def e3 (n : ℕ) : B3 := Finsupp.single n (1 : ZMod 3)

private theorem zmod3_cases {a : ZMod 3} (h : a ≠ 0) : a = 1 ∨ a = 2 := by
  fin_cases a
  · exact (h rfl).elim
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem b3_eq_single_of_card_one {v : B3} (h : v.support.card = 1) :
    ∃ n, v = e3 n ∨ v = -e3 n := by
  obtain ⟨n, hn⟩ := Finset.card_eq_one.mp h
  refine ⟨n, ?_⟩
  have hmem : n ∈ v.support := by rw [hn]; simp only [Finset.mem_singleton]
  rcases zmod3_cases (Finsupp.mem_support_iff.mp hmem) with h1 | h2
  · left; ext k
    by_cases hkn : k = n
    · subst hkn; simp only [h1, e3, Finsupp.single_eq_same]
    · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
        not_false_eq_true]
      simp only [Finsupp.mem_support_iff, not_not] at hnot
      simp only [hnot, e3, ne_eq, Ne.symm hkn, not_false_eq_true, Finsupp.single_eq_of_ne']
  · right; ext k
    by_cases hkn : k = n
    · subst hkn
      simp only [Finsupp.coe_neg, Pi.neg_apply, e3, Finsupp.single_eq_same, h2]
      decide
    · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
        not_false_eq_true]
      simp only [Finsupp.mem_support_iff, not_not] at hnot
      simp [e3, Ne.symm hkn, hnot]

private def b3Edge (u v w : B3) : Prop :=
  ∃ (g : B3) (n j : ℕ), j < n + 3 ∧
    ({u, v, w} : Finset B3) = {g, g + e3 n, g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)}

private def b3Touch (a b c : Multiplicative B3) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ b3Edge (Multiplicative.toAdd a) (Multiplicative.toAdd b)
    (Multiplicative.toAdd c)

private theorem b3_triple_supp {n j : ℕ} :
    (e3 n).support = {n} ∧
    (-e3 n).support = {n} ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : (e3 n).support = {n} := Finsupp.support_single n (by decide)
  have h1' : (-e3 n).support = {n} := by simp only [Finsupp.support_neg, h1]
  have h2 : (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm1 : 2 * kIdx n j = m <;> by_cases hm2 : 2 * kIdx n j + 1 = m <;>
      simp_all; omega
  have h2' : (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by rw [Finsupp.support_neg, h2]
  have h3 : (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply,
      Pi.add_apply, e3, Finsupp.single_apply, Finset.mem_insert, Finset.mem_singleton]
    by_cases hm0 : n = m <;> by_cases hm1 : 2 * kIdx n j = m <;>
      by_cases hm2 : 2 * kIdx n j + 1 = m <;> simp_all <;> omega
  have h3' : (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    rw [← neg_sub, Finsupp.support_neg, h3]
  exact ⟨h1, h1', h2, h2', h3, h3'⟩

private theorem b3_triple_cards {n j : ℕ} :
    (e3 n).support.card = 1 ∧
    (-e3 n).support.card = 1 ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support.card = 2 ∧
    (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support.card = 2 ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support.card = 3 ∧
    (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support.card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h1', h2, h2', h3, h3'⟩ := @b3_triple_supp n j
  rw [h1, h1', h2, h2', h3, h3']
  refine ⟨by simp, by simp, Finset.card_pair (by omega), Finset.card_pair (by omega), ?_, ?_⟩
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem b3_triple_ne {a : B3} {n j : ℕ} :
    a ≠ a + e3 n ∧
    a ≠ a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧
    a + e3 n ≠ a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have := congrArg (fun x ↦ x - a) h
    rw [sub_self, add_sub_cancel_left] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n j).1, zero_ne_one] at hc
  · have := congrArg (fun x ↦ x - a) h
    rw [sub_self, add_assoc, add_sub_cancel_left] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n j).2.2.1,
        OfNat.zero_ne_ofNat] at hc
  · have := congrArg (fun x ↦ x - (a + e3 n)) h
    have hrhs : a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - (a + e3 n) =
        e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := by abel
    rw [sub_self, hrhs] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp [(@b3_triple_cards n j).2.2.2.2.1] at hc

private theorem b3_pair_cases {g u v w : B3} {n j : ℕ} (hne : u ≠ v)
    (heq : ({u, v, w} : Finset B3) =
      {g, g + e3 n, g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)}) :
    (v - u = e3 n ∧ u = g ∧ v = g + e3 n ∧
      w = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∨
    (v - u = -e3 n ∧ v = g ∧ u = g + e3 n ∧
      w = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∨
    (v - u = e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ u = g ∧
      v = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g + e3 n) ∨
    (v - u = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∧ v = g ∧
      u = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g + e3 n) ∨
    (v - u = e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n ∧ u = g + e3 n ∧
      v = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g) ∨
    (v - u = e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∧ v = g + e3 n ∧
      u = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g) := by
  set A := g
  set B := g + e3 n
  set C := g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
  obtain ⟨hneAB, hneAC, hneBC⟩ := @b3_triple_ne g n j
  have hu : u ∈ ({A, B, C} : Finset B3) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset B3) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hA : A ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hA hB hC
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left
    refine ⟨by simp [B], rfl, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; right; left
    refine ⟨by simp [C, add_assoc], rfl, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · right; left
    refine ⟨by simp [B], rfl, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; right; right; left
    refine ⟨by dsimp only [B, C]; abel, rfl, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; right; right; left
    refine ⟨by dsimp only [A, C]; abel, rfl, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; right; right; right
    refine ⟨by dsimp only [B, C]; abel, rfl, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem b3_deg_en (n : ℕ) :
    let S : Finset B3 :=
      (Finset.range (n + 3)).image fun j ↦ e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
    (∀ w, w ∈ S ↔ b3Edge 0 (e3 n) w) ∧ S.card = n + 3 := by
  intro S
  have hne : (0 : B3) ≠ e3 n := fun h ↦ by
    have := congrArg (fun x : B3 ↦ x.support.card) h
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n 0).1,
        zero_ne_one] at this
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hw
      exact ⟨0, n, j, Finset.mem_range.mp hj, by simp⟩
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b3_pair_cases hne heq with ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · rw [sub_zero] at hdiff
        have hm : n = m := by
          have := congrArg (fun x : B3 ↦ x.support) hdiff
          rw [(@b3_triple_supp n 0).1, (@b3_triple_supp m 0).1] at this
          exact Finset.singleton_injective this
        subst hm
        rw [← hg, zero_add]
        exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x n) hdiff
        simp only [e3, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_apply, ite_true] at this
        split_ifs at this <;> revert this <;> decide
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.2.2] at this; omega
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro j₁ hj₁ j₂ hj₂ heq
    have hsupp := congrArg (fun y : B3 ↦ y.support) heq
    rw [(@b3_triple_supp n j₁).2.2.1, (@b3_triple_supp n j₂).2.2.1] at hsupp
    have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
      hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add, one_ne_zero,
          or_false]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    have hk : kIdx n j₁ = kIdx n j₂ := by omega
    exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2

private theorem b3_deg_neg_en (n : ℕ) :
    let S : Finset B3 :=
      (Finset.range (n + 3)).image fun j ↦ -e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
    (∀ w, w ∈ S ↔ b3Edge 0 (-e3 n) w) ∧ S.card = n + 3 := by
  intro S
  have hne : (0 : B3) ≠ -e3 n := fun h ↦ by
    have := congrArg (fun x : B3 ↦ x.support.card) h
    rw [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n 0).2.1] at this
    omega
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hw
      refine ⟨-e3 n, n, j, Finset.mem_range.mp hj, ?_⟩
      rw [neg_add_cancel, Finset.insert_comm]
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b3_pair_cases hne heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, hg, _, rfl⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x n) hdiff
        simp only [e3, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_apply, ite_true] at this
        split_ifs at this <;> revert this <;> decide
      · rw [sub_zero] at hdiff
        have hm : n = m := by
          have := congrArg (fun x : B3 ↦ x.support) hdiff
          rw [(@b3_triple_supp n 0).2.1, (@b3_triple_supp m 0).2.1] at this
          exact Finset.singleton_injective this
        subst hm
        rw [← hg]
        exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.2.2] at this; omega
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro j₁ hj₁ j₂ hj₂ heq
    have hsupp := congrArg (fun y : B3 ↦ y.support) heq
    dsimp only at hsupp
    have hrew : ∀ j, (-e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) =
        e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := fun j ↦ by abel
    rw [hrew j₁, hrew j₂, (@b3_triple_supp n j₁).2.2.2.2.1,
      (@b3_triple_supp n j₂).2.2.2.2.1] at hsupp
    have hlt₁ := lt_two_mul_kIdx n j₁
    have hlt₂ := lt_two_mul_kIdx n j₂
    have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
      hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add, one_ne_zero,
          or_false, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    have hk : kIdx n j₁ = kIdx n j₂ := by omega
    exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2

private theorem b3_deg_other {v : B3} (hv0 : v ≠ 0) (hv1 : v.support.card ≠ 1) :
    ∃ T : Finset B3, (∀ w, b3Edge 0 v w → w ∈ T) ∧ T.card ≤ 2 := by
  by_cases hex : ∃ w, b3Edge 0 v w
  · obtain ⟨w₀, g₀, n₀, j₀, hj₀, heq₀⟩ := hex
    rcases b3_pair_cases hv0.symm heq₀ with ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ |
      ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩
    · exfalso; rw [sub_zero] at hdiff₀
      exact hv1 (by rw [hdiff₀]; exact (@b3_triple_cards n₀ j₀).1)
    · exfalso; rw [sub_zero] at hdiff₀
      exact hv1 (by rw [hdiff₀]; exact (@b3_triple_cards n₀ j₀).2.1)
    · refine ⟨{e3 n₀, v + e3 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, zero_add, Finset.mem_insert, Finset.mem_singleton, right_eq_add, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, Finset.mem_insert, add_eq_right, Finset.mem_singleton, or_true]
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.1, (@b3_triple_cards n j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.1, (@b3_triple_cards n j).2.2.2.2.2] at this; omega
    · refine ⟨{e3 n₀, v + e3 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, zero_add, Finset.mem_insert, Finset.mem_singleton, right_eq_add, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, Finset.mem_insert, add_eq_right, Finset.mem_singleton, or_true]
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.1, (@b3_triple_cards n j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.1, (@b3_triple_cards n j).2.2.2.2.2] at this; omega
    · refine ⟨{-e3 n₀, -(e3 (2 * kIdx n₀ j₀) + e3 (2 * kIdx n₀ j₀ + 1))}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, hu, _, hw⟩ | ⟨hdiff, _, hu, hw⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.1, (@b3_triple_cards n j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.1, (@b3_triple_cards n j).2.2.2.1] at this; omega
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.2.1,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -e3 n := by
          have := congrArg (fun x ↦ x - e3 n) hu.symm
          simpa using this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.2, ← (@b3_triple_supp n₀ j₀).2.2.2.2.1,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) := by
          have := congrArg (fun x ↦ x - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))) hu.symm
          have hlhs : g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) -
              (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) = g := by abel
          rw [hlhs, zero_sub] at this
          exact this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
    · refine ⟨{-e3 n₀, -(e3 (2 * kIdx n₀ j₀) + e3 (2 * kIdx n₀ j₀ + 1))}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, hu, _, hw⟩ | ⟨hdiff, _, hu, hw⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.2, (@b3_triple_cards n j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.2, (@b3_triple_cards n j).2.2.2.1] at this; omega
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.2.2,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -e3 n := by
          have := congrArg (fun x ↦ x - e3 n) hu.symm
          simpa using this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.2, ← (@b3_triple_supp n₀ j₀).2.2.2.2.2,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) := by
          have := congrArg (fun x ↦ x - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))) hu.symm
          have hlhs : g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) -
              (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) = g := by abel
          rw [hlhs, zero_sub] at this
          exact this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · refine ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp⟩

private theorem b3Edge_ne {u v w : B3} (h : b3Edge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨a, n, j, _, heq⟩ := h
  obtain ⟨hne1, hne2, hne3⟩ := @b3_triple_ne a n j
  have h3 : ({u, v, w} : Finset B3).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset B3).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset B3).card ≤ 2 := by
      have he : ({u, v, u} : Finset B3) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset B3).card ≤ 2 := by
      have he : ({u, v, v} : Finset B3) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he]; exact Finset.card_le_two
    omega

private theorem b3Touch_rigid (f : Multiplicative B3 ≃ Multiplicative B3)
    (hf : ∀ a b c, b3Touch (f a) (f b) (f c) ↔ b3Touch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative B3) := by
  let g : B3 ≃ B3 :=
    { toFun := fun x ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd x))
      invFun := fun x ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd x))
      left_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun x ↦ by simp }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hEdge_trans : ∀ d u v w : B3, b3Edge (d + u) (d + v) (d + w) ↔ b3Edge u v w := by
    intro d u v w
    constructor
    · rintro ⟨a, n, j, hj, heq⟩
      refine ⟨a - d, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (d + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      constructor <;> intro h
      · have h' := hx.mp (by rcases h with h | h | h <;> rw [h] <;> simp)
        rcases h' with h' | h' | h'
        · left; exact eq_sub_of_add_eq' h'
        · right; left
          have := congrArg (fun z ↦ z - d) h'
          simpa [add_sub_assoc, sub_add_eq_add_sub] using this
        · right; right
          have : x = a - d + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
            have := congrArg (fun z ↦ z - d) h'
            have hrhs : a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - d =
                a - d + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by abel
            rw [add_sub_cancel_left, hrhs] at this; exact this
          exact this
      · have h' : d + x = a ∨ d + x = a + e3 n ∨
            d + x = a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
          rcases h with rfl | rfl | rfl
          · left; abel
          · right; left; abel
          · right; right; abel
        rcases hx.mpr h' with h'' | h'' | h'' <;> simp [add_left_cancel h'']
    · rintro ⟨a, n, j, hj, heq⟩
      refine ⟨d + a, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (x - d)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      constructor <;> intro h
      · have h' : x - d = u ∨ x - d = v ∨ x - d = w := by
          rcases h with rfl | rfl | rfl <;> simp
        rcases hx.mp h' with h'' | h'' | h''
        · left; exact eq_add_of_sub_eq' h''
        · right; left
          have := congrArg (fun z ↦ d + z) h''; simpa [add_assoc] using this
        · right; right
          have := congrArg (fun z ↦ d + z) h''; simpa [add_assoc] using this
      · have h' : x - d = a ∨ x - d = a + e3 n ∨
            x - d = a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
          rcases h with rfl | rfl | rfl
          · left; abel
          · right; left; abel
          · right; right; abel
        rcases hx.mpr h' with h'' | h'' | h''
        · left; exact eq_add_of_sub_eq' h''
        · right; left; exact eq_add_of_sub_eq' h''
        · right; right; exact eq_add_of_sub_eq' h''
  have hg_edge : ∀ u v w : B3, b3Edge (g u) (g v) (g w) ↔ b3Edge u v w := by
    intro u v w
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := b3Edge_ne h
      have ht : b3Touch (f (Multiplicative.ofAdd u)) (f (Multiplicative.ofAdd v))
          (f (Multiplicative.ofAdd w)) :=
        ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
         fun he ↦ h2 (congrArg Multiplicative.toAdd he),
         fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩
      exact ((hf _ _ _).mp ht).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := b3Edge_ne h
      have ht : b3Touch (Multiplicative.ofAdd u) (Multiplicative.ofAdd v)
          (Multiplicative.ofAdd w) :=
        ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
         fun he ↦ h2 (congrArg Multiplicative.toAdd he),
         fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩
      exact ((hf _ _ _).mpr ht).2.2.2
  have hstep_pm : ∀ x : B3, ∀ n : ℕ, g (x + e3 n) = g x + e3 n ∨ g (x + e3 n) = g x - e3 n := by
    intro x n
    let φ : B3 ≃ B3 := (Equiv.addLeft x).trans (g.trans (Equiv.addLeft (-g x)))
    have hφ_edge : ∀ a b c, b3Edge (φ a) (φ b) (φ c) ↔ b3Edge a b c := fun a b c ↦ by
      change b3Edge (-g x + g (x + a)) (-g x + g (x + b)) (-g x + g (x + c)) ↔ b3Edge a b c
      rw [hEdge_trans, hg_edge, hEdge_trans]
    have hφ0 : φ 0 = 0 := by simp only [Equiv.trans_apply, Equiv.coe_addLeft, add_zero,
        neg_add_cancel, φ]
    set v := φ (e3 n)
    have hv0 : v ≠ 0 := by
      rw [← hφ0]
      exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z : B3 ↦ z.support.card) h
        simp only [(@b3_triple_cards n 0).1, Finsupp.support_zero, Finset.card_empty,
            one_ne_zero] at this
    have hv1 : v.support.card = 1 := by
      by_contra hne1
      obtain ⟨T, hT, hTle⟩ := b3_deg_other hv0 hne1
      obtain ⟨hS, hScard⟩ := b3_deg_en n
      exact not_card_witness_le φ hφ_edge (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa [hφ0, v] using hw)) (by omega)
    obtain ⟨m, hm | hm⟩ := b3_eq_single_of_card_one hv1
    · have hcard_eq : n + 3 = m + 3 := by
        obtain ⟨hSn, hcn⟩ := b3_deg_en n
        obtain ⟨hSm, hcm⟩ := b3_deg_en m
        rw [← hcn, ← hcm]
        exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
      have hnm : n = m := by omega
      subst hnm
      left
      have : -g x + g (x + e3 n) = e3 n := hm
      have := congrArg (fun z ↦ g x + z) this
      simpa [← add_assoc] using this
    · have hcard_eq : n + 3 = m + 3 := by
        obtain ⟨hSn, hcn⟩ := b3_deg_en n
        obtain ⟨hSm, hcm⟩ := b3_deg_neg_en m
        rw [← hcn, ← hcm]
        exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
      have hnm : n = m := by omega
      subst hnm
      right
      have : -g x + g (x + e3 n) = -e3 n := hm
      have := congrArg (fun z ↦ g x + z) this
      simpa [← add_assoc, sub_eq_add_neg] using this
  have hstep : ∀ x : B3, ∀ n : ℕ, g (x + e3 n) = g x + e3 n := by
    intro x n
    rcases hstep_pm x n with h | h
    · exact h
    · exfalso
      let k := kIdx n 0
      have hedge : b3Edge x (x + e3 n) (x + e3 (2 * k) + e3 (2 * k + 1)) :=
        ⟨x, n, 0, by omega, rfl⟩
      have himg : b3Edge (g x) (g (x + e3 n)) (g (x + e3 (2 * k) + e3 (2 * k + 1))) :=
        (hg_edge _ _ _).mpr hedge
      have himg0 : b3Edge 0 (g (x + e3 n) - g x)
          (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x) := by
        have := (hEdge_trans (-g x) (g x) (g (x + e3 n))
          (g (x + e3 (2 * k) + e3 (2 * k + 1)))).mpr himg
        simpa [sub_eq_add_neg, add_comm] using this
      have hdiff1 : g (x + e3 n) - g x = -e3 n := by rw [h]; abel
      rcases hstep_pm x (2 * k) with h2k | h2k <;>
        rcases hstep_pm (x + e3 (2 * k)) (2 * k + 1) with h2k1 | h2k1
      all_goals
        rw [hdiff1] at himg0
        have hdiff2 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support.card = 2 := by
          have hsupp2 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support =
              {2 * k, 2 * k + 1} := by
            ext m
            rw [h2k1, h2k]
            simp only [Finsupp.mem_support_iff, Finsupp.coe_sub, Finsupp.coe_add,
              Pi.sub_apply, Pi.add_apply, e3, Finsupp.single_apply,
              Finset.mem_insert, Finset.mem_singleton]
            by_cases hm1 : 2 * k = m <;> by_cases hm2 : 2 * k + 1 = m <;>
              simp_all; omega
          rw [hsupp2, Finset.card_pair (by omega)]
        obtain ⟨hS, _⟩ := b3_deg_neg_en n
        have hmem := (hS _).mpr himg0
        obtain ⟨j, _, hj_eq⟩ := Finset.mem_image.mp hmem
        have h3 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support.card = 3 := by
          rw [← hj_eq]
          have : -e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) =
              e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := by abel
          rw [this]
          exact (@b3_triple_cards n j).2.2.2.2.1
        omega
  have hgid : ∀ x : B3, g x = x := by
    intro x
    induction x using Finsupp.induction with
    | zero => exact hg0
    | single_add a b f _ hb ih =>
      rcases zmod3_cases hb with rfl | rfl
      · rw [add_comm]; change g (f + e3 a) = f + e3 a; rw [hstep f a, ih]
      · have h2 : Finsupp.single a (2 : ZMod 3) = e3 a + e3 a := by
          ext m; simp only [Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply]
          split_ifs <;> decide
        rw [h2, add_comm, ← add_assoc, hstep _ a, hstep f a, ih]
  exact Equiv.ext fun x ↦ by simpa [g] using hgid (Multiplicative.toAdd x)

private theorem b3Touch_left (g a b c : Multiplicative B3) :
    b3Touch (g * a) (g * b) (g * c) ↔ b3Touch a b c := by
  simp only [b3Touch, toAdd_mul, ne_eq, mul_right_inj]
  constructor
  · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
    refine ⟨h1, h2, h3, u - Multiplicative.toAdd g, n, j, hj, ?_⟩
    ext x
    have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
    constructor <;> intro h
    · have h' := hx.mp (by rcases h with h | h | h <;> rw [h] <;> simp)
      rcases h' with h' | h' | h'
      · left; exact eq_sub_of_add_eq' h'
      · right; left
        have := congrArg (fun z ↦ z - Multiplicative.toAdd g) h'
        simpa [add_sub_assoc, sub_add_eq_add_sub] using this
      · right; right
        have := congrArg (fun z ↦ z - Multiplicative.toAdd g) h'
        have hrhs : u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - Multiplicative.toAdd g =
            u - Multiplicative.toAdd g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by abel
        rw [add_sub_cancel_left, hrhs] at this; exact this
    · have h' : Multiplicative.toAdd g + x = u ∨ Multiplicative.toAdd g + x = u + e3 n ∨
          Multiplicative.toAdd g + x = u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
        rcases h with rfl | rfl | rfl
        · left; abel
        · right; left; abel
        · right; right; abel
      rcases hx.mpr h' with h'' | h'' | h'' <;> simp [add_left_cancel h'']
  · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
    refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
    ext x
    have hx := Finset.ext_iff.mp heq (x - Multiplicative.toAdd g)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
    constructor <;> intro h
    · have h' : x - Multiplicative.toAdd g = Multiplicative.toAdd a ∨
          x - Multiplicative.toAdd g = Multiplicative.toAdd b ∨
          x - Multiplicative.toAdd g = Multiplicative.toAdd c := by
        rcases h with rfl | rfl | rfl <;> simp
      rcases hx.mp h' with h'' | h'' | h''
      · left; exact eq_add_of_sub_eq' h''
      · right; left; have := congrArg (fun z ↦ Multiplicative.toAdd g + z) h''
        simpa [add_assoc] using this
      · right; right; have := congrArg (fun z ↦ Multiplicative.toAdd g + z) h''
        simpa [add_assoc] using this
    · have h' : x - Multiplicative.toAdd g = u ∨ x - Multiplicative.toAdd g = u + e3 n ∨
          x - Multiplicative.toAdd g = u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
        rcases h with rfl | rfl | rfl
        · left; abel
        · right; left; abel
        · right; right; abel
      rcases hx.mpr h' with h'' | h'' | h''
      · left; exact eq_add_of_sub_eq' h''
      · right; left; exact eq_add_of_sub_eq' h''
      · right; right; exact eq_add_of_sub_eq' h''

private def Mod3SumData : BiHyperData where
  G := Multiplicative B3
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @Countable.of_equiv B3 _ countable_finsupp_nat Multiplicative.ofAdd
  instInf := Infinite.of_injective (fun n ↦ Multiplicative.ofAdd (e3 n)) fun m n h ↦ by
    have := congrArg (fun x ↦ (Multiplicative.toAdd x).support) h
    simp only [toAdd_ofAdd, (@b3_triple_supp m 0).1, (@b3_triple_supp n 0).1] at this
    exact Finset.singleton_injective this
  Touch := b3Touch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, hj, by rw [← heq]; ext x; simp [or_left_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, hj, by rw [← heq]; ext x; simp [or_comm]⟩
  touch_left := b3Touch_left
  touch_right g a b c := by
    rw [mul_comm a g, mul_comm b g, mul_comm c g]
    exact b3Touch_left g a b c
  connected P hP a b := by
    have hstep : ∀ x : B3, ∀ n : ℕ,
        P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd (x + e3 n)) := by
      intro x n
      refine hP _ _ ⟨Multiplicative.ofAdd (x + e3 (2 * kIdx n 0) + e3 (2 * kIdx n 0 + 1)), ?_⟩
      obtain ⟨hne1, hne2, hne3⟩ := @b3_triple_ne x n 0
      exact ⟨fun h ↦ hne1 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne2 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne3 (congrArg Multiplicative.toAdd h),
        x, n, 0, by omega, rfl⟩
    have h0 : ∀ x : B3, P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd 0) := by
      intro x
      induction x using Finsupp.induction with
      | zero => rfl
      | single_add n b f _ hb ih =>
        rcases zmod3_cases hb with rfl | rfl
        · rw [add_comm]; exact (hstep f n).symm.trans ih
        · have h2 : Finsupp.single n (2 : ZMod 3) = e3 n + e3 n := by
            ext m; simp only [Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply]
            split_ifs <;> decide
          rw [h2, add_comm, ← add_assoc]
          exact ((hstep (f + e3 n) n).symm.trans (hstep f n).symm).trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) + 1
    let w0 : B3 := e3 M + e3 (M + 1) + e3 (M + 2) + e3 (M + 3)
    let w : Multiplicative B3 := Multiplicative.ofAdd w0
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
        4 ≤ (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support.card := by
      intro t ht d hd
      have ht_lt : ∀ k ∈ (Multiplicative.toAdd t).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd t).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd t).support.sup id + 1 ≤
            T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) ht
        omega
      have hd_lt : ∀ k ∈ (Multiplicative.toAdd d).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd d).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd d).support.sup id + 1 ≤
            D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) hd
        omega
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆
          (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support := by
        intro k hk
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        have htk : Multiplicative.toAdd t k = 0 := by
          by_contra h; exact absurd (ht_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        have hdk : Multiplicative.toAdd d k = 0 := by
          by_contra h; exact absurd (hd_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        rw [Finsupp.mem_support_iff]
        simp only [toAdd_mul, toAdd_ofAdd, w, w0, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply,
          Pi.add_apply, htk, hdk, zero_add, zero_sub, e3, Finsupp.single_apply]
        rcases hk with rfl | rfl | rfl | rfl <;> split_ifs <;> first | omega | decide
      have h4 : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp),
          Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
      exact h4 ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : Multiplicative B3, b3Touch a b c →
        (Multiplicative.toAdd b - Multiplicative.toAdd a).support.card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, _, heq⟩
      have hne : Multiplicative.toAdd a ≠ Multiplicative.toAdd b :=
        fun h ↦ hab (Multiplicative.toAdd.injective h)
      rcases b3_pair_cases hne heq with ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ |
        ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩
      · rw [hd, (@b3_triple_cards n j).1]; omega
      · rw [hd, (@b3_triple_cards n j).2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.2.2.1]
      · rw [hd, (@b3_triple_cards n j).2.2.2.2.2]
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ ?_, fun _ _ h ↦ h,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have := hcard4 t ht (t * w) hm
      rw [sub_self, Finsupp.support_zero, Finset.card_empty] at this
      omega
    · have hswap : b3Touch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, hj, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (b3Touch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim

/-! #### Shared `S₃` helpers -/

private abbrev S3 := Equiv.Perm (Fin 3)

private abbrev IsTransp (σ : S3) : Prop := σ ≠ 1 ∧ σ * σ = 1

private theorem isTransp_conj (π σ : S3) : IsTransp (π⁻¹ * σ * π) ↔ IsTransp σ := by
  revert π σ; decide

private theorem isTransp_inv (σ : S3) : IsTransp σ⁻¹ ↔ IsTransp σ := by
  revert σ; decide

private theorem isTransp_card : (Finset.univ.filter IsTransp).card = 3 := by decide

private theorem isTransp_swap01 : IsTransp (Equiv.swap (0 : Fin 3) 1) := by decide

private theorem s3_gen_transp (σ : S3) :
    σ = 1 ∨ IsTransp σ ∨ ∃ τ₁ τ₂, IsTransp τ₁ ∧ IsTransp τ₂ ∧ σ = τ₁ * τ₂ := by
  revert σ; decide

/-! #### Instance 4: `S₃ × ℤ` (`S3 × Multiplicative ℤ`) -/

private abbrev S3Z := S3 × Multiplicative ℤ

private def s3zSameFiber (a b c : S3Z) : Prop :=
  a.1 = b.1 ∧ a.1 = c.1 ∧
  ∃ k : ℤ, ∃ d ∈ ({3, 7, 15, 31} : Finset ℤ),
    ({Multiplicative.toAdd a.2, Multiplicative.toAdd b.2, Multiplicative.toAdd c.2} : Finset ℤ) =
      {k, k + 1, k + d}

private def s3zCross (a b c : S3Z) : Prop :=
  ∃ (π σ : S3) (k : ℤ), ∃ m ∈ ({100, 200, 400} : Finset ℤ),
    IsTransp σ ∧
    ({a, b, c} : Finset S3Z) =
      {(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))}

private def s3zTouch (a b c : S3Z) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ (s3zSameFiber a b c ∨ s3zCross a b c)

private theorem s3zTouch_left (g a b c : S3Z) :
    s3zTouch (g * a) (g * b) (g * c) ↔ s3zTouch a b c := by
  have hsf : s3zSameFiber (g * a) (g * b) (g * c) ↔ s3zSameFiber a b c := by
    simp only [s3zSameFiber, Prod.fst_mul, Prod.snd_mul, toAdd_mul, mul_right_inj]
    constructor
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k - Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (Multiplicative.toAdd g.2 + w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, Multiplicative.toAdd g.2 + k, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  have hcr : s3zCross (g * a) (g * b) (g * c) ↔ s3zCross a b c := by
    constructor
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨g.1⁻¹ * π, σ, k - Multiplicative.toAdd g.2, m, hm, htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (g * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, g * w = p ↔ w = g⁻¹ * p := fun p ↦
        ⟨fun h ↦ by rw [← h, inv_mul_cancel_left], fun h ↦ by rw [h, mul_inv_cancel_left]⟩
      have h1 : g⁻¹ * (π, Multiplicative.ofAdd k) =
          (g.1⁻¹ * π, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
      have h2 : g⁻¹ * (π * σ, Multiplicative.ofAdd k) =
          (g.1⁻¹ * π * σ, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
        Prod.ext (mul_assoc _ _ _).symm
          (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
      have h3 : g⁻¹ * (π, Multiplicative.ofAdd (k + m)) =
          (g.1⁻¹ * π, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2 + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, inv_mul_cancel_left, h1, h2, h3] using hw
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨g.1 * π, σ, Multiplicative.toAdd g.2 + k, m, hm, htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (g⁻¹ * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, g⁻¹ * w = p ↔ w = g * p := fun p ↦
        ⟨fun h ↦ by rw [← h, mul_inv_cancel_left], fun h ↦ by rw [h, inv_mul_cancel_left]⟩
      have h1 : g * (π, Multiplicative.ofAdd k) =
          (g.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
      have h2 : g * (π * σ, Multiplicative.ofAdd k) =
          (g.1 * π * σ, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k)) :=
        Prod.ext (mul_assoc _ _ _).symm (Multiplicative.toAdd.injective (by simp))
      have h3 : g * (π, Multiplicative.ofAdd (k + m)) =
          (g.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, h1, h2, h3] using hw
  simp only [s3zTouch, ne_eq, mul_right_inj, hsf, hcr]

private theorem s3zTouch_right (g a b c : S3Z) :
    s3zTouch (a * g) (b * g) (c * g) ↔ s3zTouch a b c := by
  have hsf : s3zSameFiber (a * g) (b * g) (c * g) ↔ s3zSameFiber a b c := by
    simp only [s3zSameFiber, Prod.fst_mul, Prod.snd_mul, toAdd_mul, mul_left_inj]
    constructor
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k - Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w + Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k + Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  have hcr : s3zCross (a * g) (b * g) (c * g) ↔ s3zCross a b c := by
    constructor
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨π * g.1⁻¹, g.1 * σ * g.1⁻¹, k - Multiplicative.toAdd g.2, m, hm, ?_, ?_⟩
      · simpa using (isTransp_conj g.1⁻¹ σ).mpr htr
      · ext w
        have hw := Finset.ext_iff.mp heq (w * g)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3Z, w * g = p ↔ w = p * g⁻¹ := fun p ↦
          ⟨fun h ↦ by rw [← h, mul_inv_cancel_right], fun h ↦ by rw [h, inv_mul_cancel_right]⟩
        have h1 : (π, Multiplicative.ofAdd k) * g⁻¹ =
            (π * g.1⁻¹, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h2 : (π * σ, Multiplicative.ofAdd k) * g⁻¹ =
            (π * g.1⁻¹ * (g.1 * σ * g.1⁻¹), Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
          Prod.ext (by change π * σ * g.1⁻¹ = _; group)
            (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h3 : (π, Multiplicative.ofAdd (k + m)) * g⁻¹ =
            (π * g.1⁻¹, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2 + m)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
        simpa only [hmul, mul_inv_cancel_right, h1, h2, h3] using hw
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨π * g.1, g.1⁻¹ * σ * g.1, k + Multiplicative.toAdd g.2, m, hm,
        (isTransp_conj g.1 σ).mpr htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * g⁻¹)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, w * g⁻¹ = p ↔ w = p * g := fun p ↦
        ⟨fun h ↦ by rw [← h, inv_mul_cancel_right], fun h ↦ by rw [h, mul_inv_cancel_right]⟩
      have h1 : (π, Multiplicative.ofAdd k) * g =
          (π * g.1, Multiplicative.ofAdd (k + Multiplicative.toAdd g.2)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
      have h2 : (π * σ, Multiplicative.ofAdd k) * g =
          (π * g.1 * (g.1⁻¹ * σ * g.1), Multiplicative.ofAdd (k + Multiplicative.toAdd g.2)) :=
        Prod.ext (by change π * σ * g.1 = _; group)
          (Multiplicative.toAdd.injective (by simp))
      have h3 : (π, Multiplicative.ofAdd (k + m)) * g =
          (π * g.1, Multiplicative.ofAdd (k + Multiplicative.toAdd g.2 + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, h1, h2, h3] using hw
  simp only [s3zTouch, ne_eq, mul_left_inj, hsf, hcr]

private theorem s3zTouch_z_diff {a b c : S3Z} (h : s3zTouch a b c) :
    |Multiplicative.toAdd b.2 - Multiplicative.toAdd a.2| ≤ 400 := by
  rcases h.2.2.2 with ⟨_, _, k, d, hd, heq⟩ | ⟨π, σ, k, m, hm, _, heq⟩
  · have ha : Multiplicative.toAdd a.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [
      Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq, Finset.mem_singleton, true_or]
    have hb : Multiplicative.toAdd b.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [
        Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq, Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd ha hb
    rw [abs_le]
    rcases hd with rfl | rfl | rfl | rfl <;>
      rcases ha with h1 | h1 | h1 <;> rcases hb with h2 | h2 | h2 <;> omega
  · have ha : a ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or]
    have hb : b ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm ha hb
    rw [abs_le]
    rcases hm with rfl | rfl | rfl <;>
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
      simp only [toAdd_ofAdd] <;> omega

private theorem s3z_deg_step1 (s : ℤ) (hs : s = 1 ∨ s = -1) :
    let S : Finset S3Z :=
      ({3, 7, 15, 31} : Finset ℤ).image fun d ↦
        ((1 : S3), Multiplicative.ofAdd (if s = 1 then d else d - 1))
    (∀ w, w ∈ S ↔ s3zTouch (1, Multiplicative.ofAdd 0) (1, Multiplicative.ofAdd s) w) ∧
      S.card = 4 := by
  intro S
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hw
      simp only [Finset.mem_insert, Finset.mem_singleton] at hd
      refine ⟨(by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;> omega),
              (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;>
                    rcases hd with rfl | rfl | rfl | rfl <;>
                  simp at this),
              (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;>
                    rcases hd with rfl | rfl | rfl | rfl <;>
                  simp at this),
              Or.inl ⟨rfl, rfl, if s = 1 then 0 else -1, d, by simp [hd], ?_⟩⟩
      rcases hs with rfl | rfl
      · simp only [ofAdd_zero, toAdd_one, toAdd_ofAdd, ↓reduceIte, zero_add]
      · simp only [toAdd_ofAdd, show (-1 : ℤ) ≠ 1 by decide, ite_false]
        ext z; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · rintro ⟨_, hne2, hne3, hsf | hcr⟩
      · obtain ⟨_, hw1, k, d, hd, heq⟩ := hsf
        have h0 : (0 : ℤ) ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero,
            toAdd_one, toAdd_ofAdd, Finset.mem_insert, Finset.mem_singleton, true_or]
        have h1 : s ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero, toAdd_one,
            toAdd_ofAdd, Finset.mem_insert, Finset.mem_singleton, true_or, or_true]
        have hwz : Multiplicative.toAdd w.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp
        have hkd : k + d ∈ ({(0 : ℤ), s, Multiplicative.toAdd w.2} : Finset ℤ) := heq.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at hd h0 h1 hwz hkd
        have hk : k = if s = 1 then 0 else -1 := by
          rcases hs with rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
            rcases h0 with h0 | h0 | h0 <;> rcases h1 with h1 | h1 | h1 <;> simp <;> omega
        have hwz_eq : Multiplicative.toAdd w.2 = if s = 1 then d else d - 1 := by
          have hwne0 : Multiplicative.toAdd w.2 ≠ 0 := fun h ↦
            hne2 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
          have hwnes : Multiplicative.toAdd w.2 ≠ s := fun h ↦
            hne3 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
          rcases hs with rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
            simp only [ite_true, show (-1 : ℤ) ≠ 1 by decide, ite_false] at hk ⊢ <;> omega
        refine Finset.mem_image.mpr ⟨d, by simp [hd], Prod.ext hw1 ?_⟩
        apply Multiplicative.toAdd.injective; simpa using hwz_eq.symm
      · exfalso
        obtain ⟨π, σ, k, m, hm, _, heq⟩ := hcr
        have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, true_and, Finset.mem_singleton, true_or]
        have h1 : ((1 : S3), Multiplicative.ofAdd s) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 h1
        rcases hs with rfl | rfl <;> rcases hm with rfl | rfl | rfl <;>
          rcases h0 with ⟨_, h0⟩ | ⟨_, h0⟩ | ⟨_, h0⟩ <;>
          rcases h1 with ⟨_, h1⟩ | ⟨_, h1⟩ | ⟨_, h1⟩ <;>
          have h0' := congrArg Multiplicative.toAdd h0 <;>
          have h1' := congrArg Multiplicative.toAdd h1 <;>
          simp only [toAdd_ofAdd] at h0' h1' <;> omega
  · rcases hs with rfl | rfl <;> decide

private theorem s3z_deg_transp {σ : S3} (hσ : IsTransp σ) :
    let S : Finset S3Z :=
      (({100, 200, 400} : Finset ℤ).image fun m ↦ ((1 : S3), Multiplicative.ofAdd m)) ∪
      (({100, 200, 400} : Finset ℤ).image fun m ↦ (σ, Multiplicative.ofAdd m))
    (∀ w, w ∈ S ↔ s3zTouch (1, Multiplicative.ofAdd 0) (σ, Multiplicative.ofAdd 0) w) ∧
      S.card = 6 := by
  intro S
  have hσ1 : σ ≠ 1 := hσ.1
  have hσσ : σ * σ = 1 := hσ.2
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp h1
        have hm0 : m ≠ 0 := by simp only [Finset.mem_insert, Finset.mem_singleton] at hm; omega
        refine ⟨by simp [hσ1.symm],
          (by intro h; exact hm0
                (by simpa using (congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h).symm)),
          by simp [hσ1], Or.inr ⟨1, σ, 0, m, hm, hσ, by simp⟩⟩
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp h2
        have hm0 : m ≠ 0 := by simp only [Finset.mem_insert, Finset.mem_singleton] at hm; omega
        refine ⟨by simp [hσ1.symm], by simp [hσ1.symm],
          (by intro h; exact hm0
                (by simpa using (congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h).symm)),
          Or.inr ⟨σ, σ, 0, m, hm, hσ, ?_⟩⟩
        rw [hσσ, zero_add, Finset.insert_comm]
    · rintro ⟨_, hne2, hne3, hsf | hcr⟩
      · exact (hσ1 hsf.1.symm).elim
      · obtain ⟨π, σ', k, m, hm, htr', heq⟩ := hcr
        have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ', Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, and_true, Finset.mem_singleton, true_or]
        have h1 : (σ, Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ', Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, and_true, Finset.mem_singleton, true_or,
                  or_true]
        have h3 : (π, Multiplicative.ofAdd (k + m)) ∈
            ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (σ, Multiplicative.ofAdd 0), w} :
              Finset S3Z) := heq.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 h1
        have hm0 : m ≠ 0 := by rcases hm with rfl | rfl | rfl <;> omega
        have hk0 : k = 0 ∧ (π = 1 ∨ π = σ) := by
          rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
          rcases h1 with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
          all_goals
            have hz0' := congrArg Multiplicative.toAdd hz0
            have hz1' := congrArg Multiplicative.toAdd hz1
            simp only [toAdd_ofAdd] at hz0' hz1'
          · exact absurd (hp1.trans hp0.symm) hσ1
          · exact ⟨hz0'.symm, Or.inl hp0.symm⟩
          · omega
          · exact ⟨hz1'.symm, Or.inr hp1.symm⟩
          · exact absurd (hp1.trans hp0.symm) hσ1
          · omega
          · omega
          · omega
          · exact absurd (hp1.trans hp0.symm) hσ1
        obtain ⟨rfl, hπ⟩ := hk0
        rcases hπ with hπ | hπ
        · subst hπ
          have hw : w = (1, Multiplicative.ofAdd m) := by
            simp only [Finset.mem_insert, Finset.mem_singleton, zero_add] at h3
            rcases h3 with h3 | h3 | h3
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact h3.symm
          exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨m, by simp [hm], hw.symm⟩)
        · rw [hπ] at h3
          have hw : w = (σ, Multiplicative.ofAdd m) := by
            simp only [Finset.mem_insert, Finset.mem_singleton, zero_add] at h3
            rcases h3 with h3 | h3 | h3
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact h3.symm
          exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨m, by simp [hm], hw.symm⟩)
  · have hdisj : Disjoint
        (({100, 200, 400} : Finset ℤ).image fun m ↦ ((1 : S3), Multiplicative.ofAdd m))
        (({100, 200, 400} : Finset ℤ).image fun m ↦ (σ, Multiplicative.ofAdd m)) := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨m₁, _, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨m₂, _, h2⟩ := Finset.mem_image.mp hx2
      exact hσ1 (congrArg Prod.fst h2)
    have hc1 : (({100, 200, 400} : Finset ℤ).image fun m ↦
        ((1 : S3), Multiplicative.ofAdd m)).card = 3 := by
      rw [Finset.card_image_of_injOn (fun a _ b _ h ↦ by
        simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h)]; decide
    have hc2 : (({100, 200, 400} : Finset ℤ).image fun m ↦
        (σ, Multiplicative.ofAdd m)).card = 3 := by
      rw [Finset.card_image_of_injOn (fun a _ b _ h ↦ by
        simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h)]; decide
    rw [Finset.card_union_of_disjoint hdisj, hc1, hc2]

private theorem s3z_cross_mem_100 {v w : S3Z} (hv_fst : v.1 = 1)
    (hn0 : Multiplicative.toAdd v.2 ≠ 0)
    (hcr : s3zCross ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) v w) :
    Multiplicative.toAdd v.2 ∈ ({100, -100, 200, -200, 400, -400} : Finset ℤ) := by
  obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
  have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
  have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
      ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
            Finset.mem_insert, Finset.mem_singleton, true_or]
  have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
  simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' ⊢
  rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
  rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
  all_goals
    have hz0' := congrArg Multiplicative.toAdd hz0
    have hz1' := congrArg Multiplicative.toAdd hz1
    simp only [toAdd_ofAdd] at hz0' hz1'
  · omega
  · exact (htr.1 (by rw [hv_fst, ← hp0] at hp1; simpa using hp1.symm)).elim
  · rcases hm with rfl | rfl | rfl <;> omega
  · exact (htr.1 (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm)).elim
  · omega
  · exact (htr.1 (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm)).elim
  · rcases hm with rfl | rfl | rfl <;> omega
  · exact (htr.1 (by rw [hv_fst, ← hp0] at hp1; simpa using hp1.symm)).elim
  · omega

private theorem s3z_deg_other {v : S3Z}
    (hv0 : v ≠ (1, Multiplicative.ofAdd 0))
    (hv1 : v ≠ (1, Multiplicative.ofAdd 1))
    (hv2 : v ≠ (1, Multiplicative.ofAdd (-1)))
    (hv3 : ¬(IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0)) :
    ∃ T : Finset S3Z,
      (∀ w, s3zTouch (1, Multiplicative.ofAdd 0) v w → w ∈ T) ∧ T.card ≤ 3 := by
  by_cases hv_fst : v.1 = 1
  · let n := Multiplicative.toAdd v.2
    have hn0 : n ≠ 0 := fun h ↦ hv0 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    have hn1 : n ≠ 1 := fun h ↦ hv1 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    have hnm1 : n ≠ -1 := fun h ↦ hv2 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    by_cases hcr_case : n ∈ ({100, -100, 200, -200, 400, -400} : Finset ℤ)
    · let T : Finset S3Z := (Finset.univ.filter IsTransp).image fun σ ↦
        (σ, Multiplicative.ofAdd (if 0 < n then (0 : ℤ) else n))
      refine ⟨T, ?_, ?_⟩
      · rintro w ⟨_, _, _, hsf | hcr⟩
        · exfalso
          obtain ⟨_, _, k, d, hd, heq⟩ := hsf
          have h0 : (0 : ℤ) ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero,
              toAdd_one, Finset.mem_insert, Finset.mem_singleton, true_or]
          have hvn : n ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp [n]
          simp only [Finset.mem_insert, Finset.mem_singleton] at hd h0 hvn hcr_case
          rcases hcr_case with h | h | h | h | h | h <;>
            rcases hd with rfl | rfl | rfl | rfl <;>
            rcases h0 with h0 | h0 | h0 <;> rcases hvn with h1 | h1 | h1 <;> omega
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
          have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
              ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
                (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                    Finset.mem_insert, Finset.mem_singleton, true_or]
          have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
                (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
          have hB : (π * σ, Multiplicative.ofAdd k) ∈
              ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (v.1, v.2), w} : Finset S3Z) :=
            hv_mk ▸ (heq.symm ▸ by simp)
          simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' hB
          have hπk : π = 1 ∧ k = (if 0 < n then 0 else n) := by
            rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
            rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
            all_goals
              have hz0' := congrArg Multiplicative.toAdd hz0
              have hz1' := congrArg Multiplicative.toAdd hz1
              simp only [toAdd_ofAdd] at hz0' hz1'
            · omega
            · exact absurd (by rw [hv_fst, ← hp0] at hp1; simpa using hp1.symm : σ = 1) htr.1
            · refine ⟨hp0.symm, ?_⟩
              have hnm : n = m := by change Multiplicative.toAdd v.2 = m; omega
              have hpos : 0 < n := by rcases hm with rfl | rfl | rfl <;> omega
              simp only [hz0'.symm, hpos, ↓reduceIte]
            · exact absurd
                (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm : σ = 1) htr.1
            · omega
            · exact absurd
                (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm : σ = 1) htr.1
            · refine ⟨hp1.symm.trans hv_fst, ?_⟩
              have hnm : n = -m := by change Multiplicative.toAdd v.2 = -m; omega
              have hneg : ¬(0 < n) := by rcases hm with rfl | rfl | rfl <;> omega
              rw [ite_eq_right_iff.mpr fun h ↦ (hneg h).elim]
              exact hz1'.symm
            · exact absurd (by rw [hv_fst, ← hp0] at hp1; simpa using hp1.symm : σ = 1) htr.1
            · omega
          obtain ⟨rfl, hk⟩ := hπk
          have hw : w = (σ, Multiplicative.ofAdd k) := by
            rcases hB with ⟨h1, _⟩ | ⟨h1, _⟩ | h3
            · exact absurd (by simpa using h1) htr.1
            · exact absurd (by rw [hv_fst] at h1; simpa using h1) htr.1
            · simpa using h3.symm
          exact Finset.mem_image.mpr ⟨σ, Finset.mem_filter.mpr ⟨Finset.mem_univ _, htr⟩,
            by rw [hw, hk]⟩
      · calc T.card ≤ (Finset.univ.filter IsTransp).card := Finset.card_image_le
          _ = 3 := isTransp_card
    · by_cases hex : ∃ w, s3zTouch (1, Multiplicative.ofAdd 0) v w
      · obtain ⟨w₀, _, _, _, hsf₀ | hcr₀⟩ := hex
        · obtain ⟨_, hw₀1, k₀, d₀, hd₀, heq₀⟩ := hsf₀
          refine ⟨{w₀}, ?_, by simp⟩
          rintro w ⟨_, hne2, hne3, hsf | hcr⟩
          · obtain ⟨_, hw1, k, d, hd, heq⟩ := hsf
            have hdet : ∀ (k' d' : ℤ), d' ∈ ({3, 7, 15, 31} : Finset ℤ) →
                (0 : ℤ) ∈ ({k', k' + 1, k' + d'} : Finset ℤ) →
                n ∈ ({k', k' + 1, k' + d'} : Finset ℤ) →
                (d' = if |n| ≤ 3 then 3 else if |n| ≤ 7 then 7 else if |n| ≤ 15 then 15 else 31) ∧
                (k' = if 0 < n then (if n = d' then 0 else -1) else -d') := by
              intro k' d' hd' h0' hn'
              simp only [Finset.mem_insert, Finset.mem_singleton] at hd' h0' hn'
              rcases hd' with rfl | rfl | rfl | rfl <;>
                rcases h0' with h0' | h0' | h0' <;> rcases hn' with hn' | hn' | hn'
              all_goals
                first
                | omega
                | (have h1 : n = 2 ∨ n = 3 ∨ n = -2 ∨ n = -3 ∨ n = 6 ∨ n = 7 ∨ n = -6 ∨ n = -7 ∨
                      n = 14 ∨ n = 15 ∨ n = -14 ∨ n = -15 ∨ n = 30 ∨ n = 31 ∨ n = -30 ∨ n = -31 :=
                    by omega
                   rcases h1 with h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 |
                     h1 | h1 | h1 | h1 | h1 | h1
                   all_goals first | omega | (rw [h1] at *; refine ⟨by decide, by simp; omega⟩))
            have hdet0 := hdet k₀ d₀ hd₀ (heq₀ ▸ by simp) (heq₀ ▸ by simp [n])
            have hdet1 := hdet k d hd (heq ▸ by simp) (heq ▸ by simp [n])
            have hd_eq : d = d₀ := hdet1.1.trans hdet0.1.symm
            subst hd_eq
            have hk_eq : k = k₀ := hdet1.2.trans hdet0.2.symm
            subst hk_eq
            have heq_w : ({(0 : ℤ), n, Multiplicative.toAdd w.2} : Finset ℤ) =
                {0, n, Multiplicative.toAdd w₀.2} := by
              simpa [n] using heq.trans heq₀.symm
            have hmem : Multiplicative.toAdd w.2 ∈
                ({(0 : ℤ), n, Multiplicative.toAdd w₀.2} : Finset ℤ) :=
              heq_w ▸ by simp only [Finset.mem_insert, toAdd_eq_zero, Finset.mem_singleton, or_true]
            simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
            have hwne0 : Multiplicative.toAdd w.2 ≠ 0 := fun h ↦
              hne2 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
            have hwnen : Multiplicative.toAdd w.2 ≠ n := fun h ↦
              hne3 (Prod.ext (hv_fst.trans hw1)
                (Multiplicative.toAdd.injective (by simpa [n] using h.symm)))
            have hw2 : w.2 = w₀.2 := Multiplicative.toAdd.injective (by omega)
            exact Finset.mem_singleton.mpr (Prod.ext (hw1.symm.trans hw₀1) hw2)
          · exact (hcr_case (s3z_cross_mem_100 hv_fst hn0 hcr)).elim
        · exact (hcr_case (s3z_cross_mem_100 hv_fst hn0 hcr₀)).elim
      · exact ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp⟩
  · refine ⟨{(v.1, Multiplicative.ofAdd 0), (1, v.2)}, ?_,
      le_trans Finset.card_le_two (by decide)⟩
    rintro w ⟨_, _, _, hsf | hcr⟩
    · exact (hv_fst hsf.1.symm).elim
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
      have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
          ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
            (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                Finset.mem_insert, Finset.mem_singleton, true_or]
      have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
            (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
      have hA : (π, Multiplicative.ofAdd k) ∈
          ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (v.1, v.2), w} : Finset S3Z) :=
        hv_mk ▸ (heq.symm ▸ by simp)
      simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' hA
      have hm0 : m ≠ 0 := by rcases hm with rfl | rfl | rfl <;> omega
      rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
      rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
      all_goals
        have hz0' := congrArg Multiplicative.toAdd hz0
        have hz1' := congrArg Multiplicative.toAdd hz1
        simp only [toAdd_ofAdd] at hz0' hz1'
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · exfalso
        have hσ : v.1 = σ := by rw [hp1, ← hp0, one_mul]
        exact hv3 ⟨hσ ▸ htr, by omega⟩
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · exfalso
        have hσ : v.1 = σ := by
          have : π * σ = 1 := hp0.symm
          have hinv : π = σ := by
            have := congrArg (fun x ↦ x * σ) this
            simpa [mul_assoc, htr.2] using this
          exact hp1.trans hinv
        exact hv3 ⟨hσ ▸ htr, by omega⟩
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · have hπ : π = v.1 := hp1.symm
        have hk : k = 0 := hz0'.symm
        have hwa : w = (v.1, Multiplicative.ofAdd 0) := by
          rcases hA with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3
          · exact absurd (h1.symm.trans hπ).symm hv_fst
          · have : Multiplicative.toAdd v.2 = 0 := by
              rw [← hk]; exact (congrArg Multiplicative.toAdd h2).symm.trans (by simp)
            omega
          · rw [← h3, hπ, hk]
        simp only [ofAdd_zero, hwa, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq, true_or]
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · have hπ : π = 1 := hp0.symm
        have hk : Multiplicative.ofAdd k = v.2 := hz1.symm
        have hwa : w = (1, v.2) := by
          rcases hA with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3
          · have : k = 0 := by simpa using congrArg Multiplicative.toAdd h2
            omega
          · exact absurd (h1.symm.trans hπ) hv_fst
          · rw [← h3, hπ, hk]
        simp only [ofAdd_zero, hwa, Finset.mem_insert, Prod.mk.injEq, Finset.mem_singleton, or_true]
      · exact absurd (hp1.trans hp0.symm) hv_fst

private theorem int_inj_step_lin {ψ : ℤ → ℤ} (hψ0 : ψ 0 = 0)
    (hψ_step : ∀ m : ℤ, |ψ (m + 1) - ψ m| = 1) (hψ_inj : Function.Injective ψ) :
    (∀ n : ℤ, ψ n = n) ∨ (∀ n : ℤ, ψ n = -n) := by
  have h1 : ψ 1 = 1 ∨ ψ 1 = -1 := by
    have := hψ_step 0; rw [zero_add, hψ0, sub_zero, abs_eq (by omega : (0 : ℤ) ≤ 1)] at this
    exact this
  have hpos : ∀ s : ℤ, (s = 1 ∨ s = -1) → ψ 1 = s → ∀ n : ℤ, ψ n = s * n := by
    intro s hs hψ1
    have hstep_r : ∀ m : ℤ, ψ m = s * m → ψ (m - 1) = s * (m - 1) →
        ψ (m + 1) = s * (m + 1) := by
      intro m hm hnm1
      have ha := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp (hψ_step m)
      have hne : ψ (m + 1) ≠ ψ (m - 1) := hψ_inj.ne (by omega)
      rcases hs with rfl | rfl <;> omega
    have hstep_l : ∀ m : ℤ, ψ m = s * m → ψ (m + 1) = s * (m + 1) →
        ψ (m - 1) = s * (m - 1) := by
      intro m hm hnp1
      have ha := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp (hψ_step (m - 1))
      have hsub : m - 1 + 1 = m := by omega
      rw [hsub] at ha
      have hne : ψ (m - 1) ≠ ψ (m + 1) := hψ_inj.ne (by omega)
      rcases hs with rfl | rfl <;> omega
    have hnat : ∀ k : ℕ, ψ (k : ℤ) = s * (k : ℤ) ∧
        ψ ((k + 1 : ℕ) : ℤ) = s * ((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using hψ0, by simpa using hψ1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_r ((k + 1 : ℕ) : ℤ) ih.2 (by simpa using ih.1)
        push_cast at this ⊢; exact this
    have hm1 : ψ (-1) = s * (-1) := hstep_l 0 (by simpa using hψ0) (by simpa using hψ1)
    have hneg : ∀ k : ℕ, ψ (-(k : ℤ)) = s * (-(k : ℤ)) ∧
        ψ (-((k + 1 : ℕ) : ℤ)) = s * (-((k + 1 : ℕ) : ℤ)) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using hψ0, by simpa using hm1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_l (-((k + 1 : ℕ) : ℤ)) ih.2 (by
          have heq : -((k + 1 : ℕ) : ℤ) + 1 = -(k : ℤ) := by omega
          rw [heq]; exact ih.1)
        have heq : -((k + 1 : ℕ) : ℤ) - 1 = -((k + 2 : ℕ) : ℤ) := by omega
        rwa [heq] at this
    intro n
    cases n with
    | ofNat k => exact (hnat k).1
    | negSucc k =>
      have heq : Int.negSucc k = -((k + 1 : ℕ) : ℤ) := by omega
      rw [heq]; exact (hneg k).2
  rcases h1 with h1 | h1
  · exact Or.inl fun n ↦ by simpa using hpos 1 (Or.inl rfl) h1 n
  · exact Or.inr fun n ↦ by simpa using hpos (-1) (Or.inr rfl) h1 n

private theorem s3zTouch_step1 (f : S3Z ≃ S3Z)
    (hf : ∀ a b c, s3zTouch (f a) (f b) (f c) ↔ s3zTouch a b c)
    (x : S3Z) (s : ℤ) (hs : s = 1 ∨ s = -1) :
    (f (x * (1, Multiplicative.ofAdd s))).1 = (f x).1 ∧
    |Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
      Multiplicative.toAdd (f x).2| = 1 := by
  let φ : S3Z ≃ S3Z := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
  have hφ : ∀ a b c, s3zTouch (φ a) (φ b) (φ c) ↔ s3zTouch a b c := fun a b c ↦ by
    change s3zTouch ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
    rw [s3zTouch_left, hf, s3zTouch_left]
  have hφ1 : φ (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := by
    change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
  set v := φ (1, Multiplicative.ofAdd s)
  have hv0 : v ≠ (1, Multiplicative.ofAdd 0) := by
    rw [← hφ1]; exact φ.injective.ne fun h ↦ by
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
      simp only [toAdd_ofAdd] at this; rcases hs with rfl | rfl <;> omega
  have hv_or : v = (1, Multiplicative.ofAdd 1) ∨ v = (1, Multiplicative.ofAdd (-1)) := by
    by_contra hnot
    push Not at hnot
    obtain ⟨hneq1, hneq2⟩ := hnot
    by_cases htr : IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0
    · have hv_eq : v = (v.1, Multiplicative.ofAdd 0) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using htr.2))
      obtain ⟨hS4, hc4⟩ := s3z_deg_step1 s hs
      obtain ⟨hS6, hc6⟩ := s3z_deg_transp htr.1
      have h46 : 4 = 6 := by
        rw [← hc4, ← hc6]
        exact card_witness_eq φ hφ hS4 fun w ↦ by
          rw [hφ1, show φ (1, Multiplicative.ofAdd s) = v from rfl, hv_eq]; exact hS6 w
      omega
    · obtain ⟨T, hT, hTle⟩ := s3z_deg_other hv0 hneq1 hneq2 htr
      obtain ⟨hS4, hc4⟩ := s3z_deg_step1 s hs
      exact not_card_witness_le φ hφ (fun w hw ↦ (hS4 w).mp hw)
        (fun w hw ↦ hT w (by rw [← hφ1]; exact hw)) (by omega)
  have hv_def : (f x)⁻¹ * f (x * (1, Multiplicative.ofAdd s)) = v := rfl
  rcases hv_or with hv_eq | hv_eq
  · rw [hv_eq] at hv_def
    have h1 := congrArg Prod.fst hv_def
    have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hv_def
    simp only [Prod.fst_mul, Prod.fst_inv, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv,
      toAdd_ofAdd] at h1 h2
    refine ⟨by have := congrArg (fun a ↦ (f x).1 * a) h1; simpa using this, ?_⟩
    have : Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
        Multiplicative.toAdd (f x).2 = 1 := by omega
    rw [this]; decide
  · rw [hv_eq] at hv_def
    have h1 := congrArg Prod.fst hv_def
    have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hv_def
    simp only [Prod.fst_mul, Prod.fst_inv, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv,
      toAdd_ofAdd] at h1 h2
    refine ⟨by have := congrArg (fun a ↦ (f x).1 * a) h1; simpa using this, ?_⟩
    have : Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
        Multiplicative.toAdd (f x).2 = -1 := by omega
    rw [this]; decide

private theorem s3zTouch_fiber_map (f : S3Z ≃ S3Z)
    (hf : ∀ a b c, s3zTouch (f a) (f b) (f c) ↔ s3zTouch a b c)
    (hf1 : f 1 = 1) :
    ∀ (π : S3) (n : ℤ), f (π, Multiplicative.ofAdd n) =
      ((f (π, Multiplicative.ofAdd 0)).1, Multiplicative.ofAdd n) := by
  have hstep1 := s3zTouch_step1 f hf
  have htr_step : ∀ x : S3Z, ∀ σ : S3, IsTransp σ →
      Multiplicative.toAdd (f (x * (σ, Multiplicative.ofAdd 0))).2 =
        Multiplicative.toAdd (f x).2 := by
    intro x σ hσ
    let φ : S3Z ≃ S3Z := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hφ : ∀ a b c, s3zTouch (φ a) (φ b) (φ c) ↔ s3zTouch a b c := fun a b c ↦ by
      change s3zTouch ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
      rw [s3zTouch_left, hf, s3zTouch_left]
    have hφ1 : φ (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := by
      change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
    set v := φ (σ, Multiplicative.ofAdd 0)
    have hv0 : v ≠ (1, Multiplicative.ofAdd 0) := by
      rw [← hφ1]; exact φ.injective.ne fun h ↦ hσ.1 (congrArg Prod.fst h)
    have htr_v : IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0 := by
      by_contra hnot
      by_cases hv1 : v = (1, Multiplicative.ofAdd 1)
      · obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
        obtain ⟨hS4, hc4⟩ := s3z_deg_step1 1 (Or.inl rfl)
        have h64 : 6 = 4 := by
          rw [← hc6, ← hc4]
          exact card_witness_eq φ hφ hS6 fun w ↦ by
            rw [hφ1, show φ (σ, Multiplicative.ofAdd 0) = v from rfl, hv1]; exact hS4 w
        omega
      · by_cases hv2 : v = (1, Multiplicative.ofAdd (-1))
        · obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
          obtain ⟨hS4, hc4⟩ := s3z_deg_step1 (-1) (Or.inr rfl)
          have h64 : 6 = 4 := by
            rw [← hc6, ← hc4]
            exact card_witness_eq φ hφ hS6 fun w ↦ by
              rw [hφ1, show φ (σ, Multiplicative.ofAdd 0) = v from rfl, hv2]; exact hS4 w
          omega
        · obtain ⟨T, hT, hTle⟩ := s3z_deg_other hv0 hv1 hv2 hnot
          obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
          exact not_card_witness_le φ hφ (fun w hw ↦ (hS6 w).mp hw)
            (fun w hw ↦ hT w (by rw [← hφ1]; exact hw)) (by omega)
    have h2 : Multiplicative.toAdd ((f x)⁻¹ * f (x * (σ, Multiplicative.ofAdd 0))).2 = 0 := htr_v.2
    simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv] at h2
    omega
  have hfst_const : ∀ (π : S3) (n : ℤ),
      (f (π, Multiplicative.ofAdd n)).1 = (f (π, Multiplicative.ofAdd 0)).1 := by
    intro π n
    induction n using Int.induction_on with
    | zero => rfl
    | succ k ih =>
      have h := (hstep1 (π, Multiplicative.ofAdd (k : ℤ)) 1 (Or.inl rfl)).1
      simpa [mul_one, ← ofAdd_add] using h.trans ih
    | pred k ih =>
      have h := (hstep1 (π, Multiplicative.ofAdd (-(k : ℤ))) (-1) (Or.inr rfl)).1
      have hmul : (π, Multiplicative.ofAdd (-(k : ℤ))) * (1, Multiplicative.ofAdd (-1)) =
          (π, Multiplicative.ofAdd (-(k : ℤ) - 1)) := by
        ext
        · simp only [ofAdd_neg, Int.reduceNeg, Prod.mk_mul_mk, mul_one]
        · apply Multiplicative.toAdd.injective; simp [sub_eq_add_neg]
      rw [hmul] at h
      exact h.trans ih
  have hfib_id : ∀ (π : S3) (n : ℤ),
      Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2 =
        Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 + n := by
    intro π
    let c0 := Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2
    have hstep_adj : ∀ m : ℤ,
        |Multiplicative.toAdd (f (π, Multiplicative.ofAdd (m + 1))).2 -
          Multiplicative.toAdd (f (π, Multiplicative.ofAdd m)).2| = 1 := fun m ↦ by
      have h := (hstep1 (π, Multiplicative.ofAdd m) 1 (Or.inl rfl)).2
      have hmul : (π, Multiplicative.ofAdd m) * (1, Multiplicative.ofAdd 1) =
          (π, Multiplicative.ofAdd (m + 1)) := by
        ext
        · simp only [Prod.mk_mul_mk, mul_one]
        · apply Multiplicative.toAdd.injective; simp only [Prod.mk_mul_mk, mul_one, toAdd_mul,
            toAdd_ofAdd, ofAdd_add]
      rwa [hmul] at h
    have hinj : Function.Injective
        (fun n : ℤ ↦ Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2) := by
      intro m₁ m₂ heq
      have hpair : f (π, Multiplicative.ofAdd m₁) = f (π, Multiplicative.ofAdd m₂) :=
        Prod.ext ((hfst_const π m₁).trans (hfst_const π m₂).symm)
          (Multiplicative.toAdd.injective heq)
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) (f.injective hpair)
      simpa using this
    let ψ : ℤ → ℤ := fun n ↦ Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2 - c0
    have hψ0 : ψ 0 = 0 := by simp only [ofAdd_zero, sub_self, ψ, c0]
    have hψ_step : ∀ m : ℤ, |ψ (m + 1) - ψ m| = 1 := fun m ↦ by
      simp only [ψ, sub_sub_sub_cancel_right]; exact hstep_adj m
    have hψ_inj : Function.Injective ψ := fun m₁ m₂ h ↦
      hinj (by dsimp only [ψ] at h; exact sub_left_inj.mp h)
    have hψ_lin : (∀ n : ℤ, ψ n = n) ∨ (∀ n : ℤ, ψ n = -n) :=
      int_inj_step_lin hψ0 hψ_step hψ_inj
    rcases hψ_lin with hid | hneg
    · intro n; have := hid n; dsimp [ψ] at this; omega
    · exfalso
      have h013 : s3zTouch (π, Multiplicative.ofAdd 0) (π, Multiplicative.ofAdd 1)
          (π, Multiplicative.ofAdd 3) := by
        refine ⟨by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                   simp at this,
          by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
          by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
          Or.inl ⟨rfl, rfl, 0, 3, by simp, by simp⟩⟩
      have himg := (hf _ _ _).mpr h013
      have h0' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 = c0 := rfl
      have h1' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 1)).2 = c0 - 1 := by
        have := hneg 1; dsimp [ψ] at this; omega
      have h3' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 3)).2 = c0 - 3 := by
        have := hneg 3; dsimp [ψ] at this; omega
      rcases himg.2.2.2 with ⟨_, _, k, d, hd, heq⟩ | ⟨π', σ', k, m, hm, _, heq⟩
      · rw [h0', h1', h3'] at heq
        have ha : c0 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or]
        have hb : c0 - 1 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp
        have hc : c0 - 3 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at hd ha hb hc
        rcases hd with rfl | rfl | rfl | rfl <;>
          rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;>
          rcases hc with hc | hc | hc <;> omega
      · have hsame : (f (π, Multiplicative.ofAdd 0)).1 = (f (π, Multiplicative.ofAdd 1)).1 ∧
            (f (π, Multiplicative.ofAdd 0)).1 = (f (π, Multiplicative.ofAdd 3)).1 :=
          ⟨(hfst_const π 1).symm, (hfst_const π 3).symm⟩
        have hA : f (π, Multiplicative.ofAdd 0) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp
        have hB : f (π, Multiplicative.ofAdd 1) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp
        have hC : f (π, Multiplicative.ofAdd 3) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at hm hA hB hC
        have h2a : ∀ {p q : S3Z}, p = q →
            Multiplicative.toAdd p.2 = Multiplicative.toAdd q.2 :=
          fun h ↦ congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
        rcases hm with rfl | rfl | rfl <;>
          rcases hA with hA | hA | hA <;> rcases hB with hB | hB | hB <;>
          rcases hC with hC | hC | hC <;>
          have ha' := h2a hA <;> have hb' := h2a hB <;> have hc' := h2a hC <;>
          simp only [toAdd_ofAdd, h0', h1', h3'] at ha' hb' hc' <;> omega
  have hzero : ∀ π : S3, Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 = 0 := by
    intro π
    have h10 : Multiplicative.toAdd (f (1, Multiplicative.ofAdd 0)).2 = 0 := by
      have : f (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := hf1
      simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) this
    rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · exact h10
    · have := htr_step (1, Multiplicative.ofAdd 0) π htr
      have hmul : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) * (π, Multiplicative.ofAdd 0) =
          (π, Multiplicative.ofAdd 0) := by ext <;> simp
      rw [hmul, h10] at this; exact this
    · have hA := htr_step (1, Multiplicative.ofAdd 0) τ₁ h1
      have hB := htr_step (τ₁, Multiplicative.ofAdd 0) τ₂ h2
      have hmul1 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) * (τ₁, Multiplicative.ofAdd 0) =
          (τ₁, Multiplicative.ofAdd 0) := by ext <;> simp
      have hmul2 : (τ₁, Multiplicative.ofAdd (0 : ℤ)) * (τ₂, Multiplicative.ofAdd 0) =
          (τ₁ * τ₂, Multiplicative.ofAdd 0) := by ext <;> simp
      rw [hmul1] at hA; rw [hmul2] at hB
      exact hB.trans (hA.trans h10)
  intro π n
  refine Prod.ext (hfst_const π n) (Multiplicative.toAdd.injective ?_)
  rw [hfib_id π n, hzero π, zero_add, toAdd_ofAdd]

private def S3ZData : BiHyperData where
  G := S3Z
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @instCountableProd S3 (Multiplicative ℤ) inferInstance
    (Countable.of_equiv ℤ Multiplicative.ofAdd)
  instInf := Infinite.of_injective (fun n : ℕ ↦ ((1 : S3), Multiplicative.ofAdd (n : ℤ)))
    fun m n h ↦ by
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
      simp only [toAdd_ofAdd] at this
      omega
  Touch := s3zTouch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, hsf | hcr⟩ := h
    · obtain ⟨hf1, hf2, k, d, hd, heq⟩ := hsf
      exact ⟨h1.symm, h3, h2, Or.inl ⟨hf1.symm, hf1.symm.trans hf2, k, d, hd, by
        rw [← heq]; ext w; simp [or_left_comm]⟩⟩
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      exact ⟨h1.symm, h3, h2, Or.inr ⟨π, σ, k, m, hm, htr, by
        rw [← heq]; ext w; simp [or_left_comm]⟩⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, hsf | hcr⟩ := h
    · obtain ⟨hf1, hf2, k, d, hd, heq⟩ := hsf
      exact ⟨h2, h1, h3.symm, Or.inl ⟨hf2, hf1, k, d, hd, by
        rw [← heq]; ext w; simp [or_comm]⟩⟩
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      exact ⟨h2, h1, h3.symm, Or.inr ⟨π, σ, k, m, hm, htr, by
        rw [← heq]; ext w; simp [or_comm]⟩⟩
  touch_left := s3zTouch_left
  touch_right := s3zTouch_right
  connected P hP a b := by
    have hstepZ : ∀ (π : S3) (n : ℤ),
        P (π, Multiplicative.ofAdd n) ↔ P (π, Multiplicative.ofAdd (n + 1)) := fun π n ↦
      hP _ _ ⟨(π, Multiplicative.ofAdd (n + 3)),
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        Or.inl ⟨rfl, rfl, n, 3, by simp, by simp⟩⟩
    have hZ : ∀ (π : S3) (n : ℤ),
        P (π, Multiplicative.ofAdd n) ↔ P (π, Multiplicative.ofAdd 0) := by
      intro π n
      induction n using Int.induction_on with
      | zero => rfl
      | succ k ih => exact (hstepZ π k).symm.trans ih
      | pred k ih =>
        have := hstepZ π (-↑k - 1)
        have heq : (-↑k - 1 : ℤ) + 1 = -↑k := by omega
        rw [heq] at this
        exact this.trans ih
    have hstepS : ∀ (π σ : S3), IsTransp σ →
        (P (π, Multiplicative.ofAdd 0) ↔ P (π * σ, Multiplicative.ofAdd 0)) := fun π σ hσ ↦
      hP (π, Multiplicative.ofAdd 0) (π * σ, Multiplicative.ofAdd 0)
        ⟨(π, Multiplicative.ofAdd 100),
          (by intro h; exact hσ.1 (by simpa using (congrArg Prod.fst h).symm)),
          (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this),
          (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this),
          Or.inr ⟨π, σ, 0, 100, by simp, hσ, by simp⟩⟩
    have hS : ∀ π : S3, P (π, Multiplicative.ofAdd 0) ↔ P (1, Multiplicative.ofAdd 0) := by
      intro π
      rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
      · rfl
      · simpa using (hstepS 1 π htr).symm
      · exact (hstepS τ₁ τ₂ h2).symm.trans (by simpa using (hstepS 1 τ₁ h1).symm)
    have h0 : ∀ x : S3Z, P x ↔ P (1, Multiplicative.ofAdd 0) := fun x ↦ by
      have hx : x = (x.1, Multiplicative.ofAdd (Multiplicative.toAdd x.2)) := Prod.ext rfl rfl
      rw [hx]
      exact (hZ x.1 (Multiplicative.toAdd x.2)).trans (hS x.1)
    exact (h0 a).trans (h0 b).symm
  Reserved := {x : S3Z | x.1 ≠ 1 ∧ Multiplicative.toAdd x.2 = 0}
  one_not_mem_reserved h := h.1 rfl
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) + 1000
    let w : S3Z := (1, Multiplicative.ofAdd (M : ℤ))
    have hfar : ∀ t ∈ T, ∀ d ∈ D,
        500 ≤ Multiplicative.toAdd (t * w).2 - Multiplicative.toAdd d.2 := by
      intro t ht d hd
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hd
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    have hbig : ∀ t ∈ T, 500 ≤ Multiplicative.toAdd (t * w).2 := by
      intro t ht
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, fun t _ ↦ Prod.ext (by simp [w]) (mul_comm _ _),
      fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun t ht hres ↦ by linarith [hbig t ht, hres.2],
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have hswap : s3zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, hsf | hcr⟩ := htouch
        · obtain ⟨hf1, hf2, k, d', hd', heq⟩ := hsf
          exact ⟨h2, h1, h3.symm,
            Or.inl ⟨hf2, hf1, k, d', hd', by rw [← heq]; ext u; simp [or_comm]⟩⟩
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          exact ⟨h2, h1, h3.symm,
            Or.inr ⟨π, σ, k, m, hm, htr, by rw [← heq]; ext u; simp [or_comm]⟩⟩
      have habs := abs_le.mp (s3zTouch_z_diff hswap)
      have := hfar t₁ ht₁ d hd
      omega
    · have habs := abs_le.mp (s3zTouch_z_diff htouch)
      have := hfar t ht d₁ hd₁
      omega
  KillIdx := {g : S3 // g ≠ 1}
  instCountKill := inferInstance
  Kills g f :=
    (∀ (π : S3) (n : ℤ), f (π, Multiplicative.ofAdd n) =
      ((f (π, Multiplicative.ofAdd 0)).1, Multiplicative.ofAdd n)) ∧
    (f (g.val, Multiplicative.ofAdd 0)).1 ≠ g.val
  catch_all f hf hf1 hne := by
    have hfib := s3zTouch_fiber_map f hf hf1
    by_contra hall
    push Not at hall
    apply hne
    refine Equiv.ext fun x ↦ ?_
    have hx : x = (x.1, Multiplicative.ofAdd (Multiplicative.toAdd x.2)) := Prod.ext rfl rfl
    rw [hx, hfib x.1 (Multiplicative.toAdd x.2)]
    refine Prod.ext ?_ rfl
    by_cases h1 : x.1 = 1
    · rw [h1]; change (f 1).1 = 1; exact congrArg Prod.fst hf1
    · exact hall ⟨x.1, h1⟩ hfib
  kill_step g D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) + 1000
    let w : S3Z := (g.val, Multiplicative.ofAdd (M : ℤ))
    let C : Finset S3Z := (Finset.univ.filter fun τ : S3 ↦ τ ≠ g.val).image fun τ ↦
      (τ, Multiplicative.ofAdd (M : ℤ))
    have hfar : ∀ t ∈ T, ∀ d ∈ D,
        500 ≤ Multiplicative.toAdd (t * w).2 - Multiplicative.toAdd d.2 := by
      intro t ht d hd
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hd
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    have hbig : ∀ t ∈ T, 500 ≤ Multiplicative.toAdd (t * w).2 := by
      intro t ht
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, C, fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun t ht hres ↦ by linarith [hbig t ht, hres.2],
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_,
      fun v hv hm ↦ ?_, fun v hv t _ hvt ↦ ?_, fun f ⟨hfib, hneq⟩ ↦ ?_⟩
    · have hswap : s3zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, hsf | hcr⟩ := htouch
        · obtain ⟨hf1, hf2, k, d', hd', heq⟩ := hsf
          exact ⟨h2, h1, h3.symm,
            Or.inl ⟨hf2, hf1, k, d', hd', by rw [← heq]; ext u; simp [or_comm]⟩⟩
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          exact ⟨h2, h1, h3.symm,
            Or.inr ⟨π, σ, k, m, hm, htr, by rw [← heq]; ext u; simp [or_comm]⟩⟩
      have habs := abs_le.mp (s3zTouch_z_diff hswap)
      have := hfar t₁ ht₁ d hd
      omega
    · have habs := abs_le.mp (s3zTouch_z_diff htouch)
      have := hfar t ht d₁ hd₁
      omega
    · obtain ⟨τ, _, rfl⟩ := Finset.mem_image.mp hv
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hm
      simp only [toAdd_ofAdd] at hd_le
      omega
    · obtain ⟨τ, hτ, rfl⟩ := Finset.mem_image.mp hv
      have hτne : τ ≠ g.val := (Finset.mem_filter.mp hτ).2
      have h1 := congrArg Prod.fst hvt
      have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hvt
      simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w] at h1 h2
      refine ⟨fun ht1 ↦ hτne (by rw [h1, ht1, one_mul]), by omega⟩
    · rw [hfib g.val (M : ℤ)]
      exact Finset.mem_image.mpr ⟨(f (g.val, Multiplicative.ofAdd 0)).1,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hneq⟩, rfl⟩

/-! #### Instance 5: `⨁ S₃` (`S3Sum`) -/

private abbrev S3Sum := {f : ℕ → S3 // {n | f n ≠ 1}.Finite}

private local instance : DecidableEq S3Sum := Classical.decEq _

private local instance : Group S3Sum where
  one := ⟨fun _ ↦ 1, by simp⟩
  mul x y := ⟨fun n ↦ x.val n * y.val n, (x.property.union y.property).subset fun n hn ↦ by
    by_contra h
    simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at h
    exact hn (by simp [h.1, h.2])⟩
  inv x := ⟨fun n ↦ (x.val n)⁻¹, x.property.subset fun n hn ↦ by simpa using hn⟩
  mul_assoc a b c := Subtype.ext (funext fun n ↦ mul_assoc (a.val n) (b.val n) (c.val n))
  one_mul a := Subtype.ext (funext fun n ↦ one_mul (a.val n))
  mul_one a := Subtype.ext (funext fun n ↦ mul_one (a.val n))
  inv_mul_cancel a := Subtype.ext (funext fun n ↦ inv_mul_cancel (a.val n))

private def s3Supp (x : S3Sum) : Finset ℕ := x.property.toFinset

private theorem mem_s3Supp {x : S3Sum} {n : ℕ} : n ∈ s3Supp x ↔ x.val n ≠ 1 :=
  Set.Finite.mem_toFinset _

private def s3Single (n : ℕ) (σ : S3) : S3Sum :=
  ⟨fun k ↦ if k = n then σ else 1, (Set.finite_singleton n).subset fun k hk ↦ by
    by_contra hne
    exact hk (by simp [Set.mem_singleton_iff.not.mp hne])⟩

private theorem s3Single_apply (n : ℕ) (σ : S3) (k : ℕ) :
    (s3Single n σ).val k = if k = n then σ else 1 := rfl

private theorem s3Single_one (n : ℕ) : s3Single n 1 = 1 :=
  Subtype.ext (funext fun k ↦ by simp [s3Single]; rfl)

private theorem s3Single_mul_same (n : ℕ) (σ τ : S3) :
    s3Single n σ * s3Single n τ = s3Single n (σ * τ) :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1) * (if k = n then τ else 1) = if k = n then σ * τ else 1
    split_ifs <;> simp)

private theorem s3Single_inv (n : ℕ) (σ : S3) : (s3Single n σ)⁻¹ = s3Single n σ⁻¹ :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1)⁻¹ = if k = n then σ⁻¹ else 1
    split_ifs <;> simp)

private theorem s3Single_comm {n m : ℕ} (hne : n ≠ m) (σ τ : S3) :
    s3Single n σ * s3Single m τ = s3Single m τ * s3Single n σ :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1) * (if k = m then τ else 1) =
      (if k = m then τ else 1) * (if k = n then σ else 1)
    by_cases h1 : k = n <;> by_cases h2 : k = m <;> simp_all)

private theorem s3Single_conj (h : S3Sum) (n : ℕ) (σ : S3) :
    h⁻¹ * s3Single n σ * h = s3Single n ((h.val n)⁻¹ * σ * h.val n) :=
  Subtype.ext (funext fun k ↦ by
    change (h.val k)⁻¹ * (if k = n then σ else 1) * h.val k =
      if k = n then (h.val n)⁻¹ * σ * h.val n else 1
    split_ifs with hk
    · subst hk; rfl
    · simp)

private theorem s3Supp_single {n : ℕ} {σ : S3} (hσ : σ ≠ 1) : s3Supp (s3Single n σ) = {n} := by
  ext k
  simp only [mem_s3Supp, s3Single_apply, Finset.mem_singleton]
  split_ifs with hk
  · simp only [ne_eq, hσ, not_false_eq_true, hk]
  · simp only [ne_eq, not_true_eq_false, hk]

private theorem s3Supp_one : s3Supp 1 = ∅ := by
  ext k; simp [mem_s3Supp]; rfl

private theorem countable_s3Sum : Countable S3Sum := by
  refine Function.Injective.countable
    (f := fun x : S3Sum ↦ (s3Supp x).image fun k ↦ (k, x.val k)) ?_
  intro x y h
  dsimp only at h
  refine Subtype.ext (funext fun k ↦ ?_)
  by_cases hx : x.val k = 1
  · by_cases hy : y.val k = 1
    · exact hx.trans hy.symm
    · have hmem : (k, y.val k) ∈ (s3Supp y).image fun n ↦ (n, y.val n) :=
        Finset.mem_image.mpr ⟨k, mem_s3Supp.mpr hy, rfl⟩
      rw [← h] at hmem
      obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
      obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
      exact absurd (hv.symm.trans hx) hy
  · have hmem : (k, x.val k) ∈ (s3Supp x).image fun n ↦ (n, x.val n) :=
      Finset.mem_image.mpr ⟨k, mem_s3Supp.mpr hx, rfl⟩
    rw [h] at hmem
    obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
    obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
    exact hv.symm

private def s3sEdge (u v w : S3Sum) : Prop :=
  ∃ (g : S3Sum) (n j : ℕ) (σ τ ρ : S3),
    j < n + 3 ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
    ({u, v, w} : Finset S3Sum) =
      {g, g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ}

private def s3sTouch (a b c : S3Sum) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ s3sEdge a b c

private theorem s3s_triple_supp {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    s3Supp (s3Single n σ) = {n} ∧
    s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : s3Supp (s3Single n σ) = {n} := s3Supp_single hσ.1
  have h2 : s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
    change (if m = 2 * kIdx n j then τ else 1) * (if m = 2 * kIdx n j + 1 then ρ else 1) ≠ 1 ↔ _
    by_cases hm1 : m = 2 * kIdx n j <;> by_cases hm2 : m = 2 * kIdx n j + 1 <;>
      simp [hm1, hm2, hτ.1, hρ.1]
  have h3 : s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
    change (if m = n then σ else 1) * (if m = 2 * kIdx n j then τ else 1) *
      (if m = 2 * kIdx n j + 1 then ρ else 1) ≠ 1 ↔ _
    by_cases hm0 : m = n
    · rw [hm0]; simp [show n ≠ 2 * kIdx n j by omega, show n ≠ 2 * kIdx n j + 1 by omega, hσ.1]
    · by_cases hm1 : m = 2 * kIdx n j
      · rw [hm1]; simp [show 2 * kIdx n j ≠ n by omega, hτ.1]
      · by_cases hm2 : m = 2 * kIdx n j + 1
        · rw [hm2]; simp [show 2 * kIdx n j + 1 ≠ n by omega, hρ.1]
        · simp only [hm0, ↓reduceIte, hm1, mul_one, hm2, ne_eq, not_true_eq_false, or_self]
  exact ⟨h1, h2, h3⟩

private theorem s3s_triple_cards {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    (s3Supp (s3Single n σ)).card = 1 ∧
    (s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)).card = 2 ∧
    (s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ *
      s3Single (2 * kIdx n j + 1) ρ)).card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h2, h3⟩ := s3s_triple_supp (n := n) (j := j) hσ hτ hρ
  rw [h1, h2, h3]
  refine ⟨by simp, Finset.card_pair (by omega), ?_⟩
  rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem s3s_triple_ne {g : S3Sum} {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    g ≠ g * s3Single n σ ∧
    g ≠ g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
    g * s3Single n σ ≠ g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨hc1, hc2, hc3⟩ := s3s_triple_cards (n := n) (j := j) hσ hτ hρ
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have := congrArg (fun x ↦ g⁻¹ * x) h
    simp only [inv_mul_cancel, inv_mul_cancel_left] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc1] at hc; omega
  · have := congrArg (fun x ↦ g⁻¹ * x) h
    have hrhs : g⁻¹ * (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
        s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by group
    rw [inv_mul_cancel, hrhs] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc2] at hc; omega
  · have := congrArg (fun x ↦ (g * s3Single n σ)⁻¹ * x) h
    have hrhs : (g * s3Single n σ)⁻¹ *
        (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
        s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
      have hinv : (s3Single n σ)⁻¹ = s3Single n σ := by
        rw [s3Single_inv]; congr 1
        have := congrArg (fun x ↦ σ⁻¹ * x) hσ.2
        simpa [← mul_assoc] using this.symm
      rw [mul_inv_rev, hinv]; group
    rw [inv_mul_cancel, hrhs] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc3] at hc; omega

private theorem s3s_pair_cases {g u v w : S3Sum} {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) (hne : u ≠ v)
    (heq : ({u, v, w} : Finset S3Sum) =
      {g, g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ}) :
    (u⁻¹ * v = s3Single n σ ∧ ({u, v} : Finset S3Sum) = {g, g * s3Single n σ} ∧
      w = g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) ∨
    (u⁻¹ * v = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
      ({u, v} : Finset S3Sum) =
        {g, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} ∧
      w = g * s3Single n σ) ∨
    (u⁻¹ * v = s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
      ({u, v} : Finset S3Sum) =
        {g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} ∧
      w = g) := by
  have hlt := lt_two_mul_kIdx n j
  have hinv_s : ∀ (m : ℕ) (s : S3), IsTransp s → (s3Single m s)⁻¹ = s3Single m s := fun m s hs ↦ by
    rw [s3Single_inv]; congr 1
    have := congrArg (fun x ↦ s⁻¹ * x) hs.2
    simpa [← mul_assoc] using this.symm
  set A := g
  set B := g * s3Single n σ
  set C := g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ
  obtain ⟨hneAB, hneAC, hneBC⟩ := s3s_triple_ne (g := g) (n := n) (j := j) hσ hτ hρ
  have hAB : A⁻¹ * B = s3Single n σ := by simp only [inv_mul_cancel_left, A, B]
  have hBA : B⁻¹ * A = s3Single n σ := by
    simp only [mul_inv_rev, hinv_s n σ hσ, mul_assoc, inv_mul_cancel, mul_one, B, A]
  have hAC : A⁻¹ * C = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    simp only [mul_assoc, inv_mul_cancel_left, A, C]
  have hCA : C⁻¹ * A = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp [A, C]
    have heq1 : (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)⁻¹ * g =
        (s3Single (2 * kIdx n j + 1) ρ)⁻¹ * (s3Single (2 * kIdx n j) τ)⁻¹ := by group
    rw [heq1, hinv_s _ τ hτ, hinv_s _ ρ hρ, s3Single_comm (by omega)]
  have hBC : B⁻¹ * C =
      s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp [B, C]
    rw [mul_inv_rev, hinv_s n σ hσ]; group
  have hCB : C⁻¹ * B =
      s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp [B, C]
    have heq1 : (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)⁻¹ *
        (g * s3Single n σ) =
        (s3Single (2 * kIdx n j + 1) ρ)⁻¹ * (s3Single (2 * kIdx n j) τ)⁻¹ * s3Single n σ := by group
    rw [heq1, hinv_s _ τ hτ, hinv_s _ ρ hρ,
      mul_assoc, s3Single_comm (show 2 * kIdx n j ≠ n by omega),
      ← mul_assoc (s3Single (2 * kIdx n j + 1) ρ),
      s3Single_comm (show 2 * kIdx n j + 1 ≠ n by omega),
      mul_assoc (s3Single n σ),
      s3Single_comm (show 2 * kIdx n j + 1 ≠ 2 * kIdx n j by omega),
      ← mul_assoc]
  have hu : u ∈ ({A, B, C} : Finset S3Sum) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset S3Sum) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hA : A ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hA hB hC
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left; refine ⟨hAB, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; left; refine ⟨hAC, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · left; refine ⟨hBA, Finset.pair_comm _ _, ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; refine ⟨hBC, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; left; refine ⟨hCA, Finset.pair_comm _ _, ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; refine ⟨hCB, Finset.pair_comm _ _, ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem s3s_deg_single (n : ℕ) {σ : S3} (hσ : IsTransp σ) :
    let Tr := Finset.univ.filter IsTransp
    let P := (Finset.range (n + 3)) ×ˢ (Tr ×ˢ Tr)
    let S : Finset S3Sum :=
      (P.image fun q ↦ s3Single (2 * kIdx n q.1) q.2.1 * s3Single (2 * kIdx n q.1 + 1) q.2.2) ∪
      (P.image fun q ↦ s3Single n σ * s3Single (2 * kIdx n q.1) q.2.1 *
        s3Single (2 * kIdx n q.1 + 1) q.2.2)
    (∀ w, w ∈ S ↔ s3sEdge 1 (s3Single n σ) w) ∧ S.card = 18 * (n + 3) := by
  intro Tr P S
  set S₁ := P.image fun q ↦ s3Single (2 * kIdx n q.1) q.2.1 * s3Single (2 * kIdx n q.1 + 1) q.2.2
  set S₂ := P.image fun q ↦ s3Single n σ * s3Single (2 * kIdx n q.1) q.2.1 *
    s3Single (2 * kIdx n q.1 + 1) q.2.2
  have hne : (1 : S3Sum) ≠ s3Single n σ := fun h ↦ by
    have := congrArg (fun x ↦ (s3Supp x).card) h
    rw [s3Supp_one, Finset.card_empty, s3Supp_single hσ.1, Finset.card_singleton] at this
    omega
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨⟨j, τ, ρ⟩, hq, rfl⟩ := Finset.mem_image.mp h1
        simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
          Finset.mem_univ, true_and] at hq
        exact ⟨1, n, j, σ, τ, ρ, hq.1, hσ, hq.2.1, hq.2.2, by simp⟩
      · obtain ⟨⟨j, τ, ρ⟩, hq, rfl⟩ := Finset.mem_image.mp h2
        simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
          Finset.mem_univ, true_and] at hq
        refine ⟨s3Single n σ, n, j, σ, τ, ρ, hq.1, hσ, hq.2.1, hq.2.2, ?_⟩
        rw [s3Single_mul_same, hσ.2, s3Single_one, Finset.insert_comm]
    · rintro ⟨g, m, j, σ', τ, ρ, hj, hσ', hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ' hτ hρ hne heq with ⟨hrat, hpair, rfl⟩ | ⟨hrat, _, _⟩ | ⟨hrat, _, _⟩
      · rw [inv_one, one_mul] at hrat
        have hm : n = m := by
          have := congrArg s3Supp hrat
          rw [s3Supp_single hσ.1, s3Supp_single hσ'.1] at this
          exact Finset.singleton_injective this
        subst hm
        have hσeq : σ = σ' := by
          have := congrArg (fun x : S3Sum ↦ x.val n) hrat
          simpa [s3Single_apply] using this
        subst hσeq
        have hg : g = 1 ∨ g = s3Single n σ := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        have hmemP : (j, τ, ρ) ∈ P :=
          Finset.mem_product.mpr ⟨Finset.mem_range.mpr hj,
            Finset.mem_product.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hτ⟩,
              Finset.mem_filter.mpr ⟨Finset.mem_univ _, hρ⟩⟩⟩
        rcases hg with rfl | rfl
        · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(j, τ, ρ), hmemP, by simp⟩)
        · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(j, τ, ρ), hmemP, rfl⟩)
      · exfalso; rw [inv_one, one_mul] at hrat
        have := congrArg (fun x ↦ (s3Supp x).card) hrat
        rw [(s3s_triple_cards (n := n) (j := 0) hσ hσ hσ).1,
          (s3s_triple_cards (n := m) (j := j) hσ' hτ hρ).2.1] at this; omega
      · exfalso; rw [inv_one, one_mul] at hrat
        have := congrArg (fun x ↦ (s3Supp x).card) hrat
        rw [(s3s_triple_cards (n := n) (j := 0) hσ hσ hσ).1,
          (s3s_triple_cards (n := m) (j := j) hσ' hτ hρ).2.2] at this; omega
  · have hdisj : Disjoint S₁ S₂ := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨⟨j₁, τ₁, ρ₁⟩, hq1, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨⟨j₂, τ₂, ρ₂⟩, hq2, h2⟩ := Finset.mem_image.mp hx2
      simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have := congrArg (fun y ↦ (s3Supp y).card) h2
      rw [(s3s_triple_cards (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.1,
        (s3s_triple_cards (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.2] at this
      omega
    have hPcard : P.card = 9 * (n + 3) := by
      simp only [P, Tr, Finset.card_product, Finset.card_range, isTransp_card]; ring
    have hcard1 : S₁.card = P.card := by
      rw [Finset.card_image_of_injOn]
      rintro ⟨j₁, τ₁, ρ₁⟩ hq1 ⟨j₂, τ₂, ρ₂⟩ hq2 heq
      simp only [Finset.mem_coe, P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have hsupp := congrArg s3Supp heq
      rw [(s3s_triple_supp (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.1,
        (s3s_triple_supp (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.1] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hj : j₁ = j₂ := (kIdx_inj hq1.1 hq2.1 (by omega)).2
      subst hj
      have hτ : τ₁ = τ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁)) heq
        change (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ ≠ 2 * kIdx n j₁ + 1 by omega] using this
      have hρ : ρ₁ = ρ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁ + 1)) heq
        change (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ + 1 ≠ 2 * kIdx n j₁ by omega] using this
      subst hτ; subst hρ; rfl
    have hcard2 : S₂.card = P.card := by
      rw [Finset.card_image_of_injOn]
      rintro ⟨j₁, τ₁, ρ₁⟩ hq1 ⟨j₂, τ₂, ρ₂⟩ hq2 heq
      simp only [Finset.mem_coe, P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have hlt₁ := lt_two_mul_kIdx n j₁
      have hlt₂ := lt_two_mul_kIdx n j₂
      have hsupp := congrArg s3Supp heq
      rw [(s3s_triple_supp (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.2,
        (s3s_triple_supp (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.2] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false, or_true]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hj : j₁ = j₂ := (kIdx_inj hq1.1 hq2.1 (by omega)).2
      subst hj
      have hτ : τ₁ = τ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁)) heq
        change (if 2 * kIdx n j₁ = n then σ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ = n then σ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ ≠ n by omega,
          show 2 * kIdx n j₁ ≠ 2 * kIdx n j₁ + 1 by omega] using this
      have hρ : ρ₁ = ρ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁ + 1)) heq
        change (if 2 * kIdx n j₁ + 1 = n then σ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ + 1 = n then σ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ + 1 ≠ n by omega,
          show 2 * kIdx n j₁ + 1 ≠ 2 * kIdx n j₁ by omega] using this
      subst hτ; subst hρ; rfl
    rw [Finset.card_union_of_disjoint hdisj, hcard1, hcard2, hPcard]; ring

private theorem s3s_deg_other {v : S3Sum} (hv1 : v ≠ 1)
    (hv_not : ¬∃ n σ, IsTransp σ ∧ v = s3Single n σ) :
    ∃ T : Finset S3Sum, (∀ w, s3sEdge 1 v w → w ∈ T) ∧ T.card ≤ 6 := by
  by_cases hex : ∃ w, s3sEdge 1 v w
  · obtain ⟨w₀, g₀, n₀, j₀, σ₀, τ₀, ρ₀, hj₀, hσ₀, hτ₀, hρ₀, heq₀⟩ := hex
    rcases s3s_pair_cases hσ₀ hτ₀ hρ₀ hv1.symm heq₀ with
      ⟨hrat₀, _, _⟩ | ⟨hrat₀, _, _⟩ | ⟨hrat₀, _, _⟩
    · rw [inv_one, one_mul] at hrat₀
      exact (hv_not ⟨n₀, σ₀, hσ₀, hrat₀⟩).elim
    · let Tr := Finset.univ.filter IsTransp
      let T : Finset S3Sum := (Tr.image fun σ ↦ s3Single n₀ σ) ∪
        (Tr.image fun σ ↦ v * s3Single n₀ σ)
      refine ⟨T, ?_, ?_⟩
      · intro w ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
        rcases s3s_pair_cases hσ hτ hρ hv1.symm heq with
          ⟨hrat, _, _⟩ | ⟨hrat, hpair, rfl⟩ | ⟨hrat, _, _⟩
        · rw [inv_one, one_mul] at hrat
          exact (hv_not ⟨n, σ, hσ, hrat⟩).elim
        · rw [inv_one, one_mul] at hrat hrat₀
          have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
              {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
            rw [← (s3s_triple_supp (n := n) (j := j) hσ hτ hρ).2.1,
              ← (s3s_triple_supp (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.1, ← hrat, hrat₀]
          have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
            hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
                one_ne_zero, or_false]
          simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
          obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ (by omega)
          have hg : g = 1 ∨ g = v := by
            have := Finset.ext_iff.mp hpair g
            simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
            exact this
          have hσTr : σ ∈ Tr := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hσ⟩
          rcases hg with rfl | rfl
          · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨σ, hσTr, by simp⟩)
          · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨σ, hσTr, rfl⟩)
        · exfalso; rw [inv_one, one_mul] at hrat hrat₀
          have := congrArg (fun x ↦ (s3Supp x).card) (hrat₀.symm.trans hrat)
          rw [(s3s_triple_cards (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.1,
            (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.2] at this; omega
      · calc T.card ≤ (Tr.image fun σ ↦ s3Single n₀ σ).card +
              (Tr.image fun σ ↦ v * s3Single n₀ σ).card := Finset.card_union_le _ _
          _ ≤ Tr.card + Tr.card := Nat.add_le_add Finset.card_image_le Finset.card_image_le
          _ = 6 := by simp only [isTransp_card, Nat.reduceAdd, Tr]
    · refine ⟨{s3Single n₀ σ₀, s3Single (2 * kIdx n₀ j₀) τ₀ * s3Single (2 * kIdx n₀ j₀ + 1) ρ₀},
        ?_, le_trans Finset.card_le_two (by decide)⟩
      intro w ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ hτ hρ hv1.symm heq with
        ⟨hrat, _, _⟩ | ⟨hrat, _, _⟩ | ⟨hrat, hpair, hw⟩
      · rw [inv_one, one_mul] at hrat
        exact (hv_not ⟨n, σ, hσ, hrat⟩).elim
      · exfalso; rw [inv_one, one_mul] at hrat hrat₀
        have := congrArg (fun x ↦ (s3Supp x).card) (hrat₀.symm.trans hrat)
        rw [(s3s_triple_cards (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.2,
          (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.1] at this; omega
      · rw [inv_one, one_mul] at hrat hrat₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (s3s_triple_supp (n := n) (j := j) hσ hτ hρ).2.2,
            ← (s3s_triple_supp (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.2, ← hrat, hrat₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hveq : s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ =
            s3Single n σ₀ * s3Single (2 * kIdx n j) τ₀ * s3Single (2 * kIdx n j + 1) ρ₀ :=
          hrat.symm.trans hrat₀
        have hσeq : σ = σ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val n) hveq
          change (if n = n then σ else 1) * (if n = 2 * kIdx n j then τ else 1) *
              (if n = 2 * kIdx n j + 1 then ρ else 1) =
            (if n = n then σ₀ else 1) * (if n = 2 * kIdx n j then τ₀ else 1) *
              (if n = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa [show n ≠ 2 * kIdx n j by omega, show n ≠ 2 * kIdx n j + 1 by omega] using this
        have hτeq : τ = τ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j)) hveq
          change (if 2 * kIdx n j = n then σ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j then τ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j + 1 then ρ else 1) =
            (if 2 * kIdx n j = n then σ₀ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j then τ₀ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa [show 2 * kIdx n j ≠ n by omega,
            show 2 * kIdx n j ≠ 2 * kIdx n j + 1 by omega] using this
        have hρeq : ρ = ρ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j + 1)) hveq
          change (if 2 * kIdx n j + 1 = n then σ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j then τ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j + 1 then ρ else 1) =
            (if 2 * kIdx n j + 1 = n then σ₀ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j then τ₀ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa [show 2 * kIdx n j + 1 ≠ n by omega,
            show 2 * kIdx n j + 1 ≠ 2 * kIdx n j by omega] using this
        subst hσeq; subst hτeq; subst hρeq
        have h1mem : (1 : S3Sum) ∈
            ({g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} :
              Finset S3Sum) := hpair ▸ by simp only [Finset.mem_insert, Finset.mem_singleton,
                  true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1mem
        rcases h1mem with h | h
        · have hg : g = s3Single n σ := by
            have := congrArg (fun x ↦ x * s3Single n σ) h
            rw [one_mul, mul_assoc, s3Single_mul_same, hσ.2, s3Single_one, mul_one] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
        · have hg : g = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
            have := congrArg
              (fun x ↦ x * (s3Single (2 * kIdx n j + 1) ρ * s3Single (2 * kIdx n j) τ)) h
            have hmul : g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ *
                (s3Single (2 * kIdx n j + 1) ρ * s3Single (2 * kIdx n j) τ) = g := by
              rw [mul_assoc (g * s3Single (2 * kIdx n j) τ),
                ← mul_assoc (s3Single (2 * kIdx n j + 1) ρ), s3Single_mul_same, hρ.2,
                s3Single_one, one_mul, mul_assoc g, s3Single_mul_same, hτ.2, s3Single_one, mul_one]
            rw [one_mul, hmul, s3Single_comm (by omega)] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · exact ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp⟩

private theorem s3sTouch_left (h a b c : S3Sum) :
    s3sTouch (h * a) (h * b) (h * c) ↔ s3sTouch a b c := by
  have hedge : s3sEdge (h * a) (h * b) (h * c) ↔ s3sEdge a b c := by
    constructor
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨h⁻¹ * g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, h * w = p ↔ w = h⁻¹ * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_left], fun hp ↦ by rw [hp, mul_inv_cancel_left]⟩
      simpa [hmul, mul_assoc] using hw
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨h * g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h⁻¹ * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, h⁻¹ * w = p ↔ w = h * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_left], fun hp ↦ by rw [hp, inv_mul_cancel_left]⟩
      simpa [hmul, mul_assoc] using hw
  simp only [s3sTouch, ne_eq, mul_right_inj, hedge]

private theorem s3sTouch_right (h a b c : S3Sum) :
    s3sTouch (a * h) (b * h) (c * h) ↔ s3sTouch a b c := by
  have hedge : s3sEdge (a * h) (b * h) (c * h) ↔ s3sEdge a b c := by
    constructor
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨g * h⁻¹, n, j, h.val n * σ * (h.val n)⁻¹,
        h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹,
        h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹, hj,
        by simpa using (isTransp_conj (h.val n)⁻¹ σ).mpr hσ,
        by simpa using (isTransp_conj (h.val (2 * kIdx n j))⁻¹ τ).mpr hτ,
        by simpa using (isTransp_conj (h.val (2 * kIdx n j + 1))⁻¹ ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, w * h = p ↔ w = p * h⁻¹ := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_right], fun hp ↦ by rw [hp, inv_mul_cancel_right]⟩
      have h1 : g * h⁻¹ * s3Single n (h.val n * σ * (h.val n)⁻¹) = g * s3Single n σ * h⁻¹ := by
        have hc : h * s3Single n σ * h⁻¹ = s3Single n (h.val n * σ * (h.val n)⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ n σ
          have hinv1 : (h⁻¹).val n = (h.val n)⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        rw [← hc]; group
      have h2 : g * h⁻¹ *
          s3Single (2 * kIdx n j) (h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹) *
          s3Single (2 * kIdx n j + 1)
            (h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹) =
          g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ * h⁻¹ := by
        have hc1 : h * s3Single (2 * kIdx n j) τ * h⁻¹ =
            s3Single (2 * kIdx n j) (h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ (2 * kIdx n j) τ
          have hinv1 : (h⁻¹).val (2 * kIdx n j) = (h.val (2 * kIdx n j))⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        have hc2 : h * s3Single (2 * kIdx n j + 1) ρ * h⁻¹ =
            s3Single (2 * kIdx n j + 1)
              (h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ (2 * kIdx n j + 1) ρ
          have hinv1 : (h⁻¹).val (2 * kIdx n j + 1) = (h.val (2 * kIdx n j + 1))⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        rw [← hc1, ← hc2]; group
      simpa [hmul, h1, h2] using hw
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨g * h, n, j, (h.val n)⁻¹ * σ * h.val n,
        (h.val (2 * kIdx n j))⁻¹ * τ * h.val (2 * kIdx n j),
        (h.val (2 * kIdx n j + 1))⁻¹ * ρ * h.val (2 * kIdx n j + 1), hj,
        (isTransp_conj (h.val n) σ).mpr hσ,
        (isTransp_conj (h.val (2 * kIdx n j)) τ).mpr hτ,
        (isTransp_conj (h.val (2 * kIdx n j + 1)) ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h⁻¹)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, w * h⁻¹ = p ↔ w = p * h := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_right], fun hp ↦ by rw [hp, mul_inv_cancel_right]⟩
      have h1 : g * h * s3Single n ((h.val n)⁻¹ * σ * h.val n) = g * s3Single n σ * h := by
        rw [← s3Single_conj h n σ]; group
      have h2 : g * h *
          s3Single (2 * kIdx n j) ((h.val (2 * kIdx n j))⁻¹ * τ * h.val (2 * kIdx n j)) *
          s3Single (2 * kIdx n j + 1)
            ((h.val (2 * kIdx n j + 1))⁻¹ * ρ * h.val (2 * kIdx n j + 1)) =
          g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ * h := by
        rw [← s3Single_conj h (2 * kIdx n j) τ, ← s3Single_conj h (2 * kIdx n j + 1) ρ]; group
      simpa [hmul, h1, h2] using hw
  simp only [s3sTouch, ne_eq, mul_left_inj, hedge]

private theorem s3sEdge_ne {u v w : S3Sum} (h : s3sEdge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨g, n, j, σ, τ, ρ, _, hσ, hτ, hρ, heq⟩ := h
  obtain ⟨hne1, hne2, hne3⟩ := s3s_triple_ne (g := g) (n := n) (j := j) hσ hτ hρ
  have h3 : ({u, v, w} : Finset S3Sum).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset S3Sum).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset S3Sum).card ≤ 2 := by
      have he : ({u, v, u} : Finset S3Sum) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset S3Sum).card ≤ 2 := by
      have he : ({u, v, v} : Finset S3Sum) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he]; exact Finset.card_le_two
    omega

private theorem s3Sum_ind {P : S3Sum → Prop} (h1 : P 1)
    (hstep : ∀ x n σ, IsTransp σ → P x → P (x * s3Single n σ)) (x : S3Sum) : P x := by
  have hgen : ∀ x n γ, P x → P (x * s3Single n γ) := fun x n γ hx ↦ by
    rcases s3_gen_transp γ with rfl | htr | ⟨τ₁, τ₂, hτ1, hτ2, rfl⟩
    · simpa [s3Single_one] using hx
    · exact hstep x n γ htr hx
    · rw [← s3Single_mul_same, ← mul_assoc]
      exact hstep _ n τ₂ hτ2 (hstep x n τ₁ hτ1 hx)
  suffices h : ∀ (S : Finset ℕ) (x : S3Sum), s3Supp x ⊆ S → P x from h (s3Supp x) x Subset.rfl
  intro S
  induction S using Finset.induction with
  | empty =>
    intro x hx
    have hx1 : x = 1 := Subtype.ext (funext fun k ↦ by
      by_contra hne; exact Finset.notMem_empty k (hx (mem_s3Supp.mpr hne)))
    rwa [hx1]
  | insert a s ha ih =>
    intro x hx
    let y := x * s3Single a (x.val a)⁻¹
    have hy_sub : s3Supp y ⊆ s := by
      intro k hk
      have hky : y.val k ≠ 1 := mem_s3Supp.mp hk
      by_cases hka : k = a
      · subst hka
        exfalso; apply hky
        change x.val k * (if k = k then (x.val k)⁻¹ else 1) = 1
        simp only [ne_eq, ↓reduceIte, mul_inv_cancel]
      · have hkx : k ∈ s3Supp x := mem_s3Supp.mpr fun h1 ↦ hky (by
          change x.val k * (if k = a then (x.val a)⁻¹ else 1) = 1; simp [h1, hka])
        exact (Finset.mem_insert.mp (hx hkx)).resolve_left hka
    have hx_eq : x = y * s3Single a (x.val a) := by
      dsimp [y]
      rw [mul_assoc, s3Single_mul_same, inv_mul_cancel, s3Single_one, mul_one]
    rw [hx_eq]
    exact hgen y a (x.val a) (ih y hy_sub)

private theorem s3sTouch_coordwise (f : S3Sum ≃ S3Sum)
    (hf : ∀ a b c, s3sTouch (f a) (f b) (f c) ↔ s3sTouch a b c)
    (hf1 : f 1 = 1) :
    (∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧ (∀ x, s3Supp (f x) = s3Supp x) := by
  have hf_edge : ∀ a b c, s3sEdge (f a) (f b) (f c) ↔ s3sEdge a b c := by
    intro a b c
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := s3sEdge_ne h
      exact ((hf a b c).mp ⟨h1, h2, h3, h⟩).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := s3sEdge_ne h
      exact ((hf a b c).mpr ⟨h1, h2, h3, h⟩).2.2.2
  have hstep_tr : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ →
      ∃ σ', IsTransp σ' ∧ f (x * s3Single n σ) = f x * s3Single n σ' := by
    intro x n σ hσ
    let φ : S3Sum ≃ S3Sum := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hφ : ∀ a b c, s3sEdge (φ a) (φ b) (φ c) ↔ s3sEdge a b c := fun a b c ↦ by
      have hL : ∀ (h u v w : S3Sum), s3sEdge (h * u) (h * v) (h * w) ↔ s3sEdge u v w := by
        intro h u v w
        constructor
        · intro he; obtain ⟨h1, h2, h3⟩ := s3sEdge_ne he
          exact ((s3sTouch_left h u v w).mp ⟨h1, h2, h3, he⟩).2.2.2
        · intro he; obtain ⟨h1, h2, h3⟩ := s3sEdge_ne he
          exact ((s3sTouch_left h u v w).mpr ⟨h1, h2, h3, he⟩).2.2.2
      change s3sEdge ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
      rw [hL, hf_edge, hL]
    have hφ1 : φ 1 = 1 := by change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
    set v := φ (s3Single n σ)
    have hv1 : v ≠ 1 := by
      rw [← hφ1]; exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z ↦ (s3Supp z).card) h
        rw [s3Supp_single hσ.1, s3Supp_one, Finset.card_singleton, Finset.card_empty] at this
        omega
    have hex_tr : ∃ m σ', IsTransp σ' ∧ v = s3Single m σ' := by
      by_contra hnot
      obtain ⟨T, hT, hTle⟩ := s3s_deg_other hv1 hnot
      obtain ⟨hS, hSc⟩ := s3s_deg_single n hσ
      exact not_card_witness_le φ hφ (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa [hφ1, v] using hw)) (by omega)
    obtain ⟨m, σ', hσ', hv_eq⟩ := hex_tr
    have hcard_eq : 18 * (n + 3) = 18 * (m + 3) := by
      obtain ⟨hSn, hcn⟩ := s3s_deg_single n hσ
      obtain ⟨hSm, hcm⟩ := s3s_deg_single m hσ'
      rw [← hcn, ← hcm]
      exact card_witness_eq φ hφ hSn (fun w ↦ by simpa [hφ1, v, hv_eq] using hSm w)
    have hnm : n = m := by omega
    subst hnm
    refine ⟨σ', hσ', ?_⟩
    have hv_def : (f x)⁻¹ * f (x * s3Single n σ) = s3Single n σ' := hv_eq
    have := congrArg (fun z ↦ f x * z) hv_def
    simpa [← mul_assoc] using this
  have hstep_gen : ∀ (x : S3Sum) (n : ℕ) (γ : S3) (k : ℕ), k ≠ n →
      (f (x * s3Single n γ)).val k = (f x).val k := by
    intro x n γ k hkn
    rcases s3_gen_transp γ with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · simp only [ne_eq, s3Single_one, mul_one]
    · obtain ⟨σ', _, heq⟩ := hstep_tr x n γ htr
      rw [heq]; change (f x).val k * (if k = n then σ' else 1) = (f x).val k
      simp only [ne_eq, hkn, ↓reduceIte, mul_one]
    · rw [← s3Single_mul_same, ← mul_assoc]
      obtain ⟨σ₂, _, heq2⟩ := hstep_tr (x * s3Single n τ₁) n τ₂ h2
      obtain ⟨σ₁, _, heq1⟩ := hstep_tr x n τ₁ h1
      rw [heq2, heq1]
      change (f x).val k * (if k = n then σ₁ else 1) * (if k = n then σ₂ else 1) = (f x).val k
      simp only [ne_eq, hkn, ↓reduceIte, mul_one]
  have hcoord_eq : ∀ (x y : S3Sum) (k : ℕ), x.val k = y.val k → (f x).val k = (f y).val k := by
    intro x y k hxy
    have hd : (x⁻¹ * y).val k = 1 := by
      change (x.val k)⁻¹ * y.val k = 1; rw [hxy, inv_mul_cancel]
    have haux : ∀ (z : S3Sum), z.val k = 1 → (f (x * z)).val k = (f x).val k := by
      suffices ∀ (S : Finset ℕ) (z : S3Sum), s3Supp z ⊆ S → k ∉ S →
          (f (x * z)).val k = (f x).val k by
        intro z hz
        exact this (s3Supp z) z Subset.rfl (fun hm ↦ mem_s3Supp.mp hm hz)
      intro S
      induction S using Finset.induction with
      | empty =>
        intro z hz _
        have hz1 : z = 1 := Subtype.ext (funext fun m ↦ by
          by_contra hne; exact Finset.notMem_empty m (hz (mem_s3Supp.mpr hne)))
        simp only [ne_eq, hz1, mul_one]
      | insert a s ha ih =>
        intro z hz hk
        have hka : k ≠ a := fun h ↦ hk (h ▸ Finset.mem_insert_self a s)
        have hks : k ∉ s := fun h ↦ hk (Finset.mem_insert_of_mem h)
        let z' := z * s3Single a (z.val a)⁻¹
        have hz'_sub : s3Supp z' ⊆ s := by
          intro m hm
          have hmz' : z'.val m ≠ 1 := mem_s3Supp.mp hm
          by_cases hma : m = a
          · subst hma; exfalso; apply hmz'
            change z.val m * (if m = m then (z.val m)⁻¹ else 1) = 1; simp only [ne_eq, ↓reduceIte,
                mul_inv_cancel]
          · have hmz : m ∈ s3Supp z := mem_s3Supp.mpr fun h1 ↦ hmz' (by
              change z.val m * (if m = a then (z.val a)⁻¹ else 1) = 1; simp [h1, hma])
            exact (Finset.mem_insert.mp (hz hmz)).resolve_left hma
        have hz_eq : z = z' * s3Single a (z.val a) := by
          dsimp [z']; rw [mul_assoc, s3Single_mul_same, inv_mul_cancel, s3Single_one, mul_one]
        rw [hz_eq, ← mul_assoc, hstep_gen (x * z') a (z.val a) k hka]
        exact ih z' hz'_sub hks
    have hmul : x * (x⁻¹ * y) = y := mul_inv_cancel_left x y
    simpa [hmul] using (haux (x⁻¹ * y) hd).symm
  have hcw : ∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k := fun x k ↦
    hcoord_eq x (s3Single k (x.val k)) k (by simp [s3Single_apply])
  exact ⟨hcw, fun x ↦ by
    ext k
    simp only [mem_s3Supp]
    constructor
    · intro hfx hx1
      have := hcoord_eq x 1 k hx1
      rw [hf1] at this
      exact hfx this
    · intro hxk hfx1
      have h1 : (f (s3Single k (x.val k))).val k = 1 := by rw [← hcw x k]; exact hfx1
      have hfeq : f (s3Single k (x.val k)) = 1 := Subtype.ext (funext fun m ↦ by
        by_cases hmk : m = k
        · subst hmk; exact h1
        · have := hcoord_eq (s3Single k (x.val k)) 1 m (by simp [s3Single_apply, hmk]; rfl)
          rw [hf1] at this; exact this)
      have := f.injective (hfeq.trans hf1.symm)
      have hval := congrArg (fun z : S3Sum ↦ z.val k) this
      change (if k = k then x.val k else 1) = (1 : S3) at hval
      exact hxk (by simpa using hval)⟩

private theorem s3Sum_kill_step (idx : ℕ × {g : S3 // g ≠ 1}) (D T : Finset S3Sum) :
    ∃ (w : S3Sum) (C : Finset S3Sum),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3Sum | (s3Supp x).card = 1} : Set S3Sum)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3sTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3sTouch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ ({x : S3Sum | (s3Supp x).card = 1} : Set S3Sum)) ∧
      (∀ f : S3Sum ≃ S3Sum,
        ((∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧
          (∀ x, s3Supp (f x) = s3Supp x) ∧
          (f (s3Single idx.1 idx.2.val)).val idx.1 ≠ idx.2.val) → f w ∈ C) := by
  rcases idx with ⟨n, g⟩
  let M : ℕ := D.sup (fun x ↦ (s3Supp x).sup id + 1) +
    T.sup (fun x ↦ (s3Supp x).sup id + 1) + n + 1
  let s0 : S3 := Equiv.swap 0 1
  let w : S3Sum := s3Single n g.val * s3Single M s0 * s3Single (M + 1) s0 *
    s3Single (M + 2) s0 * s3Single (M + 3) s0
  let A : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1 ∧ τ ≠ g.val
  let B : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1
  let Q := A ×ˢ (B ×ˢ (B ×ˢ (B ×ˢ B)))
  let C : Finset S3Sum := Q.image fun q ↦
    s3Single n q.1 * s3Single M q.2.1 * s3Single (M + 1) q.2.2.1 *
      s3Single (M + 2) q.2.2.2.1 * s3Single (M + 3) q.2.2.2.2
  have ht_lt : ∀ t ∈ T, ∀ k ∈ s3Supp t, k < M := fun t ht k hk ↦ by
    have h1 : k ≤ (s3Supp t).sup id := Finset.le_sup (f := id) hk
    have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) ht
    omega
  have hd_lt : ∀ d ∈ D, ∀ k ∈ s3Supp d, k < M := fun d hd k hk ↦ by
    have h1 : k ≤ (s3Supp d).sup id := Finset.le_sup (f := id) hk
    have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) hd
    omega
  have h4card : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp),
      Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
  have hw_val_ge : ∀ k ∈ ({M, M + 1, M + 2, M + 3} : Finset ℕ), w.val k = s0 := by
    intro k hk
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    change (if k = n then g.val else 1) * (if k = M then s0 else 1) *
      (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
      (if k = M + 3 then s0 else 1) = s0
    rcases hk with rfl | rfl | rfl | rfl <;>
      simp [show M ≠ n by omega, show M + 1 ≠ n by omega, show M + 2 ≠ n by omega,
        show M + 3 ≠ n by omega]
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3Supp ((t * w)⁻¹ * d)).card := by
    intro t ht d hd
    have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp ((t * w)⁻¹ * d) := by
      intro k hk
      have htk : t.val k = 1 := by
        by_contra hne
        have := ht_lt t ht k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      have hdk : d.val k = 1 := by
        by_contra hne
        have := hd_lt d hd k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      rw [mem_s3Supp]
      change (t.val k * w.val k)⁻¹ * d.val k ≠ 1
      rw [htk, hdk, hw_val_ge k hk, one_mul, mul_one]
      exact inv_ne_one.mpr isTransp_swap01.1
    exact h4card ▸ Finset.card_le_card hsub
  have hcard_tw : ∀ t ∈ T, 4 ≤ (s3Supp (t * w)).card := by
    intro t ht
    have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp (t * w) := by
      intro k hk
      have htk : t.val k = 1 := by
        by_contra hne
        have := ht_lt t ht k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      rw [mem_s3Supp]
      change t.val k * w.val k ≠ 1
      rw [htk, hw_val_ge k hk, one_mul]
      exact isTransp_swap01.1
    exact h4card ▸ Finset.card_le_card hsub
  have hdiff_le3 : ∀ a b c : S3Sum, s3sTouch a b c → (s3Supp (a⁻¹ * b)).card ≤ 3 := by
    intro a b c ⟨hab, _, _, g', n', j', σ, τ, ρ, _, hσ, hτ, hρ, heq⟩
    rcases s3s_pair_cases hσ hτ hρ hab heq with ⟨hr, _, _⟩ | ⟨hr, _, _⟩ | ⟨hr, _, _⟩
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).1]; omega
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).2.1]; omega
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).2.2]
  refine ⟨w, C,
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm
      rw [inv_mul_cancel, s3Supp_one, Finset.card_empty] at this; omega,
    fun t ht hres ↦ by
      have := hcard_tw t ht
      change (s3Supp (t * w)).card = 1 at hres; omega,
    fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_,
    fun v hv hm ↦ ?_, fun v hv t ht hvt ↦ ?_, fun f ⟨hcw, hsupp, hneq⟩ ↦ ?_⟩
  · have hswap : s3sTouch (t₁ * w) d (t₂ * w) := by
      obtain ⟨h1, h2, h3, g', n', j', σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := htouch
      refine ⟨h2, h1, h3.symm, g', n', j', σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      rw [← heq]; congr 1; exact Finset.pair_comm _ _
    have := hdiff_le3 _ _ _ hswap; have := hcard4 t₁ ht₁ d hd; omega
  · have := hdiff_le3 _ _ _ htouch; have := hcard4 t ht d₁ hd₁; omega
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have hMmem : M ∈ s3Supp (s3Single n a0 * s3Single M b0 * s3Single (M + 1) b1 *
        s3Single (M + 2) b2 * s3Single (M + 3) b3) := by
      rw [mem_s3Supp]
      change (if M = n then a0 else 1) * (if M = M then b0 else 1) *
        (if M = M + 1 then b1 else 1) * (if M = M + 2 then b2 else 1) *
        (if M = M + 3 then b3 else 1) ≠ 1
      simp [show M ≠ n by omega, hq.2.1]
    exact absurd (hd_lt _ hm M hMmem) (by omega)
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have htsupp : s3Supp t = {n} := by
      ext k
      simp only [mem_s3Supp, Finset.mem_singleton]
      constructor
      · intro htk
        have hklt := ht_lt t ht k (mem_s3Supp.mpr htk)
        by_contra hkn
        have hval := congrArg (fun z : S3Sum ↦ z.val k) hvt
        change (if k = n then a0 else 1) * (if k = M then b0 else 1) *
            (if k = M + 1 then b1 else 1) * (if k = M + 2 then b2 else 1) *
            (if k = M + 3 then b3 else 1) =
          t.val k * ((if k = n then g.val else 1) * (if k = M then s0 else 1) *
            (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
            (if k = M + 3 then s0 else 1)) at hval
        simp only [hkn, show k ≠ M by omega, show k ≠ M + 1 by omega,
          show k ≠ M + 2 by omega, show k ≠ M + 3 by omega, ite_false, mul_one] at hval
        exact htk hval.symm
      · intro hkn
        rw [hkn]
        have hval := congrArg (fun z : S3Sum ↦ z.val n) hvt
        change (if n = n then a0 else 1) * (if n = M then b0 else 1) *
            (if n = M + 1 then b1 else 1) * (if n = M + 2 then b2 else 1) *
            (if n = M + 3 then b3 else 1) =
          t.val n * ((if n = n then g.val else 1) * (if n = M then s0 else 1) *
            (if n = M + 1 then s0 else 1) * (if n = M + 2 then s0 else 1) *
            (if n = M + 3 then s0 else 1)) at hval
        simp only [ite_true, show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega, ite_false, mul_one] at hval
        intro ht1
        rw [ht1, one_mul] at hval
        exact hq.1.2 hval
    change (s3Supp t).card = 1
    rw [htsupp, Finset.card_singleton]
  · have hnM : n < M := by omega
    have hw_supp : s3Supp w = {n, M, M + 1, M + 2, M + 3} := by
      ext k
      simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
      change (if k = n then g.val else 1) * (if k = M then s0 else 1) *
        (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
        (if k = M + 3 then s0 else 1) ≠ 1 ↔ _
      by_cases h0 : k = n
      · rw [h0]; simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega, g.property]
      · by_cases h1 : k = M
        · rw [h1]; simp [show M ≠ n by omega, s0, isTransp_swap01.1]
        · by_cases h2 : k = M + 1
          · rw [h2]; simp [show M + 1 ≠ n by omega, s0, isTransp_swap01.1]
          · by_cases h3 : k = M + 2
            · rw [h3]; simp [show M + 2 ≠ n by omega, s0, isTransp_swap01.1]
            · by_cases h4 : k = M + 3
              · rw [h4]; simp [show M + 3 ≠ n by omega, s0, isTransp_swap01.1]
              · simp only [h0, ↓reduceIte, h1, mul_one, h2, h3, h4, ne_eq, not_true_eq_false,
                  or_self]
    have hfw_supp : s3Supp (f w) = {n, M, M + 1, M + 2, M + 3} := (hsupp w).trans hw_supp
    have hwn : w.val n = g.val := by
      change (if n = n then g.val else 1) * (if n = M then s0 else 1) *
        (if n = M + 1 then s0 else 1) * (if n = M + 2 then s0 else 1) *
        (if n = M + 3 then s0 else 1) = g.val
      simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
        show n ≠ M + 2 by omega, show n ≠ M + 3 by omega]
    have hfwn : (f w).val n ≠ g.val := by rw [hcw w n, hwn]; exact hneq
    refine Finset.mem_image.mpr
      ⟨((f w).val n, (f w).val M, (f w).val (M + 1), (f w).val (M + 2), (f w).val (M + 3)),
        ?_, ?_⟩
    · have hne1 : ∀ k ∈ ({n, M, M + 1, M + 2, M + 3} : Finset ℕ), (f w).val k ≠ 1 := fun k hk ↦
        mem_s3Supp.mp (hfw_supp ▸ hk)
      simp [Q, A, B, hfwn, hne1 n (by simp), hne1 M (by simp), hne1 (M + 1) (by simp),
        hne1 (M + 2) (by simp), hne1 (M + 3) (by simp)]
    · refine Subtype.ext (funext fun k ↦ ?_)
      change (if k = n then (f w).val n else 1) * (if k = M then (f w).val M else 1) *
        (if k = M + 1 then (f w).val (M + 1) else 1) *
        (if k = M + 2 then (f w).val (M + 2) else 1) *
        (if k = M + 3 then (f w).val (M + 3) else 1) = (f w).val k
      by_cases h0 : k = n
      · rw [h0]; simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega]
      · by_cases h1 : k = M
        · rw [h1]; simp [show M ≠ n by omega]
        · by_cases h2 : k = M + 1
          · rw [h2]; simp [show M + 1 ≠ n by omega]
          · by_cases h3 : k = M + 2
            · rw [h3]; simp [show M + 2 ≠ n by omega]
            · by_cases h4 : k = M + 3
              · rw [h4]; simp [show M + 3 ≠ n by omega]
              · simp only [h0, h1, h2, h3, h4, ite_false, mul_one]
                by_contra hne
                have hk := mem_s3Supp.mpr (Ne.symm hne)
                rw [hfw_supp] at hk
                simp only [Finset.mem_insert, h0, h1, h2, h3, Finset.mem_singleton, h4,
                    or_self] at hk

private def S3SumData : BiHyperData where
  G := S3Sum
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := countable_s3Sum
  instInf := Infinite.of_injective (fun n : ℕ ↦ s3Single n (Equiv.swap 0 1)) fun m n h ↦ by
    have := congrArg s3Supp h
    rw [s3Supp_single isTransp_swap01.1, s3Supp_single isTransp_swap01.1] at this
    exact Finset.singleton_injective this
  Touch := s3sTouch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, by rw [← heq, Finset.insert_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, by
      rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
  touch_left := s3sTouch_left
  touch_right := s3sTouch_right
  connected P hP a b := by
    have hstep : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ → P x → P (x * s3Single n σ) := by
      intro x n σ hσ hx
      have hne := s3s_triple_ne (g := x) (n := n) (j := 0) hσ isTransp_swap01 isTransp_swap01
      exact (hP x (x * s3Single n σ)
        ⟨x * s3Single (2 * kIdx n 0) (Equiv.swap 0 1) *
          s3Single (2 * kIdx n 0 + 1) (Equiv.swap 0 1),
          hne.1, hne.2.1, hne.2.2, x, n, 0, σ, Equiv.swap 0 1, Equiv.swap 0 1,
          by omega, hσ, isTransp_swap01, isTransp_swap01, rfl⟩).mp hx
    have hstep_iff : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ →
        (P x ↔ P 1) → (P (x * s3Single n σ) ↔ P 1) := by
      intro x n σ hσ hx
      have hne := s3s_triple_ne (g := x) (n := n) (j := 0) hσ isTransp_swap01 isTransp_swap01
      exact (hP x (x * s3Single n σ)
        ⟨x * s3Single (2 * kIdx n 0) (Equiv.swap 0 1) *
          s3Single (2 * kIdx n 0 + 1) (Equiv.swap 0 1),
          hne.1, hne.2.1, hne.2.2, x, n, 0, σ, Equiv.swap 0 1, Equiv.swap 0 1,
          by omega, hσ, isTransp_swap01, isTransp_swap01, rfl⟩).symm.trans hx
    have h0 : ∀ x : S3Sum, P x ↔ P 1 := s3Sum_ind Iff.rfl hstep_iff
    exact (h0 a).trans (h0 b).symm
  Reserved := {x : S3Sum | (s3Supp x).card = 1}
  one_not_mem_reserved h := by simp only [mem_ofPred_eq, s3Supp_one, Finset.card_empty,
      zero_ne_one] at h
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (s3Supp x).sup id + 1) +
      T.sup (fun x ↦ (s3Supp x).sup id + 1) + 1
    let s0 : S3 := Equiv.swap 0 1
    let w : S3Sum := s3Single M s0 * s3Single (M + 1) s0 * s3Single (M + 2) s0 * s3Single (M + 3) s0
    have ht_lt : ∀ t ∈ T, ∀ k ∈ s3Supp t, k < M := fun t ht k hk ↦ by
      have h1 : k ≤ (s3Supp t).sup id := Finset.le_sup (f := id) hk
      have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) ht
      omega
    have hd_lt : ∀ d ∈ D, ∀ k ∈ s3Supp d, k < M := fun d hd k hk ↦ by
      have h1 : k ≤ (s3Supp d).sup id := Finset.le_sup (f := id) hk
      have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) hd
      omega
    have hw_val : ∀ k : ℕ,
        w.val k = if k ∈ ({M, M + 1, M + 2, M + 3} : Finset ℕ) then s0 else 1 := by
      intro k
      change (if k = M then s0 else 1) * (if k = M + 1 then s0 else 1) *
        (if k = M + 2 then s0 else 1) * (if k = M + 3 then s0 else 1) = _
      simp only [Finset.mem_insert, Finset.mem_singleton]
      by_cases h0 : k = M <;> by_cases h1 : k = M + 1 <;>
        by_cases h2 : k = M + 2 <;> by_cases h3 : k = M + 3 <;>
        simp [h0, h1, h2, h3]
    have h4card : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
      rw [Finset.card_insert_of_notMem (by simp),
        Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3Supp ((t * w)⁻¹ * d)).card := by
      intro t ht d hd
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp ((t * w)⁻¹ * d) := by
        intro k hk
        have htk : t.val k = 1 := by
          by_contra hne
          have := ht_lt t ht k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        have hdk : d.val k = 1 := by
          by_contra hne
          have := hd_lt d hd k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        rw [mem_s3Supp]
        change (t.val k * w.val k)⁻¹ * d.val k ≠ 1
        rw [htk, hdk, hw_val k, if_true_of hk, one_mul, mul_one]
        exact inv_ne_one.mpr isTransp_swap01.1
      exact h4card ▸ Finset.card_le_card hsub
    have hcard_tw : ∀ t ∈ T, 4 ≤ (s3Supp (t * w)).card := by
      intro t ht
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp (t * w) := by
        intro k hk
        have htk : t.val k = 1 := by
          by_contra hne
          have := ht_lt t ht k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        rw [mem_s3Supp]
        change t.val k * w.val k ≠ 1
        rw [htk, hw_val k, if_true_of hk, one_mul]
        exact isTransp_swap01.1
      exact h4card ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : S3Sum, s3sTouch a b c → (s3Supp (a⁻¹ * b)).card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, σ, τ, ρ, _, hσ, hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ hτ hρ hab heq with ⟨hr, _, _⟩ | ⟨hr, _, _⟩ | ⟨hr, _, _⟩
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).1]; omega
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.1]; omega
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.2]
    refine ⟨w, fun t ht ↦ Subtype.ext (funext fun k ↦ ?_),
      fun t ht hm ↦ by
        have := hcard4 t ht (t * w) hm
        rw [inv_mul_cancel, s3Supp_one, Finset.card_empty] at this; omega,
      fun t ht hres ↦ by
        have := hcard_tw t ht
        change (s3Supp (t * w)).card = 1 at hres; omega,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · change t.val k * w.val k = w.val k * t.val k
      by_cases htk : t.val k = 1
      · simp only [ne_eq, htk, one_mul, mul_one]
      · have hlt := ht_lt t ht k (mem_s3Supp.mpr htk)
        have hnot : k ∉ ({M, M + 1, M + 2, M + 3} : Finset ℕ) := by simp; omega
        rw [hw_val k, if_false_of hnot]; simp only [ne_eq, mul_one, one_mul]
    · have hswap : s3sTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := ℕ × {g : S3 // g ≠ 1}
  instCountKill := inferInstance
  Kills idx f :=
    (∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧
    (∀ x, s3Supp (f x) = s3Supp x) ∧
    (f (s3Single idx.1 idx.2.val)).val idx.1 ≠ idx.2.val
  catch_all f hf hf1 hne := by
    obtain ⟨hcw, hsupp⟩ := s3sTouch_coordwise f hf hf1
    by_contra hall
    push Not at hall
    apply hne
    refine Equiv.ext fun x ↦ Subtype.ext (funext fun k ↦ ?_)
    rw [hcw x k]
    by_cases h1 : x.val k = 1
    · rw [h1, s3Single_one, hf1]; exact h1.symm
    · exact hall (k, ⟨x.val k, h1⟩) hcw hsupp
  kill_step := s3Sum_kill_step

/-! ### Part 3: Group-property transfer, disjoint sums, and 26 open problems -/

section GroupTransfer

private theorem realizes_abelian_iff {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) :
    @AbelianHomeomorphismGroup H.G τ ↔ ∀ a b : H.G, a * b = b * a := by
  let _ := τ
  constructor
  · intro hab a b
    have h := @AbelianHomeomorphismGroup.out H.G τ hab
      (P.realizesMulLeft hR a) (P.realizesMulLeft hR b)
    have h1 := congrArg (fun f : H.G ≃ₜ H.G ↦ f 1) h
    simpa [BiHyperData.Paint.realizesMulLeft] using h1.symm
  · intro hcomm
    refine ⟨fun f g ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.realizes_homeo_eq_mulLeft hR f
    obtain ⟨b, hb⟩ := P.realizes_homeo_eq_mulLeft hR g
    ext x
    simp only [Homeomorph.trans_apply, ha, hb, ← mul_assoc, hcomm b a]

private theorem realizes_torsion_iff {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) :
    @TorsionHomeomorphismGroup H.G τ ↔ ∀ a : H.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  let _ := τ
  have hiter : ∀ (a : H.G) (n : ℕ) (x : H.G),
      (fun y : H.G ↦ a * y)^[n] x = a ^ n * x := by
    intro a n
    induction n with
    | zero => intro x; simp only [iterate_zero, id_eq, pow_zero, one_mul]
    | succ n ih => intro x; rw [Function.iterate_succ_apply', ih, pow_succ', mul_assoc]
  constructor
  · intro htor a
    obtain ⟨n, hn, hfn⟩ := @TorsionHomeomorphismGroup.out H.G τ htor (P.realizesMulLeft hR a)
    refine ⟨n, hn, ?_⟩
    have h1 := congrFun hfn 1
    change (fun y : H.G ↦ a * y)^[n] 1 = 1 at h1
    rw [hiter, mul_one] at h1
    exact h1
  · intro htor
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.realizes_homeo_eq_mulLeft hR f
    obtain ⟨n, hn, han⟩ := htor a
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hfeq : (f : H.G → H.G) = fun y ↦ a * y := funext ha
    rw [hfeq, hiter, han, one_mul]; rfl

private theorem realizes_bihomogeneous_iff {H : BiHyperData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @BihomogeneousSpace H.G τ ↔ ∀ a : H.G, a * a = 1 := by
  let _ := τ
  constructor
  · intro hbi a
    obtain ⟨f, h1, ha⟩ := @BihomogeneousSpace.out H.G τ hbi 1 a
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR f
    have hg1 : g = a := by simpa [hg] using h1
    rw [hg, hg1] at ha
    exact ha
  · intro hsq
    have hcomm : ∀ a b : H.G, a * b = b * a := fun a b ↦ by
      have h1 : a * (a * b * (a * b)) * b = a * 1 * b := by rw [hsq (a * b)]
      have hlhs : a * (a * b * (a * b)) * b = (a * a) * (b * a) * (b * b) := by
        simp only [mul_assoc]
      rw [hlhs, hsq a, hsq b, one_mul, mul_one, mul_one] at h1
      exact h1.symm
    refine ⟨fun x y ↦ ⟨P.realizesMulLeft hR (y * x⁻¹), ?_, ?_⟩⟩
    · change y * x⁻¹ * x = y; simp only [inv_mul_cancel_right]
    · change y * x⁻¹ * y = x
      have hxinv : x⁻¹ = x := by
        have := congrArg (fun z ↦ x⁻¹ * z) (hsq x)
        simpa [← mul_assoc] using this.symm
      rw [hxinv, mul_assoc, hcomm x y, ← mul_assoc, hsq y, one_mul]

private theorem realizes_openOrbits {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) : @OpenOrbitsSpace H.G τ := by
  let _ := τ
  refine ⟨fun x ↦ ?_⟩
  have huniv : {y : H.G | ∃ h : H.G ≃ₜ H.G, h x = y} = Set.univ := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    exact ⟨P.realizesMulLeft hR (y * x⁻¹), by change y * x⁻¹ * x = y; simp⟩
  rw [huniv]; exact isOpen_univ

private theorem realizes_finitelyManyOrbits {H : BiHyperData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) : @FinitelyManyOrbitsSpace H.G τ := by
  let _ := τ
  rw [TopologyByExample.finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{1}, Set.finite_singleton 1, fun x ↦
    ⟨1, rfl, P.realizesMulLeft hR x, by change x * 1 = x; exact mul_one x⟩⟩

private theorem realizes_not_hfpp {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) : ¬@HomeomorphismFixedPointProperty H.G τ := by
  let _ := τ
  intro hfp
  obtain ⟨g, hg1⟩ := exists_ne (1 : H.G)
  obtain ⟨x, hx⟩ := @HomeomorphismFixedPointProperty.out H.G τ hfp (P.realizesMulLeft hR g)
  change g * x = x at hx
  exact hg1 (mul_right_cancel (hx.trans (one_mul x).symm))

private theorem sum_not_compactOpenHomeoGroup_of_left
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬CompactOpenHomeoGroup X) : ¬CompactOpenHomeoGroup (X ⊕ Y) := by
  intro hXY
  apply hX
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let _ : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcont : Continuous (TopologyByExample.HomeoGroups.sumMapLeft (X := X) (Y := Y)) := by
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦
      (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    by_cases hY : Set.MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · have heq : (fun f : X ≃ₜ X ↦
            (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap) ⁻¹'
              {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k K U} =
          Homeomorph.toContinuousMap ⁻¹'
            {f : C(X, X) | Set.MapsTo f (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} := by
        ext f
        simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.MapsTo, Homeomorph.coe_toContinuousMap]
        constructor
        · intro hf x hx; exact hf hx
        · intro hf z hz
          cases z with
          | inl x => exact hf hz
          | inr y => exact hY hz
      rw [heq]
      exact (ContinuousMap.isOpen_setOfPred_mapsTo
        (IsClosedEmbedding.inl.isCompact_preimage hK)
        (hUo.preimage continuous_inl)).preimage continuous_induced_dom
    · have heq : (fun f : X ≃ₜ X ↦
            (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap) ⁻¹'
              {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k K U} = ∅ := by
        ext f
        simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
        intro hf
        exact hY fun y hy ↦ hf hy
      rw [heq]; exact isOpen_empty
  have hind : IsInducing (TopologyByExample.HomeoGroups.sumMapLeft (X := X) (Y := Y)) := by
    refine ⟨le_antisymm hcont.le_induced ?_⟩
    change _ ≤ induced Homeomorph.toContinuousMap _
    rw [ContinuousMap.compactOpen_eq, induced_generateFrom_eq]
    refine le_generateFrom ?_
    rintro _ ⟨_, ⟨K, hK, U, hUo, rfl⟩, rfl⟩
    have hopen : IsOpen (Homeomorph.toContinuousMap ⁻¹'
        {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k (Sum.inl '' K) (Sum.inl '' U)}) :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image continuous_inl)
        (IsOpenEmbedding.inl.isOpenMap U hUo)).preimage continuous_induced_dom
    refine ⟨_, hopen, ?_⟩
    ext f
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.MapsTo, Homeomorph.coe_toContinuousMap]
    constructor
    · intro hf x hx
      obtain ⟨u, hu, huf⟩ := hf ⟨x, hx, rfl⟩
      exact (Sum.inl_injective huf) ▸ hu
    · rintro hf _ ⟨x, hx, rfl⟩
      exact ⟨f x, hf hx, rfl⟩
  refine ⟨?_, ?_⟩
  · rw [hind.continuous_iff]
    have hcomp := (@CompactOpenHomeoGroup.continuous_comp (X ⊕ Y) _ hXY).comp
      ((hcont.comp continuous_fst).prodMk (hcont.comp continuous_snd))
    convert hcomp using 1
    funext ⟨f, g⟩; ext z; cases z <;> rfl
  · rw [hind.continuous_iff]
    have hsymm := (@CompactOpenHomeoGroup.continuous_symm (X ⊕ Y) _ hXY).comp hcont
    convert hsymm using 1
    funext f; ext z; cases z <;> rfl

private theorem sum_not_metrizable_of_left
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TopologicalSpace.MetrizableSpace X) : ¬TopologicalSpace.MetrizableSpace (X ⊕ Y) := by
  intro hXY
  let _ := TopologicalSpace.metrizableSpaceMetric (X ⊕ Y)
  have hmet : TopologicalSpace.MetrizableSpace X :=
    (IsEmbedding.inl (X := X) (Y := Y)).metrizableSpace
  exact hX hmet

private theorem sum_not_preconnected
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ¬PreconnectedSpace (X ⊕ Y) := by
  intro hconn
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hclopen : IsClopen (Set.range (Sum.inl : X → X ⊕ Y)) :=
    ⟨IsClosedEmbedding.inl.isClosed_range, IsOpenEmbedding.inl.isOpen_range⟩
  rcases isClopen_iff.mp hclopen with h | h
  · exact Set.eq_empty_iff_forall_notMem.mp h (Sum.inl x) ⟨x, rfl⟩
  · have : Sum.inr y ∈ Set.range (Sum.inl : X → X ⊕ Y) := h.symm ▸ trivial
    obtain ⟨x', hx'⟩ := this
    exact Sum.inl_ne_inr hx'

private theorem unit_properties :
    T2Space Unit ∧ PreconnectedSpace Unit ∧ CountableHomeomorphismGroup Unit ∧
    AbelianHomeomorphismGroup Unit ∧ TorsionHomeomorphismGroup Unit ∧
    CompactOpenHomeoGroup Unit ∧ OpenOrbitsSpace Unit ∧
    FinitelyManyOrbitsSpace Unit ∧ HomeomorphismFixedPointProperty Unit := by
  have _ : Subsingleton (Unit ≃ₜ Unit) := ⟨fun f g ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  refine ⟨inferInstance, inferInstance, ⟨inferInstance⟩,
    ⟨fun f g ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩,
    ⟨fun f ↦ ⟨1, Nat.one_pos, funext fun _ ↦ Subsingleton.elim _ _⟩⟩,
    ?_, ⟨fun _ ↦ isOpen_discrete _⟩, ?_, ⟨fun f ↦ ⟨(), Subsingleton.elim _ _⟩⟩⟩
  · let _ : TopologicalSpace (Unit ≃ₜ Unit) := compactOpenHomeoTopology Unit
    exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  · rw [TopologyByExample.finitelyManyOrbitsSpace_iff_exists_finite_set]
    exact ⟨{()}, Set.finite_singleton (), fun _ ↦ ⟨(), rfl, Homeomorph.refl Unit, rfl⟩⟩

private theorem group_facts_Z :
    (∀ a b : ZData.G, a * b = b * a) ∧ ¬(∀ a : ZData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change (∀ a b : Multiplicative ℤ, a * b = b * a) ∧
    ¬(∀ a : Multiplicative ℤ, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun a b ↦ mul_comm a b, fun h ↦ ?_⟩
  obtain ⟨n, hn, hpow⟩ := h (Multiplicative.ofAdd (1 : ℤ))
  have := congrArg Multiplicative.toAdd hpow
  simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at this
  omega

private theorem group_facts_S3Z :
    ¬(∀ a b : S3ZData.G, a * b = b * a) ∧ ¬(∀ a : S3ZData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change ¬(∀ a b : S3Z, a * b = b * a) ∧ ¬(∀ a : S3Z, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have h1 := congrArg Prod.fst
      (h (Equiv.swap 0 1, Multiplicative.ofAdd 0) (Equiv.swap 1 2, Multiplicative.ofAdd 0))
    change Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 = Equiv.swap 1 2 * Equiv.swap 0 1 at h1
    revert h1; decide
  · obtain ⟨n, hn, hpow⟩ := h (1, Multiplicative.ofAdd (1 : ℤ))
    have h2 : (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 := congrArg Prod.snd hpow
    have := congrArg Multiplicative.toAdd h2
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at this
    omega

private theorem group_facts_B2 :
    (∀ a b : BoolSumData.G, a * b = b * a) ∧
    (∀ a : BoolSumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    (∀ a : BoolSumData.G, a * a = 1) := by
  change (∀ a b : Multiplicative B2, a * b = b * a) ∧
    (∀ a : Multiplicative B2, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    (∀ a : Multiplicative B2, a * a = 1)
  have hsq : ∀ a : Multiplicative B2, a * a = 1 := fun a ↦ by
    apply Multiplicative.toAdd.injective
    simpa [toAdd_mul] using b2_add_self (Multiplicative.toAdd a)
  exact ⟨fun a b ↦ mul_comm a b, fun a ↦ ⟨2, by omega, by rw [sq, hsq a]⟩, hsq⟩

private theorem group_facts_B3 :
    (∀ a b : Mod3SumData.G, a * b = b * a) ∧
    (∀ a : Mod3SumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    ¬(∀ a : Mod3SumData.G, a * a = 1) := by
  change (∀ a b : Multiplicative B3, a * b = b * a) ∧
    (∀ a : Multiplicative B3, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    ¬(∀ a : Multiplicative B3, a * a = 1)
  refine ⟨fun a b ↦ mul_comm a b, fun a ↦ ⟨3, by omega, ?_⟩, fun h ↦ ?_⟩
  · apply Multiplicative.toAdd.injective
    simp only [toAdd_pow, toAdd_one]
    ext k
    simp only [Finsupp.coe_nsmul, Pi.smul_apply, Finsupp.coe_zero, Pi.zero_apply]
    generalize Multiplicative.toAdd a k = z
    fin_cases z <;> decide
  · have h1 := congrArg (fun x : Multiplicative B3 ↦ Multiplicative.toAdd x 0)
      (h (Multiplicative.ofAdd (e3 0)))
    simp only [toAdd_mul, toAdd_ofAdd, toAdd_one, Finsupp.coe_add, Pi.add_apply, e3,
      Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] at h1
    revert h1; decide

private theorem group_facts_S3Sum :
    ¬(∀ a b : S3SumData.G, a * b = b * a) ∧
    (∀ a : S3SumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change ¬(∀ a b : S3Sum, a * b = b * a) ∧ (∀ a : S3Sum, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun h ↦ ?_, fun a ↦ ⟨6, by omega, ?_⟩⟩
  · have h1 := congrArg (fun z : S3Sum ↦ z.val 0)
      (h (s3Single 0 (Equiv.swap 0 1)) (s3Single 0 (Equiv.swap 1 2)))
    change Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 = Equiv.swap 1 2 * Equiv.swap 0 1 at h1
    revert h1; decide
  · refine Subtype.ext (funext fun k ↦ ?_)
    have hpow : ∀ (n : ℕ), (a ^ n).val k = (a.val k) ^ n := by
      intro n; induction n with
      | zero => rfl
      | succ n ih =>
        rw [pow_succ, pow_succ]
        change (a ^ n).val k * a.val k = _
        rw [ih]
    rw [hpow]
    change (a.val k) ^ 6 = (1 : S3)
    generalize a.val k = σ
    revert σ; decide

private theorem sum_d3_of_realizes
    {H₁ H₂ : BiHyperData} {P₁ : H₁.Paint} {P₂ : H₂.Paint}
    {τ₁ : TopologicalSpace H₁.G} {τ₂ : TopologicalSpace H₂.G}
    (hR₁ : P₁.Realizes τ₁) (hR₂ : P₂.Realizes τ₂)
    (hnotIso : ¬Nonempty (@Homeomorph H₁.G H₂.G τ₁ τ₂)) :
    let _ := τ₁
    let _ := τ₂
    T2Space (H₁.G ⊕ H₂.G) ∧
    ¬PreconnectedSpace (H₁.G ⊕ H₂.G) ∧
    ¬TopologicalSpace.MetrizableSpace (H₁.G ⊕ H₂.G) ∧
    ¬HomogeneousSpace (H₁.G ⊕ H₂.G) ∧
    OpenOrbitsSpace (H₁.G ⊕ H₂.G) ∧
    FinitelyManyOrbitsSpace (H₁.G ⊕ H₂.G) ∧
    CountableHomeomorphismGroup (H₁.G ⊕ H₂.G) ∧
    ¬HomeomorphismFixedPointProperty (H₁.G ⊕ H₂.G) ∧
    (∀ h : (H₁.G ⊕ H₂.G) ≃ₜ (H₁.G ⊕ H₂.G), h '' Set.range Sum.inl = Set.range Sum.inl) := by
  let _ := τ₁
  let _ := τ₂
  have _ : T2Space H₁.G := P₁.realizes_t2 hR₁
  have _ : T2Space H₂.G := P₂.realizes_t2 hR₂
  have _ : PreconnectedSpace H₁.G := P₁.realizes_connected hR₁
  have _ : PreconnectedSpace H₂.G := P₂.realizes_connected hR₂
  have _ : OpenOrbitsSpace H₁.G := realizes_openOrbits hR₁
  have _ : OpenOrbitsSpace H₂.G := realizes_openOrbits hR₂
  have _ : FinitelyManyOrbitsSpace H₁.G := realizes_finitelyManyOrbits hR₁
  have _ : FinitelyManyOrbitsSpace H₂.G := realizes_finitelyManyOrbits hR₂
  have _ : CountableHomeomorphismGroup H₁.G := P₁.realizes_countableHomeo hR₁
  have _ : CountableHomeomorphismGroup H₂.G := P₂.realizes_countableHomeo hR₂
  have hinv : ∀ h : (H₁.G ⊕ H₂.G) ≃ₜ (H₁.G ⊕ H₂.G),
      h '' Set.range Sum.inl = Set.range Sum.inl :=
    TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_not_homeomorph
      (not_nonempty_iff.mp hnotIso)
  exact ⟨inferInstance, sum_not_preconnected,
    sum_not_metrizable_of_left (P₁.realizes_not_metrizable hR₁),
    TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_openOrbits,
    TopologyByExample.HomeoGroups.sum_finitelyManyOrbits,
    TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_not_hfpp_of_both (realizes_not_hfpp hR₁)
      (realizes_not_hfpp hR₂), hinv⟩

private theorem sum_d3_of_unit
    {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    let _ := τ
    T2Space (H.G ⊕ Unit) ∧
    ¬PreconnectedSpace (H.G ⊕ Unit) ∧
    ¬TopologicalSpace.MetrizableSpace (H.G ⊕ Unit) ∧
    ¬HomogeneousSpace (H.G ⊕ Unit) ∧
    OpenOrbitsSpace (H.G ⊕ Unit) ∧
    FinitelyManyOrbitsSpace (H.G ⊕ Unit) ∧
    CountableHomeomorphismGroup (H.G ⊕ Unit) ∧
    HomeomorphismFixedPointProperty (H.G ⊕ Unit) ∧
    (∀ h : (H.G ⊕ Unit) ≃ₜ (H.G ⊕ Unit), h '' Set.range Sum.inl = Set.range Sum.inl) := by
  let _ := τ
  have _ : T2Space H.G := P.realizes_t2 hR
  have _ : PreconnectedSpace H.G := P.realizes_connected hR
  have _ : OpenOrbitsSpace H.G := realizes_openOrbits hR
  have _ : FinitelyManyOrbitsSpace H.G := realizes_finitelyManyOrbits hR
  have _ : CountableHomeomorphismGroup H.G := P.realizes_countableHomeo hR
  obtain ⟨_, _, hUcnt, _, _, _, hUoo, hUfo, hUfp⟩ := unit_properties
  have hnotIso : ¬Nonempty (H.G ≃ₜ Unit) := fun ⟨e⟩ ↦ by
    obtain ⟨g, hg⟩ := exists_ne (1 : H.G)
    exact hg (e.injective (Subsingleton.elim _ _))
  have hinv : ∀ h : (H.G ⊕ Unit) ≃ₜ (H.G ⊕ Unit),
      h '' Set.range Sum.inl = Set.range Sum.inl :=
    TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_not_homeomorph
      (not_nonempty_iff.mp hnotIso)
  exact ⟨inferInstance, sum_not_preconnected,
    sum_not_metrizable_of_left (P.realizes_not_metrizable hR),
    TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_openOrbits,
    TopologyByExample.HomeoGroups.sum_finitelyManyOrbits,
    TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv hinv, hinv⟩

private theorem not_homeo_of_ab {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬AbelianHomeomorphismGroup X) (hY : AbelianHomeomorphismGroup Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun f g ↦ by
    have h := @AbelianHomeomorphismGroup.out Y _ hY
      (e.symm.trans (f.trans e)) (e.symm.trans (g.trans e))
    ext x
    have hx := congrArg (fun k : Y ≃ₜ Y ↦ e.symm (k (e x))) h
    simpa using hx⟩

private theorem not_homeo_of_tor {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TorsionHomeomorphismGroup X) (hY : TorsionHomeomorphismGroup Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun f ↦ by
    obtain ⟨n, hn, hiter⟩ := @TorsionHomeomorphismGroup.out Y _ hY (e.symm.trans (f.trans e))
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hsemi : Function.Semiconj (e : X → Y) (f : X → X) (e.symm.trans (f.trans e)) :=
      fun z ↦ by simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
    have hx := congrFun hiter (e x)
    rw [← hsemi.iterate_right n x] at hx
    exact e.injective hx⟩

private theorem not_homeo_of_bi {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬BihomogeneousSpace X) (hY : BihomogeneousSpace Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun x₁ x₂ ↦ by
    obtain ⟨k, hk1, hk2⟩ := @BihomogeneousSpace.out Y _ hY (e x₁) (e x₂)
    exact ⟨e.trans (k.trans e.symm), by simp [hk1], by simp [hk2]⟩⟩

end GroupTransfer

/-! #### The 10 D4 Uniquely Homogeneous Profiles -/

/-- `TBE-OP-6247`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian nontorsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`S₃ × ℤ` thin contact topology). -/
public theorem op6247 : HomeomorphismProfile00100010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨S3ZData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h),
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6248`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian nontorsion homeomorphism group, compact-open topological group, and no CDH
(`S₃ × ℤ` coarse contact topology). -/
public theorem op6248 : HomeomorphismProfile00100110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  have hR := P.coarse_realizes
  exact ⟨S3ZData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h),
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6251`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian torsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`⨁ S₃` thin contact topology). -/
public theorem op6251 : HomeomorphismProfile00101010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨S3SumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h),
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2,
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6253`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian torsion homeomorphism group, compact-open topological group, and no CDH
(`⨁ S₃` coarse contact topology). -/
public theorem op6253 : HomeomorphismProfile00101110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  have hR := P.coarse_realizes
  exact ⟨S3SumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h),
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2,
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6255`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian nontorsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`ℤ` thin contact topology). -/
public theorem op6255 : HomeomorphismProfile00110010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨ZData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_Z.1,
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6256`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian nontorsion homeomorphism group, compact-open topological group, and no CDH
(`ℤ` coarse contact topology). -/
public theorem op6256 : HomeomorphismProfile00110110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  have hR := P.coarse_realizes
  exact ⟨ZData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_Z.1,
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6259`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian torsion non-bihomogeneous homeomorphism group, discontinuous compact-open operations, and
no CDH (`⨁ ℤ/3` thin contact topology). -/
public theorem op6259 : HomeomorphismProfile00111010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨Mod3SumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B3.1,
    (realizes_torsion_iff hR).mpr group_facts_B3.2.1,
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6262`: Noncompact nonmetrizable Hausdorff uniquely homogeneous bihomogeneous space with
countable abelian torsion homeomorphism group, discontinuous compact-open operations, no CDH, and
no topological group structure (`⨁ ℤ/2` thin contact topology). -/
public theorem op6262 : HomeomorphismProfile00111011011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨BoolSumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B2.1,
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1,
    (realizes_bihomogeneous_iff hR).mpr group_facts_B2.2.2,
    hnotCohg, P.realizes_not_cdh hR, P.realizes_not_admitsGroup hR⟩

/-- `TBE-OP-6264`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian torsion non-bihomogeneous homeomorphism group, compact-open topological group, and no CDH
(`⨁ ℤ/3` coarse contact topology). -/
public theorem op6264 : HomeomorphismProfile00111110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint Mod3SumData
  have hR := P.coarse_realizes
  exact ⟨Mod3SumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B3.1,
    (realizes_torsion_iff hR).mpr group_facts_B3.2.1,
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6266`: Noncompact nonmetrizable Hausdorff uniquely homogeneous bihomogeneous space with
countable abelian torsion homeomorphism group, compact-open topological group, no CDH, and no
topological group structure (`⨁ ℤ/2` coarse contact topology). -/
public theorem op6266 : HomeomorphismProfile00111111011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  have hR := P.coarse_realizes
  exact ⟨BoolSumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B2.1,
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1,
    (realizes_bihomogeneous_iff hR).mpr group_facts_B2.2.2,
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR, P.realizes_not_admitsGroup hR⟩

/-! #### The 16 D3 Disconnected Open-Orbits Profiles -/

/-- `TBE-OP-6373`: `X(S₃ × ℤ, thin) ⊕ X(ℤ, thin)`. -/
public theorem op6373 : HomeomorphismProfile00100000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₂).mpr group_facts_Z.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR₁).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, _⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3ZData.G ⊕ ZData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6374`: `X(S₃ × ℤ, thin) ⊕ Unit`. -/
public theorem op6374 : HomeomorphismProfile00100000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have hnotAb : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h)
  have hnotTor : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, _⟩ := sum_d3_of_unit hR
  exact ⟨S3ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6391`: `X(S₃ × ℤ, coarse) ⊕ X(ℤ, coarse)`. -/
public theorem op6391 : HomeomorphismProfile00100100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint ZData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₂).mpr group_facts_Z.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR₁).mp h)
  have _ : CompactOpenHomeoGroup S3ZData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup ZData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3ZData.G ⊕ ZData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6392`: `X(S₃ × ℤ, coarse) ⊕ Unit`. -/
public theorem op6392 : HomeomorphismProfile00100100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have hnotAb : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h)
  have hnotTor : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h)
  have _ : CompactOpenHomeoGroup S3ZData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6409`: `X(⨁ S₃, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6409 : HomeomorphismProfile00101000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6410`: `X(⨁ S₃, thin) ⊕ Unit`. -/
public theorem op6410 : HomeomorphismProfile00101000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have hnotAb : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h)
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3SumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6425`: `X(⨁ S₃, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6425 : HomeomorphismProfile00101100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have _ : CompactOpenHomeoGroup S3SumData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6426`: `X(⨁ S₃, coarse) ⊕ Unit`. -/
public theorem op6426 : HomeomorphismProfile00101100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have hnotAb : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h)
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  have _ : CompactOpenHomeoGroup S3SumData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3SumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6441`: `X(ℤ, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6441 : HomeomorphismProfile00110000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₁).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR₁).mp h)
  have hTor₂ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_tor hnotTor₁ hTor₂)
  exact ⟨ZData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6442`: `X(ℤ, thin) ⊕ Unit`. -/
public theorem op6442 : HomeomorphismProfile00110000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have hnotTor : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6449`: `X(ℤ, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6449 : HomeomorphismProfile00110100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint ZData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₁).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR₁).mp h)
  have hTor₂ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have _ : CompactOpenHomeoGroup ZData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_tor hnotTor₁ hTor₂)
  exact ⟨ZData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6450`: `X(ℤ, coarse) ⊕ Unit`. -/
public theorem op6450 : HomeomorphismProfile00110100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have hnotTor : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h)
  have _ : CompactOpenHomeoGroup ZData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6457`: `X(⨁ ℤ/3, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6457 : HomeomorphismProfile00111000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have _ : AbelianHomeomorphismGroup Mod3SumData.G :=
    (realizes_abelian_iff hR₁).mpr group_facts_B3.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup Mod3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_B3.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have hnotBi₁ : ¬BihomogeneousSpace Mod3SumData.G :=
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR₁).mp h)
  have hBi₂ : BihomogeneousSpace BoolSumData.G :=
    (realizes_bihomogeneous_iff hR₂).mpr group_facts_B2.2.2
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_bi hnotBi₁ hBi₂)
  exact ⟨Mod3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6458`: `X(⨁ ℤ/2, thin) ⊕ Unit`. -/
public theorem op6458 : HomeomorphismProfile00111000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR).mpr group_facts_B2.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨BoolSumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6465`: `X(⨁ ℤ/3, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6465 : HomeomorphismProfile00111100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have _ : AbelianHomeomorphismGroup Mod3SumData.G :=
    (realizes_abelian_iff hR₁).mpr group_facts_B3.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup Mod3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_B3.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have hnotBi₁ : ¬BihomogeneousSpace Mod3SumData.G :=
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR₁).mp h)
  have hBi₂ : BihomogeneousSpace BoolSumData.G :=
    (realizes_bihomogeneous_iff hR₂).mpr group_facts_B2.2.2
  have _ : CompactOpenHomeoGroup Mod3SumData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_bi hnotBi₁ hBi₂)
  exact ⟨Mod3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6466`: `X(⨁ ℤ/2, coarse) ⊕ Unit`. -/
public theorem op6466 : HomeomorphismProfile00111100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR).mpr group_facts_B2.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  have _ : CompactOpenHomeoGroup BoolSumData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨BoolSumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

end
end _Consolidated_001
