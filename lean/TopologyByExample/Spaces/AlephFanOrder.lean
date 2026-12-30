/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlephFans
public import TopologyByExample.Theorems.CantorBendixsonRank
public import Mathlib.Topology.Order.Basic
import Mathlib.Order.Sigma
import Mathlib.Order.Sum.Order
import Mathlib.Order.Prod.Lex.Basic

/-!
# Ordering fans of increasing cardinality

Order the two halves of each level as sums of integer chains. Mount one
half on either side of the root so that the higher levels lie closer to it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace OrderDual

namespace TopologyByExample.AlephFans

open Space

/-- The roots are isolated in the derived set, so the second derived set is empty. -/
theorem rank : FiniteCantorBendixsonRankSpace Space := by
  have roots : ∀ x ∈ cbDerivedSet (univ : Set Space), ∃ n, x = root n := by
    rintro (n | ⟨n, k, a⟩) hx
    · exact ⟨n, rfl⟩
    · obtain ⟨y, hy, -, he⟩ := mem_closure_iff.mp hx.2 _ (open_leaf n k a) rfl
      exact (he hy).elim
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ := roots x hx.1
  let U := {x | ∀ j, x = root j → j = n}
  have hU : IsOpen U := by
    intro i _
    exact ⟨0, fun _ _ _ _ h ↦ by contradiction⟩
  obtain ⟨y, hy, h, he⟩ := mem_closure_iff.mp hx.2 U hU (fun _ e ↦ (root.inj e).symm)
  obtain ⟨j, rfl⟩ := roots y h
  exact he (congrArg root (hy j rfl))

open Cardinal hiding univ
private def labels (n : ℕ) : Index n ≃ Index n × (Bool × ℤ) :=
  Classical.choice (Cardinal.eq.mp (by
    have h : #(Index n) = aleph n := mk_ord_toType _
    rw [mk_prod, lift_id, lift_id, h, mk_eq_aleph0 (Bool × ℤ),
      Cardinal.mul_eq_max (aleph0_le_aleph _) le_rfl, max_eq_left (aleph0_le_aleph _)]))

private abbrev Side := WithTop ℕ ⊕ₗ ℕᵒᵈ
private abbrev Block := ℕ ×ₗ Side
private abbrev Chain := Block ×ₗ WithTop (Σₗ n : ℕ, Index n)
private abbrev Address := Chain ×ₗ ℤ

private def side (k : ℕ) : Bool → Side
  | false => toLex (.inl k)
  | true => toLex (.inr (toDual k))

private def centre : Side := toLex (.inl ⊤)

private def chain (n k : ℕ) (a : Index n) (b : Bool) : Chain :=
  toLex (toLex (n, side k b), ↑(toLex (Sigma.mk n a) : Σₗ i, Index i))

private def address : Space → Address
  | root n => toLex (toLex (toLex (n, centre), ⊤), 0)
  | leaf n k a =>
    toLex (chain n k (labels n a).1 (labels n a).2.1, (labels n a).2.2)

private def point (n k : ℕ) (a : Index n) (b : Bool) (z : ℤ) : Space :=
  leaf n k ((labels n).symm (a, b, z))

private theorem address_point (n k : ℕ) (a : Index n) (b : Bool) (z : ℤ) :
    address (point n k a b z) = toLex (chain n k a b, z) := by
  simp [address, point]

private theorem cases_point {P : Space → Prop} (hr : ∀ n, P (root n))
    (hl : ∀ n k a b z, P (point n k a b z)) : ∀ x, P x := by
  rintro (n | ⟨n, k, a⟩)
  · exact hr n
  · simpa [point] using hl n k (labels n a).1 (labels n a).2.1 (labels n a).2.2

private theorem address_injective : Function.Injective address := by
  intro x y
  induction x using cases_point <;> induction y using cases_point
  · simp [address]
  · simp [address, point, chain]
  · simp [address, point, chain]
  · rename_i n k a b z m l c d w
    cases b <;> cases d <;>
      simp only [address, point, chain, side, Equiv.apply_symm_apply, EmbeddingLike.apply_eq_iff_eq,
        Prod.mk.injEq, Sum.inl.injEq, Sum.inr.injEq, Nat.cast_inj, WithTop.coe_inj, Sigma.mk.injEq,
        leaf.injEq, reduceCtorEq, and_false, false_and, IsEmpty.forall_iff, and_imp]
    all_goals
      rintro rfl rfl _ h rfl
      obtain rfl := eq_of_heq h
      simp

private abbrev fanOrder : LinearOrder Space := LinearOrder.lift' address address_injective
attribute [local instance] fanOrder

private def slot (x : Space) : Block := (ofLex (ofLex (address x)).1).1

private theorem slot_mono {x y : Space} (h : x ≤ y) : slot x ≤ slot y :=
  Prod.Lex.monotone_fst _ _ (Prod.Lex.monotone_fst (address x) (address y) h)

private theorem lt_of_slot {x y : Space} (h : slot x < slot y) : x < y :=
  lt_of_not_ge fun e ↦ h.not_ge (slot_mono e)

private theorem centre_unique {x : Space} {n : ℕ} (h : slot x = slot (root n)) :
    x = root n := by
  induction x using cases_point
  · simpa [slot, address] using h
  · rename_i j k a b z
    unfold slot at h
    rw [address_point] at h
    cases b <;> simp [address, centre, chain, side] at h

private theorem below (n : ℕ) {s : Block} (h : s < toLex (n, centre)) :
    ∃ m : ℕ, ∀ k ≥ m, ∀ b, s < toLex (n, side k b) := by
  rcases Prod.Lex.lt_iff.mp h with hn | ⟨hn, hs⟩
  · exact ⟨0, fun _ _ _ ↦ Prod.Lex.lt_iff.mpr (.inl hn)⟩
  change (ofLex s).2 < centre at hs
  suffices ∃ m : ℕ, ∀ k ≥ m, ∀ b, (ofLex s).2 < side k b by
    obtain ⟨m, hm⟩ := this
    exact ⟨m, fun k hk b ↦ Prod.Lex.lt_iff.mpr (.inr ⟨hn, hm k hk b⟩)⟩
  generalize (ofLex s).2 = u at hs ⊢
  obtain ⟨v, rfl⟩ := toLex.surjective u
  rcases v with (v | v)
  · have hv := Sum.Lex.inl_lt_inl_iff.mp hs
    obtain ⟨i, rfl⟩ := WithTop.ne_top_iff_exists.mp hv.ne
    refine ⟨i + 1, fun k hk ↦ ?_⟩
    rintro (_ | _)
    · exact Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_coe.mpr hk)
    · exact Sum.Lex.inl_lt_inr _ _
  · exact (Sum.Lex.not_inr_lt_inl hs).elim

private theorem above (n : ℕ) {s : Block} (h : toLex (n, centre) < s) :
    ∃ m : ℕ, ∀ k ≥ m, ∀ b, toLex (n, side k b) < s := by
  rcases Prod.Lex.lt_iff.mp h with hn | ⟨hn, hs⟩
  · exact ⟨0, fun _ _ _ ↦ Prod.Lex.lt_iff.mpr (.inl hn)⟩
  change centre < (ofLex s).2 at hs
  suffices ∃ m : ℕ, ∀ k ≥ m, ∀ b, side k b < (ofLex s).2 by
    obtain ⟨m, hm⟩ := this
    exact ⟨m, fun k hk b ↦ Prod.Lex.lt_iff.mpr (.inr ⟨hn, hm k hk b⟩)⟩
  generalize (ofLex s).2 = u at hs ⊢
  obtain ⟨v, rfl⟩ := toLex.surjective u
  rcases v with (v | v)
  · exact (not_top_lt (Sum.Lex.inl_lt_inl_iff.mp hs)).elim
  · refine ⟨ofDual v + 1, fun k hk ↦ ?_⟩
    rintro (_ | _)
    · exact Sum.Lex.inl_lt_inr _ _
    · exact Sum.Lex.inr_lt_inr_iff.mpr hk

private theorem rays : (inferInstance : TopologicalSpace Space) ≤ Preorder.topology Space := by
  apply le_generateFrom_iff_subset_isOpen.mpr
  rintro _ ⟨x, rfl | rfl⟩ n h
  · change x < root n at h
    obtain ⟨m, hm⟩ := below n (lt_of_le_of_ne (slot_mono h.le)
      (fun e ↦ h.ne (centre_unique e)))
    exact ⟨m, fun k hk a ↦ lt_of_slot (hm k hk (labels n a).2.1)⟩
  · change root n < x at h
    obtain ⟨m, hm⟩ := above n (lt_of_le_of_ne (slot_mono h.le)
      (fun e ↦ h.ne' (centre_unique e.symm)))
    exact ⟨m, fun k hk a ↦ lt_of_slot (hm k hk (labels n a).2.1)⟩

private theorem chain_isolated {c : Chain} {z : ℤ} {x : Address}
    (h : toLex (c, z - 1) < x) (h' : x < toLex (c, z + 1)) : x = toLex (c, z) := by
  obtain ⟨⟨d, w⟩, rfl⟩ := toLex.surjective x
  have he : c = d :=
    le_antisymm (Prod.Lex.monotone_fst _ _ h.le) (Prod.Lex.monotone_fst _ _ h'.le)
  subst d
  simp only [Prod.Lex.toLex_lt_toLex, lt_self_iff_false, true_and, false_or] at h h'
  rw [show w = z by omega]

private theorem single (n k : ℕ) (a : Index n) (b : Bool) (z : ℤ) :
    Ioo (point n k a b (z - 1)) (point n k a b (z + 1)) =
    {point n k a b z} := by
  ext x
  constructor
  · rintro ⟨h, h'⟩
    change address _ < address x at h
    change address x < address _ at h'
    rw [address_point] at h h'
    apply address_injective
    rw [address_point]
    exact chain_isolated h h'
  · rintro (rfl : x = _)
    constructor
    · change address _ < address _
      simp [address_point, Prod.Lex.toLex_lt_toLex]
    · change address _ < address _
      simp [address_point, Prod.Lex.toLex_lt_toLex]

private theorem slot_point (n k : ℕ) (a : Index n) (b : Bool) (z : ℤ) :
    slot (point n k a b z) = toLex (n, side k b) := by
  unfold slot
  rw [address_point]
  rfl

private theorem root_mem (n m : ℕ) (a : Index n) :
    root n ∈ Ioo (point n m a false 0) (point n m a true 0) := by
  constructor <;> apply lt_of_slot <;> rw [slot_point] <;>
    change toLex (_, _) < toLex (_, _) <;>
    apply Prod.Lex.toLex_lt_toLex.mpr <;> right <;> refine ⟨rfl, ?_⟩
  · exact Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_top _)
  · exact Sum.Lex.inl_lt_inr _ _

private theorem between {U : Set Space} {n m : ℕ} (a : Index n) (hr : root n ∈ U)
    (hl : ∀ k ≥ m, ∀ y, leaf n k y ∈ U) :
    Ioo (point n m a false 0) (point n m a true 0) ⊆ U := by
  intro x h
  have lo := slot_mono h.1.le
  have hi := slot_mono h.2.le
  rw [slot_point] at lo hi
  have e : (ofLex (slot x)).1 = n :=
    le_antisymm (Prod.Lex.monotone_fst _ _ hi) (Prod.Lex.monotone_fst _ _ lo)
  clear h
  induction x using cases_point
  · rename_i j
    change j = n at e
    exact e.symm ▸ hr
  · rename_i j k c b z
    rw [slot_point] at lo hi e
    change j = n at e
    subst j
    refine hl k ?_ _
    cases b
    · have h := (Prod.Lex.toLex_le_toLex.mp lo).resolve_left (lt_irrefl n)
      exact WithTop.coe_le_coe.mp (Sum.Lex.inl_le_inl_iff.mp h.2)
    · have h := (Prod.Lex.toLex_le_toLex.mp hi).resolve_left (lt_irrefl n)
      have hk := Sum.Lex.inr_le_inr_iff.mp h.2
      exact hk

/-- Placing half of each level on either side of the root orders the fans. -/
theorem orderable : ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := by
  refine ⟨fanOrder, ⟨le_antisymm rays ?_⟩⟩
  intro U ho
  let _ := Preorder.topology Space
  have : OrderTopology Space := ⟨rfl⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x
  induction x using cases_point
  · rename_i n
    intro h
    obtain ⟨m, hm⟩ := ho n h
    obtain ⟨a⟩ : Nonempty (Index n) := Cardinal.mk_ne_zero_iff.mp (by
      rw [show #(Index n) = aleph n from mk_ord_toType _]
      exact (aleph0_pos.trans_le (aleph0_le_aleph _)).ne')
    exact Filter.mem_of_superset (isOpen_Ioo.mem_nhds (root_mem n m a)) (between a h hm)
  · rename_i n k a b z
    intro h
    have h' : IsOpen {point n k a b z} := by
      rw [← single]
      exact isOpen_Ioo
    exact Filter.mem_of_superset (h'.mem_nhds rfl) (singleton_subset_iff.mpr h)

end TopologyByExample.AlephFans
