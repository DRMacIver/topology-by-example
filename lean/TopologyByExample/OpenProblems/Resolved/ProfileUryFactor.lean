/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileUrySeparation
import Mathlib.Tactic

/-!
# Factoring through pointwise stabilizers

If every finite set could be moved arbitrarily far from itself by arbitrarily
small isometries, then every group element would belong to every neighbourhood
of the identity.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


namespace Model

variable (M : Model U G)

private theorem intermediate {D : Set U} (hd : D.Finite) (k h : G)
    (hc : ∀ x ∈ D, ∀ y ∈ D, dist (M.act k x) y = dist (M.act k (M.act h x)) y) :
    ∃ a, (∀ x ∈ D, M.act a x = x) ∧
      ∀ x ∈ D, M.act a (M.act k x) = M.act k (M.act h x) := by
  have := hd.to_subtype
  let b : D ⊕ D → U := Sum.elim Subtype.val (fun x ↦ M.act k x.val)
  let c : D ⊕ D → U := Sum.elim Subtype.val (fun x ↦ M.act k (M.act h x.val))
  have he : ∀ i j, dist (b i) (b j) = dist (c i) (c j) := by
    rintro (i | i) (j | j)
    · rfl
    · rw [dist_comm, dist_comm (c _)]
      exact hc j.val j.property i.val i.property
    · exact hc i.val i.property j.val j.property
    simp only [b, c, Sum.elim_inr, (M.iso k).dist_eq, (M.iso h).dist_eq]
  obtain ⟨a, ha⟩ := M.move b c he
  exact ⟨a, fun x hx ↦ ha (.inl ⟨x, hx⟩), fun x hx ↦ ha (.inr ⟨x, hx⟩)⟩

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

theorem factor (hle : TopologicalSpace.induced M.act inferInstance ≤ t)
    (p : U) (hs : ∀ R, M.Separate R) (h : G) {V : Set G} (hv : V ∈ 𝓝 1) : h ∈ V := by
  obtain ⟨W, hw, _, hm⟩ := narrow hv (fun q ↦ q.1 * q.2) (by fun_prop) (by simp)
  obtain ⟨T, ht, htw, hc⟩ := narrow hw (fun q ↦ q.1⁻¹ * q.2 * q.1) (by fun_prop) (by simp)
  obtain ⟨S, hs', hst, hc'⟩ := narrow ht (fun q ↦ q.1 * q.2 * q.1⁻¹) (by fun_prop) (by simp)
  obtain ⟨D, hd, hfix⟩ := M.small hle hs'
  let E := insert p (D ∪ M.act h '' D)
  have hf : E.Finite := (hd.union (hd.image (M.act h))).insert _
  let R := Metric.diam E
  have hr : 0 ≤ R := Metric.diam_nonneg
  obtain ⟨g, hg, hfar⟩ := hs R _ hs' _ hf
  obtain ⟨k, hk, hk'⟩ := M.anchored (hf.image (M.act g)) hf hr
  have hkm : k ∈ T := by
    have hgkg : g⁻¹ * k * g ∈ S := by
      refine hfix _ fun y hy ↦ ?_
      rw [M.mul, M.mul, hk _ (mem_image_of_mem _ (show y ∈ E from .inr (.inl hy))), M.inv]
    simpa [mul_assoc] using hc' g hg _ hgkg
  have hh (x : U) (hx : x ∈ E) : radius (M.act g '' E) R x = R := by
    refine full_radius ((insert_nonempty _ _).image _) ?_
    rintro _ ⟨y, hy, rfl⟩
    rw [dist_comm]
    exact hfar y hy x hx
  have he (x : U) (hx : x ∈ E) (y : U) (hy : y ∈ E) : dist (M.act k x) y = R + R := by
    rw [hk' x hx y hy, hh x hx, hh y hy]
    exact max_eq_right ((Metric.dist_le_diam_of_mem hf.isCompact.isBounded hx hy).trans
      (le_add_of_nonneg_right hr))
  obtain ⟨a, ha, hak⟩ := M.intermediate hd k h fun x hx y hy ↦
    (he x (.inr (.inl hx)) y (.inr (.inl hy))).trans
      (he _ (.inr (.inr (mem_image_of_mem _ hx))) y (.inr (.inl hy))).symm
  have ha' : k⁻¹ * a * k ∈ W := hc k hkm a (hst (hfix a ha))
  have hb : (k⁻¹ * a * k)⁻¹ * h ∈ S := by
    refine hfix _ fun x hx ↦ ?_
    rw [M.mul, ← show M.act (k⁻¹ * a * k) x = M.act h x by
      rw [M.mul, M.mul, hak x hx, M.inv], M.inv]
  simpa only [mul_inv_cancel_left] using hm _ ha' _ (htw (hst hb))

/-- The identity map back to the pointwise topology is continuous at one. -/
theorem at_one [T2Space G] (hle : TopologicalSpace.induced M.act inferInstance ≤ t) :
    Tendsto M.act (𝓝 1) (𝓝 (M.act 1)) := by
  apply M.pointwise hle
  intro p c hc he
  have hsep := M.separate hle p hc (M.escape_all he)
  obtain ⟨g, _, hg⟩ := he _ univ_mem _ (finite_singleton p)
  have hn : g ≠ 1 := by
    rintro rfl
    have h := hg p rfl
    rw [M.one, dist_self] at h
    exact hc.not_ge h
  exact M.factor hle p hsep g (isClosed_singleton.isOpen_compl.mem_nhds
    (show (1 : G) ∈ ({g} : Set G)ᶜ from hn.symm)) rfl

end Model

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
