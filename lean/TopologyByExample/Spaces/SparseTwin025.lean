/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Pairing
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Order.Filter.Curry
import Mathlib.Order.Hom.Set
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# `TopologyByExample.Spaces.SparseTwin025`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
section _Consolidated_001

/-!
# TBE-OP-4925: a compact T₁ space whose homeomorphism group is not compact-open topological

We disprove `ImplicationCompactT1CompactOpenHomeoGroup`: the Hausdorff hypothesis cannot be
weakened to T₁ in Arens's theorem `HomeoGroups.compact_t2_compactOpenHomeoGroup`. The space is
the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose neighbourhoods contain
all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose neighbourhoods are
cofinite. It is compact and T₁. Translating row `n` by one step is a homeomorphism `fₙ`, and
`fₙ` tends to the identity in the compact-open topology as `n → ∞`, but `fₙ⁻¹` never maps the
compact open half grid `{apex} ∪ ℕ × ℕ` into itself, so inversion is not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
public section

open Set Filter Topology

namespace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

/-- A compact `T₁` space whose homeomorphism group fails compact-open inversion continuity. -/
public inductive Point where
  | apex
  | infinity
  | cell (row : ℕ) (column : ℤ)
  deriving DecidableEq

open Point

/-- The half-grid `{apex} ∪ ℕ × ℕ`. -/
public def half : Set Point := ofPred fun
  | apex => True
  | infinity => False
  | cell _ j => 0 ≤ j

public instance : TopologicalSpace Point where
  IsOpen U := (infinity ∈ U → Uᶜ.Finite) ∧ (apex ∈ U → (half \ U).Finite)
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    constructor
    · intro ⟨hu, hv⟩
      simpa only [compl_inter] using (hU.1 hu).union (hV.1 hv)
    · intro ⟨hu, hv⟩
      exact ((hU.2 hu).union (hV.2 hv)).subset (by grind)
  isOpen_sUnion F hF := by
    constructor
    · rintro ⟨U, hUF, hi⟩
      exact ((hF U hUF).1 hi).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hUF))
    · rintro ⟨U, hUF, ha⟩
      exact ((hF U hUF).2 ha).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUF))

public instance : T1Space Point where
  t1 x := isOpen_compl_iff.mp
    ⟨fun _ ↦ by simp, fun _ ↦ (finite_singleton x).subset (by grind)⟩

private theorem half_open : IsOpen half := ⟨False.elim, fun _ ↦ by simp⟩

/-- A point whose neighborhoods miss only finitely many points of a set makes it compact. -/
private theorem compact_of_cofinite_at {K : Set Point} {p : Point} (hp : p ∈ K)
    (h : ∀ U : Set Point, IsOpen U → p ∈ U → (K \ U).Finite) : IsCompact K := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
  obtain ⟨t, ht⟩ := (h _ (ho i) hi).isCompact.elim_finite_subcover U ho
    ((sdiff_subset : K \ U i ⊆ K).trans hcov)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., hxi⟩
  · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

public instance : CompactSpace Point :=
  ⟨compact_of_cofinite_at (mem_univ infinity) fun U hU hi ↦ by
    simpa only [← compl_eq_univ_sdiff] using hU.1 hi⟩

private theorem half_compact : IsCompact half :=
  compact_of_cofinite_at (p := apex) trivial fun _ hU ha ↦ hU.2 ha

private theorem isolated_compact_finite {K : Set Point} (hK : IsCompact K)
    (hi : infinity ∉ K) (ha : apex ∉ K) : K.Finite := by
  apply hK.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  have hxo : IsOpen ({x} : Set Point) :=
    ⟨fun h ↦ (hi (mem_singleton_iff.mp h ▸ hx)).elim,
      fun h ↦ (ha (mem_singleton_iff.mp h ▸ hx)).elim⟩
  exact ⟨{x}, hxo, by simp [hx]⟩

private def shift (n : ℕ) (d : ℤ) : Point → Point
  | apex => apex
  | infinity => infinity
  | cell i j => cell i (if i = n then j + d else j)

private def rowEquiv (n : ℕ) (d : ℤ) : Point ≃ Point where
  toFun := shift n d
  invFun := shift n (-d)
  left_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all
  right_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all

private theorem shift_half (n : ℕ) : MapsTo (shift n 1) half half := by
  intro x hx
  cases x with
  | apex => trivial
  | infinity => exact hx
  | cell i j =>
    change 0 ≤ j at hx
    change 0 ≤ (if i = n then j + 1 else j)
    split <;> omega

private theorem continuous_shift (n : ℕ) (d : ℤ) (hd : d = 1 ∨ d = -1) :
    Continuous (shift n d) := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro hi
    exact (hU.1 hi).preimage (rowEquiv n d).injective.injOn
  · intro ha
    have hfin := (hU.2 ha).preimage (rowEquiv n d).injective.injOn
    apply (hfin.insert (cell n 0)).subset
    rintro x ⟨hx, hxu⟩
    by_cases hs : shift n d x ∈ half
    · exact Or.inr ⟨hs, hxu⟩
    · left
      cases x with
      | apex => contradiction
      | infinity => contradiction
      | cell i j =>
        change 0 ≤ j at hx
        change ¬ 0 ≤ (if i = n then j + d else j) at hs
        split at hs <;> simp_all; omega

private def motion (n : ℕ) : Point ≃ₜ Point where
  toEquiv := rowEquiv n 1
  continuous_toFun := continuous_shift n 1 (Or.inl rfl)
  continuous_invFun := continuous_shift n (-1) (Or.inr rfl)

/-- All sufficiently late row translations fix a given finite set pointwise. -/
private theorem eventually_fix {F : Set Point} (hf : F.Finite) :
    ∀ᶠ n in atTop, ∀ x ∈ F, motion n x = x := by
  apply hf.eventually_all.mpr
  rintro (_ | _ | ⟨i, j⟩) _
  · exact Eventually.of_forall fun _ ↦ rfl
  · exact Eventually.of_forall fun _ ↦ rfl
  · filter_upwards [eventually_gt_atTop i] with n hn
    change cell i (if i = n then j + 1 else j) = cell i j
    simp [hn.ne]

private theorem eventually_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (motion n) K U := by
  by_cases hi : infinity ∈ K
  · filter_upwards [eventually_fix (hU.1 (hKU hi))] with n hn x hx
    by_contra h
    exact h (by rw [(motion n).injective (hn _ h)]; exact hKU hx)
  by_cases ha : apex ∈ K
  · have hfin := isolated_compact_finite (hK.inter_right half_open.isClosed_compl)
      (fun h ↦ hi h.1) (fun h ↦ h.2 (by trivial))
    filter_upwards [eventually_fix hfin, eventually_fix (hU.2 (hKU ha))] with n hn hm x hx
    by_cases hxh : x ∈ half
    · have hmhalf : motion n x ∈ half := shift_half n hxh
      by_contra h
      have he := (motion n).injective (hm _ ⟨hmhalf, h⟩)
      exact h (by rw [he]; exact hKU hx)
    · rw [hn x ⟨hx, hxh⟩]
      exact hKU hx
  · filter_upwards [eventually_fix (isolated_compact_finite hK hi ha)] with n hn x hx
    rw [hn x hx]
    exact hKU hx

/-- Inversion is discontinuous in the compact-open topology on `Homeo(Point)`. -/
public theorem inversion_fails : ¬ CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) :=
    .induced _
  have conv : Tendsto motion atTop (𝓝 (Homeomorph.refl Point)) := by
    rw [induced.tendsto_nhds_iff]
    exact ContinuousMap.tendsto_nhds_compactOpen.mpr fun _ hK _ hU hKU ↦
      eventually_maps hK hU hKU
  have invconv := h.continuous_symm.continuousAt.tendsto.comp conv
  rw [induced.tendsto_nhds_iff] at invconv
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp invconv half half_compact half half_open
    (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := ev.exists
  have impossible := hn (x := cell n 0) (le_refl (0 : ℤ))
  change 0 ≤ (if n = n then (0 : ℤ) + -1 else 0) at impossible
  simp at impossible

end TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
section _Consolidated_002

/-!
# TBE-OP-4948: a T₀ strongly 2-homogeneous space that is not strongly locally homogeneous

We prove `HomeomorphismGroupsFrontierStrongly2HomNotSlh`. On the rational plane `ℚ × ℚ`, take
the complements of affine lines (including degenerate lines, that is, points) as a subbasis.
Singletons are closed, so the space is T₁. Affine automorphisms are homeomorphisms and act
transitively on ordered pairs of distinct points. An open set meeting a line contains all but
finitely many of its points, so each line carries the cofinite topology; it follows that every
homeomorphism maps each line into a line. Let `W` be the complement of `{(1, 0), (2, 0)}`. A
homeomorphism that is the identity outside an open `U ⊆ W` fixes `(1, 0)` and `(2, 0)`, hence
maps the horizontal axis into itself, so it cannot move the origin to a point of the vertical
axis off the horizontal axis; such points lie in every neighbourhood `U` of the origin. Hence
strong local homogeneity fails at the origin.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
open Set TopologicalSpace

namespace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-- Underlying rational affine plane `ℚ × ℚ`. -/
public abbrev Plane := ℚ × ℚ

/-- The affine line spanned by `a` and `b`. -/
public def spanLine (a b : Plane) : Set Plane := line[ℚ, a, b]

/-- Predicate for affine lines (including points) in `ℚ × ℚ`. -/
public def IsLine (L : Set Plane) : Prop := ∃ a b, L = spanLine a b

/-- Subbasis of complements of affine lines. -/
public def subbasis : Set (Set Plane) := {U | IsLine Uᶜ}

/-- The co-line topology on `ℚ × ℚ`. -/
public local instance planeTopology : TopologicalSpace Plane := generateFrom subbasis

private theorem closed_line {L : Set Plane} (hL : IsLine L) : IsClosed L :=
  isOpen_compl_iff.1 (GenerateOpen.basic _ (show IsLine Lᶜᶜ by simpa using hL))

private theorem finite_lines_at {U : Set Plane} (hU : IsOpen U) {p : Plane} (hp : p ∈ U) :
    ∃ F : Set (Set Plane), F.Finite ∧ (∀ L ∈ F, IsLine L ∧ p ∉ L) ∧ Uᶜ ⊆ ⋃₀ F := by
  have hb := isTopologicalBasis_of_subbasis (t := planeTopology) (s := subbasis) rfl
  obtain ⟨_, ⟨G, ⟨hG, hsub⟩, rfl⟩, hpG, hGU⟩ := hb.isOpen_iff.1 hU p hp
  refine ⟨compl '' G, hG.image _, ?_, ?_⟩
  · rintro _ ⟨S, hS, rfl⟩
    exact ⟨hsub hS, fun hn ↦ hn (mem_sInter.1 hpG _ hS)⟩
  · simpa only [compl_sInter, sUnion_image] using compl_subset_compl.mpr hGU

private theorem finite_inter_lines {L M : Set Plane} (hL : IsLine L) (hM : IsLine M)
    (hne : L ≠ M) : (L ∩ M).Finite := by
  obtain ⟨a, b, rfl⟩ := hL
  obtain ⟨c, d, rfl⟩ := hM
  apply Set.Subsingleton.finite
  intro x hx y hy
  by_contra hxy
  apply hne
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hxy
  have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
  exact congrArg SetLike.coe (h₁.symm.trans h₂)

private theorem finite_line_sdiff {L U : Set Plane} (hL : IsLine L) (hU : IsOpen U)
    {p : Plane} (hpL : p ∈ L) (hpU : p ∈ U) : (L \ U).Finite := by
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hU hpU
  have hf := hF.biUnion (t := fun M ↦ L ∩ M) fun M hM ↦
    finite_inter_lines hL (hLines M hM).1 (fun h ↦ (hLines M hM).2 (h ▸ hpL))
  apply hf.subset
  intro q hq
  obtain ⟨M, hM, hqM⟩ := mem_sUnion.1 (hCov hq.2)
  exact mem_iUnion₂.2 ⟨M, hM, hq.1, hqM⟩

private theorem preimage_spanLine (e : Plane ≃ᵃ[ℚ] Plane) (a b : Plane) :
    e ⁻¹' spanLine a b = spanLine (e.symm a) (e.symm b) := by
  change ((line[ℚ, a, b]).comap (e : Plane →ᵃ[ℚ] Plane) : Set Plane) = _
  rw [AffineSubspace.comap_span]
  simp [spanLine, ← e.image_symm]

private theorem continuous_affine (e : Plane ≃ᵃ[ℚ] Plane) : Continuous e := by
  apply continuous_generateFrom_iff.2
  intro U hU
  obtain ⟨a, b, hab⟩ := hU
  apply GenerateOpen.basic
  change IsLine (e ⁻¹' U)ᶜ
  rw [← preimage_compl, hab, preimage_spanLine]
  exact ⟨_, _, rfl⟩

private def affineHomeo (e : Plane ≃ᵃ[ℚ] Plane) : Plane ≃ₜ Plane where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_affine e
  continuous_invFun := continuous_affine e.symm

private theorem double_transitive : StronglyTwoHomogeneousSpace Plane where
  out a b c d hab hcd := by
    let u := LinearEquiv.toSpanNonzeroSingleton ℚ Plane (b - a) (sub_ne_zero.mpr hab.symm)
    let v := LinearEquiv.toSpanNonzeroSingleton ℚ Plane (d - c) (sub_ne_zero.mpr hcd.symm)
    obtain ⟨g, hg⟩ := Submodule.exists_linearEquiv_restrict_eq (u.symm.trans v)
    have hdiff : g (b - a) = d - c := by
      have h := hg (u 1)
      rw [LinearEquiv.trans_apply, u.symm_apply_apply] at h
      simpa [u, v] using h.symm
    refine ⟨affineHomeo (AffineEquiv.ofLinearEquiv g a c), ?_, ?_⟩
    · change g (a - a) + c = c
      simp
    · change g (b - a) + c = d
      rw [hdiff, sub_add_cancel]

private theorem image_line_subset (e : Plane ≃ₜ Plane) {L : Set Plane} (hL : IsLine L)
    (hinf : L.Infinite) {p : Plane} (hp : p ∉ L) :
    ∃ M, IsLine M ∧ e '' L ⊆ M := by
  have hOpen := (e.isClosedMap L (closed_line hL)).isOpen_compl
  have hp' : e p ∈ (e '' L)ᶜ := fun ⟨_, hx, he⟩ ↦ hp (e.injective he ▸ hx)
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hOpen hp'
  by_contra! hn
  have hfinite (M) (hM : M ∈ F) : (L ∩ e ⁻¹' M).Finite := by
    obtain ⟨_, ⟨q, hq, rfl⟩, hqM⟩ := not_subset.1 (hn M (hLines M hM).1)
    have hClosed := (closed_line (hLines M hM).1).preimage e.continuous
    simpa using finite_line_sdiff hL hClosed.isOpen_compl hq hqM
  apply hinf
  apply (hF.biUnion hfinite).subset
  intro x hx
  obtain ⟨M, hM, hxe⟩ := mem_sUnion.1 (hCov (not_not_intro (mem_image_of_mem e hx)))
  exact mem_iUnion₂.2 ⟨M, hM, hx, hxe⟩

private def horizontal : Set Plane := range fun t : ℚ ↦ (t, 0)
private def vertical : Set Plane := range fun t : ℚ ↦ (0, t)

private theorem horizontal_line : horizontal = spanLine 0 (1, 0) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℚ, (0 : Plane), (1, 0)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, smul_eq_mul, Set.mem_range]

private theorem vertical_line : vertical = spanLine 0 (0, 1) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℚ, (0 : Plane), (0, 1)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, smul_eq_mul, Set.mem_range]

private instance : T1Space Plane where
  t1 p := by
    apply closed_line
    exact ⟨p, p, by simp [spanLine]⟩

private theorem not_stronglyLocallyHomogeneous : ¬ StronglyLocallyHomogeneousSpace Plane := by
  intro h
  let a : Plane := (1, 0)
  let b : Plane := (2, 0)
  have hL : IsLine horizontal := ⟨_, _, horizontal_line⟩
  have hM : IsLine vertical := ⟨_, _, vertical_line⟩
  have hLinf : horizontal.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.fst h)
  have hMinf : vertical.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.snd h)
  have hpL : (0 : Plane) ∈ horizontal := ⟨0, rfl⟩
  have hpM : (0 : Plane) ∈ vertical := ⟨0, rfl⟩
  have hOut : ((0, 1) : Plane) ∉ horizontal := by
    rintro ⟨q, hq⟩
    norm_num at hq
  have hne : vertical ≠ horizontal := fun he ↦ hOut (he ▸ mem_range_self (f := fun t ↦ (0, t)) 1)
  let W : Set Plane := ({a, b} : Set Plane)ᶜ
  have hW : IsOpen W := ((finite_singleton b).insert a).isClosed.isOpen_compl
  have hpW : (0 : Plane) ∈ W := by norm_num [W, a, b, Prod.ext_iff]
  obtain ⟨U, hU, hpU, hUW, hmove⟩ := h.out 0 W hW hpW
  have hExc := (finite_line_sdiff hM hU hpM hpU).union (finite_inter_lines hM hL hne)
  obtain ⟨q, hqM, hq⟩ := hMinf.exists_notMem_finite hExc
  have hqU : q ∈ U := by_contra fun hn ↦ hq (.inl ⟨hqM, hn⟩)
  obtain ⟨e, hmove₀, hfix⟩ := hmove 0 hpU q hqU
  have ha : e a = a := hfix a fun ha ↦ hUW ha (by simp)
  have hb : e b = b := hfix b fun hb ↦ hUW hb (by simp)
  obtain ⟨_, ⟨c, d, rfl⟩, hImage⟩ := image_line_subset e hL hLinf hOut
  have haL : a ∈ horizontal := ⟨1, rfl⟩
  have hbL : b ∈ horizontal := ⟨2, rfl⟩
  have hab : a ≠ b := by norm_num [a, b]
  have habL : line[ℚ, a, b] = line[ℚ, (0 : Plane), (1, 0)] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne
      (show a ∈ spanLine 0 (1, 0) from horizontal_line ▸ haL)
      (show b ∈ spanLine 0 (1, 0) from horizontal_line ▸ hbL) hab
  have habI : line[ℚ, a, b] = line[ℚ, c, d] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne (hImage ⟨a, haL, ha⟩) (hImage ⟨b, hbL, hb⟩) hab
  have heq : horizontal = spanLine c d :=
    horizontal_line.trans (congrArg SetLike.coe (habL.symm.trans habI))
  exact hq (.inr ⟨hqM, heq.symm ▸ hImage ⟨0, hpL, hmove₀⟩⟩)

/-- The rational affine plane `ℚ × ℚ` with the complements of affine lines as a subbasis. -/
public structure Space where
  /-- The underlying point of `ℚ × ℚ`. -/
  val : ℚ × ℚ

public instance : TopologicalSpace Space :=
  TopologicalSpace.induced Space.val planeTopology

private def equivPlane : Space ≃ₜ Plane where
  toFun := Space.val
  invFun := Space.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- The rational affine plane co-line space is `T₁`. -/
public theorem t1Space : T1Space Space :=
  ⟨fun x ↦ by
    have h : IsClosed ({equivPlane x} : Set Plane) := isClosed_singleton
    have heq : equivPlane ⁻¹' {equivPlane x} = {x} := by
      ext y; simp
    rw [← heq]
    exact h.preimage equivPlane.continuous⟩

/-- The rational affine plane co-line space is strongly 2-homogeneous. -/
public theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace Space := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨e, he₁, he₂⟩ := double_transitive.out (equivPlane x₁) (equivPlane x₂)
    (equivPlane y₁) (equivPlane y₂) (equivPlane.injective.ne hx) (equivPlane.injective.ne hy)
  refine ⟨(equivPlane.trans e).trans equivPlane.symm, ?_, ?_⟩
  · simp [he₁]
  · simp [he₂]

/-- The rational affine plane co-line space is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace : ¬ StronglyLocallyHomogeneousSpace Space := by
  intro h
  apply not_stronglyLocallyHomogeneous
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVU, hmove⟩ := h.out (equivPlane.symm x) (equivPlane ⁻¹' U)
    (hU.preimage equivPlane.continuous) (by simpa using hxU)
  refine ⟨equivPlane.symm ⁻¹' V, hV.preimage equivPlane.symm.continuous, by simpa using hxV, ?_, ?_⟩
  · intro z hz
    have := hVU hz
    simpa using this
  · intro y₁ hy₁ y₂ hy₂
    obtain ⟨e, he, hfix⟩ := hmove (equivPlane.symm y₁) hy₁ (equivPlane.symm y₂) hy₂
    refine ⟨(equivPlane.symm.trans e).trans equivPlane, ?_, ?_⟩
    · simp [he]
    · intro z hz
      have := hfix (equivPlane.symm z) (by simpa using hz)
      simpa using congrArg equivPlane this

end TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

end _Consolidated_002

-- Source: TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
section _Consolidated_003

/-!
# TBE-OP-4909: a torsion homeomorphism group that is not compact-open topological

We prove `HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup`. The space has an apex, a chain of
markers `mark i` whose neighbourhoods are the tails above `i`, and above each index `j` a
triple of isolated leaves; the apex sees the first leaves `leaf j 0` along all `j` and the
second leaves `leaf j 1` along the first coordinate of `Nat.unpair j`. Homeomorphisms fix the
markers and the apex (by specialization) and permute each triple, so every homeomorphism has
order dividing `6`. Along the index `j = Nat.pair n k` (with `k → ∞` first, then `n → ∞`), the
transpositions of the first and second leaves and of the second and third leaves both tend to
the identity in the compact-open topology, but their composites send `leaf j 0` to `leaf j 2`,
outside the neighbourhood `hood 0` of the compact set `{apex} ∪ {leaf j 0}`; so composition is
not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
public section

open Set Filter Topology Function

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

/-- Space with torsion homeomorphism group of exponent 6 and non-topological compact-open group. -/
public inductive Point where
  | apex
  | mark (height : ℕ)
  | leaf (index : ℕ) (color : Fin 3)
  deriving DecidableEq

open Point

/-- Tail neighbourhood of `mark m`. -/
public def tail (m : ℕ) : Set Point := ofPred fun
  | apex => False
  | mark j | leaf j _ => m ≤ j

/-- Basic neighbourhood of `apex`. -/
public def hood (n : ℕ) : Set Point := ofPred fun
  | apex => True
  | mark _ => False
  | leaf j t => (t = 0 ∧ n ≤ j) ∨ (t = 1 ∧ n ≤ j.unpair.1)

private theorem hood_anti {m n : ℕ} (hmn : m ≤ n) : hood n ⊆ hood m := by
  rintro (_ | j | ⟨j, t⟩) h
  · trivial
  · exact h
  · exact h.imp (And.imp_right (hmn.trans ·)) (And.imp_right (hmn.trans ·))

public instance : TopologicalSpace Point where
  IsOpen U := (∀ m, mark m ∈ U → tail m ⊆ U) ∧ (apex ∈ U → ∃ n, hood n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun m h ↦ subset_inter (hu.1 m h.1) (hv.1 m h.2), fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 h.1
    obtain ⟨k, hk⟩ := hv.2 h.2
    exact ⟨max n k, subset_inter ((hood_anti (le_max_left ..)).trans hn)
      ((hood_anti (le_max_right ..)).trans hk)⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_⟩
    · rintro m ⟨U, hUF, hm⟩
      exact ((hF U hUF).1 m hm).trans (subset_sUnion_of_mem hUF)
    · rintro ⟨U, hUF, ha⟩
      obtain ⟨n, hn⟩ := (hF U hUF).2 ha
      exact ⟨n, hn.trans (subset_sUnion_of_mem hUF)⟩

private theorem tail_open (m : ℕ) : IsOpen (tail m) := by
  refine ⟨fun j hj ↦ ?_, False.elim⟩
  rintro (_ | k | ⟨k, t⟩) hk
  · exact hk
  · exact Nat.le_trans (show m ≤ j from hj) hk
  · exact Nat.le_trans (show m ≤ j from hj) hk

private theorem hood_open (n : ℕ) : IsOpen (hood n) :=
  ⟨fun _ ↦ False.elim, fun _ ↦ ⟨n, Subset.rfl⟩⟩

private theorem leaf_open (i : ℕ) (t : Fin 3) : IsOpen ({leaf i t} : Set Point) :=
  ⟨by simp, by simp⟩

private theorem finite_of_isolated {K : Set Point} (hk : IsCompact K) (ha : apex ∉ K)
    (hm : ∀ m, mark m ∉ K) : K.Finite := by
  apply hk.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro (_ | m | ⟨i, t⟩) hx
  · exact (ha hx).elim
  · exact (hm _ hx).elim
  · exact ⟨{leaf i t}, leaf_open .., by simp [hx]⟩

/-! ### The action on markers and triples -/

private theorem specializes_mark (x : Point) (m : ℕ) : x ⤳ mark m ↔ x ∈ tail m :=
  ⟨fun h ↦ h.mem_open (tail_open m) (le_refl m),
    fun hx ↦ specializes_iff_forall_open.mpr fun _ hU hm ↦ hU.1 m hm hx⟩

private theorem apex_specializer {x : Point} (h : x ⤳ apex) : x = apex := by
  cases x with
  | apex => rfl
  | mark m => exact (h.mem_open (hood_open 0) trivial : False).elim
  | leaf i t =>
    have H := h.mem_open (hood_open (i + 1)) trivial
    change (t = 0 ∧ i + 1 ≤ i) ∨ (t = 1 ∧ i + 1 ≤ i.unpair.1) at H
    have := Nat.unpair_left_le i
    omega

private theorem mark_intrinsic (x : Point) :
    (∃ m, x = mark m) ↔ ∃ y ≠ x, y ⤳ x := by
  constructor
  · rintro ⟨m, rfl⟩
    exact ⟨mark (m + 1), by simp, (specializes_mark ..).mpr (Nat.le_succ m)⟩
  · rintro ⟨y, hy, h⟩
    cases x with
    | apex => exact (hy (apex_specializer h)).elim
    | mark m => exact ⟨m, rfl⟩
    | leaf i t => exact (hy (h.mem_open (leaf_open i t) rfl)).elim

private theorem sends_mark (e : Point ≃ₜ Point) (m : ℕ) : ∃ j, e (mark m) = mark j := by
  obtain ⟨y, hy, h⟩ := (mark_intrinsic _).mp ⟨m, rfl⟩
  exact (mark_intrinsic _).mpr ⟨e y, e.injective.ne hy, h.map e.continuous⟩

private theorem fix_mark (e : Point ≃ₜ Point) (m : ℕ) : e (mark m) = mark m := by
  choose f hf using sends_mark e
  choose g hg using sends_mark e.symm
  let a : ℕ ≃o ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun i ↦ Point.mark.inj (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv := fun i ↦ Point.mark.inj (by rw [← hf, ← hg, e.apply_symm_apply])
      map_rel_iff' := by
        intro i j
        change f i ≤ f j ↔ i ≤ j
        change mark (f j) ∈ tail (f i) ↔ mark j ∈ tail i
        rw [← specializes_mark, ← specializes_mark, ← hf, ← hf]
        exact ⟨fun h ↦ by simpa using h.map e.symm.continuous, fun h ↦ h.map e.continuous⟩ }
  have eq : a = OrderIso.refl ℕ := Subsingleton.elim ..
  exact (hf m).trans (congrArg mark (DFunLike.congr_fun eq m))

private theorem fix_apex (e : Point ≃ₜ Point) : e apex = apex := by
  cases hx : e apex with
  | apex => rfl
  | mark m => exact (Point.noConfusion (e.injective (hx.trans (fix_mark e m).symm)))
  | leaf i t =>
    have H : e apex ⤳ mark i := hx ▸ (specializes_mark ..).mpr (le_refl i)
    have H' := H.map e.symm.continuous
    rw [e.symm_apply_apply, fix_mark] at H'
    exact ((specializes_mark ..).mp H' : False).elim

private theorem sends_leaf (e : Point ≃ₜ Point) (i : ℕ) (t : Fin 3) :
    ∃ s, e (leaf i t) = leaf i s := by
  cases hx : e (leaf i t) with
  | apex => exact (Point.noConfusion (e.injective (hx.trans (fix_apex e).symm)))
  | mark m => exact (Point.noConfusion (e.injective (hx.trans (fix_mark e m).symm)))
  | leaf j s =>
    have cut (m : ℕ) : m ≤ j ↔ m ≤ i := by
      change leaf j s ∈ tail m ↔ leaf i t ∈ tail m
      rw [← specializes_mark, ← specializes_mark, ← hx, ← fix_mark e m]
      constructor
      · intro h
        have h' := h.map e.symm.continuous
        simpa only [e.symm_apply_apply, fix_mark] using h'
      · intro h
        rw [fix_mark] at h
        simpa only [fix_mark] using h.map e.continuous
    exact ⟨s, by rw [le_antisymm ((cut j).mp le_rfl) ((cut i).mpr le_rfl)]⟩

/-- Every homeomorphism of `Point` has finite order (dividing 6). -/
public theorem torsion : TorsionHomeomorphismGroup Point := by
  refine ⟨fun e ↦ ⟨6, by decide, funext fun x ↦ ?_⟩⟩
  cases x with
  | apex => exact IsFixedPt.iterate (fix_apex e) 6
  | mark m => exact IsFixedPt.iterate (fix_mark e m) 6
  | leaf i t =>
    choose f hf using sends_leaf e i
    choose g hg using sends_leaf e.symm i
    let a : Equiv.Perm (Fin 3) :=
      { toFun := f
        invFun := g
        left_inv := fun s ↦ (Point.leaf.inj (by rw [← hg, ← hf, e.symm_apply_apply])).2
        right_inv := fun s ↦ (Point.leaf.inj (by rw [← hf, ← hg, e.apply_symm_apply])).2 }
    have commute : Semiconj (leaf i) a e := fun s ↦ (hf s).symm
    have ord : a ^ 6 = 1 := by
      simpa [Fintype.card_perm, Nat.factorial] using pow_card_eq_one (x := a)
    have six := (commute.iterate_right 6 t).symm
    simpa only [← Equiv.Perm.coe_pow, ord, Equiv.Perm.coe_one, id_eq] using six

/-! ### Compact-open composition -/

private def flip (i : ℕ) (a b : Fin 3) := Equiv.swap (leaf i a) (leaf i b)

private theorem flip_maps {K U : Set Point} (hKU : K ⊆ U) {i : ℕ} {a b : Fin 3}
    (ha : leaf i a ∈ K → leaf i b ∈ U) (hb : leaf i b ∈ K → leaf i a ∈ U) :
    MapsTo (flip i a b) K U := by
  intro x hx
  by_cases hxa : x = leaf i a
  · simpa [hxa, flip] using ha (hxa ▸ hx)
  by_cases hxb : x = leaf i b
  · simpa [hxb, flip] using hb (hxb ▸ hx)
  rw [show flip i a b x = x from Equiv.swap_apply_of_ne_of_ne hxa hxb]
  exact hKU hx

private theorem hood_avoids (i : ℕ) (a : Fin 3) : leaf i a ∉ hood (i + 1) := by
  change ¬ ((a = 0 ∧ i + 1 ≤ i) ∨ (a = 1 ∧ i + 1 ≤ i.unpair.1))
  have := Nat.unpair_left_le i
  omega

private theorem continuous_flip (i : ℕ) (a b : Fin 3) : Continuous (flip i a b) := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro m hm
    have hm' : mark m ∈ U := by simpa [flip, Equiv.swap_apply_def] using hm
    exact flip_maps (hU.1 m hm') (fun hx ↦ hU.1 m hm' (show leaf i b ∈ tail m from hx))
      (fun hx ↦ hU.1 m hm' (show leaf i a ∈ tail m from hx))
  · intro hp
    have hp' : apex ∈ U := by simpa [flip, Equiv.swap_apply_def] using hp
    obtain ⟨n, hn⟩ := hU.2 hp'
    refine ⟨max n (i + 1), flip_maps ((hood_anti (le_max_left ..)).trans hn) ?_ ?_⟩
    · exact fun h ↦ (hood_avoids i a (hood_anti (le_max_right ..) h)).elim
    · exact fun h ↦ (hood_avoids i b (hood_anti (le_max_right ..) h)).elim

private def motion (i : ℕ) (a b : Fin 3) : Point ≃ₜ Point where
  toEquiv := flip i a b
  continuous_toFun := continuous_flip i a b
  continuous_invFun := continuous_flip i a b

private theorem eventually_fix {F : Set Point} (hF : F.Finite) (a b : Fin 3) :
    ∀ᶠ i in atTop, ∀ x ∈ F, motion i a b x = x := by
  apply hF.eventually_all.mpr
  rintro (_ | m | ⟨j, t⟩) _
  · exact Eventually.of_forall fun _ ↦ Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)
  · exact Eventually.of_forall fun _ ↦ Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)
  · filter_upwards [eventually_gt_atTop j] with i hi
    exact Equiv.swap_apply_of_ne_of_ne (by simp [hi.ne]) (by simp [hi.ne])

private abbrev along : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private def step (a b : Fin 3) (v : ℕ × ℕ) := motion (Nat.pair v.1 v.2) a b

private theorem marker_case {K U : Set Point} (hKU : K ⊆ U) (hU : IsOpen U)
    {m : ℕ} (hm : mark m ∈ K) (a b : Fin 3) :
    ∀ᶠ v in along, MapsTo (step a b v) K U := by
  apply eventually_curry_iff.mpr
  filter_upwards [eventually_ge_atTop m] with n hn
  apply Eventually.of_forall
  intro k
  have h (t : Fin 3) : leaf (Nat.pair n k) t ∈ U :=
    hU.1 m (hKU hm) (hn.trans (Nat.left_le_pair ..))
  exact flip_maps hKU (fun _ ↦ h b) (fun _ ↦ h a)

private theorem first_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ v in along, MapsTo (step 0 1 v) K U := by
  by_cases hm : ∃ m, mark m ∈ K
  · exact marker_case hKU hU hm.choose_spec 0 1
  apply eventually_curry_iff.mpr
  by_cases ha : apex ∈ K
  · obtain ⟨N, hN⟩ := hU.2 (hKU ha)
    filter_upwards [eventually_ge_atTop N] with n hn
    apply Eventually.of_forall
    intro k
    refine flip_maps hKU (fun _ ↦ hN (Or.inr ⟨rfl, ?_⟩)) (fun _ ↦ hN (Or.inl ⟨rfl, ?_⟩))
    · simpa using hn
    · exact hn.trans (Nat.left_le_pair ..)
  · have hfin := finite_of_isolated hK ha (fun m h ↦ hm ⟨m, h⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_fix hfin 0 1)
    filter_upwards [eventually_ge_atTop N] with n hn
    exact Eventually.of_forall fun k x hx ↦ by
      change motion (Nat.pair n k) 0 1 x ∈ U
      rw [hN _ (hn.trans (Nat.left_le_pair ..)) x hx]
      exact hKU hx

private theorem second_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ v in along, MapsTo (step 1 2 v) K U := by
  by_cases hm : ∃ m, mark m ∈ K
  · exact marker_case hKU hU hm.choose_spec 1 2
  apply eventually_curry_iff.mpr
  apply Eventually.of_forall
  intro n
  have hfin := finite_of_isolated (hK.diff (hood_open (n + 1)))
    (fun h ↦ h.2 trivial) (fun m h ↦ hm ⟨m, h.1⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_fix hfin 1 2)
  filter_upwards [eventually_ge_atTop N] with k hk x hx
  change motion (Nat.pair n k) 1 2 x ∈ U
  by_cases hxn : x ∈ hood (n + 1)
  · have h1 : x ≠ leaf (Nat.pair n k) 1 := by
      rintro rfl
      simp [hood] at hxn
    have h2 : x ≠ leaf (Nat.pair n k) 2 := by
      rintro rfl
      simp [hood] at hxn
    rw [show motion (Nat.pair n k) 1 2 x = x from Equiv.swap_apply_of_ne_of_ne h1 h2]
    exact hKU hx
  · rw [hN _ (hk.trans (Nat.right_le_pair ..)) x ⟨hx, hxn⟩]
    exact hKU hx

private def sequence : Set Point := insert apex (range (fun i ↦ leaf i 0))

private theorem sequence_compact : IsCompact sequence := by
  have conv : Tendsto (fun i ↦ leaf i 0) atTop (𝓝 apex) := by
    apply tendsto_nhds.mpr
    intro U hU hp
    obtain ⟨N, hN⟩ := hU.2 hp
    filter_upwards [eventually_ge_atTop N] with i hi
    exact hN (Or.inl ⟨rfl, hi⟩)
  exact conv.isCompact_insert_range

/-- Composition is discontinuous in the compact-open topology on `Homeo(Point)`. -/
public theorem composition_fails : ¬ CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have h1 : Tendsto (step 0 1) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ hU hKU ↦ first_maps hK hU hKU)
  have h2 : Tendsto (step 1 2) along (𝓝 (Homeomorph.refl Point)) :=
    induced.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr
      fun _ hK _ hU hKU ↦ second_maps hK hU hKU)
  have hc := h.continuous_comp.continuousAt.tendsto.comp (h1.prodMk_nhds h2)
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp (induced.tendsto_nhds_iff.mp hc)
    sequence sequence_compact (hood 0) (hood_open 0)
    (by rintro x (rfl | ⟨i, rfl⟩); exacts [trivial, Or.inl ⟨rfl, Nat.zero_le _⟩])
  obtain ⟨n, hn⟩ := (eventually_curry_iff.mp ev).exists
  obtain ⟨k, hk⟩ := hn.exists
  have bad := hk (x := leaf (Nat.pair n k) 0) (Or.inr ⟨_, rfl⟩)
  change flip (Nat.pair n k) 1 2 (flip (Nat.pair n k) 0 1 (leaf (Nat.pair n k) 0)) ∈ hood 0 at bad
  simp [flip, hood] at bad

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

end
end _Consolidated_003
