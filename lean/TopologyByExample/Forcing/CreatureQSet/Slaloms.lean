/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Trees
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Reflect
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Tactic.Ring
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Model.Naturals

/-!
# The slaloms of fixed values

Consider a sequence of assignments of sets of labels to the nodes. The values of the functions of
the family which are fixed by one of the first `j + 1` assignments at a node of length `j` form a
small slalom. Hence almost all functions of the family are not fixed at almost all places, and for
countably many sequences of assignments there is a function which bounds the exceptions uniformly.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The labels assigned to the node `t` by the member `i` of a sequence of assignments. -/
def labels (K : ZFSet.{u}) (i : ℕ) (t : ZFSet.{u}) : Set ℕ :=
  {d | ZFSet.pair (zfNat i) (ZFSet.pair t (zfNat d)) ∈ K}

namespace Params

/-- All labels in the set agree on the value of the function with index `l`. -/
def Fixes (D : Params M) (l : ZFSet.{u}) (j : ℕ) (O : Set ℕ) : Prop :=
  ∀ d ∈ O, ∀ d' ∈ O, (ZFSet.pair (ZFSet.pair l (zfNat j)) (zfNat d) ∈ D.E ↔
    ZFSet.pair (ZFSet.pair l (zfNat j)) (zfNat d') ∈ D.E)

/-- The value of the function with index `l` at the place `j` is not fixed by the first `j + 1`
assignments at the nodes of length `j`. -/
def Free (D : Params M) (T K l : ZFSet.{u}) (j : ℕ) : Prop :=
  zfNat j ∈ T → ∀ i ≤ j, ∀ t ∈ D.full, lh t = j → (labels K i t).Nonempty →
    ¬D.Fixes l j (labels K i t)

/-- The sets of labels in a sequence of assignments have few fixed points. -/
structure Tame (D : Params M) (T K : ZFSet.{u}) : Prop where
  lt : ∀ i, ∀ t ∈ D.full, ∀ d ∈ labels K i t, d < D.N (lh t)
  card : ∀ i, ∀ t ∈ D.full, zfNat (lh t) ∈ T → (labels K i t).Nonempty →
    (fixed (Num.P (lh t)) (D.r (lh t)) (labels K i t)).card ≤ D.sys.fix (lh t)

/-- The slalom of fixed values. -/
def fixedValues (D : Params M) (T K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j b ↦ j ∈ T ∧ ∃ i ∈ insert j j, ∃ t ∈ D.full, dom t = j ∧
    (∃ d ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair t d) ∈ K) ∧
    ∃ l ∈ aleph1In M, ZFSet.pair l (ZFSet.pair j b) ∈ D.x ∧
      ∀ d ∈ ZFSet.omega.{u}, ∀ d' ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair t d) ∈ K →
        ZFSet.pair i (ZFSet.pair t d') ∈ K →
        (ZFSet.pair (ZFSet.pair l j) d ∈ D.E ↔ ZFSet.pair (ZFSet.pair l j) d' ∈ D.E))
    ZFSet.omega ZFSet.omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y K l : ZFSet.{u}}

/-- If a function is not fixed, then some label is right. -/
theorem exists_right_of_not_fixes {O : Set ℕ} {j : ℕ} (h : ¬D.Fixes l j O) :
    ∃ d ∈ O, D.Right Y l j d := by
  unfold Fixes at h
  push Not at h
  obtain ⟨d, hd, d', hd', h⟩ := h
  unfold Right
  by_cases hY : l ∈ Y
  · rcases h with h | h
    exacts [⟨d, hd, iff_of_true h.1 hY⟩, ⟨d', hd', iff_of_true h.2 hY⟩]
  · rcases h with h | h
    exacts [⟨d', hd', iff_of_false h.2 hY⟩, ⟨d, hd, iff_of_false h.1 hY⟩]

/-- A function is fixed if its value is a fixed point. -/
theorem fixes_iff {O : Set ℕ} {j : ℕ} (hO : ∀ d ∈ O, d < D.N j) (hl : l ∈ aleph1In M) :
    D.Fixes l j O ↔ D.pt l j ∈ fixed (Num.P j) (D.r j) O := by
  have key {d : ℕ} (hd : d ∈ O) :
      ZFSet.pair (ZFSet.pair l (zfNat j)) (zfNat d) ∈ D.E ↔ D.r j d (D.pt l j) := by
    have := right_iff (D := D) (Y := {l}) hl (hO d hd)
    rw [Right] at this
    simpa using this
  rw [mem_fixed, and_iff_right (pt_lt hl j)]
  refine forall₂_congr fun d hd ↦ forall₂_congr fun d' hd' ↦ ?_
  rw [key hd, key hd']

/-- Membership in the slalom of fixed values. -/
theorem mem_fixedValues {j : ℕ} {b : ZFSet.{u}} :
    ZFSet.pair (zfNat j) b ∈ D.fixedValues T K ↔ zfNat j ∈ T ∧ ∃ i ≤ j, ∃ t ∈ D.full, lh t = j ∧
      (labels K i t).Nonempty ∧ ∃ l ∈ aleph1In M, b = zfNat (D.pt l j) ∧
        D.Fixes l j (labels K i t) := by
  have key (i : ℕ) (t l : ZFSet.{u}) : (∀ d ∈ ZFSet.omega.{u}, ∀ d' ∈ ZFSet.omega.{u},
      ZFSet.pair (zfNat i) (ZFSet.pair t d) ∈ K → ZFSet.pair (zfNat i) (ZFSet.pair t d') ∈ K →
        (ZFSet.pair (ZFSet.pair l (zfNat j)) d ∈ D.E ↔
          ZFSet.pair (ZFSet.pair l (zfNat j)) d' ∈ D.E)) ↔ D.Fixes l j (labels K i t) := by
    constructor
    · exact fun h d hd d' hd' ↦ h _ (zfNat_mem_omega d) _ (zfNat_mem_omega d') hd hd'
    · intro h d hd d' hd' h1 h2
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      obtain ⟨d', rfl⟩ := mem_omega_iff.mp hd'
      exact h d h1 d' h2
  rw [fixedValues, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, b', -, he, hT, i, hi, t, ht, htj, hd, l, hl, hx, hf⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp (show i ∈ zfNat (j + 1) from hi)
    exact ⟨hT, i, by omega, t, ht, lh_eq (full_sub ht) htj, exists_mem_omega.mp hd, l, hl,
      (pair_mem_x hl).mp hx, (key i t l).mp hf⟩
  · rintro ⟨hT, i, hi, t, ht, htj, hd, l, hl, rfl, hf⟩
    exact ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega _, rfl, hT, _,
      show zfNat i ∈ zfNat (j + 1) from zfNat_mem_iff.mpr (by omega), t, ht,
      htj ▸ dom_eq (full_sub ht), exists_mem_omega.mpr hd, l, hl, (pair_mem_x hl).mpr rfl,
      (key i t l).mpr hf⟩

/-- The slalom of fixed values belongs to the model. -/
theorem fixedValues_mem (hMV : M ⊆ V) (hT : T ∈ V) (hK : K ∈ V) : D.fixedValues T K ∈ V := by
  have hF := hMV D.full_mem
  have hE := hMV D.E_mem
  have hx := hMV D.family.mem
  have h1 := hMV (aleph1In_mem (M := M))
  exact pairSep_mem (by zfdef) omega_mem omega_mem

/-- The slalom of fixed values consists of pairs of numbers. -/
theorem fixedValues_sub : D.fixedValues T K ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
  obtain ⟨j, hj, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩

/-- The slalom of fixed values is small. -/
theorem Tame.slim (h : D.Tame T K) (hMV : M ⊆ V) (hT : T ∈ V) (hK : K ∈ V) :
    Slim V ZFSet.omega D.W (D.fixedValues T K) := by
  refine ⟨fixedValues_mem hMV hT hK, fixedValues_sub, fun j ↦ ?_⟩
  classical
  let A := (D.finite_level j).toFinset
  have hA : A.card ≤ ∏ i ∈ Finset.range j, D.N i := by
    have := D.encard_level_le j
    rw [(D.finite_level j).encard_eq_coe_toFinset_card] at this
    exact_mod_cast this
  let F (q : ℕ × ZFSet.{u}) : Finset ℕ :=
    if (labels K q.1 q.2).Nonempty ∧ zfNat j ∈ T then
      fixed (Num.P j) (D.r j) (labels K q.1 q.2) else ∅
  have hsub : slice (D.fixedValues T K) j ⊆
      zfNat '' (((Finset.range (j + 1) ×ˢ A).biUnion F : Finset ℕ) : Set ℕ) := by
    intro b hb
    obtain ⟨hT, i, hi, t, ht, htj, hne, l, hl, rfl, hf⟩ := mem_fixedValues.mp hb
    refine ⟨_, Finset.mem_coe.mpr (Finset.mem_biUnion.mpr ⟨(i, t), Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (by omega), (D.finite_level j).mem_toFinset.mpr ⟨ht, htj⟩⟩, ?_⟩), rfl⟩
    rw [show F (i, t) = _ from ite_eq_left ⟨hne, hT⟩]
    exact (fixes_iff (htj ▸ h.lt i t ht) hl).mp hf
  refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans ?_)
  rw [Set.encard_coe_eq_coe_finsetCard]
  refine Nat.cast_le.mpr
    ((Finset.card_biUnion_le_card_mul _ _ (D.sys.fix j) fun q hq ↦ ?_).trans ?_)
  · obtain ⟨-, hq⟩ := Finset.mem_product.mp hq
    obtain ⟨ht, htj⟩ := (D.finite_level j).mem_toFinset.mp hq
    unfold F
    split_ifs with h'
    · subst htj
      exact h.card _ _ ht h'.2 h'.1
    · exact Nat.zero_le _
  · rw [Finset.card_product, Finset.card_range, Params.W, Finset.prod_range_succ]
    calc _ ≤ (j + 1) * (∏ i ∈ Finset.range j, D.N i) * (D.sys.fix j) := by gcongr
      _ = (∏ i ∈ Finset.range j, D.N i) * 1 * (D.sys.fix j) * (j + 1) := by ring
      _ ≤ _ := by gcongr; exact D.N_pos j

/-- Functions of the family which miss the slalom of fixed values are not fixed. -/
theorem free_of_misses {j : ℕ} (hl : l ∈ aleph1In M)
    (h : Misses D.x l (D.fixedValues T K) (zfNat j)) : D.Free T K l j :=
  fun hT i hi t ht htj hne hf ↦ h _ ((pair_mem_x hl).mpr rfl)
    (mem_fixedValues.mpr ⟨hT, i, hi, t, ht, htj, hne, l, hl, rfl, hf⟩)

/-- Almost all functions of the family miss the slalom of fixed values. -/
theorem Tame.exists_index (h : D.Tame T K) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hK : K ∈ V) : ∃ ξ ∈ aleph1In M, ∀ l ∈ aleph1In M, ξ ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x l (D.fixedValues T K) (zfNat j) := by
  have hs : ∀ j, D.W j ≤ D.guardWidth j := fun j ↦
    (Nat.le_mul_of_pos_left _ (Nat.succ_pos j)).trans (D.mul_W_le_guardWidth j)
  have := hv.avoiding _ ((h.slim hMV hT hK).mono hs)
  rwa [hv.aleph1] at this

/-- The slalom of fixed values depends definably on the sequence of assignments. -/
theorem definable_fixedValues (hMV : M ⊆ V) (hT : T ∈ V) :
    Definable2 V fun z K ↦ z ∈ D.fixedValues T K := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := hMV D.full_mem
  have hE := hMV D.E_mem
  have hx := hMV D.family.mem
  have h1 := hMV (aleph1In_mem (M := M))
  have : Definable2 V fun z K ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      z = ZFSet.pair j b ∧ (j ∈ T ∧ ∃ i ∈ insert j j, ∃ t ∈ D.full, dom t = j ∧
        (∃ d ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair t d) ∈ K) ∧
        ∃ l ∈ aleph1In M, ZFSet.pair l (ZFSet.pair j b) ∈ D.x ∧
          ∀ d ∈ ZFSet.omega.{u}, ∀ d' ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair t d) ∈ K →
            ZFSet.pair i (ZFSet.pair t d') ∈ K →
            (ZFSet.pair (ZFSet.pair l j) d ∈ D.E ↔ ZFSet.pair (ZFSet.pair l j) d' ∈ D.E)) := by
    zfdef
  exact this.of_iff fun ρ _ ↦ ZFSet.mem_pairSep.symm

/-- For countably many sequences of assignments the exceptions are bounded uniformly. -/
theorem exists_dominating (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hK : K ∈ V)
    {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) (hKt : ∀ m : ℕ, D.Tame T (sectionOf K (zfNat m)))
    (h : ∀ m : ℕ, ∀ l ∈ aleph1In M, δ ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x l (D.fixedValues T (sectionOf K (zfNat m))) (zfNat j)) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ ∀ l ∈ aleph1In M, δ ⊆ l →
      ∀ᶠ m : ℕ in Filter.atTop, ∀ b, ZFSet.pair (zfNat m) (zfNat b) ∈ g → ∀ j, b ≤ j →
        D.Free T (sectionOf K (zfNat m)) l j := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := hMV D.full_mem
  have hE := hMV D.E_mem
  have hx := hMV D.family.mem
  have h1 := hMV (aleph1In_mem (M := M))
  have hR := definable_fixedValues (D := D) hMV hT
  let S := ZFSet.pairSep (fun m z ↦ ∃ K' ∈ V, (∀ y ∈ V, y ∈ K' ↔ ZFSet.pair m y ∈ K) ∧
    z ∈ D.fixedValues T K') ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hS : S ∈ V := pairSep_mem (by zfdef [hR]) hω (prod_mem hω hω)
  have hsec (m : ℕ) : sectionOf K (zfNat m) ∈ V := sectionOf_mem hK (zfNat_mem m)
  have hpart (m : ℕ) : part S (zfNat m) = D.fixedValues T (sectionOf K (zfNat m)) := by
    refine ZFSet.ext fun z ↦ mem_part.trans ?_
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨-, _, -, _, -, he, K', hK', hKi, hz⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      convert hz
      refine ZFSet.ext fun y ↦
        mem_sectionOf.trans ⟨fun hy ↦ ?_, fun hy ↦ (hKi y (trans hK' hy)).mp hy⟩
      exact (hKi y (trans (hsec m) (mem_sectionOf.mpr hy))).mpr hy
    · intro hz
      have hz' : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := fixedValues_sub hz
      exact ⟨hz', _, zfNat_mem_omega m, _, hz', rfl, _, hsec m, fun y _ ↦ mem_sectionOf, hz⟩
  obtain ⟨g, hg, hgf, h'⟩ :=
    hv.avoiding.exists_uniform (s' := D.W) (d := δ) hx hS D.mul_W_le_guardWidth
    (fun m ↦ hpart m ▸ (hKt m).slim hMV hT (hsec m))
    (fun m l hl hδl ↦ hpart m ▸ h m l (hv.aleph1 ▸ hl) hδl) (hMV (trans aleph1In_mem hδ))
  refine ⟨g, hg, hgf, fun l hl hδl ↦ (h' l (hv.aleph1.symm ▸ hl) hδl).mono fun m hm b hb j hj ↦ ?_⟩
  exact free_of_misses hl (hpart m ▸ hm b hb j hj)

end Params

end TopologyByExample.Forcing.CreatureQSet
