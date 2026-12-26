/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.StageOperation
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Wip.EightModels.Iteration.Mixing

/-!
# Sets closed under pairs and countable subsets

Every set of a transitive model is contained in a set which contains the pairs of its elements and
its countable subsets. Under the continuum hypothesis this set can be chosen of size at most `ℵ₁`
if the given set has size at most `ℵ₁`. The theorem `exists_isHull_card` treats larger cardinals.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B : ZFSet.{u}}

/-- The set `B` contains the pairs of its elements and its countable subsets in `M`. -/
structure IsHull (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop where
  mem : B ∈ M
  pair : ∀ a ∈ B, ∀ b ∈ B, ZFSet.pair a b ∈ B
  countable : ∀ s ∈ M, s ⊆ B → IsCountableIn M s → s ∈ B

/-- One step of the closure. -/
private noncomputable def close (M : Set ZFSet.{u}) [TransitiveModel M] (A U : ZFSet.{u}) :
    ZFSet.{u} :=
  (A ∪ U) ∪ (ZFSet.prod U U ∪ cntSubsetsIn M U)

private theorem close_mem (hA : A ∈ M) {U : ZFSet.{u}} (hU : U ∈ M) : close M A U ∈ M :=
  union_mem (union_mem hA hU) (union_mem (prod_mem hU hU) (cntSubsetsIn_mem hU))

private theorem definable_close (hA : A ∈ M) :
    Definable3 M fun _ r y ↦ y = close M A (ZFSet.sUnion (ran r)) := by
  have hc : Definable2 M fun y U ↦ y = cntSubsetsIn M U := by
    have h : Definable2 M fun y U ↦ (∀ s ∈ y, s ⊆ U ∧ IsCountableIn M s) ∧
        ∀ s ∈ M, s ⊆ U → IsCountableIn M s → s ∈ y := by zfdef [definable1_isCountableIn]
    refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun s ↦ ?_, fun h ↦ ?_⟩
    · rw [mem_cntSubsetsIn (hρ 1)]
      exact ⟨fun hs ↦ ⟨trans (hρ 0) hs, h.1 s hs⟩, fun hs ↦ h.2 s hs.1 hs.2.1 hs.2.2⟩
    · rw [h]
      exact ⟨fun s hs ↦ ((mem_cntSubsetsIn (hρ 1)).mp hs).2,
        fun s hs h1 h2 ↦ (mem_cntSubsetsIn (hρ 1)).mpr ⟨hs, h1, h2⟩⟩
  have hu : Definable2 M fun y r ↦ y = ZFSet.sUnion (ran r) := by
    have h : Definable2 M fun y r ↦ (∀ z ∈ y, ∃ i ∈ M, ∃ x ∈ M, ZFSet.pair i x ∈ r ∧ z ∈ x) ∧
        ∀ i ∈ M, ∀ x ∈ M, ZFSet.pair i x ∈ r → x ⊆ y := by zfdef
    refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩,
      fun h ↦ ?_⟩
    · obtain ⟨i, -, x, -, h, hz⟩ := h₁ z hz
      exact ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨i, h⟩, hz⟩
    · obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      have h := of_pair_mem (trans (hρ 1) hi)
      exact h₂ i h.1 x h.2 hi hz
    · rw [h]
      refine ⟨fun z hz ↦ ?_, fun i _ x _ hi z hz ↦
        ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨i, hi⟩, hz⟩⟩
      obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      have h := of_pair_mem (trans (hρ 1) hi)
      exact ⟨i, h.1, x, h.2, hi, hz⟩
  have hU : DefTerm M fun ρ ↦ ZFSet.sUnion (ran (ρ 1)) :=
    .app1 (F := fun r ↦ ZFSet.sUnion (ran r)) hu (fun _ h ↦ sUnion_mem (ran_mem h)) (.var 1)
  have hC : DefTerm M fun ρ ↦ cntSubsetsIn M (ZFSet.sUnion (ran (ρ 1))) :=
    .app1 (F := cntSubsetsIn M) hc (fun _ h ↦ cntSubsetsIn_mem h) hU
  have h : DefTerm M fun ρ ↦ close M A (ZFSet.sUnion (ran (ρ 1))) := by
    unfold close
    exact EightModels.DefTerm.union (EightModels.DefTerm.union (.const hA) hU)
      (EightModels.DefTerm.union (EightModels.DefTerm.prod hU hU) hC)
  exact .eq' (.var 2) h

/-- The union of two sets of size at most the infinite cardinal `μ` has size at most `μ`. -/
theorem hasInjectionIn_union_card {X Y μ : ZFSet.{u}} (hμM : μ ∈ M) (hμ : IsCardinalIn M μ)
    (hωμ : ZFSet.omega ⊆ μ) (hX : X ∈ M) (hY : Y ∈ M) (h : HasInjectionIn M X μ)
    (h' : HasInjectionIn M Y μ) : HasInjectionIn M (X ∪ Y) μ := by
  have h01 : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦
    ZFSet.notMem_empty ∅ (h.symm.subst (motive := fun x ↦ ∅ ∈ x)
      (ZFSet.mem_singleton.mpr rfl))
  have h0M : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := singleton_mem h0M
  let F : ZFSet.{u} := {ZFSet.pair ∅ X} ∪ {ZFSet.pair {∅} Y}
  have hF : F ∈ M := union_mem (singleton_mem (pair_mem h0M hX)) (singleton_mem (pair_mem h1M hY))
  have hm {i y : ZFSet.{u}} : ZFSet.pair i y ∈ F ↔ (i = ∅ ∧ y = X) ∨ (i = {∅} ∧ y = Y) := by
    rw [ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_singleton, ZFSet.pair_inj,
      ZFSet.pair_inj]
  have hFf : IsFunction F := ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim
    (fun h ↦ ⟨_, _, ZFSet.mem_singleton.mp h⟩) fun h ↦ ⟨_, _, ZFSet.mem_singleton.mp h⟩,
    fun a b c hb hc ↦ by
      rcases hm.mp hb with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;> rcases hm.mp hc with ⟨h2, rfl⟩ | ⟨h2, rfl⟩
      exacts [rfl, (h01 (h1.symm.trans h2)).elim, (h01 (h2.symm.trans h1)).elim, rfl]⟩
  have hdM := dom_mem hF
  have hd : dom F ⊆ μ := fun i hi ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    rcases hm.mp hy with ⟨rfl, -⟩ | ⟨rfl, -⟩
    · exact hωμ (zfNat_mem_omega 0)
    · exact hωμ (zfNat_mem_omega 1)
  refine hasInjectionIn_trans (union_mem hX hY) (sUnion_mem (ran_mem hF)) hμM
    (hasInjectionIn_of_subset (union_mem hX hY) fun z hz ↦ ?_)
    (hasInjectionIn_sUnion_of_indexed_card hμM hμ hωμ hdM (hasInjectionIn_of_subset hdM hd) hF
      hFf rfl fun i hi ↦ ?_)
  · exact (ZFSet.mem_union.mp hz).elim
      (fun h ↦ ZFSet.mem_sUnion.mpr ⟨X, mem_ran.mpr ⟨_, hm.mpr (.inl ⟨rfl, rfl⟩)⟩, h⟩)
      fun h ↦ ZFSet.mem_sUnion.mpr ⟨Y, mem_ran.mpr ⟨_, hm.mpr (.inr ⟨rfl, rfl⟩)⟩, h⟩
  · rcases hm.mp (pair_apply_mem hFf hi) with ⟨-, h1⟩ | ⟨-, h1⟩ <;> rw [h1] <;> assumption

/-- **Closed hulls.** Every set `A` is contained in a set which is closed under pairs and countable
subsets. Its size is at most `μ ≥ ℵ₁` if this holds for `A` and if sets of size at most `μ` have at
most `μ` countable subsets. -/
theorem exists_isHull_card (hA : A ∈ M) : ∃ B, IsHull M B ∧ A ⊆ B ∧
    ∀ μ ∈ M, IsCardinalIn M μ → aleph1In M ⊆ μ →
      (∀ U ∈ M, HasInjectionIn M U μ → HasInjectionIn M (cntSubsetsIn M U) μ) →
        HasInjectionIn M A μ → HasInjectionIn M B μ := by
  let G (_ r : ZFSet.{u}) : ZFSet.{u} := close M A (ZFSet.sUnion (ran r))
  have hG : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M := fun _ _ r hr ↦ close_mem hA (sUnion_mem (ran_mem hr))
  have hGd : Definable3 M fun x r y ↦ y = G x r := definable_close hA
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  let W := wfRec G
  let U (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ran (wfRecGraph G α))
  have hU {α : ZFSet.{u}} (hα : α ∈ M) : U α ∈ M := sUnion_mem (ran_mem (graph_mem hG hGd hα))
  have hmem {α z : ZFSet.{u}} : z ∈ U α ↔ ∃ β ∈ α, z ∈ W β := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨x, hx, hz⟩
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      obtain ⟨y, hy, he⟩ := mem_wfRecGraph.mp hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨i, hy, hz⟩
    · rintro ⟨j, hj, hz⟩
      exact ⟨_, mem_ran.mpr ⟨j, mem_wfRecGraph.mpr ⟨j, hj, rfl⟩⟩, hz⟩
  have hW (α : ZFSet.{u}) : W α = close M A (U α) := wfRec_eq G α
  -- a countable part of the union is contained in one stage
  have hbound {s : ZFSet.{u}} (hs : s ∈ M) (hsB : s ⊆ U (aleph1In M)) (hc : IsCountableIn M s) :
      ∃ α ∈ aleph1In M, s ⊆ U α := by
    have hR : Definable2 M fun z α ↦ ∃ w ∈ M, w = W α ∧ z ∈ w := by
      have := wfRec_definable hG hGd
      have hW : Definable2 M fun w α ↦ w = W α :=
        this.reindex fun | 0 => 1 | 1 => 0 | n + 2 => n + 2
      zfdef [hW]
    obtain ⟨α, hα, h⟩ := exists_countable_bound hs hc hR fun z hz ↦ by
      obtain ⟨β, hβ, h⟩ := hmem.mp (hsB hz)
      exact ⟨β, hβ, _, wfRec_mem hG hGd (trans h1 hβ), rfl, h⟩
    refine ⟨α, hα, fun z hz ↦ ?_⟩
    obtain ⟨β, hβ, w, -, rfl, hw⟩ := h z hz
    exact hmem.mpr ⟨β, hβ, hw⟩
  have hin {α z : ZFSet.{u}} (hα : α ∈ aleph1In M) (h : z ∈ close M A (U α)) :
      z ∈ U (aleph1In M) := hmem.mpr ⟨α, hα, by rwa [hW]⟩
  refine ⟨U (aleph1In M), ⟨hU h1, fun a ha b hb ↦ ?_, fun s hs hsB hc ↦ ?_⟩, fun a ha ↦ ?_,
    fun μ hμM hμ h1μ hcnt hAs ↦ ?_⟩
  · have haM := trans (hU h1) ha
    have hbM := trans (hU h1) hb
    obtain ⟨α, hα, h⟩ := hbound (s := {a} ∪ {b}) (union_mem (singleton_mem haM) (singleton_mem hbM))
      (fun z hz ↦ by
        rcases ZFSet.mem_union.mp hz with hz | hz <;> rw [ZFSet.mem_singleton.mp hz] <;>
          assumption)
      (isCountableIn_union (singleton_mem haM) (singleton_mem hbM) (isCountableIn_singleton haM)
        (isCountableIn_singleton hbM))
    exact hin hα (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
      ⟨h (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))),
        h (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))⟩)))))
  · obtain ⟨α, hα, h⟩ := hbound hs hsB hc
    exact hin hα (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr
      ((mem_cntSubsetsIn (hU (trans h1 hα))).mpr ⟨hs, h, hc⟩)))))
  · exact hin (omega_subset_aleph1In (zfNat_mem_omega 0))
      (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl ha))))
  · have hωμ := omega_subset_aleph1In.trans h1μ
    have hun {X Y : ZFSet.{u}} (hX : X ∈ M) (hY : Y ∈ M) (h : HasInjectionIn M X μ)
        (h' : HasInjectionIn M Y μ) : HasInjectionIn M (X ∪ Y) μ :=
      hasInjectionIn_union_card hμM hμ hωμ hX hY h h'
    have hsU {α : ZFSet.{u}} (hα : α ∈ M) (hαs : HasInjectionIn M α μ)
        (h : ∀ β ∈ α, HasInjectionIn M (W β) μ) : HasInjectionIn M (U α) μ := by
      have hg := graph_mem hG hGd hα
      have hgm {β y : ZFSet.{u}} : ZFSet.pair β y ∈ wfRecGraph G α ↔ β ∈ α ∧ y = W β := by
        rw [mem_wfRecGraph]
        constructor
        · rintro ⟨γ, hγ, he⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨hγ, rfl⟩
        · rintro ⟨hβ, rfl⟩
          exact ⟨β, hβ, rfl⟩
      have hgf : IsFunction (wfRecGraph G α) := ⟨fun z hz ↦ by
          obtain ⟨β, -, rfl⟩ := mem_wfRecGraph.mp hz
          exact ⟨_, _, rfl⟩, fun a b c hb hc ↦ (hgm.mp hb).2.trans (hgm.mp hc).2.symm⟩
      have hgd : dom (wfRecGraph G α) = α := by
        ext β
        rw [mem_dom]
        exact ⟨fun ⟨y, hy⟩ ↦ (hgm.mp hy).1, fun hβ ↦ ⟨_, hgm.mpr ⟨hβ, rfl⟩⟩⟩
      refine hasInjectionIn_sUnion_of_indexed_card hμM hμ hωμ hα hαs hg hgf hgd fun β hβ ↦ ?_
      rw [(hgm.mp (pair_apply_mem hgf (hgd.symm ▸ hβ))).2]
      exact h β hβ
    have hsW : ∀ α, α ∈ aleph1In M → HasInjectionIn M (W α) μ := by
      intro α
      induction α using ZFSet.inductionOn with
      | h α ih =>
        intro hα
        have hαM := trans h1 hα
        have hUs := hsU hαM (hasInjectionIn_of_subset hαM ((ho.isTransitive _ hα).trans h1μ))
          fun β hβ ↦ ih β hβ (ho.isTransitive _ hα hβ)
        have hUM := hU hαM
        rw [hW]
        exact hun (union_mem hA hUM)
          (union_mem (prod_mem hUM hUM) (cntSubsetsIn_mem hUM)) (hun hA hUM hAs hUs)
          (hun (prod_mem hUM hUM) (cntSubsetsIn_mem hUM)
            (hasInjectionIn_prod_of_bounds hμM hμ hωμ hUM hUM hUs hUs) (hcnt _ hUM hUs))
    exact hsU h1 (hasInjectionIn_of_subset h1 h1μ) hsW

/-- **Closed hulls under CH.** Under CH the closed hull does not increase sizes `≤ ℵ₁`. -/
theorem exists_isHull (hA : A ∈ M) : ∃ B, IsHull M B ∧ A ⊆ B ∧
    (CHIn M → HasInjectionIn M A (aleph1In M) → HasInjectionIn M B (aleph1In M)) :=
  let ⟨B, h, hAB, hs⟩ := exists_isHull_card hA
  ⟨B, h, hAB, fun hCH ↦ hs _ aleph1In_mem isCardinalIn_aleph1In (fun _ h ↦ h)
    fun _ hU hUs ↦ CohenSymmetry.Small.countable_subsets hUs hU hCH⟩

end TopologyByExample.Forcing.EightModels

end
