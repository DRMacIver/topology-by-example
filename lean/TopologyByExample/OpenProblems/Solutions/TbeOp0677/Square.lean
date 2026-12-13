/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0677.Group

/-!
# Tightness in the square

The two bits of a row vanish together at every coordinate up to its index
and never vanish together afterwards. Thus the origin is in the closure of
all row pairs, while any bounded family of rows misses a neighbourhood of it.
Finite tests give the matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

variable (c : Index → Index → unitInterval)

/-- Applying a fixed additive projection to one row gives a group element. -/
private noncomputable def row (α : Index) (p : Pair →+ ZMod 2) : G c :=
  ⟨fun β ↦ p (column c β α), {α}, countable_singleton _,
    p.comp (Pi.evalAddMonoidHom (fun _ ↦ Pair) α),
    fun _ _ h ↦ congrArg p (h (mem_singleton α)), fun _ ↦ rfl⟩

private noncomputable def rows (α : Index) : G c × G c :=
  (row c α (AddMonoidHom.fst _ _), row c α (AddMonoidHom.snd _ _))

private def bits (x : G c × G c) (β : Index) : Pair := (x.1.val β, x.2.val β)

private theorem closure_iff {A : Set (G c × G c)} {x : G c × G c} :
    x ∈ closure A ↔ ∀ F : Finset Index, ∃ y ∈ A, EqOn (bits c y) (bits c x) F := by
  classical
  constructor
  · intro hx F
    let U (β : Index) := {y | bits c y β = bits c x β}
    have hu (β : Index) : IsOpen (U β) := by
      have he : Continuous fun x : G c ↦ x.val β :=
        (continuous_apply β).comp continuous_subtypeVal
      exact (isOpen_discrete ({bits c x β} : Set Pair)).preimage
        ((he.comp continuous_fst).prodMk (he.comp continuous_snd))
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (isOpen_biInter_finset (s := F)
      fun β _ ↦ hu β) (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨y, ha, fun {_} hb ↦ mem_iInter₂.mp hy _ hb⟩
  intro h
  apply mem_closure_iff.mpr
  intro W hw hz
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw x.1 x.2 hz
  obtain ⟨F, hf⟩ := finite_test c hu hU
  obtain ⟨H, hh⟩ := finite_test c hv hV
  obtain ⟨y, hy, he⟩ := h (F ∪ H)
  refine ⟨y, hs ⟨hf _ ?_, hh _ ?_⟩, hy⟩
  · exact fun {_} hβ ↦ congrArg Prod.fst (he (Finset.mem_union_left _ hβ))
  · exact fun {_} hβ ↦ congrArg Prod.snd (he (Finset.mem_union_right _ hβ))

private theorem zero_mem : (0 : G c × G c) ∈ closure (range (rows c)) := by
  apply (closure_iff c).mpr
  intro F
  obtain ⟨α, ha⟩ := gt_countable F.countable_toSet
  refine ⟨rows c α, mem_range_self α, ?_⟩
  intro β hb
  change column c β α = 0
  rw [column, ite_eq_right (ha β hb).not_gt]

/-- At any coordinate strictly above all the chosen rows, a nonzero pair of bits
separates every chosen point from the origin. -/
public theorem square_large : M < topTightness (G c × G c) := by
  apply lt_of_not_ge
  intro h
  obtain ⟨B, hb, hB, hz⟩ := TbeOp0434.topTightness_le_iff.mp h _ _ (zero_mem c)
  choose r hr using fun x : B ↦ (show ∃ α, rows c α = x.val from hb x.property)
  obtain ⟨β, hβ⟩ := gt_small (κ := L) (S := range r)
    (mk_range_le.trans_lt (hB.trans_lt (Order.lt_succ M)))
  obtain ⟨x, hxb, hx⟩ := (closure_iff c).mp hz {β}
  let y : B := ⟨x, hxb⟩
  have he : bits c x β = 0 := hx (Finset.mem_singleton_self β)
  rw [← show rows c (r y) = x from hr y] at he
  change column c β (r y) = 0 at he
  rw [column, ite_eq_left (hβ _ (mem_range_self y))] at he
  exact (decode _).property he

/-- The number of finite tests bounds tightness from above, so the lower bound
for the square is sharp. -/
public theorem square_tightness : topTightness (G c × G c) = L := by
  refine le_antisymm ?_ (Order.succ_le_iff.mpr (square_large c))
  refine TbeOp0434.topTightness_le_iff.mpr fun A x hx ↦ ?_
  choose y hy he using (closure_iff c).mp hx
  refine ⟨range y, range_subset_iff.mpr hy, mk_range_le.trans ?_, (closure_iff c).mpr ?_⟩
  · rw [mk_finset_of_infinite, mk_ix]
  · exact fun F ↦ ⟨y F, mem_range_self F, he F⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0677
