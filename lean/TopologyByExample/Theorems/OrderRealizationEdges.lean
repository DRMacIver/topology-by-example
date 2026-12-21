/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitePathOrbits
public import TopologyByExample.Theorems.OrderRealizationSupport
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import all TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Spaces.EarringTorus.Moves

/-!
# Finite parameter orbits along a straight edge

A homeomorphism preserving each support fixes every vertex and restricts
to a homeomorphism of every edge. The weight at the terminal vertex
parametrizes a nondegenerate edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set unitInterval

namespace TopologyByExample.McCord.Realization

variable {α : Type} [PartialOrder α] [Fintype α]

private theorem fixed_vertex {g : Realization α ≃ₜ Realization α}
    (hg : PreservesSupport g) (a : α) : g (vertex a) = vertex a := by
  classical
  have hz (c : α) (hc : c ≠ a) : (g (vertex a)).weight c = 0 := by
    refine le_antisymm (not_lt.mp fun h ↦ hc ?_) (weight_nonneg _ _)
    exact (vertex_weight_pos_iff _ _).mp ((hg _ _).mp h)
  have h := (g (vertex a)).sum_weight
  rw [Finset.sum_eq_single a (fun c _ hc ↦ hz c hc) (by simp)] at h
  apply Subtype.ext
  funext c
  change (g (vertex a)).weight c = (vertex a).weight c
  by_cases hc : c = a
  · simp [hc, h]
  · simp [hc, hz c hc]

private def coordinate (b : α) : C(Realization α, I) where
  toFun w := ⟨w.weight b, w.weight_nonneg b, by
    rw [← w.sum_weight]
    exact Finset.single_le_sum (fun c _ ↦ w.weight_nonneg c) (Finset.mem_univ b)⟩
  continuous_toFun := (continuous_weight b).subtype_mk _

variable {a b : α} (hab : a ≤ b ∨ b ≤ a)

private def straight : Path (vertex a) (vertex b) := by
  have h : JointChain (vertex a) (vertex b) := by
    intro c d hc hd
    rw [(vertex_weight_pos_iff _ _).mp hc, (vertex_weight_pos_iff _ _).mp hd]
    exact hab
  exact { toFun := fun t ↦ mix t _ _ h
          continuous_toFun := continuous_mix continuous_id continuous_const continuous_const
            fun _ ↦ h
          source' := mix_zero _ _ _
          target' := mix_one _ _ _ }

private theorem straight_support (t : I) {c : α} (h : 0 < (straight hab t).weight c) :
    c = a ∨ c = b :=
  (mix_pos_support t (vertex a) (vertex b) h).imp
    (vertex_weight_pos_iff _ _).mp (vertex_weight_pos_iff _ _).mp

private theorem straight_weight (t : I) (c : α) :
    (straight hab t).weight c =
      (1 - t.val) * (vertex a).weight c + t.val * (vertex b).weight c := rfl

private theorem read_straight (hne : a ≠ b) :
    Function.LeftInverse (coordinate b) (straight hab) := by
  classical
  intro t
  apply Subtype.ext
  change (straight hab t).weight b = t.val
  simp [straight_weight, hne.symm]

private theorem restore_straight (hne : a ≠ b) (w : Realization α)
    (hs : ∀ c, 0 < w.weight c → c = a ∨ c = b) :
    straight hab (coordinate b w) = w := by
  classical
  have hz (c : α) (ha : c ≠ a) (hb : c ≠ b) : w.weight c = 0 :=
    le_antisymm (not_lt.mp fun h ↦ hb ((hs c h).resolve_left ha)) (w.weight_nonneg c)
  have hm : w.weight a + w.weight b = 1 := by
    have h := w.sum_weight
    rw [← Finset.sum_subset (Finset.subset_univ {a, b})] at h
    · simpa [hne] using h
    · intro c _ hc
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
      exact hz c hc.1 hc.2
  apply Subtype.ext
  funext c
  change (straight hab (coordinate b w)).weight c = w.weight c
  rw [straight_weight]
  change (1 - w.weight b) * (vertex a).weight c + w.weight b * (vertex b).weight c = _
  by_cases ha : c = a
  · subst c
    simp [hne, sub_eq_iff_eq_add.mpr hm.symm]
  by_cases hb : c = b
  · simp [hb, hne.symm]
  simp [ha, hb, hz c ha hb]

private theorem straight_lift (hne : a ≠ b) (g : Realization α ≃ₜ Realization α)
    (hg : PreservesSupport g) : ∃ e, PathChange (straight hab) g e := by
  let p := straight hab
  let time (f : Realization α ≃ₜ Realization α) (t : I) := coordinate b (f (p t))
  have htime (f) (hf : PreservesSupport f) (t) : p (time f t) = f (p t) :=
    restore_straight hab hne _ fun c hc ↦ straight_support hab t ((hf _ c).mp hc)
  have hc (f : Realization α ≃ₜ Realization α) : Continuous (time f) :=
    (coordinate b).continuous.comp (f.continuous.comp p.continuous)
  have hk : PreservesSupport g.symm := by
    intro w c
    simpa using (hg (g.symm w) c).symm
  have hi : Function.Injective p := (read_straight hab hne).injective
  let e : I ≃ₜ I :=
    { toFun := time g
      invFun := time g.symm
      left_inv := fun t ↦ hi (by rw [htime _ hk, htime _ hg, g.symm_apply_apply])
      right_inv := fun t ↦ hi (by rw [htime _ hg, htime _ hk, g.apply_symm_apply])
      continuous_toFun := hc _
      continuous_invFun := hc _ }
  refine ⟨e, hi ?_, hi ?_, htime _ hg⟩
  · rw [show p (e 0) = g (p 0) from htime g hg 0, p.source, fixed_vertex hg]
  · rw [show p (e 1) = g (p 1) from htime g hg 1, p.target, fixed_vertex hg]

/-- Support-preserving homeomorphisms acting transitively on each open simplex
give finitely many parameter orbits on an edge between comparable vertices.
The greatest supported vertex stays above every common lower bound. -/
theorem finite_edge_orbits (a b : α) (hab : a ≤ b ∨ b ≤ a) :
    ∃ p : Path (vertex a) (vertex b), FinitePathOrbits PreservesSupport p ∧
      ∀ t c, c ≤ a → c ≤ b → c ≤ (p t).greatestVertex := by
  classical
  by_cases hne : a = b
  · subst b
    obtain ⟨g, hg, hg'⟩ := move_same_support (vertex a) (vertex a) fun _ ↦ Iff.rfl
    obtain ⟨S, hf, hmove⟩ := EarringTorus.interval_moves
    refine ⟨Path.refl (vertex a), ⟨?_, S, hf, ?_⟩, ?_⟩
    · exact fun f h ↦ ⟨Homeomorph.refl _, rfl, rfl, fun _ ↦ (fixed_vertex h a).symm⟩
    · intro t
      obtain ⟨e, he, he', hm⟩ := hmove t
      exact ⟨g, hg, e, ⟨he, he', fun _ ↦ hg'.symm⟩, hm⟩
    · exact fun _ _ h _ ↦ h.trans ((vertex a).le_greatestVertex (by simp))
  let p := straight hab
  have lift : ∀ g, PreservesSupport g → ∃ e, PathChange p g e :=
    straight_lift hab hne
  refine ⟨p, ⟨lift, ?_⟩, ?_⟩
  · let support (t : I) := {c | 0 < (p t).weight c}
    choose r hr using fun s : range support ↦ s.property
    refine ⟨range r, finite_range _, fun t ↦ ?_⟩
    let s : range support := ⟨support t, mem_range_self t⟩
    obtain ⟨g, hg, h⟩ := move_same_support (p t) (p (r s)) (Set.ext_iff.mp (hr s).symm)
    obtain ⟨e, he⟩ := lift g hg
    exact ⟨g, hg, e, he, s, (read_straight hab hne).injective ((he.2.2 t).trans h).symm⟩
  · intro t c hca hcb
    rcases straight_support hab t (p t).weight_greatestVertex_pos with h | h
    · exact h.symm ▸ hca
    · exact h.symm ▸ hcb

end TopologyByExample.McCord.Realization
