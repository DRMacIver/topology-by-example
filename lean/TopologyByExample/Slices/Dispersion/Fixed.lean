/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Fixed points from a quotient or compactly controlled approximations

The quotient lemma applies to spaces with inseparable fibres over a Hausdorff base.
The approximation lemma allows noncompact summands when all the spurious fixed points
of projected maps are confined to one compact part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Pilot

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Descend a self-map and apply the fixed-point property again over a fixed basepoint.
Only composites with the quotient need to be constant along its fibres. -/
theorem fixedPoint_of_quotient {q : X → Y} (hq : IsQuotientMap q)
    (hdesc : ∀ f : X → X, Continuous f → ∀ x x', q x = q x' → q (f x) = q (f x'))
    (hbase : FixedPointProperty Y)
    (hfibre : ∀ y, FixedPointProperty {x : X // q x = y}) :
    FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨s, hs⟩ := hq.surjective.hasRightInverse
  let g : Y → Y := fun y ↦ q (f (s y))
  have hg : g ∘ q = q ∘ f := funext fun x ↦ hdesc f hf _ _ (hs (q x))
  have cg : Continuous g := hq.continuous_iff.mpr (hg.symm ▸ hq.continuous.comp hf)
  obtain ⟨y, hy⟩ := hbase.out g cg
  have hfix (x : {x // q x = y}) : q (f x.val) = y :=
    (hdesc f hf x.val (s y) (x.property.trans (hs y).symm)).trans hy
  obtain ⟨x, hx⟩ := (hfibre y).out (fun x ↦ ⟨f x.val, hfix x⟩)
    ((hf.comp continuous_subtypeVal).subtype_mk hfix)
  exact ⟨x.val, congrArg Subtype.val hx⟩

/-- In a Hausdorff target the images of two points without disjoint neighbourhoods agree. -/
theorem image_eq_of_meet [T2Space Y] {f : X → Y} (hf : Continuous f) {x x' : X}
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → x' ∈ V → (U ∩ V).Nonempty) :
    f x = f x' := by
  by_contra he
  obtain ⟨U, V, hu, hv, hx, hx', hd⟩ := t2_separation he
  obtain ⟨z, hz, hz'⟩ := h _ _ (hu.preimage hf) (hv.preimage hf) hx hx'
  exact disjoint_left.mp hd (show f z ∈ U from hz) hz'

/-- A point in each fibre inseparable from its whole fibre suffices for descent. -/
theorem fixedPoint_of_hub [T2Space Y] {q : X → Y} (hq : IsQuotientMap q)
    (hub : ∀ y, ∃ a : X, ∀ x, q x = y →
      ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → a ∈ V → (U ∩ V).Nonempty)
    (hbase : FixedPointProperty Y) (hfibre : ∀ y, FixedPointProperty {x // q x = y}) :
    FixedPointProperty X := by
  apply fixedPoint_of_quotient hq _ hbase hfibre
  intro f hf x x' hx
  obtain ⟨a, ha⟩ := hub (q x)
  have aux (z : X) (hz : q z = q x) : q (f z) = q (f a) :=
    image_eq_of_meet (hq.continuous.comp hf) (ha z hz)
  exact (aux x rfl).trans (aux x' hx.symm).symm

/-- Continuous approximation of the identity by maps through fixed-point spaces.
The map back from each model can identify points. On the complement of a fixed compact
set we require that the only possible output is the input. -/
theorem fixedPoint_of_approximations [T2Space X]
    {ι : Type*} {l : Filter ι} [NeBot l]
    {M : ι → Type*} [∀ i, TopologicalSpace (M i)]
    (project : ∀ i, X → M i) (includeModel : ∀ i, M i → X)
    (hp : ∀ i, Continuous (project i)) (he : ∀ i, Continuous (includeModel i))
    (hm : ∀ i, FixedPointProperty (M i))
    {K : Set X} (hk : IsCompact K)
    (hs : ∀ i z, includeModel i (project i z) ≠ z → includeModel i (project i z) ∈ K)
    (ha : ∀ z, ∀ V ∈ 𝓝 z, ∃ W ∈ 𝓝 z,
      ∀ᶠ i in l, ∀ y ∈ W, includeModel i (project i y) ∈ V) :
    FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hn
  have hne (x : X) : f x ≠ x := fun h ↦ hn ⟨x, h⟩
  choose y hy using fun i ↦ (hm i).out (project i ∘ f ∘ includeModel i)
    ((hp i).comp (hf.comp (he i)))
  let x := fun i ↦ includeModel i (y i)
  have hx (i) : includeModel i (project i (f (x i))) = x i :=
    congrArg (includeModel i) (hy i)
  have hxK (i) : x i ∈ K := by
    have hh := hs i (f (x i)) (fun e ↦ hne (x i) (e.symm.trans (hx i)))
    rwa [hx i] at hh
  obtain ⟨a, _, hcl⟩ := hk.exists_mapClusterPt
    (f := l) (u := x) (le_principal_iff.mpr (eventually_map.mpr (Eventually.of_forall hxK)))
  obtain ⟨V, U, hv, hu, hav, hau, hd⟩ := t2_separation (hne a)
  obtain ⟨W, hw, hi⟩ := ha _ _ (hv.mem_nhds hav)
  have hw' : f ⁻¹' W ∈ 𝓝 a := hf.continuousAt hw
  obtain ⟨i, ⟨hiu, hiw⟩, hii⟩ :=
    ((mapClusterPt_iff_frequently.mp hcl _ (inter_mem (hu.mem_nhds hau) hw')).and_eventually
      hi).exists
  have hiv := hii (f (x i)) hiw
  rw [hx] at hiv
  exact disjoint_left.mp hd hiv hiu

end TopologyByExample.Pilot
