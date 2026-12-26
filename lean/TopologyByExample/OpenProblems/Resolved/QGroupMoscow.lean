/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.QGroupInverse

/-!
# A paratopological group with a q-point is Moscow

This answers TBE-OP-4420, Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures* (2008), Problem 6.9.3, second part, p. 395.

For x in the closure of the open set U, shrink the q-neighborhoods Vₙ
of 1 and choose pₙ in Vₙ with x pₙ Vₙ₊₁ contained in U. By QGroup.inverse
their intersection H is a subgroup. A cluster point z of the pₙ belongs
to H, and x z H is contained in the closure of U. Now x z H = x H,
a Gδ containing x, as required.

This uses the same translation idea as Deklan Webster's proof of
TBE-OP-4414 in PointwiseType. Here the inverse lemma replaces the
argument via a compact semigroup.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.QGroup

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [RegularSpace G]

private theorem shrink {x : G} {U : Set G} (ho : IsOpen U) (hx : x ∈ closure U)
    (Q : ℕ → Set G) (hq : ∀ n, IsOpen (Q n) ∧ 1 ∈ Q n) :
    ∃ (V : ℕ → Set G) (p : ℕ → G),
      (∀ n, IsOpen (V n) ∧ 1 ∈ V n ∧ V n ⊆ Q n) ∧
      (∀ n, closure (V (n+1)) ⊆ V n) ∧
      (∀ n, ∀ a ∈ V (n+1), ∀ b ∈ V (n+1), a * b ∈ V n) ∧
      (∀ n, p n ∈ V n) ∧ (∀ n, ∀ b ∈ V (n+1), x * p n * b ∈ U) := by
  let N := {V : Set G // IsOpen V ∧ (1 : G) ∈ V}
  have pick (V : N) : ∃ p ∈ V.val, x * p ∈ U := by
    have hc : Continuous (fun y ↦ x⁻¹ * y) := continuous_const.mul continuous_id
    obtain ⟨y, hy, hyU⟩ := mem_closure_iff.mp hx _ (V.property.1.preimage hc)
      (by simpa using V.property.2)
    exact ⟨x⁻¹ * y, hy, by simpa using hyU⟩
  choose a ha hu using pick
  have refine_one (n : ℕ) (V : N) : ∃ W : N, W.val ⊆ Q (n+1) ∧ closure W.val ⊆ V.val ∧
      (∀ b ∈ W.val, ∀ c ∈ W.val, b * c ∈ V.val) ∧
      ∀ b ∈ W.val, x * a V * b ∈ U := by
    obtain ⟨R, hR, hRc, hRV⟩ := exists_mem_nhds_isClosed_subset
      (V.property.1.mem_nhds V.property.2)
    obtain ⟨P, T, hP, hp, hT, ht, hPT⟩ := mem_nhds_prod_iff'.mp
      (continuous_mul.continuousAt (x := ((1 : G), (1 : G)))
        (by change R ∈ 𝓝 ((1 : G) * 1); simpa using hR))
    have hc : Continuous (fun y ↦ x * a V * y) := continuous_const.mul continuous_id
    let B := (fun y ↦ x * a V * y) ⁻¹' U
    have hb : (1 : G) ∈ B := by simpa [B] using hu V
    let W := Q (n+1) ∩ (interior R ∩ (P ∩ T ∩ B))
    have hw : IsOpen W := (hq _).1.inter (isOpen_interior.inter
      ((hP.inter hT).inter (ho.preimage hc)))
    have h1 : (1 : G) ∈ W := ⟨(hq _).2, mem_interior_iff_mem_nhds.2 hR, ⟨hp, ht⟩, hb⟩
    refine ⟨⟨W, hw, h1⟩, fun _ h ↦ h.1,
      (closure_minimal (s := W) (fun _ h ↦ interior_subset h.2.1) hRc).trans hRV, ?_, ?_⟩
    · exact fun b hb c he ↦ hRV (hPT (a := (b, c)) ⟨hb.2.2.1.1, he.2.2.1.2⟩)
    · exact fun _ h ↦ h.2.2.2
  choose B hB hcl hm hU using refine_one
  let V : ℕ → N := Nat.rec ⟨Q 0, hq 0⟩ B
  refine ⟨fun n ↦ (V n).val, fun n ↦ a (V n), fun n ↦ ⟨(V n).property.1,
    (V n).property.2, ?_⟩, fun n ↦ hcl n (V n), fun n ↦ hm n (V n),
    fun n ↦ ha (V n), fun n ↦ hU n (V n)⟩
  cases n with
  | zero => exact Subset.rfl
  | succ n => exact hB n (V n)

/-- A closed Gδ subgroup H with xH inside the specified closure. -/
public theorem subgroup {x : G} {U : Set G} (ho : IsOpen U) (hx : x ∈ closure U)
    (hq : IsQSpace G) :
    ∃ H : Subgroup G, IsGδ (H : Set G) ∧ IsClosed (H : Set G) ∧
      ∀ h ∈ H, x * h ∈ closure U := by
  obtain ⟨Q, hQ, cluster⟩ := hq 1
  obtain ⟨V, p, hv, hcl, hm, hp, hU⟩ := shrink ho hx Q hQ
  let H := ⋂ n, V n
  have one : (1 : G) ∈ H := mem_iInter.2 fun n ↦ (hv n).2.1
  have mul : ∀ a ∈ H, ∀ b ∈ H, a * b ∈ H := fun a ha b hb ↦
    mem_iInter.2 fun n ↦ hm n a (mem_iInter.mp ha _) b (mem_iInter.mp hb _)
  have closed : IsClosed H := by
    rw [← closure_subset_iff_isClosed]
    exact fun y hy ↦ mem_iInter.2 fun n ↦
      hcl n (closure_mono (iInter_subset V (n + 1)) hy)
  have comp : ∀ s : ℕ → G, (∀ n, s n ∈ H) → ∃ z, MapClusterPt z atTop s :=
    fun s hs ↦ cluster s fun n ↦ (hv n).2.2 (mem_iInter.mp (hs n) n)
  have hsep : ∀ b, (∀ W ∈ 𝓝 (1 : G), ∃ v ∈ W, ∃ a ∈ H, v * a = b) → b ∈ H := by
    intro b hb
    refine mem_iInter.2 fun n ↦ ?_
    obtain ⟨v, hv', a, ha, rfl⟩ := hb _ ((hv (n + 1)).1.mem_nhds (hv _).2.1)
    exact hm n v hv' a (mem_iInter.mp ha _)
  have inv := inverse one mul closed comp hsep
  let L : Subgroup G := {
    carrier := H
    one_mem' := one
    mul_mem' := fun ha hb ↦ mul _ ha _ hb
    inv_mem' := fun ha ↦ inv _ ha }
  have anti : Antitone V := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  obtain ⟨z, hz⟩ := cluster p fun n ↦ (hv n).2.2 (hp n)
  have hzH : z ∈ H := by
    refine mem_iInter.2 fun n ↦ hcl n ?_
    apply hz.clusterPt.mem_closure_of_mem
    change ∀ᶠ k in atTop, p k ∈ V (n+1)
    filter_upwards [eventually_ge_atTop (n+1)] with k hk
    exact anti hk (hp k)
  refine ⟨L, IsGδ.iInter_of_isOpen fun n ↦ (hv n).1, closed, ?_⟩
  intro b hb
  have hw := mul _ (inv z hzH) b hb
  have ht : Continuous (fun a ↦ x * a * (z⁻¹ * b)) :=
    (continuous_const.mul continuous_id).mul continuous_const
  have hz' := closed_limit hz ht isClosed_closure
    (Eventually.of_forall fun n ↦ subset_closure (hU n _ (mem_iInter.mp hw _)))
  simpa [mul_assoc] using hz'

/-- TBE-OP-4420, affirmative in ZFC. -/
public theorem op4420 : QSpaceParatopologicalGroupMoscow := by
  intro G _ _ hg ht hq U ho x hx
  have : ContinuousMul G := ⟨hg⟩
  obtain ⟨H, hH, _, h⟩ := subgroup ho hx hq
  have hc : Continuous (fun y ↦ x⁻¹ * y) := continuous_const.mul continuous_id
  refine ⟨_, hH.preimage hc, by simp, ?_⟩
  intro y hy
  simpa using h _ hy

end TopologyByExample.OpenProblems.Resolved.QGroup
