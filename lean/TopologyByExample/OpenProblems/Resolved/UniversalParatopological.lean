/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Resolved.NormCompletion
import TopologyByExample.OpenProblems.Resolved.NormExists

/-!
# A universal regular second countable abelian paratopological group

There is a regular second countable abelian paratopological group that contains a copy of every such
group. This answers a question of Arhangel'skii and Tkachenko (*Topological Groups and Related
Structures*, Open Problem 5.2.12).

The topology of a group of this class is given by a norm with values in the continuous functions on
the one-point compactification of `ℕ`. The universal group is the completion of the free abelian
group with countable basis with respect to a generic norm.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.UniversalParatopological

open ClassNorm

/-- There is a universal regular second countable abelian paratopological group. -/
public theorem op1928 : At5212UniversalRegularSecondCountableAbelianParaGroup := by
  obtain ⟨U, _, μ, hμ, hU, ⟨E, hE, hEd⟩, huniv⟩ := exists_universal
  obtain ⟨τ, h1, h2, h3, h4, hτ⟩ := hμ.exists_topology
    (fun x hx ↦ norm_eq_zero.1 ((hU x).symm.trans hx)) hE hEd
  refine ⟨Multiplicative U, inferInstance, τ, h1.continuous_add, h2, h3, h4, ?_⟩
  intro H _ _ hH _ _ _
  have : ContinuousAdd (Additive H) := ⟨hH⟩
  have : RegularSpace (Additive H) := ‹RegularSpace H›
  have : T1Space (Additive H) := ‹T1Space H›
  have : SecondCountableTopology (Additive H) := ‹SecondCountableTopology H›
  obtain ⟨ν, hν, hb⟩ := exists_norm (G := Additive H)
  obtain ⟨e, he⟩ := huniv (Additive H) ν hν (IsNorm.exists_seq hb)
  have hbx (x : Additive H) : (𝓝 x).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ {y | ν (y - x) ⊤ < r} := by
    have h5 := (Homeomorph.addRight (-x)).comap_nhds_eq 0
    rw [Homeomorph.addRight_symm, Homeomorph.coe_addRight, neg_neg] at h5
    simp only [Homeomorph.coe_addRight, zero_add] at h5
    rw [← h5]
    simpa only [sub_eq_add_neg, preimage_ofPred_eq] using hb.comap (· + -x)
  have hinj : Function.Injective e := fun x y hxy ↦ by
    have h5 : ν (y - x) ⊤ = 0 := by
      rw [← he, map_sub, hxy, sub_self, hμ.apply_zero]
    by_contra hne
    obtain ⟨r, hr, h6⟩ := (hbx x).mem_iff.1 (isOpen_compl_singleton.mem_nhds hne)
    exact h6 (show ν (y - x) ⊤ < r from h5 ▸ hr) rfl
  have hind : @IsInducing (Additive H) U _ τ e := by
    refine (@isInducing_iff_nhds _ _ _ τ _).2 fun x ↦ ?_
    refine (hbx x).eq_of_same_basis ?_
    have h5 := (hτ (e x)).comap e
    simpa only [preimage_ofPred_eq, ← map_sub, he] using h5
  exact ⟨AddMonoidHom.toMultiplicativeRight e, hind, hinj⟩

end TopologyByExample.OpenProblems.Resolved.UniversalParatopological
