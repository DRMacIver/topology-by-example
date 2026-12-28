/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsSelection
public import TopologyByExample.OpenProblems.Resolved.CpRowsObstruction
public import TopologyByExample.Theorems.ConvergentFreeSequence

/-!
# Countable tightness from the absence of convergent free sequences

The union of the initial closures of a free sequence is countably compact.
Force cuts on this union, using initial segments and a varying evaluation
that distinguishes a point from the limit.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open Filter

variable {K X : Type} [TopologicalSpace K] [TopologicalSpace X]

private theorem small [LindelofSpace X] {v : OmegaOne → X → ℝ}
    (hv : ∀ a, Continuous (v a)) (ht : ∀ x, Tendsto (fun a ↦ v a x) atTop (𝓝 0)) :
    ∃ b, ∀ (x : X) (t : ℝ), 0 < t → ∃ a < b, v a x < t := by
  let U (n : ℕ) (a : OmegaOne) := {x | v a x < 1 / (n + 1 : ℝ)}
  have aux (n : ℕ) : ∃ A : Set OmegaOne, A.Countable ∧ ∀ x, ∃ a ∈ A, x ∈ U n a := by
    have cov : univ ⊆ ⋃ a, U n a := by
      intro x _
      obtain ⟨a, ha⟩ := ((ht x).eventually (gt_mem_nhds (Nat.one_div_pos_of_nat (n := n)))).exists
      exact mem_iUnion.mpr ⟨a, ha⟩
    obtain ⟨A, ha, hA⟩ := isLindelof_univ.elim_countable_subcover (U n)
      (fun a ↦ isOpen_lt (hv a) continuous_const) cov
    refine ⟨A, ha, fun x ↦ ?_⟩
    obtain ⟨a, haa, haa'⟩ := mem_iUnion₂.mp (hA (mem_univ x))
    exact ⟨a, haa, haa'⟩
  choose A ha hA using aux
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion ha)
  refine ⟨succ b, fun x t h ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt h
  obtain ⟨a, h', h''⟩ := hA n x
  exact ⟨a, (hb (mem_iUnion.mpr ⟨n, h'⟩)).trans_lt (lt_succ b), lt_trans h'' hn⟩

private theorem cuts [CountablyCompactSpace K] [LindelofSpace X] (h : SetTheory.PFA)
    (F : OmegaOne → Set K) (hm : Monotone F) (ho : ∀ a, IsOpen (F a))
    (hc : ∀ z, ∃ a, z ∈ F a) (hn : ∀ a, ∃ z, z ∉ F a)
    (v : K → X → ℝ) (hv : ∀ z, Continuous (v z)) (hv' : ∀ x, Continuous fun z ↦ v z x)
    (hp : ∀ z, ∃ x, 0 < v z x) (hnn : ∀ z x, 0 ≤ v z x)
    (ht : ∀ x, ∀ ε : ℝ, 0 < ε → ∃ a, ∀ z ∉ F a, v z x < ε) : False := by
  choose b hb using hc
  choose x hx using hp
  let U (z : K) := F (b z) ∩ {w | v z (x z) / 2 < v w (x z)}
  let V (z : K) := (F (b z))ᶜ
  have hu (z) : IsOpen (U z) := (ho _).inter (isOpen_lt continuous_const (hv' _))
  have hz (z) : z ∈ U z := ⟨hb z, half_lt_self (hx z)⟩
  have hfin (C : Set K) (hf : C.Finite) : ∃ w, ∀ z ∈ C, w ∈ V z := by
    obtain ⟨a, ha⟩ := (hf.image b).bddAbove
    obtain ⟨w, hw⟩ := hn a
    exact ⟨w, fun z h' he ↦ hw (hm (ha (mem_image_of_mem _ h')) he)⟩
  obtain ⟨w, hw⟩ := selection h U V hu hz (fun _ ↦ (ho _).isClosed_compl) hfin
  choose s he hl using hw
  have mono : StrictMono fun a ↦ b (s a) := by
    intro a d had
    by_contra! hle
    exact hl a a le_rfl (hm hle (he d a had).1)
  have close (t : X) (ε : ℝ) (hε : 0 < ε) : ∀ᶠ a in atTop, v (w a) t < ε := by
    obtain ⟨a, ha⟩ := ht t ε hε
    filter_upwards [eventually_ge_atTop a] with d hd
    exact ha _ fun h' ↦ hl a d hd (hm (mono.id_le a) h')
  have lim (t : X) : Tendsto (fun a ↦ v (w a) t) atTop (𝓝 0) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [close t ε hε] with a ha
    simpa [Real.dist_eq, abs_of_nonneg (hnn _ _)] using ha
  obtain ⟨a, ha⟩ := small (fun a ↦ hv (w a)) lim
  obtain ⟨d, hd, hd'⟩ := ha (x (s a)) _ (half_pos (hx _))
  exact hd'.not_ge (he a d hd).2.le

variable [CompactSpace K] [T2Space K] [LindelofSpace X]

/-- A separating family of continuous functions parametrized continuously
in the pointwise topology by a Lindelöf space forces countable tightness. -/
theorem tight (h : SetTheory.PFA) (f : K → X → ℝ)
    (hf : ∀ z, Continuous (f z)) (hf' : ∀ x, Continuous fun z ↦ f z x)
    (sep : Injective f) : CountablyTightSpace K := by
  by_contra hn
  have no : ¬ ∃ Y : Set K, IsClosed Y ∧ ∃ p : Y → OmegaOne → Bool,
      Continuous p ∧ Surjective p := by
    rintro ⟨Y, hy, p, hp, sp⟩
    have : CompactSpace Y := isCompact_iff_compactSpace.mp hy.isCompact
    refine BetaCp.no_cube hp sp (fun x y ↦ f y.val x)
      (fun x ↦ (hf' x).comp continuous_subtypeVal) (fun y ↦ hf _) ?_
    intro a b hab
    by_contra! he
    exact hab (Subtype.ext (sep (funext he)))
  obtain ⟨k, p, hk, lim⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn no
  let A (a : OmegaOne) := closure (k '' Iio a)
  let B (a : OmegaOne) := closure (k '' Ici a)
  let Y := ⋃ a, A a
  have hm : Monotone A := fun _ _ h' ↦ closure_mono (image_mono (Iio_subset_Iio h'))
  have split (a) : Y ⊆ A a ∪ B a := by
    refine iUnion_subset fun d ↦ closure_minimal ?_ (isClosed_closure.union isClosed_closure)
    rintro _ ⟨i, -, rfl⟩
    rcases lt_or_ge i a with hi | hi
    · exact Or.inl (subset_closure (mem_image_of_mem _ hi))
    · exact Or.inr (subset_closure (mem_image_of_mem _ hi))
  have ht (a) : p ∈ B a :=
    isClosed_closure.mem_of_tendsto lim <| (eventually_ge_atTop a).mono fun _ h' ↦
      subset_closure (mem_image_of_mem _ h')
  let F (a : OmegaOne) := (Subtype.val : Y → K) ⁻¹' A a
  have ho (a) : IsOpen (F a) := by
    have e : F a = (Subtype.val : Y → K) ⁻¹' (B a)ᶜ := by
      ext y
      exact ⟨fun hy ↦ disjoint_left.mp (hk a) hy,
        fun hy ↦ (split a y.prop).resolve_right hy⟩
    rw [e]
    exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  have : CountablyCompactSpace Y := by
    refine isCountablyCompact_iff_countablyCompactSpace.mp <|
      isCountablyCompact_iff_seq_clusterPt.mpr fun w hw ↦ ?_
    have h' (n : ℕ) : ∃ a, w n ∈ Y → w n ∈ A a := by
      by_cases hh : w n ∈ Y
      · obtain ⟨a, ha⟩ := mem_iUnion.mp hh
        exact ⟨a, fun _ ↦ ha⟩
      · exact ⟨⊥, fun h' ↦ (hh h').elim⟩
    choose c hc using h'
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    have he : ∀ᶠ n in atTop, w n ∈ A b :=
      hw.mono fun n h' ↦ hm (hb (mem_range_self n)) (hc n h')
    obtain ⟨z, hz, hw'⟩ :=
      (show IsCompact (A b) from isClosed_closure.isCompact).exists_mapClusterPt
        (tendsto_principal.mpr he)
    exact ⟨z, mem_iUnion.mpr ⟨b, hz⟩, hw'⟩
  let v (z : K) (x : X) := dist (f z x) (f p x)
  refine cuts h F (fun _ _ h' ↦ preimage_mono (hm h')) ho (fun z ↦ by
    obtain ⟨a, ha⟩ := mem_iUnion.mp z.prop
    exact ⟨a, ha⟩)
    (fun a ↦ ?_) (fun z ↦ v z.val) (fun z ↦ (hf _).dist (hf p))
    (fun x ↦ ((hf' x).comp continuous_subtypeVal).dist continuous_const) ?_
    (fun _ _ ↦ dist_nonneg) ?_
  · have h' : k a ∈ Y := mem_iUnion.mpr ⟨succ a, subset_closure (mem_image_of_mem _ (lt_succ a))⟩
    exact ⟨⟨k a, h'⟩, fun ha ↦ disjoint_left.mp (hk a) ha
      (subset_closure (mem_image_of_mem _ (mem_Ici.mpr le_rfl)))⟩
  · intro z
    by_contra! he
    have eq : z.val = p := sep (funext fun x ↦ dist_le_zero.mp (he x))
    obtain ⟨a, ha⟩ := mem_iUnion.mp z.prop
    exact disjoint_left.mp (hk a) ha (eq.symm ▸ ht a)
  · intro x ε hε
    have cv : Continuous fun z ↦ v z x := (hf' x).dist continuous_const
    have l : Tendsto (fun a ↦ v (k a) x) atTop (𝓝 0) := by
      simpa [Function.comp_def, v] using (cv.tendsto p).comp lim
    obtain ⟨a, ha⟩ := eventually_atTop.1 (l.eventually (gt_mem_nhds (half_pos hε)))
    refine ⟨a, fun z hz ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
    apply show B a ⊆ {w | v w x ≤ ε / 2} from closure_minimal
      (image_subset_iff.mpr fun i hi ↦ (ha i hi).le) (isClosed_le cv continuous_const)
    exact (split a z.prop).resolve_left hz

end TopologyByExample.OpenProblems.Resolved.SelectCp
