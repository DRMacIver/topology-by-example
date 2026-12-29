/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Tactic

/-!
# Continuity of inversion in pseudo-ℵ₁-compact paratopological P-groups

If inversion fails to be continuous, a transfinite family of open sets
can be chosen whose tails avoid a fixed side of each earlier set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ParaInversion

open ArhangelskiiTkachenkoGroups2
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)
open TopologicalSpace

variable {X : Type} [TopologicalSpace X]

private lemma open_inter (hp : IsPSpace X) {I : Type} {S : Set I} (hc : S.Countable)
    (U : I → Set X) (ho : ∀ i ∈ S, IsOpen (U i)) : IsOpen (⋂ i ∈ S, U i) := by
  rcases S.eq_empty_or_nonempty with rfl | h
  · simp
  obtain ⟨e, rfl⟩ := hc.exists_eq_range h
  rw [biInter_range]
  exact hp _ fun n ↦ ho _ (mem_range_self _)

private lemma discrete (hp : IsPSpace X) (O A : Omega1 → Set X) (B : X → Set X)
    (hb : ∀ x, IsOpen (B x) ∧ x ∈ B x) (ht : ∀ i j, i < j → O j ⊆ A i)
    (hd : ∀ i, ∀ x ∈ closure (A i), ¬ (B x ∩ O i).Nonempty) : IsDiscreteFamily O := by
  intro x
  by_cases h : ∃ i, (B x ∩ O i).Nonempty
  · obtain ⟨i, hi⟩ := h
    let S := {j | j ≤ i ∧ x ∉ closure (O j)}
    have hc : S.Countable := by
      refine ((countable_Iio_omega1 i).insert i).mono fun j hj ↦ ?_
      exact (lt_or_eq_of_le hj.1).elim (fun h ↦ Or.inr h) (fun h ↦ Or.inl h)
    let W := (closure (A i))ᶜ ∩ ⋂ j ∈ S, (closure (O j))ᶜ
    have ho : IsOpen W := isClosed_closure.isOpen_compl.inter
      (open_inter hp hc _ fun _ _ ↦ isClosed_closure.isOpen_compl)
    have hx : x ∈ W := ⟨fun h ↦ hd i x h hi, mem_iInter₂.mpr fun _ h ↦ h.2⟩
    have hx' (j) (hj : (W ∩ O j).Nonempty) : x ∈ closure (O j) := by
      obtain ⟨y, ⟨hy, hy'⟩, hj⟩ := hj
      have hj' : j ≤ i := le_of_not_gt fun h ↦ hy (subset_closure (ht _ _ h hj))
      exact by_contra fun h ↦ (mem_iInter₂.mp hy' j ⟨hj', h⟩) (subset_closure hj)
    have hlt (j k) (hj : (W ∩ O j).Nonempty) (hk : (W ∩ O k).Nonempty) : ¬ j < k :=
      fun h ↦ hd j x (closure_mono (ht j k h) (hx' k hk))
        (mem_closure_iff.mp (hx' j hj) _ (hb x).1 (hb x).2)
    exact ⟨W, ho, hx, fun j k hj hk ↦ le_antisymm
      (le_of_not_gt (hlt k j hk hj)) (le_of_not_gt (hlt j k hj hk))⟩
  exact ⟨B x, (hb x).1, (hb x).2, fun j _ hj _ ↦ (h ⟨j, hj⟩).elim⟩

variable {G : Type} [Group G] [TopologicalSpace G]

private def box (V : Set G) : Set G := {g | ∃ d ∈ V, d * g ∈ V}

private structure Step (U : Set G) where
  O : Set G
  D : Set G
  ho : IsOpen O
  hn : O.Nonempty
  hd : IsOpen D
  h1 : 1 ∈ D
  sep : ∀ g ∈ closure (box D), ∀ u ∈ U, g * u ∉ O


private lemma step [ContinuousMul G] {C U W : Set G} (hc : IsClosed C)
    (hu : IsOpen U) (h1 : (1 : G) ∈ U) (hm : ∀ x ∈ U, ∀ y ∈ U, x * y ∈ C)
    (hw : W ∈ 𝓝 (1 : G)) (hx : ∃ x ∈ W, x⁻¹ ∉ C) :
    ∃ s : Step U, s.O ⊆ box W := by
  obtain ⟨x, hx, hx'⟩ := hx
  have hf : (fun y ↦ x⁻¹ * y) ⁻¹' Cᶜ ∈ 𝓝 (1 : G) :=
    (hc.isOpen_compl.preimage (continuous_const.mul continuous_id)).mem_nhds
      (by simpa using hx')
  obtain ⟨T, ht, ht'⟩ := exists_nhds_one_split hf
  obtain ⟨V, hs, hv, hv1⟩ := mem_nhds_iff.mp (inter_mem ht hw)
  let D := U ∩ (fun y ↦ x * y * x⁻¹) ⁻¹' V
  let O := (fun y ↦ x * y) ⁻¹' V
  have ho : IsOpen O := hv.preimage (continuous_const.mul continuous_id)
  have hd : IsOpen D := hu.inter
    (hv.preimage ((continuous_const.mul continuous_id).mul continuous_const))
  have hn : O.Nonempty := ⟨x⁻¹, by simpa [O] using hv1⟩
  refine ⟨⟨O, D, ho, hn, hd, ⟨h1, by simpa using hv1⟩, ?_⟩,
    fun _ h ↦ ⟨x, hx, (hs h).2⟩⟩
  intro g hg u hu' h
  obtain ⟨z, hz, d, hd', hdz⟩ := mem_closure_iff.mp hg _
    (ho.preimage (continuous_id.mul (continuous_const (y := u)))) h
  have hv' : x * (z * u) ∈ V := hz
  have hh : x⁻¹ * ((x * d * x⁻¹) * (x * (z * u))) ∉ C :=
    ht' _ (hs hd'.2).1 _ (hs hv').1
  apply hh
  convert hm (d * z) hdz.1 u hu' using 1
  group

private lemma no_steps [ContinuousMul G] (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G)
    {U : Set G} (hu : IsOpen U) (h1 : (1 : G) ∈ U)
    (hs : ∀ W ∈ 𝓝 (1 : G), ∃ s : Step U, s.O ⊆ box W) : False := by
  have nxt (i : Omega1) (f : ∀ j : Omega1, j < i → Step U) :
      ∃ s : Step U, ∀ j, ∀ h : j < i, s.O ⊆ box (f j h).D := by
    let D (j : Omega1) := if h : j < i then (f j h).D else univ
    have ho : IsOpen (⋂ j ∈ Iio i, D j) := by
      refine open_inter hp (countable_Iio_omega1 i) D ?_
      intro j hj
      simp only [D, dite_eq_left (show j < i from hj)]
      exact (f j hj).hd
    have hm : (1 : G) ∈ ⋂ j ∈ Iio i, D j := by
      refine mem_iInter₂.mpr fun j hj ↦ ?_
      simp only [D, dite_eq_left (show j < i from hj)]
      exact (f j hj).h1
    obtain ⟨s, h⟩ := hs _ (ho.mem_nhds hm)
    refine ⟨s, fun j hj z hz ↦ ?_⟩
    obtain ⟨d, hd, hd'⟩ := h hz
    rw [show (f j hj).D = D j from by simp [D, hj]]
    exact ⟨d, mem_iInter₂.mp hd j hj, mem_iInter₂.mp hd' j hj⟩
  choose F hF using nxt
  let e := wellFounded_lt.fix (C := fun _ : Omega1 ↦ Step U) F
  have ht (i j : Omega1) (h : i < j) : (e j).O ⊆ box (e i).D := by
    have he : e j = F j (fun k _ ↦ e k) := WellFounded.fix_eq _ _ _
    rw [he]
    exact hF j _ i h
  have hd : IsDiscreteFamily (fun i ↦ (e i).O) := by
    refine discrete hp _ _ (fun g ↦ (g * ·) '' U) (fun g ↦
      ⟨isOpenMap_mul_left g _ hu, ?_⟩) ht ?_
    · exact ⟨1, h1, mul_one _⟩
    rintro i x hx ⟨_, ⟨u, hu, rfl⟩, ho⟩
    exact (e i).sep _ hx _ hu ho
  have := ha _ _ (fun i ↦ ⟨(e i).ho, (e i).hn⟩) hd
  exact Cardinal.aleph0_lt_aleph_one.not_ge (mk_omega1 ▸
    (Cardinal.mk_le_aleph0 (α := Omega1)))


/-- Inversion is continuous for every regular pseudo-ℵ₁-compact
paratopological group whose underlying space is a P-space. -/
public theorem topological [RegularSpace G] (hg : IsParatopologicalGroup G)
    (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G) : IsTopologicalGroup G := by
  have : ContinuousMul G := ⟨hg⟩
  refine IsTopologicalGroup.of_nhds_one' ?_ ?_ ?_ ?_
  · rw [← nhds_prod_eq]
    change Tendsto (fun p : G × G ↦ p.1 * p.2) _ _
    simpa only [mul_one] using hg.tendsto ((1 : G), (1 : G))
  · intro R hr
    obtain ⟨C, hc, hc', hs⟩ := exists_mem_nhds_isClosed_subset hr
    obtain ⟨B, hb, hb'⟩ := exists_nhds_one_split hc
    obtain ⟨U, hu, ho, h1⟩ := mem_nhds_iff.mp hb
    by_contra hn
    apply no_steps hp ha ho h1
    intro W hw
    refine step hc' ho h1 (fun x hx y hy ↦ hb' _ (hu hx) _ (hu hy)) hw ?_
    by_contra! h
    exact hn (mem_map.mpr (mem_of_superset hw fun _ hx ↦ hs (h _ hx)))
  · intro x
    simpa using ((Homeomorph.mulLeft x).map_nhds_eq 1).symm
  intro x
  simpa using ((Homeomorph.mulRight x).map_nhds_eq 1).symm

assert_standard_axioms topological

end TopologyByExample.OpenProblems.Resolved.ParaInversion
