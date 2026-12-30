/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Activate
public import TopologyByExample.Spaces.ClopenRefinementSchedule

/-!
# Reflecting a request to a bounded stage

Bound the countably many tests of one basic neighbourhood at each
point of a final open set. Reflecting the complement of the closure
of a nowhere dense set then reflects its nowhere denseness as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J] [Nonempty J] [Infinite X]
  {a : I → X → Bool} {f : J → X → Bool}

/-- A bound on point-indexed families of stages also handles a countable
set of stages at each point. -/
theorem bound_countable (hb : ClopenRefinement.BoundedStages X J) (A : X → Set J)
    (hc : ∀ x, (A x).Countable) : ∃ k : J, ∀ x, ∀ j ∈ A x, j < k := by
  have ex (x : X) : ∃ g : ℕ → J, A x ⊆ range g := by
    rcases (A x).eq_empty_or_nonempty with he | hn
    · exact ⟨fun _ ↦ Classical.arbitrary J,he.subset.trans (empty_subset _)⟩
    obtain ⟨g,hg⟩ := (hc x).exists_eq_range hn
    exact ⟨g,hg.subset⟩
  choose g hg using ex
  choose k hk using fun n ↦ hb (fun x ↦ g x n)
  let e := Infinite.natEmbedding X
  obtain ⟨b,hb'⟩ := hb (k ∘ invFun e)
  refine ⟨b,fun x j hj ↦ ?_⟩
  obtain ⟨n,rfl⟩ := hg x hj
  have hn := hb' (e n)
  rw [comp_apply,leftInverse_invFun e.injective n] at hn
  exact lt_trans (hk n x) hn

/-- Each open set in the final topology is already open from some
bounded stage onwards. -/
theorem open_earlier (hb : ClopenRefinement.BoundedStages X J) {U : Set X}
    (ho : IsOpen[stage a f univ] U) : ∃ k : J, ∀ j ≥ k, IsOpen[stage a f (Iio j)] U := by
  have ex (x : X) : ∃ P : Pattern I J, P.Countable ∧
      (x ∈ U → x ∈ box a f P ∧ box a f P ⊆ U) := by
    by_cases hx : x ∈ U
    · obtain ⟨P,hp,-,hy,hs⟩ := exists_box ho hx
      exact ⟨P,hp,fun _ ↦ ⟨hy,hs⟩⟩
    exact ⟨∅,countable_empty,fun hn ↦ (hx hn).elim⟩
  choose P hp hP using ex
  obtain ⟨k,hk⟩ := bound_countable hb (fun x ↦ sites (P x))
    fun x ↦ sites_countable (hp x)
  refine ⟨k,fun j hj x hx ↦ ⟨P x,hp x,uses_of_sites ?_,hP x hx⟩⟩
  exact fun i hi ↦ lt_of_lt_of_le (hk x i hi) hj

omit [LinearOrder J] [Nonempty J] [Infinite X] in
private theorem dense_earlier {V : Set X} (hd : @Dense X (stage a f univ) V) (L : Set J) :
    @Dense X (stage a f L) V := by
  have hr : ∀ U, IsOpen[stage a f univ] U → U.Nonempty → (U ∩ V).Nonempty := by
    let := stage a f univ
    exact dense_iff_inter_open.mp hd
  let := stage a f L
  exact dense_iff_inter_open.mpr fun U ho hu ↦ hr U (stage_mono (subset_univ _) ho) hu

/-- Any nowhere dense set in the final topology is nowhere dense
from some bounded stage onwards. -/
theorem thin_earlier (hb : ClopenRefinement.BoundedStages X J) {E : Set X}
    (he : @IsNowhereDense X (stage a f univ) E) :
    ∃ k : J, ∀ j ≥ k, @IsNowhereDense X (stage a f (Iio j)) E := by
  let := stage a f univ
  let V := (closure E)ᶜ
  have hd : IsOpen V ∧ Dense V :=
    isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure,he.closure⟩
  obtain ⟨k,hk⟩ := open_earlier hb hd.1
  have hs : E ⊆ Vᶜ := fun _ hx hn ↦ hn (subset_closure hx)
  refine ⟨k,fun j hj ↦ ?_⟩
  let := stage a f (Iio j)
  exact IsNowhereDense.mono hs
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hk j hj,dense_earlier hd.2 _⟩).2

end TopologyByExample.ColourGraph
