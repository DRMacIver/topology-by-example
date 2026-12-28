/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceRedirect

/-!
# The common promise comparison

For A. Dow's *Compact C-closed spaces need not be sequential*, at a common
promise the reflected stem can be paired with the union of the tests. We
verify both comparisons for every change of generic realizing the high
requests and containing both old prefixes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Promise

variable (W : Run.{u}) {N p q a i j v β : ZFSet.{u}}

/-- A coordinate running a list order, including the gaps of the layout. -/
def Ordinary (β : ZFSet.{u}) := ∀ a ∈ W.κ, β ≠ W.last a

/-- Comparison at a list coordinate. -/
theorem ordinary_uses (hβ : β ∈ W.κ) (h : W.Ordinary β) : Split.Uses W.B hβ W.D.e := by
  apply W.runs.ordinary
  intro a ha
  obtain ⟨h1, -, h2⟩ := (W.D.layout _ _ _).mp ha
  exact h a h1 h2

/-- Information from the reflected condition. -/
structure Reflected (N p q : ZFSet.{u}) : Prop where
  supp : dom q ⊆ N
  list : ∀ β ∈ dom p, β ∈ dom q → W.Ordinary β → W.seq p β ⊆ W.seq q β
  stem : ∀ a ∈ W.κ, W.last a ∈ dom p → W.last a ∈ dom q → W.points p a ⊆ W.points q a
  low : ∀ a ∈ W.κ, W.last a ∈ dom p → W.last a ∈ dom q →
    ∀ H : W.Alternative, restrict q (W.last a) ∈ H.val →
      ∀ i ∈ W.points q a, ∀ j ∈ W.cut N, W.Used p j →
        ((W.change H).passes a i j ↔ W.passes a i j)

namespace Request

variable {W} (C : W.Request N p)

/-- All reflected points at common promises were included among the requests. -/
def Covers (q : ZFSet.{u}) :=
  ∀ a ∈ W.κ, W.last a ∈ dom p → W.last a ∈ dom q → ∀ i ∈ W.points q a, i ∈ C.F

/-- Simultaneous comparison at one coordinate, usable once the requested
high split extensions have been installed. -/
def Works (q β v : ZFSet.{u}) :=
  ∀ (hβ : β ∈ W.κ) (H : W.Alternative), (∃ u ∈ H.val, C.Applied u) →
    restrict p β ∈ H.val → restrict q β ∈ H.val →
      ∀ x, x = p ∨ x = q → β ∈ dom x →
        ZFSet.pair v (apply x β) ∈ W.B.rel hβ (W.B.res H.val β)

variable {C}

/-- Both extensions at a joint promise, with all old tests checked in the new filter. -/
theorem joint (h : W.Cut N) (hp : p ∈ W.G) (hq : q ∈ W.G)
    (hd : W.Prepared p) (hs : W.Reflected N p q) (hc : C.Covers q)
    (ha : a ∈ W.κ) (hm : W.last a ∈ dom p) (hm' : W.last a ∈ dom q)
    (hv : At (W.codes a) v (W.points q a) (W.levels p a ∪ W.levels q a)) :
    C.Works q (W.last a) v := by
  rintro hβ H ⟨u, hu, hu'⟩ hr hr'
  obtain ⟨he, ht⟩ := hd.promise a ha hm H hr
  have han := h.index a ha (hs.supp hm')
  have horder := W.new_order H ha he
  rintro x (rfl | rfl) _
  · apply (horder hv (W.decode _ (W.code_mem hp hm))).mpr
    refine ⟨hs.stem a ha hm hm', fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx),
      fun i hi hn j hj ↦ ?_⟩
    have hh := ht j hj
    have hj' := W.levels_sub hp hm hj
    have hl : C.Low H a i := fun _ ↦ hs.low a ha hm hm' H hr' i hi
    have hlt : W.L a j ∈ W.last a := by
      have hf := W.first (W.branch ha) j
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hf.1)
        (isOrdinal_aleph2In.mem ha) with he' | he' | he'
      · exact Slots.earlier he' ha (ZFSet.mem_insert_of_mem _ hj') isOrdinal_aleph1In
      · unfold L label
        rw [he']
        exact Slots.increasing (isOrdinal_aleph1In.mem hj') isOrdinal_aleph1In hj'
      · exact (hf.2.2 a he' (fun _ _ ↦ Iff.rfl)).elim
    have htt := replay h hp hd hu' hu ha han (hc a ha hm hm' i hi) hl hj' hh
      (shorter hr hβ hlt)
    exact htt.mpr (Or.inr (W.cross hp hq ha hm hm' hi hn hj))
  · exact (horder hv (W.decode _ (W.code_mem hq hm'))).mpr
      ⟨fun _ hi ↦ hi, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx), fun _ hi hn ↦ (hn hi).elim⟩

/-- At an unchanged coordinate the stage order is reflexive. -/
theorem unchanged (hβ : β ∈ W.κ) (hv : v ∈ W.O)
    (h : ∀ x, x = p ∨ x = q → β ∈ dom x → v = apply x β) : C.Works q β v := by
  intro _ H _ _ _ x hx hd
  have hg := Book.res_generic W.B.index_top (W.B.index_lt hβ)
    (W.B.index_subset (W.B.index_lt hβ)) H.property
  have hh := (fsIter_isPreorder_iff W.M W.B.mem W.B.func (W.B.index_lt hβ)
    (W.B.name_mem hβ)).mp (W.runs.good uniform hβ).1 _ hg
  rw [← h x hx hd]
  exact hh.1 _ hv

/-- At list coordinates raw inclusion suffices. -/
theorem longer (hp : p ∈ W.G) (hq : q ∈ W.G) (ho : W.Ordinary β) (hv : v ∈ W.O)
    (h : ∀ x, x = p ∨ x = q → β ∈ dom x → W.seq x β ⊆ apply W.D.e v) :
    C.Works q β v := by
  intro hβ H _ _ _ x hx hd
  have hg := Book.res_generic W.B.index_top (W.B.index_lt hβ)
    (W.B.index_subset (W.B.index_lt hβ)) H.property
  have hx' : x ∈ W.G := hx.elim (fun he ↦ he ▸ hp) (fun he ↦ he ▸ hq)
  exact (W.ordinary_uses hβ ho _ hg _ hv _ (W.code_mem hx' hd)).mpr (h _ hx hd)

end Request

end TopologyByExample.OpenProblems.Resolved.Dow.Run
