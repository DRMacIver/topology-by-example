/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairMasks.Step
import all TopologyByExample.OpenProblems.Resolved.SequentialMasks.Choose

/-!
# Simultaneous protection and paired detection

At each finite request all additional characters kill the selected terms.
A countable diagonal selection therefore preserves the chosen limit for
each additional character. It also puts the union of each request's extra
positions in the enlarged ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function


namespace TopologyByExample.OpenProblems.Resolved.PairMasks

open RowForms Masks SequentialMasks

variable {A : Set (ℕ → K)} {C : Set Character}

private theorem thin_finite (ha : Suitable (paired C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0))
    (d : ℕ) (g : ℕ → Finset I) (hg : ∀ n, (g n).card ≤ d) {S : Set ℕ} (hs : S.Infinite) :
    ∃ (D : Set Character) (T : Set ℕ), D.Countable ∧ (∀ χ ∈ D, admits A χ) ∧
      T ⊆ S ∧ T.Infinite ∧ (paired (C ∪ D)).small (⋃ n ∈ T, (g n : Set I)) ∧
      ∀ χ ∈ D, ∀ m ∈ T, χ (x m) = 0 := by
  classical
  induction d generalizing S g with
  | zero =>
    refine ⟨∅, S, countable_empty, by simp, Subset.rfl, hs, (paired _).finite ?_, by simp⟩
    have hg' (n) := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hg n))
    simp [hg']
  | succ d ih =>
    have he (n : ℕ) : ∃ i : I, (g n).Nonempty → i ∈ g n := by
      by_cases h : (g n).Nonempty
      · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
      · exact ⟨(0,0), fun hh ↦ (h hh).elim⟩
    choose i hi using he
    obtain ⟨χ, S', hχ, hs', hin, hi', hx'⟩ := thin_one ha hc hz x hx i hs
    have hg' (n : ℕ) : ((g n).erase (i n)).card ≤ d := by
      by_cases h : (g n).Nonempty
      · rw [Finset.card_erase_of_mem (hi n h)]
        exact Nat.sub_le_iff_le_add.mpr (hg n)
      simp [Finset.not_nonempty_iff_eq_empty.mp h]
    obtain ⟨D, T, hd, had, ht, ht', hm, hk⟩ := ih _ hg' hin
    refine ⟨insert χ D, T, hd.insert _, forall_mem_insert.mpr ⟨hχ,had⟩, ht.trans hs', ht',
      ?_, forall_mem_insert.mpr ⟨fun _ h ↦ hx' _ (ht h),hk⟩⟩
    let J := paired (C ∪ insert χ D)
    have hsub : insert χ C ⊆ C ∪ insert χ D :=
      insert_subset (Or.inr (mem_insert _ _)) subset_union_left
    refine J.mono (J.union (lift_small hsub hi') (lift_small
      (union_subset_union_right C (subset_insert _ _)) hm)) ?_
    intro j hj
    obtain ⟨n, hn, hjn⟩ := mem_iUnion₂.mp hj
    by_cases he : j = i n
    · exact .inl ⟨n, ht hn, he.symm⟩
    exact .inr (mem_iUnion₂.mpr ⟨n, hn, Finset.mem_erase.mpr ⟨he, hjn⟩⟩)

private theorem cover {Q : Type} [Countable Q] [Nonempty Q]
    (ha : Suitable (paired C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (L : Q → Dual) (d : Q → ℕ)
    (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0)) :
    ∃ (D : Set Character) (f : ℕ → ℕ), D.Countable ∧ (∀ χ ∈ D, admits (insert (x ∘ f) A) χ) ∧
      (∀ n, n ≤ f n) ∧ ∀ q,
      (paired (C ∪ D)).small (⋃ n, extra (L q) (d q) (x (f n))) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat Q
  choose g hg hsub using fun j n ↦ extra_size (L (e j)) (d (e j)) (x n)
  let B := {T : Set ℕ // T.Infinite}
  have hp (j : ℕ) (S : B) :
      ∃ (D : Set Character) (T : B), D.Countable ∧ (∀ χ ∈ D, admits A χ) ∧ T.val ⊆ S.val ∧
        (paired (C ∪ D)).small (⋃ n ∈ T.val, (g j n : Set I)) ∧
        ∀ χ ∈ D, ∀ m ∈ T.val, χ (x m) = 0 := by
    obtain ⟨D,T,hd,hχ,ht,hT,h,hk⟩ := thin_finite ha hc hz x hx _ _ (hg j) S.property
    exact ⟨D, ⟨T,hT⟩, hd, hχ, ht, h, hk⟩
  choose D T hd hχ ht hm hk using hp
  let S : ℕ → B := Nat.rec ⟨univ, infinite_univ⟩ (fun j V ↦ T j V)
  have hs : Antitone (fun j ↦ (S j).val) := antitone_nat_of_succ_le fun j ↦ ht j (S j)
  choose f hf hn using fun n ↦ (S (n+1)).property.exists_gt n
  refine ⟨⋃ n, D n (S n), f, countable_iUnion (fun n ↦ hd n _), ?_, fun n ↦ (hn n).le, ?_⟩
  · intro χ hξ
    obtain ⟨j,h⟩ := mem_iUnion.mp hξ
    have h0 := hχ j _ χ h
    refine ⟨forall_mem_insert.mpr ⟨?_,h0.1⟩,h0.2⟩
    exact (eventually_ge_atTop j).mono fun n hnj ↦
      hk j _ χ h _ (hs (Nat.succ_le_succ hnj) (hf n))
  intro q
  obtain ⟨j, rfl⟩ := he q
  have hh := lift_small (union_subset_union_right C (subset_iUnion (fun n ↦ D n (S n)) j))
    (hm j (S j))
  have hfin : (⋃ n ∈ Iio j, (g j (f n) : Set I)).Finite :=
    (finite_Iio j).biUnion fun n _ ↦ (g j (f n)).finite_toSet
  let J := paired (C ∪ ⋃ n, D n (S n))
  refine J.mono (J.union (J.finite hfin) hh) ?_
  intro i hi
  obtain ⟨n,h⟩ := mem_iUnion.mp hi
  rcases lt_or_ge n j with hnj | hnj
  · exact .inl (mem_iUnion₂.mpr ⟨n, hnj, hsub j (f n) h⟩)
  exact .inr (mem_iUnion₂.mpr ⟨f n, hs (Nat.succ_le_succ hnj) (hf n), hsub j (f n) h⟩)

/-- The added characters respect the new limit as well as the old ones. -/
theorem thin (ha : Suitable (paired C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (x : ℕ → K) (hx : Tendsto x atTop (𝓝 0)) :
    ∃ (D : Set Character) (g : ℕ → ℕ), D.Countable ∧
      (∀ χ ∈ D, admits (insert (x ∘ g) A) χ) ∧
      Tendsto g atTop atTop ∧ Suitable (paired (C ∪ D)) (insert (x ∘ g) A) := by
  classical
  have : Countable A := hc.to_subtype
  have : Countable (range x) := (countable_range x).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset A × ℕ × ℕ)
  let B (n : ℕ) := Subtype.val '' ((e n).1 : Set A)
  let L (n : ℕ) := allowed (B n) (e n).2.1
  let d (n : ℕ) := (e n).2.2
  have hl (n : ℕ) : Nice (L n) := fun _ hf ↦ hf.1
  let G (q : ℕ × Finset (range x)) := cut (L q.1) (Subtype.val '' (q.2 : Set (range x)))
  obtain ⟨D, f, hd, hχ, hf, hcov⟩ := cover ha hc hz G (fun q ↦ d q.1) x hx
  let J := paired (C ∪ D)
  have hs (n : ℕ) : Safe J (L n) :=
    lift_suitable subset_union_left ha _ (image_subset_iff.mpr fun y _ ↦ y.property)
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
  have hft : Tendsto f atTop atTop := tendsto_atTop_mono hf tendsto_id
  obtain ⟨g, hg, hp⟩ := SequentialMasks.thin_aux _ (hx.comp hft) J L d hl hs hex
  have hgt : Tendsto g atTop atTop := tendsto_atTop_mono hg tendsto_id
  refine ⟨D, f ∘ g, hd, ?_, hft.comp hgt, ?_⟩
  · intro χ h
    obtain ⟨hh,hr⟩ := hχ χ h
    exact ⟨forall_mem_insert.mpr ⟨hgt.eventually (hh _ (mem_insert _ _)),
      fun z hz ↦ hh z (.inr hz)⟩,hr⟩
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

end TopologyByExample.OpenProblems.Resolved.PairMasks
