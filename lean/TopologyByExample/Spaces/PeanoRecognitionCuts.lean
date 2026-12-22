/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionCutPoints
import all TopologyByExample.Spaces.MengerRecognitionProperties
import all TopologyByExample.Spaces.MengerRecognition
import TopologyByExample.Theorems.SparseTwin004

/-!
# Local connectivity after countable deletions from the Menger curve

At each level the union of the pieces containing a point is a neighbourhood of it.
Any two such pieces meet in an uncountable set arbitrarily close to that point.
Thus these neighbourhoods remain connected after any countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Function

namespace TopologyByExample.MengerCurve

private def cell (d : Digit) : C(MengerCurve, MengerCurve) :=
  ⟨_, ((continuous_step d).comp continuous_subtypeVal).subtype_mk fun x ↦ step_mem d x.property⟩

private theorem cell_injective (d : Digit) : Injective (cell d) :=
  fun _ _ he ↦ Subtype.ext (step_injective d (congrArg Subtype.val he))

private theorem covered (x : MengerCurve) : ∃ d, x ∈ range (cell d) := by
  obtain ⟨d, y, hy, he⟩ := mem_iUnion.mp (self_similar.le x.property)
  exact ⟨d, ⟨y, hy⟩, Subtype.ext he⟩

private theorem replace_stage (n : ℕ) {x y : Ambient} (hx : x ∈ stage n)
    (hy : ∀ i, y i = x i ∨ y i ∈ cantorSet) : y ∈ stage n := by
  induction n generalizing x y with
  | zero =>
    change x ∈ Icc 0 1 at hx
    have h (j) : y j ∈ Icc (0 : ℝ) 1 := by
      rcases hy j with he | h
      · rw [he]
        exact ⟨hx.1 j, hx.2 j⟩
      · exact cantorSet_subset_unitInterval h
    exact ⟨fun j ↦ (h j).1, fun j ↦ (h j).2⟩
  | succ n ih =>
    rw [stage] at hx ⊢
    obtain ⟨d, a, ha, rfl⟩ := mem_iUnion.mp hx
    have h (i) : ∃ (k : Fin 3) (t : ℝ), y i = (k.val + t) / 3 ∧
        (t = a i ∨ t ∈ cantorSet) ∧ (d.val i ≠ 1 → k ≠ 1) := by
      rcases hy i with he | h
      · exact ⟨d.val i, a i, he, .inl rfl, id⟩
      rw [cantorSet_eq_union_halves] at h
      rcases h with ⟨t, ht, he⟩ | ⟨t, ht, he⟩
      · exact ⟨0, t, by simpa using he.symm, .inr ht, fun _ ↦ by decide⟩
      · exact ⟨2, t, by simpa using he.symm, .inr ht, fun _ ↦ by decide⟩
    choose k z h₁ h₂ h₃ using h
    obtain ⟨j, hj⟩ := d.property
    exact mem_iUnion.mpr ⟨⟨k, j, fun i hi ↦ h₃ i (hj i hi)⟩, z, ih ha h₂, (funext h₁).symm⟩

private theorem replace_mem {x y : Ambient} (hx : x ∈ carrier)
    (hy : ∀ i, y i = x i ∨ y i ∈ cantorSet) : y ∈ carrier :=
  mem_iInter.mpr fun n ↦ replace_stage n (mem_iInter.mp hx n) hy

private theorem vary_one (n : ℕ) (x : MengerCurve) (i : Fin 3)
    {D : Set ℝ} (hd : D.Countable) :
    ∃ y : MengerCurve, y.val i ∉ D ∧ (∀ j, j ≠ i → y.val j = x.val j) ∧
      dist y x ≤ (1 / 3 : ℝ) ^ n := by
  induction n generalizing x D with
  | zero =>
    obtain ⟨t, ht, hn⟩ := not_subset.mp (show ¬cantorSet ⊆ D from
      fun hs ↦ cantor_uncountable (hd.mono hs))
    let z : Ambient := update x.val i t
    have hz : z ∈ carrier := by
      refine replace_mem x.property fun j ↦ ?_
      by_cases h : j = i
      · exact .inr (by simpa [h, z] using ht)
      · exact .inl (update_of_ne h _ _)
    refine ⟨⟨z, hz⟩, ?_, fun j hj ↦ update_of_ne hj _ _, ?_⟩
    · change z i ∉ D
      simpa [z] using hn
    · rw [pow_zero]
      exact dist_cube hz x.property
  | succ n ih =>
    obtain ⟨d, z, rfl⟩ := covered x
    obtain ⟨y, hy, he, hdist⟩ := ih z (hd.image (fun t ↦ 3 * t - (d.val i).val))
    refine ⟨cell d y, fun h ↦ hy ⟨_, h, ?_⟩, ?_, dist_step d hdist⟩
    · change 3 * step d y.val i - _ = _
      unfold step
      ring
    · intro j hj
      change step d y.val j = step d z.val j
      simp only [step, he j hj]

private theorem overlap_digit {d e : Digit} {x y : MengerCurve} (h : cell d x = cell e y)
    (i : Fin 3) : (d.val i = e.val i ∧ x.val i = y.val i) ∨
      ((d.val i = 1 ∨ e.val i = 1) ∧ y.val i ∈ cantorSet) := by
  have he : step d x.val i = step e y.val i :=
    congrArg (fun z : MengerCurve ↦ z.val i) h
  unfold step at he
  have hx : x.val i ∈ Icc (0 : ℝ) 1 := ⟨(subset_cube x.property).1 i, (subset_cube x.property).2 i⟩
  have hy : y.val i ∈ Icc (0 : ℝ) 1 := ⟨(subset_cube y.property).1 i, (subset_cube y.property).2 i⟩
  rcases lt_trichotomy (d.val i).val (e.val i).val with hl | hl | hl
  · have hr : ((d.val i).val : ℝ) + 1 ≤ (e.val i).val := by exact_mod_cast hl
    have heq : (e.val i).val ≤ (d.val i).val + 1 := by
      exact_mod_cast (show ((e.val i).val : ℝ) ≤ (d.val i).val + 1 by linarith [hx.2, hy.1])
    exact .inr ⟨by omega, (show y.val i = 0 by linarith [hx.2, hy.1]).symm ▸ zero_mem_cantorSet⟩
  · rw [hl] at he
    exact .inl ⟨Fin.ext hl, by linarith⟩
  · have hr : ((e.val i).val : ℝ) + 1 ≤ (d.val i).val := by exact_mod_cast hl
    have heq : (d.val i).val ≤ (e.val i).val + 1 := by
      exact_mod_cast (show ((d.val i).val : ℝ) ≤ (e.val i).val + 1 by linarith [hx.1, hy.2])
    exact .inr ⟨by omega, (show y.val i = 1 by linarith [hx.1, hy.2]).symm ▸ cantor_one⟩

private theorem punctured_overlap {d e : Digit} {x y : MengerCurve}
    (h : cell d x = cell e y) {U V : Set MengerCurve} (hu : U ∈ 𝓝 x) (hv : V ∈ 𝓝 y)
    {D : Set MengerCurve} (hd : D.Countable) :
    ((cell d '' U \ D) ∩ (cell e '' V \ D)).Nonempty := by
  obtain ⟨a, ha⟩ := d.property
  obtain ⟨b, hb⟩ := e.property
  obtain ⟨i, hi, hj⟩ := Fin.exists_ne_and_ne_of_two_lt a b (by decide)
  obtain ⟨he, he'⟩ := (overlap_digit h i).resolve_right (fun hr ↦
    hr.1.elim (ha _ hi) (hb _ hj))
  obtain ⟨r, hr, hru⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨s, hs, hsv⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (lt_min hr hs) (show (1 / 3 : ℝ) < 1 by norm_num)
  let f (z : MengerCurve) := 3 * z.val i - (d.val i).val
  obtain ⟨z, hz, hz', hd'⟩ := vary_one n x i (hd.image f)
  let w := update y.val i (z.val i)
  have hw : w ∈ carrier := by
    refine replace_mem z.property fun j ↦ ?_
    by_cases hji : j = i
    · exact .inl (by simp [w, hji])
    rw [show w j = y.val j from update_of_ne hji _ _, hz' j hji]
    exact (overlap_digit h j).imp (fun h ↦ h.2.symm) (fun h ↦ h.2)
  have hw' : dist w y.val ≤ (1 / 3 : ℝ) ^ n := by
    refine (dist_pi_le_iff (by positivity)).mpr fun j ↦ ?_
    by_cases hji : j = i
    · rw [hji, ← he', show w i = z.val i from update_self _ _ _]
      exact (dist_le_pi_dist z.val x.val i).trans hd'
    rw [show w j = y.val j from update_of_ne hji _ _, dist_self]
    positivity
  have hne : cell d z ∉ D := by
    intro ht
    apply hz
    refine ⟨_, ht, ?_⟩
    change 3 * step d z.val i - _ = _
    unfold step
    ring
  refine ⟨cell d z, ⟨mem_image_of_mem _ (hru (hd'.trans_lt (lt_min_iff.mp hn).1)), hne⟩,
    ⟨⟨⟨w, hw⟩, hsv (hw'.trans_lt (lt_min_iff.mp hn).2), ?_⟩, hne⟩⟩
  apply Subtype.ext
  funext j
  change step e w j = step d z.val j
  by_cases hji : j = i
  · simp [step, hji, w, he]
  have hij : step e y.val j = step d x.val j :=
    congrArg (fun z : MengerCurve ↦ z.val j) h.symm
  simpa [step, w, hji, hz' j hji] using hij

private theorem cell_neighbourhood {x : MengerCurve} {V : Set MengerCurve}
    (h : ∀ d z, cell d z = x → cell d ⁻¹' V ∈ 𝓝 z) : V ∈ 𝓝 x := by
  let bad d := (interior (cell d ⁻¹' V))ᶜ
  let B := ⋃ d, cell d '' bad d
  have hb : IsClosed B := isClosed_iUnion_of_finite fun d ↦
    (isOpen_interior.isClosed_compl.isCompact.image (cell d).continuous).isClosed
  have hx : x ∉ B := by
    intro hx
    obtain ⟨d, z, hz, he⟩ := mem_iUnion.mp hx
    exact hz (mem_interior_iff_mem_nhds.mpr (h d z he))
  refine Filter.mem_of_superset (hb.isOpen_compl.mem_nhds hx) ?_
  intro y hy
  obtain ⟨d, z, rfl⟩ := covered y
  have hz : z ∈ interior (cell d ⁻¹' V) := by_contra fun h ↦
    hy (mem_iUnion.mpr ⟨d, z, h, rfl⟩)
  exact (show z ∈ cell d ⁻¹' V from interior_subset hz)

private theorem small_connected (x : MengerCurve) (n : ℕ) :
    ∃ V ∈ 𝓝 x, (∀ y ∈ V, dist y x ≤ (1 / 3 : ℝ) ^ n) ∧
      ∀ D : Set MengerCurve, D.Countable → IsPreconnected (V \ D) := by
  induction n generalizing x with
  | zero =>
    refine ⟨univ, Filter.univ_mem, fun y _ ↦ ?_, fun D hd ↦ ?_⟩
    · rw [pow_zero]
      exact dist_cube y.property x.property
    · rw [← compl_eq_univ_sdiff]
      exact countable_deletion hd
  | succ n ih =>
    let J := {d : Digit // x ∈ range (cell d)}
    choose z hz using fun d : J ↦ d.property
    choose U hu hd hp using fun d : J ↦ ih (z d)
    let V := ⋃ d : J, cell d '' U d
    refine ⟨V, cell_neighbourhood ?_, ?_, ?_⟩
    · intro d t ht
      let j : J := ⟨d, t, ht⟩
      have he : z j = t := cell_injective d ((hz j).trans ht.symm)
      rw [← he]
      exact Filter.mem_of_superset (hu j) fun a ha ↦
        mem_iUnion.mpr ⟨j, a, ha, rfl⟩
    · intro y hy
      obtain ⟨d, t, ht, rfl⟩ := mem_iUnion.mp hy
      have h : dist (cell d t) (cell d (z d)) ≤ (1 / 3 : ℝ) ^ (n + 1) := dist_step d (hd d t ht)
      rwa [hz d] at h
    · intro D hc
      unfold V
      rw [iUnion_sdiff]
      refine IsPreconnected.iUnion_of_reflTransGen (fun d ↦ ?_) (fun d e ↦ ?_)
      · rw [← image_sdiff_preimage]
        exact (hp d _ (hc.preimage (cell_injective _))).image _ (cell d).continuous.continuousOn
      · exact Relation.ReflTransGen.single
          (punctured_overlap ((hz d).trans (hz e).symm) (hu d) (hu e) hc)

/-- No countable set separates a connected open subset of the Menger curve. -/
theorem open_countable_deletion {U D : Set MengerCurve} (ho : IsOpen U)
    (hu : IsConnected U) (hd : D.Countable) : IsConnected (U \ D) := by
  have : ConnectedSpace MengerCurve := ⟨inferInstance⟩
  have hdense : U ⊆ closure (U \ D) :=
    (dense_compl_of_countable_of_baireSpace hd).open_subset_closure_inter ho
  refine ⟨(dense_compl_of_countable_of_baireSpace hd).inter_open_nonempty U ho hu.1, ?_⟩
  apply isPreconnected_closed_iff.mpr
  rintro A B ha hb hab ⟨a, ha₁, ha₂⟩ ⟨b, hb₁, hb₂⟩
  have hcover : U ⊆ closure ((U \ D) ∩ A) ∪ closure ((U \ D) ∩ B) := by
    rwa [← closure_union, ← inter_union_distrib_left, inter_eq_left.mpr hab]
  obtain ⟨x, hx, hx₁, hx₂⟩ := isPreconnected_closed_iff.mp hu.2 _ _
    isClosed_closure isClosed_closure hcover
    ⟨a, ha₁.1, subset_closure ⟨ha₁, ha₂⟩⟩ ⟨b, hb₁.1, subset_closure ⟨hb₁, hb₂⟩⟩
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 3 : ℝ) < 1 by norm_num)
  obtain ⟨V, hv, hdist, hconn⟩ := small_connected x n
  have hvu : V \ D ⊆ U \ D := sdiff_subset_sdiff_left
    (show V ⊆ U from fun y hy ↦ hball ((hdist y hy).trans_lt hn))
  obtain ⟨p, hp, hp', hpa⟩ := mem_closure_iff_nhds.mp hx₁ V hv
  obtain ⟨q, hq, hq', hqb⟩ := mem_closure_iff_nhds.mp hx₂ V hv
  obtain ⟨w, hw, hw'⟩ := isPreconnected_closed_iff.mp (hconn D hd) _ _ ha hb (hvu.trans hab)
    ⟨p, ⟨hp, hp'.2⟩, hpa⟩ ⟨q, ⟨hq, hq'.2⟩, hqb⟩
  exact ⟨w, hvu hw, hw'⟩

end TopologyByExample.MengerCurve
