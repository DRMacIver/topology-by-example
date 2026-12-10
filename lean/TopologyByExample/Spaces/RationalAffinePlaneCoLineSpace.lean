/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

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
