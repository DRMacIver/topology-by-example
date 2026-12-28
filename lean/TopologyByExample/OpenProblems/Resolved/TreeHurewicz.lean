/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeRecursion
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.TsabanSelection.Hulls
import TopologyByExample.OpenProblems.Resolved.SplitConstruction
import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.MetricSpace.Perfect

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
-/

public section

open Set Filter OnePoint Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

open SelectionPrinciples

/-- The set of points with a given value at a given coordinate is clopen. -/
theorem isClopen_value (n a : ℕ) : IsClopen {x : Point | x n = (a : Letter)} :=
  ⟨isClosed_singleton.preimage (f := fun x : Point ↦ x n) (continuous_apply n),
    (isOpen_letter a).preimage (f := fun x : Point ↦ x n) (continuous_apply n)⟩

/-- The space of sequences of letters embeds in the real line. -/
theorem exists_point_embedding : ∃ e : Point → ℝ, IsClosedEmbedding e := by
  classical
  obtain ⟨g, -, hg, hinj⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  let j (x : Point) (k : ℕ) : Bool := decide (x k.unpair.1 = (k.unpair.2 : Letter))
  have hj : Continuous j := by
    refine continuous_pi fun k ↦ ?_
    refine continuous_discrete_rng.mpr fun b ↦ ?_
    cases b with
    | true =>
      convert (isClopen_value k.unpair.1 k.unpair.2).isOpen using 1
      ext x
      simp [j]
    | false =>
      convert (isClopen_value k.unpair.1 k.unpair.2).compl.isOpen using 1
      ext x
      simp [j]
  have hji : Function.Injective j := by
    intro x y h
    have key (x y : Point) (h : j x = j y) (n a : ℕ) (hx : x n = (a : Letter)) : y n = a := by
      have := congrFun h (Nat.pair n a)
      simp only [j, Nat.unpair_pair, hx, decide_true] at this
      exact of_decide_eq_true this.symm
    funext n
    induction hx : x n using OnePoint.rec with
    | coe a => exact (key x y h n a hx).symm
    | infty =>
      induction hy : y n using OnePoint.rec with
      | coe a => exact hx.symm.trans (key y x h.symm n a hy)
      | infty => rfl
  exact ⟨g ∘ j, (hg.comp hj).isClosedEmbedding (hinj.comp hji)⟩

/-- The image of a set under an embedding is parametrized by the set. -/
theorem exists_code {e : Point → ℝ} (he : IsClosedEmbedding e) (B : Set Point) :
    ∃ r : ↥(e '' B) → Point, Continuous r ∧ (∀ z, r z ∈ B) ∧ (∀ z, e (r z) = z) ∧
      ∀ x ∈ B, ∃ z, r z = x := by
  choose r hr using fun z : ↥(e '' B) ↦ z.property
  have h1 : IsInducing r := (he.isInducing.of_comp_iff).mp <| by
    rw [show e ∘ r = Subtype.val from funext fun z ↦ (hr z).2]
    exact .subtypeVal
  exact ⟨r, h1.continuous, fun z ↦ (hr z).1, fun z ↦ (hr z).2, fun x hx ↦
    ⟨⟨e x, mem_image_of_mem e hx⟩, he.injective (hr _).2⟩⟩

theorem exists_enumeration (hCH : continuum.{0} = aleph 1) {ι : Type} [Nonempty ι]
    (hι : #ι ≤ continuum) : ∃ f : OmegaOne → ι, Function.Surjective f := by
  have h : #ι ≤ #OmegaOne := by
    rw [show #OmegaOne = aleph 1 by simp [OmegaOne]]
    exact hι.trans hCH.le
  obtain ⟨g⟩ := h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-- The point with one finite value. -/
def spike (n a : ℕ) : Point := fun i ↦ if i = n then (a : Letter) else ∞

theorem spike_eq_iff {n a i b : ℕ} : spike n a i = (b : Letter) ↔ i = n ∧ a = b := by
  by_cases h : i = n <;> simp [spike, h]

/-- Under the continuum hypothesis there is a hereditarily Hurewicz set of reals with a sequence of
countable clopen γ-covers from which no γ-cover can be selected. -/
theorem exists_hurewicz (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ, (∀ Y ⊆ X, IsHurewiczSpace Y) ∧ ∃ 𝒰 : ℕ → Set (Set X),
      (∀ n, 𝒰 n ∈ gammaCovers X ∧ (𝒰 n).Countable) ∧
        ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) → ¬IsGammaCover (range U) := by
  classical
  obtain ⟨e, he⟩ := exists_point_embedding
  obtain ⟨task, htask⟩ := exists_enumeration hCH (ι := (ℕ → Opens ℝ) × (ℕ → ℕ)) <| by
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ?_ (by simp)
    rw [← power_def, mk_nat, ← continuum_power_aleph0]
    exact power_le_power_right SplitPowers.mk_opens_le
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
    fun n A hA ↦ ⟨_, by rw [show A = Set.univ by simpa [Big] using hA]; exact mem_univ _, rfl⟩
  let X₀ : Set Point := range (fun p : ℕ × ℕ ↦ spike p.1 p.2) ∪ range x
  refine ⟨e '' X₀, fun Y hY ↦ ?_, ?_⟩
  · refine isHurewiczSpace_iff_hurewicz.mpr (hurewicz_of_sigmaCompact_between fun G hG hYG ↦ ?_)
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
    refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, countable_range _⟩, fun U hU hγ ↦ ?_⟩
    · refine range_mem_gammaCovers_of_eventually _
        (fun m ↦ (isClopen_value n m).compl.isOpen.preimage hr) (fun m h ↦ ?_) fun z ↦ ?_
      · obtain ⟨z, hz⟩ := hq n m
        exact (h ▸ mem_univ z : z ∈ V n m) (hz ▸ spike_eq_iff.mpr ⟨rfl, rfl⟩)
      · induction hz : r z n using OnePoint.rec with
        | infty => exact .of_forall fun m h ↦ OnePoint.infty_ne_coe m (hz.symm.trans h)
        | coe a =>
          filter_upwards [eventually_gt_atTop a] with m hm h
          exact hm.ne (OnePoint.coe_injective (hz.symm.trans h))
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
        rw [hz, hxb, show b = f n by simpa [ha] using hb]
      exact (hM h2).not_gt (by lia)

/-- Under the continuum hypothesis, not every hereditarily Hurewicz set of reals is hereditarily
`S₁(Γ, Γ)`. -/
theorem op2628 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesHereditarilyS1GammaGamma := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_hurewicz hCH
  obtain ⟨U, hU, hγ⟩ := h X hX X subset_rfl 𝒰 fun n ↦ (h𝒰 n).1
  exact hn U hU hγ.2

/-- Under the continuum hypothesis, not every hereditarily Hurewicz set of reals satisfies
`S₁(Γ, Γ)` for Borel covers. -/
theorem op1005 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesQN := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_hurewicz hCH
  obtain ⟨U, hU, hγ⟩ := h X hX 𝒰 fun n ↦ ⟨(h𝒰 n).1.2, (h𝒰 n).2, fun u hu _ ho _ _ ↦
    ho u ((h𝒰 n).1.1.isOpen u hu)⟩
  exact hn U hU hγ.1

end TopologyByExample.OpenProblems.Resolved.RichTrees
