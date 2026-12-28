/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapExtend
import Mathlib.Tactic

/-!
# Relative suspension over a compact pair

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type} {n : ℕ} [TopologicalSpace X] [CompactSpace X]

/-- A relative primitive for one more cut gives a relative primitive on the top face. -/
theorem suspend {K : Set X} (hK : IsClosed K) {A : Set (X × I)}
    (hside : ∀ x : K × I, cyl (Subtype.val : K → X) x ∈ A)
    (hend : ∀ (b : Bool) x, atT (endAt b) x ∈ A)
    {a : Raw (X × I)} (ha : a [] = 0) (hd : D (germ a) = 0)
    (hz : P (cc (show Continuous (Subtype.val : K → X) from continuous_subtypeVal))
      (germ a) = 0)
    {r : X × I → F} (hr : ∀ b x, r (x,endAt b) = value b)
    (h : Relative (germ (cut r a)) A) : Relative (germ (back (atT 1) a)) K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  obtain ⟨b,hb,hA⟩ := h
  let z := germ (mul r a) - b
  have hc : D z = 0 := by unfold z; rw [map_sub,cut_diff ha hd,hb,sub_self]
  have hv : Continuous (Subtype.val : K → X) := continuous_subtypeVal
  have hw : P (cc hv) z = 0 := by
    unfold z
    rw [map_sub,restrict_zero hA (cc hv) hside,sub_zero,P_germ,back_mul]
    exact mul_zero_germ hz _
  obtain ⟨p,hp,hs⟩ := ends (fun _ : Unit ↦ hv) hc (fun _ ↦ hw)
  have he (i : Bool) : P (time (endAt i)) b = 0 := restrict_zero hA _ (hend i)
  have h₀ : P (time 0) b = 0 := he false
  have h₁ : P (time 1) b = 0 := he true
  have hb₀ : ∀ x, r (x,0) = 0 := hr false
  have hb₁ : ∀ x, r (x,1) = 1 := hr true
  refine ⟨p,?_,hs ()⟩
  unfold z at hp
  rw [map_sub,map_sub,h₀,h₁,sub_zero,sub_zero,P_germ,P_germ,bottom hb₀,top hb₁ ha,
    map_zero,sub_zero] at hp
  exact hp

/-- The initial three pairs on the cylinder. -/
theorem test_zero {f : X → Z} (hf : Continuous f) (hk : Keeps f) :
    Test (cyl f) (Fin.elim0 : Fin 0 → X × I → I) := by
  have he : rim (cyl f) (Fin.elim0 : Fin 0 → X × I → I) = endsSet X := by
    ext x
    simp [rim,endsSet,cyl,Bool.exists_bool,endAt]
  intro q u hq _
  rw [he]
  exact volume_stage hf hk hq

/-- The new factor precedes all previous ones. -/
def front (v : Fin n → X → I) : Fin (n+1) → X × I → I :=
  Fin.cons Prod.snd (fun i ↦ v i ∘ Prod.fst)

omit [CompactSpace X] in
/-- Continuity of the enlarged coordinate family. -/
theorem front_cont {v : Fin n → X → I} (hv : ∀ i, Continuous (v i)) (i) :
    Continuous (front v i) := by
  cases i using Fin.cases with
  | zero => exact continuous_snd
  | succ i => simpa [front] using (hv i).comp (continuous_fst (Y := I))

/-- The obstruction persists after adding any one interval. -/
theorem Test.longer {g : X → Z × I} {v : Fin n → X → I} (h : Test g v)
    (hg : Continuous g) (hv : ∀ i, Continuous (v i)) :
    Test (g ∘ Prod.fst) (front v) := by
  intro q u hq hu he
  let r (i : Fin n) := u i.succ
  let w (i : Fin n) := v i ∘ (Prod.fst : X × I → X)
  have hr : Adapt w r := by
    intro i b x hx
    exact hu i.succ b x (by simpa [front,w] using hx)
  have hv' : Continuous (Subtype.val : rim g v → X) := continuous_subtypeVal
  have hm (x : rim g v × I) : cyl (Subtype.val : rim g v → X) x ∈ rim (g ∘ Prod.fst) w :=
    x.1.property
  have ha (x : rim g v × I) : cyl (Subtype.val : rim g v → X) x ∈ rim (g ∘ Prod.fst) (front v) := by
    rcases x.1.property with ht | ⟨i,b,hb⟩
    · exact .inl ht
    · exact .inr ⟨i.succ,b,by simpa [front,cyl] using hb⟩
  have hb (b : Bool) (x : X) : atT (endAt b) x ∈ rim (g ∘ Prod.fst) (front v) :=
    .inr ⟨0,b,rfl⟩
  have hl : ∀ b x, u 0 (x,endAt b) = value b :=
    fun b x ↦ (hu 0 b (x,endAt b) rfl).self_of_nhds
  have e := suspend (rim_closed hg hv) ha hb
    (sweep_nil r (a := pulse (g ∘ Prod.fst) q) rfl)
    (sweep_closed r rfl (pulse_closed (hg.comp continuous_fst) hq))
    (rim_zero (hg.comp continuous_fst) hr q (cc hv') hm) hl he
  rw [back_sweep,back_pulse] at e
  exact h (fun i ↦ q i ∘ atT 1) (fun i ↦ r i ∘ atT 1)
    (fun i b x hx ↦ (time 1).continuousAt.eventually (hq i b (x,1) hx))
    (fun i b x hx ↦ (time 1).continuousAt.eventually (hr i b (x,1) hx)) e

end TopologyByExample.OpenProblems.Resolved.GapProduct
