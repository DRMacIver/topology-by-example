/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperconnectedSpecialization
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PathSequence
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A curve tending to every point of a hyperconnected space

In a locally path connected hyperconnected space with a countable
π-base, join successive points of a decreasing π-base by paths in
its members. The resulting curve converges to every point. Conversely,
the existence of such a curve forces hyperconnectedness, separability
and local path connectedness. For P-spaces the first two conditions
already suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CommonLimit

variable {X : Type*} [TopologicalSpace X]

/-- A curve tending to every point has dense range and witnesses separability. -/
theorem separable {g : C(ℝ, X)} (h : ∀ x, Tendsto g atTop (𝓝 x)) : SeparableSpace X := by
  have hd : DenseRange g := by
    intro x
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨t, ht⟩ := ((h x).eventually (hu.mem_nhds hx)).exists
    exact ⟨g t, ht, mem_range_self t⟩
  exact hd.separableSpace g.continuous

/-- A curve tending to every point gives local path connectedness. -/
theorem locallyPathConnected {g : C(ℝ, X)} (h : ∀ x, Tendsto g atTop (𝓝 x)) :
    LocallyPathConnectedSpace X := by
  have : StronglyLocallyContractibleSpace X :=
    StronglyLocallyContractibleSpace.of_bases nhds_basis_opens fun x U hu ↦
      contractible_of_interior h ⟨x, mem_interior_iff_mem_nhds.mpr (hu.2.mem_nhds hu.1)⟩
  infer_instance

/-- For a nonempty P-space a curve converging to every point exists
precisely under hyperconnectedness and separability. -/
theorem exists_curve_iff_pSpace [Nonempty X] [PSpace X] :
    (∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x)) ↔
      PreirreducibleSpace X ∧ SeparableSpace X := by
  refine ⟨fun ⟨_, h⟩ ↦ ⟨hyperconnected h, separable h⟩, fun ⟨_, _⟩ ↦ ?_⟩
  exact DirectedSpecialization.exists_curve HyperconnectedSpecialization.directed_of_pSpace

variable [CountablePiWeight X]

/-- In countable π-weight the criterion is hyperconnectedness and
local path connectedness. -/
theorem exists_curve_iff_countablePiWeight [Nonempty X] :
    (∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x)) ↔
      PreirreducibleSpace X ∧ LocallyPathConnectedSpace X := by
  refine ⟨fun ⟨_, h⟩ ↦ ⟨hyperconnected h, locallyPathConnected h⟩, fun ⟨_, _⟩ ↦ ?_⟩
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (inferInstance : CountablePiWeight X).out
  obtain ⟨V, hv, -⟩ := hr _ isOpen_univ univ_nonempty
  obtain ⟨b, he⟩ := hc.exists_eq_range ⟨V, hv⟩
  have h (n) := hb (b n) (he.symm ▸ mem_range_self n)
  let U : ℕ → Set X := Nat.rec (b 0) (fun n S ↦ S ∩ b (n + 1))
  have hu (n) : IsOpen (U n) ∧ (U n).Nonempty := by
    induction n with
    | zero => exact h 0
    | succ n ih =>
      exact ⟨ih.1.inter (h _).1, nonempty_preirreducible_inter ih.1 (h _).1 ih.2 (h _).2⟩
  have hm : Antitone U := antitone_nat_of_succ_le (fun _ ↦ inter_subset_left)
  have hs (n) : U n ⊆ b n := by
    cases n
    · exact Subset.rfl
    exact inter_subset_right
  have hp (n) : IsPathConnected (U n) := by
    obtain ⟨ho, hn⟩ := hu n
    refine ho.isConnected_iff_isPathConnected.mp ⟨hn, IsPreirreducible.isPreconnected ?_⟩
    rw [← isPreirreducible_iff_closure, (ho.dense hn).closure_eq]
    exact PreirreducibleSpace.isPreirreducible_univ
  choose p hmem using fun n ↦ (hu n).2
  have hj (n) := (hp n).joinedIn _ (hmem n) _ (hm (Nat.le_succ n) (hmem (n + 1)))
  let a := fun n ↦ (hj n).somePath
  refine ⟨PathSequence.concat a, fun x ↦ (PathSequence.tendsto_iff a x).mpr ?_⟩
  intro W hw hx
  obtain ⟨T, ht, ht'⟩ := hr W hw ⟨x, hx⟩
  obtain ⟨n, rfl⟩ := he ▸ ht
  filter_upwards [eventually_ge_atTop n] with k hk t
  exact ht' (hs n (hm hk ((hj k).somePath_mem t)))

variable [PreirreducibleSpace X] [LocallyPathConnectedSpace X]

/-- A nonempty hyperconnected locally path connected space with a
countable π-base is contractible. -/
theorem contractible_of_countablePiWeight [Nonempty X] : ContractibleSpace X := by
  obtain ⟨g, hg⟩ := (exists_curve_iff_countablePiWeight (X := X)).mpr
    ⟨inferInstance, inferInstance⟩
  exact contractible hg

/-- Even a subspace with nonempty interior contracts. -/
theorem contractible_of_countablePiWeight_interior {S : Set X} (hs : (interior S).Nonempty) :
    ContractibleSpace S := by
  have : Nonempty X := ⟨hs.choose⟩
  obtain ⟨g, hg⟩ := (exists_curve_iff_countablePiWeight (X := X)).mpr
    ⟨inferInstance, inferInstance⟩
  exact contractible_of_interior hg hs

/-- Open contractible sets form a basis. -/
theorem localContractible_of_countablePiWeight : LocalHomotopy.LocalContractible X := by
  intro x
  have : Nonempty X := ⟨x⟩
  obtain ⟨g, hg⟩ := (exists_curve_iff_countablePiWeight (X := X)).mpr
    ⟨inferInstance, inferInstance⟩
  exact localContractible hg x

end TopologyByExample.CommonLimit
