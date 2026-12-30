/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeCodes
public import TopologyByExample.Theorems.QSetExtent
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Reading initial segments of a branch on Q-sets

Every two-colouring of a Q-set in Cantor space can be read in the limit from
finite prefixes. Enumerate closed sets whose traces cover the two colours and
use the first closed set meeting a prefix cylinder. At each point only finitely
many earlier closed sets can obstruct the right answer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal PiNat

variable {I : Type}

/-- Read a binary function on a Q-set by inspecting longer and longer prefixes. -/
theorem reader_of_qSubset (e : I ↪ (ℕ → Bool)) {s : Set I} (hs : IsQSubset (e '' s))
    (f : I → Bool) : ∃ r : Reader, ∀ i ∈ s, ∀ᶠ n in atTop, r n (initial (e i) n) = f i := by
  classical
  choose C hc he using fun b : Bool ↦
    hs (e '' {i | i ∈ s ∧ f i = b}) (image_mono fun _ hi ↦ hi.1)
  let bit (k : ℕ) := k.unpair.1 == 1
  let F (k : ℕ) := C (bit k) k.unpair.2
  let hits {n : ℕ} (w : Word n) := {k | ∃ y ∈ F k, initial y n = w}
  refine ⟨fun _ w ↦ bit (sInf (hits w)), fun i hi ↦ ?_⟩
  have hm : e i ∈ e '' {a | a ∈ s ∧ f a = f i} := ⟨i, ⟨hi, rfl⟩, rfl⟩
  rw [he] at hm
  obtain ⟨m, hm, -⟩ := mem_iUnion.mp hm
  let j := Nat.pair (f i).toNat m
  have hj : e i ∈ F j := by
    have hb : bit j = f i := by
      simp only [bit, j, Nat.unpair_pair]
      cases f i <;> rfl
    rw [show F j = C (bit j) j.unpair.2 from rfl, hb, show j.unpair.2 = m by
      simp only [j, Nat.unpair_pair]]
    exact hm
  have detect (k : ℕ) : ∀ᶠ n in atTop, k ∈ hits (initial (e i) n) → e i ∈ F k := by
    by_cases hk : e i ∈ F k
    · exact Eventually.of_forall fun _ _ ↦ hk
    obtain ⟨m, h⟩ := exists_disjoint_cylinder (hc (bit k) k.unpair.2) hk
    filter_upwards [eventually_ge_atTop m] with n hn
    rintro ⟨y, hy, hy'⟩
    have hcyl : y ∈ cylinder (e i) n :=
      mem_cylinder_iff.mpr fun l hl ↦ congrFun hy' ⟨l, hl⟩
    exact (disjoint_left.mp h hy (cylinder_anti _ hn hcyl)).elim
  filter_upwards [(eventually_all_finite (finite_Iic j)).mpr fun k _ ↦ detect k] with n hn
  have hhit : j ∈ hits (initial (e i) n) := ⟨_, hj, rfl⟩
  let k := sInf (hits (initial (e i) n))
  have hk : e i ∈ F k := hn _ (Nat.sInf_le hhit) (Nat.sInf_mem ⟨j, hhit⟩)
  have h : e i ∈ e '' {a | a ∈ s ∧ f a = bit k} := by
    rw [he]
    exact mem_iUnion.mpr ⟨k.unpair.2, hk, mem_image_of_mem _ hi⟩
  obtain ⟨a, ⟨_, ha⟩, hai⟩ := h
  obtain rfl := e.injective hai
  exact ha.symm

/-- On a set of reals, eventual reading of all binary functions from finite prefixes
characterises the Q-set property. -/
theorem isQSubset_iff_readers (s : Set (ℕ → Bool)) : IsQSubset s ↔
    ∀ f : (ℕ → Bool) → Bool, ∃ r : Reader,
      ∀ x ∈ s, ∀ᶠ n in atTop, r n (initial x n) = f x := by
  classical
  constructor
  · intro hs f
    apply reader_of_qSubset (Function.Embedding.refl _) (s := s) _ f
    change IsQSubset (id '' s)
    rwa [image_id]
  intro h A ha
  obtain ⟨r, hr⟩ := h fun x ↦ decide (x ∈ A)
  let B (n : ℕ) := {x | r n (initial x n) = true}
  have hc (n) : IsClosed (B n) := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((isOpen_cylinder _ x n).mem_nhds (self_mem_cylinder _ _)) fun y hy hb ↦ hx ?_
    have he : initial y n = initial x n :=
      funext fun i ↦ mem_cylinder_iff.mp hy i i.isLt
    change r n (initial y n) = true at hb
    rw [he] at hb
    exact hb
  refine ⟨fun n ↦ ⋂ m ≥ n, B m, fun _ ↦
    isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦ hc m, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hr x (ha hx))
    exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦
      (hn m hm).trans (decide_eq_true hx), ha hx⟩
  · intro hx
    obtain ⟨n, hb, hs⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm, hmn⟩ := ((hr x hs).and (eventually_ge_atTop n)).exists
    exact of_decide_eq_true (hm.symm.trans (mem_iInter₂.mp hb m hmn))

/-- It suffices that the levels embed in Cantor space with Q-set initial segments. -/
theorem coding_of_qSubsets [LinearOrder I] (e : I ↪ (ℕ → Bool))
    (hq : ∀ i, IsQSubset (e '' Iic i)) : Nonempty (Coding I) :=
  coding_of_readers e fun i f ↦ reader_of_qSubset e (hq i) f

/-- If all smaller sets of reals are Q-sets, code all branches of height `κ`. -/
theorem coding_of_small_qSubsets {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hc : κ ≤ 𝔠)
    (hq : ∀ Q : Set (ℕ → Bool), #Q < κ → IsQSubset Q) :
    Nonempty (Coding κ.ord.ToType) := by
  have he : #κ.ord.ToType ≤ #(ℕ → Bool) := by
    rwa [mk_ord_toType, mk_arrow, mk_bool, lift_uzero, lift_uzero, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := he
  apply coding_of_qSubsets e
  intro i
  apply hq
  refine mk_image_le.trans_lt ?_
  have hi := mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType]) (by
    rwa [mk_ord_toType])
  rwa [mk_ord_toType] at hi

end TopologyByExample.ExtremalTree
