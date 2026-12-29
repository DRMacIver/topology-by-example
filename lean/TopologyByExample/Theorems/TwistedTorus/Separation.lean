/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Cover
import Mathlib.Analysis.Normed.Group.Uniform

/-!
# Separation in the torus bundle

Over distinct base points use disjoint neighbourhoods in the base.
Over a single point use one covering sheet and the closedness of the
integer lattice in the hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology Set Filter SemidirectProduct

variable {ι : Type*} [Fintype ι]

theorem mem_lattice (v : Plane ι) :
    v ∈ range embed ↔ ∀ i, v.val i ∈ range ((↑) : ℤ → ℝ) := by
  constructor
  · rintro ⟨n, rfl⟩ i
    exact ⟨n.val i, rfl⟩
  intro h
  choose n hn using h
  have hsum : ∑ i, n i = 0 := by
    apply Int.cast_injective (α := ℝ)
    rw [Int.cast_sum, Int.cast_zero]
    simp_rw [hn]
    exact sum_zero v
  exact ⟨⟨n, hsum⟩, Subtype.ext (funext hn)⟩

theorem closed_lattice : IsClosed (range (embed (ι := ι))) := by
  rw [show range (embed (ι := ι)) = {v : Plane ι | ∀ i, v.val i ∈ range ((↑) : ℤ → ℝ)}
    from Set.ext mem_lattice, ofPred_forall]
  exact isClosed_iInter fun i ↦ Real.isClosed_range_intCast.preimage
    ((continuous_apply i).comp continuous_subtypeVal)

variable {Γ U X : Type*} [Group Γ] [TopologicalSpace U] [TopologicalSpace X] [MulAction Γ U]
  (ρ : Γ →* Equiv.Perm ι) {p : U → X} (hp : IsQuotientCoveringMap p Γ)

include hp

private theorem separate_same {u : U} {v w : Plane ι} (hne : q ρ (u, v) ≠ q ρ (u, w)) :
    Disjoint (𝓝 (q ρ (u, v))) (𝓝 (q ρ (u, w))) := by
  have h : v - w ∉ range embed := by
    rintro ⟨n, hn⟩
    apply hne
    refine (q_eq ρ).mpr ⟨shift ρ n, ?_⟩
    change ((1 : Γ) • u, embed n + permute (ρ 1) w) = (u, v)
    rw [one_smul, map_one, permute_one, hn, sub_add_cancel]
  have ho : IsOpen {a : Plane ι × Plane ι | a.1 - a.2 ∉ range embed} :=
    closed_lattice.isOpen_compl.preimage (continuous_fst.sub continuous_snd)
  obtain ⟨V, hv, W, hw, hd⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds (show (v, w) ∈ _ from h))
  obtain ⟨S, hs, hS⟩ := hp.disjoint u
  have hq := (cover ρ hp).isCoveringMap.isOpenMap
  refine Filter.disjoint_iff.mpr ⟨_, hq.image_mem_nhds (prod_mem_nhds hs hv),
    _, hq.image_mem_nhds (prod_mem_nhds hs hw), disjoint_left.mpr ?_⟩
  rintro _ ⟨⟨a, b⟩, ⟨ha, hb⟩, he⟩ ⟨⟨c, d⟩, ⟨hc, hd'⟩, rfl⟩
  obtain ⟨g, hg⟩ := (q_eq ρ).mp he
  rw [affine_smul, Prod.mk.injEq] at hg
  obtain ⟨h₁, h₂⟩ := hg
  have hg : g.right = 1 := hS _ ⟨a, ⟨c, hc, h₁⟩, ha⟩
  change embed g.left.toAdd + permute (ρ g.right) d = b at h₂
  rw [hg, map_one, permute_one] at h₂
  exact hd (show (b, d) ∈ V ×ˢ W from ⟨hb, hd'⟩) ⟨g.left.toAdd, eq_sub_iff_add_eq.mpr h₂⟩

/-- The torus bundle over a Hausdorff base is Hausdorff. -/
theorem bundle_t2 [T2Space X] : T2Space (Bundle ρ U) := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hne
  obtain ⟨⟨u, v⟩, rfl⟩ := q_surjective ρ x
  obtain ⟨⟨a, b⟩, rfl⟩ := q_surjective ρ y
  by_cases h : p u = p a
  · obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp h
    have hq : q ρ (a, b) = q ρ (g • a, permute (ρ g) b) := by
      rw [← q_smul ρ (inr g) (a, b)]
      change q ρ (g • a, embed 0 + _) = _
      rw [map_zero, zero_add]
      rfl
    rw [hq] at hne ⊢
    exact separate_same ρ hp hne
  obtain ⟨S, T, hs, ht, hu, ha, hd⟩ := t2_separation h
  have hq := (cover ρ hp).isCoveringMap.isOpenMap
  have hc : Continuous (fun z : U × Plane ι ↦ p z.1) := hp.continuous.comp continuous_fst
  refine Filter.disjoint_iff.mpr ⟨_, hq.image_mem_nhds ((hs.preimage hc).mem_nhds hu),
    _, hq.image_mem_nhds ((ht.preimage hc).mem_nhds ha), disjoint_left.mpr ?_⟩
  rintro _ ⟨r, hr, he⟩ ⟨s, hs', rfl⟩
  obtain ⟨g, rfl⟩ := (q_eq ρ).mp he
  change p (g.right • s.1) ∈ S at hr
  rw [hp.map_smul] at hr
  exact disjoint_left.mp hd hr hs'

end TopologyByExample.TwistedTorus
