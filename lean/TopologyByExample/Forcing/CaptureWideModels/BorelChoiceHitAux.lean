/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitSet

/-!
# Auxiliary countable hitting set `D` and base `powersetAlg` family `𝒞_D`

Completes `notes/forcing/eight-models/guides.md` lines 77–91:

1. `litPool`, `testPool`, `posTestPool`: internal countable sets encoding all
   literals from `𝒞 ∪ 𝒜`, all finite conjunctions `C_s`, and all finite
   Boolean combinations of signed positivity tests `± alg.pos (N + 1) C_s`
   conjoined with `∀ i < N, y ≠ x_i`.
2. `avoidOuterSet`, `avoidInnerSet`, `preservePosSet`: the clean Borel
   request sets on `powersetAlg V X D` with outer parameters `(a, y)`
   (arity `r + 1`) and fiber arity `1`.
3. `exists_hit_set_and_aux_base`: constructs `D ∈ V`, `D ⊆ X`,
   `IsCountableIn V D` (via `exists_hits_countable_set`) and the countable
   internal family `𝒞_D ∈ V` satisfying `BorelReqFIP (powersetAlg ...) (r + 1) 𝒞_D`
   and containing all avoidance and positivity-preservation requests.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V12 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_V {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V12 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-! ### 1. Clean semantic request sets for `powersetAlg V X D` -/

/-- Avoidance request on outer parameter `a_i` (`i : Fin r`):
`{ (a, y, d) | y ≠ a_i → d ≠ a_i }`. -/
def avoidOuterSet (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r : ℕ) (i : Fin r) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    apply t (zfNat r) ≠ apply t (zfNat i.val) → apply t (zfNat (r + 1)) ≠ apply t (zfNat i.val))
    (tuples V X (zfNat (r + 1 + 0 + 1)))

/-- `avoidOuterSet` is Borel in `borel V X (zfNat (r + 1 + 0 + 1))`. -/
theorem avoidOuterSet_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (r : ℕ) (i : Fin r) :
    avoidOuterSet V X r i ∈ borel V X (zfNat (r + 1 + 0 + 1)) := by
  have hc := borel_closed hx (zfNat_mem_V12 (r + 1 + 0 + 1))
  have h1 := borel_eq_coords hx hreals (m := r + 1 + 0 + 1)
    (index_mem (⟨r, by omega⟩ : Fin (r + 1 + 0 + 1)))
    (index_mem (⟨i.val, by omega⟩ : Fin (r + 1 + 0 + 1)))
  have h2 := borel_ne_coords hx hreals (m := r + 1 + 0 + 1)
    (index_mem (⟨r + 1, by omega⟩ : Fin (r + 1 + 0 + 1)))
    (index_mem (⟨i.val, by omega⟩ : Fin (r + 1 + 0 + 1)))
  have hEq : avoidOuterSet V X r i =
      ZFSet.sep (fun t ↦ apply t (zfNat r) = apply t (zfNat i.val))
        (tuples V X (zfNat (r + 1 + 0 + 1))) ∪
      ZFSet.sep (fun t ↦ apply t (zfNat (r + 1)) ≠ apply t (zfNat i.val))
        (tuples V X (zfNat (r + 1 + 0 + 1))) := by
    ext t; simp only [avoidOuterSet, ZFSet.mem_sep, ZFSet.mem_union]
    tauto
  rw [hEq]; exact borel_union' hx (zfNat_mem_V12 (r + 1 + 0 + 1)) h1 h2

/-- Avoidance request on an inner vertex `z_0`:
`{ (a, y, z_0, d) | y ≠ z_0 → d ≠ z_0 }`. -/
def avoidInnerSet (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (r : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    apply t (zfNat r) ≠ apply t (zfNat (r + 1)) → apply t (zfNat (r + 2)) ≠ apply t (zfNat (r + 1)))
    (tuples V X (zfNat (r + 1 + 1 + 1)))

/-- `avoidInnerSet` is Borel in `borel V X (zfNat (r + 1 + 1 + 1))`. -/
theorem avoidInnerSet_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (r : ℕ) :
    avoidInnerSet V X r ∈ borel V X (zfNat (r + 1 + 1 + 1)) := by
  have h1 := borel_eq_coords hx hreals (m := r + 1 + 1 + 1)
    (index_mem (⟨r, by omega⟩ : Fin (r + 1 + 1 + 1)))
    (index_mem (⟨r + 1, by omega⟩ : Fin (r + 1 + 1 + 1)))
  have h2 := borel_ne_coords hx hreals (m := r + 1 + 1 + 1)
    (index_mem (⟨r + 2, by omega⟩ : Fin (r + 1 + 1 + 1)))
    (index_mem (⟨r + 1, by omega⟩ : Fin (r + 1 + 1 + 1)))
  have hEq : avoidInnerSet V X r =
      ZFSet.sep (fun t ↦ apply t (zfNat r) = apply t (zfNat (r + 1)))
        (tuples V X (zfNat (r + 1 + 1 + 1))) ∪
      ZFSet.sep (fun t ↦ apply t (zfNat (r + 2)) ≠ apply t (zfNat (r + 1)))
        (tuples V X (zfNat (r + 1 + 1 + 1))) := by
    ext t; simp only [avoidInnerSet, ZFSet.mem_sep, ZFSet.mem_union]
    tauto
  rw [hEq]; exact borel_union' hx (zfNat_mem_V12 (r + 1 + 1 + 1)) h1 h2

/-- Evaluate a finite list of signed literals `(m, negFlag, R, σ)` at arity `N`. -/
def evalLits (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext N : ℕ)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N))) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ e ∈ lits,
    if e.2.1 then
      t ∈ neg (tuples V X (zfNat (N + ext)))
        (liftLiteral V X (r + e.1) N ext e.2.2.2 e.2.2.1)
    else
      t ∈ liftLiteral V X (r + e.1) N ext e.2.2.2 e.2.2.1)
    (tuples V X (zfNat (N + ext)))

/-- `evalLits` is Borel in `borel V X (zfNat (N + ext))`. -/
theorem evalLits_borel (hx : X ∈ V) (r ext N : ℕ)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N)))
    (hl : ∀ e ∈ lits, e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext))) :
    evalLits V X r ext N lits ∈ borel V X (zfNat (N + ext)) := by
  induction lits with
  | nil =>
    convert tuples_mem_borel' hx (N + ext) using 1; ext t; simp [evalLits]
  | cons hd rest ih =>
    have hhd := liftLiteral_borel hx (r + hd.1) N ext hd.2.2.2
      (hl hd List.mem_cons_self)
    have h1 : (if hd.2.1 then neg (tuples V X (zfNat (N + ext)))
        (liftLiteral V X (r + hd.1) N ext hd.2.2.2 hd.2.2.1)
      else liftLiteral V X (r + hd.1) N ext hd.2.2.2 hd.2.2.1) ∈
      borel V X (zfNat (N + ext)) := by
      split_ifs
      · exact (borel_closed hx (zfNat_mem_V12 (N + ext))).compl _ hhd
      · exact hhd
    have hEq : evalLits V X r ext N (hd :: rest) =
        (if hd.2.1 then neg (tuples V X (zfNat (N + ext)))
          (liftLiteral V X (r + hd.1) N ext hd.2.2.2 hd.2.2.1)
        else liftLiteral V X (r + hd.1) N ext hd.2.2.2 hd.2.2.1) ∩
        evalLits V X r ext N rest := by
      ext t; simp only [evalLits, ZFSet.mem_sep, ZFSet.mem_inter, List.mem_cons, forall_eq_or_imp]
      constructor
      · rintro ⟨ht, hh, hr⟩; refine ⟨?_, ht, hr⟩; by_cases h : hd.2.1 <;> simpa [h] using hh
      · rintro ⟨hh, ht, hr⟩; refine ⟨ht, ?_, hr⟩; by_cases h : hd.2.1 <;> simpa [h] using hh
    rw [hEq]
    exact borel_inter hx (zfNat_mem_V12 (N + ext)) h1
      (ih fun e he ↦ hl e (List.mem_cons_of_mem _ he))

/-- The coordinate map `(a, y, z, d) ↦ (a, d, z)` replacing index `r` (`y`) with
index `r + 1 + k` (`d`). -/
def replaceYWithD (r k : ℕ) : Fin (r + 1 + k) → Fin (r + 1 + k + 1) :=
  fun i ↦
    if h : i.val = r then ⟨r + 1 + k, by omega⟩
    else ⟨i.val, by omega⟩

/-- The coordinate map `(a, y, z, d) ↦ (a, y, z)` dropping the last coordinate `d`. -/
def dropLastD (r k : ℕ) : Fin (r + 1 + k) → Fin (r + 1 + k + 1) :=
  fun i ↦ ⟨i.val, by omega⟩

/-- The positivity-preservation request on `(a, y, z, d)` for a finite list
of signed literals `lits` at arity `r + 1 + k`. -/
def preservePosSet {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r k : ℕ)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k)))) : ZFSet.{u} :=
  let C := evalLits V X r ext (r + 1 + k) lits
  ZFSet.sep (fun t ↦
    ((∀ i : Fin r, apply t (zfNat r) ≠ apply t (zfNat i.val)) ∧
     (∀ j : Fin k, apply t (zfNat r) ≠ apply t (zfNat (r + 1 + j.val)))) →
    (alg.pos (r + 1 + k) C (reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t) ↔
     alg.pos (r + 1 + k) C (reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t)))
    (tuples V X (zfNat (r + 1 + k + 1)))

/-- `preservePosSet` is Borel in `borel V X (zfNat (r + 1 + k + 1))`. -/
theorem preservePosSet_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r k : ℕ)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k))))
    (hl : ∀ e ∈ lits, e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext))) :
    preservePosSet alg r k lits ∈ borel V X (zfNat (r + 1 + k + 1)) := by
  have hc := borel_closed hx (zfNat_mem_V12 (r + 1 + k + 1))
  have hC := evalLits_borel hx r ext (r + 1 + k) lits hl
  have hP := alg.pos_borel (r + 1 + k) _ hC
  have hP1 := borel_reindex hx (dropLastD r k) hP
  have hP2 := borel_reindex hx (replaceYWithD r k) hP
  have hiff_b :
      ZFSet.sep (fun t ↦
        alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
          (reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t) ↔
        alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
          (reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t))
        (tuples V X (zfNat (r + 1 + k + 1))) ∈ borel V X (zfNat (r + 1 + k + 1)) := by
    have hEq :
        ZFSet.sep (fun t ↦
          alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
            (reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t) ↔
          alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
            (reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t))
          (tuples V X (zfNat (r + 1 + k + 1))) =
        (ZFSet.sep (fun t ↦ reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t ∈
            ZFSet.sep (alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits))
              (tuples V X (zfNat (r + 1 + k))))
            (tuples V X (zfNat (r + 1 + k + 1))) ∩
          ZFSet.sep (fun t ↦ reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t ∈
            ZFSet.sep (alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits))
              (tuples V X (zfNat (r + 1 + k))))
            (tuples V X (zfNat (r + 1 + k + 1)))) ∪
        (neg (tuples V X (zfNat (r + 1 + k + 1)))
          (ZFSet.sep (fun t ↦ reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t ∈
            ZFSet.sep (alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits))
              (tuples V X (zfNat (r + 1 + k))))
            (tuples V X (zfNat (r + 1 + k + 1)))) ∩
          neg (tuples V X (zfNat (r + 1 + k + 1)))
            (ZFSet.sep (fun t ↦ reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t ∈
              ZFSet.sep (alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits))
                (tuples V X (zfNat (r + 1 + k))))
              (tuples V X (zfNat (r + 1 + k + 1))))) := by
      ext t
      simp only [ZFSet.mem_sep, ZFSet.mem_union, ZFSet.mem_inter, mem_neg]
      by_cases ht : t ∈ tuples V X (zfNat (r + 1 + k + 1))
      · have h1t := reindexTuple_mem_tuples hx (dropLastD r k) ht
        have h2t := reindexTuple_mem_tuples hx (replaceYWithD r k) ht
        simp only [ht, h1t, h2t, true_and]
        tauto
      · simp [ht]
    rw [hEq]
    exact borel_union' hx (zfNat_mem_V12 (r + 1 + k + 1))
      (borel_inter hx (zfNat_mem_V12 (r + 1 + k + 1)) hP1 hP2)
      (borel_inter hx (zfNat_mem_V12 (r + 1 + k + 1)) (hc.compl _ hP1) (hc.compl _ hP2))
  have hpre_eq : ∀ s : Finset (Fin r),
      ZFSet.sep (fun t ↦ ∃ i ∈ s, apply t (zfNat r) = apply t (zfNat i.val))
        (tuples V X (zfNat (r + 1 + k + 1))) ∈ borel V X (zfNat (r + 1 + k + 1)) := by
    intro s; induction s using Finset.cons_induction with
    | empty =>
      convert (borel_closed hx (zfNat_mem_V12 (r + 1 + k + 1))).empty using 1; ext t; simp
    | cons i s hi ih =>
      have hEq : ZFSet.sep (fun t ↦ ∃ a ∈ Finset.cons i s hi,
            apply t (zfNat r) = apply t (zfNat a.val)) (tuples V X (zfNat (r + 1 + k + 1))) =
          ZFSet.sep (fun t ↦ apply t (zfNat r) = apply t (zfNat i.val))
            (tuples V X (zfNat (r + 1 + k + 1))) ∪
          ZFSet.sep (fun t ↦ ∃ a ∈ s, apply t (zfNat r) = apply t (zfNat a.val))
            (tuples V X (zfNat (r + 1 + k + 1))) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, Finset.mem_cons, exists_eq_or_imp]; tauto
      rw [hEq]
      exact borel_union' hx (zfNat_mem_V12 (r + 1 + k + 1))
        (borel_eq_coords hx hreals (index_mem (⟨r, by omega⟩ : Fin (r + 1 + k + 1)))
          (index_mem (⟨i.val, by omega⟩ : Fin (r + 1 + k + 1)))) ih
  have hpre_in : ∀ s : Finset (Fin k),
      ZFSet.sep (fun t ↦ ∃ j ∈ s, apply t (zfNat r) = apply t (zfNat (r + 1 + j.val)))
        (tuples V X (zfNat (r + 1 + k + 1))) ∈ borel V X (zfNat (r + 1 + k + 1)) := by
    intro s; induction s using Finset.cons_induction with
    | empty =>
      convert (borel_closed hx (zfNat_mem_V12 (r + 1 + k + 1))).empty using 1; ext t; simp
    | cons j s hj ih =>
      have hEq : ZFSet.sep (fun t ↦ ∃ a ∈ Finset.cons j s hj,
            apply t (zfNat r) = apply t (zfNat (r + 1 + a.val)))
            (tuples V X (zfNat (r + 1 + k + 1))) =
          ZFSet.sep (fun t ↦ apply t (zfNat r) = apply t (zfNat (r + 1 + j.val)))
            (tuples V X (zfNat (r + 1 + k + 1))) ∪
          ZFSet.sep (fun t ↦ ∃ a ∈ s, apply t (zfNat r) = apply t (zfNat (r + 1 + a.val)))
            (tuples V X (zfNat (r + 1 + k + 1))) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, Finset.mem_cons, exists_eq_or_imp]; tauto
      rw [hEq]
      exact borel_union' hx (zfNat_mem_V12 (r + 1 + k + 1))
        (borel_eq_coords hx hreals (index_mem (⟨r, by omega⟩ : Fin (r + 1 + k + 1)))
          (index_mem (⟨r + 1 + j.val, by omega⟩ : Fin (r + 1 + k + 1)))) ih
  have hEq : preservePosSet alg r k lits =
      ZFSet.sep (fun t ↦ ∃ i ∈ (Finset.univ : Finset (Fin r)),
          apply t (zfNat r) = apply t (zfNat i.val)) (tuples V X (zfNat (r + 1 + k + 1))) ∪
      (ZFSet.sep (fun t ↦ ∃ j ∈ (Finset.univ : Finset (Fin k)),
          apply t (zfNat r) = apply t (zfNat (r + 1 + j.val)))
          (tuples V X (zfNat (r + 1 + k + 1))) ∪
       ZFSet.sep (fun t ↦
          alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
            (reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t) ↔
          alg.pos (r + 1 + k) (evalLits V X r ext (r + 1 + k) lits)
            (reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t))
          (tuples V X (zfNat (r + 1 + k + 1)))) := by
    ext t; simp only [preservePosSet, ZFSet.mem_sep, ZFSet.mem_union, Finset.mem_univ, true_and]
    by_cases ht : t ∈ tuples V X (zfNat (r + 1 + k + 1))
    · simp only [ht, true_and]
      constructor
      · intro h
        by_cases h1 : ∀ i : Fin r, apply t (zfNat r) ≠ apply t (zfNat i.val)
        · by_cases h2 : ∀ j : Fin k, apply t (zfNat r) ≠ apply t (zfNat (r + 1 + j.val))
          · exact .inr (.inr (h ⟨h1, h2⟩))
          · push Not at h2; exact .inr (.inl h2)
        · push Not at h1; exact .inl h1
      · rintro (⟨i, hi⟩ | ⟨j, hj⟩ | hiff) ⟨h1, h2⟩
        · exact (h1 i hi).elim
        · exact (h2 j hj).elim
        · exact hiff
    · simp [ht]
  rw [hEq]
  exact borel_union' hx (zfNat_mem_V12 (r + 1 + k + 1)) (hpre_eq Finset.univ)
    (borel_union' hx (zfNat_mem_V12 (r + 1 + k + 1)) (hpre_in Finset.univ) hiff_b)

end TopologyByExample.Forcing.CaptureWideModels
