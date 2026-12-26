/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialCountable
public import Mathlib.Topology.Compactness.Compact

/-!
# Ordinary closedness of compact sets

A compact set in the radial topology contains every point in its
ordinary closure. Choose a sequence matching that point on all supports
seen at earlier steps. Cluster points must respect every eventual
coordinate equality, since on the countably many coordinates used
by a sequence this is a closed condition in the radial topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)} {K : Set X}

private theorem approximate (x : X)
    (h : ∀ s : Finset I, ∃ y ∈ K, matchesOn s x.val y.val) :
    ∃ v : ℕ → X, (∀ n, v n ∈ K) ∧ ∀ j, ∀ᶠ n in atTop, (v n).val j = x.val j := by
  classical
  let _ : DecidableEq I := Classical.decEq I
  choose u hu using h
  let S : ℕ → Finset I := Nat.rec (motive := fun _ ↦ Finset I) x.val.support
    (fun _ s ↦ s ∪ (u s).val.support)
  have step (n : ℕ) : S n ⊆ S (n + 1) := Finset.subset_union_left
  have larger (n : ℕ) : (u (S n)).val.support ⊆ S (n + 1) := Finset.subset_union_right
  have mono : Monotone S := monotone_nat_of_le_succ step
  refine ⟨fun n ↦ u (S n), fun n ↦ (hu (S n)).1, fun j : I ↦ ?_⟩
  rcases Classical.em (∃ m : ℕ, j ∈ S m) with hj | hj
  · obtain ⟨m, hm⟩ := hj
    filter_upwards [eventually_ge_atTop m] with n hn
    exact ((hu (S n)).2 j (mono hn hm)).symm
  refine Eventually.of_forall fun n ↦ ?_
  have hx : x.val j = 0 := not_ne_iff.mp fun h ↦ hj ⟨0, Finsupp.mem_support_iff.mpr h⟩
  have hv : (u (S n)).val j = 0 :=
    not_ne_iff.mp fun h ↦ hj ⟨n + 1, larger n (Finsupp.mem_support_iff.mpr h)⟩
  exact hv.trans hx.symm

namespace Layout

variable (L : Layout I)

public theorem cluster_coord {y : X} {v : ℕ → X} (hc : @MapClusterPt X
    (L.topology X) ℕ y atTop v) {j : I} {b : ZMod 2}
    (h : ∀ᶠ n in atTop, (v n).val j = b) : y.val j = b := by
  let _ := L.topology X
  obtain ⟨D, hd, hs⟩ := supported (countable_range v)
  let G := {x : X | x.val j = b}
  have hg : Ordinary G := fun x hx ↦
    ⟨{j}, fun z hz e ↦ hx ((e j (by simp)).trans hz)⟩
  have ht : IsClosed (slab X D ∩ G) :=
    L.closed_iff.mpr (.inr ⟨(slab_ordinary D).inter hg,
      L.small_countable ((slab_countable hd).mono inter_subset_left)⟩)
  exact (ht.mem_of_mapClusterPt hc
    (h.mono fun n hn ↦ ⟨hs (mem_range_self n), hn⟩)).2

public theorem compact_ordinary (hk : @IsCompact X (L.topology X) K) : Ordinary K := by
  let _ := L.topology X
  intro x hx
  by_contra! h
  obtain ⟨v, hv, he⟩ := approximate x h
  have hh : ∃ᶠ n in atTop, v n ∈ K := (Eventually.of_forall hv).frequently
  obtain ⟨y, hy, hc⟩ := hk.exists_mapClusterPt_of_frequently hh
  have e : y = x := Subtype.ext (Finsupp.ext fun j ↦ L.cluster_coord hc (he j))
  exact hx (e ▸ hy)

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
