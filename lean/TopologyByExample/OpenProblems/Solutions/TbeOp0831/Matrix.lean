/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0831.Coloring

/-!
# A binary matrix with dense blocks and small spread in finite powers

Each block has a countable set of prefixes. The suffixes have a dense background
with two kinds of exceptions. A countable set of blocks is given some prescribed
zeroes to defeat countable dense subsets. A rectangular coloring ensures that no
ω₂-sized family of finite tuples can be isolated by finitely many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal Function TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

private abbrev Row := Omega2 × ℕ × Omega1

private theorem prod_le {A B : Type} {κ : Cardinal} (hk : ℵ₀ ≤ κ)
    (ha : #A ≤ κ) (hb : #B ≤ κ) : #(A × B) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hk ha hb

private theorem onto {A B : Type} [Nonempty B] (h : #B ≤ #A) :
    ∃ f : A → B, Surjective f := by
  obtain ⟨e⟩ := (le_def _ _).mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

private theorem repeat_onto {I A : Type} [LinearOrder I] [WellFoundedLT I] [Infinite I]
    [Nonempty A] (h : #A ≤ #I) (he : #I = cof I)
    (ht : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop)) :
    ∃ f : I → A, ∀ a (b : I), ∃ i, b ≤ i ∧ f i = a := by
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk I) h (le_refl (#I)))
  refine ⟨fun i ↦ (g i).1, fun a b ↦ ?_⟩
  have hs : #(Iio b) < cof I := (Cardinal.mk_Iio_lt b ht).trans_eq he
  obtain ⟨j, hj⟩ := exists_bound_of_lt_cof (s := (fun i ↦ (g i).2) '' Iio b)
    (mk_image_le.trans_lt hs)
  obtain ⟨i, hi⟩ := hg (a, j)
  have h₁ := congrArg Prod.fst hi
  have h₂ := congrArg Prod.snd hi
  exact ⟨i, le_of_not_gt fun his ↦ (hj _ ⟨i, his, rfl⟩).ne h₂, h₁⟩

private theorem dense_family {I A B : Type} [Infinite I] [Nonempty B]
    (ha : #A ≤ 2 ^ #I) (hb : #B ≤ #I) :
    ∃ u : I → A → B, ∀ (F : Finset A) (v : A → B), ∃ i, ∀ a ∈ F, u i a = v a := by
  classical
  obtain ⟨e⟩ := (le_def A (Set I)).mp (ha.trans_eq mk_set.symm)
  let Test := Finset I × Finset (Finset I × B)
  have hTest : #Test ≤ #I := by
    apply prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le
    rw [mk_finset_of_infinite]
    exact prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le hb
  obtain ⟨t, ht⟩ := onto hTest
  let key (s : Finset I) (a : A) := s.filter (· ∈ e a)
  let lookup (q : Test) (a : A) :=
    if h : ∃ b, (key q.1 a, b) ∈ q.2 then h.choose else Classical.choice inferInstance
  refine ⟨fun i ↦ lookup (t i), fun F v ↦ ?_⟩
  have hd (p : A × A) : ∃ i : I, (i ∈ e p.1 ↔ i ∈ e p.2) → p.1 = p.2 := by
    by_contra! h
    exact (h (Classical.choice inferInstance)).2 (e.injective (Set.ext (fun i ↦ (h i).1)))
  choose d hd using hd
  let s := (F ×ˢ F).image d
  have hkey (x y : A) (hx : x ∈ F) (hy : y ∈ F) (h : key s x = key s y) : x = y := by
    have hm : d (x, y) ∈ s := Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩
    have he : d (x, y) ∈ key s x ↔ d (x, y) ∈ key s y := by rw [h]
    exact hd (x, y) (by simpa only [key, Finset.mem_filter, hm, true_and] using he)
  let m := F.image fun a ↦ (key s a, v a)
  obtain ⟨i, hi⟩ := ht (s, m)
  refine ⟨i, fun a ha' ↦ ?_⟩
  change lookup (t i) a = v a
  rw [hi]
  have h : ∃ b, (key s a, b) ∈ m := ⟨v a, Finset.mem_image.mpr ⟨a, ha', rfl⟩⟩
  have he : lookup (s, m) a = h.choose := by simp only [lookup, h, ↓reduceDIte]
  obtain ⟨b, hb', eq⟩ := Finset.mem_image.mp h.choose_spec
  obtain ⟨hk, hv⟩ := Prod.mk.inj eq
  exact he.trans (hv.symm.trans (congrArg v (hkey _ _ hb' ha' hk)))

private theorem ho : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le

private theorem ho₂ : ℵ₀ ≤ (succ ℵ₁ : Cardinal) := ho.trans (le_succ _)

private theorem row_size : #Row ≤ succ ℵ₁ :=
  prod_le ho₂ mk_omega2.le (prod_le ho₂ (mk_nat.le.trans ho₂)
    (mk_omega1.le.trans (le_succ _)))

private theorem prefix_family :
    ∃ p : Omega2 → ℕ → Omega2 → Bool, ∀ a (F : Finset Omega2) (v : Omega2 → Bool),
      ∃ n, ∀ ξ ∈ F, ξ < a → p a n ξ = v ξ := by
  have hn : #(Bool) ≤ #ℕ := (mk_le_aleph0 (α := Bool)).trans_eq mk_nat.symm
  choose u hu using fun a ↦ dense_family
    ((mk_Iio_le a).trans (aleph_one_le_iff.mpr (mk_nat.symm.trans_lt (cantor _)))) hn
  let p (a : Omega2) (n : ℕ) (ξ : Omega2) := if h : ξ < a then u a n ⟨ξ, h⟩ else false
  refine ⟨p, fun a F v ↦ ?_⟩
  obtain ⟨n, h⟩ := hu a (F.subtype (· < a)) (fun ξ ↦ v ξ.val)
  refine ⟨n, fun ξ hξ hξa ↦ ?_⟩
  simpa only [p, hξa, ↓reduceDIte] using h ⟨ξ, hξa⟩ (Finset.mem_subtype.mpr hξ)

private theorem bound₁ {s : Set Omega1} (hs : s.Countable) : ∃ i, ∀ x ∈ s, x < i :=
  exists_bound_of_lt_cof ((le_aleph0_iff_set_countable.mpr hs).trans_lt aleph0_lt_cof_omega1)

/-- The sets of block numbers with zero overrides are countable in each column.
Every countable collection of rows is overridden somewhere. -/
private theorem zero_sets :
    ∃ (Q : Omega2 → Set Omega2) (L : Omega2 → Omega1),
      (∀ ξ, (Q ξ).Countable) ∧ ∀ S : Set Row, S.Countable →
        ∃ ξ, ∀ r ∈ S, r.1 < ξ ∧ r.1 ∈ Q ξ ∧ r.2.2 < L ξ := by
  let : Infinite Omega2 := infinite_iff.mpr (ho₂.trans_eq mk_omega2.symm)
  obtain ⟨g, hg⟩ := repeat_onto
    ((prod_le ho₂ mk_omega2.le (mk_omega1.le.trans (le_succ _))).trans_eq mk_omega2.symm)
    (mk_omega2.trans cof_omega2.symm) (by rw [mk_omega2, Ordinal.type_toType])
  let Q (ξ : Omega2) : Set Omega2 :=
    Subtype.val '' (code (g ξ).1 ⁻¹' Iio (g ξ).2)
  refine ⟨Q, fun ξ ↦ (g ξ).2, fun ξ ↦ ?_, fun S hS ↦ ?_⟩
  · exact (((countable_Iio_omega1 _).preimage (DowkerAlephTwo.code (g ξ).1).injective).image _)
  · obtain ⟨b, hb⟩ := exists_gt_of_countable (hS.image Prod.fst)
    let : Countable S := hS.to_subtype
    let f (r : S) := code b ⟨r.val.1, hb _ ⟨r.val, r.property, rfl⟩⟩
    obtain ⟨a, ha⟩ := bound₁ ((countable_range f).union (hS.image (fun r ↦ r.2.2)))
    obtain ⟨ξ, hξ, hgξ⟩ := hg (b, a) b
    refine ⟨ξ, fun r hr ↦ ?_⟩
    have hrb := hb r.1 ⟨r, hr, rfl⟩
    refine ⟨hrb.trans_le hξ, ?_, ?_⟩
    · unfold Q
      rw [hgξ]
      exact ⟨⟨r.1, hrb⟩, ha _ (.inl (mem_range_self (⟨r, hr⟩ : S))), rfl⟩
    · simpa only [hgξ] using ha r.2.2 (.inr ⟨r, hr, rfl⟩)

private theorem data_functions :
    ∃ (u : Omega1 → Omega2 → Bool) (bg : Omega1 → Omega1) (cut : Omega1 → Omega1)
      (w : Omega1 → Row → Omega1),
      (∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ) ∧
      (∀ a b, ∃ i, b ≤ i ∧ bg i = a) ∧
      (∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r) := by
  let : Infinite Omega1 := infinite_iff.mpr (ho.trans_eq mk_omega1.symm)
  have h : succ ℵ₁ ≤ 2 ^ #Omega1 := succ_le_iff.mpr (mk_omega1.symm.trans_lt (cantor _))
  obtain ⟨u, hu⟩ := dense_family (mk_omega2.le.trans h)
    ((mk_le_aleph0 (α := Bool)).trans (aleph0_le_mk Omega1))
  obtain ⟨w, hw⟩ := dense_family (row_size.trans h) (le_refl (#Omega1))
  obtain ⟨bg, hbg⟩ := repeat_onto (le_refl (#Omega1)) (mk_omega1.trans cof_omega1.symm)
    (by rw [mk_omega1, Ordinal.type_toType])
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk Omega1)
    (le_refl (#Omega1)) (le_refl (#Omega1)))
  refine ⟨u, bg, fun k ↦ (g k).1, fun k ↦ w (g k).2, hu, hbg, ?_⟩
  intro F v
  obtain ⟨i, hi⟩ := hw F v
  obtain ⟨b, hb⟩ := bound₁ (F.finite_toSet.countable.image (fun r ↦ r.2.2))
  obtain ⟨k, hk⟩ := hg (b, i)
  refine ⟨k, fun r hr ↦ ?_⟩
  simpa only [hk] using And.intro (hb _ ⟨r, hr, rfl⟩) (hi r hr)

private theorem fun_size {A B : Type} [Finite A] (hB : #B ≤ ℵ₁) : #(A → B) ≤ ℵ₁ := by
  let := Fintype.ofFinite A
  rw [mk_arrow, lift_id, lift_id, mk_fintype A]
  exact (power_le_power_right hB).trans (power_nat_le ho)

/-- Pressing down on points of cofinality ω₁ keeps all earlier zero overrides
uniformly bounded. -/
private theorem avoid (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (F : Omega2 → Finset Omega2) :
    ∃ S : Set Omega2, IsStationary S ∧
      ∀ u ∈ S, ∀ t ∈ S, ∀ a, u ≤ a → a < t → ∀ ξ ∈ F t, a ∉ Q ξ := by
  have hex (t) (ht : t ∈ E) : ∃ b < t, ∀ a < t, ∀ ξ ∈ F t, a ∈ Q ξ → a < b := by
    let V : Set Omega2 := ⋃ ξ ∈ (F t : Set Omega2), Q ξ
    have hV : V.Countable := (F t).finite_toSet.countable.biUnion fun ξ _ ↦ hQ ξ
    obtain ⟨b, hb, hb'⟩ := exists_bound_of_mem_E ht (hV.mono (inter_subset_left
      (s := V) (t := Iio t))) (fun _ h ↦ h.2)
    exact ⟨b, hb, fun a ha ξ hξ h ↦ hb' a ⟨mem_iUnion₂.mpr ⟨ξ, hξ, h⟩, ha⟩⟩
  choose! g hg hg' using hex
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton
    aleph0_lt_cof_omega2.ne' isStationary_E hg
  refine ⟨_, stationary_inter_club hb (isClub_Ioi b), ?_⟩
  intro u hu t ht a hua hat ξ hξ ha
  have h : a < g t := hg' t ht.1.1 a hat ξ hξ ha
  have hgt : g t = b := ht.1.2
  exact (h.trans_eq hgt).not_ge ((show b < u from hu.2).le.trans hua)

private abbrev Mark (R : Finset Omega2) :=
  Option (R × ℕ × Omega1) × Omega1 × (R → Bool)

private theorem mark_size (R : Finset Omega2) (d : ℕ) :
    #(Omega1 × (Fin d → Mark R)) ≤ ℵ₁ := by
  refine prod_le ho mk_omega1.le (fun_size (prod_le ho ?_ (prod_le ho mk_omega1.le ?_)))
  · rw [mk_option]
    exact add_le_of_le ho (prod_le ho ((lt_aleph0_of_finite _).le.trans ho)
      (prod_le ho (mk_nat.le.trans ho) mk_omega1.le)) (one_le_aleph0.trans ho)
  · exact fun_size (mk_le_aleph0.trans ho)

private def root_row (R : Finset Omega2) (r : Row) : Option (R × ℕ × Omega1) :=
  if h : r.1 ∈ R then some (⟨r.1, h⟩, r.2) else none

private theorem root_row_eq {R : Finset Omega2} {r s : Row}
    (h : root_row R r = root_row R s) (hr : r.1 ∈ R) : r = s := by
  by_cases hs : s.1 ∈ R
  · simp only [root_row, hr, hs, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq,
      Subtype.mk.injEq] at h
    exact Prod.ext h.1 h.2
  · simp [root_row, hr, hs] at h

private def active (B : Omega2 → Finset Omega2) (t : Omega2) : Finset Omega2 :=
  (B t).filter (t ≤ ·)

/-- Rectangular homogeneity makes one entire tuple match another on every
coordinate of the latter's isolating cylinder. -/
private theorem spread (x : Row → Omega2 → Bool)
    (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (c : Omega2 → Omega2 → Omega1)
    (hc' : ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ y ∈ F a, a ≤ y) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ y ∈ F u, y < t) ∧
        ∀ y ∈ F u, ∀ ξ ∈ F t, c y ξ = k)
    (u : Omega1 → Omega2 → Bool) (cut : Omega1 → Omega1) (w : Omega1 → Row → Omega1)
    (hu : ∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ)
    (hw : ∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r)
    (hcoded : ∀ r ξ, r.1 < ξ → r.1 ∉ Q ξ → r.2.2 < cut (c r.1 ξ) →
      x r ξ = u (w (c r.1 ξ) r) ξ)
    (d : ℕ) (z : Omega2 → Fin d → Row) (F : Omega2 → Finset Omega2) :
    ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ := by
  classical
  let B (t : Omega2) := F t ∪ Finset.univ.image (fun j ↦ (z t j).1)
  have hB (t j) : (z t j).1 ∈ B t :=
    Finset.mem_union.mpr (.inr (Finset.mem_image_of_mem _ (Finset.mem_univ j)))
  obtain ⟨S, hS, hav⟩ := avoid Q hQ F
  obtain ⟨R, hR⟩ := stationary_root aleph0_lt_cof_omega2 hS B
  choose v hv using fun t r ↦ hu (F t) (x r)
  choose k hk using fun t ↦ hw (Finset.univ.image (z t)) (v t)
  have hk' (t j) := hk t (z t j) (Finset.mem_image_of_mem (z t) (Finset.mem_univ j))
  let mark (t : Omega2) (j : Fin d) : Mark R :=
    (root_row R (z t j), w (k t) (z t j), fun ξ ↦ x (z t j) ξ.val)
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega2 hR
    (fun t ↦ (k t, mark t)) ((mark_size R d).trans_lt aleph_one_lt_cof_omega2)
  obtain ⟨a, ha, t, ht, hat, halt, hrect⟩ := hc' hm (active B)
    (fun _ _ _ h ↦ (Finset.mem_filter.mp h).2) m.1
  have eka : k a = m.1 := congrArg Prod.fst ha.2
  have hs (j) : mark a j = mark t j :=
    congrFun (congrArg Prod.snd (ha.2.trans ht.2.symm)) j
  refine ⟨a, t, hat.ne, fun j ξ hξ ↦ ?_⟩
  by_cases hr : (z a j).1 < a
  · have hm' : (z a j).1 ∈ R := by
      rw [← ha.1.2]
      exact Finset.mem_filter.mpr ⟨hB a j, hr⟩
    rw [root_row_eq (congrArg Prod.fst (hs j)) hm']
  by_cases hξt : ξ < t
  · have hmem : ξ ∈ R := by
      rw [← ht.1.2]
      exact Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), hξt⟩
    exact congrFun (congrArg (fun q : Mark R ↦ q.2.2) (hs j)) ⟨ξ, hmem⟩
  have hb : (z a j).1 ∈ active B a := Finset.mem_filter.mpr ⟨hB _ _, le_of_not_gt hr⟩
  have hcξ : c (z a j).1 ξ = k a := (hrect _ hb _
    (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), le_of_not_gt hξt⟩)).trans eka.symm
  have hQ' := hav a ha.1.1 t ht.1.1 _ (le_of_not_gt hr) (halt _ hb) ξ hξ
  have hw' : w (k a) (z a j) = w (k t) (z t j) :=
    congrArg (fun q : Mark R ↦ q.2.1) (hs j)
  have hcut : (z a j).2.2 < cut (c (z a j).1 ξ) := hcξ.symm ▸ (hk' a j).1
  rw [hcoded _ _ ((halt _ hb).trans_le (le_of_not_gt hξt)) hQ' hcut,
    hcξ, hw', (hk' t j).2, hv t _ _ hξ]

/-- A binary matrix whose blocks are dense with countable prefixes, whose
rows have no countable dense subset, and whose finite powers have no
discrete family of size ω₂. -/
theorem exists_matrix :
    ∃ x : Omega2 × ℕ × Omega1 → Omega2 → Bool,
      (∀ (a : Omega2) (F : Finset Omega2) (v : Omega2 → Bool),
        ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ) ∧
      (∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
        x (a, n, i) ξ = x (a, n, j) ξ) ∧
      (∀ S : Set (Omega2 × ℕ × Omega1), S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false) ∧
      (∀ (d : ℕ) (z : Omega2 → Fin d → Omega2 × ℕ × Omega1) (F : Omega2 → Finset Omega2),
        ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ) := by
  classical
  obtain ⟨p, hp⟩ := prefix_family
  obtain ⟨Q, L, hQ, hL⟩ := zero_sets
  obtain ⟨c, hc'⟩ := exists_coloring
  obtain ⟨u, bg, cut, w, hu, hbg, hw⟩ := data_functions
  let x (r : Row) (ξ : Omega2) :=
    if ξ < r.1 then p r.1 r.2.1 ξ
    else if r.1 ∈ Q ξ ∧ r.2.2 < L ξ then false
    else if r.2.2 < cut (c r.1 ξ) then u (w (c r.1 ξ) r) ξ
    else u (bg r.2.2) ξ
  refine ⟨x, ?_, ?_, ?_, spread x Q hQ c hc' u cut w hu hw ?_⟩
  · intro a F v
    obtain ⟨n, hn⟩ := hp a F v
    obtain ⟨l, hl⟩ := hu F v
    obtain ⟨b, hb⟩ := bound₁
      (F.finite_toSet.countable.image (fun ξ ↦ max (L ξ) (cut (c a ξ))))
    obtain ⟨i, hbi, hi⟩ := hbg l b
    refine ⟨n, i, fun ξ hξ ↦ ?_⟩
    have hm := (hb _ ⟨ξ, hξ, rfl⟩).trans_le hbi
    obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hm
    by_cases ha : ξ < a
    · simpa only [x, ha, ↓reduceIte] using hn ξ hξ ha
    · simpa only [x, ha, h₁.not_gt, h₂.not_gt, and_false, ↓reduceIte, hi] using hl ξ hξ
  · intro a n i j ξ hξ
    simp only [x, hξ, ↓reduceIte]
  · intro S hS
    obtain ⟨ξ, hξ⟩ := hL S hS
    refine ⟨ξ, fun r hr ↦ ?_⟩
    obtain ⟨hl, hq, hi⟩ := hξ r hr
    simp only [x, hl.not_gt, hq, hi, and_self, ↓reduceIte]
  · intro r ξ hlt hq hi
    simp only [x, hlt.not_gt, hq, false_and, hi, ↓reduceIte]

end TopologyByExample.OpenProblems.TierA.Op0831
