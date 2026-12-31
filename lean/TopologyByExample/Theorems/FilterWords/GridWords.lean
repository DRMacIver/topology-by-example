/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridGame
public import TopologyByExample.Theorems.FilterWords.Stars

/-!
# A 2-Markov obstruction in the first two levels

Use the same uncountable family of labels for both coordinates
of a two-letter word. Failure of sequence convergence on this
family gives the required locally finite thinnings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

open CoverGames

variable {κ : Type} {e : κ ↪ ι}

/-- If no sequence from the selected alphabet tends to the filter,
an infinite family of labels can be thinned outside a large set. -/
theorem thin_labels (h : ∀ g : ℕ → κ, ¬ Tendsto (e ∘ g) atTop F)
    {I : Set κ} (hi : I.Infinite) : ∃ S ∈ F, {i ∈ I | e i ∉ S}.Infinite := by
  by_contra! hf
  let g := Set.Infinite.natEmbedding I hi
  let r (n : ℕ) := (g n).val
  have hr : Injective r := Subtype.val_injective.comp g.injective
  refine h r (tendsto_def.mpr fun S hs ↦ ?_)
  have hh := (hf S hs).preimage hr.injOn
  filter_upwards [hh.eventually_cofinite_notMem.filter_mono atTop_le_cofinite] with n hn
  exact by_contra fun h' ↦ hn ⟨(g n).property,h'⟩

/-- Families inside distinct child cones inherit local finiteness
after thinning labels. -/
theorem thin_cones (ho : OmitsPoints F) (h : ∀ g : ℕ → κ, ¬ Tendsto (e ∘ g) atTop F)
    (s : Tree F) {R : κ → Set (Tree F)} (hr : ∀ i, R i ⊆ cone (ext (e i) s)) :
    HasLocallyFiniteThinnings R := by
  intro I hi
  obtain ⟨S,hs,hj⟩ := thin_labels h hi
  refine ⟨{i ∈ I | e i ∉ S},fun _ h ↦ h.1,hj,fun x ↦ ?_⟩
  by_cases hx : x ∈ cone s
  · by_cases he : x = s
    · subst x
      refine ⟨_,isOpen_star s hs,centre _ _,finite_empty.subset ?_⟩
      rintro i ⟨⟨-,hi⟩,z,hz,hm⟩
      rcases hz with rfl | hz
      · exact (self_notMem_cone_ext _ _ (hr i hm)).elim
      obtain ⟨a,ha,hz⟩ := mem_iUnion₂.mp hz
      exact (hi (eq_of_mem_cone_ext hz (hr i hm) ▸ ha)).elim
    obtain ⟨a,ha⟩ := exists_ext hx he
    refine ⟨_,isOpen_cone _,ha,((finite_singleton a).preimage e.injective.injOn).subset ?_⟩
    rintro i ⟨-,z,hz,hm⟩
    exact eq_of_mem_cone_ext (hr i hm) hz
  refine ⟨_,(clopen_cone ho s).1.isOpen_compl,hx,finite_empty.subset ?_⟩
  rintro i ⟨-,z,hz,hm⟩
  exact (hz (cone_subset (ext_mem_cone _ _) (hr i hm))).elim

/-- A free filter with an uncountable subalphabet from which no
sequence tends to the filter fails the 2-Markov Menger property. -/
theorem not_two_markov [Uncountable κ] (ho : OmitsPoints F)
    (h : ∀ g : ℕ → κ, ¬ Tendsto (e ∘ g) atTop F) : ¬ Wins .point .fin .two (Tree F) := by
  let s : Tree F := []
  let x (i j : κ) := ext (e j) (ext (e i) s)
  apply ThinGrid.not_two_markov (x := x)
  refine ⟨thin_cones ho h s ?_,fun i ↦ thin_cones ho h (ext (e i) s) ?_⟩
  · rintro i _ ⟨j,rfl⟩
    exact ext_mem_cone _ _
  exact fun _ ↦ singleton_subset_iff.mpr (self_mem_cone _)

/-- In particular an anticompact filter tree over an uncountable
alphabet cannot have such a strategy. -/
theorem not_two_markov_of_noLimit [Uncountable ι] (h : NoLimit F) :
    ¬ Wins .point .fin .two (Tree F) :=
  not_two_markov (e := Embedding.refl ι) h.ne h

end TopologyByExample.FilterTree
