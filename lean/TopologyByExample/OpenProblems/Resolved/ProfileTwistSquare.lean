/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTwistGroup
import Mathlib.Tactic

/-!
# A dense subgroup of the square

Identify the horizontal integer of the first factor with the vertical
integer of the second. The resulting subgroup is dense, but on its
compact sets the shared integer assumes only finitely many values.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


@[expose] public section

namespace Parameters

open Multiplicative

variable (p : Parameters)

/-- Pairs whose first horizontal exponent is the second vertical exponent. -/
def D : Subgroup (p.G × p.G) where
  carrier := {z | ∃ a b c : ℤ, (p.x ^ a * p.y ^ b, p.x ^ c * p.y ^ a) = z}
  one_mem' := ⟨0,0,0,by simp⟩
  mul_mem' := by
    rintro _ _ ⟨a,b,c,rfl⟩ ⟨d,e,f,rfl⟩
    refine ⟨a+d,b+e,c+f,Prod.ext ?_ ?_⟩ <;>
      simp only [Prod.mk_mul_mk, zpow_add, mul_mul_mul_comm]
  inv_mem' := by
    rintro _ ⟨a,b,c,rfl⟩
    exact ⟨-a,-b,-c, by simp [mul_comm]⟩

theorem finite_shared {C : Set p.D} (hc : IsCompact C) :
    ∃ F : Set ℤ, F.Finite ∧ ∀ z ∈ C, ∃ a ∈ F, p.small z.val.1 = a • p.u.val := by
  have hk := p.large_finite (hc.image continuous_subtypeVal.snd)
  refine ⟨_, hk.preimage p.P_injective.injOn, ?_⟩
  intro z hz
  obtain ⟨a,b,c,he⟩ := z.property
  refine ⟨a, ⟨z.val.2, ⟨z, hz, rfl⟩, ?_⟩, ?_⟩
  · rw [← he]
    exact p.large_rep c a
  rw [← he]
  exact p.small_rep a b

theorem by_approach {F : T × p.B → p.K × p.K} (hf : Continuous F)
    {C : Subgroup (p.K × p.K)} (hc : IsClosed (C : Set (p.K × p.K)))
    (h : ∀ n : ℤ, F (n • p.u.val, n • p.P) ∈ C) (t : T) : F (t,0) ∈ C :=
  closure_minimal (by rintro _ ⟨n,rfl⟩; exact h n) (hc.preimage hf) (p.approach t)

theorem force_first {C : Subgroup (p.K × p.K)} (hc : IsClosed (C : Set (p.K × p.K)))
    (hy : (p.Y, 1) ∈ C) (hx : (1, p.X) ∈ C) (hxy : (p.X, p.Y) ∈ C) : (p.X,1) ∈ C := by
  have h1 (t : T) : (ofAdd ((0,t), (0 : p.B)), (1 : p.K)) ∈ C := by
    let f (w : T × p.B) : p.K × p.K := (ofAdd ((0,w.1), w.2), 1)
    have hf : Continuous f :=
      ((continuous_const.prodMk continuous_fst).prodMk continuous_snd).prodMk continuous_const
    refine p.by_approach hf hc (fun n => ?_) t
    have he : f (n • p.u.val, n • p.P) = (p.Y, (1 : p.K)) ^ n := by
      change (ofAdd ((0, n • p.u.val), n • p.P), (1 : p.K)) =
        (ofAdd ((n • (0:T), n • p.u.val), n • p.P), (1 : p.K) ^ n)
      rw [smul_zero, one_zpow]
    exact he.symm ▸ C.zpow_mem hy n
  have h2 (z : A) : ((1 : p.K), ofAdd (z, (0 : p.B))) ∈ C := by
    have hd : DenseRange fun n : ℤ => n • p.L := by simpa using p.dense_L one_ne_zero
    let f (w : A) : p.K × p.K := (1, ofAdd (w,0))
    have hf : Continuous f := continuous_const.prodMk (continuous_id.prodMk continuous_const)
    refine hd.induction_on (p := fun z => f z ∈ C) z (hc.preimage hf) ?_
    intro n
    have he : f (n • p.L) = ((1 : p.K), p.X) ^ n := by
      change ((1:p.K), ofAdd (n • p.L, (0:p.B))) =
        ((1:p.K) ^ n, ofAdd (n • p.L, n • (0:p.B)))
      rw [smul_zero, one_zpow]
    exact he.symm ▸ C.zpow_mem hx n
  let g (w : T × p.B) : p.K × p.K := (ofAdd ((w.1,0),0), ofAdd (0,w.2))
  have hg : Continuous g := ((continuous_fst.prodMk continuous_const).prodMk
    continuous_const).prodMk (continuous_const.prodMk continuous_snd)
  have he : (p.X,p.Y) = g (p.u.val,p.P) *
      ((ofAdd ((0,p.v.val), (0:p.B)), (1:p.K)) * (1, ofAdd (p.R,0))) := by
    simp [X,Y,g,L,R,← ofAdd_add,Prod.mk_add_mk]
  have hq : g (p.u.val,p.P) ∈ C := by
    rw [he] at hxy
    exact (C.mul_mem_cancel_right (C.mul_mem (h1 p.v.val) (h2 p.R))).mp hxy
  have hq' : g (p.u.val,0) ∈ C := by
    apply p.by_approach hg hc _ _
    intro n
    have he' : g (n • p.u.val,n • p.P) = g (p.u.val,p.P) ^ n := by
      simp [g,← ofAdd_zsmul,Prod.smul_mk]
    exact he'.symm ▸ C.zpow_mem hq n
  have he' : (p.X,(1:p.K)) = g (p.u.val,0) * (ofAdd ((0,p.v.val), (0:p.B)), 1) := by
    simp [X,g,L,← ofAdd_add,Prod.mk_add_mk]
    rfl
  exact he' ▸ C.mul_mem hq' (h1 p.v.val)

theorem dense_D : Dense (p.D : Set (p.G × p.G)) := by
  let j := p.G.subtype.prodMap p.G.subtype
  let C := (p.D.map j).topologicalClosure
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have h (a b c : ℤ) : (p.X ^ a * p.Y ^ b, p.X ^ c * p.Y ^ a) ∈ C :=
    (p.D.map j).le_topologicalClosure
      ⟨(p.x ^ a * p.y ^ b, p.x ^ c * p.y ^ a), ⟨a,b,c,rfl⟩, rfl⟩
  have hy : (p.Y,(1:p.K)) ∈ C := by simpa using h 0 1 0
  have hx : ((1:p.K),p.X) ∈ C := by simpa using h 0 0 1
  have hxy : (p.X,p.Y) ∈ C := by simpa using h 1 0 0
  have h₁ := p.force_first (p.D.map j).isClosed_topologicalClosure hy hx hxy
  have h₂ : ((1:p.K),p.Y) ∈ C := by simpa using C.mul_mem (C.inv_mem h₁) hxy
  rintro ⟨g,h⟩
  rw [hj.isInducing.closure_eq_preimage_closure_image]
  obtain ⟨a,b,rfl⟩ := p.rep g
  obtain ⟨c,d,rfl⟩ := p.rep h
  change (p.X ^ a * p.Y ^ b, p.X ^ c * p.Y ^ d) ∈ C
  simpa using C.mul_mem (C.mul_mem (C.zpow_mem h₁ a) (C.zpow_mem hy b))
    (C.mul_mem (C.zpow_mem hx c) (C.zpow_mem h₂ d))

end Parameters

end

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
