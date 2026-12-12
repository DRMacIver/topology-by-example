/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Records

/-!
# Fusion of finite Vietoris cylinders in a stationary block

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire PiNat Order

/-- A stationary tail contains a strict countable supremum above any prescribed bound,
closed under a given ordinal-valued function on all smaller ordinals. -/
theorem reflection_point (i : ℕ) (f : CTK → CTK) (b : CTK) :
    ∃ a ∈ tail i, b < a ∧ (∀ c < a, f c < a) ∧ ∃ g : ℕ → CTK, IsStar g a := by
  let D := {a : CTK | ∀ c < a, a ∈ Ioi (f c)}
  have hd : IsClub D := IsClub.diag aleph0_lt_cof_CTK.ne' fun c ↦ isClub_Ioi (f c)
  obtain ⟨a, ha, hc⟩ := tail_stationary i (hd.inter_Ioi b)
  exact ⟨a, ha, hc.2, hc.1, tail_star i ha⟩

private def band (S : Set (Amb CTK)) (l : ℕ) : Set (Amb CTK) :=
  ⋃ s ∈ S, cylinder s l

private theorem cylinder_closed (s : Amb CTK) (l : ℕ) : IsClosed (cylinder s l) := by
  have eq : cylinder s l = ⋂ k : Fin l, {x : Amb CTK | x k = s k} := by
    ext x
    exact ⟨fun h ↦ mem_iInter.mpr fun k ↦ h k k.isLt,
      fun h k hk ↦ mem_iInter.mp h (⟨k, hk⟩ : Fin l)⟩
  rw [eq]
  exact isClosed_iInter fun k ↦ isClosed_eq (continuous_apply _) continuous_const

/-- Two-sided refinement of finite cylinder tests gives a simultaneous Vietoris witness
whenever each branch of the limiting tree belongs to the stationary block. -/
theorem fuse_tests (i : ℕ) (S : ℕ → Set (Amb CTK)) (L : ℕ → ℕ)
    (finite : ∀ n, (S n).Finite) (start : (S 0).Nonempty)
    (incL : Monotone L) (grow : ∀ n, n ≤ L n)
    (extend : ∀ n, ∀ s ∈ S n, ∃ t ∈ S (n + 1), t ∈ cylinder s (L n))
    (back : ∀ n, ∀ t ∈ S (n + 1), ∃ s ∈ S n, t ∈ cylinder s (L n))
    (inBlock : ∀ p : Amb CTK, (∀ n, ∃ s ∈ S n, p ∈ cylinder s (L n)) → p ∈ Block i) :
    ∃ F : VietorisHyperspace (Block i), ∀ n, F ∈ basicSet _ (S n) (L n) := by
  classical
  let A := ⋂ n, band (S n) (L n)
  have cl : IsClosed A := isClosed_iInter fun n ↦
    (finite n).isClosed_biUnion fun s _ ↦ cylinder_closed s (L n)
  have nested : Antitone (fun n ↦ band (S n) (L n)) := by
    apply antitone_nat_of_succ_le
    intro n p hp
    obtain ⟨t, ht, hp⟩ := mem_iUnion₂.mp hp
    obtain ⟨s, hs, he⟩ := back n t ht
    exact mem_iUnion₂.mpr ⟨s, hs, fun k hk ↦ (hp k (hk.trans_le (incL (by omega)))).trans
      (he k hk)⟩
  have hit (n : ℕ) (s : S n) : ∃ p ∈ A, p ∈ cylinder s.val (L n) := by
    choose next hm hn using extend
    let path (t : ℕ) : S (n + t) :=
      Nat.rec (motive := fun j ↦ ↥(S (n + j))) s (fun j v ↦ ⟨next _ v.val v.property,
        hm _ v.val v.property⟩) t
    have step (t : ℕ) : (path (t + 1)).val ∈ cylinder (path t).val (L (n + t)) :=
      hn _ (path t).val (path t).property
    have stable (t u : ℕ) (htu : t ≤ u) :
        (path u).val ∈ cylinder (path t).val (L (n + t)) := by
      induction htu with
      | refl => exact self_mem_cylinder _ _
      | step h ih =>
        exact fun k hk ↦ (step _ k (hk.trans_le (incL (Nat.add_le_add_left h n)))).trans (ih k hk)
    let p : Amb CTK := fun k ↦ (path (k + 1)).val k
    have approx (t : ℕ) : p ∈ cylinder (path t).val (L (n + t)) := by
      intro k hk
      rcases le_total t (k + 1) with h | h
      · exact stable t _ h k hk
      · exact (stable _ t h k ((by omega : k < n + (k + 1)).trans_le (grow _))).symm
    refine ⟨p, mem_iInter.mpr (fun j ↦ ?_), approx 0⟩
    exact nested (show j ≤ n + j by omega)
      (mem_iUnion₂.mpr ⟨_, (path j).property, approx j⟩)
  have at_level {p : Amb CTK} (hp : p ∈ A) (n : ℕ) : ∃ s ∈ S n, p ∈ cylinder s (L n) := by
    obtain ⟨s, hs, hp'⟩ := mem_iUnion₂.mp (mem_iInter.mp hp n)
    exact ⟨s, hs, hp'⟩
  have block {p : Amb CTK} (hp : p ∈ A) : p ∈ Block i := inBlock p (at_level hp)
  obtain ⟨s, hs⟩ := start
  obtain ⟨p, hp, _⟩ := hit 0 ⟨s, hs⟩
  let F : VietorisHyperspace (Block i) := ⟨Subtype.val ⁻¹' A,
    cl.preimage continuous_subtypeVal, ⟨p, block hp⟩, hp⟩
  refine ⟨F, fun n ↦ ⟨fun _ hx ↦ at_level hx n, fun s hs ↦ ?_⟩⟩
  obtain ⟨q, hq, he⟩ := hit n ⟨s, hs⟩
  exact ⟨⟨q, block hq⟩, hq, he⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

