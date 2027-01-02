/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundMaximal
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Covering countable sets of indices and labels by a partial isomorphism

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

variable {S T f g : ZFSet.{u}} {P : Plan D}

namespace Part

/-- Extend the index graph over any countable set. -/
theorem indices (h : Part D f g) (hP : P.Free f) (hs : S ∈ cntSubsetsIn V D.I) :
    ∃ e, f ⊆ e ∧ Part D e g ∧ S ⊆ dom e ∧ P.Free e ∧
      ∀ {x y}, ZFSet.pair x y ∈ e → ZFSet.pair x y ∈ f ∨ P.Index y := by
  have hA := D.memA
  have hR := D.memR
  have hL := D.memL
  have hg := h.b.mem
  have hf := h.i.mem
  have hZ := ((mem_cntSubsetsIn D.memI).mp P.indices).1
  have hW := ((mem_cntSubsetsIn D.memI).mp P.rows).1
  let Q x y := (ZFSet.pair x y ∈ f ∨ P.Index y) ∧ ∀ a ∈ D.L, ∀ b ∈ D.L,
    ZFSet.pair a b ∈ g → (D.label y b ↔ D.label x a)
  have hq : Definable2 V Q := by unfold Q Plan.Index Memory.rem Memory.label; zfdef
  obtain ⟨e, he, hem, heq, her, hmax⟩ := h.i.maximal D.memI hs hq
    (fun hp ↦ ⟨.inl hp, fun _ _ _ _ hh ↦ h.label hp hh⟩) hR D.irrefl
    (fun hp hh ↦ h.rem hp hh)
  have hpart : Part D e g := ⟨hem, h.b, fun hp hh ↦ her hp hh,
    fun hp hh ↦ (heq hp).2 _ (h.b.bounds hh).1 _ (h.b.bounds hh).2 hh⟩
  have hfree : P.Free e := by
    intro w hw hw'
    obtain ⟨x, hx⟩ := mem_ran.mp hw'
    exact (heq hx).1.elim (fun ha ↦ hP _ hw (mem_ran.mpr ⟨x, ha⟩)) (fun ha ↦ ha.1 (P.sub hw))
  refine ⟨e, he, hpart, ?_, hfree, fun hp ↦ (heq hp).1⟩
  intro x hx
  by_contra hn
  obtain ⟨y, hy, hnew⟩ := hpart.index hfree (((mem_cntSubsetsIn D.memI).mp hs).2.1 hx) hn
  have hp := ZFSet.mem_insert (ZFSet.pair x y) e
  refine hn (mem_dom.mpr ⟨y, hmax x hx y (hnew.i.bounds hp).2
    ⟨.inr hy, fun _ _ _ _ hh ↦ hnew.label hp hh⟩ ?_⟩)
  intro a b hh
  have hb : ZFSet.pair a b ∈ insert (ZFSet.pair x y) e := ZFSet.mem_insert_iff.mpr (.inr hh)
  exact ⟨hnew.i.eq hp hb, hnew.rem hp hb, hnew.rem hb hp⟩

/-- Extend the label graph over any countable set. -/
theorem labels (h : Part D f g) (hP : P.Free f) (ht : T ∈ cntSubsetsIn V D.L) :
    ∃ e, g ⊆ e ∧ Part D f e ∧ T ⊆ dom e ∧
      ∀ {x y}, ZFSet.pair x y ∈ e → ZFSet.pair x y ∈ g ∨ P.Label y := by
  have hA := D.memA
  have hI := D.memI
  have hg := h.b.mem
  have hf := h.i.mem
  have hT := ((mem_cntSubsetsIn D.memL).mp P.labels).1
  have hW := ((mem_cntSubsetsIn D.memI).mp P.rows).1
  let Q a b := (ZFSet.pair a b ∈ g ∨ P.Label b) ∧ ∀ x ∈ D.I, ∀ y ∈ D.I,
    ZFSet.pair x y ∈ f → (D.label y b ↔ D.label x a)
  have hq : Definable2 V Q := by unfold Q Plan.Label Memory.label; zfdef
  obtain ⟨e, he, hem, heq, -, hmax⟩ := h.b.maximal D.memL ht hq
    (fun hp ↦ ⟨.inl hp, fun _ _ _ _ hh ↦ h.label hh hp⟩) (empty_mem V)
    (fun _ ↦ ZFSet.notMem_empty _) (fun _ _ ↦ by simp)
  have hpart : Part D f e := ⟨h.i, hem, h.rem, fun hp hh ↦
    (heq hh).2 _ (h.i.bounds hp).1 _ (h.i.bounds hp).2 hp⟩
  refine ⟨e, he, hpart, ?_, fun hp ↦ (heq hp).1⟩
  intro x hx
  by_contra hn
  obtain ⟨y, hy, hnew⟩ := hpart.point hP (((mem_cntSubsetsIn D.memL).mp ht).2.1 hx) hn
  have hp := ZFSet.mem_insert (ZFSet.pair x y) e
  refine hn (mem_dom.mpr ⟨y, hmax x hx y (hnew.b.bounds hp).2
    ⟨.inr hy, fun _ _ _ _ hh ↦ hnew.label hh hp⟩ ?_⟩)
  intro a b hh
  have hb : ZFSet.pair a b ∈ insert (ZFSet.pair x y) e := ZFSet.mem_insert_iff.mpr (.inr hh)
  exact ⟨hnew.b.eq hp hb, by simp⟩

end Part


namespace Match

variable {X : ZFSet.{u}}

omit [TransitiveModel V] in
theorem to_rev (h : Match V X f) (he : Match V X g) (hs : rev X f ⊆ g) :
    f ⊆ rev X g := by
  intro p hp
  obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub hp)
  exact he.rev_pair.mpr (hs (h.rev_pair.mpr hp))

omit [TransitiveModel V] in
theorem ran_rev (h : Match V X f) : ran (rev X f) = dom f :=
  ZFSet.ext fun _ ↦ mem_ran.trans (Iff.trans (exists_congr fun _ ↦ h.rev_pair) mem_dom.symm)

end Match

namespace Part

/-- Extend the domains in both sorts. -/
theorem forth (h : Part D f g) (hs : S ∈ cntSubsetsIn V D.I) (ht : T ∈ cntSubsetsIn V D.L) :
    ∃ i b, f ⊆ i ∧ g ⊆ b ∧ Part D i b ∧ S ⊆ dom i ∧ T ⊆ dom b := by
  have hi : ∅ ∈ cntSubsetsIn V D.I := (mem_cntSubsetsIn D.memI).mpr
    ⟨empty_mem _, fun _ he ↦ (ZFSet.notMem_empty _ he).elim, isCountableIn_empty⟩
  have hb : ∅ ∈ cntSubsetsIn V D.L := (mem_cntSubsetsIn D.memL).mpr
    ⟨empty_mem _, fun _ he ↦ (ZFSet.notMem_empty _ he).elim, isCountableIn_empty⟩
  let P : Plan D := ⟨∅, ∅, ∅, hi, hi, hb, subset_rfl⟩
  have hp : P.Free f := fun _ he ↦ (ZFSet.notMem_empty _ he).elim
  obtain ⟨i, hfi, hi', hsi, hpi, -⟩ := h.indices hp hs
  obtain ⟨b, hgb, hb', htb, -⟩ := hi'.labels hpi ht
  exact ⟨i, b, hfi, hgb, hb', hsi, htb⟩

/-- Extend the ranges in both sorts. -/
theorem back (h : Part D f g) (hs : S ∈ cntSubsetsIn V D.I) (ht : T ∈ cntSubsetsIn V D.L) :
    ∃ i b, f ⊆ i ∧ g ⊆ b ∧ Part D i b ∧ S ⊆ ran i ∧ T ⊆ ran b := by
  obtain ⟨i, b, hfi, hgb, hp, hsi, htb⟩ := h.reverse.forth hs ht
  exact ⟨_, _, h.i.to_rev hp.i hfi, h.b.to_rev hp.b hgb, hp.reverse,
    hp.i.ran_rev.symm ▸ hsi, hp.b.ran_rev.symm ▸ htb⟩

/-- Extend domains and ranges at once. -/
theorem cover (h : Part D f g) (hs : S ∈ cntSubsetsIn V D.I) (ht : T ∈ cntSubsetsIn V D.L) :
    ∃ i b, f ⊆ i ∧ g ⊆ b ∧ Part D i b ∧
      S ⊆ dom i ∧ T ⊆ dom b ∧ S ⊆ ran i ∧ T ⊆ ran b := by
  obtain ⟨i, b, hfi, hgb, hp, hsi, htb⟩ := h.forth hs ht
  obtain ⟨j, c, hij, hbc, hp', hsj, htc⟩ := hp.back hs ht
  refine ⟨j, c, fun _ he ↦ hij (hfi he), fun _ he ↦ hbc (hgb he), hp', ?_, ?_, hsj, htc⟩
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp (hsi hx)
    exact mem_dom.mpr ⟨y, hij hy⟩
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp (htb hx)
    exact mem_dom.mpr ⟨y, hbc hy⟩

end Part

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
