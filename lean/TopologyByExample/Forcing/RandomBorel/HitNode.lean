/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeCountable
public import TopologyByExample.Forcing.RandomBorel.HitAvoid
import TopologyByExample.Forcing.Laver.AgreementNodeJoin

/-!
# Thinning a Laver tree against a sparse hit relation

Suppose that at each successor of a node a pure extension decides a list of bounded size. For a
sparse hit relation we thin the successors and join the deciding conditions, such that all but
countably many `x` avoid the lists at the large successors which remain. By fusion we get one tree
with this property at all nodes, with one countable set of exceptions.

The arguments adapt those for families of functions written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHits

open TransitiveModel AgreementNode

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {H X S T U V B Z A C s t x : ZFSet.{u}}

/-- At one splitting node keep a cofinal set of successors, with a
deciding condition above each retained successor and countably many
exceptional members of `X`. The relation `D` codes triples of the form
`(V,(k,a))` consisting of the condition, successor index and list. -/
theorem thin_node {n b D : ZFSet.{u}} (hH : H ∈ M) (hs : IsSparse H X) (hX : X ∈ M)
    (hn : n ∈ ZFSet.omega)
    (hT : IsLaverTree M T) (ht : IsLaverStem T t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hD : D ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ T →
      ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧ ZFSet.pair V (ZFSet.pair k a) ∈ D) :
    ∃ U, (laverPoset M).Le U T ∧ IsLaverStem U t ∧
      ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ U →
          ∃ V ∈ laverP M, laverSubtree U (snoc t k) ⊆ V ∧ ∃ a ∈ B,
            ZFSet.pair V (ZFSet.pair k a) ∈ D ∧
              ∀ i ∈ ZFSet.omega, Hits H n x k i → i ∉ a := by
  let S := ZFSet.sep (fun k ↦ snoc t k ∈ T) ZFSet.omega
  have hd : Definable1 M (fun k ↦ snoc t k ∈ T) := by
    refine (Delta0Pred.bex_const trans hT.1 (delta0_snoc (trans hT.1 ht.1) 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ ⟨fun ⟨_, hm, he⟩ ↦ (congrArg (· ∈ T) he).mp hm,
        fun h ↦ ⟨_, h, rfl⟩⟩
  have hS : S ∈ M := sep_mem_of_definable hd omega_mem
  have hi : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨k, hk, hNk, hm⟩ := ht.2.2 _ ht.1 (fun _ h ↦ h) _ hN
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hm⟩, hNk⟩
  have hsT (k) (hk : k ∈ S) : snoc t k ∈ T := (ZFSet.mem_sep.mp hk).2
  obtain ⟨A, hA, ha, hw⟩ := labels hT ht.1 (trans omega_mem hb) hB hD hS hsT
    fun _ hk ↦ h _ (hi.1 hk) (hsT _ hk)
  obtain ⟨R, hR, hrs, hri, C, hC, hc, hcb, he⟩ :=
    thin hH hs hX hn hS hi hA (isFunction_of_isFunc ha) (dom_eq_of_isFunc ha).ge hb
      fun _ hk ↦ (hw _ hk).1
  obtain ⟨I, hI, F, hF, hf, hg⟩ := conditions hT ht.1 hD hsT hA ha
    (fun _ hk ↦ (hw _ hk).2) hR hrs
  have hchild (u) (hu : u ∈ I) : ∃ k ∈ ZFSet.omega, u = snoc t k := by
    obtain ⟨k, hk, hu⟩ := (hI u).mp hu
    exact ⟨k, hri.1 hk, hu⟩
  obtain ⟨hle, hstem, -⟩ := laver_join_succ hT ht.1 hchild (fun N hN ↦ by
    obtain ⟨k, hk, hNk⟩ := hri.2 N hN
    exact ⟨k, hri.1 hk, hNk, (hI _).mpr ⟨k, hk, rfl⟩⟩)
    hF hf (fun _ hu ↦ (hg _ hu).1)
  refine ⟨_, hle, hstem, C, hC, hc, hcb, fun x hx hn ↦ ?_⟩
  obtain ⟨N, hN, hn⟩ := he x hx hn
  refine ⟨N, hN, fun k hk hNk hu ↦ ?_⟩
  obtain ⟨hki, hkf⟩ := subtree_join (hT.2.1 ht.1) hchild hf (fun _ h ↦ (hg _ h).1) hu
  obtain ⟨i, hi, hi', hid⟩ := (hg _ hki).2
  obtain rfl := snoc_inj (hT.2.1 ht.1) hk (hri.1 hi) hi'
  exact ⟨_, apply_mem_codomain hf hki, hkf, _, apply_mem_codomain ha (hrs hi), hid,
    hn _ hi hNk⟩

/-- A condition below `T` witnessing avoidance at its stem with an
internally countable exceptional subset of `X`. -/
def Good (M : Set ZFSet.{u}) [TransitiveModel M] (H X T B Z V : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, ((laverPoset M).Le V T ∧ IsLaverStem V t) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → Avoid M H B Z V t x

/-- The pure-extension property is definable in the model. -/
theorem definable_good (hH : H ∈ M) (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M) (hZ : Z ∈ M) :
    Definable1 M (Good M H X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (definable_avoid hH hB hZ 3 2 0))))))

/-- At any stem, decisions of bounded width on the children give a
pure extension witnessing the property used for fusion. -/
theorem exists_good {b : ZFSet.{u}} (hH : H ∈ M) (hsp : IsSparse H X) (hX : X ∈ M)
    (hU : (laverPoset M).Le U T) (ht : IsLaverStem U t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z) :
    ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ Good M H X T B Z V := by
  obtain ⟨hu, -, hut⟩ := laverPoset_le_iff.mp hU
  let D := ZFSet.sep (fun p ↦ ZFSet.pair (dom t) p ∈ Z) (ran Z)
  have hd : Definable1 M (fun p ↦ ZFSet.pair (dom t) p ∈ Z) :=
    ((Delta0Pred.pair_mem_const trans nonempty hZ 0 1).spec
      (dom_mem (trans hu.1 ht.1))).toDefinable
  have hD : D ∈ M := sep_mem_of_definable hd (ran_mem hZ)
  obtain ⟨V, hV, hv, C, hC, hc, hcnt, hmiss⟩ :=
    thin_node hH hsp hX (finSeqs_dom_mem_omega (hu.2.1 ht.1)) hu ht hb hB hD fun k hk hu ↦ by
      obtain ⟨W, hW, hs, a, ha, hba, he⟩ := h k hk hu
      exact ⟨W, hW, hs, a, ha, hba, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, he⟩, he⟩⟩
  refine ⟨V, hV, hv, t, hut ht.1, ⟨hV.trans hU, hv⟩, C, (mem_powersetIn hX).mpr
    ⟨hC, hc⟩, hcnt, fun x hx hcx ↦ ?_⟩
  obtain ⟨N, hN, hn⟩ := hmiss x hx hcx
  refine ⟨N, hN, fun k hk hnk u hu he ↦ ?_⟩
  subst he
  obtain ⟨W, hW, hs, a, ha, he, hi⟩ := hn k hk hnk hu
  exact ⟨W, hW, hs, a, ha, (ZFSet.mem_sep.mp he).2, hi⟩

/-- Avoidance above a node passes to any tree whose subtree at that
node lies in the witnessing condition. -/
theorem Avoid.mono (h : Avoid M H B Z V t x) (hS : IsLaverTree M S)
    (ht : t ∈ S) (hs : laverSubtree S t ⊆ V) : Avoid M H B Z S t x := by
  obtain ⟨N, hN, hn⟩ := h
  refine ⟨N, hN, fun k hk hnk u hu he ↦ ?_⟩
  have htu : t ⊆ u := he.symm ▸ subset_snoc t k
  have huv := hs (ZFSet.mem_sep.mpr ⟨hu, .inr htu⟩)
  obtain ⟨W, hw, hsub, a, ha, hd⟩ := hn k hk hnk u huv he
  refine ⟨W, hw, fun v hv ↦ hsub (ZFSet.mem_sep.mpr ⟨?_, (ZFSet.mem_sep.mp hv).2⟩),
    a, ha, hd⟩
  obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
  refine hs (ZFSet.mem_sep.mpr ⟨hv, ?_⟩)
  rcases hc with h | h
  · exact finSeqs_prefix_linear (hS.2.1 hv) (hS.2.1 ht) (hS.2.1 hu) h htu
  exact .inr fun _ hmem ↦ h (htu hmem)

/-- Collect the exceptions at all nodes extending the stem. Only
local witnesses containing the corresponding subtrees are needed. -/
theorem collect (hH : H ∈ M) (hX : X ∈ M) (hS : IsLaverTree M S) (hs : s ∈ M)
    (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧
      Good M H X T B Z V ∧ laverSubtree S t ⊆ V) :
    ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M H B Z S t x := by
  let I := ZFSet.sep (fun t ↦ s ⊆ t) S
  have hd : Definable1 M (fun t ↦ s ⊆ t) :=
    ((Delta0Pred.subset trans nonempty 0 1).spec hs).toDefinable
  have hI : I ∈ M := sep_mem_of_definable hd hS.1
  have hi : IsCountableIn M I :=
    isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ ht ↦ hS.2.1 (ZFSet.mem_sep.mp ht).1) isCountableIn_finSeqs_omega
  have hq : Definable2 M (Avoid M H B Z S) := (definable_avoid hH hB hZ 0 1 2).spec hS.1
  obtain ⟨C, hC, hc, hcnt, he⟩ := uniform_exceptions hX hI hi hq fun t ht ↦ by
    obtain ⟨ht, hst⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨V, hV, hv, ⟨u, -, ⟨-, hu⟩, C, hC, hc, he⟩, hv'⟩ := h _ ht hst
    obtain rfl := hu.unique (laverPoset_le_iff.mp hV).1.2.1 hv
    obtain ⟨hC, hc'⟩ := (mem_powersetIn hX).mp hC
    exact ⟨C, hC, hc', hc, fun x hx hn ↦ (he x hx hn).mono hS ht hv'⟩
  exact ⟨C, hC, hc, hcnt,
    fun x hx hn t ht hst ↦ he x hx hn t (ZFSet.mem_sep.mpr ⟨ht, hst⟩)⟩

/-- Given fusion at `T`, thin the tree while retaining the stem so that,
outside one countable set, each member of `X` misses the lists decided
on all sufficiently large successors at every splitting node. -/
theorem all_nodes (hH : H ∈ M) (hsp : IsSparse H X) (hX : X ∈ M)
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ U, (laverPoset M).Le U T →
      ∀ t, IsLaverStem U t → dom t = n → ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
          ∃ a ∈ B, HasInjectionIn M a b ∧
            ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z)
    (hFuse : ∀ P : ZFSet.{u} → Prop, Definable1 M P →
      (∀ U, (laverPoset M).Le U T → ∀ t, IsLaverStem U t →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V) →
      ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
        ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧ P V ∧
          laverSubtree S t ⊆ V) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M H B Z S t x := by
  obtain ⟨S, hS, hss, he⟩ := hFuse _ (definable_good hH hX hT hB hZ) fun U hU t ht ↦ by
    obtain ⟨b, hb, hw⟩ := h _ (finSeqs_dom_mem_omega ((laverPoset_le_iff.mp hU).1.2.1 ht.1))
    exact exists_good hH hsp hX hU ht hb hB hZ (hw U hU t ht rfl)
  obtain ⟨C, hC, hc, hcnt, ha⟩ :=
    collect hH hX (laverPoset_le_iff.mp hS).1 (trans hT.1 hs.1) hB hZ he
  exact ⟨S, hS, hss, C, hC, hc, hcnt, ha⟩

end TopologyByExample.Forcing.LaverHits
