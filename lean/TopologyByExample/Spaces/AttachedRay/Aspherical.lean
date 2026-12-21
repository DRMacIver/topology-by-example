/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Topology
public import TopologyByExample.Spaces.AttachedRay.Stages
import all TopologyByExample.Spaces.AttachedRay.Stages
import all TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Spaces.AttachedRay.Cover
import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
import TopologyByExample.Theorems.CompactVanishing

/-!
# Asphericity of a ray of aspherical complexes

Each open strip around a single attachment projects by a homotopy equivalence
onto the attached complex. This projection extends to the whole ray, so the
strip injects on fundamental groups. Its inverse image in the universal cover
has zero positive homology, as does the inverse image of each overlap.
Mayer–Vietoris along the ray and compact support of singular cycles now give
vanishing of homology in degrees at least two in the universal cover. Simple
connectivity handles degree one. Hurewicz then gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AttachedRay

open AsphericalUnion CWComplexes

variable {K : Type} [TopologicalSpace K] (b : K)

private theorem initialLevel (m : ℕ) (hm : (m : ℝ) ∈ Iio (((0 : ℕ) : ℝ) + 1)) :
    m = 0 := by
  simp only [mem_Iio, Nat.cast_zero, zero_add] at hm
  have : m < 1 := by exact_mod_cast hm
  omega

private theorem nextLevel (n m : ℕ) (hm : (m : ℝ) ∈ Ioo (n : ℝ) (n + 2)) :
    m = n + 1 := by
  have : n < m := by exact_mod_cast hm.1
  have : m < n + 2 := by exact_mod_cast hm.2
  omega

private theorem nextMem (n : ℕ) : ((n + 1 : ℕ) : ℝ) ∈ Ioo (n : ℝ) (n + 2) := by
  simp only [mem_Ioo, Nat.cast_succ]
  constructor <;> linarith

private theorem extendStage (n : ℕ) : stage b (n + 1) = stage b n ∪ piece b n := by
  ext x
  simp only [stage, piece, mem_union, mem_preimage, mem_Iio, mem_Ioo, Nat.cast_succ]
  constructor
  · intro hx
    by_cases ht : height b x < n + 1
    · exact Or.inl ht
    exact Or.inr ⟨by linarith, by linarith⟩
  · rintro (hl | ⟨-, hl⟩) <;> linarith

private theorem covered (x : Space b) :
    x ∈ stage b 0 ∨ ∃ n : ℕ, x ∈ piece b n := by
  have aux (n : ℕ) (h : x ∈ stage b n) :
      x ∈ stage b 0 ∨ ∃ m : ℕ, x ∈ piece b m := by
    induction n with
    | zero => exact Or.inl h
    | succ n ih =>
      rw [extendStage] at h
      exact h.elim ih (fun hp ↦ Or.inr ⟨n, hp⟩)
  obtain ⟨n, hn⟩ := exists_nat_gt (height b x)
  exact aux n (hn.trans (lt_add_one _))

private theorem raySemi [CWComplexSpace K] [CompactSpace K] :
    SemilocallySimple (Space b) := by
  intro x
  rcases covered b x with hx | ⟨n, hx⟩
  · exact CWComplexes.local_of_open (isOpen_Iio.preimage (height b).continuous) hx
      (cw_compact_semilocallySimple.of_equiv
        (strip b _ (convex_Iio _) 0 (by simp) initialLevel))
  · exact CWComplexes.local_of_open (isOpen_Ioo.preimage (height b).continuous) hx
      (cw_compact_semilocallySimple.of_equiv
        (strip b _ (convex_Ioo _ _) (n + 1) (nextMem n) (nextLevel n)))

variable {E : Type} [TopologicalSpace E] {π : E → Space b}

private theorem stripVanish [AsphericalSpace K] [SimplyConnectedSpace E]
    (hp : IsCoveringMap π) (s : Set ℝ) (hs : Convex ℝ s) (n : ℕ) (hn : (n : ℝ) ∈ s)
    (h : ∀ m : ℕ, (m : ℝ) ∈ s → m = n) (k : ℕ) :
    Subsingleton (SingularHomology ℤ (π ⁻¹' (height b ⁻¹' s)) (k + 1)) := by
  let e := strip b s hs n hn h
  let r : C(Space b, K) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have : AsphericalSpace (height b ⁻¹' s) :=
    (asphericalSpace_iff_of_homotopyEquiv e).mpr inferInstance
  exact ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_preimage (piOneInjective_of_projection r e rfl) hp ℤ k)

private theorem coverVanish [AsphericalSpace K] [SimplyConnectedSpace E]
    (hp : IsCoveringMap π) (k : ℕ) :
    Subsingleton (SingularHomology ℤ E (k + 2)) := by
  refine CompactVanishing.vanish ℤ (k + 1) ?_
  intro C hc
  obtain ⟨a, ha⟩ := ((hc.image hp.continuous).image (height b).continuous).bddAbove
  obtain ⟨N, hn⟩ := exists_nat_gt a
  refine ⟨π ⁻¹' stage b N, fun x hx ↦ lt_of_le_of_lt
    (ha (mem_image_of_mem _ (mem_image_of_mem _ hx))) (hn.trans (lt_add_one _)), ?_⟩
  clear hn
  induction N with
  | zero =>
    exact stripVanish b hp _ (convex_Iio _) 0 (by simp) initialLevel _
  | succ n ih =>
    rw [extendStage, preimage_union]
    refine homologyVanish_of_union
      ((isOpen_Iio.preimage (height b).continuous).preimage hp.continuous)
      ((isOpen_Ioo.preimage (height b).continuous).preimage hp.continuous) _ ih
      (stripVanish b hp _ (convex_Ioo _ _) (n + 1) (nextMem n) (nextLevel n) _) ?_
    rw [← preimage_inter]
    have : ContractibleSpace (stage b n ∩ piece b n : Set (Space b)) :=
      (overlap b n).contractibleSpace_iff.mpr
        ((convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr (lt_add_one _)))
    have : AsphericalSpace (stage b n ∩ piece b n : Set (Space b)) := contractible_aspherical
    have h : PiOneInjective (stage b n ∩ piece b n) := piOneInjective_of_contractible
    exact ModuleCat.isZero_iff_subsingleton.mp (singularHomology_isZero_preimage h hp ℤ k)

/-- An infinite ray of copies of a compact connected aspherical CW complex is aspherical. -/
theorem aspherical [h : CWComplexSpace K] [CompactSpace K] [PathConnectedSpace K]
    [AsphericalSpace K] : AsphericalSpace (Space b) := by
  have := h.t2
  have := cw_locallyPathConnected (X := K)
  have := locallyPathConnected b
  let x := includeAt b 0 b
  have hp := PathCover.quotientCover (x := x) (raySemi b)
  have := PathCover.simplyConnected hp.isCoveringMap
  have ha : AcyclicSpace (PathCover x) := by
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := PathCover x)).out
    | succ k => exact coverVanish b hp.isCoveringMap k
  have := hurewiczAcyclic _ ha inferInstance
  exact isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.toIsQuotientMap.surjective

end TopologyByExample.AttachedRay
