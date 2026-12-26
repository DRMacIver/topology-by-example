/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
public import TopologyByExample.Theorems.TowerTreeCompactum
public import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import all TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
import TopologyByExample.Theorems.CantorCubeSequences
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Data.Nat.Pairing

/-!
# Sequential compactness along a refining matrix

Suppose that every compact Hausdorff space of size at most the continuum is sequentially
compact, and conversely every separable sequentially compact compactum has size at most
the continuum. Then the distributivity and dominating numbers are equal.

Use a refining matrix of almost disjoint families with more than continuum many branches.
Fix a tower H of the same height. For a function f replace each node A on level i by the
pairs (r,t) with r in H i, t in A, r ≤ f t and t ≤ f r. The closure of the evaluation points is
sequentially compact. A sequence of distinct evaluation points can be thinned to miss a
level of the tower, while on any sequence of further points the nodes have only countably
many distinct traces. If the height is below the dominating number, each branch survives
for some f. There are only continuum many choices of f. More generally we can escape any
continuum many towers even after taking finite-to-one images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

open CardinalCharacteristics

namespace MaskedMatrix

private abbrev Level := distributivityNumber.ord.ToType
private abbrev Node := Level × Set ℕ

/-- At a single level the sets deciding all the tests form a dense open family. -/
private theorem dense_level (E : Set ℕ → Set ℕ)
    (had : ∀ A B, A ≠ B → (E A ∩ E B).Finite) :
    DenseOpenFamily {D | D.Infinite ∧ ∀ A, D ⊆* E A ∨ (D ∩ E A).Finite} := by
  refine ⟨fun _ h ↦ h.1, fun _ h B hB hBA ↦ ⟨hB, fun A ↦ ?_⟩, fun Y hY ↦ ?_⟩
  · rcases h.2 A with hs | hs
    · exact Or.inl (hBA.trans hs)
    · refine Or.inr ((hBA.union hs).subset fun n hn ↦ ?_)
      exact or_iff_not_imp_left.mpr fun h ↦ ⟨by_contra fun he ↦ h ⟨hn.1, he⟩, hn.2⟩
  · by_cases h : ∃ A, (Y ∩ E A).Infinite
    · obtain ⟨A, hA⟩ := h
      refine ⟨_, ⟨hA, fun B ↦ ?_⟩, inter_subset_left⟩
      by_cases hab : A = B
      · exact Or.inl (hab ▸ almostSubset_of_subset inter_subset_right)
      · exact Or.inr ((had _ _ hab).subset fun _ hx ↦ ⟨hx.1.2, hx.2⟩)
    · push Not at h
      exact ⟨Y, ⟨hY, fun A ↦ Or.inr (h A)⟩, subset_rfl⟩

/-- For traces nested literally whenever they meet, a nonempty trace is determined by
two terms. Choose a point of the trace, then a second one lost at the first strict shrinkage
among traces containing the first. -/
private theorem countable_traces (E : Node → Set ℕ)
    (hn : ∀ s t, s.1 ≤ t.1 → (E s ∩ E t).Nonempty → E t ⊆ E s) :
    (range E).Countable := by
  classical
  let F (p : ℕ × ℕ) := {k | ∀ t, p.1 ∈ E t → p.2 ∈ E t → k ∈ E t}
  refine ((countable_range F).insert ∅).mono ?_
  rintro _ ⟨s, rfl⟩
  rcases (E s).eq_empty_or_nonempty with h | ⟨n, hn'⟩
  · exact Or.inl h
  right
  let I := {i : Level | ∃ A, n ∈ E (i, A) ∧ ¬E s ⊆ E (i, A)}
  by_cases hi : I.Nonempty
  · obtain ⟨i, ⟨A, ha, hst⟩, hmin⟩ := WellFounded.has_min wellFounded_lt I hi
    obtain ⟨m, hm, hm'⟩ := not_subset.mp hst
    refine ⟨(n, m), Subset.antisymm (fun _ h ↦ h s hn' hm) ?_⟩
    intro k hk t ht ht'
    by_contra h
    have hle : i ≤ t.1 := not_lt.mp (hmin t.1 ⟨t.2, ht, fun h' ↦ h (h' hk)⟩)
    exact hm' (hn (i, A) t hle ⟨n, ha, ht⟩ ht')
  · refine ⟨(n, n), Subset.antisymm (fun _ h ↦ h s hn' hn') ?_⟩
    exact fun k hk t ht _ ↦ by_contra fun h ↦ hi ⟨t.1, t.2, ht, fun h' ↦ h (h' hk)⟩

private def band (f : ℕ → ℕ) (R A : Set ℕ) : Set ℕ :=
  {n | n.unpair.1 ∈ R ∧ n.unpair.2 ∈ A ∧ n.unpair.1 ≤ f n.unpair.2 ∧ n.unpair.2 ≤ f n.unpair.1}

private theorem finite_left (f : ℕ → ℕ) {R : Set ℕ} (h : R.Finite) :
    (band f R univ).Finite := by
  refine (h.biUnion fun r _ ↦ (finite_Iic (f r)).image (Nat.pair r)).subset ?_
  exact fun n hn ↦ mem_iUnion₂.mpr ⟨_, hn.1, _, hn.2.2.2, Nat.pair_unpair n⟩

private theorem finite_right (f : ℕ → ℕ) {A : Set ℕ} (h : A.Finite) :
    (band f univ A).Finite := by
  refine (h.biUnion fun t _ ↦ (finite_Iic (f t)).image fun r ↦ Nat.pair r t).subset ?_
  exact fun n hn ↦ mem_iUnion₂.mpr ⟨_, hn.2.1, _, hn.2.2.1, Nat.pair_unpair n⟩

private theorem band_mono (f : ℕ → ℕ) {R S A B : Set ℕ} (hr : R ⊆* S) (ha : A ⊆* B) :
    band f R A ⊆* band f S B := by
  refine ((finite_left f (almostSubset_iff.mp hr)).union
    (finite_right f (almostSubset_iff.mp ha))).subset ?_
  rintro n ⟨⟨hR, hA, h⟩, hn⟩
  by_cases hs : n.unpair.1 ∈ S
  · exact Or.inr ⟨mem_univ _, ⟨hA, fun hb ↦ hn ⟨hs, hb, h⟩⟩, h⟩
  · exact Or.inl ⟨⟨hR, hs⟩, mem_univ _, h⟩

private theorem band_disjoint (f : ℕ → ℕ) {R S A B : Set ℕ} (h : (A ∩ B).Finite) :
    (band f R A ∩ band f S B).Finite :=
  (finite_right f h).subset fun _ hn ↦ ⟨mem_univ _, ⟨hn.1.2.1, hn.2.2.1⟩, hn.1.2.2⟩

/-- A single function can retain every level of a given branch. -/
private theorem survives (hd : distributivityNumber < dominatingNumber)
    {H T : Level → Set ℕ} (hH : IsTower H) (hT : IsTower T) :
    ∃ f : ℕ → ℕ, ∀ i, (band f (H i) (T i)).Infinite := by
  choose r hr hl using fun i n ↦ (hH.infinite i).exists_gt n
  choose t ht hu using fun i n ↦ (hT.infinite i).exists_gt (r i n)
  have hnd : ¬IsDominating (range t) := fun h ↦
    hd.not_ge (h.dominatingNumber_le.trans (mk_range_le.trans (mk_ord_toType _).le))
  unfold IsDominating at hnd
  push Not at hnd
  obtain ⟨g, hg⟩ := hnd
  let f (k : ℕ) := max k ((Finset.range (k + 1)).sup g)
  refine ⟨f, fun i h ↦ hg (t i) (mem_range_self i) ?_⟩
  obtain ⟨m, hm⟩ := h.bddAbove
  filter_upwards [eventually_ge_atTop m] with n hn
  by_contra! hgt
  have hle : t i n ≤ f (r i n) := hgt.le.trans
    ((Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_lt (hl i n)))).trans
      (le_max_right _ _))
  have hle' : r i n ≤ f (t i n) := (hu i n).le.trans (le_max_left _ _)
  have hp : Nat.pair (r i n) (t i n) ∈ band f (H i) (T i) := by
    simpa only [band, mem_ofPred_eq, Nat.unpair_pair] using
      And.intro (hr i n) (And.intro (ht i n) (And.intro hle' hle))
  exact (hl i n).not_ge ((Nat.left_le_pair _ _).trans ((hm hp).trans hn))

/-- A sequence of evaluation points with finite fibres has a subsequence on which the
tower test fails eventually at every level from one onwards. -/
private theorem escape {H : Level → Set ℕ} (hH : IsTower H) (f u : ℕ → ℕ)
    {P : Set ℕ} (hP : P.Infinite) (hu : ∀ S : Set ℕ, S.Finite → (P ∩ u ⁻¹' S).Finite) :
    ∃ i : Level, ∃ D ⊆ P, D.Infinite ∧ ∀ j, i ≤ j → (D ∩ u ⁻¹' band f (H j) univ).Finite := by
  suffices h : ∃ i, (P \ u ⁻¹' band f (H i) univ).Infinite by
    obtain ⟨i, hi⟩ := h
    refine ⟨i, _, sdiff_subset, hi, fun j hij ↦ ?_⟩
    have hm := band_mono f (hH.almostSubset_of_le hij) (AlmostSubset.refl univ)
    exact (hu _ hm).subset fun _ hn ↦ ⟨hn.1.1, hn.2, hn.1.2⟩
  by_contra! hn
  let R := (fun n ↦ (u n).unpair.1) '' P
  have hr : R.Infinite := by
    intro h
    obtain ⟨i⟩ : Nonempty Level := mk_ne_zero_iff.mp
      (by rw [Level, mk_ord_toType]; exact (aleph0_lt_distributivityNumber.trans'
        aleph0_pos).ne')
    refine hP (((hn i).union (hu _ (finite_left f h))).subset fun n hnp ↦ ?_)
    by_cases hb : u n ∈ band f (H i) univ
    · exact Or.inr ⟨hnp, ⟨n, hnp, rfl⟩, hb.2⟩
    · exact Or.inl ⟨hnp, hb⟩
  obtain ⟨i, hi⟩ := hH.exists_not_almostSubset R hr
  refine hi (((hn i).image fun n ↦ (u n).unpair.1).subset ?_)
  rintro _ ⟨⟨n, hnp, rfl⟩, hn'⟩
  exact ⟨n, ⟨hnp, fun h ↦ hn' h.1⟩, rfl⟩

private theorem undivided (E : Node → Set ℕ)
    (had : ∀ i A B, A ≠ B → (E (i, A) ∩ E (i, B)).Finite)
    {P : Set ℕ} (hn : ∀ s t, s.1 ≤ t.1 →
      ((E s \ P) ∩ (E t \ P)).Nonempty → E t \ P ⊆ E s \ P)
    (he : P.Infinite → ∃ i : Level, ∃ D : Set ℕ, D.Infinite ∧
      ∀ j, i ≤ j → ∀ A, (D ∩ E (j, A)).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ s, D ⊆* E s ∨ (D ∩ E s).Finite := by
  by_cases hp : P.Infinite
  · obtain ⟨i, Y, hY, ht⟩ := he hp
    have hi : #(Iio i) < distributivityNumber := by
      simpa only [Level, mk_ord_toType] using mk_Iio_lt i (by simp [Level])
    have h := denseOpenFamily_iInter hi (fun j ↦ dense_level (fun A ↦ E (j.val, A)) (had j))
    obtain ⟨D, ⟨hD, hsub⟩, hDY⟩ := h.2.2 Y hY
    refine ⟨D, hD, fun ⟨j, A⟩ ↦ ?_⟩
    rcases lt_or_ge j i with hj | hj
    · exact (hsub ⟨j, hj⟩).2 A
    · exact Or.inr ((ht j hj A).subset (inter_subset_inter_left _ hDY))
  · rw [not_infinite] at hp
    have hcount := countable_traces (fun s ↦ E s \ P) hn
    obtain ⟨D, hD, h⟩ := exists_unsplit_of_cardinal_lt ((mk_le_aleph0_iff.mpr hcount).trans_lt
      (aleph0_lt_distributivityNumber.trans_le distributivityNumber_le_splittingNumber))
    refine ⟨D, hD, fun s ↦ ?_⟩
    rcases h _ (mem_range_self s) with hs | hs
    · exact Or.inl (hs.trans_subset sdiff_subset)
    · refine Or.inr ((hp.union hs).subset fun n hn ↦ ?_)
      exact or_iff_not_imp_left.mpr fun h ↦ ⟨hn.1, fun he ↦ he ⟨hn.2, h⟩⟩

private theorem seqCompact (U : Node → Set ℕ)
    (had : ∀ i A B, A ≠ B → (U (i, A) ∩ U (i, B)).Finite)
    (hn : ∀ s t, s.1 ≤ t.1 → U t ⊆* U s ∨ (U s ∩ U t).Finite)
    {H : Level → Set ℕ} (hH : IsTower H) (f : ℕ → ℕ)
    (hb : ∀ s, U s ⊆ band f (H s.1) univ)
    (e : ℕ → Node → Bool) (he : ∀ n s, e n s = true ↔ n ∈ U s) :
    SeqCompactSpace (closure (range e)) := by
  classical
  let K := closure (range e)
  rw [seqCompactSpace_iff]
  intro x _
  by_cases hc : ∃ y, {n | x n = y}.Infinite
  · obtain ⟨y, hy⟩ := hc
    refine ⟨y, mem_univ _, Nat.nth (· ∈ {n | x n = y}), Nat.nth_strictMono hy, ?_⟩
    exact tendsto_const_nhds.congr fun n ↦ (Nat.nth_mem_of_infinite hy n).symm
  push Not at hc
  let P := {n | (x n).val ∈ range e}
  let E (s : Node) := {n | (x n).val s = true}
  have ho (s : Node) (b : Bool) : IsOpen {x : Node → Bool | x s = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : Node ↦ Bool) s)
  have hpre {S : Set (Node → Bool)} (hS : S.Finite) : {n | (x n).val ∈ S}.Finite := by
    refine (hS.biUnion fun y _ ↦ (show {n | (x n).val = y}.Finite from ?_)).subset
      fun n hn ↦ mem_iUnion₂.mpr ⟨(x n).val, hn, rfl⟩
    by_cases hy : y ∈ K
    · exact (hc ⟨y, hy⟩).subset fun n hn ↦ Subtype.ext hn
    · exact finite_empty.subset fun n hn ↦ hy (hn ▸ (x n).property)
  have hfin {S : Set (Node → Bool)} (hs : IsOpen S) (h : {n | e n ∈ S}.Finite) :
      {n | (x n).val ∈ S}.Finite ∧ {n | (x n).val ∈ S} ⊆ P := by
    have hi : S ∩ K ⊆ e '' {n | e n ∈ S} := by
      rw [← (h.image e).isClosed.closure_eq]
      refine hs.inter_closure.trans (closure_mono ?_)
      rintro _ ⟨hy, n, rfl⟩
      exact ⟨n, hy, rfl⟩
    exact ⟨(hpre (h.image e)).subset fun n hn ↦ hi ⟨hn, (x n).property⟩,
      fun n hn ↦ image_subset_range _ _ (hi ⟨hn, (x n).property⟩)⟩
  have hd (s t : Node) (h : (U s ∩ U t).Finite) :
      (E s ∩ E t).Finite ∧ E s ∩ E t ⊆ P :=
    hfin ((ho s true).inter (ho t true)) (h.subset fun n h ↦
      ⟨(he n s).mp h.1, (he n t).mp h.2⟩)
  have hn' (s t : Node) (hle : s.1 ≤ t.1) (hst : ((E s \ P) ∩ (E t \ P)).Nonempty) :
      E t \ P ⊆ E s \ P := by
    rcases hn s t hle with h | h
    · have hf := (hfin ((ho t true).inter (ho s false)) (h.subset fun n hn ↦
        ⟨(he n t).mp hn.1, fun hs ↦ Bool.false_ne_true (hn.2.symm.trans ((he n s).mpr hs))⟩)).2
      exact fun n h ↦ ⟨by_contra fun hs ↦ h.2 (hf ⟨h.1, Bool.eq_false_of_not_eq_true hs⟩), h.2⟩
    · obtain ⟨n, hns, hnt⟩ := hst
      exact (hns.2 ((hd s t h).2 ⟨hns.1, hnt.1⟩)).elim
  obtain ⟨D, hD, hDE⟩ := undivided E (fun i A B h ↦ (hd _ _ (had i A B h)).1) hn' (by
    intro hp
    choose! u hu using show ∀ n ∈ P, ∃ k, e k = (x n).val from fun _ h ↦ h
    have hf (S : Set ℕ) (hS : S.Finite) : (P ∩ u ⁻¹' S).Finite :=
      (hpre (hS.image e)).subset fun n hn ↦ ⟨u n, hn.2, hu n hn.1⟩
    obtain ⟨i, D, hDP, hD, h⟩ := escape hH f u hp hf
    refine ⟨i, D, hD, fun j hij A ↦ (h j hij).subset fun n hn ↦ ⟨hn.1, ?_⟩⟩
    exact hb (j, A) ((he _ _).mp (by rw [hu n (hDP hn.1)]; exact hn.2)))
  let φ := Nat.nth (· ∈ D)
  have hφ : StrictMono φ := Nat.nth_strictMono hD
  have hφD (n : ℕ) : φ n ∈ D := Nat.nth_mem_of_infinite hD n
  have hlim (s : Node) : ∃ b, ∀ᶠ n in atTop, (x (φ n)).val s = b := by
    have hev {T : Set ℕ} (hT : T.Finite) : ∀ᶠ n in atTop, φ n ∉ T :=
      hφ.tendsto_atTop.eventually (Nat.cofinite_eq_atTop ▸ hT.compl_mem_cofinite)
    rcases hDE s with h | h
    · exact ⟨true, (hev h).mono fun n hn ↦ by_contra fun hne ↦ hn ⟨hφD n, hne⟩⟩
    · exact ⟨false, (hev h).mono fun n hn ↦ by_contra fun hne ↦
        hn ⟨hφD n, Bool.eq_true_of_ne_false hne⟩⟩
  choose y hy using hlim
  have ht : Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) := tendsto_pi_nhds.mpr fun s ↦
    tendsto_const_nhds.congr' ((hy s).mono fun _ h ↦ h.symm)
  exact ⟨⟨y, isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦
    (x (φ n)).property)⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr ht⟩

private def branches (M : Level → Set (Set ℕ)) (H : Level → Set ℕ) (f : ℕ → ℕ) :=
  {T | (IsTower T ∧ ∀ i, T i ∈ M i) ∧ ∀ i, (band f (H i) (T i)).Infinite}

/-- A surviving branch gives a point of the compactum, with the prescribed value in
each coordinate on its levels. -/
private theorem represents {M : Level → Set (Set ℕ)} {H : Level → Set ℕ} {f : ℕ → ℕ}
    (hH : IsTower H) (had : ∀ i, ∀ A ∈ M i, ∀ B ∈ M i, A ≠ B → (A ∩ B).Finite)
    (e : ℕ → Node → Bool) (he : ∀ n i A, A ∈ M i → (e n (i, A) = true ↔ n ∈ band f (H i) A))
    (T : branches M H f) :
    ∃ y : closure (range e), ∀ i, ∀ A ∈ M i, y.val (i, A) = true ↔ A = T.val i := by
  let G (i : Level) : Filter ℕ := cofinite ⊓ 𝓟 (band f (H i) (T.val i))
  have hG (i) : (G i).NeBot := cofinite_inf_principal_neBot_iff.mpr (T.property.2 i)
  have hd : Antitone G := by
    intro i j hij
    refine le_inf inf_le_left (le_principal_iff.mpr ?_)
    have hs := band_mono f (hH.almostSubset_of_le hij) (T.property.1.1.almostSubset_of_le hij)
    have h1 : (band f (H j) (T.val j) \ band f (H i) (T.val i))ᶜ ∈ G j :=
      mem_inf_of_left hs.compl_mem_cofinite
    have h2 : band f (H j) (T.val j) ∈ G j := mem_inf_of_right (mem_principal_self _)
    filter_upwards [h1, h2] with n hn hn'
    exact by_contra fun h ↦ hn ⟨hn', h⟩
  have : (⨅ i, G i).NeBot := iInf_neBot_of_directed hd.directed_ge hG
  let W := Ultrafilter.of (⨅ i, G i)
  let e' (n : ℕ) : closure (range e) := ⟨e n, subset_closure ⟨n, rfl⟩⟩
  have : CompactSpace (closure (range e)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  obtain ⟨y, hy⟩ : ∃ y, Tendsto e' W (𝓝 y) := ⟨_, (W.map e').le_nhds_lim⟩
  refine ⟨y, fun i A hA ↦ ?_⟩
  have hl : ∀ᶠ n in W, e n (i, A) = y.val (i, A) :=
    (((continuous_apply _).comp continuous_subtypeVal).continuousAt.tendsto.comp hy).eventually
      ((isOpen_discrete ({y.val (i, A)} : Set Bool)).mem_nhds rfl)
  have hw : (W : Filter ℕ) ≤ G i := (Ultrafilter.of_le _).trans (iInf_le G i)
  have hm : ∀ᶠ n in W, n ∈ band f (H i) (T.val i) :=
    hw (mem_inf_of_right (mem_principal_self _))
  constructor
  · intro hv
    by_contra h
    have hfin : (band f (H i) A ∩ band f (H i) (T.val i)).Finite :=
      band_disjoint f (had i A hA _ (T.property.1.2 i) h)
    have hf : ∀ᶠ n in W, n ∉ band f (H i) A ∩ band f (H i) (T.val i) :=
      hw (mem_inf_of_left hfin.compl_mem_cofinite)
    obtain ⟨n, hn, h₁, h₂⟩ := (hl.and (hm.and hf)).exists
    exact h₂ ⟨(he n i A hA).mp (hn.trans hv), h₁⟩
  · rintro rfl
    obtain ⟨n, hn, h₁⟩ := (hl.and hm).exists
    exact hn.symm.trans ((he n i _ hA).mpr h₁)

private theorem few (hv : SeparableSeqCompactCardinality) (M : Level → Set (Set ℕ))
    (had : ∀ i, ∀ A ∈ M i, ∀ B ∈ M i, A ≠ B → (A ∩ B).Finite)
    (hr : ∀ i j, j < i → ∀ A ∈ M i, ∃ B ∈ M j, A ⊆* B ∧ (B \ A).Infinite)
    {H : Level → Set ℕ} (hH : IsTower H) (f : ℕ → ℕ) :
    #(branches M H f) ≤ 𝔠 := by
  classical
  let U (s : Node) := if s.2 ∈ M s.1 then band f (H s.1) s.2 else ∅
  have hu (i A) (ha : A ∈ M i) : U (i, A) = band f (H i) A := by simp [U, ha]
  have hd (i A B) (h : A ≠ B) : (U (i, A) ∩ U (i, B)).Finite := by
    by_cases ha : A ∈ M i
    · by_cases hb : B ∈ M i
      · rw [hu _ _ ha, hu _ _ hb]
        exact band_disjoint f (had i A ha B hb h)
      · simp [U, hb]
    · simp [U, ha]
  have hn (s t : Node) (hle : s.1 ≤ t.1) : U t ⊆* U s ∨ (U s ∩ U t).Finite := by
    obtain ⟨i, A⟩ := s
    obtain ⟨j, B⟩ := t
    change i ≤ j at hle
    by_cases ha : A ∈ M i
    swap
    · right
      simp [U, ha]
    by_cases hb : B ∈ M j
    swap
    · right
      simp [U, hb]
    obtain ⟨C, hc, hbc⟩ : ∃ C ∈ M i, B ⊆* C := by
      rcases hle.eq_or_lt with rfl | h
      · exact ⟨B, hb, AlmostSubset.rfl⟩
      obtain ⟨C, hc, hbc, -⟩ := hr j i h B hb
      exact ⟨C, hc, hbc⟩
    have hsub : U (j, B) ⊆* U (i, C) := by
      rw [hu _ _ hb, hu _ _ hc]
      exact band_mono f (hH.almostSubset_of_le hle) hbc
    by_cases he : A = C
    · exact Or.inl (he.symm ▸ hsub)
    · refine Or.inr (((hd i A C he).union hsub).subset fun n h ↦ ?_)
      by_cases h' : n ∈ U (i, C)
      · exact Or.inl ⟨h.1, h'⟩
      · exact Or.inr ⟨h.2, h'⟩
  have hb (s) : U s ⊆ band f (H s.1) univ := by
    dsimp [U]
    split
    · exact fun _ h ↦ ⟨h.1, mem_univ _, h.2.2⟩
    · exact empty_subset _
  let e (n : ℕ) (s : Node) := decide (n ∈ U s)
  let K := closure (range e)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace K := by
    refine ⟨range fun n ↦ ⟨e n, subset_closure ⟨n, rfl⟩⟩, countable_range _, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact y.property
  have : SeqCompactSpace K := seqCompact U hd hn hH f hb e (fun n s ↦ decide_eq_true_iff)
  choose y hy using represents (f := f) hH had e (fun n i A h ↦ by simp [e, hu i A h])
  refine (mk_le_of_injective (f := y) ?_).trans (hv K)
  intro T S he
  apply Subtype.ext
  funext i
  have ht := T.property.1.2 i
  exact (hy S i _ ht).mp (by rw [← he]; exact (hy T i _ ht).mpr rfl)

end MaskedMatrix

/-- Below the splitting number the Cantor cubes are sequentially compact and separable. -/
theorem SeparableSeqCompactCardinality.power_le_of_lt_splittingNumber
    (hv : SeparableSeqCompactCardinality) {κ : Cardinal.{0}} (hk : κ < splittingNumber) :
    2 ^ κ ≤ 𝔠 := by
  have hκ : #κ.out < splittingNumber := (mk_out κ).trans_lt hk
  obtain ⟨e⟩ : Nonempty (κ.out ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
    exact hκ.le.trans splittingNumber_le_continuum)
  have : SeparableSpace (κ.out → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  have : SeqCompactSpace (κ.out → Bool) := (seqCompactSpace_cantorCube_iff _).mpr hκ
  simpa only [← power_def, mk_bool, mk_out] using hv (κ.out → Bool)

open MaskedMatrix

private theorem escape_towers (ht : TopologicalAlternatives.ContinuumSizeSequences)
    (hv : SeparableSeqCompactCardinality) {𝓗 : Set (Level → Set ℕ)}
    (hc : #𝓗 ≤ 𝔠) (hh : ∀ H ∈ 𝓗, IsTower H) :
    ∃ T : Level → Set ℕ, IsTower T ∧ ∀ H ∈ 𝓗, ∀ f, ∃ i, (band f (H i) (T i)).Finite := by
  by_contra! hn
  suffices h : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      #X ≤ 𝔠 ∧ ¬SeqCompactSpace X by
    obtain ⟨X, _, _, _, hX, hn⟩ := h
    exact hn (ht X hX)
  refine exists_compactum_of_few_tower_branches (fun M had hr ↦ ?_) fun _ hk ↦
    hv.power_le_of_lt_splittingNumber (hk.trans_le distributivityNumber_le_splittingNumber)
  have hs : {T | IsTower T ∧ ∀ i, T i ∈ M i} ⊆ ⋃ H : 𝓗, ⋃ f, branches M H.val f := by
    intro T hT
    obtain ⟨H, hH, f, hf⟩ := hn T hT.1
    exact mem_iUnion.mpr ⟨⟨H, hH⟩, mem_iUnion.mpr ⟨f, hT, hf⟩⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans
    (mul_le_of_le aleph0_le_continuum hc (ciSup_le' fun H ↦ ?_)))
  refine (mk_iUnion_le _).trans (mul_le_of_le aleph0_le_continuum ?_
    (ciSup_le' (few hv M had hr (hh H.val H.property))))
  rw [← power_def, mk_nat, aleph0_power_aleph0]

/-- Given at most continuum many towers of length 𝔥, there is another tower of the same
length such that its image and that of any given tower under any two finite-to-one maps
have almost disjoint members. -/
theorem TopologicalAlternatives.ContinuumSizeSequences.exists_tower_separating_images
    (ht : TopologicalAlternatives.ContinuumSizeSequences) (hv : SeparableSeqCompactCardinality)
    {𝓗 : Set (distributivityNumber.ord.ToType → Set ℕ)}
    (hc : #𝓗 ≤ 𝔠) (hh : ∀ H ∈ 𝓗, IsTower H) :
    ∃ T : distributivityNumber.ord.ToType → Set ℕ, IsTower T ∧
      ∀ H ∈ 𝓗, ∀ u v : ℕ → ℕ, (∀ n, (u ⁻¹' {n}).Finite) → (∀ n, (v ⁻¹' {n}).Finite) →
        ∃ i, (u '' H i ∩ v '' T i).Finite := by
  obtain ⟨T, hT, h⟩ := escape_towers ht hv hc hh
  refine ⟨T, hT, fun H hH u v hu hv ↦ ?_⟩
  choose f hf using fun k ↦ ((hu (v k)).union (hv (u k))).bddAbove
  obtain ⟨i, hi⟩ := h H hH f
  refine ⟨i, (hi.image fun n ↦ u n.unpair.1).subset ?_⟩
  rintro _ ⟨⟨r, hr, rfl⟩, t, ht, he⟩
  have h₁ : r ≤ f t := hf t (Or.inl he.symm)
  have h₂ : t ≤ f r := hf r (Or.inr he)
  refine ⟨Nat.pair r t, ?_, by simp⟩
  simpa only [band, mem_ofPred_eq, Nat.unpair_pair] using
    And.intro hr (And.intro ht (And.intro h₁ h₂))

/-- Jointly the two assertions on compacta force the distributivity and dominating numbers
to coincide. -/
theorem TopologicalAlternatives.ContinuumSizeSequences.distributivityNumber_eq_dominatingNumber
    (ht : TopologicalAlternatives.ContinuumSizeSequences) (hv : SeparableSeqCompactCardinality) :
    distributivityNumber = dominatingNumber := by
  refine le_antisymm (distributivityNumber_le_boundingNumber.trans
    boundingNumber_le_dominatingNumber) (le_of_not_gt fun hd ↦ ?_)
  obtain ⟨H, hH, -⟩ := escape_towers ht hv (𝓗 := ∅)
    (by rw [mk_eq_zero]; exact zero_le) (by simp)
  obtain ⟨T, hT, h⟩ := escape_towers ht hv (𝓗 := {H})
    (by rw [mk_singleton]; exact one_le_aleph0.trans aleph0_le_continuum) (by simpa)
  obtain ⟨f, hf⟩ := survives hd hH hT
  obtain ⟨i, hi⟩ := h H (mem_singleton H) f
  exact hf i hi

end TopologyByExample
