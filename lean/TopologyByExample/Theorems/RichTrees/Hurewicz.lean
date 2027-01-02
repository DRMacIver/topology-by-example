/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Recursion
public import TopologyByExample.Theorems.RichTrees.Encoding
public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.TsabanSelection.Hulls

/-!
# A hereditarily Hurewicz set of reals without `S₁(Γ, Γ)`

Under the continuum hypothesis there is a set of reals all subspaces of which have the Hurewicz
property, but which does not satisfy the selection principle `S₁(Γ, Γ)`, not even for countable
clopen γ-covers. The set consists of `ℵ₁` branches of rich trees over the one-point
compactification of the natural numbers, together with countably many points. For each G-delta set,
the part of the set that is contained in the G-delta set is covered by countably many of its
compact subsets, while for every function of natural numbers some point of the set takes the values
of the function infinitely often.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter OnePoint Topology Cardinal TopologicalSpace

namespace TopologyByExample.RichTrees

open SelectionPrinciples

/-- The point with one finite value. -/
def spike (n a : ℕ) : Point := fun i ↦ if i = n then (a : Letter) else ∞

theorem spike_eq_iff {n a i b : ℕ} : spike n a i = (b : Letter) ↔ i = n ∧ a = b := by
  by_cases h : i = n
  · simp only [spike, h, ↓reduceIte, some_eq_iff, true_and]
  · simp only [spike, h, ↓reduceIte, infty_ne_coe, false_and]

/-- Under the continuum hypothesis there is a hereditarily Hurewicz set of reals with a sequence of
countable clopen γ-covers from which no γ-cover can be selected. -/
theorem exists_hurewicz (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ, (∀ Y ⊆ X, Hurewicz Y) ∧ ∃ 𝒰 : ℕ → Set (Set X),
      (∀ n, 𝒰 n ∈ gammaCovers X ∧ (𝒰 n).Countable ∧ ∀ U ∈ 𝒰 n, IsClopen U) ∧
        ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) → ¬IsGammaCover (range U) := by
  classical
  obtain ⟨e, he⟩ := exists_point_embedding
  obtain ⟨task, htask⟩ := TowerRecursion.exists_enumeration hCH (ι := (ℕ → Opens ℝ) × (ℕ → ℕ)) <| by
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ?_ (by simp)
    rw [← power_def, mk_nat, ← continuum_power_aleph0]
    exact power_le_power_right mk_opens_le_continuum
  let H (a : OmegaOne) : Set Point := ⋂ n, e ⁻¹' (task a).1 n
  have hO (a n) : IsOpen (e ⁻¹' ((task a).1 n : Set ℝ)) :=
    ((task a).1 n).isOpen.preimage he.continuous
  have hdense (a) : IsDense true {U | Disjoint (body U) (H a) ∨ closure (body U) ⊆ H a} := by
    intro T hT h0
    have hHm : @MeasurableSet Point (borel Point) (H a) := by
      let : MeasurableSpace Point := borel Point
      have : BorelSpace Point := ⟨rfl⟩
      exact .iInter fun n ↦ (hO a n).measurableSet
    obtain ⟨T', hT', hr, hn, h | h⟩ := exists_decided hHm hT h0
    · obtain ⟨T'', hT'', hr', hn', h'⟩ := exists_closure_subset (hO a) hr hn h
      exact ⟨T'', .inr h', hT''.trans hT', hr', hn'⟩
    · exact ⟨T', .inl h, hT', hr, hn⟩
  obtain ⟨T, hT, hTc⟩ := exists_trees hdense
  choose x hxT hx using fun a ↦ exists_branch (hT a).1 (hT a).2 (P := fun n ↦ {(task a).2 n})
    fun n A hA ↦ ⟨_, by rw [show A = Set.univ from hA]; exact mem_univ _, rfl⟩
  let X₀ : Set Point := range (fun p : ℕ × ℕ ↦ spike p.1 p.2) ∪ range x
  refine ⟨e '' X₀, fun Y hY ↦ ?_, ?_⟩
  · refine hurewicz_of_sigmaCompact_between fun G hG hYG ↦ ?_
    obtain ⟨O, hOo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
    obtain ⟨a, ha⟩ := htask (fun n ↦ ⟨O n, hOo n⟩, 0)
    have hHa : H a = e ⁻¹' ⋂ n, O n := by
      simp only [H, ha, preimage_iInter]
      rfl
    obtain ⟨𝒰, h𝒰, h𝒰c, h𝒰T⟩ := hTc a
    have hCa : ((range (fun p : ℕ × ℕ ↦ spike p.1 p.2) ∪ x '' Iio a) ∩ H a).Countable :=
      ((countable_range _).union ((OmegaOne.countable_Iio a).image x)).mono inter_subset_left
    let 𝒰' := {U ∈ 𝒰 | closure (body U) ⊆ H a}
    have h1 : IsSigmaCompact (((range (fun p : ℕ × ℕ ↦ spike p.1 p.2) ∪ x '' Iio a) ∩ H a) ∪
        ⋃ U ∈ 𝒰', closure (body U)) := by
      have := (h𝒰c.mono (sep_subset 𝒰 fun U ↦ closure (body U) ⊆ H a)).to_subtype
      rw [biUnion_eq_iUnion]
      have h2 := isSigmaCompact_biUnion hCa fun z _ ↦
        (isCompact_singleton (x := z)).isSigmaCompact
      rw [biUnion_of_singleton] at h2
      have h3 : IsSigmaCompact (⋃ U : 𝒰', closure (body U.val)) :=
        isSigmaCompact_iUnion _ fun U ↦ isClosed_closure.isCompact.isSigmaCompact
      rw [union_eq_iUnion]
      exact isSigmaCompact_iUnion _ fun b ↦ by cases b <;> assumption
    refine ⟨_, h1.image he.continuous, fun y hy ↦ ?_, ?_⟩
    · obtain ⟨z, hz, rfl⟩ := hY hy
      have hzH : z ∈ H a := hHa ▸ hYG hy
      refine mem_image_of_mem e ?_
      rcases hz with hz | ⟨b, rfl⟩
      · exact .inl ⟨.inl hz, hzH⟩
      · rcases lt_or_ge b a with hb | hb
        · exact .inl ⟨.inr (mem_image_of_mem x hb), hzH⟩
        · obtain ⟨U, hU, hbU⟩ := mem_iUnion₂.mp (h𝒰T b hb (hxT b))
          rcases h𝒰 hU with h | h
          · exact (disjoint_left.mp h hbU hzH).elim
          · exact .inr (mem_iUnion₂.mpr ⟨U, ⟨hU, h⟩, subset_closure hbU⟩)
    · rintro _ ⟨z, hz | hz, rfl⟩
      · exact (hHa ▸ hz.2 : z ∈ e ⁻¹' ⋂ n, O n)
      · obtain ⟨U, hU, hzU⟩ := mem_iUnion₂.mp hz
        exact (hHa ▸ hU.2 hzU : z ∈ e ⁻¹' ⋂ n, O n)
  · obtain ⟨r, hr, hrX, -, hrs⟩ := exists_code he X₀
    let V (n m : ℕ) : Set ↥(e '' X₀) := {z | r z n ≠ (m : Letter)}
    have hq (n m : ℕ) : ∃ z, r z = spike n m := hrs _ (.inl ⟨(n, m), rfl⟩)
    refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, countable_range _, ?_⟩, fun U hU hγ ↦ ?_⟩
    · refine range_mem_gammaCovers_of_eventually _
        (fun m ↦ (isClopen_value n m).compl.isOpen.preimage hr) (fun m h ↦ ?_) fun z ↦ ?_
      · obtain ⟨z, hz⟩ := hq n m
        exact (h ▸ mem_univ z : z ∈ V n m) (hz ▸ spike_eq_iff.mpr ⟨rfl, rfl⟩)
      · induction hz : r z n using OnePoint.rec with
        | infty => exact .of_forall fun m h ↦ OnePoint.infty_ne_coe m (hz.symm.trans h)
        | coe a =>
          filter_upwards [eventually_gt_atTop a] with m hm h
          exact hm.ne (OnePoint.coe_injective (hz.symm.trans h))
    · rintro _ ⟨m, rfl⟩
      exact (isClopen_value n m).compl.preimage hr
    · choose f hf using hU
      have hfi : Function.Injective U := fun n n' h ↦ by
        by_contra hne
        obtain ⟨z, hz⟩ := hq n (f n)
        have h1 : z ∉ U n := by
          rw [← hf n]
          exact not_not.mpr (hz ▸ spike_eq_iff.mpr ⟨rfl, rfl⟩)
        refine h1 (h ▸ ?_)
        rw [← hf n']
        intro h2
        rw [hz] at h2
        exact hne (spike_eq_iff.mp h2).1.symm
      obtain ⟨a, ha⟩ := htask (fun _ ↦ ⊤, f)
      obtain ⟨z, hz⟩ := hrs (x a) (.inr ⟨a, rfl⟩)
      have h1 : {n | z ∉ U n}.Finite :=
        ((hγ.finite_missing z).preimage hfi.injOn).subset fun n hn ↦ ⟨mem_range_self n, hn⟩
      obtain ⟨M, hM⟩ := h1.bddAbove
      obtain ⟨n, hn, b, hb, hxb⟩ := hx a (M + 1)
      have h2 : z ∉ U n := by
        rw [← hf n]
        refine not_not.mpr ?_
        rw [hz, hxb, show b = f n by simpa only [ha, mem_singleton_iff] using hb]
      exact (hM h2).not_gt (by lia)

end TopologyByExample.RichTrees
