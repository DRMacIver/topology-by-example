/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.OpenProblems.Resolved.IrreducibleCover
public import TopologyByExample.OpenProblems.Resolved.SmallSupports
public import TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame

/-!
# Scheepers's cardinal `𝔧` when the continuum is weakly inaccessible

Suppose that the continuum is a regular limit cardinal and equal to the covering number of the
meagre ideal. There is a compact extremally disconnected space whose cellularity is at least the
continuum, as a supremum which need not be attained, such that the first player has no winning
strategy in `G₁(𝒦, 𝒟)`. It is the cover of the product of one-point compactifications of discrete
spaces of all sizes below the continuum. So `𝔧` is larger than the continuum, and hence neither
the covering number of the meagre ideal nor the uniformity of the strong measure zero ideal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame

open Opit2Ch01To17

section Game

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [ExtremallyDisconnected K] [Nonempty K]

/-- In a compact extremally disconnected space every move of the first player contains a sequence
whose closures cover the space. -/
theorem exists_sequence {𝒰 : Set (Set K)} (h : 𝒰 ∈ kOpenFamilies K) :
    ∃ c : ℕ → Set K, (∀ j, c j ∈ 𝒰) ∧ ⋃ j, closure (c j) = Set.univ := by
  obtain ⟨b, hb, hfin, hcov⟩ := isCompact_univ.elim_finite_subcover_image (b := 𝒰)
    (c := fun U ↦ closure U) (fun U hU ↦ ExtremallyDisconnected.open_closure U (h.1.1 U hU).1)
    h.2.ge
  have hne : b.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty K›
    obtain ⟨U, hU, _⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨U, hU⟩
  obtain ⟨c, rfl⟩ := hfin.countable.exists_eq_range hne
  refine ⟨c, fun j ↦ hb (mem_range_self j), univ_subset_iff.mp ?_⟩
  rwa [biUnion_range] at hcov

omit [TopologicalSpace K] [CompactSpace K] [ExtremallyDisconnected K] [Nonempty K] in
/-- The plays against a strategy, indexed by sequences of integers. -/
theorem exists_plays (c : ∀ n, (Fin n → Set K) → ℕ → Set K) : ∃ t : (ℕ → ℕ) → ℕ → Set K,
    (∀ g n, t g n = c n (fun i ↦ t g i.val) (g n)) ∧
      ∀ g g' n, (∀ k ≤ n, g k = g' k) → t g n = t g' n := by
  let F (g : ℕ → ℕ) (n : ℕ) (ih : ∀ m, m < n → Set K) : Set K :=
    c n (fun i ↦ ih i.val i.isLt) (g n)
  have ht (g : ℕ → ℕ) (n : ℕ) : WellFounded.fix Nat.lt_wfRel.wf (F g) n =
      c n (fun i ↦ WellFounded.fix Nat.lt_wfRel.wf (F g) i.val) (g n) :=
    WellFounded.fix_eq _ (F g) n
  refine ⟨fun g ↦ WellFounded.fix Nat.lt_wfRel.wf (F g), ht, fun g g' n h ↦ ?_⟩
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    change WellFounded.fix Nat.lt_wfRel.wf (F g) n = WellFounded.fix Nat.lt_wfRel.wf (F g') n
    rw [ht g, ht g', h n le_rfl]
    congr 1
    funext i
    exact ih i.val i.isLt fun k hk ↦ h k (hk.trans i.isLt.le)

end Game

variable {I : Type} {D : I → Type} [∀ i, TopologicalSpace (D i)] [∀ i, DiscreteTopology (D i)]
  [∀ i, Infinite (D i)] {K : Type} [TopologicalSpace K] [CompactSpace K]
  [ExtremallyDisconnected K] {f : K → ∀ i, OnePoint (D i)}

/-- The first player does not win on the cover of a product of small spaces. -/
theorem not_oneWins_cover {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ)
    (hD : ∀ i, #(D i) < κ) (hcov : κ ≤ CardinalCharacteristics.meagreCoveringNumber)
    (hf : Continuous f) (hs : Surjective f)
    (hi : ∀ F : Set K, IsClosed F → f '' F = Set.univ → F = Set.univ) :
    ¬ OneWinsG1 (kOpenFamilies K) (openDenseFamilies K) := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  have : Nonempty K := (hs fun _ ↦ OnePoint.infty).nonempty
  choose c hc hcu using fun n h ↦ exists_sequence (hσ n h)
  obtain ⟨t, ht, hloc⟩ := exists_plays c
  have hmem (g n) : t g n ∈ σ n fun i ↦ t g i.val := by
    rw [ht]
    exact hc _ _ _
  have hto (g n) : IsOpen (t g n) := ((hσ _ _).1.1 _ (hmem g n)).1
  let ext (n : ℕ) (a : Fin (n + 1) → ℕ) (k : ℕ) : ℕ := if h : k < n + 1 then a ⟨k, h⟩ else 0
  have hext (g n) : t g n = t (ext n fun i ↦ g i.val) n := hloc _ _ _ fun k hk ↦ by
    simp only [ext, Nat.lt_succ_of_le hk, ↓reduceDIte]
  obtain ⟨J, hJ, hsupp⟩ := exists_support hκ hω hD
    (O := fun x : Σ n, Fin (n + 1) → ℕ ↦ core f (t (ext x.1 x.2) x.1))
    fun x ↦ isOpen_core hf (hto _ _)
  let S := {p ∈ within (D := D) J | (box p).Nonempty}
  let N (p : Finset (Σ i, D i)) : Set (ℕ → ℕ) := {g | ∀ n, ¬ (box p ∩ core f (t g n)).Nonempty}
  have hN : ∀ p ∈ S, IsMeagre (N p) := by
    intro p hp
    refine (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_iff_mem_nhds.mpr fun g hg ↦ ?_,
      dense_iff_inter_open.mpr fun V hV ⟨g, hg⟩ ↦ ?_⟩).2.isMeagre
    · simp only [N, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hg
      obtain ⟨n, hn⟩ := hg
      refine Filter.mem_of_superset ((PiNat.isOpen_cylinder _ g (n + 1)).mem_nhds
        (PiNat.self_mem_cylinder g (n + 1))) fun g' hg' h ↦ h n ?_
      rwa [hloc g' g n fun k hk ↦ hg' k (Nat.lt_succ_of_le hk)]
    · obtain ⟨_, ⟨x, n, rfl⟩, hx, hsub⟩ :=
        (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ ℕ).exists_subset_of_mem_open hg hV
      obtain ⟨z, hz⟩ := hp.2
      obtain ⟨k, rfl⟩ := hs z
      obtain ⟨j, hj⟩ := mem_iUnion.mp ((hcu n fun i ↦ t g i.val).ge (mem_univ k))
      have hne : (f ⁻¹' box p ∩ c n (fun i ↦ t g i.val) j).Nonempty :=
        mem_closure_iff.mp hj _ ((isOpen_box p).preimage hf) hz
      have hag : ∀ m < n, update g n j m = g m := fun m hm ↦ update_of_ne hm.ne _ _
      have hnew : t (update g n j) n = c n (fun i ↦ t g i.val) j := by
        rw [ht, update_self]
        congr 1
        funext i
        exact hloc _ _ _ fun m hm ↦ hag m (hm.trans_lt i.isLt)
      refine ⟨update g n j, hsub fun m hm ↦ (hag m hm).trans (hx m hm), fun h ↦ h n ?_⟩
      rw [hnew]
      exact inter_core_nonempty hf hs hi (hnew ▸ hto _ _) (isOpen_box p) hne
  have hcard : #(N '' S) < CardinalCharacteristics.meagreCoveringNumber :=
    ((mk_image_le.trans (mk_le_mk_of_subset (sep_subset _ _))).trans_lt
      (mk_within_lt hκ hω hD hJ)).trans_le hcov
  obtain ⟨g, hg⟩ := (ne_univ_iff_exists_notMem _).mp
    (CardinalCharacteristics.sUnion_ne_univ_of_mk_lt_meagreCoveringNumber
      (by rintro _ ⟨p, hp, rfl⟩; exact hN p hp) hcard)
  refine hwin (t g) (hmem g) ⟨?_, dense_iff_inter_open.mpr fun W hW hne ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hσ _ _).1.1 _ (hmem g n)
  obtain ⟨q, hq, hqW⟩ := exists_box (isOpen_core hf hW) (core_nonempty hi hW hne)
  obtain ⟨p, hpJ, hp, hpq⟩ := hsupp q hq
  have hgp : g ∉ N p := fun h ↦ hg ⟨_, mem_image_of_mem N ⟨hpJ, hp⟩, h⟩
  simp only [N, mem_ofPred_eq, not_forall, not_not] at hgp
  obtain ⟨n, hn⟩ := hgp
  rw [hext] at hn
  obtain ⟨z, hz, hzn⟩ := hpq ⟨n, fun i ↦ g i.val⟩ hn
  obtain ⟨k, rfl⟩ := hs z
  rw [← hext] at hzn
  exact ⟨k, mem_of_mem_core (hqW hz), _, mem_range_self n, mem_of_mem_core hzn⟩

omit [CompactSpace K] [ExtremallyDisconnected K] [∀ i, Infinite (D i)] in
/-- The cover of the product has disjoint families of the sizes of the factors. -/
theorem mk_le_cellularity (hf : Continuous f) (hs : Surjective f) (i : I) :
    #(D i) ≤ topCellularity K := by
  classical
  let V (d : D i) : Set K := f ⁻¹' box {⟨i, d⟩}
  have hne (d : D i) : (V d).Nonempty := by
    obtain ⟨k, hk⟩ := hs (update (fun _ ↦ OnePoint.infty) i (d : OnePoint (D i)))
    refine ⟨k, fun x hx ↦ ?_⟩
    rw [Finset.mem_singleton.mp hx, hk, update_self]
  have hval {d : D i} {k : K} (hk : k ∈ V d) : f k i = (d : OnePoint (D i)) :=
    hk ⟨i, d⟩ (Finset.mem_singleton_self _)
  have hinj : Injective V := fun d e h ↦ by
    obtain ⟨k, hk⟩ := hne d
    exact OnePoint.coe_injective ((hval hk).symm.trans (hval (h ▸ hk)))
  refine le_csSup ⟨#(Set K), ?_⟩ ⟨range V, ?_, ?_, mk_range_eq V hinj⟩
  · rintro _ ⟨𝒰, _, _, rfl⟩
    exact mk_set_le 𝒰
  · rintro _ ⟨d, rfl⟩
    exact ⟨(isOpen_box _).preimage hf, hne d⟩
  · rintro _ ⟨d, rfl⟩ _ ⟨e, rfl⟩ h
    refine disjoint_left.mpr fun k hk hk' ↦ h ?_
    rw [OnePoint.coe_injective ((hval hk).symm.trans (hval hk'))]

/-- The continuum is a regular limit cardinal and equal to the covering number of the meagre
ideal. -/
@[expose] def InaccessibleCovering : Prop :=
  (𝔠 : Cardinal.{0}).IsRegular ∧ (∀ κ : Cardinal.{0}, κ < 𝔠 → Order.succ κ < 𝔠) ∧
    𝔠 ≤ CardinalCharacteristics.meagreCoveringNumber

/-- If the continuum is weakly inaccessible and equal to the covering number of the meagre ideal,
Scheepers's cardinal `𝔧` is larger than the continuum. -/
theorem not_op1752 (h : InaccessibleCovering) :
    ¬ ScheepersCardinalJEqualsCovMeagreOrUnifSmz := by
  obtain ⟨hreg, hlim, hcov⟩ := h
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  let D (i : I) : Type := ℕ ⊕ Iio i
  let _ (i : I) : TopologicalSpace (D i) := ⊥
  have (i : I) : DiscreteTopology (D i) := ⟨rfl⟩
  have (i : I) : Infinite (D i) := inferInstanceAs (Infinite (ℕ ⊕ Iio i))
  have hD (i : I) : #(D i) < 𝔠 := by
    change #(ℕ ⊕ Iio i) < 𝔠
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_lt_of_lt aleph0_le_continuum aleph0_lt_continuum
      ((mk_Iio_lt i (by simp [I])).trans_eq (mk_ord_toType _))
  obtain ⟨K, _, _, _, _, f, hf, hs, hi⟩ := exists_cover (∀ i, OnePoint (D i))
  have hcell : 𝔠 ≤ topCellularity K := by
    refine le_of_forall_lt fun κ hκ ↦ (Order.lt_succ κ).trans_le ?_
    obtain ⟨i, hi⟩ : ∃ i : I, Order.succ κ ≤ #(Iio i) := by
      let e : Iio (𝔠 : Cardinal.{0}).ord ≃o I := Ordinal.ToType.mk
      let a : Iio (𝔠 : Cardinal.{0}).ord := ⟨(Order.succ κ).ord, ord_lt_ord.mpr (hlim κ hκ)⟩
      refine ⟨e a, ?_⟩
      rw [← mk_ord_toType (Order.succ κ)]
      let e' : Iio (Order.succ κ).ord ≃o (Order.succ κ).ord.ToType := Ordinal.ToType.mk
      have hlt (x : (Order.succ κ).ord.ToType) : (e'.symm x).val < a.val := (e'.symm x).property
      refine mk_le_of_injective (f := fun x ↦ (⟨e ⟨(e'.symm x).val,
        mem_Iio.mpr ((hlt x).trans a.property)⟩, e.lt_iff_lt.mpr (hlt x)⟩ :
          Iio (e a))) fun x y hxy ↦ ?_
      have h1 := e.injective (congrArg Subtype.val hxy)
      exact e'.symm.injective (Subtype.ext (Subtype.mk.inj h1))
    exact (hi.trans (mk_le_of_injective (f := Sum.inr) Sum.inr_injective)).trans
      (mk_le_cellularity hf hs i)
  let S : Set Cardinal.{0} := {κ : Cardinal.{0} | ∀ (X : Type) [TopologicalSpace X], T35Space X →
      κ ≤ topCellularity X → OneWinsG1 (kOpenFamilies X) (openDenseFamilies X)}
  have hS : sInf S ∈ S := csInf_mem ⟨Order.succ 𝔠, fun X _ _ hc ↦
    oneWins_of_continuum_lt (Order.succ_le_iff.mp hc)⟩
  have hlt : 𝔠 < sInf S := by
    by_contra! hle
    exact not_oneWins_cover hreg aleph0_lt_continuum hD hcov hf hs hi
      (hS K inferInstance (hle.trans hcell))
  rintro (h | h)
  · refine hlt.not_ge (h.trans_le ?_)
    rw [← mk_real]
    refine csInf_le' ⟨range fun x : ℝ ↦ ({x} : Set ℝ), ?_, ?_, mk_range_eq _ singleton_injective⟩
    · rintro _ ⟨x, rfl⟩
      apply IsNowhereDense.isMeagre
      rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
    · exact eq_univ_of_forall fun x ↦ ⟨{x}, mem_range_self x, rfl⟩
  · refine hlt.not_ge (h.trans_le ?_)
    rcases {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsStrongMeasureZero A ∧ #A = κ}.eq_empty_or_nonempty
      with he | ⟨κ, A, hA, rfl⟩
    · rw [he, Cardinal.sInf_empty]
      exact zero_le
    · exact (csInf_le' (s := {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsStrongMeasureZero A ∧ #A = κ})
        ⟨A, hA, rfl⟩).trans ((mk_set_le A).trans_eq mk_real)

end TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame
