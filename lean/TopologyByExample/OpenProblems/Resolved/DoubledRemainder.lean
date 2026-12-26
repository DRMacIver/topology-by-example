/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# Doubling the points of the Stone–Čech remainder

Let `K = βℕ ∖ ℕ`. Give every point `x` of `K` a twin, whose neighbourhoods contain the twin and
`U ∖ {x}` for a neighbourhood `U` of `x` in `K`, and let `K` be open. The clopen sets of `K` and the
sets obtained from them by replacing one point by its twin are compact, open and form a base. The
closure of an open set of `K` contains the twins of its points, which form an infinite closed
discrete set, so the closure is not compact. A sequence with two limits converges to a point and to
its twin. Convergent sequences in `K` are eventually constant, so the sequence is eventually equal
to the point, which is outside a neighbourhood of the twin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DoubledRemainder

private abbrev K : Type := StoneCechRemainder

/-- The points of the remainder and their twins. -/
private inductive Space : Type
  | old (x : K)
  | twin (x : K)

open Space

private instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ x, twin x ∈ U → insert x (old ⁻¹' U) ∈ 𝓝 x
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun x hx ↦ by
    rw [preimage_inter, insert_inter_distrib]
    exact inter_mem (hU.2 x hx.1) (hV.2 x hx.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x ⟨U, hU, hx⟩ ↦ mem_of_superset ((hS U hU).2 x hx)
      (insert_subset_insert fun y hy ↦ ⟨U, hU, hy⟩)⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ ∀ x, twin x ∈ U → insert x (old ⁻¹' U) ∈ 𝓝 x := Iff.rfl

private theorem old_injective : Function.Injective old := fun _ _ h ↦ by injection h

private theorem isOpen_image {U : Set K} (hU : IsOpen U) : IsOpen (old '' U) := by
  refine isOpen_iff.2 ⟨by rwa [old_injective.preimage_image], ?_⟩
  rintro x ⟨y, -, h⟩
  cases h

private theorem continuous_old : Continuous old := continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

/-- The inclusion with one point replaced by its twin. -/
private noncomputable def switch (x : K) (y : K) : Space :=
  open scoped Classical in if y = x then twin x else old y

private theorem switch_self (x : K) : switch x x = twin x := ite_eq_left rfl

private theorem switch_ne {x y : K} (h : y ≠ x) : switch x y = old y := ite_eq_right h

private theorem continuous_switch (x : K) : Continuous (switch x) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun y hy ↦ ?_
  have hU := isOpen_iff.1 hU
  by_cases h : y = x
  · subst h
    refine mem_of_superset (hU.2 y (by simpa only [mem_preimage, switch_self] using hy)) ?_
    rintro z (rfl | hz)
    · exact hy
    · by_cases hzy : z = y
      · exact hzy ▸ hy
      · simpa only [mem_preimage, switch_ne hzy] using hz
  · have hy' : old y ∈ U := by simpa only [mem_preimage, switch_ne h] using hy
    filter_upwards [hU.1.mem_nhds hy', isOpen_ne.mem_nhds h] with z hz hzx
    simpa only [mem_preimage, switch_ne hzx] using hz

private theorem isOpen_switch (x : K) {U : Set K} (hU : IsOpen U) (hx : x ∈ U) :
    IsOpen (switch x '' U) := by
  have h : old ⁻¹' (switch x '' U) = U \ {x} := by
    ext y
    constructor
    · rintro ⟨z, hz, h⟩
      by_cases hzx : z = x
      · rw [hzx, switch_self] at h
        cases h
      · rw [switch_ne hzx] at h
        exact old_injective h ▸ ⟨hz, hzx⟩
    · exact fun ⟨hy, hyx⟩ ↦ ⟨y, hy, switch_ne hyx⟩
  refine isOpen_iff.2 ⟨h ▸ hU.sdiff isClosed_singleton, ?_⟩
  rintro y ⟨z, hz, hy⟩
  by_cases hzx : z = x
  · rw [hzx, switch_self] at hy
    injection hy with hy
    subst hy
    rw [h, insert_sdiff_singleton]
    exact mem_of_superset (hU.mem_nhds hx) (subset_insert _ _)
  · rw [switch_ne hzx] at hy
    cases hy

private instance : PrespectralSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) fun x U hx hU ↦ ?_⟩
  have hU' := isOpen_iff.1 hU
  cases x with
  | old x =>
    obtain ⟨_, ⟨A, rfl⟩, hxA, hA⟩ :=
      StoneCechRemainder.isTopologicalBasis_basic.exists_subset_of_mem_open hx hU'.1
    have hc := StoneCechRemainder.isClopen_basicSet A
    exact ⟨old '' _, ⟨isOpen_image hc.isOpen, hc.isClosed.isCompact.image continuous_old⟩,
      mem_image_of_mem _ hxA, image_subset_iff.2 hA⟩
  | twin x =>
    obtain ⟨_, ⟨A, rfl⟩, hxA, hA⟩ :=
      StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.1 (hU'.2 x hx)
    have hc := StoneCechRemainder.isClopen_basicSet A
    refine ⟨switch x '' _, ⟨isOpen_switch x hc.isOpen hxA,
      hc.isClosed.isCompact.image (continuous_switch x)⟩, ⟨x, hxA, switch_self x⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    by_cases hyx : y = x
    · rw [hyx, switch_self]
      exact hx
    · rw [switch_ne hyx]
      exact (hA hy).resolve_left hyx

private theorem not_isolated {U : Set K} (hU : IsOpen U) {x : K} (hx : x ∈ U) :
    ∃ y ∈ U, y ≠ x := by
  obtain ⟨_, ⟨A, rfl⟩, hxA, hA⟩ :=
    StoneCechRemainder.isTopologicalBasis_basic.exists_subset_of_mem_open hx hU
  obtain ⟨y, hy, hne⟩ := StoneCechRemainder.exists_ne_mem_basic x hxA
  exact ⟨y, hA hy, hne⟩

private theorem not_relativelyCompact : ¬LocallyRelativelyCompactSpace Space := by
  intro h
  obtain ⟨x⟩ : Nonempty K := (StoneCechRemainder.basic_nonempty_of_infinite infinite_univ).to_type
  obtain ⟨U, hU, hx, hc⟩ := h.exists_isOpen_isCompact_closure (old x)
  have hV := (isOpen_iff.1 hU).1
  have hcl (y : K) (hy : old y ∈ U) : twin y ∈ closure U := by
    refine mem_closure_iff.2 fun W hW hyW ↦ ?_
    obtain ⟨O, hO, hOo, hyO⟩ := mem_nhds_iff.1
      (inter_mem ((isOpen_iff.1 hW).2 y hyW) (hV.mem_nhds hy))
    obtain ⟨z, hz, hne⟩ := not_isolated hOo hyO
    exact ⟨old z, (hO hz).1.resolve_left hne, (hO hz).2⟩
  have hT : IsClosed (range twin) := by
    refine ⟨isOpen_iff.2 ⟨?_, fun y hy ↦ (hy (mem_range_self y)).elim⟩⟩
    convert isOpen_univ
    refine eq_univ_of_forall ?_
    rintro y ⟨z, h⟩
    cases h
  have hsing (y : K) : IsOpen (insert (twin y) (range old)) := by
    refine isOpen_iff.2 ⟨?_, fun z _ ↦ mem_of_superset univ_mem fun w _ ↦
      Or.inr (Or.inr (mem_range_self w))⟩
    convert isOpen_univ
    exact eq_univ_of_forall fun w ↦ Or.inr (mem_range_self w)
  obtain ⟨t, ht⟩ := (hc.inter_right hT).elim_finite_subcover _ hsing fun z ⟨_, hz⟩ ↦ by
    obtain ⟨y, rfl⟩ := hz
    exact mem_iUnion.2 ⟨y, mem_insert _ _⟩
  have hfin : (old ⁻¹' U).Finite := t.finite_toSet.subset fun y hy ↦ by
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.1 (ht ⟨hcl y hy, mem_range_self y⟩)
    rcases h with h | ⟨w, h⟩
    · injection h with h
      exact h ▸ hz
    · cases h
  have ho : IsOpen ({x} : Set K) := by
    have : ({x} : Set K) = (old ⁻¹' U) \ ((old ⁻¹' U) \ {x}) := by
      rw [sdiff_sdiff_right_self]
      exact (inter_eq_right.2 (singleton_subset_iff.2 (show x ∈ old ⁻¹' U from hx))).symm
    rw [this]
    exact hV.sdiff (hfin.subset sdiff_subset).isClosed
  obtain ⟨y, hy, hne⟩ := not_isolated ho rfl
  exact hne hy

/-- The map that identifies each point with its twin. -/
private def proj : Space → K
  | old x => x
  | twin x => x

private theorem continuous_proj : Continuous proj :=
  continuous_def.2 fun _ hU ↦ isOpen_iff.2
    ⟨hU, fun _ hx ↦ mem_of_superset (hU.mem_nhds hx) (subset_insert _ _)⟩

private theorem eventually_const {u : ℕ → K} {x : K} (h : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have : FSpace K := CompactHausdorff.stoneCechRemainder_fSpace
  have hno : ¬HasNontrivialConvergentSequence K :=
    CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
  by_contra hf
  rw [not_eventually] at hf
  refine hno ?_
  have hi : (u '' {n | u n ≠ x}).Infinite := by
    intro hfin
    have hev := h.eventually (hfin.isClosed.isOpen_compl.mem_nhds (by
      rintro ⟨n, hn, h⟩
      exact hn h))
    obtain ⟨n, hn, hn'⟩ := (hf.and_eventually hev).exists
    exact hn' ⟨n, hn, rfl⟩
  have hstep (m : ℕ) : ∃ n, m ≤ n ∧ u n ∉ u '' Iio m := by
    by_contra! hm
    refine hi (((finite_Iio m).image u).subset ?_)
    rintro _ ⟨n, -, rfl⟩
    rcases lt_or_ge n m with h | h
    · exact ⟨n, h, rfl⟩
    · exact hm n h
  choose g hg hg' using hstep
  let φ : ℕ → ℕ := fun k ↦ Nat.rec (g 0) (fun _ m ↦ g (m + 1)) k
  have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ hg (φ k + 1)
  refine ⟨u ∘ φ, x, ?_, h.comp hφ.tendsto_atTop⟩
  have key (a b : ℕ) (hab : a < b) : u (φ a) ≠ u (φ b) := by
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hab
    intro he
    exact hg' (φ (a + c) + 1)
      ⟨φ a, Nat.lt_succ_of_le (hφ.monotone (Nat.le_add_right a c)), he⟩
  intro a b hab
  rcases lt_trichotomy a b with h | h | h
  · exact (key a b h hab).elim
  · exact h
  · exact (key b a h hab.symm).elim

private theorem twin_absurd {u : ℕ → Space} {x : K} (ho : Tendsto u atTop (𝓝 (old x)))
    (ht : Tendsto u atTop (𝓝 (twin x))) : False := by
  have h₁ : ∀ᶠ n in atTop, proj (u n) = x :=
    eventually_const ((continuous_proj.tendsto (old x)).comp ho)
  have h₂ := ho.eventually ((isOpen_image isOpen_univ).mem_nhds ⟨x, mem_univ _, rfl⟩)
  have h₃ := ht.eventually ((isOpen_switch x isOpen_univ (mem_univ x)).mem_nhds
    ⟨x, mem_univ _, switch_self x⟩)
  obtain ⟨n, hn₁, ⟨y, -, hy⟩, z, -, hz⟩ := (h₁.and (h₂.and h₃)).exists
  rw [← hy] at hn₁ hz
  have hyx : y = x := hn₁
  by_cases hzx : z = x
  · rw [hzx, switch_self] at hz
    cases hz
  · rw [switch_ne hzx] at hz
    exact hzx ((old_injective hz).trans hyx)

private theorem uniqueLimits : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u a b} ha hb := by
    have hp : proj a = proj b := tendsto_nhds_unique ((continuous_proj.tendsto a).comp ha)
      ((continuous_proj.tendsto b).comp hb)
    cases a with
    | old x =>
      cases b with
      | old y => exact congrArg old hp
      | twin y =>
        have hp : x = y := hp
        exact (twin_absurd (hp ▸ ha) hb).elim
    | twin x =>
      cases b with
      | old y =>
        have hp : x = y := hp
        exact (twin_absurd hb (hp ▸ ha)).elim
      | twin y => exact congrArg twin hp

open FrontierMined in
/-- A space with a base of compact open sets and unique sequential limits need not be locally
relatively compact. -/
theorem op11493 : RankedTriple0970 :=
  ⟨Space, inferInstance, inferInstance, not_relativelyCompact, uniqueLimits⟩

end TopologyByExample.OpenProblems.Resolved.DoubledRemainder
