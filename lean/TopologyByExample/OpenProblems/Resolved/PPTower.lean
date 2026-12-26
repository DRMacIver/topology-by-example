/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPGroupInverse

/-!
# A subgroup controlling clusters of open sets

Choose shrinking neighborhoods at the identity witnessing pointwise
pseudocompactness. Their intersection is a subgroup by the recurrence
argument for TBE-OP-3934. The subgroup is the set of possible cluster
points when one chooses a nonempty open set inside each neighborhood.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

@[expose] public section

/-- Neighborhoods at the identity with an accumulation property. -/
structure Tower (G : Type) [Group G] [TopologicalSpace G] where
  /-- Shrinking identity neighborhoods. -/
  V : ℕ → Set G
  /-- Their intersection as a subgroup. -/
  H : Subgroup G
  opened : ∀ n, IsOpen (V n)
  shrink : ∀ n, closure (V (n + 1)) ⊆ V n
  mem : ∀ a, a ∈ H ↔ ∀ n, a ∈ V n
  cluster : ∀ O : ℕ → Set G, (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ V n) →
    ∃ z ∈ H, ∀ S : Set G, IsOpen S → z ∈ S → {n : ℕ | (S ∩ O n).Nonempty}.Infinite

variable {G : Type} [Group G] [TopologicalSpace G]

theorem Tower.one (A : Tower G) (n : ℕ) : (1 : G) ∈ A.V n :=
  (A.mem _).mp A.H.one_mem n

omit [Group G] in
/-- A limit of open sets under shrinking bounds lies inside all the bounds. -/
theorem cluster_mem {W O : ℕ → Set G} {z : G} (hcl : ∀ n, closure (W (n + 1)) ⊆ W n)
    (ho : ∀ n, O n ⊆ W n)
    (hz : ∀ S : Set G, IsOpen S → z ∈ S → {n : ℕ | (S ∩ O n).Nonempty}.Infinite) :
    ∀ n, z ∈ W n := by
  have anti : Antitone W := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  refine fun n ↦ hcl n (mem_closure_iff.mpr ?_)
  intro U hu hu'
  obtain ⟨k, ⟨y, hy, hy'⟩, hk⟩ := (hz U hu hu').exists_gt n
  exact ⟨y, hy, anti hk (ho k hy')⟩

variable [ContinuousMul G] [RegularSpace G]

theorem exists_tower (hp : IsPointwisePseudocompact G) : Nonempty (Tower G) := by
  obtain ⟨Q, hq, cluster⟩ := hp 1
  let N := {U : Set G // IsOpen U ∧ (1 : G) ∈ U}
  have step (n : ℕ) (U : N) : ∃ T : N,
      T.val ⊆ Q (n + 1) ∧ closure T.val ⊆ U.val ∧
      ∀ a ∈ T.val, ∀ b ∈ T.val, a * b ∈ U.val := by
    obtain ⟨R, hR, hRc, hRU⟩ := exists_mem_nhds_isClosed_subset
      (U.property.1.mem_nhds U.property.2)
    obtain ⟨P, T, hP, h1, hT, h2, hPT⟩ := mem_nhds_prod_iff'.mp
      (continuous_mul.continuousAt (x := ((1 : G), (1 : G)))
        (by change R ∈ 𝓝 ((1 : G) * 1); simpa using hR))
    let W := Q (n + 1) ∩ interior R ∩ (P ∩ T)
    have hw : IsOpen W := ((hq _).1.inter isOpen_interior).inter (hP.inter hT)
    have he : (1 : G) ∈ W := ⟨⟨(hq _).2, mem_interior_iff_mem_nhds.mpr hR⟩, h1, h2⟩
    exact ⟨⟨W, hw, he⟩, fun _ h ↦ h.1.1,
      (closure_minimal (s := W) (fun _ h ↦ interior_subset h.1.2) hRc).trans hRU,
      fun a ha b hb ↦ hRU (hPT (a := (a, b)) ⟨ha.2.1, hb.2.2⟩)⟩
  choose B hB hcl hm using step
  let T : ℕ → N := Nat.rec ⟨Q 0, hq 0⟩ B
  let V (n : ℕ) := (T n).val
  have sub (n : ℕ) : V n ⊆ Q n := by
    cases n with
    | zero => exact Subset.rfl
    | succ n => exact hB n (T n)
  have inv := PPGroup.inverse (V := V) (fun n ↦ (T n).property)
    (fun n ↦ hcl n (T n)) (fun n ↦ hm n (T n)) (fun O h ↦
      cluster O fun n ↦ ⟨(h n).1, (h n).2.1, (h n).2.2.trans (sub n)⟩)
  let H : Subgroup G := {
    carrier := ⋂ n, V n
    one_mem' := mem_iInter.mpr fun n ↦ (T n).property.2
    mul_mem' := fun ha hb ↦ mem_iInter.mpr fun n ↦
      hm n (T n) _ (mem_iInter.mp ha (n + 1)) _ (mem_iInter.mp hb (n + 1))
    inv_mem' := fun ha ↦ inv _ ha }
  refine ⟨⟨V, H, fun n ↦ (T n).property.1, fun n ↦ hcl n (T n),
    fun _ ↦ mem_iInter, ?_⟩⟩
  intro O ho
  obtain ⟨z, hz⟩ := cluster O fun n ↦ ⟨(ho n).1, (ho n).2.1, (ho n).2.2.trans (sub n)⟩
  exact ⟨z, mem_iInter.mpr (cluster_mem (W := V) (fun n ↦ hcl n (T n))
    (fun n ↦ (ho n).2.2) hz), hz⟩

end

end TopologyByExample.OpenProblems.Resolved.PPCompletion
