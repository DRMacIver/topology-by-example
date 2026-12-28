/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformTools
import InfinitaryLogic.Combinatorics.All

/-!
# Blocks with controlled colours at a singular strong limit

Write `κ` for a singular strong limit and `J` for its cofinality. Given
a colouring of pairs from more than `κ` vertices by `J`, we want blocks
of sizes cofinal in `κ` such that each block sees only bounded colours
on edges within it and to later blocks.

At stage `i`, one can afford to store many representatives of each
colour pattern over all the earlier stages. Pick a vertex `q` outside
all the stored sets. Keep just the representatives matching `q`,
then apply the pair Erdős–Rado theorem inside each stage. Including
the colours towards `q` in the pair colouring controls all edges
towards later blocks.

We use the cardinal helpers of Deklan Webster and the pair theorem
of Cameron Freer and Deklan Webster.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Order Cardinal FirstOrder.Combinatorics.PairERGen
open TopologyByExample.OpenProblems.Resolved.Subuniform

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {κ : Cardinal.{0}} {I : Type}

private theorem representatives (hs : κ.IsSingular)
    (hp : ∀ μ, ℵ₀ ≤ μ → μ < κ → 2 ^ μ < κ)
    (c : I → I → Idx κ) (S : Set I) (hS : #S < κ) (τ : Cardinal.{0}) (ht : τ < κ) :
    ∃ A : Set I, #A < κ ∧ ∀ q ∉ A, τ ≤ #{x ∈ A | ∀ a ∈ S, c a x = c a q} := by
  classical
  let f (x : I) (a : S) := c a.val x
  let P (p : S → Idx κ) := {x | f x = p}
  have sel (p : S → Idx κ) :
      ∃ B : Set I, B ⊆ P p ∧ #B ≤ τ ∧ (#B = τ ∨ B = P p) := by
    rcases le_total τ #(P p) with h | h
    · obtain ⟨B, hb, he⟩ := le_mk_iff_exists_subset.mp h
      exact ⟨B, hb, he.le, .inl he⟩
    · exact ⟨P p, Subset.rfl, h, .inr rfl⟩
  choose B hB hle he using sel
  refine ⟨⋃ p, B p, ?_, fun q hq ↦ ?_⟩
  · let ν := max κ.ord.cof #S
    have hν : ℵ₀ ≤ ν := (regular_cof hs.aleph0_le).aleph0_le.trans (le_max_left _ _)
    have hlt : ν < κ := max_lt hs.cof_ord_lt hS
    have hpat : #(S → Idx κ) < κ := by
      rw [mk_arrow, lift_id, lift_id, mk_idx]
      calc
        _ ≤ ν ^ #S := power_le_power_right (le_max_left _ _)
        _ ≤ ν ^ ν := power_le_power_left (aleph0_pos.trans_le hν).ne' (le_max_right _ _)
        _ = 2 ^ ν := power_self_eq hν
        _ < κ := hp ν hν hlt
    exact (mk_iUnion_le B).trans_lt (mul_lt_of_lt hs.aleph0_le hpat
      ((ciSup_le' hle).trans_lt ht))
  · have hbig : #(B (f q)) = τ :=
      (he (f q)).resolve_right fun h ↦ hq (mem_iUnion.mpr ⟨f q, h.symm ▸ (show q ∈ P (f q)
        from rfl)⟩)
    refine hbig.ge.trans (mk_le_mk_of_subset fun x hx ↦ ?_)
    refine ⟨mem_iUnion.mpr ⟨f q, hx⟩, fun a ha ↦ ?_⟩
    exact congrFun (show f x = f q from hB _ hx) ⟨a, ha⟩

private theorem approximations (hs : κ.IsSingular)
    (hp : ∀ μ, ℵ₀ ≤ μ → μ < κ → 2 ^ μ < κ)
    (hI : κ < #I) (c : I → I → Idx κ)
    (τ : Idx κ → Cardinal.{0}) (ht : ∀ i, τ i < κ) :
    ∃ (q : I) (T : Idx κ → Set I), (∀ i, τ i ≤ #(T i)) ∧ (∀ i, #(T i) < κ) ∧
      ∀ i j, i < j → ∀ x ∈ T i, ∀ y ∈ T j, c x y = c x q := by
  classical
  let Small := {S : Set I // #S < κ}
  let make (i : Idx κ) (prev : ∀ j, j < i → Small) : Small := by
    let S := ⋃ j : Iio i, (prev j.val j.property).val
    have hS : #S < κ := mk_iUnion_lt hs.aleph0_le (mk_Iio_idx i)
      fun j ↦ (prev j.val j.property).property
    exact ⟨_, (representatives hs hp c S hS (τ i) (ht i)).choose_spec.1⟩
  let A : Idx κ → Small := wellFounded_lt.fix make
  have eqA (i : Idx κ) : A i = make i fun j _ ↦ A j := WellFounded.fix_eq _ _ _
  let S (i : Idx κ) := ⋃ j : Iio i, (A j.val).val
  have small (i : Idx κ) : #(S i) < κ :=
    mk_iUnion_lt hs.aleph0_le (mk_Iio_idx i) fun j ↦ (A j.val).property
  have hsize : #(⋃ i, (A i).val) ≤ κ :=
    (mk_iUnion_le _).trans (mul_le_of_le hs.aleph0_le (mk_idx.le.trans hs.cof_ord_lt.le)
      (ciSup_le' fun i ↦ (A i).property.le))
  have hex : ∃ q : I, q ∉ ⋃ i, (A i).val := by
    by_contra! h
    rw [eq_univ_of_forall h, mk_univ] at hsize
    exact hI.not_ge hsize
  obtain ⟨q, hq⟩ := hex
  let T (i : Idx κ) := {x ∈ (A i).val | ∀ a ∈ S i, c a x = c a q}
  refine ⟨q, T, fun i ↦ ?_, fun i ↦ ?_, fun i j hij x hx y hy ↦ ?_⟩
  · have hnot : q ∉ (A i).val := fun h ↦ hq (mem_iUnion.mpr ⟨i, h⟩)
    change τ i ≤ #{x ∈ (A i).val | ∀ a ∈ S i, c a x = c a q}
    rw [eqA i] at hnot ⊢
    exact (representatives hs hp c (S i) (small i) (τ i) (ht i)).choose_spec.2 q hnot
  · exact (mk_le_mk_of_subset (sep_subset _ _)).trans_lt (A i).property
  · exact hy.2 x (mem_iUnion.mpr ⟨⟨i, hij⟩, hx.1⟩)

private theorem thin (m : Idx κ → Cardinal.{0}) (hm : ∀ i, m i < κ)
    (c : I → I → Idx κ) (q : I) (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ)
    (hc : κ.ord.cof ≤ μ) (T : Set I) (ht : succ (2 ^ μ) ≤ #T) :
    ∃ (B : Set I) (b : Cardinal.{0}), B ⊆ T ∧ μ < #B ∧ b < κ ∧
      ∀ x ∈ B, m (c x q) ≤ b ∧ ∀ y ∈ B, x ≠ y → m (c x y) ≤ b := by
  let C := (Idx κ × Idx κ) × (Idx κ × Idx κ)
  have hC : #C ≤ μ := by
    dsimp only [C]
    have hp : #(Idx κ × Idx κ) ≤ μ := by
      rw [mk_prod, lift_id, mk_idx]
      exact mul_le_of_le hμ hc hc
    rw [mk_prod, lift_id]
    exact mul_le_of_le hμ hp hp
  obtain ⟨e⟩ := (le_def _ _).mp ((mk_source μ).le.trans ht)
  let point (a : Source μ) := (e a).val
  let colour (t : Fin 2 ↪o Source μ) : C :=
    ((c (point (t 0)) q, c (point (t 1)) q),
      (c (point (t 0)) (point (t 1)), c (point (t 1)) (point (t 0))))
  obtain ⟨f, u, hu⟩ := pairErdosRado_general μ hμ hC colour
  let g (i : (succ μ).ord.ToType) := point (f i)
  have inj : Function.Injective g := Subtype.val_injective.comp (e.injective.comp f.injective)
  let bound (v : C) := max (max (m v.1.1) (m v.1.2)) (max (m v.2.1) (m v.2.2))
  have big : μ < #(range g) := by
    rw [mk_range_eq g inj, mk_ord_toType]
    exact lt_succ _
  refine ⟨range g, bound u, ?_, big, max_lt (max_lt (hm _) (hm _)) (max_lt (hm _) (hm _)), ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (e (f i)).property
  · have hpair {i j : (succ μ).ord.ToType} (h : i < j) :
        ((c (g i) q, c (g j) q), (c (g i) (g j), c (g j) (g i))) = u := hu h
    have both (i j : (succ μ).ord.ToType) (h : i ≠ j) :
        m (c (g i) q) ≤ bound u ∧ m (c (g i) (g j)) ≤ bound u := by
      rcases lt_or_gt_of_ne h with hij | hji
      · rw [← hpair hij]
        exact ⟨(le_max_left _ _).trans (le_max_left _ _),
          (le_max_left _ _).trans (le_max_right _ _)⟩
      · rw [← hpair hji]
        exact ⟨(le_max_right _ _).trans (le_max_left _ _),
          (le_max_right _ _).trans (le_max_right _ _)⟩
    rintro _ ⟨i, rfl⟩
    have : Infinite (succ μ).ord.ToType := aleph0_le_mk_iff.mp
      (hμ.trans ((le_succ _).trans_eq (mk_ord_toType _).symm))
    obtain ⟨j, hj⟩ := exists_ne i
    refine ⟨(both _ _ hj.symm).1, ?_⟩
    rintro _ ⟨k, rfl⟩ hne
    exact (both i k (fun h ↦ hne (congrArg g h))).2

/-- A cofinal sequence of blocks with one small bound per block on all
pair weights seen within the block and towards later blocks. -/
public theorem blocks (hs : κ.IsSingular)
    (hp : ∀ μ, ℵ₀ ≤ μ → μ < κ → 2 ^ μ < κ)
    (hI : κ < #I) (c : I → I → Idx κ) (m : Idx κ → Cardinal.{0})
    (hm : ∀ i, m i < κ) (hc : ∀ i, κ.ord.cof ≤ m i) :
    ∃ (B : Idx κ → Set I) (b : Idx κ → Cardinal.{0}),
      (∀ i, m i < #(B i)) ∧ (∀ i, #(B i) < κ) ∧ (∀ i, b i < κ) ∧
      ∀ i j, i ≤ j → ∀ x ∈ B i, ∀ y ∈ B j, x ≠ y → m (c x y) ≤ b i := by
  have hinf (i) := (regular_cof hs.aleph0_le).aleph0_le.trans (hc i)
  obtain ⟨q, T, ht, hsmall, hmatch⟩ := approximations hs hp hI c
    (fun i ↦ succ (2 ^ m i)) fun i ↦ hs.isSuccLimit.succ_lt (hp _ (hinf i) (hm i))
  choose B b hsub hbig hb hcol using fun i ↦ thin m hm c q _ (hinf i) (hc i) (T i) (ht i)
  refine ⟨B, b, hbig, fun i ↦ (mk_le_mk_of_subset (hsub i)).trans_lt (hsmall i), hb, ?_⟩
  intro i j hij x hx y hy hne
  rcases hij.eq_or_lt with rfl | h
  · exact (hcol _ x hx).2 y hy hne
  · rw [hmatch i j h x (hsub i hx) y (hsub j hy)]
    exact (hcol _ x hx).1

end TopologyByExample.OpenProblems.Resolved.StrongExtra
