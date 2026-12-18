/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp3279`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3279/Partition.lean
section _Consolidated_001

/-!
# Partitioning an open subset of the line at prescribed cuts

Successive finite sets of cuts yield nested interval partitions. Retain an interval as soon as
it lies in the open set. The only points that can be missed are cuts.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Topology Function
noncomputable section

private def cuts (e : ℕ → ℝ) (n : ℕ) : Finset ℝ :=
  (Finset.Iic n).image e

private theorem cuts_mono (e : ℕ → ℝ) : Monotone (cuts e) :=
  fun _ _ h ↦ Finset.image_subset_image (Finset.Iic_subset_Iic.mpr h)

private theorem mem_cuts (e : ℕ → ℝ) {i n : ℕ} (h : i ≤ n) : e i ∈ cuts e n :=
  Finset.mem_image_of_mem _ (Finset.mem_Iic.mpr h)

private structure Gap (s : Finset ℝ) (U : Set ℝ) (a b : ℝ) : Prop where
  left_mem : a ∈ s
  right_mem : b ∈ s
  lt : a < b
  avoids : ∀ t ∈ s, t ∉ Ioo a b
  inside : Ioo a b ⊆ U

private theorem Gap.nested {s t : Finset ℝ} {U : Set ℝ} {a b c d z : ℝ}
    (h : Gap s U a b) (k : Gap t U c d) (hst : s ⊆ t)
    (hz : z ∈ Ioo a b) (hz' : z ∈ Ioo c d) : a ≤ c ∧ d ≤ b := by
  constructor
  · by_contra! hh
    exact k.avoids a (hst h.left_mem) ⟨hh, hz.1.trans hz'.2⟩
  · by_contra! hh
    exact k.avoids b (hst h.right_mem) ⟨hz'.1.trans hz.2, hh⟩

private theorem exists_gap {s : Finset ℝ} {U : Set ℝ} {u v x : ℝ} (hu : u ∈ s)
    (hv : v ∈ s) (hx : x ∉ s) (huv : x ∈ Ioo u v) (hU : Ioo u v ⊆ U) :
    ∃ a b, Gap s U a b ∧ x ∈ Ioo a b := by
  classical
  let L := s.filter (· < x)
  let R := s.filter (x < ·)
  have hl : L.Nonempty := ⟨u, Finset.mem_filter.mpr ⟨hu, huv.1⟩⟩
  have hr : R.Nonempty := ⟨v, Finset.mem_filter.mpr ⟨hv, huv.2⟩⟩
  have ha := Finset.mem_filter.mp (L.max'_mem hl)
  have hb := Finset.mem_filter.mp (R.min'_mem hr)
  refine ⟨L.max' hl, R.min' hr, ⟨ha.1, hb.1, ha.2.trans hb.2, ?_, ?_⟩, ha.2, hb.2⟩
  · intro z hz hz'
    rcases lt_trichotomy z x with h | rfl | h
    · exact hz'.1.not_ge (L.le_max' z (Finset.mem_filter.mpr ⟨hz, h⟩))
    · exact hx hz
    · exact hz'.2.not_ge (R.min'_le z (Finset.mem_filter.mpr ⟨hz, h⟩))
  · exact (Ioo_subset_Ioo (L.le_max' u (Finset.mem_filter.mpr ⟨hu, huv.1⟩))
      (R.min'_le v (Finset.mem_filter.mpr ⟨hv, huv.2⟩))).trans hU

private def Selected (e : ℕ → ℝ) (U : Set ℝ) (n : ℕ) (a b : ℝ) : Prop :=
  Gap (cuts e n) U a b ∧ ∀ m < n, ∀ c d, Gap (cuts e m) U c d →
    Disjoint (Ioo a b) (Ioo c d)

private theorem exists_selected {e : ℕ → ℝ} (he : DenseRange e) {U : Set ℝ} (ho : IsOpen U)
    {x : ℝ} (hx : x ∈ U) (hx' : x ∉ range e) :
    ∃ n a b, Selected e U n a b ∧ x ∈ Ioo a b := by
  classical
  have hex : ∃ n, ∃ a b, Gap (cuts e n) U a b ∧ x ∈ Ioo a b := by
    obtain ⟨p, q, ⟨hpx, hxq⟩, hpq⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := he.exists_between hpx
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := he.exists_between hxq
    refine ⟨max i j, exists_gap (mem_cuts e (le_max_left i j))
      (mem_cuts e (le_max_right i j)) ?_ ⟨hi.2, hj.1⟩ ((Ioo_subset_Ioo hi.1.le hj.2.le).trans hpq)⟩
    rintro h
    obtain ⟨k, _, hk⟩ := Finset.mem_image.mp h
    exact hx' ⟨k, hk⟩
  obtain ⟨a, b, hab, hx''⟩ := Nat.find_spec hex
  refine ⟨Nat.find hex, a, b, ⟨hab, ?_⟩, hx''⟩
  intro m hm c d hcd
  apply disjoint_left.mpr
  intro z hz hz'
  have h := hcd.nested hab (cuts_mono e hm.le) hz' hz
  exact Nat.find_min hex hm ⟨c, d, hcd, Ioo_subset_Ioo h.1 h.2 hx''⟩

private theorem selected_disjoint {e : ℕ → ℝ} {U : Set ℝ} {n m : ℕ} {a b c d : ℝ}
    (h : Selected e U n a b) (k : Selected e U m c d) (hne : (a, b) ≠ (c, d)) :
    Disjoint (Ioo a b) (Ioo c d) := by
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · exact (k.2 _ hnm _ _ h.1).symm
  · apply disjoint_left.mpr
    intro z hz hz'
    have h₁ := h.1.nested k.1 (by rfl) hz hz'
    have h₂ := k.1.nested h.1 (by rfl) hz' hz
    exact hne (Prod.ext (le_antisymm h₁.1 h₂.1) (le_antisymm h₂.2 h₁.2))
  · exact h.2 _ hmn _ _ k.1

/-- An open real set partitions into bounded intervals off a countable dense set of allowed cuts.
Both endpoints belong to the prescribed dense set. -/
theorem exists_interval_partition {S U : Set ℝ} (hS : Dense S) (hU : IsOpen U) :
    ∃ (E : Set ℝ) (J : Set (ℝ × ℝ)), E.Countable ∧ E ⊆ S ∧ J.Countable ∧
      (∀ p ∈ J, p.1 ∈ E ∧ p.2 ∈ E ∧ p.1 < p.2 ∧ Ioo p.1 p.2 ⊆ U) ∧
      (∀ p ∈ J, ∀ q ∈ J, p ≠ q → Disjoint (Ioo p.1 p.2) (Ioo q.1 q.2)) ∧
      U \ E ⊆ ⋃ p ∈ J, Ioo p.1 p.2 := by
  classical
  obtain ⟨E, hES, hEc, hEd⟩ := hS.exists_countable_dense_subset
  obtain ⟨e, rfl⟩ := hEc.exists_eq_range hEd.nonempty
  let J : Set (ℝ × ℝ) := {p | ∃ n, Selected e U n p.1 p.2}
  have hends : ∀ p ∈ J, p.1 ∈ range e ∧ p.2 ∈ range e ∧ p.1 < p.2 ∧ Ioo p.1 p.2 ⊆ U := by
    rintro p ⟨n, h⟩
    have hs {a} (ha : a ∈ cuts e n) : a ∈ range e := by
      obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp ha
      exact mem_range_self k
    exact ⟨hs h.1.left_mem, hs h.1.right_mem, h.1.lt, h.1.inside⟩
  refine ⟨range e, J, hEc, hES, (hEc.prod hEc).mono (fun p hp ↦ ?_), hends, ?_, ?_⟩
  · exact ⟨(hends p hp).1, (hends p hp).2.1⟩
  · rintro p ⟨_, hp⟩ q ⟨_, hq⟩ hpq
    exact selected_disjoint hp hq hpq
  · rintro x ⟨hx, hx'⟩
    obtain ⟨n, a, b, h, hab⟩ := exists_selected hEd hU hx hx'
    exact mem_iUnion₂.mpr ⟨(a, b), ⟨n, h⟩, hab⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

end
end _Consolidated_001

-- Source: TbeOp3279/Packing.lean
section _Consolidated_002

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
    · simp only [he, sub_self, zero_mem, Std.le_refl, lt_self_iff_false, not_false_eq_true,
        Ioo_eq_empty, empty_subset, and_self, I]
    · obtain ⟨hl, hr, hlt, hsub⟩ := hends _ j.property
      simp only [I, he]
      exact ⟨hES hl, hES hr, hlt.le, hsub⟩
  have hId : Pairwise (fun n m ↦ Disjoint (I n) (I m)) := by
    intro n m hnm
    rcases hcases n with he | ⟨j, hj, he⟩
    · simp only [he, lt_self_iff_false, not_false_eq_true, Ioo_eq_empty, empty_disjoint, I]
    rcases hcases m with he' | ⟨k, hk, he'⟩
    · simp only [he', lt_self_iff_false, not_false_eq_true, Ioo_eq_empty, disjoint_empty, I]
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
  · simpa only [hij, Homeomorph.trans_apply] using iff_of_true ha hb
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

end
end _Consolidated_002

-- Source: TbeOp3279/Windows.lean
section _Consolidated_003

/-!
# Shrinking intervals with admissible cuts

Choose both endpoints outside the subgroup. One endpoint can move through an open interval
inside the transversal, so the amount of transversal inside the window can also avoid the group.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology
open scoped ENNReal
noncomputable section

/-- Length of the part of a real set between two cuts. -/
@[expose] def windowMass (U : Set ℝ) (l r : ℝ) := volume.real (U ∩ Ioc l r)

private theorem mass_split {U : Set ℝ} (ho : IsOpen U) {l m r : ℝ} (hl : l ≤ m) (hr : m ≤ r) :
    windowMass U l r = windowMass U l m + windowMass U m r := by
  simp only [windowMass, ← Ioc_union_Ioc_eq_Ioc hl hr, inter_union_distrib_left]
  apply measureReal_union
  · exact (Ioc_disjoint_Ioc_of_le le_rfl).mono inter_subset_right inter_subset_right
  · exact ho.measurableSet.inter measurableSet_Ioc
  · exact (measure_mono inter_subset_right).trans_lt (measure_Ioc_lt_top (μ := volume)) |>.ne
  · exact (measure_mono inter_subset_right).trans_lt (measure_Ioc_lt_top (μ := volume)) |>.ne

private theorem coset_between {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    (h : ℝ) {a b : ℝ} (hab : a < b) : ∃ x ∈ Ioo a b, x - h ∈ G := by
  obtain ⟨c, hc, hl, hr⟩ := hd.exists_between (sub_lt_sub_right hab h)
  exact ⟨c + h, ⟨by linarith, by linarith⟩, by simpa using hc⟩

private theorem two_cuts {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ} (hh : h ∉ G)
    {a b : ℝ} (hab : a < b) :
    ∃ c d, a < c ∧ c < d ∧ d < b ∧ c ∉ G ∧ d ∉ G ∧ d - c ∉ G := by
  obtain ⟨m, hm, hm'⟩ := exists_between hab
  obtain ⟨c, hc, hc'⟩ := coset_between hd h hm
  obtain ⟨d, hd₁, hd₂⟩ := coset_between hd (h / 2) hm'
  have half : h / 2 ∉ G := fun hmem ↦ hh (by
    convert G.add_mem hmem hmem using 1; ring)
  refine ⟨c, d, hc.1, hc.2.trans hd₁.1, hd₁.2, ?_, ?_, ?_⟩
  · intro hm
    exact hh (by simpa using G.sub_mem hm hc')
  · intro hm
    exact half (by simpa using G.sub_mem hm hd₂)
  · intro hm
    apply half
    convert G.sub_mem (G.sub_mem hd₂ hc') hm using 1; ring

/-- A bounded interval about zero whose endpoints and enclosed length avoid the subgroup. -/
structure CutWindow (G : AddSubgroup ℝ) (U : Set ℝ) where
  /-- Left endpoint. -/
  l : ℝ
  /-- Right endpoint. -/
  r : ℝ
  /-- The left endpoint is negative. -/
  neg : l < 0
  /-- The right endpoint is positive. -/
  pos : 0 < r
  /-- The left boundary misses the subgroup. -/
  left_out : l ∉ G
  /-- The right boundary misses the subgroup. -/
  right_out : r ∉ G
  /-- The corresponding cut on the positive half also misses the subgroup. -/
  mass_out : windowMass U l r ∉ G

private theorem mass_full {U : Set ℝ} {c d : ℝ} (hc : c ≤ d) (h : Ioc c d ⊆ U) :
    windowMass U c d = d - c := by
  rw [windowMass, inter_eq_right.mpr h, Real.volume_real_Ioc_of_le hc]

/-- Every sufficiently small neighborhood that meets the transversal contains a cut window. -/
theorem exists_cutWindow {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ} (hh : h ∉ G)
    {U : Set ℝ} (ho : IsOpen U) (h0 : 0 ∉ U) {ε : ℝ} (hε : 0 < ε)
    (hne : (U ∩ Ioo (-ε) ε).Nonempty) :
    ∃ w : CutWindow G U, -ε < w.l ∧ w.r < ε := by
  obtain ⟨x, hxu, hxl, hxr⟩ := hne
  rcases lt_or_gt_of_ne (show x ≠ 0 from fun he ↦ h0 (he ▸ hxu)) with hx | hx
  · have ho' := (ho.inter (isOpen_Ioo (a := -ε) (b := 0))).mem_nhds ⟨hxu, hxl, hx⟩
    obtain ⟨a, b, hxab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp ho'
    obtain ⟨c, d, ha, hcd, hb, hcG, hdG, hdiff⟩ := two_cuts hd hh (hxab.1.trans hxab.2)
    have hc := hsub (show c ∈ Ioo a b from ⟨ha, hcd.trans hb⟩)
    have hd' := hsub (show d ∈ Ioo a b from ⟨ha.trans hcd, hb⟩)
    obtain ⟨r, _, hr, hrs, hsr, hrG, _, _⟩ := two_cuts hd hh hε
    have he := mass_split ho hcd.le (hd'.2.2.trans hr).le
    rw [mass_full hcd.le (fun z hz ↦ (hsub ⟨ha.trans hz.1, hz.2.trans_lt hb⟩).1)] at he
    by_cases hm : windowMass U d r ∈ G
    · refine ⟨⟨c, r, hc.2.2, hr, hcG, hrG, fun hmem ↦ hdiff ?_⟩, hc.2.1, hrs.trans hsr⟩
      simpa only [he, add_sub_cancel_right] using G.sub_mem hmem hm
    · exact ⟨⟨d, r, hd'.2.2, hr, hdG, hrG, hm⟩, hd'.2.1, hrs.trans hsr⟩
  · have ho' := (ho.inter (isOpen_Ioo (a := 0) (b := ε))).mem_nhds ⟨hxu, hx, hxr⟩
    obtain ⟨a, b, hxab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp ho'
    obtain ⟨c, d, ha, hcd, hb, hcG, hdG, hdiff⟩ := two_cuts hd hh (hxab.1.trans hxab.2)
    have hc := hsub (show c ∈ Ioo a b from ⟨ha, hcd.trans hb⟩)
    have hd' := hsub (show d ∈ Ioo a b from ⟨ha.trans hcd, hb⟩)
    obtain ⟨l, _, hel, hlm, hm0, hlG, _, _⟩ := two_cuts hd hh (neg_lt_zero.mpr hε)
    have he := mass_split ho ((hlm.trans hm0).trans hc.2.1).le hcd.le
    rw [mass_full hcd.le (fun z hz ↦ (hsub ⟨ha.trans hz.1, hz.2.trans_lt hb⟩).1)] at he
    by_cases hm : windowMass U l c ∈ G
    · refine ⟨⟨l, d, hlm.trans hm0, hd'.2.1, hlG, hdG, fun hmem ↦ hdiff ?_⟩, hel, hd'.2.2⟩
      simpa only [he, add_sub_cancel_left] using G.sub_mem hmem hm
    · exact ⟨⟨l, c, hlm.trans hm0, hc.2.1, hlG, hcG, hm⟩, hel, hc.2.2⟩


namespace CutWindow

variable {G : AddSubgroup ℝ} {U : Set ℝ}

/-- The length cut on the positive half corresponding to this interval. -/
@[expose] def mass (w : CutWindow G U) : ℝ := windowMass U w.l w.r

/-- Each target cut is strictly positive. -/
theorem mass_pos (w : CutWindow G U) : 0 < w.mass :=
  lt_of_le_of_ne measureReal_nonneg fun he ↦ w.mass_out (show w.mass ∈ G from he ▸ G.zero_mem)

/-- The enclosed length is bounded by the width of the window. -/
theorem mass_le_width (w : CutWindow G U) : w.mass ≤ w.r - w.l :=
  (measureReal_mono inter_subset_right measure_Ioc_lt_top.ne).trans_eq
    (Real.volume_real_Ioc_of_le (w.neg.trans w.pos).le)

/-- Nested windows have ordered target cuts. -/
theorem mass_mono {v w : CutWindow G U} (hl : w.l ≤ v.l) (hr : v.r ≤ w.r) :
    v.mass ≤ w.mass :=
  measureReal_mono (inter_subset_inter_right U (Ioc_subset_Ioc hl hr))
    ((measure_mono inter_subset_right).trans_lt measure_Ioc_lt_top).ne

/-- Open annulus between two windows, within the open transversal. -/
@[expose] def shell (w v : CutWindow G U) : Set ℝ := (U ∩ Ioo w.l w.r) \ Icc v.l v.r

/-- The shell length equals the length of the matching positive interval. -/
theorem volume_shell (ho : IsOpen U) {w v : CutWindow G U} (hl : w.l ≤ v.l) (hr : v.r ≤ w.r) :
    volume (w.shell v) = volume (Ioo v.mass w.mass) := by
  have ha : U ∩ Ioc v.l v.r ⊆ U ∩ Ioc w.l w.r := inter_subset_inter_right U (Ioc_subset_Ioc hl hr)
  have hb : volume (U ∩ Ioc w.l w.r) ≠ ∞ :=
    ((measure_mono inter_subset_right).trans_lt measure_Ioc_lt_top).ne
  have hae : w.shell v =ᵐ[volume] ((U ∩ Ioc w.l w.r) \ (U ∩ Ioc v.l v.r)) := by
    filter_upwards [Ioo_ae_eq_Ioc (μ := volume) (a := w.l) (b := w.r),
      Ioo_ae_eq_Icc (μ := volume) (a := v.l) (b := v.r),
      Ioo_ae_eq_Ioc (μ := volume) (a := v.l) (b := v.r)] with x h₁ h₂ h₃
    change (x ∈ U ∧ x ∈ Ioo w.l w.r) ∧ x ∉ Icc v.l v.r ↔
      (x ∈ U ∧ x ∈ Ioc w.l w.r) ∧ x ∉ U ∩ Ioc v.l v.r
    simp only [mem_inter_iff, h₁, ← h₂, ← h₃]
    tauto
  rw [measure_congr hae, ← ofReal_measureReal
    ((measure_mono sdiff_subset).trans_lt hb.lt_top).ne,
    measureReal_sdiff ha (ho.measurableSet.inter measurableSet_Ioc) hb, Real.volume_Ioo]
  rfl

end CutWindow

/-- A strictly nested sequence of windows shrinking to zero, starting inside any prescribed
interval about zero. -/
theorem exists_shrinking_windows {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {h : ℝ}
    (hh : h ∉ G) {U : Set ℝ} (ho : IsOpen U) (h0 : 0 ∉ U)
    (hacc : ∀ ε > (0 : ℝ), (U ∩ Ioo (-ε) ε).Nonempty) {δ : ℝ} (hδ : 0 < δ) :
    ∃ w : ℕ → CutWindow G U,
      (-δ < (w 0).l ∧ (w 0).r < δ) ∧
      (∀ n, (w n).l < (w (n + 1)).l ∧ (w (n + 1)).r < (w n).r) ∧
      ∀ ε > (0 : ℝ), ∃ n, -ε < (w n).l ∧ (w n).r < ε := by
  have aux (ε : ℝ) (he : 0 < ε) := exists_cutWindow hd hh ho h0 he (hacc ε he)
  let rad (n : ℕ) (v : CutWindow G U) := min (min (-v.l) v.r) (1 / (n + 1 : ℝ))
  have hrad n (v : CutWindow G U) : 0 < rad n v :=
    lt_min (lt_min (neg_pos.mpr v.neg) v.pos) (by positivity)
  let w : ℕ → CutWindow G U :=
    Nat.rec (aux δ hδ).choose fun n v ↦ (aux (rad n v) (hrad n v)).choose
  have hnext n : -rad n (w n) < (w (n + 1)).l ∧ (w (n + 1)).r < rad n (w n) :=
    (aux _ (hrad n (w n))).choose_spec
  refine ⟨w, (aux δ hδ).choose_spec, ?_, ?_⟩
  · intro n
    have hl : rad n (w n) ≤ -(w n).l := (min_le_left _ _).trans (min_le_left _ _)
    have hr : rad n (w n) ≤ (w n).r := (min_le_left _ _).trans (min_le_right _ _)
    constructor <;> linarith [(hnext n).1, (hnext n).2]
  · intro ε he
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    have hle : rad n (w n) ≤ 1 / (n + 1 : ℝ) := min_le_right _ _
    refine ⟨n + 1, ?_, ?_⟩ <;> linarith [(hnext n).1, (hnext n).2]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

end
end _Consolidated_003

-- Source: TbeOp3279/Tail.lean
section _Consolidated_004

/-!
# Matching the unbounded end

If an open cover of a subgroup has finite total length, translating its far tail back gives
open representatives of the positive half-line of arbitrarily small length. Enlarging one by
an initial interval fills any prescribed finite length.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set MeasureTheory Topology Filter
open scoped ENNReal
noncomputable section

private theorem small_tail {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ)) {W : Set ℝ}
    (ho : IsOpen W) (hf : volume W ≠ ∞) (hc : ∀ x ∈ G, x ≠ 0 → x ∈ W)
    (a : ℝ) {v : ℝ≥0∞} (hv : 0 < v) :
    ∃ S : Set ℝ, IsOpen S ∧ S ⊆ Ioi a ∧ (∀ x ∈ G, a < x → x ∈ S) ∧ volume S < v := by
  let S (n : ℕ) := W ∩ Ioi (n : ℝ)
  have hempty : (⋂ n, S n) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hn⟩ := exists_nat_gt x
    exact hn.not_gt (mem_iInter.mp hx n).2
  have ht := tendsto_measure_iInter_atTop (μ := volume) (s := S)
    (fun _ ↦ (ho.inter (isOpen_Ioi' _)).measurableSet.nullMeasurableSet)
    (fun i j hij ↦ inter_subset_inter_right _ (Ioi_subset_Ioi (Nat.cast_le.mpr hij)))
    ⟨0, ((measure_mono inter_subset_left).trans_lt hf.lt_top).ne⟩
  rw [hempty, measure_empty] at ht
  obtain ⟨n, hn⟩ := (ht.eventually_lt_const hv).exists
  obtain ⟨b, hb, hb', _⟩ := hd.exists_between (show (n : ℝ) - a < n - a + 1 by linarith)
  let T := Ioi a ∩ (fun x : ℝ ↦ x + b) ⁻¹' S n
  refine ⟨T, isOpen_Ioi.inter ((ho.inter isOpen_Ioi).preimage (by fun_prop)),
    inter_subset_left, ?_, ?_⟩
  · intro x hx hax
    have hn' : (n : ℝ) < x + b := by linarith
    exact ⟨hax, hc _ (G.add_mem hx hb) (by linarith [Nat.cast_nonneg (α := ℝ) n]), hn'⟩
  · calc
      volume T ≤ volume ((fun x : ℝ ↦ x + b) ⁻¹' S n) := measure_mono inter_subset_right
      _ = volume (S n) := measure_preimage_add_right volume b _
      _ < v := hn

private theorem pad {S : Set ℝ} (hf : volume S ≠ ∞) (a : ℝ) {v : ℝ}
    (hv : volume.real S ≤ v) : ∃ t, volume.real (S ∪ Ioo a t) = v := by
  let f t := volume.real (S ∪ Ioo a t)
  have hfin t : volume (S ∪ Ioo a t) ≠ ∞ :=
    (measure_union_lt_top hf.lt_top measure_Ioo_lt_top).ne
  have mono : Monotone f := fun s t h ↦
    measureReal_mono (union_subset_union_right _ (Ioo_subset_Ioo le_rfl h)) (hfin t)
  have bound {s t : ℝ} (hst : s ≤ t) : f t ≤ f s + (t - s) := by
    have hs : S ∪ Ioo a t ⊆ (S ∪ Ioo a s) ∪ Icc s t := by
      rintro x (hx | hx)
      · exact Or.inl (Or.inl hx)
      · by_cases hh : x < s
        · exact Or.inl (Or.inr ⟨hx.1, hh⟩)
        · exact Or.inr ⟨le_of_not_gt hh, hx.2.le⟩
    calc
      f t ≤ volume.real ((S ∪ Ioo a s) ∪ Icc s t) :=
        measureReal_mono hs (measure_union_lt_top (hfin s).lt_top measure_Icc_lt_top).ne
      _ ≤ f s + volume.real (Icc s t) := measureReal_union_le _ _
      _ = _ := by rw [Real.volume_real_Icc_of_le hst]
  have hc : LipschitzWith 1 f := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    simp only [NNReal.coe_one, one_mul, Real.dist_eq]
    rcases le_total y x with h | h
    · rw [abs_of_nonneg (sub_nonneg.mpr (mono h)), abs_of_nonneg (sub_nonneg.mpr h)]
      linarith [bound h]
    · rw [abs_of_nonpos (sub_nonpos.mpr (mono h)), abs_of_nonpos (sub_nonpos.mpr h)]
      linarith [bound h]
  have hv' : 0 ≤ v := measureReal_nonneg.trans hv
  have hbig : v ≤ f (a + v) := by
    calc
      v = volume.real (Ioo a (a + v)) := by rw [Real.volume_real_Ioo]; simp only [
          add_sub_cancel_left, hv', sup_of_le_left]
      _ ≤ _ := measureReal_mono subset_union_right (hfin _)
  exact intermediate_value_univ a (a + v) hc.continuous ⟨by simpa [f] using hv, hbig⟩

/-- If the smaller transversal has at most the volume of the larger one, the exterior of a
window in the larger transversal has the same length as an open representative of a half-line.
Here the two transversals together cover the nonzero subgroup elements. -/
theorem exists_tail_representative {G : AddSubgroup ℝ} (hd : Dense (G : Set ℝ))
    {U V : Set ℝ} (hu : IsOpen U) (hv : IsOpen V) (hsize : volume V ≤ volume U)
    (hcov : ∀ x ∈ G, x ≠ 0 → x ∈ U ∪ V) (w : CutWindow G U)
    (hne : (U \ Icc w.l w.r).Nonempty) :
    ∃ T : Set ℝ, IsOpen T ∧ T ⊆ Ioi w.mass ∧ (∀ x ∈ G, w.mass < x → x ∈ T) ∧
      volume T = volume (U \ Icc w.l w.r) := by
  let O := U \ Icc w.l w.r
  by_cases hh : volume O = ∞
  · exact ⟨Ioi w.mass, isOpen_Ioi, Subset.rfl, fun _ _ hx ↦ hx, Real.volume_Ioi.trans hh.symm⟩
  have huf : volume U ≠ ∞ := by
    apply ne_top_of_le_ne_top (show volume (O ∪ Icc w.l w.r) ≠ ∞ from
      (measure_union_lt_top (lt_top_iff_ne_top.mpr hh) measure_Icc_lt_top).ne)
    exact measure_mono (show U ⊆ O ∪ Icc w.l w.r from fun x hx ↦ by
      by_cases hi : x ∈ Icc w.l w.r
      · exact Or.inr hi
      · exact Or.inl ⟨hx, hi⟩)
  have hwf := (measure_union_lt_top huf.lt_top (hsize.trans_lt huf.lt_top)).ne
  have hop : 0 < volume O := (hu.sdiff isClosed_Icc).measure_pos volume hne
  obtain ⟨S, hs, hSi, hSG, hsvol⟩ := small_tail hd (hu.union hv) hwf hcov w.mass hop
  have hsf := hsvol.ne_top
  obtain ⟨t, ht⟩ := pad hsf w.mass (ENNReal.toReal_mono hh hsvol.le)
  refine ⟨S ∪ Ioo w.mass t, hs.union isOpen_Ioo, union_subset hSi Ioo_subset_Ioi_self,
    fun x hx h ↦ Or.inl (hSG x hx h), ?_⟩
  rw [← ofReal_measureReal (measure_union_lt_top hsf.lt_top measure_Ioo_lt_top).ne, ht]
  exact ofReal_measureReal hh

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

end
end _Consolidated_004
