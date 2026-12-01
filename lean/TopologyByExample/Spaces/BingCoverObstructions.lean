/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingCylinders
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.FullNormality

/-!
# Covering obstructions in Bing's space and Michael's subspace

An open cover meeting the principal points separately forces every refinement to select distinct
neighbourhoods of them. In the full cube infinitely many selected cylinders have a common point.
In the finite-support subspace any two such cylinders still contain a common finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Topology
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- The principal point in Michael's closed subspace. -/
def mPoint (r : ℝ) : Michael := ⟨point r, Or.inl (mem_range_self _)⟩

/-- The principal labelling remains injective in Michael’s subspace. -/
theorem mPoint_injective : Function.Injective mPoint := fun _ _ h ↦
  point_injective (congrArg Subtype.val h)

/-- Principal neighbourhoods in Michael’s subspace are restricted cylinders. -/
theorem nhds_mPoint (r : ℝ) : (𝓝 (mPoint r)).HasBasis (fun _ ↦ True)
    (fun f ↦ Subtype.val ⁻¹' cyl (point r) f) := by
  rw [mPoint, nhds_subtype_eq_comap]
  exact (nhds_point r).comap _

private def separatingCover {X : Type*} [TopologicalSpace X] (e : ℝ → X) : Set (Set X) :=
  {u | IsOpen u ∧ (e ⁻¹' u).Subsingleton}

private theorem covers {X : Type*} [TopologicalSpace X] (e : ℝ → X) (g : X → Space)
    (hg : Continuous g) (he : ∀ r, g (e r) = point r) : ⋃₀ separatingCover e = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hx : g x ∈ range point
  · obtain ⟨r, hr⟩ := hx
    refine mem_sUnion.2 ⟨g ⁻¹' yes {r}, ⟨(isClopen_yes _).isOpen.preimage hg, ?_⟩, ?_⟩
    · intro a ha b hb
      have h (t : ℝ) (ht : t ∈ e ⁻¹' (g ⁻¹' yes {r})) : t = r := by
        change g (e t) ∈ yes {r} at ht
        rwa [he] at ht
      exact (h a ha).trans (h b hb).symm
    · change g x ∈ yes {r}
      rw [← hr]
      rfl
  · refine mem_sUnion.2 ⟨g ⁻¹' (range point)ᶜ,
      ⟨isClosed_principals.isOpen_compl.preimage hg, ?_⟩, hx⟩
    intro a ha _ _
    exact (ha ⟨a, (he a).symm⟩).elim

private theorem choose_refinement {X : Type*} [TopologicalSpace X] {e : ℝ → X}
    {V : Set (Set X)} (hcover : ⋃₀ V = univ)
    (href : ∀ v ∈ V, ∃ u ∈ separatingCover e, v ⊆ u) :
    ∃ k : ℝ → V, Function.Injective k ∧ ∀ r, e r ∈ (k r).val := by
  classical
  have h (r : ℝ) : ∃ v : V, e r ∈ v.val := by
    obtain ⟨v, hv, hrv⟩ := mem_sUnion.1 (hcover ▸ mem_univ (e r))
    exact ⟨⟨v, hv⟩, hrv⟩
  choose k hk using h
  refine ⟨k, fun r s he ↦ ?_, hk⟩
  obtain ⟨u, hu, hsub⟩ := href _ (k r).property
  exact hu.2 (hsub (hk r)) (hsub (he.symm ▸ hk s))

/-- Bing's full space is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace Space := by
  intro h
  obtain ⟨V, ho, hc, hf, hr⟩ := h.pointFinite_refinement (separatingCover point)
    (fun _ h ↦ h.1) (covers point id continuous_id fun _ ↦ rfl)
  obtain ⟨k, hk, hkm⟩ := choose_refinement hc hr
  have hb (r : ℝ) := (nhds_point r).mem_iff.1 ((ho _ (k r).property).mem_nhds (hkm r))
  choose f _ hfsub using hb
  obtain ⟨x, hx⟩ := infinite_cylinders f
  exact hx (((hf x).preimage hk.injOn).subset fun r hr ↦ hfsub r hr)

/-- Truncating a vector to a finite set of coordinates gives a member of Michael's subspace. -/
def truncate (x : Space) (f : Finset Coord) : Michael :=
  ⟨⟨x.support ∩ ↑f⟩, Or.inr (f.finite_toSet.subset inter_subset_right)⟩

/-- Truncation preserves all coordinates in the specified finite set. -/
theorem truncate_mem_cyl (x : Space) {f g : Finset Coord} (hf : f ⊆ g) :
    (truncate x g).val ∈ cyl x f := fun _ hq ↦ ⟨And.left, fun h ↦ ⟨h, hf hq⟩⟩

/-- Michael's subspace is not paracompact. -/
theorem michael_not_paracompactSpace : ¬ ParacompactSpace Michael := by
  classical
  intro h
  obtain ⟨V, ho, hc, hf, hr⟩ := paracompactSpace_iff_sets.1 h (separatingCover mPoint)
    (fun _ h ↦ h.1) (covers mPoint Subtype.val continuous_subtypeVal fun _ ↦ rfl)
  obtain ⟨k, hk, hkm⟩ := choose_refinement hc hr
  have hl (r : ℝ) := hf.exists_mem_basis (nhds_mPoint r)
  choose l _ hlfin using hl
  have hb (r : ℝ) := (nhds_mPoint r).mem_iff.1 ((ho _ (k r).property).mem_nhds (hkm r))
  choose b _ hbsub using hb
  let f := fun r ↦ l r ∪ b r
  obtain ⟨x, hx⟩ := infinite_cylinders f
  obtain ⟨r, hrx⟩ := hx.nonempty
  apply hx
  refine ((hlfin r).preimage hk.injOn).subset ?_
  intro s hsx
  let y := truncate x (f r ∪ f s)
  have hr' : y.val ∈ cyl (point r) (f r) :=
    cyl_trans hrx (truncate_mem_cyl x Finset.subset_union_left)
  have hs' : y.val ∈ cyl (point s) (f s) :=
    cyl_trans hsx (truncate_mem_cyl x Finset.subset_union_right)
  exact ⟨y, hbsub s (cyl_anti Finset.subset_union_right hs'),
    cyl_anti Finset.subset_union_left hr'⟩

/-- Michael's space has an open cover with no point-star refinement. -/
theorem michael_not_fullyT4Space : ¬ FullyT4Space Michael := by
  classical
  intro h
  obtain ⟨V, ho, hc, hs⟩ := h.pointStar_refinement (separatingCover mPoint)
    (fun _ h ↦ h.1) (covers mPoint Subtype.val continuous_subtypeVal fun _ ↦ rfl)
  have hchoose (r : ℝ) : ∃ v ∈ V, mPoint r ∈ v :=
    mem_sUnion.1 (hc ▸ mem_univ _)
  choose v hv hrv using hchoose
  have hb (r : ℝ) := (nhds_mPoint r).mem_iff.1 ((ho _ (hv r)).mem_nhds (hrv r))
  choose f _ hf using hb
  obtain ⟨x, hx⟩ := infinite_cylinders f
  obtain ⟨r, hr, s, hsx, hrs⟩ := hx.nontrivial
  let y := truncate x (f r ∪ f s)
  have hyr : y ∈ v r := hf r (cyl_trans hr (truncate_mem_cyl x Finset.subset_union_left))
  have hys : y ∈ v s := hf s (cyl_trans hsx (truncate_mem_cyl x Finset.subset_union_right))
  obtain ⟨u, hu, hsub⟩ := hs y
  exact hrs (hu.2 (hsub _ (hv r) hyr (hrv r)) (hsub _ (hv s) hys (hrv s)))

end TopologyByExample.BingExampleG
