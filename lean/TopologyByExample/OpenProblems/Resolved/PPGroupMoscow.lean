/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPGroupInverse

/-!
# Pointwise pseudocompact paratopological groups are Moscow

This answers TBE-OP-3934, Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures* (2008), Problem 6.9.3, first part, p. 395.

For x in the closure of the open set U, take open neighborhoods Vₙ
of 1 witnessing pointwise pseudocompactness. Shrink them and choose
nonempty open Oₙ inside Vₙ such that x Oₙ Vₙ₊₁ lies in U. Their
cluster point z belongs to H = ⋂ Vₙ, which is a subgroup by the
recurrence lemma in PPGroupInverse. Thus xH = xzH is a Gδ containing
x inside the closure of U.

The translation step adapts Deklan Webster's proof of TBE-OP-4414
in PointwiseType and the q-space argument of TBE-OP-4420.
The recurrence step uses only clusters of open sets.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.PPGroup

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [RegularSpace G]

private theorem shrink {x : G} {U : Set G} (ho : IsOpen U) (hx : x ∈ closure U)
    (Q : ℕ → Set G) (hq : ∀ n, IsOpen (Q n) ∧ 1 ∈ Q n) :
    ∃ (V : ℕ → Set G) (O : ℕ → Set G),
      (∀ n, IsOpen (V n) ∧ 1 ∈ V n ∧ V n ⊆ Q n) ∧
      (∀ n, closure (V (n + 1)) ⊆ V n) ∧
      (∀ n, ∀ a ∈ V (n + 1), ∀ b ∈ V (n + 1), a * b ∈ V n) ∧
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ V n) ∧
      (∀ n, ∀ a ∈ O n, ∀ b ∈ V (n + 1), x * a * b ∈ U) := by
  let N := {V : Set G // IsOpen V ∧ (1 : G) ∈ V}
  have pick (V : N) : ∃ p ∈ V.val, x * p ∈ U := by
    have hc : Continuous (fun y ↦ x⁻¹ * y) := continuous_const.mul continuous_id
    obtain ⟨y, hy, hyU⟩ := mem_closure_iff.mp hx _ (V.property.1.preimage hc)
      (by simpa using V.property.2)
    exact ⟨x⁻¹ * y, hy, by simpa using hyU⟩
  choose a ha hu using pick
  have refine_one (n : ℕ) (V : N) : ∃ (W : N) (A : Set G),
      W.val ⊆ Q (n + 1) ∧ closure W.val ⊆ V.val ∧
      (∀ b ∈ W.val, ∀ c ∈ W.val, b * c ∈ V.val) ∧
      (IsOpen A ∧ A.Nonempty ∧ A ⊆ V.val) ∧
      ∀ p ∈ A, ∀ b ∈ W.val, x * p * b ∈ U := by
    obtain ⟨R, hR, hRc, hRV⟩ := exists_mem_nhds_isClosed_subset
      (V.property.1.mem_nhds V.property.2)
    obtain ⟨P, T, hP, hp, hT, ht, hPT⟩ := mem_nhds_prod_iff'.mp
      (continuous_mul.continuousAt (x := ((1 : G), (1 : G)))
        (by change R ∈ 𝓝 ((1 : G) * 1); simpa using hR))
    have hc : Continuous (fun y : G × G ↦ x * y.1 * y.2) :=
      (continuous_const.mul continuous_fst).mul continuous_snd
    obtain ⟨A, B, hA, ha', hB, hb, hAB⟩ := mem_nhds_prod_iff'.mp
      (hc.continuousAt (x := (a V, (1 : G))) (ho.mem_nhds (by simpa using hu V)))
    let W := Q (n + 1) ∩ (interior R ∩ (P ∩ T ∩ B))
    have hw : IsOpen W := (hq _).1.inter (isOpen_interior.inter
      ((hP.inter hT).inter hB))
    have h1 : (1 : G) ∈ W := ⟨(hq _).2, mem_interior_iff_mem_nhds.2 hR, ⟨hp, ht⟩, hb⟩
    refine ⟨⟨W, hw, h1⟩, A ∩ V.val, fun _ h ↦ h.1,
      (closure_minimal (s := W) (fun _ h ↦ interior_subset h.2.1) hRc).trans hRV, ?_, ?_, ?_⟩
    · exact fun b hb c he ↦ hRV (hPT (a := (b, c)) ⟨hb.2.2.1.1, he.2.2.1.2⟩)
    · exact ⟨hA.inter V.property.1, ⟨a V, ha', ha V⟩, inter_subset_right⟩
    · exact fun p h b h' ↦ hAB (a := (p, b)) ⟨h.1, h'.2.2.2⟩
  choose B O hB hcl hm hO hU using refine_one
  let V : ℕ → N := Nat.rec ⟨Q 0, hq 0⟩ B
  refine ⟨fun n ↦ (V n).val, fun n ↦ O n (V n), fun n ↦ ⟨(V n).property.1,
    (V n).property.2, ?_⟩, fun n ↦ hcl n (V n), fun n ↦ hm n (V n),
    fun n ↦ hO n (V n), fun n ↦ hU n (V n)⟩
  cases n with
  | zero => exact Subset.rfl
  | succ n => exact hB n (V n)

/-- A closed Gδ subgroup H with xH inside the specified closure. -/
public theorem subgroup {x : G} {U : Set G} (ho : IsOpen U) (hx : x ∈ closure U)
    (hq : IsPointwisePseudocompact G) :
    ∃ H : Subgroup G, IsGδ (H : Set G) ∧ IsClosed (H : Set G) ∧
      ∀ h ∈ H, x * h ∈ closure U := by
  obtain ⟨Q, hQ, cluster⟩ := hq 1
  obtain ⟨V, O, hv, hcl, hm, hO, hU⟩ := shrink ho hx Q hQ
  let H := ⋂ n, V n
  have one : (1 : G) ∈ H := mem_iInter.2 fun n ↦ (hv n).2.1
  have mul : ∀ a ∈ H, ∀ b ∈ H, a * b ∈ H := fun a ha b hb ↦
    mem_iInter.2 fun n ↦ hm n a (mem_iInter.mp ha _) b (mem_iInter.mp hb _)
  have closed : IsClosed H := by
    rw [← closure_subset_iff_isClosed]
    exact fun y hy ↦ mem_iInter.2 fun n ↦
      hcl n (closure_mono (iInter_subset V (n + 1)) hy)
  have inv := inverse (V := V) (fun n ↦ ⟨(hv n).1, (hv n).2.1⟩) hcl hm
    (fun A hA ↦ cluster A fun n ↦
      ⟨(hA n).1, (hA n).2.1, (hA n).2.2.trans (hv n).2.2⟩)
  let L : Subgroup G := {
    carrier := H
    one_mem' := one
    mul_mem' := fun ha hb ↦ mul _ ha _ hb
    inv_mem' := fun ha ↦ inv _ ha }
  have anti : Antitone V := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  obtain ⟨z, hz⟩ := cluster O fun n ↦
    ⟨(hO n).1, (hO n).2.1, (hO n).2.2.trans (hv n).2.2⟩
  have hzH : z ∈ H := by
    refine mem_iInter.2 fun n ↦ hcl n (mem_closure_iff.mpr ?_)
    intro W hW hw
    obtain ⟨k, ⟨y, hy, hy'⟩, hk⟩ := (hz W hW hw).exists_gt n
    exact ⟨y, hy, anti hk ((hO k).2.2 hy')⟩
  refine ⟨L, IsGδ.iInter_of_isOpen fun n ↦ (hv n).1, closed, ?_⟩
  intro b hb
  have hw := mul _ (inv z hzH) b hb
  have ht : Continuous (fun a ↦ x * a * (z⁻¹ * b)) :=
    (continuous_const.mul continuous_id).mul continuous_const
  refine mem_closure_iff.mpr ?_
  intro W hW hw'
  obtain ⟨n, y, hy, hy'⟩ := (hz _ (hW.preimage ht)
    (by simpa [mul_assoc] using hw')).nonempty
  exact ⟨_, hy, hU n _ hy' _ (mem_iInter.mp hw _)⟩

/-- TBE-OP-3934, affirmative in ZFC. -/
public theorem op3934 : PointwisePseudocompactParatopologicalGroupMoscow := by
  intro G _ _ hg ht hq U ho x hx
  have : ContinuousMul G := ⟨hg⟩
  obtain ⟨H, hH, _, h⟩ := subgroup ho hx hq
  have hc : Continuous (fun y ↦ x⁻¹ * y) := continuous_const.mul continuous_id
  refine ⟨_, hH.preimage hc, by simp, ?_⟩
  intro y hy
  simpa using h _ hy

end TopologyByExample.OpenProblems.Resolved.PPGroup
