/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Defs
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06Engine`

Bi-invariant 3-hypergraph contact engine and shared combinatorial helpers for
`HomeomorphismProfilesPart06`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov, and refactored for parallel compilation by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

open TopologyByExample.Spaces TopologyByExample.OpenProblems.HomeomorphismProfiles

/-! ### Part 1: Bi-invariant 3-hypergraph contact engine -/

public theorem if_true_of {p : Prop} [Decidable p] {α : Type*} {a b : α} (h : p) :
    (if p then a else b) = a := by split_ifs; rfl

public theorem if_false_of {p : Prop} [Decidable p] {α : Type*} {a b : α} (h : ¬p) :
    (if p then a else b) = b := by split_ifs; rfl

/-- Internal helper `Legal` for `AgyHomeoContactGroups`. -/
@[expose] public def Legal (A : Finset (Fin 4)) : Prop :=
  A.Nonempty ∧ ¬({0, 2, 3} ⊆ A) ∧ ((1 : Fin 4) ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3})

private def isSepSing (A : Finset (Fin 4)) : Prop :=
  A = {0} ∨ A = {2} ∨ A = {3}

private def pick1 (A : Finset (Fin 4)) : Finset (Fin 4) :=
  if A = {0} then {0}
  else if A = {2} then {2}
  else if A = {3} then {3}
  else {1}

/-- Internal helper `meet3` for `AgyHomeoContactGroups`. -/
@[expose] public def meet3 (A B C : Finset (Fin 4)) : Finset (Fin 4) :=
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
  simp only [meet3, Fin.isValue, Finset.singleton_union, Finset.insert_union, Finset.union_assoc,
      Finset.mem_insert, Finset.mem_union, true_or]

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
public structure BiHyperData where
  /-- Underlying carrier group. -/
  G : Type
  instGroup : Group G
  instDecEq : DecidableEq G
  instCount : Countable G
  instInf : Infinite G
  /-- Bi-invariant symmetric 3-hypergraph relation. -/
  Touch : G → G → G → Prop
  touch_ne : ∀ x y z, Touch x y z → x ≠ y ∧ x ≠ z ∧ y ≠ z
  touch_symm12 : ∀ x y z, Touch x y z → Touch y x z
  touch_symm23 : ∀ x y z, Touch x y z → Touch x z y
  touch_left : ∀ g x y z, Touch (g * x) (g * y) (g * z) ↔ Touch x y z
  touch_right : ∀ g x y z, Touch (x * g) (y * g) (z * g) ↔ Touch x y z
  connected : ∀ P : G → Prop,
    (∀ x y, (∃ z, Touch x y z) → (P x ↔ P y)) → ∀ x y, P x ↔ P y
  /-- Reserved subset avoided by commuting and kill-step witnesses. -/
  Reserved : Set G
  one_not_mem_reserved : (1 : G) ∉ Reserved
  avoid_comm : ∀ (D T : Finset G),
    ∃ w : G, (∀ t ∈ T, t * w = w * t) ∧
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬Touch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬Touch (t * w) d₁ d₂)
  /-- Index type for automorphism-killing witness families. -/
  KillIdx : Type
  instCountKill : Countable KillIdx
  /-- Predicate recording which non-trivial automorphisms an index kills. -/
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
      have hne : x ≠ 1 := by simpa only [ne_eq, Finset.mem_singleton] using hx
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
    ext u; simp only [Finset.image_insert, hwx, hwy, Finset.image_singleton, hwz,
        Finset.mem_insert, Finset.mem_singleton, P, T]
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
  have hPeq : P = {w * x, w * y} := by ext u; simp only [Finset.image_insert, hwx,
      Finset.image_singleton, hwy, Finset.mem_insert, Finset.mem_singleton, P, T]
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

/-- Internal helper `MatchDominates` for `AgyHomeoContactGroups`. -/
@[expose] public def MatchDominates (c : H.G → Finset (Fin 4)) (z x : H.G)
    (T : Finset H.G) : Prop :=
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
  have hmatch0 : MatchDominates st0.val z x T := by simpa only [MatchDominates, hval0,
      Fin.isValue] using hmatch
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
      · simp only [Fin.isValue, Finset.mem_singleton, zero_ne_one] at h0)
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
      · simp only [Fin.isValue, Finset.mem_singleton, zero_ne_one] at h0)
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
public structure Paint (H : BiHyperData) where
  /-- Coloring assigning each group element a legal subset of `Fin 4`. -/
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
  /-- Enumeration of `H.G` starting at `1`. -/
  enumG : ℕ ≃ H.G
  enumG_zero : enumG 0 = 1
  /-- Convergent sequence isolating the identity in the compact-open topology. -/
  convSeq : ℕ → H.G
  conv_sub : ∀ n : ℕ, ∀ t ∈ (Finset.range (n + 1)).image enumG, c (t * convSeq n) ⊆ c t
  conv_escape : ∀ n : ℕ, c (enumG (n + 1) * convSeq n) = {1}
  /-- First family of witnesses obstructing continuity of group multiplication. -/
  disA : Finset H.G → H.G
  /-- Second family of witnesses obstructing continuity of group multiplication. -/
  disB : Finset H.G → H.G
  dis_comm : ∀ D : Finset H.G, ∀ d ∈ D, d * disA D = disA D * d ∧ d * disB D = disB D * d
  dis_eq : ∀ D : Finset H.G, ∀ d ∈ D, c (d * disA D) = c d ∧ c (d * disB D) = c d
  dis_prod : ∀ D : Finset H.G, c (disA D * disB D) = {1}
  /-- Automorphism-killing witness family indexed by `H.KillIdx`. -/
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

public theorem exists_paint (H : BiHyperData) : Nonempty (H.Paint) := by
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
          not_lt.mp (by simpa only [not_lt, mem_Iio] using hge)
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

/-- Basic open neighborhood generated by a finite left-shift set `T` at `x`. -/
@[expose] public def basic (x : H.G) (T : Finset H.G) : Set H.G :=
  {y | ∀ t ∈ T, P.c (t * y) ⊆ P.c (t * x)}

/-- Coarse left-shift contact topology generated by the painting `P`. -/
@[expose, instance_reducible] public def coarseTop : TopologicalSpace H.G where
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
public structure Realizes (τ : TopologicalSpace H.G) : Prop where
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

public theorem realizes_t2 {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @T2Space H.G τ := by
  have h2 := P.coarse_t2
  refine @T2Space.mk H.G τ fun x y hxy ↦ ?_
  obtain ⟨U, V, hU, hV, hx, hy, hdisj⟩ := @t2_separation H.G P.coarseTop h2 x y hxy
  exact ⟨U, V, hR.finer U hU, hR.finer V hV, hx, hy, hdisj⟩

public theorem realizes_connected {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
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

/-- Internal helper `realizesMulLeft` for `AgyHomeoContactGroups`. -/
@[expose] public def realizesMulLeft {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (g : H.G) :
    @Homeomorph H.G H.G τ τ := by
  let _ := τ
  exact
    { toFun := fun x ↦ g * x
      invFun := fun x ↦ g⁻¹ * x
      left_inv := fun x ↦ inv_mul_cancel_left g x
      right_inv := fun x ↦ mul_inv_cancel_left g x
      continuous_toFun := hR.mulLeft_cont g
      continuous_invFun := hR.mulLeft_cont g⁻¹ }

public theorem realizes_homeo_eq_mulLeft {τ : TopologicalSpace H.G} (hR : P.Realizes τ)
    (e : @Homeomorph H.G H.G τ τ) : ∃ g : H.G, ∀ x : H.G, e x = g * x := by
  let _ := τ
  let g := e 1
  let f : H.G ≃ₜ H.G := e.trans (P.realizesMulLeft hR g⁻¹)
  have hf1 : f 1 = 1 := by simp only [realizesMulLeft, inv_inv, Homeomorph.trans_apply,
      Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, inv_mul_cancel, f, g]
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
    simpa only [Homeomorph.symm_apply_apply] using this
  have hfid : f.toEquiv = Equiv.refl H.G := by
    by_contra hne
    obtain ⟨i, hi⟩ := H.catch_all f.toEquiv hf_touch hf1 hne
    obtain ⟨l, hlne, hlt⟩ := hR.kill_lim i
    have hU : IsOpen {x : H.G | P.c x ⊆ {0}} := hR.finer _ P.isOpen_zeroTest
    have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp only [Fin.isValue,
        Finset.subset_singleton_iff, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
        Finset.Nonempty.ne_empty, or_true]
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

public theorem realizes_uniquelyHomogeneous {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @UniquelyHomogeneousSpace H.G τ := by
  let _ := τ
  refine ⟨fun x y ↦ ⟨P.realizesMulLeft hR (y * x⁻¹), ?_, fun e he ↦ ?_⟩⟩
  · change y * x⁻¹ * x = y; exact inv_mul_cancel_right y x
  · obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR e
    have hgx : g * x = y := (hg x).symm.trans he
    have hg' : g = y * x⁻¹ := eq_mul_inv_of_mul_eq hgx
    refine Homeomorph.ext fun z ↦ ?_
    rw [hg z, hg']; rfl

public theorem realizes_countableHomeo {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @CountableHomeomorphismGroup H.G τ := by
  let _ := τ
  refine ⟨?_⟩
  have hsurj : Surjective (P.realizesMulLeft hR) := fun e ↦ by
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR e
    exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
  exact hsurj.countable

public theorem realizes_not_metrizable {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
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

public theorem realizes_not_compact {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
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

public theorem realizes_no_isolated {τ : TopologicalSpace H.G} (hR : P.Realizes τ) (x : H.G) :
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

public theorem realizes_not_cdh {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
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

public theorem realizes_not_admitsGroup {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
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
  have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp only [Fin.isValue,
      Finset.subset_singleton_iff, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
      Finset.Nonempty.ne_empty, or_true]
  obtain ⟨D, hD⟩ := (hprod'.eventually (hU.mem_nhds h1U)).exists
  have hsub : P.c (P.disA D * P.disB D) ⊆ {0} := hD
  rw [P.dis_prod D] at hsub
  have h10 : (1 : Fin 4) ∈ ({0} : Finset (Fin 4)) := hsub (by decide)
  exact absurd h10 (by decide)

/-- The coarse topology `τ_c` realizes `P` AND has discrete compact-open homeomorphism group! -/
public theorem coarse_realizes : P.Realizes P.coarseTop := by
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

public theorem coarse_compactOpenHomeoGroup :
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
        · simp only [Fin.isValue, Finset.subset_singleton_iff, Homeomorph.toContinuousMap_refl,
            ContinuousMap.id_apply, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
            Finset.Nonempty.ne_empty, or_true, U]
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
            simpa only [Equiv.apply_symm_apply, P.enumG_zero, k] using this)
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
public theorem exists_thin_not_cohg :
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
  have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp only [Fin.isValue,
      Finset.subset_singleton_iff, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
      Finset.Nonempty.ne_empty, or_true]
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


/-! #### Shared pairwise-degree helpers -/

public theorem card_witness_eq {α : Type*} {R : α → α → α → Prop}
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

public theorem not_card_witness_le {α : Type*} {R : α → α → α → Prop}
    (f : α ≃ α) (hf : ∀ a b c, R (f a) (f b) (f c) ↔ R a b c)
    {x y : α} {S T : Finset α}
    (hS : ∀ w ∈ S, R x y w) (hT : ∀ w, R (f x) (f y) w → w ∈ T)
    (hlt : T.card < S.card) : False := by
  have hle : S.card ≤ T.card :=
    Finset.card_le_card_of_injOn f (fun w hw ↦ hT (f w) ((hf x y w).mpr (hS w hw)))
      (fun _ _ _ _ h ↦ f.injective h)
  omega

public theorem countable_finsupp_nat {α : Type*} [Countable α] [Zero α] :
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

/-- Internal helper `kIdx` for `AgyHomeoContactGroups`. -/
@[expose] public def kIdx (n j : ℕ) : ℕ := (n + 3) ^ 2 + j

public theorem kIdx_inj {n₁ j₁ n₂ j₂ : ℕ} (h₁ : j₁ < n₁ + 3) (h₂ : j₂ < n₂ + 3)
    (heq : kIdx n₁ j₁ = kIdx n₂ j₂) : n₁ = n₂ ∧ j₁ = j₂ := by
  unfold kIdx at heq
  have hn : n₁ = n₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt <;> nlinarith
  subst hn
  exact ⟨rfl, by omega⟩

public theorem lt_two_mul_kIdx (n j : ℕ) : n < 2 * kIdx n j := by
  unfold kIdx; nlinarith


/-! #### Shared `S₃` helpers -/

/-- Internal helper `S3` for `AgyHomeoContactGroups`. -/
public abbrev S3 := Equiv.Perm (Fin 3)

/-- Internal helper `IsTransp` for `AgyHomeoContactGroups`. -/
public abbrev IsTransp (σ : S3) : Prop := σ ≠ 1 ∧ σ * σ = 1

public theorem isTransp_conj (π σ : S3) : IsTransp (π⁻¹ * σ * π) ↔ IsTransp σ := by
  revert π σ; decide

private theorem isTransp_inv (σ : S3) : IsTransp σ⁻¹ ↔ IsTransp σ := by
  revert σ; decide

public theorem isTransp_card : (Finset.univ.filter IsTransp).card = 3 := by decide

public theorem isTransp_swap01 : IsTransp (Equiv.swap (0 : Fin 3) 1) := by decide

public theorem s3_gen_transp (σ : S3) :
    σ = 1 ∨ IsTransp σ ∨ ∃ τ₁ τ₂, IsTransp τ₁ ∧ IsTransp τ₂ ∧ σ = τ₁ * τ₂ := by
  revert σ; decide


end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
