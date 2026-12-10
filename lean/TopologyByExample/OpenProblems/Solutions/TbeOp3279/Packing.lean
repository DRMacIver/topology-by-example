/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Partition
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Packing open intervals by translations in an additive subgroup

Two open real sets of the same length have homeomorphic traces on a dense proper additive
subgroup. Cut at a disjoint coset and line the pieces up starting at a point of that coset.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology Function
open scoped ENNReal
noncomputable section

private abbrev trace (G : AddSubgroup ℝ) (U : Set ℝ) : Set G := Subtype.val ⁻¹' U

private structure Blocks (G : AddSubgroup ℝ) (h : ℝ) (U : Set ℝ) where
  l : ℕ → ℝ
  r : ℕ → ℝ
  left_coset : ∀ n, l n - h ∈ G
  right_coset : ∀ n, r n - h ∈ G
  ordered : ∀ n, l n ≤ r n
  disjoint : Pairwise (fun n m ↦ Disjoint (Ioo (l n) (r n)) (Ioo (l m) (r m)))
  union_trace : (⋃ n, trace G (Ioo (l n) (r n))) = trace G U
  length : volume U = ∑' n, ENNReal.ofReal (r n - l n)

private theorem exists_blocks (G : AddSubgroup ℝ) (hd : Dense (G : Set ℝ)) {h : ℝ}
    (hh : h ∉ G) {U : Set ℝ} (ho : IsOpen U) : Nonempty (Blocks G h U) := by
  classical
  have hcos : Dense {x : ℝ | x - h ∈ G} := by
    apply dense_of_exists_between
    intro a b hab
    obtain ⟨c, hc, h₁, h₂⟩ := hd.exists_between (sub_lt_sub_right hab h)
    exact ⟨c + h, by simpa using hc, by linarith, by linarith⟩
  obtain ⟨E, J, hEc, hES, hJc, hends, hdis, hcover⟩ := exists_interval_partition hcos ho
  have : Countable J := hJc.to_subtype
  obtain ⟨num, hinj⟩ := Countable.exists_injective_nat J
  let p (n : ℕ) := if hn : n ∈ range num then hn.choose.val else (h, h)
  have hnum (j : J) : p (num j) = j.val := by
    simp only [p, dite_eq_left (mem_range_self j)]
    exact congrArg Subtype.val (hinj (mem_range_self j).choose_spec)
  have hcases (n : ℕ) : p n = (h, h) ∨ ∃ j : J, num j = n ∧ p n = j.val := by
    by_cases hn : n ∈ range num
    · exact Or.inr ⟨hn.choose, hn.choose_spec, by simp only [p, dite_eq_left hn]⟩
    · exact Or.inl (by simp only [p, dite_eq_right hn])
  let I (n : ℕ) := Ioo (p n).1 (p n).2
  have hI (n : ℕ) : (p n).1 - h ∈ G ∧ (p n).2 - h ∈ G ∧
      (p n).1 ≤ (p n).2 ∧ I n ⊆ U := by
    rcases hcases n with he | ⟨j, _, he⟩
    · simp [I, he]
    · obtain ⟨hl, hr, hlt, hsub⟩ := hends _ j.property
      simp only [I, he]
      exact ⟨hES hl, hES hr, hlt.le, hsub⟩
  have hId : Pairwise (fun n m ↦ Disjoint (I n) (I m)) := by
    intro n m hnm
    rcases hcases n with he | ⟨j, hj, he⟩
    · simp [I, he]
    rcases hcases m with he' | ⟨k, hk, he'⟩
    · simp [I, he']
    simp only [I, he, he']
    apply hdis _ j.property _ k.property
    exact fun hval ↦ hnm (hj.symm.trans ((congrArg num (Subtype.ext hval)).trans hk))
  have hunion : (⋃ n, I n) ⊆ U := iUnion_subset fun n ↦ (hI n).2.2.2
  have hdiff : U \ E ⊆ ⋃ n, I n := by
    intro x hx
    obtain ⟨j, hj, hmem⟩ := mem_iUnion₂.mp (hcover hx)
    exact mem_iUnion.mpr ⟨num ⟨j, hj⟩, by simpa only [I, hnum] using hmem⟩
  refine ⟨⟨_, _, fun n ↦ (hI n).1, fun n ↦ (hI n).2.1, fun n ↦ (hI n).2.2.1, hId, ?_, ?_⟩⟩
  · rw [← preimage_iUnion]
    apply Subset.antisymm (preimage_mono hunion)
    intro x hx
    exact hdiff ⟨hx, fun hxE ↦ hh (by simpa using G.sub_mem x.property (hES hxE))⟩
  · calc
      volume U = volume (⋃ n, I n) := by
        apply le_antisymm _ (measure_mono hunion)
        calc
          volume U ≤ volume ((⋃ n, I n) ∪ E) := measure_mono fun x hx ↦ by
            by_cases hxE : x ∈ E
            · exact Or.inr hxE
            · exact Or.inl (hdiff ⟨hx, hxE⟩)
          _ ≤ _ := (measure_union_le _ _).trans (by simp [hEc.measure_zero volume])
      _ = _ := by
        rw [measure_iUnion hId (fun _ ↦ measurableSet_Ioo)]
        simp only [I, Real.volume_Ioo]

private def start {G : AddSubgroup ℝ} {h : ℝ} {U : Set ℝ} (B : Blocks G h U) (n : ℕ) : ℝ :=
  h + ∑ k ∈ Finset.range n, (B.r k - B.l k)

private theorem start_succ {G : AddSubgroup ℝ} {h : ℝ} {U : Set ℝ} (B : Blocks G h U) (n : ℕ) :
    start B (n + 1) = start B n + (B.r n - B.l n) := by
  simp only [start, Finset.sum_range_succ, add_assoc]

private theorem start_mono {G : AddSubgroup ℝ} {h : ℝ} {U : Set ℝ} (B : Blocks G h U) :
    Monotone (start B) := monotone_nat_of_le_succ fun n ↦ by
  rw [start_succ]
  linarith [B.ordered n]

private theorem start_mem {G : AddSubgroup ℝ} {h : ℝ} {U : Set ℝ} (B : Blocks G h U) (n : ℕ) :
    start B n - h ∈ G := by
  simp only [start, add_sub_cancel_left]
  apply G.sum_mem
  intro k _
  simpa using G.sub_mem (B.right_coset k) (B.left_coset k)

private theorem end_union {G : AddSubgroup ℝ} {h : ℝ} (hh : h ∉ G) {U : Set ℝ}
    (B : Blocks G h U) : (⋃ n, trace G (Ioo (start B n) (start B (n + 1)))) =
    {x : G | h < x.val ∧ ENNReal.ofReal (x.val - h) < volume U} := by
  have he : volume U = ⨆ n, ENNReal.ofReal (start B n - h) := by
    rw [B.length, ENNReal.tsum_eq_iSup_nat]
    congr 1
    funext n
    simp only [start, add_sub_cancel_left,
      ENNReal.ofReal_sum_of_nonneg (fun k _ ↦ sub_nonneg.mpr (B.ordered k))]
  ext x
  rw [mem_iUnion]
  change (∃ n, start B n < x.val ∧ x.val < start B (n + 1)) ↔ _
  constructor
  · rintro ⟨n, hl, hr⟩
    have hle : h ≤ start B n := by simpa [start] using start_mono B (Nat.zero_le n)
    refine ⟨hle.trans_lt hl, ?_⟩
    rw [he]
    apply lt_of_lt_of_le _ (le_iSup _ (n + 1))
    exact (ENNReal.ofReal_lt_ofReal_iff (by linarith)).mpr (by linarith)
  · rintro ⟨hl, hr⟩
    rw [he, lt_iSup_iff] at hr
    have hex : ∃ n, x.val < start B n := by
      obtain ⟨n, hn⟩ := hr
      exact ⟨n, by linarith [(ENNReal.ofReal_lt_ofReal_iff'.mp hn).1]⟩
    have hn := Nat.find_spec hex
    generalize hm : Nat.find hex = m at hn
    cases m with
    | zero => simp [start] at hn; linarith
    | succ n =>
      refine ⟨n, lt_of_le_of_ne (le_of_not_gt (Nat.find_min hex (by omega))) ?_, hn⟩
      intro heq
      exact hh (by simpa [← heq] using G.sub_mem x.property (start_mem B n))


/-- Homeomorphisms on matching disjoint open partitions glue, preserving the part index. -/
theorem glue_open_parts {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (A : ι → Set X) (B : ι → Set Y) (hA : ∀ i, IsOpen (A i)) (hB : ∀ i, IsOpen (B i))
    (hdA : Pairwise (fun i j ↦ Disjoint (A i) (A j)))
    (hdB : Pairwise (fun i j ↦ Disjoint (B i) (B j))) (E : ∀ i, A i ≃ₜ B i)
    {S : Set X} {T : Set Y} (hS : (⋃ i, A i) = S) (hT : (⋃ i, B i) = T) :
    ∃ e : S ≃ₜ T, ∀ (x : S) i, x.val ∈ A i ↔ (e x).val ∈ B i := by
  subst S T
  let ea := Homeomorph.Set.iUnion (fun i ↦
    ⟨A i, (hA i).mem_nhdsSet_self, fun _ hij ↦ hdA hij.symm⟩)
  let eb := Homeomorph.Set.iUnion (fun i ↦
    ⟨B i, (hB i).mem_nhdsSet_self, fun _ hij ↦ hdB hij.symm⟩)
  let F : ((i : ι) × A i) → ((i : ι) × B i) := Sigma.map id fun i ↦ (E i : A i → B i)
  have hF : IsHomeomorph F := IsHomeomorph.sigmaMap bijective_id (fun i ↦ (E i).isHomeomorph)
  let ef := hF.homeomorph F
  refine ⟨ea.trans (ef.trans eb.symm), ?_⟩
  intro x i
  let j := (ea x).1
  have ha : x.val ∈ A j := by
    simpa [ea, j] using (ea x).2.property
  have hb : ((ea.trans (ef.trans eb.symm)) x).val ∈ B j := by
    change (eb.symm (ef (ea x))).val ∈ B j
    rw [show (eb.symm (ef (ea x))).val = (ef (ea x)).2.val from
      Homeomorph.Set.iUnion_symm_apply_coe _ _]
    exact (E j (ea x).2).property
  by_cases hij : i = j
  · simpa [hij] using iff_of_true ha hb
  · exact iff_of_false ((hdA hij).notMem_of_mem_right ha) ((hdB hij).notMem_of_mem_right hb)

private theorem packed {G : AddSubgroup ℝ} {h : ℝ} (hh : h ∉ G) {U : Set ℝ}
    (B : Blocks G h U) : Nonempty ((trace G U) ≃ₜ
    {x : G | h < x.val ∧ ENNReal.ofReal (x.val - h) < volume U}) := by
  let A n := trace G (Ioo (B.l n) (B.r n))
  let C n := trace G (Ioo (start B n) (start B (n + 1)))
  have hC : Pairwise (fun n m ↦ Disjoint (C n) (C m)) := by
    intro n m hnm
    apply disjoint_left.mpr
    intro x hx hy
    rcases lt_or_gt_of_ne hnm with hlt | hlt
    · exact hx.2.not_ge ((start_mono B hlt).trans hy.1.le)
    · exact hy.2.not_ge ((start_mono B hlt).trans hx.1.le)
  have H (n : ℕ) : Nonempty (A n ≃ₜ C n) := by
    let shift : G := ⟨start B n - B.l n, by
      simpa using G.sub_mem (start_mem B n) (B.left_coset n)⟩
    let e := Homeomorph.addRight shift
    have he (x : G) : (e x).val = x.val + (start B n - B.l n) := rfl
    have hiff (x : G) : e x ∈ C n ↔ x ∈ A n := by
      change (start B n < (e x).val ∧ (e x).val < start B (n + 1)) ↔ _
      rw [he, start_succ]
      change _ ↔ B.l n < x.val ∧ x.val < B.r n
      constructor <;> rintro ⟨hl, hr⟩ <;> constructor <;> linarith
    have him : e '' A n = C n := by
      ext y
      obtain ⟨x, rfl⟩ := e.surjective y
      rw [e.injective.mem_set_image]
      exact (hiff x).symm
    exact ⟨(e.image (A n)).trans (Homeomorph.setCongr him)⟩
  obtain ⟨e, _⟩ := glue_open_parts A C (fun _ ↦ isOpen_Ioo.preimage continuous_subtypeVal)
    (fun _ ↦ isOpen_Ioo.preimage continuous_subtypeVal)
    (fun _ _ hnm ↦ (B.disjoint hnm).preimage Subtype.val) hC (fun n ↦ (H n).some)
    B.union_trace (end_union hh B)
  exact ⟨e⟩

/-- Equal-length open real sets have homeomorphic traces on any dense proper additive subgroup.
The translations on the pieces are by elements of the subgroup. -/
theorem homeomorphic_traces_of_volume_eq {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    {h : ℝ} (hh : h ∉ G) {U V : Set ℝ} (hU : IsOpen U) (hV : IsOpen V)
    (hv : volume U = volume V) :
    Nonempty ((Subtype.val ⁻¹' U : Set G) ≃ₜ (Subtype.val ⁻¹' V : Set G)) := by
  obtain ⟨b⟩ := exists_blocks G hd hh hU
  obtain ⟨c⟩ := exists_blocks G hd hh hV
  obtain ⟨e⟩ := packed hh b
  obtain ⟨f⟩ := packed hh c
  exact ⟨e.trans ((Homeomorph.setCongr (by rw [hv])).trans f.symm)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

