/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeGeneric
public import TopologyByExample.Forcing.Laver.AgreementSlalomTree
public import TopologyByExample.Forcing.RandomBorel.HitNode
import TopologyByExample.Forcing.Laver.AgreementSlalomTruth
import TopologyByExample.Forcing.Proper.LaverPureFusion

/-!
# The Laver real and sparse hit relations

Let `H` be a sparse hit relation in the ground model, and let `r` be the Laver real. For each
slalom of ground-model width below `r` in the extension, all but countably many `x` are hit, at the
coordinate `r n` and the level `n`, by a member of the slalom only for finitely many `n`.

The arguments adapt those for families of functions written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHits

open TransitiveModel AgreementNode AgreementSlalom

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {H X S T B Z A C s : ZFSet.{u}}

/-- A tree below `T` witnessing simultaneous avoidance at all nodes
extending its stem outside one countable set of exceptions. -/
def AllGood (M : Set ZFSet.{u}) [TransitiveModel M] (H X T B Z S : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, ((laverPoset M).Le S T ∧ IsLaverStem S s) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M H B Z S t x

/-- Definability of the property obtained by fusion. -/
theorem definable_allGood (hH : H ∈ M) (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M)
    (hZ : Z ∈ M) : Definable1 M (AllGood M H X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (DefinablePred.ball trans 3
          ((Delta0Pred.subset trans nonempty 3 0).toDefinable.imp
            (definable_avoid hH hB hZ 4 0 1))))))))

/-- A generic filter containing the original tree also contains a
stronger tree with simultaneous avoidance outside an internally
countable exceptional set. -/
theorem generic_conditions {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (hTG : T ∈ G) (hH : H ∈ M) (hsp : IsSparse H X) (hX : X ∈ M)
    (hB : B ∈ M) (hZ : Z ∈ M) (h : BoundedDecisions M T B Z) (hFuse : PureFusion M) :
    ∃ S ∈ G, (laverPoset M).Le S T ∧ ∃ s, IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M H B Z S t x := by
  have hT := mem_laverP.mp (hG.subset hTG)
  obtain ⟨S, hS, ⟨s, _, ⟨_, hs⟩, C, hc, hcnt, he⟩, hst⟩ :=
    hG.meets_definable_denseBelow hTG (definable_allGood hH hX hT hB hZ)
      fun U hU hut ↦ by
        have hu := mem_laverP.mp hU
        obtain ⟨u, hsu⟩ := hu.2.2.2
        have hd : BoundedDecisions M U B Z := by
          intro n hn
          obtain ⟨b, hb, hw⟩ := h n hn
          exact ⟨b, hb, fun W hW ↦ hw W (hW.trans hut)⟩
        obtain ⟨V, hv, hvs, C, hc, hcx, hcnt, he⟩ :=
          all_nodes hH hsp hX hu hsu hB hZ hd (hFuse U hu u hsu)
        exact ⟨V, hv.mem_left, hv, u, (laverPoset_le_iff.mp hut).2.2 hsu.1,
          ⟨hv.trans hut, hvs⟩, C, (mem_powersetIn hX).mpr ⟨hc, hcx⟩, hcnt,
          he⟩
  obtain ⟨hc, hcx⟩ := (mem_powersetIn hX).mp hc
  exact ⟨S, hS, hst, s, hs, C, hc, hcx, hcnt,
    he⟩

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

/-- A tree in the filter witnessing the conclusion of fusion yields
eventual avoidance along the generic real for every nonexceptional
member of the family. -/
theorem generic_avoidance (hG : IsGeneric (laverPoset M.carrier) G)
    (hSG : S ∈ G) (hs : IsLaverStem S s) (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hH : H ∈ M.carrier) (hX : X ∈ M.carrier)
    (havoid : ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M.carrier H B Z S t x)
    (hcompat : Reads M G B Z A) :
    ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      ∀ i ∈ ZFSet.omega,
        Hits H n x (apply (val G (laverRealName M.carrier)) n) i → i ∉ apply A n := by
  intro x hx hxc
  have hS := mem_laverP.mp (hG.subset hSG)
  obtain ⟨V, hV, ⟨u, _, ⟨_, hu⟩, hp⟩, hvs⟩ := hG.meets_definable_denseBelow hSG
    (definable_pruned hH hB hZ hS (trans hX hx)) fun _ _ h ↦
      pruned_dense hS hs hH hB hZ (trans hX hx) (havoid x hx hxc) h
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
  exact hi

/-- A bounded decision relation below a tree in the filter gives a
single ground-model countable set outside which all members miss the
slalom eventually along the generic Laver real. -/
theorem generic_thin (hG : IsGeneric (laverPoset M.carrier) G)
    (hTG : T ∈ G) (hH : H ∈ M.carrier) (hsp : IsSparse H X) (hX : X ∈ M.carrier)
    (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (h : BoundedDecisions M.carrier T B Z) (hFuse : PureFusion M.carrier)
    (hcompat : Reads M G B Z A) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        ∀ i ∈ ZFSet.omega,
          Hits H n x (apply (val G (laverRealName M.carrier)) n) i → i ∉ apply A n := by
  obtain ⟨S, hS, -, s, hs, C, hc, hcx, hcnt, ha⟩ :=
    generic_conditions hG hTG hH hsp hX hB hZ h hFuse
  exact ⟨C, hc, hcx, hcnt, generic_avoidance M hG hS hs hB hZ hH hX ha hcompat⟩

/-- In one Laver extension, a slalom whose finite widths are bounded
by a ground-model function is eventually avoided by each reindexed
family member outside an internally countable ground-model set. -/
theorem avoid {X A w : ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G)
    (hH : H ∈ M.carrier) (hsp : IsSparse H X) (hX : X ∈ M.carrier)
    (hA : A ∈ (M.extend (laverPoset M.carrier) hG).carrier)
    (ha : IsFunction A) (hdom : dom A = ZFSet.omega) (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧
        HasInjectionIn (M.extend (laverPoset M.carrier) hG).carrier (apply A n) (apply w n)) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        ∀ i ∈ ZFSet.omega,
          Hits H n x (apply (val G (laverRealName M.carrier)) n) i → i ∉ apply A n := by
  obtain ⟨τ, hτ, hname, hval⟩ := hA
  obtain ⟨T, hTG, ht⟩ := eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw).1)
    (refinable_of_generic M hG hτ hname hval ha hdom hw hsl)
  exact generic_thin M hG hTG hH hsp hX (powersetIn_mem omega_mem)
    (decisions_mem hτ) (bounded_decisions hτ hw ht)
    (fun _ hU _ hu ↦ laver_pure_fusion hU hu) (reads M hG hτ hname hval ha)

end TopologyByExample.Forcing.LaverHits
