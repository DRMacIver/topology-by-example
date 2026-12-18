/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Data.Set.Finite.Lattice

/-!
# The cubical Menger curve

Subdivide each cube into twenty-seven cubes and keep the twenty in which at
most one coordinate is in the middle third. Every approximating set contains
all segments parallel to a coordinate axis whose other two coordinates lie
in the ternary Cantor set. In particular each smaller copy meets the outer
frame, giving connectedness at every stage and in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace MengerCurve

/-- The three-dimensional ambient space with its maximum metric. -/
abbrev Ambient := Fin 3 → ℝ

/-- The retained digits, with at most one coordinate equal to one. -/
abbrev Digit := {d : Fin 3 → Fin 3 // ∃ i, ∀ j, j ≠ i → d j ≠ 1}

/-- Rescale to a retained subcube. -/
def step (d : Digit) (x : Ambient) : Ambient := fun i ↦ ((d.val i).val + x i) / 3

/-- The nested sequence of cubical approximations. -/
def stage : ℕ → Set Ambient
  | 0 => Icc 0 1
  | n + 1 => ⋃ d : Digit, step d '' stage n

/-- The intersection of all the cubical approximations. -/
def carrier : Set Ambient := ⋂ n : ℕ, stage n

end MengerCurve

/-- The Menger curve in the unit cube. -/
abbrev MengerCurve : Type := MengerCurve.carrier

namespace MengerCurve

/-- Each of the twenty similarities is continuous. -/
theorem continuous_step (d : Digit) : Continuous (step d) :=
  continuous_pi fun i ↦ by unfold step; fun_prop

/-- The approximations form a decreasing sequence. -/
theorem stage_antitone : Antitone stage := by
  apply antitone_nat_of_succ_le
  intro n
  induction n with
  | zero =>
    change (⋃ d, step d '' stage 0) ⊆ Icc 0 1
    rw [iUnion_subset_iff]
    rintro d _ ⟨x, hx, rfl⟩
    change x ∈ Icc 0 1 at hx
    have h (i : Fin 3) : step d x i ∈ Icc (0 : ℝ) 1 := by
      have h₀ : 0 ≤ x i := hx.1 i
      have h₁ : x i ≤ 1 := hx.2 i
      have h₂ : ((d.val i).val : ℝ) ≤ 2 := by
        exact_mod_cast (show (d.val i).val ≤ 2 by omega)
      unfold step
      constructor <;> linarith [Nat.cast_nonneg (α := ℝ) (d.val i).val]
    exact ⟨fun i ↦ (h i).1, fun i ↦ (h i).2⟩
  | succ n ih =>
    change (⋃ d, step d '' stage (n + 1)) ⊆ (⋃ d, step d '' stage n)
    exact iUnion_mono fun _ ↦ image_mono ih

/-- The curve is contained in the unit cube. -/
theorem subset_cube : carrier ⊆ Icc 0 1 := iInter_subset stage 0

/-- Each retained copy is obtained by an injective map. -/
theorem step_injective (d : Digit) : Function.Injective (step d) := by
  intro x y h
  funext i
  have he := congrFun h i
  unfold step at he
  linarith

/-- The curve is the union of its twenty scaled copies. -/
theorem self_similar : carrier = ⋃ d : Digit, step d '' carrier := by
  have he : carrier = ⋂ n, stage (n + 1) := by
    exact Subset.antisymm (subset_iInter fun n ↦ iInter_subset stage _)
      (subset_iInter fun n ↦ (iInter_subset _ n).trans (stage_antitone (Nat.le_succ n)))
  refine he.trans ?_
  simp_rw [stage]
  rw [iInter_iUnion_of_antitone (s := fun d n ↦ step d '' stage n)
    (fun d _ _ h ↦ image_mono (stage_antitone h))]
  exact iUnion_congr fun d ↦ ((step_injective d).injOn.image_iInter_eq (s := stage)).symm

/-- The twenty similarities restrict to self-maps of the curve. -/
theorem step_mem (d : Digit) {x : Ambient} (hx : x ∈ carrier) : step d x ∈ carrier :=
  self_similar.ge (mem_iUnion.mpr ⟨d, mem_image_of_mem _ hx⟩)

/-- The unit cube has diameter one in the maximum metric. -/
theorem dist_cube {x y : Ambient} (hx : x ∈ carrier) (hy : y ∈ carrier) : dist x y ≤ 1 := by
  refine (dist_pi_le_iff zero_le_one).mpr fun i ↦ ?_
  have hx' : x i ∈ Icc (0 : ℝ) 1 := ⟨(subset_cube hx).1 i, (subset_cube hx).2 i⟩
  have hy' : y i ∈ Icc (0 : ℝ) 1 := ⟨(subset_cube hy).1 i, (subset_cube hy).2 i⟩
  rw [Real.dist_eq, abs_le]
  exact ⟨by linarith [hx'.1, hy'.2], by linarith [hx'.2, hy'.1]⟩

/-- Each similarity shrinks distances by a factor of three. -/
theorem dist_step (d : Digit) {n : ℕ} {x y : Ambient} (h : dist x y ≤ (1 / 3 : ℝ) ^ n) :
    dist (step d x) (step d y) ≤ (1 / 3 : ℝ) ^ (n + 1) := by
  refine (dist_pi_le_iff (by positivity)).mpr fun j ↦ ?_
  have h' := (dist_le_pi_dist x y j).trans h
  rw [Real.dist_eq] at h' ⊢
  change |step d x j - step d y j| ≤ _
  rw [show step d x j - step d y j = (x j - y j) / 3 by unfold step; ring,
    abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 3), pow_succ]
  linarith

/-- Every approximation is a finite union of compact cubes. -/
theorem compact_stage (n : ℕ) : IsCompact (stage n) := by
  induction n with
  | zero => exact isCompact_Icc
  | succ n ih =>
    rw [stage]
    exact isCompact_iUnion fun d ↦ ih.image (continuous_step d)

/-- The intersection of the approximations is compact. -/
theorem compact_carrier : IsCompact carrier :=
  (compact_stage 0).of_isClosed_subset (isClosed_iInter fun n ↦ (compact_stage n).isClosed)
    (iInter_subset stage 0)

instance : CompactSpace MengerCurve := isCompact_iff_compactSpace.mp compact_carrier

private theorem cantor_one : (1 : ℝ) ∈ cantorSet := by
  refine mem_iInter.mpr fun n ↦ ?_
  induction n with
  | zero => simp
  | succ n ih =>
    rw [preCantorSet_succ]
    exact .inr ⟨1, ih, by norm_num⟩

private theorem digit_exists {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) :
    ∃ (d : Fin 3) (y : ℝ), y ∈ Icc (0 : ℝ) 1 ∧ x = (d.val + y) / 3 := by
  obtain ⟨h₀, h₁⟩ := hx
  by_cases h : x ≤ 1 / 3
  · exact ⟨0, 3 * x, by constructor <;> linarith, by norm_num⟩
  by_cases h' : x ≤ 2 / 3
  · exact ⟨1, 3 * x - 1, by constructor <;> linarith, by norm_num⟩
  exact ⟨2, 3 * x - 2, by constructor <;> linarith, by norm_num⟩

/-- Segments parallel to a coordinate axis with Cantor coordinates on the other axes. -/
theorem line_mem (x : Ambient) (i : Fin 3) (hi : x i ∈ Icc (0 : ℝ) 1)
    (h : ∀ j, j ≠ i → x j ∈ cantorSet) : x ∈ carrier := by
  apply mem_iInter.mpr
  intro n
  induction n generalizing x with
  | zero =>
    have hx (j : Fin 3) : x j ∈ Icc (0 : ℝ) 1 := by
      by_cases hj : j = i
      · exact hj.symm ▸ hi
      exact cantorSet_subset_unitInterval (h _ hj)
    exact ⟨fun j ↦ (hx j).1, fun j ↦ (hx j).2⟩
  | succ n ih =>
    have hd (j : Fin 3) : ∃ (d : Fin 3) (y : ℝ), x j = (d.val + y) / 3 ∧
        y ∈ Icc (0 : ℝ) 1 ∧ (j ≠ i → d ≠ 1 ∧ y ∈ cantorSet) := by
      by_cases hj : j = i
      · subst j
        obtain ⟨d, y, hy, he⟩ := digit_exists hi
        exact ⟨d, y, he, hy, fun h ↦ (h rfl).elim⟩
      have hx := h j hj
      rw [cantorSet_eq_union_halves] at hx
      rcases hx with ⟨y, hy, he⟩ | ⟨y, hy, he⟩
      · exact ⟨0, y, by simpa using he.symm, cantorSet_subset_unitInterval hy,
          fun _ ↦ ⟨by decide, hy⟩⟩
      · exact ⟨2, y, by simpa using he.symm, cantorSet_subset_unitInterval hy,
          fun _ ↦ ⟨by decide, hy⟩⟩
    choose d y he hy hc using hd
    rw [stage]
    exact mem_iUnion.mpr ⟨⟨d, i, fun j hj ↦ (hc j hj).1⟩, y,
      ih y (hy _) (fun j hj ↦ (hc j hj).2), (funext he).symm⟩

/-- In particular, every edge of the original cube lies in the curve. -/
theorem edge_mem (x : Ambient) (i : Fin 3) (hi : x i ∈ Icc (0 : ℝ) 1)
    (h : ∀ j, j ≠ i → x j = 0 ∨ x j = 1) : x ∈ carrier :=
  line_mem x i hi fun j hj ↦ (h j hj).elim (fun e ↦ e.symm ▸ zero_mem_cantorSet)
    fun e ↦ e.symm ▸ cantor_one

/-- The origin survives every stage. -/
theorem zero_mem : (0 : Ambient) ∈ carrier :=
  edge_mem 0 0 ⟨le_rfl, zero_le_one⟩ fun _ _ ↦ .inl rfl

/-- The corner opposite the origin survives every stage. -/
theorem one_mem : (1 : Ambient) ∈ carrier :=
  edge_mem 1 0 ⟨zero_le_one, le_rfl⟩ fun _ _ ↦ .inr rfl

instance : Nontrivial MengerCurve :=
  ⟨⟨⟨0, zero_mem⟩, ⟨1, one_mem⟩, fun e ↦ zero_ne_one (congrArg Subtype.val e)⟩⟩

private theorem move {n : ℕ} {x y : Ambient} (i : Fin 3)
    (hx : x ∈ connectedComponentIn (stage n) 0) (hy : y i ∈ Icc (0 : ℝ) 1)
    (hc : ∀ j, j ≠ i → (x j = 0 ∨ x j = 1) ∧ x j = y j) :
    y ∈ connectedComponentIn (stage n) 0 := by
  let f : ℝ → Ambient := fun t j ↦ if j = i then t else x j
  have hf : Continuous f := continuous_pi fun j ↦ by
    by_cases h : j = i <;> simp [f, h, continuous_const, continuous_id']
  have hs : f '' Icc (0 : ℝ) 1 ⊆ stage n := by
    rintro _ ⟨t, ht, rfl⟩
    refine iInter_subset stage n (edge_mem _ i (by simpa [f] using ht) fun j hj ↦ ?_)
    simpa [f, hj] using (hc j hj).1
  have hb := (stage_antitone (Nat.zero_le n)) (connectedComponentIn_subset _ _ hx)
  change x ∈ Icc 0 1 at hb
  rw [connectedComponentIn_eq hx]
  refine (isPreconnected_Icc.image f hf.continuousOn).subset_connectedComponentIn
    ⟨x i, ⟨hb.1 i, hb.2 i⟩, ?_⟩ hs ⟨y i, hy, ?_⟩
  · funext j
    by_cases h : j = i <;> simp [f, h]
  · funext j
    by_cases h : j = i
    · simp [f, h]
    · simpa [f, h] using (hc j h).2

private theorem corner (n : ℕ) (x : Ambient) (h : ∀ i, x i = 0 ∨ x i = 1) :
    x ∈ connectedComponentIn (stage n) 0 := by
  suffices h' : ∀ s : Finset (Fin 3), ∀ y : Ambient, (∀ i, y i = 0 ∨ y i = 1) →
      (∀ i ∉ s, y i = 0) → y ∈ connectedComponentIn (stage n) 0 from
    h' Finset.univ x h (by simp)
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro y _ hy
    have he : y = 0 := funext fun i ↦ hy i (by simp)
    exact he.symm ▸ mem_connectedComponentIn (iInter_subset stage n zero_mem)
  | @insert i s hi ih =>
    intro y hy hs
    let z : Ambient := fun j ↦ if j = i then 0 else y j
    have hz : z ∈ connectedComponentIn (stage n) 0 := by
      apply ih
      · intro j
        by_cases he : j = i
        · exact .inl (ite_eq_left he)
        · simpa [z, he] using hy j
      · intro j hj
        by_cases he : j = i
        · exact ite_eq_left he
        simpa [z, he] using hs j (by simp [he, hj])
    refine move i hz ?_ fun j hj ↦ ?_
    · rcases hy i with h | h <;> simp [h]
    · simpa [z, hj] using hy j

/-- Every approximation is connected, since each of its twenty pieces meets an edge. -/
theorem preconnected_stage (n : ℕ) : IsPreconnected (stage n) := by
  induction n with
  | zero =>
    change IsPreconnected (Icc (0 : Ambient) 1)
    rw [← pi_univ_Icc]
    exact isPreconnected_univ_pi fun _ ↦ isPreconnected_Icc
  | succ n ih =>
    suffices hs : stage (n + 1) ⊆ connectedComponentIn (stage (n + 1)) 0 by
      have he := hs.antisymm (connectedComponentIn_subset _ _)
      rw [he]
      exact isPreconnected_connectedComponentIn
    change (⋃ d : Digit, step d '' stage n) ⊆ _
    apply iUnion_subset
    intro d
    obtain ⟨i, hi⟩ := d.property
    let x : Ambient := fun j ↦ if d.val j = 2 then 1 else 0
    have hc (j) : x j = 0 ∨ x j = 1 := by unfold x; split <;> simp
    have hx := connectedComponentIn_subset _ _ (corner n x hc)
    have ht : step d x ∈ connectedComponentIn (stage (n + 1)) 0 := by
      refine move i (corner _ x hc) ?_ fun j hj ↦ ⟨hc _, ?_⟩
      · have hstep : step d x ∈ stage (n + 1) :=
          mem_iUnion.mpr ⟨d, mem_image_of_mem _ hx⟩
        have hb : step d x ∈ Icc 0 1 := stage_antitone (Nat.zero_le _) hstep
        exact ⟨hb.1 i, hb.2 i⟩
      · have hne := hi j hj
        have h : d.val j = 0 ∨ d.val j = 2 := by omega
        rcases h with h | h <;> norm_num [x, step, h]
    rw [connectedComponentIn_eq ht]
    exact (ih.image _ (continuous_step d).continuousOn).subset_connectedComponentIn
      (mem_image_of_mem _ hx) (subset_iUnion (fun i ↦ step i '' stage n) d)

/-- The Menger curve is connected. -/
theorem preconnected_carrier : IsPreconnected carrier := by
  refine (isPreconnected_iff_subset_of_fully_disjoint_closed compact_carrier.isClosed).mpr ?_
  intro A B ha hb hc hd
  obtain ⟨U, V, hu, hv, hua, hvb, huv⟩ := normal_separation ha hb hd
  have hdir : Directed (· ⊇ ·) stage := fun m n ↦
    ⟨max m n, stage_antitone (le_max_left _ _), stage_antitone (le_max_right _ _)⟩
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hdir compact_stage
    (fun n ↦ (compact_stage n).isClosed)
    ((hu.union hv).mem_nhdsSet.mpr (hc.trans (union_subset_union hua hvb)))
  rcases isPreconnected_iff_subset_of_disjoint.mp (preconnected_stage i) U V hu hv hi
    (by rw [huv.inter_eq, inter_empty]) with h | h
  · exact Or.inl fun x hx ↦ (hc hx).resolve_right fun h' ↦
      huv.notMem_of_mem_left (h (mem_iInter.mp hx i)) (hvb h')
  · exact Or.inr fun x hx ↦ (hc hx).resolve_left fun h' ↦
      huv.notMem_of_mem_right (h (mem_iInter.mp hx i)) (hua h')

instance : PreconnectedSpace MengerCurve := Subtype.preconnectedSpace preconnected_carrier

private theorem small_pieces (n : ℕ) :
    ∃ (J : Type) (_ : Finite J) (P : J → Set Ambient), (⋃ i, P i) = carrier ∧
      ∀ i, IsCompact (P i) ∧ IsPreconnected (P i) ∧
        ∀ x ∈ P i, ∀ y ∈ P i, dist x y ≤ (1 / 3 : ℝ) ^ n := by
  induction n with
  | zero =>
    refine ⟨Unit, inferInstance, fun _ ↦ carrier, by ext; simp, fun _ ↦
      ⟨compact_carrier, preconnected_carrier, fun x hx y hy ↦ ?_⟩⟩
    rw [pow_zero]
    exact dist_cube hx hy
  | succ n ih =>
    obtain ⟨J, _, P, he, hp⟩ := ih
    refine ⟨Digit × J, inferInstance, fun p ↦ step p.1 '' P p.2, ?_, ?_⟩
    · rw [iUnion_prod']
      simp_rw [← image_iUnion, he]
      exact self_similar.symm
    · rintro ⟨d, i⟩
      obtain ⟨hc, hk, hd⟩ := hp i
      refine ⟨hc.image (continuous_step d), hk.image _ (continuous_step d).continuousOn, ?_⟩
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact dist_step _ (hd _ hx _ hy)

/-- The union of the small pieces containing a point is a connected neighbourhood. -/
instance : LocallyConnectedSpace MengerCurve := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨ε, hε, hu⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 3 : ℝ) < 1 by norm_num)
  obtain ⟨J, _, P, he, hp⟩ := small_pieces n
  let V := ⋃ i : {i // x.val ∈ P i}, P i
  let W := ⋃ i : {i // x.val ∉ P i}, P i
  have hv : V ⊆ carrier := iUnion_subset fun i ↦ (subset_iUnion _ i.val).trans he.le
  have hw : IsClosed W := isClosed_iUnion_of_finite fun i ↦ (hp i).1.isClosed
  have hx : x.val ∉ W := by
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact i.property hi
  refine ⟨Subtype.val ⁻¹' V, ?_, ?_, ?_⟩
  · apply Filter.mem_of_superset ((hw.isOpen_compl.preimage continuous_subtypeVal).mem_nhds hx)
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.ge y.property)
    have hxi : x.val ∈ P i := by_contra fun h ↦ hy (mem_iUnion.mpr ⟨⟨i, h⟩, hi⟩)
    exact mem_iUnion.mpr ⟨⟨i, hxi⟩, hi⟩
  · apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hv]
    exact isPreconnected_iUnion ⟨x.val, mem_iInter.mpr fun i ↦ i.property⟩ fun i ↦ (hp i).2.1
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y.val ∈ V from hy)
    exact hu (((hp i).2.2 _ hi _ i.property).trans_lt hn)

end MengerCurve

end TopologyByExample
