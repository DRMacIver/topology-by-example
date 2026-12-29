/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Tall
public import TopologyByExample.Forcing.TraceAut.Schedule

/-!
# Covering each level chosen during a run

Each request concerns just one real. The schedule makes sure that by the
end of a run of length `ω₁`, both projections contain every recorded level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T E S H f i j α F x y : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

/-- At slot `j`, call for the `n`th real from the level reached at index `i < j`. -/
def Ask (V : Set ZFSet.{u}) [TransitiveModel V] (S E j f x : ZFSet.{u}) : Prop :=
  ∃ i ∈ j, ∃ α ∈ aleph2In V, ∃ F ∈ V, Entry f i α F ∧
    ∃ n ∈ aleph1In V, ∃ k ∈ aleph1In V,
      ZFSet.pair (ZFSet.pair (ZFSet.pair i n) k) j ∈ S ∧ x = apply (apply E α) n

/-- Every real called for at this slot must occur in both projections. -/
def Task (V : Set ZFSet.{u}) [TransitiveModel V] (S E j f G : ZFSet.{u}) : Prop :=
  ∀ x ∈ subsets V, Ask V S E j f x → x ∈ dom G ∧ x ∈ ran G

theorem definable_task (hs : S ∈ V) (he : E ∈ V) : Definable3 V (Task V S E) := by
  have hr := subsets_mem (V := V)
  have hk := aleph2In_mem (M := V)
  have hw := aleph1In_mem (M := V)
  unfold Task Ask Entry
  zfdef

theorem Ask.unique (hs : Slots V S) (hj : j ∈ W) (hf : IsFunction f)
    (hx : Ask V S E j f x) (hy : Ask V S E j f y) : x = y := by
  obtain ⟨i, hi, α, -, F, -, hf₁, n, hn, k, hk, hx, rfl⟩ := hx
  obtain ⟨i', hi', α', -, F', -, hf₂, n', hn', k', hk', hy, rfl⟩ := hy
  have hsub := isOrdinal_aleph1In.isTransitive _ hj
  have h₁ := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsub hi, hn⟩, hk⟩
  have h₂ := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsub hi', hn'⟩, hk'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hs.inj.2 _ h₁ _ h₂ _ hj hx hy)).1
  obtain rfl := (ZFSet.pair_inj.mp (hf.2 _ _ _ hf₁ hf₂)).1
  rfl

theorem Run.fulfils (h : Run V T H False (Task V S E) W f)
    (ht : Filtration V T) (hs : Slots V S) (he : Levels V T E)
    (hi : Entry f i α F) (hx : x ∈ apply T α) :
    x ∈ dom (prior H f) ∧ x ∈ ran (prior H f) := by
  obtain ⟨hα, hf, -⟩ := h.read hi
  obtain ⟨n, hn, hn'⟩ := (he.onto α hα).2 x hx
  obtain ⟨j, hj, hij, k, hk, hs'⟩ := hs.late (h.index hi) hn
  obtain ⟨β, G, hg⟩ := h.entry hj
  have ha : Ask V S E j (restrict f j) x :=
    ⟨i, hij, α, hα, F, hf.mem, hi.restrict hij, n, hn, k, hk, hs',
      (pair_mem_iff_eq_apply (he.onto α hα).1 hn).mp hn'⟩
  obtain ⟨-, -, -, -, -, -, -, htask⟩ := h.read hg
  obtain ⟨h₁, h₂⟩ := htask _ (ht.sub hα hx) ha
  obtain ⟨a, ha⟩ := mem_dom.mp h₁
  obtain ⟨b, hb⟩ := mem_ran.mp h₂
  exact ⟨mem_dom.mpr ⟨_, hg.sub_prior ha⟩, mem_ran.mpr ⟨_, hg.sub_prior hb⟩⟩

theorem State.fulfil (ht : Filtration V T) (h : State V T H) (hI : Interpolates V)
    (hs : Slots V S) (E : ZFSet.{u}) (hj : j ∈ W) (hf : IsFunction f) :
    ∃ G, State V T G ∧ H ⊆ G ∧ Task V S E j f G := by
  by_cases ha : ∃ x ∈ subsets V, Ask V S E j f x
  · obtain ⟨x, hx, ha⟩ := ha
    obtain ⟨G, hg, hs', hdx, hrx⟩ := h.cover ht hI hx
    refine ⟨G, hg, hs', fun y _ hb ↦ ?_⟩
    obtain rfl := ha.unique hs hj hf hb
    exact ⟨hdx, hrx⟩
  exact ⟨H, h, subset_rfl, fun y hy hb ↦ (ha ⟨y, hy, hb⟩).elim⟩

end TopologyByExample.Forcing.TraceAut
