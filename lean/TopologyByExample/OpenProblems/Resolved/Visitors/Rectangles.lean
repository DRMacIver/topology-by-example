/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Host
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Products of countable compact exhaustions

If a set in the square is open on each compact square, construct a
neighbourhood rectangle one stage at a time. Thicken both compact sides
inside the next stage. The resulting unions are open for the final
topology.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section



variable {Z : Type} [TopologicalSpace Z] {K : ℕ → Set Z}

/-- The final topology of the stages. -/
@[instance_reducible]
def finalSpace (K : ℕ → Set Z) : TopologicalSpace Z where
  IsOpen U := ∀ n x, x ∈ K n → x ∈ U → U ∈ 𝓝[K n] x
  isOpen_univ _ _ _ _ := univ_mem
  isOpen_inter _ _ hu hv n x hx h := inter_mem (hu n x hx h.1) (hv n x hx h.2)
  isOpen_sUnion S h n x hx h' := by
    obtain ⟨U, hu, ho⟩ := mem_sUnion.mp h'
    exact mem_of_superset (h U hu n x hx ho) (subset_sUnion_of_mem hu)

theorem open_ambient {U : Set Z} (h : IsOpen[finalSpace K] U) (n : ℕ) :
    ∃ V, IsOpen V ∧ ∀ x ∈ K n, x ∈ V ↔ x ∈ U := by
  refine ⟨interior (U ∪ (K n)ᶜ), isOpen_interior, fun x hx ↦ ⟨fun he ↦
    (interior_subset he).resolve_right (not_not.mpr hx), fun he ↦ ?_⟩⟩
  obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (h n x hx he)
  apply mem_interior_iff_mem_nhds.mpr
  exact mem_of_superset hv (fun y hy ↦ or_iff_not_imp_right.mpr
    fun h' ↦ hs ⟨hy, not_not.mp h'⟩)

private theorem open_limit (hm : Monotone K) {U : ℕ → Set Z} (hu : Monotone U)
    {r : ℕ → ℕ} (hr : ∀ i, i ≤ r i)
    (hh : ∀ i x, x ∈ U i → U (i + 1) ∈ 𝓝[K (r (i + 1))] x) :
    IsOpen[finalSpace K] (⋃ n, U n) := by
  intro n x _ hx
  obtain ⟨m, hm'⟩ := mem_iUnion.mp hx
  have hi := hh (m + n) x (hu (by omega : m ≤ m + n) hm')
  exact mem_of_superset (nhdsWithin_mono x (hm ((by omega : n ≤ m + n + 1).trans
    (hr _))) hi) (subset_iUnion _ _)

private def Fits (K : ℕ → Set Z) (R : Set (Z × Z)) (s : ℕ × Set Z × Set Z) : Prop :=
  IsCompact s.2.1 ∧ IsCompact s.2.2 ∧ s.2.1 ⊆ K s.1 ∧ s.2.2 ⊆ K s.1 ∧
    s.2.1 ×ˢ s.2.2 ⊆ R

private def Grows (K : ℕ → Set Z) (s t : ℕ × Set Z × Set Z) : Prop :=
  s.1 < t.1 ∧ s.2.1 ⊆ t.2.1 ∧ s.2.2 ⊆ t.2.2 ∧
    (∀ x ∈ s.2.1, t.2.1 ∈ 𝓝[K t.1] x) ∧ (∀ y ∈ s.2.2, t.2.2 ∈ 𝓝[K t.1] y)

variable [T3Space Z] {R : Set (Z × Z)}

private theorem thicken (hc : ∀ n, IsCompact (K n)) (hm : Monotone K)
    (hR : ∀ n, ∃ O, IsOpen O ∧ ∀ p ∈ K n ×ˢ K n, p ∈ O ↔ p ∈ R)
    (s : {s // Fits K R s}) : ∃ t : {t // Fits K R t}, Grows K s.val t.val := by
  let n := s.val.1 + 1
  obtain ⟨ha, hb, hs, ht, h⟩ := s.property
  have ha' := hs.trans (hm (Nat.le_succ _))
  have hb' := ht.trans (hm (Nat.le_succ _))
  obtain ⟨O, ho, he⟩ := hR n
  have hr : s.val.2.1 ×ˢ s.val.2.2 ⊆ O := fun _ hp ↦ (he _ ⟨ha' hp.1, hb' hp.2⟩).mpr (h hp)
  obtain ⟨U, V, hu, hv, hsu, hsv, huv⟩ := generalized_tube_lemma ha hb ho hr
  obtain ⟨A, hA, hsA, hAU⟩ := ha.exists_isOpen_closure_subset (hu.mem_nhdsSet.mpr hsu)
  obtain ⟨B, hB, hsB, hBV⟩ := hb.exists_isOpen_closure_subset (hv.mem_nhdsSet.mpr hsv)
  refine ⟨⟨(n, K n ∩ closure A, K n ∩ closure B),
    (hc n).inter_right isClosed_closure, (hc n).inter_right isClosed_closure,
    inter_subset_left, inter_subset_left, fun p hp ↦ ?_⟩,
    Nat.lt_succ_self _, subset_inter ha' (hsA.trans subset_closure),
    subset_inter hb' (hsB.trans subset_closure), fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · exact (he p ⟨hp.1.1, hp.2.1⟩).mp (huv ⟨hAU hp.1.2, hBV hp.2.2⟩)
  · exact inter_mem_nhdsWithin _ (mem_of_superset (hA.mem_nhds (hsA hx)) subset_closure)
  · exact inter_mem_nhdsWithin _ (mem_of_superset (hB.mem_nhds (hsB hy)) subset_closure)

theorem rectangles (hc : ∀ n, IsCompact (K n)) (hm : Monotone K)
    (hR : ∀ n, ∃ O, IsOpen O ∧ ∀ p ∈ K n ×ˢ K n, p ∈ O ↔ p ∈ R)
    {x y : Z} {n : ℕ} (hx : x ∈ K n) (hy : y ∈ K n) (h : (x, y) ∈ R) :
    ∃ A B, IsOpen[finalSpace K] A ∧ IsOpen[finalSpace K] B ∧ x ∈ A ∧ y ∈ B ∧ A ×ˢ B ⊆ R := by
  choose next hnext using thicken hc hm hR
  let s : {s // Fits K R s} := ⟨(n, {x}, {y}), isCompact_singleton, isCompact_singleton,
    singleton_subset_iff.mpr hx, singleton_subset_iff.mpr hy, by simpa⟩
  let u : ℕ → {s // Fits K R s} := Nat.rec s (fun _ t ↦ next t)
  let A (i) := (u i).val.2.1
  let B (i) := (u i).val.2.2
  have hA : Monotone A := monotone_nat_of_le_succ fun i ↦ (hnext (u i)).2.1
  have hB : Monotone B := monotone_nat_of_le_succ fun i ↦ (hnext (u i)).2.2.1
  have hr : StrictMono (fun i ↦ (u i).val.1) :=
    strictMono_nat_of_lt_succ fun i ↦ (hnext (u i)).1
  refine ⟨_, _, open_limit hm hA hr.id_le (fun i ↦ (hnext (u i)).2.2.2.1),
    open_limit hm hB hr.id_le (fun i ↦ (hnext (u i)).2.2.2.2),
    mem_iUnion.mpr ⟨0, rfl⟩, mem_iUnion.mpr ⟨0, rfl⟩, fun p hp ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp.1
  obtain ⟨j, hj⟩ := mem_iUnion.mp hp.2
  exact (u (max i j)).property.2.2.2.2 ⟨hA (le_max_left _ _) hi, hB (le_max_right _ _) hj⟩

end

end TopologyByExample.OpenProblems.Resolved.Visitors
