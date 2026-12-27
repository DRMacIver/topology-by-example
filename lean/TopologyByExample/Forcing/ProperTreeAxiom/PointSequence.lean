/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.ChainLevels
public import TopologyByExample.Forcing.ProperTreeAxiom.PointChain
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.SymmetricSystems.FarLevels

/-!
# The forcing with finite chains adds a free sequence to a family of points

Let `R` be a relation of being far without free sequences, with a countably compact family of
points, let `z` be an ultrafilter which has not the same place as any point, and let `W` be a
Souslin tree. In each extension by the poset of countable sets of points with `z` in their closures
there is a proper poset which keeps `W` and adds a free sequence for `R`.

* `PointFamily.hasFreeSequenceOver`: the free sequence is read off from the levels of the chain.
* `TreeGround.exists_poset`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints FarRelationRows

/-- Finitely many neighbourhoods give a pair of far sets. -/
private theorem _root_.TopologyByExample.Forcing.CompactPoints.PointFamily.exists_pair
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {I R k X C : ZFSet.{u}} (S : PointFamily V I R k) (hX : ZFSet.IsFunc I (realsIn V) X)
    (hC : ZFSet.IsFunc I (realsIn V) C) (hR : ∀ j ∈ I, Far R (co (apply X j)) (apply C j))
    {s : Set ZFSet.{u}} (hs : s.Finite) (hne : s.Nonempty) (hs1 : ∀ x ∈ s, x ∈ I) :
    ∃ A ∈ realsIn V, ∃ D ∈ realsIn V, Far R A D ∧ ∀ i ∈ I,
      ((∃ x ∈ s, OffPt V R k (apply X x) i) → In k i A) ∧
        ((∀ x ∈ s, In k i (apply C x)) → In k i D) := by
  have hX' {x} (hx : x ∈ I) : apply X x ∈ realsIn V := apply_mem_codomain hX hx
  have hC' {x} (hx : x ∈ I) : apply C x ∈ realsIn V := apply_mem_codomain hC hx
  have hoff {x i} (hx : x ∈ I) (hi : i ∈ I) (h : OffPt V R k (apply X x) i) :
      In k i (co (apply X x)) := by
    obtain ⟨E, hE, hf, hiE⟩ := h
    exact ((S.isUltra hi).ultra (hX' hx)).resolve_left fun h ↦
      S.not_far (S.isUltra hi) (hX' hx) hE h hiE hf
  induction s, hs using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a s _ _ ih =>
    have ha := hs1 a (.inl rfl)
    have hac := co_mem (hX' ha)
    by_cases h : s.Nonempty
    swap
    · obtain rfl := Set.not_nonempty_iff_eq_empty.mp h
      refine ⟨_, hac, _, hC' ha, hR a ha, fun i hi ↦ ⟨?_, fun h ↦ h a (.inl rfl)⟩⟩
      rintro ⟨x, rfl | hx, h⟩
      exacts [hoff ha hi h, hx.elim]
    obtain ⟨A, hA, D, hD, hf, h'⟩ := ih h fun x hx ↦ hs1 x (.inr hx)
    have hv := inter_reals (hC' ha) hD
    have hu := union_reals hac hA
    refine ⟨co (apply X a) ∪ A, hu, apply C a ∩ D, hv, S.union hac hA hv
      (S.mono_right hac hv (hC' ha) (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (hR a ha))
      (S.mono_right hA hv hD (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hf), fun i hi ↦
      ⟨?_, fun h ↦ (S.isUltra hi).inter (h a (.inl rfl)) ((h' i hi).2 fun x hx ↦ h x (.inr hx))⟩⟩
    rintro ⟨x, rfl | hx, h⟩
    · exact (S.isUltra hi).up (hoff ha hi h) hu fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    · exact (S.isUltra hi).up ((h' i hi).1 ⟨x, hx, h⟩) hu fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- **The forcing with finite chains adds a free sequence.** -/
theorem _root_.TopologyByExample.Forcing.CompactPoints.PointFamily.hasFreeSequenceOver
    {M : CTM.{u}} {I R k : ZFSet.{u}}
    (S : PointFamily M.carrier I R k) {N : CTM.{u}} (hMN : M.carrier ⊆ N.carrier)
    (h1 : aleph1In N.carrier = aleph1In M.carrier) {E : ChainSys N.carrier} {X C : ZFSet.{u}}
    (hPt : E.Pt = I) (hX : ZFSet.IsFunc I (realsIn M.carrier) X)
    (hC : ZFSet.IsFunc I (realsIn M.carrier) C)
    (hR : ∀ j ∈ I, Far R (co (apply X j)) (apply C j))
    (hinn : ∀ i j, ZFSet.pair i j ∈ E.inn → OffPt M.carrier R k (apply X j) i)
    (hok : ∀ j ∈ I, ∀ i, ZFSet.pair (apply E.nb j) i ∈ E.ok → In k i (apply C j))
    {G : Set ZFSet.{u}} (hG : IsGeneric (chainPoset E) G) :
    HasFreeSequenceOver M.carrier (N.extend _ hG).carrier R := by
  have hsub : M.carrier ⊆ (N.extend _ hG).carrier :=
    hMN.trans (subset_genericExtension _ hG.one_mem)
  have hG1 := chainPoset_aleph1In_eq hG
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  obtain ⟨a, ha, c, hc, haf, hcf, hac, h⟩ := SymmetricSystems.exists_sequences_of_levels
    (hsub S.rel_mem) (hsub S.idx_mem) (hsub S.filt_mem) (hsub realsIn_mem) hL
    (fun α i h ↦ have h := (hLi _ _).mp h; ⟨hG1 ▸ h.level_mem, hPt ▸ h.point_mem⟩)
    (fun β hβ ↦ let ⟨α, i, h, hβα⟩ := exists_level hG (hG1 ▸ hβ); ⟨α, i, (hLi _ _).mpr h, hβα⟩)
    fun δ j hj ↦ by
      obtain ⟨s, hs, hne, hs1, h⟩ := ((hLi _ _).mp hj).exists_finite hG
      have hs1 : ∀ x ∈ s, x ∈ I := hPt ▸ hs1
      obtain ⟨A, hA, D, hD, hAD, h'⟩ := S.exists_pair hX hC hR hs hne hs1
      refine ⟨A, hA, D, hD, hAD, fun α i hαi ↦ ?_⟩
      have hl := (hLi _ _).mp hαi
      have hi : i ∈ I := hPt ▸ hl.point_mem
      exact ⟨fun hα ↦ (h' i hi).1 (let ⟨x, hx, hix⟩ := (h α i hl).1 hα; ⟨x, hx, hinn _ _ hix⟩),
        fun hα ↦ (h' i hi).2 fun x hx ↦ hok x (hs1 x hx) _ ((h α i hl).2 hα x hx)⟩
  rw [hG1, h1] at haf hcf hac h
  exact ⟨a, ha, c, hc, S.isFreeSequenceOn haf hcf hac h⟩

/-- **The forcing for a family of points.** In each extension by the poset of countable sets of
points with `z` in their closures there is a proper poset which keeps the Souslin tree and forces a
free sequence for `R`. -/
theorem TreeGround.exists_poset {M : CTM.{u}} {I R k z W : ZFSet.{u}}
    (S : TreeGround M.carrier I R k z W)
    (hz : ∀ j ∈ I, ∃ A ∈ realsIn M.carrier, ∃ a ∈ realsIn M.carrier, Far R A a ∧ In k j A ∧ a ∈ z)
    {G : Set ZFSet.{u}} (hG : IsGeneric (descend S.fam S.mem S.ultra) G) :
    ∃ P : ForcingPoset (M.extend _ hG).carrier, IsProperIn (M.extend _ hG).carrier P ∧
      ∀ K (hK : IsGeneric P K), IsBinarySouslinTreeIn ((M.extend _ hG).extend _ hK).carrier W ∧
        HasFreeSequenceOver M.carrier ((M.extend _ hG).extend _ hK).carrier R := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hQ := descend_isCountablyClosed S.fam S.mem S.ultra S.noFree
  have hW' := countablyClosed_preserves_souslin_tree M _ hQ hG S.tree_mem S.tree
  have h1 := countablyClosed_aleph1In_eq M _ hQ hG
  obtain ⟨D, hS, hPt, X, -, C, -, hX, hC, hR, hinn, hok⟩ :=
    S.exists_chainData hG hz (hsub S.tree_mem) hW'
  obtain ⟨E, rfl⟩ := D.exists_sys
  exact ⟨chainPoset E, chainPoset_isProperIn E, fun K hK ↦
    ⟨chainPoset_keeps_souslin (hsub S.tree_mem) hW' hS hK,
      S.fam.hasFreeSequenceOver hsub h1 hPt hX hC hR hinn hok hK⟩⟩

end TopologyByExample.FiniteChains
