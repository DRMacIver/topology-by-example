/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Clopen

/-!
# Separating continuum many points of a nowhere dense set

Countably many clopen decisions encode an arbitrary labelling by
binary sequences. The P-space property makes each fibre open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {D ι : Type*} [TopologicalSpace D] [PSpace D] [T1Space D]

/-- Distinct points of a nowhere dense set of size at most continuum
admit disjoint clopen neighbourhoods forming a locally finite family. -/
theorem ClopenOnNowhereDense.discrete_labels (h : ClopenOnNowhereDense D)
    (e : ι ↪ D) (hn : IsNowhereDense (range e)) (c : ι ↪ (ℕ → Bool))
    (H : ι → Set D) (ho : ∀ i, IsOpen (H i)) (hm : ∀ i, e i ∈ H i) :
    ∃ C : ι → Set D, (∀ i, IsClopen (C i)) ∧ (∀ i, e i ∈ C i) ∧
      (∀ i, C i ⊆ H i) ∧ (Pairwise fun i j ↦ Disjoint (C i) (C j)) ∧ LocallyFinite C := by
  classical
  let A (n : ℕ) := {d | ∃ i, e i = d ∧ c i n = true}
  let B (n : ℕ) := {d | ∃ i, e i = d ∧ c i n ≠ true}
  have hb (n : ℕ) : IsClosed (B n) :=
    h.closed (hn.mono (by rintro _ ⟨i,rfl,_⟩; exact mem_range_self i))
  have hab (n : ℕ) : A n ⊆ (B n)ᶜ := by
    rintro _ ⟨i,rfl,hi⟩ ⟨j,hj,hj'⟩
    exact hj' (e.injective hj ▸ hi)
  have ha (n : ℕ) : IsNowhereDense (A n) :=
    hn.mono (by rintro _ ⟨i,rfl,_⟩; exact mem_range_self i)
  choose U hu hs ht using fun n ↦ h _ _ (ha n) (hb n).isOpen_compl (hab n)
  let f (d : D) (n : ℕ) := decide (d ∈ U n)
  have he (i : ι) : f (e i) = c i := by
    funext n
    have iff' : e i ∈ U n ↔ c i n = true :=
      ⟨fun h' ↦ Classical.byContradiction fun hne ↦ ht n h' ⟨i,rfl,hne⟩,
       fun h' ↦ hs n ⟨i,rfl,h'⟩⟩
    simp [f,iff']
  let W (t : ℕ → Bool) := {d | f d = t}
  have hw (t : ℕ → Bool) : IsOpen (W t) := by
    have h1 : W t = ⋂ n, {d | f d n = t n} := by
      ext x
      exact ⟨fun hx ↦ mem_iInter.mpr fun n ↦ congrFun hx n,
        fun hx ↦ funext fun n ↦ mem_iInter.mp hx n⟩
    rw [h1]
    apply PSpace.isOpen_iInter
    intro n
    cases t n
    · simpa [f,Set.compl_def] using (hu n).isClosed.isOpen_compl
    simpa [f] using (hu n).isOpen
  have aux (i : ι) : ∃ C : Set D, IsClopen C ∧ e i ∈ C ∧ C ⊆ H i ∩ W (c i) := by
    obtain ⟨C,hc,he',hs'⟩ := h {e i} _
      (hn.mono (singleton_subset_iff.mpr (mem_range_self _))) ((ho i).inter (hw (c i)))
      (singleton_subset_iff.mpr ⟨hm i,he i⟩)
    exact ⟨C,hc,he' (mem_singleton _),hs'⟩
  choose C hc hm' hs' using aux
  have key {d : D} {i : ι} (hd : d ∈ C i) : f d = c i := (hs' i hd).2
  refine ⟨C,hc,hm',fun i ↦ (hs' i).trans inter_subset_left,?_,fun d ↦ ?_⟩
  · intro i j hne
    exact disjoint_left.mpr fun _ hi hj ↦ hne (c.injective ((key hi).symm.trans (key hj)))
  refine ⟨_,(hw (f d)).mem_nhds (show d ∈ W (f d) from rfl),Set.Subsingleton.finite ?_⟩
  rintro i ⟨x,hx,hx'⟩ j ⟨y,hy,hy'⟩
  exact c.injective (((key hx).symm.trans hx').trans
    ((show f y = f d from hy').symm.trans (key hy)))

end TopologyByExample.ColourGraph
