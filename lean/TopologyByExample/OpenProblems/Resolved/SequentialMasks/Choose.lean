/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialMasks.Cover
import all TopologyByExample.OpenProblems.Resolved.Masks.Fusion

/-!
# Thinning a null sequence while extending the ideal

For each finite restriction and each weight, allow the extra positions
over the whole thinned sequence in the enlarged ideal. The finite support
estimates then permit a further subsequence to be imposed on all subsequent
characters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function


namespace TopologyByExample.OpenProblems.Resolved.SequentialMasks

open RowForms Masks

private theorem thin_aux (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0))
    (J : Rule) (L : ℕ → Dual) (d : ℕ → ℕ)
    (hl : ∀ j, Nice (L j)) (hs : ∀ j, Safe J (L j))
    (he : ∀ j, ∀ B ⊆ range x, B.Finite → J.small (⋃ n, extra (cut (L j) B) (d j) (x n))) :
    ∃ g : ℕ → ℕ, (∀ n, n ≤ g n) ∧ ∀ j, J.small (bad (cut (L j) (range (x ∘ g))) (d j)) := by
  classical
  choose V hv hp using fun (j : ℕ) (A : Set K) (i : I) ↦ protect ((hl j).cut A) (d j) i
  let S (n : ℕ) := ((Finset.range (n + 1)).product (Finset.range (n + 1)) : Finset I)
  let Step (n : ℕ) (u : ℕ → K) (z : K) := ∀ j ≤ n,
    (bad (cut (L j) (insert z (front u n))) (d j) ⊆
      bad (cut (L j) (front u n)) (d j) ∪
      bad (cut (L j) (front u j)) (d j + d j + (d j + d j)) ∪
      extra (cut (L j) (front u j)) (d j) z) ∧
    ∀ k ≤ n, ∀ i ∈ S k, z ∈ V j (front u k) i
  have ex (n : ℕ) (u : ℕ → K) : ∀ᶠ m in atTop, Step n u (x m) := by
    unfold Step
    refine (eventually_all_finite (finite_Iic n)).mpr fun j hj ↦ ?_
    have hm : front u j ⊆ front u n := Masks.front_mono u hj
    have h := grow ((hl j).cut (front u j)) (finite_front u n) (d j)
    simp only [Masks.cut_mono hm, Masks.cut_mono (hm.trans (subset_insert _ _))] at h
    refine (hx.eventually h).and ?_
    refine (eventually_all_finite (finite_Iic n)).mpr fun k _ ↦
      (eventually_all_finset (S k)).mpr fun i _ ↦ hx.eventually (hv _ _ _)
  let seq (n : ℕ) (s : Iio n → ℕ) (i : ℕ) := if h : i < n then x (s ⟨i, h⟩) else 0
  obtain ⟨g, hg⟩ := select (E := ℕ) (fun n s m ↦ n ≤ m ∧ Step n (seq n s) (x m))
    fun n s ↦ ((eventually_ge_atTop n).and (ex n (seq n s))).exists
  let u := x ∘ g
  have hu (n : ℕ) : Step n u (u n) := by
    have heq (k) (hk : k ≤ n) : front (seq n (fun i ↦ g i.val)) k = front u k :=
      EqOn.image_eq fun i hi ↦ dite_eq_left ((show i < k from hi).trans_le hk)
    intro j hj
    obtain ⟨h₁, h₂⟩ := (hg n).2 j hj
    rw [heq j hj, heq n le_rfl] at h₁
    exact ⟨h₁, fun k hk ↦ by rw [← heq k hk]; exact h₂ k hk⟩
  refine ⟨g, fun n ↦ (hg n).1, fun j ↦ ?_⟩
  have hsub : front u j ⊆ range x := by
    rintro _ ⟨i, -, rfl⟩
    exact mem_range_self (g i)
  have hsmall := he j _ hsub (finite_front u j)
  have he' : J.small (⋃ n ≥ j, extra (cut (L j) (front u j)) (d j) (u n)) := by
    apply J.mono hsmall
    intro i hi
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hi
    exact mem_iUnion.mpr ⟨g n, hn⟩
  refine J.mono (J.union ((hs j).restrict (finite_front u j) _) he') (Masks.pass ?_ ?_)
  · intro n hn
    rw [Masks.front_succ]
    exact (hu n j hn).1
  intro i
  let k := j + i.1 + i.2
  have hi : i ∈ S k := by simp [S, k]; omega
  let A := u '' Ici k
  have hA : A ⊆ V j (front u k) i := by
    rintro _ ⟨n, hn, rfl⟩
    exact (hu n j (le_trans (show j ≤ k by unfold k; omega) hn)).2 k hn i hi
  refine ⟨k, by unfold k; omega, fun hn hi' ↦ hp j _ _ A hA hn ?_⟩
  rcases hi' with ⟨y, hy, hy', hyi⟩
  refine ⟨y, hy, fun f hf ↦ hy' f ⟨hf.1.1, ?_⟩, hyi⟩
  rintro _ ⟨n, rfl⟩
  rcases lt_or_ge n k with h | h
  · exact hf.1.2 _ ⟨n, h, rfl⟩
  exact hf.2 _ ⟨n, h, rfl⟩

/-- Add countably many characters and protect a subsequence against later characters. -/
theorem thin {A : Set (ℕ → K)} {C : Set Character} (ha : Suitable (ideal C) A)
    (hc : A.Countable) (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (x : ℕ → K)
    (hx : Tendsto x atTop (𝓝 0)) :
    ∃ (D : Set Character) (g : ℕ → ℕ), D.Countable ∧ (∀ χ ∈ D, admits A χ) ∧
      (∀ n, n ≤ g n) ∧ Suitable (ideal (C ∪ D)) (insert (x ∘ g) A) := by
  classical
  have : Countable A := hc.to_subtype
  have : Countable (range x) := (countable_range x).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset A × ℕ × ℕ)
  let B (n : ℕ) := Subtype.val '' ((e n).1 : Set A)
  let L (n : ℕ) := allowed (B n) (e n).2.1
  let d (n : ℕ) := (e n).2.2
  have hl (n : ℕ) : Nice (L n) := fun _ hf ↦ hf.1
  let G (q : ℕ × Finset (range x)) := cut (L q.1) (Subtype.val '' (q.2 : Set (range x)))
  obtain ⟨D, f, hd, hχ, hf, hcov⟩ :=
    cover_requests ha hc hz G (fun q ↦ d q.1) x
  let J := ideal (C ∪ D)
  have hs (n : ℕ) : Safe J (L n) :=
    enlarge_suitable subset_union_left ha _ (image_subset_iff.mpr fun y _ ↦ y.property)
      ((e n).1.finite_toSet.image _) _
  have hex (j : ℕ) (V : Set K) (hv : V ⊆ range (x ∘ f)) (hfin : V.Finite) :
      J.small (⋃ n, extra (cut (L j) V) (d j) ((x ∘ f) n)) := by
    let T := (hfin.preimage (Subtype.val_injective (p := (· ∈ range x))).injOn).toFinset
    have ht : Subtype.val '' (T : Set (range x)) = V := by
      rw [show (T : Set (range x)) = Subtype.val ⁻¹' V by simp [T], image_preimage_eq_of_subset]
      rintro _ hV
      obtain ⟨n, rfl⟩ := hv hV
      exact ⟨⟨_, mem_range_self (f n)⟩, rfl⟩
    simpa only [G, ht, comp_apply] using hcov (j, T)
  obtain ⟨g, hg, hp⟩ := thin_aux _ (hx.comp (tendsto_atTop_mono hf tendsto_id)) J L d hl hs hex
  refine ⟨D, f ∘ g, hd, hχ, fun n ↦ (hg n).trans (hf _), ?_⟩
  intro V hV hfin p d'
  let T := (hfin.preimage (Subtype.val_injective (p := (· ∈ A))).injOn).toFinset
  obtain ⟨n, hn⟩ := he (T, p, d')
  have ht : J.small (bad (cut (allowed (Subtype.val '' (T : Set A)) p)
      (range ((x ∘ f) ∘ g))) d') := by
    simpa only [L, B, d, hn] using hp n
  refine J.mono ht ?_
  rintro i ⟨y, hy, hv, hi⟩
  refine ⟨y, hy, fun a h ↦ hv a ⟨h.1.1, h.1.2.1, fun z hz k ↦ ?_⟩, hi⟩
  rcases hV hz with heq | hm
  · rw [show z = x ∘ (f ∘ g) from heq]
    exact h.2 _ (mem_range_self _)
  exact h.1.2.2 _ ⟨⟨z, hm⟩, by simp [T, hz], rfl⟩ _

end TopologyByExample.OpenProblems.Resolved.SequentialMasks
