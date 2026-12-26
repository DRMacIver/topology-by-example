/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.JoinExtend
import TopologyByExample.OpenProblems.Resolved.JoinSpace
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.RankCompare
import TopologyByExample.OpenProblems.Resolved.TrLDim

/-!
# The transfinite dimension modulo a join of polyhedra

For compact polyhedra `L₁` and `L₂` and a normal space `X`, the transfinite dimension of `X` modulo
the join of `L₁` and `L₂` is at most that modulo `L₁`; in particular the dimension modulo the
suspension of `L` is at most that modulo `L`. Every partial map to the join is controlled by a
partial map to `L₁`, and hence by all the infinitely many partial maps extending the latter. The
comparison of the ordinal invariants for such an assignment gives the inequality.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.JoinDim

open QagtPartQ1

variable {X L : Type} [TopologicalSpace X] [TopologicalSpace L]

/-- The partial map extends over the open set `U`. -/
def Ext (φ : PartialContMap X L) (U : Set X) : Prop :=
  IsOpen U ∧ φ.val.fst ⊆ U ∧ ∃ g : U → L, Continuous g ∧
    ∀ (x : X) (hx : x ∈ φ.val.fst) (hu : x ∈ U), g ⟨x, hu⟩ = φ.val.snd ⟨x, hx⟩

theorem isInessential_iff {k : ℕ} (φ : Fin k → PartialContMap X L) :
    IsInessentialPCSeq (fun _ ↦ L) (fun _ ↦ inferInstance) (fun j ↦ (φ j).val.fst)
      (fun j ↦ (φ j).val.snd) ↔ ∃ U : Fin k → Set X, (∀ j, Ext (φ j) (U j)) ∧ ⋃ j, U j = univ :=
  ⟨fun ⟨U, h1, h2, h3⟩ ↦ ⟨U, fun j ↦ ⟨(h1 j).1, (h1 j).2, h3 j⟩, h2⟩,
    fun ⟨U, h1, h2⟩ ↦ ⟨U, fun j ↦ ⟨(h1 j).1, (h1 j).2.1⟩, h2, fun j ↦ (h1 j).2.2⟩⟩

theorem exists_ext [NormalSpace X] {m : ℕ} {K : Set (Finset (Fin m))}
    (hK : IsSimplicialComplex m K) (e : L ≃ₜ GeomRealization K) (φ : PartialContMap X L) :
    ∃ U, Ext φ U := by
  obtain ⟨f, O, hf, hO, hFO, hfO, hfF⟩ := Polyhedron.exists_nhds_extension hK φ.property.1
    (e.continuous.comp φ.property.2)
  refine ⟨O, hO, hFO, fun x ↦ e.symm ⟨f x, hfO x x.property⟩, e.symm.continuous.comp
    (Continuous.subtype_mk (hf.comp continuous_subtypeVal) _), fun x hx hu ↦ ?_⟩
  rw [e.symm_apply_eq]
  exact Subtype.ext (hfF ⟨x, hx⟩)

/-- A map of a closed set that is not open has infinitely many extensions to closed sets. -/
theorem infinite_extensions [NormalSpace X] [T1Space X] {m : ℕ} {K : Set (Finset (Fin m))}
    (hK : IsSimplicialComplex m K) (e : L ≃ₜ GeomRealization K) {E : Set X} (hE : IsClosed E)
    (hEo : ¬ IsOpen E) {g : X → Fin m → ℝ} (hg : ContinuousOn g E)
    (hgE : MapsTo g E (GeomRealization K)) :
    {ψ : PartialContMap X L | E ⊆ ψ.val.fst ∧
      ∀ (x : X) (hx : x ∈ ψ.val.fst), x ∈ E → (e (ψ.val.snd ⟨x, hx⟩)).val = g x}.Infinite := by
  intro hfin
  obtain ⟨f, O, hf, hO, hEO, hfO, hfE⟩ := Polyhedron.exists_nhds_extension hK hE
    (f := fun x ↦ ⟨g x, hgE x.property⟩)
    (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.1 hg) _)
  -- the restrictions of the extension to closed sets
  have hres : ∀ N : Set X, IsClosed N → E ⊆ N → N ⊆ O → ∃ ψ ∈ {ψ : PartialContMap X L |
      E ⊆ ψ.val.fst ∧ ∀ (x : X) (hx : x ∈ ψ.val.fst), x ∈ E → (e (ψ.val.snd ⟨x, hx⟩)).val = g x},
      ψ.val.fst = N := by
    intro N hN hEN hNO
    refine ⟨⟨⟨N, fun x ↦ e.symm ⟨f x, hfO x (hNO x.property)⟩⟩, hN, e.symm.continuous.comp
      (Continuous.subtype_mk (hf.comp continuous_subtypeVal) _)⟩, ⟨hEN, fun x hx hxE ↦ ?_⟩, rfl⟩
    simp only [e.apply_symm_apply]
    exact hfE ⟨x, hxE⟩
  -- the intersection of the interiors of all domains that are neighbourhoods of `E`
  let W : Set X := O ∩ ⋂ ψ ∈ {ψ : PartialContMap X L |
      E ⊆ ψ.val.fst ∧ ∀ (x : X) (hx : x ∈ ψ.val.fst), x ∈ E → (e (ψ.val.snd ⟨x, hx⟩)).val = g x},
      interior ψ.val.fst ∪ {x | ¬ E ⊆ interior ψ.val.fst}
  have hW : IsOpen W := by
    refine hO.inter (hfin.isOpen_biInter fun ψ _ ↦ isOpen_interior.union ?_)
    exact isOpen_const
  have hEW : E ⊆ W := fun x hx ↦ ⟨hEO hx, mem_iInter₂.2 fun ψ _ ↦
    (em (E ⊆ interior ψ.val.fst)).imp (fun h ↦ h hx) id⟩
  obtain ⟨x, hxW, hxE⟩ : ∃ x ∈ W, x ∉ E := by
    by_contra! h
    exact hEo (hEW.antisymm h ▸ hW)
  obtain ⟨V, hV, hEV, hVc⟩ := normal_exists_closure_subset hE (hW.sdiff isClosed_singleton)
    (fun y hy ↦ ⟨hEW hy, fun h ↦ hxE (mem_singleton_iff.1 h ▸ hy)⟩ : E ⊆ W \ {x})
  obtain ⟨ψ, hψ, hψN⟩ := hres (closure V) isClosed_closure (hEV.trans subset_closure)
    (hVc.trans (sdiff_subset.trans inter_subset_left))
  have hEi : E ⊆ interior ψ.val.fst := by
    rw [hψN]
    exact hEV.trans (interior_maximal subset_closure hV)
  have hx := (mem_iInter₂.1 hxW.2 ψ hψ).resolve_right (not_not.2 hEi)
  rw [hψN] at hx
  exact (hVc (interior_subset hx)).2 rfl

/-- The transfinite dimension modulo a join is at most that modulo the first factor. -/
theorem trLDimLe_join [NormalSpace X] [T1Space X] {m n : ℕ} {K₁ : Set (Finset (Fin m))}
    {K₂ : Set (Finset (Fin n))} (h₁ : IsSimplicialComplex m K₁) (h₂ : IsSimplicialComplex n K₂)
    {L' : Type} [TopologicalSpace L'] (e₁ : L ≃ₜ GeomRealization K₁)
    (e : L' ≃ₜ GeomRealization (joinC K₁ K₂)) {α : Ordinal.{0}} (h : TrLDimLe α L X) :
    TrLDimLe α L' X := by
  classical
  have hctl := fun φ : PartialContMap X L' ↦
    exists_controlling h₁ h₂ φ.property.1 (e.continuous.comp φ.property.2)
  choose E g hE hg hgE hctl using hctl
  -- the extensions of a partial map from those of its controlling map
  have hext : ∀ (φ : PartialContMap X L') (U : Set X) (G : X → Fin m → ℝ), IsOpen U → E φ ⊆ U →
      ContinuousOn G U → MapsTo G U (GeomRealization K₁) → EqOn G (g φ) (E φ) →
      ∃ V, Ext φ V ∧ U ⊆ V := by
    intro φ U G hU hEU hG hGU hGE
    obtain ⟨V, H, hV, hUV, hFV, hH, hHV, hHF⟩ := hctl φ U G hU hEU hG hGU hGE
    refine ⟨V, ⟨hV, hFV, fun x ↦ e.symm ⟨H x, hHV x.property⟩, e.symm.continuous.comp
      (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.1 hH) _),
      fun x hx hu ↦ ?_⟩, hUV⟩
    rw [e.symm_apply_eq]
    exact Subtype.ext (hHF ⟨x, hx⟩)
  refine RankCompare.borstOrdLe_of_lifts (fun φ ↦ {ψ : PartialContMap X L | E φ ⊆ ψ.val.fst ∧
    ∀ (x : X) (hx : x ∈ ψ.val.fst), x ∈ E φ → (e₁ (ψ.val.snd ⟨x, hx⟩)).val = g φ x}) ?_ ?_ h
  · rintro σ ⟨hσ, -, hσe⟩ φ hφ
    refine infinite_extensions h₁ e₁ (hE φ) (fun hEo ↦ ?_) (hg φ) (hgE φ)
    -- the map extends over the whole space
    obtain ⟨V, hV, hVu⟩ := hext φ univ
      (fun x ↦ if x ∈ E φ then g φ x else (Polyhedron.vert h₁ ⟨0, h₁.1⟩).val) isOpen_univ
      (subset_univ _) (by
        refine continuousOn_univ.2 (continuous_iff_continuousAt.2 fun x ↦ ?_)
        by_cases hx : x ∈ E φ
        · refine ((hg φ).continuousAt (hEo.mem_nhds hx)).congr ?_
          filter_upwards [hEo.mem_nhds hx] with y hy
          exact (ite_eq_left hy).symm
        · refine (continuousAt_const (y := (Polyhedron.vert h₁ ⟨0, h₁.1⟩).val)).congr ?_
          filter_upwards [(hE φ).isOpen_compl.mem_nhds hx] with y hy
          exact (ite_eq_right hy).symm) (fun x _ ↦ by
        by_cases hx : x ∈ E φ
        · simp only [ite_eq_left hx]
          exact hgE φ hx
        · simp only [ite_eq_right hx]
          exact (Polyhedron.vert h₁ ⟨0, h₁.1⟩).property) fun x hx ↦ ite_eq_left hx
    have := hσ.to_subtype
    obtain ⟨k, ⟨f⟩⟩ := Finite.exists_equiv_fin σ
    have hj : ∀ j : Fin k, ∃ U, Ext (f.symm j).val U ∧ ((f.symm j).val = φ → U = univ) := by
      intro j
      by_cases hjφ : (f.symm j).val = φ
      · exact ⟨V, hjφ ▸ hV, fun _ ↦ univ_subset_iff.1 hVu⟩
      · obtain ⟨U, hU⟩ := exists_ext (isSimplicialComplex_joinC h₁ h₂) e (f.symm j).val
        exact ⟨U, hU, fun h ↦ absurd h hjφ⟩
    choose U hU hU' using hj
    refine hσe k f.symm ((isInessential_iff fun j ↦ (f.symm j).val).2 ⟨U, hU, ?_⟩)
    refine univ_subset_iff.1 ((hU' (f ⟨φ, hφ⟩) ?_).symm.subset.trans (subset_iUnion U _))
    rw [f.symm_apply_apply]
  · rintro σ ⟨hσ, hσn, hσe⟩ l ⟨hinj, hl⟩
    refine ⟨hσ.image l, hσn.image l, fun k f hk ↦ ?_⟩
    obtain ⟨U, hU, hUu⟩ := (isInessential_iff fun j ↦ (f j).val).1 hk
    let b : σ ≃ l '' σ := Equiv.Set.imageOfInjOn l σ hinj
    have hb : ∀ s, (b s).val = l s.val := fun s ↦ rfl
    have hj : ∀ j : Fin k, ∃ V, Ext (b.symm (f j)).val V ∧ U j ⊆ V := by
      intro j
      have hψ : (f j).val = l (b.symm (f j)).val := by rw [← hb, b.apply_symm_apply]
      obtain ⟨h1, h2⟩ := hl _ (b.symm (f j)).property
      rw [← hψ] at h1 h2
      obtain ⟨hUo, hFU, G, hG, hGF⟩ := hU j
      refine hext _ (U j) (fun x ↦ if hx : x ∈ U j then (e₁ (G ⟨x, hx⟩)).val else 0) hUo
        (h1.trans hFU) ?_ ?_ ?_
      · rw [continuousOn_iff_continuous_domRestrict]
        convert continuous_subtypeVal.comp (e₁.continuous.comp hG) using 1
        ext x : 1
        simp only [domRestrict_apply, x.property, ↓reduceDIte]
        rfl
      · intro x hx
        simp only [hx, ↓reduceDIte]
        exact (e₁ _).property
      · intro x hx
        simp only [hFU (h1 hx), ↓reduceDIte]
        rw [hGF x (h1 hx)]
        exact h2 x (h1 hx) hx
    choose V hV hUV using hj
    exact hσe k (f.trans b.symm) ((isInessential_iff fun j ↦ (b.symm (f j)).val).2
      ⟨V, hV, univ_subset_iff.1 (hUu.symm.subset.trans (iUnion_mono hUV))⟩)

/-- TBE-OP-4709: the transfinite dimension modulo a join of compact polyhedra is at most that
modulo a factor. -/
theorem op4709 : FedorchukTrJoinDimLeFactorTrDim := by
  rintro L₁ L₂ X t₁ t₂ tX α ⟨m, K₁, h₁, ⟨e₁⟩⟩ ⟨n, K₂, h₂, ⟨e₂⟩⟩ hN hT h
  have := compactSpace_of_polyhedron e₁
  have := compactSpace_of_polyhedron e₂
  obtain ⟨e⟩ := nonempty_homeomorph_join h₁ h₂ e₁ e₂
  let _ := topJoinTop t₁ t₂
  exact trLDimLe_join h₁ h₂ e₁ e h

/-- TBE-OP-4611: the transfinite dimension modulo the suspension of a compact polyhedron is at most
that modulo the polyhedron. -/
theorem op4611 : FedorchukTrSuspensionDimLeTrDim := by
  rintro L X tL tX α ⟨m, K₁, h₁, ⟨e₁⟩⟩ hN hT h
  obtain ⟨n, K₂, h₂, ⟨e₂⟩⟩ := CircleExtensor.isCompactPolyhedron_bool
  have := compactSpace_of_polyhedron e₁
  obtain ⟨e⟩ := nonempty_homeomorph_join h₁ h₂ e₁ e₂
  obtain ⟨e'⟩ := nonempty_homeomorph_swap (L₁ := Bool) (L₂ := L)
  let _ := topSuspensionTop tL
  let _ := topJoinTop tL (inferInstance : TopologicalSpace Bool)
  exact trLDimLe_join h₁ h₂ e₁ (e'.trans e) h

end TopologyByExample.OpenProblems.Resolved.JoinDim
