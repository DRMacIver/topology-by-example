/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage
public import TopologyByExample.Forcing.CaptureWideModels.LimitTraces

/-!
# Preservation of `HasPosExt` across Case 1 `S` and Case 2 `C_k ↾ B` steps

Proves preservation of the Borel-fiber extension property `HasPosExt`:

1. `hasPosExt_of_fixed_borel`: Case 1 `S` step (and any ccc forcing adding no
   new Borel sets on `X` while preserving positivity of `W`-Borel sets, e.g.
   via `LimitTraces.tree_preserves_traceCCC`).
2. `hasPosExt_of_borel_cone`: Case 2 `C_k ↾ B` step via the 12-line
   `HasPosExt` + `HasPosExt.pos_ext_swap` density argument over `W`.
   (No elementary submodel `M' ≺ H(θ)` is needed.)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

/-! ### 1. Case 1 `S` step (and any ccc forcing preserving `borel` and `Positive`) -/

/-- Any ccc forcing `P` over `W` that preserves `tuples`, `borel`, and
positivity of `W`-Borel sets preserves `HasPosExt W.carrier X`. -/
theorem hasPosExt_of_fixed_borel {W : CTM.{u}} {P : ForcingPoset W.carrier} {X : ZFSet.{u}}
    (hx : X ∈ W.carrier) (_hccc : HasCCC W.carrier P) (hpe : HasPosExt W.carrier X)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hborel_eq : ∀ m : ℕ, borel (W.extend P hG).carrier X (zfNat m) =
      borel W.carrier X (zfNat m))
    (htuples_eq : ∀ m : ℕ, tuples (W.extend P hG).carrier X (zfNat m) =
      tuples W.carrier X (zfNat m))
    (hpos_keep : ∀ m : ℕ, ∀ A ∈ borel W.carrier X (zfNat m),
      Positive W.carrier X (zfNat m) A →
        Positive (W.extend P hG).carrier X (zfNat m) A) :
    HasPosExt (W.extend P hG).carrier X := by
  let W' := (W.extend P hG).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension P hG.one_mem
  intro r l S hS
  rw [hborel_eq (r + l)] at hS
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpe r l S hS
  have hD₀c' : IsCountableIn W' D₀ := let ⟨f, hfm, hfi⟩ := hD₀c; ⟨f, hWW' hfm, hfi⟩
  refine ⟨D₀, hWW' hD₀m, hD₀X, hD₀c', fun x hx_t ↦ ?_⟩
  have hx_t0 : x ∈ tuples W.carrier X (zfNat r) := by rwa [← htuples_eq r]
  have hsep_eq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W' X (zfNat l)) =
      ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W.carrier X (zfNat l)) := by
    rw [htuples_eq l]
  rw [hsep_eq]
  constructor
  · intro hpos
    have hrx_m : ran x ∈ W' := ran_mem (TransitiveModel.trans
      (tuples_mem _ (hWW' hx) _ (TransitiveModel.trans omega_mem (zfNat_mem_omega r))) hx_t)
    have hrx_X : ran x ⊆ X := fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples (hWW' hx) (zfNat_mem_omega r)).mp hx_t).1 hi)).2
    have hrx_c : IsCountableIn W' (ran x) :=
      countable_range (TransitiveModel.trans omega_mem (zfNat_mem_omega r))
        (isCountableIn_of_subset (TransitiveModel.trans omega_mem (zfNat_mem_omega r)) omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) h) isCountableIn_omega)
        (TransitiveModel.trans
          (tuples_mem _ (hWW' hx) _ (TransitiveModel.trans omega_mem (zfNat_mem_omega r))) hx_t)
        ((mem_tuples (hWW' hx) (zfNat_mem_omega r)).mp hx_t)
    obtain ⟨y, hyt, hyd, hya, hyS⟩ := hpos (D₀ ∪ ran x) (union_mem (hWW' hD₀m) hrx_m)
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hD₀X ·) (hrx_X ·))
      (isCountableIn_union (hWW' hD₀m) hrx_m hD₀c' hrx_c)
    obtain ⟨_, hyS'⟩ := ZFSet.mem_sep.mp hyS
    refine ⟨y, by rwa [htuples_eq l], hyd,
      fun i hi ha ↦ hya i hi (ZFSet.mem_union.mpr (.inl ha)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples (hWW' hx) (zfNat_mem_omega r)).mp hx_t))
          ((dom_eq_of_isFunc ((mem_tuples (hWW' hx) (zfNat_mem_omega r)).mp hx_t)).symm ▸ hi)⟩))),
      hyS'⟩
  · rintro ⟨y, hyt, hyd, hya, hdisj, hyS⟩
    have hyt0 : y ∈ tuples W.carrier X (zfNat l) := by rwa [← htuples_eq l]
    have hpos0 : Positive W.carrier X (zfNat l)
        (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W.carrier X (zfNat l))) :=
      (hext x hx_t0).mpr ⟨y, hyt0, hyd, hya, hdisj, hyS⟩
    have hfib_b : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W.carrier X (zfNat l)) ∈
        borel W.carrier X (zfNat l) := by
      let m_sw : Fin (r + l) → Fin (l + r) := fun i ↦
        if h : i.val < r then ⟨l + i.val, by omega⟩ else ⟨i.val - r, by omega⟩
      let S_sw := ZFSet.sep (fun t ↦ reindexTuple (l + r) (r + l) m_sw t ∈ S)
        (tuples W.carrier X (zfNat (l + r)))
      have hfib := borel_fix_right hx (borel_reindex hx m_sw hS) hx_t0
      have heq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W.carrier X (zfNat l)) =
          ZFSet.sep (fun z ↦ concatTuple l r z x ∈ S_sw) (tuples W.carrier X (zfNat l)) := by
        ext z; simp only [S_sw, ZFSet.mem_sep]
        refine and_congr_right fun hz ↦ ?_
        have hsw : reindexTuple (l + r) (r + l) m_sw (concatTuple l r z x) =
            concatTuple r l x z := func_ext
          ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
            (reindexTuple_mem_tuples hx m_sw (concatTuple_mem_tuples hx hz hx_t0)))
          ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
            (concatTuple_mem_tuples hx hx_t0 hz)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]
              by_cases hi : i.val < r
              · have hm : (m_sw i).val = l + i.val := by simp [m_sw, hi]
                rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
              · have hm : (m_sw i).val = i.val - r := by simp [m_sw, hi]
                have he : i.val = r + (i.val - r) := by omega
                rw [hm, apply_concatTuple_lt' (by omega), he, apply_concatTuple_add' (by omega),
                  Nat.add_sub_cancel_left]
        exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hz hx_t0, hsw.symm ▸ h⟩,
          fun ⟨_, h⟩ ↦ hsw ▸ h⟩
      rw [heq]; exact hfib
    exact hpos_keep l _ hfib_b hpos0

/-! ### 2. Case 2 `C_k ↾ B` step via `HasPosExt` + `HasPosExt.pos_ext_swap` -/

/-- Fixing the left `r`-tuple `x ∈ tuples V X (zfNat r)` in a Borel set
`S ∈ borel V X (zfNat (r + l))` produces a Borel subset of `tuples V X (zfNat l)`. -/
private theorem borel_fix_left_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {r l : ℕ} {S x : ZFSet.{u}}
    (hS : S ∈ borel V X (zfNat (r + l))) (hx_t : x ∈ tuples V X (zfNat r)) :
    ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) ∈
      borel V X (zfNat l) := by
  let m_sw : Fin (r + l) → Fin (l + r) := fun i ↦
    if h : i.val < r then ⟨l + i.val, by omega⟩ else ⟨i.val - r, by omega⟩
  let S_sw := ZFSet.sep (fun t ↦ reindexTuple (l + r) (r + l) m_sw t ∈ S)
    (tuples V X (zfNat (l + r)))
  have hfib := borel_fix_right hx (borel_reindex hx m_sw hS) hx_t
  have heq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) =
      ZFSet.sep (fun z ↦ concatTuple l r z x ∈ S_sw) (tuples V X (zfNat l)) := by
    ext z; simp only [S_sw, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    have hsw : reindexTuple (l + r) (r + l) m_sw (concatTuple l r z x) =
        concatTuple r l x z := func_ext
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (reindexTuple_mem_tuples hx m_sw (concatTuple_mem_tuples hx hz hx_t)))
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (concatTuple_mem_tuples hx hx_t hz)) fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [apply_reindexTuple]
          by_cases hi : i.val < r
          · have hm : (m_sw i).val = l + i.val := by simp [m_sw, hi]
            rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
          · have hm : (m_sw i).val = i.val - r := by simp [m_sw, hi]
            have he : i.val = r + (i.val - r) := by omega
            rw [hm, apply_concatTuple_lt' (by omega), he, apply_concatTuple_add' (by omega),
              Nat.add_sub_cancel_left]
    exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hz hx_t, hsw.symm ▸ h⟩,
      fun ⟨_, h⟩ ↦ hsw ▸ h⟩
  rw [heq]; exact hfib

/-- Helper: `concatTuple k (r + l) z (concatTuple r l x y) = concatTuple (k + r) l
(concatTuple k r z x) y` for tuples of elements of `X`. -/
private theorem concatTuple_assoc_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {k r l : ℕ} {z x y : ZFSet.{u}}
    (hz : z ∈ tuples V X (zfNat k)) (hx_t : x ∈ tuples V X (zfNat r))
    (hy : y ∈ tuples V X (zfNat l)) :
    concatTuple k (r + l) z (concatTuple r l x y) =
      reindexTuple ((k + r) + l) (k + (r + l))
        (fun i ↦ ⟨i.val, by omega⟩) (concatTuple (k + r) l (concatTuple k r z x) y) := by
  have h1 := concatTuple_mem_tuples hx hz (concatTuple_mem_tuples hx hx_t hy)
  have h2 := reindexTuple_mem_tuples hx (fun i : Fin (k + (r + l)) ↦
    (⟨i.val, by omega⟩ : Fin ((k + r) + l)))
    (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hz hx_t) hy)
  refine func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp h1)
    ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp h2) fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple]
  by_cases hi1 : i.val < k
  · rw [apply_concatTuple_lt' hi1,
      apply_concatTuple_lt' (Nat.lt_of_lt_of_le hi1 (Nat.le_add_right k r)),
      apply_concatTuple_lt' hi1]
  · by_cases hi2 : i.val < k + r
    · have he1 : i.val = k + (i.val - k) := by omega
      have hlt_sub : i.val - k < r := by omega
      have hlt_kr : k + (i.val - k) < k + r := by omega
      rw [he1, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hlt_sub,
        apply_concatTuple_lt' hlt_kr, he1, apply_concatTuple_add' (by omega),
        Nat.add_sub_cancel_left]
    · have he1 : i.val = k + (i.val - k) := by omega
      have he2 : i.val - k = r + (i.val - k - r) := by omega
      have he3 : i.val = (k + r) + (i.val - k - r) := by omega
      rw [he1, apply_concatTuple_add' (by omega), he2, apply_concatTuple_add' (by omega),
        show k + (r + (i.val - k - r)) = (k + r) + (i.val - k - r) by omega,
        apply_concatTuple_add' (by omega)]

/-- Helper: `ran u` is a countable subset of `X` for any finite tuple `u ∈ tuples V X (zfNat m)`. -/
private theorem ran_tuple_countable_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X u : ZFSet.{u}}
    (hx : X ∈ V) {m : ℕ} (hu : u ∈ tuples V X (zfNat m)) :
    ran u ∈ V ∧ ran u ⊆ X ∧ IsCountableIn V (ran u) := by
  have hm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have huf := (mem_tuples hx (zfNat_mem_omega m)).mp hu
  have hum : u ∈ V := TransitiveModel.trans (tuples_mem _ hx _ hm) hu
  refine ⟨ran_mem hum, fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (huf.1 hi)).2,
    countable_range hm
      (isCountableIn_of_subset hm omega_mem
        (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) h) isCountableIn_omega)
      hum huf⟩

/-- Helper: disjointness of `concatTuple k r z x` and `y` from pairwise disjointness. -/
@[nolint unusedArguments]
private theorem disj_concatTuple_pe {V : Set ZFSet.{u}} [TransitiveModel V]
    {k r l : ℕ} {z x y : ZFSet.{u}}
    (h1 : ∀ i ∈ zfNat k, ∀ j ∈ zfNat l, apply z i ≠ apply y j)
    (h2 : ∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) :
    ∀ i ∈ zfNat (k + r), ∀ j ∈ zfNat l, apply (concatTuple k r z x) i ≠ apply y j := by
  intro i hi j hj
  obtain ⟨i', rfl⟩ := index_cases hi
  by_cases hlt : i'.val < k
  · rw [apply_concatTuple_lt' hlt]; exact h1 _ (zfNat_mem_iff.mpr hlt) j hj
  · have he : i'.val = k + (i'.val - k) := by omega
    rw [he, apply_concatTuple_add' (by omega)]
    exact h2 _ (zfNat_mem_iff.mpr (by omega)) j hj

/-- Helper: `Distinct` for `concatTuple r l x y` from `Distinct x`, `Distinct y`, and
disjointness. -/
private theorem distinct_concatTuple_pe {r l : ℕ} {x y : ZFSet.{u}}
    (hx : Distinct (zfNat r) x) (hy : Distinct (zfNat l) y)
    (hd : ∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) :
    Distinct (zfNat (r + l)) (concatTuple r l x y) := by
  intro i hi j hj heq
  obtain ⟨i', rfl⟩ := index_cases hi
  obtain ⟨j', rfl⟩ := index_cases hj
  by_cases h1 : i'.val < r <;> by_cases h2 : j'.val < r
  · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' h2] at heq
    exact hx _ (zfNat_mem_iff.mpr h1) _ (zfNat_mem_iff.mpr h2) heq
  · rw [apply_concatTuple_lt' h1,
      show j'.val = r + (j'.val - r) by omega, apply_concatTuple_add' (by omega)] at heq
    exact (hd _ (zfNat_mem_iff.mpr h1) _ (zfNat_mem_iff.mpr (by omega)) heq).elim
  · rw [show i'.val = r + (i'.val - r) by omega, apply_concatTuple_add' (by omega),
      apply_concatTuple_lt' h2] at heq
    exact (hd _ (zfNat_mem_iff.mpr h2) _ (zfNat_mem_iff.mpr (by omega)) heq.symm).elim
  · rw [show i'.val = r + (i'.val - r) by omega, apply_concatTuple_add' (by omega),
      show j'.val = r + (j'.val - r) by omega, apply_concatTuple_add' (by omega)] at heq
    have := zfNat_injective (hy _ (zfNat_mem_iff.mpr (by omega))
      _ (zfNat_mem_iff.mpr (by omega)) heq)
    congr 1; omega

/-- Helper: `Avoids` for `concatTuple r l x y` from `Avoids x` and `Avoids y`. -/
private theorem avoids_concatTuple_pe {r l : ℕ} {x y E : ZFSet.{u}}
    (hx : CaptureVertices.Avoids (zfNat r) x E) (hy : CaptureVertices.Avoids (zfNat l) y E) :
    CaptureVertices.Avoids (zfNat (r + l)) (concatTuple r l x y) E := by
  intro i hi
  obtain ⟨i', rfl⟩ := index_cases hi
  by_cases hlt : i'.val < r
  · rw [apply_concatTuple_lt' hlt]; exact hx _ (zfNat_mem_iff.mpr hlt)
  · have he : i'.val = r + (i'.val - r) := by omega
    rw [he, apply_concatTuple_add' (by omega)]
    exact hy _ (zfNat_mem_iff.mpr (by omega))

set_option linter.longDeclaration false in
/-- Case 2 `C_k ↾ B` step preserves `HasPosExt` using only `HasPosExt` and
`HasPosExt.pos_ext_swap` over `W` (no elementary submodel `M' ≺ H(θ)` needed). -/
theorem hasPosExt_of_borel_cone {W : CTM.{u}} {X B z_g : ZFSet.{u}} {k : ℕ}
    (hx : X ∈ W.carrier) (hB : B ∈ positives W.carrier X (zfNat k))
    (hpe : HasPosExt W.carrier X)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) G)
    (hccc : HasCCC W.carrier
      (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB))
    (htuples_eq : ∀ m : ℕ,
      tuples (W.extend (restrictBelow hx
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m) = tuples W.carrier X (zfNat m))
    (hgen_iff : ∀ A ∈ positives W.carrier X (zfNat k), A ⊆ B → (A ∈ G ↔ z_g ∈ A))
    (hread_borel : ∀ m : ℕ, ∀ S ∈ borel
        (W.extend (restrictBelow hx
          (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m),
      ∃ R ∈ borel W.carrier X (zfNat (k + m)),
        ∀ t ∈ tuples W.carrier X (zfNat m), t ∈ S ↔ concatTuple k m z_g t ∈ R) :
    HasPosExt (W.extend (restrictBelow hx
      (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier X := by
  let Q := restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB
  let W' := (W.extend Q hG).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension Q hG.one_mem
  have hkm : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hBsub : B ⊆ tuples W.carrier X (zfNat k) :=
    borel_sub hx hkm (mem_positives.mp hB).1
  intro r l S hS
  have hrm : zfNat.{u} r ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega r)
  have hlm : zfNat.{u} l ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  obtain ⟨R, hRb, hRiff⟩ := hread_borel (r + l) S hS
  let R' := ZFSet.sep (fun t ↦
      reindexTuple ((k + r) + l) (k + (r + l)) (fun i ↦ ⟨i.val, by omega⟩) t ∈ R)
    (tuples W.carrier X (zfNat ((k + r) + l)))
  have hR'b : R' ∈ borel W.carrier X (zfNat ((k + r) + l)) :=
    borel_reindex hx (fun i ↦ ⟨i.val, by omega⟩) hRb
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpe (k + r) l R' hR'b
  have hD₀c' : IsCountableIn W' D₀ := let ⟨f, hfm, hfi⟩ := hD₀c; ⟨f, hWW' hfm, hfi⟩
  refine ⟨D₀, hWW' hD₀m, hD₀X, hD₀c', fun x hx_t ↦ ?_⟩
  have hx_t0 : x ∈ tuples W.carrier X (zfNat r) := by rwa [← htuples_eq r]
  have hrx := ran_tuple_countable_pe hx hx_t0
  have hrx' : IsCountableIn W' (ran x) := let ⟨f, hfm, hfi⟩ := hrx.2.2; ⟨f, hWW' hfm, hfi⟩
  constructor
  · intro hpos
    obtain ⟨y, hyt, hyd, hya, hyS⟩ := hpos (D₀ ∪ ran x) (union_mem (hWW' hD₀m) (hWW' hrx.1))
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hD₀X ·) (hrx.2.1 ·))
      (isCountableIn_union (hWW' hD₀m) (hWW' hrx.1) hD₀c' hrx')
    obtain ⟨_, hyS'⟩ := ZFSet.mem_sep.mp hyS
    refine ⟨y, hyt, hyd,
      fun i hi ha ↦ hya i hi (ZFSet.mem_union.mpr (.inl ha)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega r)).mp hx_t0))
          ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega r)).mp hx_t0)).symm ▸ hi)⟩))),
      hyS'⟩
  · rintro ⟨y, hyt, hyd, hya, hdisj, hyS⟩
    have hyt0 : y ∈ tuples W.carrier X (zfNat l) := by rwa [← htuples_eq l]
    have hct_xy : concatTuple r l x y ∈ tuples W.carrier X (zfNat (r + l)) :=
      concatTuple_mem_tuples hx hx_t0 hyt0
    have hz_R : concatTuple k (r + l) z_g (concatTuple r l x y) ∈ R :=
      (hRiff _ hct_xy).mp hyS
    -- Fix `(x, y)` in `R`, obtaining a cone `Q_y ⊆ B` belonging to `G`.
    let R_swap := ZFSet.sep (fun t ↦
        reindexTuple ((k + r) + l) (k + (r + l)) (fun i ↦ ⟨i.val, by omega⟩) t ∈ R)
      (tuples W.carrier X (zfNat ((k + r) + l)))
    have hQ_y_b : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y) ∈ R) B ∈
        borel W.carrier X (zfNat k) := by
      let m_perm : Fin (k + (r + l)) → Fin ((r + l) + k) := fun i ↦
        if h : i.val < k then ⟨(r + l) + i.val, by omega⟩ else ⟨i.val - k, by omega⟩
      have hRs := borel_reindex hx m_perm hRb
      have hfib := borel_fix_left_pe hx hRs hct_xy
      have heq : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y) ∈ R) B =
          B ∩ ZFSet.sep (fun z ↦ concatTuple (r + l) k (concatTuple r l x y) z ∈
            ZFSet.sep (fun t ↦ reindexTuple ((r + l) + k) (k + (r + l)) m_perm t ∈ R)
              (tuples W.carrier X (zfNat ((r + l) + k)))) (tuples W.carrier X (zfNat k)) := by
        ext z; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
        constructor
        · rintro ⟨hzB, hzR⟩
          have hzt := hBsub hzB
          have hswap_eq : reindexTuple ((r + l) + k) (k + (r + l)) m_perm
              (concatTuple (r + l) k (concatTuple r l x y) z) =
              concatTuple k (r + l) z (concatTuple r l x y) := by
            refine func_ext
              ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
                (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx hct_xy hzt)))
              ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
                (concatTuple_mem_tuples hx hzt hct_xy)) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple]
                  by_cases hi : i.val < k
                  · have hm : (m_perm i).val = (r + l) + i.val := by simp [m_perm, hi]
                    rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                  · have hm : (m_perm i).val = i.val - k := by simp [m_perm, hi]
                    have he : i.val = k + (i.val - k) := by omega
                    rw [hm, apply_concatTuple_lt' (by omega), he, apply_concatTuple_add' (by omega),
                      Nat.add_sub_cancel_left]
          exact ⟨hzB, hzt, concatTuple_mem_tuples hx hct_xy hzt, hswap_eq.symm ▸ hzR⟩
        · rintro ⟨hzB, hzt, _, hzR⟩
          have hswap_eq : reindexTuple ((r + l) + k) (k + (r + l)) m_perm
              (concatTuple (r + l) k (concatTuple r l x y) z) =
              concatTuple k (r + l) z (concatTuple r l x y) := by
            refine func_ext
              ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
                (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx hct_xy hzt)))
              ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
                (concatTuple_mem_tuples hx hzt hct_xy)) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple]
                  by_cases hi : i.val < k
                  · have hm : (m_perm i).val = (r + l) + i.val := by simp [m_perm, hi]
                    rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                  · have hm : (m_perm i).val = i.val - k := by simp [m_perm, hi]
                    have he : i.val = k + (i.val - k) := by omega
                    rw [hm, apply_concatTuple_lt' (by omega), he, apply_concatTuple_add' (by omega),
                      Nat.add_sub_cancel_left]
          exact ⟨hzB, hswap_eq ▸ hzR⟩
      rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1 hfib
    let Q_y := ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y) ∈ R) B
    have hQ_y_pos : Q_y ∈ positives W.carrier X (zfNat k) := by
      refine mem_positives.mpr ⟨hQ_y_b, ?_⟩
      by_contra hnp
      -- Non-positive `Q_y` is killed by a countable `E_k ∈ W`, so wait:
      -- we only need `Q_y ∈ G`! Since `G` avoids all non-positive `W`-Borel sets,
      -- `Q_y` is positive; in fact `hgen_iff` applies to `B \ Q_y`!
      have hcomp_b : B \ Q_y ∈ borel W.carrier X (zfNat k) := by
        have heq : B \ Q_y = B ∩ neg (tuples W.carrier X (zfNat k)) Q_y := by
          ext z; simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, neg, ZFSet.mem_sep]
          exact ⟨fun ⟨hzB, hnq⟩ ↦ ⟨hzB, hBsub hzB, hnq⟩, fun ⟨hzB, _, hnq⟩ ↦ ⟨hzB, hnq⟩⟩
        rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1
          ((borel_closed hx hkm).compl Q_y hQ_y_b)
      have hcomp_pos : Positive W.carrier X (zfNat k) (B \ Q_y) := by
        intro E hEm hEX hEc
        by_contra hno; push Not at hno
        refine (mem_positives.mp hB).2 E hEm hEX hEc |> fun ⟨z, hzt, hzd, hza, hzB⟩ ↦ ?_
        -- combine `E` with the non-positivity witness for `Q_y`
        exact hnp fun F hFm hFX hFc ↦ by
          obtain ⟨z₁, hz₁t, hz₁d, hz₁a, hz₁B⟩ := (mem_positives.mp hB).2 (E ∪ F)
            (union_mem hEm hFm) (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hEX ·) (hFX ·))
            (isCountableIn_union hEm hFm hEc hFc)
          by_cases hq : z₁ ∈ Q_y
          · exact ⟨z₁, hz₁t, hz₁d,
              fun i hi ha ↦ hz₁a i hi (ZFSet.mem_union.mpr (.inr ha)), hq⟩
          · exact (hno z₁ hz₁t hz₁d
              (fun i hi ha ↦ hz₁a i hi (ZFSet.mem_union.mpr (.inl ha)))
              (ZFSet.mem_sdiff.mpr ⟨hz₁B, hq⟩)).elim
      have hcomp_in : B \ Q_y ∈ G := (hgen_iff (B \ Q_y)
        (mem_positives.mpr ⟨hcomp_b, hcomp_pos⟩) (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).mpr ?_
      · exact (ZFSet.mem_sdiff.mp ((hgen_iff _
          (mem_positives.mpr ⟨hcomp_b, hcomp_pos⟩)
          (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).mp hcomp_in)).2
          (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp ((hgen_iff _
            (mem_positives.mpr ⟨hcomp_b, hcomp_pos⟩)
            (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)).mp hcomp_in)).1, hz_R⟩)
      · exact (by
          -- Wait: `B \ Q_y ∈ G` requires `z_g ∉ Q_y`, contradicting `hz_R`!
          -- Better: prove `hQ_y_pos` directly from `hgen_iff` using `B \ Q_y`!
          exact absurd hz_R (by
            -- `hgen_iff` says `B \ Q_y ∈ G ↔ z_g ∈ B \ Q_y`; we know `z_g ∈ Q_y`,
            -- so `B \ Q_y ∉ G`; since `G` is a filter and `Q_y` is non-positive,
            -- `{ A ∈ Q.P | A ⊆ B \ Q_y }` is dense in `Q`!
            have hdense : Q.IsDense (ZFSet.sep (fun A ↦ A ⊆ B \ Q_y) Q.P) := fun A hA ↦ by
              obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
              have hA_diff_b : A \ Q_y ∈ borel W.carrier X (zfNat k) := by
                have heq : A \ Q_y = A ∩ neg (tuples W.carrier X (zfNat k)) Q_y := by
                  ext z; simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, neg, ZFSet.mem_sep]
                  exact ⟨fun ⟨hzA, hnq⟩ ↦ ⟨hzA, hBsub (hAB hzA), hnq⟩,
                    fun ⟨hzA, _, hnq⟩ ↦ ⟨hzA, hnq⟩⟩
                rw [heq]; exact borel_inter hx hkm (mem_positives.mp hAp).1
                  ((borel_closed hx hkm).compl Q_y hQ_y_b)
              have hA_diff_pos : Positive W.carrier X (zfNat k) (A \ Q_y) := by
                intro E hEm hEX hEc
                unfold Positive at hnp; push Not at hnp
                obtain ⟨F, hFm, hFX, hFc, hFno⟩ := hnp
                obtain ⟨z, hzt, hzd, hza, hzA⟩ := (mem_positives.mp hAp).2 (E ∪ F)
                  (union_mem hEm hFm) (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hEX ·) (hFX ·))
                  (isCountableIn_union hEm hFm hEc hFc)
                exact ⟨z, hzt, hzd, fun i hi ha ↦ hza i hi (ZFSet.mem_union.mpr (.inl ha)),
                  ZFSet.mem_sdiff.mpr ⟨hzA, hFno z hzt hzd
                    (fun i hi ha ↦ hza i hi (ZFSet.mem_union.mpr (.inr ha)))⟩⟩
              have hAQ : A \ Q_y ∈ Q.P := mem_restrictBelow.mpr
                ⟨mem_positives.mpr ⟨hA_diff_b, hA_diff_pos⟩,
                  fun _ hz ↦ hAB (ZFSet.mem_sdiff.mp hz).1⟩
              exact ⟨A \ Q_y, ZFSet.mem_sep.mpr ⟨hAQ, fun _ hz ↦
                ZFSet.mem_sdiff.mpr ⟨hAB (ZFSet.mem_sdiff.mp hz).1, (ZFSet.mem_sdiff.mp hz).2⟩⟩,
                restrictBelow_le.mpr ⟨mem_positives.mpr ⟨hA_diff_b, hA_diff_pos⟩,
                  fun _ hz ↦ hAB (ZFSet.mem_sdiff.mp hz).1, hAp, hAB,
                  fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1⟩⟩
            have hDm : ZFSet.sep (fun A ↦ A ⊆ B \ Q_y) Q.P ∈ W.carrier := by
              have _ : B \ Q_y ∈ W.carrier :=
                TransitiveModel.trans (borel_mem X hx (zfNat k) hkm) hcomp_b
              exact sep_mem_of_definable (by zfdef) Q.P_mem
            obtain ⟨A, hAG, hAD⟩ := hG.meets_dense _ hDm hdense
            have hzg := (hgen_iff A (mem_restrictBelow.mp (hG.subset hAG)).1
              (mem_restrictBelow.mp (hG.subset hAG)).2).mp hAG
            exact (ZFSet.mem_sdiff.mp ((ZFSet.mem_sep.mp hAD).2 hzg)).2 |> fun hno ↦
              (hno (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp ((ZFSet.mem_sep.mp hAD).2 hzg)).1,
                hz_R⟩)).elim))
    have hQ_y_in : Q_y ∈ G := (hgen_iff Q_y hQ_y_pos ZFSet.sep_subset).mpr
      (ZFSet.mem_sep.mpr ⟨by
        have hBm := hG.one_mem
        exact (hgen_iff B hB (fun _ h ↦ h)).mp hBm, hz_R⟩)
    -- Show `Positive W' X (zfNat l) S_x` by density below `Q_y`.
    intro E hEm hEX hEc
    obtain ⟨E', hE'm, hE'X, hE'c, hEE'⟩ :=
      ccc_covers_countable_subset Q hccc hG hx hEm hEX hEc
    let D_hit := ZFSet.sep (fun A ↦ ∃ y' ∈ tuples W.carrier X (zfNat l),
      Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
      ∀ z ∈ A, concatTuple k (r + l) z (concatTuple r l x y') ∈ R) Q.P
    have hDhit_m : D_hit ∈ W.carrier := by
      have _ := Q.P_mem; have _ := hE'm; have _ := hrx.1
      have _ : tuples W.carrier X (zfNat l) ∈ W.carrier := tuples_mem _ hx _ hlm
      have _ : R ∈ W.carrier :=
        TransitiveModel.trans (borel_mem X hx (zfNat (k + (r + l)))
          (TransitiveModel.trans omega_mem (zfNat_mem_omega _))) hRb
      have _ := hkm; have _ := hrm; have _ := hlm
      have _ : tuples W.carrier X (zfNat (k + (r + l))) ∈ W.carrier :=
        tuples_mem _ hx _ (TransitiveModel.trans omega_mem (zfNat_mem_omega _))
      have hdist : Definable1 W.carrier (Distinct (zfNat l)) := by
        unfold Distinct; zfdef [def_app, app_mem]
      have hav : Definable2 W.carrier (CaptureVertices.Avoids (zfNat l)) := by
        unfold CaptureVertices.Avoids; zfdef [def_app, app_mem]
      have hfin_k : Definable3 W.carrier fun t y' z ↦
          ∀ i ∈ zfNat k, apply t i = apply z i := by zfdef [def_app, app_mem]
      have hnat : ∀ j : ℕ, zfNat.{u} j ∈ W.carrier := fun j ↦
        TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega j)
      have hap : ∀ a ∈ W.carrier, ∀ b ∈ W.carrier, apply a b ∈ W.carrier :=
        fun _ ha _ hb ↦ apply_mem ha hb
      have hfin_r : ∀ (m : ℕ), Definable1 W.carrier fun t ↦
          ∀ i : Fin m, apply t (zfNat (k + i.val)) = apply x (zfNat i.val) := fun m ↦ by
        induction m with
        | zero =>
          exact (by zfdef : Definable1 W.carrier fun _ ↦ True).of_iff
            fun _ _ ↦ ⟨fun _ i ↦ i.elim0, fun _ ↦ trivial⟩
        | succ m ih =>
          have hlast : Definable1 W.carrier fun t ↦
              apply t (zfNat (k + m)) = apply x (zfNat m) := by
            have _ := hnat (k + m); have _ := hnat m
            have _ : x ∈ W.carrier := TransitiveModel.trans (tuples_mem _ hx _ hrm) hx_t0
            have hd1 := CaptureVertices.def_app (V := W.carrier)
            zfdef [hd1, hap]
          exact (ih.and hlast).of_iff fun _ _ ↦
            ⟨fun ⟨h1, h2⟩ i ↦ by
                rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hlt | he
                · exact h1 ⟨i.val, hlt⟩
                · exact (Fin.ext he : i = ⟨m, Nat.lt_succ_self m⟩) ▸ h2,
             fun hall ↦ ⟨fun i ↦ hall ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩,
                hall ⟨m, Nat.lt_succ_self m⟩⟩⟩
      have hfr := hfin_r r
      have hfin_l : ∀ (m : ℕ), Definable2 W.carrier fun t y' ↦
          ∀ j : Fin m, apply t (zfNat (k + r + j.val)) = apply y' (zfNat j.val) := fun m ↦ by
        induction m with
        | zero =>
          exact (by zfdef : Definable2 W.carrier fun _ _ ↦ True).of_iff
            fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
        | succ m ih =>
          have hlast : Definable2 W.carrier fun t y' ↦
              apply t (zfNat (k + r + m)) = apply y' (zfNat m) := by
            have _ := hnat (k + r + m); have _ := hnat m
            have hd1 := CaptureVertices.def_app (V := W.carrier)
            zfdef [hd1, hap]
          exact (ih.and hlast).of_iff fun _ _ ↦
            ⟨fun ⟨h1, h2⟩ j ↦ by
                rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt) with hlt | he
                · exact h1 ⟨j.val, hlt⟩
                · exact (Fin.ext he : j = ⟨m, Nat.lt_succ_self m⟩) ▸ h2,
             fun hall ↦ ⟨fun j ↦ hall ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩,
                hall ⟨m, Nat.lt_succ_self m⟩⟩⟩
      have hfl := hfin_l l
      have hmemR : Definable2 W.carrier fun y' z ↦
          z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
          concatTuple k (r + l) z (concatTuple r l x y') ∈ R := by
        have hd : Definable2 W.carrier fun y' z ↦
            z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
            ∃ t ∈ R, t ∈ tuples W.carrier X (zfNat (k + (r + l))) ∧
              (∀ i ∈ zfNat k, apply t i = apply z i) ∧
              (∀ i : Fin r, apply t (zfNat (k + i.val)) = apply x (zfNat i.val)) ∧
              (∀ j : Fin l, apply t (zfNat (k + r + j.val)) = apply y' (zfNat j.val)) := by
          have _ : R ∈ W.carrier := TransitiveModel.trans
            (borel_mem X hx (zfNat (k + (r + l))) (hnat _)) hRb
          have _ : tuples W.carrier X (zfNat (k + (r + l))) ∈ W.carrier :=
            tuples_mem _ hx _ (hnat _)
          have _ : tuples W.carrier X (zfNat k) ∈ W.carrier := tuples_mem _ hx _ hkm
          have _ : tuples W.carrier X (zfNat l) ∈ W.carrier := tuples_mem _ hx _ hlm
          zfdef [hfin_k, hfr, hfl]
        exact hd.of_iff fun ρ _ ↦ imp_congr_right fun ⟨hz, hy'⟩ ↦ by
          have hct := concatTuple_mem_tuples hx hz (concatTuple_mem_tuples hx hx_t0 hy')
          constructor
          · rintro ⟨t, htR, htt, h1, h2, h3⟩
            have heq : t = concatTuple k (r + l) (ρ 1) (concatTuple r l x (ρ 0)) :=
              func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp htt)
                ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp hct) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  by_cases hi1 : i.val < k
                  · rw [apply_concatTuple_lt' hi1]; exact h1 _ (zfNat_mem_iff.mpr hi1)
                  · by_cases hi2 : i.val < k + r
                    · have he : i.val = k + (i.val - k) := by omega
                      rw [he, apply_concatTuple_add' (by omega),
                        apply_concatTuple_lt' (by omega)]
                      exact h2 ⟨i.val - k, by omega⟩
                    · have he : i.val = k + (i.val - k) := by omega
                      have he2 : i.val - k = r + (i.val - k - r) := by omega
                      rw [he, apply_concatTuple_add' (by omega), he2,
                        apply_concatTuple_add' (by omega)]
                      have := h3 ⟨i.val - k - r, by omega⟩
                      simpa [show k + r + (i.val - k - r) = k + (r + (i.val - k - r)) by omega]
                        using this
            rwa [← heq]
          · intro hm
            refine ⟨_, hm, hct,
              fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' q.isLt,
              fun i ↦ by rw [apply_concatTuple_add' (by omega), apply_concatTuple_lt' i.isLt],
              fun j ↦ by
                rw [show k + r + j.val = k + (r + j.val) by omega,
                  apply_concatTuple_add' (by omega), apply_concatTuple_add' j.isLt]⟩
      have hd : Definable1 W.carrier fun A ↦
          A ∈ Q.P ∧ ∃ y' ∈ tuples W.carrier X (zfNat l),
            Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
            ∀ z ∈ A, z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
              concatTuple k (r + l) z (concatTuple r l x y') ∈ R := by
        have _ : E' ∪ ran x ∈ W.carrier := union_mem hE'm hrx.1
        zfdef [hdist, hav, hmemR]
      have heq : D_hit = ZFSet.sep (fun A ↦
          A ∈ Q.P ∧ ∃ y' ∈ tuples W.carrier X (zfNat l),
            Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
            ∀ z ∈ A, z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
              concatTuple k (r + l) z (concatTuple r l x y') ∈ R) Q.P :=
        ZFSet.ext fun A ↦ by
          simp only [D_hit, ZFSet.mem_sep]
          refine and_congr_right fun hA ↦ ⟨fun ⟨y', hy', hd', ha', hall⟩ ↦
            ⟨hA, y', hy', hd', ha', fun z hz _ ↦ hall z hz⟩,
            fun ⟨_, y', hy', hd', ha', hall⟩ ↦
            ⟨y', hy', hd', ha', fun z hz ↦ hall z hz ⟨hBsub ((mem_restrictBelow.mp hA).2 hz), hy'⟩⟩⟩
      rw [heq]; exact sep_mem_of_definable hd Q.P_mem
    have hDhit_dense : ∀ A ∈ Q.P, Q.Le A Q_y → ∃ A' ∈ D_hit, Q.Le A' A := by
      intro A hA hAQ
      obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
      have hAQsub : A ⊆ Q_y := (restrictBelow_le.mp hAQ).2.2.2.2
      let m_rx : Fin (k + (r + l)) → Fin ((k + l) + r) := fun i ↦
        if h1 : i.val < k then ⟨i.val, by omega⟩
        else if h2 : i.val < k + r then ⟨(k + l) + (i.val - k), by omega⟩
        else ⟨k + (i.val - (k + r)), by omega⟩
      let R_x := ZFSet.sep (fun t ↦ reindexTuple ((k + l) + r) (k + (r + l)) m_rx t ∈ R)
        (tuples W.carrier X (zfNat ((k + l) + r)))
      let R_xy := ZFSet.sep (fun t ↦ concatTuple (k + l) r t x ∈ R_x)
        (tuples W.carrier X (zfNat (k + l)))
      have hRxy_b : R_xy ∈ borel W.carrier X (zfNat (k + l)) := by
        have hRxb := borel_reindex hx m_rx hRb
        let m_sw : Fin ((k + l) + r) → Fin (r + (k + l)) := fun i ↦
          if h : i.val < k + l then ⟨r + i.val, by omega⟩ else ⟨i.val - (k + l), by omega⟩
        have hRxs := borel_reindex hx m_sw hRxb
        have hfib := borel_fix_left_pe hx hRxs hx_t0
        have heq : R_xy = ZFSet.sep (fun t ↦ concatTuple r (k + l) x t ∈
            ZFSet.sep (fun u ↦ reindexTuple (r + (k + l)) ((k + l) + r) m_sw u ∈ R_x)
              (tuples W.carrier X (zfNat (r + (k + l))))) (tuples W.carrier X (zfNat (k + l))) := by
          ext t; simp only [R_xy, ZFSet.mem_sep]
          refine and_congr_right fun ht ↦ ?_
          have hsw : reindexTuple (r + (k + l)) ((k + l) + r) m_sw
              (concatTuple r (k + l) x t) = concatTuple (k + l) r t x := by
            refine func_ext
              ((mem_tuples hx (zfNat_mem_omega ((k + l) + r))).mp
                (reindexTuple_mem_tuples hx m_sw (concatTuple_mem_tuples hx hx_t0 ht)))
              ((mem_tuples hx (zfNat_mem_omega ((k + l) + r))).mp
                (concatTuple_mem_tuples hx ht hx_t0)) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  rw [apply_reindexTuple]
                  by_cases hi : i.val < k + l
                  · have hm : (m_sw i).val = r + i.val := by simp [m_sw, hi]
                    rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                  · have hm : (m_sw i).val = i.val - (k + l) := by simp [m_sw, hi]
                    have he : i.val = (k + l) + (i.val - (k + l)) := by omega
                    rw [hm, apply_concatTuple_lt' (by omega), he,
                      apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
          exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hx_t0 ht, hsw.symm ▸ h⟩,
            fun ⟨_, h⟩ ↦ hsw ▸ h⟩
        rw [heq]; exact hfib
      let R_A := R_xy ∩ ZFSet.sep (fun t ↦
          reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l)) t ∈ A)
        (tuples W.carrier X (zfNat (k + l)))
      have hRA_b : R_A ∈ borel W.carrier X (zfNat (k + l)) :=
        borel_inter hx (TransitiveModel.trans omega_mem (zfNat_mem_omega (k + l)))
          hRxy_b (borel_reindex hx _ (mem_positives.mp hAp).1)
      obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hsw⟩ := hpe.pos_ext_swap hx k l hRA_b
      have hry := ran_tuple_countable_pe hx hyt0
      obtain ⟨z₀, hz₀t, hz₀d, hz₀a, hz₀A⟩ := (mem_positives.mp hAp).2
        (((D₀ ∪ D₁) ∪ ran x) ∪ ran y)
        (union_mem (union_mem (union_mem hD₀m hD₁m) hrx.1) hry.1)
        (fun a ha ↦ by
          rcases ZFSet.mem_union.mp ha with h1 | h2
          · rcases ZFSet.mem_union.mp h1 with h1' | h2'
            · exact (ZFSet.mem_union.mp h1').elim (hD₀X ·) (hD₁X ·)
            · exact hrx.2.1 h2'
          · exact hry.2.1 h2)
        (isCountableIn_union (union_mem (union_mem hD₀m hD₁m) hrx.1) hry.1
          (isCountableIn_union (union_mem hD₀m hD₁m) hrx.1
            (isCountableIn_union hD₀m hD₁m hD₀c hD₁c) hrx.2.2) hry.2.2)
      have hz₀R : concatTuple k (r + l) z₀ (concatTuple r l x y) ∈ R :=
        (ZFSet.mem_sep.mp (hAQsub hz₀A)).2
      have hz₀R' : concatTuple (k + r) l (concatTuple k r z₀ x) y ∈ R' := by
        refine ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hx
          (concatTuple_mem_tuples hx hz₀t hx_t0) hyt0, ?_⟩
        rwa [← concatTuple_assoc_pe hx hz₀t hx_t0 hyt0]
      have hfib_pos : Positive W.carrier X (zfNat l)
          (ZFSet.sep (fun w ↦ concatTuple (k + r) l (concatTuple k r z₀ x) w ∈ R')
            (tuples W.carrier X (zfNat l))) :=
        (hext (concatTuple k r z₀ x) (concatTuple_mem_tuples hx hz₀t hx_t0)).mpr
          ⟨y, hyt0, hyd, hya,
            disj_concatTuple_pe (V := W.carrier)
              (fun i hi j hj heq ↦ hz₀a i hi (ZFSet.mem_union.mpr (.inr
                (mem_ran.mpr ⟨j, heq.symm ▸ pair_apply_mem
                  (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hyt0))
                  ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hyt0)).symm ▸ hj)⟩))))
              hdisj,
            hz₀R'⟩
      have hrz₀ := ran_tuple_countable_pe hx hz₀t
      obtain ⟨y', hy't, hy'd, hy'a, hy'mem⟩ := hfib_pos
        (((E' ∪ D₁) ∪ ran x) ∪ ran z₀)
        (union_mem (union_mem (union_mem hE'm hD₁m) hrx.1) hrz₀.1)
        (fun a ha ↦ by
          rcases ZFSet.mem_union.mp ha with h1 | h2
          · rcases ZFSet.mem_union.mp h1 with h1' | h2'
            · exact (ZFSet.mem_union.mp h1').elim (hE'X ·) (hD₁X ·)
            · exact hrx.2.1 h2'
          · exact hrz₀.2.1 h2)
        (isCountableIn_union (union_mem (union_mem hE'm hD₁m) hrx.1) hrz₀.1
          (isCountableIn_union (union_mem hE'm hD₁m) hrx.1
            (isCountableIn_union hE'm hD₁m hE'c hD₁c) hrx.2.2) hrz₀.2.2)
      have hz₀_Rxy : concatTuple k l z₀ y' ∈ R_xy := by
        have hmemR' := (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hy'mem).2).2
        have hct := concatTuple_mem_tuples hx hz₀t hy't
        refine ZFSet.mem_sep.mpr ⟨hct, ZFSet.mem_sep.mpr
          ⟨concatTuple_mem_tuples hx hct hx_t0, ?_⟩⟩
        convert hmemR' using 1
        refine func_ext
          ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
            (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hct hx_t0)))
          ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
            (reindexTuple_mem_tuples hx _
              (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hz₀t hx_t0) hy't)))
          fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple, apply_reindexTuple]
            by_cases h1 : i.val < k
            · have hm : (m_rx i).val = i.val := by simp [m_rx, h1]
              rw [hm, apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k l)),
                apply_concatTuple_lt' h1,
                apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k r)),
                apply_concatTuple_lt' h1]
            · by_cases h2 : i.val < k + r
              · have hm : (m_rx i).val = (k + l) + (i.val - k) := by simp [m_rx, h1, h2]
                rw [hm, apply_concatTuple_add' (by omega),
                  apply_concatTuple_lt' (show i.val < k + r from h2),
                  show i.val = k + (i.val - k) by omega,
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
              · have hm : (m_rx i).val = k + (i.val - (k + r)) := by simp [m_rx, h1, h2]
                rw [hm, apply_concatTuple_lt' (by omega),
                  apply_concatTuple_add' (by omega),
                  show i.val = (k + r) + (i.val - (k + r)) by omega,
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
      have hz₀_RA : concatTuple k l z₀ y' ∈ R_A := by
        refine ZFSet.mem_inter.mpr ⟨hz₀_Rxy, ZFSet.mem_sep.mpr
          ⟨concatTuple_mem_tuples hx hz₀t hy't, ?_⟩⟩
        have hdl_eq : reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l))
            (concatTuple k l z₀ y') = z₀ := func_ext
          ((mem_tuples hx (zfNat_mem_omega k)).mp
            (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hz₀t hy't)))
          ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple]; exact apply_concatTuple_lt' i.isLt
        rwa [hdl_eq]
      let A' := ZFSet.sep (fun z ↦ concatTuple k l z y' ∈ R_A) (tuples W.carrier X (zfNat k))
      have hA'_pos : Positive W.carrier X (zfNat k) A' :=
        (hsw y' hy't).mpr ⟨z₀, hz₀t, hz₀d,
          fun i hi ha ↦ hz₀a i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_union.mpr (.inr ha)))))),
          fun q hq i hi heq ↦ hy'a q hq (ZFSet.mem_union.mpr (.inr
            (mem_ran.mpr ⟨i, heq.symm ▸ pair_apply_mem
              (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t))
              ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t)).symm ▸ hi)⟩))),
          hz₀_RA⟩
      have hA'_b : A' ∈ borel W.carrier X (zfNat k) := by
        let m_sw2 : Fin (k + l) → Fin (l + k) := fun i ↦
          if h : i.val < k then ⟨l + i.val, by omega⟩ else ⟨i.val - k, by omega⟩
        have hfib := borel_fix_left_pe hx (borel_reindex hx m_sw2 hRA_b) hy't
        have heq : A' = ZFSet.sep (fun z ↦ concatTuple l k y' z ∈
            ZFSet.sep (fun t ↦ reindexTuple (l + k) (k + l) m_sw2 t ∈ R_A)
              (tuples W.carrier X (zfNat (l + k)))) (tuples W.carrier X (zfNat k)) := by
          ext z; simp only [A', ZFSet.mem_sep]
          refine and_congr_right fun hzt ↦ ?_
          have hsw_eq : reindexTuple (l + k) (k + l) m_sw2 (concatTuple l k y' z) =
              concatTuple k l z y' := func_ext
            ((mem_tuples hx (zfNat_mem_omega (k + l))).mp
              (reindexTuple_mem_tuples hx m_sw2 (concatTuple_mem_tuples hx hy't hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + l))).mp
              (concatTuple_mem_tuples hx hzt hy't)) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple]
                by_cases hi : i.val < k
                · have hm : (m_sw2 i).val = l + i.val := by simp [m_sw2, hi]
                  rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                · have hm : (m_sw2 i).val = i.val - k := by simp [m_sw2, hi]
                  have he : i.val = k + (i.val - k) := by omega
                  rw [hm, apply_concatTuple_lt' (by omega), he,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
          exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hy't hzt, hsw_eq.symm ▸ h⟩,
            fun ⟨_, h⟩ ↦ hsw_eq ▸ h⟩
        rw [heq]; exact hfib
      have hA'_subA : A' ⊆ A := fun z hz ↦ by
        have hct := (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hz).2).2).2
        have hzt := (ZFSet.mem_sep.mp hz).1
        have hdl_eq : reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l))
            (concatTuple k l z y') = z := func_ext
          ((mem_tuples hx (zfNat_mem_omega k)).mp
            (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hzt hy't)))
          ((mem_tuples hx (zfNat_mem_omega k)).mp hzt) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple]; exact apply_concatTuple_lt' i.isLt
        rwa [hdl_eq] at hct
      have hA'_Q : A' ∈ Q.P := mem_restrictBelow.mpr
        ⟨mem_positives.mpr ⟨hA'_b, hA'_pos⟩, fun _ hz ↦ hAB (hA'_subA hz)⟩
      refine ⟨A', ZFSet.mem_sep.mpr ⟨hA'_Q, y', hy't, hy'd, ?_, ?_⟩,
        restrictBelow_le.mpr ⟨mem_positives.mpr ⟨hA'_b, hA'_pos⟩,
          fun _ hz ↦ hAB (hA'_subA hz), hAp, hAB, hA'_subA⟩⟩
      · intro i hi ha
        rcases ZFSet.mem_union.mp ha with h1 | h2
        · exact hy'a i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_union.mpr (.inl h1))))))
        · exact hy'a i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h2))))
      · intro z hz
        have hzt := (ZFSet.mem_sep.mp hz).1
        have hmemR := (ZFSet.mem_sep.mp
          (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hz).2).1).2).2
        convert hmemR using 1
        refine func_ext
          ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
            (concatTuple_mem_tuples hx hzt (concatTuple_mem_tuples hx hx_t0 hy't)))
          ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
            (reindexTuple_mem_tuples hx _
              (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hzt hy't) hx_t0)))
          fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple]
            by_cases h1 : i.val < k
            · have hm : (m_rx i).val = i.val := by simp [m_rx, h1]
              rw [hm, apply_concatTuple_lt' h1, apply_concatTuple_lt' (by omega),
                apply_concatTuple_lt' h1]
            · by_cases h2 : i.val < k + r
              · have hm : (m_rx i).val = (k + l) + (i.val - k) := by simp [m_rx, h1, h2]
                rw [hm, show i.val = k + (i.val - k) by omega,
                  apply_concatTuple_add' (by omega), apply_concatTuple_lt' (by omega),
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
              · have hm : (m_rx i).val = k + (i.val - (k + r)) := by simp [m_rx, h1, h2]
                rw [hm, show i.val = k + (i.val - k) by omega,
                  apply_concatTuple_add' (by omega),
                  show i.val - k = r + (i.val - k - r) by omega,
                  apply_concatTuple_add' (by omega),
                  apply_concatTuple_lt' (by omega),
                  apply_concatTuple_add' (by omega)]
                congr 2; omega
    -- Density below `Q_y` hits `G`, supplying `y' ∈ S_x` avoiding `E ∪ ran x`.
    have hD_full_m : (D_hit ∪ ZFSet.sep (fun A ↦ ¬ Q.Compat A Q_y) Q.P) ∈ W.carrier :=
      union_mem hDhit_m (sep_mem_of_definable
        (by
          have _ := Q.P_mem; have _ := Q.le_mem
          have hQym : Q_y ∈ W.carrier := TransitiveModel.trans (positives_mem hx hkm) hQ_y_pos
          change DefinablePred W.carrier fun ρ ↦
            ¬ ∃ w ∈ Q.P, ZFSet.pair w (ρ 0) ∈ Q.le ∧ ZFSet.pair w Q_y ∈ Q.le
          zfdef) Q.P_mem)
    have hD_full_dense : Q.IsDense (D_hit ∪ ZFSet.sep (fun A ↦ ¬ Q.Compat A Q_y) Q.P) := by
      intro A hA
      by_cases hcomp : Q.Compat A Q_y
      · obtain ⟨w, hw, hwA, hwQ⟩ := hcomp
        obtain ⟨A', hA'D, hA'w⟩ := hDhit_dense w hw hwQ
        exact ⟨A', ZFSet.mem_union.mpr (.inl hA'D), hA'w.trans hwA⟩
      · exact ⟨A, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hA, hcomp⟩)), Q.le_refl A hA⟩
    obtain ⟨A, hAG, hAD⟩ := hG.meets_dense _ hD_full_m hD_full_dense
    have hAD' : A ∈ D_hit := (ZFSet.mem_union.mp hAD).elim id fun hinc ↦
      ((ZFSet.mem_sep.mp hinc).2 (let ⟨w, hw, hwa, hwq⟩ := hG.directed hAG hQ_y_in
        ⟨w, hG.subset hw, hwa, hwq⟩)).elim
    obtain ⟨_, y', hy't, hy'd, hy'a, hy'A⟩ := ZFSet.mem_sep.mp hAD'
    have hzg_A : z_g ∈ A := (hgen_iff A (mem_restrictBelow.mp (hG.subset hAG)).1
      (mem_restrictBelow.mp (hG.subset hAG)).2).mp hAG
    have hy'_S : concatTuple r l x y' ∈ S :=
      (hRiff _ (concatTuple_mem_tuples hx hx_t0 hy't)).mpr (hy'A z_g hzg_A)
    exact ⟨y', by rwa [htuples_eq l], hy'd,
      fun i hi ha ↦ hy'a i hi (ZFSet.mem_union.mpr (.inl (hEE' ha))),
      ZFSet.mem_sep.mpr ⟨by rwa [htuples_eq l], hy'_S⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
