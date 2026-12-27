/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Fusion
public import TopologyByExample.Forcing.Sacks.Fusion
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Submodels.BoundedSeparation
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Sacks forcing preserves that positive trees meet a line

The fusion orders of Sacks forcing and the subtrees of all nodes comparable with a given node
satisfy the assumptions of the theorem on forcings with fusion. Hence Sacks forcing has the one-step
preservation property for lines.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PartitionForcing
open ProperIteration (prod_mem_submodel)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N n t d p q z : ZFSet.{u}}

/-- The set of all `(n, (q, p))` with `q ≤ₙ p` for Sacks trees. -/
@[expose] noncomputable def sacksOrd (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n, ∃ y, z = ZFSet.pair n y ∧ ∃ q, ∃ p, y = ZFSet.pair q p ∧
    SacksKeepOn ZFSet.omega (finSeqs ZFSet.omega) n q p)
    (ZFSet.prod ZFSet.omega (sacksPoset V).le)

theorem mem_sacksOrd : ZFSet.pair n (ZFSet.pair q p) ∈ sacksOrd V ↔
    n ∈ ZFSet.omega ∧ SacksLeAt V n q p := by
  rw [sacksOrd, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨n, _, rfl, q, p, rfl, h⟩⟩
  rintro ⟨n', y, h1, q', p', h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact h

private theorem mem_subtree {x : ZFSet.{u}} : x ∈ sacksSubtree q t ↔ x ∈ q ∧ (x ⊆ t ∨ t ⊆ x) :=
  ZFSet.mem_sep

/-- The set of all `(t, (d, q))` such that `d` is the subtree of the nodes of `q` which are
comparable with the node `t` of `q`. -/
@[expose] noncomputable def sacksPiece (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod (sacksPoset V).P (sacksPoset V).P,
    z = ZFSet.pair t y ∧ ∃ d ∈ (sacksPoset V).P, ∃ q ∈ (sacksPoset V).P, y = ZFSet.pair d q ∧
      t ∈ q ∧ (∀ x ∈ d, x ∈ q ∧ ((∀ a ∈ x, a ∈ t) ∨ ∀ a ∈ t, a ∈ x)) ∧
        ∀ x ∈ q, ((∀ a ∈ x, a ∈ t) ∨ ∀ a ∈ t, a ∈ x) → x ∈ d)
    (ZFSet.prod rndBinSeqs (ZFSet.prod (sacksPoset V).P (sacksPoset V).P))

private theorem mem_sacksPiece (h : ZFSet.pair t (ZFSet.pair d q) ∈ sacksPiece V) :
    d = sacksSubtree q t := by
  obtain ⟨-, t', -, y, -, h1, d', -, q', -, h2, -, h3, h4⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  ext x
  rw [mem_subtree]
  exact ⟨fun h ↦ ⟨(h3 x h).1, (h3 x h).2.imp (fun h _ ↦ h _) fun h _ ↦ h _⟩,
    fun ⟨h, h'⟩ ↦ h4 x h (h'.imp (fun h _ ha ↦ h ha) fun h _ ha ↦ h ha)⟩

private theorem subtree_mem_sacksPiece (hq : IsSacksTree V q) (ht : t ∈ q) :
    ZFSet.pair t (ZFSet.pair (sacksSubtree q t) q) ∈ sacksPiece V := by
  have hqP := mem_sacksP.mpr hq
  have hdP := mem_sacksP.mpr (hq.subtree ht)
  have h1 := ZFSet.pair_mem_prod.mpr ⟨hdP, hqP⟩
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq.2.1 ht, h1⟩, t, hq.2.1 ht, _, h1, rfl, _,
    hdP, q, hqP, rfl, ht, fun x hx ↦ ?_, fun x hx h ↦ ?_⟩
  · obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hx
    exact ⟨h2, h3.imp (fun h _ ha ↦ h ha) fun h _ ha ↦ h ha⟩
  · exact ZFSet.mem_sep.mpr ⟨hx, h.imp (fun h _ ↦ h _) fun h _ ↦ h _⟩

/-- **Sacks forcing** has fusion with finitely many pieces. -/
theorem fusing_sacks :
    Fusing V (sacksPoset V) (sacksOrd V) (sacksPiece V) rndBinSeqs where
  mem := by
    refine sep_mem_of_definable ?_ (prod_mem omega_mem (sacksPoset V).le_mem)
    exact (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.sacksKeepOn 5 6 3 1 0))).toDefinable1 [ZFSet.omega, finSeqs ZFSet.omega]
        (fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          exacts [omega_mem, finSeqs_mem_of_mem omega_mem])
  le _ _ _ h := (mem_sacksOrd.mp h).2.le
  refl n p hp := mem_sacksOrd.mpr ⟨zfNat_mem_omega n, .refl (mem_sacksP.mp hp)⟩
  trans _ _ _ _ h h' :=
    mem_sacksOrd.mpr ⟨(mem_sacksOrd.mp h).1, (mem_sacksOrd.mp h).2.trans (mem_sacksOrd.mp h').2⟩
  fuse f hf hff h := by
    obtain ⟨T, hT, h'⟩ := sacks_fusion hf hff fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact (mem_sacksOrd.mp (h n)).2
    exact ⟨T, hT, fun n ↦ mem_sacksOrd.mpr ⟨zfNat_mem_omega n, h' _ (zfNat_mem_omega n)⟩⟩
  func _ _ _ _ h h' := (mem_sacksPiece h).trans (mem_sacksPiece h').symm
  fin D hD hDP hopen p hp hden n := by
    have hT := mem_sacksP.mp hp
    let b := sacksBranch p (n - 1)
    have hb (w) : b w ∈ p := sacksBranch_mem hT (n - 1) w
    have hex (w : Fin (n - 1) → Bool) :
        ∃ d ∈ D, (sacksPoset V).Le d (sacksSubtree p (b w)) := hden _ (sacksSubtree_le hT (hb w))
    choose W hWD hW using hex
    obtain ⟨hle, hpre⟩ := sacks_keep_pieces hT n W hW
    have hq : IsSacksTree V (sacksUnion (n - 1) W) := (sacksPoset_le_iff.mp hle.le).1
    have hWt (w) : IsSacksTree V (W w) := (sacksPoset_le_iff.mp (hW w)).1
    have hWs (w) : W w ⊆ sacksSubtree p (b w) := (sacksPoset_le_iff.mp (hW w)).2.2
    -- The branches belong to the chosen trees, and the pieces are these trees.
    have hbW (w) : b w ∈ W w := by
      have h1 := sacksMinSplit_mem_of_le (hWt w) (hT.subtree (hb w)) (hWs w) (hWt w).2.2.1
      rw [sacksMinSplit_subtree hT (hb w)] at h1
      exact (hWt w).prefix_mem h1 (hT.subset_finSeqs (hb w)) (sacksMinSplit_spec hT (hb w)).2.1
    have hpiece (w) : sacksSubtree (sacksUnion (n - 1) W) (b w) = W w := by
      ext x
      rw [mem_subtree, mem_sacksUnion_iff]
      refine ⟨fun ⟨⟨w', hx⟩, h⟩ ↦ ?_, fun hx ↦ ⟨⟨w, hx⟩, (ZFSet.mem_sep.mp (hWs w hx)).2⟩⟩
      have hxF := (hWt w').subset_finSeqs hx
      rcases h with h | h
      · exact (hWt w).prefix_mem (hbW w) hxF h
      · suffices w = w' from this ▸ hx
        by_contra hne
        rcases (ZFSet.mem_sep.mp (hWs w' hx)).2 with h' | h'
        · exact sacksBranch_incomparable hT hne fun _ ha ↦ h' (h ha)
        · rcases finSeqs_prefix_linear (hT.subset_finSeqs (hb w)) (hT.subset_finSeqs (hb w')) hxF
            h h' with h'' | h''
          · exact sacksBranch_incomparable hT hne h''
          · exact sacksBranch_incomparable hT (Ne.symm hne) h''
    refine ⟨_, mem_sacksOrd.mpr ⟨zfNat_mem_omega n, hle⟩, Set.range W, Set.finite_range W, ?_, ?_⟩
    · rintro _ ⟨w, rfl⟩
      have h1 := subtree_mem_sacksPiece hq (mem_sacksUnion_iff.mpr ⟨w, hbW w⟩)
      rw [hpiece] at h1
      exact ⟨hWD w, _, hT.2.1 (hb w), h1⟩
    · intro r hr
      obtain ⟨w, r', h1, h2⟩ := hpre r hr
      exact ⟨_, ⟨w, rfl⟩, r', h1, h2⟩

variable {M : CTM.{u}} {C Ω B X : ZFSet.{u}}

/-- **Sacks forcing** has the one-step preservation property for lines, for each parameter `X` such
that suitable submodels containing `X` contain the set of finite binary sequences. -/
theorem preservesLines_sacksPoset
    (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N → rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier (sacksPoset M.carrier) C Ω B X := by
  refine preservesLines_of_fusing fusing_sacks fun θ N A hP hl hXN ↦ ?_
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  have hI := hX θ N A hXN
  have hFS : finSeqs ZFSet.omega.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hω hω
  have hPP := prod_mem_submodel hm hP hP
  refine ⟨?_, sep_mem_model hm (prod_mem_submodel hm hI hPP) (by bdef hne), hI, fun t ht ↦
    elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hI
      isCountableIn_rndBinSeqs ht⟩
  exact elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem
    (prod_mem_submodel hm hω hl) (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.sacksKeepOn 5 6 3 1 0))) [ZFSet.omega, finSeqs ZFSet.omega] (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        exacts [hω, hFS]) fun _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.PartitionTight
