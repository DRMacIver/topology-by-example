/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Polish.Bundle01
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Order.IntermediateValue

/-!
# The common boundary of two colours in a connected Polish subspace

At each marked point suppose there are arbitrarily small spheres on which
the colour is that of the centre. If a marked point were isolated among the
points adherent to both colours, two such spheres would trap the other
colour in the intervening annulus. Connectedness rules this out. For a
countable set of marks, Baire's theorem then gives density of the unmarked
points in the common boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Conj5Spikes

variable {X : Type*} [MetricSpace X] {M A B T : Set X}

/-- Points of `M` adherent to both colours in the original topology. -/
def mixed (M A B : Set X) : Set X := M ∩ (closure A ∩ closure B)

/-- A colour cannot be trapped in an open set missing the common boundary if
the trace on `M` of the ambient frontier misses the closure of that colour. -/
theorem trap (hc : IsPreconnected M) (hab : A ∪ B = M) (hd : Disjoint A B)
    {U : Set X} (ho : IsOpen U) (ha : (U ∩ A).Nonempty) (hb : B.Nonempty)
    (hmiss : Disjoint U (mixed M A B)) (hbd : Disjoint (closure U \ U) (M ∩ closure A)) :
    False := by
  have hsub : A ⊆ M := subset_union_left.trans hab.subset
  have hsub' : B ⊆ M := subset_union_right.trans hab.subset
  have hleft {x : X} (hu : x ∈ U) (hm : x ∈ M) (hx : x ∈ closure A) :
      x ∈ U \ closure B :=
    ⟨hu, fun h ↦ disjoint_left.mp hmiss hu ⟨hm, hx, h⟩⟩
  have hcover : M ⊆ (U \ closure B) ∪ (closure (U ∩ A))ᶜ := by
    intro x hx
    by_cases hy : x ∈ closure (U ∩ A)
    · have hxa := closure_mono (show U ∩ A ⊆ A from inter_subset_right) hy
      have hu : x ∈ U := by
        by_contra hn
        exact disjoint_left.mp hbd ⟨closure_mono inter_subset_left hy, hn⟩ ⟨hx, hxa⟩
      exact Or.inl (hleft hu hx hxa)
    · exact Or.inr hy
  have hleftA {z : X} (hz : z ∈ M) (hzU : z ∈ U \ closure B) : z ∈ A :=
    (hab.symm.subset hz).resolve_right fun h ↦ hzU.2 (subset_closure h)
  obtain ⟨x, hx, hxa⟩ := ha
  obtain ⟨y, hy⟩ := hb
  have hy' : y ∉ closure (U ∩ A) := by
    intro hyc
    have hu : y ∈ U \ closure B := (hcover (hsub' hy)).resolve_right (fun h ↦ h hyc)
    exact disjoint_left.mp hd (hleftA (hsub' hy) hu) hy
  obtain ⟨z, hz, hzU, hzc⟩ :=
    hc _ _ (ho.sdiff isClosed_closure) isClosed_closure.isOpen_compl hcover
      ⟨x, hsub hxa, hleft hx (hsub hxa) (subset_closure hxa)⟩ ⟨y, hsub' hy, hy'⟩
  exact hzc (subset_closure ⟨hzU.1, hleftA hz hzU⟩)

/-- Spheres of the given colour avoiding the marked set supply unmarked
points of the same colour arbitrarily close to every point of that colour. -/
theorem color_dense (hc : IsPreconnected M) (hn : M.Nontrivial) (ha : A ⊆ M)
    (hs : ∀ t ∈ T ∩ A, ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧ r < ε ∧
      (∀ x ∈ M, dist x t = r → x ∈ A ∧ x ∉ T)) :
    A ⊆ closure (A \ T) := by
  intro t ht
  by_cases h : t ∈ T
  · apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨y, hy, hyt⟩ := hn.exists_ne t
    obtain ⟨r, hr, hr', hcol⟩ := hs t ⟨h, ht⟩ _ (lt_min hε (dist_pos.mpr hyt))
    obtain ⟨x, hx, he⟩ := hc.intermediate_value (ha ht) hy
      (f := fun z ↦ dist z t) (continuous_id.dist continuous_const).continuousOn
      (show r ∈ Icc (dist t t) (dist y t) from
        ⟨by simpa only [dist_self] using hr.le, (lt_min_iff.mp hr').2.le⟩)
    refine ⟨x, hcol x hx he, ?_⟩
    rw [dist_comm]
    exact he.trans_lt (lt_min_iff.mp hr').1
  · exact subset_closure ⟨ht, h⟩

/-- With `t` of colour `B`, two spheres of colour `B` would trap `A` if
`t` were isolated in the common boundary. -/
private theorem not_isolated_right (hc : IsPreconnected M) (hab : A ∪ B = M)
    (hd : Disjoint A B) {t : X} (ht : t ∈ mixed M A B) (htb : t ∈ B)
    (hs : ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧ r < ε ∧
      (∀ x ∈ M, dist x t = r → x ∈ B)) (ε : ℝ) (hε : 0 < ε) :
    ∃ z ∈ mixed M A B, z ≠ t ∧ dist t z < ε := by
  by_contra h
  obtain ⟨R, hR, hRε, houter⟩ := hs ε hε
  obtain ⟨y, hya, hyR⟩ := Metric.mem_closure_iff.mp ht.2.1 R hR
  rw [dist_comm] at hyR
  have hyt : y ≠ t := fun e ↦ disjoint_left.mp hd hya (e.symm ▸ htb)
  obtain ⟨r, hr, hry, hinner⟩ := hs _ (dist_pos.mpr hyt)
  let U := (fun z ↦ dist z t) ⁻¹' Ioo r R
  have hcont : Continuous (fun z ↦ dist z t) := continuous_id.dist continuous_const
  have hcl : closure U ⊆ (fun z ↦ dist z t) ⁻¹' Icc r R :=
    closure_minimal (preimage_mono Ioo_subset_Icc_self) (isClosed_Icc.preimage hcont)
  have hmiss : Disjoint (closure U) (mixed M A B) := by
    apply disjoint_left.mpr
    intro z hz hz'
    have hdist : dist z t ∈ Icc r R := hcl hz
    exact h ⟨z, hz', dist_pos.mp (hr.trans_le hdist.1),
      (dist_comm z t) ▸ hdist.2.trans_lt hRε⟩
  apply trap hc hab hd (isOpen_Ioo.preimage hcont) ⟨y, ⟨hry, hyR⟩, hya⟩ ⟨t, htb⟩
    (hmiss.mono_left subset_closure)
  apply disjoint_left.mpr
  rintro z ⟨hz, hzu⟩ ⟨hzm, hza⟩
  have hdist : dist z t ∈ Icc r R := hcl hz
  have hzb : z ∈ B := by
    rcases hdist.1.eq_or_lt with he | hl
    · exact hinner z hzm he.symm
    rcases hdist.2.eq_or_lt with he | hu
    · exact houter z hzm he
    · exact (hzu ⟨hl, hu⟩).elim
  exact disjoint_left.mp hmiss hz ⟨hzm, hza, subset_closure hzb⟩

/-- The unmarked points adherent to both colours form a nonempty dense
subset of the common boundary in a connected Polish subspace. -/
theorem mixed_dense [PolishSpace X] (hc : IsPreconnected M) (hg : IsGδ M)
    (ha : A.Nonempty) (hb : B.Nonempty) (hab : A ∪ B = M) (hd : Disjoint A B)
    (ht : T.Countable)
    (hs : ∀ t ∈ T ∩ M, ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧ r < ε ∧
      (∀ x ∈ M, dist x t = r → (x ∈ A ↔ t ∈ A))) :
    (mixed M A B \ T).Nonempty ∧ mixed M A B ⊆ closure (mixed M A B \ T) := by
  have hne : (mixed M A B).Nonempty := by
    by_contra h
    exact trap hc hab hd isOpen_univ (by simpa only [univ_inter] using ha) hb
      (disjoint_left.mpr fun z _ hz ↦ h ⟨z, hz⟩)
      (disjoint_left.mpr fun z hz _ ↦ hz.2 (mem_univ z))
  have hnear (t : X) (htT : t ∈ T) (htm : t ∈ mixed M A B) (ε : ℝ) (hε : 0 < ε) :
      ∃ z ∈ mixed M A B, z ≠ t ∧ dist t z < ε := by
    have h := hs t ⟨htT, htm.1⟩
    rcases hab.symm.subset htm.1 with hta | htb
    · have heq : mixed M B A = mixed M A B := by rw [mixed, mixed, inter_comm (closure B)]
      rw [← heq]
      refine not_isolated_right hc ((union_comm B A).trans hab) hd.symm (heq.symm ▸ htm)
        hta (fun δ hδ ↦ ?_) ε hε
      obtain ⟨r, hr, hrδ, hcol⟩ := h δ hδ
      exact ⟨r, hr, hrδ, fun z hz he ↦ (hcol z hz he).mpr hta⟩
    · refine not_isolated_right hc hab hd htm htb (fun δ hδ ↦ ?_) ε hε
      obtain ⟨r, hr, hrδ, hcol⟩ := h δ hδ
      exact ⟨r, hr, hrδ, fun z hz he ↦ (hab.symm.subset hz).resolve_left fun hza ↦
        disjoint_left.mp hd ((hcol z hz he).mp hza) htb⟩
  let S := mixed M A B
  have hS : IsGδ S := hg.inter (isClosed_closure.inter isClosed_closure).isGδ
  let : PolishSpace S := hS.polishSpace
  let : Countable T := ht.to_subtype
  let G (t : T) : Set S := {x | x.val ≠ t.val}
  have ho (t : T) : IsOpen (G t) :=
    isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal
  have hdense (t : T) : Dense (G t) := by
    intro x
    by_cases h : x.val = t.val
    · apply Metric.mem_closure_iff.mpr
      intro ε hε
      obtain ⟨z, hz, hne, hdist⟩ := hnear x.val (h.symm ▸ t.property) x.property ε hε
      exact ⟨⟨z, hz⟩, fun e ↦ hne (e.trans h.symm), hdist⟩
    · exact subset_closure h
  have hsub : S ⊆ closure (S \ T) := by
    intro x hx
    have hmem := dense_iInter_of_isOpen ho hdense (⟨x, hx⟩ : S)
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hmem
    refine closure_mono ?_ (show x ∈ closure (Subtype.val '' ⋂ t, G t) from hmem)
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.property, fun ht ↦ mem_iInter.mp hz ⟨_, ht⟩ rfl⟩
  exact ⟨(hne.mono hsub).of_closure, hsub⟩

end TopologyByExample.Conj5Spikes
