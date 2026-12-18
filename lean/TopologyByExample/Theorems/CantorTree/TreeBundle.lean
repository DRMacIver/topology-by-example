/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeSelection

/-!
# Compact subbundles with prescribed points

Parameterize the parent by two Cantor coordinates. First choose a section
through the prescribed points, then approximate it by a map of both coordinates
that preserves the specified points, is injective on each fibre, avoids the
obstacles off the prescribed points and has nowhere dense parameter range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

attribute [local instance] cc td pe ne

/-- A compact family parametrized injectively in each fibre. -/
structure Bundle where
  /-- Height in the open strip. -/
  h : C(cantorSet × cantorSet, ℝ)
  /-- The heights stay in the interior. -/
  band : ∀ p, h p ∈ Ioo (-1 : ℝ) 1
  /-- Distinct parameters give distinct heights. -/
  inj : ∀ x, Function.Injective fun t ↦ h (x, t)

namespace Bundle
variable (B : Bundle)

/-- Parametrization of the graph. -/
def pt (p : cantorSet × cantorSet) : ℝ × ℝ := (p.1.val, B.h p)

/-- The parametrization is continuous. -/
@[fun_prop]
theorem continuous_pt : Continuous B.pt :=
  (continuous_subtypeVal.comp continuous_fst).prodMk B.h.continuous

/-- The longitude and height jointly recover both parameters. -/
theorem inj_pt : Function.Injective B.pt := by
  rintro ⟨x, u⟩ ⟨y, v⟩ h
  have he : x = y := Subtype.ext (congrArg Prod.fst h)
  subst y
  exact Prod.ext rfl (B.inj x (congrArg Prod.snd h))

/-- The planar set represented by a bundle. -/
def plane := range B.pt

/-- Every bundle is compact in the plane. -/
theorem compact : IsCompact B.plane := isCompact_range B.continuous_pt

/-- Membership amounts to realizing the height at this longitude. -/
theorem mem {x : cantorSet} {y : ℝ} :
    (x.val, y) ∈ B.plane ↔ ∃ t, B.h (x, t) = y := by
  constructor
  · rintro ⟨⟨z, t⟩, h⟩
    have he : z = x := Subtype.ext (congrArg Prod.fst h)
    subst z
    exact ⟨t, congrArg Prod.snd h⟩
  · rintro ⟨t, rfl⟩
    exact ⟨(x, t), rfl⟩

/-- The obstacle is closed with nowhere dense preimages on each fibre. -/
def Sparse (K : Set (ℝ × ℝ)) : Prop :=
  IsClosed K ∧ ∀ x : cantorSet, Dense {t | B.pt (x, t) ∉ K}

/-- The empty obstacle is sparse. -/
theorem sparse_empty : B.Sparse ∅ := ⟨isClosed_empty, fun _ ↦ by simp⟩

/-- Two sparse obstacles can be avoided simultaneously. -/
theorem sparse_union {K L : Set (ℝ × ℝ)} (hk : B.Sparse K) (hl : B.Sparse L) :
    B.Sparse (K ∪ L) := by
  refine ⟨hk.1.union hl.1, fun x ↦ ?_⟩
  have hc : Continuous fun t ↦ B.pt (x, t) := by fun_prop
  have hd := Dense.inter_of_Gδ (hk.1.isOpen_compl.preimage hc).isGδ
    (hl.1.isOpen_compl.preimage hc).isGδ (hk.2 x) (hl.2 x)
  refine Dense.mono ?_ hd
  exact fun _ hy h ↦ h.elim hy.1 hy.2

/-- A finite set of forbidden pins is sparse. -/
theorem sparse_finite {K : Set (ℝ × ℝ)} (hk : K.Finite) : B.Sparse K := by
  refine ⟨hk.isClosed, fun x ↦ dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
  have hi : Function.Injective (fun t ↦ B.pt (x, t)) :=
    fun _ _ h ↦ congrArg Prod.snd (B.inj_pt h)
  exact Conj5CantorCenters.exists_cantor_point_avoiding_countable
    (hk.preimage hi.injOn).countable ho hu

/-- Sparsity passes to closed subsets. -/
theorem sparse_sub {K L : Set (ℝ × ℝ)} (hk : B.Sparse K) (hl : IsClosed L)
    (h : L ⊆ K) : B.Sparse L :=
  ⟨hl, fun x ↦ by
    refine Dense.mono ?_ (hk.2 x)
    exact fun _ hy he ↦ hy (h he)⟩

variable {B}

/-- Finite pins in a bundle lift to a continuous section of the parameter space. -/
theorem section_pins {F : Set (ℝ × ℝ)} (hf : F.Finite)
    (hi : InjOn Prod.fst F) :
    ∃ f : C(cantorSet, cantorSet), ∀ x t, B.pt (x, t) ∈ F → f x = t := by
  classical
  let S := B.pt ⁻¹' F
  have hs : S.Finite := hf.preimage B.inj_pt.injOn
  have hh : ∀ x, ∃ y, ∀ t, (x, t) ∈ S → y = t := by
    intro x
    by_cases hx : ∃ t, (x, t) ∈ S
    · obtain ⟨t, ht⟩ := hx
      exact ⟨t, fun z hz ↦ congrArg Prod.snd (B.inj_pt (hi ht hz rfl))⟩
    exact ⟨Classical.arbitrary _, fun t ht ↦ (hx ⟨t, ht⟩).elim⟩
  choose g hg using hh
  obtain ⟨f, _, h⟩ := finite_selection (open_match (hs.image Prod.fst) g)
    (fun x ↦ ⟨g x, fun _ ↦ rfl⟩)
  exact ⟨f, fun x t ht ↦ (h x ⟨(x, t), ht, rfl⟩).trans (hg x t ht)⟩

/-- A thin subbundle, missing all compact obstacles except for its required pins. -/
theorem child {K F : Set (ℝ × ℝ)} (hk : B.Sparse K) (hf : F.Finite)
    (hfb : F ⊆ B.plane) (f : C(cantorSet, cantorSet))
    (hpin : ∀ x t, B.pt (x, t) ∈ F → f x = t) {ε : ℝ} (hε : 0 < ε) :
    ∃ A : Bundle, A.plane ⊆ B.plane ∧ B.Sparse A.plane ∧ F ⊆ A.plane ∧
      A.plane ∩ K ⊆ F ∧ Thin A.plane ε ∧
      ∀ p, dist (A.h p) (B.h (p.1, f p.1)) < ε := by
  classical
  let c : cantorSet := Classical.arbitrary _
  let S := (fun p : cantorSet × cantorSet ↦ (p.1, c)) '' (B.pt ⁻¹' F)
  have hs : S.Finite := (hf.preimage B.inj_pt.injOn).image _
  let E := (fun p : (cantorSet × cantorSet) × cantorSet ↦ B.pt (p.1.1, p.2)) ⁻¹' K
  have he : IsClosed E := hk.1.preimage (by fun_prop)
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous B.h.continuous) (ε/2) (half_pos hε)
  obtain ⟨g, hg, hfix, havoid, hinj, hnd⟩ := refine_map hs he (fun p ↦ hk.2 p.1)
    (f.comp ⟨Prod.fst, continuous_fst⟩) hδ
  have heq (x t) (ht : B.pt (x, t) ∈ F) : g (x, c) = t :=
    (hfix (x, c) ⟨(x, t), ht, rfl⟩).trans (hpin x t ht)
  have hi (x) : Function.Injective fun t ↦ g (x,t) := by
    intro t u h
    by_cases ht : (x,t) ∈ S
    · by_cases hv : (x,u) ∈ S
      · obtain ⟨p, _, hp⟩ := ht
        obtain ⟨q, _, hq⟩ := hv
        exact (congrArg Prod.snd hp).symm.trans (congrArg Prod.snd hq)
      exact congrArg Prod.snd (hinj _ hv _ h.symm).symm
    exact congrArg Prod.snd (hinj _ ht _ h)
  let A : Bundle := ⟨⟨fun p ↦ B.h (p.1, g p), by fun_prop⟩, fun _ ↦ B.band _,
    fun x ↦ (B.inj x).comp (hi x)⟩
  have hdist (p : cantorSet × cantorSet) : dist (A.h p) (B.h (p.1, f p.1)) < ε/2 := by
    apply hu
    rw [Prod.dist_eq, dist_self, max_lt_iff]
    exact ⟨hδ, (ContinuousMap.dist_lt_iff hδ).mp hg p⟩
  refine ⟨A, ?_, ⟨A.compact.isClosed, fun x ↦ ?_⟩, ?_, ?_, ?_,
    fun p ↦ (hdist p).trans (half_lt_self hε)⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨(p.1, g p), rfl⟩
  · refine Dense.mono ?_ hnd
    intro t ht hm
    obtain ⟨y, hy⟩ := A.mem.mp hm
    exact ht ⟨(x,y), B.inj x hy⟩
  · intro p hp
    obtain ⟨⟨x,t⟩, rfl⟩ := hfb hp
    exact ⟨(x,c), Prod.ext rfl (congrArg (fun y ↦ B.h (x,y)) (heq x t hp))⟩
  · rintro _ ⟨⟨p, rfl⟩, hk'⟩
    by_cases hp : p ∈ S
    · obtain ⟨⟨x,t⟩, ht, rfl⟩ := hp
      change B.pt (x, g (x,c)) ∈ F
      rwa [heq x t ht]
    exact (havoid _ hp hk').elim
  · rintro _ _ z ⟨p, h⟩ hz
    obtain ⟨hx,hy⟩ := Prod.mk.inj (show (p.1.val, A.h p) = _ from h)
    subst_vars
    obtain ⟨t, rfl⟩ := A.mem.mp hz
    apply (dist_triangle_right _ _ (B.h (p.1, f p.1))).trans
    exact (add_lt_add (hdist p) (hdist (p.1,t))).le.trans (by simp)

end Bundle

end TopologyByExample.MetricZFC
