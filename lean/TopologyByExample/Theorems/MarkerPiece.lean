/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.SparseTwin004
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# The pieces of the marker construction

For `m ≥ 2` the piece `piece m` is a subset of `ℓ² × ((ℓ² × ℝ) × ℝ × ℝ)`: the dyadic complete
Erdős space `E` (in the first factor) wedged at `0` with a *bridge* (in the second factor). The
bridge consists of countably many *floors*, each a copy of `E`, the floor `n` being placed by
`x ↦ s • (embed x - embed 0, j_n (1 - h x), 1 / (n + 1))` where `embed` and `h` are the normalised
graph embedding and height of `NormInfinity`, `s = 1 / m²` and `j_n = n mod (m - 1) + 1`; together
with the root `0` (the limit of the floor origins) and `m - 1` *ends* `s • (-embed 0, j, 0)`
(the limits of far points of the floors with `j_n = j`).

The marker set `R m` is the root together with the ends: `m` points of norm at most `1 / m`.
The facts used by the marker construction:
* `isGδ_piece`: the piece is `G_δ`;
* `sep`: two points of the piece not both in `R m` are split by a clopen set of the piece;
* `insep`: no clopen set of the piece splits `R m` (every clopen neighbourhood of the root
  meets the far parts of the floors, since clopen subsets of `E` containing `0` are unbounded);
* `exists_ne_near`: the piece has no isolated point; `isSeparable_piece`: it is separable;
* `isClopen_coordOne`: the points whose first Erdős coordinate is `1` form a clopen set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample.MarkerPiece

/-- Hilbert space. -/
abbrev L2 := ℓ²(ℕ, ℝ)

/-- The ambient space of the bridge: graph coordinate, label coordinate, floor coordinate. -/
abbrev BS := (L2 × ℝ) × ℝ × ℝ

/-- The ambient space of a piece. -/
abbrev VP := L2 × BS

/-- The carrier of dyadic complete Erdős space. -/
def Ec : Set L2 := {x | ∀ n, x n ∈ dyadicValues}

theorem isClosed_Ec : IsClosed Ec := CompleteErdosSpace.isClosed_carrier

theorem zero_mem_Ec : (0 : L2) ∈ Ec := (0 : CompleteErdosSpace).property

/-- The graph point of the origin. -/
def c0 : L2 × ℝ := NormInfinity.embed (0 : L2)

theorem c0_eq : c0 = (0, 1) := by
  simp [c0, NormInfinity.embed, NormInfinity.height]

variable (m : ℕ)

/-- The scale `1 / m²` of the bridge. -/
def scale : ℝ := ((m : ℝ) ^ 2)⁻¹

/-- The end towards which the floor `n` heads. -/
def lab (n : ℕ) : ℕ := n % (m - 1) + 1

/-- The floor `n` of the bridge. -/
def floorPt (n : ℕ) (x : L2) : BS :=
  scale m • (NormInfinity.embed x - c0, (lab m n : ℝ) * (1 - NormInfinity.height x),
    ((n : ℝ) + 1)⁻¹)

/-- The end `j` of the bridge. -/
def endPt (j : ℕ) : BS := scale m • (-c0, (j : ℝ), 0)

/-- The marker set of the bridge: the root and the ends. -/
def Rb : Set BS := insert 0 (endPt m '' Icc 1 (m - 1))

/-- The bridge. -/
def bridge : Set BS := Rb m ∪ ⋃ n, floorPt m n '' Ec

/-- The Erdős part of a piece. -/
def epart (x : L2) : VP := (x, 0)

/-- The bridge part of a piece. -/
def bpart (b : BS) : VP := (0, b)

/-- The piece of size `m`. -/
def piece : Set VP := epart '' Ec ∪ bpart '' bridge m

/-- The marker set of the piece. -/
def R : Set VP := bpart '' Rb m

variable {m}

theorem scale_pos (hm : 2 ≤ m) : 0 < scale m := by
  unfold scale; have : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  positivity

theorem lab_mem (hm : 2 ≤ m) (n : ℕ) : lab m n ∈ Icc 1 (m - 1) := by
  unfold lab
  have := Nat.mod_lt n (show 0 < m - 1 by omega)
  constructor <;> omega

theorem continuous_floorPt (n : ℕ) : Continuous (floorPt m n) := by
  unfold floorPt
  refine Continuous.const_smul ?_ (scale m)
  exact ((NormInfinity.continuous_embed.sub continuous_const).prodMk
    ((continuous_const.mul (continuous_const.sub NormInfinity.continuous_height)).prodMk
      continuous_const))

theorem floorPt_injective (hm : 2 ≤ m) (n : ℕ) : Function.Injective (floorPt m n) := by
  intro x y h
  have h1 := congrArg (fun b : BS ↦ (scale m)⁻¹ • b.1 + c0) h
  simp only [floorPt, Prod.smul_fst, smul_smul, inv_mul_cancel₀ (scale_pos hm).ne', one_smul,
    sub_add_cancel] at h1
  exact NormInfinity.embed_injective h1

/-- The `z`-coordinate of a floor point identifies the floor. -/
theorem floorPt_z (n : ℕ) (x : L2) : (floorPt m n x).2.2 = scale m * ((n : ℝ) + 1)⁻¹ := by
  simp [floorPt]

theorem endPt_z (j : ℕ) : (endPt m j).2.2 = 0 := by simp [endPt]

theorem endPt_w (j : ℕ) : (endPt m j).2.1 = scale m * j := by simp [endPt]

theorem endPt_injective (hm : 2 ≤ m) : Function.Injective (endPt m) := by
  intro i j h
  have h1 := congrArg (fun b : BS ↦ b.2.1) h
  simp only [endPt_w] at h1
  exact_mod_cast mul_left_cancel₀ (scale_pos hm).ne' h1

theorem endPt_ne_zero (hm : 2 ≤ m) {j : ℕ} (hj : 1 ≤ j) : endPt m j ≠ 0 := by
  intro h
  have h1 := congrArg (fun b : BS ↦ b.2.1) h
  simp only [endPt_w, Prod.snd_zero, Prod.fst_zero] at h1
  rcases mul_eq_zero.mp h1 with h2 | h2
  · exact (scale_pos hm).ne' h2
  · have : (j : ℝ) ≠ 0 := by exact_mod_cast (by omega : j ≠ 0)
    exact this h2

theorem ncard_Rb (hm : 2 ≤ m) : (Rb m).ncard = m := by
  rw [Rb, Set.ncard_insert_of_notMem, Set.ncard_image_of_injective _ (endPt_injective hm),
    ← Finset.coe_Icc, Set.ncard_coe_finset, Nat.card_Icc]
  · omega
  · rintro ⟨j, hj, h⟩
    exact endPt_ne_zero hm hj.1 h

theorem norm_c0 : ‖c0‖ = 1 := by
  rw [c0, NormInfinity.norm_embed]; simp [NormInfinity.height]

theorem norm_le_of_mem_Rb (hm : 2 ≤ m) {b : BS} (hb : b ∈ Rb m) : ‖b‖ ≤ (m : ℝ)⁻¹ := by
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  rcases hb with rfl | ⟨j, hj, rfl⟩
  · rw [norm_zero]; positivity
  · rw [endPt, norm_smul, Real.norm_of_nonneg (scale_pos hm).le]
    have hjm : (j : ℝ) ≤ m := by exact_mod_cast (show j ≤ m by have := hj.2; omega)
    have hle : ‖((-c0, (j : ℝ), (0 : ℝ)) : BS)‖ ≤ m := by
      refine (norm_prod_le_iff).mpr ⟨?_, (norm_prod_le_iff).mpr ⟨?_, ?_⟩⟩
      · rw [norm_neg, norm_c0]; exact_mod_cast (by omega : 1 ≤ m)
      · rw [Real.norm_of_nonneg (Nat.cast_nonneg j)]; exact hjm
      · rw [norm_zero]; exact hm0.le
    calc scale m * ‖((-c0, (j : ℝ), (0 : ℝ)) : BS)‖ ≤ scale m * m :=
          mul_le_mul_of_nonneg_left hle (scale_pos hm).le
      _ = (m : ℝ)⁻¹ := by unfold scale; field_simp

theorem zero_mem_Rb : (0 : BS) ∈ Rb m := Set.mem_insert _ _

theorem Rb_subset_bridge : Rb m ⊆ bridge m := Set.subset_union_left

/-! ### The bridge is `G_δ` -/

variable (m) in
/-- Undo the scaling and translation of the bridge. -/
def unsc (b : BS) : BS :=
  ((scale m)⁻¹ • b.1 + c0, (scale m)⁻¹ * b.2.1, (scale m)⁻¹ * b.2.2)

theorem continuous_unsc : Continuous (unsc m) := by
  unfold unsc
  exact (((continuous_fst (X := L2 × ℝ) (Y := ℝ × ℝ)).const_smul (scale m)⁻¹).add
    continuous_const).prodMk
    ((continuous_const.mul (continuous_fst.comp continuous_snd)).prodMk
      (continuous_const.mul (continuous_snd.comp continuous_snd)))

theorem unsc_injective (hm : 2 ≤ m) : Function.Injective (unsc m) := by
  intro a b h
  have hs := (inv_ne_zero (scale_pos hm).ne')
  simp only [unsc, Prod.mk.injEq, add_left_inj] at h
  obtain ⟨h1, h2, h3⟩ := h
  exact Prod.ext ((smul_right_injective _ hs) h1)
    (Prod.ext (mul_left_cancel₀ hs h2) (mul_left_cancel₀ hs h3))

theorem unsc_floorPt (hm : 2 ≤ m) (n : ℕ) (x : L2) :
    unsc m (floorPt m n x) = (NormInfinity.embed x, (lab m n : ℝ) * (1 - NormInfinity.height x),
      ((n : ℝ) + 1)⁻¹) := by
  have hs := (scale_pos hm).ne'
  simp [unsc, floorPt, smul_smul, inv_mul_cancel₀ hs, ← mul_assoc]

theorem unsc_endPt (hm : 2 ≤ m) (j : ℕ) : unsc m (endPt m j) = (0, (j : ℝ), 0) := by
  have hs := (scale_pos hm).ne'
  simp [unsc, endPt, smul_smul, inv_mul_cancel₀ hs, ← mul_assoc]

theorem unsc_zero : unsc m 0 = (c0, 0, 0) := by simp [unsc]

variable (m) in
/-- The floor coordinates of the floors heading to the end `j`, with `0`. -/
def Kset (j : ℕ) : Set ℝ := insert 0 (range fun t : ℕ ↦ 1 / (((j - 1 + (m - 1) * t : ℕ) : ℝ) + 1))

theorem isClosed_Kset (hm : 2 ≤ m) (j : ℕ) : IsClosed (Kset m j) := by
  have hg : Tendsto (fun t : ℕ ↦ j - 1 + (m - 1) * t) atTop atTop :=
    tendsto_atTop_mono (fun t ↦ le_add_left (Nat.le_mul_of_pos_left t (by omega))) tendsto_id
  exact (tendsto_one_div_add_atTop_nhds_zero_nat.comp hg).isCompact_insert_range.isClosed

variable (m) in
/-- The formula describing the unscaled bridge. -/
def Bo : Set BS :=
  {q | q.1 ∈ NormInfinity.extension Ec ∧
    (∃ j ∈ Icc 1 (m - 1), q.2.1 = (j : ℝ) * (1 - q.1.2) ∧ q.2.2 ∈ Kset m j) ∧
    (q.2.2 = 0 → q.1 = 0 ∨ q.1 = c0) ∧ (q.2.2 ≠ 0 → q.1 ≠ 0)}

theorem isGδ_Bo (hm : 2 ≤ m) : IsGδ (Bo m) := by
  have hA : IsClosed {q : BS | q.1 ∈ NormInfinity.extension Ec} :=
    (NormInfinity.isClosed_extension isClosed_Ec).preimage continuous_fst
  have hB : IsClosed {q : BS | ∃ j ∈ Icc 1 (m - 1), q.2.1 = (j : ℝ) * (1 - q.1.2) ∧
      q.2.2 ∈ Kset m j} := by
    have heq : {q : BS | ∃ j ∈ Icc 1 (m - 1), q.2.1 = (j : ℝ) * (1 - q.1.2) ∧
        q.2.2 ∈ Kset m j} = ⋃ j ∈ Icc 1 (m - 1),
          ({q : BS | q.2.1 = (j : ℝ) * (1 - q.1.2)} ∩ {q : BS | q.2.2 ∈ Kset m j}) := by
      ext q; simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff, exists_prop]
    rw [heq]
    refine (Set.finite_Icc 1 (m - 1)).isClosed_biUnion fun j _ ↦ ?_
    exact (isClosed_eq (continuous_fst.comp continuous_snd)
      (continuous_const.mul (continuous_const.sub (continuous_snd.comp continuous_fst)))).inter
      ((isClosed_Kset hm j).preimage (continuous_snd.comp continuous_snd))
  have hC : IsGδ {q : BS | q.2.2 = 0 → q.1 = 0 ∨ q.1 = c0} := by
    have heq : {q : BS | q.2.2 = 0 → q.1 = 0 ∨ q.1 = c0} =
        {q : BS | q.2.2 ≠ 0} ∪ ({q : BS | q.1 = 0} ∪ {q : BS | q.1 = c0}) := by
      ext q; simp only [mem_ofPred_eq, mem_union]; tauto
    rw [heq]
    exact (isOpen_ne_fun (continuous_snd.comp continuous_snd) continuous_const).isGδ.union
      ((isClosed_eq continuous_fst continuous_const).union
        (isClosed_eq continuous_fst continuous_const)).isGδ
  have hD : IsGδ {q : BS | q.2.2 ≠ 0 → q.1 ≠ 0} := by
    have heq : {q : BS | q.2.2 ≠ 0 → q.1 ≠ 0} = {q : BS | q.2.2 = 0} ∪ {q : BS | q.1 ≠ 0} := by
      ext q; simp only [mem_ofPred_eq, mem_union]; tauto
    rw [heq]
    exact (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).isGδ.union
      (isOpen_ne_fun continuous_fst continuous_const).isGδ
  have heq : Bo m = {q : BS | q.1 ∈ NormInfinity.extension Ec} ∩
      {q : BS | ∃ j ∈ Icc 1 (m - 1), q.2.1 = (j : ℝ) * (1 - q.1.2) ∧
        q.2.2 ∈ Kset m j} ∩
      {q : BS | q.2.2 = 0 → q.1 = 0 ∨ q.1 = c0} ∩ {q : BS | q.2.2 ≠ 0 → q.1 ≠ 0} := by
    ext q; simp only [Bo, mem_ofPred_eq, mem_inter_iff, and_assoc]
  rw [heq]
  exact ((hA.isGδ.inter hB.isGδ).inter hC).inter hD

theorem bridge_eq (hm : 2 ≤ m) : bridge m = unsc m ⁻¹' Bo m := by
  have hc02 : c0.2 = 1 := by rw [c0_eq]
  ext b
  constructor
  · rintro ((rfl | ⟨j, hj, rfl⟩) | hb)
    · rw [mem_preimage, unsc_zero]
      refine ⟨Or.inr ⟨0, zero_mem_Ec, rfl⟩, ⟨1, ⟨le_rfl, by omega⟩, ?_, Or.inl rfl⟩,
        fun _ ↦ Or.inr rfl, fun h ↦ (h rfl).elim⟩
      simp [hc02]
    · rw [mem_preimage, unsc_endPt hm]
      exact ⟨Or.inl rfl, ⟨j, hj, by simp, Or.inl rfl⟩, fun _ ↦ Or.inl rfl,
        fun h ↦ (h rfl).elim⟩
    · obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hb
      rw [mem_preimage, unsc_floorPt hm]
      have hz : ((n : ℝ) + 1)⁻¹ ≠ 0 := by positivity
      refine ⟨Or.inr ⟨x, hx, rfl⟩, ⟨lab m n, lab_mem hm n, rfl, Or.inr ⟨n / (m - 1), ?_⟩⟩,
        fun h ↦ (hz h).elim, fun _ ↦ NormInfinity.embed_ne_zero x⟩
      have : lab m n - 1 + (m - 1) * (n / (m - 1)) = n := by
        unfold lab; rw [Nat.add_sub_cancel]; exact Nat.mod_add_div n (m - 1)
      simp only [this, one_div]
  · intro hb
    obtain ⟨hA, ⟨j, hj, hw, hK⟩, hC, hD⟩ := hb
    by_cases hz : (unsc m b).2.2 = 0
    · rcases hC hz with h0 | hc
      · -- an end
        have : unsc m b = unsc m (endPt m j) := by
          rw [unsc_endPt hm]
          refine Prod.ext h0 (Prod.ext ?_ hz)
          rw [hw, h0]; simp
        exact Or.inl (Or.inr ⟨j, hj, (unsc_injective hm this).symm⟩)
      · have : unsc m b = unsc m 0 := by
          rw [unsc_zero]
          refine Prod.ext hc (Prod.ext ?_ hz)
          rw [hw, hc, hc02]; simp
        exact Or.inl (Or.inl (unsc_injective hm this))
    · rcases hK with h0 | ⟨t, ht⟩
      · exact (hz h0).elim
      · obtain hA' | ⟨x, hx, hex⟩ := hA
        · exact (hD hz hA').elim
        set n := j - 1 + (m - 1) * t with hn
        have hlab : lab m n = j := by
          unfold lab
          rw [hn, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by have := hj.2; omega)]
          have := hj.1; omega
        have : unsc m b = unsc m (floorPt m n x) := by
          rw [unsc_floorPt hm, hlab]
          refine Prod.ext hex.symm (Prod.ext ?_ ?_)
          · rw [hw, ← hex]; rfl
          · rw [← ht]; simp only [hn, one_div]
        exact Or.inr (mem_iUnion.mpr ⟨n, x, hx, (unsc_injective hm this).symm⟩)

theorem isGδ_bridge (hm : 2 ≤ m) : IsGδ (bridge m) := by
  rw [bridge_eq hm]; exact (isGδ_Bo hm).preimage continuous_unsc

theorem isGδ_piece (hm : 2 ≤ m) : IsGδ (piece m) := by
  have h1 : epart '' Ec = {p : VP | p.2 = 0} ∩ Prod.fst ⁻¹' Ec := by
    ext ⟨x, b⟩
    simp only [epart, mem_image, Prod.mk.injEq, mem_inter_iff, mem_ofPred_eq, mem_preimage]
    constructor
    · rintro ⟨y, hy, rfl, rfl⟩; exact ⟨rfl, hy⟩
    · rintro ⟨rfl, hx⟩; exact ⟨x, hx, rfl, rfl⟩
  have h2 : bpart '' bridge m = {p : VP | p.1 = 0} ∩ Prod.snd ⁻¹' bridge m := by
    ext ⟨x, b⟩
    simp only [bpart, mem_image, Prod.mk.injEq, mem_inter_iff, mem_ofPred_eq, mem_preimage]
    constructor
    · rintro ⟨y, hy, rfl, rfl⟩; exact ⟨rfl, hy⟩
    · rintro ⟨rfl, hb⟩; exact ⟨b, hb, rfl, rfl⟩
  rw [piece, h1, h2]
  exact ((isClosed_eq continuous_snd continuous_const).inter
    (isClosed_Ec.preimage continuous_fst)).isGδ.union
    ((isClosed_eq continuous_fst continuous_const).isGδ.inter
      ((isGδ_bridge hm).preimage continuous_snd))

/-! ### Points of the piece -/

theorem epart_zero : epart 0 = (0 : VP) := rfl

theorem bpart_zero : bpart 0 = (0 : VP) := rfl

theorem epart_mem {x : L2} (hx : x ∈ Ec) : epart x ∈ piece m := Or.inl ⟨x, hx, rfl⟩

theorem bpart_mem {b : BS} (hb : b ∈ bridge m) : bpart b ∈ piece m := Or.inr ⟨b, hb, rfl⟩

theorem floor_mem {n : ℕ} {x : L2} (hx : x ∈ Ec) : bpart (floorPt m n x) ∈ piece m :=
  bpart_mem (Or.inr (mem_iUnion.mpr ⟨n, x, hx, rfl⟩))

theorem zero_mem_piece : (0 : VP) ∈ piece m := epart_mem zero_mem_Ec

theorem R_subset_piece : R m ⊆ piece m := by
  rintro _ ⟨b, hb, rfl⟩; exact bpart_mem (Rb_subset_bridge hb)

theorem zero_mem_R : (0 : VP) ∈ R m := ⟨0, zero_mem_Rb, rfl⟩

theorem ncard_R (hm : 2 ≤ m) : (R m).ncard = m := by
  rw [R, Set.ncard_image_of_injective _ (fun a b h ↦ congrArg Prod.snd h), ncard_Rb hm]

theorem norm_bpart (b : BS) : ‖bpart b‖ = ‖b‖ := by
  simp [bpart, Prod.norm_def]

theorem norm_epart (x : L2) : ‖epart x‖ = ‖x‖ := by
  simp [epart, Prod.norm_def]

theorem norm_le_of_mem_R (hm : 2 ≤ m) {p : VP} (hp : p ∈ R m) : ‖p‖ ≤ (m : ℝ)⁻¹ := by
  obtain ⟨b, hb, rfl⟩ := hp
  rw [norm_bpart]; exact norm_le_of_mem_Rb hm hb

/-- The three kinds of points of a piece. -/
theorem mem_piece_cases {p : VP} (hp : p ∈ piece m) :
    (∃ x ∈ Ec, p = epart x) ∨ (∃ b ∈ Rb m, p = bpart b) ∨
      ∃ n, ∃ x ∈ Ec, p = bpart (floorPt m n x) := by
  rcases hp with ⟨x, hx, rfl⟩ | ⟨b, hb | hb, rfl⟩
  · exact Or.inl ⟨x, hx, rfl⟩
  · exact Or.inr (Or.inl ⟨b, hb, rfl⟩)
  · obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hb
    exact Or.inr (Or.inr ⟨n, x, hx, rfl⟩)

theorem fst_mem_Ec {p : VP} (hp : p ∈ piece m) : p.1 ∈ Ec := by
  rcases hp with ⟨x, hx, rfl⟩ | ⟨b, -, rfl⟩
  · exact hx
  · exact zero_mem_Ec

theorem Rb_z {b : BS} (hb : b ∈ Rb m) : b.2.2 = 0 := by
  rcases hb with rfl | ⟨j, -, rfl⟩
  · rfl
  · exact endPt_z j

/-- The floor `n`, as a set of points of the piece. -/
def Fl (n : ℕ) : Set (piece m) := {p | p.val.2.2.2 = scale m * ((n : ℝ) + 1)⁻¹}

theorem mem_Fl_iff (hm : 2 ≤ m) {n : ℕ} {p : piece m} :
    p ∈ Fl n ↔ ∃ x ∈ Ec, p.val = bpart (floorPt m n x) := by
  have hs := (scale_pos hm).ne'
  constructor
  · intro h
    change p.val.2.2.2 = _ at h
    rcases mem_piece_cases p.property with ⟨x, -, hx⟩ | ⟨b, hb, hpb⟩ | ⟨n', x, hx, hpx⟩
    · rw [hx] at h
      simp only [epart, Prod.snd_zero] at h
      exact absurd h.symm (mul_ne_zero hs (by positivity))
    · rw [hpb] at h
      change b.2.2 = _ at h
      rw [Rb_z hb] at h
      exact absurd h.symm (mul_ne_zero hs (by positivity))
    · rw [hpx] at h
      change (floorPt m n' x).2.2 = _ at h
      rw [floorPt_z] at h
      have h' := mul_left_cancel₀ hs h
      have : (n' : ℝ) = n := by
        have h1 : (n' : ℝ) + 1 = n + 1 := inv_injective h'
        linarith
      rw [Nat.cast_injective this] at hpx
      exact ⟨x, hx, hpx⟩
  · rintro ⟨x, -, hx⟩
    change p.val.2.2.2 = _
    rw [hx]; exact floorPt_z n x

theorem isClopen_Fl (hm : 2 ≤ m) (n : ℕ) : IsClopen (Fl (m := m) n) := by
  have hz : Continuous fun p : piece m ↦ p.val.2.2.2 :=
    continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))
  refine ⟨isClosed_eq hz continuous_const, ?_⟩
  have heq : Fl (m := m) n = (fun p : piece m ↦ p.val.2.2.2) ⁻¹'
      {z | scale m * ((n : ℝ) + 2)⁻¹ < z ∧ z * n < scale m} := by
    have hs := scale_pos hm
    ext p
    simp only [mem_preimage, mem_ofPred_eq]
    constructor
    · intro h
      change p.val.2.2.2 = _ at h
      rw [h]
      refine ⟨mul_lt_mul_of_pos_left (inv_strictAnti₀ (by positivity) (by linarith)) hs, ?_⟩
      rw [mul_assoc]
      have : ((n : ℝ) + 1)⁻¹ * n < 1 := by
        rw [inv_mul_lt_iff₀ (by positivity)]; linarith
      nlinarith
    · rintro ⟨h1, h2⟩
      rcases mem_piece_cases p.property with ⟨x, -, hx⟩ | ⟨b, hb, hpb⟩ | ⟨n', x, hx, hpx⟩
      · rw [hx] at h1; simp only [epart, Prod.snd_zero] at h1
        exact absurd h1 (not_lt.mpr (by positivity))
      · rw [hpb] at h1; change scale m * _ < b.2.2 at h1; rw [Rb_z hb] at h1
        exact absurd h1 (not_lt.mpr (by positivity))
      · change p.val.2.2.2 = _
        rw [hpx] at h1 h2 ⊢
        change scale m * _ < (floorPt m n' x).2.2 at h1
        change (floorPt m n' x).2.2 * n < _ at h2
        change (floorPt m n' x).2.2 = _
        rw [floorPt_z] at h1 h2 ⊢
        have h1' := lt_of_mul_lt_mul_left h1 hs.le
        have h2' : ((n' : ℝ) + 1)⁻¹ * n < 1 := by
          have := h2; rw [mul_assoc] at this
          by_contra hc; push Not at hc; nlinarith
        rw [inv_lt_inv₀ (by positivity) (by positivity)] at h1'
        rw [inv_mul_lt_iff₀ (by positivity), mul_one] at h2'
        have : n' = n := by
          have a : n' < n + 1 := by exact_mod_cast (by linarith : (n' : ℝ) < n + 1)
          have b : n < n' + 1 := by exact_mod_cast h2'
          omega
        rw [this]
  rw [heq]
  exact (isOpen_lt continuous_const continuous_id |>.inter
    (isOpen_lt (continuous_id.mul continuous_const) continuous_const)).preimage hz

/-! ### Clopen sets of the piece from clopen sets of `E` -/

/-- The first coordinate of a point of the piece, as a point of `E`. -/
def gE (p : piece m) : CompleteErdosSpace := ⟨p.val.1, fst_mem_Ec p.property⟩

theorem continuous_gE : Continuous (gE (m := m)) :=
  (continuous_fst.comp continuous_subtypeVal).subtype_mk _

/-- The inclusion of `E` in the piece. -/
def eE (x : CompleteErdosSpace) : piece m := ⟨epart x.val, epart_mem x.property⟩

theorem continuous_eE : Continuous (eE (m := m)) :=
  ((continuous_id.prodMk continuous_const).comp continuous_subtypeVal).subtype_mk _

/-- The inclusion of `E` as the floor `n`. -/
def eF (n : ℕ) (x : CompleteErdosSpace) : piece m :=
  ⟨bpart (floorPt m n x.val), floor_mem x.property⟩

theorem continuous_eF (n : ℕ) : Continuous (eF (m := m) n) :=
  (((continuous_const.prodMk continuous_id).comp (continuous_floorPt n)).comp
    continuous_subtypeVal).subtype_mk _

/-- Recover the point of `E` from a floor point. -/
def rec (p : piece m) : L2 := NormInfinity.recover (unsc m p.val.2).1

theorem rec_floor (hm : 2 ≤ m) (n : ℕ) (x : L2) {h} :
    rec (⟨bpart (floorPt m n x), h⟩ : piece m) = x := by
  simp only [rec, bpart, unsc_floorPt hm, NormInfinity.recover_embed]

theorem continuousOn_rec (hm : 2 ≤ m) (n : ℕ) : ContinuousOn (rec (m := m)) (Fl n) := by
  intro p hp
  obtain ⟨x, -, hx⟩ := (mem_Fl_iff hm).mp hp
  have hne : ((unsc m p.val.2).1).2 ≠ 0 := by
    rw [hx]; change ((unsc m (floorPt m n x)).1).2 ≠ 0
    rw [unsc_floorPt hm]; exact (NormInfinity.height_pos x).ne'
  refine ContinuousAt.continuousWithinAt ?_
  have hc : Continuous fun q : piece m ↦ (unsc m q.val.2).1 :=
    continuous_fst.comp
      ((continuous_unsc (m := m)).comp (continuous_snd.comp continuous_subtypeVal))
  exact ContinuousAt.comp (g := NormInfinity.recover) (f := fun q : piece m ↦ (unsc m q.val.2).1)
    (x := p) (NormInfinity.continuousAt_recover hne) hc.continuousAt

theorem rec_mem_Ec (hm : 2 ≤ m) {n : ℕ} {p : piece m} (hp : p ∈ Fl n) : rec p ∈ Ec := by
  obtain ⟨x, hx, hpx⟩ := (mem_Fl_iff hm).mp hp
  have : p = ⟨bpart (floorPt m n x), floor_mem hx⟩ := Subtype.ext hpx
  rw [this, rec_floor hm]; exact hx

/-- A clopen set of `E`, placed on the floor `n`, is clopen in the piece. -/
theorem isClopen_floor_preimage (hm : 2 ≤ m) (n : ℕ) {T : Set CompleteErdosSpace}
    (hT : IsClopen T) : IsClopen (Fl (m := m) n ∩ rec ⁻¹' (Subtype.val '' T)) := by
  have hFl := isClopen_Fl (m := m) hm n
  constructor
  · exact (continuousOn_rec hm n).preimage_isClosed_of_isClosed hFl.isClosed
      (isClosed_Ec.isClosedEmbedding_subtypeVal.isClosedMap _ hT.isClosed)
  · obtain ⟨O, hO, hOT⟩ := isOpen_induced_iff.mp hT.isOpen
    have heq : Fl (m := m) n ∩ rec ⁻¹' (Subtype.val '' T) = Fl n ∩ rec ⁻¹' O := by
      ext p
      simp only [mem_inter_iff, mem_preimage, and_congr_right_iff]
      intro hp
      constructor
      · rintro ⟨y, hy, hyp⟩; rw [← hOT] at hy; rw [← hyp]; exact hy
      · intro hO'
        refine ⟨⟨rec p, rec_mem_Ec hm hp⟩, ?_, rfl⟩
        rw [← hOT]; exact hO'
    rw [heq]
    exact (continuousOn_rec hm n).isOpen_inter_preimage hFl.isOpen hO

/-! ### Facts about `E` -/

theorem exists_abs_lt (x : L2) {δ : ℝ} (hδ : 0 < δ) : ∃ n, |x n| < δ := by
  have hs : Summable fun n ↦ ‖x n‖ ^ (2 : ℝ) := by
    have := (lp.memℓp x).summable (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)
    simpa using this
  obtain ⟨n, hn⟩ := (hs.tendsto_atTop_zero.eventually
    (gt_mem_nhds (show (0 : ℝ) < δ ^ (2 : ℝ) by positivity))).exists
  refine ⟨n, ?_⟩
  rw [← Real.norm_eq_abs]
  exact (Real.rpow_lt_rpow_iff (norm_nonneg _) hδ.le (by norm_num)).mp hn

/-- Dyadic complete Erdős space has no isolated point. -/
theorem exists_ne_near_Ec {x : L2} (hx : x ∈ Ec) {δ : ℝ} (hδ : 0 < δ) :
    ∃ y ∈ Ec, y ≠ x ∧ ‖y - x‖ < δ := by
  obtain ⟨n, hn⟩ := exists_abs_lt x hδ
  by_cases h0 : x n = 0
  · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨x + lp.single 2 n ((1 / 2 : ℝ) ^ k), fun i ↦ ?_, fun h ↦ ?_, ?_⟩
    · by_cases hi : i = n
      · subst hi
        rw [lp.coeFn_add, Pi.add_apply, lp.single_apply_self, h0, zero_add]
        exact Or.inr ⟨k, rfl⟩
      · rw [lp.coeFn_add, Pi.add_apply, lp.single_apply_ne _ _ _ hi, add_zero]; exact hx i
    · have := congrArg (fun y : L2 ↦ y n) h
      simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply_self, h0, zero_add] at this
      exact (pow_ne_zero k (by norm_num : (1 / 2 : ℝ) ≠ 0)) this
    · rw [add_sub_cancel_left, lp.norm_single (by norm_num), Real.norm_of_nonneg (by positivity)]
      exact hk
  · refine ⟨x - lp.single 2 n (x n), fun i ↦ ?_, fun h ↦ ?_, ?_⟩
    · by_cases hi : i = n
      · subst hi
        rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, sub_self]
        exact Or.inl rfl
      · rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_ne _ _ _ hi, sub_zero]; exact hx i
    · have := congrArg (fun y : L2 ↦ y n) h
      simp only [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, sub_self] at this
      exact h0 this.symm
    · rw [sub_sub_cancel_left, norm_neg, lp.norm_single (by norm_num), Real.norm_eq_abs]
      exact hn

/-- A clopen subset of `E` containing `0` has points of every size. -/
theorem exists_norm_gt_of_isClopen_E {U : Set CompleteErdosSpace} (hU : IsClopen U)
    (h0 : (0 : CompleteErdosSpace) ∈ U) (C : ℝ) : ∃ x ∈ U, C < ‖x.val‖ := by
  obtain ⟨x, hx, hC⟩ := CompleteErdosSpace.exists_norm_gt_of_isClopen hU ⟨0, h0⟩ C
  exact ⟨x, hx, hC⟩

/-! ### Estimates on the bridge -/

theorem bpart_sub (b c : BS) : bpart b - bpart c = bpart (b - c) := by
  simp [bpart]

theorem lab_eq (hm : 2 ≤ m) {j : ℕ} (hj : j ∈ Icc 1 (m - 1)) (t : ℕ) :
    lab m (j - 1 + (m - 1) * t) = j := by
  unfold lab
  rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by have := hj.2; omega)]
  have := hj.1; omega

theorem norm_floorPt_zero (hm : 2 ≤ m) (n : ℕ) :
    ‖floorPt m n 0‖ = scale m * ((n : ℝ) + 1)⁻¹ := by
  have hv : ((NormInfinity.embed (0 : L2) - c0, (lab m n : ℝ) * (1 - NormInfinity.height (0 : L2)),
      ((n : ℝ) + 1)⁻¹) : BS) = (0, 0, ((n : ℝ) + 1)⁻¹) := by
    simp [c0, NormInfinity.height]
  rw [floorPt, hv, norm_smul, Real.norm_of_nonneg (scale_pos hm).le]
  congr 1
  simp only [Prod.norm_def, norm_zero]
  rw [Real.norm_of_nonneg (by positivity)]
  simp only [max_eq_right (show (0 : ℝ) ≤ ((n : ℝ) + 1)⁻¹ by positivity)]

theorem norm_floorPt_sub_endPt (hm : 2 ≤ m) {n j : ℕ} (hlab : lab m n = j) (hjm : j ≤ m)
    (x : L2) : ‖floorPt m n x - endPt m j‖ ≤
      scale m * (m * NormInfinity.height x + ((n : ℝ) + 1)⁻¹) := by
  have hv : ((NormInfinity.embed x - c0, (lab m n : ℝ) * (1 - NormInfinity.height x),
      ((n : ℝ) + 1)⁻¹) : BS) - (-c0, (j : ℝ), 0) =
      (NormInfinity.embed x, -((j : ℝ) * NormInfinity.height x), ((n : ℝ) + 1)⁻¹) := by
    rw [hlab]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp
    · simp only [Prod.snd_sub, Prod.fst_sub]; ring
    · simp
  rw [floorPt, endPt, ← smul_sub, hv, norm_smul, Real.norm_of_nonneg (scale_pos hm).le]
  refine mul_le_mul_of_nonneg_left ?_ (scale_pos hm).le
  have hg := (NormInfinity.height_pos x).le
  have hjm' : (j : ℝ) ≤ m := by exact_mod_cast hjm
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
  have hn : (0 : ℝ) ≤ ((n : ℝ) + 1)⁻¹ := by positivity
  refine (norm_prod_le_iff).mpr ⟨?_, (norm_prod_le_iff).mpr ⟨?_, ?_⟩⟩
  · rw [NormInfinity.norm_embed]; nlinarith
  · rw [norm_neg, Real.norm_of_nonneg (by positivity)]; nlinarith
  · rw [Real.norm_of_nonneg hn]; nlinarith

/-! ### The points of the piece -/

/-- The root of the piece. -/
def pt0 : piece m := ⟨0, zero_mem_piece⟩

/-- An end of the piece. -/
def ptEnd (j : ℕ) (hj : j ∈ Icc 1 (m - 1)) : piece m :=
  ⟨bpart (endPt m j), bpart_mem (Rb_subset_bridge (Or.inr ⟨j, hj, rfl⟩))⟩

/-- Far points of the floors heading to an end approach it. -/
theorem exists_floor_near_end (hm : 2 ≤ m) {j : ℕ} (hj : j ∈ Icc 1 (m - 1)) {δ : ℝ}
    (hδ : 0 < δ) (N : ℕ) : ∃ n, N ≤ n ∧ lab m n = j ∧ scale m * ((n : ℝ) + 1)⁻¹ < δ ∧
      ∀ x : L2, (2 * scale m * m / δ) < ‖x‖ →
        dist (bpart (floorPt m n x)) (bpart (endPt m j)) < δ := by
  have hs := scale_pos hm
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  obtain ⟨t, ht⟩ := exists_nat_one_div_lt (show 0 < δ / 2 / scale m by positivity)
  refine ⟨j - 1 + (m - 1) * (t + N), ?_, lab_eq hm hj _, ?_, fun x hx ↦ ?_⟩
  · nlinarith [show 1 ≤ m - 1 by omega]
  all_goals
    have htn : (t : ℝ) ≤ ((j - 1 + (m - 1) * (t + N) : ℕ) : ℝ) := by
      exact_mod_cast (show t ≤ j - 1 + (m - 1) * (t + N) by nlinarith [show 1 ≤ m - 1 by omega])
    have hinv : (((j - 1 + (m - 1) * (t + N) : ℕ) : ℝ) + 1)⁻¹ ≤ 1 / ((t : ℝ) + 1) := by
      rw [one_div]; exact inv_anti₀ (by positivity) (by linarith)
    have hsmall : scale m * (((j - 1 + (m - 1) * (t + N) : ℕ) : ℝ) + 1)⁻¹ < δ / 2 := by
      calc scale m * _ ≤ scale m * (1 / ((t : ℝ) + 1)) := mul_le_mul_of_nonneg_left hinv hs.le
        _ < scale m * (δ / 2 / scale m) := mul_lt_mul_of_pos_left ht hs
        _ = δ / 2 := by field_simp
  · linarith
  · rw [dist_eq_norm, bpart_sub, norm_bpart]
    refine lt_of_le_of_lt (norm_floorPt_sub_endPt hm (lab_eq hm hj _)
      (by have := hj.2; omega) x) ?_
    have hg : NormInfinity.height x < δ / (2 * scale m * m) := by
      rw [NormInfinity.height]
      have hpos : 0 < 2 * scale m * m / δ := by positivity
      rw [inv_lt_comm₀ (by positivity) (by positivity), inv_div]
      linarith [norm_nonneg x]
    have : scale m * (m * NormInfinity.height x) < δ / 2 := by
      calc scale m * (m * NormInfinity.height x) < scale m * (m * (δ / (2 * scale m * m))) := by
            gcongr
        _ = δ / 2 := by field_simp
    rw [mul_add]; linarith

/-! ### Separation and inseparability in the piece -/

theorem eq_epart_of_fst_ne_zero {p : VP} (hp : p ∈ piece m) (h : p.1 ≠ 0) : p = epart p.1 := by
  rcases hp with ⟨x, -, rfl⟩ | ⟨b, -, rfl⟩
  · rfl
  · exact (h rfl).elim

theorem dist_bpart (b c : BS) : dist (bpart b) (bpart c) = dist b c := by
  rw [dist_eq_norm, dist_eq_norm, bpart_sub, norm_bpart]

theorem dist_epart (x y : L2) : dist (epart x) (epart y) = dist x y := by
  have : epart x - epart y = epart (x - y) := by simp [epart]
  rw [dist_eq_norm, dist_eq_norm, this, norm_epart]

theorem rec_of_eq (hm : 2 ≤ m) {n : ℕ} {x : L2} (hx : x ∈ Ec) {p : piece m}
    (hp : p.val = bpart (floorPt m n x)) : rec p = x := by
  have : p = ⟨bpart (floorPt m n x), floor_mem hx⟩ := Subtype.ext hp
  rw [this, rec_floor hm]

/-- A point of the piece outside the marker is separated from every other point. -/
theorem sep_aux (hm : 2 ≤ m) {p q : piece m} (hp : p.val ∉ R m) (hpq : p ≠ q) :
    ∃ S : Set (piece m), IsClopen S ∧ p ∈ S ∧ q ∉ S := by
  rcases mem_piece_cases p.property with ⟨x, hx, hpx⟩ | ⟨b, hb, hpb⟩ | ⟨n, x, hx, hpx⟩
  · by_cases hgq : gE p = gE q
    · exfalso
      have hx0 : p.val.1 ≠ 0 := by
        intro h0
        apply hp
        refine ⟨0, zero_mem_Rb, ?_⟩
        rw [hpx] at h0 ⊢
        change x = 0 at h0
        rw [h0]; rfl
      have hq0 : q.val.1 = p.val.1 := (congrArg Subtype.val hgq).symm
      apply hpq
      apply Subtype.ext
      rw [eq_epart_of_fst_ne_zero p.property hx0,
        eq_epart_of_fst_ne_zero q.property (hq0 ▸ hx0), hq0]
    · obtain ⟨T, hT, hpT, hqT⟩ := exists_isClopen_of_totally_separated (α := CompleteErdosSpace) hgq
      exact ⟨gE ⁻¹' T, hT.preimage continuous_gE, hpT, hqT⟩
  · exact (hp ⟨b, hb, hpb.symm⟩).elim
  · have hpF : p ∈ Fl n := (mem_Fl_iff hm).mpr ⟨x, hx, hpx⟩
    by_cases hqF : q ∈ Fl n
    · obtain ⟨y, hy, hqy⟩ := (mem_Fl_iff hm).mp hqF
      have hxy : (⟨x, hx⟩ : CompleteErdosSpace) ≠ ⟨y, hy⟩ := by
        intro h
        apply hpq
        apply Subtype.ext
        rw [hpx, hqy, show x = y from congrArg Subtype.val h]
      obtain ⟨T, hT, hxT, hyT⟩ := exists_isClopen_of_totally_separated (α := CompleteErdosSpace) hxy
      refine ⟨_, isClopen_floor_preimage hm n hT, ⟨hpF, ⟨x, hx⟩, hxT, (rec_of_eq hm hx hpx).symm⟩,
        ?_⟩
      rintro ⟨-, z, hzT, hz⟩
      rw [rec_of_eq hm hy hqy] at hz
      have : z = ⟨y, hy⟩ := Subtype.ext hz
      exact hyT (this ▸ hzT)
    · exact ⟨Fl n, isClopen_Fl hm n, hpF, hqF⟩

/-- Two points of the piece, not both in the marker, are separated by a clopen set. -/
theorem sep (hm : 2 ≤ m) {p q : piece m} (hpq : p ≠ q) (hR : ¬(p.val ∈ R m ∧ q.val ∈ R m)) :
    ∃ S : Set (piece m), IsClopen S ∧ p ∈ S ∧ q ∉ S := by
  by_cases hp : p.val ∈ R m
  · obtain ⟨S, hS, hqS, hpS⟩ := sep_aux hm (fun hq ↦ hR ⟨hp, hq⟩) (Ne.symm hpq)
    exact ⟨Sᶜ, hS.compl, hpS, fun h ↦ h hqS⟩
  · exact sep_aux hm hp hpq

/-- Every clopen set of the piece containing the root contains every end. -/
theorem mem_of_isClopen_of_pt0_mem (hm : 2 ≤ m) {S : Set (piece m)} (hS : IsClopen S)
    (h0 : pt0 ∈ S) {j : ℕ} (hj : j ∈ Icc 1 (m - 1)) : ptEnd j hj ∈ S := by
  by_contra hjS
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hS.isOpen pt0 h0
  obtain ⟨δ, hδ, hball'⟩ := Metric.isOpen_iff.mp hS.compl.isOpen _ hjS
  obtain ⟨n, -, -, hsmall, hnear⟩ := exists_floor_near_end hm hj (lt_min hε hδ) 0
  have hT : IsClopen (eF (m := m) n ⁻¹' S) := hS.preimage (continuous_eF n)
  have h0T : (0 : CompleteErdosSpace) ∈ eF (m := m) n ⁻¹' S := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (bpart (floorPt m n 0)) 0 < ε
    rw [dist_zero_right, norm_bpart, norm_floorPt_zero hm]
    exact hsmall.trans_le (min_le_left _ _)
  obtain ⟨x, hxT, hx⟩ := exists_norm_gt_of_isClopen_E hT h0T (2 * scale m * m / min ε δ)
  refine hball' ?_ hxT
  rw [Metric.mem_ball, Subtype.dist_eq]
  exact (hnear x.val hx).trans_le (min_le_right _ _)

theorem eq_pt0_or_ptEnd {p : piece m} (hp : p.val ∈ R m) :
    p = pt0 ∨ ∃ j, ∃ hj : j ∈ Icc 1 (m - 1), p = ptEnd j hj := by
  obtain ⟨b, hb, hpb⟩ := hp
  rcases hb with rfl | ⟨j, hj, rfl⟩
  · exact Or.inl (Subtype.ext hpb.symm)
  · exact Or.inr ⟨j, hj, Subtype.ext hpb.symm⟩

/-- Points of the marker are not separated by clopen sets. -/
theorem insep (hm : 2 ≤ m) {p q : piece m} (hp : p.val ∈ R m) (hq : q.val ∈ R m)
    {S : Set (piece m)} (hS : IsClopen S) (hpS : p ∈ S) : q ∈ S := by
  have h0 : pt0 ∈ S := by
    rcases eq_pt0_or_ptEnd hp with rfl | ⟨j, hj, rfl⟩
    · exact hpS
    · by_contra h0
      exact mem_of_isClopen_of_pt0_mem hm hS.compl h0 hj hpS
  rcases eq_pt0_or_ptEnd hq with rfl | ⟨j, hj, rfl⟩
  · exact h0
  · exact mem_of_isClopen_of_pt0_mem hm hS h0 hj

/-! ### The piece has no isolated points and is separable -/

theorem exists_ne_near_epart {x : L2} (hx : x ∈ Ec) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q ∈ piece m, q ≠ epart x ∧ dist q (epart x) < δ := by
  obtain ⟨y, hy, hyx, hd⟩ := exists_ne_near_Ec hx hδ
  refine ⟨epart y, epart_mem hy, fun h ↦ hyx (congrArg Prod.fst h), ?_⟩
  rw [dist_epart, dist_eq_norm]; exact hd

/-- The piece has no isolated points. -/
theorem exists_ne_near (hm : 2 ≤ m) {p : VP} (hp : p ∈ piece m) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q ∈ piece m, q ≠ p ∧ dist q p < δ := by
  rcases mem_piece_cases hp with ⟨x, hx, rfl⟩ | ⟨b, hb, rfl⟩ | ⟨n, x, hx, rfl⟩
  · exact exists_ne_near_epart hx hδ
  · rcases hb with rfl | ⟨j, hj, rfl⟩
    · exact exists_ne_near_epart zero_mem_Ec hδ
    · obtain ⟨n, -, -, -, hnear⟩ := exists_floor_near_end hm hj hδ 0
      obtain ⟨x, -, hx⟩ := exists_norm_gt_of_isClopen_E isClopen_univ (mem_univ 0)
        (2 * scale m * m / δ)
      refine ⟨bpart (floorPt m n x.val), floor_mem x.property, fun h ↦ ?_, hnear _ hx⟩
      have h' := congrArg (fun v : VP ↦ v.2.2.2) h
      simp only [bpart] at h'
      rw [floorPt_z, endPt_z] at h'
      exact (mul_ne_zero (scale_pos hm).ne' (by positivity)) h'
  · obtain ⟨η, hη, hcont⟩ := Metric.continuous_iff.mp (continuous_floorPt (m := m) n) x δ hδ
    obtain ⟨y, hy, hyx, hd⟩ := exists_ne_near_Ec hx hη
    refine ⟨bpart (floorPt m n y), floor_mem hy, fun h ↦ hyx ?_, ?_⟩
    · exact floorPt_injective hm n (congrArg Prod.snd h)
    · rw [dist_bpart]; exact hcont y (by rw [dist_eq_norm]; exact hd)

theorem isSeparable_Ec : IsSeparable Ec := by
  have hE : Ec = range (Subtype.val : CompleteErdosSpace → L2) := by
    ext x; simp [Ec]
  let : SeparableSpace {x : L2 // ∀ n, x n ∈ dyadicValues} :=
    (inferInstance : SeparableSpace CompleteErdosSpace)
  rw [hE]
  exact isSeparable_range continuous_subtypeVal

theorem isSeparable_piece : IsSeparable (piece m) := by
  have hRb : (Rb m).Countable := ((Set.finite_Icc 1 (m - 1)).image _).insert 0 |>.countable
  refine (isSeparable_Ec.image (continuous_id.prodMk continuous_const)).union
    ((hRb.isSeparable.union (IsSeparable.iUnion fun n ↦
      isSeparable_Ec.image (continuous_floorPt n))).image
      (continuous_const.prodMk continuous_id))

/-! ### A clopen set of the piece -/

theorem eq_one_of_lt {t : ℝ} (ht : t ∈ dyadicValues) (h : 3 / 4 < t) : t = 1 := by
  rcases ht with rfl | ⟨k, rfl⟩
  · norm_num at h
  · rcases k with _ | k
    · simp
    · have : (1 / 2 : ℝ) ^ (k + 1) ≤ 1 / 2 :=
        pow_le_of_le_one (by norm_num) (by norm_num) (Nat.succ_ne_zero k)
      linarith

/-- The points of the piece whose first Erdős coordinate is `1` form a clopen set. -/
theorem isClopen_coordOne : IsClopen {p : piece m | p.val.1 0 = 1} := by
  have hc : Continuous fun p : piece m ↦ p.val.1 0 :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 0).continuous.comp (continuous_fst.comp continuous_subtypeVal)
  refine ⟨isClosed_eq hc continuous_const, ?_⟩
  have : {p : piece m | p.val.1 0 = 1} = (fun p : piece m ↦ p.val.1 0) ⁻¹' Ioi (3 / 4) := by
    ext p
    simp only [mem_ofPred_eq, mem_preimage, mem_Ioi]
    constructor
    · intro h; rw [h]; norm_num
    · exact eq_one_of_lt (fst_mem_Ec p.property 0)
  rw [this]
  exact isOpen_Ioi.preimage hc

end TopologyByExample.MarkerPiece
