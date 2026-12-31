/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileBooleanTests
import Mathlib.Topology.Instances.ZMod
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Local quasi-convexity in Boolean groups

In a Boolean group every quasi-convex neighborhood is a subgroup.
The Baire theorem then shows that a locally quasi-convex Polishable
Fσ subgroup of a compact metrizable Boolean group is countable modulo
a compact subgroup. Apply the countable case in that quotient.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BooleanTests


open SpmAndArxivSurveys TopologicalSpace

variable {X : Type} [CommGroup X] [TopologicalSpace X] [IsTopologicalGroup X]
    [CompactSpace X] [SecondCountableTopology X]

omit [TopologicalSpace X] [IsTopologicalGroup X] [CompactSpace X]
    [SecondCountableTopology X] in
theorem pos_iff (h2 : ∀ x : X, x ^ 2 = 1) (χ : X →* Circle) (x : X) :
    0 ≤ (χ x : ℂ).re ↔ χ x = 1 := by
  rcases sign_cases (z := χ x) (by rw [← map_pow, h2, map_one]) with h | h
  · simp [h]
  have hn : (-1:Circle) ≠ 1 := by
    intro he
    have : (-1:ℂ) = 1 := congrArg Subtype.val he
    norm_num at this
  simp [h, hn]

theorem reduce (h2 : ∀ x : X, x ^ 2 = 1) {H : Subgroup X}
    (h : IsLocallyQuasiConvexPolishable H) (hF : IsFSigma (H : Set X)) :
    IsCharacterizedSubgroup H := by
  obtain ⟨P,_,_,_,_,j,hj,hinj,hr,hq⟩ := h
  have hb (p : P) : p ^ 2 = 1 := hinj (by rw [map_pow,h2,map_one])
  obtain ⟨F,hc,he⟩ := hF
  have hcov : (⋃ n, j ⁻¹' F n) = univ := by
    rw [← preimage_iUnion, ← he, ← hr]
    exact preimage_range _
  obtain ⟨n,a,ha⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n => (hc n).preimage hj) hcov
  let U := (fun p : P => a * p) ⁻¹' interior (j ⁻¹' F n)
  have hu : IsOpen U := isOpen_interior.preimage (continuous_const.mul continuous_id)
  obtain ⟨V,hv,hV,hcV⟩ := hq U hu (by simpa [U] using ha)
  simp_rw [pos_iff hb] at hcV
  let D : Subgroup P :=
    { carrier := V
      one_mem' := mem_of_mem_nhds hv
      mul_mem' := fun {x y} hx hy => hcV _ fun χ _ h => by rw [map_mul, h x hx, h y hy, one_mul]
      inv_mem' := fun {x} hx => hcV _ fun χ _ h => by rw [map_inv, h x hx, inv_one] }
  let K := (D.map j).topologicalClosure
  have hK : K ≤ H := by
    have hm : (D.map j : Set X) ⊆ (fun x => j a * x) ⁻¹' F n := by
      rintro _ ⟨p,hp,rfl⟩
      change j a * j p ∈ F n
      rw [← map_mul]
      exact interior_subset (s := j ⁻¹' F n) (a := a * p) (hV hp)
    have hcl := closure_minimal hm ((hc n).preimage (continuous_const.mul continuous_id))
    have haH : j a ∈ (H : Set X) := hr ▸ mem_range_self _
    intro x hx
    apply (H.mul_mem_cancel_left haH).mp
    exact (show F n ⊆ (H : Set X) by rw [he]; exact subset_iUnion F n) (hcl hx)
  have : IsClosed (K : Set X) := (D.map j).isClosed_topologicalClosure
  let q := QuotientGroup.mk' K
  have hq : Continuous q := continuous_quotient_mk'
  have hq2 (x : X ⧸ K) : x ^ 2 = 1 := by
    obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective K x
    rw [← map_pow, h2, map_one]
  have hcount : (H.map q : Set (X ⧸ K)).Countable := by
    obtain ⟨A,hA,hd⟩ := exists_countable_dense P
    apply (hA.image (q ∘ j)).mono
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨p,rfl⟩ := (show x ∈ range j by rw [hr]; exact hx)
    obtain ⟨t,ht,ht'⟩ := hd.inter_nhds_nonempty
      (((continuous_const (y := p⁻¹)).mul continuous_id).tendsto p (by simpa using hv))
    have hk : p⁻¹ * t ∈ D := ht'
    have h1 : q (j (p⁻¹ * t)) = 1 := (QuotientGroup.eq_one_iff _).mpr
      ((D.map j).le_topologicalClosure ⟨_,hk,rfl⟩)
    rw [map_mul,map_inv,map_mul,map_inv,inv_mul_eq_one] at h1
    exact ⟨t,ht,h1.symm⟩
  obtain ⟨v, hv, hv'⟩ := characterized hq2 hcount
  refine ⟨fun n => (v n).comp q, fun n => (hv n).comp hq, fun x => ?_⟩
  change x ∈ H ↔ Tendsto (fun n => v n (q x)) atTop (𝓝 1)
  rw [← hv']
  refine ⟨fun hx => ⟨_,hx,rfl⟩, ?_⟩
  rintro ⟨y,hy,he⟩
  have hxy : y⁻¹*x ∈ K := (QuotientGroup.eq_one_iff _).mp
    (show q (y⁻¹*x) = 1 by rw [map_mul,map_inv,he,inv_mul_cancel])
  simpa using H.mul_mem hy (hK hxy)

/-- The compact Boolean group on countably many binary coordinates
disproves the assertion of TBE-OP-3984. -/
public theorem op3984 : ¬ DikranjanImpieriPolishableQuasiConvexNotContainedInChar := by
  intro h
  let X := Multiplicative (ℕ → ZMod 2)
  have : T2Space X := inferInstanceAs (T2Space (ℕ → ZMod 2))
  have : SecondCountableTopology X := inferInstanceAs (SecondCountableTopology (ℕ → ZMod 2))
  have : Infinite X := inferInstanceAs (Infinite (ℕ → ZMod 2))
  have h2 (x : X) : x ^ 2 = 1 := by
    apply Multiplicative.toAdd.injective
    funext n
    change 2 • x.toAdd n = (0 : ZMod 2)
    exact (show ∀ z : ZMod 2, 2 • z = 0 by decide) _
  obtain ⟨_, hqc, hf, hno⟩ := h X inferInstance
  exact hno (reduce h2 hqc hf)

assert_standard_axioms op3984

end TopologyByExample.OpenProblems.Resolved.BooleanTests
