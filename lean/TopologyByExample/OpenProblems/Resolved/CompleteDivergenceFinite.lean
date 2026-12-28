/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceLocality

/-!
# Finite support requirements

For the block presentation of A. Dow's *Compact C-closed spaces need not be
sequential*, decide finitely many labels and bits, explicitly retaining their
slots in the support. This works for both target levels and dependencies of a slot.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable {W : Run.{u}} {S : Set ZFSet.{u}} {p q a i j β : ZFSet.{u}} {H : W.Alternative}

/-- A strengthening at a prefix is also a strengthening in the whole book. -/
theorem le_full (W : Run.{u}) (hβ : β ∈ W.κ) (h : (W.B.poset (W.B.index_lt hβ)).Le q p) :
    W.Q.Le q p :=
  (fsIter_le_iff_of_mem W.B.index_top (W.B.index_lt hβ)
    (W.B.index_subset (W.B.index_lt hβ)) h.mem_left h.mem_right).mpr h

/-- A domain element of a condition in G lies below the iteration length. -/
theorem stage (hp : p ∈ W.G) (h : β ∈ dom p) : β ∈ W.κ :=
  (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp (W.generic.subset hp)).2.1
    (Book.dom_apply W.B.index_top (W.generic.subset hp) h).2)).1

/-- The slot of a proper prefix of the requested branch is earlier. -/
theorem prior (W : Run.{u}) (ha : a ∈ W.κ) (hj : ZFSet.IsOrdinal j)
    (hi : i ∈ W.O) (hlt : i ∈ j) : W.L a i ∈ slot W.O a j := by
  have hf := W.first (W.branch ha) i
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hf.1)
    (isOrdinal_aleph2In.mem ha) with he | he | he
  · exact Slots.earlier he ha (ZFSet.mem_insert_of_mem _ hi) hj
  · unfold L label
    rw [he]
    exact Slots.increasing (isOrdinal_aleph1In.mem hi) hj hlt
  · exact (hf.2.2 a he (fun _ _ ↦ Iff.rfl)).elim

/-- Fixed entries are retained under an enlargement of the domain. -/
theorem Fixed.enlarge (h : W.Fixed p H a j) (hs : dom p ⊆ dom q) : W.Fixed q H a j :=
  ⟨hs h.mem, h.label, h.bit⟩

/-- Combine finitely many monotone requirements on conditions. -/
theorem Directed.meet {ι : Type*} (h : W.Directed S) (hp : p ∈ W.G) (hs : p ∈ S)
    {F : Set ι} (hf : F.Finite) (D : ι → ZFSet.{u} → Prop)
    (hm : ∀ x ∈ F, ∀ u v, u ∈ W.G → v ∈ W.G → W.Q.Le v u → D x u → D x v)
    (hr : ∀ x ∈ F, ∃ v ∈ W.G, v ∈ S ∧ D x v) :
    ∃ q ∈ W.G, q ∈ S ∧ W.Q.Le q p ∧ ∀ x ∈ F, D x q := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨p, hp, hs, W.Q.le_refl _ (W.generic.subset hp), fun _ hx ↦ hx.elim⟩
  | @insert x F _ _ ih =>
    obtain ⟨u, hu, hus, hle, hd⟩ := ih (fun i hi ↦ hm i (.inr hi)) (fun i hi ↦ hr i (.inr hi))
    obtain ⟨v, hv, hvs, hx⟩ := hr x (.inl rfl)
    obtain ⟨t, ht, hts, h1, h2⟩ := h.pair _ hu hus _ hv hvs
    refine ⟨t, ht, hts, h1.trans hle, fun y hy ↦ ?_⟩
    rcases hy with rfl | hy'
    · exact hm _ (.inl rfl) _ _ hv ht h2 hx
    · exact hm _ (.inr hy') _ _ hu ht h1 (hd y hy')

/-- Decide finitely many prescribed levels of one branch and put their labels
in the support. -/
theorem fix_levels (hp : p ∈ W.G) (ha : a ∈ W.κ) {F : Set ZFSet.{u}} (hf : F.Finite)
    (hs : ∀ i ∈ F, i ∈ W.O) :
    ∃ q ∈ W.G, W.Q.Le q p ∧ ∀ H : W.Alternative, q ∈ H.val → ∀ i ∈ F, W.Fixed q H a i := by
  let D (i q : ZFSet.{u}) := ∀ H : W.Alternative, q ∈ H.val → W.Fixed q H a i
  have hm (i) (_ : i ∈ F) (u v) (hu : u ∈ W.G) (_ : v ∈ W.G) (hle : W.Q.Le v u)
      (hd : D i u) : D i v :=
    fun H hv ↦ (hd H (H.property.upward hv (W.generic.subset hu) hle)).enlarge (W.supports hle)
  have hr (i) (hi : i ∈ F) : ∃ q ∈ W.G, q ∈ (Set.univ : Set ZFSet.{u}) ∧ D i q := by
    obtain ⟨s, ⟨t, ht, ξ, hξ, -⟩, -⟩ := W.has_test (W.branch ha) (hs i hi)
      (x := (.inl 0, true)) trivial
    obtain ⟨q, hq, hqt, hle, hh⟩ := (W.full.both (W.fix_label ha (hs i hi))
      (W.fix_bit ha (hs i hi))).below W.full ht trivial
    exact ⟨_, hq, hqt, fun H hx ↦ ⟨W.supports hle (mem_dom.mpr ⟨ξ, hξ⟩),
      (hh H hx).1, (hh H hx).2⟩⟩
  obtain ⟨q, hq, -, hle, hh⟩ := W.full.meet hp trivial hf D hm hr
  exact ⟨_, hq, hle, fun H hx i hi ↦ hh i hi H hx⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
