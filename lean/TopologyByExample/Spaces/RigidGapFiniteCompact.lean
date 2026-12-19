/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapFiniteMetric
public import TopologyByExample.Spaces.RigidSlots.Compact

/-!
# Compact bouquets with a finite homeomorphism group

Only the centre separates the compact bouquet into infinitely many
components. This works for countably many arms as well, yielding compact
metric examples with exactly two or six homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval Equiv OnePoint

namespace TopologyByExample.ThinBouquet.Compact

open PuncturedRigidSquareSum (puncture Fiber connected_fiber)
open RigidAttachmentsConstruction RigidDendriteConstruction RigidAttachment

private theorem injective_roots : Injective squareDenseSeq := by
  intro m n h
  have he : Nat.unpair m = Nat.unpair n := Prod.ext
    (dyadic_injective (congrArg (fun p : I × I ↦ (p.1 : ℝ)) h))
    (dyadic_injective (congrArg (fun p : I × I ↦ (p.2 : ℝ)) h))
  simpa only [Nat.pair_unpair] using congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) he

private theorem finite_cut (x : RigidSquare) :
    ∃ m, ∃ U : Fin m → Set RigidSquare, (∀ i, IsPreconnected (U i)) ∧ (⋃ i, U i) = {x}ᶜ := by
  by_cases h : ∃ n k, ∃ hk : IsTreeBranch n k, x = treeBranchPt squareDenseSeq n k hk
  · obtain ⟨n, k, hk, rfl⟩ := h
    obtain ⟨U, _, _, _, hU, hm⟩ := treeBranchPt_complement_partition (d := squareDenseSeq) hk
    exact ⟨_, U, hU, hm⟩
  push Not at h
  exact ⟨2, nonTreeBranchPt_complement_le_two
    Spaces.RigidCompactCombAttachment.preconnected_punctured_product injective_roots h⟩

variable {J : Type} (p : J ↪ Height) (n : ℕ)

/-- Compactify the sum of punctured squares by one point. -/
abbrev Space := OnePoint (Arms p n)

local instance : T2Space RigidSquare := RigidSquare.t2Space
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace

local instance piece_lc (i : J ⊕ Fin n) : LocallyCompactSpace (Fiber (height p n i)) :=
  isOpen_compl_singleton.locallyCompactSpace

local instance arms_lc : WeaklyLocallyCompactSpace (Arms p n) := by
  constructor
  rintro ⟨j, x⟩
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  exact ⟨Sigma.mk j '' K, hK.image continuous_sigmaMk, isOpenMap_sigmaMk.image_mem_nhds hx⟩

/-- The original sum is locally compact and Hausdorff. -/
theorem t2 : T2Space (Space p n) := inferInstance

/-- With countably many arms the compactification is second countable. -/
theorem metrizable [Countable J] : MetrizableSpace (Space p n) := by
  let := RigidSquare.secondCountableTopology
  have : LocallyCompactSpace (Arms p n) := inferInstance
  have : SecondCountableTopology (Space p n) :=
    TopologyByExample.OnePoint.secondCountableTopology_of
  infer_instance

private def recover (i : J ⊕ Fin n) : OnePoint (Fiber (height p n i)) ≃ₜ RigidSquare :=
  OnePoint.equivOfIsEmbeddingOfRangeEq _ Subtype.val IsEmbedding.subtypeVal Subtype.range_val

private def piece (i : J ⊕ Fin n) : RigidSquare → Space p n :=
  OnePoint.map (Sigma.mk i) ∘ (recover p n i).symm

private theorem piece_continuous (i : J ⊕ Fin n) : Continuous (piece p n i) := by
  refine (OnePoint.continuous_map continuous_sigmaMk ?_).comp (recover p n i).symm.continuous
  rw [Filter.coclosedCompact_eq_cocompact, Filter.coclosedCompact_eq_cocompact]
  exact IsClosedEmbedding.sigmaMk.tendsto_cocompact

private theorem piece_injective (i : J ⊕ Fin n) : Injective (piece p n i) := by
  intro x y h
  apply (recover p n i).symm.injective
  unfold piece at h
  simp only [comp_apply] at h
  generalize (recover p n i).symm x = a, (recover p n i).symm y = b at *
  induction a using OnePoint.rec <;> induction b using OnePoint.rec
  · rfl
  · exact (coe_ne_infty _ h.symm).elim
  · exact (coe_ne_infty _ h).elim
  · have hi : Injective (Sigma.mk (β := fun s ↦ Fiber (height p n s)) i) := sigma_mk_injective
    exact congrArg _ (hi (coe_injective h))

private theorem piece_base (i : J ⊕ Fin n) :
    piece p n i (puncture (height p n i)) = ∞ := by
  change piece p n i (recover p n i ∞) = _
  simp only [piece, comp_apply, Homeomorph.symm_apply_apply, map_infty]

private theorem piece_value (i : J ⊕ Fin n) (x : Fiber (height p n i)) :
    piece p n i x.val = (⟨i, x⟩ : Arms p n) := by
  change piece p n i (recover p n i x) = _
  simp only [piece, comp_apply, Homeomorph.symm_apply_apply, map_some]

/-- The compactification consists of connected copies of the whole square with a common point. -/
theorem preconnected : PreconnectedSpace (Space p n) := by
  constructor
  apply isPreconnected_of_forall ∞
  intro y _
  induction y using OnePoint.rec with
  | infty => exact ⟨{∞}, subset_univ _, rfl, rfl, isPreconnected_singleton⟩
  | coe a =>
    obtain ⟨j, x⟩ := a
    exact ⟨range (piece p n j), subset_univ _, ⟨_, piece_base p n j⟩,
      ⟨_, piece_value p n j x⟩, isPreconnected_range (piece_continuous p n j)⟩

private def arm (i : J ⊕ Fin n) : Set (Space p n) :=
  ((↑) : Arms p n → Space p n) '' range (Sigma.mk i)

private theorem arm_open (i : J ⊕ Fin n) : IsOpen (arm p n i) :=
  isOpenEmbedding_coe.isOpenMap _ isOpen_range_sigmaMk

private theorem reaches (i : J ⊕ Fin n) : ∞ ∈ closure (arm p n i) := by
  have hd : Dense ({puncture (height p n i)}ᶜ : Set RigidSquare) :=
    dense_compl_singleton_iff_not_open.mpr fun h ↦ RigidSquare.not_hasIsolatedPoint ⟨_, h⟩
  rw [← piece_base p n i]
  apply closure_mono _ (image_closure_subset_closure_image (piece_continuous p n i)
    ⟨_, hd _, rfl⟩)
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨_, ⟨⟨x, hx⟩, rfl⟩, (piece_value p n i ⟨x, hx⟩).symm⟩

private theorem at_most_one {U : Set (Space p n)} (hc : IsPreconnected U) (h : ∞ ∉ U)
    {i j : J ⊕ Fin n} (hi : (U ∩ arm p n i).Nonempty) (hj : (U ∩ arm p n j).Nonempty) :
    i = j := by
  by_contra he
  let V := ((↑) : Arms p n → Space p n) '' (range (Sigma.mk i))ᶜ
  have hv : IsOpen V := isOpenEmbedding_coe.isOpenMap _ isClosed_range_sigmaMk.isOpen_compl
  have hsub : U ⊆ arm p n i ∪ V := by
    intro z hz
    obtain ⟨x, rfl⟩ := ne_infty_iff_exists.mp (show z ≠ ∞ from fun e ↦ h (e ▸ hz))
    by_cases hx : x ∈ range (Sigma.mk i)
    · exact Or.inl ⟨_, hx, rfl⟩
    · exact Or.inr ⟨_, hx, rfl⟩
  obtain ⟨_, hz, _, ⟨y, rfl⟩, rfl⟩ := hj
  have hv' : (U ∩ V).Nonempty := ⟨_, hz, _, fun ⟨_, he'⟩ ↦ he (congrArg Sigma.fst he'), rfl⟩
  obtain ⟨_, _, ⟨x, hx, rfl⟩, z, hz', he'⟩ := hc _ _ (arm_open p n i) hv hsub hi hv'
  exact hz' ((coe_injective he').symm ▸ hx)

/-- Infinity is characterised by having infinitely many complementary components. -/
theorem fixes [Infinite J] (h : Space p n ≃ₜ Space p n) : h ∞ = ∞ := by
  by_contra he
  obtain ⟨⟨i, x⟩, hx⟩ := ne_infty_iff_exists.mp he
  let f := h.symm ∘ piece p n i
  obtain ⟨k, U, hc, hU⟩ := finite_cut x.val
  have touch (j : J) : ∃ r : Fin k, (f '' U r ∩ arm p n (.inl j)).Nonempty := by
    have hm : ∞ ∈ h ⁻¹' arm p n i := ⟨_, ⟨x, rfl⟩, hx⟩
    obtain ⟨z, ⟨_, ⟨y, rfl⟩, hy⟩, hz⟩ := mem_closure_iff.mp (reaches p n (.inl j)) _
      ((arm_open p n i).preimage h.continuous) hm
    have hv : y.val ≠ x.val := by
      intro hxy
      have h1 : y = x := Subtype.ext hxy
      subst y
      exact infty_notMem_image_coe (h.injective (hy.symm.trans hx) ▸ hz)
    obtain ⟨r, hr⟩ := mem_iUnion.mp (hU.symm ▸ (show y.val ∈ ({x.val}ᶜ : Set RigidSquare) from hv))
    exact ⟨r, z, ⟨_, hr, h.symm_apply_eq.mpr ((piece_value p n i y).trans hy)⟩, hz⟩
  have hn (r) : ∞ ∉ f '' U r := by
    rintro ⟨y, hy, he'⟩
    have heq : y = x.val := piece_injective p n i
      ((h.symm_apply_eq.mp he').trans (hx.symm.trans (piece_value p n i x).symm))
    exact (show y ∈ ({x.val}ᶜ : Set RigidSquare) by rw [← hU]; exact mem_iUnion.mpr ⟨r, hy⟩) heq
  choose r hr using touch
  have hinj : Injective r := by
    intro a b hab
    apply Sum.inl_injective (β := Fin n)
    exact at_most_one p n ((hc _).image f
      (h.symm.continuous.comp (piece_continuous p n i)).continuousOn) (hn _) (hr a)
      (hab.symm ▸ hr b)
  exact (inferInstance : Infinite J).not_finite (Finite.of_injective r hinj)

private theorem continuous_move (s : Perm (Fin n)) : Continuous (move p s) := by
  apply continuous_sigma
  rintro (i | j)
  · exact continuous_sigmaMk («σ» := fun v ↦ Fiber (height p n v)) (i := .inl i)
  · exact continuous_sigmaMk («σ» := fun v ↦ Fiber (height p n v)) (i := .inr (s j))

/-- Extend each permutation of the repeated height by fixing infinity. -/
theorem extends_relabel (s : Perm (Fin n)) : ∃ h : Space p n ≃ₜ Space p n,
    ∀ x : Arms p n, h x = ((move p s x : Arms p n) : Space p n) := by
  let g : Arms p n ≃ₜ Arms p n :=
    { toFun := move p s
      invFun := move p s.symm
      left_inv := by
        rintro ⟨i | j, x⟩
        · rfl
        exact congrArg (fun k ↦ (⟨.inr k, x⟩ : Arms p n)) (s.symm_apply_apply j)
      right_inv := by
        rintro ⟨i | j, x⟩
        · rfl
        exact congrArg (fun k ↦ (⟨.inr k, x⟩ : Arms p n)) (s.apply_symm_apply j)
      continuous_toFun := continuous_move p n s
      continuous_invFun := continuous_move p n s.symm }
  exact ⟨g.onePointCongr, fun _ ↦ rfl⟩

/-- Only copies of height zero can be permuted. -/
def chart [Infinite J] : Chart p n (Space p n) where
  centre := ∞
  incl := (↑)
  emb := isOpenEmbedding_coe
  cover := by rw [← compl_range_coe, compl_compl]
  fixes := fixes p n
  extend := extends_relabel p n

end TopologyByExample.ThinBouquet.Compact
