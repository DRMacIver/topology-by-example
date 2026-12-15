/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranch

/-!
# Avoiding low splits in finite powers of a binary tree

Use cones determined by bounded prefixes of branches. A set of tuples
without two simultaneous high splits misses a smaller box in every box.
This remains true for its closure. Fixing a cone in one slot, the tuples
whose sections contain that cone again form a nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

/-- Shared prefix through the indicated coordinate. -/
def Agree (i : I) (x y : Branch) : Prop := ∀ j ≤ i, x j = y j

theorem Agree.symm {i : I} {x y : Branch} (h : Agree i x y) : Agree i y x :=
  fun j hj ↦ (h j hj).symm

theorem Agree.trans {i : I} {x y z : Branch} (h : Agree i x y) (h' : Agree i y z) :
    Agree i x z := fun j hj ↦ (h j hj).trans (h' j hj)

theorem Agree.mono {i j : I} {x y : Branch} (h : Agree i x y) (hj : j ≤ i) : Agree j x y :=
  fun k hk ↦ h k (hk.trans hj)

/-- The prefixes of nonzero successor length. -/
abbrev Prefix := Σ i : I, Iic i → Bool

/-- Record a prefix. -/
def takePrefix (i : I) (x : Branch) : Prefix := ⟨i, fun j ↦ x j.val⟩

theorem prefix_eq_iff (i : I) (x y : Branch) : takePrefix i x = takePrefix i y ↔ Agree i x y := by
  simp only [takePrefix, Sigma.mk.injEq, heq_eq_eq, true_and]
  exact ⟨fun h j hj ↦ congrFun h ⟨j, hj⟩, fun h ↦ funext fun j ↦ h _ j.property⟩

theorem mk_prefix_le : #Prefix ≤ 𝔠 := by
  have hi : #I ≤ 𝔠 := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
  have h (i : I) : #(Iic i → Bool) ≤ 𝔠 := by
    have hlt := Cardinal.mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)
    rw [NodeTree.mk_coord] at hlt
    simp only [mk_arrow, mk_bool, lift_id]
    by_contra! he
    exact hlt.not_ge (csInf_le' (show #(Iic i) ∈ {μ : Cardinal.{0} | 𝔠 < 2 ^ μ} from he))
  rw [Prefix, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hi (ciSup_le' h)).trans_eq continuum_mul_self)

theorem mk_fun_le {A B : Type} (ha : #A ≤ ℵ₀) (hb : #B ≤ 𝔠) : #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans ((power_le_power_left continuum_pos.ne' ha).trans_eq
    continuum_power_aleph0)

theorem mk_pair_le {A B : Type} (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

theorem mk_sigma_le {A : Type} {B : A → Type} (ha : #A ≤ 𝔠) (hb : ∀ a, #(B a) ≤ 𝔠) :
    #(Σ a, B a) ≤ 𝔠 := by
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' ha (ciSup_le' hb)).trans_eq continuum_mul_self)

/-- A branch set can be avoided by extending any bounded prefix. -/
def Avoidable (s : Set Branch) : Prop :=
  ∀ i x, ∃ j y, i ≤ j ∧ Agree i y x ∧ ∀ z, Agree j z y → z ∉ s

/-- A tuple set misses some smaller box inside every nonempty box. -/
def Thin {n : ℕ} (S : Set (Fin n → Branch)) : Prop :=
  ∀ i (x : Fin n → Branch), ∃ j, ∃ y : Fin n → Branch,
    i ≤ j ∧ (∀ t, Agree i (y t) (x t)) ∧
    ∀ z, (∀ t, Agree j (z t) (y t)) → z ∉ S

/-- Sets of finite lists of prefixes encode all closed sets in all finite powers. -/
abbrev Code := Set (Σ n : ℕ, Fin n → Prefix)

theorem mk_code_le (h : 2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠) :
    #Code ≤ Order.succ 𝔠 := by
  rw [Code, mk_set, ← h]
  exact power_le_power_left (by norm_num) (mk_sigma_le (mk_nat.le.trans aleph0_le_continuum)
    (fun _ ↦ mk_fun_le mk_le_aleph0 mk_prefix_le))

variable {n : ℕ}

/-- A tuple passes a code if every bounded prefix occurs in it. -/
def passes (D : Code) (x : Fin n → Branch) : Prop :=
  ∀ i, (⟨n, fun j ↦ takePrefix i (x j)⟩ : Σ k, Fin k → Prefix) ∈ D

/-- The common prefixes of some tuple from S. -/
def record (S : Set (Fin n → Branch)) : Code :=
  {p | ∃ x ∈ S, ∃ i, p = ⟨n, fun j ↦ takePrefix i (x j)⟩}

theorem passes_record {x : Fin n → Branch} {S : Set (Fin n → Branch)} (hx : x ∈ S) :
    passes (record S) x := fun i ↦ ⟨x, hx, i, rfl⟩

theorem Thin.record {S : Set (Fin (n + 1) → Branch)} (hS : Thin S) :
    Thin {x : Fin (n + 1) → Branch | passes (Selection.record S) x} := by
  intro i x
  obtain ⟨j, y, hij, hy, h⟩ := hS i x
  refine ⟨j, y, hij, hy, fun z hz he ↦ ?_⟩
  obtain ⟨u, hu, k, hk⟩ := he j
  have ht : (fun t ↦ takePrefix j (z t)) = (fun t ↦ takePrefix k (u t)) :=
    eq_of_heq (Sigma.mk.inj hk).2
  have hejk : j = k := congrArg Sigma.fst (congrFun ht 0)
  subst k
  exact h u (fun t ↦ ((prefix_eq_iff _ _ _).mp (congrFun ht t)).symm.trans (hz t)) hu

/-- Put a single branch in the selected position. -/
def put (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) : Fin (n + 1) → Branch :=
  t.insertNth (α := fun _ ↦ Branch) b x

@[simp] theorem put_self (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) :
    put t b x t = b := Fin.insertNth_apply_same ..

@[simp] theorem put_other (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) (j : Fin n) :
    put t b x (t.succAbove j) = x j := Fin.insertNth_apply_succAbove ..

/-- A section in one position of a coded closed set. -/
def fiber (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch) : Set Branch :=
  {b | passes D (put t b x)}

/-- The tuples at which the section contains a given cone. -/
def derivative (D : Code) (t : Fin (n + 1)) (p : Prefix) : Set (Fin n → Branch) :=
  {x | ∀ b, takePrefix p.1 b = p → b ∈ fiber D t x}

theorem avoidable_of_no_cone (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch)
    (h : ∀ p, x ∉ derivative D t p) : Avoidable (fiber D t x) := by
  intro i a
  have hn : ¬ ∀ b, takePrefix i b = takePrefix i a → b ∈ fiber D t x := h (takePrefix i a)
  obtain ⟨b, hb'⟩ := not_forall.mp hn
  obtain ⟨hb, he⟩ := not_imp.mp hb'
  obtain ⟨j, hj⟩ := not_forall.mp he
  refine ⟨max i j, b, le_max_left _ _, (prefix_eq_iff _ _ _).mp hb, fun c hc h' ↦ hj ?_⟩
  have hh : (fun k ↦ takePrefix j (put t b x k)) = (fun k ↦ takePrefix j (put t c x k)) := by
    funext k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simpa using (prefix_eq_iff j b c).mpr (hc.symm.mono (le_max_right _ _))
    · simp
  rw [hh]
  exact h' j

theorem thin_derivative (D : Code) (t : Fin (n + 1)) (p : Prefix)
    (h : Thin {x : Fin (n + 1) → Branch | passes D x}) : Thin (derivative D t p) := by
  classical
  let b : Branch := fun j ↦ if hj : j ≤ p.1 then p.2 ⟨j, hj⟩ else false
  have hb : takePrefix p.1 b = p := by
    obtain ⟨a, f⟩ := p
    simp only [takePrefix, b, Sigma.mk.injEq, heq_eq_eq, true_and]
    exact funext fun j ↦ dite_eq_left j.property
  intro i x
  obtain ⟨j, y, hj, hy, he⟩ := h (max i p.1) (put t b x)
  refine ⟨j, y ∘ t.succAbove, (le_max_left _ _).trans hj, ?_, ?_⟩
  · intro k
    simpa using (hy (t.succAbove k)).mono (le_max_left _ _)
  · intro z hz hd
    have hp : takePrefix p.1 (y t) = p := by
      apply Eq.trans _ hb
      apply (prefix_eq_iff _ _ _).mpr
      simpa using (hy t).mono (le_max_right _ _)
    refine he (put t (y t) z) ?_ (hd (y t) hp)
    intro k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simp [Agree]
    · simpa using hz l

end TopologyByExample.Cardinals.BranchTests.Selection
