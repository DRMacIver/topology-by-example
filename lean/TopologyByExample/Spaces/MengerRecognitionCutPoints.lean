/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionProperties
public import TopologyByExample.Theorems.TinyBundle045
import all TopologyByExample.Spaces.MengerRecognitionProperties

/-!
# Countable deletions from the Menger curve

After deleting countably many points, choose an anchor with Cantor coordinates
avoiding all the deleted coordinates. The surviving segments through such anchors
form a connected set meeting every first-level copy. Iteration gives a component
dense in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.MengerCurve

/-- The inclusion of the curve into three-dimensional Euclidean space. -/
theorem embeds : EuclideanEmbeddable MengerCurve :=
  ⟨Fin 3, inferInstance, _, IsEmbedding.subtypeVal⟩

private def Good (D : Set Ambient) (q : Ambient) (j : Fin 3) :=
  q j ∈ cantorSet ∧ ∀ z ∈ D, q j ≠ z j

private theorem anchor {D : Set Ambient} (hd : D.Countable) :
    ∃ q, ∀ j, Good D q j := by
  have h (j : Fin 3) : ∃ t, t ∈ cantorSet ∧ ∀ z ∈ D, t ≠ z j := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (show ¬cantorSet ⊆ (fun z : Ambient ↦ z j) '' D
      from fun hs ↦ cantor_uncountable ((hd.image _).mono hs))
    exact ⟨x, hx, fun z hz he ↦ hx' ⟨z, hz, he.symm⟩⟩
  choose q hq using h
  exact ⟨q, hq⟩

private theorem move_along {D : Set Ambient} {q x y : Ambient} (i : Fin 3)
    (hx : x ∈ connectedComponentIn (carrier \ D) q) (hy : y i ∈ Icc (0 : ℝ) 1)
    (hc : ∀ j, j ≠ i → Good D x j ∧ x j = y j) :
    y ∈ connectedComponentIn (carrier \ D) q := by
  let f : ℝ → Ambient := fun t j ↦ if j = i then t else x j
  have hf : Continuous f := continuous_pi fun j ↦ by
    by_cases h : j = i <;> simp [f, h, continuous_const, continuous_id']
  have hs : f '' Icc (0 : ℝ) 1 ⊆ carrier \ D := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨line_mem _ i (by simpa [f] using ht) fun j hj ↦ ?_, fun h ↦ ?_⟩
    · simpa [f, hj] using (hc j hj).1.1
    · obtain ⟨j, hj⟩ := exists_ne i
      exact (hc j hj).1.2 _ h (by simp [f, hj])
  have hb := subset_cube (connectedComponentIn_subset _ _ hx).1
  rw [connectedComponentIn_eq hx]
  refine (isPreconnected_Icc.image f hf.continuousOn).subset_connectedComponentIn
    ⟨x i, ⟨hb.1 i, hb.2 i⟩, ?_⟩ hs ⟨y i, hy, ?_⟩
  · funext j
    by_cases h : j = i <;> simp [f, h]
  · funext j
    by_cases h : j = i
    · simp [f, h]
    · simpa [f, h] using (hc j h).2

private theorem anchors_join {D : Set Ambient} {q : Ambient} (hq : ∀ i, Good D q i)
    (x : Ambient) (hx : ∀ i, Good D x i) : x ∈ connectedComponentIn (carrier \ D) q := by
  suffices h : ∀ s : Finset (Fin 3), ∀ y : Ambient, (∀ i, Good D y i) →
      (∀ i ∉ s, y i = q i) → y ∈ connectedComponentIn (carrier \ D) q from
    h Finset.univ x hx (by simp)
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro y _ hy
    have he : y = q := funext fun i ↦ hy i (by simp)
    subst y
    exact mem_connectedComponentIn ⟨line_mem _ 0 (cantorSet_subset_unitInterval (hq 0).1)
      (fun j _ ↦ (hq j).1), fun h ↦ (hq 0).2 q h rfl⟩
  | @insert i s hi ih =>
    intro y hy hs
    let z : Ambient := fun j ↦ if j = i then q j else y j
    have hz (j) : Good D z j := by
      by_cases he : j = i
      · simpa [Good, z, he] using hq i
      · simpa [Good, z, he] using hy j
    have hz' : z ∈ connectedComponentIn (carrier \ D) q := by
      apply ih z hz
      intro j hj
      by_cases he : j = i
      · exact ite_eq_left he
      simpa [z, he] using hs j (by simp [he, hj])
    exact move_along i hz' (cantorSet_subset_unitInterval (hy i).1)
      fun j hj ↦ ⟨hz j, ite_eq_right hj⟩

private def unstep (d : Digit) (x : Ambient) : Ambient :=
  fun i ↦ 3 * x i - (d.val i).val

private theorem lift_anchor {D : Set Ambient} {q u : Ambient} (hq : ∀ i, Good D q i)
    (d : Digit) (hu : ∀ i, Good (unstep d '' D) u i) :
    step d u ∈ connectedComponentIn (carrier \ D) q := by
  obtain ⟨i, hi⟩ := d.property
  let v : Ambient := fun j ↦ if j = i then q j else step d u j
  have hv (j) : Good D v j := by
    by_cases he : j = i
    · simpa [v, Good, he] using hq i
    have heq : v j = step d u j := ite_eq_right he
    unfold Good
    rw [heq]
    refine ⟨?_, ?_⟩
    · rw [cantorSet_eq_union_halves]
      have hne := hi j he
      rcases (show d.val j = 0 ∨ d.val j = 2 by omega) with h | h
      · exact .inl ⟨_, (hu j).1, by norm_num [step, h]⟩
      · exact .inr ⟨_, (hu j).1, by norm_num [step, h]⟩
    · intro z hz h
      apply (hu j).2 _ (mem_image_of_mem _ hz)
      unfold step at h
      unfold unstep
      linarith
  have hb := subset_cube (step_mem d (line_mem _ 0
    (cantorSet_subset_unitInterval (hu 0).1) fun j _ ↦ (hu j).1))
  exact move_along i (anchors_join hq _ hv) ⟨hb.1 i, hb.2 i⟩
    fun j hj ↦ ⟨hv j, ite_eq_right hj⟩

private theorem approach (n : ℕ) {D : Set Ambient} (hd : D.Countable)
    {q x : Ambient} (hq : ∀ i, Good D q i) (hx : x ∈ carrier) :
    ∃ y ∈ connectedComponentIn (carrier \ D) q, dist x y ≤ (1 / 3 : ℝ) ^ n := by
  induction n generalizing D q x with
  | zero =>
    have h := anchors_join hq _ hq
    refine ⟨q, h, ?_⟩
    rw [pow_zero]
    exact dist_cube hx (connectedComponentIn_subset _ _ h).1
  | succ n ih =>
    obtain ⟨d, z, hz, rfl⟩ := mem_iUnion.mp (self_similar.le hx)
    obtain ⟨u, hu⟩ := anchor (hd.image (unstep d))
    have hv := lift_anchor hq d hu
    obtain ⟨y, hy, hdist⟩ := ih (hd.image (unstep d)) hu hz
    refine ⟨step d y, ?_, dist_step d hdist⟩
    rw [connectedComponentIn_eq hv]
    have hs : step d '' connectedComponentIn (carrier \ unstep d '' D) u ⊆ carrier \ D := by
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨ha, hn⟩ := connectedComponentIn_subset _ _ ha
      refine ⟨step_mem _ ha, fun h ↦ hn ⟨_, h, ?_⟩⟩
      funext j
      unfold unstep step
      ring
    exact (isPreconnected_connectedComponentIn.image _ (continuous_step d).continuousOn)
      |>.subset_connectedComponentIn (mem_image_of_mem _ (anchors_join hu _ hu)) hs
      (mem_image_of_mem _ hy)

/-- Removing any countable set leaves the curve connected. -/
theorem countable_deletion {D : Set MengerCurve} (hd : D.Countable) : IsPreconnected Dᶜ := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  rw [show Dᶜ = univ \ D by ext; simp, Set.image_sdiff Subtype.val_injective, image_univ,
    Subtype.range_coe]
  obtain ⟨q, hq⟩ := anchor (hd.image Subtype.val)
  apply isPreconnected_connectedComponentIn.subset_closure (connectedComponentIn_subset _ q)
  intro x hx
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 3 : ℝ) < 1 by norm_num)
  obtain ⟨y, hy, hdist⟩ := approach n (hd.image Subtype.val) hq hx.1
  exact ⟨y, hy, hdist.trans_lt hn⟩

/-- In particular the Menger curve has no cut point. -/
theorem not_cut : ¬HasCutPoint MengerCurve := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  exact hx (countable_deletion (countable_singleton x))

end TopologyByExample.MengerCurve
