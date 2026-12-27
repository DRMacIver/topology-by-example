/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedSets
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith

/-!
# A cone of weighted compact subsets

At height t take the compact sets containing a fixed basepoint and
satisfying the finite-subset bounds at t. Collapse the level t = 1
to an apex. Allowing negative heights adds an interval attached at
height zero. Before the collapse the levels increase with t, so
moving each point vertically towards the apex contracts the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval BoundedContinuousFunction

namespace TopologyByExample.WeightedSubsetCone

open WeightedSets

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X} {m : ℝ}

/-- The allowed pairs of height and compact set before collapsing the upper level. -/
def domain (p : X) (m : ℝ) : Set (ℝ × Compacts X) :=
  {a | a.1 ∈ Icc m 1 ∧ p ∈ a.2 ∧ Fits p (a.2 : Set X) a.1}

theorem compact_domain (p : X) (m : ℝ) : IsCompact (domain p m) := by
  have hc : IsClosed {a : ℝ × Compacts X | p ∈ a.2} := by
    simpa [singleton_subset_iff] using
      (Compacts.isClosed_supersets {p}).preimage (continuous_snd (X := ℝ))
  have hk := (isCompact_Icc (a := m) (b := 1)).prod (isCompact_univ (X := Compacts X))
  convert hk.inter_right (hc.inter (isClosed_fits p)) using 1
  ext a
  simp [domain]

/-- Ambient metric space for the cone. -/
abbrev Ambient := ℝ × (ℕ →ᵇ ℝ)

/-- Fix an embedding of the hyperspace in a normed space. -/
def coordinates (X : Type*) [MetricSpace X] [CompactSpace X] : Compacts X → ℕ →ᵇ ℝ :=
  (exists_embedding_l_infty (Compacts X)).choose

theorem embedding_coordinates : IsEmbedding (coordinates X) :=
  (exists_embedding_l_infty (Compacts X)).choose_spec

/-- Suppress the compact set at the apex. -/
def encode (a : ℝ × Compacts X) : Ambient := (a.1, (1 - a.1) • coordinates X a.2)

theorem continuous_encode : Continuous (encode (X := X)) :=
  continuous_fst.prodMk ((continuous_const.sub continuous_fst).smul
    (embedding_coordinates.continuous.comp continuous_snd))

/-- The space with heights ranging from m to one. -/
abbrev Space (p : X) (m : ℝ) := ↥(encode '' domain p m)

theorem compactSpace (p : X) (m : ℝ) : CompactSpace (Space p m) :=
  isCompact_iff_compactSpace.mp ((compact_domain p m).image continuous_encode)

/-- The quotient map identifying the entire upper level. -/
def place (a : domain p m) : Space p m := ⟨encode a.val, mem_image_of_mem _ a.property⟩

theorem continuous_place : Continuous (place (p := p) (m := m)) :=
  (continuous_encode.comp continuous_subtypeVal).subtype_mk _

theorem surjective_place : Surjective (place (p := p) (m := m)) := by
  rintro ⟨_, a, ha, rfl⟩
  exact ⟨⟨a, ha⟩, rfl⟩

/-- Height in the cone. -/
def height (x : Space p m) := x.val.1

theorem continuous_height : Continuous (height (p := p) (m := m)) :=
  continuous_fst.comp continuous_subtypeVal

/-- The compact set at a point below the apex, chosen arbitrarily at the apex. -/
def support (x : Space p m) : Compacts X := x.property.choose.2

theorem data (x : Space p m) : height x ∈ Icc m 1 ∧ p ∈ support x ∧
    Fits p (support x : Set X) (height x) ∧
    x.val.2 = (1 - height x) • coordinates X (support x) := by
  have hd := x.property.choose_spec.1
  have he := x.property.choose_spec.2
  have hh : x.property.choose.1 = height x := congrArg Prod.fst he
  rw [← hh]
  exact ⟨hd.1, hd.2.1, hd.2.2, congrArg Prod.snd he.symm⟩

theorem support_eq {x : Space p m} {K : Compacts X} (h : height x < 1)
    (he : x.val.2 = (1 - height x) • coordinates X K) : support x = K := by
  apply embedding_coordinates.injective
  rw [← inv_smul_smul₀ (sub_pos.mpr h).ne' (coordinates X (support x)),
    ← (data x).2.2.2, he, inv_smul_smul₀ (sub_pos.mpr h).ne']

/-- The support varies continuously along any continuous map avoiding the apex. -/
theorem continuous_support {T : Type*} [TopologicalSpace T] {f : T → Space p m}
    (hf : Continuous f) (h : ∀ t, height (f t) < 1) :
    Continuous (fun t ↦ support (f t)) := by
  apply embedding_coordinates.continuous_iff.mpr
  have he : coordinates X ∘ (fun t ↦ support (f t)) =
      fun t ↦ (1 - height (f t))⁻¹ • (f t).val.2 := by
    funext t
    rw [(data (f t)).2.2.2, inv_smul_smul₀ (sub_pos.mpr (h t)).ne']
    rfl
  rw [he]
  exact ((continuous_const.sub (continuous_height.comp hf)).inv₀
    (fun t ↦ (sub_pos.mpr (h t)).ne')).smul (continuous_snd.comp (continuous_subtypeVal.comp hf))

/-- The vertical segment with support reduced to the basepoint. -/
def spine (p : X) (t : ℝ) (ht : t ∈ Icc m 1) : Space p m :=
  place ⟨(t, {p}), ht, by simp, fits_singleton p t⟩

theorem height_spine (p : X) (t : ℝ) (ht : t ∈ Icc m 1) : height (spine p t ht) = t := rfl

theorem support_spine (p : X) (t : ℝ) (ht : t ∈ Icc m 1) (h : t < 1) :
    support (spine p t ht) = {p} :=
  support_eq h rfl

theorem eq_spine (x : Space p m) {t : ℝ} {ht : t ∈ Icc m 1} (h : height x = t)
    (hs : support x = {p}) : x = spine p t ht := by
  apply Subtype.ext
  refine Prod.ext h ?_
  rw [(data x).2.2.2, hs, h]
  rfl

theorem nontrivial (p : X) (hm : m < 1) : Nontrivial (Space p m) :=
  ⟨spine p m (left_mem_Icc.mpr hm.le), spine p 1 (right_mem_Icc.mpr hm.le),
    fun h ↦ hm.ne (congrArg height h)⟩

/-- The open part unchanged by adding an interval below level zero. -/
def upper (p : X) (m : ℝ) := {x : Space p m | 0 < height x}

theorem isOpen_upper (p : X) (m : ℝ) : IsOpen (upper p m) :=
  isOpen_lt continuous_const continuous_height

theorem upper_mem {n : ℝ} (hn : n ≤ 0) (x : upper p m) :
    x.val.val ∈ encode '' domain p n := by
  have h := data x.val
  exact ⟨(height x.val, support x.val), ⟨⟨hn.trans x.property.le, h.1.2⟩, h.2.1, h.2.2.1⟩,
    Prod.ext rfl h.2.2.2.symm⟩

/-- Changing the lower height bound below zero preserves the positive part
of the cone, point for point. -/
def upperHomeomorph (p : X) {n : ℝ} (hm : m ≤ 0) (hn : n ≤ 0) :
    upper p m ≃ₜ upper p n where
  toFun x := ⟨⟨x.val.val, upper_mem hn x⟩, x.property⟩
  invFun x := ⟨⟨x.val.val, upper_mem hm x⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun :=
    ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  continuous_invFun :=
    ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _).subtype_mk _

private theorem rise_mem (x : Space p m) (u : I) :
    (1 - (1 - u.val) * (1 - height x), (1 - u.val) • x.val.2) ∈ encode '' domain p m := by
  let r := 1 - (1 - u.val) * (1 - height x)
  have hn := sub_nonneg.mpr (data x).1.2
  have hle : height x ≤ r := by
    unfold r
    linarith only [mul_nonneg u.property.1 hn]
  have hr : r ≤ 1 := sub_le_self _ (mul_nonneg (sub_nonneg.mpr u.property.2) hn)
  refine ⟨(r, support x), ⟨⟨(data x).1.1.trans hle, hr⟩,
    (data x).2.1, (data x).2.2.1.mono hle⟩, Prod.ext rfl ?_⟩
  change (1 - r) • coordinates X (support x) = (1 - u.val) • x.val.2
  rw [(data x).2.2.2, smul_smul, show 1 - r = _ from sub_sub_cancel _ _]

/-- Increasing heights contracts the entire space, including any added interval. -/
theorem contractible (p : X) (hm : m ≤ 1) : ContractibleSpace (Space p m) := by
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨spine p 1 (right_mem_Icc.mpr hm), ⟨{
      toFun := fun z ↦ ⟨_, rise_mem z.2 z.1⟩
      continuous_toFun := ?_
      map_zero_left := fun x ↦ ?_
      map_one_left := fun x ↦ ?_ }⟩⟩
  · have hu : Continuous (fun z : I × Space p m ↦ 1 - z.1.val) :=
      continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
    exact ((continuous_const.sub (hu.mul (continuous_const.sub
      (continuous_height.comp continuous_snd)))).prodMk
        (hu.smul (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))).subtype_mk _
  · apply Subtype.ext
    change (1 - (1 - (0 : I).val) * (1 - height x), (1 - (0 : I).val) • x.val.2) = x.val
    simp [height]
  · apply Subtype.ext
    change (1 - (1 - (1 : I).val) * (1 - height x), (1 - (1 : I).val) • x.val.2) =
      encode (1, ({p} : Compacts X))
    simp [encode]

/-- The cone is a contractible compact metrizable space, with more than one point
when heights below one are allowed. -/
theorem compact_metrizable_contractible (p : X) (hm : m ≤ 1) :
    CompactSpace (Space p m) ∧ MetrizableSpace (Space p m) ∧
      ContractibleSpace (Space p m) ∧ (m < 1 → Nontrivial (Space p m)) :=
  ⟨compactSpace p m, inferInstance, contractible p hm, nontrivial p⟩

end TopologyByExample.WeightedSubsetCone
