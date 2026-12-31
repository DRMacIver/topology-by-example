/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Tests
public import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Expanding points of countable character

A closed discrete family of points of countable character in a normal
space admits locally finite open expansions under first-countable
separation. Apply separation to punctured local bases, and shrink the
resulting disjoint open sets once more by normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {I X : Type} [TopologicalSpace X] [NormalSpace X] [T1Space X] {d : I → X}

/-- Countable character is needed only at the specified points. -/
theorem FirstCountableCwh.expand (hF : FirstCountableCwh)
    (hc : #I ≤ ℵ₁) (hd : ∀ A, IsClosed (d '' A)) (hi : Function.Injective d)
    (hχ : ∀ i, (𝓝 (d i)).IsCountablyGenerated) :
    ∃ U : I → Set X, (∀ i, IsOpen (U i) ∧ d i ∈ U i) ∧ LocallyFinite U := by
  have hn (i : I) : ∃ N : ℕ → Set X, (𝓝 (d i)).HasAntitoneBasis N := by
    have := hχ i
    exact (𝓝 (d i)).exists_antitone_basis
  choose N hn using hn
  let T (i : I) : Test (d i) :=
    { sets := fun n ↦ N i n \ {d i}
      mono := fun _ _ h ↦ sdiff_subset_sdiff_left ((hn i).antitone h)
      away := fun _ h ↦ h.2 rfl
      small := fun U hu ↦ by
        obtain ⟨n, -, h⟩ := (hn i).toHasBasis.mem_iff.mp hu
        exact ⟨n, sdiff_subset.trans h⟩ }
  obtain ⟨p, hp⟩ := hF.select hc hd hi T
  let G (i : I) := interior (N i (p i)) ∩ (d '' {i}ᶜ)ᶜ
  have ho (i : I) : IsOpen (G i) := isOpen_interior.inter (hd _).isOpen_compl
  have hm (i : I) : d i ∈ G i := ⟨mem_interior_iff_mem_nhds.mpr ((hn i).mem _),
    fun ⟨_, hj, h⟩ ↦ hj (hi h)⟩
  have hh : Pairwise (fun i j ↦ Disjoint (G i) (G j)) := by
    refine fun i j hij ↦ disjoint_left.mpr fun x hi hj ↦
      (disjoint_left.mp (hp hij)) (a := x) ?_ ?_
    · exact ⟨interior_subset hi.1, fun h ↦ hj.2 ⟨i, hij, (show x = d i from h).symm⟩⟩
    · exact ⟨interior_subset hj.1, fun h ↦ hi.2 ⟨j, hij.symm, (show x = d j from h).symm⟩⟩
  obtain ⟨U, hu, hs, hG⟩ := normal_exists_closure_subset (hd Set.univ) (isOpen_iUnion ho)
    (image_subset_iff.mpr fun i _ ↦ mem_iUnion.mpr ⟨i, hm i⟩)
  refine ⟨fun i ↦ G i ∩ U, fun i ↦ ⟨(ho i).inter hu, hm i, hs ⟨i, mem_univ _, rfl⟩⟩,
    fun x ↦ ?_⟩
  by_cases hx : x ∈ closure U
  · obtain ⟨i, hix⟩ := mem_iUnion.mp (hG hx)
    refine ⟨G i, (ho i).mem_nhds hix, (finite_singleton i).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact by_contra fun h ↦ disjoint_left.mp (hh h) hy.1 hy'
  refine ⟨(closure U)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
  rintro i ⟨_, h, h'⟩
  exact (h' (subset_closure h.2)).elim

end TopologyByExample.CoherentNormality.Punctures
