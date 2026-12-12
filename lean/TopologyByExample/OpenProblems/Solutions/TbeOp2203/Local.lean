/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RemainderParovicenko

/-!
# Local dependence of maps into the remainder

We prove the two-factor case with target ℕ* of Theorem 4 of I. Farah,
*Nonhomogeneity in products with βℕ-spaces* (doi:10.1016/j.topol.2007.02.012).
Each clopen test of the values of a map on a compact product admits an infinite
subsequence of identical rows along any sequence of first coordinates. Countable
clopen separation in ℕ* allows us to test infinitely many disjoint regions at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

local notation "S" => StoneCechRemainder

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
variable {f : A × B → S}

/-- A clopen test is constant along an infinite subsequence of rows, uniformly in
the column. At a cluster point a single neighborhood works for every column. -/
private theorem equal_rows [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (C : Clopens S) (x : ℕ → A) :
    ∃ k : ℕ → ℕ, StrictMono k ∧
      ∀ i j y, f (x (k i), y) ∈ C ↔ f (x (k j), y) ∈ C := by
  obtain ⟨a, ha⟩ := exists_clusterPt_of_compactSpace (map x atTop)
  let g : A × B → S := fun p ↦ f (a, p.2)
  have hg : Continuous g := hf.comp (continuous_const.prodMk continuous_snd)
  have ho : IsOpen {p | f p ∈ C ↔ g p ∈ C} := by
    have h := C.isClopen.preimage hf
    have h' := C.isClopen.preimage hg
    convert ((h.inter h').union (h.compl.inter h'.compl)).isOpen using 1
    ext p
    simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
    tauto
  obtain ⟨u, v, hu, -, hau, hv, huv⟩ :=
    generalized_tube_lemma (isCompact_singleton (x := a)) isCompact_univ ho (by
      rintro ⟨z, y⟩ ⟨hz : z = a, -⟩
      subst z
      exact Iff.rfl)
  have hfreq : ∃ᶠ z in map x atTop, z ∈ u :=
    ha.frequently (hu.mem_nhds (hau (mem_singleton a)))
  obtain ⟨k, hk, hk'⟩ := extraction_of_frequently_atTop (frequently_map.mp hfreq)
  have hrow (i : ℕ) (y : B) : f (x (k i), y) ∈ C ↔ f (a, y) ∈ C :=
    huv (show (x (k i), y) ∈ u ×ˢ v from ⟨hk' i, hv (mem_univ _)⟩)
  exact ⟨k, hk, fun i j y ↦ (hrow i y).trans (hrow j y).symm⟩

/-- Two disjoint countable families can be tested simultaneously. -/
private theorem separate (U V : ℕ → Clopens S)
    (h : ∀ i j, Disjoint (U i : Set S) (V j)) :
    ∃ C : Clopens S, (∀ i, (U i : Set S) ⊆ C) ∧ (∀ i, (V i : Set S) ⊆ (C : Set S)ᶜ) := by
  obtain ⟨C, hC, hC'⟩ := StoneCechRemainder.countableSeparation U V
    (disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr (h i))
  exact ⟨C, fun i ↦ (subset_iUnion _ i).trans hC, fun i ↦ (subset_iUnion _ i).trans hC'⟩

/-- Separate the even and odd shells. -/
private theorem alternate {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ C : Clopens S, (∀ i, (U (2 * i) : Set S) ⊆ C) ∧
      (∀ i, (U (2 * i + 1) : Set S) ⊆ (C : Set S)ᶜ) :=
  separate (fun i ↦ U (2 * i)) (fun i ↦ U (2 * i + 1)) fun i j ↦ h _ _ (by omega)

/-- Retain infinitely many shells inside one clopen set missing a prescribed point. -/
private theorem thin (s : S) {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ (k : ℕ → ℕ) (C : Clopens S), StrictMono k ∧ s ∉ C ∧ ∀ i, (U (k i) : Set S) ⊆ C := by
  obtain ⟨C, h₀, h₁⟩ := alternate h
  by_cases hs : s ∈ C
  · exact ⟨fun i ↦ 2 * i + 1, ⟨_, C.isClopen.compl⟩, by intro i j hij; dsimp; omega,
      fun h' ↦ h' hs, h₁⟩
  · exact ⟨fun i ↦ 2 * i, C, by intro i j hij; dsimp; omega, hs, h₀⟩

/-- Within a clopen set collect finitely many prescribed values, except for the
distinguished point, into a clopen set avoiding that point. -/
private theorem collect (s : S) {V : Set S} (hV : IsClopen V) {F : Set S} (hF : F.Finite) :
    ∃ T : Clopens S, s ∉ T ∧ (T : Set S) ⊆ V ∧ ∀ z ∈ F, z ∈ V → z ≠ s → z ∈ T := by
  obtain ⟨H, hH, hs, h⟩ := exists_isClopen_mem_of_isOpen
    (hF.sdiff (t := {s})).isClosed.isOpen_compl (show s ∈ (F \ {s})ᶜ from fun hz ↦ hz.2 rfl)
  exact ⟨⟨_, hV.inter hH.compl⟩, fun hz ↦ hz.2 hs, inter_subset_left,
    fun z hz hzV hne ↦ ⟨hzV, fun hzH ↦ h hzH ⟨hz, hne⟩⟩⟩

/-- Independently of any variation in the second axis, values on the first axis
distinct from the base value force the values in the corresponding rows locally. -/
private theorem axis [CompactSpace A] [CompactSpace B] (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) → f p = f (p.1, b) := by
  by_contra hn
  have hbad : ∃ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) ∧ f p ≠ f (p.1, b) :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let s := f (a, b)
  let W := (A × B) × Clopens S × Clopens S
  let U (w : W) : Set S := (w.2.1 : Set S) ∪ w.2.2
  let P (w : W) := s ∉ U w ∧ Disjoint (w.2.1 : Set S) w.2.2 ∧
    f (w.1.1, b) ∈ w.2.1 ∧ (f w.1 ≠ s → f w.1 ∈ w.2.2)
  let r (v w : W) := Disjoint (U v) (U w) ∧ f (v.1.1, w.1.2) ∈ v.2.1
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, U w)ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset
      fun w _ ↦ w.2.1.isClopen.union w.2.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ v.2.1 := by
      apply F.eventually_all.mpr
      intro v hv
      exact ((v.2.1.isClopen.isOpen.preimage
        (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds (hF v hv).2.2.1)
    have hx : ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ∈ V :=
      (hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds hs
    obtain ⟨p, ⟨hne, hd⟩, hp, hpx, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and (hx.and hrow))).exists
    obtain ⟨R, hR, hR₁, hR₂⟩ := exists_isClopen_mem_of_isOpen
      (hV.isOpen.inter ((isClosed_singleton (x := s)).union
        (isClosed_singleton (x := f p))).isOpen_compl)
      (show f (p.1, b) ∈ V ∩ ({s} ∪ {f p})ᶜ from ⟨hpx, fun h ↦ h.elim hne hd.symm⟩)
    have hsR : s ∉ R := fun h ↦ (hR₂ h).2 (Or.inl rfl)
    have hdR : f p ∉ R := fun h ↦ (hR₂ h).2 (Or.inr rfl)
    obtain ⟨T, hsT, hT, hdT⟩ := collect s (hV.inter hR.compl) (finite_singleton (f p))
    refine ⟨(p, ⟨R, hR⟩, T), ⟨fun h ↦ h.elim hsR hsT, disjoint_left.mpr
      (fun _ hz hz' ↦ (hT hz').2 hz), hR₁, hdT _ rfl ⟨hp, hdR⟩⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr ?_, hpr v hv⟩
    intro z hz hz'
    have hzV : z ∈ V := hz'.elim (fun h ↦ (hR₂ h).1) (fun h ↦ (hT h).1)
    exact hzV (mem_iUnion₂.mpr ⟨v, hv, hz⟩)
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint (U (w i)) (U (w j)) := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨C, hC, hC'⟩ := separate (fun i ↦ (w i).2.1) (fun i ↦ (w i).2.2) (by
    intro i j
    by_cases hij : i = j
    · subst j
      exact (hw i).2.1
    · exact (hd i j hij).mono subset_union_left subset_union_right)
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2.1)
    (fun i j hij ↦ (hd i j hij).mono subset_union_left subset_union_left)
  obtain ⟨l, hl, he⟩ := equal_rows hf (C ⊓ D) (fun i ↦ (w (k i)).1.1)
  have hcross := (hr _ _ (hk (hl (Nat.zero_lt_one)))).2
  have hdiag : f (w (k (l 1))).1 ∈ C ⊓ D :=
    (he 0 1 (w (k (l 1))).1.2).mp ⟨hC _ hcross, hD _ hcross⟩
  have hne : f (w (k (l 1))).1 ≠ s := fun h ↦ hs (h ▸ hdiag.2)
  exact hC' _ ((hw _).2.2.2 hne) hdiag.1

/-- When both axes take the base value, the product must do so as well locally.
Choose disjoint shells indexed by the later entry of a pair. A first clopen test
eliminates all occurrences of the base value on a submatrix. A second, alternating
test then distinguishes any two even rows. -/
private theorem axes_base [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) = f (a, b) ∧ f (a, p.2) = f (a, b) → f p = f (a, b) := by
  by_contra hn
  let s := f (a, b)
  have hbad : ∃ᶠ p in 𝓝 (a, b), (f (p.1, b) = s ∧ f (a, p.2) = s) ∧ f p ≠ s :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let W := (A × B) × Clopens S
  let P (w : W) := s ∉ w.2 ∧ (f (w.1.1, b) = s ∧ f (a, w.1.2) = s) ∧ f w.1 ∈ w.2
  let r (v w : W) := Disjoint (v.2 : Set S) w.2 ∧
    (f (v.1.1, w.1.2) ≠ s → f (v.1.1, w.1.2) ∈ w.2) ∧
    (f (w.1.1, v.1.2) ≠ s → f (w.1.1, v.1.2) ∈ w.2)
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, (w.2 : Set S))ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset fun w _ ↦ w.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ V ∧ f (p.1, v.1.2) ∈ V := by
      apply F.eventually_all.mpr
      intro v hv
      have h₁ : f (v.1.1, b) ∈ V := (hF v hv).2.1.1.symm ▸ hs
      have h₂ : f (a, v.1.2) ∈ V := (hF v hv).2.1.2.symm ▸ hs
      exact Eventually.and
        ((hV.isOpen.preimage (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds h₁)
        ((hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds h₂)
    obtain ⟨p, ⟨heq, hne⟩, hp, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and hrow)).exists
    obtain ⟨T, hsT, hT, hmem⟩ := collect s hV
      (((F.finite_toSet.image fun v ↦ f (v.1.1, p.2)).union
        (F.finite_toSet.image fun v ↦ f (p.1, v.1.2))).insert (f p))
    refine ⟨(p, T), ⟨hsT, heq, hmem _ (mem_insert _ _) hp hne⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr (fun _ hz hz' ↦ hT hz' (mem_iUnion₂.mpr ⟨v, hv, hz⟩)),
      hmem _ (Or.inr (Or.inl ⟨v, hv, rfl⟩)) (hpr v hv).1,
      hmem _ (Or.inr (Or.inr ⟨v, hv, rfl⟩)) (hpr v hv).2⟩
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint ((w i).2 : Set S) (w j).2 := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2) hd
  obtain ⟨l, hl, he⟩ := equal_rows hf D (fun i ↦ (w (k i)).1.1)
  let u := k ∘ l
  have hu : StrictMono u := hk.comp hl
  let x (i : ℕ) := (w (u i)).1.1
  let y (j : ℕ) := (w (u j)).1.2
  have hne (i j : ℕ) : f (x i, y j) ≠ s := by
    have hmem : f (x i, y j) ∈ D := (he i j (y j)).mpr (hD (l j) (hw _).2.2)
    exact fun h ↦ hs (h ▸ hmem)
  obtain ⟨C, h₀, h₁⟩ := alternate (U := fun i ↦ (w (u i)).2)
    (fun i j hij ↦ hd _ _ (hu.injective.ne hij))
  obtain ⟨m, hm, he'⟩ := equal_rows hf C (fun i ↦ x (2 * i))
  have hlt := hm Nat.zero_lt_one
  have hlo : 2 * m 0 < 2 * m 0 + 1 := by omega
  have hhi : 2 * m 0 + 1 < 2 * m 1 := by omega
  have hout := h₁ (m 0) ((hr _ _ (hu hlo)).2.1 (hne _ _))
  have hin := h₀ (m 1) ((hr _ _ (hu hhi)).2.2 (hne _ _))
  exact hout ((he' 0 1 (y (2 * m 0 + 1))).mpr hin)

/-- The two axes cannot both vary arbitrarily close to the base point. Otherwise
their values can be chosen distinct and each must equal the value at the opposite
corner of the rectangle. -/
private theorem constant_axis [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ x in 𝓝 a, f (x, b) = f (a, b)) ∨ (∀ᶠ y in 𝓝 b, f (a, y) = f (a, b)) := by
  by_contra hn
  obtain ⟨hx, hy⟩ := not_or.mp hn
  have h := (axis hf a b).and ((continuous_swap.tendsto (a, b)).eventually
    (axis (hf.comp continuous_swap) b a))
  rw [eventually_iff, nhds_prod_eq, mem_prod_iff] at h
  obtain ⟨U, hU, V, hV, hUV⟩ := h
  obtain ⟨x, hne, hxu⟩ :=
    ((not_eventually.mp hx).and_eventually (eventually_mem_set.mpr hU)).exists
  have hdiff : ∀ᶠ y in 𝓝 b, f (a, y) ≠ f (x, b) :=
    ((isClosed_singleton (x := f (x, b))).isOpen_compl.preimage
      (hf.comp (Continuous.prodMk_right a))).mem_nhds (Ne.symm hne)
  obtain ⟨y, hne', hyv, hd⟩ :=
    ((not_eventually.mp hy).and_eventually ((eventually_mem_set.mpr hV).and hdiff)).exists
  obtain ⟨h₁, h₂⟩ := hUV (show (x, y) ∈ U ×ˢ V from ⟨hxu, hyv⟩)
  exact hd ((h₂ hne').symm.trans (h₁ hne))

/-- Every continuous map from a product of two compact spaces to ℕ* depends
on at most one coordinate on a neighborhood of each point. -/
theorem local_factor {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] [CompactSpace B] {f : A × B → S} (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ p in 𝓝 (a, b), f p = f (p.1, b)) ∨ (∀ᶠ p in 𝓝 (a, b), f p = f (a, p.2)) := by
  have h := axes_base hf a b
  rcases constant_axis hf a b with hx | hy
  · right
    have h' := (continuous_swap.tendsto (a, b)).eventually (axis (hf.comp continuous_swap) b a)
    filter_upwards [h, h', (continuous_fst.tendsto (a, b)).eventually hx] with p hp hp' h₁
    by_cases h₂ : f (a, p.2) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₂.symm
    · exact hp' h₂
  · left
    filter_upwards [h, axis hf a b, (continuous_snd.tendsto (a, b)).eventually hy]
      with p hp hp' h₂
    by_cases h₁ : f (p.1, b) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₁.symm
    · exact hp' h₁

end TopologyByExample.OpenProblems.Solutions.TbeOp2203
