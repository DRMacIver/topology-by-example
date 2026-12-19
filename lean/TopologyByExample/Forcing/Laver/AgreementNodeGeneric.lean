/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeBranch
public import TopologyByExample.Forcing.Laver.AgreementNodePrune
public import TopologyByExample.Forcing.Laver.AgreementNodeDensity

/-!
# Avoidance along the generic Laver real

Use one generic tree for all members outside the common exception
set. For each such member separately, meet the dense set of prunings
which avoid its graph. The stem length of that pruning bounds all
possible hits on the generic branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

variable {X S T B Z A C s : ZFSet.{u}}

/-- Whenever a condition in the filter decides a list at the actual
successor index of the generic branch, the slalom takes that value. -/
@[expose] def Reads (G : Set ZFSet.{u}) (B Z A : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, apply (val G (laverRealName M.carrier)) n = k →
    ∀ V ∈ G, ∀ a ∈ B, ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z → apply A n = a

/-- A tree in the filter witnessing the conclusion of fusion yields
eventual avoidance along the generic real for every nonexceptional
member of the family. -/
theorem generic_avoidance (hG : IsGeneric (laverPoset M.carrier) G)
    (hSG : S ∈ G) (hs : IsLaverStem S s) (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hsub : X ⊆ omegaFunsIn M.carrier)
    (havoid : ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
        ∃ V ∈ laverP M.carrier, laverSubtree S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a)
    (hcompat : Reads M G B Z A) :
    ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  intro x hx hxc
  have hS := mem_laverP.mp (hG.subset hSG)
  obtain ⟨hxm, hxf⟩ := mem_omegaFunsIn.mp (hsub hx)
  have ha (t) (ht : t ∈ S) (hst : s ⊆ t) : Avoid M.carrier B Z S t x :=
    (avoid_iff (hsub hx)).mpr (havoid x hx hxc t ht hst)
  obtain ⟨V, hV, ⟨u, _, ⟨_, hu⟩, hp⟩, hvs⟩ := hG.meets_definable_denseBelow hSG
    (definable_pruned hB hZ hS hxm) fun _ _ h ↦ pruned_dense hS hs hB hZ hxm ha h
  have ht := (laverPoset_le_iff.mp hvs).1
  have hv := (laverPoset_le_iff.mp hvs).2.2
  refine ⟨dom u, finSeqs_dom_mem_omega (ht.2.1 hu.1), fun n hn hun ↦ ?_⟩
  obtain ⟨t, htv, hut, rfl, k, hk, hkf, hkv, W, hw, hwv⟩ :=
    generic_successor M hG hV hu hn hun
  obtain ⟨U, hU, hsu, a, ha, hd, hi⟩ := hp _ hkv
    (fun _ h ↦ subset_snoc t k (hut h)) t (hv htv) hut k hk rfl
  have hwu : W ⊆ U := by
    intro v hvw
    obtain ⟨hvv, hc⟩ := ZFSet.mem_sep.mp (hwv hvw)
    exact hsu (ZFSet.mem_sep.mpr ⟨hv hvv, hc⟩)
  have hug := hG.upward hw hU
    (laverPoset_le_iff.mpr ⟨mem_laverP.mp (hG.subset hw), mem_laverP.mp hU, hwu⟩)
  rw [hcompat _ hn k hk hkf U hug a ha hd, hkf]
  exact hi _ (apply_mem_codomain hxf hk) (pair_apply_mem (isFunction_of_isFunc hxf)
    ((dom_eq_of_isFunc hxf).symm ▸ hk))

/-- A bounded decision relation below a tree in the filter gives a
single ground-model countable set outside which all members miss the
slalom eventually along the generic Laver real. -/
theorem generic_thin (hG : IsGeneric (laverPoset M.carrier) G)
    (hTG : T ∈ G) (hX : X ∈ M.carrier) (hsub : X ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (h : BoundedDecisions M.carrier T B Z) (hFuse : PureFusion M.carrier)
    (hcompat : Reads M G B Z A) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  obtain ⟨S, hS, -, s, hs, C, hc, hcx, hcnt, ha⟩ :=
    generic_conditions hG hTG hX hsub hbd hsep hB hZ h hFuse
  exact ⟨C, hc, hcx, hcnt, generic_avoidance M hG hS hs hB hZ hsub ha hcompat⟩

end TopologyByExample.Forcing.AgreementNode
