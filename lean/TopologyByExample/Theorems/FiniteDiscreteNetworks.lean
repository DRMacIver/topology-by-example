/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import TopologyByExample.Theorems.FiniteDiscreteFan
import TopologyByExample.Theorems.CompactlyCoherentDense
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable k-networks and finite discrete subspaces

A fan of sets escaping finite unions of network members yields finite
selections accumulating at the point. A dense compact subset of the
selected points can meet only finitely many selections. Removing the
point's saturation at the outset rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X] [NoInfiniteDiscreteSubspace X]

/-- A monotone exhaustion by finite unions contains a neighbourhood
at a finite stage. -/
private theorem eventually_nhds [CountablyTightSpace X] {x : X} {U : Set X}
    (ho : IsOpen U) (hx : x ∈ U) {A : ℕ → Set X} (hm : Monotone A)
    (hs : ∀ K : Set X, IsCompact K → K ⊆ U → ∃ n, K ⊆ A n) :
    ∃ n, A n ∈ 𝓝 x := by
  obtain ⟨k, hk⟩ := hs _ (isCompact_saturation_singleton x)
    (fun _ hy ↦ hy U ⟨ho, singleton_subset_iff.mpr hx⟩)
  by_contra! hn
  have hp (n : ℕ) : x ∈ closure (U \ A (k + n)) := by
    refine mem_closure_iff.mpr fun V hv hvx ↦ ?_
    by_contra he
    apply hn (k + n)
    refine mem_of_superset ((hv.inter ho).mem_nhds ⟨hvx, hx⟩) fun y hy ↦ ?_
    exact by_contra fun h ↦ he ⟨y, hy.1, hy.2, h⟩
  obtain ⟨B, hb, hf, hcl⟩ := (FanTightness.of_strong strongFan).out _ _ hp
  obtain ⟨C, hc, hco, hd⟩ := dense_compact_in (⋃ n, B n)
  obtain ⟨m, hsub⟩ := hs _ hco (hc.trans (iUnion_subset fun n ↦ (hb n).trans sdiff_subset))
  have hfin : C.Finite := by
    refine ((finite_Iio m).biUnion (t := B) (fun n _ ↦ hf n)).subset fun y hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hy)
    refine mem_iUnion₂.mpr ⟨n, ?_, hn⟩
    exact lt_of_not_ge fun h ↦ (hb n hn).2 (hm (h.trans (Nat.le_add_left n k)) (hsub hy))
  have hxc := closure_minimal hd isClosed_closure hcl
  have hsu : C ⊆ ⋃ y ∈ C, closure ({y} : Set X) :=
    fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, subset_closure rfl⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp
    (closure_minimal hsu (hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure) hxc)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hy)
  exact (hb n hn).2 (hm (Nat.le_add_right k n) (hk (mem_saturation_iff.mpr ⟨x, rfl, hxy⟩)))

/-- A countable k-network gives a countable basis when every discrete
subspace is finite. -/
theorem secondCountable_of_countableKNetwork [CountableKNetwork X] : SecondCountableTopology X := by
  have : CountableNetwork X := CountableKNetwork.network
  have : HereditarilySeparableSpace X := CountableNetwork.hereditarilySeparable
  have : CountablyTightSpace X := CompactHausdorff.hereditarilySeparable_countablyTight
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  let P := {F : Set (Set X) | F.Finite ∧ F ⊆ N}
  have hb : IsTopologicalBasis ((fun F ↦ interior (⋃₀ F)) '' P) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · rintro _ ⟨_, _, rfl⟩
      exact isOpen_interior
    obtain ⟨B, he, hf⟩ := finite_layers (hc.mono (show {s ∈ N | s ⊆ U} ⊆ N from
      fun _ h ↦ h.1))
    let F (n : ℕ) := ⋃ i ∈ Iic n, B i
    have hm : Monotone F := by
      intro n m h _ hs
      obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp hs
      exact mem_iUnion₂.mpr ⟨i, le_trans hi h, he⟩
    have hs (K : Set X) (hk : IsCompact K) (hku : K ⊆ U) : ∃ n, K ⊆ ⋃₀ F n := by
      obtain ⟨D, hd, hd', hcov, hsub⟩ := hn K hk U ho hku
      have hidx (s) (h : s ∈ D) : ∃ i, s ∈ B i := by
        apply mem_iUnion.mp
        rw [he]
        exact ⟨hd h, (subset_sUnion_of_mem h).trans hsub⟩
      choose! i hi using hidx
      obtain ⟨m, hm⟩ := (hd'.image i).bddAbove
      exact ⟨m, hcov.trans (sUnion_mono fun s h ↦
        mem_iUnion₂.mpr ⟨i s, hm (mem_image_of_mem _ h), hi s h⟩)⟩
    obtain ⟨n, hmem⟩ := eventually_nhds ho hx
      (A := fun i ↦ ⋃₀ F i) (fun _ _ h ↦ sUnion_mono (hm h)) hs
    have ha : F n ⊆ {s ∈ N | s ⊆ U} := by
      rw [← he]
      exact iUnion₂_subset fun i _ ↦ subset_iUnion B i
    exact ⟨_, ⟨F n, ⟨(finite_Iic n).biUnion fun i _ ↦ hf i, fun _ h ↦ (ha h).1⟩, rfl⟩,
      mem_interior_iff_mem_nhds.mpr hmem, interior_subset.trans (sUnion_subset fun _ h ↦ (ha h).2)⟩
  exact hb.secondCountableTopology ((countable_ofPred_finite_subset hc).image _)

/-- The same implication holds for neighbourhoods. -/
theorem locallySecondCountable [h : LocallyCountableKNetwork X] :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hn⟩ := h.out x
  have : NoInfiniteDiscreteSubspace U := of_embedding IsEmbedding.subtypeVal
  exact ⟨U, hu, secondCountable_of_countableKNetwork⟩

end TopologyByExample.NoInfiniteDiscreteSubspace
