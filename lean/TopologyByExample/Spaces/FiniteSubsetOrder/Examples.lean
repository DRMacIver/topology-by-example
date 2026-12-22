/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.Homeo
public import TopologyByExample.Spaces.FiniteSubsetOrder.CodedLoops
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Two large spaces with torsion homeomorphism groups and finitely many orbits

We use the initial ordinal of cardinality `2 ^ 2 ^ 𝔠` as the index set of the two
constructions. This cardinal is unchanged by taking countable powers, so its elements can
code all countable families of finite subsets, each uncountably often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.FiniteSubsetOrder

/-- A well-ordered set of cardinality `2 ^ 2 ^ 𝔠`. -/
abbrev Index : Type := ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)).ord.ToType

/-- The size of the index set. -/
theorem mk_index : #Index = 2 ^ (2 ^ 𝔠 : Cardinal.{0}) := Cardinal.mk_ord_toType _

/-- The index set is larger than the power set of the continuum. -/
theorem lt_mk_index : (2 ^ 𝔠 : Cardinal.{0}) < #Index := by
  rw [mk_index]
  exact Cardinal.cantor _

/-- The index set is larger than the continuum. -/
theorem continuum_lt_mk_index : 𝔠 < #Index := (Cardinal.cantor 𝔠).trans lt_mk_index

instance : Uncountable Index :=
  Cardinal.aleph0_lt_mk_iff.mp (Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_index)

/-- Countable partial sequences of finite sets, each paired with an index, have the size of
the index set. -/
theorem nonempty_coding : Nonempty (Index ≃ (ℕ → Option (Subsets Index)) × Index) := by
  have : Infinite Index := inferInstance
  have hω : ℵ₀ ≤ #Index := Cardinal.aleph0_le_mk _
  have hs : #(Option (Subsets Index)) = #Index := by
    rw [Cardinal.mk_option, Cardinal.mk_finset_of_infinite, Cardinal.mk_sum, Cardinal.lift_id,
      Cardinal.add_eq_self hω, Cardinal.add_one_eq hω]
  have hp : #(ℕ → Option (Subsets Index)) = #Index := by
    rw [← Cardinal.power_def, hs, Cardinal.mk_nat, mk_index, ← Cardinal.power_mul,
      Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)]
  exact Cardinal.eq.mp (by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hp,
    Cardinal.mul_eq_self hω])

/-- A choice of codes for the countable families of finite sets. -/
noncomputable instance : Coding Index where
  code i := {s | ∃ n, (nonempty_coding.some i).1 n = some s}
  countable_code i := by
    refine ((countable_range (nonempty_coding.some i).1).preimage
      (Option.some_injective _)).mono ?_
    rintro s ⟨n, hn⟩
    exact ⟨n, hn⟩
  uncountable_fibre M hM hc := by
    obtain ⟨f, hf⟩ : ∃ f : ℕ → Option (Subsets Index), ∀ s, (∃ n, f n = some s) ↔ s ∈ M := by
      rcases M.eq_empty_or_nonempty with rfl | hne
      · exact ⟨fun _ ↦ none, by simp⟩
      · obtain ⟨f, rfl⟩ := hM.exists_eq_range hne
        exact ⟨fun n ↦ some (f n), by simp⟩
    let g : Index → Index := fun i ↦ nonempty_coding.some.symm (f, i)
    have hg : Function.Injective g := fun i j h ↦
      (Prod.ext_iff.mp (nonempty_coding.some.symm.injective h)).2
    have hsub : g ⁻¹' {i | {s | ∃ n, (nonempty_coding.some i).1 n = some s} = M} = univ := by
      refine eq_univ_of_forall fun i ↦ ?_
      ext s
      simpa [g] using hf s
    exact not_countable (α := Index) (countable_univ_iff.mp (hsub ▸ hc.preimage hg))
  rare := range (Infinite.natEmbedding Index)
  countable_rare := countable_range _
  infinite_rare := infinite_range_of_injective (Infinite.natEmbedding Index).injective

/-- Four copies of the finite subsets of an index set, closed under countable unions. -/
abbrev CountablyClosed : Type := Coarse Index

/-- Four copies of the finite subsets of an index set, with coded limits of isolated points. -/
abbrev CodedLimits : Type := Coded Index

namespace CountablyClosed

/-- The space contains the empty set on the lowest level. -/
theorem nonempty : Nonempty CountablyClosed := ⟨⟨⟨∅, 0⟩⟩⟩

/-- Every homeomorphism has finite order. -/
theorem torsion : TorsionHomeomorphismGroup CountablyClosed := Coarse.torsion

/-- The four levels are the orbits. -/
theorem orbits : FinitelyManyOrbitsSpace CountablyClosed := Coarse.finitelyManyOrbits

/-- The space has more than `2 ^ 𝔠` points. -/
theorem large : ¬#CountablyClosed ≤ 2 ^ 𝔠 := Coarse.card_lt lt_mk_index

/-- Nearby translations do not have nearby quotients. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup CountablyClosed :=
  Coarse.not_compactOpenHomeoGroup

/-- Countably many open sets can be avoided at every point. -/
theorem not_piCharacter : ¬CountablePiCharacter CountablyClosed := Coarse.not_countablePiCharacter

/-- The lowest level is not detected as nonclosed by compact Hausdorff spaces. -/
theorem not_k2 : ¬CompactlyGeneratedSpace CountablyClosed := Coarse.not_compactlyGenerated

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace CountablyClosed := Coarse.preirreducibleSpace

/-- The specialization order is antisymmetric. -/
theorem t0 : T0Space CountablyClosed := inferInstance

/-- Countable intersections of open sets are open. -/
theorem pSpace : PSpace CountablyClosed := inferInstance

end CountablyClosed

namespace CodedLimits

/-- The space contains the empty set on the lowest level. -/
theorem nonempty : Nonempty CodedLimits := ⟨.ordered ⟨∅, 0⟩⟩

/-- Every homeomorphism has finite order. -/
theorem torsion : TorsionHomeomorphismGroup CodedLimits := Coded.torsion

/-- The four levels and the additional isolated points represent all orbits. -/
theorem orbits : FinitelyManyOrbitsSpace CodedLimits := Coded.finitelyManyOrbits

/-- The space has more than `2 ^ 𝔠` points. -/
theorem large : ¬#CodedLimits ≤ 2 ^ 𝔠 := Coded.card_lt lt_mk_index

/-- A dense set contains all the additional isolated points. -/
theorem not_density : ¬Cardinals.density CodedLimits ≤ 𝔠 := Coded.density_lt continuum_lt_mk_index

/-- Countably many isolated points form a cozero set without a cozero complement. -/
theorem not_cozero : ¬CozeroComplementedSpace CodedLimits := Coded.not_cozeroComplemented

/-- Clopen isolated points accumulate at the ordered part. -/
theorem not_local : ¬LocallyConnectedSpace CodedLimits := Coded.not_locallyConnected

/-- The columns have no point-countable open refinement. -/
theorem not_metaLindelof : ¬MetaLindelofSpace CodedLimits := Coded.not_metaLindelof

/-- Countably many columns are not dense. -/
theorem not_weaklyLindelof : ¬WeaklyLindelofSpace CodedLimits := Coded.not_weaklyLindelof

/-- The points with one left element are closed and discrete. -/
theorem not_extent : ¬∀ s : Set CodedLimits, ¬s.Countable → ∃ x, AccPt x (Filter.principal s) :=
  Coded.not_countableExtent

/-- No well-ordered net in the grid converges to its accumulation point. -/
theorem not_radial : ¬RadialSpace CodedLimits := Coded.not_radial

/-- Infinitely many retractions onto a circle obstruct finite generation. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace CodedLimits :=
  Coded.not_finitelyGeneratedFundamentalGroup

end CodedLimits

end TopologyByExample.FiniteSubsetOrder
