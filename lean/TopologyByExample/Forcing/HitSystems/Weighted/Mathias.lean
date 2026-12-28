/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.MathiasTasks
public import TopologyByExample.Forcing.HitSystems.Weighted.Pure
import TopologyByExample.Forcing.Mathias.Pieces

/-!
# Weighted hits in a Mathias extension

A witnessing mass at a stem must work after any infinite shrinking of
the reservoir. At the immediate successors take a diagonal subsequence
provided by clustering. For each eligible neighbourhood, discarding
a finite initial segment suffices before applying fusion to its
requirements at the remaining successors. This gives the witness at
the parent on the chosen infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T D X Y t F c : ZFSet.{u}} {k : ℕ}

/-- The mass witnesses this stem even after shrinking the reservoir. -/
private def Witness (V : Set ZFSet.{u}) [TransitiveModel V] (k : ℕ)
    (T D t X F : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, Strong V k T (dom t) x n F →
    ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X → MathiasHit V (masses V) D (WNear V k T) t Y x n

private theorem Witness.mono (h : Witness V k T D t X F) (hYX : Y ⊆ X) : Witness V k T D t Y F :=
  fun x hx n hn hs Z hZ hZY ↦ h x hx n hn hs Z hZ fun _ h ↦ hYX (hZY h)

private theorem definable_witness (hT : T ∈ V) (hD : D ∈ V) :
    Definable3 V (Witness V k T D) := by
  have hν := definable_near hT
  have hs := definable_scaled (V := V) k
  have hd : DefTerm V fun ρ ↦ dom (ρ 3) := .dom (.var 3)
  have hpu := definable_forcesHit (mathiasPoset V) masses_mem hD (definable_wNear hT k)
  have hW := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hI := parts_mem hw
  have he := finSets_mem (N := V)
  unfold Witness Strong MathiasHit
  zfdef [hν, hs, hd, hpu, dt_code (N := V) (.var 4) (.var 0)]

private theorem witness_of_children
    (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V)
    (hc : c ∈ codes V) (hD : IsFamily (mathiasPoset V) (masses V) D) (hX : Cond V t X)
    (hi : ∀ j ∈ X, ∃ F ∈ masses V, Miss V T c (support F) ∧
      Witness V k T D (snoc t j) (tail (snoc t j) X) F) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧
      ∃ G ∈ masses V, Miss V T c (support G) ∧ Witness V k T D t Y G := by
  have hw := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hw
  have ht := trans hF hX.seq
  have hXV := hX.mem
  have hsn : Definable2 V fun j v ↦ v = snoc t j :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [t] (by simpa using ht)).of_iff
      fun _ _ ↦ Iff.rfl
  have hta := definable_tail3 (N := V)
  have hl := definable_witness (k := k) hT hD.mem
  have hI := parts_mem hw
  let R (j F : ZFSet.{u}) := j ∈ X ∧ ∃ v ∈ finSeqs ZFSet.omega.{u}, v = snoc t j ∧
    ∃ Z ∈ parts V ZFSet.omega, Z = tail v X ∧ Witness V k T D v Z F
  have hR : Definable2 V R := by unfold R; zfdef [hsn, hta, hl]
  obtain ⟨G, hG, hcG, Y, hY, hYr, hYp⟩ := exists_cluster h hf hT hc k
    (finSeqs_dom_mem_omega hX.seq) hR
    fun i hi' ↦ by
      obtain ⟨j, hj, hij⟩ := hX.inf.2 i hi'
      obtain ⟨F, hF, hcF, hl⟩ := hi j hj
      have hv := hX.node (.step .base hj (hX.above j hj))
      exact ⟨j, hX.inf.1 hj, hij, F, hF, hcF, hj, _, hv.seq, rfl, _, Cond.mem_parts hv, rfl, hl⟩
  have hYX : Y ⊆ X := fun j hj ↦ (hYr j hj).choose_spec.2.1
  refine ⟨Y, hY, hYX, G, hG, hcG, fun x hx n hn hs Z hZ hZY ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := hYp x hx n hn hs
  obtain ⟨W, hW, hWi, hWZ, hbd⟩ := exists_beyond (mem_nat_parts.mp hZ).1
    (mem_nat_parts.mp hZ).2 hi
  have hWX : W ⊆ X := fun _ h ↦ hYX (hZY (hWZ h))
  have hchild (j) (hj : j ∈ W) : ∀ B ∈ parts V ZFSet.omega, B ⊆ tail (snoc t j) W →
      MathiasHit V (masses V) D (WNear V k T) (snoc t j) B x n := by
    obtain ⟨F, -, ⟨-, _, -, rfl, _, -, rfl, hl⟩, hs⟩ := hi' j (hZY (hWZ hj)) (hbd j hj)
    rw [← dom_snoc hX.seq (hWi.1 hj)] at hs
    exact fun B hB hBW ↦ hl x hx n hn hs B hB fun _ h ↦ tail_mono hWX (hBW h)
  obtain ⟨B, hB, hBW, hp⟩ := MathiasHit.of_children masses_mem hD (definable_wNear hT k)
    (trans aleph1In_mem hx) (trans hw hn) (hX.shrink hW hWi hWX) hchild
  exact ⟨B, hB, fun _ h ↦ hWZ (hBW h), hp⟩

private theorem exists_witness
    (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V) (hc : c ∈ codes V)
    (hD : IsFamily (mathiasPoset V) (masses V) D)
    (hl : ∀ q ∈ (mathiasPoset V).P, WLateFam T (mathiasPoset V) D q) (hX : Cond V t X) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧
      ∃ F ∈ masses V, Miss V T c (support F) ∧ Witness V k T D t Y F := by
  let Good (u Z : ZFSet.{u}) := ∃ F ∈ masses V, Miss V T c (support F) ∧ Witness V k T D u Z F
  have hA := masses_mem (V := V)
  have hcV := trans codes_mem hc
  have hm := definable_miss_support hT
  have hw := definable_witness (k := k) hT hD.mem
  refine exists_pure_of_children hX (R := Good) (by unfold Good; zfdef [hm, hw])
    (fun ⟨F, hF, hm, hw⟩ hYX ↦ ⟨F, hF, hm, hw.mono hYX⟩) ?_
    (fun hY ↦ witness_of_children h hf hT hc hD hY)
  intro u Y hY
  have hp := code_mem_P hY
  obtain ⟨r, -, hr, F, hF, hFc, hrF⟩ := hl _ hp _ hp (.refl hp) c hc
  obtain ⟨v, Z, hZ, rfl, hv, hZY⟩ := cond_of_le hY hr
  refine ⟨v, Z, hv, hZ, hZY, F, hF, hFc, fun x _ n _ hs W hW hWZ ↦
    ⟨W, hW, fun _ h ↦ h, ?_⟩⟩
  exact (ForcesHit.of_mem hD hF hrF (hs.wNear hF (finSeqs_dom_mem_omega hZ.seq))).mono
    (hZ.le_shrink (Cond.of_mem_parts hZ hW hWZ) hWZ)

/-- The approximation at successive stem lengths gives preservation by Mathias forcing. -/
theorem isWeightedIn_mathias {M : CTM.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsWeightedIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G) :
    IsWeightedIn (M.extend _ hG).carrier T := by
  refine isWeightedIn_extend_of_late hG (proper_preserves_aleph1 M _ mathiasPoset_isProper hG) hT
    fun k _ hD hl _ hp ↦ settle_mathias h hT masses_mem hD (definable_wNear hT k)
      (fun _ hw ↦ hw.wide) ?_ hp
  intro t X hX
  have ht := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hX.seq
  have hXV := hX.mem
  have hI := parts_mem (N := M.carrier) (omega_mem (M := M.carrier))
  have hpu := definable_forcesHit (mathiasPoset M.carrier) masses_mem hD.mem (definable_wNear hT k)
  refine hf.late_of_witness hT k (finSeqs_dom_mem_omega hX.seq) ?_ fun c hc ↦ ?_
  · unfold MathiasHit
    zfdef [hpu, dt_code (.const ht) (.var 0)]
  obtain ⟨Y, hY, hYX, F, hF, hcF, hw⟩ := exists_witness (k := k) h hf hT hc hD hl hX
  refine ⟨F, hF, hcF, fun x hx n hn hs ↦ ?_⟩
  obtain ⟨Z, hZ, hZY, hp⟩ := hw x hx n hn hs Y hY fun _ h ↦ h
  exact ⟨Z, hZ, fun _ h ↦ hYX (hZY h), hp⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
