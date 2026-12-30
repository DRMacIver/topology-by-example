/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Sparse

/-!
# A partition with countable projection

On a neighbourhood with countable trace choose a single level of
a separating function. Elsewhere leave a gap between two closed
levels, then fill in the gap using all fibres over two disjoint
open sets in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J]
    {p : X → J} {q : X → ℝ} {i : J → ℝ}

private theorem enlarge (hp : Continuous p) (hi : IsEmbedding i)
    {F G : Set J} (hf : IsClosed F) (hg : IsClosed G) (hd : (F ∩ G).Countable)
    {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (he : Disjoint U V)
    (h₁ : MapsTo p U F) (h₂ : MapsTo p V G) :
    ∃ L R : Set X, IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ U ⊆ L ∧ V ⊆ R ∧
      (p '' (L ∪ R)ᶜ).Countable := by
  obtain ⟨L, R, hl, hr, hj, hL, hR, hc⟩ := separate_except hi hf hg hd
  refine ⟨U ∪ p ⁻¹' L, V ∪ p ⁻¹' R, hu.union (hl.preimage hp), hv.union (hr.preimage hp),
    Disjoint.union_left (Disjoint.union_right he ?_)
      (Disjoint.union_right ?_ (hj.preimage p)), subset_union_left, subset_union_left, hc.mono ?_⟩
  · exact (hL.preimage p).mono_left h₁
  · exact (hR.symm.preimage p).mono_right h₂
  rintro _ ⟨x, hx, rfl⟩ (hl' | hr')
  · exact hx (Or.inl (Or.inr hl'))
  exact hx (Or.inr (Or.inr hr'))

/-- Keeping the separator thin on `V` is compatible with having only
countably many fibres meet the partition anywhere. -/
theorem CountableTraces.sparse [NormalSpace X] (h : CountableTraces p)
    (hp : Continuous p) (hi : IsEmbedding i) (hq : Coordinate p q)
    {V : Set X} (hv : IsOpen V) (hc : (closure (p '' V)).Countable)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ P, IsPartitionBetween P A B ∧ (p '' P).Countable ∧ Dense (q '' (P ∩ V))ᶜ := by
  obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  obtain ⟨D, hD, ho⟩ := TopologicalSpace.exists_countable_dense ℝ
  have hc' := ((hc.prod hD).preimage hq.pair).image f
  obtain ⟨t, ht, hl, hr⟩ := (hc'.dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show (1 : ℝ) / 3 < 2 / 3 by norm_num))
  let F := {x | f x ≤ 1 / 3}
  let G := {x | 2 / 3 ≤ f x}
  let K := closure (p '' V)
  have hfg : Disjoint F G := disjoint_left.mpr fun _ hx hy ↦
    (show (1 : ℝ) / 3 < 2 / 3 by norm_num).not_ge (le_trans hy hx)
  have hm : ((closure (p '' F) ∪ K) ∩ (closure (p '' G) ∪ K)).Countable := by
    have hs := h (show IsClosed F from isClosed_le f.continuous continuous_const)
      (show IsClosed G from isClosed_le continuous_const f.continuous) hfg
    refine (hs.union hc).mono ?_
    rintro _ ⟨hl' | h', hr' | h''⟩
    · exact Or.inl ⟨hl', hr'⟩
    · exact Or.inr h''
    · exact Or.inr h'
    exact Or.inr h'
  let U := {x | f x < 1 / 3} ∪ (V ∩ {x | f x < t})
  let W := {x | 2 / 3 < f x} ∪ (V ∩ {x | t < f x})
  have hu : IsOpen U := (isOpen_lt f.continuous continuous_const).union
    (hv.inter (isOpen_lt f.continuous continuous_const))
  have hw : IsOpen W := (isOpen_lt continuous_const f.continuous).union
    (hv.inter (isOpen_lt continuous_const f.continuous))
  have hu' : MapsTo p U (closure (p '' F) ∪ K) := by
    rintro x (hx | hx)
    · exact Or.inl (subset_closure ⟨x, le_of_lt (show f x < 1 / 3 from hx), rfl⟩)
    exact Or.inr (subset_closure (mem_image_of_mem p hx.1))
  have hw' : MapsTo p W (closure (p '' G) ∪ K) := by
    rintro x (hx | hx)
    · exact Or.inl (subset_closure ⟨x, le_of_lt (show 2 / 3 < f x from hx), rfl⟩)
    exact Or.inr (subset_closure (mem_image_of_mem p hx.1))
  have hj : Disjoint U W := by
    intro S hs hs' x hx
    have hlt : f x < t := (hs hx).elim (fun h' ↦ lt_trans h' hl) And.right
    have hgt : t < f x := (hs' hx).elim (fun h' ↦ lt_trans hr h') And.right
    exact lt_asymm hlt hgt
  obtain ⟨L, R, hL, hR, hLR, hs, hs', hP⟩ := enlarge hp hi
    (isClosed_closure.union isClosed_closure) (isClosed_closure.union isClosed_closure)
    hm hu hw hj hu' hw'
  refine ⟨(L ∪ R)ᶜ, ⟨(hL.union hR).isClosed_compl, L, R, hL, hR, hLR,
    fun x hx ↦ hs (Or.inl ?_), fun x hx ↦ hs' (Or.inl ?_), (compl_compl _).symm⟩, hP, ho.mono ?_⟩
  · exact show f x < 1 / 3 from (h₀ hx).trans_lt (by norm_num)
  · exact show 2 / 3 < f x from lt_of_lt_of_eq (by norm_num) (h₁ hx).symm
  rintro _ hx ⟨x, ⟨hx', hxv⟩, rfl⟩
  rcases lt_trichotomy (f x) t with e | e | e
  · exact hx' (Or.inl (hs (Or.inr ⟨hxv, e⟩)))
  · exact ht ⟨x, ⟨subset_closure (mem_image_of_mem p hxv), hx⟩, e⟩
  exact hx' (Or.inr (hs' (Or.inr ⟨hxv, e⟩)))

end TopologyByExample.ChartDimension
