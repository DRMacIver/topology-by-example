/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceDecisions

/-!
# Moving decisions to earlier restrictions

For the block construction following A. Dow's *Compact C-closed spaces need not be
sequential*, a filter through a block index determines the branch, first labels
and bound. The filter just before its last slot also determines all its pass tests.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable {W : Run.{u}} {p a γ i j : ZFSet.{u}} {H K : W.Alternative}

/-- Extend a prefix through an old condition and keep the same prefix. -/
theorem lift (hp : p ∈ W.G) (hγ : γ ∈ W.κ) (hr : restrict p γ ∈ H.val) :
    ∃ K : W.Alternative, p ∈ K.val ∧ W.B.res H.val γ = W.B.res K.val γ := by
  have hi := W.B.index_lt hγ
  have hs := W.B.index_subset hi
  have hg := Book.res_generic W.B.index_top hi hs H.property
  obtain ⟨G, hG, hm, he⟩ := Book.exists_extend W.B.index_top hi hs hg (W.generic.subset hp)
    ⟨hr, Book.restrict_mem_domain W.B.index_top hi hs (W.generic.subset hp)⟩
  exact ⟨⟨G, hG⟩, hm, he.symm⟩

/-- The branch itself is already determined. -/
theorem same_branch (ha : a ∈ W.κ) (hγ : γ ∈ W.κ) (hs : a ⊆ γ)
    (he : W.B.res H.val γ = W.B.res K.val γ) :
    (W.change H).r a = (W.change K).r a := by
  change W.D.S.branch W.B H.val a = W.D.S.branch W.B K.val a
  rw [← W.D.S.branch_res W.B hγ ha hs, he, W.D.S.branch_res W.B hγ ha hs]

/-- The label and the bit at any level of this branch are determined. -/
theorem same_label (ha : a ∈ W.κ) (hγ : γ ∈ W.κ) (hs : a ⊆ γ)
    (he : W.B.res H.val γ = W.B.res K.val γ) (j : ZFSet.{u}) :
    (W.change H).L a j = (W.change K).L a j ∧ (W.change H).T a j = (W.change K).T a j := by
  have hr := same_branch (H := H) (K := K) ha hγ hs he
  let b := (W.change H).block ((W.change H).r a) j
  have hb : W.D.S.First W.B H.val ((W.change H).r a) j b :=
    (W.change H).first ((W.change H).branch ha) j
  have hbγ : b ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hb.1)
      (isOrdinal_aleph2In.mem ha) with hl | hl | hl
    · exact fun _ hx ↦ hs ((isOrdinal_aleph2In.mem ha).isTransitive _ hl hx)
    · exact hl.symm ▸ hs
    · exact (hb.2.2 a hl (fun _ _ ↦ Iff.rfl)).elim
  have hf := (W.D.S.first_res W.B hγ hb.1 hbγ).mpr hb
  rw [he, hr, W.D.S.first_res W.B hγ hb.1 hbγ] at hf
  have hh := W.D.S.first_eq W.B hf ((W.change K).first ((W.change K).branch ha) j)
    (fun _ _ ↦ Iff.rfl)
  exact ⟨congrArg (fun x ↦ slot W.O x j) hh, congrArg (fun x ↦ bit x j) hr⟩

/-- The limit used to select the enumeration is determined. -/
theorem same_bound (ha : a ∈ W.κ) (hγ : γ ∈ W.κ) (hs : a ⊆ γ)
    (he : W.B.res H.val γ = W.B.res K.val γ) :
    (W.change H).bound a = (W.change K).bound a := by
  have hh := ((W.change H).limit_res ha hγ hs).mpr ((W.change H).bound_spec a).2
  have hk := ((W.change K).limit_res ha hγ hs).mpr ((W.change K).bound_spec a).2
  change Limit W.O W.D.S.f (genericSet (W.B.poset (W.B.index_lt hγ)) (W.B.res H.val γ))
    a ((W.change H).bound a) at hh
  rw [he] at hh
  exact hh.unique hk

/-- All pass values are absolute between full generics agreeing through
the prefix of the promise stage. -/
theorem same_pass (ha : a ∈ W.κ) (hi : i ∈ W.O) (hj : j ∈ W.O)
    (he : W.B.res H.val (W.last a) = W.B.res K.val (W.last a)) :
    (W.change H).passes a i j ↔ (W.change K).passes a i j := by
  let γ := W.last a
  have hγ := W.last_mem ha
  let P := W.B.poset (W.B.index_lt hγ)
  let D (G : Set ZFSet.{u}) := ∃ hG : IsGeneric P G,
    test (W.M.extend _ hG).carrier W.D.param (genericSet P G) a i j
  have eq (F : W.Alternative) : (W.change F).passes a i j ↔ D (W.B.res F.val γ) := by
    have hg := Book.res_generic W.B.index_top (W.B.index_lt hγ)
      (W.B.index_subset (W.B.index_lt hγ)) F.property
    have ht := agrees W.D F.property a ha rfl _ hγ rfl hg i hi j hj
    exact ⟨fun h ↦ ⟨hg, ht.mpr h⟩, fun ⟨_, h⟩ ↦ ht.mp h⟩
  rw [eq H, eq K]
  exact congrArg D he |>.to_iff

/-- Every full condition fixing the label and bit fixes them by the earlier
restriction, as soon as the split coordinate fits in that restriction. -/
theorem restrict_fixed (ha : a ∈ W.κ) (hγ : γ ∈ W.κ) (hs : a ⊆ γ)
    (hp : p ∈ W.G) (h : ∀ K : W.Alternative, p ∈ K.val → W.Fixed p K a j)
    (hlt : W.L a j ∈ γ) (hr : restrict p γ ∈ H.val) : W.Fixed (restrict p γ) H a j := by
  obtain ⟨K, hm, he⟩ := lift hp hγ hr
  have ht := h K hm
  have hh := same_label (H := H) (K := K) ha hγ hs he j
  exact ⟨by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨ht.mem, hlt⟩,
    hh.1.trans ht.label, hh.2.trans ht.bit⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
