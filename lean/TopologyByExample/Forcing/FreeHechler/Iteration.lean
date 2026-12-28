/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Reading
public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.HereditaryRows.RuleFilters
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# The free set and Hechler iteration

Use a free set order at nonempty thin relations and Hechler forcing in all other cases.
The empty relation keeps returning, so Hechler stages are cofinal. For the general iteration
rule we disable the optional class of nice relations by supplying no labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O R I W A e : ZFSet.{u}}

/-- Antichains inject into the countable index set of a centring. -/
theorem IsCentring.countable_antichain (h : IsCentring N O R I W) (hA : A ∈ N) (hs : A ⊆ O)
    (ha : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬∃ z ∈ O, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) :
    IsCountableIn N A := by
  have hW := h.mem
  refine isCountableIn_of_injective (R := fun i x ↦ ZFSet.pair i x ∈ W)
    hA h.index_mem h.countable (by zfdef) (fun x hx ↦ h.total x (hs hx)) ?_
  intro i hi x hx y hy hix hiy
  obtain ⟨z, hz, -, hzx, hzy⟩ := h.directed i hi x (hs hx) y (hs hy) hix hiy
  exact Classical.byContradiction fun hxy ↦ ha x hx y hy hxy ⟨z, hz, hzx, hzy⟩

/-- A Hechler copy satisfies the stage rule's default preorder criterion. -/
theorem Hechler.IsCopy.isCountablePreorder (h : Hechler.IsCopy N R (aleph1In N) e)
    (he : e ∈ N) : StageRule.IsCountablePreorder N R :=
  ⟨fun _ ↦ h.refl, fun _ ↦ h.le_zero (omega_subset_aleph1In ZFSet.omega_zero),
    fun _ hx _ hy _ hz ↦ h.trans hx hy hz,
    fun _ ↦ (h.isCentring aleph1In_mem he).countable_antichain⟩

namespace Book

/-- There is an iteration with presentations at all stages, cofinally many Hechler copies and
enough stages with free set orders for free or bounded sets in the final extension. -/
theorem exists_free_hechler (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hG).carrier := by
  let O := aleph1In M.carrier
  let d : EscapeData.{u} := ⟨O, ZFSet.prod O {∅}, {∅}, ∅, ∅⟩
  let r : StageRule.{u} := ⟨d, ∅, ∅, False, Hechler.Raw, Hechler.FS⟩
  have hr : r.In M.carrier := ⟨⟨aleph1In_mem, prod_mem aleph1In_mem singleton_empty_mem,
    singleton_empty_mem, empty_mem _, empty_mem _, isFunc_const _⟩,
    rfl, empty_mem _, empty_mem _, Hechler.FS_mem⟩
  have hn {V S} (h : r.IsNice V S) : False := by
    obtain ⟨_, -, _, -, -, ⟨h, -⟩ | ⟨h, -⟩⟩ := h
    · obtain ⟨z, hz, -⟩ := h.label.2 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
      exact ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2
    · exact h
  obtain ⟨B, hB⟩ := StageRule.exists_book M hGCH hr Hechler.pureFormula_raw
    fun B α hα K hK ↦ by
      obtain ⟨ha, hc⟩ := FSBook.stage_ch M B.mem B.func (gchIn_implies_chIn hGCH) hα hK
      obtain ⟨R, hR, hs, he⟩ := Hechler.exists_isCopy hc
      rw [← ha]
      exact ⟨R, hR, hs, Hechler.raw_iff.mpr he⟩
  have hg := hB.good hr fun α hα K hK h ↦ by
    obtain ⟨e, he, hc⟩ := Hechler.raw_iff.mp h
    rw [← B.aleph1_stage (B.index_lt hα) hK] at hc
    exact hc.isCountablePreorder he
  obtain ⟨A, ha⟩ := B.exists_readings fun α hα K hK ↦ by
    obtain ⟨F, -, hf⟩ := hB.each α hα
    rcases hf K hK with ⟨h, -⟩ | ⟨⟨hne, hs⟩, e, he, hc⟩ | ⟨-, h⟩
    · exact (hn h).elim
    · have hA := FreePoset.freeParts_mem hs.mem
      have hp := FreePoset.promises_mem hs.mem
      exact ⟨_, pair_mem (pair_mem hs.mem he) (pair_mem hA hp), _, hs.mem, _, he, _, hA,
        _, hp, rfl, .inr ⟨hne, hs, rfl, rfl, hc⟩⟩
    · obtain ⟨e, he, hc⟩ := Hechler.raw_iff.mp h
      have hA := Hechler.FS_mem (N := (M.extend _ hK).carrier)
      have hp := funsIn_mem hA omega_mem
      exact ⟨_, pair_mem (pair_mem (empty_mem _) he) (pair_mem hA hp), _, empty_mem _, _, he,
        _, hA, _, hp, rfl, .inl ⟨rfl, rfl, rfl, hc⟩⟩
  refine ⟨B, A, ha, hg, fun γ hγ ↦ ?_, fun _ ↦ hB.freeOrBoundedIn hr hg⟩
  obtain ⟨α, hα, hγα, h⟩ := hB.late_default hr hγ
  exact ⟨α, hα, hγα, fun K hK ↦ Hechler.raw_iff.mp (h K hK)⟩

end Book

end TopologyByExample.Forcing
