/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# A connected irresolvable subspace of a cube

We construct an array of points, one coordinate for each two-colouring of the rows. A
nonempty open set in the cube picks out rows of a single colour. For connectedness, we
construct an auxiliary connected dense set in the cube and ensure that on every countable
set of coordinates each of its points agrees with some row.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0075

/-! ## The initial array -/

private abbrev Label := Set ℝ
private abbrev Row := (ℕ → ℝ) × (ℕ → Set ℕ × unitInterval)
private abbrev Index := (2 ^ 𝔠 : Cardinal.{0}).ord.ToType
private abbrev Cube := Index → unitInterval

private theorem mk_row : #Row = 𝔠 := by
  simp only [Row, mk_prod, mk_arrow, mk_set, mk_nat, mk_unitInterval, mk_real, lift_id,
    two_power_aleph0, continuum_power_aleph0, mul_eq_self aleph0_lt_continuum.le]

private theorem enumerate : ∃ f : Index → Set Row, Surjective f := by
  have h : #Index = #(Set Row) := by rw [mk_set, mk_row, mk_ord_toType]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.surjective⟩

/-- Look up the trace of a label on a sequence of reals in the row's table. -/
private def raw (r : Row) (s : Label) : unitInterval :=
  (r.2 (invFun (fun n ↦ (r.2 n).1) (r.1 ⁻¹' s))).2

private theorem raw_independent (K : Set Label) (hK : K.Countable) (z : Label → unitInterval) :
    ∃ r : Row, EqOn (raw r) z K := by
  rcases K.eq_empty_or_nonempty with h | hn
  · subst K
    exact ⟨(fun _ ↦ 0, fun _ ↦ (∅, 0)), eqOn_empty _ _⟩
  obtain ⟨a, ha⟩ := hK.exists_eq_range hn
  have hdiff (q : ℕ × ℕ) : ∃ x : ℝ, (x ∈ a q.1 ↔ x ∈ a q.2) → a q.1 = a q.2 := by
    by_contra! h
    exact (h 0).2 (Set.ext fun x ↦ (h x).1)
  choose d hd using hdiff
  obtain ⟨b, hb⟩ := (countable_range d).exists_eq_range (range_nonempty d)
  let t (n : ℕ) := b ⁻¹' a n
  have ht (i j : ℕ) (h : t i = t j) : a i = a j := by
    apply hd (i, j)
    obtain ⟨k, hk⟩ := show d (i, j) ∈ range b by rw [← hb]; exact mem_range_self _
    rw [← hk]
    exact show k ∈ t i ↔ k ∈ t j by rw [h]
  refine ⟨(b, fun n ↦ (t n, z (a n))), ?_⟩
  rw [ha]
  rintro _ ⟨i, rfl⟩
  change z (a (invFun t (t i))) = z (a i)
  exact congrArg z (ht _ _ (invFun_eq ⟨i, rfl⟩))

/-! ## Connectedness from countable projections -/

section Cube

variable {ι : Type}
local notation "Y" => ι → unitInterval

private theorem cube_ccc (S : Set (Set (Y))) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have h : DyadicSpace unitInterval := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨_, _, hem | ⟨B, f, hf, hs⟩⟩ := h.out
  · exact (hem.false 0).elim
  have : DyadicSpace (Y) := by
    refine ⟨inferInstance, inferInstance, Or.inr ⟨ι × B, fun x i ↦ f fun b ↦ x (i, b),
      continuous_pi fun i ↦ hf.comp (continuous_pi fun b ↦ continuous_apply (i, b)), ?_⟩⟩
    intro y
    choose g hg using fun i ↦ hs (y i)
    exact ⟨fun p ↦ g p.1 p.2, funext hg⟩
  exact CompactHausdorff.dyadic_ccc S hS hd

/-- A set whose membership only depends on the coordinates from `J`. -/
private def Fixed (J : Set ι) (U : Set (Y)) : Prop :=
  ∀ ⦃x y : Y⦄, EqOn x y J → x ∈ U → y ∈ U

private theorem finite_box {U : Set (Y)} (hU : IsOpen U) {x : Y} (hx : x ∈ U) :
    ∃ V ⊆ U, x ∈ V ∧ IsOpen V ∧ ∃ J : Set ι, J.Finite ∧ Fixed J V := by
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hU x hx
  refine ⟨(s : Set ι).pi u, hs, fun i hi ↦ (hu i hi).2,
    isOpen_set_pi s.finite_toSet (fun i hi ↦ (hu i hi).1), s, s.finite_toSet, ?_⟩
  intro y z e hy i hi
  change z i ∈ u i
  rw [← e hi]
  exact hy i hi

open Classical in
private theorem continuous_patch (J : Set ι) (y : Y) :
    Continuous (fun x : Y ↦ J.piecewise x y) := by
  apply continuous_pi
  intro i
  by_cases hi : i ∈ J
  · simp only [piecewise_eq_of_mem _ _ _ hi]
    exact continuous_apply i
  · simp only [piecewise_eq_of_notMem _ _ _ hi]
    exact continuous_const

private theorem Fixed.on_closure {J : Set ι} {U : Set (Y)} (h : Fixed J U) :
    Fixed J (closure U) := by
  classical
  intro x y e hx
  have hm : MapsTo (fun z : Y ↦ J.piecewise z y) U U :=
    fun z hz ↦ h (J.piecewise_eqOn z y).symm hz
  have hxy : J.piecewise x y = y := by
    funext i
    by_cases hi : i ∈ J
    · exact (J.piecewise_eqOn x y hi).trans (e hi)
    · exact J.piecewise_eq_of_notMem _ _ hi
  exact hxy ▸ (hm.closure (continuous_patch J y) hx : J.piecewise x y ∈ closure U)

private theorem closure_fixed_countable {U : Set (Y)} (hU : IsOpen U) :
    ∃ J : Set ι, J.Countable ∧ Fixed J (closure U) := by
  let boxes : Set (Set (Y)) :=
    {V | V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧ ∃ J : Set ι, J.Finite ∧ Fixed J V}
  obtain ⟨M, ⟨hM, hd⟩, hmax⟩ :=
    zorn_subset {N : Set (Set (Y)) | N ⊆ boxes ∧ N.PairwiseDisjoint id} fun c hc hc' ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset (fun N hN ↦ (hc hN).1), ?_⟩,
        fun N hN ↦ subset_sUnion_of_mem hN⟩
      intro A hA B hB hne
      obtain ⟨N, hN, ha⟩ := mem_sUnion.mp hA
      obtain ⟨P, hP, hb⟩ := mem_sUnion.mp hB
      rcases hc'.total hN hP with h | h
      · exact (hc hP).2 (h ha) hb hne
      · exact (hc hN).2 ha (h hb) hne
  have hcount : M.Countable := cube_ccc M (fun V hV ↦
    ⟨(hM hV).2.1, (hM hV).2.2.1⟩) hd
  have hc : closure U = closure (⋃₀ M) := by
    refine le_antisymm (closure_minimal ?_ isClosed_closure)
      (closure_mono (sUnion_subset fun V hV ↦ (hM hV).1))
    intro x hx
    apply mem_closure_iff.mpr
    intro W hW hxW
    obtain ⟨V, hV, hxV, hVo, hVf⟩ := finite_box (hW.inter hU) ⟨hxW, hx⟩
    by_contra hn
    have hv : V ∈ boxes := ⟨hV.trans inter_subset_right, hVo, ⟨x, hxV⟩, hVf⟩
    have disj : (insert V M).PairwiseDisjoint id := by
      refine hd.insert fun T hT _ ↦ disjoint_left.mpr ?_
      exact fun y hy hy' ↦ hn ⟨y, (hV hy).1, mem_sUnion.mpr ⟨T, hT, hy'⟩⟩
    have hm : V ∈ M := hmax ⟨insert_subset hv hM, disj⟩ (subset_insert V M) (mem_insert V M)
    exact hn ⟨x, hxW, mem_sUnion.mpr ⟨V, hm, hxV⟩⟩
  choose s hs hfix using fun V (hV : V ∈ M) ↦ (hM hV).2.2.2
  refine ⟨⋃ V, ⋃ hV : V ∈ M, s V hV, hcount.biUnion (fun V hV ↦ (hs V hV).countable), ?_⟩
  rw [hc]
  apply Fixed.on_closure
  intro x y he hx
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx
  exact mem_sUnion.mpr ⟨V, hV, hfix V hV
    (he.mono (fun _ hi ↦ mem_iUnion₂.mpr ⟨V, hV, hi⟩)) hxV⟩

/-- A set reproducing all countable projections of a connected dense subset of a cube is
itself connected and dense. -/
theorem connected_dense_of_countable_projections {C X : Set (Y)}
    (hC : Dense C) (hc : IsPreconnected C)
    (hproj : ∀ p ∈ C, ∀ J : Set ι, J.Countable → ∃ x ∈ X, EqOn p x J) :
    IsConnected X ∧ Dense X := by
  have hX : Dense X := by
    apply dense_iff_inter_open.mpr
    intro U hU hne
    obtain ⟨p, hp, hpC⟩ := hC.inter_open_nonempty U hU hne
    obtain ⟨V, hV, hpV, _, J, hJ, hfix⟩ := finite_box hU hp
    obtain ⟨x, hx, hpx⟩ := hproj p hpC J hJ.countable
    exact ⟨x, hV (hfix hpx hpV), hx⟩
  refine ⟨⟨hX.nonempty, ?_⟩, hX⟩
  intro U V hU hV hcover hu hv
  by_contra hn
  have hem : ¬ (U ∩ V).Nonempty := by
    intro h
    obtain ⟨x, hx, hxX⟩ := hX.inter_open_nonempty _ (hU.inter hV) h
    exact hn ⟨x, hxX, hx⟩
  have hUV : U ⊆ (closure V)ᶜ := by
    intro x hx hxV
    exact hem (mem_closure_iff.mp hxV U hU hx)
  have hVU : V ⊆ (closure U)ᶜ := by
    intro x hx hxU
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hxU V hV hx
    exact hem ⟨y, hy', hy⟩
  obtain ⟨J, hJ, huJ⟩ := closure_fixed_countable hU
  obtain ⟨K, hK, hvK⟩ := closure_fixed_countable hV
  have hcov : C ⊆ (closure V)ᶜ ∪ (closure U)ᶜ := by
    intro p hp
    obtain ⟨x, hx, he⟩ := hproj p hp _ (hJ.union hK)
    rcases hcover hx with hxU | hxV
    · exact Or.inl fun hpV ↦ hUV hxU (hvK (he.mono subset_union_right) hpV)
    · exact Or.inr fun hpU ↦ hVU hxV (huJ (he.mono subset_union_left) hpU)
  obtain ⟨a, ha, hac⟩ := hC.inter_open_nonempty U hU (hu.mono inter_subset_right)
  obtain ⟨b, hb, hbc⟩ := hC.inter_open_nonempty V hV (hv.mono inter_subset_right)
  obtain ⟨x, _, hx⟩ := hc _ _ isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl hcov
    ⟨a, hac, hUV ha⟩ ⟨b, hbc, hVU hb⟩
  obtain ⟨y, hy, hyX⟩ := hX.inter_open_nonempty _
    (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl) ⟨x, hx⟩
  exact (hcover hyX).elim (fun hyU ↦ hy.2 (subset_closure hyU))
    (fun hyV ↦ hy.1 (subset_closure hyV))

end Cube

/-! ## Realization at an initial segment -/

/-- A column uses a raw label, possibly replacing some values by zero. -/
private structure Column where
  label : Label
  spent : Set Label
  mem : label ∈ spent
  value : Row → unitInterval
  zero : ∀ r, raw r label = 0 → value r = 0

private abbrev ArrayData := Index → Column

private def point (g : ArrayData) (r : Row) : Cube := fun i ↦ (g i).value r

private def used (g : ArrayData) (I : Set Index) : Set Label := ⋃ i ∈ I, (g i).spent

private theorem used_of_mem {g : ArrayData} {I : Set Index} {i : Index} (hi : i ∈ I) :
    (g i).label ∈ used g I :=
  mem_iUnion₂.mpr ⟨i, hi, (g i).mem⟩

private theorem used_mono {g : ArrayData} {I L : Set Index} (h : I ⊆ L) :
    used g I ⊆ used g L := by
  intro s hs
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.mp hs
  exact mem_iUnion₂.mpr ⟨i, h hi, hsi⟩

/-- Prescribe the point on countably many old coordinates and arbitrary raw data on
countably many labels outside `T`. -/
private def Realizes (g : ArrayData) (I : Set Index) (T : Set Label) (A : Set Row) (p : Cube) :
    Prop :=
  ∀ J : Set Index, J.Countable → J ⊆ I →
    ∀ K : Set Label, K.Countable → Disjoint K T → ∀ z : Label → unitInterval,
    ∃ r ∈ A, EqOn (point g r) p J ∧ EqOn (raw r) z K

private theorem Realizes.mono {g : ArrayData} {I : Set Index} {T T' : Set Label}
    {A : Set Row} {p : Cube} (h : Realizes g I T A p) (ht : T ⊆ T') :
    Realizes g I T' A p :=
  fun J hJ hj K hK hk ↦ h J hJ hj K hK (hk.mono_right ht)

/-- Only finitely supported points of the old cube, extended by zeros. -/
private def seeds (g : ArrayData) (I : Set Index) : Set Cube :=
  {p | (support p).Finite ∧ support p ⊆ I ∧ Realizes g I (used g I) univ p}

private def core (g : ArrayData) (I : Set Index) := connectedComponentIn (seeds g I) 0

private theorem core_sub (g : ArrayData) (I : Set Index) : core g I ⊆ seeds g I :=
  connectedComponentIn_subset _ _

private theorem core_empty (g : ArrayData) : (0 : Cube) ∈ core g ∅ := by
  apply mem_connectedComponentIn
  refine ⟨by simp, by simp, ?_⟩
  intro J _ hj K hK _ z
  obtain ⟨r, hr⟩ := raw_independent K hK z
  exact ⟨r, mem_univ _, fun _ hi ↦ (hj hi).elim, hr⟩

/-- Extending by zero preserves earlier connected components, even when the added
coordinates have countable cofinality. -/
private theorem core_mono {g : ArrayData} {I L : Set Index} (h : I ⊆ L)
    (hfree : ∀ i ∈ L, i ∉ I → (g i).label ∉ used g I) :
    core g I ⊆ core g L := by
  classical
  apply connectedComponentIn_mono
  rintro p ⟨hfin, hsub, hp⟩
  refine ⟨hfin, hsub.trans h, ?_⟩
  intro J hJ hj K hK hk z
  let D := (fun i ↦ (g i).label) '' (J \ I)
  have hD : D.Countable := (hJ.mono (show J \ I ⊆ J from sdiff_subset)).image _
  have hd : Disjoint (K ∪ D) (used g I) := by
    refine disjoint_union_left.mpr ⟨hk.mono_right (used_mono h), disjoint_left.mpr ?_⟩
    rintro _ ⟨i, ⟨hi, hi'⟩, rfl⟩
    exact hfree i (hj hi) hi'
  obtain ⟨r, _, he, hr⟩ := hp (J ∩ I) (hJ.mono inter_subset_left) inter_subset_right
    (K ∪ D) (hK.union hD) hd (K.piecewise z 0)
  refine ⟨r, mem_univ _, ?_, (hr.mono subset_union_left).trans (K.piecewise_eqOn z 0)⟩
  intro i hi
  by_cases hiI : i ∈ I
  · exact he ⟨hi, hiI⟩
  have hm : (g i).label ∉ K := fun hK' ↦ disjoint_left.mp hk hK' (used_of_mem (hj hi))
  have hz : raw r (g i).label = 0 :=
    (hr (Or.inr ⟨i, ⟨hi, hiI⟩, rfl⟩)).trans (K.piecewise_eq_of_notMem _ _ hm)
  exact ((g i).zero r hz).trans (notMem_support.mp (mt (@hsub i) hiI)).symm

/-! ## Keeping enough labels available -/

private def bound (I : Set Index) := max 𝔠 #I

private theorem bound_ge (I : Set Index) : ℵ₀ ≤ bound I :=
  aleph0_lt_continuum.le.trans (le_max_left _ _)

private theorem bound_mono {I L : Set Index} (h : I ⊆ L) : bound I ≤ bound L :=
  max_le_max le_rfl (mk_le_mk_of_subset h)

private theorem bound_lt (i : Index) : bound (Iio i) < #Label := by
  have hi : #(Iio i) < #Index := mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
  rw [mk_ord_toType] at hi
  rw [bound, mk_set, mk_real]
  exact max_lt (Cardinal.cantor _) hi

private theorem mk_core (g : ArrayData) (I : Set Index) : #(core g I) ≤ bound I := by
  let graph (p : core g I) : Set (I × unitInterval) :=
    (fun i : I ↦ (i, p.val i)) '' (Subtype.val ⁻¹' support p.val)
  have hfin (p : core g I) : (graph p).Finite :=
    ((core_sub g I p.property).1.preimage Subtype.val_injective.injOn).image _
  have hle (p q : core g I) (e : (hfin p).toFinset = (hfin q).toFinset)
      (i : Index) (hi : p.val i ≠ 0) : p.val i = q.val i := by
    let j : I := ⟨i, (core_sub g I p.property).2.1 hi⟩
    have hm : (j, p.val i) ∈ (hfin p).toFinset :=
      (hfin p).mem_toFinset.mpr ⟨j, hi, rfl⟩
    rw [e] at hm
    obtain ⟨k, _, hk⟩ := (hfin q).mem_toFinset.mp hm
    obtain ⟨rfl, h⟩ := Prod.mk.inj hk
    exact h.symm
  have hinj : Injective (fun p ↦ (hfin p).toFinset) := by
    intro p q e
    apply Subtype.ext
    funext i
    by_cases hp : p.val i = 0
    · by_cases hq : q.val i = 0
      · exact hp.trans hq.symm
      · exact (hle q p e.symm i hq).symm
    exact hle p q e i hp
  refine (mk_le_of_injective hinj).trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le (bound_ge I) ?_)))
  rw [mk_prod, lift_id, lift_id, mk_unitInterval]
  exact (mul_le_mul' (le_max_right _ _) (le_max_left _ _)).trans_eq (mul_eq_self (bound_ge I))

private theorem mk_used {g : ArrayData} {I : Set Index}
    (hI : IsLowerSet I) (hc : ∀ i ∈ I, #((g i).spent) ≤ bound (Iio i)) :
    #(used g I) ≤ bound I := by
  refine (mk_biUnion_le (fun i ↦ (g i).spent) I).trans ?_
  have hh (i : I) := (hc i i.property).trans (bound_mono (hI.Iio_subset i.property))
  exact (mul_le_mul' (le_max_right _ _) (ciSup_le' hh)).trans_eq (mul_eq_self (bound_ge I))

/-- If red fails a request, force that failure along with any further request
on the remaining labels. The resulting row is blue. -/
private theorem choose_colour {g : ArrayData} {I : Set Index} {T : Set Label}
    {p : Cube} (hp : Realizes g I T univ p) (A : Set Row) :
    ∃ B : Set Label, B.Countable ∧
      (Realizes g I (T ∪ B) A p ∨ Realizes g I (T ∪ B) Aᶜ p) := by
  classical
  by_cases h : Realizes g I T A p
  · exact ⟨∅, countable_empty, Or.inl (h.mono subset_union_left)⟩
  unfold Realizes at h
  push Not at h
  obtain ⟨J, hJ, hj, K, hK, hk, z, bad⟩ := h
  refine ⟨K, hK, Or.inr ?_⟩
  intro L hL hl D hD hd y
  obtain ⟨hdt, hdk⟩ := disjoint_union_right.mp hd
  obtain ⟨r, _, he, hr⟩ := hp (J ∪ L) (hJ.union hL) (union_subset hj hl) (K ∪ D)
    (hK.union hD) (disjoint_union_left.mpr ⟨hk, hdt⟩) (K.piecewise z y)
  refine ⟨r, fun hrA ↦ bad r hrA (he.mono subset_union_left)
    ((hr.mono subset_union_left).trans (K.piecewise_eqOn z y)), he.mono subset_union_right, ?_⟩
  exact (hr.mono subset_union_right).trans
    ((K.piecewise_eqOn_compl z y).mono (fun _ hx ↦ disjoint_left.mp hdk hx))

private theorem prepare {g : ArrayData} {i : Index}
    (hu : #(used g (Iio i)) ≤ bound (Iio i)) (A : Set Row) :
    ∃ T : Set Label, used g (Iio i) ⊆ T ∧ #T ≤ bound (Iio i) ∧
      ∀ p ∈ core g (Iio i), Realizes g (Iio i) T A p ∨ Realizes g (Iio i) T Aᶜ p := by
  let I := Iio i
  choose B hB hcol using fun p : core g I ↦ choose_colour (core_sub g I p.property).2.2 A
  have hsize : #(⋃ p, B p) ≤ bound I :=
    (mk_iUnion_le B).trans ((mul_le_mul' (mk_core g I)
      (ciSup_le' fun p ↦ (mk_le_aleph0_iff.mpr (hB p).to_subtype).trans (bound_ge I))).trans_eq
        (mul_eq_self (bound_ge I)))
  refine ⟨used g I ∪ ⋃ p, B p, subset_union_left, (mk_union_le _ _).trans
    ((add_le_add hu hsize).trans_eq (add_eq_self (bound_ge I))), ?_⟩
  intro p hp
  have hsub := union_subset_union_right (used g I) (subset_iUnion B ⟨p, hp⟩)
  exact (hcol ⟨p, hp⟩).imp (fun h ↦ h.mono hsub) (fun h ↦ h.mono hsub)

/-! ## Density and the choice of a region -/

/-- The projection of `P` is dense in the coordinates in `I`. -/
private def DenseOn (I : Set Index) (P : Set Cube) : Prop :=
  Dense {x | ∃ p ∈ P, EqOn x p I}

private theorem DenseOn.mono {P Q : Set Cube} {I : Set Index} (h : DenseOn I P) (hp : P ⊆ Q) :
    DenseOn I Q := by
  apply Dense.mono _ h
  rintro x ⟨p, hP, e⟩
  exact ⟨p, hp hP, e⟩

private theorem prefix_dense {g : ArrayData} {I : Set Index} (hI : IsLowerSet I)
    (hf : ∀ i ∈ I, (g i).label ∉ used g (Iio i))
    (hd : ∀ i ∈ I, DenseOn (Iic i) (core g (Iic i))) :
    DenseOn I (core g I) := by
  classical
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hV, hxV, hVo, F, hF, hfix⟩ := finite_box hU hx
  have hmatch : ∃ y ∈ V, ∃ p ∈ core g I, EqOn y p (F ∩ I) := by
    rcases (F ∩ I).eq_empty_or_nonempty with h | h
    · have h0 : core g ∅ ⊆ core g I := core_mono (empty_subset _) (by simp [used])
      exact ⟨x, hxV, 0, h0 (core_empty g), by rw [h]; exact eqOn_empty _ _⟩
    obtain ⟨i, hi, hmax⟩ := (hF.inter_of_left I).exists_maximal h
    have hm : core g (Iic i) ⊆ core g I := by
      refine core_mono (hI.Iic_subset hi.2) ?_
      intro j hj hji
      exact fun hs ↦ hf j hj (used_mono (Iic_subset_Iio.mpr (lt_of_not_ge hji)) hs)
    obtain ⟨y, hy, p, hp, he⟩ := Dense.inter_open_nonempty (hd i hi.2) V hVo ⟨x, hxV⟩
    exact ⟨y, hy, p, hm hp, he.mono (fun j hj ↦ (le_total j i).elim id (hmax hj))⟩
  obtain ⟨y, hy, p, hp, he⟩ := hmatch
  refine ⟨I.piecewise p y, hV (hfix ?_ hy), p, hp, I.piecewise_eqOn p y⟩
  intro j hj
  by_cases h : j ∈ I
  · exact (he ⟨hj, h⟩).trans (I.piecewise_eqOn p y h).symm
  · exact (I.piecewise_eq_of_notMem _ _ h).symm

private theorem pivot {P : Set Cube} {I : Set Index} (h : ¬ DenseOn I P) :
    ∃ V : Set Cube, IsOpen V ∧ V.Nonempty ∧ ∃ F : Set Index,
      F.Countable ∧ F ⊆ I ∧ Fixed F V ∧ ∀ p ∈ P, p ∉ V := by
  classical
  unfold DenseOn Dense at h
  push Not at h
  obtain ⟨x, hx⟩ := h
  obtain ⟨W, hW, hxW, hWo, J, hJ, hfix⟩ :=
    finite_box isClosed_closure.isOpen_compl (mem_compl hx)
  refine ⟨(fun y : Cube ↦ I.piecewise y x) ⁻¹' W, hWo.preimage (continuous_patch I x),
    ⟨x, by simpa using hxW⟩, J ∩ I, hJ.countable.mono inter_subset_left, inter_subset_right, ?_, ?_⟩
  · intro y z e hy
    refine hfix ?_ (show I.piecewise y x ∈ W from hy)
    intro j hj
    by_cases hij : j ∈ I
    · exact (I.piecewise_eqOn y x hij).trans ((e ⟨hj, hij⟩).trans (I.piecewise_eqOn z x hij).symm)
    · exact (I.piecewise_eq_of_notMem _ _ hij).trans (I.piecewise_eq_of_notMem _ _ hij).symm
  · intro p hp hpV
    exact hW hpV (subset_closure ⟨p, hp, I.piecewise_eqOn p x⟩)

private theorem choose_region {g : ArrayData} {I : Set Index} {A : Set Row} {T : Set Label}
    (hd : DenseOn I (core g I))
    (hc : ∀ p ∈ core g I, Realizes g I T A p ∨ Realizes g I T Aᶜ p) :
    ∃ B : Set Row, (B = A ∨ B = Aᶜ) ∧ ∃ V : Set Cube, IsOpen V ∧ V.Nonempty ∧
      ∃ F : Set Index, F.Countable ∧ F ⊆ I ∧ Fixed F V ∧
      DenseOn I {p ∈ core g I | p ∈ V → Realizes g I T B p} := by
  by_cases h : DenseOn I {p ∈ core g I | Realizes g I T A p}
  · exact ⟨A, Or.inl rfl, univ, isOpen_univ, univ_nonempty, ∅, countable_empty, empty_subset _,
      fun _ _ _ _ ↦ mem_univ _, h.mono fun _ hp ↦ ⟨hp.1, fun _ ↦ hp.2⟩⟩
  obtain ⟨V, hV, hne, F, hF, hf, hfix, hmiss⟩ := pivot h
  refine ⟨Aᶜ, Or.inr rfl, V, hV, hne, F, hF, hf, hfix, hd.mono ?_⟩
  intro p hp
  exact ⟨hp, fun hV' ↦ (hc p hp).resolve_left fun hA ↦ hmiss p ⟨hp, hA⟩ hV'⟩

/-! ## Attaching vertical intervals -/

private theorem attach_seeds {g : ArrayData} {i : Index} {B : Set Row} {T : Set Label}
    {V : Set Cube} {F : Set Index} (hF : F.Countable) (hf : F ⊆ Iio i) (hfix : Fixed F V)
    (ht : used g (Iio i) ⊆ T) (hs : (g i).label ∉ T) (hspent : T ⊆ (g i).spent)
    (hv : ∀ r, (point g r ∈ V → r ∈ B) → (g i).value r = raw r (g i).label)
    {p : Cube} (hp : p ∈ core g (Iio i)) (hc : p ∈ V → Realizes g (Iio i) T B p)
    (t : unitInterval) : update p i t ∈ seeds g (Iic i) := by
  obtain ⟨hfin, hsub, hr⟩ := core_sub g (Iio i) hp
  have hsup : support (update p i t) ⊆ insert i (support p) := by
    intro j hj
    rcases eq_or_ne j i with h | h
    · exact Or.inl h
    · exact Or.inr fun hz ↦ hj ((update_of_ne h t p).trans hz)
  refine ⟨(hfin.insert i).subset hsup,
    hsup.trans (insert_subset self_mem_Iic (hsub.trans Iio_subset_Iic_self)), ?_⟩
  intro J hJ hj K hK hk z
  have hkt : Disjoint K T :=
    hk.mono_right fun s hst ↦ mem_iUnion₂.mpr ⟨i, self_mem_Iic, hspent hst⟩
  have hd : Disjoint (insert (g i).label K) T := by
    apply disjoint_left.mpr
    rintro _ (rfl | h)
    · exact hs
    · exact disjoint_left.mp hkt h
  have hg : Realizes g (Iio i) T {r | p ∈ V → r ∈ B} p := by
    by_cases h : p ∈ V
    · simpa [h] using hc h
    · simpa [h] using hr.mono ht
  obtain ⟨r, hcol, he, hraw⟩ := hg ((J ∩ Iio i) ∪ F)
    ((hJ.mono inter_subset_left).union hF) (union_subset inter_subset_right hf)
    (insert (g i).label K) (hK.insert _) hd (update z (g i).label t)
  have hval := hv r (fun h ↦ hcol (hfix (he.mono subset_union_right) h))
  refine ⟨r, mem_univ _, ?_, ?_⟩
  · intro j h
    rcases (show j ≤ i from hj h).eq_or_lt with rfl | hlt
    · rw [update_self]
      exact hval.trans ((hraw (mem_insert _ _)).trans (update_self _ _ _))
    · exact (he (Or.inl ⟨h, hlt⟩)).trans (update_of_ne hlt.ne t p).symm
  · intro s h
    have hne : s ≠ (g i).label := disjoint_iff_forall_ne.mp hk h (used_of_mem self_mem_Iic)
    exact (hraw (Or.inr h)).trans (update_of_ne hne _ _)

private theorem attach_dense {g : ArrayData} {i : Index} {B : Set Row} {T : Set Label}
    {V : Set Cube} {F : Set Index} (hF : F.Countable) (hf : F ⊆ Iio i) (hfix : Fixed F V)
    (ht : used g (Iio i) ⊆ T) (hs : (g i).label ∉ T) (hspent : T ⊆ (g i).spent)
    (hv : ∀ r, (point g r ∈ V → r ∈ B) → (g i).value r = raw r (g i).label)
    (hd : DenseOn (Iio i) {p ∈ core g (Iio i) | p ∈ V → Realizes g (Iio i) T B p}) :
    DenseOn (Iic i) (core g (Iic i)) := by
  have hm : core g (Iio i) ⊆ core g (Iic i) := by
    refine core_mono Iio_subset_Iic_self ?_
    intro j hj hj'
    have heq : j = i := le_antisymm hj (le_of_not_gt hj')
    subst j
    exact fun h ↦ hs (ht h)
  apply dense_iff_inter_open.mpr
  intro W hW hn
  obtain ⟨y, hy, p, ⟨hp, hc⟩, he⟩ := Dense.inter_open_nonempty hd W hW hn
  let line (t : unitInterval) : Cube := update p i t
  have hcont : Continuous line :=
    (continuous_update (A := fun _ : Index ↦ unitInterval) i).comp
      ((continuous_const (y := p)).prodMk continuous_id)
  have hline : range line ⊆ seeds g (Iic i) := by
    rintro _ ⟨t, rfl⟩
    exact attach_seeds hF hf hfix ht hs hspent hv hp hc t
  have hsub : range line ⊆ core g (Iic i) := by
    unfold core
    rw [connectedComponentIn_eq (hm hp)]
    exact (isPreconnected_range hcont).subset_connectedComponentIn ⟨p i, update_eq_self i p⟩ hline
  refine ⟨y, hy, line (y i), hsub (mem_range_self _), ?_⟩
  intro j hj
  rcases (show j ≤ i from hj).eq_or_lt with rfl | h
  · simp [line]
  · exact (he h).trans (update_of_ne h.ne (y i) p).symm

/-! ## The recursive step -/

private theorem point_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) (r : Row) :
    EqOn (point g r) (point g' r) I :=
  fun _ hi ↦ congrArg (fun c ↦ Column.value c r) (h hi)

private theorem used_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) :
    used g I = used g' I := by
  unfold used
  exact iUnion₂_congr fun i hi ↦ congrArg Column.spent (h hi)

private theorem Realizes.congr {g g' : ArrayData} {I : Set Index} {A : Set Row} {T : Set Label}
    {p : Cube} (h : Realizes g I T A p) (he : EqOn g g' I) : Realizes g' I T A p := by
  intro J hJ hj K hK hk z
  obtain ⟨r, ha, hp, hz⟩ := h J hJ hj K hK hk z
  exact ⟨r, ha, ((point_congr he r).symm.mono hj).trans hp, hz⟩

private theorem core_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) :
    core g I = core g' I := by
  have e : seeds g I = seeds g' I := by
    unfold seeds
    rw [used_congr h]
    ext p
    exact and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun hp ↦ hp.congr h, fun hp ↦ hp.congr h.symm⟩
  rw [core, core, e]

private structure Good (f : Index → Set Row) (g : ArrayData) (i : Index) : Prop where
  fresh : (g i).label ∉ used g (Iio i)
  size : #((g i).spent) ≤ bound (Iio i)
  dense : DenseOn (Iic i) (core g (Iic i))
  region : ∃ W : Set Cube, IsOpen W ∧ W.Nonempty ∧
    ∃ B : Set Row, (B = f i ∨ B = (f i)ᶜ) ∧ ∀ r, point g r ∈ W → r ∈ B

private theorem next_column (f : Index → Set Row) (g : ArrayData) (i : Index)
    (h : ∀ j < i, Good f g j) :
    ∃ c : Column, ∀ g' : ArrayData, EqOn g g' (Iio i) → g' i = c → Good f g' i := by
  classical
  have hd := prefix_dense (g := g) (IsLowerSet.Iio i)
    (fun j hj ↦ (h j hj).fresh) (fun j hj ↦ (h j hj).dense)
  have hu := mk_used (g := g) (IsLowerSet.Iio i) (fun j hj ↦ (h j hj).size)
  obtain ⟨T, ht, hT, hc⟩ := prepare hu (f i)
  obtain ⟨B, hB, V, hV, hn, F, hF, hf, hfix, hD⟩ := choose_region hd hc
  obtain ⟨s, hs⟩ := (ne_univ_iff_exists_notMem T).mp (by
    intro hT'
    rw [hT', mk_univ] at hT
    exact (bound_lt i).not_ge hT)
  let c : Column := {
    label := s
    spent := insert s T
    mem := mem_insert _ _
    value := fun r ↦ if point g r ∈ V ∧ r ∉ B then 0 else raw r s
    zero := fun r hzero ↦ by simp [hzero] }
  refine ⟨c, ?_⟩
  intro g' e he
  have eqv (r : Row) : point g r ∈ V ↔ point g' r ∈ V :=
    ⟨hfix ((point_congr e r).mono hf), hfix ((point_congr e r).symm.mono hf)⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [he, ← used_congr e]
    exact fun h' ↦ hs (ht h')
  · rw [he]
    have h1 : 1 ≤ bound (Iio i) := one_le_aleph0.trans (bound_ge _)
    exact mk_insert_le.trans ((add_le_add hT h1).trans_eq (add_eq_self (bound_ge _)))
  · refine attach_dense (B := B) hF hf hfix ((used_congr e) ▸ ht) ?_ ?_ ?_ ?_
    · rw [he]
      exact hs
    · rw [he]
      exact subset_insert s T
    · intro r hr
      rw [he]
      exact ite_eq_right fun h' ↦ h'.2 (hr ((eqv r).mp h'.1))
    · apply hD.mono
      rintro p ⟨hp, hpr⟩
      exact ⟨core_congr e ▸ hp, fun hv ↦ (hpr hv).congr e⟩
  · let W : Set Cube := V ∩ {x | x i ≠ 0}
    refine ⟨W, hV.inter (isClosed_singleton.isOpen_compl.preimage (continuous_apply i)),
      ?_, B, hB, ?_⟩
    · obtain ⟨x, hx⟩ := hn
      refine ⟨update x i 1, hfix ?_ hx, by simp⟩
      intro j hj
      exact (update_of_ne (show j < i from hf hj).ne _ _).symm
    · rintro r ⟨hrV, hr⟩
      by_contra hrB
      apply hr
      change (g' i).value r = 0
      rw [he]
      exact ite_eq_left ⟨(eqv r).mpr hrV, hrB⟩

/-- Recursion on the initial ordinal of the number of colourings. The inductive assertion
at `i` applies to every completion of the columns through `i`. -/
private theorem build (f : Index → Set Row) : ∃ g : ArrayData, ∀ i, Good f g i := by
  classical
  let blank : Column := ⟨∅, univ, mem_univ _, fun _ ↦ 0, fun _ _ ↦ rfl⟩
  have pick (i : Index) (g : ArrayData) :
      ∃ c : Column, (∀ j < i, Good f g j) →
        ∀ g' : ArrayData, EqOn g g' (Iio i) → g' i = c → Good f g' i := by
    by_cases h : ∀ j < i, Good f g j
    · obtain ⟨c, hc⟩ := next_column f g i h
      exact ⟨c, fun _ ↦ hc⟩
    · exact ⟨blank, fun h' ↦ (h h').elim⟩
  choose next hnext using pick
  let fill (i : Index) (u : ∀ j, j < i → Column) : ArrayData :=
    fun j ↦ if h : j < i then u j h else blank
  let step (i : Index) (u : ∀ j, j < i → Column) := next i (fill i u)
  let g : ArrayData := wellFounded_lt.fix (C := fun _ ↦ Column) step
  have hs (i : Index) : ∀ g' : ArrayData, EqOn g g' (Iic i) → Good f g' i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro g' he
      let a := fill i (fun j _ ↦ g j)
      have e : EqOn g a (Iio i) := by
        intro j hj
        simp [a, fill, show j < i from hj]
      refine hnext i a (fun j hj ↦ ih j hj a (e.mono (Iic_subset_Iio.mpr hj))) g'
        (e.symm.trans (he.mono Iio_subset_Iic_self)) ((he self_mem_Iic).symm.trans ?_)
      exact wellFounded_lt.fix_eq (C := fun _ ↦ Column) step i
  exact ⟨g, fun i ↦ hs i g (fun _ _ ↦ rfl)⟩

/-! ## The subspace of rows -/

private theorem connected_rows {f : Index → Set Row} {g : ArrayData} (h : ∀ i, Good f g i) :
    IsConnected (range (point g)) ∧ Dense (range (point g)) := by
  have hd : Dense (core g univ) := by
    apply Dense.mono _ (prefix_dense (g := g) isLowerSet_univ
      (fun i _ ↦ (h i).fresh) (fun i _ ↦ (h i).dense))
    rintro x ⟨p, hp, e⟩
    exact (eqOn_univ _ _).mp e ▸ hp
  refine connected_dense_of_countable_projections hd isPreconnected_connectedComponentIn ?_
  intro p hp J hJ
  obtain ⟨r, _, he, _⟩ := (core_sub g univ hp).2.2 J hJ (subset_univ _) ∅ countable_empty
    (by simp) 0
  exact ⟨point g r, mem_range_self _, he.symm⟩

private theorem irresolvable_rows {f : Index → Set Row} {g : ArrayData} (hf : Surjective f)
    (h : ∀ i, Good f g i) (hd : Dense (range (point g))) :
    ¬ IsResolvableSpace (range (point g)) := by
  rintro ⟨A, B, ha, hb, hab⟩
  let q := rangeFactorization (point g)
  obtain ⟨i, hi⟩ := hf (q ⁻¹' A)
  obtain ⟨W, hW, hn, D, hD, hcol⟩ := (h i).region
  obtain ⟨x, hx, hxr⟩ := hd.inter_open_nonempty W hW hn
  have hmeet (T : Set (range (point g))) (ht : Dense T) : ∃ r ∈ D, q r ∈ T := by
    obtain ⟨y, hy, hyt⟩ := ht.inter_open_nonempty _
      (hW.preimage continuous_subtypeVal) ⟨⟨x, hxr⟩, hx⟩
    obtain ⟨r, rfl⟩ := (show Surjective q from rangeFactorization_surjective) y
    exact ⟨r, hcol r hy, hyt⟩
  rw [hi] at hD
  rcases hD with hD | hD
  · obtain ⟨r, hr, hrb⟩ := hmeet B hb
    rw [hD] at hr
    exact disjoint_left.mp hab hr hrb
  · obtain ⟨r, hr, hra⟩ := hmeet A ha
    rw [hD] at hr
    exact hr hra

/-- There exists an infinite regular connected `T₁` space with no pair of disjoint dense
subsets, as asked by Pavlov, Comfort and García-Ferreira. -/
theorem pavlovRegularConnectedIrresolvable :
    GeneralAndOrdered.PavlovRegularConnectedIrresolvable := by
  obtain ⟨f, hf⟩ := enumerate
  obtain ⟨g, h⟩ := build f
  obtain ⟨hc, hd⟩ := connected_rows h
  obtain ⟨i, _⟩ := hf ∅
  have : Nonempty Index := ⟨i⟩
  exact ⟨range (point g), inferInstance, infinite_coe_iff.mpr hd.infinite, inferInstance,
    inferInstance, isConnected_iff_connectedSpace.mp hc, irresolvable_rows hf h hd⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0075
