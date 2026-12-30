/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Good

/-!
# Goodness of ultrafilter sums with disjoint supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {A I L : Type}

theorem mem_sum {p : Ultrafilter I} {q : I → Ultrafilter A} {S : Set A} :
    S ∈ p.bind q ↔ {i | S ∈ q i} ∈ p := by
  change S ∈ Filter.bind (p : Filter I) (fun i ↦ (q i : Filter A)) ↔ _
  exact Filter.mem_bind'

theorem pure_good (x : A) : Good (pure x) L := by
  intro B hb
  refine ⟨fun _ ↦ {x}, fun _ ↦ rfl, fun s hs y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs
  have he : y = x := mem_iInter₂.mp hy i hi
  exact he.symm ▸ (show x ∈ B s from hb s)

/-- If the summands are carried by disjoint sets, refinements chosen
independently in the summands can be assembled into a global one. -/
theorem sum_good {p : Ultrafilter I} {q : I → Ultrafilter A}
    (hp : Good p L) (hq : ∀ i, Good (q i) L)
    {S : I → Set A} (hs : ∀ i, S i ∈ q i) (hd : Pairwise (Function.onFun Disjoint S)) :
    Good (p.bind q) L := by
  classical
  intro B hb
  obtain ⟨D, hd₁, hd₂⟩ := hp (fun s ↦ {i | B s ∈ q i}) fun s ↦ mem_sum.mp (hb s)
  let C (i : I) (s : Finset L) := if B s ∈ q i then B s else Set.univ
  have hc (i : I) (s : Finset L) : C i s ∈ q i := by
    unfold C
    split
    · assumption
    · exact Filter.univ_mem (f := (q i : Filter A))
  choose E he₁ he₂ using fun i ↦ hq i (C i) (hc i)
  let V (a : L) := ⋃ i ∈ D a, S i ∩ E i a
  refine ⟨V, fun a ↦ mem_sum.mpr ?_, fun s hn x hx ↦ ?_⟩
  · refine mem_of_superset (f := (p : Filter I)) (hd₁ a) fun i hi ↦ ?_
    exact mem_of_superset (f := (q i : Filter A))
      (inter_mem (hs i) (he₁ i a)) (fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩)
  obtain ⟨a, ha⟩ := hn
  obtain ⟨i, _, hxi, -⟩ := mem_iUnion₂.mp (show x ∈ V a from mem_iInter₂.mp hx a ha)
  have hh (b) (h : b ∈ s) : i ∈ D b ∧ x ∈ E i b := by
    obtain ⟨j, hj, hxj, he⟩ := mem_iUnion₂.mp (show x ∈ V b from mem_iInter₂.mp hx b h)
    have hji : j = i := by_contra fun h ↦ disjoint_left.mp (hd h) hxj hxi
    subst j
    exact ⟨hj, he⟩
  have hb' : B s ∈ q i := hd₂ s ⟨a, ha⟩ (mem_iInter₂.mpr fun b h ↦ (hh b h).1)
  have hc' := he₂ i s ⟨a, ha⟩ (mem_iInter₂.mpr fun b h ↦ (hh b h).2)
  rwa [show C i s = B s from ite_eq_left hb'] at hc'

end

end TopologyByExample.StarUltrafilters
