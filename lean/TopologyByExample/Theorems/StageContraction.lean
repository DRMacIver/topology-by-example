/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageLabels
import TopologyByExample.Theorems.StageCount
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.PartialLocal
import all TopologyByExample.Theorems.RatioContraction

/-!
# Contracting finite sets in the ray of labellings

Fold the initial stages onto a sufficiently late vertex. The support
and ratio bounds there allow a fresh slot carrying the identity. Adding
this slot to all words, then forgetting the others, gives a contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Topology

namespace TopologyByExample.StageLabels

open Stage SpecializationContractions

private def up (k : ℕ) (s : Stage) := if height s < k then v k else s

private def bridge (k : ℕ) (s : Stage) := if height s ≤ k then e k else s

private theorem continuous_up (k : ℕ) : Continuous (up k) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr ⟨?_, ?_⟩
  · intro n
    by_cases h : n < k
    · simp [up, h]
    · simpa [up, h] using hu.1 n
  · intro n
    rcases lt_trichotomy (n + 1) k with h | rfl | h
    · simp [up, h, show n < k by omega]
    · simp [up]
    · simpa [up, not_lt.mpr h.le, show ¬n < k by omega] using hu.2 n

private theorem continuous_bridge (k : ℕ) : Continuous (bridge k) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr ⟨?_, ?_⟩
  · intro n
    by_cases h : n ≤ k
    · simp [bridge, h]
    · simpa [bridge, h] using hu.1 n
  · intro n
    rcases lt_trichotomy n k with h | rfl | h
    · simp [bridge, h.le, show n + 1 ≤ k by omega]
    · simpa [bridge] using hu.2 n
    · simpa [bridge, not_le.mpr h, show ¬n + 1 ≤ k by omega] using hu.2 n

private theorem bridge_up (k : ℕ) (s : Stage) : bridge k s ⤳ up k s := by
  rcases lt_trichotomy (height s) k with h | h | h
  · simpa only [bridge, up, h, h.le, ite_true] using left k
  · subst k
    cases s with
    | v n => simpa [bridge, up] using left n
    | e n => simp [bridge, up, specializes_rfl]
  · simp [bridge, up, not_le.mpr h, not_lt.mpr h.le, specializes_rfl]

private theorem bridge_next (k : ℕ) (s : Stage) : bridge k s ⤳ up (k + 1) s := by
  by_cases h : height s ≤ k
  · simpa only [bridge, up, h, Nat.lt_succ_of_le h, ite_true] using right k
  · simp [bridge, up, h, specializes_rfl]

variable {G : Type*} [Group G] [Countable G]

private def lift (f : Stage → Stage) (hf : Continuous f) (hh : ∀ s, height s ≤ height (f s)) :
    C(Total G, Total G) where
  toFun x := ⟨(x.val.1, f x.val.2), x.property.mono (hh _)⟩
  continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).prodMk
    (hf.comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _

private def foldAt (k : ℕ) : C(Total G, Total G) :=
  lift _ (continuous_up k) fun s ↦ by
    unfold up
    split
    · exact le_of_lt ‹_›
    · exact le_rfl

private theorem fold_homotopic (k : ℕ) :
    (ContinuousMap.id (Total G)).Homotopic (foldAt k) := by
  induction k with
  | zero =>
    have he : foldAt 0 = ContinuousMap.id (Total G) := by
      refine ContinuousMap.ext fun x ↦ Subtype.ext (Prod.ext rfl ?_)
      change up 0 x.val.2 = x.val.2
      simp [up]
    rw [he]
  | succ k ih =>
    let b : C(Total G, Total G) :=
      lift _ (continuous_bridge k) fun s ↦ by unfold bridge; split <;> simp_all
    have hl : b.Homotopic (foldAt k) :=
      homotopic_of_specializes fun x ↦ (subtype_specializes_iff _ _).mpr
        (specializes_rfl.prod (bridge_up k x.val.2))
    have hr : b.Homotopic (foldAt (k + 1)) :=
      homotopic_of_specializes fun x ↦ (subtype_specializes_iff _ _).mpr
        (specializes_rfl.prod (bridge_next k x.val.2))
    exact (ih.trans hl.symm).trans hr

variable {K : Set (Total G)}

private theorem high_stage (hk : K.Finite) :
    ∃ k, (∀ x ∈ K, height x.val.2 < k) ∧
      ∀ x ∈ K, ∀ a ∈ insert 1 (labels x.val.1), ∀ b ∈ insert 1 (labels x.val.1),
        a⁻¹ * b ∈ RatioBlocks.D G k := by
  have hf (x : Total G) : (labels x.val.1).Finite := by
    refine ((x.val.1.property.image x.val.1.val.val).preimage
      (Option.some_injective _).injOn).subset ?_
    rintro a ⟨i, hi⟩
    exact ⟨i, fun h ↦ Option.some_ne_none _ (hi.symm.trans h), hi⟩
  obtain ⟨n, hn⟩ := (hk.image (fun x ↦ height x.val.2)).bddAbove
  have hs : (insert 1 (⋃ x ∈ K, labels x.val.1)).Finite :=
    (hk.biUnion fun x _ ↦ hf x).insert 1
  obtain ⟨m, hm⟩ := RatioBlocks.ratio_bound hs
  refine ⟨max (n + 1) m, fun x hx ↦ ?_, fun x hx a ha b hb ↦ ?_⟩
  · exact (Nat.lt_succ_of_le (hn ⟨x, hx, rfl⟩)).trans_le (le_max_left ..)
  · have h : insert 1 (labels x.val.1) ⊆ insert 1 (⋃ y ∈ K, labels y.val.1) :=
      insert_subset_insert (subset_iUnion₂_of_subset x hx Subset.rfl)
    exact RatioBlocks.mono (le_max_right _ _) (hm a (h ha) b (h hb))

private def addSlot (k : ℕ) (w : FiniteLabels.Total G) : FiniteLabels.Total G :=
  ⟨⟨fun i ↦ if i = k then some 1 else w.val.val i, k, 1, by simp⟩, by
    refine (w.property.insert k).subset ?_
    intro i hi
    by_cases he : i = k
    · exact Or.inl he
    · exact Or.inr (by simpa [he] using hi)⟩

omit [Countable G] in
private theorem continuous_addSlot (k : ℕ) :
    Continuous (addSlot (G := G) k) := by
  apply Continuous.subtype_mk
  apply PartialLabels.continuous_of_slices
  intro i a
  by_cases hi : i = k
  · by_cases h : (1 : G) = a <;> simp [hi, h]
  · simp only [hi, ite_false]
    exact FiniteLabels.open_slice i a

private theorem valid_addSlot {k : ℕ} {x : Total G} (hx : height x.val.2 < k)
    (hr : ∀ a ∈ insert 1 (labels x.val.1), ∀ b ∈ insert 1 (labels x.val.1),
      a⁻¹ * b ∈ RatioBlocks.D G k) : Valid (addSlot k x.val.1) k := by
  have hs : labels (addSlot k x.val.1) ⊆ insert 1 (labels x.val.1) := by
    rintro a ⟨i, hi⟩
    change (if i = k then some 1 else x.val.1.val.val i) = some a at hi
    split at hi
    · exact Or.inl (Option.some.inj hi).symm
    · exact Or.inr ⟨i, hi⟩
  exact ⟨fun i h ↦ by simp [addSlot, h.ne', x.property.bound i (hx.trans h)],
    fun a ha b hb ↦ hr a (hs ha) b (hs hb)⟩

private def tip (k : ℕ) : Total G := by
  let w : FiniteLabels.Total G :=
    ⟨⟨fun i ↦ if i = k then some 1 else none, k, 1, by simp⟩, by simp⟩
  have he {a : G} (ha : a ∈ labels w) : a = 1 := by
    obtain ⟨i, hi⟩ := ha
    by_cases h : i = k
    · simpa [w, h] using hi.symm
    · simp [w, h] at hi
  refine ⟨(w, v k), fun i hi ↦ ?_, fun a ha b hb ↦ ?_⟩
  · change k < i at hi
    simp [w, hi.ne']
  · rw [he ha, he hb, inv_mul_cancel]
    exact RatioBlocks.one_mem _

/-- Each finite set contracts by moving to a stage with room for one more label. -/
public theorem nullhomotopic_of_finite (hk : K.Finite) :
    (ContinuousMap.subtypeVal K).Nullhomotopic := by
  obtain ⟨k, hh, hr⟩ := high_stage hk
  let f : C(K, Total G) := {
    toFun x := ⟨(addSlot k x.val.val.1, v k), valid_addSlot (hh x x.property) (hr x x.property)⟩
    continuous_toFun := (((continuous_addSlot k).comp
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))).prodMk
        continuous_const).subtype_mk _ }
  let i := ContinuousMap.subtypeVal K
  have h₁ : i.Homotopic ((foldAt k).comp i) :=
    (fold_homotopic k).comp (.refl i)
  have h₂ : f.Homotopic ((foldAt k).comp i) := by
    apply homotopic_of_specializes
    intro x
    apply (subtype_specializes_iff _ _).mpr
    apply specializes_prod.mpr
    have h := hh x x.property
    refine ⟨(subtype_specializes_iff _ _).mpr
      (PartialLabels.specializes_iff.mpr fun n a ha ↦ ?_), ?_⟩
    · change x.val.val.1.val.val n = some a at ha
      have hn : n ≠ k := by
        intro he
        exact Option.some_ne_none _ (ha.symm.trans (x.val.property.bound _ (he.symm ▸ h)))
      change (if n = k then some 1 else x.val.val.1.val.val n) = some a
      rwa [ite_eq_right hn]
    · change v k ⤳ up k x.val.val.2
      rw [up, ite_eq_left h]
  have h₃ : f.Homotopic (ContinuousMap.const K (tip k)) := by
    apply homotopic_of_specializes
    intro x
    refine (subtype_specializes_iff _ _).mpr (specializes_prod.mpr
      ⟨(subtype_specializes_iff _ _).mpr
        (PartialLabels.specializes_iff.mpr fun n a ha ↦ ?_), specializes_rfl⟩)
    change (if n = k then some (1 : G) else none) = some a at ha
    change (if n = k then some 1 else x.val.val.1.val.val n) = some a
    by_cases he : n = k
    · rw [ite_eq_left he] at ha ⊢
      exact ha
    · simp [he] at ha
  exact ⟨_, (h₁.trans h₂.symm).trans h₃⟩

/-- The inclusion of any compact subset into the total space is nullhomotopic. -/
public theorem nullhomotopic (hk : IsCompact K) : (ContinuousMap.subtypeVal K).Nullhomotopic :=
  nullhomotopic_of_finite (finite_of_compact hk)

end TopologyByExample.StageLabels
