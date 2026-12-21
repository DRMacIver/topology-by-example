/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen

/-!
# Gluing group-valued path transports over an open cover

Suppose each member of a cover comes with a functor defined on the entire
fundamental groupoid. When the functors agree on paths in their overlaps,
their restrictions can be realised on loops by one homomorphism.
On a simply connected chart, choose routes from a common base point.
The functor values of those routes give changes of coordinates between
charts that are constant along paths in the overlaps. The corresponding
covering space supplies the required holonomy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset

variable {X I J G : Type} [TopologicalSpace X] [PathConnectedSpace X] [Group G]
    (A : SimplyConnectedAtlas X J) (r : X) (U : I → Set X)
    (F : I → FundamentalGroupoid X ⥤ SingleObj G)

private def patch (p : I × J) := U p.1 ∩ A.chart p.2

private def weight (p : I × J) (x : X) : G := by
  classical
  exact if h : x ∈ A.chart p.2 then (F p.1).map (A.chartRoute r p.2 h) else 1

private theorem weight_transport (p : I × J) {x y : X} (γ : Path x y)
    (h : range γ ⊆ A.chart p.2) :
    weight A r F p y =
      ((F p.1).map (FundamentalGroupoid.fromPath (.mk γ)) : G) * weight A r F p x := by
  have hx := h ⟨0, γ.source⟩
  have hy := h ⟨1, γ.target⟩
  unfold weight
  rw [dite_eq_left hy, dite_eq_left hx, ← A.chartRoute_comp r p.2 hx hy γ h, Functor.map_comp]
  rfl

variable [LocallyPathConnectedSpace X] (ho : ∀ i, IsOpen (U i))
    (agree : ∀ i j, ∀ {x y : X} (γ : Path x y), range γ ⊆ U i ∩ U j →
      ((F i).map (FundamentalGroupoid.fromPath (.mk γ)) : G) =
        (F j).map (FundamentalGroupoid.fromPath (.mk γ)))

private def transitions [TopologicalSpace G] [DiscreteTopology G]
    (idx : X → I × J) (hi : ∀ x, x ∈ patch A U (idx x)) :
    DiscreteTransitionSystem X (I × J) G where
  chart := patch A U
  open_chart p := (ho p.1).inter (A.open_chart p.2)
  index := idx
  mem_chart_index := hi
  transition p q x := (weight A r F q x)⁻¹ * weight A r F p x
  transition_self _ _ _ := inv_mul_cancel _
  transition_comp _ _ _ _ _ := by simp [mul_assoc]
  continuousOn_transition p q x hx := by
    have h : IsOpen (patch A U p ∩ patch A U q) :=
      ((ho p.1).inter (A.open_chart p.2)).inter ((ho q.1).inter (A.open_chart q.2))
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := (weight A r F q x)⁻¹ * weight A r F p x)).congr_of_eventuallyEq
      ?_
    filter_upwards [(h.pathComponentIn x).mem_nhds (mem_pathComponentIn_self hx)] with y hy
    obtain ⟨γ, hγ⟩ := hy
    have hp : range γ ⊆ patch A U p := by rintro _ ⟨t, rfl⟩; exact (hγ t).1
    have hq : range γ ⊆ patch A U q := by rintro _ ⟨t, rfl⟩; exact (hγ t).2
    change (weight A r F q y)⁻¹ * weight A r F p y = _
    rw [weight_transport A r F p γ (hp.trans inter_subset_right),
      weight_transport A r F q γ (hq.trans inter_subset_right),
      agree p.1 q.1 γ (subset_inter (hp.trans inter_subset_left) (hq.trans inter_subset_left))]
    simp [mul_assoc]

include A ho agree in
/-- Agreement on paths in pairwise intersections suffices for a common loop homomorphism. -/
public theorem glueLoopHom (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ φ : FundamentalGroup X r →* G, ∀ i (hr : r ∈ U i)
      (g : FundamentalGroup (U i) ⟨r, hr⟩),
      φ (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr⟩ g) =
        loopHom (F i) r (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr⟩ g) := by
  let _ : TopologicalSpace G := ⊥
  let _ : DiscreteTopology G := ⟨rfl⟩
  choose k hk using hc
  let idx (x : X) := (k x, A.index x)
  have hi (x : X) : x ∈ patch A U (idx x) := ⟨hk x, A.mem_chart_index x⟩
  let T := transitions A r U F ho agree idx hi
  let b (x : X) := weight A r F (idx x) x
  refine ⟨(MulAut.conj (b r)).toMonoidHom.comp (loopHom T.holonomy r), ?_⟩
  intro i hr g
  let m : C(U i, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let D := FundamentalGroupoid.map m
  let P {x y : FundamentalGroupoid (U i)} (p : x ⟶ y) :=
    (T.holonomy.map (D.map p) : G) =
      (b y.as.val)⁻¹ * ((F i).map (D.map p) : G) * b x.as.val
  have h : P g.asHom := by
    refine fundamentalGroupoid_openCover_induction (fun j ↦ m ⁻¹' A.chart j)
      (fun j ↦ (A.open_chart j).preimage m.continuous)
      (by rw [← preimage_iUnion, A.cover_eq_univ, preimage_univ]) P ?_ ?_ ?_ g.asHom
    · intro x
      unfold P
      rw [D.map_id, T.holonomy.map_id, (F i).map_id]
      change (1 : G) = _ * 1 * _
      simp
    · intro x y z f g hf hg
      unfold P at *
      rw [D.map_comp, Functor.map_comp, Functor.map_comp, SingleObj.comp_as_mul,
        SingleObj.comp_as_mul, hf, hg]
      simp [mul_assoc]
    · intro j x y γ hγ
      let δ := γ.map m.continuous
      have hd : range δ ⊆ patch A U (i, j) := by
        rintro _ ⟨t, rfl⟩
        exact ⟨(γ t).property, hγ ⟨t, rfl⟩⟩
      let p := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk δ)
      change (T.holonomy.map p : G) = _ * ((F i).map p : G) * _
      rw [T.holonomy_of_range_subset_chart δ (i, j) hd]
      change ((b y.val)⁻¹ * weight A r F (i, j) (m y)) *
        ((weight A r F (i, j) (m x))⁻¹ * b x.val) = _
      rw [weight_transport A r F (i, j) δ (hd.trans inter_subset_right)]
      simp [p, mul_assoc]
  change b r * (T.holonomy.map (D.map g.asHom) : G) * (b r)⁻¹ = (F i).map (D.map g.asHom)
  unfold P at h
  rw [h]
  simp [mul_assoc]

include A ho in
/-- If routes from the base point stay inside every patch containing the endpoint,
local agreement of loop homomorphisms on overlaps gives a common extension. -/
public theorem glueAlongRoutes (hc : ∀ x, ∃ i, x ∈ U i)
    (route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i)
    (ψ : I → FundamentalGroup X r →* G)
    (he : ∀ i j, ∀ γ : Path r r, range γ ⊆ U i ∩ U j →
      ψ i (.of (FundamentalGroupoid.fromPath (.mk γ))) =
        ψ j (.of (FundamentalGroupoid.fromPath (.mk γ)))) :
    ∃ φ : FundamentalGroup X r →* G, ∀ i (hr : r ∈ U i)
      (g : FundamentalGroup (U i) ⟨r, hr⟩),
      φ (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr⟩ g) =
        ψ i (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr⟩ g) := by
  have routes (x : X) : ∃ γ : Path r x, (∀ i, x ∈ U i → range γ ⊆ U i) ∧
      ∀ h : x = r, γ = (Path.refl r).cast rfl h := by
    by_cases hx : x = r
    · subst x
      exact ⟨Path.refl r, fun _ hr _ ⟨_, ht⟩ ↦ ht ▸ hr, fun _ ↦ rfl⟩
    obtain ⟨γ, hγ⟩ := route x
    exact ⟨γ, hγ, fun h ↦ (hx h).elim⟩
  choose R hR h0 using routes
  let ρ (x : X) := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (R x))
  let L (i : I) := routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ (ψ i)
  have same (i j : I) {x y : X} (γ : Path x y) (h : range γ ⊆ U i ∩ U j) :
      ((L i).map (FundamentalGroupoid.fromPath (.mk γ)) : G) =
        (L j).map (FundamentalGroupoid.fromPath (.mk γ)) := by
    have hrs (z) (hz : z ∈ U i ∩ U j) : range (R z) ⊆ U i ∩ U j :=
      subset_inter (hR z i hz.1) (hR z j hz.2)
    have hg : range ((R x).trans (γ.trans (R y).symm)) ⊆ U i ∩ U j := by
      rw [Path.trans_range, Path.trans_range, Path.symm_range]
      exact union_subset (hrs x (h ⟨0, γ.source⟩)) (union_subset h (hrs y (h ⟨1, γ.target⟩)))
    have hp := he i j _ hg
    rw [fromPath_trans, fromPath_trans, ← inv_fromPath] at hp
    exact hp
  obtain ⟨φ, hφ⟩ := glueLoopHom A r U L ho same hc
  refine ⟨φ, fun i hr g ↦ (hφ i hr g).trans ?_⟩
  have hρ : ρ r = 𝟙 _ := by unfold ρ; rw [h0 r rfl]; rfl
  let q := FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U i, X)) ⟨r, hr⟩ g
  change ψ i (End.of (ρ r ≫ q.asHom ≫ inv (ρ r))) = ψ i q
  simp [hρ]
  rfl

end TopologyByExample.AsphericalUnion
