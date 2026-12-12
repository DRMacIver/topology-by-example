/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Lifting

/-!
# Intersections and projections of fiber products

We use compactness to pass to intersections of decreasing families of closed
sets and to project closed parts of a fiber product onto the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

variable {A B X : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] [T2Space X]
  {f : A → X} {g : B → X} {s : Set A} {t : Set B}

/-- The part of the fiber product lying in the specified rectangle. -/
def fiber (f : A → X) (g : B → X) (s : Set A) (t : Set B) : Set (A × B) :=
  {p | p.1 ∈ s ∧ p.2 ∈ t ∧ f p.1 = g p.2}

omit [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] in
/-- The restricted fiber product of closed sets is closed. -/
theorem closed_fiber (hf : Continuous f) (hg : Continuous g) (hs : IsClosed s)
    (ht : IsClosed t) : IsClosed (fiber f g s t) :=
  (hs.preimage continuous_fst).inter ((ht.preimage continuous_snd).inter
    (isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)))

omit [T2Space A] in
private theorem meet_iInter {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i))
    {R : Set A} (hr : IsClosed R) (hh : ∀ i, (S i ∩ R).Nonempty) :
    ((⋂ i, S i) ∩ R).Nonempty := by
  have hdd : Directed (· ⊇ ·) (fun i ↦ S i ∩ R) := by
    intro i j
    obtain ⟨k, hik, hjk⟩ := hd i j
    exact ⟨k, inter_subset_inter_left R hik, inter_subset_inter_left R hjk⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun i ↦ S i ∩ R) hdd hh (fun i ↦ ((hs i).inter hr).isCompact) (fun i ↦ (hs i).inter hr)
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  exact ⟨x, mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1, (mem_iInter.mp hx i₀).2⟩

omit [T2Space A] in
private theorem image_iInter_of_directed {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hf : Continuous f) (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i)) :
    f '' (⋂ i, S i) = ⋂ i, f '' S i := by
  refine Subset.antisymm (image_iInter_subset _ _) ?_
  intro x hx
  obtain ⟨a, ha, he⟩ := meet_iInter hd hs (isClosed_singleton.preimage hf) (fun i ↦ by
    obtain ⟨b, hb, hb'⟩ := mem_iInter.mp hx i
    exact ⟨b, hb, hb'⟩)
  exact ⟨a, ha, he⟩

private theorem connected_iInter {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i)) (hc : ∀ i, IsPreconnected (S i)) :
    IsPreconnected (⋂ i, S i) := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hs)]
  intro U V hU hV hcov hdj
  by_contra! hn
  obtain ⟨a, ha, hav⟩ := not_subset.mp hn.2
  obtain ⟨b, hb, hbu⟩ := not_subset.mp hn.1
  obtain ⟨W, Z, hW, hZ, hu, hv, hwz⟩ := normal_separation hU hV hdj
  have hskip (i : ι) : (S i ∩ (W ∪ Z)ᶜ).Nonempty := by
    by_contra h
    have hsub : S i ⊆ W ∪ Z := fun x hx ↦ by_contra fun hn' ↦ h ⟨x, hx, hn'⟩
    obtain ⟨x, _, hx, hx'⟩ := hc i W Z hW hZ hsub
      ⟨a, mem_iInter.mp ha i, hu ((hcov ha).resolve_right hav)⟩
      ⟨b, mem_iInter.mp hb i, hv ((hcov hb).resolve_left hbu)⟩
    exact hwz.notMem_of_mem_left hx hx'
  obtain ⟨x, hx, hnc⟩ := meet_iInter hd hs (hW.union hZ).isClosed_compl hskip
  exact hnc (union_subset_union hu hv (hcov hx))

private def Hit (f : A → X) (g : B → X) (s : Set A) (t : Set B) (R : Set (A × B)) : Prop :=
  ∃ a ∈ s, ∃ b ∈ t, f a = g b ∧ (a, b) ∈ R

variable {R : Set (A × B)}

private def proj (f : A → X) (g : B → X) (t : Set B) (C : Set (A × B)) : Set A :=
  {a | ∃ b ∈ t, f a = g b ∧ (a, b) ∈ C}

omit [T2Space B] in
private theorem closed_proj (hf : Continuous f) (hg : Continuous g) (ht : IsClosed t)
    (hr : IsClosed R) : IsClosed (proj f g t R) := by
  have he : proj f g t R = Prod.fst '' (fiber f g univ t ∩ R) := by
    ext a
    constructor
    · rintro ⟨b, hb, he, hr'⟩
      exact ⟨(a, b), ⟨⟨mem_univ _, hb, he⟩, hr'⟩, rfl⟩
    · rintro ⟨⟨a', b⟩, ⟨⟨_, hb, he⟩, hr'⟩, rfl⟩
      exact ⟨b, hb, he, hr'⟩
  rw [he]
  exact continuous_fst.isClosedMap _ ((closed_fiber hf hg isClosed_univ ht).inter hr)

end TopologyByExample.OpenProblems.TierS.Op0088
