/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismPieces.SumPieces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.CompactOpen

/-!
# The homeomorphism group of a sum whose homeomorphisms preserve the pieces

Suppose that every homeomorphism of a topological sum is a sum of homeomorphisms of the pieces.
Then the homeomorphism group is abelian if the groups of the pieces are, the compact-open topology
makes it a topological group if and only if this holds for all pieces, and a countable sum of
separable spaces is not countable dense homogeneous if one of the pieces is not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.SumPieces

variable {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)]

/-- Every homeomorphism of the sum is a sum of homeomorphisms of the pieces. -/
@[expose] def Splits (A : ι → Type) [∀ i, TopologicalSpace (A i)] : Prop :=
  ∀ f : (Σ i, A i) ≃ₜ Σ i, A i, ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩

/-- The homeomorphism group of the sum is abelian if the groups of the pieces are. -/
theorem abelian_sigma (hA : Splits A) (h : ∀ i, AbelianHomeomorphismGroup (A i)) :
    AbelianHomeomorphismGroup (Σ i, A i) := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨r, hr⟩ := hA f
  obtain ⟨s, hs⟩ := hA g
  ext1 ⟨i, x⟩
  change g (f ⟨i, x⟩) = f (g ⟨i, x⟩)
  rw [hr, hs, hs, hr]
  exact congrArg (Sigma.mk i) (DFunLike.congr_fun ((h i).out (r i) (s i)) x)

/-- The homeomorphism group of the sum is not abelian if the group of some piece is not. -/
theorem not_abelian_sigma (i : ι) (h : ¬AbelianHomeomorphismGroup (A i)) :
    ¬AbelianHomeomorphismGroup (Σ i, A i) := by
  classical
  refine fun hA ↦ h ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
  have h1 := DFunLike.congr_fun (hA.out (sumMap (update (fun _ ↦ .refl _) i f))
    (sumMap (update (fun _ ↦ .refl _) i g))) ⟨i, x⟩
  simp only [Homeomorph.trans_apply, sumMap_apply, update_self] at h1
  exact sigma_mk_injective h1

/-- The homeomorphism group of the sum is uncountable if the group of some piece is. -/
theorem not_countable_sigma (i : ι) (h : ¬CountableHomeomorphismGroup (A i)) :
    ¬CountableHomeomorphismGroup (Σ i, A i) := by
  classical
  rintro ⟨hA⟩
  refine h ⟨(show Injective fun g : A i ≃ₜ A i ↦ sumMap (A := A) (update (fun _ ↦ .refl _) i g)
    from fun f g hfg ↦ Homeomorph.ext fun x ↦ ?_).countable⟩
  have h1 := DFunLike.congr_fun hfg ⟨i, x⟩
  simp only [sumMap_apply, update_self] at h1
  exact sigma_mk_injective h1

/-- The iterates of a sum of homeomorphisms. -/
theorem iterate_sigma {f : (Σ i, A i) → Σ i, A i} {r : ∀ i, A i ≃ₜ A i}
    (h : ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩) (n : ℕ) (i : ι) (x : A i) :
    f^[n] ⟨i, x⟩ = ⟨i, (r i)^[n] x⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', ih, h]

/-- A uniquely homogeneous space with at least two points has a homeomorphism without fixed
points. -/
theorem not_fixedPoint_of_uniquelyHomogeneous {X : Type} [TopologicalSpace X] [Nontrivial X]
    [hX : UniquelyHomogeneousSpace X] : ¬HomeomorphismFixedPointProperty X := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hf, -⟩ := hX.out x y
  obtain ⟨z, hz⟩ := h.out f
  rw [(hX.out z z).unique hz (rfl : Homeomorph.refl X z = z)] at hf
  exact hxy hf

/-- If no piece has the fixed point property for homeomorphisms, then the sum does not have it
either. -/
theorem not_fixedPoint_sigma (h : ∀ i, ¬HomeomorphismFixedPointProperty (A i)) :
    ¬HomeomorphismFixedPointProperty (Σ i, A i) := by
  have h1 (i : ι) : ∃ f : A i ≃ₜ A i, ∀ x, f x ≠ x := by
    by_contra! h2
    exact h i ⟨h2⟩
  choose r hr using h1
  rintro ⟨h⟩
  obtain ⟨⟨i, x⟩, hx⟩ := h (sumMap r)
  exact hr i x (sigma_mk_injective hx)

/-- If a countable sum of separable spaces has a piece that is not countable dense homogeneous, and
all homeomorphisms preserve the pieces, then the sum is not countable dense homogeneous. -/
theorem not_cdh_sigma [Countable ι] [∀ i, SeparableSpace (A i)] (i : ι)
    (h : ¬CountableDenseHomogeneousSpace (A i)) (hr : Splits A) :
    ¬CountableDenseHomogeneousSpace (Σ i, A i) := by
  classical
  refine fun hX ↦ h ⟨fun D₁ D₂ hD₁ hd₁ hD₂ hd₂ ↦ ?_⟩
  choose E hE hdE using fun i ↦ exists_countable_dense (A i)
  let T (D : Set (A i)) (j : ι) : Set (A j) := Function.update E i D j
  let U (D : Set (A i)) : Set (Σ i, A i) := {x | x.2 ∈ T D x.1}
  have hUc {D : Set (A i)} (hD : D.Countable) : (U D).Countable := by
    have : U D = ⋃ j, Sigma.mk j '' T D j := by
      ext ⟨j, x⟩
      constructor
      · intro hx
        exact mem_iUnion.2 ⟨j, x, hx, rfl⟩
      · intro hx
        obtain ⟨k, y, hy, hyx⟩ := mem_iUnion.1 hx
        cases hyx
        exact hy
    rw [this]
    refine countable_iUnion fun j ↦ Countable.image ?_ _
    by_cases hj : j = i
    · subst hj
      simpa only [T, Function.update_self] using hD
    · simpa only [T, Function.update_of_ne hj] using hE j
  have hUd {D : Set (A i)} (hD : Dense D) : Dense (U D) := by
    rw [dense_iff_inter_open]
    rintro V hV ⟨⟨j, x⟩, hx⟩
    have h1 : Dense (T D j) := by
      by_cases hj : j = i
      · subst hj
        simpa only [T, Function.update_self] using hD
      · simpa only [T, Function.update_of_ne hj] using hdE j
    obtain ⟨y, hy, hy'⟩ := h1.inter_open_nonempty _ (isOpen_sigma_iff.1 hV j) ⟨x, hx⟩
    exact ⟨⟨j, y⟩, hy, hy'⟩
  obtain ⟨f, hf⟩ := hX.out (U D₁) (U D₂) (hUc hD₁) (hUd hd₁) (hUc hD₂) (hUd hd₂)
  obtain ⟨r, hr⟩ := hr f
  have h1 (D : Set (A i)) (x : A i) : (⟨i, x⟩ : Σ i, A i) ∈ U D ↔ x ∈ D := by
    change x ∈ Function.update E i D i ↔ _
    rw [Function.update_self]
  refine ⟨r i, ?_⟩
  ext y
  rw [(r i).image_eq_preimage_symm]
  change (r i).symm y ∈ D₁ ↔ _
  rw [← h1, ← h1, ← hf, ← f.injective.mem_set_image, hr, (r i).apply_symm_apply]

/-! ### The compact-open topology -/

/-- The inclusion of a piece as a continuous map. -/
private def incl (i : ι) : C(A i, Σ i, A i) := ⟨Sigma.mk i, continuous_sigmaMk⟩

private theorem continuous_to_maps {Z Y : Type} [TopologicalSpace Z] [TopologicalSpace Y]
    {g : Z → C(Σ i, A i, Y)} (h : ∀ i, Continuous fun z ↦ (g z).comp (incl i)) :
    Continuous g := by
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun i : ι ↦ range (Sigma.mk (β := A) i))
    (fun i ↦ isOpen_range_sigmaMk) fun x _ ↦ mem_iUnion.2 ⟨x.1, x.2, rfl⟩
  have h1 : {z | MapsTo (g z) K U} =
      ⋂ i ∈ s, {z | MapsTo ((g z).comp (incl i)) (Sigma.mk i ⁻¹' K) U} := by
    ext z
    simp only [mem_ofPred_eq, mem_iInter]
    refine ⟨fun h i _ x hx ↦ h hx, fun h x hx ↦ ?_⟩
    obtain ⟨i, hi, y, rfl⟩ := mem_iUnion₂.1 (hs hx)
    exact h i hi hx
  rw [h1]
  exact isOpen_biInter_finset fun i _ ↦ (ContinuousMap.isOpen_setOfPred_mapsTo
    (IsClosedEmbedding.sigmaMk.isCompact_preimage hK) hU).preimage (h i)

/-- Extending homeomorphisms of a piece by the identity is continuous for the compact-open
topologies. -/
theorem continuous_sumMap_update [DecidableEq ι] (i : ι) :
    let : TopologicalSpace (A i ≃ₜ A i) := compactOpenHomeoTopology (A i)
    Continuous fun g : A i ≃ₜ A i ↦
      (sumMap (A := A) (update (fun _ ↦ .refl _) i g)).toContinuousMap := by
  intro
  have hc : Continuous fun h : A i ≃ₜ A i ↦ h.toContinuousMap := continuous_induced_dom
  refine continuous_to_maps fun j ↦ ?_
  by_cases hj : j = i
  · subst hj
    refine ((ContinuousMap.continuous_postcomp (incl (A := A) j)).comp hc).congr fun g ↦
      ContinuousMap.ext fun x ↦ ?_
    change _ = sumMap (update (fun _ ↦ .refl _) j g) ⟨j, x⟩
    rw [sumMap_apply, update_self]
    rfl
  · refine (continuous_const (y := incl (A := A) j)).congr fun g ↦ ContinuousMap.ext fun x ↦ ?_
    change _ = sumMap (update (fun _ ↦ .refl _) i g) ⟨j, x⟩
    rw [sumMap_apply, update_of_ne hj]
    rfl

/-- The compact-open topology makes the homeomorphism group of the sum a topological group if and
only if it does so for all pieces. -/
theorem compactOpen_sigma_iff (hA : Splits A) :
    CompactOpenHomeoGroup (Σ i, A i) ↔ ∀ i, CompactOpenHomeoGroup (A i) := by
  classical
  let (i : ι) : TopologicalSpace (A i ≃ₜ A i) := compactOpenHomeoTopology (A i)
  let : TopologicalSpace ((Σ i, A i) ≃ₜ Σ i, A i) := compactOpenHomeoTopology (Σ i, A i)
  choose r hr using hA
  have hc (i : ι) : Continuous fun h : A i ≃ₜ A i ↦ h.toContinuousMap := continuous_induced_dom
  have hc' : Continuous fun h : (Σ i, A i) ≃ₜ Σ i, A i ↦ h.toContinuousMap :=
    continuous_induced_dom
  have hincl (i : ι) : IsInducing fun g : C(A i, A i) ↦ (incl (A := A) i).comp g :=
    ContinuousMap.isInducing_postcomp _ IsEmbedding.sigmaMk.isInducing
  have hrc (i : ι) : Continuous fun f ↦ r f i := by
    refine continuous_induced_rng.2 ((hincl i).continuous_iff.2 ?_)
    have h1 : Continuous fun f : (Σ i, A i) ≃ₜ Σ i, A i ↦ f.toContinuousMap.comp (incl i) :=
      (ContinuousMap.continuous_precomp _).comp hc'
    exact h1.congr fun f ↦ ContinuousMap.ext fun x ↦ hr f i x
  constructor
  · intro h i
    let s (g : A i ≃ₜ A i) : (Σ i, A i) ≃ₜ Σ i, A i := sumMap (update (fun _ ↦ .refl _) i g)
    have hsi (g : A i ≃ₜ A i) (x : A i) : s g ⟨i, x⟩ = ⟨i, g x⟩ := by
      rw [sumMap_apply, update_self]
    have hsc : Continuous s := continuous_induced_rng.2 (continuous_sumMap_update i)
    refine ⟨?_, ?_⟩
    · refine ((hrc i).comp (h.continuous_comp.comp (hsc.prodMap hsc))).congr fun p ↦ ?_
      refine Homeomorph.ext fun x ↦ sigma_mk_injective (i := i) ?_
      refine (hr _ i x).symm.trans ?_
      change s p.2 (s p.1 ⟨i, x⟩) = _
      rw [hsi, hsi]
      rfl
    · refine ((hrc i).comp (h.continuous_symm.comp hsc)).congr fun g ↦ ?_
      refine Homeomorph.ext fun x ↦ sigma_mk_injective (i := i) ?_
      refine (hr _ i x).symm.trans ?_
      change (s g).symm ⟨i, x⟩ = _
      rw [(s g).symm_apply_eq, hsi, g.apply_symm_apply]
  · intro h
    refine ⟨continuous_induced_rng.2 (continuous_to_maps fun i ↦ ?_),
      continuous_induced_rng.2 (continuous_to_maps fun i ↦ ?_)⟩
    · refine ((hincl i).continuous.comp ((hc i).comp ((h i).continuous_comp.comp
        ((hrc i).prodMap (hrc i))))).congr fun p ↦ ContinuousMap.ext fun x ↦ ?_
      change _ = p.2 (p.1 ⟨i, x⟩)
      rw [hr, hr]
      rfl
    · refine ((hincl i).continuous.comp ((hc i).comp ((h i).continuous_symm.comp
        (hrc i)))).congr fun f ↦ ContinuousMap.ext fun x ↦ ?_
      change (⟨i, (r f i).symm x⟩ : Σ i, A i) = f.symm ⟨i, x⟩
      rw [eq_comm, f.symm_apply_eq, hr, (r f i).apply_symm_apply]

/-- If every homeomorphism of a sum maps every piece onto itself, then the sum has a topological
homeomorphism group in the compact-open topology if and only if every piece has one. -/
theorem compactOpen_sigma_iff_of_image
    (h : ∀ (f : (Σ i, A i) ≃ₜ Σ i, A i) i, f '' range (Sigma.mk i) = range (Sigma.mk i)) :
    CompactOpenHomeoGroup (Σ i, A i) ↔ ∀ i, CompactOpenHomeoGroup (A i) :=
  compactOpen_sigma_iff (exists_restrict_of_image h)

end TopologyByExample.SumPieces
