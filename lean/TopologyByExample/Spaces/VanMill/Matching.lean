/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.MetricSpace.CantorScheme
import Mathlib.Topology.Metrizable.Real

/-!
# Simultaneous injectivity on a Cantor family

For three continuous maps on a Polish space, there is a dichotomy. Either countably many
fibres of the maps cover the given set, or its closure contains a copy of Cantor space
on which all three maps are injective. After discarding all open patches admitting such
a countable cover, we split each remaining patch at a pair separated by all three maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace Filter Function Metric CantorScheme PiNat
open scoped ENNReal

namespace TopologyByExample.VanMill

private theorem separated_core {X Y : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (p q r : X → Y) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ C ⊆ B, C.Nonempty ∧ ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, p x ≠ p y ∧ q x ≠ q y ∧ r x ≠ r y := by
  let I := {w : Set X × Set Y // IsOpen w.1 ∧ w.2.Countable ∧
    ∀ x ∈ B, x ∈ w.1 → p x ∈ w.2 ∨ q x ∈ w.2 ∨ r x ∈ w.2}
  let F : I → Set X := fun w ↦ w.val.1
  obtain ⟨J, hj, he⟩ := isOpen_iUnion_countable F (fun i ↦ i.property.1)
  let S := ⋃ i ∈ J, i.val.2
  have hs : S.Countable := hj.biUnion fun i _ ↦ i.property.2.1
  let C := B \ ⋃ i, F i
  have cov {x : X} (hx : x ∈ B) (hn : x ∉ C) : p x ∈ S ∨ q x ∈ S ∨ r x ∈ S := by
    have hm : x ∈ ⋃ i, F i := by_contra fun h' ↦ hn ⟨hx, h'⟩
    rw [← he] at hm
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    have hsub : i.val.2 ⊆ S := fun _ hz ↦ mem_iUnion₂.mpr ⟨i, hi, hz⟩
    exact (i.property.2.2 x hx hxi).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  refine ⟨C, sdiff_subset, ?_, ?_⟩
  · by_contra hem
    exact h ⟨S, hs, fun x hx ↦ cov hx fun hx' ↦ hem ⟨x, hx'⟩⟩
  rintro U ho ⟨x, hxu, hxc⟩
  refine ⟨x, ⟨hxu, hxc⟩, ?_⟩
  by_contra hn
  let T := insert (p x) (insert (q x) (insert (r x) S))
  have ht : T.Countable := ((hs.insert _).insert _).insert _
  have hh : ∀ y ∈ B, y ∈ U → p y ∈ T ∨ q y ∈ T ∨ r y ∈ T := by
    intro y hy hyu
    by_cases hyc : y ∈ C
    · by_contra! hy'
      exact hn ⟨y, ⟨hyu, hyc⟩, fun e ↦ hy'.1 (e ▸ Or.inl rfl),
        fun e ↦ hy'.2.1 (e ▸ Or.inr (Or.inl rfl)),
        fun e ↦ hy'.2.2 (e ▸ Or.inr (Or.inr (Or.inl rfl)))⟩
    have hsub : S ⊆ T := fun _ hz ↦ Or.inr (Or.inr (Or.inr hz))
    exact (cov hy hyc).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  exact hxc.2 (mem_iUnion.mpr ⟨⟨(U, T), ho, ht, hh⟩, hxu⟩)

section Scheme

variable {X : Type} [MetricSpace X] {C : Set X}

private abbrev Patch (C : Set X) := {U : Set X // IsOpen U ∧ (U ∩ C).Nonempty}

private theorem small_patch (U : Patch C) {x : X} (hx : x ∈ U.val ∩ C)
    {V : Set X} (hv : V ∈ 𝓝 x) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ W : Patch C, closure W.val ⊆ U.val ∧ ediam W.val ≤ ε ∧ W.val ⊆ V := by
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (U.property.1.mem_nhds hx.1)
  have hr : 0 < ε / 2 := ENNReal.div_pos_iff.mpr ⟨hε.ne', by simp⟩
  let W := interior K ∩ interior V ∩ eball x (ε / 2)
  have hw : IsOpen W := (isOpen_interior.inter isOpen_interior).inter isOpen_eball
  have hxw : x ∈ W := ⟨⟨mem_interior_iff_mem_nhds.mpr hk, mem_interior_iff_mem_nhds.mpr hv⟩,
    mem_eball_self hr⟩
  refine ⟨⟨W, hw, x, hxw, hx.2⟩, (closure_minimal ?_ hkc).trans hku,
    (ediam_mono (show W ⊆ eball x (ε / 2) from inter_subset_right)).trans ?_, ?_⟩
  · exact fun _ hz ↦ interior_subset hz.1.1
  · exact ediam_eball_le.trans_eq (by rw [mul_comm, ENNReal.div_mul_cancel] <;> simp)
  · exact fun _ hz ↦ interior_subset hz.1.2

private theorem branch_family [CompleteSpace X] (hc : C.Nonempty)
    (R : Set (X × X)) (ho : IsOpen R) (hs : ∀ x y, (x, y) ∈ R → (y, x) ∈ R)
    (h : ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, (x, y) ∈ R) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure C ∧
      ∀ a b, a ≠ b → (g a, g b) ∈ R := by
  obtain ⟨ε, -, he, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one' ℝ≥0∞)
  have split (U : Patch C) (n : ℕ) : ∃ f : Bool → Patch C,
      (∀ b, closure (f b).val ⊆ U.val ∧ ediam (f b).val ≤ ε n) ∧
      ∀ i j, i ≠ j → (f i).val ×ˢ (f j).val ⊆ R := by
    obtain ⟨x, hx, y, hy, hxy⟩ := h U.val U.property.1 U.property.2
    obtain ⟨V, hv, W, hw, hvw⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
    obtain ⟨L, hl, hld, hlv⟩ := small_patch U hx hv (he n).1
    obtain ⟨M, hm, hmd, hmw⟩ := small_patch U hy hw (he n).1
    refine ⟨fun b ↦ if b then M else L, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨hl, hld⟩
      · exact ⟨hm, hmd⟩
    · rintro (_ | _) (_ | _) hij ⟨a, b⟩ hab
      · exact (hij rfl).elim
      · exact hvw ⟨hlv hab.1, hmw hab.2⟩
      · exact hs b a (hvw ⟨hlv hab.2, hmw hab.1⟩)
      · exact (hij rfl).elim
  choose child hn hr using split
  let T : List Bool → Patch C :=
    List.rec ⟨univ, isOpen_univ, by simpa using hc⟩ (fun b l u ↦ child u l.length b)
  let D : List Bool → Set X := fun l ↦ (T l).val ∩ closure C
  have ha : ClosureAntitone D := by
    intro l b
    exact subset_inter ((closure_mono inter_subset_left).trans (hn (T l) l.length b).1)
      (closure_minimal inter_subset_right isClosed_closure)
  have hd : VanishingDiam D := by
    intro a
    rw [← tendsto_add_atTop_iff_nat 1]
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    · exact Eventually.of_forall fun _ ↦ bot_le
    · refine Eventually.of_forall fun n ↦ ?_
      have hb := (hn (T (res a n)) (res a n).length (a n)).2
      exact (ediam_mono inter_subset_left).trans (hb.trans_eq (congrArg ε (res_length a n)))
  have htotal : (inducedMap D).1 = univ := by
    apply ha.map_of_vanishingDiam hd
    intro l
    obtain ⟨x, hx, hx'⟩ := (T l).property.2
    exact ⟨x, hx, subset_closure hx'⟩
  let branch (a : ℕ → Bool) : (inducedMap D).1 := ⟨a, htotal.symm ▸ mem_univ a⟩
  let g := (inducedMap D).2 ∘ branch
  have hg (a : ℕ → Bool) (n : ℕ) : g a ∈ D (res a n) := map_mem (branch a) n
  refine ⟨g, hd.map_continuous.comp (continuous_id.subtype_mk _), ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact (hg a 0).2
  intro a b hab
  let n := firstDiff a b
  have hb := (hg b (n + 1)).1
  have heq : res a n = res b n := res_eq_res.mpr fun _ hm ↦ apply_eq_of_lt_firstDiff hm
  rw [res_succ, ← heq] at hb
  exact hr (T (res a n)) (res a n).length (a n) (b n) (apply_firstDiff_ne hab)
    ⟨(hg a (n + 1)).1, hb⟩

end Scheme

/-- If countably many fibres of three continuous maps do not cover a set, its
closure contains a Cantor family on which all three maps are injective. -/
public theorem matching {X Y : Type} [TopologicalSpace X] [PolishSpace X]
    [TopologicalSpace Y] [T2Space Y] (p q r : X → Y)
    (hp : Continuous p) (hq : Continuous q) (hr : Continuous r) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure B ∧
      Injective (p ∘ g) ∧ Injective (q ∘ g) ∧ Injective (r ∘ g) := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨C, hcb, hc, hs⟩ := separated_core p q r B h
  let R := {z : X × X | p z.1 ≠ p z.2 ∧ q z.1 ≠ q z.2 ∧ r z.1 ≠ r z.2}
  have ho : IsOpen R := (isOpen_ne_fun (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
    ((isOpen_ne_fun (hq.comp continuous_fst) (hq.comp continuous_snd)).inter
    (isOpen_ne_fun (hr.comp continuous_fst) (hr.comp continuous_snd)))
  obtain ⟨g, hg, hgc, hj⟩ := branch_family hc R ho
    (fun _ _ h ↦ ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩) hs
  exact ⟨g, hg, hgc.trans (closure_mono hcb),
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.2 he⟩

end TopologyByExample.VanMill
