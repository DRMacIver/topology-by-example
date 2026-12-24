/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.ConstructionPosExt
public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelTowerBuild
public import TopologyByExample.Forcing.CaptureWideModels.LimitInduced

/-!
# Positive fiber extension (`HasPosExt`) and `BorelGuideLiftSeq` wrapper

Packages Statement 3's Borel-fiber corollary (`HasPosExt V X`) from
`notes/forcing/eight-models/extensions.md` (lines 31–38):

1. `HasPosExt V X`: for every `r, l : ℕ` and `S ∈ borel V X (zfNat (r + l))`,
   there is a countable `D₀ ⊆ X` in `V` such that for every
   `x ∈ tuples V X (zfNat r)`, the fiber `S_x` is positive iff it contains a
   distinct `l`-tuple avoiding `D₀ ∪ ran x`.
2. `HasPosExt.of_construction`: unconditional ground base case from
   `ConstructionPosExt.construction_pos_ext`.
3. `HasPosExt.pos_ext_B` and `HasPosExt.pos_ext_swap`: derive the exact
   cone-restricted and coordinate-swapped premises required by
   `RemapBorelTowerBuild.exists_borelGuideLiftSeq`.
4. `HasPosExt.exists_guideLiftSeq`: one-line wrapper invoking
   `exists_borelGuideLiftSeq` directly from `HasPosExt`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

/-! ### 1. `HasPosExt` and base case from `Construction` -/

/-- Statement 3 Borel-fiber equivalence inside a transitive model `V` for
a set of reals `X ∈ V`: for every `r, l : ℕ` and `S ∈ borel V X (zfNat (r + l))`,
some countable exclusion set `D₀ ⊆ X` in `V` characterizes positivity of every
fiber `S_x` by the existence of a single distinct witness avoiding `D₀ ∪ ran x`. -/
def HasPosExt (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  ∀ (r l : ℕ) (S : ZFSet.{u}), S ∈ borel V X (zfNat (r + l)) →
    ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
      ∀ x ∈ tuples V X (zfNat r),
        Positive V X (zfNat l)
          (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l))) ↔
          ∃ y ∈ tuples V X (zfNat l), Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D₀ ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            concatTuple r l x y ∈ S

/-- Ground base case `δ = ∅`: every `c : Construction V` satisfies `HasPosExt V c.X`. -/
theorem HasPosExt.of_construction {V : Set ZFSet.{u}} [TransitiveModel V]
    (c : Construction V) : HasPosExt V c.X :=
  fun r l _ hS ↦ construction_pos_ext c r l hS

/-! ### 2. Cone-restricted and coordinate-swapped corollaries -/

private theorem zfNat_mem_Vpe (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Cone-restricted fiber extension (`y ∈ B`) derived from `HasPosExt V X`. -/
theorem HasPosExt.pos_ext_B {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) (hpe : HasPosExt V X)
    (r l : ℕ) {B S : ZFSet.{u}}
    (hB : B ∈ borel V X (zfNat l))
    (hS : S ∈ borel V X (zfNat (r + l))) :
    ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
      ∀ x ∈ tuples V X (zfNat r),
        Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B) ↔
          ∃ y ∈ B, Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D₀ ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            concatTuple r l x y ∈ S := by
  let tailMap : Fin l → Fin (r + l) := fun q ↦ ⟨r + q.val, by omega⟩
  let S_B := S ∩ ZFSet.sep (fun t ↦ reindexTuple (r + l) l tailMap t ∈ B)
    (tuples V X (zfNat (r + l)))
  have hSB_b : S_B ∈ borel V X (zfNat (r + l)) :=
    borel_inter hx (zfNat_mem_Vpe V (r + l)) hS (borel_reindex hx tailMap hB)
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpe r l S_B hSB_b
  have hBsub : B ⊆ tuples V X (zfNat l) := borel_sub hx (zfNat_mem_Vpe V l) hB
  have htail_eq : ∀ {x y : ZFSet.{u}},
      x ∈ tuples V X (zfNat r) → y ∈ tuples V X (zfNat l) →
      reindexTuple (r + l) l tailMap (concatTuple r l x y) = y := fun {x y} hxt hyt ↦ by
    have hct := concatTuple_mem_tuples hx hxt hyt
    exact func_ext
      ((mem_tuples hx (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx tailMap hct))
      ((mem_tuples hx (zfNat_mem_omega l)).mp hyt) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple tailMap _ q]
        change apply (zfFinSeq (r + l) fun t : Fin (r + l) ↦
          if t.val < r then apply x (zfNat t.val) else apply y (zfNat (t.val - r)))
          (zfNat (r + q.val)) = _
        rw [tuple_apply (i := ⟨r + q.val, by omega⟩)]
        simp
  refine ⟨D₀, hD₀m, hD₀X, hD₀c, fun x hxt ↦ ?_⟩
  have hsep_eq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B =
      ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S_B) (tuples V X (zfNat l)) := by
    ext z; simp only [S_B, ZFSet.mem_sep, ZFSet.mem_inter]
    constructor
    · rintro ⟨hzB, hzS⟩
      have hzt := hBsub hzB
      have hct := concatTuple_mem_tuples hx hxt hzt
      exact ⟨hzt, hzS, hct, (htail_eq hxt hzt).symm ▸ hzB⟩
    · rintro ⟨hzt, hzS, _, htailB⟩
      exact ⟨(htail_eq hxt hzt) ▸ htailB, hzS⟩
  rw [hsep_eq, hext x hxt]
  constructor
  · rintro ⟨y, hyt, hyd, hya, hdisj, hSBxy⟩
    obtain ⟨hSxy, hsep⟩ := ZFSet.mem_inter.mp hSBxy
    exact ⟨y, (htail_eq hxt hyt) ▸ (ZFSet.mem_sep.mp hsep).2, hyd, hya, hdisj, hSxy⟩
  · rintro ⟨y, hyB, hyd, hya, hdisj, hSxy⟩
    have hyt := hBsub hyB
    have hct := concatTuple_mem_tuples hx hxt hyt
    exact ⟨y, hyt, hyd, hya, hdisj,
      ZFSet.mem_inter.mpr ⟨hSxy, ZFSet.mem_sep.mpr ⟨hct, (htail_eq hxt hyt).symm ▸ hyB⟩⟩⟩

/-- Swapped-coordinate fiber extension derived from `HasPosExt V X`. -/
theorem HasPosExt.pos_ext_swap {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) (hpe : HasPosExt V X)
    (m l : ℕ) {R : ZFSet.{u}}
    (hR : R ∈ borel V X (zfNat (m + l))) :
    ∃ D₁ ∈ V, D₁ ⊆ X ∧ IsCountableIn V D₁ ∧
      ∀ z ∈ tuples V X (zfNat l),
        Positive V X (zfNat m)
          (ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V X (zfNat m))) ↔
          ∃ u ∈ tuples V X (zfNat m), Distinct (zfNat m) u ∧
            CaptureVertices.Avoids (zfNat m) u D₁ ∧
            (∀ q ∈ zfNat l, ∀ i ∈ zfNat m, apply z q ≠ apply u i) ∧
            concatTuple m l u z ∈ R := by
  let swapMap : Fin (m + l) → Fin (l + m) := fun i ↦
    if h : i.val < m then ⟨l + i.val, by omega⟩ else ⟨i.val - m, by have := i.isLt; omega⟩
  let Rswap := ZFSet.sep (fun t ↦ reindexTuple (l + m) (m + l) swapMap t ∈ R)
    (tuples V X (zfNat (l + m)))
  have hRs_b : Rswap ∈ borel V X (zfNat (l + m)) := borel_reindex hx swapMap hR
  obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hext⟩ := hpe l m Rswap hRs_b
  have hsw_eq : ∀ {u z : ZFSet.{u}},
      u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
      reindexTuple (l + m) (m + l) swapMap (concatTuple l m z u) = concatTuple m l u z := by
    intro u z hu hz
    have hct1 := concatTuple_mem_tuples hx hz hu
    have hct2 := concatTuple_mem_tuples hx hu hz
    exact func_ext
      ((mem_tuples hx (zfNat_mem_omega (m + l))).mp
        (reindexTuple_mem_tuples hx swapMap hct1))
      ((mem_tuples hx (zfNat_mem_omega (m + l))).mp hct2) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple swapMap _ i]
        change apply (zfFinSeq (l + m) fun t : Fin (l + m) ↦
            if t.val < l then apply z (zfNat t.val) else apply u (zfNat (t.val - l)))
            (zfNat (swapMap i).val) =
          apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
            if t.val < m then apply u (zfNat t.val) else apply z (zfNat (t.val - m)))
            (zfNat i.val)
        rw [tuple_apply (i := swapMap i), tuple_apply (i := i)]
        by_cases hi : i.val < m
        · simp [swapMap, hi]
        · have : i.val - m < l := by have := i.isLt; omega
          simp [swapMap, hi, this]
  refine ⟨D₁, hD₁m, hD₁X, hD₁c, fun z hzt ↦ ?_⟩
  have hsep_eq : ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V X (zfNat m)) =
      ZFSet.sep (fun u ↦ concatTuple l m z u ∈ Rswap) (tuples V X (zfNat m)) := by
    ext u; simp only [Rswap, ZFSet.mem_sep]
    constructor
    · rintro ⟨hut, hRuz⟩
      exact ⟨hut, concatTuple_mem_tuples hx hzt hut, (hsw_eq hut hzt).symm ▸ hRuz⟩
    · rintro ⟨hut, _, hRsw⟩
      exact ⟨hut, (hsw_eq hut hzt) ▸ hRsw⟩
  rw [hsep_eq, hext z hzt]
  exact exists_congr fun u ↦ and_congr_right fun hut ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
      simp only [Rswap, ZFSet.mem_sep]
      exact ⟨fun ⟨_, h⟩ ↦ (hsw_eq hut hzt) ▸ h,
        fun h ↦ ⟨concatTuple_mem_tuples hx hzt hut, (hsw_eq hut hzt).symm ▸ h⟩⟩

/-- Direct wrapper invoking `exists_borelGuideLiftSeq` from `HasPosExt`. -/
theorem HasPosExt.exists_guideLiftSeq {V : Set ZFSet.{u}} [TransitiveModel V]
    {X B : ZFSet.{u}} (hCH : CHIn V) (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) (hpe : HasPosExt V X)
    {l : ℕ} (hB : B ∈ positives V X (zfNat l)) :
    Nonempty (BorelGuideLiftSeq V X l B) :=
  exists_borelGuideLiftSeq hCH hx hreals hsec hB
    (fun r _S hS ↦ hpe.pos_ext_B hx r l (mem_positives.mp hB).1 hS)
    (fun m _R hR ↦ hpe.pos_ext_swap hx m l hR)

end TopologyByExample.Forcing.CaptureWideModels
