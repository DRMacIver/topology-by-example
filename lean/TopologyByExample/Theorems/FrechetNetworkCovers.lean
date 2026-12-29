/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalPiBaseCriteria
public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.KNetworkPiBase
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.OpenTraces
import TopologyByExample.Theorems.SeparationVariants

/-!
# Fréchet–Urysohn spaces and π-bases from k-networks

Suppose sets with empty interior eventually contain each compact subset
of an open set. Applying Fréchet–Urysohn selection twice yields points with
a common open neighbourhood inside all their regular open neighbourhoods.
Several weak separation conditions then give a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X]

namespace SigmaLocallyFiniteKNetwork

private theorem closure_test {U : Set X} (hu : IsOpen U)
    {D : ℕ → Set X} (hd : ∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, K ⊆ D n)
    (hn : ¬∃ n, (interior (D n)).Nonempty) (x : X) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ W ⊆ V, IsOpen W → W.Nonempty → x ∈ closure W := by
  let A := {y : X | ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ W ⊆ U ∧ x ∉ closure W}
  suffices h : x ∉ closure A by
    refine ⟨U ∩ (closure A)ᶜ, hu.inter isClosed_closure.isOpen_compl, ⟨hx, h⟩,
      inter_subset_left, ?_⟩
    rintro W hs ho ⟨y, hy⟩
    exact by_contra fun hm ↦ (hs hy).2 (subset_closure
      (show y ∈ A from ⟨W, ho, hy, hs.trans inter_subset_left, hm⟩))
  intro h
  obtain ⟨y, hy, ht⟩ := mem_closure_iff_seq_limit.mp h
  choose W ho hw hs hm using hy
  let T := ⋃ n, W n \ D n
  have hxT : x ∈ closure T := by
    refine isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)
    refine mem_closure_iff.mpr fun V hv hyV ↦ ?_
    have he : ¬ V ∩ W n ⊆ D n :=
      fun he ↦ hn ⟨n, y n, interior_maximal he (hv.inter (ho n)) ⟨hyV, hw n⟩⟩
    obtain ⟨z, ⟨hz, hzw⟩, hzd⟩ := not_subset.mp he
    exact ⟨z, hz, mem_iUnion.mpr ⟨n, hzw, hzd⟩⟩
  obtain ⟨z, hz, ht'⟩ := mem_closure_iff_seq_limit.mp hxT
  have hTU : T ⊆ U := iUnion_subset fun n ↦ sdiff_subset.trans (hs n)
  obtain ⟨m, hcov⟩ := eventually_atTop.mp (hd _
    (insert_subset hx (range_subset_iff.mpr fun n ↦ hTU (hz n))) ht'.isCompact_insert_range)
  have hcl : IsClosed (⋃ n ∈ Iio m, closure (W n)) :=
    (finite_Iio m).isClosed_biUnion fun _ _ ↦ isClosed_closure
  suffices he : x ∈ ⋃ n ∈ Iio m, closure (W n) by
    obtain ⟨n, _, hxn⟩ := mem_iUnion₂.mp he
    exact hm n hxn
  refine hcl.mem_of_tendsto ht' (Eventually.of_forall fun i ↦ ?_)
  obtain ⟨n, hw, hd⟩ := mem_iUnion.mp (hz i)
  exact mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hmn ↦
    hd (hcov n hmn (mem_insert_of_mem _ (mem_range_self i)))), subset_closure hw⟩

omit [FrechetUrysohnSpace X] in
private theorem saturation_mem_of_closure_test
    (h : QuasiRegularSpace X ∨ SemiregularSpace X ∨ SemiHausdorffSpace X ∨ R1Space X)
    {U : Set X} (ht : ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ W ⊆ V, IsOpen W → W.Nonempty → x ∈ closure W)
    {x : X} (hx : x ∈ U) : saturation ({x} : Set X) ∈ 𝓝 x := by
  obtain ⟨V, hv, hxv, hs, hf⟩ := ht x hx
  have hd (W : Set X) (hw : IsOpen W) (hxw : x ∈ W) : V ⊆ interior (closure W) := by
    apply interior_maximal _ hv
    intro y hy
    refine mem_closure_iff.mpr fun O ho hyo ↦ ?_
    obtain ⟨z, hz, hzo, _⟩ := mem_closure_iff.mp
      (hf (O ∩ V) inter_subset_right (ho.inter hv) ⟨y, hyo, hy⟩) W hw hxw
    exact ⟨z, hzo, hz⟩
  refine mem_of_superset (hv.mem_nhds hxv) fun y hy O hO ↦ ?_
  have hxo := singleton_subset_iff.mp hO.2
  rcases h with hq | hr | hh | hr
  · obtain ⟨W, hw, hyw, _, hg⟩ := ht y (hs hy)
    obtain ⟨S, ho, hn, hc⟩ := hq _ (hw.inter hv) ⟨y, hyw, hy⟩
    have hxw := (hc (hf S (subset_closure.trans (hc.trans inter_subset_right)) ho hn)).1
    obtain ⟨T, ho, hn, hc⟩ := hq _ (hO.1.inter hw) ⟨x, hxo, hxw⟩
    exact (hc (hg T (subset_closure.trans (hc.trans inter_subset_right)) ho hn)).1
  · obtain ⟨W, hw, hxw, hSub⟩ := hr.isTopologicalBasis.exists_subset_of_mem_open hxo hO.1
    exact hSub ((show interior (closure W) = W from hw).subset
      (hd _ (hr.isTopologicalBasis.isOpen hw) hxw hy))
  · by_contra he
    obtain ⟨W, hw, hxw, hyw⟩ := hh.out (show x ≠ y from fun e ↦ he (e ▸ hxo))
    exact hyw ((isRegularOpen_iff.mp hw).subset (hd _ hw.isOpen hxw hy))
  by_contra he
  have hxy : ¬Inseparable x y := fun h ↦ he (h.mem_open_iff hO.1 |>.mp hxo)
  obtain ⟨W, T, hw, ht, hxw, hyt, hwt⟩ := r1_separation hxy
  obtain ⟨z, hzt, hzw⟩ := mem_closure_iff.mp (interior_subset (hd W hw hxw hy)) T ht hyt
  exact disjoint_left.mp hwt hzw hzt

variable [SigmaLocallyFiniteKNetwork X]

/-- Under any of four separation hypotheses Fréchet–Urysohn selection
gives a σ-locally finite π-base from a σ-locally finite k-network. -/
theorem piBase_of_frechet
    (h : QuasiRegularSpace X ∨ SemiregularSpace X ∨ SemiHausdorffSpace X ∨ R1Space X) :
    SigmaLocallyFinitePiBase X := by
  apply piBase_of_compact_covers
  rintro U hu ⟨x, hx⟩ D hd
  by_contra hn
  have hs := saturation_mem_of_closure_test h (closure_test hu hd hn) hx
  obtain ⟨n, he⟩ := (hd (saturation {x}) (fun _ hy ↦
    hy U ⟨hu, singleton_subset_iff.mpr hx⟩) (isCompact_saturation_singleton x)).exists
  exact hn ⟨n, x, mem_interior_iff_mem_nhds.mpr (mem_of_superset hs he)⟩

/-- The quasi-regular case of the Fréchet–Urysohn π-base criterion. -/
theorem piBase_of_frechet_quasiRegular (h : QuasiRegularSpace X) :
    SigmaLocallyFinitePiBase X :=
  piBase_of_frechet (.inl h)

/-- The semiregular case of the Fréchet–Urysohn π-base criterion. -/
theorem piBase_of_frechet_semiregular [SemiregularSpace X] : SigmaLocallyFinitePiBase X :=
  piBase_of_frechet (.inr (.inl inferInstance))

/-- The semi-Hausdorff case of the Fréchet–Urysohn π-base criterion. -/
theorem piBase_of_frechet_semiHausdorff [SemiHausdorffSpace X] : SigmaLocallyFinitePiBase X :=
  piBase_of_frechet (.inr (.inr (.inl inferInstance)))

/-- The R₁ case of the Fréchet–Urysohn π-base criterion. -/
theorem piBase_of_frechet_r1 [R1Space X] : SigmaLocallyFinitePiBase X :=
  piBase_of_frechet (.inr (.inr (.inr inferInstance)))

end SigmaLocallyFiniteKNetwork

namespace LocallyCountableKNetwork

variable [l : LocallyCountableKNetwork X]

private theorem piCharacter_of_frechet
    (h : ∀ S : Set X, IsOpen S →
      QuasiRegularSpace S ∨ SemiregularSpace S ∨ SemiHausdorffSpace S ∨ R1Space S) :
    CountablePiCharacter X := by
  apply CountablePiCharacter.of_open_countablePiWeight
  intro x
  obtain ⟨S, hs, hk⟩ := l.out x
  have : CountableKNetwork (interior S) := CountableKNetwork.of_isInducing
    (IsEmbedding.inclusion interior_subset).isInducing
  have : SigmaLocallyFiniteKNetwork (interior S) := SigmaLocallyFiniteKNetwork.of_countable
  have : CountableNetwork (interior S) := CountableKNetwork.network
  have : HereditarilyLindelofSpace (interior S) := CountableNetwork.hereditarilyLindelof
  have : WeaklyLindelofSpace (interior S) := WeaklyLindelofSpace.of_lindelof
  have hp := SigmaLocallyFiniteKNetwork.piBase_of_frechet (h (interior S) isOpen_interior)
  exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, hp.countable_of_weaklyLindelof⟩

/-- Countable π-character in the quasi-regular case. -/
theorem piCharacter_of_frechet_quasiRegular (h : QuasiRegularSpace X) :
    CountablePiCharacter X :=
  piCharacter_of_frechet fun _ ho ↦ .inl (h.of_openEmbedding ho.isOpenEmbedding_subtypeVal)

/-- Countable π-character in the semiregular case. -/
theorem piCharacter_of_frechet_semiregular [SemiregularSpace X] : CountablePiCharacter X :=
  piCharacter_of_frechet fun _ ho ↦ .inr (.inl
    (SemiregularSpace.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal))

/-- Countable π-character in the semi-Hausdorff case. -/
theorem piCharacter_of_frechet_semiHausdorff [SemiHausdorffSpace X] : CountablePiCharacter X :=
  piCharacter_of_frechet fun _ ho ↦ .inr (.inr (.inl
    (semiHausdorff_of_open_embedding ho.isOpenEmbedding_subtypeVal inferInstance)))

/-- Countable π-character in the R₁ case. -/
theorem piCharacter_of_frechet_r1 [R1Space X] : CountablePiCharacter X :=
  piCharacter_of_frechet fun _ _ ↦ .inr (.inr (.inr inferInstance))

end LocallyCountableKNetwork

end TopologyByExample
