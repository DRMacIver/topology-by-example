/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConeMap
public import TopologyByExample.OpenProblems.Resolved.SuspCoord
import TopologyByExample.OpenProblems.Resolved.ConeGlue
import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.TrLDim
import Mathlib.Tactic

/-!
# Suspensions of two-dimensional complexes

Let the simplices of a complex have at most three vertices, let each vertex be joined by an edge to
a given one, and suppose that the relations of the triangles force each family of elements of a
commutative group indexed by the edges to be trivial. Then the suspension of the realization is an
absolute extensor for the compact metrizable spaces of dimension at most three.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ConeMap

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise JoinCoord Cocycle Polyhedron Modification
  ConeExtensor EdgeCone SuspCoord

variable {m : ℕ} {K : Set (Finset (Fin m))}

public theorem nbhdExt_bool : NbhdExt Bool := by
  obtain ⟨n, K, hK, ⟨e⟩⟩ := CircleExtensor.isCompactPolyhedron_bool
  exact nbhdExt_congr e.symm (nbhdExt_geomRealization hK)

/-- The complex of the edges at one vertex. -/
def star (o : Fin m) : Set (Finset (Fin m)) := {s | ∃ j, s ⊆ {o, j}}

theorem isSimplicialComplex_star (o : Fin m) : IsSimplicialComplex m (star o) :=
  ⟨o.pos, fun i ↦ ⟨i, by simp⟩, fun _ ⟨j, hj⟩ _ hts ↦ ⟨j, hts.trans hj⟩⟩

theorem isApex_star (o : Fin m) : IsApex (star o) o := fun _ ⟨j, hj⟩ ↦
  ⟨j, Finset.insert_subset (by simp) hj⟩

/-- The edges at one vertex contract to the vertex. -/
theorem exists_star_contraction (hK : IsSimplicialComplex m K) {o : Fin m} (ho : ∀ i, {o, i} ∈ K) :
    ∃ (A : Set (GeomRealization K)) (c : GeomRealization K × I → GeomRealization K), IsClosed A ∧
      ContinuousOn c (A ×ˢ univ) ∧ (∀ x ∈ A, c (x, 0) = x) ∧ (∀ x ∈ A, c (x, 1) = vert hK o) ∧
      ∀ (x : GeomRealization K) j, x.val ∈ face {o, j} → x ∈ A := by
  classical
  have hsub : GeomRealization (star o) ⊆ GeomRealization K := by
    rintro x ⟨h0, h1, s, ⟨j, hj⟩, hx⟩
    exact ⟨h0, h1, _, ho j, fun i hi ↦ hj (hx i hi)⟩
  obtain ⟨c, hc, hc0, hc1⟩ := exists_contraction (isSimplicialComplex_star o) (isApex_star o)
  let A : Set (GeomRealization K) := Subtype.val ⁻¹' GeomRealization (star o)
  let c' : GeomRealization K × I → GeomRealization K := fun p ↦
    if h : p.1.val ∈ GeomRealization (star o) then ⟨_, hsub (c (⟨p.1.val, h⟩, p.2)).property⟩
    else p.1
  have hc' : ∀ (x : GeomRealization K) (h : x ∈ A) (t : I),
      c' (x, t) = ⟨_, hsub (c (⟨x.val, h⟩, t)).property⟩ := fun x h t ↦ dite_eq_left h
  refine ⟨A, c', isCompact_geomRealization.isClosed.preimage continuous_subtypeVal, ?_,
    fun x hx ↦ ?_, fun x hx ↦ ?_, fun x j hx ↦ ⟨hx.1, hx.2.1, _, ⟨j, Subset.rfl⟩, hx.2.2⟩⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have h : Continuous fun p : ↥(A ×ˢ (univ : Set I)) ↦
        (⟨_, hsub (c (⟨p.val.1.val, p.property.1⟩, p.val.2)).property⟩ : GeomRealization K) := by
      refine (continuous_subtypeVal.comp (hc.comp (Continuous.prodMk ?_ ?_))).subtype_mk _
      · exact (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).subtype_mk _
      · exact continuous_snd.comp continuous_subtypeVal
    convert h using 1
    exact funext fun p ↦ hc' p.val.1 p.property.1 p.val.2
  · rw [hc' x hx, hc0]
  · rw [hc' x hx, hc1]
    exact Subtype.ext (funext fun k ↦ (vert_apply _ o k).trans (vert_apply hK o k).symm)

/-- The suspension of the realization is an absolute extensor in dimension three. -/
public theorem ext_suspension (hK : IsSimplicialComplex m K) (hc : ∀ s ∈ K, s.card ≤ 3)
    {o : Fin m} (ho : ∀ i, {o, i} ∈ K) (hr : Rigid K o) :
    Ext 4 (TopJoin Bool (GeomRealization K)) := by
  classical
  have hne : Nonempty (GeomRealization K) := ⟨vert hK o⟩
  have hK' := isSimplicialComplex_coned hK
  have hne' : Nonempty (GeomRealization (coned K)) := ⟨vert hK' 0⟩
  have hM : NbhdExt (TopJoin Bool (GeomRealization K)) :=
    nbhdExt_join nbhdExt_bool (nbhdExt_geomRealization hK)
  obtain ⟨A, c, hA, hcA, hc0, hc1, hAe⟩ := exists_star_contraction hK ho
  obtain ⟨H, hH, hH0, hHa, hHb, hH0', hH1', hHA⟩ := exists_collapse hM hA (vert hK o) hcA hc0 hc1
  -- the map of the suspension of the larger complex
  obtain ⟨R, hR, hR0, hR1, hRQ⟩ := exists_extension hK ho hr (Q := fun p ↦ H (p, 1))
    (hH.comp (continuous_id.prodMk continuous_const)) hH0' hH1'
    fun x j hx t ↦ hHA x (hAe x j hx) t
  obtain ⟨r, hr, hrR⟩ := exists_descend hR (fun l l' ↦ (hR0 l).trans (hR0 l').symm)
    fun l l' ↦ (hR1 l).trans (hR1 l').symm
  -- the inclusion of the suspension
  obtain ⟨e, he, hee⟩ := exists_inclusion hc
  obtain ⟨ι, hι, hιe⟩ := exists_descend (R := fun p : GeomRealization K × I ↦ quo (e p.1, p.2))
    (continuous_quo.comp ((he.comp continuous_fst).prodMk continuous_snd))
    (fun l l' ↦ quo_zero _ _) fun l l' ↦ quo_one _ _
  -- the homotopy of the suspension
  obtain ⟨D, hD, hDH⟩ := exists_descend (Y := C(I, TopJoin Bool (GeomRealization K)))
    (R := fun p ↦ ⟨fun s ↦ H (p, s), hH.comp (continuous_const.prodMk continuous_id)⟩)
    (ContinuousMap.curry ⟨H, hH⟩).continuous (fun l l' ↦ ContinuousMap.ext fun s ↦ hHa l l' s)
    fun l l' ↦ ContinuousMap.ext fun s ↦ hHb l l' s
  have hD0 : ∀ z, D z 0 = z := fun z ↦ by
    obtain ⟨b, l, t, rfl⟩ := exists_mk z
    rw [hDH]
    exact (hH0 _).trans (quo_ht b l t)
  have hD1 : ∀ z, D z 1 = r (ι z) := fun z ↦ by
    obtain ⟨b, l, t, rfl⟩ := exists_mk z
    rw [hDH, hιe, quo_ht, hrR]
    exact (hRQ (e l) l (hee l).2 (hee l).1 _).symm
  intro X _ _ _ hX F hF f hf
  obtain ⟨g, hg, hgf⟩ := Ext.join nbhdExt_bool (nbhdExt_geomRealization hK') (ext_coned hK) X hX F
    hF (ι ∘ f) (hι.comp hf)
  let z₀ : TopJoin Bool (GeomRealization K) := mk false (vert hK o) 0
  let φ : X → TopJoin Bool (GeomRealization K) := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else z₀
  have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
  have hφF : ContinuousOn φ F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ
  obtain ⟨G, hG, hGH⟩ := exists_extension_of_homotopy hM hF (H := fun p ↦ D (φ p.1) p.2) (by
    have h1 : ContinuousOn (fun p : X × I ↦ (D (φ p.1), p.2)) (F ×ˢ univ) :=
      (hD.comp_continuousOn (hφF.comp continuousOn_fst
        fun (p : X × I) (hp : p ∈ F ×ˢ univ) ↦ hp.1)).prodMk continuousOn_snd
    exact (ContinuousEval.continuous_eval (F := C(I, TopJoin Bool (GeomRealization K)))
      ).comp_continuousOn h1) (hr.comp hg) fun x hx ↦ by
      change D (φ x) 1 = r (g x)
      rw [hD1, hφ ⟨x, hx⟩]
      exact congrArg r (hgf ⟨x, hx⟩).symm
  exact ⟨G, hG, fun x ↦ (hGH x x.property).trans ((hD0 _).trans (hφ x))⟩

end TopologyByExample.OpenProblems.Resolved.ConeMap
