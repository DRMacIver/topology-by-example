/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceImages
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Deciding the low tests in the hull

For A. Dow's *Compact C-closed spaces need not be sequential*, the earlier
restriction of the reflected condition must decide the tests on all points
of its final stem. Repairing the largest outstanding coordinate also handles
the case that a strengthening enlarges some earlier stem.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {N p q a β : ZFSet.{u}}

/-- The small heights of the original support. -/
def small (N p : ZFSet.{u}) := {j | j ∈ W.cut N ∧ W.Used p j}

/-- The support is finite externally. -/
theorem finite_dom (hp : p ∈ W.G) : (dom p).toSet.Finite :=
  IsFiniteIn.finite ((mem_fsDomain aleph2In_mem).mp (W.generic.subset hp)).2.2.2

/-- Only finitely many small heights are used. -/
theorem finite_small (N : ZFSet.{u}) (hp : p ∈ W.G) : (W.small N p).Finite := by
  classical
  choose! b hb ht using fun j (hj : j ∈ W.small N p) ↦ hj.2
  refine Set.Finite.of_injOn (f := fun j ↦ slot W.O (b j) j)
    (fun j hj ↦ ht j hj) ?_ (W.finite_dom hp)
  intro i hi j hj he
  exact (Slots.unique (hb _ hi) (hb _ hj) (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_inter.mp hi.1).2) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mp hj.1).2) he).2

/-- A set of parameters in the hull representing exactly the small heights. -/
theorem low_set (h : Hull W.Q N) (hp : p ∈ W.G) :
    ∃ E ∈ N, E ∈ W.M.carrier ∧ IsFiniteIn W.M.carrier E ∧ ∀ j, j ∈ E ↔ j ∈ W.small N p := by
  obtain ⟨E, hm, hf, he⟩ := exists_isFiniteIn_of_finite (W.finite_small N hp)
    (M := W.M.carrier) (fun _ hj ↦ trans aleph1In_mem (ZFSet.mem_inter.mp hj.1).2)
  exact ⟨_, h.finite (IsFiniteIn.finite hf)
    (fun _ hj ↦ (ZFSet.mem_inter.mp ((he _).mp hj).1).1), hm, hf, he⟩

private def lowJob (N p β v t : ZFSet.{u}) :=
  ∀ a ∈ W.κ, β = W.last a → ∀ H : W.Alternative, t ∈ H.val →
    ∀ i ∈ (parts (W.codes a) v).1, ∀ j ∈ W.small N p,
      ((W.change H).passes a i j ↔ W.passes a i j)

private theorem stable_low (N p : ZFSet.{u}) : Stable W.B (W.lowJob N p) := by
  intro β hβ v t u hle h a ha he H hu
  have ht := W.le_full hβ hle
  exact h a ha he H (H.property.upward hu ht.mem_right ht)

variable {W}

private theorem one_low (h : W.Ready N) (hp : p ∈ W.G) (hq : q ∈ W.G) (hn : q ∈ N)
    (hm : β ∈ dom q) :
    ∃ t ∈ W.G, t ∈ N ∧ W.Q.Le t q ∧ W.lowJob N p β (apply q β) (restrict t β) := by
  by_cases ho : W.Ordinary β
  · exact ⟨_, hq, hn, W.Q.le_refl _ (W.generic.subset hq), fun a ha he ↦ (ho a ha he).elim⟩
  unfold Ordinary at ho
  push Not at ho
  obtain ⟨a, ha, rfl⟩ := ho
  have han := h.index a ha (h.hull.support aleph2In_mem (W.generic.subset hq) hn hm).1
  have hs := h.toCut.stem_small ha han hq hm
  have hf := ((mem_finSubsetsIn_iff (trans aleph1In_mem (W.bound_spec a).1)).mp
    (W.finite_parts hq hm).1).2
  have hd := W.inside h.hull
  have hu := hd.all hf (fun i U ↦ ∀ j ∈ W.small N p, U.passes a i j ↔ W.passes a i j)
    (fun i hi ↦ hd.all (W.finite_small N hp) (fun j U ↦ U.passes a i j ↔ W.passes a i j)
      (fun j hj ↦ h.answers a ha han i (hs hi) j hj.1))
  obtain ⟨t, ht, htn, hle, hh⟩ := hu.below hd hq hn
  refine ⟨_, ht, htn, hle, ?_⟩
  intro b hb he H hr i hi j hj
  obtain rfl := (Slots.unique ha hb (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _) he).1
  obtain ⟨K, hK, he'⟩ := lift ht (W.last_mem ha) hr
  exact (same_pass (H := H) (K := K) ha (ZFSet.mem_inter.mp (hs hi)).2
    (ZFSet.mem_inter.mp hj.1).2 he').trans (hh K hK i hi j hj)

/-- The reflected condition can be chosen with the full list, stem and
low test requirements, below any previous condition in the hull. -/
theorem Ready.reflect (h : W.Ready N) (hp : p ∈ W.G) (hq : q ∈ W.G) (hn : q ∈ N) :
    ∃ u ∈ W.G, W.Q.Le u q ∧ W.Reflected N p u := by
  obtain ⟨t, ht, htn, hle, hcopy⟩ := h.copy hp hq hn
  obtain ⟨u, hu, hut, he, hd⟩ := describe W.generic (E := N.toSet) (W.stable_low N p) (by
    intro v hv hvn β hm
    have hn' := (in_hull h.hull (W.generic.subset hv)).mpr hvn
    obtain ⟨s, hs, hsn, hsv, hh⟩ := one_low h hp hv hn' hm
    exact ⟨s, hs, hsv, (in_hull h.hull (W.generic.subset hs)).mp hsn, hh⟩) ht
      ((in_hull h.hull (W.generic.subset ht)).mp htn)
  have hun := (in_hull h.hull (W.generic.subset hu)).mpr he
  have hs : dom u ⊆ N := fun _ hm ↦
    (h.hull.support aleph2In_mem (W.generic.subset hu) hun hm).1
  have copy (β) (hm : β ∈ dom p) (hm' : β ∈ dom u) :=
    (hcopy β hm (hs hm')).mono ht hu hut
  exact ⟨u, hu, hut.trans hle, hs, fun β hm hm' ↦ (copy β hm hm').2.1,
    fun a ha hm hm' ↦ (copy _ hm hm').2.2 _ ha rfl, fun a ha _ hm' H hr i hi j hj hj' ↦
      hd _ hm' a ha rfl H hr i hi j ⟨hj, hj'⟩⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
