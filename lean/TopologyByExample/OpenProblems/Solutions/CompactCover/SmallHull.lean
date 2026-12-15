/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Algebra.Group.ClosedSubgroup

/-!
# Closing a small family under ultrafilter limits

Work inside a compact group with one fixed free ultrafilter. Terms in the generators
under division and ultrafilter limits form a subgroup. Each term has at most countably
many nodes indexed by finite strings of naturals. Thus continuum many generators
suffice to keep the subgroup of size at most continuum. Adjoining the centre preserves
closure under these limits.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal
noncomputable section

private inductive Expr (L : Type) where
  | leaf : L → Expr L
  | div : Expr L → Expr L → Expr L
  | limit : (ℕ → Expr L) → Expr L

variable {L K : Type}

private def code : Expr L → List ℕ → Option (Option L)
  | .leaf a, _ => some (some a)
  | .div _ _, [] => some none
  | .div a _, 0 :: p => code a p
  | .div _ b, (_ + 1) :: p => code b p
  | .limit _, [] => none
  | .limit f, i :: p => code (f i) p

private theorem code_inj : Function.Injective (code (L := L)) := by
  intro a b h
  induction a generalizing b with
  | leaf a =>
    have he := congrFun h []
    cases b <;> simp_all [code]
  | div a b ia ib =>
    have he := congrFun h []
    cases ‹Expr L› with
    | div c d =>
      exact congrArg₂ Expr.div (ia (funext fun p ↦ congrFun h (0 :: p)))
        (ib (funext fun p ↦ congrFun h (1 :: p)))
    | _ => simp [code] at he
  | limit f ih =>
    have he := congrFun h []
    cases b with
    | limit g =>
      exact congrArg Expr.limit (funext fun i ↦ ih i (funext fun p ↦ congrFun h (i :: p)))
    | _ => simp [code] at he

private theorem small_expr (hl : #L ≤ 𝔠) : #(Expr L) ≤ 𝔠 := by
  apply (mk_le_of_injective code_inj).trans
  rw [mk_arrow, mk_option, mk_option, lift_id, lift_id]
  have h : #L + 1 + 1 ≤ 𝔠 := by
    have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
    exact (add_le_add (add_le_add hl h1) h1).trans_eq (by simp)
  apply (power_le_power_right h).trans
  exact (power_le_power_left (aleph0_pos.trans_le aleph0_le_continuum).ne'
    mk_le_aleph0).trans_eq (by simp)

private def p : Ultrafilter ℕ := Ultrafilter.of atTop

variable [Group K] [TopologicalSpace K] [CompactSpace K]

private def eval (a : L → K) : Expr L → K
  | .leaf l => a l
  | .div x y => eval a x / eval a y
  | .limit f => (p.map fun i ↦ eval a (f i)).lim

private def hull [Nonempty L] (a : L → K) : Subgroup K where
  carrier := range (eval a)
  one_mem' := by
    let w := Expr.leaf (Classical.arbitrary L)
    exact ⟨.div w w, by simp [eval]⟩
  inv_mem' := by
    rintro _ ⟨w, rfl⟩
    exact ⟨.div (.div w w) w, by simp [eval]⟩
  mul_mem' := by
    rintro _ _ ⟨v, rfl⟩ ⟨w, rfl⟩
    exact ⟨.div v (.div (.div w w) w), by simp [eval]⟩

/-- Add the centre to a small subgroup closed under limits along a fixed ultrafilter.
Every element of the result is a product of a small-subgroup element and a central one. -/
public theorem small_hull [IsTopologicalGroup K] [T2Space K] [Nonempty L]
    (hl : #L ≤ 𝔠) (a : L → K) :
    ∃ (G : Subgroup K) (S : Set K), CountablyCompactSpace G ∧ #S ≤ 𝔠 ∧
      (∀ l, a l ∈ G) ∧ Subgroup.center K ≤ G ∧
      ∀ g ∈ G, ∃ s ∈ S, ∃ z ∈ Subgroup.center K, s * z = g := by
  let H := hull a
  let Z := Subgroup.center K
  let G := H ⊔ Z
  have split (g : K) (hg : g ∈ G) : ∃ s ∈ H, ∃ z ∈ Z, s * z = g :=
    Subgroup.mem_sup_of_normal_right.mp hg
  refine ⟨G, H, ?_, mk_range_le.trans (small_expr hl), fun l ↦
    show a l ∈ H ⊔ Z from (show H ≤ H ⊔ Z from le_sup_left)
      (show a l ∈ H from ⟨.leaf l, rfl⟩), le_sup_right, split⟩
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
  choose s hs z hz he using fun n ↦ split _ (x n).property
  choose f hf using fun n ↦ (show s n ∈ range (eval a) from hs n)
  let u := (p.map s).lim
  let v := (p.map z).lim
  have hu : Tendsto s p (𝓝 u) := (p.map s).le_nhds_lim
  have hv : Tendsto z p (𝓝 v) := (p.map z).le_nhds_lim
  have huH : u ∈ H := by
    refine ⟨.limit f, ?_⟩
    simp only [eval, hf, u]
  have closed : IsClosed (Z : Set K) := by
    have heq : (Z : Set K) = ⋂ y : K, {x : K | y * x = x * y} := by
      ext x
      rw [SetLike.mem_coe, Subgroup.mem_center_iff, mem_iInter]
      rfl
    rw [heq]
    exact isClosed_iInter fun y ↦ isClosed_eq (continuous_const.mul continuous_id)
      (continuous_id.mul continuous_const)
  have hvZ : v ∈ Z := closed.mem_of_tendsto hv (Eventually.of_forall hz)
  have huv : u * v ∈ G := Subgroup.mem_sup_of_normal_right.mpr ⟨u, huH, v, hvZ, rfl⟩
  refine ⟨⟨_, huv⟩, trivial, mapClusterPt_iff_ultrafilter.mpr ⟨p, Ultrafilter.of_le atTop, ?_⟩⟩
  exact IsEmbedding.subtypeVal.toIsInducing.tendsto_nhds_iff.mpr ((hu.mul hv).congr he)

end
end TopologyByExample.OpenProblems.Solutions.CompactCover
