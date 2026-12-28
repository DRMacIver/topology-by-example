/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FiniteMasks.Step
import all TopologyByExample.OpenProblems.Resolved.SequentialMasks.Choose

/-!
# Protecting all coordinates of a finite tuple

Treat one coordinate at a time, asking all new characters to respect the selected
terms of the entire tuple. Earlier protections pass to the final subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function


namespace TopologyByExample.OpenProblems.Resolved.FiniteMasks

open RowForms Masks SequentialMasks

variable {A : Set (ℕ → K)} {C : Set Character}

variable {N : ℕ}

/-- The character preserves the null limit of a sequence of N-tuples. -/
def Fits (x : ℕ → Fin N → K) (χ : Character) : Prop :=
  ∀ a, ∀ᶠ n in atTop, χ (x n a) = 0

theorem Fits.comp {x : ℕ → Fin N → K} {χ : Character} {f : ℕ → ℕ}
    (h : Fits x χ) (hf : Tendsto f atTop atTop) : Fits (x ∘ f) χ :=
  fun a ↦ hf.eventually (h a)

private theorem thin_finite (ha : Suitable (stretched C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (x : ℕ → Fin N → K)
    (hx : ∀ a, Tendsto (fun k ↦ x k a) atTop (𝓝 0))
    (d : ℕ) (g : ℕ → Finset I) (hg : ∀ n, (g n).card ≤ d) {S : Set ℕ} (hs : S.Infinite) :
    ∃ (D : Set Character) (T : Set ℕ), D.Countable ∧ (∀ χ ∈ D, admits A χ) ∧
      T ⊆ S ∧ T.Infinite ∧ (stretched (C ∪ D)).small (⋃ n ∈ T, (g n : Set I)) ∧
      ∀ χ ∈ D, ∀ m ∈ T, ∀ a, χ (x m a) = 0 := by
  classical
  induction d generalizing S g with
  | zero =>
    refine ⟨∅, S, countable_empty, by simp, Subset.rfl, hs, (stretched _).finite ?_, by simp⟩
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
    let J := stretched (C ∪ insert χ D)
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
    (ha : Suitable (stretched C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (L : Q → Dual) (d : Q → ℕ)
    (x : ℕ → Fin N → K)
    (hx : ∀ a, Tendsto (fun k ↦ x k a) atTop (𝓝 0)) (a : Fin N) :
    ∃ (D : Set Character) (f : ℕ → ℕ), D.Countable ∧
      (∀ χ ∈ D, admits A χ ∧ Fits (x ∘ f) χ) ∧
      (∀ n, n ≤ f n) ∧ ∀ q,
      (stretched (C ∪ D)).small (⋃ n, extra (L q) (d q) (x (f n) a)) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat Q
  choose g hg hsub using fun j n ↦ extra_size (L (e j)) (d (e j)) (x n a)
  let B := {T : Set ℕ // T.Infinite}
  have hp (j : ℕ) (S : B) :
      ∃ (D : Set Character) (T : B), D.Countable ∧ (∀ χ ∈ D, admits A χ) ∧ T.val ⊆ S.val ∧
        (stretched (C ∪ D)).small (⋃ n ∈ T.val, (g j n : Set I)) ∧
        ∀ χ ∈ D, ∀ m ∈ T.val, ∀ a, χ (x m a) = 0 := by
    obtain ⟨D,T,hd,hχ,ht,hT,h,hk⟩ := thin_finite ha hc hz x hx _ _ (hg j) S.property
    exact ⟨D, ⟨T,hT⟩, hd, hχ, ht, h, hk⟩
  choose D T hd hχ ht hm hk using hp
  let S : ℕ → B := Nat.rec ⟨univ, infinite_univ⟩ (fun j V ↦ T j V)
  have hs : Antitone (fun j ↦ (S j).val) := antitone_nat_of_succ_le fun j ↦ ht j (S j)
  choose f hf hn using fun n ↦ (S (n+1)).property.exists_gt n
  refine ⟨⋃ n, D n (S n), f, countable_iUnion (fun n ↦ hd n _), ?_, fun n ↦ (hn n).le, ?_⟩
  · intro χ hξ
    obtain ⟨j,h⟩ := mem_iUnion.mp hξ
    refine ⟨hχ j _ χ h,fun b ↦ ?_⟩
    exact (eventually_ge_atTop j).mono fun n hnj ↦
      hk j _ χ h _ (hs (Nat.succ_le_succ hnj) (hf n)) b
  intro q
  obtain ⟨j, rfl⟩ := he q
  have hh := lift_small (union_subset_union_right C (subset_iUnion (fun n ↦ D n (S n)) j))
    (hm j (S j))
  have hfin : (⋃ n ∈ Iio j, (g j (f n) : Set I)).Finite :=
    (finite_Iio j).biUnion fun n _ ↦ (g j (f n)).finite_toSet
  let J := stretched (C ∪ ⋃ n, D n (S n))
  refine J.mono (J.union (J.finite hfin) hh) ?_
  intro i hi
  obtain ⟨n,h⟩ := mem_iUnion.mp hi
  rcases lt_or_ge n j with hnj | hnj
  · exact .inl (mem_iUnion₂.mpr ⟨n, hnj, hsub j (f n) h⟩)
  exact .inr (mem_iUnion₂.mpr ⟨f n, hs (Nat.succ_le_succ hnj) (hf n), hsub j (f n) h⟩)

/-- The added characters respect the new limit as well as the old ones. -/
private theorem thin_coordinate (ha : Suitable (stretched C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (y : ℕ → Fin N → K)
    (hy : ∀ a, Tendsto (fun k ↦ y k a) atTop (𝓝 0)) (a : Fin N) :
    ∃ (D : Set Character) (g : ℕ → ℕ), D.Countable ∧
      (∀ χ ∈ D, admits A χ ∧ Fits (y ∘ g) χ) ∧
      Tendsto g atTop atTop ∧ Suitable (stretched (C ∪ D)) (insert (fun k ↦ y (g k) a) A) := by
  classical
  let x (k : ℕ) := y k a
  have hx : Tendsto x atTop (𝓝 0) := hy a
  have : Countable A := hc.to_subtype
  have : Countable (range x) := (countable_range x).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset A × ℕ × ℕ)
  let B (n : ℕ) := Subtype.val '' ((e n).1 : Set A)
  let L (n : ℕ) := allowed (B n) (e n).2.1
  let d (n : ℕ) := (e n).2.2
  have hl (n : ℕ) : Nice (L n) := fun _ hf ↦ hf.1
  let G (q : ℕ × Finset (range x)) := cut (L q.1) (Subtype.val '' (q.2 : Set (range x)))
  obtain ⟨D, f, hd, hχ, hf, hcov⟩ := cover ha hc hz G (fun q ↦ d q.1) y hy a
  let J := stretched (C ∪ D)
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
    exact ⟨(hχ χ h).1, (hχ χ h).2.comp hgt⟩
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

theorem admits_mono {A B : Set (ℕ → K)} {χ : Character} (h : A ⊆ B) (hχ : admits B χ) :
    admits A χ :=
  ⟨fun z hz ↦ hχ.1 z (h hz), hχ.2⟩

/-- Protect a finite list of coordinates. Future characters need only respect the
finite set of additional sequences, which may include earlier thinnings of the tuple. -/
theorem protect (ha : Suitable (stretched C) A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (x : ℕ → Fin N → K)
    (hx : ∀ a, Tendsto (fun k ↦ x k a) atTop (𝓝 0)) (T : Finset (Fin N)) :
    ∃ (D : Set Character) (V : Set (ℕ → K)) (g : ℕ → ℕ), D.Countable ∧ V.Finite ∧
      (∀ z ∈ V, Tendsto z atTop (𝓝 0)) ∧
      (∀ χ ∈ D, admits A χ ∧ Fits (x ∘ g) χ) ∧ Tendsto g atTop atTop ∧
      Suitable (stretched (C ∪ D)) (A ∪ V) ∧
      ∀ χ, admits (A ∪ V) χ → ∀ a ∈ T, ∀ᶠ n in atTop, χ (x (g n) a) = 0 := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    exact ⟨∅,∅,id,countable_empty,finite_empty,by simp,by simp,tendsto_id,
      by simpa using ha,by simp⟩
  | @insert a T _ ih =>
    obtain ⟨D,V,g,hd,hv,hz',had,hg,hs,hp⟩ := ih
    have hnull : ∀ z ∈ A ∪ V, Tendsto z atTop (𝓝 0) :=
      fun z h ↦ h.elim (hz z) (hz' z)
    obtain ⟨D',g',hd',had',hg',hs'⟩ := thin_coordinate hs (hc.union hv.countable) hnull
      (x ∘ g) (fun b ↦ (hx b).comp hg) a
    let w (k : ℕ) := x (g (g' k)) a
    refine ⟨D ∪ D',insert w V,g ∘ g',hd.union hd',hv.insert _,
      forall_mem_insert.mpr ⟨(hx a).comp (hg.comp hg'),hz'⟩,?_, hg.comp hg',?_,?_⟩
    · rintro χ (h | h)
      · exact ⟨(had χ h).1,(had χ h).2.comp hg'⟩
      exact ⟨admits_mono subset_union_left (had' χ h).1,(had' χ h).2⟩
    · rw [← union_assoc, union_insert]
      exact hs'
    intro χ hχ b hb
    rcases Finset.mem_insert.mp hb with rfl | h
    · exact hχ.1 w (.inr (mem_insert _ _))
    have hsub : A ∪ V ⊆ A ∪ insert w V := union_subset_union_right _ (subset_insert _ _)
    exact hg'.eventually (hp χ (admits_mono hsub hχ) b h)

end TopologyByExample.OpenProblems.Resolved.FiniteMasks
