/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Evaluation
public import TopologyByExample.Forcing.Boolean.GuidedIter.VertexGeneric

/-!
# Extending a generic tuple of vertices

The projection of an open is hit precisely when the tuple can be extended
to hit the open while avoiding any prescribed countable set. Restriction of
conditions computes the projection. The only additional choice is a fresh
vertex on each of the finitely many remaining trees.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel CaptureVertices Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace StageZeroModel

variable {c : Construction V} {θ K : ZFSet.{u}} (hM : StageZeroModel c θ K)
include hM

omit hM in
private theorem exists_fresh_tuple (k : ℕ) {A : ZFSet.{u}} (hAM : A ∈ V)
    (hAcnt : IsCountableIn V A) (hAX : A ⊆ c.X) (f : Fin k → ZFSet.{u}) (hf : ∀ j, f j ∈ c.J) :
    ∃ y : ZFSet.{u}, ZFSet.IsFunc (zfNat k) c.X y ∧ Distinct (zfNat k) y ∧
      CaptureVertices.Avoids (zfNat k) y A ∧
      ∀ j : Fin k, InTreeBody (apply y (zfNat j.val)) (f j) := by
  induction k with
  | zero =>
    refine ⟨zfFinSeq 0 Fin.elim0, tuple_func (fun i ↦ i.elim0),
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun j ↦ j.elim0⟩
  | succ k ih =>
    obtain ⟨y, hyf, hyd, hya, hyb⟩ := ih (fun j ↦ f j.castSucc) (fun j ↦ hf j.castSucc)
    have hYM : ran y ∈ V := ran_mem (func_mem (zfNat_mem_omega k) c.mem_X hyf)
    have hYcnt : IsCountableIn V (ran y) :=
      countable_range (trans omega_mem (zfNat_mem_omega k)) (countable_index (zfNat_mem_omega k))
        (func_mem (zfNat_mem_omega k) c.mem_X hyf) hyf
    have hYX : ran y ⊆ c.X := fun _ h ↦ let ⟨_, h'⟩ := mem_ran.mp h
      (ZFSet.pair_mem_prod.mp (hyf.1 h')).2
    obtain ⟨z, hzX, hzNot, hzB⟩ := c.fresh (hf (Fin.last k)) (union_mem hAM hYM)
      (isCountableIn_union hAM hYM hAcnt hYcnt)
      (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hAX h) (fun h ↦ hYX h))
    let g : Fin (k + 1) → ZFSet.{u} := Fin.snoc (fun j : Fin k ↦ apply y (zfNat j.val)) z
    have hgf (j : Fin (k + 1)) : g j ∈ c.X := by
      refine Fin.lastCases ?_ ?_ j
      · simpa [g] using hzX
      · intro i; simpa [g] using apply_mem_codomain hyf (index_mem i)
    refine ⟨zfFinSeq (k + 1) g, tuple_func hgf, fun i hi j hj heq ↦ ?_, fun i hi hmem ↦ ?_, ?_⟩
    · obtain ⟨i, rfl⟩ := index_cases hi; obtain ⟨j, rfl⟩ := index_cases hj
      rw [tuple_apply, tuple_apply] at heq
      revert heq
      refine Fin.lastCases ?_ ?_ i
      · refine Fin.lastCases (fun _ ↦ rfl) (fun j' heq' ↦ ?_) j
        simp only [g, Fin.snoc_last, Fin.snoc_castSucc] at heq'
        exact (hzNot (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat j'.val, heq' ▸ graph hyf (index_mem j')⟩)))).elim
      · intro i'
        refine Fin.lastCases (fun heq' ↦ ?_) (fun j' heq' ↦ ?_) j
        · simp only [g, Fin.snoc_last, Fin.snoc_castSucc] at heq'
          exact (hzNot (ZFSet.mem_union.mpr (.inr
            (mem_ran.mpr ⟨zfNat i'.val, heq'.symm ▸ graph hyf (index_mem i')⟩)))).elim
        · simp only [g, Fin.snoc_castSucc] at heq'
          exact hyd (zfNat i'.val) (index_mem i') (zfNat j'.val) (index_mem j') heq'
    · obtain ⟨i, rfl⟩ := index_cases hi; rw [tuple_apply] at hmem
      revert hmem
      refine Fin.lastCases ?_ ?_ i
      · intro hmem; simp only [g, Fin.snoc_last] at hmem
        exact hzNot (ZFSet.mem_union.mpr (.inl hmem))
      · intro i' hmem; simp only [g, Fin.snoc_castSucc] at hmem
        exact hya (zfNat i'.val) (index_mem i') hmem
    · intro j; rw [tuple_apply]; refine Fin.lastCases ?_ ?_ j
      · simpa [g] using hzB
      · intro i; simpa [g] using hyb i

/-- The extension property at stage zero for `dropRightEmbed c n k`. -/
theorem extension {n k : ℕ} {x : ZFSet.{u}}
    (hxf : ZFSet.IsFunc (zfNat n) c.X x) (hxd : Distinct (zfNat n) x)
    (hxav : CaptureVertices.Avoids (zfNat n) x K)
    (b : (c.forest.power (n + k)).completion)
    (hcodeK : (c.forest.power (n + k)).openCode b.val ∈ K) :
    (∃ p ∈ tupleFilter c n x K,
        p ∈ (c.forest.power n).openCode
          (BooleanForcing.retract (dropRightEmbed c n k).values b.val)) ↔
    ∀ D ∈ V, D ⊆ c.X → IsCountableIn V D →
      ∃ y : ZFSet.{u}, ZFSet.IsFunc (zfNat k) c.X y ∧ Distinct (zfNat k) y ∧
        CaptureVertices.Avoids (zfNat k) y K ∧ CaptureVertices.Avoids (zfNat k) y (ran x) ∧
        CaptureVertices.Avoids (zfNat k) y D ∧
        ∃ r ∈ tupleFilter c (n + k) (concatTuple n k x y) K,
          r ∈ (c.forest.power (n + k)).openCode b.val := by
  let P := c.forest.power n; let Q := c.forest.power (n + k); let e := dropRightEmbed c n k
  have hGx := hM.vertex_generic n hxf hxd hxav
  have hK := hM.toCountableElemModel.toElemModel
  obtain ⟨hPK, hLK, -⟩ := hM.power_mem n
  have hπ (q) (hq : q ∈ Q.P) : takeLeft n q ∈ P.P :=
    c.forest.mem_power.mpr (takeLeft_isFunc (c.forest.mem_power.mp hq))
  have hres (p) (hp : p ∈ P.P) (q) (hq : q ∈ Q.P) : p ⊆ q ↔ takeLeft n q = p :=
    takeLeft_subset_iff hp hq
  have hh := hGx.hits_retract_of_restriction hK hPK hLK e (takeLeft n) hπ hres
    (fun _ h ↦ retract_principal_dropRight c n k h) hcodeK
  refine hh.trans ⟨?_, ?_⟩
  · rintro ⟨r, hrK, hrcode, hleft⟩ D hDM hDX hDcnt
    have hrQ : r ∈ Q.P := ForcingPoset.openCode_subset b.val hrcode
    have hrf := c.forest.mem_power.mp hrQ
    let S := (K ∩ c.X) ∪ ran x ∪ D
    have hKXM : K ∩ c.X ∈ V := inter_mem hM.internal c.mem_X
    have hKXcnt : IsCountableIn V (K ∩ c.X) :=
      isCountableIn_of_subset hKXM hM.internal (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hM.countable
    have hRxM : ran x ∈ V := ran_mem (func_mem (zfNat_mem_omega n) c.mem_X hxf)
    have hRxcnt : IsCountableIn V (ran x) :=
      countable_range (trans omega_mem (zfNat_mem_omega n)) (countable_index (zfNat_mem_omega n))
        (func_mem (zfNat_mem_omega n) c.mem_X hxf) hxf
    have hSM : S ∈ V := union_mem (union_mem hKXM hRxM) hDM
    have hScnt : IsCountableIn V S :=
      isCountableIn_union (union_mem hKXM hRxM) hDM
        (isCountableIn_union hKXM hRxM hKXcnt hRxcnt) hDcnt
    have hSX : S ⊆ c.X := fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (fun h' ↦ (ZFSet.mem_union.mp h').elim (fun h'' ↦ (ZFSet.mem_inter.mp h'').2)
        (fun h'' ↦ let ⟨_, h'''⟩ := mem_ran.mp h''; (ZFSet.pair_mem_prod.mp (hxf.1 h''')).2))
      (fun h' ↦ hDX h')
    obtain ⟨y, hyf, hyd, hya, hyb⟩ := exists_fresh_tuple (c := c) k hSM hScnt hSX
      (fun j ↦ apply r (zfNat (n + j.val)))
      (fun j ↦ apply_mem_codomain hrf (zfNat_mem_iff.mpr (by omega)))
    refine ⟨y, hyf, hyd,
      fun i hi hK ↦ hya i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_inter.mpr ⟨hK, apply_mem_codomain hyf hi⟩))))),
      fun i hi hR ↦ hya i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hR)))),
      fun i hi hD ↦ hya i hi (ZFSet.mem_union.mpr (.inr hD)),
      r, ⟨hrQ, hrK, on_concatTuple_iff.mpr ⟨hleft.2.2, hyb⟩⟩, hrcode⟩
  · intro h
    obtain ⟨y, -, -, -, -, -, r, hr, hrb⟩ := h ∅ (empty_mem V) (ZFSet.empty_subset _)
      isCountableIn_empty
    exact ⟨r, hr.2.1, hrb, hπ r hr.1,
      hK.restriction hPK hr.2.1 (hπ r hr.1) (fun p hp ↦ hres p hp r hr.1),
      (on_concatTuple_iff.mp hr.2.2).1⟩

end StageZeroModel

/-- Re-export of the Sacks/slalom property for `c.forest.power l`. -/
theorem stageZero_slalom (c : Construction V) (l : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (c.forest.power l) G) :
    PartitionForcing.Slalom V (genericExtension V (c.forest.power l).P G) :=
  c.slalom hG

end TopologyByExample.Forcing.GuidedIter
