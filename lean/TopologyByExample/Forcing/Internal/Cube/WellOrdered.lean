/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Topology
public import TopologyByExample.Forcing.Model.SubsetRecursion
import Mathlib.Data.Set.Finite.Lemmas
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Compactness of cubes with well-orderable coordinates in ZF

Try the zero bit unless finitely many earlier decisions together with that bit
would already give a cylinder covered by finitely many members of the cover.
This rule specifies an internal point. Any finite cover of a neighbourhood
of this point extends to a finite subcover by eliminating its last coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {I α f 𝒰 x : ZFSet.{u}}

/-- Earlier bits of `x` rule out zero at `i` by a finite witness. -/
private def blocked (M : Set ZFSet.{u}) [TransitiveZF M] (I 𝒰 f i x : ZFSet.{u}) : Prop :=
  ∃ F ∈ finSubsetsIn M I, (∀ j ∈ F, apply f j ∈ apply f i) ∧
    ∃ V ∈ finSubsetsIn M 𝒰, ∀ y ∈ powersetIn M I, Agrees F y x → i ∉ y → ∃ U ∈ V, y ∈ U

private theorem decideBits (hI : I ∈ M) (h𝒰 : 𝒰 ∈ M) (ho : ZFSet.IsOrdinal α)
    (hf : f ∈ M) (he : IsInjection I α f) :
    ∃ x ∈ powersetIn M I, ∀ i ∈ I, i ∈ x ↔ blocked M I 𝒰 f i x := by
  refine (subset_recursion hI (R := fun j i ↦ apply f j ∈ apply f i)
    (P := blocked M I 𝒰 f) (by zfdef) ?_ (InvImage.wf (apply f) ZFSet.mem_wf) ?_ ?_).exists
  · have hF := finSubsetsIn_mem hI
    have hG := finSubsetsIn_mem h𝒰
    unfold blocked Agrees
    zfdef
  · intro i hi j _ k _ hkj hji
    exact (ho.mem (apply_mem_codomain he.1 hi)).isTransitive _ hji hkj
  · intro i _ x _ y _ hxy
    constructor
    · rintro ⟨F, hF, hlt, V, hV, hw⟩
      refine ⟨F, hF, hlt, V, hV, fun z hz h ↦ hw z hz fun j hj ↦ ?_⟩
      exact (h j hj).trans (hxy j (subset_of_mem_finSubsetsIn hI hF hj) (hlt j hj)).symm
    · rintro ⟨F, hF, hlt, V, hV, hw⟩
      refine ⟨F, hF, hlt, V, hV, fun z hz h ↦ hw z hz fun j hj ↦ ?_⟩
      exact (h j hj).trans (hxy j (subset_of_mem_finSubsetsIn hI hF hj) (hlt j hj))

private theorem eliminate (hI : I ∈ M) (h𝒰 : 𝒰 ∈ M) (ho : ZFSet.IsOrdinal α)
    (he : IsInjection I α f) (hd : ∀ i ∈ I, i ∈ x ↔ blocked M I 𝒰 f i x)
    {F V : ZFSet.{u}} (hF : F ∈ finSubsetsIn M I) (hV : V ∈ finSubsetsIn M 𝒰)
    (hc : ∀ y ∈ powersetIn M I, Agrees F y x → ∃ U ∈ V, y ∈ U)
    (β : Ordinal.{u}) (hb : ∀ i ∈ F, (apply f i).rank < β) :
    ∃ W ∈ finSubsetsIn M 𝒰, Internal.Covers (powersetIn M I) W := by
  induction β using WellFoundedLT.induction generalizing F V with
  | ind β ih =>
    rcases ZFSet.eq_empty_or_nonempty F with rfl | hn
    · exact ⟨V, hV, fun y hy ↦ hc y hy fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    obtain ⟨i, hi, hmax⟩ := Set.exists_max_image _ (fun j ↦ (apply f j).rank)
      (finite_of_mem_finSubsetsIn hI hF) hn
    have hiI := subset_of_mem_finSubsetsIn hI hF hi
    have hF' := mem_finSubsetsIn_of_subset (G := F \ {i}) hI hF
      (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
    have hlt : ∀ j ∈ F \ {i}, apply f j ∈ apply f i := by
      intro j hj
      obtain ⟨hj, hne⟩ := ZFSet.mem_sdiff.mp hj
      have hjI := subset_of_mem_finSubsetsIn hI hF hj
      rcases (ho.mem (apply_mem_codomain he.1 hjI)).mem_trichotomous
          (ho.mem (apply_mem_codomain he.1 hiI)) with h | h | h
      · exact h
      · exact (hne (ZFSet.mem_singleton.mpr (he.apply_inj hjI hiI h))).elim
      · exact (not_lt_of_ge (hmax j hj) (ZFSet.rank_lt_of_mem h)).elim
    have hx : i ∈ x := by
      by_contra h
      refine h ((hd i hiI).mpr ⟨_, hF', hlt, V, hV, fun y hy ha hn ↦ hc y hy ?_⟩)
      intro j hj
      by_cases hji : j = i
      · subst j
        exact iff_of_false hn h
      exact ha j (ZFSet.mem_sdiff.mpr ⟨hj, fun h ↦ hji (ZFSet.mem_singleton.mp h)⟩)
    obtain ⟨G, hG, hg, W, hW, hw⟩ := (hd i hiI).mp hx
    refine ih _ (hb i hi) (union_mem_finSubsetsIn hI hF' hG)
      (union_mem_finSubsetsIn h𝒰 hV hW) ?_ ?_
    · intro y hy ha
      by_cases hyi : i ∈ y
      · obtain ⟨U, hu, hu'⟩ := hc y hy fun j hj ↦ by
          by_cases hji : j = i
          · subst j
            exact iff_of_true hyi hx
          exact ha j (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr
            ⟨hj, fun h ↦ hji (ZFSet.mem_singleton.mp h)⟩)))
        exact ⟨U, ZFSet.mem_union.mpr (.inl hu), hu'⟩
      · obtain ⟨U, hu, hu'⟩ := hw y hy
          (fun j hj ↦ ha j (ZFSet.mem_union.mpr (.inr hj))) hyi
        exact ⟨U, ZFSet.mem_union.mpr (.inr hu), hu'⟩
    · exact fun j hj ↦ ZFSet.rank_lt_of_mem ((ZFSet.mem_union.mp hj).elim (hlt j) (hg j))

/-- Compactness for internally well-orderable coordinates, without any form of Choice in M. -/
theorem compact_of_wellOrderable (hI : I ∈ M) (hw : WellOrderableIn M I) :
    Internal.Compact M (powersetIn M I) (opens M I) := by
  obtain ⟨α, -, ho, f, hf, he⟩ := hw.embedding hI
  intro 𝒰 h𝒰 hc
  obtain ⟨h𝒰, hs⟩ := (mem_powersetIn (opens_mem hI)).mp h𝒰
  obtain ⟨x, hx, hd⟩ := decideBits hI h𝒰 ho hf he
  obtain ⟨U, hu, hxU⟩ := hc x hx
  obtain ⟨F, hF, hn⟩ := ((mem_opens hI).mp (hs hu)).2 x hxU
  exact eliminate hI h𝒰 ho he hd hF (singleton_mem_finSubsetsIn h𝒰 hu)
    (fun y hy ha ↦ ⟨U, ZFSet.mem_singleton.mpr rfl, hn y hy ha⟩) α.rank
    (fun _ hi ↦ ZFSet.rank_lt_of_mem
      (apply_mem_codomain he.1 (subset_of_mem_finSubsetsIn hI hF hi)))

/-- This includes Cantor space and the cube on the model's ω₁. -/
theorem compact_of_ordinal (hI : I ∈ M) (ho : ZFSet.IsOrdinal I) :
    Internal.Compact M (powersetIn M I) (opens M I) :=
  compact_of_wellOrderable hI (.ordinal hI ho)

end TopologyByExample.Forcing.InternalCube
