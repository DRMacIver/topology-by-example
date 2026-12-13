/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Solutions.TbeOp4634.CardinalFunctions
public import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# TBE-OP-4633: compact Hausdorff ccc space with `πχ(X) < t(X)`

TBE-OP-4633 (`PolytopeChStrictPicharLtTightnessCcc`) asks whether there exists in ZFC a compact
Hausdorff space `X` with countable cellularity (`c(X) ≤ ℵ₀`) satisfying `πχ(X) < t(X)`.

This file proves the statement in ZFC (`proved`) using the Stone–Čech compactification
`βℕ = Ultrafilter ℕ`:

* `Ultrafilter ℕ` is compact Hausdorff and contains the countable dense set `range pure` of
  isolated points.
* Because `range pure` is countable and dense, every pairwise disjoint family of nonempty open
  subsets injects into `ℕ`, so `topCellularity (Ultrafilter ℕ) ≤ ℵ₀`.
* Because every nonempty open set contains `pure n` for some `n : ℕ` and `{pure n}` is open,
  `{ {pure n} | n : ℕ }` is a countable local `π`-base at every point `x : Ultrafilter ℕ`, so
  `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀`.
* By `not_countablyTight_ultrafilter_nat`, `Ultrafilter ℕ` is not countably tight, so
  `ℵ₀ < topTightness (Ultrafilter ℕ)`.

Hence `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀ < topTightness (Ultrafilter ℕ)`.

## Main results

* `topCellularity_ultrafilter_nat_le`: `topCellularity (Ultrafilter ℕ) ≤ ℵ₀`.
* `topPiCharacter_ultrafilter_nat_le`: `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀`.
* `proved`: `PolytopeChStrictPicharLtTightnessCcc`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4633

open Cardinal Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.TbeOp4634

/-- `Ultrafilter ℕ` has countable cellularity because `range pure` is a countable dense subset. -/
theorem topCellularity_ultrafilter_nat_le :
    topCellularity (Ultrafilter ℕ) ≤ (ℵ₀ : Cardinal.{0}) := by
  classical
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hdisj, rfl⟩
  have hex : ∀ U : 𝒰, ∃ n : ℕ, (pure n : Ultrafilter ℕ) ∈ U.val := fun U =>
    denseRange_pure.exists_mem_open (h𝒰 U.val U.property).1 (h𝒰 U.val U.property).2
  choose f hf using hex
  have hf_inj : Function.Injective f := by
    intro U V hUV
    by_contra hne
    have hdj : Disjoint U.val V.val := hdisj U.property V.property (Subtype.coe_ne_coe.mpr hne)
    exact Set.disjoint_left.mp hdj (hf U) (hUV ▸ hf V)
  exact (Cardinal.mk_le_of_injective hf_inj).trans_eq Cardinal.mk_nat

/-- Every point of `Ultrafilter ℕ` has countable `π`-character, witnessed by the isolated
singletons `{pure n}`. -/
theorem topPiCharacterAt_ultrafilter_nat_le (x : Ultrafilter ℕ) :
    topPiCharacterAt (Ultrafilter ℕ) x ≤ (ℵ₀ : Cardinal.{0}) := by
  let P : Set (Set (Ultrafilter ℕ)) := Set.range (fun n : ℕ => ({pure n} : Set (Ultrafilter ℕ)))
  have hP_mem : #P ∈ {κ : Cardinal.{0} | ∃ Q : Set (Set (Ultrafilter ℕ)),
      (∀ U ∈ Q, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → x ∈ V → ∃ U ∈ Q, U ⊆ V) ∧ #Q = κ} := by
    refine ⟨P, ?_, ?_, rfl⟩
    · rintro _ ⟨n, rfl⟩
      have hopen : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
        have heq : ({pure n} : Set (Ultrafilter ℕ)) = {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
          ext u
          constructor
          · rintro rfl
            exact Set.mem_singleton n
          · intro hn
            exact Ultrafilter.coe_injective
              (Ultrafilter.unique (pure n) (Filter.le_pure_iff.mpr hn))
        rw [heq]
        exact ultrafilter_isOpen_basic {n}
      exact ⟨hopen, Set.singleton_nonempty _⟩
    · intro V hV hxV
      obtain ⟨n, hnV⟩ := denseRange_pure.exists_mem_open hV ⟨x, hxV⟩
      exact ⟨{pure n}, ⟨n, rfl⟩, Set.singleton_subset_iff.mpr hnV⟩
  exact (csInf_le' hP_mem).trans
    ((Cardinal.mk_range_le (f := fun n : ℕ => ({pure n} : Set (Ultrafilter ℕ)))).trans_eq
      Cardinal.mk_nat)

/-- `Ultrafilter ℕ` has countable `π`-character. -/
theorem topPiCharacter_ultrafilter_nat_le :
    topPiCharacter (Ultrafilter ℕ) ≤ (ℵ₀ : Cardinal.{0}) := by
  rw [topPiCharacter, ciSup_le_iff' bddAbove_of_small]
  exact topPiCharacterAt_ultrafilter_nat_le

/-- **TBE-OP-4633** holds in ZFC: `βℕ = Ultrafilter ℕ` is a compact Hausdorff ccc space with
`πχ(βℕ) ≤ ℵ₀ < t(βℕ)`. -/
theorem proved : PolytopeChStrictPicharLtTightnessCcc := by
  refine ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
    topCellularity_ultrafilter_nat_le, ?_⟩
  have htight : (ℵ₀ : Cardinal.{0}) < topTightness (Ultrafilter ℕ) := by
    rw [← not_le, topTightness_le_aleph0_iff]
    exact TopologyByExample.CompactHausdorff.not_countablyTight_ultrafilter_nat
  exact topPiCharacter_ultrafilter_nat_le.trans_lt htight

end TopologyByExample.OpenProblems.Solutions.TbeOp4633
