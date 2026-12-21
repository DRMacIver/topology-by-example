/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Tags
import all TopologyByExample.Spaces.TightSigma.TagsRigid
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Quasi-sobriety and countable dimension of strict comparison tags

Any point of least level in a nonempty subset of the tags is relatively
isolated there. In particular each tag level is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightTags

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)

omit [TopologicalSpace X] in
private theorem positive_off_old {p : P} (h : p ∉ range ι) : 0 < level p := by
  cases p with
  | old x => exact (h (mem_range_self x)).elim
  | _ => norm_num [level]

/-- Away from the original copy every nonempty part has a relatively
isolated point, so quasi-sobriety passes to the extension. -/
theorem quasiSober [QuasiSober X] : QuasiSober P := by
  classical
  apply RadialLayers.quasiSober_of_isolate oldEmbedding.isEmbedding
  intro D U hd hu hne hmiss
  have ex : ∃ n : ℕ, ∃ p ∈ D ∩ U, level p = n := by
    obtain ⟨p, hp⟩ := hne
    exact ⟨_, p, hp, rfl⟩
  obtain ⟨p, hp, he⟩ := Nat.find_spec ex
  have hpos : 0 < level p := positive_off_old (by
    rintro ⟨x, rfl⟩
    exact hmiss ⟨x, hp⟩)
  refine ⟨p, hp.1, ?_⟩
  have eq : Dᶜ ∪ {p} = Dᶜ ∪ (U ∩ {q | level q < level p ∨ q = p}) := by
    ext q
    by_cases hq : q ∈ D
    · refine or_congr Iff.rfl ⟨by rintro rfl; exact ⟨hp.2, Or.inr rfl⟩, ?_⟩
      rintro ⟨hm, hlt | heq⟩
      · exact (Nat.find_min ex (hlt.trans_eq he) ⟨q, ⟨hq, hm⟩, rfl⟩).elim
      · exact heq
    · exact iff_of_true (Or.inl hq) (Or.inl hq)
  rw [eq]
  exact hd.isOpen_compl.union (hu.inter (lower_open p hpos))

private theorem level_discrete (n : ℕ) : IsDiscrete {p : P | level p = n + 1} := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro p hp
  have h : level p = n + 1 := hp
  refine ⟨_, lower_open p (h.symm ▸ Nat.succ_pos n), ?_⟩
  ext q
  constructor
  · rintro ⟨hlt | heq, hq⟩
    · exact (hlt.ne ((show level q = n + 1 from hq).trans h.symm)).elim
    · exact heq
  · rintro rfl
    exact ⟨Or.inr rfl, hp⟩

/-- Adjoin the discrete levels to a countable cover of the original space
by zero-dimensional subspaces. -/
theorem countableDimensional [CountableDimensionalSpace X] : CountableDimensionalSpace P := by
  obtain ⟨F, hf, hz⟩ := CountableDimensionalSpace.out (X := X)
  let G : ℕ ⊕ ℕ → Set P := Sum.elim (fun n ↦ ι '' F n) (fun n ↦ {p | level p = n + 1})
  obtain ⟨f, hs⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  refine ⟨G ∘ f, eq_univ_of_forall fun p ↦ ?_, fun n ↦ ?_⟩
  · by_cases hp : p ∈ range ι
    · obtain ⟨x, rfl⟩ := hp
      obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ n, F n by rw [hf]; trivial)
      obtain ⟨n, hn⟩ := hs (.inl m)
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact ⟨x, hm, rfl⟩⟩
    · obtain ⟨n, hn⟩ := hs (.inr (level p - 1))
      refine mem_iUnion.mpr ⟨n, ?_⟩
      rw [Function.comp_apply, hn]
      exact (Nat.sub_add_cancel (positive_off_old hp)).symm
  · change ZeroDimensionalSpace (G (f n))
    rcases f n with m | m
    · exact PolishSpaces.zeroDimensionalSpace_image oldEmbedding.isInducing (hz m)
    · have : DiscreteTopology {p : P | level p = m + 1} :=
        isDiscrete_iff_discreteTopology.mp (level_discrete m)
      exact inferInstanceAs (ZeroDimensionalSpace {p : P | level p = m + 1})

end TopologyByExample.TightTags
