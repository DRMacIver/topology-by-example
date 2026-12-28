/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.RandomEscape.Book
public import TopologyByExample.Forcing.RandomEscape.Names

/-!
# Existence of matching conditions

The label at a stage only reads names carried by earlier stages. Translate
those names first, then select labels from the given enumeration. Finite
support allows the resulting condition to be assembled externally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

namespace Change

variable {M : CTM.{u}} {c : Change M} {p q α i x y : ZFSet.{u}}

/-- Two matching rows at nonzero labels give matching labels. -/
theorem label_of_rows (hi : i ∈ aleph2In M.carrier)
    (hx0 : x ≠ ∅) (hy0 : y ≠ ∅)
    (hr : Rows c.atStage flipGraph c.rel i (apply (apply c.e i) x) (apply (apply c.e i) y)) :
    Label c.e c.atStage flipGraph c.rel i x y := by
  refine ⟨⟨fun h ↦ (hx0 h).elim, fun h ↦ (hy0 h).elim⟩, ?_⟩
  intro _ E _ he T _ ht U _ hu
  have hf := (c.stage i hi).2.2.1
  rw [← apply_eq_of_mem (isFunction_of_isFunc c.enum) he] at ht hu
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) ht, apply_eq_of_mem (isFunction_of_isFunc hf) hu]
    at hr

theorem twin_zero (c : Change M) (i : ZFSet.{u}) : c.Twin i ∅ ∅ :=
  ⟨⟨Iff.rfl, fun h ↦ (h rfl).elim⟩, ⟨Iff.rfl, fun h ↦ (h rfl).elim⟩⟩

theorem twin_exists (c : Change M) (hi : i ∈ aleph2In M.carrier)
    (ih : ∀ p ∈ fsDomain M.carrier i, ∃ q ∈ fsDomain M.carrier i, c.Links p q)
    (hx : x ∈ aleph1In M.carrier) : ∃ y ∈ aleph1In M.carrier, c.Twin i x y := by
  by_cases hx0 : x = ∅
  · subst x
    exact ⟨_, hx, c.twin_zero i⟩
  have hf := (c.stage i hi).2.2.1
  obtain ⟨U, hu, htu, hut⟩ := translate_name (trans aleph2In_mem c.index)
    (trans aleph2In_mem hi) c.rel_mem (fun _ _ h ↦ Links.symm h) ih (apply_mem_codomain hf hx)
  obtain ⟨y, hy, hy0, hey⟩ := (c.stage i hi).2.2.2.1 U hu
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hey
  exact ⟨y, hy, label_of_rows hi hx0 hy0 htu, label_of_rows hi hy0 hx0 hut⟩

/-- Assemble a finite condition from any prescribed choice of matching labels. -/
theorem assemble (ha : Stage M α) (hp : p ∈ fsDomain M.carrier α)
    {f : ZFSet.{u} → ZFSet.{u}}
    (hf : ∀ i ∈ dom p, f i ∈ aleph1In M.carrier ∧ c.Twin i (apply p i) (f i)) :
    ∃ q ∈ fsDomain M.carrier α, c.Links p q ∧ ∀ i ∈ dom p, ZFSet.pair i (f i) ∈ q := by
  obtain ⟨hpm, hs, hfn, hfin⟩ := (mem_fsDomain ha.mem).mp hp
  have hsub : dom p ⊆ α := fun i hi ↦
    (ZFSet.pair_mem_prod.mp (hs (pair_apply_mem hfn hi))).1
  obtain ⟨q, hqm, _, he⟩ := exists_isFiniteIn_of_finite
    ((IsFiniteIn.finite hfin).image (fun i ↦ ZFSet.pair i (f i))) (M := M.carrier) (by
      rintro _ ⟨i, hi, rfl⟩
      exact pair_mem (trans ha.mem (hsub hi)) (trans aleph1In_mem (hf i hi).1))
  have hg : ∀ i ∈ dom p, ZFSet.pair i (f i) ∈ q := fun i hi ↦ (he _).mpr ⟨i, hi, rfl⟩
  have get {i y} (hy : ZFSet.pair i y ∈ q) : i ∈ dom p ∧ y = f i := by
    obtain ⟨j, hj, heq⟩ := (he _).mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hj, rfl⟩
  have hdom : dom q = dom p := by
    ext i
    exact ⟨fun h ↦ by obtain ⟨y, hy⟩ := mem_dom.mp h; exact (get hy).1,
      fun hi ↦ mem_dom.mpr ⟨_, hg i hi⟩⟩
  have hq : q ∈ fsDomain M.carrier α := by
    refine (mem_fsDomain ha.mem).mpr ⟨hqm, ?_, ⟨?_, ?_⟩, hdom ▸ hfin⟩
    · intro z hz
      obtain ⟨i, hi, rfl⟩ := (he _).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hsub hi, (hf i hi).1⟩
    · intro z hz
      obtain ⟨i, _, rfl⟩ := (he _).mp hz
      exact ⟨_, _, rfl⟩
    exact fun _ _ _ hx hy ↦ (get hx).2.trans (get hy).2.symm
  have hm := fsDomain_mono ha.mem aleph2In_mem ha.sub
  refine ⟨q, hq, of_moves (hm hp) (hm hq) ?_ ?_, hg⟩
  · intro i x hx
    have hi := mem_dom.mpr ⟨_, hx⟩
    rw [← apply_eq_of_mem hfn hx]
    exact ⟨_, mem_ran.mpr ⟨_, hg i hi⟩, hg i hi, (hf i hi).2.1⟩
  intro i y hy
  obtain ⟨hi, rfl⟩ := get hy
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hfn hi⟩, pair_apply_mem hfn hi, (hf i hi).2.2⟩

theorem total (c : Change M) (ha : Stage M α) :
    ∀ p ∈ fsDomain M.carrier α, ∃ q ∈ fsDomain M.carrier α, c.Links p q := by
  revert ha
  refine ZFSet.mem_wf.induction (C := fun α ↦ Stage M α →
    ∀ p ∈ fsDomain M.carrier α, ∃ q ∈ fsDomain M.carrier α, c.Links p q) α
    fun α ih ha p hp ↦ ?_
  obtain ⟨_, hs, hfn, _⟩ := (mem_fsDomain ha.mem).mp hp
  have he : ∀ i, ∃ y, i ∈ dom p → y ∈ aleph1In M.carrier ∧ c.Twin i (apply p i) y := by
    intro i
    by_cases hi : i ∈ dom p
    · obtain ⟨hia, hx⟩ := ZFSet.pair_mem_prod.mp (hs (pair_apply_mem hfn hi))
      obtain ⟨y, hy⟩ := c.twin_exists (ha.sub hia) (ih i hia (ha.earlier hia)) hx
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨∅, fun h ↦ (hi h).elim⟩
  choose f hf using he
  obtain ⟨q, hq, hl, _⟩ := assemble ha hp hf
  exact ⟨q, hq, hl⟩

theorem Links.restrict_to (h : c.Links p q) (ha : Stage M α) :
    c.Links (restrict p α) (restrict q α) := by
  have sub := fsDomain_mono ha.mem aleph2In_mem ha.sub
  have mem := @restrict_mem_fsDomain M.carrier _ (aleph2In M.carrier) α
  have mv {p q} (h : c.Links p q) :
      Moves c.e c.atStage flipGraph c.rel (restrict p α) (restrict q α) := by
    intro i x hx
    obtain ⟨hx, j, hj, z, e⟩ := mem_restrict.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨y, hy, hl⟩ := h.entry hx
    have hy' := mem_restrict.mpr ⟨hy, _, hj, y, rfl⟩
    exact ⟨y, mem_ran.mpr ⟨_, hy'⟩, hy', hl⟩
  exact of_moves (sub (mem aleph2In_mem ha.mem ha.sub h.left))
    (sub (mem aleph2In_mem ha.mem ha.sub h.symm.left)) (mv h) (mv h.symm)

end Change

end TopologyByExample.Forcing.RandomEscape
