/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsTree

/-!
# Compact-open inversion on a branching ray

Two tests on distinct directions fix their branching point. Conversely,
every compact-open test can be enforced by agreement on finitely many
roots of cones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BranchingRay

variable {L : Type} [LinearOrder L]

private theorem branch {x y z u v w : Space L} (hy : x < y) (hz : x < z)
    (hd : y.hist x.ht ≠ z.hist x.ht) (hu : y < u) (hv : z < v)
    (hw : w ≤ u) (hw' : w ≤ v) : w ≤ x := by
  apply chain hw (hy.trans hu).le
  by_contra! h
  apply hd
  exact (hu.le.2 _ (lt_iff.mp hy).1).trans (((hw.2 _ h).symm.trans (hw'.2 _ h)).trans
    (hv.le.2 _ (lt_iff.mp hz).1).symm)

variable [DenselyOrdered L] [NoMinOrder L]

private theorem fixes {x y z u v : Space L} (hy : x < y) (hz : x < z)
    (hd : y.hist x.ht ≠ z.hist x.ht) (hu : y < u) (hv : z < v)
    (f : Space L ≃ₜ Space L) (hu' : y < f u) (hv' : z < f v) : f x = x := by
  apply le_antisymm
  · exact branch hy hz hd hu' hv' (mono f (hy.trans hu).le) (mono f (hz.trans hv).le)
  have hm (a : Space L) (ha : x ≤ f a) : f.symm x ≤ a := by
    simpa using mono f.symm ha
  have hb := branch hy hz hd hu hv (hm u (hy.trans hu').le) (hm v (hz.trans hv').le)
  simpa using mono f hb

variable [NoMaxOrder L]

/-- Give the homeomorphism group the compact-open topology. -/
local instance : TopologicalSpace (Space L ≃ₜ Space L) := compactOpenHomeoTopology _

theorem eventually_equal (g : Space L ≃ₜ Space L) (x : Space L) :
    ∀ᶠ f : Space L ≃ₜ Space L in 𝓝 g, f x = g x := by
  have test (a b : Space L) (h : a < b) :
      ∀ᶠ f : Space L ≃ₜ Space L in 𝓝 g, a < g.symm (f b) := by
    have ev : Continuous (fun f : Space L ≃ₜ Space L ↦ f b) :=
      (continuous_eval_const (F := C(Space L, Space L)) b).comp
        (show Continuous (Homeomorph.toContinuousMap : (Space L ≃ₜ Space L) → C(_, _)) from
          continuous_induced_dom)
    exact ((open_cone a).preimage (g.symm.continuous.comp ev)).mem_nhds
      (show a < g.symm (g b) by simpa using h)
  obtain ⟨y, hy, hy'⟩ := fork x 0
  obtain ⟨z, hz, hz'⟩ := fork x 1
  obtain ⟨u, hu, -⟩ := fork y 0
  obtain ⟨v, hv, -⟩ := fork z 0
  filter_upwards [test y u hu, test z v hv] with f hf hf'
  exact g.symm_apply_eq.mp (fixes hy hz (by rw [hy', hz']; exact zero_ne_one)
    hu hv (f.trans g.symm) hf hf')

omit [NoMaxOrder L] in
private theorem continuous_of_agreement {Y : Type} [TopologicalSpace Y]
    {g : Y → Space L ≃ₜ Space L}
    (h : ∀ y x, ∀ᶠ z in 𝓝 y, g z x = g y x) : Continuous g := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hk
  let A := (g y) ⁻¹' U
  have ha : IsOpen A := hu.preimage (g y).continuous
  have cov : K ⊆ ⋃ a : A, Ioi a.val := by
    intro x hx
    obtain ⟨a, ha', hsub⟩ := basis ha (show x ∈ A from hk hx)
    have hab : ∃ v, v ∈ A ∧ v < x := by
      obtain ⟨t, ht, ht'⟩ := exists_between (lt_iff.mp ha').1
      have hle := chain ha'.le (cut_lt x ht').le ht.le
      exact ⟨cut x t, hsub (lt_of_le_of_ne hle (fun e ↦ ht.ne (congrArg Space.ht e))),
        cut_lt x ht'⟩
    obtain ⟨v, hv, hlt⟩ := hab
    exact mem_iUnion.mpr ⟨⟨v, hv⟩, hlt⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover _ (fun a : A ↦ open_cone a.val) cov
  filter_upwards [(eventually_all_finite s.finite_toSet).mpr
    (fun a _ ↦ h y a.val)] with z hz
  intro x hx
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨has, hax⟩ := mem_iUnion.mp ha
  have ht : g z a.val ∈ U := (hz a has).symm ▸ a.property
  exact (spec.mpr (mono (g z) (show a.val < x from hax).le)).mem_open hu ht

theorem compactOpen : CompactOpenHomeoGroup (Space L) := by
  constructor
  · apply continuous_of_agreement
    intro p x
    filter_upwards [continuous_fst.continuousAt.tendsto (eventually_equal p.1 x),
      continuous_snd.continuousAt.tendsto (eventually_equal p.2 (p.1 x))] with q hq ht
    change q.2 (q.1 x) = p.2 (p.1 x)
    rw [show q.1 x = p.1 x from hq]
    exact ht
  apply continuous_of_agreement
  intro g x
  filter_upwards [eventually_equal g (g.symm x)] with f hf
  exact f.symm_apply_eq.mpr (by simpa using hf.symm)

end TopologyByExample.BranchingRay
