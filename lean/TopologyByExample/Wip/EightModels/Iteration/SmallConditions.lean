/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Wip.EightModels.Iteration.GenericIteration
public import TopologyByExample.Wip.EightModels.Iteration.Thin
public import TopologyByExample.Wip.EightModels.Iteration.ClosedHull
import TopologyByExample.Forcing.Proper.Laver

/-!
# The number of hereditarily countable conditions

The thin conditions below `k` belong to every set which contains the elements of `k`, the finite
sequences of natural numbers and the conditions of the base, and which is closed under pairs and
countable subsets. So under the continuum hypothesis there are at most `ℵ₁` thin conditions below
`k`, and at most `ℵ₁` countable names for sets of natural numbers which consist of them, if `k` has
size at most `ℵ₁`. Every name for a set of natural numbers is equivalent to such a name.

Over the model with generic patterns the thin conditions belong to the ground model.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {N : CTM.{u}} {D : GuideData N.carrier} {F : Frame N.carrier}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {B a i k p g x y r w : ZFSet.{u}}

/-- The conditions in the name of an entry of the stage `i` are conditions below `i`. -/
theorem Follows.mem_conds_of_entry (hF : Follows D F R) (hD : D.IsIteration) (hi : D.Cut i)
    (hiκ : i ∈ D.κ) (hib : i ∉ D.b) (he : D.Ent i (ZFSet.pair g x)) (hr : ZFSet.pair w r ∈ x) :
    r ∈ D.conds i := by
  obtain ⟨Q, hQ, -⟩ := (hD.good hi).exists_stage hi
  rcases hF.high i hiκ hib Q hQ with ⟨K, -, h, -⟩ | ⟨-, h, -⟩
  · exact hQ.P_eq ▸ (ZFSet.pair_mem_prod.mp ((entry_iff.mp ((h _).mp he)).2.2.1 hr)).2
  · obtain ⟨g', -, h⟩ := (h _).mp he
    exact (ZFSet.notMem_empty _ ((ZFSet.pair_inj.mp h).2 ▸ hr)).elim

/-- **Thin conditions belong to closed sets.** -/
theorem Follows.thin_subset (hF : Follows D F R) (hD : D.IsIteration) (hB : IsHull N.carrier B)
    (hFB : FS.{u} ⊆ B) (hωB : ZFSet.omega.{u} ⊆ B) (hZB : F.Z.P ⊆ B) (hk : D.Cut k)
    (hkB : k ⊆ B) : D.thin k ⊆ B := by
  induction k using ZFSet.inductionOn with
  | h k ih =>
    intro p hp
    obtain ⟨hp, c, hc, hcc, hpc, hcl⟩ := D.mem_thin.mp hp
    obtain ⟨hpc', hpk⟩ := D.mem_conds.mp hp
    refine hB.countable p hpc'.mem (fun z hz ↦ ?_)
      (countable_function hpc'.mem hpc'.isFunction hpc'.countable)
    obtain ⟨i, hi, e, he, rfl, h⟩ := (hcl p hpc).2 z hz
    have hik := hpk (GuideData.dom_of_mem hz)
    have hic := hk.of_mem hik
    refine hB.pair _ (hkB hik) _ ?_
    by_cases hib : i ∈ D.b
    · obtain ⟨Q, hQ, -⟩ := (hD.good hic).exists_stage hic
      exact hZB (((hF.low i (hk.subset hik) hib Q hQ).1 e).mp (hpc'.pair_entry hz))
    · obtain ⟨g, hg, x, hx, rfl, hxc, h⟩ := h.resolve_left hib
      have hent := hpc'.pair_entry hz
      refine hB.pair _ (hFB ?_) _ (hB.countable x hx (fun y hy ↦ ?_) hxc)
      · obtain ⟨Q, hQ, -⟩ := (hD.good hic).exists_stage hic
        rcases hF.high i (hk.subset hik) hib Q hQ with ⟨K, -, h, -⟩ | ⟨-, h, -⟩
        · exact (entry_iff.mp ((h _).mp hent)).1
        · obtain ⟨g', hg', h⟩ := (h _).mp hent
          exact (ZFSet.pair_inj.mp h).1 ▸ hg'
      · obtain ⟨w, hw, r, hr, rfl⟩ := h y hy
        obtain ⟨u, hu, n, hn, rfl⟩ := ZFSet.mem_prod.mp hw
        refine hB.pair _ (hB.pair _ (hFB hu) _ (hωB hn)) _ (ih i hik hic
          ((hk.ord.isTransitive _ hik).trans hkB) (D.mem_thin.mpr
            ⟨hF.mem_conds_of_entry hD hic (hk.subset hik) hib hent hy, c, hc, hcc, hr, hcl⟩))

/-- The countable names for sets of natural numbers which use thin conditions below `k`. -/
@[expose] noncomputable def thinNames (D : GuideData N.carrier) (k : ZFSet.{u}) : ZFSet.{u} :=
  cntSubsetsIn N.carrier (ZFSet.prod ZFSet.omega (D.thin k))

theorem mem_thinNames (hk : k ∈ N.carrier) : a ∈ thinNames D k ↔ a ∈ N.carrier ∧
    a ⊆ ZFSet.prod ZFSet.omega (D.thin k) ∧ IsCountableIn N.carrier a :=
  mem_cntSubsetsIn (prod_mem omega_mem (D.thin_mem hk))

/-- The countable names belong to closed sets which contain the thin conditions. -/
theorem thinNames_subset (hB : IsHull N.carrier B) (hωB : ZFSet.omega.{u} ⊆ B)
    (hk : k ∈ N.carrier) (h : D.thin k ⊆ B) : thinNames D k ⊆ B := by
  intro a ha
  obtain ⟨ha, has, hac⟩ := (mem_thinNames hk).mp ha
  refine hB.countable a ha (fun z hz ↦ ?_) hac
  obtain ⟨n, hn, r, hr, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  exact hB.pair _ (hωB hn) _ (h hr)

/-- **There are few thin conditions and few names.** Under CH there are at most `ℵ₁` thin conditions
below `k`, and at most `ℵ₁` countable names for sets of natural numbers, if `k` and the base have
size at most `ℵ₁`. -/
theorem Follows.thin_small (hF : Follows D F R) (hD : D.IsIteration) (hCH : CHIn N.carrier)
    (hk : D.Cut k) (hks : HasInjectionIn N.carrier k (aleph1In N.carrier))
    (hZ : HasInjectionIn N.carrier F.Z.P (aleph1In N.carrier)) :
    HasInjectionIn N.carrier (D.thin k) (aleph1In N.carrier) ∧
      HasInjectionIn N.carrier (thinNames D k) (aleph1In N.carrier) := by
  have h1 : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hFS : FS.{u} ∈ N.carrier := FS_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hc {A : ZFSet.{u}} (hA : A ∈ N.carrier) (h : IsCountableIn N.carrier A) :
      HasInjectionIn N.carrier A (aleph1In N.carrier) := hasInjectionIn_trans hA hω h1 h
    (hasInjectionIn_of_subset hω omega_subset_aleph1In)
  obtain ⟨B, hB, hAB, hBs⟩ := exists_isHull (union_mem (union_mem hFS hω)
    (union_mem hk.mem F.Z.P_mem))
  have hBs := hBs hCH (hasInjectionIn_union_aleph1 (union_mem hFS hω) (union_mem hk.mem F.Z.P_mem)
    (hasInjectionIn_union_aleph1 hFS hω (hc hFS isCountableIn_finSeqs_omega)
      (hc hω isCountableIn_omega)) (hasInjectionIn_union_aleph1 hk.mem F.Z.P_mem hks hZ))
  have hωB : ZFSet.omega.{u} ⊆ B := fun z hz ↦
    hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hz))))
  have h := hF.thin_subset hD hB
    (fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz))))) hωB
    (fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hz))))) hk
    (fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hz)))))
  have h' := thinNames_subset hB hωB hk.mem h
  have hn : thinNames D k ∈ N.carrier :=
    cntSubsetsIn_mem (prod_mem omega_mem (D.thin_mem hk.mem))
  exact ⟨hasInjectionIn_trans (D.thin_mem hk.mem) hB.mem h1
    (hasInjectionIn_of_subset (D.thin_mem hk.mem) h) hBs,
    hasInjectionIn_trans hn hB.mem h1 (hasInjectionIn_of_subset hn h') hBs⟩

/-- **Every name for a set of natural numbers is equivalent to a countable name which uses thin
conditions.** -/
theorem Follows.exists_thinName (hF : Follows D F R) (hD : D.IsIteration) (hk : D.Cut k)
    (hbk : D.b ⊆ k) {Q : ForcingPoset N.carrier} (hQ : D.IsStage k Q) (ha : a ∈ N.carrier) :
    ∃ a' ∈ thinNames D k, ∀ q ∈ Q.P, SubName Q.P Q.le q a a' ∧ SubName Q.P Q.le q a' a := by
  have hE := D.thin_mem hk.mem
  have hEQ : D.thin k ⊆ Q.P := hQ.P_eq ▸ ZFSet.sep_subset
  obtain ⟨a', ha', hc, h1, h2, h3⟩ := exists_countable_name
    (((hD.good hk).tailCCC hk hbk hD.chain).hasCCC hQ) omega_mem isCountableIn_omega hE hEQ
    (fun p hp ↦ by
      rw [hQ.P_eq] at hp
      obtain ⟨r, hr, h, -⟩ := hD.exists_thin hF hk hp
      exact ⟨r, hr, (hQ.le_iff _ _).mpr ⟨(D.mem_thin.mp hr).1, hp, h⟩⟩) ha
  refine ⟨a', (mem_thinNames hk.mem).mpr ⟨ha', fun z hz ↦ ?_, hc⟩, fun q _ ↦
    ⟨fun n hn r hr hnr q' _ _ hq'r ↦ ?_, fun n hn r hr hnr q' hq' _ hq'r ↦ ?_⟩⟩
  · obtain ⟨n, hn, r, hr, rfl⟩ := h1 z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩
  · obtain ⟨t, ht, h4, r', hr', h5, h6⟩ := h3 n hn r hr hnr q' hq'r
    exact ⟨t, ht, h4, r', hEQ hr', h5, h6⟩
  · obtain ⟨-, s, hs, h4, h5⟩ := h2 n r hnr
    exact ⟨q', hq', Q.le_refl q' hq', s, hs, ForcingPoset.Le.trans hq'r h5, h4⟩

/-! ### The ground model -/

section Ground

variable {M : CTM.{u}} {κ b : ZFSet.{u}} {hκ : κ ∈ M.carrier} {H : Set ZFSet.{u}}

/-- Closed sets of the ground model are closed in the model with generic patterns. -/
theorem IsPatternModel.isHull (h : IsPatternModel M N κ hκ H) (hB : IsHull M.carrier B) :
    IsHull N.carrier B := by
  refine ⟨h.sub hB.mem, hB.pair, fun s hs hsB hc ↦ ?_⟩
  obtain ⟨hH, rfl⟩ := h
  obtain ⟨h1, h2⟩ := countable_mem (isCountablyClosedIn_patternForcing hκ FS_mem) hH hB.mem hs hsB
    hc
  exact hB.countable s h1 hsB h2

/-- **The thin conditions and the countable names belong to a set of the ground model** which does
not depend on the generic filter: to every closed set with the necessary elements. -/
theorem thin_subset_ground (hB : IsHull M.carrier B) {Z : ForcingPoset M.carrier}
    (hFB : FS.{u} ⊆ B) (hωB : ZFSet.omega.{u} ⊆ B) (hκB : κ ⊆ B) (hZB : Z.P ⊆ B)
    (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ)
    (hF : Follows D (genericFrame h hκo hb Z) R) (hD : D.IsIteration) (hk : D.Cut k) :
    D.thin k ⊆ B ∧ thinNames D k ⊆ B := by
  have hB' := h.isHull hB
  have hkκ : k ⊆ κ := by
    have h1 := hk.subset
    rwa [hF.length] at h1
  have h1 := hF.thin_subset hD hB' hFB hωB hZB hk (hkκ.trans hκB)
  exact ⟨h1, thinNames_subset hB' hωB hk.mem h1⟩

end Ground

end TopologyByExample.Forcing.EightModels

end
