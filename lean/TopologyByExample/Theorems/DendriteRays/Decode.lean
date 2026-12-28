/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Series
public import TopologyByExample.Theorems.DendriteCombs.Insertion

/-!
# Reading terminal and bounded branch codes

Inside an inserted interval the list of successive labels is
unchanged. The last marker of a bounded code supplies a branch bound.
The full side of a terminal code supplies a display of the code, so
its ray is determined by its first two terms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X] {r : X}
  {I K L W : Type} [LinearOrder I] [LinearOrder K] [LinearOrder L] [LinearOrder W]
  {T : I → Tooth} {U : K → L → Tooth} {u : K ↪o I}

/-- Marking zero in each rational interval preserves strict comparison. -/
theorem mark_lt {v w : W} : mark v < mark w ↔ v < w := by
  simp [mark, Prod.Lex.toLex_lt_toLex]

/-- Consecutive indices give consecutive marked sites of the code. -/
theorem code.sequence (c : W → Prop) {a : ℕ → W} (h : Consecutive a) :
    MarkedRay (code c) (mark ∘ a) := by
  refine ⟨fun _ _ he ↦ mark_lt.mpr (h.1 he), ?_, fun _ ↦ code.marked _ _,
    fun n i hi hi' hn ↦ ?_⟩
  · obtain ⟨i, hi⟩ := exists_lt (mark (a 0))
    exact ⟨i, hi⟩
  have he := code.support c hn
  rw [he] at hi hi'
  exact h.2 n _ (mark_lt.mp hi) (mark_lt.mp hi')

open Extended

/-- A marked ray inside one inserted interval gives a marked ray in
the extended comb. -/
theorem MarkedRay.insert {a : ℕ → L} {k : K} (h : MarkedRay (U k) a)
    (u : K ↪o I) (T : I → Tooth) :
    MarkedRay (teeth u T U) (slot k ∘ a) := by
  obtain ⟨i, hi⟩ := h.earlier
  refine ⟨fun _ _ e ↦ same.mpr (h.mono e), ⟨slot k i, same.mpr hi⟩,
    h.marked, ?_⟩
  rintro n (j | ⟨m, x⟩) h₁ h₂
  · exact ((old_lt_slot.mp h₂).not_ge (slot_lt_old.mp h₁)).elim
  have hkm : k = m := by
    have hh := slot_lt_slot.mp h₁
    have hg := slot_lt_slot.mp h₂
    exact le_antisymm (hh.elim LT.lt.le fun h ↦ h.1.le) (hg.elim LT.lt.le fun h ↦ h.1.le)
  subst m
  exact h.gap n x (same.mp h₁) (same.mp h₂)

private theorem natural : Consecutive (id : ℕ → ℕ) :=
  ⟨strictMono_id, fun _ _ h g ↦ Nat.not_lt_of_le h g⟩

private theorem natural_top : Consecutive (fun n : ℕ ↦ (n : WithTop ℕ)) := by
  refine ⟨fun _ _ h ↦ WithTop.coe_lt_coe.mpr h, fun n i h g ↦ ?_⟩
  cases i using WithTop.recTopCoe with
  | top => exact (not_top_lt g).elim
  | coe i => exact natural.2 n i (WithTop.coe_lt_coe.mp h) (WithTop.coe_lt_coe.mp g)

/-- A terminal coded side produces a ray determined by its first two terms. -/
theorem read_terminal (c : ℕ → Prop) {i : I} (hi : T i = center (ending c) 0)
    {e : Comb T → X} (he : Display r e) :
    ∃ a ∈ determined X, ∀ n, test a n ↔ c (n + 1) := by
  have h : ∃ g : T i → X, Display r g := ⟨_, he.off i⟩
  rw [hi] at h
  obtain ⟨g, hg⟩ := h
  let f := center.equiv (ending c)
  have hd := hg.upper f.toOrderEmbedding fun _ j _ ↦
    ⟨f.symm j, (f.apply_symm_apply _).symm⟩
  have hm := code.sequence c natural
  refine ⟨_, hm.determined hd (code.simple c) (fun j hj ↦ ⟨_, code.support c hj⟩),
    fun n ↦ (hm.read hd n).trans (code.two _ _)⟩

/-- A code with a further marker at infinity gives a ray bounded by
a branch point. -/
theorem read_bounded (c : WithTop ℕ → Prop) (k : K)
    {e : Comb (teeth u T (fun _ ↦ code c)) → X} (he : Display r e) :
    ∃ a ∈ bounded X, ∀ n, test a n ↔ c ↑(n + 1) := by
  have hm := MarkedRay.insert (U := fun _ : K ↦ code c) (k := k)
    (code.sequence c natural_top) u T
  let y : WithTop ℕ ×ₗ ℚ := toLex (⊤, 1)
  have hy : mark (⊤ : WithTop ℕ) < y := Prod.Lex.right _ zero_lt_one
  have hlt (n : ℕ) : slot (u := u) k (mark (n : WithTop ℕ)) < slot k (mark ⊤) :=
    same.mpr (mark_lt.mpr (WithTop.coe_lt_top n))
  exact ⟨_, hm.bounded he hlt (same.mpr hy) (code.marked c ⊤),
    fun n ↦ (hm.read he n).trans (code.two _ _)⟩

end TopologyByExample.DendriteRays
