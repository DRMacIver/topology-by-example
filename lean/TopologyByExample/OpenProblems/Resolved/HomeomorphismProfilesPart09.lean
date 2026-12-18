/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.SetTheory.Cardinal.Finsupp
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart09`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeoUncountableContact.lean
section _Consolidated_001

/-!
# Uncountable `ω₁`-contact group spaces with non-separable cocountable refinements

We generalize 4-color 3-uniform hypergraph contact paintings to uncountable groups `G` of
cardinality `ℵ₁` via transfinite recursion along `OmegaOne`. Encoding the well-ordering `<` of
`OmegaOne` directly inside bi-invariant 3-uniform hypergraphs
`{g, g + e_α, g + e_α + e_β + e_γ}` (`α < β < γ`) breaks coordinate permutations and sign
inversion simultaneously, forcing `Aut(G, Touch)` to fix every coordinate.

Endowing `G` with the cocountable refinement `ccTop` of the contact topology yields Hausdorff,
connected, non-regular (hence non-metrizable and non-compact), non-separable (hence vacuously
countably dense homogeneous) uniquely homogeneous spaces whose compact subsets are finite,
whose homeomorphism group is `L(G)`, and whose compact-open topology fails to be a topological
group.

Instantiating this engine on `⨁_{ω₁} ZMod 3`, `⨁_{ω₁} ℤ`, `⨁_{ω₁} S₃`, and `S₃ × ⨁_{ω₁} ℤ`
resolves four D4 `HomeomorphismProfiles` problems (`TBE-OP-6174`, `TBE-OP-6190`, `TBE-OP-6205`,
`TBE-OP-6219`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoUncountableContact

/-! ### Part 0: `OmegaOne` well-order and cardinality helpers -/

private theorem w1_mk : #OmegaOne = Cardinal.aleph 1 := by
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem w1_strict_bound {s : Set OmegaOne} (hs : s.Countable) :
    ∃ M : OmegaOne, ∀ a ∈ s, a < M := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Order.succ b, fun a ha ↦ lt_of_le_of_lt (hb ha) (Order.lt_succ b)⟩

private def w1Nat : ℕ → OmegaOne
  | 0 => ⊥
  | n + 1 => Order.succ (w1Nat n)

private theorem w1Nat_strictMono : StrictMono w1Nat :=
  strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (w1Nat n)

private theorem w1_iso_eq_id (σ : OmegaOne ≃o OmegaOne) (a : OmegaOne) : σ a = a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases lt_trichotomy (σ a) a with hlt | heq | hgt
    · exact (hlt.ne (σ.injective (ih (σ a) hlt))).elim
    · exact heq
    · have hlt' : σ.symm a < a := by
        have h := σ.symm.strictMono hgt
        rw [σ.symm_apply_apply a] at h
        exact h
      have hfix := ih (σ.symm a) hlt'
      rw [σ.apply_symm_apply a] at hfix
      exact (hlt'.ne hfix.symm).elim

private theorem card_finset_eq_aleph1 {α : Type} (hα : #α = Cardinal.aleph 1) :
    #(Finset α) = Cardinal.aleph 1 := by
  have hinf : Infinite α := by
    rw [← Cardinal.aleph0_le_mk_iff, hα]
    exact Cardinal.aleph0_le_aleph 1
  rw [Cardinal.mk_finset_of_infinite, hα]

private theorem card_finsupp_eq_aleph1 {R : Type} [Zero R] [Nontrivial R] [Countable R] :
    #(OmegaOne →₀ R) = Cardinal.aleph 1 := by
  classical
  apply le_antisymm
  · let emb : (OmegaOne →₀ R) → Finset (OmegaOne × R) := fun f ↦
      f.support.image fun a ↦ (a, f a)
    have hinj : Injective emb := by
      intro f g hfg
      ext a
      by_cases hfa : f a = 0
      · by_cases hga : g a = 0
        · rw [hfa, hga]
        · have hmem : (a, g a) ∈ emb g :=
            Finset.mem_image.mpr ⟨a, Finsupp.mem_support_iff.mpr hga, rfl⟩
          rw [← hfg] at hmem
          obtain ⟨b, hb, hab⟩ := Finset.mem_image.mp hmem
          rcases Prod.mk.inj hab with ⟨rfl, hval⟩
          exact (hga (hval.symm.trans hfa)).elim
      · have hmem : (a, f a) ∈ emb f :=
          Finset.mem_image.mpr ⟨a, Finsupp.mem_support_iff.mpr hfa, rfl⟩
        rw [hfg] at hmem
        obtain ⟨b, _, hab⟩ := Finset.mem_image.mp hmem
        rcases Prod.mk.inj hab with ⟨rfl, hval⟩
        exact hval.symm
    have hprod : #(OmegaOne × R) = Cardinal.aleph 1 := by
      apply le_antisymm
      · rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, w1_mk]
        have hR : #R ≤ Cardinal.aleph 1 :=
          (Cardinal.mk_le_aleph0).trans (Cardinal.aleph0_le_aleph 1)
        exact (mul_le_mul_of_nonneg_left hR zero_le).trans
          (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
      · rw [← w1_mk]
        exact Cardinal.mk_le_of_injective (f := fun a : OmegaOne ↦ (a, (0 : R)))
          fun _ _ h ↦ congrArg Prod.fst h
    exact (Cardinal.mk_le_of_injective hinj).trans (card_finset_eq_aleph1 hprod).le
  · obtain ⟨r, hr⟩ := exists_ne (0 : R)
    rw [← w1_mk]
    refine Cardinal.mk_le_of_injective (f := fun a : OmegaOne ↦ Finsupp.single a r) ?_
    intro a b hab
    have h1 := DFunLike.congr_fun hab a
    simp only [Finsupp.single_eq_same] at h1
    by_contra hne
    rw [Finsupp.single_eq_of_ne hne] at h1
    exact hr h1

/-! ### Part 1: 4-color `ω₁`-hypergraph contact engine -/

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

private theorem zero_mem_pick1_iff (A : Finset (Fin 4)) : (0 : Fin 4) ∈ pick1 A ↔ A = {0} := by
  unfold pick1; split_ifs <;> simp_all

private theorem two_mem_pick1_iff (A : Finset (Fin 4)) : (2 : Fin 4) ∈ pick1 A ↔ A = {2} := by
  unfold pick1; split_ifs <;> simp_all

private theorem three_mem_pick1_iff (A : Finset (Fin 4)) : (3 : Fin 4) ∈ pick1 A ↔ A = {3} := by
  unfold pick1; split_ifs <;> simp_all

private theorem one_mem_meet3 (A B C : Finset (Fin 4)) : (1 : Fin 4) ∈ meet3 A B C := by
  unfold meet3; simp only [Fin.isValue, Finset.singleton_union, Finset.insert_union,
      Finset.union_assoc, Finset.mem_insert, Finset.mem_union, true_or]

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
    (hno : ¬((A = {0} ∨ B = {0} ∨ C = {0}) ∧
             (A = {2} ∨ B = {2} ∨ C = {2}) ∧
             (A = {3} ∨ B = {3} ∨ C = {3}))) : Legal (meet3 A B C) := by
  refine ⟨⟨1, one_mem_meet3 A B C⟩, fun hsub ↦ hno ?_, Or.inl (one_mem_meet3 A B C)⟩
  exact ⟨(zero_mem_meet3_iff A B C).mp (hsub (by decide)),
         (two_mem_meet3_iff A B C).mp (hsub (by decide)),
         (three_mem_meet3_iff A B C).mp (hsub (by decide))⟩

private theorem meet3_not_isSepSing (A B C : Finset (Fin 4)) : ¬isSepSing (meet3 A B C) := by
  rintro (h | h | h)
  · exact absurd (h ▸ one_mem_meet3 A B C) (by decide)
  · exact absurd (h ▸ one_mem_meet3 A B C) (by decide)
  · exact absurd (h ▸ one_mem_meet3 A B C) (by decide)

/-- Input data for the `ω₁`-contact group engine. -/
private structure OmegaOneHyperData where
  G : Type
  instGroup : Group G
  instDecEq : DecidableEq G
  card_eq : #G = Cardinal.aleph 1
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
  avoid_comm : ∀ (D : Set G), D.Countable → ∀ (T : Finset G),
    ∃ w : G, (∀ t ∈ T, t * w = w * t) ∧
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬Touch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬Touch (t * w) d₁ d₂)
  KillIdx : Type
  card_kill : #KillIdx ≤ Cardinal.aleph 1
  Kills : KillIdx → (G ≃ G) → Prop
  catch_all : ∀ f : G ≃ G,
    (∀ x y z, Touch (f x) (f y) (f z) ↔ Touch x y z) →
    f 1 = 1 → f ≠ Equiv.refl G → ∃ i : KillIdx, Kills i f
  kill_step : ∀ (i : KillIdx) (D : Set G), D.Countable → ∀ (T : Finset G),
    ∃ (w : G) (C : Finset G),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬Touch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬Touch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ Reserved) ∧
      (∀ f : G ≃ G, Kills i f → f w ∈ C)

attribute [instance] OmegaOneHyperData.instGroup OmegaOneHyperData.instDecEq

namespace OmegaOneHyperData

variable {H : OmegaOneHyperData}

private theorem uncountable_G (H : OmegaOneHyperData) : Uncountable H.G := by
  rw [← Cardinal.aleph0_lt_mk_iff, H.card_eq]
  exact Cardinal.aleph0_lt_aleph_one

private theorem infinite_G (H : OmegaOneHyperData) : Infinite H.G := by
  have := H.uncountable_G
  infer_instance

private theorem touch_perm (H : OmegaOneHyperData) {x y z : H.G} (h : H.Touch x y z) :
    H.Touch x y z ∧ H.Touch x z y ∧ H.Touch y x z ∧
    H.Touch y z x ∧ H.Touch z x y ∧ H.Touch z y x := by
  have h1 := H.touch_symm23 _ _ _ h
  have h2 := H.touch_symm12 _ _ _ h
  have h3 := H.touch_symm23 _ _ _ h2
  have h4 := H.touch_symm12 _ _ _ h1
  have h5 := H.touch_symm23 _ _ _ h4
  exact ⟨h, h1, h2, h3, h4, h5⟩

private def Compat (H : OmegaOneHyperData) (c : H.G → Finset (Fin 4)) : Prop :=
  ∀ p q r : H.G, H.Touch p q r →
    (0 : Fin 4) ∈ c p → (2 : Fin 4) ∈ c q → (3 : Fin 4) ∈ c r →
    ¬(isSepSing (c p) ∨ isSepSing (c q) ∨ isSepSing (c r))

private structure State (H : OmegaOneHyperData) where
  dom : Set H.G
  dom_cnt : dom.Countable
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
  ⟨Subset.rfl, fun _ _ ↦ rfl⟩

private theorem State.extends_trans {s₁ s₂ s₃ : H.State}
    (h12 : s₁.Extends s₂) (h23 : s₂.Extends s₃) : s₁.Extends s₃ :=
  ⟨h12.1.trans h23.1, fun x hx ↦ (h23.2 x (h12.1 hx)).trans (h12.2 x hx)⟩

private def initState (H : OmegaOneHyperData) : H.State :=
  { dom := {1}
    dom_cnt := countable_singleton 1
    val := fun x ↦ if x = 1 then {0} else {1}
    one_mem := mem_singleton 1
    val_one := by simp only [↓reduceIte, Fin.isValue]
    val_outside := fun x hx ↦ by
      have hne : x ≠ 1 := by simpa only [ne_eq, mem_singleton_iff] using hx
      simp only [hne, ↓reduceIte, Fin.isValue]
    val_reserved := fun x hx ↦ by
      have hne : x ≠ 1 := fun h ↦ H.one_not_mem_reserved (h ▸ hx)
      simp only [hne, ↓reduceIte, Fin.isValue]
    legal := fun x ↦ by
      split_ifs
      · exact legal_sing0
      · exact legal_sing1
    compat := fun p q r _ _ hq _ _ ↦ by
      by_cases h : q = 1
      · simp only [h, ↓reduceIte, Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at hq
      · simp only [h, ↓reduceIte, Fin.isValue, Finset.mem_singleton, Fin.reduceEq] at hq }

private theorem step_cover (H : OmegaOneHyperData) (st : H.State) (x : H.G) :
    ∃ st' : H.State, st.Extends st' ∧ x ∈ st'.dom :=
  ⟨{ dom := insert x st.dom
     dom_cnt := st.dom_cnt.insert x
     val := st.val
     one_mem := mem_insert_of_mem x st.one_mem
     val_one := st.val_one
     val_outside := fun y hy ↦ st.val_outside y fun h ↦ hy (mem_insert_of_mem x h)
     val_reserved := st.val_reserved
     legal := st.legal
     compat := st.compat },
   ⟨subset_insert x st.dom, fun _ _ ↦ rfl⟩, mem_insert x st.dom⟩

private theorem avoid_left (H : OmegaOneHyperData) (D : Set H.G) (hD : D.Countable)
    (T : Finset H.G) :
    ∃ t : H.G, (∀ x ∈ T, t * x ∉ D) ∧ (∀ x ∈ T, t * x ∉ H.Reserved) ∧
      (∀ x ∈ T, ∀ y ∈ T, ∀ d ∈ D, ¬H.Touch (t * x) (t * y) d) ∧
      (∀ x ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬H.Touch (t * x) d₁ d₂) := by
  obtain ⟨t, hcomm, hnotD, hnotR, h21, h12⟩ := H.avoid_comm D hD T
  refine ⟨t, fun x hx ↦ by rw [← hcomm x hx]; exact hnotD x hx,
    fun x hx ↦ by rw [← hcomm x hx]; exact hnotR x hx,
    fun x hx y hy d hd ↦ by rw [← hcomm x hx, ← hcomm y hy]; exact h21 x hx y hy d hd,
    fun x hx d₁ hd₁ d₂ hd₂ ↦ by rw [← hcomm x hx]; exact h12 x hx d₁ hd₁ d₂ hd₂⟩

private theorem step_sep (H : OmegaOneHyperData) (st : H.State) {x y z : H.G}
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hno : ¬H.Touch x y z) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ t * z ∈ st'.dom ∧
      st'.val (t * x) = {0} ∧ st'.val (t * y) = {2} ∧ st'.val (t * z) = {3} := by
  let T : Finset H.G := {x, y, z}
  obtain ⟨t, hnotD, hnotR, h21, h12⟩ := H.avoid_left st.dom st.dom_cnt T
  have htx : t * x ∉ st.dom := hnotD x (by simp [T])
  have hty : t * y ∉ st.dom := hnotD y (by simp [T])
  have htz : t * z ∉ st.dom := hnotD z (by simp [T])
  have htxy : t * x ≠ t * y := fun h ↦ hxy (mul_left_cancel h)
  have htxz : t * x ≠ t * z := fun h ↦ hxz (mul_left_cancel h)
  have htyz : t * y ≠ t * z := fun h ↦ hyz (mul_left_cancel h)
  let newVal : H.G → Finset (Fin 4) := fun u ↦
    if u = t * x then {0} else if u = t * y then {2} else if u = t * z then {3} else st.val u
  have hnew_old : ∀ u ∈ st.dom, newVal u = st.val u := fun u hu ↦ by
    have h1 : u ≠ t * x := fun h ↦ htx (h ▸ hu)
    have h2 : u ≠ t * y := fun h ↦ hty (h ▸ hu)
    have h3 : u ≠ t * z := fun h ↦ htz (h ▸ hu)
    simp only [Fin.isValue, h1, ↓reduceIte, h2, h3, newVal]
  have hcompat : H.Compat newVal := by
    intro p q r ht hp hq hr hsep
    have hne := H.touch_ne p q r ht
    have hmem_new : ∀ u, u ∈ ({t * x, t * y, t * z} : Set H.G) →
        ∃ a ∈ T, u = t * a := by
      rintro u (rfl | rfl | rfl)
      · exact ⟨x, by simp only [Finset.mem_insert, Finset.mem_singleton, true_or, T], rfl⟩
      · exact ⟨y, by simp only [Finset.mem_insert, Finset.mem_singleton, true_or, or_true, T], rfl⟩
      · exact ⟨z, by simp only [Finset.mem_insert, Finset.mem_singleton, or_true, T], rfl⟩
    by_cases hpN : p ∈ ({t * x, t * y, t * z} : Set H.G) <;>
    by_cases hqN : q ∈ ({t * x, t * y, t * z} : Set H.G) <;>
    by_cases hrN : r ∈ ({t * x, t * y, t * z} : Set H.G)
    · have hp' : p = t * x := by
        rcases hpN with rfl | rfl | rfl
        · rfl
        · simp only [Fin.isValue, htxy.symm, ↓reduceIte, Finset.mem_singleton, Fin.reduceEq,
            newVal] at hp
        · simp only [Fin.isValue, htxz.symm, ↓reduceIte, htyz.symm, Finset.mem_singleton,
            Fin.reduceEq, newVal] at hp
      have hq' : q = t * y := by
        rcases hqN with rfl | rfl | rfl
        · simp only [Fin.isValue, ↓reduceIte, Finset.mem_singleton, Fin.reduceEq, newVal] at hq
        · rfl
        · simp only [Fin.isValue, htxz.symm, ↓reduceIte, htyz.symm, Finset.mem_singleton,
            Fin.reduceEq, newVal] at hq
      have hr' : r = t * z := by
        rcases hrN with rfl | rfl | rfl
        · simp only [Fin.isValue, ↓reduceIte, Finset.mem_singleton, Fin.reduceEq, newVal] at hr
        · simp only [Fin.isValue, htxy.symm, ↓reduceIte, Finset.mem_singleton, Fin.reduceEq,
            newVal] at hr
        · rfl
      rw [hp', hq', hr', H.touch_left] at ht
      exact hno ht
    · obtain ⟨a, ha, rfl⟩ := hmem_new p hpN
      obtain ⟨b, hb, rfl⟩ := hmem_new q hqN
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hrN
          simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2.1, hrN.2.2, st.val_outside r hnot,
              newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h21 a ha b hb r hrD ht
    · obtain ⟨a, ha, rfl⟩ := hmem_new p hpN
      obtain ⟨b, hb, rfl⟩ := hmem_new r hrN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hqN
          simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2.1, hqN.2.2, st.val_outside q hnot,
              newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h21 a ha b hb q hqD (H.touch_symm23 _ _ _ ht)
    · obtain ⟨a, ha, rfl⟩ := hmem_new p hpN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hqN
          simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2.1, hqN.2.2, st.val_outside q hnot,
              newVal]
        rw [this] at hq; exact absurd hq (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hrN
          simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2.1, hrN.2.2, st.val_outside r hnot,
              newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 a ha q hqD r hrD ht
    · obtain ⟨a, ha, rfl⟩ := hmem_new q hqN
      obtain ⟨b, hb, rfl⟩ := hmem_new r hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hpN
          simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2.1, hpN.2.2, st.val_outside p hnot,
              newVal]
        rw [this] at hp; exact absurd hp (by decide)
      exact h21 a ha b hb p hpD (H.touch_perm ht).2.2.2.1
    · obtain ⟨a, ha, rfl⟩ := hmem_new q hqN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hpN
          simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2.1, hpN.2.2, st.val_outside p hnot,
              newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hrN
          simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2.1, hrN.2.2, st.val_outside r hnot,
              newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 a ha p hpD r hrD (H.touch_symm12 _ _ _ ht)
    · obtain ⟨a, ha, rfl⟩ := hmem_new r hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hpN
          simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2.1, hpN.2.2, st.val_outside p hnot,
              newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hqN
          simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2.1, hqN.2.2, st.val_outside q hnot,
              newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h12 a ha p hpD q hqD (H.touch_perm ht).2.2.2.2.1
    · simp only [mem_insert_iff, mem_singleton_iff, not_or] at hpN hqN hrN
      have hpE : newVal p = st.val p := by simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2.1,
          hpN.2.2, newVal]
      have hqE : newVal q = st.val q := by simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2.1,
          hqN.2.2, newVal]
      have hrE : newVal r = st.val r := by simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2.1,
          hrN.2.2, newVal]
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  refine ⟨{
    dom := st.dom ∪ {t * x, t * y, t * z}
    dom_cnt := st.dom_cnt.union (((countable_singleton _).insert _).insert _)
    val := newVal
    one_mem := Or.inl st.one_mem
    val_one := (hnew_old 1 st.one_mem).trans st.val_one
    val_outside := fun u hu ↦ by
      simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hu
      simp only [Fin.isValue, hu.2.1, ↓reduceIte, hu.2.2.1, hu.2.2.2, st.val_outside u hu.1, newVal]
    val_reserved := fun u hu ↦ by
      have h1 : u ≠ t * x := fun h ↦ hnotR x (by simp [T]) (h ▸ hu)
      have h2 : u ≠ t * y := fun h ↦ hnotR y (by simp [T]) (h ▸ hu)
      have h3 : u ≠ t * z := fun h ↦ hnotR z (by simp [T]) (h ▸ hu)
      simp only [Fin.isValue, h1, ↓reduceIte, h2, h3, st.val_reserved u hu, newVal]
    legal := fun u ↦ by
      dsimp only [newVal]; split_ifs
      · exact legal_sing0
      · exact legal_sing2
      · exact legal_sing3
      · exact st.legal u
    compat := hcompat
  }, t, ⟨subset_union_left, hnew_old⟩, Or.inr (Or.inl rfl),
    Or.inr (Or.inr (Or.inl rfl)), Or.inr (Or.inr (Or.inr rfl)),
    by simp [newVal], by simp [newVal, htxy.symm], by simp [newVal, htxz.symm, htyz.symm]⟩

private theorem step_t2 (H : OmegaOneHyperData) (st : H.State) {x y : H.G} (hxy : x ≠ y) :
    ∃ (st' : H.State) (t : H.G), st.Extends st' ∧
      t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧
      st'.val (t * x) = {0} ∧ st'.val (t * y) = {2} := by
  let T : Finset H.G := {x, y}
  obtain ⟨t, hnotD, hnotR, h21, h12⟩ := H.avoid_left st.dom st.dom_cnt T
  have htx : t * x ∉ st.dom := hnotD x (by simp [T])
  have hty : t * y ∉ st.dom := hnotD y (by simp [T])
  have htxy : t * x ≠ t * y := fun h ↦ hxy (mul_left_cancel h)
  let newVal : H.G → Finset (Fin 4) := fun u ↦
    if u = t * x then {0} else if u = t * y then {2} else st.val u
  have hnew_old : ∀ u ∈ st.dom, newVal u = st.val u := fun u hu ↦ by
    have h1 : u ≠ t * x := fun h ↦ htx (h ▸ hu)
    have h2 : u ≠ t * y := fun h ↦ hty (h ▸ hu)
    simp only [Fin.isValue, h1, ↓reduceIte, h2, newVal]
  have hcompat : H.Compat newVal := by
    intro p q r ht hp hq hr hsep
    have hrN : r ≠ t * x ∧ r ≠ t * y := ⟨fun h ↦ by simp [newVal, h] at hr,
      fun h ↦ by simp [newVal, h, htxy.symm] at hr⟩
    have hrD : r ∈ st.dom := by
      by_contra hnot
      have : newVal r = {1} := by simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2,
          st.val_outside r hnot, newVal]
      rw [this] at hr; exact absurd hr (by decide)
    by_cases hpN : p = t * x ∨ p = t * y <;> by_cases hqN : q = t * x ∨ q = t * y
    · rcases hpN with rfl | rfl <;> rcases hqN with rfl | rfl
      · exact (H.touch_ne _ _ _ ht).1 rfl
      · exact h21 x (by simp [T]) y (by simp [T]) r hrD ht
      · exact h21 y (by simp [T]) x (by simp [T]) r hrD ht
      · exact (H.touch_ne _ _ _ ht).1 rfl
    · push Not at hqN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2,
            st.val_outside q hnot, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      rcases hpN with rfl | rfl
      · exact h12 x (by simp [T]) q hqD r hrD ht
      · exact h12 y (by simp [T]) q hqD r hrD ht
    · push Not at hpN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2,
            st.val_outside p hnot, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      rcases hqN with rfl | rfl
      · exact h12 x (by simp [T]) p hpD r hrD (H.touch_symm12 _ _ _ ht)
      · exact h12 y (by simp [T]) p hpD r hrD (H.touch_symm12 _ _ _ ht)
    · push Not at hpN hqN
      have hpE : newVal p = st.val p := by simp only [Fin.isValue, hpN.1, ↓reduceIte, hpN.2, newVal]
      have hqE : newVal q = st.val q := by simp only [Fin.isValue, hqN.1, ↓reduceIte, hqN.2, newVal]
      have hrE : newVal r = st.val r := by simp only [Fin.isValue, hrN.1, ↓reduceIte, hrN.2, newVal]
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  refine ⟨{
    dom := st.dom ∪ {t * x, t * y}
    dom_cnt := st.dom_cnt.union ((countable_singleton _).insert _)
    val := newVal
    one_mem := Or.inl st.one_mem
    val_one := (hnew_old 1 st.one_mem).trans st.val_one
    val_outside := fun u hu ↦ by
      simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hu
      simp only [Fin.isValue, hu.2.1, ↓reduceIte, hu.2.2, st.val_outside u hu.1, newVal]
    val_reserved := fun u hu ↦ by
      have h1 : u ≠ t * x := fun h ↦ hnotR x (by simp [T]) (h ▸ hu)
      have h2 : u ≠ t * y := fun h ↦ hnotR y (by simp [T]) (h ▸ hu)
      simp only [Fin.isValue, h1, ↓reduceIte, h2, st.val_reserved u hu, newVal]
    legal := fun u ↦ by
      dsimp only [newVal]; split_ifs
      · exact legal_sing0
      · exact legal_sing2
      · exact st.legal u
    compat := hcompat
  }, t, ⟨subset_union_left, hnew_old⟩, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
    by simp [newVal], by simp [newVal, htxy.symm]⟩

private theorem step_meet (H : OmegaOneHyperData) (st : H.State) {x y v : H.G}
    (htouch : H.Touch x y v) (T : Finset H.G) :
    ∃ (st' : H.State) (z : H.G), st.Extends st' ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ t * y ∈ st'.dom ∧ t * v ∈ st'.dom ∧ t * z ∈ st'.dom) ∧
      (∀ t ∈ T, st'.val (t * z) = meet3 (st'.val (t * x)) (st'.val (t * y)) (st'.val (t * v))) := by
  let D1 : Set H.G := st.dom ∪ ((T.image (· * x) ∪ T.image (· * y) ∪ T.image (· * v) : Finset H.G) :
      Set H.G)
  have hD1 : D1.Countable := st.dom_cnt.union (Finset.countable_toSet _)
  obtain ⟨z, _, hnotD, hnotR, h21, h12⟩ := H.avoid_comm D1 hD1 T
  let newVal : H.G → Finset (Fin 4) := fun u ↦
    if h : ∃ t ∈ T, u = t * z then
      meet3 (st.val (h.choose * x)) (st.val (h.choose * y)) (st.val (h.choose * v))
    else st.val u
  have hval_tz : ∀ t ∈ T, newVal (t * z) =
      meet3 (st.val (t * x)) (st.val (t * y)) (st.val (t * v)) := by
    intro t ht
    have hex : ∃ t' ∈ T, t * z = t' * z := ⟨t, ht, rfl⟩
    dsimp only [newVal]
    rw [dite_eq_left_of_eq_true (eq_true hex), mul_right_cancel hex.choose_spec.2.symm]
  have hnew_D1 : ∀ u ∈ D1, newVal u = st.val u := fun u hu ↦ by
    have hnot : ¬∃ t ∈ T, u = t * z := by
      rintro ⟨t, ht, rfl⟩; exact hnotD t ht hu
    simp only [hnot, ↓reduceDIte, newVal]
  have hnew_old : ∀ u ∈ st.dom, newVal u = st.val u := fun u hu ↦ hnew_D1 u (Or.inl hu)
  have hleg : ∀ t ∈ T, Legal (meet3 (st.val (t * x)) (st.val (t * y)) (st.val (t * v))) := by
    intro t _
    apply meet3_legal
    rintro ⟨h0, h2, h3⟩
    have ht' : H.Touch (t * x) (t * y) (t * v) := (H.touch_left t x y v).mpr htouch
    have hp := H.touch_perm ht'
    rcases h0 with h0 | h0 | h0 <;> rcases h2 with h2 | h2 | h2 <;>
      rcases h3 with h3 | h3 | h3
    all_goals first
      | (rw [h0] at h2; exact absurd h2 (by decide))
      | (rw [h0] at h3; exact absurd h3 (by decide))
      | (rw [h2] at h3; exact absurd h3 (by decide))
      | exact st.compat _ _ _ hp.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
      | exact st.compat _ _ _ hp.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
      | exact st.compat _ _ _ hp.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
      | exact st.compat _ _ _ hp.2.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
      | exact st.compat _ _ _ hp.2.2.2.2.1 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
      | exact st.compat _ _ _ hp.2.2.2.2.2 (by simp [h0]) (by simp [h2]) (by simp [h3])
          (Or.inl (Or.inl h0))
  have hcompat : H.Compat newVal := by
    intro p q r ht hp hq hr hsep
    by_cases hpN : ∃ t ∈ T, p = t * z <;>
    by_cases hqN : ∃ t ∈ T, q = t * z <;>
    by_cases hrN : ∃ t ∈ T, r = t * z
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hqN; obtain ⟨t3, ht3, rfl⟩ := hrN
      rw [hval_tz t1 ht1, hval_tz t2 ht2, hval_tz t3 ht3] at hsep
      rcases hsep with h | h | h
      · exact meet3_not_isSepSing _ _ _ h
      · exact meet3_not_isSepSing _ _ _ h
      · exact meet3_not_isSepSing _ _ _ h
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hqN
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h21 t1 ht1 t2 ht2 r (Or.inl hrD) ht
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hrN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h21 t1 ht1 t2 ht2 q (Or.inl hqD) (H.touch_symm23 _ _ _ ht)
    · obtain ⟨t1, ht1, rfl⟩ := hpN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 t1 ht1 q (Or.inl hqD) r (Or.inl hrD) ht
    · obtain ⟨t1, ht1, rfl⟩ := hqN; obtain ⟨t2, ht2, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      exact h21 t1 ht1 t2 ht2 p (Or.inl hpD) (H.touch_perm ht).2.2.2.1
    · obtain ⟨t1, ht1, rfl⟩ := hqN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 t1 ht1 p (Or.inl hpD) r (Or.inl hrD) (H.touch_symm12 _ _ _ ht)
    · obtain ⟨t1, ht1, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h12 t1 ht1 p (Or.inl hpD) q (Or.inl hqD) (H.touch_perm ht).2.2.2.2.1
    · have hpE : newVal p = st.val p := by simp only [hpN, ↓reduceDIte, newVal]
      have hqE : newVal q = st.val q := by simp only [hqN, ↓reduceDIte, newVal]
      have hrE : newVal r = st.val r := by simp only [hrN, ↓reduceDIte, newVal]
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  refine ⟨{
    dom := D1 ∪ ((T.image (· * z) : Finset H.G) : Set H.G)
    dom_cnt := hD1.union (Finset.countable_toSet _)
    val := newVal
    one_mem := Or.inl (Or.inl st.one_mem)
    val_one := (hnew_old 1 st.one_mem).trans st.val_one
    val_outside := fun u hu ↦ by
      simp only [mem_union, Finset.mem_coe, Finset.mem_image, not_or] at hu
      have hnot : ¬∃ t ∈ T, u = t * z := by rintro ⟨t, ht, rfl⟩; exact hu.2 ⟨t, ht, rfl⟩
      simp only [hnot, ↓reduceDIte, st.val_outside u fun h ↦ hu.1 (Or.inl h), Fin.isValue, newVal]
    val_reserved := fun u hu ↦ by
      have hnot : ¬∃ t ∈ T, u = t * z := by rintro ⟨t, ht, rfl⟩; exact hnotR t ht hu
      simp only [hnot, ↓reduceDIte, st.val_reserved u hu, Fin.isValue, newVal]
    legal := fun u ↦ by
      dsimp only [newVal]; split_ifs with h
      · exact hleg h.choose h.choose_spec.1
      · exact st.legal u
    compat := hcompat
  }, z, ⟨subset_union_left.trans subset_union_left, hnew_old⟩, fun t ht ↦
    ⟨Or.inl (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_left _
        (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))),
     Or.inl (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_left _
        (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))),
     Or.inl (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨t, ht, rfl⟩)))),
     Or.inr (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨t, ht, rfl⟩))⟩,
    fun t ht ↦ by
      dsimp only
      rw [hval_tz t ht,
        hnew_D1 _ (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_left _
          (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))),
        hnew_D1 _ (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_left _
          (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))),
        hnew_D1 _ (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_right _
          (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))]⟩

private def MatchDominates (c : H.G → Finset (Fin 4)) (z x : H.G) (T : Finset H.G) : Prop :=
  ∀ t ∈ T, (1 : Fin 4) ∈ c (t * z) ∧
    (c (t * x) = {0} → (0 : Fin 4) ∈ c (t * z)) ∧
    (c (t * x) = {2} → (2 : Fin 4) ∈ c (t * z)) ∧
    (c (t * x) = {3} → (3 : Fin 4) ∈ c (t * z))

private theorem step_close (H : OmegaOneHyperData) (st : H.State) (z x : H.G)
    (S T : Finset H.G) (hmatch : MatchDominates st.val z x T) :
    ∃ (st' : H.State) (w : H.G), st.Extends st' ∧ w ∉ st.dom ∧ w ∈ st'.dom ∧
      (∀ u ∈ S ∪ T, u * w ∈ st'.dom) ∧
      (∀ s ∈ S, s * z ∈ st'.dom ∧ st'.val (s * w) ⊆ st'.val (s * z)) ∧
      (∀ t ∈ T, t * x ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val (t * x)) := by
  let U : Finset H.G := insert 1 (S ∪ T)
  let D1 : Set H.G := st.dom ∪ ((S.image (· * z) ∪ T.image (· * x) : Finset H.G) : Set H.G)
  have hD1 : D1.Countable := st.dom_cnt.union (Finset.countable_toSet _)
  obtain ⟨w, _, hnotD, hnotR, h21, h12⟩ := H.avoid_comm D1 hD1 U
  have hw_not : w ∉ st.dom := by
    have h := hnotD 1 (Finset.mem_insert_self 1 _)
    rw [one_mul] at h
    exact fun hm ↦ h (Or.inl hm)
  let pickAt (u : H.G) : Finset (Fin 4) :=
    if u ∈ T then pick1 (st.val (u * x)) else pick1 (st.val (u * z))
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if h : ∃ u ∈ S ∪ T, v = u * w then pickAt h.choose else st.val v
  have hval_uw : ∀ u ∈ S ∪ T, newVal (u * w) = pickAt u := by
    intro u hu
    have hex : ∃ u' ∈ S ∪ T, u * w = u' * w := ⟨u, hu, rfl⟩
    dsimp only [newVal]
    rw [dite_eq_left_of_eq_true (eq_true hex), mul_right_cancel hex.choose_spec.2.symm]
  have hnew_D1 : ∀ v ∈ D1, newVal v = st.val v := fun v hv ↦ by
    have hnot : ¬∃ u ∈ S ∪ T, v = u * w := by
      rintro ⟨u, hu, rfl⟩; exact hnotD u (Finset.mem_insert_of_mem hu) hv
    dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hnot)]
  have hnew_old : ∀ v ∈ st.dom, newVal v = st.val v := fun v hv ↦ hnew_D1 v (Or.inl hv)
  have hsub_z : ∀ u ∈ S ∪ T, pickAt u ⊆ st.val (u * z) := by
    intro u _
    dsimp only [pickAt]
    split_ifs with huT
    · obtain ⟨h1, h0, h2, h3⟩ := hmatch u huT
      unfold pick1; split_ifs with e0 e2 e3
      · exact Finset.singleton_subset_iff.mpr (h0 e0)
      · exact Finset.singleton_subset_iff.mpr (h2 e2)
      · exact Finset.singleton_subset_iff.mpr (h3 e3)
      · exact Finset.singleton_subset_iff.mpr h1
    · exact pick1_subset (st.legal (u * z))
  have hcompat : H.Compat newVal := by
    intro p q r ht hp hq hr hsep
    by_cases hpN : ∃ u ∈ S ∪ T, p = u * w <;>
    by_cases hqN : ∃ u ∈ S ∪ T, q = u * w <;>
    by_cases hrN : ∃ u ∈ S ∪ T, r = u * w
    · obtain ⟨u1, hu1, rfl⟩ := hpN; obtain ⟨u2, hu2, rfl⟩ := hqN; obtain ⟨u3, hu3, rfl⟩ := hrN
      rw [hval_uw u1 hu1] at hp; rw [hval_uw u2 hu2] at hq; rw [hval_uw u3 hu3] at hr
      by_cases hT1 : u1 ∈ T
      · by_cases hT2 : u2 ∈ T
        · by_cases hT3 : u3 ∈ T
          · simp only [pickAt, hT1, hT2, hT3, ite_true] at hp hq hr
            have h0 := (zero_mem_pick1_iff _).mp hp
            have h2 := (two_mem_pick1_iff _).mp hq
            have h3 := (three_mem_pick1_iff _).mp hr
            have ht' : H.Touch (u1 * x) (u2 * x) (u3 * x) := by
              rw [H.touch_right w] at ht; exact (H.touch_right x u1 u2 u3).mpr ht
            exact st.compat _ _ _ ht' (by simp [h0]) (by simp [h2]) (by simp [h3])
              (Or.inl (Or.inl h0))
          · simp only [pickAt, hT3, ite_false] at hr
            have h3 := (three_mem_pick1_iff _).mp hr
            have ht' : H.Touch (u1 * z) (u2 * z) (u3 * z) := by
              rw [H.touch_right w] at ht; exact (H.touch_right z u1 u2 u3).mpr ht
            exact st.compat _ _ _ ht' (hsub_z u1 hu1 hp) (hsub_z u2 hu2 hq) (by simp [h3])
              (Or.inr (Or.inr (Or.inr (Or.inr h3))))
        · simp only [pickAt, hT2, ite_false] at hq
          have h2 := (two_mem_pick1_iff _).mp hq
          have ht' : H.Touch (u1 * z) (u2 * z) (u3 * z) := by
            rw [H.touch_right w] at ht; exact (H.touch_right z u1 u2 u3).mpr ht
          exact st.compat _ _ _ ht' (hsub_z u1 hu1 hp) (by simp [h2]) (hsub_z u3 hu3 hr)
            (Or.inr (Or.inl (Or.inr (Or.inl h2))))
      · simp only [pickAt, hT1, ite_false] at hp
        have h0 := (zero_mem_pick1_iff _).mp hp
        have ht' : H.Touch (u1 * z) (u2 * z) (u3 * z) := by
          rw [H.touch_right w] at ht; exact (H.touch_right z u1 u2 u3).mpr ht
        exact st.compat _ _ _ ht' (by simp [h0]) (hsub_z u2 hu2 hq) (hsub_z u3 hu3 hr)
          (Or.inl (Or.inl h0))
    · obtain ⟨u1, hu1, rfl⟩ := hpN; obtain ⟨u2, hu2, rfl⟩ := hqN
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hrN), st.val_outside r hnot]
        rw [this] at hr; exact absurd hr (by decide)
      exact h21 u1 (Finset.mem_insert_of_mem hu1) u2 (Finset.mem_insert_of_mem hu2) r
        (Or.inl hrD) ht
    · obtain ⟨u1, hu1, rfl⟩ := hpN; obtain ⟨u2, hu2, rfl⟩ := hrN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hqN), st.val_outside q hnot]
        rw [this] at hq; exact absurd hq (by decide)
      exact h21 u1 (Finset.mem_insert_of_mem hu1) u2 (Finset.mem_insert_of_mem hu2) q
        (Or.inl hqD) (H.touch_symm23 _ _ _ ht)
    · obtain ⟨u1, hu1, rfl⟩ := hpN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hqN), st.val_outside q hnot]
        rw [this] at hq; exact absurd hq (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hrN), st.val_outside r hnot]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 u1 (Finset.mem_insert_of_mem hu1) q (Or.inl hqD) r (Or.inl hrD) ht
    · obtain ⟨u1, hu1, rfl⟩ := hqN; obtain ⟨u2, hu2, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hpN), st.val_outside p hnot]
        rw [this] at hp; exact absurd hp (by decide)
      exact h21 u1 (Finset.mem_insert_of_mem hu1) u2 (Finset.mem_insert_of_mem hu2) p
        (Or.inl hpD) (H.touch_perm ht).2.2.2.1
    · obtain ⟨u1, hu1, rfl⟩ := hqN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hpN), st.val_outside p hnot]
        rw [this] at hp; exact absurd hp (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hrN), st.val_outside r hnot]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 u1 (Finset.mem_insert_of_mem hu1) p (Or.inl hpD) r (Or.inl hrD)
        (H.touch_symm12 _ _ _ ht)
    · obtain ⟨u1, hu1, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hpN), st.val_outside p hnot]
        rw [this] at hp; exact absurd hp (by decide)
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by
          dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hqN), st.val_outside q hnot]
        rw [this] at hq; exact absurd hq (by decide)
      exact h12 u1 (Finset.mem_insert_of_mem hu1) p (Or.inl hpD) q (Or.inl hqD)
        (H.touch_perm ht).2.2.2.2.1
    · have hpE : newVal p = st.val p := by
        dsimp only [newVal]; exact dite_eq_right_of_eq_false (eq_false hpN)
      have hqE : newVal q = st.val q := by
        dsimp only [newVal]; exact dite_eq_right_of_eq_false (eq_false hqN)
      have hrE : newVal r = st.val r := by
        dsimp only [newVal]; exact dite_eq_right_of_eq_false (eq_false hrN)
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  refine ⟨{
    dom := insert w (D1 ∪ (((S ∪ T).image (· * w) : Finset H.G) : Set H.G))
    dom_cnt := (hD1.union (Finset.countable_toSet _)).insert w
    val := newVal
    one_mem := mem_insert_of_mem w (Or.inl (Or.inl st.one_mem))
    val_one := (hnew_old 1 st.one_mem).trans st.val_one
    val_outside := fun v hv ↦ by
      have hv1 : v ∉ st.dom := fun h ↦ hv (mem_insert_of_mem w (Or.inl (Or.inl h)))
      have hnot : ¬∃ u ∈ S ∪ T, v = u * w := by
        rintro ⟨u, hu, rfl⟩
        exact hv (mem_insert_of_mem w (Or.inr
          (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨u, hu, rfl⟩))))
      dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hnot), st.val_outside v hv1]
    val_reserved := fun v hv ↦ by
      have hnot : ¬∃ u ∈ S ∪ T, v = u * w := by
        rintro ⟨u, hu, rfl⟩; exact hnotR u (Finset.mem_insert_of_mem hu) hv
      dsimp only [newVal]; rw [dite_eq_right_of_eq_false (eq_false hnot), st.val_reserved v hv]
    legal := fun v ↦ by
      dsimp only [newVal]; split_ifs with h
      · dsimp only [pickAt]; split_ifs <;> exact pick1_legal _
      · exact st.legal v
    compat := hcompat
  }, w, ⟨fun v hv ↦ mem_insert_of_mem w (Or.inl (Or.inl hv)), hnew_old⟩, hw_not,
    mem_insert w _,
    fun u hu ↦ mem_insert_of_mem w (Or.inr
      (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨u, hu, rfl⟩))),
    fun s hs ↦ ⟨mem_insert_of_mem w (Or.inl (Or.inr (Finset.mem_coe.mpr
        (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨s, hs, rfl⟩))))), by
      dsimp only
      rw [hval_uw s (Finset.mem_union_left _ hs),
        hnew_D1 _ (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_left _
          (Finset.mem_image.mpr ⟨s, hs, rfl⟩))))]
      exact hsub_z s (Finset.mem_union_left _ hs)⟩,
    fun t ht ↦ ⟨mem_insert_of_mem w (Or.inl (Or.inr (Finset.mem_coe.mpr
        (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))), by
      dsimp only
      rw [hval_uw t (Finset.mem_union_right _ ht),
        hnew_D1 _ (Or.inr (Finset.mem_coe.mpr (Finset.mem_union_right _
          (Finset.mem_image.mpr ⟨t, ht, rfl⟩))))]
      simp only [pickAt, ht, ite_true]
      exact pick1_subset (st.legal (t * x))⟩⟩

private theorem step_discont_one (H : OmegaOneHyperData) (st : H.State)
    (D0 Davoid : Finset H.G) (hsub : D0 ⊆ Davoid) (h1D : 1 ∈ D0) :
    ∃ (st' : H.State) (a : H.G), st.Extends st' ∧ a ∉ st.dom ∧ a ∉ D0 ∧
      (∀ d ∈ Davoid, d * a = a * d ∧ d * a ∉ st.dom) ∧
      (∀ d ∈ D0, d ∈ st'.dom ∧ d * a ∈ st'.dom ∧ st'.val (d * a) = st'.val d) ∧
      st'.dom = (st.dom ∪ (D0 : Set H.G)) ∪ ((D0.image (· * a) : Finset H.G) : Set H.G) := by
  let D1 : Set H.G := st.dom ∪ (D0 : Set H.G)
  have hD1 : D1.Countable := st.dom_cnt.union (Finset.countable_toSet _)
  obtain ⟨a, hcomm_a, hnotD_a, hnotR_a, h21_a, h12_a⟩ := H.avoid_comm D1 hD1 Davoid
  have ha_not : a ∉ st.dom := by
    have h := hnotD_a 1 (hsub h1D)
    rw [one_mul] at h; exact fun hm ↦ h (Or.inl hm)
  have ha_notD0 : a ∉ D0 := fun hm ↦ by
    have h := hnotD_a 1 (hsub h1D)
    rw [one_mul] at h; exact h (Or.inr hm)
  let newValA : H.G → Finset (Fin 4) := fun v ↦
    if h : ∃ d ∈ D0, v = d * a then st.val h.choose else st.val v
  have hvalA_da : ∀ d ∈ D0, newValA (d * a) = st.val d := by
    intro d hd
    have hex : ∃ d' ∈ D0, d * a = d' * a := ⟨d, hd, rfl⟩
    dsimp only [newValA]
    rw [dite_eq_left_of_eq_true (eq_true hex), mul_right_cancel hex.choose_spec.2.symm]
  have hnewA_D1 : ∀ v ∈ D1, newValA v = st.val v := fun v hv ↦ by
    have hnot : ¬∃ d ∈ D0, v = d * a := by rintro ⟨d, hd, rfl⟩; exact hnotD_a d (hsub hd) hv
    simp only [hnot, ↓reduceDIte, newValA]
  have hcompatA : H.Compat newValA := by
    intro p q r ht hp hq hr hsep
    by_cases hpN : ∃ d ∈ D0, p = d * a <;>
    by_cases hqN : ∃ d ∈ D0, q = d * a <;>
    by_cases hrN : ∃ d ∈ D0, r = d * a
    · obtain ⟨d1, hd1, rfl⟩ := hpN; obtain ⟨d2, hd2, rfl⟩ := hqN; obtain ⟨d3, hd3, rfl⟩ := hrN
      rw [hvalA_da d1 hd1] at hp hsep
      rw [hvalA_da d2 hd2] at hq hsep
      rw [hvalA_da d3 hd3] at hr hsep
      rw [H.touch_right a] at ht
      exact st.compat d1 d2 d3 ht hp hq hr hsep
    · obtain ⟨d1, hd1, rfl⟩ := hpN; obtain ⟨d2, hd2, rfl⟩ := hqN
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newValA r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newValA]
        rw [this] at hr; exact absurd hr (by decide)
      exact h21_a d1 (hsub hd1) d2 (hsub hd2) r (Or.inl hrD) ht
    · obtain ⟨d1, hd1, rfl⟩ := hpN; obtain ⟨d2, hd2, rfl⟩ := hrN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newValA q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newValA]
        rw [this] at hq; exact absurd hq (by decide)
      exact h21_a d1 (hsub hd1) d2 (hsub hd2) q (Or.inl hqD) (H.touch_symm23 _ _ _ ht)
    · obtain ⟨d1, hd1, rfl⟩ := hpN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newValA q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newValA]
        rw [this] at hq; exact absurd hq (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newValA r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newValA]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12_a d1 (hsub hd1) q (Or.inl hqD) r (Or.inl hrD) ht
    · obtain ⟨d1, hd1, rfl⟩ := hqN; obtain ⟨d2, hd2, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newValA p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newValA]
        rw [this] at hp; exact absurd hp (by decide)
      exact h21_a d1 (hsub hd1) d2 (hsub hd2) p (Or.inl hpD) (H.touch_perm ht).2.2.2.1
    · obtain ⟨d1, hd1, rfl⟩ := hqN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newValA p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newValA]
        rw [this] at hp; exact absurd hp (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newValA r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newValA]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12_a d1 (hsub hd1) p (Or.inl hpD) r (Or.inl hrD) (H.touch_symm12 _ _ _ ht)
    · obtain ⟨d1, hd1, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newValA p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newValA]
        rw [this] at hp; exact absurd hp (by decide)
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newValA q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newValA]
        rw [this] at hq; exact absurd hq (by decide)
      exact h12_a d1 (hsub hd1) p (Or.inl hpD) q (Or.inl hqD) (H.touch_perm ht).2.2.2.2.1
    · have hpE : newValA p = st.val p := by simp only [hpN, ↓reduceDIte, newValA]
      have hqE : newValA q = st.val q := by simp only [hqN, ↓reduceDIte, newValA]
      have hrE : newValA r = st.val r := by simp only [hrN, ↓reduceDIte, newValA]
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  let stA : H.State :=
    { dom := D1 ∪ ((D0.image (· * a) : Finset H.G) : Set H.G)
      dom_cnt := hD1.union (Finset.countable_toSet _)
      val := newValA
      one_mem := Or.inl (Or.inl st.one_mem)
      val_one := (hnewA_D1 1 (Or.inl st.one_mem)).trans st.val_one
      val_outside := fun v hv ↦ by
        simp only [mem_union, Finset.mem_coe, Finset.mem_image, not_or] at hv
        have hnot : ¬∃ d ∈ D0, v = d * a := by rintro ⟨d, hd, rfl⟩; exact hv.2 ⟨d, hd, rfl⟩
        simp only [hnot, ↓reduceDIte, st.val_outside v fun h ↦ hv.1 (Or.inl h), Fin.isValue,
            newValA]
      val_reserved := fun v hv ↦ by
        have hnot : ¬∃ d ∈ D0, v = d * a := by rintro ⟨d, hd, rfl⟩; exact hnotR_a d (hsub hd) hv
        simp only [hnot, ↓reduceDIte, st.val_reserved v hv, Fin.isValue, newValA]
      legal := fun v ↦ by
        dsimp only [newValA]
        split_ifs
        · exact st.legal _
        · exact st.legal v
      compat := hcompatA }
  refine ⟨stA, a, ⟨subset_union_left.trans subset_union_left, fun v hv ↦ hnewA_D1 v (Or.inl hv)⟩,
    ha_not, ha_notD0, fun d hd ↦ ⟨hcomm_a d hd, fun hm ↦ hnotD_a d hd (Or.inl hm)⟩,
    fun d hd ↦ ⟨Or.inl (Or.inr hd),
      Or.inr (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨d, hd, rfl⟩)),
      (hvalA_da d hd).trans (hnewA_D1 d (Or.inr hd)).symm⟩, rfl⟩

private theorem step_discont (H : OmegaOneHyperData) (st : H.State) (D : Finset H.G) :
    ∃ (st' : H.State) (a b : H.G), st.Extends st' ∧ a ∉ st.dom ∧ b ∉ st.dom ∧
      a ∈ st'.dom ∧ b ∈ st'.dom ∧
      (∀ d ∈ D, d * a = a * d ∧ d * b = b * d) ∧
      (∀ d ∈ D, d ∈ st'.dom ∧ d * a ∈ st'.dom ∧ d * b ∈ st'.dom ∧
        st'.val (d * a) = st'.val d ∧ st'.val (d * b) = st'.val d) ∧
      (a * b ∈ st'.dom ∧ st'.val (a * b) = {1}) := by
  let D0 : Finset H.G := insert 1 D
  have h1D : 1 ∈ D0 := Finset.mem_insert_self 1 D
  obtain ⟨stA, a, hstA, ha_not, ha_notD0, hcommA, hvalA, _⟩ :=
    H.step_discont_one st D0 D0 Subset.rfl h1D
  obtain ⟨stB0, b, hstAB0, hb_notA, _, hcommB, hvalB, hdomB0⟩ :=
    H.step_discont_one stA D0 (insert a D0) (Finset.subset_insert a D0) h1D
  have hab_notB0 : a * b ∉ stB0.dom := by
    rw [hdomB0]
    rintro ((h | h) | h)
    · exact (hcommB a (Finset.mem_insert_self a D0)).2 h
    · exact (hcommB a (Finset.mem_insert_self a D0)).2 (hvalA _ h).1
    · obtain ⟨d, hd, heq⟩ := Finset.mem_image.mp h
      exact ha_notD0 (mul_right_cancel heq.symm ▸ hd)
  let stB : H.State :=
    { dom := insert (a * b) stB0.dom
      dom_cnt := stB0.dom_cnt.insert _
      val := stB0.val
      one_mem := mem_insert_of_mem _ stB0.one_mem
      val_one := stB0.val_one
      val_outside := fun v hv ↦ stB0.val_outside v fun h ↦ hv (mem_insert_of_mem _ h)
      val_reserved := stB0.val_reserved
      legal := stB0.legal
      compat := stB0.compat }
  have hstB0B : stB0.Extends stB := ⟨fun _ h ↦ mem_insert_of_mem _ h, fun _ _ ↦ rfl⟩
  have hstAB : stA.Extends stB := State.extends_trans hstAB0 hstB0B
  have hst_all : st.Extends stB := State.extends_trans hstA hstAB
  have hab_mem : a * b ∈ stB.dom := mem_insert _ _
  have hab_val : stB.val (a * b) = {1} := stB0.val_outside _ hab_notB0
  refine ⟨stB, a, b, hst_all, ha_not, fun h ↦ hb_notA (hstA.1 h),
    hstAB.1 (by simpa only [one_mul] using (hvalA 1 h1D).2.1),
    hstB0B.1 (by simpa only [one_mul] using (hvalB 1 h1D).2.1),
    fun d hd ↦ ⟨(hcommA d (Finset.mem_insert_of_mem hd)).1,
      (hcommB d (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hd))).1⟩,
    fun d hd ↦ ?_, ⟨hab_mem, hab_val⟩⟩
  have hd0 : d ∈ D0 := Finset.mem_insert_of_mem hd
  obtain ⟨hdA, hdaA, hval_da⟩ := hvalA d hd0
  obtain ⟨hdB, hdbB, hval_db⟩ := hvalB d hd0
  refine ⟨hstAB.1 hdA, hstAB.1 hdaA, hstB0B.1 hdbB, ?_, ?_⟩
  · rw [hstAB.2 _ hdaA, hstAB.2 _ hdA]; exact hval_da
  · rw [hstB0B.2 _ hdbB, hstB0B.2 _ hdB]; exact hval_db

private theorem step_kill (H : OmegaOneHyperData) (st : H.State) (i : H.KillIdx) (T : Finset H.G) :
    ∃ (st' : H.State) (w : H.G) (C : Finset H.G), st.Extends st' ∧ w ∉ st.dom ∧ w ∈ st'.dom ∧
      (∀ t ∈ T, t ∈ st'.dom ∧ t * w ∈ st'.dom ∧ st'.val (t * w) ⊆ st'.val t) ∧
      (∀ v ∈ C, v ∈ st'.dom ∧ st'.val v = {1}) ∧
      (∀ f : H.G ≃ H.G, H.Kills i f → f w ∈ C) := by
  let T0 : Finset H.G := insert 1 T
  let D1 : Set H.G := st.dom ∪ (T0 : Set H.G)
  have hD1 : D1.Countable := st.dom_cnt.union (Finset.countable_toSet _)
  obtain ⟨w, C, hnotD, hnotR, h21, h12, hCnotD, hCinter, hcatch⟩ := H.kill_step i D1 hD1 T0
  have hw_not : w ∉ st.dom := by
    have h := hnotD 1 (Finset.mem_insert_self 1 T)
    rw [one_mul] at h; exact fun hm ↦ h (Or.inl hm)
  let newVal : H.G → Finset (Fin 4) := fun v ↦
    if h : ∃ t ∈ T0, v = t * w then pick1 (st.val h.choose) else st.val v
  have hval_tw : ∀ t ∈ T0, newVal (t * w) = pick1 (st.val t) := by
    intro t ht
    have hex : ∃ t' ∈ T0, t * w = t' * w := ⟨t, ht, rfl⟩
    dsimp only [newVal]
    rw [dite_eq_left_of_eq_true (eq_true hex), mul_right_cancel hex.choose_spec.2.symm]
  have hnew_D1 : ∀ v ∈ D1, newVal v = st.val v := fun v hv ↦ by
    have hnot : ¬∃ t ∈ T0, v = t * w := by rintro ⟨t, ht, rfl⟩; exact hnotD t ht hv
    simp only [hnot, ↓reduceDIte, newVal]
  have hnew_old : ∀ v ∈ st.dom, newVal v = st.val v := fun v hv ↦ hnew_D1 v (Or.inl hv)
  have hval_C : ∀ v ∈ C, newVal v = {1} := by
    intro v hv
    by_cases htw : ∃ t ∈ T0, v = t * w
    · obtain ⟨t, ht, rfl⟩ := htw
      rw [hval_tw t ht, st.val_reserved t (hCinter _ hv t ht rfl)]
      decide
    · simp only [htw, ↓reduceDIte, st.val_outside v fun h ↦ hCnotD v hv (Or.inl h), Fin.isValue,
        newVal]
  have hcompat : H.Compat newVal := by
    intro p q r ht hp hq hr hsep
    by_cases hpN : ∃ t ∈ T0, p = t * w <;>
    by_cases hqN : ∃ t ∈ T0, q = t * w <;>
    by_cases hrN : ∃ t ∈ T0, r = t * w
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hqN; obtain ⟨t3, ht3, rfl⟩ := hrN
      rw [hval_tw t1 ht1] at hp; rw [hval_tw t2 ht2] at hq; rw [hval_tw t3 ht3] at hr
      have h0 := (zero_mem_pick1_iff _).mp hp
      have h2 := (two_mem_pick1_iff _).mp hq
      have h3 := (three_mem_pick1_iff _).mp hr
      rw [H.touch_right w] at ht
      exact st.compat t1 t2 t3 ht (by simp [h0]) (by simp [h2]) (by simp [h3]) (Or.inl (Or.inl h0))
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hqN
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h21 t1 ht1 t2 ht2 r (Or.inl hrD) ht
    · obtain ⟨t1, ht1, rfl⟩ := hpN; obtain ⟨t2, ht2, rfl⟩ := hrN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h21 t1 ht1 t2 ht2 q (Or.inl hqD) (H.touch_symm23 _ _ _ ht)
    · obtain ⟨t1, ht1, rfl⟩ := hpN
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 t1 ht1 q (Or.inl hqD) r (Or.inl hrD) ht
    · obtain ⟨t1, ht1, rfl⟩ := hqN; obtain ⟨t2, ht2, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      exact h21 t1 ht1 t2 ht2 p (Or.inl hpD) (H.touch_perm ht).2.2.2.1
    · obtain ⟨t1, ht1, rfl⟩ := hqN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hrD : r ∈ st.dom := by
        by_contra hnot
        have : newVal r = {1} := by simp only [hrN, ↓reduceDIte, st.val_outside r hnot,
            Fin.isValue, newVal]
        rw [this] at hr; exact absurd hr (by decide)
      exact h12 t1 ht1 p (Or.inl hpD) r (Or.inl hrD) (H.touch_symm12 _ _ _ ht)
    · obtain ⟨t1, ht1, rfl⟩ := hrN
      have hpD : p ∈ st.dom := by
        by_contra hnot
        have : newVal p = {1} := by simp only [hpN, ↓reduceDIte, st.val_outside p hnot,
            Fin.isValue, newVal]
        rw [this] at hp; exact absurd hp (by decide)
      have hqD : q ∈ st.dom := by
        by_contra hnot
        have : newVal q = {1} := by simp only [hqN, ↓reduceDIte, st.val_outside q hnot,
            Fin.isValue, newVal]
        rw [this] at hq; exact absurd hq (by decide)
      exact h12 t1 ht1 p (Or.inl hpD) q (Or.inl hqD) (H.touch_perm ht).2.2.2.2.1
    · have hpE : newVal p = st.val p := by simp only [hpN, ↓reduceDIte, newVal]
      have hqE : newVal q = st.val q := by simp only [hqN, ↓reduceDIte, newVal]
      have hrE : newVal r = st.val r := by simp only [hrN, ↓reduceDIte, newVal]
      rw [hpE] at hp hsep; rw [hqE] at hq hsep; rw [hrE] at hr hsep
      exact st.compat p q r ht hp hq hr hsep
  refine ⟨{
    dom := D1 ∪ ((T0.image (· * w) : Finset H.G) : Set H.G) ∪ (C : Set H.G)
    dom_cnt := (hD1.union (Finset.countable_toSet _)).union (Finset.countable_toSet _)
    val := newVal
    one_mem := Or.inl (Or.inl (Or.inl st.one_mem))
    val_one := (hnew_old 1 st.one_mem).trans st.val_one
    val_outside := fun v hv ↦ by
      simp only [mem_union, Finset.mem_coe, Finset.mem_image, not_or] at hv
      have hnot : ¬∃ t ∈ T0, v = t * w := by rintro ⟨t, ht, rfl⟩; exact hv.1.2 ⟨t, ht, rfl⟩
      simp only [hnot, ↓reduceDIte, st.val_outside v fun h ↦ hv.1.1 (Or.inl h), Fin.isValue, newVal]
    val_reserved := fun v hv ↦ by
      have hnot : ¬∃ t ∈ T0, v = t * w := by rintro ⟨t, ht, rfl⟩; exact hnotR t ht hv
      simp only [hnot, ↓reduceDIte, st.val_reserved v hv, Fin.isValue, newVal]
    legal := fun v ↦ by
      dsimp only [newVal]
      split_ifs
      · exact pick1_legal _
      · exact st.legal v
    compat := hcompat
  }, w, C, ⟨fun v hv ↦ Or.inl (Or.inl (Or.inl hv)), hnew_old⟩, hw_not,
    Or.inl (Or.inr (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨1, Finset.mem_insert_self 1 T,
      one_mul w⟩))),
    fun t ht ↦ ⟨Or.inl (Or.inl (Or.inr (Finset.mem_insert_of_mem ht))),
      Or.inl (Or.inr (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨t, Finset.mem_insert_of_mem ht,
        rfl⟩))), by
      dsimp only
      rw [hval_tw t (Finset.mem_insert_of_mem ht),
        hnew_D1 t (Or.inr (Finset.mem_insert_of_mem ht))]
      exact pick1_subset (st.legal t)⟩,
    fun v hv ↦ ⟨Or.inr hv, hval_C v hv⟩, hcatch⟩

private structure Paint (H : OmegaOneHyperData) where
  c : H.G → Finset (Fin 4)
  legal : ∀ x, Legal (c x)
  val_one : c 1 = {0}
  sep : ∀ x y z : H.G, x ≠ y → x ≠ z → y ≠ z → ¬H.Touch x y z →
    ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} ∧ c (t * z) = {3}
  t2 : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2}
  meet : ∀ x y v : H.G, H.Touch x y v → ∀ T : Finset H.G,
    ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet3 (c (t * x)) (c (t * y)) (c (t * v))
  closeW : ∀ z x : H.G, ∀ _S T : Finset H.G, MatchDominates c z x T → OmegaOne → H.G
  close_inj : ∀ z x S T h, Injective (closeW z x S T h)
  close_S : ∀ z x S T h β, ∀ s ∈ S, c (s * closeW z x S T h β) ⊆ c (s * z)
  close_T : ∀ z x S T h β, ∀ t ∈ T, c (t * closeW z x S T h β) ⊆ c (t * x)
  disA : Finset H.G × OmegaOne → H.G
  disB : Finset H.G × OmegaOne → H.G
  disA_inj : Injective disA
  disB_inj : Injective disB
  dis_comm : ∀ p, ∀ d ∈ p.1, d * disA p = disA p * d ∧ d * disB p = disB p * d
  dis_eq : ∀ p, ∀ d ∈ p.1, c (d * disA p) = c d ∧ c (d * disB p) = c d
  dis_prod : ∀ p, c (disA p * disB p) = {1}
  killW : H.KillIdx → Finset H.G × OmegaOne → H.G
  kill_inj : ∀ i, Injective (killW i)
  kill_sub : ∀ i p, ∀ t ∈ p.1, c (t * killW i p) ⊆ c t
  kill_hit : ∀ i p, ∀ f : H.G ≃ H.G, H.Kills i f → c (f (killW i p)) = {1}

private inductive Task (H : OmegaOneHyperData) where
  | cover (x : H.G)
  | sep (x y z : H.G)
  | t2 (x y : H.G)
  | meet (x y v : H.G) (T : Finset H.G)
  | close (z x : H.G) (S T : Finset H.G)
  | discont (D : Finset H.G)
  | kill (i : H.KillIdx) (T : Finset H.G)

private theorem card_task_prod_w1 (H : OmegaOneHyperData) :
    #(H.Task × OmegaOne) = Cardinal.aleph 1 := by
  have hG : #H.G = Cardinal.aleph 1 := H.card_eq
  have hF : #(Finset H.G) = Cardinal.aleph 1 := card_finset_eq_aleph1 hG
  have h1 : #H.Task ≤ Cardinal.aleph 1 := by
    let emb : H.Task →
        H.G ⊕ (H.G × H.G × H.G) ⊕ (H.G × H.G) ⊕ (H.G × H.G × H.G × Finset H.G) ⊕
        (H.G × H.G × Finset H.G × Finset H.G) ⊕ Finset H.G ⊕ (H.KillIdx × Finset H.G)
      | .cover x => Sum.inl x
      | .sep x y z => Sum.inr (Sum.inl (x, y, z))
      | .t2 x y => Sum.inr (Sum.inr (Sum.inl (x, y)))
      | .meet x y v T => Sum.inr (Sum.inr (Sum.inr (Sum.inl (x, y, v, T))))
      | .close z x S T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl (z, x, S, T)))))
      | .discont D => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inl D)))))
      | .kill i T => Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (Sum.inr (i, T))))))
    have hinj : Injective emb := by
      intro a b hab
      cases a <;> cases b <;> simp only [emb, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq,
        reduceCtorEq] at hab
      · rw [hab]
      · rcases hab with ⟨rfl, rfl, rfl⟩; rfl
      · rcases hab with ⟨rfl, rfl⟩; rfl
      · rcases hab with ⟨rfl, rfl, rfl, rfl⟩; rfl
      · rcases hab with ⟨rfl, rfl, rfl, rfl⟩; rfl
      · rw [hab]
      · rcases hab with ⟨rfl, rfl⟩; rfl
    have hmul : Cardinal.aleph 1 * Cardinal.aleph 1 = Cardinal.aleph 1 :=
      Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
    have hadd : Cardinal.aleph 1 + Cardinal.aleph 1 = Cardinal.aleph 1 :=
      Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
    refine (Cardinal.mk_le_of_injective hinj).trans ?_
    simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id, hG, hF]
    have hK' : #H.KillIdx * Cardinal.aleph 1 ≤ Cardinal.aleph 1 :=
      (mul_le_mul_of_nonneg_right H.card_kill zero_le).trans hmul.le
    rw [hmul, hmul, hmul]
    calc Cardinal.aleph 1 + (Cardinal.aleph 1 + (Cardinal.aleph 1 + (Cardinal.aleph 1 +
            (Cardinal.aleph 1 + (Cardinal.aleph 1 + #H.KillIdx * Cardinal.aleph 1)))))
        ≤ Cardinal.aleph 1 + (Cardinal.aleph 1 + (Cardinal.aleph 1 + (Cardinal.aleph 1 +
            (Cardinal.aleph 1 + (Cardinal.aleph 1 + Cardinal.aleph 1))))) := by gcongr
      _ = Cardinal.aleph 1 := by rw [hadd, hadd, hadd, hadd, hadd, hadd]
  apply le_antisymm
  · rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, w1_mk]
    exact (mul_le_mul_of_nonneg_right h1 zero_le).trans
      (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
  · rw [← w1_mk]
    exact Cardinal.mk_le_of_injective (f := fun β : OmegaOne ↦ (.cover 1, β))
      fun _ _ h ↦ congrArg Prod.snd h

open scoped Classical in
private def paintAdvance (H : OmegaOneHyperData) (st : H.State) (tk : H.Task) :
    { st' : H.State // st.Extends st' } :=
  match tk with
  | .cover x =>
    let ex := H.step_cover st x
    ⟨ex.choose, ex.choose_spec.1⟩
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
  | .discont D =>
    let ex := H.step_discont st D
    ⟨ex.choose, ex.choose_spec.choose_spec.choose_spec.1⟩
  | .kill i T =>
    let ex := H.step_kill st i T
    ⟨ex.choose, ex.choose_spec.choose_spec.choose_spec.1⟩

open scoped Classical in
/-- Union of a monotone chain of states indexed by `{β : OmegaOne // β < α}`. -/
private def supState (H : OmegaOneHyperData) (α : OmegaOne) (f : ∀ β < α, H.State)
    (hmono : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ → (f β₁ h₁).Extends (f β₂ h₂)) :
    H.State where
  dom := insert 1 (⋃ (β : {β : OmegaOne // β < α}), (f β.val β.property).dom)
  dom_cnt := by
    have : Countable {β : OmegaOne // β < α} := (OmegaOne.countable_Iio α).to_subtype
    exact (countable_iUnion fun β : {β : OmegaOne // β < α} ↦
      (f β.val β.property).dom_cnt).insert 1
  val x :=
    if h : ∃ β : {β : OmegaOne // β < α}, x ∈ (f β.val β.property).dom then
      (f h.choose.val h.choose.property).val x
    else if x = 1 then {0} else {1}
  one_mem := mem_insert 1 _
  val_one := by
    split_ifs with h
    · exact (f h.choose.val h.choose.property).val_one
    · rfl
    · exact absurd rfl ‹_›
  val_outside x hx := by
    have h1 : x ≠ 1 := fun h ↦ hx (Or.inl h)
    have hnot : ¬∃ β : {β : OmegaOne // β < α}, x ∈ (f β.val β.property).dom := by
      rintro ⟨β, hβ⟩; exact hx (Or.inr (mem_iUnion.mpr ⟨β, hβ⟩))
    simp only [hnot, ↓reduceDIte, h1, ↓reduceIte, Fin.isValue]
  val_reserved x hx := by
    split_ifs with h h1
    · exact (f h.choose.val h.choose.property).val_reserved x hx
    · exact (H.one_not_mem_reserved (h1 ▸ hx)).elim
    · rfl
  legal x := by
    split_ifs with h
    · exact (f h.choose.val h.choose.property).legal x
    · exact legal_sing0
    · exact legal_sing1
  compat := by
    let v : H.G → Finset (Fin 4) := fun x ↦
      if h : ∃ β : {β : OmegaOne // β < α}, x ∈ (f β.val β.property).dom then
        (f h.choose.val h.choose.property).val x
      else if x = 1 then {0} else {1}
    have hv_eq : ∀ (β : OmegaOne) (hβ : β < α) (x : H.G),
        x ∈ (f β hβ).dom → v x = (f β hβ).val x := by
      intro β hβ x hx
      have hex : ∃ γ : {γ : OmegaOne // γ < α}, x ∈ (f γ.val γ.property).dom := ⟨⟨β, hβ⟩, hx⟩
      dsimp only [v]
      rw [dite_eq_left_of_eq_true (eq_true hex)]
      let γ := hex.choose
      rcases le_total γ.val β with hle | hle
      · exact ((hmono γ.val γ.property β hβ hle).2 x hex.choose_spec).symm
      · exact (hmono β hβ γ.val γ.property hle).2 x hx
    intro p q r ht hp hq hr hsep
    change (0 : Fin 4) ∈ v p at hp
    change (2 : Fin 4) ∈ v q at hq
    change (3 : Fin 4) ∈ v r at hr
    change isSepSing (v p) ∨ isSepSing (v q) ∨ isSepSing (v r) at hsep
    have hmem : ∀ u, (0 : Fin 4) ∈ v u ∨ (2 : Fin 4) ∈ v u ∨ (3 : Fin 4) ∈ v u →
        (∃ β : {β : OmegaOne // β < α}, u ∈ (f β.val β.property).dom) ∨ u = 1 := by
      intro u hu
      by_contra hnot
      obtain ⟨hnot1, hnot2⟩ := not_or.mp hnot
      have hvu : v u = {1} := by
        dsimp only [v]
        rw [dite_eq_right_of_eq_false (eq_false hnot1), ite_eq_right_iff.mpr fun h ↦ (hnot2 h).elim]
      rw [hvu] at hu
      rcases hu with h | h | h <;> exact absurd h (by decide)
    by_cases hα : ∃ β : OmegaOne, β < α
    · obtain ⟨β0, hβ0⟩ := hα
      have hget : ∀ u, (0 : Fin 4) ∈ v u ∨ (2 : Fin 4) ∈ v u ∨ (3 : Fin 4) ∈ v u →
          ∃ β : {β : OmegaOne // β < α}, u ∈ (f β.val β.property).dom := by
        intro u hu
        rcases hmem u hu with h | rfl
        · exact h
        · exact ⟨⟨β0, hβ0⟩, (f β0 hβ0).one_mem⟩
      obtain ⟨⟨βp, hβp⟩, hpm⟩ := hget p (Or.inl hp)
      obtain ⟨⟨βq, hβq⟩, hqm⟩ := hget q (Or.inr (Or.inl hq))
      obtain ⟨⟨βr, hβr⟩, hrm⟩ := hget r (Or.inr (Or.inr hr))
      let βm := max βp (max βq βr)
      have hβm : βm < α := max_lt hβp (max_lt hβq hβr)
      have hp' := (hmono βp hβp βm hβm (le_max_left _ _)).1 hpm
      have hq' := (hmono βq hβq βm hβm ((le_max_left _ _).trans (le_max_right _ _))).1 hqm
      have hr' := (hmono βr hβr βm hβm ((le_max_right _ _).trans (le_max_right _ _))).1 hrm
      rw [hv_eq βm hβm p hp'] at hp hsep
      rw [hv_eq βm hβm q hq'] at hq hsep
      rw [hv_eq βm hβm r hr'] at hr hsep
      exact (f βm hβm).compat p q r ht hp hq hr hsep
    · push Not at hα
      have hq1 : q = 1 := by
        rcases hmem q (Or.inr (Or.inl hq)) with ⟨⟨β, hβ⟩, _⟩ | h
        · exact (not_le_of_gt hβ (hα β)).elim
        · exact h
      have hv1 : v 1 = {0} := by
        dsimp only [v]
        split_ifs with h
        · exact (f h.choose.val h.choose.property).val_one
        · rfl
        · exact absurd rfl ‹_›
      rw [hq1, hv1] at hq
      exact absurd hq (by decide)

private theorem supState_extends (H : OmegaOneHyperData) (α : OmegaOne) (f : ∀ β < α, H.State)
    (hmono : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ → (f β₁ h₁).Extends (f β₂ h₂))
    (β : OmegaOne) (hβ : β < α) :
    (f β hβ).Extends (H.supState α f hmono) := by
  classical
  refine ⟨fun x hx ↦ Or.inr (mem_iUnion.mpr ⟨⟨β, hβ⟩, hx⟩), fun x hx ↦ ?_⟩
  have hex : ∃ γ : {γ : OmegaOne // γ < α}, x ∈ (f γ.val γ.property).dom := ⟨⟨β, hβ⟩, hx⟩
  change (if h : _ then _ else _) = (f β hβ).val x
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  let γ := hex.choose
  rcases le_total γ.val β with hle | hle
  · exact ((hmono γ.val γ.property β hβ hle).2 x hex.choose_spec).symm
  · exact (hmono β hβ γ.val γ.property hle).2 x hx

private theorem card_w1_Ioi (B : OmegaOne) : #(Set.Ioi B) = Cardinal.aleph 1 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans w1_mk.le
  · by_contra hlt
    have hlt' : #(Set.Ioi B) < Cardinal.aleph 1 := lt_of_not_ge hlt
    have hic : #(Set.Iic B) < Cardinal.aleph 1 :=
      (Cardinal.mk_le_aleph0_iff.mpr (OmegaOne.countable_Iic B)).trans_lt
        Cardinal.aleph0_lt_aleph_one
    have hsum : #(Set.Iic B) + #(Set.Ioi B) < Cardinal.aleph 1 :=
      Cardinal.add_lt_of_lt (Cardinal.aleph0_le_aleph 1) hic hlt'
    have huniv : #OmegaOne ≤ #(Set.Iic B) + #(Set.Ioi B) := by
      have hsum_eq : #(Set.Iic B ⊕ Set.Ioi B) = #(Set.Iic B) + #(Set.Ioi B) := by
        simp only [mk_sum, lift_eq_id, id_eq, add_mk_eq_max']
      rw [← hsum_eq]
      refine Cardinal.mk_le_of_injective (f := fun a : OmegaOne ↦
        if h : a ≤ B then Sum.inl ⟨a, h⟩ else Sum.inr ⟨a, lt_of_not_ge h⟩) ?_
      intro a b hab
      by_cases ha : a ≤ B <;> by_cases hb : b ≤ B <;>
        simp only [ha, hb, dite_true, dite_false] at hab
      · exact congrArg Subtype.val (Sum.inl.inj hab)
      · exact (Sum.inl_ne_inr hab).elim
      · exact (Sum.inr_ne_inl hab).elim
      · exact congrArg Subtype.val (Sum.inr.inj hab)
    rw [w1_mk] at huniv
    exact hsum.not_ge huniv

private theorem exists_paint_chain (H : OmegaOneHyperData) (sched : OmegaOne ≃ H.Task × OmegaOne) :
    ∃ (seq pre : OmegaOne → H.State),
      (∀ {α β : OmegaOne}, α ≤ β → (seq α).Extends (seq β)) ∧
      (∀ α : OmegaOne, seq α = (H.paintAdvance (pre α) (sched α).1).val) ∧
      (∀ {β α : OmegaOne}, β < α → (seq β).Extends (pre α)) := by
  classical
  let rawStep (α : OmegaOne) (f : ∀ β < α, H.State) : H.State :=
    if h : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ → (f β₁ h₁).Extends (f β₂ h₂) then
      (H.paintAdvance (H.supState α f h) (sched α).1).val
    else H.initState
  let seq : OmegaOne → H.State := WellFoundedLT.fix rawStep
  have hmono_all : ∀ α : OmegaOne, ∀ β ≤ α, (seq β).Extends (seq α) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hprev : ∀ β₁ (_ : β₁ < α) β₂ (_ : β₂ < α), β₁ ≤ β₂ → (seq β₁).Extends (seq β₂) :=
        fun β₁ _ β₂ h₂ hle ↦ ih β₂ h₂ β₁ hle
      have hseq_eq : seq α = (H.paintAdvance (H.supState α (fun β _ ↦ seq β) hprev)
          (sched α).1).val := by
        rw [show seq α = rawStep α (fun β _ ↦ seq β) from WellFoundedLT.fix_eq _ α]
        dsimp only [rawStep]; split_ifs; rfl
      intro β hβα
      rcases eq_or_lt_of_le hβα with rfl | hlt
      · exact (seq β).extends_refl
      · rw [hseq_eq]
        exact State.extends_trans (H.supState_extends α (fun γ _ ↦ seq γ) hprev β hlt)
          (H.paintAdvance (H.supState α (fun γ _ ↦ seq γ) hprev) (sched α).1).property
  have hmono : ∀ {α β : OmegaOne}, α ≤ β → (seq α).Extends (seq β) := fun h ↦ hmono_all _ _ h
  let pre (α : OmegaOne) : H.State :=
    H.supState α (fun β _ ↦ seq β) fun _ _ _ _ h ↦ hmono h
  refine ⟨seq, pre, hmono, fun α ↦ ?_, fun h ↦
    H.supState_extends _ (fun γ _ ↦ seq γ) (fun _ _ _ _ hle ↦ hmono hle) _ h⟩
  rw [show seq α = rawStep α (fun β _ ↦ seq β) from WellFoundedLT.fix_eq _ α]
  dsimp only [rawStep, pre]
  have hpre : ∀ β₁ (_ : β₁ < α) β₂ (_ : β₂ < α), β₁ ≤ β₂ → (seq β₁).Extends (seq β₂) :=
    fun _ _ _ _ h ↦ hmono h
  rw [dite_eq_left_of_eq_true (eq_true hpre)]

private theorem exists_paint (H : OmegaOneHyperData) : Nonempty (H.Paint) := by
  classical
  obtain ⟨sched⟩ := Cardinal.eq.mp (w1_mk.trans (H.card_task_prod_w1).symm)
  obtain ⟨seq, pre, hmono, hseq_adv, hpre_lt⟩ := H.exists_paint_chain sched
  have hcover : ∀ x : H.G, ∃ α : OmegaOne, x ∈ (seq α).dom := fun x ↦ by
    let α := sched.symm (.cover x, ⊥)
    have hs : (sched α).1 = .cover x := by simp only [Equiv.apply_symm_apply, α]
    refine ⟨α, ?_⟩
    rw [hseq_adv α, hs]
    exact (H.step_cover (pre α) x).choose_spec.2
  let c : H.G → Finset (Fin 4) := fun x ↦ (seq (hcover x).choose).val x
  have hc_eq : ∀ {α : OmegaOne} {x : H.G}, x ∈ (seq α).dom → c x = (seq α).val x := by
    intro α x hx
    rcases le_total (hcover x).choose α with hle | hle
    · exact ((hmono hle).2 x (hcover x).choose_spec).symm
    · exact (hmono hle).2 x hx
  have hlegal : ∀ x : H.G, Legal (c x) := fun x ↦ (seq (hcover x).choose).legal x
  have hval_one : c 1 = {0} := (hc_eq (seq ⊥).one_mem).trans (seq ⊥).val_one
  have hc_st : ∀ (α : OmegaOne) {st : H.State}, seq α = st → ∀ x ∈ st.dom, c x = st.val x := by
    rintro α st rfl x hx; exact hc_eq hx
  have hsep : ∀ x y z : H.G, x ≠ y → x ≠ z → y ≠ z → ¬H.Touch x y z →
      ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} ∧ c (t * z) = {3} := by
    intro x y z hxy hxz hyz hno
    let α := sched.symm (.sep x y z, ⊥)
    have hs : (sched α).1 = .sep x y z := by simp only [Equiv.apply_symm_apply, α]
    have hcond : x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ ¬H.Touch x y z := ⟨hxy, hxz, hyz, hno⟩
    let ex := H.step_sep (pre α) hxy hxz hyz hno
    have heq : seq α = ex.choose := by
      rw [hseq_adv α, hs]; dsimp only [paintAdvance]; split_ifs; rfl
    obtain ⟨hx, hy, hz, h0, h2, h3⟩ := ex.choose_spec.choose_spec.2
    exact ⟨ex.choose_spec.choose, (hc_st α heq _ hx).trans h0,
      (hc_st α heq _ hy).trans h2, (hc_st α heq _ hz).trans h3⟩
  have ht2 : ∀ x y : H.G, x ≠ y → ∃ t : H.G, c (t * x) = {0} ∧ c (t * y) = {2} := by
    intro x y hxy
    let α := sched.symm (.t2 x y, ⊥)
    have hs : (sched α).1 = .t2 x y := by simp only [Equiv.apply_symm_apply, α]
    let ex := H.step_t2 (pre α) hxy
    have heq : seq α = ex.choose := by
      rw [hseq_adv α, hs]; dsimp only [paintAdvance]; split_ifs; rfl
    obtain ⟨hx, hy, h0, h2⟩ := ex.choose_spec.choose_spec.2
    exact ⟨ex.choose_spec.choose, (hc_st α heq _ hx).trans h0, (hc_st α heq _ hy).trans h2⟩
  have hmeet : ∀ x y v : H.G, H.Touch x y v → ∀ T : Finset H.G,
      ∃ z : H.G, ∀ t ∈ T, c (t * z) = meet3 (c (t * x)) (c (t * y)) (c (t * v)) := by
    intro x y v ht T
    let α := sched.symm (.meet x y v T, ⊥)
    have hs : (sched α).1 = .meet x y v T := by simp only [Equiv.apply_symm_apply, α]
    let ex := H.step_meet (pre α) ht T
    have heq : seq α = ex.choose := by
      rw [hseq_adv α, hs]; dsimp only [paintAdvance]; split_ifs; rfl
    obtain ⟨hdoms, hvals⟩ := ex.choose_spec.choose_spec.2
    refine ⟨ex.choose_spec.choose, fun t htT ↦ ?_⟩
    obtain ⟨hx, hy, hv, hz⟩ := hdoms t htT
    rw [hc_st α heq _ hz, hc_st α heq _ hx, hc_st α heq _ hy, hc_st α heq _ hv]
    exact hvals t htT
  -- Closing witnesses: for each `(z, x, S, T, hmatch)`, pick `Ω₁` distinct `w`'s above the
  -- stage `M` where `T * z ∪ T * x` is already covered!
  have hclose_ex : ∀ (z x : H.G) (S T : Finset H.G) (_ : MatchDominates c z x T),
      ∃ f : OmegaOne → H.G, Injective f ∧
        (∀ β, ∀ s ∈ S, c (s * f β) ⊆ c (s * z)) ∧
        (∀ β, ∀ t ∈ T, c (t * f β) ⊆ c (t * x)) := by
    intro z x S T hmatch
    let F : Finset H.G := T.image (· * z) ∪ T.image (· * x)
    obtain ⟨M, hM⟩ := w1_strict_bound (s := (fun u : F ↦ (hcover u.val).choose) '' univ)
      ((to_countable _).image _)
    -- Map `β : OmegaOne` strictly into `{α | M < α ∧ (sched α).1 = .close z x S T}`!
    let idx (β : OmegaOne) : OmegaOne := sched.symm (.close z x S T, β)
    have hidx_inj : Injective idx := fun a b h ↦ congrArg Prod.snd (sched.symm.injective h)
    -- Only countably many `β` have `idx β ≤ M`, so shift `β` past those!
    let bad : Set OmegaOne := idx ⁻¹' Iic M
    have hbad_cnt : bad.Countable := (OmegaOne.countable_Iic M).preimage hidx_inj
    obtain ⟨B, hB⟩ := w1_strict_bound hbad_cnt
    -- Construct an injection `shift : OmegaOne → OmegaOne` into `Ioi B` (e.g. `max B` doesn't
    -- work, instead `toOrd B + toOrd β + 1`, or even simpler: `Ioi B` has card `ℵ₁`!)
    obtain ⟨eIoi⟩ := Cardinal.eq.mp (w1_mk.trans (card_w1_Ioi B).symm)
    let stage (β : OmegaOne) : OmegaOne := idx (eIoi β).val
    have hstage_inj : Injective stage := hidx_inj.comp (Subtype.val_injective.comp eIoi.injective)
    have hstage_gt : ∀ β : OmegaOne, M < stage β := fun β ↦ by
      by_contra hle
      exact lt_asymm (eIoi β).property (hB _ (not_lt.mp hle))
    have hmatch_pre : ∀ β : OmegaOne, MatchDominates (pre (stage β)).val z x T := by
      intro β u hu
      have huz_lt : (hcover (u * z)).choose < stage β :=
        (hM _ ⟨⟨u * z, Finset.mem_union_left _ (Finset.mem_image.mpr ⟨u, hu, rfl⟩)⟩,
          mem_univ _, rfl⟩).trans (hstage_gt β)
      have hux_lt : (hcover (u * x)).choose < stage β :=
        (hM _ ⟨⟨u * x, Finset.mem_union_right _ (Finset.mem_image.mpr ⟨u, hu, rfl⟩)⟩,
          mem_univ _, rfl⟩).trans (hstage_gt β)
      rw [(hpre_lt huz_lt).2 (u * z) (hcover (u * z)).choose_spec,
        (hpre_lt hux_lt).2 (u * x) (hcover (u * x)).choose_spec]
      exact hmatch u hu
    let ex (β : OmegaOne) := H.step_close (pre (stage β)) z x S T (hmatch_pre β)
    let wFun (β : OmegaOne) : H.G := (ex β).choose_spec.choose
    have hseq_w : ∀ β, seq (stage β) = (ex β).choose := fun β ↦ by
      rw [hseq_adv (stage β), show (sched (stage β)).1 = .close z x S T by simp [stage, idx]]
      dsimp only [paintAdvance]
      rw [dite_eq_left_of_eq_true (eq_true (hmatch_pre β))]
    refine ⟨wFun, fun β₁ β₂ heq ↦ ?_, fun β s hs ↦ ?_, fun β t ht ↦ ?_⟩
    · by_contra hne
      rcases lt_or_gt_of_ne (fun h ↦ hne (hstage_inj h)) with hlt | hlt
      · have hmem : wFun β₁ ∈ (pre (stage β₂)).dom :=
          (hpre_lt hlt).1 (by rw [hseq_w β₁]; exact (ex β₁).choose_spec.choose_spec.2.2.1)
        exact (ex β₂).choose_spec.choose_spec.2.1 (by change wFun β₂ ∈ _; rwa [← heq])
      · have hmem : wFun β₂ ∈ (pre (stage β₁)).dom :=
          (hpre_lt hlt).1 (by rw [hseq_w β₂]; exact (ex β₂).choose_spec.choose_spec.2.2.1)
        exact (ex β₁).choose_spec.choose_spec.2.1 (by change wFun β₁ ∈ _; rwa [heq])
    · have hsw := (ex β).choose_spec.choose_spec.2.2.2.1 s (Finset.mem_union_left _ hs)
      obtain ⟨hsz, hsub⟩ := (ex β).choose_spec.choose_spec.2.2.2.2.1 s hs
      rw [hc_st (stage β) (hseq_w β) _ hsw, hc_st (stage β) (hseq_w β) _ hsz]; exact hsub
    · have htw := (ex β).choose_spec.choose_spec.2.2.2.1 t (Finset.mem_union_right _ ht)
      obtain ⟨htx, hsub⟩ := (ex β).choose_spec.choose_spec.2.2.2.2.2 t ht
      rw [hc_st (stage β) (hseq_w β) _ htw, hc_st (stage β) (hseq_w β) _ htx]; exact hsub
  choose closeW hclose_inj hclose_S hclose_T using hclose_ex
  let disStage (p : Finset H.G × OmegaOne) : OmegaOne := sched.symm (.discont p.1, p.2)
  have hdisStage_inj : Injective disStage := fun p q h ↦ by
    have := sched.symm.injective h
    simp only [Prod.mk.injEq, Task.discont.injEq] at this
    exact Prod.ext this.1 this.2
  let disEx (p : Finset H.G × OmegaOne) := H.step_discont (pre (disStage p)) p.1
  let disA (p : Finset H.G × OmegaOne) : H.G := (disEx p).choose_spec.choose
  let disB (p : Finset H.G × OmegaOne) : H.G := (disEx p).choose_spec.choose_spec.choose
  have hdis_seq : ∀ p, seq (disStage p) = (disEx p).choose := fun p ↦ by
    rw [hseq_adv (disStage p), show (sched (disStage p)).1 = .discont p.1 by simp [disStage]]; rfl
  have hdisA_inj : Injective disA := fun p q heq ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne (fun h ↦ hne (hdisStage_inj h)) with hlt | hlt
    · have hmem : disA p ∈ (pre (disStage q)).dom :=
        (hpre_lt hlt).1 (by
          rw [hdis_seq p]; exact (disEx p).choose_spec.choose_spec.choose_spec.2.2.2.1)
      exact (disEx q).choose_spec.choose_spec.choose_spec.2.1 (by change disA q ∈ _; rwa [← heq])
    · have hmem : disA q ∈ (pre (disStage p)).dom :=
        (hpre_lt hlt).1 (by
          rw [hdis_seq q]; exact (disEx q).choose_spec.choose_spec.choose_spec.2.2.2.1)
      exact (disEx p).choose_spec.choose_spec.choose_spec.2.1 (by change disA p ∈ _; rwa [heq])
  have hdisB_inj : Injective disB := fun p q heq ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne (fun h ↦ hne (hdisStage_inj h)) with hlt | hlt
    · have hmem : disB p ∈ (pre (disStage q)).dom :=
        (hpre_lt hlt).1 (by
          rw [hdis_seq p]; exact (disEx p).choose_spec.choose_spec.choose_spec.2.2.2.2.1)
      exact (disEx q).choose_spec.choose_spec.choose_spec.2.2.1 (by change disB q ∈ _; rwa [← heq])
    · have hmem : disB q ∈ (pre (disStage p)).dom :=
        (hpre_lt hlt).1 (by
          rw [hdis_seq q]; exact (disEx q).choose_spec.choose_spec.choose_spec.2.2.2.2.1)
      exact (disEx p).choose_spec.choose_spec.choose_spec.2.2.1 (by change disB p ∈ _; rwa [heq])
  have hdis_comm : ∀ p, ∀ d ∈ p.1, d * disA p = disA p * d ∧ d * disB p = disB p * d := fun p ↦
    (disEx p).choose_spec.choose_spec.choose_spec.2.2.2.2.2.1
  have hdis_eq : ∀ p, ∀ d ∈ p.1, c (d * disA p) = c d ∧ c (d * disB p) = c d := fun p d hd ↦ by
    obtain ⟨hd0, hda, hdb, heqa, heqb⟩ :=
      (disEx p).choose_spec.choose_spec.choose_spec.2.2.2.2.2.2.1 d hd
    rw [hc_st (disStage p) (hdis_seq p) _ hda, hc_st (disStage p) (hdis_seq p) _ hdb,
      hc_st (disStage p) (hdis_seq p) _ hd0]
    exact ⟨heqa, heqb⟩
  have hdis_prod : ∀ p, c (disA p * disB p) = {1} := fun p ↦ by
    obtain ⟨hab_dom, hab_val⟩ := (disEx p).choose_spec.choose_spec.choose_spec.2.2.2.2.2.2.2
    exact (hc_st (disStage p) (hdis_seq p) _ hab_dom).trans hab_val
  let killStage (i : H.KillIdx) (p : Finset H.G × OmegaOne) : OmegaOne :=
    sched.symm (.kill i p.1, p.2)
  have hkillStage_inj : ∀ i, Injective (killStage i) := fun i p q h ↦ by
    have := sched.symm.injective h
    simp only [Prod.mk.injEq, Task.kill.injEq] at this
    exact Prod.ext this.1.2 this.2
  let killEx (i : H.KillIdx) (p : Finset H.G × OmegaOne) := H.step_kill (pre (killStage i p)) i p.1
  let killW (i : H.KillIdx) (p : Finset H.G × OmegaOne) : H.G := (killEx i p).choose_spec.choose
  have hkill_seq : ∀ i p, seq (killStage i p) = (killEx i p).choose := fun i p ↦ by
    rw [hseq_adv (killStage i p),
      show (sched (killStage i p)).1 = .kill i p.1 by simp [killStage]]; rfl
  have hkill_inj : ∀ i, Injective (killW i) := fun i p q heq ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne (fun h ↦ hne (hkillStage_inj i h)) with hlt | hlt
    · have hmem : killW i p ∈ (pre (killStage i q)).dom :=
        (hpre_lt hlt).1 (by
          rw [hkill_seq i p]; exact (killEx i p).choose_spec.choose_spec.choose_spec.2.2.1)
      exact (killEx i q).choose_spec.choose_spec.choose_spec.2.1
        (by change killW i q ∈ _; rwa [← heq])
    · have hmem : killW i q ∈ (pre (killStage i p)).dom :=
        (hpre_lt hlt).1 (by
          rw [hkill_seq i q]; exact (killEx i q).choose_spec.choose_spec.choose_spec.2.2.1)
      exact (killEx i p).choose_spec.choose_spec.choose_spec.2.1
        (by change killW i p ∈ _; rwa [heq])
  have hkill_sub : ∀ i p, ∀ t ∈ p.1, c (t * killW i p) ⊆ c t := fun i p t ht ↦ by
    obtain ⟨htd, htwd, hsub⟩ := (killEx i p).choose_spec.choose_spec.choose_spec.2.2.2.1 t ht
    rw [hc_st (killStage i p) (hkill_seq i p) _ htwd, hc_st (killStage i p) (hkill_seq i p) _ htd]
    exact hsub
  have hkill_hit : ∀ i p, ∀ f : H.G ≃ H.G, H.Kills i f → c (f (killW i p)) = {1} :=
    fun i p f hf ↦ by
      obtain ⟨hC, hcatch⟩ := (killEx i p).choose_spec.choose_spec.choose_spec.2.2.2.2
      obtain ⟨hcd, hcval⟩ := hC _ (hcatch f hf)
      exact (hc_st (killStage i p) (hkill_seq i p) _ hcd).trans hcval
  exact ⟨⟨c, hlegal, hval_one, hsep, ht2, hmeet, closeW, hclose_inj, hclose_S, hclose_T,
    disA, disB, hdisA_inj, hdisB_inj, hdis_comm, hdis_eq, hdis_prod, killW, hkill_inj,
    hkill_sub, hkill_hit⟩⟩

/-- Co-countable tail filter on `Finset H.G × OmegaOne`. -/
private def tailFilter (H : OmegaOneHyperData) : Filter (Finset H.G × OmegaOne) where
  sets := {A | ∃ (T : Finset H.G) (E : Set (Finset H.G × OmegaOne)), E.Countable ∧
    {p | T ⊆ p.1 ∧ p ∉ E} ⊆ A}
  univ_sets := ⟨∅, ∅, countable_empty, subset_univ _⟩
  sets_of_superset := by
    rintro A B ⟨T, E, hE, hsub⟩ hAB
    exact ⟨T, E, hE, hsub.trans hAB⟩
  inter_sets := by
    rintro A B ⟨T₁, E₁, hE₁, h₁⟩ ⟨T₂, E₂, hE₂, h₂⟩
    exact ⟨T₁ ∪ T₂, E₁ ∪ E₂, hE₁.union hE₂, fun p hp ↦
      ⟨h₁ ⟨Finset.subset_union_left.trans hp.1, fun h ↦ hp.2 (Or.inl h)⟩,
       h₂ ⟨Finset.subset_union_right.trans hp.1, fun h ↦ hp.2 (Or.inr h)⟩⟩⟩

private theorem tailFilter_neBot (H : OmegaOneHyperData) : (H.tailFilter).NeBot := by
  rw [Filter.neBot_iff]
  intro hbot
  have hem : (∅ : Set (Finset H.G × OmegaOne)) ∈ H.tailFilter := hbot ▸ Filter.mem_bot
  obtain ⟨T, E, hE, hsub⟩ := hem
  have hpre : ((fun β : OmegaOne ↦ (T, β)) ⁻¹' E).Countable :=
    hE.preimage fun _ _ h ↦ congrArg Prod.snd h
  have hex : ∃ β : OmegaOne, (T, β) ∉ E := by
    by_contra h
    push Not at h
    exact not_countable_univ (hpre.mono fun β _ ↦ h β)
  obtain ⟨β, hβ⟩ := hex
  exact hsub ⟨Finset.Subset.rfl, hβ⟩

namespace Paint

variable {H : OmegaOneHyperData} (P : H.Paint)

private def basic (x : H.G) (T : Finset H.G) : Set H.G :=
  {y | ∀ t ∈ T, P.c (t * y) ⊆ P.c (t * x)}

/-- The cocountable refinement `τ_cc` of the contact topology on `H.G`. -/
@[instance_reducible] private def ccTop : TopologicalSpace H.G where
  IsOpen U := ∀ x ∈ U, ∃ T : Finset H.G, ∃ C : Set H.G, C.Countable ∧ P.basic x T \ C ⊆ U
  isOpen_univ x _ := ⟨∅, ∅, countable_empty, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨T₁, C₁, hC₁, h₁⟩ := hU x hx.1
    obtain ⟨T₂, C₂, hC₂, h₂⟩ := hV x hx.2
    refine ⟨T₁ ∪ T₂, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ⟨?_, ?_⟩⟩
    · exact h₁ ⟨fun t ht ↦ hy.1 t (Finset.mem_union_left _ ht), fun h ↦ hy.2 (Or.inl h)⟩
    · exact h₂ ⟨fun t ht ↦ hy.1 t (Finset.mem_union_right _ ht), fun h ↦ hy.2 (Or.inr h)⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨T, C, hC, hsub⟩ := hs U hU x hxU
    exact ⟨T, C, hC, hsub.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_test (t : H.G) (S : Finset (Fin 4)) :
    @IsOpen _ P.ccTop {x : H.G | P.c (t * x) ⊆ S} :=
  fun _ hx ↦ ⟨{t}, ∅, countable_empty, fun _ hy ↦
    (hy.1 t (Finset.mem_singleton_self t)).trans hx⟩

private theorem isOpen_zeroTest : @IsOpen _ P.ccTop {x : H.G | P.c x ⊆ {0}} := by
  simpa only [one_mul] using P.isOpen_test 1 {0}

private theorem cc_t2 : @T2Space H.G P.ccTop := by
  let _ := P.ccTop
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨t, hx, hy⟩ := P.t2 x y hxy
  refine ⟨{w | P.c (t * w) ⊆ {0}}, {w | P.c (t * w) ⊆ {2}}, P.isOpen_test t {0},
    P.isOpen_test t {2}, by simp [hx], by simp [hy], Set.disjoint_left.mpr fun z hz0 hz2 ↦ ?_⟩
  obtain ⟨i, hi⟩ := (P.legal (t * z)).1
  have h0 : i = 0 := Finset.mem_singleton.mp (hz0 hi)
  have h2 : i = 2 := Finset.mem_singleton.mp (hz2 hi)
  exact absurd (h0.symm.trans h2) (by decide)

private theorem cc_mulLeft_cont (g : H.G) :
    @Continuous H.G H.G P.ccTop P.ccTop (fun x ↦ g * x) := by
  let _ := P.ccTop
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨T, C, hC, hsub⟩ := hU (g * x) hx
  refine ⟨T.image (· * g), (fun y ↦ g⁻¹ * y) '' C, hC.image _, fun y hy ↦ ?_⟩
  apply hsub
  refine ⟨fun t ht ↦ ?_, fun hmem ↦ hy.2 ⟨g * y, hmem, inv_mul_cancel_left g y⟩⟩
  have hty := hy.1 (t * g) (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
  simpa only [mul_assoc] using hty

private def mulLeftHomeo (g : H.G) : @Homeomorph H.G H.G P.ccTop P.ccTop := by
  let _ := P.ccTop
  exact
    { toFun := fun x ↦ g * x
      invFun := fun x ↦ g⁻¹ * x
      left_inv := fun x ↦ inv_mul_cancel_left g x
      right_inv := fun x ↦ mul_inv_cancel_left g x
      continuous_toFun := P.cc_mulLeft_cont g
      continuous_invFun := P.cc_mulLeft_cont g⁻¹ }

private theorem mem_of_mem_closure_sing (t : H.G) (i : Fin 4) {z : H.G}
    (hz : z ∈ @closure _ P.ccTop {w : H.G | P.c (t * w) ⊆ {i}}) : i ∈ P.c (t * z) := by
  let _ := P.ccTop
  by_contra hnot
  have hsub : P.c (t * z) ⊆ {i}ᶜ := fun j hj ↦ Finset.mem_compl.mpr fun hj' ↦
    hnot (Finset.mem_singleton.mp hj' ▸ hj)
  obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz _ (P.isOpen_test t ({i}ᶜ)) hsub
  obtain ⟨j, hj⟩ := (P.legal (t * w)).1
  exact (Finset.mem_compl.mp (hw1 hj)) (hw2 hj)

private theorem cc_touch3_iff {x y v : H.G} (hxy : x ≠ y) (hxv : x ≠ v) (hyv : y ≠ v) :
    H.Touch x y v ↔ ∀ U V W : Set H.G,
      @IsOpen _ P.ccTop U → @IsOpen _ P.ccTop V → @IsOpen _ P.ccTop W →
      x ∈ U → y ∈ V → v ∈ W →
      (@closure _ P.ccTop U ∩ @closure _ P.ccTop V ∩ @closure _ P.ccTop W).Nonempty := by
  let _ := P.ccTop
  constructor
  · intro ht U V W hU hV hW hx hy hv
    obtain ⟨T₁, C₁, hC₁, hT₁⟩ := hU x hx
    obtain ⟨T₂, C₂, hC₂, hT₂⟩ := hV y hy
    obtain ⟨T₃, C₃, hC₃, hT₃⟩ := hW v hv
    let T : Finset H.G := T₁ ∪ T₂ ∪ T₃
    obtain ⟨z, hz⟩ := P.meet x y v ht T
    have hcl : ∀ (p : H.G) (A C₀ : Set H.G), C₀.Countable →
        P.basic p T \ C₀ ⊆ A → MatchDominates P.c z p T → z ∈ closure A := by
      intro p A C₀ hC₀ hA hmd
      rw [mem_closure_iff]
      intro O hO hzO
      obtain ⟨S, C', hC', hS⟩ := hO z hzO
      let f := P.closeW z p S T hmd
      have hpre : (f ⁻¹' (C' ∪ C₀)).Countable := (hC'.union hC₀).preimage (P.close_inj z p S T hmd)
      have hex : ∃ β : OmegaOne, f β ∉ C' ∪ C₀ := by
        by_contra h
        push Not at h
        exact not_countable_univ (hpre.mono fun β _ ↦ h β)
      obtain ⟨β, hβ⟩ := hex
      exact ⟨f β, hS ⟨P.close_S z p S T hmd β, fun h ↦ hβ (Or.inl h)⟩,
        hA ⟨P.close_T z p S T hmd β, fun h ↦ hβ (Or.inr h)⟩⟩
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
    · exact hcl x U C₁ hC₁ (fun w hw ↦ hT₁ ⟨fun t ht' ↦ hw.1 t (Finset.mem_union_left _
        (Finset.mem_union_left _ ht')), hw.2⟩) hmd_x
    · exact hcl y V C₂ hC₂ (fun w hw ↦ hT₂ ⟨fun t ht' ↦ hw.1 t (Finset.mem_union_left _
        (Finset.mem_union_right _ ht')), hw.2⟩) hmd_y
    · exact hcl v W C₃ hC₃ (fun w hw ↦ hT₃ ⟨fun t ht' ↦ hw.1 t (Finset.mem_union_right _ ht'),
        hw.2⟩) hmd_v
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

private theorem cc_kill_tendsto (i : H.KillIdx) :
    @Tendsto _ _ (P.killW i) H.tailFilter (@nhds _ P.ccTop 1) := by
  let _ := P.ccTop
  rw [tendsto_nhds]
  intro U hU h1U
  obtain ⟨T, C, hC, hsub⟩ := hU 1 h1U
  refine ⟨T, P.killW i ⁻¹' C, hC.preimage (P.kill_inj i), fun p hp ↦ ?_⟩
  apply hsub
  refine ⟨fun t ht ↦ ?_, hp.2⟩
  rw [mul_one]
  exact P.kill_sub i p t (hp.1 ht)

private theorem cc_dis_tendsto :
    @Tendsto _ _ P.disA H.tailFilter (@nhds _ P.ccTop 1) ∧
    @Tendsto _ _ P.disB H.tailFilter (@nhds _ P.ccTop 1) := by
  let _ := P.ccTop
  constructor
  · rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, C, hC, hsub⟩ := hU 1 h1U
    refine ⟨T, P.disA ⁻¹' C, hC.preimage P.disA_inj, fun p hp ↦ ?_⟩
    apply hsub
    refine ⟨fun t ht ↦ ?_, hp.2⟩
    rw [mul_one, (P.dis_eq p t (hp.1 ht)).1]
  · rw [tendsto_nhds]
    intro U hU h1U
    obtain ⟨T, C, hC, hsub⟩ := hU 1 h1U
    refine ⟨T, P.disB ⁻¹' C, hC.preimage P.disB_inj, fun p hp ↦ ?_⟩
    apply hsub
    refine ⟨fun t ht ↦ ?_, hp.2⟩
    rw [mul_one, (P.dis_eq p t (hp.1 ht)).2]

private theorem cc_homeo_eq_mulLeft (e : @Homeomorph H.G H.G P.ccTop P.ccTop) :
    ∃ g : H.G, ∀ x : H.G, e x = g * x := by
  let _ := P.ccTop
  let g := e 1
  let f : H.G ≃ₜ H.G := e.trans (P.mulLeftHomeo g⁻¹)
  have hf1 : f 1 = 1 := by simp only [mulLeftHomeo, inv_inv, Homeomorph.trans_apply,
      Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, inv_mul_cancel, f, g]
  have hf_touch : ∀ x y v : H.G, H.Touch (f x) (f y) (f v) ↔ H.Touch x y v := by
    intro x y v
    by_cases hdist : x ≠ y ∧ x ≠ v ∧ y ≠ v
    · obtain ⟨hxy, hxv, hyv⟩ := hdist
      have hfxy : f x ≠ f y := fun h ↦ hxy (f.injective h)
      have hfxv : f x ≠ f v := fun h ↦ hxv (f.injective h)
      have hfyv : f y ≠ f v := fun h ↦ hyv (f.injective h)
      rw [P.cc_touch3_iff hfxy hfxv hfyv, P.cc_touch3_iff hxy hxv hyv]
      constructor
      · intro hall U V W hU hV hW hx hy hv
        obtain ⟨z, ⟨hzU, hzV⟩, hzW⟩ := hall (f '' U) (f '' V) (f '' W)
          (f.isOpenMap _ hU) (f.isOpenMap _ hV) (f.isOpenMap _ hW)
          ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ ⟨v, hv, rfl⟩
        rw [← f.image_closure] at hzU hzV hzW
        obtain ⟨u, hu, rfl⟩ := hzU
        obtain ⟨u', hu', heq'⟩ := hzV
        obtain ⟨u'', hu'', heq''⟩ := hzW
        have h1 := f.injective heq'
        have h2 := f.injective heq''
        exact ⟨u, ⟨hu, h1 ▸ hu'⟩, h2 ▸ hu''⟩
      · intro hall U V W hU hV hW hx hy hv
        obtain ⟨z, ⟨hzU, hzV⟩, hzW⟩ := hall (f ⁻¹' U) (f ⁻¹' V) (f ⁻¹' W)
          (hU.preimage f.continuous) (hV.preimage f.continuous) (hW.preimage f.continuous)
          hx hy hv
        refine ⟨f z, ⟨?_, ?_⟩, ?_⟩
        · exact (image_closure_subset_closure_image f.continuous ⟨z, hzU, rfl⟩) |>
            closure_mono (image_preimage_subset f U)
        · exact (image_closure_subset_closure_image f.continuous ⟨z, hzV, rfl⟩) |>
            closure_mono (image_preimage_subset f V)
        · exact (image_closure_subset_closure_image f.continuous ⟨z, hzW, rfl⟩) |>
            closure_mono (image_preimage_subset f W)
    · constructor <;> intro ht
      · exact (hdist (by
          obtain ⟨h1, h2, h3⟩ := H.touch_ne _ _ _ ht
          exact ⟨fun h ↦ h1 (congrArg f h), fun h ↦ h2 (congrArg f h),
            fun h ↦ h3 (congrArg f h)⟩)).elim
      · exact (hdist (H.touch_ne _ _ _ ht)).elim
  have hfid : f.toEquiv = Equiv.refl H.G := by
    by_contra hne
    obtain ⟨i, hi⟩ := H.catch_all f.toEquiv hf_touch hf1 hne
    have hlne : H.tailFilter.NeBot := H.tailFilter_neBot
    have hflim : Tendsto (fun p ↦ f (P.killW i p)) H.tailFilter (𝓝 1) := by
      have := (f.continuous.tendsto 1).comp (P.cc_kill_tendsto i)
      simpa only [Function.comp_def, hf1] using this
    have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp only [Fin.isValue,
        Finset.subset_singleton_iff, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
        Finset.Nonempty.ne_empty, or_true]
    obtain ⟨p, hp⟩ := (hflim.eventually (P.isOpen_zeroTest.mem_nhds h1U)).exists
    have hsub : P.c (f.toEquiv (P.killW i p)) ⊆ {0} := hp
    rw [P.kill_hit i p f.toEquiv hi] at hsub
    exact absurd (hsub (by decide) : (1 : Fin 4) ∈ ({0} : Finset (Fin 4))) (by decide)
  refine ⟨g, fun x ↦ ?_⟩
  have hfx : f x = x := congrArg (fun k : H.G ≃ H.G ↦ k x) hfid
  have h1 : g⁻¹ * e x = x := hfx
  calc e x = g * (g⁻¹ * e x) := (mul_inv_cancel_left g (e x)).symm
    _ = g * x := by rw [h1]

private theorem cc_not_regular : ¬@RegularSpace H.G P.ccTop := by
  let _ := P.ccTop
  have := P.cc_t2
  intro hreg
  have hinf := H.infinite_G
  obtain ⟨y, hy1⟩ := exists_ne (1 : H.G)
  have hex_touch : ∃ x z : H.G, H.Touch 1 x z := by
    by_contra hnot
    push Not at hnot
    have hP := H.connected (fun u ↦ u = 1) (fun a b ⟨z, ht⟩ ↦ by
      constructor
      · rintro rfl; exact (hnot b z ht).elim
      · rintro rfl; exact (hnot a z (H.touch_symm12 _ _ _ ht)).elim) 1 y
    exact hy1 (hP.mp rfl)
  obtain ⟨x, z, htouch⟩ := hex_touch
  obtain ⟨h1x, h1z, hxz⟩ := H.touch_ne 1 x z htouch
  have hcl : IsClosed ({x} : Set H.G) := isClosed_singleton
  obtain ⟨F₁, hF₁nhds, hF₁cl, hF₁sub⟩ :=
    exists_mem_nhds_isClosed_subset (hcl.isOpen_compl.mem_nhds h1x)
  let U := interior F₁
  have hUo : IsOpen U := isOpen_interior
  have h1U : (1 : H.G) ∈ U := mem_interior_iff_mem_nhds.mpr hF₁nhds
  have hclU_sub : closure U ⊆ F₁ := closure_minimal interior_subset hF₁cl
  have hxnot : x ∉ closure U := fun hx ↦ hF₁sub (hclU_sub hx) rfl
  obtain ⟨F₂, hF₂nhds, hF₂cl, hF₂sub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hxnot)
  let V := interior F₂
  have hVo : IsOpen V := isOpen_interior
  have hxV : x ∈ V := mem_interior_iff_mem_nhds.mpr hF₂nhds
  have hclV_sub : closure V ⊆ F₂ := closure_minimal interior_subset hF₂cl
  obtain ⟨w, ⟨hwU, hwV⟩, _⟩ :=
    (P.cc_touch3_iff h1x h1z hxz).mp htouch U V univ hUo hVo isOpen_univ h1U hxV (mem_univ z)
  exact hF₂sub (hclV_sub hwV) hwU

private theorem cc_not_metrizable : ¬@MetrizableSpace H.G P.ccTop := fun hmet ↦ by
  let _ := P.ccTop
  let _ := metrizableSpaceMetric H.G
  exact P.cc_not_regular inferInstance

private theorem cc_not_compact : ¬@CompactSpace H.G P.ccTop := fun hcpt ↦ by
  let _ := P.ccTop
  have := P.cc_t2
  exact P.cc_not_regular inferInstance

private theorem cc_isClosed_countable {C : Set H.G} (hC : C.Countable) :
    @IsClosed _ P.ccTop C := by
  let _ := P.ccTop
  rw [← isOpen_compl_iff]
  intro x hx
  exact ⟨∅, C, hC, fun y hy ↦ hy.2⟩

private theorem cc_not_separable : ¬@SeparableSpace H.G P.ccTop := by
  let _ := P.ccTop
  intro hsep
  obtain ⟨C, hCcnt, hCdense⟩ := hsep
  have hcl := (P.cc_isClosed_countable hCcnt).closure_eq
  rw [hCdense.closure_eq] at hcl
  have := H.uncountable_G
  exact not_countable_univ (hcl ▸ hCcnt)

private theorem cc_cdh : @CountableDenseHomogeneousSpace H.G P.ccTop := by
  let _ := P.ccTop
  refine ⟨fun D₁ _ hD₁c hD₁d _ _ ↦ ?_⟩
  exact (P.cc_not_separable ⟨⟨D₁, hD₁c, hD₁d⟩⟩).elim

private theorem cc_compact_finite {K : Set H.G} (hK : @IsCompact _ P.ccTop K) : K.Finite := by
  let _ := P.ccTop
  by_contra hinf
  let emb := (Set.not_finite.mp hinf).natEmbedding
  let f : ℕ → H.G := fun n ↦ (emb n).val
  have hfinj : Injective f := fun _ _ h ↦ emb.injective (Subtype.ext h)
  have hfK : ∀ n, f n ∈ K := fun n ↦ (emb n).property
  let A : Set H.G := range f
  have hAcnt : A.Countable := countable_range f
  have hAK : A ⊆ K := by rintro _ ⟨n, rfl⟩; exact hfK n
  have hAcp : IsCompact A := hK.of_isClosed_subset (P.cc_isClosed_countable hAcnt) hAK
  let U : ℕ → Set H.G := fun n ↦ (A \ {f n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (P.cc_isClosed_countable (hAcnt.mono sdiff_subset)).isOpen_compl
  have hcov : A ⊆ ⋃ n, U n := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, fun h ↦ h.2 rfl⟩
  obtain ⟨t, ht⟩ := hAcp.elim_finite_subcover U hUo hcov
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨k, hkt, hfk⟩ := mem_iUnion₂.mp (ht (mem_range_self m))
  have hkm : f m = f k := by
    by_contra hne
    exact hfk ⟨mem_range_self m, hne⟩
  exact hm (hfinj hkm ▸ hkt)

private theorem cc_not_compactOpenHomeoGroup : ¬@CompactOpenHomeoGroup H.G P.ccTop := by
  let _ := P.ccTop
  intro hcog
  let _ : TopologicalSpace (H.G ≃ₜ H.G) := compactOpenHomeoTopology H.G
  have hlne : H.tailFilter.NeBot := H.tailFilter_neBot
  have htendA : Tendsto (fun p ↦ P.mulLeftHomeo (P.disA p)) H.tailFilter
      (𝓝 (Homeomorph.refl H.G)) := by
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hUo hmap
    have hKfin : K.Finite := P.cc_compact_finite hK
    have hall : ∀ x ∈ K, ∀ᶠ p in H.tailFilter, P.disA p * x ∈ U := by
      intro x hxK
      have hxU : x ∈ U := hmap hxK
      have h1 : ∀ᶠ p in H.tailFilter, x * P.disA p ∈ U := by
        have hlim := ((P.cc_mulLeft_cont x).tendsto 1).comp P.cc_dis_tendsto.1
        rw [mul_one] at hlim
        exact hlim.eventually (hUo.mem_nhds hxU)
      have h2 : ∀ᶠ p in H.tailFilter, x ∈ p.1 :=
        ⟨{x}, ∅, countable_empty, fun p hp ↦ hp.1 (Finset.mem_singleton_self x)⟩
      filter_upwards [h1, h2] with p hp1 hp2
      rwa [← (P.dis_comm p x hp2).1]
    filter_upwards [(eventually_all_finite hKfin).mpr hall] with p hp x hxK
    exact hp x hxK
  have htendB : Tendsto (fun p ↦ P.mulLeftHomeo (P.disB p)) H.tailFilter
      (𝓝 (Homeomorph.refl H.G)) := by
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hUo hmap
    have hKfin : K.Finite := P.cc_compact_finite hK
    have hall : ∀ x ∈ K, ∀ᶠ p in H.tailFilter, P.disB p * x ∈ U := by
      intro x hxK
      have hxU : x ∈ U := hmap hxK
      have h1 : ∀ᶠ p in H.tailFilter, x * P.disB p ∈ U := by
        have hlim := ((P.cc_mulLeft_cont x).tendsto 1).comp P.cc_dis_tendsto.2
        rw [mul_one] at hlim
        exact hlim.eventually (hUo.mem_nhds hxU)
      have h2 : ∀ᶠ p in H.tailFilter, x ∈ p.1 :=
        ⟨{x}, ∅, countable_empty, fun p hp ↦ hp.1 (Finset.mem_singleton_self x)⟩
      filter_upwards [h1, h2] with p hp1 hp2
      rwa [← (P.dis_comm p x hp2).2]
    filter_upwards [(eventually_all_finite hKfin).mpr hall] with p hp x hxK
    exact hp x hxK
  have hcomp : Tendsto (fun p ↦ (P.mulLeftHomeo (P.disB p)).trans (P.mulLeftHomeo (P.disA p)))
      H.tailFilter (𝓝 (Homeomorph.refl H.G)) := by
    have h1 := (hcog.continuous_comp.tendsto (Homeomorph.refl H.G, Homeomorph.refl H.G)).comp
      (htendB.prodMk_nhds htendA)
    have hrr : (Homeomorph.refl H.G).trans (Homeomorph.refl H.G) = Homeomorph.refl H.G := rfl
    simpa only [Function.comp_def, hrr] using h1
  have hU0 : IsOpen {x : H.G | P.c x ⊆ {0}} := P.isOpen_zeroTest
  have h1U : (1 : H.G) ∈ {x : H.G | P.c x ⊆ {0}} := by simp only [Fin.isValue,
      Finset.subset_singleton_iff, mem_ofPred_eq, P.val_one, Finset.singleton_nonempty,
      Finset.Nonempty.ne_empty, or_true]
  have hW : IsOpen (Homeomorph.toContinuousMap ⁻¹'
      {f : C(H.G, H.G) | MapsTo f {1} {x : H.G | P.c x ⊆ {0}}} : Set (H.G ≃ₜ H.G)) :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU0).preimage continuous_induced_dom
  have hreflW : Homeomorph.refl H.G ∈ Homeomorph.toContinuousMap ⁻¹'
      {f : C(H.G, H.G) | MapsTo f {1} {x : H.G | P.c x ⊆ {0}}} := by
    intro x hx
    simp only [mem_singleton_iff] at hx
    simpa only [Fin.isValue, Finset.subset_singleton_iff, Homeomorph.toContinuousMap_refl, hx,
        ContinuousMap.id_apply, mem_ofPred_eq] using h1U
  obtain ⟨p, hp⟩ := (hcomp.eventually (hW.mem_nhds hreflW)).exists
  have hsub : P.c (P.disA p * P.disB p) ⊆ {0} := by
    have h1 := hp (mem_singleton (1 : H.G))
    simpa only [mem_ofPred_eq, Homeomorph.coe_toContinuousMap, Homeomorph.trans_apply,
      mulLeftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, mul_one] using h1
  rw [P.dis_prod p] at hsub
  exact absurd (hsub (by decide) : (1 : Fin 4) ∈ ({0} : Finset (Fin 4))) (by decide)

private theorem cc_uniquelyHomogeneous : @UniquelyHomogeneousSpace H.G P.ccTop := by
  let _ := P.ccTop
  refine ⟨fun x y ↦ ⟨P.mulLeftHomeo (y * x⁻¹), by simp [mulLeftHomeo], fun e he ↦ ?_⟩⟩
  obtain ⟨g, hg⟩ := P.cc_homeo_eq_mulLeft e
  have hgx : g * x = y := (hg x).symm.trans he
  have hgeq : g = y * x⁻¹ := eq_mul_inv_of_mul_eq hgx
  exact Homeomorph.ext fun z ↦ (hg z).trans (by rw [hgeq]; rfl)

private theorem cc_not_countableHomeo : ¬@CountableHomeomorphismGroup H.G P.ccTop := by
  let _ := P.ccTop
  intro hc
  have hcnt : Countable (H.G ≃ₜ H.G) := hc.out
  have hinj : Injective P.mulLeftHomeo := fun a b hab ↦ by
    have := congrArg (fun e : H.G ≃ₜ H.G ↦ e 1) hab
    simpa only [mulLeftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, mul_one] using this
  have : Countable H.G := hinj.countable
  exact not_countable_iff.mpr H.uncountable_G this

private theorem cc_homeo_abelian_iff :
    @AbelianHomeomorphismGroup H.G P.ccTop ↔ ∀ a b : H.G, a * b = b * a := by
  let _ := P.ccTop
  constructor
  · intro hab a b
    have h := congrArg (fun e : H.G ≃ₜ H.G ↦ e 1)
      (hab.out (P.mulLeftHomeo b) (P.mulLeftHomeo a))
    simpa only [mulLeftHomeo, Homeomorph.trans_apply, Homeomorph.homeomorph_mk_coe,
        Equiv.coe_fn_mk, mul_one] using h
  · intro hcomm
    refine ⟨fun f g ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.cc_homeo_eq_mulLeft f
    obtain ⟨b, hb⟩ := P.cc_homeo_eq_mulLeft g
    exact Homeomorph.ext fun x ↦ by
      simp only [Homeomorph.trans_apply, ha, hb, ← mul_assoc, hcomm a b]

private theorem cc_homeo_torsion_iff :
    @TorsionHomeomorphismGroup H.G P.ccTop ↔ ∀ a : H.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  let _ := P.ccTop
  have hiter : ∀ (a : H.G) (n : ℕ) (x : H.G),
      (P.mulLeftHomeo a)^[n] x = a ^ n * x := by
    intro a n
    induction n with
    | zero => intro x; simp only [iterate_zero, id_eq, pow_zero, one_mul]
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', ih, pow_succ', mul_assoc]
      rfl
  constructor
  · intro htor a
    obtain ⟨n, hnpos, hn⟩ := htor.out (P.mulLeftHomeo a)
    refine ⟨n, hnpos, ?_⟩
    have h := congrFun hn 1
    simpa only [hiter, mul_one, id_eq] using h
  · intro htor
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.cc_homeo_eq_mulLeft f
    have hfeq : f = P.mulLeftHomeo a := Homeomorph.ext ha
    obtain ⟨n, hnpos, hn⟩ := htor a
    refine ⟨n, hnpos, funext fun x ↦ ?_⟩
    rw [hfeq, hiter, hn, one_mul, id_eq]

private theorem cc_homeo_bihom_iff :
    @BihomogeneousSpace H.G P.ccTop ↔ ∀ a : H.G, a * a = 1 := by
  let _ := P.ccTop
  constructor
  · intro hbi a
    obtain ⟨f, h1, ha⟩ := hbi.out 1 a
    obtain ⟨g, hg⟩ := P.cc_homeo_eq_mulLeft f
    have hg1 : g = a := by simpa only [hg 1, mul_one] using h1
    have hga : g * a = 1 := (hg a).symm.trans ha
    rwa [hg1] at hga
  · intro hbool
    refine ⟨fun x y ↦ ⟨P.mulLeftHomeo (y * x⁻¹), by simp [mulLeftHomeo], ?_⟩⟩
    change y * x⁻¹ * y = x
    have h1 : x * x = 1 := hbool x
    have h2 : (y * x⁻¹) * (y * x⁻¹) = 1 := hbool (y * x⁻¹)
    have hxinv : x⁻¹ = x := by
      have := congrArg (x⁻¹ * ·) h1
      simpa only [mul_one, inv_mul_cancel_left] using this.symm
    rw [hxinv] at h2 ⊢
    calc y * x * y = (y * x * y) * (x * x) := by rw [h1, mul_one]
      _ = ((y * x) * (y * x)) * x := by group
      _ = x := by rw [h2, one_mul]

end Paint

end OmegaOneHyperData

/-! ### Part 2A: Generic `ω₁`-direct sum `OmegaOne →₀ R` (`R = ZMod 3`, `R = ℤ`) -/

private theorem w1_Ioi_uncountable (α : OmegaOne) : ¬(Set.Ioi α).Countable := by
  intro hcnt
  have huniv : (univ : Set OmegaOne) ⊆ Set.Iic α ∪ Set.Ioi α := fun a _ ↦
    (le_or_gt a α).imp id id
  exact not_countable_univ (((OmegaOne.countable_Iic α).union hcnt).mono huniv)

section AbSumW1

variable (R : Type) [CommRing R]

private abbrev AbSumW1 := Multiplicative (OmegaOne →₀ R)

private def abE (α : OmegaOne) : OmegaOne →₀ R := Finsupp.single α (1 : R)

open scoped Classical in
private def abTouch (a b c : AbSumW1 R) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
  ∃ (g : OmegaOne →₀ R) (α β γ : OmegaOne), α < β ∧ β < γ ∧
    ({Multiplicative.toAdd a, Multiplicative.toAdd b, Multiplicative.toAdd c} :
        Finset (OmegaOne →₀ R)) =
      {g, g + abE R α, g + abE R α + abE R β + abE R γ}

private theorem ab_e_ne_zero (h10 : (1 : R) ≠ 0) (α : OmegaOne) : abE R α ≠ 0 := by
  intro h
  have := DFunLike.congr_fun h α
  simp only [abE, Finsupp.single_eq_same, Finsupp.zero_apply] at this
  exact h10 this

private theorem ab_supp_e (h10 : (1 : R) ≠ 0) (α : OmegaOne) : (abE R α).support = {α} := by
  classical
  ext δ
  simp only [Finsupp.mem_support_iff, abE, Finsupp.single_apply, Finset.mem_singleton]
  split_ifs with h
  · simp only [ne_eq, h10, not_false_eq_true, h]
  · simp only [ne_eq, not_true_eq_false, Ne.symm h]

private theorem ab_supp_neg_e (h10 : (1 : R) ≠ 0) (α : OmegaOne) :
    (-abE R α).support = {α} := by
  rw [Finsupp.support_neg, ab_supp_e R h10 α]

private theorem ab_supp_sum2 (h10 : (1 : R) ≠ 0) {β γ : OmegaOne} (hβγ : β < γ) :
    (abE R β + abE R γ).support = {β, γ} := by
  classical
  ext δ
  simp only [Finsupp.mem_support_iff, Finsupp.add_apply, abE, Finsupp.single_apply,
    Finset.mem_insert, Finset.mem_singleton]
  by_cases h1 : β = δ
  · subst h1; simp only [↓reduceIte, hβγ.ne', add_zero, ne_eq, h10, not_false_eq_true, true_or]
  · by_cases h2 : γ = δ
    · subst h2; simp only [hβγ.ne, ↓reduceIte, zero_add, ne_eq, h10, not_false_eq_true, or_true]
    · simp only [h1, ↓reduceIte, h2, add_zero, ne_eq, not_true_eq_false, Ne.symm h1, Ne.symm h2,
        or_self]

private theorem ab_supp_sum3 (h10 : (1 : R) ≠ 0) {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ) :
    (abE R α + abE R β + abE R γ).support = {α, β, γ} := by
  classical
  ext δ
  simp only [Finsupp.mem_support_iff, Finsupp.add_apply, abE, Finsupp.single_apply,
    Finset.mem_insert, Finset.mem_singleton]
  by_cases h1 : α = δ
  · subst h1; simp only [↓reduceIte, hαβ.ne', add_zero, (hαβ.trans hβγ).ne', ne_eq, h10,
      not_false_eq_true, true_or]
  · by_cases h2 : β = δ
    · subst h2; simp only [hαβ.ne, ↓reduceIte, zero_add, hβγ.ne', add_zero, ne_eq, h10,
        not_false_eq_true, true_or, or_true]
    · by_cases h3 : γ = δ
      · subst h3; simp only [(hαβ.trans hβγ).ne, ↓reduceIte, hβγ.ne, add_zero, zero_add, ne_eq,
          h10, not_false_eq_true, or_true]
      · simp only [h1, ↓reduceIte, h2, add_zero, h3, ne_eq, not_true_eq_false, Ne.symm h1,
          Ne.symm h2, Ne.symm h3, or_self]

private theorem ab_card_sum2 (h10 : (1 : R) ≠ 0) {β γ : OmegaOne} (hβγ : β < γ) :
    (abE R β + abE R γ).support.card = 2 := by
  rw [ab_supp_sum2 R h10 hβγ, Finset.card_pair hβγ.ne]

private theorem ab_card_sum3 (h10 : (1 : R) ≠ 0) {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ) :
    (abE R α + abE R β + abE R γ).support.card = 3 := by
  rw [ab_supp_sum3 R h10 hαβ hβγ,
    Finset.card_insert_of_notMem (by simp [hαβ.ne, (hαβ.trans hβγ).ne]),
    Finset.card_pair hβγ.ne]

private theorem abTouch_left (g a b c : AbSumW1 R) :
    abTouch R (g * a) (g * b) (g * c) ↔ abTouch R a b c := by
  classical
  have hiff : ∀ x y z : OmegaOne →₀ R,
      (∃ (k : OmegaOne →₀ R) (α β γ : OmegaOne), α < β ∧ β < γ ∧
        ({Multiplicative.toAdd g + x, Multiplicative.toAdd g + y, Multiplicative.toAdd g + z} :
          Finset _) = {k, k + abE R α, k + abE R α + abE R β + abE R γ}) ↔
      (∃ (k : OmegaOne →₀ R) (α β γ : OmegaOne), α < β ∧ β < γ ∧
        ({x, y, z} : Finset _) = {k, k + abE R α, k + abE R α + abE R β + abE R γ}) := by
    intro x y z
    constructor
    · rintro ⟨k, α, β, γ, h1, h2, heq⟩
      refine ⟨k - Multiplicative.toAdd g, α, β, γ, h1, h2, ?_⟩
      ext u
      have hu := Finset.ext_iff.mp heq (Multiplicative.toAdd g + u)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu ⊢
      have hadd : ∀ p : OmegaOne →₀ R,
          Multiplicative.toAdd g + u = p ↔ u = p - Multiplicative.toAdd g := fun p ↦
        ⟨fun h ↦ eq_sub_of_add_eq' h, fun h ↦ by rw [h, add_sub_cancel]⟩
      simpa only [hadd, add_sub_cancel_left, sub_add_eq_add_sub] using hu
    · rintro ⟨k, α, β, γ, h1, h2, heq⟩
      refine ⟨Multiplicative.toAdd g + k, α, β, γ, h1, h2, ?_⟩
      ext u
      have hu := Finset.ext_iff.mp heq (u - Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu ⊢
      have hsub : ∀ p : OmegaOne →₀ R,
          u - Multiplicative.toAdd g = p ↔ u = Multiplicative.toAdd g + p := fun p ↦
        ⟨fun h ↦ by rw [← h, add_sub_cancel], fun h ↦ by rw [h, add_sub_cancel_left]⟩
      simpa only [hsub, add_assoc] using hu
  simp only [abTouch, ne_eq, mul_right_inj, toAdd_mul, hiff]

private theorem abTouch_diff_cases (h10 : (1 : R) ≠ 0) {v w : AbSumW1 R}
    (ht : abTouch R 1 v w) :
    let v' := Multiplicative.toAdd v
    let w' := Multiplicative.toAdd w
    (∃ α β γ, α < β ∧ β < γ ∧ v' = abE R α ∧ w' = abE R α + abE R β + abE R γ) ∨
    (∃ α β γ, α < β ∧ β < γ ∧ v' = -abE R α ∧ w' = abE R β + abE R γ) ∨
    (∃ α β γ, α < β ∧ β < γ ∧ v' = abE R β + abE R γ ∧ w' = -abE R α) ∨
    (∃ α β γ, α < β ∧ β < γ ∧ v' = -(abE R β + abE R γ) ∧
      w' = -(abE R α + abE R β + abE R γ)) ∨
    (∃ α β γ, α < β ∧ β < γ ∧ v' = abE R α + abE R β + abE R γ ∧ w' = abE R α) ∨
    (∃ α β γ, α < β ∧ β < γ ∧ v' = -(abE R α + abE R β + abE R γ) ∧
      w' = -(abE R β + abE R γ)) := by
  intro v' w'
  classical
  obtain ⟨h1v, h1w, hvw, g, α, β, γ, hαβ, hβγ, heq⟩ := ht
  have hv0 : v' ≠ 0 := fun h ↦ h1v (Multiplicative.toAdd.injective (by simpa [v'] using h.symm))
  have hw0 : w' ≠ 0 := fun h ↦ h1w (Multiplicative.toAdd.injective (by simpa [w'] using h.symm))
  have hvw' : v' ≠ w' := fun h ↦ hvw (Multiplicative.toAdd.injective h)
  have h0m : (0 : OmegaOne →₀ R) ∈
      ({g, g + abE R α, g + abE R α + abE R β + abE R γ} : Finset _) := by
    rw [← heq]; simp only [toAdd_one, Finset.mem_insert, Finset.mem_singleton, true_or]
  have hvm : v' ∈ ({g, g + abE R α, g + abE R α + abE R β + abE R γ} : Finset _) := by
    rw [← heq]; simp only [toAdd_one, Finset.mem_insert, toAdd_eq_zero, Finset.mem_singleton,
        EmbeddingLike.apply_eq_iff_eq, true_or, or_true, v']
  have hwm : w' ∈ ({g, g + abE R α, g + abE R α + abE R β + abE R γ} : Finset _) := by
    rw [← heq]; simp only [toAdd_one, Finset.mem_insert, toAdd_eq_zero,
        EmbeddingLike.apply_eq_iff_eq, Finset.mem_singleton, or_true, w']
  simp only [Finset.mem_insert, Finset.mem_singleton] at h0m hvm hwm
  have he12 : g ≠ g + abE R α := fun h ↦ by
    have h0 : g + 0 = g + abE R α := by simpa only [add_zero, left_eq_add] using h
    exact ab_e_ne_zero R h10 α (add_left_cancel h0).symm
  have he13 : g ≠ g + abE R α + abE R β + abE R γ := fun h ↦ by
    have hsum : abE R α + abE R β + abE R γ = 0 := by
      have : g + 0 = g + (abE R α + abE R β + abE R γ) := by simpa only [add_zero, add_assoc,
          left_eq_add] using h
      exact (add_left_cancel this).symm
    have hc := ab_card_sum3 R h10 hαβ hβγ
    rw [hsum, Finsupp.support_zero, Finset.card_empty] at hc; omega
  have he23 : g + abE R α ≠ g + abE R α + abE R β + abE R γ := fun h ↦ by
    have hsum : abE R β + abE R γ = 0 := by
      have : (g + abE R α) + 0 = (g + abE R α) + (abE R β + abE R γ) := by
        simpa only [add_zero, add_assoc, add_right_inj, left_eq_add] using h
      exact (add_left_cancel this).symm
    have hc := ab_card_sum2 R h10 hβγ
    rw [hsum, Finsupp.support_zero, Finset.card_empty] at hc; omega
  rcases h0m with h0 | h0 | h0 <;> rcases hvm with hv | hv | hv <;> rcases hwm with hw | hw | hw
  all_goals try exact (hv0 (hv.trans h0.symm)).elim
  all_goals try exact (hw0 (hw.trans h0.symm)).elim
  all_goals try exact (hvw' (hv.trans hw.symm)).elim
  · left; exact ⟨α, β, γ, hαβ, hβγ, by rw [hv, ← h0, zero_add], by rw [hw, ← h0, zero_add]⟩
  · right; right; right; right; left
    exact ⟨α, β, γ, hαβ, hβγ, by rw [hv, ← h0, zero_add], by rw [hw, ← h0, zero_add]⟩
  · right; left
    have hg : g = -abE R α := eq_neg_of_add_eq_zero_left h0.symm
    refine ⟨α, β, γ, hαβ, hβγ, by rw [hv, hg], ?_⟩
    rw [hw, hg, neg_add_cancel, zero_add]
  · right; right; left
    have hg : g = -abE R α := eq_neg_of_add_eq_zero_left h0.symm
    refine ⟨α, β, γ, hαβ, hβγ, ?_, by rw [hw, hg]⟩
    rw [hv, hg, neg_add_cancel, zero_add]
  · right; right; right; right; right
    have hg : g = -(abE R α + abE R β + abE R γ) :=
      eq_neg_of_add_eq_zero_left (by simpa only [add_assoc] using h0.symm)
    refine ⟨α, β, γ, hαβ, hβγ, by rw [hv, hg], ?_⟩
    rw [hw, hg]; abel
  · right; right; right; left
    have hg : g = -(abE R α + abE R β + abE R γ) :=
      eq_neg_of_add_eq_zero_left (by simpa only [add_assoc] using h0.symm)
    refine ⟨α, β, γ, hαβ, hβγ, ?_, by rw [hw, hg]⟩
    rw [hv, hg]; abel

private theorem abTouch_diff_card_le3 (h10 : (1 : R) ≠ 0) {a b c : AbSumW1 R}
    (ht : abTouch R a b c) :
    (Multiplicative.toAdd b - Multiplicative.toAdd a).support.card ≤ 3 := by
  have ht' : abTouch R 1 (a⁻¹ * b) (a⁻¹ * c) := by
    simpa only [inv_mul_cancel] using (abTouch_left R a⁻¹ a b c).mpr ht
  have heq : Multiplicative.toAdd (a⁻¹ * b) = Multiplicative.toAdd b - Multiplicative.toAdd a := by
    rw [toAdd_mul, toAdd_inv, add_comm, sub_eq_add_neg]
  rw [← heq]
  rcases abTouch_diff_cases R h10 ht' with
    ⟨α, _, _, _, _, hv, _⟩ | ⟨α, _, _, _, _, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
    ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩
  · rw [hv, ab_supp_e R h10 α, Finset.card_singleton]; omega
  · rw [hv, ab_supp_neg_e R h10 α, Finset.card_singleton]; omega
  · rw [hv, ab_card_sum2 R h10 hβγ]; omega
  · rw [hv, Finsupp.support_neg, ab_card_sum2 R h10 hβγ]; omega
  · rw [hv, ab_card_sum3 R h10 hαβ hβγ]
  · rw [hv, Finsupp.support_neg, ab_card_sum3 R h10 hαβ hβγ]

private theorem abTouch_mk (h10 : (1 : R) ≠ 0) {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ) :
    abTouch R 1 (Multiplicative.ofAdd (abE R α))
      (Multiplicative.ofAdd (abE R α + abE R β + abE R γ)) := by
  have h1 : (1 : AbSumW1 R) ≠ Multiplicative.ofAdd (abE R α) := fun h ↦
    ab_e_ne_zero R h10 α (by simpa using congrArg Multiplicative.toAdd h.symm)
  have h2 : (1 : AbSumW1 R) ≠ Multiplicative.ofAdd (abE R α + abE R β + abE R γ) := fun h ↦ by
    have hz : abE R α + abE R β + abE R γ = 0 := by
      simpa only [ofAdd_add, toAdd_mul, toAdd_ofAdd,
          toAdd_one] using congrArg Multiplicative.toAdd h.symm
    have hc := ab_card_sum3 R h10 hαβ hβγ
    rw [hz, Finsupp.support_zero, Finset.card_empty] at hc; omega
  have h3 : Multiplicative.ofAdd (abE R α) ≠
      Multiplicative.ofAdd (abE R α + abE R β + abE R γ) := fun h ↦ by
    have hEq := congrArg Multiplicative.toAdd h
    simp only [toAdd_ofAdd] at hEq
    have hz : abE R β + abE R γ = 0 := by
      have : abE R α + 0 = abE R α + (abE R β + abE R γ) := by simpa only [add_zero, left_eq_add,
          add_assoc] using hEq
      exact (add_left_cancel this).symm
    have hc := ab_card_sum2 R h10 hβγ
    rw [hz, Finsupp.support_zero, Finset.card_empty] at hc; omega
  exact ⟨h1, h2, h3, 0, α, β, γ, hαβ, hβγ, by simp⟩

private theorem abTouch_uncountable_deg_iff (h10 : (1 : R) ≠ 0) (v : AbSumW1 R) :
    ¬({w : AbSumW1 R | abTouch R 1 v w}).Countable ↔
      ∃ α : OmegaOne, Multiplicative.toAdd v = abE R α ∨ Multiplicative.toAdd v = -abE R α := by
  constructor
  · intro hunc
    by_contra hnot
    push Not at hnot
    apply hunc
    have hcard_ne1 : (Multiplicative.toAdd v).support.card = 2 ∨
        (Multiplicative.toAdd v).support.card = 3 ∨
        {w : AbSumW1 R | abTouch R 1 v w} = ∅ := by
      by_cases hex : ∃ w, abTouch R 1 v w
      · obtain ⟨w, hw⟩ := hex
        rcases abTouch_diff_cases R h10 hw with
          ⟨α, _, _, _, _, hv, _⟩ | ⟨α, _, _, _, _, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
          ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩
        · exact ((hnot α).1 hv).elim
        · exact ((hnot α).2 hv).elim
        · left; rw [hv, ab_card_sum2 R h10 hβγ]
        · left; rw [hv, Finsupp.support_neg, ab_card_sum2 R h10 hβγ]
        · right; left; rw [hv, ab_card_sum3 R h10 hαβ hβγ]
        · right; left; rw [hv, Finsupp.support_neg, ab_card_sum3 R h10 hαβ hβγ]
      · right; right; ext w; exact ⟨fun h ↦ (hex ⟨w, h⟩).elim, False.elim⟩
    rcases hcard_ne1 with hc2 | hc3 | hem
    · have hfin_min : (Multiplicative.toAdd v).support.Nonempty :=
        Finset.card_pos.mp (by omega)
      let β₀ := (Multiplicative.toAdd v).support.min' hfin_min
      have hsub : {w : AbSumW1 R | abTouch R 1 v w} ⊆
          (fun α : OmegaOne ↦ Multiplicative.ofAdd (-abE R α)) '' Set.Iio β₀ ∪
          (fun α : OmegaOne ↦ Multiplicative.ofAdd (-(abE R α + Multiplicative.toAdd v))) ''
            Set.Iio β₀ ∪
          (fun α : OmegaOne ↦ Multiplicative.ofAdd (-abE R α + Multiplicative.toAdd v)) ''
            Set.Iio β₀ := by
        intro w hw
        rcases abTouch_diff_cases R h10 hw with
          ⟨α, _, _, _, _, hv, _⟩ | ⟨α, _, _, _, _, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, hw'⟩ |
          ⟨α, β, γ, hαβ, hβγ, hv, hw'⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩ |
          ⟨α, β, γ, hαβ, hβγ, hv, _⟩
        · exact ((hnot α).1 hv).elim
        · exact ((hnot α).2 hv).elim
        · have hβ_eq : β₀ = β := by
            have hsup : (Multiplicative.toAdd v).support = {β, γ} := hv ▸ ab_supp_sum2 R h10 hβγ
            have h1 : β₀ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hfin_min
            have h2 : β₀ ≤ β := Finset.min'_le _ β (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1
            · exact h1
            · exact (not_le_of_gt hβγ (h1 ▸ h2)).elim
          exact Or.inl (Or.inl ⟨α, hβ_eq ▸ hαβ,
            Multiplicative.toAdd.injective (by simpa using hw'.symm)⟩)
        · have hβ_eq : β₀ = β := by
            have hsup : (Multiplicative.toAdd v).support = {β, γ} := by
              rw [hv, Finsupp.support_neg, ab_supp_sum2 R h10 hβγ]
            have h1 : β₀ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hfin_min
            have h2 : β₀ ≤ β := Finset.min'_le _ β (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1
            · exact h1
            · exact (not_le_of_gt hβγ (h1 ▸ h2)).elim
          refine Or.inr ⟨α, hβ_eq ▸ hαβ, Multiplicative.toAdd.injective ?_⟩
          simp only [toAdd_ofAdd]
          rw [hw', hv]; abel
        · rw [hv, ab_card_sum3 R h10 hαβ hβγ] at hc2; omega
        · rw [hv, Finsupp.support_neg, ab_card_sum3 R h10 hαβ hβγ] at hc2; omega
      exact ((((OmegaOne.countable_Iio β₀).image _).union
        ((OmegaOne.countable_Iio β₀).image _)).union
        ((OmegaOne.countable_Iio β₀).image _)).mono hsub
    · have hfin_min : (Multiplicative.toAdd v).support.Nonempty :=
        Finset.card_pos.mp (by omega)
      let α₀ := (Multiplicative.toAdd v).support.min' hfin_min
      have hsub : {w : AbSumW1 R | abTouch R 1 v w} ⊆
          {Multiplicative.ofAdd (abE R α₀),
           Multiplicative.ofAdd (Multiplicative.toAdd v + abE R α₀)} := by
        intro w hw
        rcases abTouch_diff_cases R h10 hw with
          ⟨α, _, _, _, _, hv, _⟩ | ⟨α, _, _, _, _, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
          ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, hw'⟩ |
          ⟨α, β, γ, hαβ, hβγ, hv, hw'⟩
        · exact ((hnot α).1 hv).elim
        · exact ((hnot α).2 hv).elim
        · rw [hv, ab_card_sum2 R h10 hβγ] at hc3; omega
        · rw [hv, Finsupp.support_neg, ab_card_sum2 R h10 hβγ] at hc3; omega
        · have hα_eq : α₀ = α := by
            have hsup : (Multiplicative.toAdd v).support = {α, β, γ} :=
              hv ▸ ab_supp_sum3 R h10 hαβ hβγ
            have h1 : α₀ ∈ ({α, β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hfin_min
            have h2 : α₀ ≤ α := Finset.min'_le _ α (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1 | h1
            · exact h1
            · exact (not_le_of_gt hαβ (h1 ▸ h2)).elim
            · exact (not_le_of_gt (hαβ.trans hβγ) (h1 ▸ h2)).elim
          exact Or.inl (Multiplicative.toAdd.injective (by simpa [hα_eq] using hw'))
        · have hα_eq : α₀ = α := by
            have hsup : (Multiplicative.toAdd v).support = {α, β, γ} := by
              rw [hv, Finsupp.support_neg, ab_supp_sum3 R h10 hαβ hβγ]
            have h1 : α₀ ∈ ({α, β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hfin_min
            have h2 : α₀ ≤ α := Finset.min'_le _ α (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1 | h1
            · exact h1
            · exact (not_le_of_gt hαβ (h1 ▸ h2)).elim
            · exact (not_le_of_gt (hαβ.trans hβγ) (h1 ▸ h2)).elim
          refine Or.inr (Multiplicative.toAdd.injective ?_)
          simp only [toAdd_ofAdd]; rw [hw', hv, hα_eq]; abel
      exact ((countable_singleton _).insert _).mono hsub
    · rw [hem]; exact countable_empty
  · rintro ⟨α, hv | hv⟩ hcnt
    · let β := Order.succ α
      have hαβ : α < β := Order.lt_succ α
      let emb : Set.Ioi β → AbSumW1 R := fun γ ↦
        Multiplicative.ofAdd (abE R α + abE R β + abE R γ.val)
      have hinj : Injective emb := fun γ₁ γ₂ h ↦ Subtype.ext <| by
        have h' : (abE R α + abE R β) + abE R γ₁.val = (abE R α + abE R β) + abE R γ₂.val := by
          simpa only [add_right_inj, ofAdd_add, toAdd_mul, toAdd_ofAdd,
              emb] using congrArg Multiplicative.toAdd h
        have h1 : abE R γ₁.val = abE R γ₂.val := add_left_cancel h'
        have h2 := DFunLike.congr_fun h1 γ₁.val
        simp only [abE, Finsupp.single_eq_same] at h2
        by_contra hne
        rw [Finsupp.single_eq_of_ne hne] at h2
        exact h10 h2
      have hmem : ∀ γ : Set.Ioi β, emb γ ∈ {w : AbSumW1 R | abTouch R 1 v w} := fun γ ↦ by
        have hv' : v = Multiplicative.ofAdd (abE R α) :=
          Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using hv)
        rw [hv']
        exact abTouch_mk R h10 hαβ γ.property
      exact w1_Ioi_uncountable β (by
        have hpre : (Set.univ : Set (Set.Ioi β)).Countable :=
          (hcnt.preimage hinj).mono fun γ _ ↦ hmem γ
        exact countable_coe_iff.mp (countable_univ_iff.mp hpre))
    · let β := Order.succ α
      have hαβ : α < β := Order.lt_succ α
      let emb : Set.Ioi β → AbSumW1 R := fun γ ↦
        Multiplicative.ofAdd (abE R β + abE R γ.val)
      have hinj : Injective emb := fun γ₁ γ₂ h ↦ Subtype.ext <| by
        have h' : abE R β + abE R γ₁.val = abE R β + abE R γ₂.val := by
          simpa only [add_right_inj, ofAdd_add, toAdd_mul, toAdd_ofAdd,
              emb] using congrArg Multiplicative.toAdd h
        have h1 : abE R γ₁.val = abE R γ₂.val := add_left_cancel h'
        have h2 := DFunLike.congr_fun h1 γ₁.val
        simp only [abE, Finsupp.single_eq_same] at h2
        by_contra hne
        rw [Finsupp.single_eq_of_ne hne] at h2
        exact h10 h2
      have hmem : ∀ γ : Set.Ioi β, emb γ ∈ {w : AbSumW1 R | abTouch R 1 v w} := fun γ ↦ by
        have ht0 := abTouch_mk R h10 hαβ γ.property
        have ht1 := (abTouch_left R (Multiplicative.ofAdd (-abE R α)) _ _ _).mpr ht0
        have hv' : v = Multiplicative.ofAdd (-abE R α) :=
          Multiplicative.toAdd.injective (by simpa using hv)
        have hmul1 : Multiplicative.ofAdd (-abE R α) * (1 : AbSumW1 R) = v := by
          rw [mul_one, hv']
        have hmul2 : Multiplicative.ofAdd (-abE R α) * Multiplicative.ofAdd (abE R α) = 1 :=
          Multiplicative.toAdd.injective (by simp only [ofAdd_neg, inv_mul_cancel, toAdd_one])
        have hmul3 : Multiplicative.ofAdd (-abE R α) *
            Multiplicative.ofAdd (abE R α + abE R β + abE R γ.val) = emb γ :=
          Multiplicative.toAdd.injective (by simp [emb, add_assoc])
        rw [hmul1, hmul2, hmul3] at ht1
        exact ⟨ht1.1.symm, ht1.2.2.1, ht1.2.1, by
          classical
          obtain ⟨_, _, _, g, α', β', γ', h1', h2', heq'⟩ := ht1
          refine ⟨g, α', β', γ', h1', h2', ?_⟩
          rw [← heq']; exact Finset.insert_comm _ _ _⟩
      exact w1_Ioi_uncountable β (by
        have hpre : (Set.univ : Set (Set.Ioi β)).Countable :=
          (hcnt.preimage hinj).mono fun γ _ ↦ hmem γ
        exact countable_coe_iff.mp (countable_univ_iff.mp hpre))

private theorem abTouch_neg_e_iff (h10 : (1 : R) ≠ 0) (h1m1 : (1 : R) ≠ -1) (α : OmegaOne)
    (w : AbSumW1 R) :
    abTouch R 1 (Multiplicative.ofAdd (-abE R α)) w ↔
      ∃ β γ : OmegaOne, α < β ∧ β < γ ∧ Multiplicative.toAdd w = abE R β + abE R γ := by
  constructor
  · intro ht
    rcases abTouch_diff_cases R h10 ht with
      ⟨α', _, _, _, _, hv, _⟩ | ⟨α', β, γ, hαβ, hβγ, hv, hw⟩ |
      ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
      ⟨α', β, γ, hαβ, hβγ, hv, _⟩ | ⟨α', β, γ, hαβ, hβγ, hv, _⟩
    · have h1 := DFunLike.congr_fun hv α
      simp only [toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
        Finsupp.single_apply] at h1
      split_ifs at h1 with h
      · exact (h1m1 h1.symm).elim
      · exact (h10 (neg_eq_zero.mp h1)).elim
    · have h1 := DFunLike.congr_fun hv α
      simp only [toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
        Finsupp.single_apply] at h1
      have hαeq : α' = α := by
        by_contra hne
        simp only [hne, ite_false, neg_zero] at h1
        exact h10 (neg_eq_zero.mp h1)
      exact ⟨β, γ, hαeq ▸ hαβ, hβγ, hw⟩
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_neg_e R h10 α, Finset.card_singleton,
        ab_card_sum2 R h10 hβγ] at hc
      omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_neg_e R h10 α, Finset.card_singleton,
        Finsupp.support_neg, ab_card_sum2 R h10 hβγ] at hc
      omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_neg_e R h10 α, Finset.card_singleton,
        ab_card_sum3 R h10 hαβ hβγ] at hc
      omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_neg_e R h10 α, Finset.card_singleton,
        Finsupp.support_neg, ab_card_sum3 R h10 hαβ hβγ] at hc
      omega
  · rintro ⟨β, γ, hαβ, hβγ, hw⟩
    have ht0 := abTouch_mk R h10 hαβ hβγ
    have ht1 := (abTouch_left R (Multiplicative.ofAdd (-abE R α)) _ _ _).mpr ht0
    have h1 : Multiplicative.ofAdd (-abE R α) * (1 : AbSumW1 R) =
        Multiplicative.ofAdd (-abE R α) := mul_one _
    have h2 : Multiplicative.ofAdd (-abE R α) * Multiplicative.ofAdd (abE R α) = 1 :=
      Multiplicative.toAdd.injective (by simp only [ofAdd_neg, inv_mul_cancel, toAdd_one])
    have h3 : Multiplicative.ofAdd (-abE R α) *
        Multiplicative.ofAdd (abE R α + abE R β + abE R γ) = w :=
      Multiplicative.toAdd.injective (by simp [hw, add_assoc])
    rw [h1, h2, h3] at ht1
    refine ⟨ht1.1.symm, ht1.2.2.1, ht1.2.1, ?_⟩
    classical
    obtain ⟨_, _, _, g, α', β', γ', h1', h2', heq'⟩ := ht1
    exact ⟨g, α', β', γ', h1', h2', by rw [← heq']; exact Finset.insert_comm _ _ _⟩

private theorem abTouch_pos_e_deg1 (h10 : (1 : R) ≠ 0) (h1m1 : (1 : R) ≠ -1) (α : OmegaOne)
    {w u : AbSumW1 R} (hw : abTouch R 1 (Multiplicative.ofAdd (abE R α)) w)
    (hu : abTouch R 1 w u) : u = Multiplicative.ofAdd (abE R α) := by
  have hw_form : ∃ β γ, α < β ∧ β < γ ∧
      Multiplicative.toAdd w = abE R α + abE R β + abE R γ := by
    rcases abTouch_diff_cases R h10 hw with
      ⟨α', β, γ, hαβ, hβγ, hv, hw'⟩ | ⟨α', _, _, _, _, hv, _⟩ |
      ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
      ⟨α', β, γ, hαβ, hβγ, hv, _⟩ | ⟨α', β, γ, hαβ, hβγ, hv, _⟩
    · have h1 := DFunLike.congr_fun hv α
      simp only [toAdd_ofAdd, abE, Finsupp.single_eq_same, Finsupp.single_apply] at h1
      have hαeq : α' = α := by
        by_contra hne; simp only [hne, ite_false] at h1; exact h10 h1
      exact ⟨β, γ, hαeq ▸ hαβ, hβγ, hαeq ▸ hw'⟩
    · have h1 := DFunLike.congr_fun hv α
      simp only [toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
        Finsupp.single_apply] at h1
      split_ifs at h1 with h
      · exact (h1m1 h1).elim
      · exact (h10 (by simpa only [neg_zero] using h1)).elim
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_e R h10 α, Finset.card_singleton,
        ab_card_sum2 R h10 hβγ] at hc; omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_e R h10 α, Finset.card_singleton,
        Finsupp.support_neg, ab_card_sum2 R h10 hβγ] at hc; omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_e R h10 α, Finset.card_singleton,
        ab_card_sum3 R h10 hαβ hβγ] at hc; omega
    · have hc := congrArg (fun f : OmegaOne →₀ R ↦ f.support.card) hv
      simp only [toAdd_ofAdd, ab_supp_e R h10 α, Finset.card_singleton,
        Finsupp.support_neg, ab_card_sum3 R h10 hαβ hβγ] at hc; omega
  obtain ⟨β, γ, hαβ, hβγ, hw'⟩ := hw_form
  have hwc : (Multiplicative.toAdd w).support.card = 3 := hw' ▸ ab_card_sum3 R h10 hαβ hβγ
  have hws : (Multiplicative.toAdd w).support = {α, β, γ} := hw' ▸ ab_supp_sum3 R h10 hαβ hβγ
  rcases abTouch_diff_cases R h10 hu with
    ⟨α', _, _, _, _, hv, _⟩ | ⟨α', _, _, _, _, hv, _⟩ |
    ⟨_, β', γ', _, hβγ', hv, _⟩ | ⟨_, β', γ', _, hβγ', hv, _⟩ |
    ⟨α', β', γ', hαβ', hβγ', hv, hu'⟩ | ⟨α', β', γ', hαβ', hβγ', hv, _⟩
  · rw [hv, ab_supp_e R h10 α', Finset.card_singleton] at hwc; omega
  · rw [hv, ab_supp_neg_e R h10 α', Finset.card_singleton] at hwc; omega
  · rw [hv, ab_card_sum2 R h10 hβγ'] at hwc; omega
  · rw [hv, Finsupp.support_neg, ab_card_sum2 R h10 hβγ'] at hwc; omega
  · have hsup : ({α', β', γ'} : Finset OmegaOne) = {α, β, γ} := by
      rw [← ab_supp_sum3 R h10 hαβ' hβγ', ← hv, hws]
    have hαeq : α' = α := by
      have h1 : α' ∈ ({α, β, γ} : Finset OmegaOne) := hsup ▸ by simp only [Finset.mem_insert,
          Finset.mem_singleton, true_or]
      have h2 : α ∈ ({α', β', γ'} : Finset OmegaOne) := hsup.symm ▸ by simp only [
          Finset.mem_insert, Finset.mem_singleton, true_or]
      simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
      rcases h1 with rfl | rfl | rfl
      · rfl
      · rcases h2 with h | h | h
        · exact (hαβ.ne h).elim
        · exact ((hαβ.trans hαβ').ne h).elim
        · exact (((hαβ.trans hαβ').trans hβγ').ne h).elim
      · rcases h2 with h | h | h
        · exact ((hαβ.trans hβγ).ne h).elim
        · exact (((hαβ.trans hβγ).trans hαβ').ne h).elim
        · exact ((((hαβ.trans hβγ).trans hαβ').trans hβγ').ne h).elim
    exact Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd, hαeq] using hu')
  · exfalso
    have hval := DFunLike.congr_fun (hw'.symm.trans hv) α
    simp only [Finsupp.add_apply, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
      Finsupp.single_apply, hαβ.ne', (hαβ.trans hβγ).ne', ite_false, add_zero] at hval
    have hsup : ({α', β', γ'} : Finset OmegaOne) = {α, β, γ} := by
      rw [← ab_supp_sum3 R h10 hαβ' hβγ', ← Finsupp.support_neg, ← hv, hws]
    have hmem : α ∈ ({α', β', γ'} : Finset OmegaOne) := hsup.symm ▸ by simp only [
        Finset.mem_insert, Finset.mem_singleton, true_or]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    rcases hmem with rfl | rfl | rfl
    · simp only [ite_true, hαβ'.ne', (hαβ'.trans hβγ').ne', ite_false, add_zero] at hval
      exact h1m1 hval
    · simp only [hαβ'.ne, ite_true, hβγ'.ne', ite_false, zero_add, add_zero] at hval
      exact h1m1 hval
    · simp only [(hαβ'.trans hβγ').ne, hβγ'.ne, ite_true, ite_false, zero_add] at hval
      exact h1m1 hval

private theorem abTouch_neg_e_deg_ge2 (h10 : (1 : R) ≠ 0) (h1m1 : (1 : R) ≠ -1) (α : OmegaOne) :
    ∃ w u₁ u₂ : AbSumW1 R, u₁ ≠ u₂ ∧
      abTouch R 1 (Multiplicative.ofAdd (-abE R α)) w ∧
      abTouch R 1 w u₁ ∧ abTouch R 1 w u₂ := by
  let β := max (Order.succ α) (w1Nat 2)
  let γ := Order.succ β
  have hαβ : α < β := lt_of_lt_of_le (Order.lt_succ α) (le_max_left _ _)
  have hβγ : β < γ := Order.lt_succ β
  have h0β : w1Nat 0 < β :=
    lt_of_lt_of_le (w1Nat_strictMono (by decide : 0 < 2)) (le_max_right _ _)
  have h1β : w1Nat 1 < β :=
    lt_of_lt_of_le (w1Nat_strictMono (by decide : 1 < 2)) (le_max_right _ _)
  let w : AbSumW1 R := Multiplicative.ofAdd (abE R β + abE R γ)
  let u₁ : AbSumW1 R := Multiplicative.ofAdd (-abE R (w1Nat 0))
  let u₂ : AbSumW1 R := Multiplicative.ofAdd (-abE R (w1Nat 1))
  have hne : u₁ ≠ u₂ := fun h ↦ by
    have hEq := DFunLike.congr_fun (congrArg Multiplicative.toAdd h) (w1Nat 0)
    simp only [u₁, u₂, toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
      Finsupp.single_apply, (w1Nat_strictMono (by decide : 0 < 1)).ne', ite_false, neg_zero] at hEq
    exact h10 (neg_eq_zero.mp hEq)
  have hsym : ∀ a b : AbSumW1 R, abTouch R 1 a b → abTouch R 1 b a := fun a b ht ↦
    ⟨ht.2.1, ht.1, ht.2.2.1.symm, by
      classical
      obtain ⟨_, _, _, g, α', β', γ', h1', h2', heq'⟩ := ht
      exact ⟨g, α', β', γ', h1', h2', by rw [← heq']; congr 1; exact Finset.pair_comm _ _⟩⟩
  refine ⟨w, u₁, u₂, hne,
    (abTouch_neg_e_iff R h10 h1m1 α w).mpr ⟨β, γ, hαβ, hβγ, by simp [w]⟩,
    hsym u₁ w ((abTouch_neg_e_iff R h10 h1m1 (w1Nat 0) w).mpr ⟨β, γ, h0β, hβγ, by simp [w]⟩),
    hsym u₂ w ((abTouch_neg_e_iff R h10 h1m1 (w1Nat 1) w).mpr ⟨β, γ, h1β, hβγ, by simp [w]⟩)⟩

private theorem abTouch_rigid (h10 : (1 : R) ≠ 0) (h1m1 : (1 : R) ≠ -1)
    (hgen : Surjective (Int.cast : ℤ → R)) {f : AbSumW1 R ≃ AbSumW1 R}
    (hf : ∀ x y z, abTouch R (f x) (f y) (f z) ↔ abTouch R x y z) (hf1 : f 1 = 1) :
    f = Equiv.refl (AbSumW1 R) := by
  have hstep : ∀ g : AbSumW1 R, ∀ α : OmegaOne,
      f (g * Multiplicative.ofAdd (-abE R α)) = f g * Multiplicative.ofAdd (-abE R α) := by
    intro g
    let φ : AbSumW1 R ≃ AbSumW1 R :=
      (Equiv.mulLeft g).trans (f.trans (Equiv.mulLeft (f g)⁻¹))
    have hφ1 : φ 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, φ]
    have hφ_touch : ∀ x y z, abTouch R (φ x) (φ y) (φ z) ↔ abTouch R x y z := fun x y z ↦ by
      simp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft, abTouch_left, hf]
    have hneg_char : ∀ v : AbSumW1 R,
        (¬({w : AbSumW1 R | abTouch R 1 v w}).Countable ∧
          ∃ w u₁ u₂ : AbSumW1 R, u₁ ≠ u₂ ∧ abTouch R 1 v w ∧ abTouch R 1 w u₁ ∧
            abTouch R 1 w u₂) ↔
        ∃ α : OmegaOne, v = Multiplicative.ofAdd (-abE R α) := by
      intro v
      constructor
      · rintro ⟨hunc, w, u₁, u₂, hne, hvw, hwu1, hwu2⟩
        obtain ⟨α, hv | hv⟩ := (abTouch_uncountable_deg_iff R h10 v).mp hunc
        · exfalso
          have hv' : v = Multiplicative.ofAdd (abE R α) :=
            Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using hv)
          rw [hv'] at hvw
          exact hne ((abTouch_pos_e_deg1 R h10 h1m1 α hvw hwu1).trans
            (abTouch_pos_e_deg1 R h10 h1m1 α hvw hwu2).symm)
        · exact ⟨α, Multiplicative.toAdd.injective (by simpa using hv)⟩
      · rintro ⟨α, rfl⟩
        exact ⟨(abTouch_uncountable_deg_iff R h10 _).mpr ⟨α, Or.inr (by simp)⟩,
          abTouch_neg_e_deg_ge2 R h10 h1m1 α⟩
    have hmap : ∀ α : OmegaOne, ∃ β : OmegaOne,
        φ (Multiplicative.ofAdd (-abE R α)) = Multiplicative.ofAdd (-abE R β) := by
      intro α
      apply (hneg_char _).mp
      have h0 := (hneg_char (Multiplicative.ofAdd (-abE R α))).mpr ⟨α, rfl⟩
      refine ⟨fun hcnt ↦ h0.1 ?_, ?_⟩
      · have hpre : {w | abTouch R 1 (Multiplicative.ofAdd (-abE R α)) w} =
            φ ⁻¹' {w | abTouch R 1 (φ (Multiplicative.ofAdd (-abE R α))) w} := by
          ext w; simp only [mem_ofPred_eq, mem_preimage]
          exact (hφ_touch 1 _ w).symm.trans (by rw [hφ1])
        rw [hpre]; exact hcnt.preimage φ.injective
      · obtain ⟨w, u₁, u₂, hne, h1, h2, h3⟩ := h0.2
        refine ⟨φ w, φ u₁, φ u₂, fun h ↦ hne (φ.injective h), ?_, ?_, ?_⟩
        · rw [← hφ1, hφ_touch]; exact h1
        · rw [← hφ1, hφ_touch]; exact h2
        · rw [← hφ1, hφ_touch]; exact h3
    choose σ hσ using hmap
    have hmap_inv : ∀ β : OmegaOne, ∃ α : OmegaOne,
        φ.symm (Multiplicative.ofAdd (-abE R β)) = Multiplicative.ofAdd (-abE R α) := by
      intro β
      apply (hneg_char _).mp
      have hφs1 : φ.symm 1 = 1 := φ.symm_apply_eq.mpr hφ1.symm
      have hφs_touch : ∀ x y z, abTouch R (φ.symm x) (φ.symm y) (φ.symm z) ↔ abTouch R x y z :=
        fun x y z ↦ by
          have := hφ_touch (φ.symm x) (φ.symm y) (φ.symm z)
          simpa only [Equiv.apply_symm_apply] using this.symm
      have h0 := (hneg_char (Multiplicative.ofAdd (-abE R β))).mpr ⟨β, rfl⟩
      refine ⟨fun hcnt ↦ h0.1 ?_, ?_⟩
      · have hpre : {w | abTouch R 1 (Multiplicative.ofAdd (-abE R β)) w} =
            φ.symm ⁻¹' {w | abTouch R 1 (φ.symm (Multiplicative.ofAdd (-abE R β))) w} := by
          ext w; simp only [mem_ofPred_eq, mem_preimage]
          exact (hφs_touch 1 _ w).symm.trans (by rw [hφs1])
        rw [hpre]; exact hcnt.preimage φ.symm.injective
      · obtain ⟨w, u₁, u₂, hne, h1, h2, h3⟩ := h0.2
        refine ⟨φ.symm w, φ.symm u₁, φ.symm u₂, fun h ↦ hne (φ.symm.injective h), ?_, ?_, ?_⟩
        · rw [← hφs1, hφs_touch]; exact h1
        · rw [← hφs1, hφs_touch]; exact h2
        · rw [← hφs1, hφs_touch]; exact h3
    choose σinv hσinv using hmap_inv
    have hne_negE : ∀ α β : OmegaOne,
        Multiplicative.ofAdd (-abE R α) = Multiplicative.ofAdd (-abE R β) → α = β := by
      intro α β heq
      have h1 := DFunLike.congr_fun (congrArg Multiplicative.toAdd heq) α
      simp only [toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
        Finsupp.single_apply] at h1
      by_contra hne
      simp only [Ne.symm hne, ite_false, neg_zero] at h1
      exact h10 (neg_eq_zero.mp h1)
    have hsub_iff : ∀ α₁ α₂ : OmegaOne,
        (∀ w : AbSumW1 R, abTouch R 1 (Multiplicative.ofAdd (-abE R α₂)) w →
          abTouch R 1 (Multiplicative.ofAdd (-abE R α₁)) w) ↔ α₁ ≤ α₂ := by
      intro α₁ α₂
      constructor
      · intro hsub
        by_contra hnot
        have hlt : α₂ < α₁ := lt_of_not_ge hnot
        let w := Multiplicative.ofAdd (abE R α₁ + abE R (Order.succ α₁))
        have hw2 := (abTouch_neg_e_iff R h10 h1m1 α₂ w).mpr
          ⟨α₁, Order.succ α₁, hlt, Order.lt_succ α₁, by simp [w]⟩
        obtain ⟨β, γ, h1, h2, hw1⟩ := (abTouch_neg_e_iff R h10 h1m1 α₁ w).mp (hsub w hw2)
        have hsup : ({α₁, Order.succ α₁} : Finset OmegaOne) = {β, γ} := by
          rw [← ab_supp_sum2 R h10 (Order.lt_succ α₁), ← ab_supp_sum2 R h10 h2]
          exact congrArg Finsupp.support hw1
        have hmem : α₁ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        rcases hmem with rfl | rfl
        · exact h1.ne rfl
        · exact (h1.trans h2).ne rfl
      · intro hle w hw
        obtain ⟨β, γ, h1, h2, hw'⟩ := (abTouch_neg_e_iff R h10 h1m1 α₂ w).mp hw
        exact (abTouch_neg_e_iff R h10 h1m1 α₁ w).mpr ⟨β, γ, lt_of_le_of_lt hle h1, h2, hw'⟩
    let iso : OmegaOne ≃o OmegaOne :=
      { toFun := σ
        invFun := σinv
        left_inv := fun α ↦ hne_negE _ _ (by rw [← hσinv, ← hσ, Equiv.symm_apply_apply])
        right_inv := fun β ↦ hne_negE _ _ (by rw [← hσ, ← hσinv, Equiv.apply_symm_apply])
        map_rel_iff' := fun {α₁ α₂} ↦ by
          change σ α₁ ≤ σ α₂ ↔ α₁ ≤ α₂
          rw [← hsub_iff (σ α₁) (σ α₂), ← hsub_iff α₁ α₂]
          constructor
          · intro h w hw
            have h1 : abTouch R 1 (φ (Multiplicative.ofAdd (-abE R α₂))) (φ w) := by
              rw [← hφ1, hφ_touch]; exact hw
            rw [hσ α₂] at h1
            have h2 := h (φ w) h1
            rw [← hσ α₁, ← hφ1, hφ_touch] at h2
            exact h2
          · intro h w hw
            rw [← hσ α₂, ← φ.apply_symm_apply w, ← hφ1, hφ_touch] at hw
            have h1 := h (φ.symm w) hw
            rw [← hσ α₁, ← φ.apply_symm_apply w, ← hφ1, hφ_touch]
            exact h1 }
    intro α
    have hfix : σ α = α := w1_iso_eq_id iso α
    have h1 := hσ α
    rw [hfix] at h1
    dsimp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft] at h1
    exact (inv_mul_eq_iff_eq_mul.mp h1)
  have hstep_pos : ∀ g : AbSumW1 R, ∀ α : OmegaOne,
      f (g * Multiplicative.ofAdd (abE R α)) = f g * Multiplicative.ofAdd (abE R α) := by
    intro g α
    have h1 := hstep (g * Multiplicative.ofAdd (abE R α)) α
    have hcancel : g * Multiplicative.ofAdd (abE R α) * Multiplicative.ofAdd (-abE R α) = g :=
      Multiplicative.toAdd.injective (by simp only [ofAdd_neg, mul_inv_cancel_right])
    rw [hcancel] at h1
    have h2 := congrArg (· * Multiplicative.ofAdd (abE R α)) h1
    simpa only [ofAdd_neg, mul_assoc, inv_mul_cancel, mul_one] using h2.symm
  have hstep_int : ∀ (k : ℤ) (g : AbSumW1 R) (α : OmegaOne),
      f (g * Multiplicative.ofAdd (Finsupp.single α (k : R))) =
        f g * Multiplicative.ofAdd (Finsupp.single α (k : R)) := by
    intro k
    induction k using Int.induction_on with
    | zero => intro g α; simp only [Int.cast_zero, Finsupp.single_zero, ofAdd_zero, mul_one]
    | succ n ih =>
      intro g α
      have h1 : Finsupp.single α (((n : ℤ) + 1 : ℤ) : R) =
          Finsupp.single α ((n : ℤ) : R) + abE R α := by
        simp only [Int.cast_add, Int.cast_natCast, Int.cast_one, Finsupp.single_add, abE]
      rw [h1, ofAdd_add, ← mul_assoc, hstep_pos, ih, mul_assoc]
    | pred n ih =>
      intro g α
      have h1 : Finsupp.single α ((-(n : ℤ) - 1 : ℤ) : R) =
          Finsupp.single α ((-(n : ℤ) : ℤ) : R) + -abE R α := by
        simp only [sub_eq_add_neg, Int.reduceNeg, Int.cast_add, Int.cast_neg, Int.cast_natCast,
            Int.cast_one, Finsupp.single_add, Finsupp.single_neg, abE]
      rw [h1, ofAdd_add, ← mul_assoc, hstep, ih, mul_assoc]
  refine Equiv.ext fun x ↦ ?_
  have hadd : ∀ y : OmegaOne →₀ R, f (Multiplicative.ofAdd y) = Multiplicative.ofAdd y := by
    intro y
    induction y using Finsupp.induction with
    | zero => exact hf1
    | single_add α r y _ _ ih =>
      obtain ⟨k, rfl⟩ := hgen r
      have h1 : Multiplicative.ofAdd (Finsupp.single α (k : R) + y) =
          Multiplicative.ofAdd y * Multiplicative.ofAdd (Finsupp.single α (k : R)) := by
        rw [add_comm, ofAdd_add]
      rw [h1, hstep_int k, ih]
  simpa only [Equiv.refl_apply, ofAdd_toAdd] using hadd (Multiplicative.toAdd x)

private def AbSumW1Data [Countable R] (h10 : (1 : R) ≠ 0) (h1m1 : (1 : R) ≠ -1)
    (hgen : Surjective (Int.cast : ℤ → R)) : OmegaOneHyperData where
  G := AbSumW1 R
  instGroup := inferInstance
  instDecEq := Classical.decEq _
  card_eq := by
    have : Nontrivial R := ⟨⟨1, 0, h10⟩⟩
    exact (Cardinal.mk_congr Multiplicative.toAdd).trans (card_finsupp_eq_aleph1 (R := R))
  Touch := abTouch R
  touch_ne := fun _ _ _ h ↦ ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 := fun _ _ _ ⟨h1, h2, h3, g, α, β, γ, hαβ, hβγ, heq⟩ ↦
    ⟨h1.symm, h3, h2, g, α, β, γ, hαβ, hβγ, by classical rw [← heq]; exact Finset.insert_comm _ _ _⟩
  touch_symm23 := fun _ _ _ ⟨h1, h2, h3, g, α, β, γ, hαβ, hβγ, heq⟩ ↦
    ⟨h2, h1, h3.symm, g, α, β, γ, hαβ, hβγ, by
      classical rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
  touch_left := abTouch_left R
  touch_right := fun g a b c ↦ by
    rw [mul_comm a g, mul_comm b g, mul_comm c g]
    exact abTouch_left R g a b c
  connected := fun P hstep x y ↦ by
    have hP0 : ∀ z : OmegaOne →₀ R, P (Multiplicative.ofAdd z) ↔ P 1 := by
      have hstep_e : ∀ (u : AbSumW1 R) (α : OmegaOne),
          P (u * Multiplicative.ofAdd (abE R α)) ↔ P u := fun u α ↦
        (hstep u (u * Multiplicative.ofAdd (abE R α))
          ⟨u * Multiplicative.ofAdd (abE R α + abE R (Order.succ α) +
              abE R (Order.succ (Order.succ α))), by
            have := (abTouch_left R u _ _ _).mpr
              (abTouch_mk R h10 (Order.lt_succ α) (Order.lt_succ (Order.succ α)))
            simpa only [mul_one] using this⟩).symm
      have hstep_int : ∀ (k : ℤ) (u : AbSumW1 R) (α : OmegaOne),
          P (u * Multiplicative.ofAdd (Finsupp.single α (k : R))) ↔ P u := by
        intro k
        induction k using Int.induction_on with
        | zero => intro u α; simp only [Int.cast_zero, Finsupp.single_zero, ofAdd_zero, mul_one]
        | succ n ih =>
          intro u α
          have h1 : Finsupp.single α (((n : ℤ) + 1 : ℤ) : R) =
              Finsupp.single α ((n : ℤ) : R) + abE R α := by simp only [Int.cast_add,
                  Int.cast_natCast, Int.cast_one, Finsupp.single_add, abE]
          rw [h1, ofAdd_add, ← mul_assoc, hstep_e, ih]
        | pred n ih =>
          intro u α
          have h1 : Finsupp.single α ((-(n : ℤ) : ℤ) : R) =
              Finsupp.single α ((-(n : ℤ) - 1 : ℤ) : R) + abE R α := by
            simp only [Int.cast_neg, Int.cast_natCast, Finsupp.single_neg, Int.cast_sub,
                Int.cast_one, Finsupp.single_sub, abE, sub_add_cancel]
          have h2 := hstep_e
            (u * Multiplicative.ofAdd (Finsupp.single α ((-(n : ℤ) - 1 : ℤ) : R))) α
          rw [mul_assoc, ← ofAdd_add, ← h1] at h2
          exact h2.symm.trans (ih u α)
      intro z
      induction z using Finsupp.induction with
      | zero => rfl
      | single_add α r y _ _ ih =>
        obtain ⟨k, rfl⟩ := hgen r
        have h1 : Multiplicative.ofAdd (Finsupp.single α (k : R) + y) =
            Multiplicative.ofAdd y * Multiplicative.ofAdd (Finsupp.single α (k : R)) := by
          rw [add_comm, ofAdd_add]
        rw [h1, hstep_int, ih]
    exact (hP0 (Multiplicative.toAdd x)).trans (hP0 (Multiplicative.toAdd y)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty 1
  avoid_comm := fun D hD T ↦ by
    let S : Set OmegaOne :=
      (⋃ d ∈ D, ((Multiplicative.toAdd d).support : Set OmegaOne)) ∪
      (⋃ t ∈ T, ((Multiplicative.toAdd t).support : Set OmegaOne))
    have hScnt : S.Countable :=
      (hD.biUnion fun d _ ↦ Finset.countable_toSet _).union
        ((Finset.countable_toSet T).biUnion fun t _ ↦ Finset.countable_toSet _)
    obtain ⟨M0, hM0⟩ := w1_strict_bound hScnt
    let M1 := Order.succ M0
    let M2 := Order.succ M1
    let M3 := Order.succ M2
    have h01 : M0 < M1 := Order.lt_succ M0
    have h12 : M1 < M2 := Order.lt_succ M1
    have h23 : M2 < M3 := Order.lt_succ M2
    let w' : OmegaOne →₀ R := abE R M0 + abE R M1 + abE R M2 + abE R M3
    let w : AbSumW1 R := Multiplicative.ofAdd w'
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
        4 ≤ (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support.card := by
      intro t ht d hd
      have hsub : ({M0, M1, M2, M3} : Finset OmegaOne) ⊆
          (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support := by
        intro α hα
        have hlt : ∀ u ∈ D, α ∉ (Multiplicative.toAdd u).support := fun u hu hmem ↦
          not_lt_of_ge (by
            simp only [Finset.mem_insert, Finset.mem_singleton] at hα
            rcases hα with rfl | rfl | rfl | rfl
            · exact le_rfl
            · exact h01.le
            · exact (h01.trans h12).le
            · exact ((h01.trans h12).trans h23).le)
            (hM0 α (Or.inl (mem_biUnion hu hmem)))
        have hltT : α ∉ (Multiplicative.toAdd t).support := fun hmem ↦
          not_lt_of_ge (by
            simp only [Finset.mem_insert, Finset.mem_singleton] at hα
            rcases hα with rfl | rfl | rfl | rfl
            · exact le_rfl
            · exact h01.le
            · exact (h01.trans h12).le
            · exact ((h01.trans h12).trans h23).le)
            (hM0 α (Or.inr (mem_biUnion ht hmem)))
        have hd0 : Multiplicative.toAdd d α = 0 :=
          Finsupp.notMem_support_iff.mp (hlt d hd)
        have ht0 : Multiplicative.toAdd t α = 0 :=
          Finsupp.notMem_support_iff.mp hltT
        rw [Finsupp.mem_support_iff]
        simp only [Finsupp.sub_apply, toAdd_mul, Finsupp.add_apply, hd0, ht0, zero_add,
          zero_sub, neg_ne_zero, w, toAdd_ofAdd, w', abE, Finsupp.single_apply]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hα
        rcases hα with rfl | rfl | rfl | rfl
        · simp only [↓reduceIte, h01.ne', add_zero, (h01.trans h12).ne',
            ((h01.trans h12).trans h23).ne', ne_eq, h10, not_false_eq_true]
        · simp only [h01.ne, ↓reduceIte, zero_add, h12.ne', add_zero, (h12.trans h23).ne', ne_eq,
            h10, not_false_eq_true]
        · simp only [(h01.trans h12).ne, ↓reduceIte, h12.ne, add_zero, zero_add, h23.ne', ne_eq,
            h10, not_false_eq_true]
        · simp only [((h01.trans h12).trans h23).ne, ↓reduceIte, (h12.trans h23).ne, add_zero,
            h23.ne, zero_add, ne_eq, h10, not_false_eq_true]
      have h4 : ({M0, M1, M2, M3} : Finset OmegaOne).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp [h01.ne, (h01.trans h12).ne,
            ((h01.trans h12).trans h23).ne]),
          Finset.card_insert_of_notMem (by simp [h12.ne, (h12.trans h23).ne]),
          Finset.card_pair h23.ne]
      exact h4 ▸ Finset.card_le_card hsub
    refine ⟨w, fun t _ ↦ mul_comm t w,
      fun t ht hm ↦ by
        have := hcard4 t ht (t * w) hm
        rw [sub_self, Finsupp.support_zero, Finset.card_empty] at this; omega,
      fun _ _ h ↦ h,
      fun t₁ ht₁ _ _ d hd htouch ↦ by
        have h1 := abTouch_diff_card_le3 R h10 (by
          classical
          obtain ⟨h1, h2, h3, g, α, β, γ, hαβ, hβγ, heq⟩ := htouch
          exact ⟨h2, h1, h3.symm, g, α, β, γ, hαβ, hβγ, by
            rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩)
        have h2 := hcard4 t₁ ht₁ d hd
        omega,
      fun t ht d₁ hd₁ _ _ htouch ↦ by
        have h1 := abTouch_diff_card_le3 R h10 htouch
        have h2 := hcard4 t ht d₁ hd₁
        omega⟩
  KillIdx := Empty
  card_kill := by simp only [mk_eq_zero, zero_le]
  Kills := fun i _ ↦ i.elim
  catch_all := fun f hf hf1 hne ↦ (hne (abTouch_rigid R h10 h1m1 hgen hf hf1)).elim
  kill_step := fun i _ _ _ ↦ i.elim

end AbSumW1

/-! ### Part 2B: `ω₁`-direct sum `⨁_{ω₁} S₃` (`S3SumW1`) -/

private abbrev S3 := Equiv.Perm (Fin 3)

private abbrev IsTransp (σ : S3) : Prop := σ ≠ 1 ∧ σ * σ = 1

private theorem isTransp_conj (π σ : S3) : IsTransp (π⁻¹ * σ * π) ↔ IsTransp σ := by
  revert π σ; decide

private theorem isTransp_swap01 : IsTransp (Equiv.swap (0 : Fin 3) 1) := by decide

private theorem isTransp_three :
    ∃ σ₁ σ₂ σ₃ : S3, σ₁ ≠ σ₂ ∧ σ₁ ≠ σ₃ ∧ σ₂ ≠ σ₃ ∧
      IsTransp σ₁ ∧ IsTransp σ₂ ∧ IsTransp σ₃ :=
  ⟨Equiv.swap 0 1, Equiv.swap 0 2, Equiv.swap 1 2, by decide⟩

private theorem s3_gen_transp (σ : S3) :
    σ = 1 ∨ IsTransp σ ∨ ∃ τ₁ τ₂, IsTransp τ₁ ∧ IsTransp τ₂ ∧ σ = τ₁ * τ₂ := by
  revert σ; decide

private theorem s3_pow_six (σ : S3) : σ ^ 6 = 1 := by
  revert σ; decide

private theorem s3_nonabelian : ∃ a b : S3, a * b ≠ b * a :=
  ⟨Equiv.swap 0 1, Equiv.swap 1 2, by decide⟩

private abbrev S3SumW1 : Type := {f : OmegaOne → S3 // {α : OmegaOne | f α ≠ 1}.Finite}

private instance : Group S3SumW1 where
  mul f g := ⟨fun α ↦ f.val α * g.val α,
    (f.property.union g.property).subset fun α h ↦ by
      by_contra hnot
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hnot
      exact h (by change f.val α * g.val α = 1; rw [hnot.1, hnot.2, mul_one])⟩
  one := ⟨fun _ ↦ 1, by simp only [ne_eq, not_true_eq_false, ofPred_false, finite_empty]⟩
  inv f := ⟨fun α ↦ (f.val α)⁻¹,
    f.property.subset fun α h ↦ fun h1 ↦ h (by change (f.val α)⁻¹ = 1; rw [h1, inv_one])⟩
  mul_assoc a b c := Subtype.ext (funext fun α ↦ mul_assoc (a.val α) (b.val α) (c.val α))
  one_mul a := Subtype.ext (funext fun α ↦ one_mul (a.val α))
  mul_one a := Subtype.ext (funext fun α ↦ mul_one (a.val α))
  inv_mul_cancel a := Subtype.ext (funext fun α ↦ inv_mul_cancel (a.val α))

private def s3wSupp (x : S3SumW1) : Finset OmegaOne := x.property.toFinset

private theorem mem_s3wSupp {x : S3SumW1} {α : OmegaOne} : α ∈ s3wSupp x ↔ x.val α ≠ 1 :=
  Set.Finite.mem_toFinset _

private def s3wSingle (α : OmegaOne) (σ : S3) : S3SumW1 :=
  ⟨fun β ↦ if β = α then σ else 1,
    (Set.finite_singleton α).subset fun β hβ ↦ by
      by_contra hne
      exact hβ (by simp only [Set.mem_singleton_iff.not.mp hne, ↓reduceIte])⟩

private theorem s3wSingle_apply (α : OmegaOne) (σ : S3) (β : OmegaOne) :
    (s3wSingle α σ).val β = if β = α then σ else 1 := rfl

private theorem s3wSingle_one (α : OmegaOne) : s3wSingle α 1 = 1 :=
  Subtype.ext (funext fun β ↦ by simp only [ne_eq, s3wSingle_apply, ite_self]; rfl)

private theorem s3wSingle_mul_same (α : OmegaOne) (σ τ : S3) :
    s3wSingle α σ * s3wSingle α τ = s3wSingle α (σ * τ) :=
  Subtype.ext (funext fun β ↦ by
    change (if β = α then σ else 1) * (if β = α then τ else 1) = if β = α then σ * τ else 1
    split_ifs <;> simp)

private theorem s3wSingle_inv (α : OmegaOne) (σ : S3) : (s3wSingle α σ)⁻¹ = s3wSingle α σ⁻¹ :=
  Subtype.ext (funext fun β ↦ by
    change (if β = α then σ else 1)⁻¹ = if β = α then σ⁻¹ else 1
    split_ifs <;> simp)

private theorem s3wSingle_comm {α β : OmegaOne} (hne : α ≠ β) (σ τ : S3) :
    s3wSingle α σ * s3wSingle β τ = s3wSingle β τ * s3wSingle α σ :=
  Subtype.ext (funext fun γ ↦ by
    change (if γ = α then σ else 1) * (if γ = β then τ else 1) =
      (if γ = β then τ else 1) * (if γ = α then σ else 1)
    by_cases h1 : γ = α <;> by_cases h2 : γ = β <;> simp_all)

private theorem s3wSingle_conj (h : S3SumW1) (α : OmegaOne) (σ : S3) :
    h⁻¹ * s3wSingle α σ * h = s3wSingle α ((h.val α)⁻¹ * σ * h.val α) :=
  Subtype.ext (funext fun β ↦ by
    change (h.val β)⁻¹ * (if β = α then σ else 1) * h.val β =
      if β = α then (h.val α)⁻¹ * σ * h.val α else 1
    split_ifs with hβα
    · subst hβα; rfl
    · simp only [ne_eq, mul_one, inv_mul_cancel])

private theorem s3wSupp_one : s3wSupp 1 = ∅ := by
  ext α; simp only [mem_s3wSupp, ne_eq, Finset.notMem_empty, iff_false, Decidable.not_not]; rfl

private theorem s3wSupp_single {α : OmegaOne} {σ : S3} (hσ : σ ≠ 1) :
    s3wSupp (s3wSingle α σ) = {α} := by
  ext β
  simp only [mem_s3wSupp, s3wSingle_apply, Finset.mem_singleton]
  split_ifs with h
  · simp only [ne_eq, hσ, not_false_eq_true, h]
  · simp only [ne_eq, not_true_eq_false, h]

private theorem s3wSupp_prod2 {β γ : OmegaOne} (hβγ : β < γ) {τ ρ : S3}
    (hτ : τ ≠ 1) (hρ : ρ ≠ 1) :
    s3wSupp (s3wSingle β τ * s3wSingle γ ρ) = {β, γ} := by
  ext δ
  simp only [mem_s3wSupp, Finset.mem_insert, Finset.mem_singleton]
  change (if δ = β then τ else 1) * (if δ = γ then ρ else 1) ≠ 1 ↔ _
  by_cases h1 : δ = β
  · subst h1; simp only [↓reduceIte, hβγ.ne, mul_one, ne_eq, hτ, not_false_eq_true, or_false]
  · by_cases h2 : δ = γ
    · subst h2; simp only [hβγ.ne', ↓reduceIte, one_mul, ne_eq, hρ, not_false_eq_true, or_true]
    · simp only [h1, ↓reduceIte, h2, mul_one, ne_eq, not_true_eq_false, or_self]

private theorem s3wSupp_prod3 {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ) {σ τ ρ : S3}
    (hσ : σ ≠ 1) (hτ : τ ≠ 1) (hρ : ρ ≠ 1) :
    s3wSupp (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) = {α, β, γ} := by
  ext δ
  simp only [mem_s3wSupp, Finset.mem_insert, Finset.mem_singleton]
  change (if δ = α then σ else 1) * (if δ = β then τ else 1) *
    (if δ = γ then ρ else 1) ≠ 1 ↔ _
  by_cases h1 : δ = α
  · subst h1; simp only [↓reduceIte, hαβ.ne, mul_one, (hαβ.trans hβγ).ne, ne_eq, hσ,
      not_false_eq_true, or_self, or_false]
  · by_cases h2 : δ = β
    · subst h2; simp only [hαβ.ne', ↓reduceIte, one_mul, hβγ.ne, mul_one, ne_eq, hτ,
        not_false_eq_true, or_false, or_true]
    · by_cases h3 : δ = γ
      · subst h3; simp only [(hαβ.trans hβγ).ne', ↓reduceIte, hβγ.ne', mul_one, one_mul, ne_eq, hρ,
          not_false_eq_true, or_true]
      · simp only [h1, ↓reduceIte, h2, mul_one, h3, ne_eq, not_true_eq_false, or_self]

private theorem s3wCard_prod2 {β γ : OmegaOne} (hβγ : β < γ) {τ ρ : S3}
    (hτ : τ ≠ 1) (hρ : ρ ≠ 1) :
    (s3wSupp (s3wSingle β τ * s3wSingle γ ρ)).card = 2 := by
  rw [s3wSupp_prod2 hβγ hτ hρ, Finset.card_pair hβγ.ne]

private theorem s3wCard_prod3 {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ) {σ τ ρ : S3}
    (hσ : σ ≠ 1) (hτ : τ ≠ 1) (hρ : ρ ≠ 1) :
    (s3wSupp (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ)).card = 3 := by
  rw [s3wSupp_prod3 hαβ hβγ hσ hτ hρ,
    Finset.card_insert_of_notMem (by simp [hαβ.ne, (hαβ.trans hβγ).ne]),
    Finset.card_pair hβγ.ne]

private theorem card_s3SumW1 : #S3SumW1 = Cardinal.aleph 1 := by
  classical
  have hprod : #(OmegaOne × S3) = Cardinal.aleph 1 := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, w1_mk]
    apply le_antisymm
    · have hfin : #S3 ≤ Cardinal.aleph 1 :=
        (Cardinal.lt_aleph0_of_finite S3).le.trans (Cardinal.aleph0_le_aleph 1)
      exact (mul_le_mul_of_nonneg_left hfin zero_le).trans
        (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
    · have h1 : (1 : Cardinal) ≤ #S3 := Cardinal.one_le_iff_ne_zero.mpr (Cardinal.mk_ne_zero S3)
      calc Cardinal.aleph 1 = Cardinal.aleph 1 * 1 := (mul_one _).symm
        _ ≤ Cardinal.aleph 1 * #S3 := mul_le_mul_of_nonneg_left h1 zero_le
  apply le_antisymm
  · rw [← card_finset_eq_aleph1 hprod]
    refine Cardinal.mk_le_of_injective
      (f := fun x : S3SumW1 ↦ (s3wSupp x).image fun α ↦ (α, x.val α)) ?_
    intro x y h
    dsimp only at h
    refine Subtype.ext (funext fun α ↦ ?_)
    by_cases hx : x.val α = 1
    · by_cases hy : y.val α = 1
      · exact hx.trans hy.symm
      · have hm : (α, y.val α) ∈ (s3wSupp y).image fun β ↦ (β, y.val β) :=
          Finset.mem_image.mpr ⟨α, mem_s3wSupp.mpr hy, rfl⟩
        rw [← h] at hm
        obtain ⟨β, _, hp⟩ := Finset.mem_image.mp hm
        obtain ⟨rfl, hv⟩ := Prod.mk.inj hp
        exact absurd (hv.symm.trans hx) hy
    · have hm : (α, x.val α) ∈ (s3wSupp x).image fun β ↦ (β, x.val β) :=
        Finset.mem_image.mpr ⟨α, mem_s3wSupp.mpr hx, rfl⟩
      rw [h] at hm
      obtain ⟨β, _, hp⟩ := Finset.mem_image.mp hm
      obtain ⟨rfl, hv⟩ := Prod.mk.inj hp
      exact hv.symm
  · rw [← w1_mk]
    refine Cardinal.mk_le_of_injective
      (f := fun α : OmegaOne ↦ s3wSingle α (Equiv.swap 0 1)) fun α₁ α₂ h ↦ ?_
    have hv := congrArg (fun x : S3SumW1 ↦ x.val α₁) h
    simp only [s3wSingle_apply, ite_true] at hv
    by_contra hne
    simp only [hne, ite_false] at hv
    exact isTransp_swap01.1 hv

open scoped Classical in
private def s3wEdge (u v w : S3SumW1) : Prop :=
  ∃ (g : S3SumW1) (α β γ : OmegaOne) (σ τ ρ : S3),
    α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
    ({u, v, w} : Finset S3SumW1) =
      {g, g * s3wSingle α σ, g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ}

private def s3wTouch (a b c : S3SumW1) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ s3wEdge a b c

private theorem s3wTouch_left (h a b c : S3SumW1) :
    s3wTouch (h * a) (h * b) (h * c) ↔ s3wTouch a b c := by
  classical
  have hedge : s3wEdge (h * a) (h * b) (h * c) ↔ s3wEdge a b c := by
    constructor
    · rintro ⟨g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, heq⟩
      refine ⟨h⁻¹ * g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3SumW1, h * w = p ↔ w = h⁻¹ * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_left], fun hp ↦ by rw [hp, mul_inv_cancel_left]⟩
      simpa only [mul_assoc, hmul, inv_mul_cancel_left] using hw
    · rintro ⟨g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, heq⟩
      refine ⟨h * g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h⁻¹ * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3SumW1, h⁻¹ * w = p ↔ w = h * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_left], fun hp ↦ by rw [hp, inv_mul_cancel_left]⟩
      simpa only [mul_assoc, hmul] using hw
  simp only [s3wTouch, ne_eq, mul_right_inj, hedge]

private theorem s3wTouch_right (h a b c : S3SumW1) :
    s3wTouch (a * h) (b * h) (c * h) ↔ s3wTouch a b c := by
  classical
  have hedge : s3wEdge (a * h) (b * h) (c * h) ↔ s3wEdge a b c := by
    constructor
    · rintro ⟨g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, heq⟩
      refine ⟨g * h⁻¹, α, β, γ,
        h.val α * σ * (h.val α)⁻¹, h.val β * τ * (h.val β)⁻¹, h.val γ * ρ * (h.val γ)⁻¹,
        h1, h2, by simpa only [ne_eq, inv_inv] using (isTransp_conj (h.val α)⁻¹ σ).mpr hσ,
        by simpa only [ne_eq, inv_inv] using (isTransp_conj (h.val β)⁻¹ τ).mpr hτ,
        by simpa only [ne_eq, inv_inv] using (isTransp_conj (h.val γ)⁻¹ ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3SumW1, w * h = p ↔ w = p * h⁻¹ := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_right], fun hp ↦ by rw [hp, inv_mul_cancel_right]⟩
      have hconj : ∀ (δ : OmegaOne) (μ : S3),
          h * s3wSingle δ μ * h⁻¹ = s3wSingle δ (h.val δ * μ * (h.val δ)⁻¹) := fun δ μ ↦ by
        have hc := s3wSingle_conj h⁻¹ δ μ
        have hi : (h⁻¹).val δ = (h.val δ)⁻¹ := rfl
        rw [inv_inv, hi, inv_inv] at hc; exact hc
      have he1 : g * h⁻¹ * s3wSingle α (h.val α * σ * (h.val α)⁻¹) = g * s3wSingle α σ * h⁻¹ := by
        rw [← hconj α σ]; group
      have he2 : g * h⁻¹ * s3wSingle α (h.val α * σ * (h.val α)⁻¹) *
          s3wSingle β (h.val β * τ * (h.val β)⁻¹) * s3wSingle γ (h.val γ * ρ * (h.val γ)⁻¹) =
          g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ * h⁻¹ := by
        rw [← hconj α σ, ← hconj β τ, ← hconj γ ρ]; group
      rw [he2, he1]
      simpa only [hmul, mul_inv_cancel_right] using hw
    · rintro ⟨g, α, β, γ, σ, τ, ρ, h1, h2, hσ, hτ, hρ, heq⟩
      refine ⟨g * h, α, β, γ,
        (h.val α)⁻¹ * σ * h.val α, (h.val β)⁻¹ * τ * h.val β, (h.val γ)⁻¹ * ρ * h.val γ,
        h1, h2, (isTransp_conj (h.val α) σ).mpr hσ,
        (isTransp_conj (h.val β) τ).mpr hτ, (isTransp_conj (h.val γ) ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h⁻¹)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3SumW1, w * h⁻¹ = p ↔ w = p * h := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_right], fun hp ↦ by rw [hp, mul_inv_cancel_right]⟩
      have he1 : g * h * s3wSingle α ((h.val α)⁻¹ * σ * h.val α) = g * s3wSingle α σ * h := by
        rw [← s3wSingle_conj h α σ]; group
      have he2 : g * h * s3wSingle α ((h.val α)⁻¹ * σ * h.val α) *
          s3wSingle β ((h.val β)⁻¹ * τ * h.val β) * s3wSingle γ ((h.val γ)⁻¹ * ρ * h.val γ) =
          g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ * h := by
        rw [← s3wSingle_conj h α σ, ← s3wSingle_conj h β τ, ← s3wSingle_conj h γ ρ]; group
      rw [he2, he1]
      simpa only [hmul] using hw
  simp only [s3wTouch, ne_eq, mul_left_inj, hedge]

private theorem s3wTouch_mk_13 {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ)
    {σ τ ρ : S3} (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    s3wTouch 1 (s3wSingle α σ) (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) := by
  classical
  have hc1 := s3wSupp_single (α := α) hσ.1
  have hc3 := s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_,
    1, α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by simp only [one_mul]⟩
  · have := congrArg (fun x ↦ (s3wSupp x).card) h
    rw [s3wSupp_one, hc1, Finset.card_empty, Finset.card_singleton] at this; omega
  · have := congrArg (fun x ↦ (s3wSupp x).card) h
    rw [s3wSupp_one, Finset.card_empty, hc3] at this; omega
  · have := congrArg (fun x ↦ (s3wSupp x).card) h
    rw [hc1, Finset.card_singleton, hc3] at this; omega

private theorem s3wTouch_mk_12 {α β γ : OmegaOne} (hαβ : α < β) (hβγ : β < γ)
    {σ τ ρ : S3} (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    s3wTouch 1 (s3wSingle α σ) (s3wSingle β τ * s3wSingle γ ρ) := by
  classical
  have ht := (s3wTouch_left (s3wSingle α σ) _ _ _).mpr (s3wTouch_mk_13 hαβ hβγ hσ hτ hρ)
  have h1 : s3wSingle α σ * 1 = s3wSingle α σ := mul_one _
  have h2 : s3wSingle α σ * s3wSingle α σ = 1 := by
    rw [s3wSingle_mul_same, hσ.2, s3wSingle_one]
  have h3 : s3wSingle α σ * (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) =
      s3wSingle β τ * s3wSingle γ ρ := by
    rw [← mul_assoc, ← mul_assoc, s3wSingle_mul_same, hσ.2, s3wSingle_one, one_mul]
  rw [h1, h2, h3] at ht
  obtain ⟨hne1, hne2, hne3, g, α', β', γ', σ', τ', ρ', h1', h2', hσ', hτ', hρ', heq⟩ := ht
  exact ⟨hne1.symm, hne3, hne2, g, α', β', γ', σ', τ', ρ', h1', h2', hσ', hτ', hρ', by
    rw [← heq]; exact Finset.insert_comm _ _ _⟩

private theorem s3wTouch_diff_cases {v w : S3SumW1} (ht : s3wTouch 1 v w) :
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle α σ ∧ w = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) ∨
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle α σ ∧ w = s3wSingle β τ * s3wSingle γ ρ) ∨
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle β τ * s3wSingle γ ρ ∧ w = s3wSingle α σ) ∨
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle β τ * s3wSingle γ ρ ∧
      w = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) ∨
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ ∧ w = s3wSingle α σ) ∨
    (∃ α β γ σ τ ρ, α < β ∧ β < γ ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
      v = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ ∧
      w = s3wSingle β τ * s3wSingle γ ρ) := by
  classical
  obtain ⟨h1v, h1w, hvw, g, α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, heq⟩ := ht
  have h1m : (1 : S3SumW1) ∈
      ({g, g * s3wSingle α σ, g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ} : Finset _) := by
    rw [← heq]; simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
  have hvm : v ∈
      ({g, g * s3wSingle α σ, g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ} : Finset _) := by
    rw [← heq]; simp only [Finset.mem_insert, Finset.mem_singleton, true_or, or_true]
  have hwm : w ∈
      ({g, g * s3wSingle α σ, g * s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ} : Finset _) := by
    rw [← heq]; simp only [Finset.mem_insert, Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at h1m hvm hwm
  have hs2 : s3wSingle α σ * s3wSingle α σ = 1 := by rw [s3wSingle_mul_same, hσ.2, s3wSingle_one]
  have ht2 : s3wSingle β τ * s3wSingle β τ = 1 := by rw [s3wSingle_mul_same, hτ.2, s3wSingle_one]
  have hr2 : s3wSingle γ ρ * s3wSingle γ ρ = 1 := by rw [s3wSingle_mul_same, hρ.2, s3wSingle_one]
  have hprod3_sq : (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) *
      (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) = 1 := by
    refine Subtype.ext (funext fun δ ↦ ?_)
    change (if δ = α then σ else 1) * (if δ = β then τ else 1) * (if δ = γ then ρ else 1) *
      ((if δ = α then σ else 1) * (if δ = β then τ else 1) * (if δ = γ then ρ else 1)) = 1
    by_cases h1 : δ = α
    · subst h1; simp only [↓reduceIte, hαβ.ne, mul_one, (hαβ.trans hβγ).ne, hσ.2]
    · by_cases h2 : δ = β
      · subst h2; simp only [hαβ.ne', ↓reduceIte, one_mul, hβγ.ne, mul_one, hτ.2]
      · by_cases h3 : δ = γ
        · subst h3; simp only [(hαβ.trans hβγ).ne', ↓reduceIte, hβγ.ne', mul_one, one_mul, hρ.2]
        · simp only [h1, ↓reduceIte, h2, mul_one, h3]
  have hprod3_a : (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) * s3wSingle α σ =
      s3wSingle β τ * s3wSingle γ ρ := by
    refine Subtype.ext (funext fun δ ↦ ?_)
    change (if δ = α then σ else 1) * (if δ = β then τ else 1) * (if δ = γ then ρ else 1) *
      (if δ = α then σ else 1) = (if δ = β then τ else 1) * (if δ = γ then ρ else 1)
    by_cases h1 : δ = α
    · subst h1; simp only [↓reduceIte, hαβ.ne, mul_one, (hαβ.trans hβγ).ne, hσ.2]
    · simp only [h1, ↓reduceIte, mul_ite, one_mul, mul_one, ite_mul]
  rcases h1m with h1 | h1 | h1 <;> rcases hvm with hv | hv | hv <;> rcases hwm with hw | hw | hw
  all_goals try exact (h1v (h1.trans hv.symm)).elim
  all_goals try exact (h1w (h1.trans hw.symm)).elim
  all_goals try exact (hvw (hv.trans hw.symm)).elim
  · left
    exact ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by rw [hv, ← h1, one_mul],
      by rw [hw, ← h1, one_mul]⟩
  · right; right; right; right; left
    exact ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by rw [hv, ← h1, one_mul],
      by rw [hw, ← h1, one_mul]⟩
  · right; left
    have hg : g = s3wSingle α σ := by
      have := congrArg (· * s3wSingle α σ) h1
      simpa only [mul_assoc, hs2, mul_one, one_mul] using this.symm
    refine ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by rw [hv, hg], ?_⟩
    rw [hw, hg, hs2, one_mul]
  · right; right; left
    have hg : g = s3wSingle α σ := by
      have := congrArg (· * s3wSingle α σ) h1
      simpa only [mul_assoc, hs2, mul_one, one_mul] using this.symm
    refine ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, ?_, by rw [hw, hg]⟩
    rw [hv, hg, hs2, one_mul]
  · right; right; right; right; right
    have hg : g = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ := by
      have h' : g * (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) = 1 := by
        simpa only [mul_assoc] using h1.symm
      have h'' := congrArg (· * (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ)) h'
      rwa [mul_assoc, hprod3_sq, mul_one, one_mul] at h''
    exact ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by rw [hv, hg], by rw [hw, hg, hprod3_a]⟩
  · right; right; right; left
    have hg : g = s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ := by
      have h' : g * (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ) = 1 := by
        simpa only [mul_assoc] using h1.symm
      have h'' := congrArg (· * (s3wSingle α σ * s3wSingle β τ * s3wSingle γ ρ)) h'
      rwa [mul_assoc, hprod3_sq, mul_one, one_mul] at h''
    exact ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, by rw [hv, hg, hprod3_a], by rw [hw, hg]⟩

private theorem s3wTouch_diff_card_le3 {a b c : S3SumW1} (ht : s3wTouch a b c) :
    (s3wSupp (a⁻¹ * b)).card ≤ 3 := by
  have ht' : s3wTouch 1 (a⁻¹ * b) (a⁻¹ * c) := by
    simpa only [inv_mul_cancel] using (s3wTouch_left a⁻¹ a b c).mpr ht
  rcases s3wTouch_diff_cases ht' with
    ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
    ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
    ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
    ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
    ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩ |
    ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩
  · rw [hv, s3wSupp_single hσ.1, Finset.card_singleton]; omega
  · rw [hv, s3wSupp_single hσ.1, Finset.card_singleton]; omega
  · rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1]; omega
  · rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1]; omega
  · rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1]
  · rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1]

private theorem s3wTouch_card3_deg_le2 {v : S3SumW1} (hc3 : (s3wSupp v).card = 3)
    (hmin : (s3wSupp v).Nonempty := Finset.card_pos.mp (by omega)) :
    let α₀ := (s3wSupp v).min' hmin
    ∀ w : S3SumW1, s3wTouch 1 v w →
      w = s3wSingle α₀ (v.val α₀) ∨ w = s3wSingle α₀ (v.val α₀) * v := by
  intro α₀ w hw
  rcases s3wTouch_diff_cases hw with
    ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
    ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
    ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
    ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
    ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, hw'⟩ |
    ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, hw'⟩
  · rw [hv, s3wSupp_single hσ.1, Finset.card_singleton] at hc3; omega
  · rw [hv, s3wSupp_single hσ.1, Finset.card_singleton] at hc3; omega
  · rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1] at hc3; omega
  · rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1] at hc3; omega
  · have hsup : s3wSupp v = {α, β, γ} := hv ▸ s3wSupp_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1
    have hαeq : α₀ = α := by
      have h1 : α₀ ∈ ({α, β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hmin
      have h2 : α₀ ≤ α := Finset.min'_le _ α (by rw [hsup]; simp)
      simp only [Finset.mem_insert, Finset.mem_singleton] at h1
      rcases h1 with h1 | h1 | h1
      · exact h1
      · exact (not_le_of_gt hαβ (h1 ▸ h2)).elim
      · exact (not_le_of_gt (hαβ.trans hβγ) (h1 ▸ h2)).elim
    have hval : v.val α = σ := by
      rw [hv]
      change (if α = α then σ else 1) * (if α = β then τ else 1) * (if α = γ then ρ else 1) = σ
      simp only [↓reduceIte, hαβ.ne, mul_one, (hαβ.trans hβγ).ne]
    left; rw [hw', hαeq, hval]
  · have hsup : s3wSupp v = {α, β, γ} := hv ▸ s3wSupp_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1
    have hαeq : α₀ = α := by
      have h1 : α₀ ∈ ({α, β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hmin
      have h2 : α₀ ≤ α := Finset.min'_le _ α (by rw [hsup]; simp)
      simp only [Finset.mem_insert, Finset.mem_singleton] at h1
      rcases h1 with h1 | h1 | h1
      · exact h1
      · exact (not_le_of_gt hαβ (h1 ▸ h2)).elim
      · exact (not_le_of_gt (hαβ.trans hβγ) (h1 ▸ h2)).elim
    have hval : v.val α = σ := by
      rw [hv]
      change (if α = α then σ else 1) * (if α = β then τ else 1) * (if α = γ then ρ else 1) = σ
      simp only [↓reduceIte, hαβ.ne, mul_one, (hαβ.trans hβγ).ne]
    right
    rw [hw', hαeq, hval, hv, ← mul_assoc, ← mul_assoc, s3wSingle_mul_same, hσ.2, s3wSingle_one,
      one_mul]

private theorem s3wTouch_uncountable_deg_iff (v : S3SumW1) :
    ¬({w : S3SumW1 | s3wTouch 1 v w}).Countable ↔
      ∃ α σ, IsTransp σ ∧ v = s3wSingle α σ := by
  constructor
  · intro hunc
    by_contra hnot
    push Not at hnot
    apply hunc
    have hcases : (s3wSupp v).card = 2 ∨ (s3wSupp v).card = 3 ∨
        {w : S3SumW1 | s3wTouch 1 v w} = ∅ := by
      by_cases hex : ∃ w, s3wTouch 1 v w
      · obtain ⟨w, hw⟩ := hex
        rcases s3wTouch_diff_cases hw with
          ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
          ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
          ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
          ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩
        · exact (hnot α σ hσ hv).elim
        · exact (hnot α σ hσ hv).elim
        · left; rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1]
        · left; rw [hv, s3wCard_prod2 hβγ hτ.1 hρ.1]
        · right; left; rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1]
        · right; left; rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1]
      · right; right; ext w; exact ⟨fun h ↦ (hex ⟨w, h⟩).elim, False.elim⟩
    rcases hcases with hc2 | hc3 | hem
    · have hmin : (s3wSupp v).Nonempty := Finset.card_pos.mp (by omega)
      let β₀ := (s3wSupp v).min' hmin
      have hsub : {w : S3SumW1 | s3wTouch 1 v w} ⊆
          (fun p : OmegaOne × S3 ↦ s3wSingle p.1 p.2) '' (Set.Iio β₀ ×ˢ Set.univ) ∪
          (fun p : OmegaOne × S3 ↦ s3wSingle p.1 p.2 * v) '' (Set.Iio β₀ ×ˢ Set.univ) := by
        intro w hw
        rcases s3wTouch_diff_cases hw with
          ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
          ⟨α, _, _, σ, _, _, _, _, hσ, _, _, hv, _⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, _, hτ, hρ, hv, hw'⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, _, hτ, hρ, hv, hw'⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩ |
          ⟨α, β, γ, σ, τ, ρ, hαβ, hβγ, hσ, hτ, hρ, hv, _⟩
        · exact (hnot α σ hσ hv).elim
        · exact (hnot α σ hσ hv).elim
        · have hβeq : β₀ = β := by
            have hsup : s3wSupp v = {β, γ} := hv ▸ s3wSupp_prod2 hβγ hτ.1 hρ.1
            have h1 : β₀ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hmin
            have h2 : β₀ ≤ β := Finset.min'_le _ β (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1
            · exact h1
            · exact (not_le_of_gt hβγ (h1 ▸ h2)).elim
          exact Or.inl ⟨(α, σ), ⟨hβeq ▸ hαβ, mem_univ _⟩, hw'.symm⟩
        · have hβeq : β₀ = β := by
            have hsup : s3wSupp v = {β, γ} := hv ▸ s3wSupp_prod2 hβγ hτ.1 hρ.1
            have h1 : β₀ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ Finset.min'_mem _ hmin
            have h2 : β₀ ≤ β := Finset.min'_le _ β (by rw [hsup]; simp)
            simp only [Finset.mem_insert, Finset.mem_singleton] at h1
            rcases h1 with h1 | h1
            · exact h1
            · exact (not_le_of_gt hβγ (h1 ▸ h2)).elim
          exact Or.inr ⟨(α, σ), ⟨hβeq ▸ hαβ, mem_univ _⟩, by rw [hw', hv, mul_assoc]⟩
        · rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1] at hc2; omega
        · rw [hv, s3wCard_prod3 hαβ hβγ hσ.1 hτ.1 hρ.1] at hc2; omega
      have hcntP : (Set.Iio β₀ ×ˢ (univ : Set S3)).Countable :=
        (OmegaOne.countable_Iio β₀).prod (to_countable _)
      exact ((hcntP.image _).union (hcntP.image _)).mono hsub
    · have hmin : (s3wSupp v).Nonempty := Finset.card_pos.mp (by omega)
      let α₀ := (s3wSupp v).min' hmin
      exact (((countable_singleton _).insert _).mono fun w hw ↦
        s3wTouch_card3_deg_le2 hc3 hmin w hw)
    · rw [hem]; exact countable_empty
  · rintro ⟨α, σ, hσ, rfl⟩ hcnt
    let β := Order.succ α
    have hαβ : α < β := Order.lt_succ α
    let s0 : S3 := Equiv.swap 0 1
    let emb : Set.Ioi β → S3SumW1 := fun γ ↦ s3wSingle β s0 * s3wSingle γ.val s0
    have hinj : Injective emb := fun γ₁ γ₂ h ↦ Subtype.ext <| by
      have hv := congrArg (fun x : S3SumW1 ↦ x.val γ₁.val) h
      have h1 : γ₁.val ≠ β := γ₁.property.ne'
      change (if γ₁.val = β then s0 else 1) * (if γ₁.val = γ₁.val then s0 else 1) =
        (if γ₁.val = β then s0 else 1) * (if γ₁.val = γ₂.val then s0 else 1) at hv
      by_contra hne
      simp only [h1, ite_false, ite_true, hne, one_mul] at hv
      exact isTransp_swap01.1 hv
    exact w1_Ioi_uncountable β (by
      have hpre : (Set.univ : Set (Set.Ioi β)).Countable :=
        (hcnt.preimage hinj).mono fun γ _ ↦
          s3wTouch_mk_12 hαβ γ.property hσ isTransp_swap01 isTransp_swap01
      exact countable_coe_iff.mp (countable_univ_iff.mp hpre))

private def s3wGoodW (v w : S3SumW1) : Prop :=
  s3wTouch 1 v w ∧
  ∃ u₁ u₂ u₃ : S3SumW1, u₁ ≠ u₂ ∧ u₁ ≠ u₃ ∧ u₂ ≠ u₃ ∧
    s3wTouch 1 w u₁ ∧ s3wTouch 1 w u₂ ∧ s3wTouch 1 w u₃

private theorem s3wGoodW_single_iff {α : OmegaOne} {σ : S3} (hσ : IsTransp σ) (w : S3SumW1) :
    s3wGoodW (s3wSingle α σ) w ↔
      ∃ β γ τ ρ, α < β ∧ β < γ ∧ IsTransp τ ∧ IsTransp ρ ∧
        w = s3wSingle β τ * s3wSingle γ ρ := by
  classical
  constructor
  · rintro ⟨ht, u₁, u₂, u₃, h12, h13, h23, hu1, hu2, hu3⟩
    rcases s3wTouch_diff_cases ht with
      ⟨α', β, γ, σ', τ, ρ, hαβ, hβγ, hσ', hτ, hρ, hv, hw⟩ |
      ⟨α', β, γ, σ', τ, ρ, hαβ, hβγ, hσ', hτ, hρ, hv, hw⟩ |
      ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
      ⟨_, β, γ, _, τ, ρ, _, hβγ, _, hτ, hρ, hv, _⟩ |
      ⟨α', β, γ, σ', τ, ρ, hαβ, hβγ, hσ', hτ, hρ, hv, _⟩ |
      ⟨α', β, γ, σ', τ, ρ, hαβ, hβγ, hσ', hτ, hρ, hv, _⟩
    · exfalso
      have hwc : (s3wSupp w).card = 3 := hw ▸ s3wCard_prod3 hαβ hβγ hσ'.1 hτ.1 hρ.1
      have hmin : (s3wSupp w).Nonempty := Finset.card_pos.mp (by omega)
      rcases s3wTouch_card3_deg_le2 hwc hmin u₁ hu1 with h1 | h1 <;>
      rcases s3wTouch_card3_deg_le2 hwc hmin u₂ hu2 with h2 | h2 <;>
      rcases s3wTouch_card3_deg_le2 hwc hmin u₃ hu3 with h3 | h3
      · exact h12 (h1.trans h2.symm)
      · exact h12 (h1.trans h2.symm)
      · exact h13 (h1.trans h3.symm)
      · exact h23 (h2.trans h3.symm)
      · exact h23 (h2.trans h3.symm)
      · exact h13 (h1.trans h3.symm)
      · exact h12 (h1.trans h2.symm)
      · exact h12 (h1.trans h2.symm)
    · have hαeq : α' = α := by
        have hs : ({α} : Finset OmegaOne) = {α'} := by
          rw [← s3wSupp_single hσ.1, hv, s3wSupp_single hσ'.1]
        exact (Finset.singleton_injective hs).symm
      exact ⟨β, γ, τ, ρ, hαeq ▸ hαβ, hβγ, hτ, hρ, hw⟩
    · have := congrArg (fun x ↦ (s3wSupp x).card) hv
      rw [s3wSupp_single hσ.1, Finset.card_singleton, s3wCard_prod2 hβγ hτ.1 hρ.1] at this; omega
    · have := congrArg (fun x ↦ (s3wSupp x).card) hv
      rw [s3wSupp_single hσ.1, Finset.card_singleton, s3wCard_prod2 hβγ hτ.1 hρ.1] at this; omega
    · have := congrArg (fun x ↦ (s3wSupp x).card) hv
      rw [s3wSupp_single hσ.1, Finset.card_singleton,
        s3wCard_prod3 hαβ hβγ hσ'.1 hτ.1 hρ.1] at this; omega
    · have := congrArg (fun x ↦ (s3wSupp x).card) hv
      rw [s3wSupp_single hσ.1, Finset.card_singleton,
        s3wCard_prod3 hαβ hβγ hσ'.1 hτ.1 hρ.1] at this; omega
  · rintro ⟨β, γ, τ, ρ, hαβ, hβγ, hτ, hρ, rfl⟩
    have hsym : ∀ a b : S3SumW1, s3wTouch 1 a b → s3wTouch 1 b a := fun a b ht ↦ by
      obtain ⟨h1, h2, h3, g, α', β', γ', σ', τ', ρ', ha, hb, hs, ht', hr, heq⟩ := ht
      exact ⟨h2, h1, h3.symm, g, α', β', γ', σ', τ', ρ', ha, hb, hs, ht', hr, by
        rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
    refine ⟨s3wTouch_mk_12 hαβ hβγ hσ hτ hρ, ?_⟩
    obtain ⟨σ₁, σ₂, σ₃, h12, h13, h23, hσ1, hσ2, hσ3⟩ := isTransp_three
    have hbot : (⊥ : OmegaOne) < β := lt_of_le_of_lt bot_le hαβ
    have hneS : ∀ a b : S3, a ≠ b → s3wSingle ⊥ a ≠ s3wSingle ⊥ b := fun a b hab heq ↦ by
      have hv := congrArg (fun x : S3SumW1 ↦ x.val ⊥) heq
      simp only [s3wSingle_apply, ite_true] at hv
      exact hab hv
    exact ⟨s3wSingle ⊥ σ₁, s3wSingle ⊥ σ₂, s3wSingle ⊥ σ₃,
      hneS _ _ h12, hneS _ _ h13, hneS _ _ h23,
      hsym _ _ (s3wTouch_mk_12 hbot hβγ hσ1 hτ hρ),
      hsym _ _ (s3wTouch_mk_12 hbot hβγ hσ2 hτ hρ),
      hsym _ _ (s3wTouch_mk_12 hbot hβγ hσ3 hτ hρ)⟩

private theorem s3wTouch_step_tr {f : S3SumW1 ≃ S3SumW1}
    (hf : ∀ a b c, s3wTouch (f a) (f b) (f c) ↔ s3wTouch a b c)
    (x : S3SumW1) (α : OmegaOne) (σ : S3) (hσ : IsTransp σ) :
    ∃ σ', IsTransp σ' ∧ f (x * s3wSingle α σ) = f x * s3wSingle α σ' := by
  let φ : S3SumW1 ≃ S3SumW1 := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
  have hφ1 : φ 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
      inv_mul_cancel, φ]
  have hφ_touch : ∀ a b c, s3wTouch (φ a) (φ b) (φ c) ↔ s3wTouch a b c := fun a b c ↦ by
    simp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft, s3wTouch_left, hf]
  have hφs1 : φ.symm 1 = 1 := φ.symm_apply_eq.mpr hφ1.symm
  have hφs_touch : ∀ a b c, s3wTouch (φ.symm a) (φ.symm b) (φ.symm c) ↔ s3wTouch a b c :=
    fun a b c ↦ by simpa only [
        Equiv.apply_symm_apply] using (hφ_touch (φ.symm a) (φ.symm b) (φ.symm c)).symm
  have hmap_any : ∀ (β : OmegaOne) (τ : S3), IsTransp τ →
      ∃ γ μ, IsTransp μ ∧ φ (s3wSingle β τ) = s3wSingle γ μ := by
    intro β τ hτ
    apply (s3wTouch_uncountable_deg_iff _).mp
    intro hcnt
    have hpre : {w | s3wTouch 1 (s3wSingle β τ) w} =
        φ ⁻¹' {w | s3wTouch 1 (φ (s3wSingle β τ)) w} := by
      ext w; simp only [mem_ofPred_eq, mem_preimage]
      exact (hφ_touch 1 _ w).symm.trans (by rw [hφ1])
    exact (s3wTouch_uncountable_deg_iff _).mpr ⟨β, τ, hτ, rfl⟩
      (hpre ▸ hcnt.preimage φ.injective)
  have hmap_inv : ∀ (γ : OmegaOne) (μ : S3), IsTransp μ →
      ∃ β τ, IsTransp τ ∧ φ.symm (s3wSingle γ μ) = s3wSingle β τ := by
    intro γ μ hμ
    apply (s3wTouch_uncountable_deg_iff _).mp
    intro hcnt
    have hpre : {w | s3wTouch 1 (s3wSingle γ μ) w} =
        φ.symm ⁻¹' {w | s3wTouch 1 (φ.symm (s3wSingle γ μ)) w} := by
      ext w; simp only [mem_ofPred_eq, mem_preimage]
      exact (hφs_touch 1 _ w).symm.trans (by rw [hφs1])
    exact (s3wTouch_uncountable_deg_iff _).mpr ⟨γ, μ, hμ, rfl⟩
      (hpre ▸ hcnt.preimage φ.symm.injective)
  have hgood_φ : ∀ v w, s3wGoodW (φ v) (φ w) ↔ s3wGoodW v w := by
    intro v w
    constructor
    · rintro ⟨ht, u₁, u₂, u₃, h12, h13, h23, hu1, hu2, hu3⟩
      refine ⟨(hφ_touch 1 v w).mp (by simpa only [hφ1] using ht),
        φ.symm u₁, φ.symm u₂, φ.symm u₃,
        fun h ↦ h12 (φ.symm.injective h), fun h ↦ h13 (φ.symm.injective h),
        fun h ↦ h23 (φ.symm.injective h), ?_, ?_, ?_⟩
      · exact (hφ_touch 1 w _).mp (by simpa only [hφ1, Equiv.apply_symm_apply] using hu1)
      · exact (hφ_touch 1 w _).mp (by simpa only [hφ1, Equiv.apply_symm_apply] using hu2)
      · exact (hφ_touch 1 w _).mp (by simpa only [hφ1, Equiv.apply_symm_apply] using hu3)
    · rintro ⟨ht, u₁, u₂, u₃, h12, h13, h23, hu1, hu2, hu3⟩
      refine ⟨by rw [← hφ1, hφ_touch]; exact ht,
        φ u₁, φ u₂, φ u₃,
        fun h ↦ h12 (φ.injective h), fun h ↦ h13 (φ.injective h),
        fun h ↦ h23 (φ.injective h), ?_, ?_, ?_⟩
      · rw [← hφ1, hφ_touch]; exact hu1
      · rw [← hφ1, hφ_touch]; exact hu2
      · rw [← hφ1, hφ_touch]; exact hu3
  have hsub_iff : ∀ (α₁ α₂ : OmegaOne) (τ₁ τ₂ : S3), IsTransp τ₁ → IsTransp τ₂ →
      ((∀ w, s3wGoodW (s3wSingle α₂ τ₂) w → s3wGoodW (s3wSingle α₁ τ₁) w) ↔ α₁ ≤ α₂) := by
    intro α₁ α₂ τ₁ τ₂ hτ1 hτ2
    constructor
    · intro hsub
      by_contra hnot
      have hlt : α₂ < α₁ := lt_of_not_ge hnot
      let s0 : S3 := Equiv.swap 0 1
      let w := s3wSingle α₁ s0 * s3wSingle (Order.succ α₁) s0
      have hw2 : s3wGoodW (s3wSingle α₂ τ₂) w := (s3wGoodW_single_iff hτ2 w).mpr
        ⟨α₁, Order.succ α₁, s0, s0, hlt, Order.lt_succ α₁, isTransp_swap01, isTransp_swap01, rfl⟩
      obtain ⟨β, γ, τ', ρ', h1, h2, hτ', hρ', hw1⟩ := (s3wGoodW_single_iff hτ1 w).mp (hsub w hw2)
      have hsup : ({α₁, Order.succ α₁} : Finset OmegaOne) = {β, γ} := by
        rw [← s3wSupp_prod2 (Order.lt_succ α₁) isTransp_swap01.1 isTransp_swap01.1,
          ← s3wSupp_prod2 h2 hτ'.1 hρ'.1]
        exact congrArg s3wSupp hw1
      have hm : α₁ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ by simp only [Finset.mem_insert,
          Finset.mem_singleton, true_or]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      rcases hm with rfl | rfl
      · exact h1.ne rfl
      · exact (h1.trans h2).ne rfl
    · intro hle w hw
      obtain ⟨β, γ, τ', ρ', h1, h2, hτ', hρ', hw'⟩ := (s3wGoodW_single_iff hτ2 w).mp hw
      exact (s3wGoodW_single_iff hτ1 w).mpr ⟨β, γ, τ', ρ', lt_of_le_of_lt hle h1, h2, hτ', hρ', hw'⟩
  let s0 : S3 := Equiv.swap 0 1
  have hfwd : ∀ β : OmegaOne, ∃ γ μ, IsTransp μ ∧ φ (s3wSingle β s0) = s3wSingle γ μ :=
    fun β ↦ hmap_any β s0 isTransp_swap01
  choose π τf hτf hπ using hfwd
  have hbk : ∀ γ : OmegaOne, ∃ β μ, IsTransp μ ∧ φ.symm (s3wSingle γ s0) = s3wSingle β μ :=
    fun γ ↦ hmap_inv γ s0 isTransp_swap01
  choose πi τi hτi hπi using hbk
  have hle_fwd : ∀ α₁ α₂, α₁ ≤ α₂ ↔ π α₁ ≤ π α₂ := fun α₁ α₂ ↦ by
    rw [← hsub_iff α₁ α₂ s0 s0 isTransp_swap01 isTransp_swap01,
      ← hsub_iff (π α₁) (π α₂) (τf α₁) (τf α₂) (hτf α₁) (hτf α₂)]
    constructor
    · intro h w hw
      rw [← hπ α₂, ← φ.apply_symm_apply w, hgood_φ] at hw
      rw [← hπ α₁, ← φ.apply_symm_apply w, hgood_φ]
      exact h (φ.symm w) hw
    · intro h w hw
      have h1 : s3wGoodW (s3wSingle (π α₂) (τf α₂)) (φ w) := by
        rw [← hπ α₂, hgood_φ]; exact hw
      have h2 := h (φ w) h1
      rwa [← hπ α₁, hgood_φ] at h2
  have hinv_eq : ∀ γ, π (πi γ) = γ := fun γ ↦ by
    apply le_antisymm
    · rw [← hsub_iff (π (πi γ)) γ (τf (πi γ)) s0 (hτf (πi γ)) isTransp_swap01]
      intro w hw
      have h1 : s3wGoodW (s3wSingle (πi γ) (τi γ)) (φ.symm w) := by
        rw [← hπi γ, ← hgood_φ, φ.apply_symm_apply, φ.apply_symm_apply]; exact hw
      have h2 : s3wGoodW (s3wSingle (πi γ) s0) (φ.symm w) :=
        (hsub_iff _ _ _ _ isTransp_swap01 (hτi γ)).mpr le_rfl _ h1
      rw [← hπ (πi γ), ← φ.apply_symm_apply w, hgood_φ]; exact h2
    · rw [← hsub_iff γ (π (πi γ)) s0 (τf (πi γ)) isTransp_swap01 (hτf (πi γ))]
      intro w hw
      rw [← hπ (πi γ), ← φ.apply_symm_apply w, hgood_φ] at hw
      have h1 : s3wGoodW (s3wSingle (πi γ) (τi γ)) (φ.symm w) :=
        (hsub_iff _ _ _ _ (hτi γ) isTransp_swap01).mpr le_rfl _ hw
      rw [← hπi γ, ← hgood_φ, φ.apply_symm_apply, φ.apply_symm_apply] at h1; exact h1
  let iso : OmegaOne ≃o OmegaOne :=
    { toFun := π
      invFun := πi
      left_inv := fun β ↦ le_antisymm ((hle_fwd _ _).mpr (by rw [hinv_eq]))
        ((hle_fwd _ _).mpr (by rw [hinv_eq]))
      right_inv := hinv_eq
      map_rel_iff' := fun {α₁ α₂} ↦ (hle_fwd α₁ α₂).symm }
  obtain ⟨γ, σ', hσ', hφσ⟩ := hmap_any α σ hσ
  have hγα : γ = α := by
    have hfix : π α = α := w1_iso_eq_id iso α
    rw [← hfix]
    apply le_antisymm
    · rw [← hsub_iff γ (π α) σ' (τf α) hσ' (hτf α)]
      intro w hw
      rw [← hπ α, ← φ.apply_symm_apply w, hgood_φ] at hw
      have h1 : s3wGoodW (s3wSingle α σ) (φ.symm w) :=
        (hsub_iff α α σ s0 hσ isTransp_swap01).mpr le_rfl _ hw
      rw [← hφσ, ← φ.apply_symm_apply w, hgood_φ]; exact h1
    · rw [← hsub_iff (π α) γ (τf α) σ' (hτf α) hσ']
      intro w hw
      rw [← hφσ, ← φ.apply_symm_apply w, hgood_φ] at hw
      have h1 : s3wGoodW (s3wSingle α s0) (φ.symm w) :=
        (hsub_iff α α s0 σ isTransp_swap01 hσ).mpr le_rfl _ hw
      rw [← hπ α, ← φ.apply_symm_apply w, hgood_φ]; exact h1
  rw [hγα] at hφσ
  refine ⟨σ', hσ', ?_⟩
  have hdef : (f x)⁻¹ * f (x * s3wSingle α σ) = s3wSingle α σ' := hφσ
  exact inv_mul_eq_iff_eq_mul.mp hdef

private theorem s3wTouch_coordwise (f : S3SumW1 ≃ S3SumW1)
    (hf : ∀ a b c, s3wTouch (f a) (f b) (f c) ↔ s3wTouch a b c) (hf1 : f 1 = 1) :
    (∀ x α, (f x).val α = (f (s3wSingle α (x.val α))).val α) ∧
    (∀ x, s3wSupp (f x) = s3wSupp x) := by
  have hstep_gen : ∀ (x : S3SumW1) (α : OmegaOne) (γ : S3) (β : OmegaOne), β ≠ α →
      (f (x * s3wSingle α γ)).val β = (f x).val β := by
    intro x α γ β hβα
    rcases s3_gen_transp γ with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · simp only [ne_eq, s3wSingle_one, mul_one]
    · obtain ⟨σ', _, heq⟩ := s3wTouch_step_tr hf x α γ htr
      rw [heq]; change (f x).val β * (if β = α then σ' else 1) = (f x).val β
      simp only [ne_eq, hβα, ↓reduceIte, mul_one]
    · rw [← s3wSingle_mul_same, ← mul_assoc]
      obtain ⟨σ₂, _, heq2⟩ := s3wTouch_step_tr hf (x * s3wSingle α τ₁) α τ₂ h2
      obtain ⟨σ₁, _, heq1⟩ := s3wTouch_step_tr hf x α τ₁ h1
      rw [heq2, heq1]
      change (f x).val β * (if β = α then σ₁ else 1) * (if β = α then σ₂ else 1) = (f x).val β
      simp only [ne_eq, hβα, ↓reduceIte, mul_one]
  have hcoord_eq : ∀ (x y : S3SumW1) (β : OmegaOne), x.val β = y.val β →
      (f x).val β = (f y).val β := by
    intro x y β hxy
    have hd : (x⁻¹ * y).val β = 1 := by
      change (x.val β)⁻¹ * y.val β = 1; rw [hxy, inv_mul_cancel]
    have haux : ∀ (z : S3SumW1), z.val β = 1 → (f (x * z)).val β = (f x).val β := by
      suffices ∀ (S : Finset OmegaOne) (z : S3SumW1), s3wSupp z ⊆ S → β ∉ S →
          (f (x * z)).val β = (f x).val β by
        intro z hz
        exact this (s3wSupp z) z Subset.rfl (fun hm ↦ mem_s3wSupp.mp hm hz)
      intro S
      induction S using Finset.induction with
      | empty =>
        intro z hz _
        have hz1 : z = 1 := Subtype.ext (funext fun δ ↦ by
          by_contra hne; exact Finset.notMem_empty δ (hz (mem_s3wSupp.mpr hne)))
        simp only [ne_eq, hz1, mul_one]
      | insert a s ha ih =>
        intro z hz hβ
        have hβa : β ≠ a := fun h ↦ hβ (h ▸ Finset.mem_insert_self a s)
        have hβs : β ∉ s := fun h ↦ hβ (Finset.mem_insert_of_mem h)
        let z' := z * s3wSingle a (z.val a)⁻¹
        have hz'_sub : s3wSupp z' ⊆ s := by
          intro δ hδ
          have hδz' : z'.val δ ≠ 1 := mem_s3wSupp.mp hδ
          by_cases hδa : δ = a
          · subst hδa; exfalso; apply hδz'
            change z.val δ * (if δ = δ then (z.val δ)⁻¹ else 1) = 1; simp only [ne_eq, ↓reduceIte,
                mul_inv_cancel]
          · have hδz : δ ∈ s3wSupp z := mem_s3wSupp.mpr fun h1 ↦ hδz' (by
              change z.val δ * (if δ = a then (z.val a)⁻¹ else 1) = 1; simp [h1, hδa])
            exact (Finset.mem_insert.mp (hz hδz)).resolve_left hδa
        have hz_eq : z = z' * s3wSingle a (z.val a) := by
          dsimp [z']; rw [mul_assoc, s3wSingle_mul_same, inv_mul_cancel, s3wSingle_one, mul_one]
        rw [hz_eq, ← mul_assoc, hstep_gen (x * z') a (z.val a) β hβa]
        exact ih z' hz'_sub hβs
    have hmul : x * (x⁻¹ * y) = y := mul_inv_cancel_left x y
    simpa only [ne_eq, hmul] using (haux (x⁻¹ * y) hd).symm
  have hcw : ∀ x α, (f x).val α = (f (s3wSingle α (x.val α))).val α := fun x α ↦
    hcoord_eq x (s3wSingle α (x.val α)) α (by simp only [ne_eq, s3wSingle_apply, ↓reduceIte])
  exact ⟨hcw, fun x ↦ by
    ext α
    simp only [mem_s3wSupp]
    constructor
    · intro hfx hx1
      have := hcoord_eq x 1 α hx1
      rw [hf1] at this; exact hfx this
    · intro hxα hfx1
      have h1 : (f (s3wSingle α (x.val α))).val α = 1 := by rw [← hcw x α]; exact hfx1
      have hfeq : f (s3wSingle α (x.val α)) = 1 := Subtype.ext (funext fun β ↦ by
        by_cases hβα : β = α
        · subst hβα; exact h1
        · have := hcoord_eq (s3wSingle α (x.val α)) 1 β (by simp [s3wSingle_apply, hβα]; rfl)
          rw [hf1] at this; exact this)
      have := f.injective (hfeq.trans hf1.symm)
      have hv := congrArg (fun z : S3SumW1 ↦ z.val α) this
      change (if α = α then x.val α else 1) = (1 : S3) at hv
      exact hxα (by simpa only [ne_eq, ↓reduceIte] using hv)⟩

private theorem s3SumW1_avoid_comm (D : Set S3SumW1) (hD : D.Countable) (T : Finset S3SumW1) :
    ∃ w : S3SumW1,
      (∀ t ∈ T, t * w = w * t) ∧
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3SumW1 | (s3wSupp x).card = 1} : Set S3SumW1)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3wTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3wTouch (t * w) d₁ d₂) := by
  let S : Set OmegaOne :=
    (⋃ d ∈ D, (s3wSupp d : Set OmegaOne)) ∪ (⋃ t ∈ T, (s3wSupp t : Set OmegaOne))
  have hScnt : S.Countable :=
    (hD.biUnion fun _ _ ↦ Finset.countable_toSet _).union
      ((Finset.countable_toSet T).biUnion fun _ _ ↦ Finset.countable_toSet _)
  obtain ⟨M0, hM0⟩ := w1_strict_bound hScnt
  let M1 := Order.succ M0
  let M2 := Order.succ M1
  let M3 := Order.succ M2
  have h01 : M0 < M1 := Order.lt_succ M0
  have h12 : M1 < M2 := Order.lt_succ M1
  have h23 : M2 < M3 := Order.lt_succ M2
  let s0 : S3 := Equiv.swap 0 1
  let w : S3SumW1 := s3wSingle M0 s0 * s3wSingle M1 s0 * s3wSingle M2 s0 * s3wSingle M3 s0
  have h4 : ({M0, M1, M2, M3} : Finset OmegaOne).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [h01.ne, (h01.trans h12).ne,
        ((h01.trans h12).trans h23).ne]),
      Finset.card_insert_of_notMem (by simp [h12.ne, (h12.trans h23).ne]),
      Finset.card_pair h23.ne]
  have hw_ge : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), w.val α = s0 := by
    intro α hα
    change (if α = M0 then s0 else 1) * (if α = M1 then s0 else 1) *
      (if α = M2 then s0 else 1) * (if α = M3 then s0 else 1) = s0
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · simp only [↓reduceIte, h01.ne, mul_one, (h01.trans h12).ne, ((h01.trans h12).trans h23).ne]
    · simp only [h01.ne', ↓reduceIte, one_mul, h12.ne, mul_one, (h12.trans h23).ne]
    · simp only [(h01.trans h12).ne', ↓reduceIte, h12.ne', mul_one, one_mul, h23.ne]
    · simp only [((h01.trans h12).trans h23).ne', ↓reduceIte, (h12.trans h23).ne', mul_one,
        h23.ne', one_mul]
  have hMle : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), M0 ≤ α := fun α hα ↦ by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · exact le_rfl
    · exact h01.le
    · exact (h01.trans h12).le
    · exact ((h01.trans h12).trans h23).le
  have ht_one : ∀ t ∈ T, ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), t.val α = 1 := by
    intro t ht α hα
    by_contra hne
    exact not_lt_of_ge (hMle α hα) (hM0 α (Or.inr (mem_biUnion ht (mem_s3wSupp.mpr hne))))
  have hd_one : ∀ d ∈ D, ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), d.val α = 1 := by
    intro d hd α hα
    by_contra hne
    exact not_lt_of_ge (hMle α hα) (hM0 α (Or.inl (mem_biUnion hd (mem_s3wSupp.mpr hne))))
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3wSupp ((t * w)⁻¹ * d)).card := fun t ht d hd ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      rw [mem_s3wSupp]
      change (t.val α * w.val α)⁻¹ * d.val α ≠ 1
      rw [ht_one t ht α hα, hd_one d hd α hα, hw_ge α hα, one_mul, mul_one]
      exact inv_ne_one.mpr isTransp_swap01.1
  have hcard_tw : ∀ t ∈ T, 4 ≤ (s3wSupp (t * w)).card := fun t ht ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      rw [mem_s3wSupp]
      change t.val α * w.val α ≠ 1
      rw [ht_one t ht α hα, hw_ge α hα, one_mul]
      exact isTransp_swap01.1
  refine ⟨w, fun t ht ↦ Subtype.ext (funext fun α ↦ ?_),
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm
      rw [inv_mul_cancel, s3wSupp_one, Finset.card_empty] at this; omega,
    fun t ht hres ↦ by
      have := hcard_tw t ht
      change (s3wSupp (t * w)).card = 1 at hres; omega,
    fun t₁ ht₁ t₂ _ d hd htouch ↦ by
      classical
      have hswap : s3wTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, heq⟩ := htouch
        exact ⟨h2, h1, h3.symm, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, by
          rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
      have := s3wTouch_diff_card_le3 hswap
      have := hcard4 t₁ ht₁ d hd; omega,
    fun t ht d₁ hd₁ _ _ htouch ↦ by
      have := s3wTouch_diff_card_le3 htouch
      have := hcard4 t ht d₁ hd₁; omega⟩
  change t.val α * w.val α = w.val α * t.val α
  by_cases hα : α ∈ ({M0, M1, M2, M3} : Finset OmegaOne)
  · rw [ht_one t ht α hα, one_mul, mul_one]
  · simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hα
    have hw1 : w.val α = 1 := by
      change (if α = M0 then s0 else 1) * (if α = M1 then s0 else 1) *
        (if α = M2 then s0 else 1) * (if α = M3 then s0 else 1) = 1
      simp only [hα.1, ↓reduceIte, hα.2.1, mul_one, hα.2.2.1, hα.2.2.2]
    rw [hw1, mul_one, one_mul]

private theorem s3SumW1_kill_step (idx : OmegaOne × {g : S3 // g ≠ 1})
    (D : Set S3SumW1) (hD : D.Countable) (T : Finset S3SumW1) :
    ∃ (w : S3SumW1) (C : Finset S3SumW1),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3SumW1 | (s3wSupp x).card = 1} : Set S3SumW1)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3wTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3wTouch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ ({x : S3SumW1 | (s3wSupp x).card = 1} : Set S3SumW1)) ∧
      (∀ f : S3SumW1 ≃ S3SumW1,
        (∀ a b c, s3wTouch (f a) (f b) (f c) ↔ s3wTouch a b c) → f 1 = 1 →
        (f (s3wSingle idx.1 idx.2.val)).val idx.1 ≠ idx.2.val → f w ∈ C) := by
  classical
  rcases idx with ⟨α₀, g⟩
  let S : Set OmegaOne :=
    insert α₀ ((⋃ d ∈ D, (s3wSupp d : Set OmegaOne)) ∪ (⋃ t ∈ T, (s3wSupp t : Set OmegaOne)))
  have hScnt : S.Countable :=
    ((hD.biUnion fun _ _ ↦ Finset.countable_toSet _).union
      ((Finset.countable_toSet T).biUnion fun _ _ ↦ Finset.countable_toSet _)).insert _
  obtain ⟨M0, hM0⟩ := w1_strict_bound hScnt
  let M1 := Order.succ M0
  let M2 := Order.succ M1
  let M3 := Order.succ M2
  have h01 : M0 < M1 := Order.lt_succ M0
  have h12 : M1 < M2 := Order.lt_succ M1
  have h23 : M2 < M3 := Order.lt_succ M2
  have hαM0 : α₀ < M0 := hM0 α₀ (mem_insert α₀ _)
  let s0 : S3 := Equiv.swap 0 1
  let w : S3SumW1 := s3wSingle α₀ g.val * s3wSingle M0 s0 * s3wSingle M1 s0 *
    s3wSingle M2 s0 * s3wSingle M3 s0
  let A : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1 ∧ τ ≠ g.val
  let B : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1
  let Q := A ×ˢ (B ×ˢ (B ×ˢ (B ×ˢ B)))
  let C : Finset S3SumW1 := Q.image fun q ↦
    s3wSingle α₀ q.1 * s3wSingle M0 q.2.1 * s3wSingle M1 q.2.2.1 *
      s3wSingle M2 q.2.2.2.1 * s3wSingle M3 q.2.2.2.2
  have h4 : ({M0, M1, M2, M3} : Finset OmegaOne).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [h01.ne, (h01.trans h12).ne,
        ((h01.trans h12).trans h23).ne]),
      Finset.card_insert_of_notMem (by simp [h12.ne, (h12.trans h23).ne]),
      Finset.card_pair h23.ne]
  have hMle : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), M0 ≤ α := fun α hα ↦ by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · exact le_rfl
    · exact h01.le
    · exact (h01.trans h12).le
    · exact ((h01.trans h12).trans h23).le
  have ht_one : ∀ t ∈ T, ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), t.val α = 1 := by
    intro t ht α hα; by_contra hne
    exact not_lt_of_ge (hMle α hα)
      (hM0 α (mem_insert_of_mem _ (Or.inr (mem_biUnion ht (mem_s3wSupp.mpr hne)))))
  have hd_one : ∀ d ∈ D, ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), d.val α = 1 := by
    intro d hd α hα; by_contra hne
    exact not_lt_of_ge (hMle α hα)
      (hM0 α (mem_insert_of_mem _ (Or.inl (mem_biUnion hd (mem_s3wSupp.mpr hne)))))
  have hw_ge : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), w.val α = s0 := by
    intro α hα
    change (if α = α₀ then g.val else 1) * (if α = M0 then s0 else 1) *
      (if α = M1 then s0 else 1) * (if α = M2 then s0 else 1) * (if α = M3 then s0 else 1) = s0
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · simp only [hαM0.ne', ↓reduceIte, one_mul, h01.ne, mul_one, (h01.trans h12).ne,
        ((h01.trans h12).trans h23).ne]
    · simp only [(hαM0.trans h01).ne', ↓reduceIte, h01.ne', mul_one, one_mul, h12.ne,
        (h12.trans h23).ne]
    · simp only [((hαM0.trans h01).trans h12).ne', ↓reduceIte, (h01.trans h12).ne', mul_one,
        h12.ne', one_mul, h23.ne]
    · simp [(((hαM0.trans h01).trans h12).trans h23).ne',
        ((h01.trans h12).trans h23).ne', (h12.trans h23).ne', h23.ne']
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3wSupp ((t * w)⁻¹ * d)).card := fun t ht d hd ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      rw [mem_s3wSupp]
      change (t.val α * w.val α)⁻¹ * d.val α ≠ 1
      rw [ht_one t ht α hα, hd_one d hd α hα, hw_ge α hα, one_mul, mul_one]
      exact inv_ne_one.mpr isTransp_swap01.1
  have hcard_tw : ∀ t ∈ T, 4 ≤ (s3wSupp (t * w)).card := fun t ht ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      rw [mem_s3wSupp]
      change t.val α * w.val α ≠ 1
      rw [ht_one t ht α hα, hw_ge α hα, one_mul]
      exact isTransp_swap01.1
  refine ⟨w, C,
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm
      rw [inv_mul_cancel, s3wSupp_one, Finset.card_empty] at this; omega,
    fun t ht hres ↦ by
      have := hcard_tw t ht; change (s3wSupp (t * w)).card = 1 at hres; omega,
    fun t₁ ht₁ t₂ _ d hd htouch ↦ by
      have hswap : s3wTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g', α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, heq⟩ := htouch
        exact ⟨h2, h1, h3.symm, g', α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, by
          rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
      have := s3wTouch_diff_card_le3 hswap; have := hcard4 t₁ ht₁ d hd; omega,
    fun t ht d₁ hd₁ _ _ htouch ↦ by
      have := s3wTouch_diff_card_le3 htouch; have := hcard4 t ht d₁ hd₁; omega,
    fun v hv hm ↦ ?_, fun v hv t ht hvt ↦ ?_, fun f hf hf1 hneq ↦ ?_⟩
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have h1 := hd_one _ hm M0 (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or])
    change (if M0 = α₀ then a0 else 1) * (if M0 = M0 then b0 else 1) *
      (if M0 = M1 then b1 else 1) * (if M0 = M2 then b2 else 1) *
      (if M0 = M3 then b3 else 1) = 1 at h1
    simp only [hαM0.ne', ite_false, ite_true, h01.ne, (h01.trans h12).ne,
      ((h01.trans h12).trans h23).ne, one_mul, mul_one] at h1
    exact hq.2.1 h1
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have hsupp_t : s3wSupp t = {α₀} := by
      ext δ
      simp only [mem_s3wSupp, Finset.mem_singleton]
      have hval := congrArg (fun x : S3SumW1 ↦ x.val δ) hvt
      by_cases hδ : δ = α₀
      · rw [hδ] at hval ⊢
        simp only [iff_true]
        intro ht1
        change (if α₀ = α₀ then a0 else 1) * (if α₀ = M0 then b0 else 1) *
          (if α₀ = M1 then b1 else 1) * (if α₀ = M2 then b2 else 1) *
          (if α₀ = M3 then b3 else 1) =
          t.val α₀ * ((if α₀ = α₀ then g.val else 1) * (if α₀ = M0 then s0 else 1) *
            (if α₀ = M1 then s0 else 1) * (if α₀ = M2 then s0 else 1) *
            (if α₀ = M3 then s0 else 1)) at hval
        simp only [ite_true, hαM0.ne, (hαM0.trans h01).ne, ((hαM0.trans h01).trans h12).ne,
          (((hαM0.trans h01).trans h12).trans h23).ne, ite_false, mul_one, ht1, one_mul] at hval
        exact hq.1.2 hval
      · simp only [hδ, iff_false, not_not]
        by_cases hM : δ ∈ ({M0, M1, M2, M3} : Finset OmegaOne)
        · exact ht_one t ht δ hM
        · simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hM
          change (if δ = α₀ then a0 else 1) * (if δ = M0 then b0 else 1) *
            (if δ = M1 then b1 else 1) * (if δ = M2 then b2 else 1) *
            (if δ = M3 then b3 else 1) =
            t.val δ * ((if δ = α₀ then g.val else 1) * (if δ = M0 then s0 else 1) *
              (if δ = M1 then s0 else 1) * (if δ = M2 then s0 else 1) *
              (if δ = M3 then s0 else 1)) at hval
          simp only [hδ, hM.1, hM.2.1, hM.2.2.1, hM.2.2.2, ite_false, mul_one] at hval
          exact hval.symm
    change (s3wSupp t).card = 1
    rw [hsupp_t, Finset.card_singleton]
  · obtain ⟨hcw, hsupp⟩ := s3wTouch_coordwise f hf hf1
    have hw_a : w.val α₀ = g.val := by
      change (if α₀ = α₀ then g.val else 1) * (if α₀ = M0 then s0 else 1) *
        (if α₀ = M1 then s0 else 1) * (if α₀ = M2 then s0 else 1) *
        (if α₀ = M3 then s0 else 1) = g.val
      simp [hαM0.ne, (hαM0.trans h01).ne, ((hαM0.trans h01).trans h12).ne,
        (((hαM0.trans h01).trans h12).trans h23).ne]
    have hfw_supp : s3wSupp (f w) = s3wSupp w := hsupp w
    have hmem_ne : ∀ δ, w.val δ ≠ 1 → (f w).val δ ≠ 1 := fun δ hδ ↦
      mem_s3wSupp.mp (hfw_supp ▸ mem_s3wSupp.mpr hδ)
    have hfa : (f w).val α₀ ≠ 1 ∧ (f w).val α₀ ≠ g.val := by
      refine ⟨hmem_ne α₀ (hw_a ▸ g.property), ?_⟩
      rw [hcw w α₀, hw_a]; exact hneq
    refine Finset.mem_image.mpr ⟨((f w).val α₀, (f w).val M0, (f w).val M1, (f w).val M2,
        (f w).val M3), ?_, Subtype.ext (funext fun δ ↦ ?_)⟩
    · simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨hfa, hmem_ne M0 (hw_ge M0 (by simp) ▸ isTransp_swap01.1),
        hmem_ne M1 (hw_ge M1 (by simp) ▸ isTransp_swap01.1),
        hmem_ne M2 (hw_ge M2 (by simp) ▸ isTransp_swap01.1),
        hmem_ne M3 (hw_ge M3 (by simp) ▸ isTransp_swap01.1)⟩
    · change (if δ = α₀ then (f w).val α₀ else 1) * (if δ = M0 then (f w).val M0 else 1) *
        (if δ = M1 then (f w).val M1 else 1) * (if δ = M2 then (f w).val M2 else 1) *
        (if δ = M3 then (f w).val M3 else 1) = (f w).val δ
      by_cases h0 : δ = α₀
      · subst h0
        simp [hαM0.ne, (hαM0.trans h01).ne, ((hαM0.trans h01).trans h12).ne,
          (((hαM0.trans h01).trans h12).trans h23).ne]
      · by_cases h1 : δ = M0
        · subst h1; simp only [h0, ↓reduceIte, ne_eq, one_mul, h01.ne, mul_one, (h01.trans h12).ne,
            ((h01.trans h12).trans h23).ne]
        · by_cases h2 : δ = M1
          · subst h2; simp only [h0, ↓reduceIte, h1, mul_one, ne_eq, one_mul, h12.ne,
              (h12.trans h23).ne]
          · by_cases h3 : δ = M2
            · subst h3; simp only [h0, ↓reduceIte, h1, mul_one, h2, ne_eq, one_mul, h23.ne]
            · by_cases h4' : δ = M3
              · subst h4'; simp only [h0, ↓reduceIte, h1, mul_one, h2, h3, ne_eq, one_mul]
              · simp only [h0, h1, h2, h3, h4', ite_false, mul_one]
                by_contra hne
                have hm : δ ∈ s3wSupp w := hfw_supp ▸ mem_s3wSupp.mpr (Ne.symm hne)
                have hdw : w.val δ = 1 := by
                  change (if δ = α₀ then g.val else 1) * (if δ = M0 then s0 else 1) *
                    (if δ = M1 then s0 else 1) * (if δ = M2 then s0 else 1) *
                    (if δ = M3 then s0 else 1) = 1
                  simp only [h0, ↓reduceIte, h1, mul_one, h2, h3, h4']
                exact mem_s3wSupp.mp hm hdw

private def S3SumW1Data : OmegaOneHyperData where
  G := S3SumW1
  instGroup := inferInstance
  instDecEq := Classical.decEq _
  card_eq := card_s3SumW1
  Touch := s3wTouch
  touch_ne := fun _ _ _ h ↦ ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 := fun _ _ _ ⟨h1, h2, h3, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, heq⟩ ↦
    ⟨h1.symm, h3, h2, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, by
      classical rw [← heq]; exact Finset.insert_comm _ _ _⟩
  touch_symm23 := fun _ _ _ ⟨h1, h2, h3, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, heq⟩ ↦
    ⟨h2, h1, h3.symm, g, α, β, γ, σ, τ, ρ, ha, hb, hσ, hτ, hρ, by
      classical rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
  touch_left := s3wTouch_left
  touch_right := s3wTouch_right
  connected := fun P hstep x y ↦ by
    have hP0 : ∀ z : S3SumW1, P z ↔ P 1 := by
      have htr : ∀ (u : S3SumW1) (α : OmegaOne) (σ : S3), IsTransp σ →
          (P (u * s3wSingle α σ) ↔ P u) := fun u α σ hσ ↦
        (hstep u (u * s3wSingle α σ)
          ⟨u * (s3wSingle (Order.succ α) (Equiv.swap 0 1) *
              s3wSingle (Order.succ (Order.succ α)) (Equiv.swap 0 1)), by
            have := (s3wTouch_left u _ _ _).mpr
              (s3wTouch_mk_12 (Order.lt_succ α) (Order.lt_succ (Order.succ α))
                hσ isTransp_swap01 isTransp_swap01)
            simpa only [mul_one] using this⟩).symm
      have hgen : ∀ (u : S3SumW1) (α : OmegaOne) (γ : S3), P (u * s3wSingle α γ) ↔ P u := by
        intro u α γ
        rcases s3_gen_transp γ with rfl | h1 | ⟨τ₁, τ₂, h1, h2, rfl⟩
        · simp only [s3wSingle_one, mul_one]
        · exact htr u α γ h1
        · rw [← s3wSingle_mul_same, ← mul_assoc]
          exact (htr _ α τ₂ h2).trans (htr u α τ₁ h1)
      suffices ∀ (S : Finset OmegaOne) (z : S3SumW1), s3wSupp z ⊆ S → (P z ↔ P 1) from
        fun z ↦ this (s3wSupp z) z Subset.rfl
      intro S
      induction S using Finset.induction with
      | empty =>
        intro z hz
        have hz1 : z = 1 := Subtype.ext (funext fun δ ↦ by
          by_contra hne; exact Finset.notMem_empty δ (hz (mem_s3wSupp.mpr hne)))
        rw [hz1]
      | insert a s ha ih =>
        intro z hz
        let z' := z * s3wSingle a (z.val a)⁻¹
        have hz'_sub : s3wSupp z' ⊆ s := by
          intro δ hδ
          have hδz' : z'.val δ ≠ 1 := mem_s3wSupp.mp hδ
          by_cases hδa : δ = a
          · subst hδa; exfalso; apply hδz'
            change z.val δ * (if δ = δ then (z.val δ)⁻¹ else 1) = 1; simp only [ne_eq, ↓reduceIte,
                mul_inv_cancel]
          · have hδz : δ ∈ s3wSupp z := mem_s3wSupp.mpr fun h1 ↦ hδz' (by
              change z.val δ * (if δ = a then (z.val a)⁻¹ else 1) = 1; simp [h1, hδa])
            exact (Finset.mem_insert.mp (hz hδz)).resolve_left hδa
        have hz_eq : z = z' * s3wSingle a (z.val a) := by
          dsimp [z']; rw [mul_assoc, s3wSingle_mul_same, inv_mul_cancel, s3wSingle_one, mul_one]
        rw [hz_eq]
        exact (hgen z' a (z.val a)).trans (ih z' hz'_sub)
    exact (hP0 x).trans (hP0 y).symm
  Reserved := {x : S3SumW1 | (s3wSupp x).card = 1}
  one_not_mem_reserved := by
    change (s3wSupp 1).card ≠ 1
    rw [s3wSupp_one, Finset.card_empty]; decide
  avoid_comm := s3SumW1_avoid_comm
  KillIdx := OmegaOne × {g : S3 // g ≠ 1}
  card_kill := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, w1_mk]
    have hfin : #{g : S3 // g ≠ 1} ≤ Cardinal.aleph 1 :=
      (Cardinal.lt_aleph0_of_finite _).le.trans (Cardinal.aleph0_le_aleph 1)
    exact (mul_le_mul_of_nonneg_left hfin zero_le).trans
      (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
  Kills := fun idx f ↦
    (∀ a b c, s3wTouch (f a) (f b) (f c) ↔ s3wTouch a b c) ∧ f 1 = 1 ∧
    (f (s3wSingle idx.1 idx.2.val)).val idx.1 ≠ idx.2.val
  catch_all := fun f hf hf1 hne ↦ by
    by_contra hnot
    push Not at hnot
    obtain ⟨hcw, _⟩ := s3wTouch_coordwise f hf hf1
    apply hne
    refine Equiv.ext fun x ↦ Subtype.ext (funext fun α ↦ ?_)
    rw [hcw x α]
    by_cases hx : x.val α = 1
    · rw [hx, s3wSingle_one, hf1]; exact hx.symm
    · exact hnot (α, ⟨x.val α, hx⟩) hf hf1
  kill_step := fun idx D hD T ↦ by
    obtain ⟨w, C, h1, h2, h3, h4, h5, h6, h7⟩ := s3SumW1_kill_step idx D hD T
    exact ⟨w, C, h1, h2, h3, h4, h5, h6, fun f ⟨hf, hf1, hne⟩ ↦ h7 f hf hf1 hne⟩

/-! ### Part 2C: `S₃ × ⨁_{ω₁} ℤ` (`S3ZW1`) -/

private abbrev S3ZW1 := S3 × AbSumW1 ℤ

private theorem card_s3zw1 : #S3ZW1 = Cardinal.aleph 1 := by
  have hab : #(AbSumW1 ℤ) = Cardinal.aleph 1 :=
    (Cardinal.mk_congr Multiplicative.toAdd).trans (card_finsupp_eq_aleph1 (R := ℤ))
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hab]
  apply le_antisymm
  · have hfin : #S3 ≤ Cardinal.aleph 1 :=
      (Cardinal.lt_aleph0_of_finite S3).le.trans (Cardinal.aleph0_le_aleph 1)
    exact (mul_le_mul_of_nonneg_right hfin zero_le).trans
      (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
  · have h1 : (1 : Cardinal) ≤ #S3 := Cardinal.one_le_iff_ne_zero.mpr (Cardinal.mk_ne_zero S3)
    calc Cardinal.aleph 1 = 1 * Cardinal.aleph 1 := (one_mul _).symm
      _ ≤ #S3 * Cardinal.aleph 1 := mul_le_mul_of_nonneg_right h1 zero_le

private def s3zwSame (a b c : S3ZW1) : Prop :=
  a.1 = b.1 ∧ a.1 = c.1 ∧ abTouch ℤ a.2 b.2 c.2

private def abTwoE (α : OmegaOne) : OmegaOne →₀ ℤ := Finsupp.single α (2 : ℤ)

private theorem abTwoE_ne_zero (α : OmegaOne) : abTwoE α ≠ 0 := fun h ↦ by
  have := DFunLike.congr_fun h α
  simp only [abTwoE, Finsupp.single_eq_same, Finsupp.zero_apply] at this
  omega

open scoped Classical in
private def s3zwCross (a b c : S3ZW1) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
  ∃ (π σ : S3) (g : OmegaOne →₀ ℤ) (α : OmegaOne), IsTransp σ ∧
    ({a, b, c} : Finset S3ZW1) =
      {(π, Multiplicative.ofAdd g),
       (π * σ, Multiplicative.ofAdd g),
       (π, Multiplicative.ofAdd (g + abTwoE α))}

private def s3zwTouch (a b c : S3ZW1) : Prop :=
  s3zwSame a b c ∨ s3zwCross a b c

private theorem s3zwTouch_ne {a b c : S3ZW1} (h : s3zwTouch a b c) : a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  rcases h with ⟨_, _, ht⟩ | ⟨h1, h2, h3, _⟩
  · exact ⟨fun h ↦ ht.1 (congrArg Prod.snd h), fun h ↦ ht.2.1 (congrArg Prod.snd h),
      fun h ↦ ht.2.2.1 (congrArg Prod.snd h)⟩
  · exact ⟨h1, h2, h3⟩

private theorem s3zwTouch_symm12 {a b c : S3ZW1} (h : s3zwTouch a b c) : s3zwTouch b a c := by
  classical
  rcases h with ⟨h1, h2, ht⟩ | ⟨h1, h2, h3, π, σ, g, α, hσ, heq⟩
  · left
    exact ⟨h1.symm, h1.symm.trans h2,
      (AbSumW1Data ℤ (by omega) (by omega) fun z ↦ ⟨z, Int.cast_id⟩).touch_symm12 _ _ _ ht⟩
  · right
    exact ⟨h1.symm, h3, h2, π, σ, g, α, hσ, by rw [← heq]; exact Finset.insert_comm _ _ _⟩

private theorem s3zwTouch_symm23 {a b c : S3ZW1} (h : s3zwTouch a b c) : s3zwTouch a c b := by
  classical
  rcases h with ⟨h1, h2, ht⟩ | ⟨h1, h2, h3, π, σ, g, α, hσ, heq⟩
  · left
    exact ⟨h2, h1,
      (AbSumW1Data ℤ (by omega) (by omega) fun z ↦ ⟨z, Int.cast_id⟩).touch_symm23 _ _ _ ht⟩
  · right
    exact ⟨h2, h1, h3.symm, π, σ, g, α, hσ, by rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩

private theorem s3zwTouch_left (h a b c : S3ZW1) :
    s3zwTouch (h * a) (h * b) (h * c) ↔ s3zwTouch a b c := by
  classical
  have hsame : s3zwSame (h * a) (h * b) (h * c) ↔ s3zwSame a b c := by
    simp only [s3zwSame, Prod.fst_mul, Prod.snd_mul, mul_right_inj, abTouch_left]
  have hcross : s3zwCross (h * a) (h * b) (h * c) ↔ s3zwCross a b c := by
    have hex :
        (∃ (π σ : S3) (g : OmegaOne →₀ ℤ) (α : OmegaOne), IsTransp σ ∧
          ({h * a, h * b, h * c} : Finset S3ZW1) =
            {(π, Multiplicative.ofAdd g), (π * σ, Multiplicative.ofAdd g),
             (π, Multiplicative.ofAdd (g + abTwoE α))}) ↔
        (∃ (π σ : S3) (g : OmegaOne →₀ ℤ) (α : OmegaOne), IsTransp σ ∧
          ({a, b, c} : Finset S3ZW1) =
            {(π, Multiplicative.ofAdd g), (π * σ, Multiplicative.ofAdd g),
             (π, Multiplicative.ofAdd (g + abTwoE α))}) := by
      constructor
      · rintro ⟨π, σ, g, α, hσ, heq⟩
        refine ⟨h.1⁻¹ * π, σ, g - Multiplicative.toAdd h.2, α, hσ, ?_⟩
        ext w
        have hw := Finset.ext_iff.mp heq (h * w)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3ZW1, h * w = p ↔ w = h⁻¹ * p := fun p ↦
          ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_left], fun hp ↦ by rw [hp, mul_inv_cancel_left]⟩
        have h1 : h⁻¹ * (π, Multiplicative.ofAdd g) =
            (h.1⁻¹ * π, Multiplicative.ofAdd (g - Multiplicative.toAdd h.2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
        have h2 : h⁻¹ * (π * σ, Multiplicative.ofAdd g) =
            (h.1⁻¹ * π * σ, Multiplicative.ofAdd (g - Multiplicative.toAdd h.2)) :=
          Prod.ext (by simp only [Prod.fst_mul, Prod.fst_inv, mul_assoc])
            (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
        have h3 : h⁻¹ * (π, Multiplicative.ofAdd (g + abTwoE α)) =
            (h.1⁻¹ * π, Multiplicative.ofAdd (g - Multiplicative.toAdd h.2 + abTwoE α)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp; abel))
        simpa only [hmul, h1, h2, h3, inv_mul_cancel_left] using hw
      · rintro ⟨π, σ, g, α, hσ, heq⟩
        refine ⟨h.1 * π, σ, Multiplicative.toAdd h.2 + g, α, hσ, ?_⟩
        ext w
        have hw := Finset.ext_iff.mp heq (h⁻¹ * w)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3ZW1, h⁻¹ * w = p ↔ w = h * p := fun p ↦
          ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_left], fun hp ↦ by rw [hp, inv_mul_cancel_left]⟩
        have h1 : h * (π, Multiplicative.ofAdd g) =
            (h.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd h.2 + g)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
        have h2 : h * (π * σ, Multiplicative.ofAdd g) =
            (h.1 * π * σ, Multiplicative.ofAdd (Multiplicative.toAdd h.2 + g)) :=
          Prod.ext (by simp [mul_assoc]) (Multiplicative.toAdd.injective (by simp))
        have h3 : h * (π, Multiplicative.ofAdd (g + abTwoE α)) =
            (h.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd h.2 + g + abTwoE α)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp [add_assoc]))
        simpa only [hmul, h1, h2, h3] using hw
    simp only [s3zwCross, ne_eq, mul_right_inj, hex]
  simp only [s3zwTouch, hsame, hcross]

private theorem s3zwTouch_right (h a b c : S3ZW1) :
    s3zwTouch (a * h) (b * h) (c * h) ↔ s3zwTouch a b c := by
  classical
  have hsame : s3zwSame (a * h) (b * h) (c * h) ↔ s3zwSame a b c := by
    simp only [s3zwSame, Prod.fst_mul, Prod.snd_mul, mul_left_inj]
    rw [mul_comm a.2 h.2, mul_comm b.2 h.2, mul_comm c.2 h.2, abTouch_left]
  have hcross : s3zwCross (a * h) (b * h) (c * h) ↔ s3zwCross a b c := by
    have hex :
        (∃ (π σ : S3) (g : OmegaOne →₀ ℤ) (α : OmegaOne), IsTransp σ ∧
          ({a * h, b * h, c * h} : Finset S3ZW1) =
            {(π, Multiplicative.ofAdd g), (π * σ, Multiplicative.ofAdd g),
             (π, Multiplicative.ofAdd (g + abTwoE α))}) ↔
        (∃ (π σ : S3) (g : OmegaOne →₀ ℤ) (α : OmegaOne), IsTransp σ ∧
          ({a, b, c} : Finset S3ZW1) =
            {(π, Multiplicative.ofAdd g), (π * σ, Multiplicative.ofAdd g),
             (π, Multiplicative.ofAdd (g + abTwoE α))}) := by
      constructor
      · rintro ⟨π, σ, g, α, hσ, heq⟩
        refine ⟨π * h.1⁻¹, h.1 * σ * h.1⁻¹, g - Multiplicative.toAdd h.2, α,
          by simpa only [inv_inv] using (isTransp_conj h.1⁻¹ σ).mpr hσ, ?_⟩
        ext w
        have hw := Finset.ext_iff.mp heq (w * h)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3ZW1, w * h = p ↔ w = p * h⁻¹ := fun p ↦
          ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_right], fun hp ↦ by rw [hp, inv_mul_cancel_right]⟩
        have h1 : (π, Multiplicative.ofAdd g) * h⁻¹ =
            (π * h.1⁻¹, Multiplicative.ofAdd (g - Multiplicative.toAdd h.2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h2 : (π * σ, Multiplicative.ofAdd g) * h⁻¹ =
            (π * h.1⁻¹ * (h.1 * σ * h.1⁻¹),
              Multiplicative.ofAdd (g - Multiplicative.toAdd h.2)) :=
          Prod.ext (by change π * σ * h.1⁻¹ = _; group)
            (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h3 : (π, Multiplicative.ofAdd (g + abTwoE α)) * h⁻¹ =
            (π * h.1⁻¹, Multiplicative.ofAdd (g - Multiplicative.toAdd h.2 + abTwoE α)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp; abel))
        simpa only [hmul, h1, h2, h3, mul_inv_cancel_right] using hw
      · rintro ⟨π, σ, g, α, hσ, heq⟩
        refine ⟨π * h.1, h.1⁻¹ * σ * h.1, g + Multiplicative.toAdd h.2, α,
          (isTransp_conj h.1 σ).mpr hσ, ?_⟩
        ext w
        have hw := Finset.ext_iff.mp heq (w * h⁻¹)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3ZW1, w * h⁻¹ = p ↔ w = p * h := fun p ↦
          ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_right], fun hp ↦ by rw [hp, mul_inv_cancel_right]⟩
        have h1 : (π, Multiplicative.ofAdd g) * h =
            (π * h.1, Multiplicative.ofAdd (g + Multiplicative.toAdd h.2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
        have h2 : (π * σ, Multiplicative.ofAdd g) * h =
            (π * h.1 * (h.1⁻¹ * σ * h.1),
              Multiplicative.ofAdd (g + Multiplicative.toAdd h.2)) :=
          Prod.ext (by change π * σ * h.1 = _; group) (Multiplicative.toAdd.injective (by simp))
        have h3 : (π, Multiplicative.ofAdd (g + abTwoE α)) * h =
            (π * h.1, Multiplicative.ofAdd (g + Multiplicative.toAdd h.2 + abTwoE α)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp; abel))
        simpa only [hmul, h1, h2, h3] using hw
    simp only [s3zwCross, ne_eq, mul_left_inj, hex]
  simp only [s3zwTouch, hsame, hcross]

private theorem s3zwCross_mk {σ : S3} (hσ : IsTransp σ) (α : OmegaOne) :
    s3zwCross 1 (σ, 1) (1, Multiplicative.ofAdd (abTwoE α)) := by
  classical
  refine ⟨fun h ↦ hσ.1 (congrArg Prod.fst h).symm,
    fun h ↦ abTwoE_ne_zero α (by
      simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h.symm),
    fun h ↦ hσ.1 (congrArg Prod.fst h),
    1, σ, 0, α, hσ, by simp only [ofAdd_zero, Prod.mk_one_one, one_mul, zero_add]⟩

private theorem s3zwCross_diff_cases {v w : S3ZW1} (hc : s3zwCross 1 v w) :
    (∃ σ α, IsTransp σ ∧ v = (σ, 1) ∧ w = (1, Multiplicative.ofAdd (abTwoE α))) ∨
    (∃ σ α, IsTransp σ ∧ v = (1, Multiplicative.ofAdd (abTwoE α)) ∧ w = (σ, 1)) ∨
    (∃ σ α, IsTransp σ ∧ v = (σ, 1) ∧ w = (σ, Multiplicative.ofAdd (abTwoE α))) ∨
    (∃ σ α, IsTransp σ ∧ v = (σ, Multiplicative.ofAdd (abTwoE α)) ∧ w = (σ, 1)) ∨
    (∃ σ α, IsTransp σ ∧ v = (1, Multiplicative.ofAdd (-abTwoE α)) ∧
      w = (σ, Multiplicative.ofAdd (-abTwoE α))) ∨
    (∃ σ α, IsTransp σ ∧ v = (σ, Multiplicative.ofAdd (-abTwoE α)) ∧
      w = (1, Multiplicative.ofAdd (-abTwoE α))) := by
  classical
  obtain ⟨h1v, h1w, hvw, π, σ, g, α, hσ, heq⟩ := hc
  let S : Finset S3ZW1 :=
    {(π, Multiplicative.ofAdd g), (π * σ, Multiplicative.ofAdd g),
     (π, Multiplicative.ofAdd (g + abTwoE α))}
  have h1m : (1 : S3ZW1) ∈ S := by dsimp only [S]; rw [← heq]; simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hvm : v ∈ S := by dsimp only [S]; rw [← heq]; simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hwm : w ∈ S := by dsimp only [S]; rw [← heq]; simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [S, Finset.mem_insert, Finset.mem_singleton] at h1m hvm hwm
  rcases h1m with h1 | h1 | h1 <;> rcases hvm with hv | hv | hv <;> rcases hwm with hw | hw | hw
  all_goals try exact (h1v (h1.trans hv.symm)).elim
  all_goals try exact (h1w (h1.trans hw.symm)).elim
  all_goals try exact (hvw (hv.trans hw.symm)).elim
  · have hπ : π = 1 := (congrArg Prod.fst h1).symm
    have hg : g = 0 := by simpa only [toAdd_ofAdd, Prod.snd_one,
        toAdd_one] using (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1).symm
    left; exact ⟨σ, α, hσ, by rw [hv, hπ, hg, one_mul]; rfl, by rw [hw, hπ, hg, zero_add]⟩
  · have hπ : π = 1 := (congrArg Prod.fst h1).symm
    have hg : g = 0 := by simpa only [toAdd_ofAdd, Prod.snd_one,
        toAdd_one] using (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1).symm
    right; left
    exact ⟨σ, α, hσ, by rw [hv, hπ, hg, zero_add], by rw [hw, hπ, hg, one_mul]; rfl⟩
  · have hπ : π = σ := by
      have hp : (1 : S3) = π * σ := congrArg Prod.fst h1
      have := congrArg (· * σ) hp; simpa only [mul_assoc, hσ.2, mul_one, one_mul] using this.symm
    have hg : g = 0 := by simpa only [toAdd_ofAdd, Prod.snd_one,
        toAdd_one] using (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1).symm
    right; right; left
    exact ⟨σ, α, hσ, by rw [hv, hπ, hg]; rfl, by rw [hw, hπ, hg, zero_add]⟩
  · have hπ : π = σ := by
      have hp : (1 : S3) = π * σ := congrArg Prod.fst h1
      have := congrArg (· * σ) hp; simpa only [mul_assoc, hσ.2, mul_one, one_mul] using this.symm
    have hg : g = 0 := by simpa only [toAdd_ofAdd, Prod.snd_one,
        toAdd_one] using (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1).symm
    right; right; right; left
    exact ⟨σ, α, hσ, by rw [hv, hπ, hg, zero_add], by rw [hw, hπ, hg]; rfl⟩
  · have hπ : π = 1 := (congrArg Prod.fst h1).symm
    have hg : g = -abTwoE α := by
      have h0 : (0 : OmegaOne →₀ ℤ) = g + abTwoE α := by
        simpa only [Prod.snd_one, toAdd_one, ofAdd_add, toAdd_mul,
            toAdd_ofAdd] using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1
      exact eq_neg_of_add_eq_zero_left h0.symm
    right; right; right; right; left
    exact ⟨σ, α, hσ, by rw [hv, hπ, hg], by rw [hw, hπ, hg, one_mul]⟩
  · have hπ : π = 1 := (congrArg Prod.fst h1).symm
    have hg : g = -abTwoE α := by
      have h0 : (0 : OmegaOne →₀ ℤ) = g + abTwoE α := by
        simpa only [Prod.snd_one, toAdd_one, ofAdd_add, toAdd_mul,
            toAdd_ofAdd] using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h1
      exact eq_neg_of_add_eq_zero_left h0.symm
    right; right; right; right; right
    exact ⟨σ, α, hσ, by rw [hv, hπ, hg, one_mul], by rw [hw, hπ, hg]⟩

private theorem s3zw_not_both {v w₁ w₂ : S3ZW1}
    (hs : s3zwSame 1 v w₁) (hc : s3zwCross 1 v w₂) : False := by
  have heven : ∀ δ : OmegaOne, Even (Multiplicative.toAdd v.2 δ) := by
    intro δ
    rcases s3zwCross_diff_cases hc with
      ⟨_, _, _, rfl, _⟩ | ⟨_, α, _, rfl, _⟩ | ⟨_, _, _, rfl, _⟩ |
      ⟨_, α, _, rfl, _⟩ | ⟨_, α, _, rfl, _⟩ | ⟨_, α, _, rfl, _⟩
    · simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply, Even.zero]
    · simp only [toAdd_ofAdd, abTwoE, Finsupp.single_apply]; split_ifs <;> simp
    · simp only [toAdd_one, Finsupp.coe_zero, Pi.zero_apply, Even.zero]
    · simp only [toAdd_ofAdd, abTwoE, Finsupp.single_apply]; split_ifs <;> simp
    · simp only [toAdd_ofAdd, Finsupp.neg_apply, abTwoE, Finsupp.single_apply]
      split_ifs <;> simp
    · simp only [toAdd_ofAdd, Finsupp.neg_apply, abTwoE, Finsupp.single_apply]
      split_ifs <;> simp
  have hodd : ∃ δ : OmegaOne, Multiplicative.toAdd v.2 δ = 1 ∨
      Multiplicative.toAdd v.2 δ = -1 := by
    rcases abTouch_diff_cases ℤ (by omega) hs.2.2 with
      ⟨α, _, _, _, _, hv, _⟩ | ⟨α, _, _, _, _, hv, _⟩ |
      ⟨_, β, γ, _, hβγ, hv, _⟩ | ⟨_, β, γ, _, hβγ, hv, _⟩ |
      ⟨α, β, γ, hαβ, hβγ, hv, _⟩ | ⟨α, β, γ, hαβ, hβγ, hv, _⟩
    · exact ⟨α, Or.inl (by simp only [hv, abE, Finsupp.single_eq_same])⟩
    · exact ⟨α, Or.inr (by simp [hv, abE])⟩
    · refine ⟨β, Or.inl ?_⟩
      simp only [hv, abE, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same, ne_eq, hβγ.ne',
          not_false_eq_true, Finsupp.single_eq_of_ne', add_zero]
    · refine ⟨β, Or.inr ?_⟩
      simp only [hv, abE, neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
          Pi.neg_apply, ne_eq, hβγ.ne', not_false_eq_true, Finsupp.single_eq_of_ne', neg_zero,
          Finsupp.single_eq_same, Int.reduceNeg, zero_add]
    · refine ⟨α, Or.inl ?_⟩
      simp only [hv, abE, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same, ne_eq, hαβ.ne',
          not_false_eq_true, Finsupp.single_eq_of_ne', add_zero, (hαβ.trans hβγ).ne']
    · refine ⟨α, Or.inr ?_⟩
      simp only [hv, abE, neg_add_rev, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply,
          Pi.neg_apply, ne_eq, (hαβ.trans hβγ).ne', not_false_eq_true, Finsupp.single_eq_of_ne',
          neg_zero, hαβ.ne', Finsupp.single_eq_same, Int.reduceNeg, zero_add]
  obtain ⟨δ, h1 | hm1⟩ := hodd
  · obtain ⟨k, hk⟩ := heven δ; omega
  · obtain ⟨k, hk⟩ := heven δ; omega

private theorem s3zwTouch_diff_card_le3 {a b c : S3ZW1} (ht : s3zwTouch a b c) :
    (Multiplicative.toAdd (a⁻¹ * b).2).support.card ≤ 3 := by
  have ht' : s3zwTouch 1 (a⁻¹ * b) (a⁻¹ * c) := by
    simpa only [inv_mul_cancel] using (s3zwTouch_left a⁻¹ a b c).mpr ht
  rcases ht' with ⟨_, _, hab⟩ | hc
  · have := abTouch_diff_card_le3 ℤ (by omega) hab
    simpa only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, ge_iff_le, Prod.snd_one,
        toAdd_one, sub_zero] using this
  · rcases s3zwCross_diff_cases hc with
      ⟨_, _, _, hv, _⟩ | ⟨_, α, _, hv, _⟩ | ⟨_, _, _, hv, _⟩ |
      ⟨_, α, _, hv, _⟩ | ⟨_, α, _, hv, _⟩ | ⟨_, α, _, hv, _⟩
    · rw [hv]; simp only [toAdd_one, Finsupp.support_zero, Finset.card_empty, zero_le]
    · rw [hv]; simp only [toAdd_ofAdd, abTwoE]
      have : (Finsupp.single α (2 : ℤ)).support ⊆ {α} := Finsupp.support_single_subset
      exact (Finset.card_le_card this).trans (by simp)
    · rw [hv]; simp only [toAdd_one, Finsupp.support_zero, Finset.card_empty, zero_le]
    · rw [hv]; simp only [toAdd_ofAdd, abTwoE]
      have : (Finsupp.single α (2 : ℤ)).support ⊆ {α} := Finsupp.support_single_subset
      exact (Finset.card_le_card this).trans (by simp)
    · rw [hv]; simp only [toAdd_ofAdd, Finsupp.support_neg, abTwoE]
      have : (Finsupp.single α (2 : ℤ)).support ⊆ {α} := Finsupp.support_single_subset
      exact (Finset.card_le_card this).trans (by simp)
    · rw [hv]; simp only [toAdd_ofAdd, Finsupp.support_neg, abTwoE]
      have : (Finsupp.single α (2 : ℤ)).support ⊆ {α} := Finsupp.support_single_subset
      exact (Finset.card_le_card this).trans (by simp)

private theorem s3zwTouch_uncountable_deg_iff (v : S3ZW1) :
    ¬({w : S3ZW1 | s3zwTouch 1 v w}).Countable ↔
      (v.1 = 1 ∧ ∃ α : OmegaOne,
        Multiplicative.toAdd v.2 = abE ℤ α ∨ Multiplicative.toAdd v.2 = -abE ℤ α) ∨
      (IsTransp v.1 ∧ v.2 = 1) := by
  have hunion : {w : S3ZW1 | s3zwTouch 1 v w} =
      {w : S3ZW1 | s3zwSame 1 v w} ∪ {w : S3ZW1 | s3zwCross 1 v w} := rfl
  constructor
  · intro hunc
    rw [hunion] at hunc
    by_cases hs : ¬({w : S3ZW1 | s3zwSame 1 v w}).Countable
    · left
      have hv1 : v.1 = 1 := by
        by_contra hne
        apply hs
        have : {w : S3ZW1 | s3zwSame 1 v w} = ∅ := by
          ext w; exact ⟨fun hw ↦ hne hw.1.symm, False.elim⟩
        rw [this]; exact countable_empty
      refine ⟨hv1, (abTouch_uncountable_deg_iff ℤ (by omega) v.2).mp fun hcnt ↦ hs ?_⟩
      have hsub : {w : S3ZW1 | s3zwSame 1 v w} ⊆ (fun u ↦ ((1 : S3), u)) ''
          {u : AbSumW1 ℤ | abTouch ℤ 1 v.2 u} := fun w hw ↦
        ⟨w.2, hw.2.2, Prod.ext hw.2.1 rfl⟩
      exact (hcnt.image _).mono hsub
    · push Not at hs
      have hc : ¬({w : S3ZW1 | s3zwCross 1 v w}).Countable := fun hc' ↦ hunc (hs.union hc')
      right
      by_contra hnot
      apply hc
      have hsub : {w : S3ZW1 | s3zwCross 1 v w} ⊆
          (fun σ : S3 ↦ (σ, (1 : AbSumW1 ℤ))) '' univ ∪
          (fun σ : S3 ↦ (σ, v.2)) '' univ := by
        intro w hw
        rcases s3zwCross_diff_cases hw with
          ⟨σ, _, hσ, hv, _⟩ | ⟨σ, _, _, _, rfl⟩ | ⟨σ, _, hσ, hv, _⟩ |
          ⟨σ, _, _, _, rfl⟩ | ⟨σ, α, _, hv, rfl⟩ | ⟨σ, α, _, hv, rfl⟩
        · exact (hnot ⟨hv ▸ hσ, hv ▸ rfl⟩).elim
        · exact Or.inl ⟨σ, mem_univ _, rfl⟩
        · exact (hnot ⟨hv ▸ hσ, hv ▸ rfl⟩).elim
        · exact Or.inl ⟨σ, mem_univ _, rfl⟩
        · exact Or.inr ⟨σ, mem_univ _, by rw [hv]⟩
        · exact Or.inr ⟨1, mem_univ _, by rw [hv]⟩
      exact (((to_countable _).image _).union ((to_countable _).image _)).mono hsub
  · rintro (⟨hv1, α, hv2⟩ | ⟨hσ, hv2⟩) hcnt
    · have hcnt2 : ({u : AbSumW1 ℤ | abTouch ℤ 1 v.2 u}).Countable := by
        have hpre : {u : AbSumW1 ℤ | abTouch ℤ 1 v.2 u} ⊆
            (fun u ↦ ((1 : S3), u)) ⁻¹' {w : S3ZW1 | s3zwTouch 1 v w} := fun u hu ↦
          Or.inl ⟨hv1.symm, rfl, hu⟩
        exact (hcnt.preimage fun _ _ h ↦ (Prod.mk.inj h).2).mono hpre
      exact (abTouch_uncountable_deg_iff ℤ (by omega) v.2).mpr ⟨α, hv2⟩ hcnt2
    · have hv_eq : v = (v.1, 1) := Prod.ext rfl hv2
      let emb : OmegaOne → S3ZW1 := fun α ↦ (1, Multiplicative.ofAdd (abTwoE α))
      have hinj : Injective emb := fun α₁ α₂ h ↦ by
        have h1 := DFunLike.congr_fun
          (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h) α₁
        simp only [emb, toAdd_ofAdd, abTwoE, Finsupp.single_eq_same, Finsupp.single_apply] at h1
        by_contra hne
        simp only [Ne.symm hne, ite_false] at h1; omega
      exact not_countable_univ ((hcnt.preimage hinj).mono fun α _ ↦
        Or.inr (hv_eq ▸ s3zwCross_mk hσ α))

private def s3zwHasDeg2 (v : S3ZW1) : Prop :=
  ∃ w u₁ u₂ : S3ZW1, u₁ ≠ u₂ ∧ s3zwTouch 1 v w ∧ s3zwTouch 1 w u₁ ∧ s3zwTouch 1 w u₂

private def s3zwHasDeg4 (v : S3ZW1) : Prop :=
  ∃ w u₁ u₂ u₃ u₄ : S3ZW1,
    u₁ ≠ u₂ ∧ u₁ ≠ u₃ ∧ u₁ ≠ u₄ ∧ u₂ ≠ u₃ ∧ u₂ ≠ u₄ ∧ u₃ ≠ u₄ ∧
    s3zwTouch 1 v w ∧ s3zwTouch 1 w u₁ ∧ s3zwTouch 1 w u₂ ∧
    s3zwTouch 1 w u₃ ∧ s3zwTouch 1 w u₄

private theorem s3zw_classA_not_deg2 (α : OmegaOne) :
    ¬s3zwHasDeg2 (1, Multiplicative.ofAdd (abE ℤ α)) := by
  rintro ⟨w, u₁, u₂, hne, hvw, hu1, hu2⟩
  have hv_same : s3zwSame 1 (1, Multiplicative.ofAdd (abE ℤ α)) w := by
    rcases hvw with h | hc
    · exact h
    · exfalso
      have hs0 : s3zwSame 1 (1, Multiplicative.ofAdd (abE ℤ α))
          (1, Multiplicative.ofAdd (abE ℤ α + abE ℤ (Order.succ α) +
            abE ℤ (Order.succ (Order.succ α)))) :=
        ⟨rfl, rfl, abTouch_mk ℤ (by omega) (Order.lt_succ α) (Order.lt_succ (Order.succ α))⟩
      exact s3zw_not_both hs0 hc
  have hw_same : ∀ u, s3zwTouch 1 w u → s3zwSame 1 w u := fun u hu ↦ by
    rcases hu with h | hc
    · exact h
    · exfalso
      have hsw : s3zwSame 1 w (1, Multiplicative.ofAdd (abE ℤ α)) :=
        ⟨hv_same.2.1, hv_same.1,
          (AbSumW1Data ℤ (by omega) (by omega) fun z ↦ ⟨z, Int.cast_id⟩).touch_symm23
            _ _ _ hv_same.2.2⟩
      exact s3zw_not_both hsw hc
  have h1 := hw_same u₁ hu1
  have h2 := hw_same u₂ hu2
  have he1 : u₁ = (1, Multiplicative.ofAdd (abE ℤ α)) :=
    Prod.ext h1.2.1.symm (abTouch_pos_e_deg1 ℤ (by omega) (by omega) α hv_same.2.2 h1.2.2)
  have he2 : u₂ = (1, Multiplicative.ofAdd (abE ℤ α)) :=
    Prod.ext h2.2.1.symm (abTouch_pos_e_deg1 ℤ (by omega) (by omega) α hv_same.2.2 h2.2.2)
  exact hne (he1.trans he2.symm)

private theorem s3zw_classC_deg2_not_deg4 {σ : S3} (hσ : IsTransp σ) :
    s3zwHasDeg2 (σ, 1) ∧ ¬s3zwHasDeg4 (σ, 1) := by
  constructor
  · obtain ⟨σ₁, σ₂, _, h12, _, _, hσ1, hσ2, _⟩ := isTransp_three
    have hsym : ∀ a b : S3ZW1, s3zwTouch 1 a b → s3zwTouch 1 b a := fun a b h ↦
      s3zwTouch_symm23 h
    refine ⟨(1, Multiplicative.ofAdd (abTwoE ⊥)), (σ₁, 1), (σ₂, 1),
      fun h ↦ h12 (congrArg Prod.fst h),
      Or.inr (s3zwCross_mk hσ ⊥),
      hsym _ _ (Or.inr (s3zwCross_mk hσ1 ⊥)),
      hsym _ _ (Or.inr (s3zwCross_mk hσ2 ⊥))⟩
  · rintro ⟨w, u₁, u₂, u₃, u₄, h12, h13, h14, h23, h24, h34, hvw, hu1, hu2, hu3, hu4⟩
    have hv_cross : s3zwCross 1 (σ, 1) w := by
      rcases hvw with h | hc
      · exact (hσ.1 h.1.symm).elim
      · exact hc
    have hw_cross : ∀ u, s3zwTouch 1 w u → s3zwCross 1 w u := fun u hu ↦ by
      rcases hu with h | hc
      · exfalso
        have hc' : s3zwCross 1 w (σ, 1) := by
          rcases s3zwTouch_symm23 (Or.inr hv_cross) with hs' | hc'
          · exact (hσ.1 hs'.2.1.symm).elim
          · exact hc'
        exact s3zw_not_both h hc'
      · exact hc
    have hu_tr : ∀ u, s3zwCross 1 w u → IsTransp u.1 ∧ u.2 = 1 := by
      intro u hu
      rcases s3zwCross_diff_cases hv_cross with
        ⟨_, α, _, _, rfl⟩ | ⟨_, _, _, hv, _⟩ | ⟨σ', α, hσ', _, rfl⟩ |
        ⟨_, _, _, hv, _⟩ | ⟨_, _, _, hv, _⟩ | ⟨_, _, _, hv, _⟩
      · rcases s3zwCross_diff_cases hu with
          ⟨_, _, _, hw, _⟩ | ⟨τ, _, hτ, _, rfl⟩ | ⟨_, _, _, hw, _⟩ |
          ⟨_, _, hτ, hw, _⟩ | ⟨_, β, _, hw, _⟩ | ⟨τ, _, hτ, hw, _⟩
        · exact (abTwoE_ne_zero α (by
            simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw)).elim
        · exact ⟨hτ, rfl⟩
        · exact (abTwoE_ne_zero α (by
            simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw)).elim
        · exact (hτ.1 (congrArg Prod.fst hw).symm).elim
        · have h0 := DFunLike.congr_fun
            (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw) α
          simp only [toAdd_ofAdd, Finsupp.neg_apply, abTwoE, Finsupp.single_eq_same,
            Finsupp.single_apply] at h0
          split_ifs at h0
          omega
        · exact (hτ.1 (congrArg Prod.fst hw).symm).elim
      · exact (hσ.1 (congrArg Prod.fst hv)).elim
      · rcases s3zwCross_diff_cases hu with
          ⟨_, _, _, hw, _⟩ | ⟨_, _, _, hw, _⟩ | ⟨_, _, _, hw, _⟩ |
          ⟨τ, _, hτ, _, rfl⟩ | ⟨_, _, _, hw, _⟩ | ⟨_, β, _, hw, _⟩
        · exact (abTwoE_ne_zero α (by
            simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw)).elim
        · exact (hσ'.1 (congrArg Prod.fst hw)).elim
        · exact (abTwoE_ne_zero α (by
            simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw)).elim
        · exact ⟨hτ, rfl⟩
        · exact (hσ'.1 (congrArg Prod.fst hw)).elim
        · have h0 := DFunLike.congr_fun
            (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hw) α
          simp only [toAdd_ofAdd, Finsupp.neg_apply, abTwoE, Finsupp.single_eq_same,
            Finsupp.single_apply] at h0
          split_ifs at h0
          omega
      · exact (abTwoE_ne_zero _ (by
          simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hv.symm)).elim
      · exact (hσ.1 (congrArg Prod.fst hv)).elim
      · exact (abTwoE_ne_zero _ (by
          simpa using congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) hv.symm)).elim
    have h1 := hu_tr u₁ (hw_cross u₁ hu1)
    have h2 := hu_tr u₂ (hw_cross u₂ hu2)
    have h3 := hu_tr u₃ (hw_cross u₃ hu3)
    have h4 := hu_tr u₄ (hw_cross u₄ hu4)
    have hfne : ∀ {a b : S3ZW1}, a ≠ b → a.2 = 1 → b.2 = 1 → a.1 ≠ b.1 :=
      fun hab ha hb hfst ↦ hab (Prod.ext hfst (ha.trans hb.symm))
    let F : Finset S3 := {u₁.1, u₂.1, u₃.1, u₄.1}
    have hF4 : F.card = 4 := by
      rw [Finset.card_insert_of_notMem (by
          simp [hfne h12 h1.2 h2.2, hfne h13 h1.2 h3.2, hfne h14 h1.2 h4.2]),
        Finset.card_insert_of_notMem (by
          simp [hfne h23 h2.2 h3.2, hfne h24 h2.2 h4.2]),
        Finset.card_pair (hfne h34 h3.2 h4.2)]
    have hFsub : F ⊆ Finset.univ.filter IsTransp := by
      intro τ hτ
      simp only [F, Finset.mem_insert, Finset.mem_singleton] at hτ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rcases hτ with rfl | rfl | rfl | rfl
      · exact h1.1
      · exact h2.1
      · exact h3.1
      · exact h4.1
    have hcard3 : (Finset.univ.filter IsTransp).card = 3 := by decide
    have := Finset.card_le_card hFsub
    omega

private theorem s3zw_classB_deg4 (α : OmegaOne) :
    s3zwHasDeg4 (1, Multiplicative.ofAdd (-abE ℤ α)) := by
  let β := max (Order.succ α) (w1Nat 4)
  let γ := Order.succ β
  have hαβ : α < β := lt_of_lt_of_le (Order.lt_succ α) (le_max_left _ _)
  have hβγ : β < γ := Order.lt_succ β
  have hkβ : ∀ k < 4, w1Nat k < β := fun k hk ↦
    lt_of_lt_of_le (w1Nat_strictMono hk) (le_max_right _ _)
  let w : S3ZW1 := (1, Multiplicative.ofAdd (abE ℤ β + abE ℤ γ))
  let u (k : ℕ) : S3ZW1 := (1, Multiplicative.ofAdd (-abE ℤ (w1Nat k)))
  have hne : ∀ {i j : ℕ}, i < j → u i ≠ u j := fun {i j} hij h ↦ by
    have h0 := DFunLike.congr_fun
      (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h) (w1Nat i)
    simp only [u, toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
      Finsupp.single_apply, (w1Nat_strictMono hij).ne', ite_false, neg_zero] at h0
    omega
  have htouch : ∀ k < 4, s3zwTouch 1 w (u k) := fun k hk ↦
    s3zwTouch_symm23 (Or.inl ⟨rfl, rfl, (abTouch_neg_e_iff ℤ (by omega) (by omega)
      (w1Nat k) w.2).mpr ⟨β, γ, hkβ k hk, hβγ, by simp [w]⟩⟩)
  exact ⟨w, u 0, u 1, u 2, u 3,
    hne (by decide), hne (by decide), hne (by decide),
    hne (by decide), hne (by decide), hne (by decide),
    Or.inl ⟨rfl, rfl, (abTouch_neg_e_iff ℤ (by omega) (by omega) α w.2).mpr
      ⟨β, γ, hαβ, hβγ, by simp only [ofAdd_add, toAdd_mul, toAdd_ofAdd, w]⟩⟩,
    htouch 0 (by decide), htouch 1 (by decide), htouch 2 (by decide), htouch 3 (by decide)⟩

private theorem s3zw_classB_iff (v : S3ZW1) :
    (¬({w : S3ZW1 | s3zwTouch 1 v w}).Countable ∧ s3zwHasDeg4 v) ↔
    ∃ α : OmegaOne, v = (1, Multiplicative.ofAdd (-abE ℤ α)) := by
  constructor
  · rintro ⟨hunc, hd4⟩
    rcases (s3zwTouch_uncountable_deg_iff v).mp hunc with ⟨hv1, α, hpos | hneg⟩ | ⟨hσ, hv2⟩
    · exfalso
      have hveq : v = (1, Multiplicative.ofAdd (abE ℤ α)) :=
        Prod.ext hv1 (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using hpos))
      obtain ⟨w, u₁, u₂, _, _, h12, _, _, _, _, _, hvw, hu1, hu2, _, _⟩ := hveq ▸ hd4
      exact s3zw_classA_not_deg2 α ⟨w, u₁, u₂, h12, hvw, hu1, hu2⟩
    · exact ⟨α, Prod.ext hv1 (Multiplicative.toAdd.injective (by simpa using hneg))⟩
    · exfalso
      have hveq : v = (v.1, 1) := Prod.ext rfl hv2
      exact (s3zw_classC_deg2_not_deg4 hσ).2 (hveq ▸ hd4)
  · rintro ⟨α, rfl⟩
    exact ⟨(s3zwTouch_uncountable_deg_iff _).mpr (Or.inl ⟨rfl, α, Or.inr (by simp)⟩),
      s3zw_classB_deg4 α⟩

private theorem s3zwTouch_step_neg {f : S3ZW1 ≃ S3ZW1}
    (hf : ∀ a b c, s3zwTouch (f a) (f b) (f c) ↔ s3zwTouch a b c)
    (g : S3ZW1) (α : OmegaOne) :
    f (g * (1, Multiplicative.ofAdd (-abE ℤ α))) =
      f g * (1, Multiplicative.ofAdd (-abE ℤ α)) := by
  let φ : S3ZW1 ≃ S3ZW1 := (Equiv.mulLeft g).trans (f.trans (Equiv.mulLeft (f g)⁻¹))
  have hφ1 : φ 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
      inv_mul_cancel, φ]
  have hφt : ∀ a b c, s3zwTouch (φ a) (φ b) (φ c) ↔ s3zwTouch a b c := fun a b c ↦ by
    simp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft, s3zwTouch_left, hf]
  have hφs1 : φ.symm 1 = 1 := φ.symm_apply_eq.mpr hφ1.symm
  have hφst : ∀ a b c, s3zwTouch (φ.symm a) (φ.symm b) (φ.symm c) ↔ s3zwTouch a b c :=
    fun a b c ↦ by simpa only [
        Equiv.apply_symm_apply] using (hφt (φ.symm a) (φ.symm b) (φ.symm c)).symm
  have hmap : ∀ β : OmegaOne, ∃ γ : OmegaOne,
      φ (1, Multiplicative.ofAdd (-abE ℤ β)) = (1, Multiplicative.ofAdd (-abE ℤ γ)) := by
    intro β
    apply (s3zw_classB_iff _).mp
    have h0 := (s3zw_classB_iff (1, Multiplicative.ofAdd (-abE ℤ β))).mpr ⟨β, rfl⟩
    refine ⟨fun hcnt ↦ h0.1 ?_, ?_⟩
    · have hpre : {w | s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ β)) w} =
          φ ⁻¹' {w | s3zwTouch 1 (φ (1, Multiplicative.ofAdd (-abE ℤ β))) w} := by
        ext w; simp only [mem_ofPred_eq, mem_preimage]
        exact (hφt 1 _ w).symm.trans (by rw [hφ1])
      exact hpre ▸ hcnt.preimage φ.injective
    · obtain ⟨w, u₁, u₂, u₃, u₄, h12, h13, h14, h23, h24, h34, hvw, hu1, hu2, hu3, hu4⟩ := h0.2
      refine ⟨φ w, φ u₁, φ u₂, φ u₃, φ u₄,
        fun h ↦ h12 (φ.injective h), fun h ↦ h13 (φ.injective h), fun h ↦ h14 (φ.injective h),
        fun h ↦ h23 (φ.injective h), fun h ↦ h24 (φ.injective h), fun h ↦ h34 (φ.injective h),
        ?_, ?_, ?_, ?_, ?_⟩ <;> rwa [← hφ1, hφt]
  choose σ hσ using hmap
  have hmapi : ∀ γ : OmegaOne, ∃ β : OmegaOne,
      φ.symm (1, Multiplicative.ofAdd (-abE ℤ γ)) = (1, Multiplicative.ofAdd (-abE ℤ β)) := by
    intro γ
    apply (s3zw_classB_iff _).mp
    have h0 := (s3zw_classB_iff (1, Multiplicative.ofAdd (-abE ℤ γ))).mpr ⟨γ, rfl⟩
    refine ⟨fun hcnt ↦ h0.1 ?_, ?_⟩
    · have hpre : {w | s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ γ)) w} =
          φ.symm ⁻¹' {w | s3zwTouch 1 (φ.symm (1, Multiplicative.ofAdd (-abE ℤ γ))) w} := by
        ext w; simp only [mem_ofPred_eq, mem_preimage]
        exact (hφst 1 _ w).symm.trans (by rw [hφs1])
      exact hpre ▸ hcnt.preimage φ.symm.injective
    · obtain ⟨w, u₁, u₂, u₃, u₄, h12, h13, h14, h23, h24, h34, hvw, hu1, hu2, hu3, hu4⟩ := h0.2
      refine ⟨φ.symm w, φ.symm u₁, φ.symm u₂, φ.symm u₃, φ.symm u₄,
        fun h ↦ h12 (φ.symm.injective h), fun h ↦ h13 (φ.symm.injective h),
        fun h ↦ h14 (φ.symm.injective h), fun h ↦ h23 (φ.symm.injective h),
        fun h ↦ h24 (φ.symm.injective h), fun h ↦ h34 (φ.symm.injective h),
        ?_, ?_, ?_, ?_, ?_⟩ <;> rwa [← hφs1, hφst]
  choose σi hσi using hmapi
  have hinjE : ∀ α₁ α₂ : OmegaOne,
      ((1 : S3), Multiplicative.ofAdd (-abE ℤ α₁)) = (1, Multiplicative.ofAdd (-abE ℤ α₂)) →
        α₁ = α₂ := fun α₁ α₂ h ↦ by
    have h1 := DFunLike.congr_fun
      (congrArg (fun p : S3ZW1 ↦ Multiplicative.toAdd p.2) h) α₁
    simp only [toAdd_ofAdd, Finsupp.neg_apply, abE, Finsupp.single_eq_same,
      Finsupp.single_apply] at h1
    by_contra hne
    simp only [Ne.symm hne, ite_false, neg_zero] at h1; omega
  have hneg_same : ∀ β w, s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ β)) w ↔
      w.1 = 1 ∧ abTouch ℤ 1 (Multiplicative.ofAdd (-abE ℤ β)) w.2 := fun β w ↦ by
    constructor
    · rintro (⟨_, hw1, h⟩ | hc)
      · exact ⟨hw1.symm, h⟩
      · exfalso
        have hs0 : s3zwSame 1 (1, Multiplicative.ofAdd (-abE ℤ β))
            (1, Multiplicative.ofAdd (abE ℤ (Order.succ β) +
              abE ℤ (Order.succ (Order.succ β)))) :=
          ⟨rfl, rfl, (abTouch_neg_e_iff ℤ (by omega) (by omega) β _).mpr
            ⟨Order.succ β, Order.succ (Order.succ β), Order.lt_succ β,
              Order.lt_succ (Order.succ β), by simp only [ofAdd_add, toAdd_mul, toAdd_ofAdd]⟩⟩
        exact s3zw_not_both hs0 hc
    · rintro ⟨hw1, h⟩; exact Or.inl ⟨rfl, hw1.symm, h⟩
  have hsub_iff : ∀ α₁ α₂ : OmegaOne,
      (∀ w : S3ZW1, s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ α₂)) w →
        s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ α₁)) w) ↔ α₁ ≤ α₂ := by
    intro α₁ α₂
    constructor
    · intro hsub
      by_contra hnot
      have hlt : α₂ < α₁ := lt_of_not_ge hnot
      let w : S3ZW1 := (1, Multiplicative.ofAdd (abE ℤ α₁ + abE ℤ (Order.succ α₁)))
      have hw2 : s3zwTouch 1 (1, Multiplicative.ofAdd (-abE ℤ α₂)) w :=
        (hneg_same α₂ w).mpr ⟨rfl, (abTouch_neg_e_iff ℤ (by omega) (by omega) α₂ w.2).mpr
          ⟨α₁, Order.succ α₁, hlt, Order.lt_succ α₁, by simp [w]⟩⟩
      obtain ⟨β, γ, h1, h2, hw1⟩ :=
        (abTouch_neg_e_iff ℤ (by omega) (by omega) α₁ w.2).mp ((hneg_same α₁ w).mp (hsub w hw2)).2
      have hsup : ({α₁, Order.succ α₁} : Finset OmegaOne) = {β, γ} := by
        rw [← ab_supp_sum2 ℤ (by omega) (Order.lt_succ α₁), ← ab_supp_sum2 ℤ (by omega) h2]
        exact congrArg Finsupp.support hw1
      have hm : α₁ ∈ ({β, γ} : Finset OmegaOne) := hsup ▸ by simp only [Finset.mem_insert,
          Finset.mem_singleton, true_or]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      rcases hm with rfl | rfl
      · exact h1.ne rfl
      · exact (h1.trans h2).ne rfl
    · intro hle w hw
      obtain ⟨hw1, hw'⟩ := (hneg_same α₂ w).mp hw
      obtain ⟨β, γ, h1, h2, hwe⟩ := (abTouch_neg_e_iff ℤ (by omega) (by omega) α₂ w.2).mp hw'
      exact (hneg_same α₁ w).mpr ⟨hw1, (abTouch_neg_e_iff ℤ (by omega) (by omega) α₁ w.2).mpr
        ⟨β, γ, lt_of_le_of_lt hle h1, h2, hwe⟩⟩
  let iso : OmegaOne ≃o OmegaOne :=
    { toFun := σ
      invFun := σi
      left_inv := fun β ↦ hinjE _ _ (by rw [← hσi, ← hσ, Equiv.symm_apply_apply])
      right_inv := fun γ ↦ hinjE _ _ (by rw [← hσ, ← hσi, Equiv.apply_symm_apply])
      map_rel_iff' := fun {α₁ α₂} ↦ by
        change σ α₁ ≤ σ α₂ ↔ α₁ ≤ α₂
        rw [← hsub_iff (σ α₁) (σ α₂), ← hsub_iff α₁ α₂]
        constructor
        · intro h w hw
          have h1 : s3zwTouch 1 (φ (1, Multiplicative.ofAdd (-abE ℤ α₂))) (φ w) := by
            rw [← hφ1, hφt]; exact hw
          rw [hσ α₂] at h1
          have h2 := h (φ w) h1
          rwa [← hσ α₁, ← hφ1, hφt] at h2
        · intro h w hw
          rw [← hσ α₂, ← φ.apply_symm_apply w, ← hφ1, hφt] at hw
          have h1 := h (φ.symm w) hw
          rwa [← hσ α₁, ← φ.apply_symm_apply w, ← hφ1, hφt] }
  have hfix : σ α = α := w1_iso_eq_id iso α
  have h1 := hσ α
  rw [hfix] at h1
  dsimp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft] at h1
  exact inv_mul_eq_iff_eq_mul.mp h1

private theorem s3zwTouch_struct {f : S3ZW1 ≃ S3ZW1}
    (hf : ∀ a b c, s3zwTouch (f a) (f b) (f c) ↔ s3zwTouch a b c) (hf1 : f 1 = 1) :
    ∀ x : S3ZW1, f x = ((f (x.1, 1)).1, x.2) := by
  have hclassC : ∀ v : S3ZW1,
      (¬({w : S3ZW1 | s3zwTouch 1 v w}).Countable ∧ s3zwHasDeg2 v ∧ ¬s3zwHasDeg4 v) ↔
      (IsTransp v.1 ∧ v.2 = 1) := by
    intro v
    constructor
    · rintro ⟨hunc, hd2, hnd4⟩
      rcases (s3zwTouch_uncountable_deg_iff v).mp hunc with ⟨hv1, α, hpos | hneg⟩ | hC
      · exfalso
        have hveq : v = (1, Multiplicative.ofAdd (abE ℤ α)) :=
          Prod.ext hv1 (Multiplicative.toAdd.injective (by simpa only [toAdd_ofAdd] using hpos))
        exact s3zw_classA_not_deg2 α (hveq ▸ hd2)
      · exfalso
        have hveq : v = (1, Multiplicative.ofAdd (-abE ℤ α)) :=
          Prod.ext hv1 (Multiplicative.toAdd.injective (by simpa using hneg))
        exact hnd4 (hveq ▸ s3zw_classB_deg4 α)
      · exact hC
    · rintro ⟨hσ, hv2⟩
      have hveq : v = (v.1, 1) := Prod.ext rfl hv2
      exact ⟨(s3zwTouch_uncountable_deg_iff _).mpr (Or.inr ⟨hσ, hv2⟩),
        hveq ▸ (s3zw_classC_deg2_not_deg4 hσ).1, hveq ▸ (s3zw_classC_deg2_not_deg4 hσ).2⟩
  have hstep_neg : ∀ (g : S3ZW1) (α : OmegaOne),
      f (g * (1, Multiplicative.ofAdd (-abE ℤ α))) =
        f g * (1, Multiplicative.ofAdd (-abE ℤ α)) := fun g α ↦ s3zwTouch_step_neg hf g α
  have hstep_pos : ∀ (g : S3ZW1) (α : OmegaOne),
      f (g * (1, Multiplicative.ofAdd (abE ℤ α))) =
        f g * (1, Multiplicative.ofAdd (abE ℤ α)) := fun g α ↦ by
    have h1 := hstep_neg (g * (1, Multiplicative.ofAdd (abE ℤ α))) α
    have hc : g * (1, Multiplicative.ofAdd (abE ℤ α)) * (1, Multiplicative.ofAdd (-abE ℤ α)) = g :=
      Prod.ext (by simp) (Multiplicative.toAdd.injective (by simp))
    rw [hc] at h1
    have h2 := congrArg (· * (1, Multiplicative.ofAdd (abE ℤ α))) h1
    have h3 : f (g * (1, Multiplicative.ofAdd (abE ℤ α))) *
        (1, Multiplicative.ofAdd (-abE ℤ α)) * (1, Multiplicative.ofAdd (abE ℤ α)) =
        f (g * (1, Multiplicative.ofAdd (abE ℤ α))) :=
      Prod.ext (by simp) (Multiplicative.toAdd.injective (by simp))
    rw [h3] at h2
    exact h2.symm
  have hstep_z : ∀ (g : S3ZW1) (y : OmegaOne →₀ ℤ),
      f (g * (1, Multiplicative.ofAdd y)) = f g * (1, Multiplicative.ofAdd y) := by
    have hstep_int : ∀ (k : ℤ) (g : S3ZW1) (α : OmegaOne),
        f (g * (1, Multiplicative.ofAdd (Finsupp.single α k))) =
          f g * (1, Multiplicative.ofAdd (Finsupp.single α k)) := by
      intro k
      induction k using Int.induction_on with
      | zero => intro g α; simp only [Finsupp.single_zero, ofAdd_zero, Prod.mk_one_one, mul_one]
      | succ n ih =>
        intro g α
        have h1 : ((1 : S3), Multiplicative.ofAdd (Finsupp.single α ((n : ℤ) + 1))) =
            (1, Multiplicative.ofAdd (Finsupp.single α (n : ℤ))) *
              (1, Multiplicative.ofAdd (abE ℤ α)) :=
          Prod.ext (by simp) (Multiplicative.toAdd.injective (by simp [abE, Finsupp.single_add]))
        rw [h1, ← mul_assoc, hstep_pos, ih, mul_assoc]
      | pred n ih =>
        intro g α
        have h1 : ((1 : S3), Multiplicative.ofAdd (Finsupp.single α (-(n : ℤ) - 1))) =
            (1, Multiplicative.ofAdd (Finsupp.single α (-(n : ℤ)))) *
              (1, Multiplicative.ofAdd (-abE ℤ α)) :=
          Prod.ext (by simp) (Multiplicative.toAdd.injective
            (by simp [abE, sub_eq_add_neg, Finsupp.single_add]))
        rw [h1, ← mul_assoc, hstep_neg, ih, mul_assoc]
    intro g y
    induction y using Finsupp.induction with
    | zero => simp only [ofAdd_zero, Prod.mk_one_one, mul_one]
    | single_add α k y _ _ ih =>
      have h1 : ((1 : S3), Multiplicative.ofAdd (Finsupp.single α k + y)) =
          (1, Multiplicative.ofAdd y) * (1, Multiplicative.ofAdd (Finsupp.single α k)) :=
        Prod.ext (by simp) (Multiplicative.toAdd.injective (by simp [add_comm]))
      rw [h1, ← mul_assoc, hstep_int, ih, mul_assoc]
  have htr_snd : ∀ (π σ : S3), IsTransp σ → (f (π * σ, 1)).2 = (f (π, 1)).2 := by
    intro π σ hσ
    let φ : S3ZW1 ≃ S3ZW1 :=
      (Equiv.mulLeft (π, 1)).trans (f.trans (Equiv.mulLeft (f (π, 1))⁻¹))
    have hφ1 : φ 1 = 1 := by simp only [Equiv.trans_apply, Equiv.coe_mulLeft, mul_one,
        inv_mul_cancel, φ]
    have hφt : ∀ a b c, s3zwTouch (φ a) (φ b) (φ c) ↔ s3zwTouch a b c := fun a b c ↦ by
      simp only [φ, Equiv.trans_apply, Equiv.coe_mulLeft, s3zwTouch_left, hf]
    have h0 := (hclassC (σ, 1)).mpr ⟨hσ, rfl⟩
    have hC : IsTransp (φ (σ, 1)).1 ∧ (φ (σ, 1)).2 = 1 := (hclassC _).mp <| by
      refine ⟨fun hcnt ↦ h0.1 ?_, ?_, fun hd4 ↦ h0.2.2 ?_⟩
      · have hpre : {w | s3zwTouch 1 (σ, 1) w} = φ ⁻¹' {w | s3zwTouch 1 (φ (σ, 1)) w} := by
          ext w; simp only [mem_ofPred_eq, mem_preimage]
          exact (hφt 1 _ w).symm.trans (by rw [hφ1])
        exact hpre ▸ hcnt.preimage φ.injective
      · obtain ⟨w, u₁, u₂, hne, h1, h2, h3⟩ := h0.2.1
        refine ⟨φ w, φ u₁, φ u₂, fun h ↦ hne (φ.injective h), ?_, ?_, ?_⟩ <;> rwa [← hφ1, hφt]
      · obtain ⟨w, u₁, u₂, u₃, u₄, h12, h13, h14, h23, h24, h34, hvw, hu1, hu2, hu3, hu4⟩ := hd4
        refine ⟨φ.symm w, φ.symm u₁, φ.symm u₂, φ.symm u₃, φ.symm u₄,
          fun h ↦ h12 (φ.symm.injective h), fun h ↦ h13 (φ.symm.injective h),
          fun h ↦ h14 (φ.symm.injective h), fun h ↦ h23 (φ.symm.injective h),
          fun h ↦ h24 (φ.symm.injective h), fun h ↦ h34 (φ.symm.injective h),
          ?_, ?_, ?_, ?_, ?_⟩ <;>
          (exact (hφt 1 _ _).mp (by simpa [hφ1] using ‹_›))
    have h2 : ((f (π, 1))⁻¹ * f (π * σ, 1)).2 = 1 := by
      simpa [φ] using hC.2
    have h3 : (f (π, 1)).2⁻¹ * (f (π * σ, 1)).2 = 1 := h2
    exact (inv_mul_eq_one.mp h3).symm
  have hsnd1 : ∀ π : S3, (f (π, 1)).2 = 1 := fun π ↦ by
    rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · change (f 1).2 = 1; rw [hf1]; rfl
    · have := htr_snd 1 π htr
      simpa only [one_mul, show f (1, 1) = 1 from hf1, Prod.snd_one] using this
    · calc (f (τ₁ * τ₂, 1)).2 = (f (τ₁, 1)).2 := htr_snd τ₁ τ₂ h2
        _ = (f (1 * τ₁, 1)).2 := by rw [one_mul]
        _ = (f (1, 1)).2 := htr_snd 1 τ₁ h1
        _ = 1 := by change (f 1).2 = 1; rw [hf1]; rfl
  intro x
  have hx : x = (x.1, 1) * (1, Multiplicative.ofAdd (Multiplicative.toAdd x.2)) :=
    Prod.ext (by simp) (by simp)
  rw [hx, hstep_z]
  refine Prod.ext (by simp) ?_
  simp only [Prod.snd_mul, hsnd1 x.1, one_mul, ofAdd_toAdd]

private theorem s3zw1_avoid_comm (D : Set S3ZW1) (hD : D.Countable) (T : Finset S3ZW1) :
    ∃ w : S3ZW1,
      (∀ t ∈ T, t * w = w * t) ∧
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3ZW1 | x.1 ≠ 1 ∧ x.2 = 1} : Set S3ZW1)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3zwTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3zwTouch (t * w) d₁ d₂) := by
  let S : Set OmegaOne :=
    (⋃ d ∈ D, ((Multiplicative.toAdd d.2).support : Set OmegaOne)) ∪
    (⋃ t ∈ T, ((Multiplicative.toAdd t.2).support : Set OmegaOne))
  have hScnt : S.Countable :=
    (hD.biUnion fun _ _ ↦ Finset.countable_toSet _).union
      ((Finset.countable_toSet T).biUnion fun _ _ ↦ Finset.countable_toSet _)
  obtain ⟨M0, hM0⟩ := w1_strict_bound hScnt
  let M1 := Order.succ M0
  let M2 := Order.succ M1
  let M3 := Order.succ M2
  have h01 : M0 < M1 := Order.lt_succ M0
  have h12 : M1 < M2 := Order.lt_succ M1
  have h23 : M2 < M3 := Order.lt_succ M2
  let w' : OmegaOne →₀ ℤ := abE ℤ M0 + abE ℤ M1 + abE ℤ M2 + abE ℤ M3
  let w : S3ZW1 := (1, Multiplicative.ofAdd w')
  have hMle : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), M0 ≤ α := fun α hα ↦ by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · exact le_rfl
    · exact h01.le
    · exact (h01.trans h12).le
    · exact ((h01.trans h12).trans h23).le
  have h4 : ({M0, M1, M2, M3} : Finset OmegaOne).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [h01.ne, (h01.trans h12).ne,
        ((h01.trans h12).trans h23).ne]),
      Finset.card_insert_of_notMem (by simp [h12.ne, (h12.trans h23).ne]),
      Finset.card_pair h23.ne]
  have hw_val : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), w' α = 1 := fun α hα ↦ by
    simp only [w', Finsupp.add_apply, abE, Finsupp.single_apply]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · simp only [↓reduceIte, h01.ne', add_zero, (h01.trans h12).ne',
        ((h01.trans h12).trans h23).ne']
    · simp only [h01.ne, ↓reduceIte, zero_add, h12.ne', add_zero, (h12.trans h23).ne']
    · simp only [(h01.trans h12).ne, ↓reduceIte, h12.ne, add_zero, zero_add, h23.ne']
    · simp only [((h01.trans h12).trans h23).ne, ↓reduceIte, (h12.trans h23).ne, add_zero, h23.ne,
        zero_add]
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
      4 ≤ (Multiplicative.toAdd ((t * w)⁻¹ * d).2).support.card := fun t ht d hd ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      have ht0 : Multiplicative.toAdd t.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inr (mem_biUnion ht hm)))
      have hd0 : Multiplicative.toAdd d.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inl (mem_biUnion hd hm)))
      rw [Finsupp.mem_support_iff]
      simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, Finsupp.add_apply,
        Finsupp.neg_apply, ht0, hd0, w, toAdd_ofAdd, hw_val α hα]
      omega
  have hcard_tw : ∀ t ∈ T, 4 ≤ (Multiplicative.toAdd (t * w).2).support.card := fun t ht ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      have ht0 : Multiplicative.toAdd t.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inr (mem_biUnion ht hm)))
      rw [Finsupp.mem_support_iff]
      simp only [Prod.snd_mul, toAdd_mul, Finsupp.add_apply, ht0, w, toAdd_ofAdd, hw_val α hα]
      omega
  refine ⟨w, fun t _ ↦ Prod.ext (by simp [w]) (mul_comm t.2 w.2),
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm
      rw [inv_mul_cancel] at this
      simp at this,
    fun t ht hres ↦ by
      have := hcard_tw t ht
      rw [hres.2] at this; simp at this,
    fun t₁ ht₁ _ _ d hd htouch ↦ by
      have := s3zwTouch_diff_card_le3 (s3zwTouch_symm23 htouch)
      have := hcard4 t₁ ht₁ d hd; omega,
    fun t ht d₁ hd₁ _ _ htouch ↦ by
      have := s3zwTouch_diff_card_le3 htouch
      have := hcard4 t ht d₁ hd₁; omega⟩

private theorem s3zw1_kill_step (idx : {π : S3 // π ≠ 1}) (D : Set S3ZW1) (hD : D.Countable)
    (T : Finset S3ZW1) :
    ∃ (w : S3ZW1) (C : Finset S3ZW1),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3ZW1 | x.1 ≠ 1 ∧ x.2 = 1} : Set S3ZW1)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3zwTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3zwTouch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ ({x : S3ZW1 | x.1 ≠ 1 ∧ x.2 = 1} : Set S3ZW1)) ∧
      (∀ f : S3ZW1 ≃ S3ZW1,
        (∀ a b c, s3zwTouch (f a) (f b) (f c) ↔ s3zwTouch a b c) → f 1 = 1 →
        (f (idx.val, 1)).1 ≠ idx.val → f w ∈ C) := by
  classical
  let S : Set OmegaOne :=
    (⋃ d ∈ D, ((Multiplicative.toAdd d.2).support : Set OmegaOne)) ∪
    (⋃ t ∈ T, ((Multiplicative.toAdd t.2).support : Set OmegaOne))
  have hScnt : S.Countable :=
    (hD.biUnion fun _ _ ↦ Finset.countable_toSet _).union
      ((Finset.countable_toSet T).biUnion fun _ _ ↦ Finset.countable_toSet _)
  obtain ⟨M0, hM0⟩ := w1_strict_bound hScnt
  let M1 := Order.succ M0
  let M2 := Order.succ M1
  let M3 := Order.succ M2
  have h01 : M0 < M1 := Order.lt_succ M0
  have h12 : M1 < M2 := Order.lt_succ M1
  have h23 : M2 < M3 := Order.lt_succ M2
  let w' : OmegaOne →₀ ℤ := abE ℤ M0 + abE ℤ M1 + abE ℤ M2 + abE ℤ M3
  let w : S3ZW1 := (idx.val, Multiplicative.ofAdd w')
  let C : Finset S3ZW1 :=
    (Finset.univ.filter fun τ : S3 ↦ τ ≠ 1 ∧ τ ≠ idx.val).image
      fun τ ↦ (τ, Multiplicative.ofAdd w')
  have hMle : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), M0 ≤ α := fun α hα ↦ by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · exact le_rfl
    · exact h01.le
    · exact (h01.trans h12).le
    · exact ((h01.trans h12).trans h23).le
  have h4 : ({M0, M1, M2, M3} : Finset OmegaOne).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [h01.ne, (h01.trans h12).ne,
        ((h01.trans h12).trans h23).ne]),
      Finset.card_insert_of_notMem (by simp [h12.ne, (h12.trans h23).ne]),
      Finset.card_pair h23.ne]
  have hw_val : ∀ α ∈ ({M0, M1, M2, M3} : Finset OmegaOne), w' α = 1 := fun α hα ↦ by
    simp only [w', Finsupp.add_apply, abE, Finsupp.single_apply]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hα
    rcases hα with rfl | rfl | rfl | rfl
    · simp only [↓reduceIte, h01.ne', add_zero, (h01.trans h12).ne',
        ((h01.trans h12).trans h23).ne']
    · simp only [h01.ne, ↓reduceIte, zero_add, h12.ne', add_zero, (h12.trans h23).ne']
    · simp only [(h01.trans h12).ne, ↓reduceIte, h12.ne, add_zero, zero_add, h23.ne']
    · simp only [((h01.trans h12).trans h23).ne, ↓reduceIte, (h12.trans h23).ne, add_zero, h23.ne,
        zero_add]
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
      4 ≤ (Multiplicative.toAdd ((t * w)⁻¹ * d).2).support.card := fun t ht d hd ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      have ht0 : Multiplicative.toAdd t.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inr (mem_biUnion ht hm)))
      have hd0 : Multiplicative.toAdd d.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inl (mem_biUnion hd hm)))
      rw [Finsupp.mem_support_iff]
      simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv, Finsupp.add_apply,
        Finsupp.neg_apply, ht0, hd0, w, toAdd_ofAdd, hw_val α hα]
      omega
  have hcard_tw : ∀ t ∈ T, 4 ≤ (Multiplicative.toAdd (t * w).2).support.card := fun t ht ↦
    h4 ▸ Finset.card_le_card fun α hα ↦ by
      have ht0 : Multiplicative.toAdd t.2 α = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
        not_lt_of_ge (hMle α hα) (hM0 α (Or.inr (mem_biUnion ht hm)))
      rw [Finsupp.mem_support_iff]
      simp only [Prod.snd_mul, toAdd_mul, Finsupp.add_apply, ht0, w, toAdd_ofAdd, hw_val α hα]
      omega
  refine ⟨w, C,
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm; rw [inv_mul_cancel] at this; simp at this,
    fun t ht hres ↦ by
      have := hcard_tw t ht; rw [hres.2] at this; simp at this,
    fun t₁ ht₁ _ _ d hd htouch ↦ by
      have := s3zwTouch_diff_card_le3 (s3zwTouch_symm23 htouch)
      have := hcard4 t₁ ht₁ d hd; omega,
    fun t ht d₁ hd₁ _ _ htouch ↦ by
      have := s3zwTouch_diff_card_le3 htouch
      have := hcard4 t ht d₁ hd₁; omega,
    fun v hv hm ↦ by
      obtain ⟨τ, _, rfl⟩ := Finset.mem_image.mp hv
      have h0 : w' M0 = 0 := Finsupp.notMem_support_iff.mp fun hmem ↦
        not_lt_of_ge le_rfl (hM0 M0 (Or.inl (mem_biUnion hm hmem)))
      have h1 := hw_val M0 (by simp)
      omega,
    fun v hv t _ hvt ↦ by
      obtain ⟨τ, hτ, rfl⟩ := Finset.mem_image.mp hv
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hτ
      have h1 : τ = t.1 * idx.val := congrArg Prod.fst hvt
      have h2 : Multiplicative.ofAdd w' = t.2 * Multiplicative.ofAdd w' := congrArg Prod.snd hvt
      refine ⟨fun ht1 ↦ hτ.2 (by rw [h1, ht1, one_mul]), ?_⟩
      have := mul_right_cancel (by simpa using h2.symm : t.2 * Multiplicative.ofAdd w' =
        1 * Multiplicative.ofAdd w')
      exact this,
    fun f hf hf1 hneq ↦ by
      have hfw := s3zwTouch_struct hf hf1 w
      rw [hfw]
      refine Finset.mem_image.mpr ⟨(f (idx.val, 1)).1, ?_, rfl⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨fun h1 ↦ idx.property ?_, hneq⟩
      have hfeq : f (idx.val, 1) = f (1, 1) := by
        rw [s3zwTouch_struct hf hf1 (idx.val, 1), h1, show f (1, 1) = 1 from hf1]; rfl
      exact congrArg Prod.fst (f.injective hfeq)⟩

private def S3ZW1Data : OmegaOneHyperData where
  G := S3ZW1
  instGroup := inferInstance
  instDecEq := Classical.decEq _
  card_eq := card_s3zw1
  Touch := s3zwTouch
  touch_ne := fun _ _ _ h ↦ s3zwTouch_ne h
  touch_symm12 := fun _ _ _ h ↦ s3zwTouch_symm12 h
  touch_symm23 := fun _ _ _ h ↦ s3zwTouch_symm23 h
  touch_left := s3zwTouch_left
  touch_right := s3zwTouch_right
  connected := fun P hstep x y ↦ by
    have hP_z : ∀ (π : S3) (g : AbSumW1 ℤ), P (π, g) ↔ P (π, 1) := by
      intro π
      have hstep_e : ∀ (u : AbSumW1 ℤ) (α : OmegaOne),
          P (π, u * Multiplicative.ofAdd (abE ℤ α)) ↔ P (π, u) := fun u α ↦
        (hstep (π, u) (π, u * Multiplicative.ofAdd (abE ℤ α))
          ⟨(π, u * Multiplicative.ofAdd (abE ℤ α + abE ℤ (Order.succ α) +
              abE ℤ (Order.succ (Order.succ α)))),
            Or.inl ⟨rfl, rfl, by
              have := (abTouch_left ℤ u _ _ _).mpr
                (abTouch_mk ℤ (by omega) (Order.lt_succ α) (Order.lt_succ (Order.succ α)))
              simpa only [mul_one] using this⟩⟩).symm
      have hstep_int : ∀ (k : ℤ) (u : AbSumW1 ℤ) (α : OmegaOne),
          P (π, u * Multiplicative.ofAdd (Finsupp.single α k)) ↔ P (π, u) := by
        intro k
        induction k using Int.induction_on with
        | zero => intro u α; simp only [Finsupp.single_zero, ofAdd_zero, mul_one]
        | succ n ih =>
          intro u α
          have h1 : Finsupp.single α ((n : ℤ) + 1) = Finsupp.single α (n : ℤ) + abE ℤ α := by
            simp only [Finsupp.single_add, abE]
          rw [h1, ofAdd_add, ← mul_assoc, hstep_e, ih]
        | pred n ih =>
          intro u α
          have h1 : Finsupp.single α (-(n : ℤ)) = Finsupp.single α (-(n : ℤ) - 1) + abE ℤ α := by
            simp only [Finsupp.single_neg, Finsupp.single_sub, abE, sub_add_cancel]
          have h2 := hstep_e (u * Multiplicative.ofAdd (Finsupp.single α (-(n : ℤ) - 1))) α
          rw [mul_assoc, ← ofAdd_add, ← h1] at h2
          exact h2.symm.trans (ih u α)
      intro g
      have hz : ∀ z : OmegaOne →₀ ℤ, P (π, Multiplicative.ofAdd z) ↔ P (π, 1) := by
        intro z
        induction z using Finsupp.induction with
        | zero => rfl
        | single_add α k y _ _ ih =>
          have h1 : Multiplicative.ofAdd (Finsupp.single α k + y) =
              Multiplicative.ofAdd y * Multiplicative.ofAdd (Finsupp.single α k) := by
            rw [add_comm, ofAdd_add]
          rw [h1, hstep_int, ih]
      simpa only [ofAdd_toAdd] using hz (Multiplicative.toAdd g)
    have hP_tr : ∀ (π σ : S3), IsTransp σ → (P (π * σ, 1) ↔ P (π, 1)) := fun π σ hσ ↦
      (hstep (π, 1) (π * σ, 1) ⟨(π, Multiplicative.ofAdd (abTwoE ⊥)), by
        have := (s3zwTouch_left (π, 1) _ _ _).mpr (Or.inr (s3zwCross_mk hσ ⊥))
        simpa only [mul_one, Prod.mk_mul_mk, one_mul] using this⟩).symm
    have hP_s3 : ∀ π : S3, P (π, 1) ↔ P 1 := fun π ↦ by
      rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
      · rfl
      · simpa only [one_mul, Prod.mk_one_one] using hP_tr 1 π htr
      · exact (hP_tr τ₁ τ₂ h2).trans (by simpa only [one_mul, Prod.mk_one_one] using hP_tr 1 τ₁ h1)
    exact ((hP_z x.1 x.2).trans (hP_s3 x.1)).trans ((hP_z y.1 y.2).trans (hP_s3 y.1)).symm
  Reserved := {x : S3ZW1 | x.1 ≠ 1 ∧ x.2 = 1}
  one_not_mem_reserved := fun h ↦ h.1 rfl
  avoid_comm := s3zw1_avoid_comm
  KillIdx := {π : S3 // π ≠ 1}
  card_kill := (Cardinal.lt_aleph0_of_finite _).le.trans (Cardinal.aleph0_le_aleph 1)
  Kills := fun idx f ↦
    (∀ a b c, s3zwTouch (f a) (f b) (f c) ↔ s3zwTouch a b c) ∧ f 1 = 1 ∧
    (f (idx.val, 1)).1 ≠ idx.val
  catch_all := fun f hf hf1 hne ↦ by
    by_contra hnot
    push Not at hnot
    apply hne
    refine Equiv.ext fun x ↦ ?_
    rw [s3zwTouch_struct hf hf1 x]
    by_cases hx : x.1 = 1
    · rw [hx, show f (1, 1) = 1 from hf1]; exact Prod.ext hx.symm rfl
    · exact Prod.ext (hnot ⟨x.1, hx⟩ hf hf1) rfl
  kill_step := fun idx D hD T ↦ by
    obtain ⟨w, C, h1, h2, h3, h4, h5, h6, h7⟩ := s3zw1_kill_step idx D hD T
    exact ⟨w, C, h1, h2, h3, h4, h5, h6, fun f ⟨hf, hf1, hne⟩ ↦ h7 f hf hf1 hne⟩

/-! ### Part 3: Main Public Theorems (4 D4 Uncountable Contact Profiles) -/

/-- `TBE-OP-6219` (120 pts): noncompact Hausdorff non-metrizable uniquely homogeneous space with
uncountable abelian torsion non-Boolean homeomorphism group (`⨁_{ω₁} ℤ/3ℤ`), not compact-open
topological, and vacuously countable dense homogeneous. -/
public theorem op6219 : HomeomorphismProfile00011010011100101101000 := by
  obtain ⟨P⟩ := (AbSumW1Data (ZMod 3) (by decide) (by decide) ZMod.intCast_surjective).exists_paint
  refine ⟨AbSumW1 (ZMod 3), P.ccTop, P.cc_uniquelyHomogeneous, P.cc_not_compact, P.cc_t2,
    P.cc_not_metrizable, P.cc_not_countableHomeo, ?_, ?_, ?_,
    P.cc_not_compactOpenHomeoGroup, P.cc_cdh⟩
  · refine P.cc_homeo_abelian_iff.mpr fun a b ↦ ?_
    exact @mul_comm (AbSumW1 (ZMod 3)) _ a b
  · refine P.cc_homeo_torsion_iff.mpr fun a ↦ ⟨3, by decide, ?_⟩
    let a' : AbSumW1 (ZMod 3) := a
    have h3 : a' ^ 3 = 1 := by
      apply Multiplicative.toAdd.injective
      refine Finsupp.ext fun α ↦ ?_
      simp only [toAdd_pow, toAdd_one, Finsupp.coe_smul, Pi.smul_apply, Finsupp.zero_apply]
      have : ∀ z : ZMod 3, (3 : ℕ) • z = 0 := by decide
      exact this _
    exact h3
  · intro hbi
    have hbool : Multiplicative.ofAdd (abE (ZMod 3) ⊥) *
        Multiplicative.ofAdd (abE (ZMod 3) ⊥) = 1 :=
      P.cc_homeo_bihom_iff.mp hbi (Multiplicative.ofAdd (abE (ZMod 3) ⊥))
    have h0 := DFunLike.congr_fun (congrArg Multiplicative.toAdd hbool) ⊥
    simp only [toAdd_mul, toAdd_ofAdd, toAdd_one, Finsupp.add_apply, abE,
      Finsupp.single_eq_same, Finsupp.zero_apply] at h0
    exact absurd h0 (by decide)

/-- `TBE-OP-6205` (120 pts): noncompact Hausdorff non-metrizable uniquely homogeneous space with
uncountable abelian nontorsion homeomorphism group (`⨁_{ω₁} ℤ`), not compact-open topological,
and vacuously countable dense homogeneous. -/
public theorem op6205 : HomeomorphismProfile00010010011100101101000 := by
  obtain ⟨P⟩ := (AbSumW1Data ℤ (by omega) (by omega) fun z ↦ ⟨z, Int.cast_id⟩).exists_paint
  refine ⟨AbSumW1 ℤ, P.ccTop, P.cc_uniquelyHomogeneous, P.cc_not_compact, P.cc_t2,
    P.cc_not_metrizable, P.cc_not_countableHomeo, ?_, ?_,
    P.cc_not_compactOpenHomeoGroup, P.cc_cdh⟩
  · refine P.cc_homeo_abelian_iff.mpr fun a b ↦ ?_
    exact @mul_comm (AbSumW1 ℤ) _ a b
  · intro htor
    obtain ⟨n, hnpos, hn⟩ := P.cc_homeo_torsion_iff.mp htor (Multiplicative.ofAdd (abE ℤ ⊥))
    change (Multiplicative.ofAdd (abE ℤ ⊥)) ^ n = 1 at hn
    have h0 := DFunLike.congr_fun (congrArg Multiplicative.toAdd hn) ⊥
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, Finsupp.coe_smul, Pi.smul_apply, abE,
      Finsupp.single_eq_same, nsmul_eq_mul, mul_one, Finsupp.zero_apply] at h0
    omega

/-- `TBE-OP-6190` (120 pts): noncompact Hausdorff non-metrizable uniquely homogeneous space with
uncountable nonabelian torsion homeomorphism group (`⨁_{ω₁} S₃`), not compact-open topological,
and vacuously countable dense homogeneous. -/
public theorem op6190 : HomeomorphismProfile00001010011100101101000 := by
  obtain ⟨P⟩ := S3SumW1Data.exists_paint
  refine ⟨S3SumW1, P.ccTop, P.cc_uniquelyHomogeneous, P.cc_not_compact, P.cc_t2,
    P.cc_not_metrizable, P.cc_not_countableHomeo, ?_, ?_,
    P.cc_not_compactOpenHomeoGroup, P.cc_cdh⟩
  · intro hab
    obtain ⟨a, b, hne⟩ := s3_nonabelian
    have hc := P.cc_homeo_abelian_iff.mp hab (s3wSingle ⊥ a) (s3wSingle ⊥ b)
    have h0 := congrArg (fun x : S3SumW1 ↦ x.val ⊥) hc
    change (if (⊥ : OmegaOne) = ⊥ then a else 1) * (if (⊥ : OmegaOne) = ⊥ then b else 1) =
      (if (⊥ : OmegaOne) = ⊥ then b else 1) * (if (⊥ : OmegaOne) = ⊥ then a else 1) at h0
    simp only [ite_true] at h0
    exact hne h0
  · refine P.cc_homeo_torsion_iff.mpr fun a ↦ ⟨6, by decide, ?_⟩
    have hpow : ∀ (n : ℕ) (x : S3SumW1) (α : OmegaOne), (x ^ n).val α = x.val α ^ n := by
      intro n
      induction n with
      | zero => intro x α; rfl
      | succ n ih =>
        intro x α
        rw [pow_succ, pow_succ]
        change (x ^ n).val α * x.val α = x.val α ^ n * x.val α
        rw [ih]
    exact Subtype.ext (funext fun α ↦ (hpow 6 a α).trans (s3_pow_six (a.val α)))

/-- `TBE-OP-6174` (120 pts): noncompact Hausdorff non-metrizable uniquely homogeneous space with
uncountable nonabelian nontorsion homeomorphism group (`S₃ × ⨁_{ω₁} ℤ`), not compact-open
topological, and vacuously countable dense homogeneous. -/
public theorem op6174 : HomeomorphismProfile00000010011100101101000 := by
  obtain ⟨P⟩ := S3ZW1Data.exists_paint
  refine ⟨S3ZW1, P.ccTop, P.cc_uniquelyHomogeneous, P.cc_not_compact, P.cc_t2,
    P.cc_not_metrizable, P.cc_not_countableHomeo, ?_, ?_,
    P.cc_not_compactOpenHomeoGroup, P.cc_cdh⟩
  · intro hab
    obtain ⟨a, b, hne⟩ := s3_nonabelian
    have hc := P.cc_homeo_abelian_iff.mp hab (a, 1) (b, 1)
    exact hne (congrArg Prod.fst hc)
  · intro htor
    obtain ⟨n, hnpos, hn⟩ := P.cc_homeo_torsion_iff.mp htor (1, Multiplicative.ofAdd (abE ℤ ⊥))
    have h2 : (Multiplicative.ofAdd (abE ℤ ⊥)) ^ n = 1 := by
      have hpow : ∀ m : ℕ, (((1 : S3), Multiplicative.ofAdd (abE ℤ ⊥)) ^ m).2 =
          (Multiplicative.ofAdd (abE ℤ ⊥)) ^ m := fun m ↦ by
        induction m with
        | zero => rfl
        | succ k ih => rw [pow_succ, pow_succ, Prod.snd_mul, ih]
      exact (hpow n).symm.trans (congrArg Prod.snd hn)
    have h0 := DFunLike.congr_fun (congrArg Multiplicative.toAdd h2) ⊥
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, Finsupp.coe_smul, Pi.smul_apply, abE,
      Finsupp.single_eq_same, nsmul_eq_mul, mul_one, Finsupp.zero_apply] at h0
    omega

end TopologyByExample.OpenProblems.Solutions.AgyHomeoUncountableContact

end
end _Consolidated_001
