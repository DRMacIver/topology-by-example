/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundAut
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyMemory
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Moving countable sets into simultaneous memories

After fixing the prescribed subsets pointwise, the new images of indices
and labels may be chosen in all the requested rows at once. A single row
suffices for the localization hypotheses on the forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

private def diag (s : ZFSet.{u}) := ZFSet.pairSep Eq s s

private theorem diag_match {s X : ZFSet.{u}} (hs : s ∈ V) (hsi : s ⊆ X)
    (hsc : IsCountableIn V s) : Match V X (diag s) := by
  have hv : diag s ∈ V := pairSep_mem (by zfdef) hs hs
  have hsub : ∀ {Y : ZFSet.{u}}, s ⊆ Y → diag s ⊆ ZFSet.prod Y Y := by
    intro Y hy z hz
    obtain ⟨x, hx, y, hy', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hy hx, hy hy'⟩
  refine ⟨hv, hsub hsi, isCountableIn_of_subset hv (prod_mem hs hs) (hsub subset_rfl)
    (isCountableIn_prod hs hs hsc hsc), ?_⟩
  intro x y a b hp hq
  obtain rfl := (pair_mem_pairSep.mp hp).2.2
  obtain rfl := (pair_mem_pairSep.mp hq).2.2
  exact Iff.rfl

/-- Move two countable sets, fixing prescribed points of both sorts.
Outside these points each image is fresh and belongs to all the specified rows. -/
theorem moveMany (D : Memory V) (hc : V.Countable) {s t h l W : ZFSet.{u}}
    (hs : s ∈ V) (hsi : s ⊆ D.I) (hsc : IsCountableIn V s)
    (ht : t ∈ V) (htb : t ⊆ D.L) (htc : IsCountableIn V t)
    (hh : h ∈ V) (hhi : h ⊆ D.I) (hhc : IsCountableIn V h)
    (hl : l ∈ V) (hlb : l ⊆ D.L) (hlc : IsCountableIn V l)
    (hw : W ∈ V) (hwi : W ⊆ D.I) (hwc : IsCountableIn V W)
    (hws : ∀ w ∈ W, w ∉ s) :
    ∃ e : Aut D, (∀ x ∈ s, e.i x = x) ∧ (∀ a ∈ t, e.b a = a) ∧
      (∀ x ∈ h, x ∉ s → e.i x ∉ h ∧ ∀ w ∈ W, D.rem w (e.i x)) ∧
      (∀ a ∈ l, a ∉ t → e.b a ∉ l ∧ ∀ w ∈ W, D.label w (e.b a)) := by
  have hh' := (mem_cntSubsetsIn D.memI).mpr ⟨hh, hhi, hhc⟩
  have hl' := (mem_cntSubsetsIn D.memL).mpr ⟨hl, hlb, hlc⟩
  have hw' := (mem_cntSubsetsIn D.memI).mpr ⟨hw, hwi, hwc⟩
  have hu : h ∪ W ∈ cntSubsetsIn V D.I := (mem_cntSubsetsIn D.memI).mpr
    ⟨union_mem hh hw, fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun hp ↦ hhi hp)
      (fun hp ↦ hwi hp), isCountableIn_union hh hw hhc hwc⟩
  let P : Plan D := ⟨W, h ∪ W, l, hw', hu, hl', fun _ he ↦ ZFSet.mem_union.mpr (.inr he)⟩
  have hp : Part D (diag s) (diag t) := by
    refine ⟨diag_match hs hsi hsc, diag_match ht htb htc, ?_, ?_⟩
    all_goals
      intro x y a b hx ha
      obtain rfl := (pair_mem_pairSep.mp hx).2.2
      obtain rfl := (pair_mem_pairSep.mp ha).2.2
      exact Iff.rfl
  have hf : P.Free (diag s) := by
    intro w hwe hwr
    obtain ⟨x, hx⟩ := mem_ran.mp hwr
    exact hws w hwe (pair_mem_pairSep.mp hx).2.1
  obtain ⟨f, hsf, hpf, hdom, hfree, hnew⟩ := hp.indices hf hh'
  obtain ⟨g, htg, hpg, hdom', hnew'⟩ := hpf.labels hfree hl'
  obtain ⟨e, hei, heb⟩ := D.extend hc hpg
  refine ⟨e, fun x hx ↦ hei (hsf (pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩)),
    fun a ha ↦ heb (htg (pair_mem_pairSep.mpr ⟨ha, ha, rfl⟩)), ?_, ?_⟩
  · intro x hx hn
    obtain ⟨y, hy⟩ := mem_dom.mp (hdom hx)
    rw [hei hy]
    rcases hnew hy with hd | hp'
    · exact (hn (pair_mem_pairSep.mp hd).1).elim
    · exact ⟨fun he ↦ hp'.1 (ZFSet.mem_union.mpr (.inl he)), hp'.2⟩
  · intro a ha hn
    obtain ⟨b, hb⟩ := mem_dom.mp (hdom' ha)
    rw [heb hb]
    rcases hnew' hb with hd | hp'
    · exact (hn (pair_mem_pairSep.mp hd).1).elim
    · exact hp'

/-- The motion required to localize supported readings in the forcing. -/
theorem movable (D : Memory V) (hc : V.Countable) : SplitCopy.Movable D := by
  intro k s t h l hk hs hsi hsc ht htb htc hh hhi hhc hl hlb hlc hks
  have hkv := trans D.memI hk
  obtain ⟨e, hi, hb, hie, hbe⟩ := D.moveMany hc hs hsi hsc ht htb htc hh hhi hhc hl hlb hlc
    (singleton_mem hkv) (fun _ he ↦ ZFSet.mem_singleton.mp he ▸ hk)
    (isCountableIn_singleton hkv) (fun _ he ↦ ZFSet.mem_singleton.mp he ▸ hks)
  exact ⟨e, hi, hb, fun x hx hn ↦ (hie x hx hn).2 _ (ZFSet.mem_singleton.mpr rfl),
    fun a ha hn ↦ (hbe a ha hn).2 _ (ZFSet.mem_singleton.mpr rfl)⟩

/-- Move a single index into its own memory. -/
theorem move (D : Memory V) (hc : V.Countable) {s t k : ZFSet.{u}}
    (hs : s ∈ V) (hsi : s ⊆ D.I) (hsc : IsCountableIn V s)
    (ht : t ∈ V) (htb : t ⊆ D.L) (htc : IsCountableIn V t)
    (hk : k ∈ D.I) (hks : k ∉ s) :
    ∃ e : Aut D, (∀ x ∈ s, e.i x = x) ∧ (∀ a ∈ t, e.b a = a) ∧
      e.i k ∉ s ∧ D.rem k (e.i k) := by
  have hkv := trans D.memI hk
  obtain ⟨e, hi, hb, he, -⟩ := D.movable hc hk hs hsi hsc ht htb htc
    (singleton_mem hkv) (fun _ he ↦ ZFSet.mem_singleton.mp he ▸ hk)
    (isCountableIn_singleton hkv) ht htb htc hks
  refine ⟨e, hi, hb, fun he' ↦ ?_, he k (ZFSet.mem_singleton.mpr rfl) hks⟩
  exact hks (e.i.injective (hi _ he') ▸ he')

assert_standard_axioms moveMany
assert_standard_axioms movable
assert_standard_axioms move

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
