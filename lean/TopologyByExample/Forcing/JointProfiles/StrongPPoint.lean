/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistributivityCompactum
import all TopologyByExample.Theorems.DistributivityCompactum

/-!
# Compacta of the size of the continuum and strong P-points

Call a nonprincipal ultrafilter on the naturals a *strong P-point* if each of its subfamilies of
size at most `ℵ₁` has a pseudointersection in the ultrafilter. Suppose that `𝔠 = 2 ^ ℵ₁ = ℵ₂` and
that every compact Hausdorff space of size at most `𝔠` is sequentially compact. Then there is a
strong P-point.

By the results on the distributivity number, `ℵ₁ < 𝔥`. So there is a sequence of length `ω₂` of
maximal almost disjoint families, each refining all earlier ones modulo finite sets, such that
every set of naturals is undivided by the members of one of the families. The space is the closure
of the naturals in the Cantor cube indexed by the members of these families. It is not sequentially
compact. A further point takes the value one along a chain of members. If there is no strong
P-point, all these chains are bounded, so that the space has at most `ℵ₂ · 2 ^ ℵ₁` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

namespace CardinalCharacteristics

/-- There is no *strong P-point*: every nonprincipal ultrafilter on the naturals has a subfamily of
size at most `ℵ₁` without a pseudointersection in the ultrafilter. -/
@[expose] def NoStrongPPoint : Prop :=
  ∀ U : Ultrafilter ℕ, (∀ A ∈ U, A.Infinite) →
    ∃ S : Set (Set ℕ), (∀ A ∈ S, A ∈ U) ∧ #S ≤ ℵ₁ ∧ ∀ A ∈ U, ∃ B ∈ S, ¬ A ⊆* B

/-- Fewer than `𝔥` dense open families have a common member below each infinite set. -/
theorem exists_common_member {C : Set (Set (Set ℕ))} (hC : ∀ G ∈ C, DenseOpenFamily G)
    (hc : #C < distributivityNumber) {Y : Set ℕ} (hY : Y.Infinite) :
    ∃ A ⊆ Y, A.Infinite ∧ ∀ G ∈ C, A ∈ G := by
  by_contra! hno
  exact notMem_of_lt_csInf' hc ⟨C, hC, ⟨Y, hY, hno⟩, rfl⟩

/-- The infinite sets which are almost contained in a member of a maximal almost disjoint family
form a dense open family. -/
theorem denseOpenFamily_below {M : Set (Set ℕ)}
    (hM : ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M, (C ∩ A).Infinite) :
    DenseOpenFamily {A | A.Infinite ∧ ∃ B ∈ M, A ⊆* B} := by
  refine ⟨fun _ h ↦ h.1, fun A ⟨_, B, hB, hAB⟩ C hC hCA ↦ ⟨hC, B, hB, ?_⟩, fun Y hY ↦ ?_⟩
  · refine (hCA.union hAB).subset fun n hn ↦ ?_
    by_cases h : n ∈ A
    · exact .inr ⟨h, hn.2⟩
    · exact .inl ⟨hn.1, h⟩
  · obtain ⟨A, hA, hi⟩ := hM Y hY
    exact ⟨Y ∩ A, ⟨hi, A, hA, almostSubset_of_subset inter_subset_right⟩, inter_subset_left⟩

section Matrix

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- The requirements on the members of the family at `a`: they are not divided by `B a`, and they
refine all earlier families. -/
private def Level (B : I → Set ℕ) (M : I → Set (Set ℕ)) (a : I) : Set (Set ℕ) :=
  {A | A.Infinite ∧ ¬ Splits (B a) A ∧ ∀ b < a, ∃ C ∈ M b, A ⊆* C}

private theorem exists_matrix (hI : ∀ a : I, #(Iio a) < distributivityNumber) (B : I → Set ℕ) :
    ∃ M : I → Set (Set ℕ), ∀ a, M a ⊆ Level B M a ∧
      (∀ A ∈ M a, ∀ C ∈ M a, A ≠ C → (A ∩ C).Finite) ∧
      ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M a, (C ∩ A).Infinite := by
  classical
  let L (a : I) (f : ∀ b, b < a → Set (Set ℕ)) : Set (Set ℕ) :=
    {A | A.Infinite ∧ ¬ Splits (B a) A ∧ ∀ b (hb : b < a), ∃ C ∈ f b hb, A ⊆* C}
  let F (a : I) (f : ∀ b, b < a → Set (Set ℕ)) : Set (Set ℕ) :=
    if h : DenseOpenFamily (L a f) then (exists_maximal_almostDisjoint h).choose else ∅
  let M : I → Set (Set ℕ) := (wellFounded_lt (α := I)).fix F
  have hM (a : I) : M a = F a fun b _ ↦ M b := (wellFounded_lt (α := I)).fix_eq F a
  refine ⟨M, fun a ↦ ?_⟩
  induction a using (wellFounded_lt (α := I)).induction with
  | _ a ih =>
  have hd : DenseOpenFamily (L a fun b _ ↦ M b) := by
    let D (b : Iio a) : Set (Set ℕ) := {A | A.Infinite ∧ ∃ C ∈ M b, A ⊆* C}
    have hD (b : Iio a) : DenseOpenFamily (D b) := denseOpenFamily_below (ih b b.property).2.2
    have hU := denseOpenFamily_undivided (B a)
    refine ⟨fun _ h ↦ h.1, fun A hA C hC hCA ↦ ⟨hC, ?_, fun b hb ↦ ?_⟩, fun Y hY ↦ ?_⟩
    · exact (hU.2.1 A ⟨hA.1, hA.2.1⟩ C hC hCA).2
    · exact ((hD ⟨b, hb⟩).2.1 A ⟨hA.1, hA.2.2 b hb⟩ C hC hCA).2
    · obtain ⟨Z, hZ, hZY⟩ := hU.2.2 Y hY
      obtain ⟨A, hAZ, hA, hAD⟩ := exists_common_member (C := range D)
        (by rintro _ ⟨b, rfl⟩; exact hD b) (mk_range_le.trans_lt (hI a)) hZ.1
      refine ⟨A, ⟨hA, (hU.2.1 Z hZ A hA (almostSubset_of_subset hAZ)).2, fun b hb ↦ ?_⟩,
        hAZ.trans hZY⟩
      exact (hAD _ ⟨⟨b, hb⟩, rfl⟩).2
  have he : M a = (exists_maximal_almostDisjoint hd).choose := by
    rw [hM a]
    exact dite_eq_left hd
  obtain ⟨h1, h2, h3⟩ := (exists_maximal_almostDisjoint hd).choose_spec
  rw [he]
  exact ⟨h1, h2, h3⟩

/-- A well-ordered set of size `ℵ₂` with proper initial segments of size at most `ℵ₁`. -/
private theorem exists_index : ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = ℵ_ 2 ∧ ∀ a : I, #(Iio a) ≤ ℵ₁ := by
  refine ⟨(ℵ_ 2 : Cardinal.{0}).ord.ToType, inferInstance, inferInstance,
    by rw [mk_toType, card_ord], fun a ↦ ?_⟩
  have hlt : #(Iio a) < ℵ_ 2 := by
    have h : #(Iio a) = (Ordinal.ToType.mk.symm a : Ordinal.{0}).card := by
      let e : Iio a ≃ (Ordinal.ToType.mk.symm a : Ordinal.{0}).ToType :=
        { toFun := fun b ↦ Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm b.val).val,
            Ordinal.ToType.mk.symm.strictMono b.property⟩
          invFun := fun c ↦ ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm c).val,
            mem_Iio.mpr (lt_trans (Ordinal.ToType.mk.symm c).property
              (Ordinal.ToType.mk.symm a).property)⟩, by
              rw [mem_Iio, ← Ordinal.ToType.mk.symm.lt_iff_lt, OrderIso.symm_apply_apply]
              exact (Ordinal.ToType.mk.symm c).property⟩
          left_inv := fun b ↦ Subtype.ext (by simp)
          right_inv := fun c ↦ by simp }
      rw [mk_congr e, mk_toType]
    rw [h, ← lt_ord]
    exact (Ordinal.ToType.mk.symm a).property
  exact Order.lt_succ_iff.mp (hlt.trans_eq
    (by rw [succ_aleph, one_add_one_eq_two]))

end Matrix

end CardinalCharacteristics

open CardinalCharacteristics

/-- If `𝔠 = 2 ^ ℵ₁ = ℵ₂`, `ℵ₁ < 𝔥` and there is no strong P-point, then some compact Hausdorff space
of size at most `𝔠` is not sequentially compact. -/
theorem exists_compactum_of_noStrongPPoint (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (hp : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hh : ℵ₁ < distributivityNumber) (hno : NoStrongPPoint) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      #X ≤ 𝔠 ∧ ¬SeqCompactSpace X := by
  classical
  obtain ⟨I, _, _, hIc, hlt⟩ := exists_index
  have h12 : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  have hle (a : I) : #(Iic a) ≤ ℵ₁ := by
    rw [← insert_Iio]
    refine mk_insert_le.trans (add_le_of_le (aleph0_le_aleph 1) (hlt _) ?_)
    exact one_le_aleph0.trans (aleph0_le_aleph 1)
  -- A family of at most `ℵ₁` indices is bounded.
  have hbdd {J : Type} (hJ : #J ≤ ℵ₁) (f : J → I) : ∃ b, ∀ j, f j ≤ b := by
    by_contra! h
    have hcof : ⋃ j, Iic (f j) = Set.univ := by
      refine eq_univ_of_forall fun b ↦ ?_
      obtain ⟨j, hj⟩ := h b
      exact mem_iUnion.mpr ⟨j, hj.le⟩
    have h1 : #I ≤ ℵ₁ := by
      rw [← mk_univ, ← hcof]
      refine (mk_iUnion_le _).trans ((mul_le_mul' hJ (ciSup_le' fun j ↦ hle (f j))).trans ?_)
      exact (mul_eq_self (aleph0_le_aleph 1)).le
    rw [hIc, h12] at h1
    exact (Order.lt_succ ℵ₁).not_ge h1
  obtain ⟨B, hB⟩ : ∃ B : I → Set ℕ, Function.Surjective B := by
    have h : #(Set ℕ) = #I := by rw [hIc, mk_set, mk_nat, two_power_aleph0, hc]
    exact ⟨_, (Cardinal.eq.mp h).some.symm.surjective⟩
  obtain ⟨M, hM⟩ := exists_matrix (fun a ↦ (hlt a).trans_lt hh) B
  let N := I × Set ℕ
  let e (n : ℕ) : N → Bool := fun s ↦ decide (s.2 ∈ M s.1 ∧ n ∈ s.2)
  let K : Set (N → Bool) := closure (range e)
  have hK : IsClosed K := isClosed_closure
  have hopen (s : N) (b : Bool) : IsOpen {x : N → Bool | x s = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : N ↦ Bool) s)
  -- An open set containing finitely many of the points `e n` contains no other point of `K`.
  have hfin {U : Set (N → Bool)} (hU : IsOpen U) (h : {n | e n ∈ U}.Finite) :
      U ∩ K ⊆ range e := by
    refine (hU.inter_closure.trans (closure_mono ?_)).trans
      ((h.image e).isClosed.closure_eq.trans_subset (image_subset_range _ _))
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, hx, rfl⟩
  have hmem {x : N → Bool} (hx : x ∈ K) {a : I} {A : Set ℕ} (h : x (a, A) = true) : A ∈ M a := by
    by_contra hA
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp hx _ (hopen (a, A) true) h
    exact hA (of_decide_eq_true hy).1
  have hunique {x : N → Bool} (hx : x ∈ K \ range e) {a : I} {A B : Set ℕ}
      (hA : x (a, A) = true) (hB : x (a, B) = true) : A = B := by
    by_contra hne
    refine hx.2 (hfin ((hopen (a, A) true).inter (hopen (a, B) true)) ?_ ⟨⟨hA, hB⟩, hx.1⟩)
    refine ((hM a).2.1 A (hmem hx.1 hA) B (hmem hx.1 hB) hne).subset fun n hn ↦ ?_
    exact ⟨(of_decide_eq_true hn.1).2, (of_decide_eq_true hn.2).2⟩
  -- The values one of a further point form a chain, which is an initial segment.
  have hdown {x : N → Bool} (hx : x ∈ K \ range e) {a b : I} (hab : a < b) {A : Set ℕ}
      (hA : x (b, A) = true) : ∃ C, x (a, C) = true ∧ A ⊆* C := by
    obtain ⟨C, hC, hAC⟩ := ((hM b).1 (hmem hx.1 hA)).2.2 a hab
    refine ⟨C, by_contra fun h ↦ hx.2 (hfin ((hopen (b, A) true).inter
      (hopen (a, C) false)) (hAC.subset fun n hn ↦ ?_) ⟨⟨hA, by simpa using h⟩, hx.1⟩), hAC⟩
    exact ⟨(of_decide_eq_true hn.1).2, fun h' ↦ of_decide_eq_false hn.2 ⟨hC, h'⟩⟩
  -- Since there is no strong P-point, the chains are bounded.
  have hshort {x : N → Bool} (hx : x ∈ K \ range e) : ∃ a, ∀ b, a ≤ b → ∀ A, x (b, A) = false := by
    by_contra! hlong
    have hall (a : I) : ∃ A, x (a, A) = true := by
      obtain ⟨b, hb, A, hA⟩ := hlong a
      rcases hb.eq_or_lt with rfl | hb
      · exact ⟨A, by simpa using hA⟩
      · exact (hdown hx hb (by simpa using hA)).imp fun _ h ↦ h.1
    choose A hA using hall
    have hinf (a : I) : (A a).Infinite := ((hM a).1 (hmem hx.1 (hA a))).1
    have hanti {a b : I} (hab : a ≤ b) : A b ⊆* A a := by
      rcases hab.eq_or_lt with rfl | hab
      · exact almostSubset_of_subset subset_rfl
      · obtain ⟨C, hC, h⟩ := hdown hx hab (hA b)
        exact hunique hx hC (hA a) ▸ h
    have hcomp (S : Set ℕ) : ∃ a, A a ⊆* S ∨ A a ⊆* Sᶜ := by
      obtain ⟨a, rfl⟩ := hB S
      refine ⟨a, ?_⟩
      have h := ((hM a).1 (hmem hx.1 (hA a))).2.1
      by_cases h1 : (A a ∩ B a).Infinite
      · exact .inl (not_infinite.mp fun h2 ↦ h ⟨h1, h2⟩)
      · exact .inr ((not_infinite.mp h1).subset fun n hn ↦ ⟨hn.1, not_not.mp hn.2⟩)
    have hinter {a b : I} {S T : Set ℕ} (hS : A a ⊆* S) (hT : A b ⊆* T) :
        A (max a b) ⊆* S ∩ T :=
      ((((hanti (le_max_left a b)).trans hS).union ((hanti (le_max_right a b)).trans hT))).subset
        fun n hn ↦ by
          by_cases h : n ∈ S
          · exact .inr ⟨hn.1, fun h' ↦ hn.2 ⟨h, h'⟩⟩
          · exact .inl ⟨hn.1, h⟩
    let F : Filter ℕ :=
      { sets := {S | ∃ a, A a ⊆* S}
        univ_sets := (hcomp Set.univ).imp fun _ _ ↦ almostSubset_of_subset (subset_univ _)
        sets_of_superset := fun ⟨a, ha⟩ h ↦ ⟨a, ha.trans_subset h⟩
        inter_sets := fun ⟨_, ha⟩ ⟨_, hb⟩ ↦ ⟨_, hinter ha hb⟩ }
    have hF {S : Set ℕ} : S ∈ F ↔ ∃ a, A a ⊆* S := .rfl
    let U : Ultrafilter ℕ := Ultrafilter.ofComplNotMemIff F fun S ↦ by
      refine ⟨fun h ↦ ?_, fun ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_⟩
      · obtain ⟨a, ha | ha⟩ := hcomp S
        · exact ⟨a, ha⟩
        · exact (h ⟨a, ha⟩).elim
      · refine (hinter ha hb).infinite (hinf _) ?_
        rw [inter_compl_self]
        exact finite_empty
    have hU {S : Set ℕ} : S ∈ U ↔ ∃ a, A a ⊆* S := .rfl
    obtain ⟨S, hSU, hS, hSn⟩ := hno U fun S ⟨a, ha⟩ ↦ ha.infinite (hinf a)
    choose f hf using fun s : S ↦ hU.mp (hSU s s.property)
    obtain ⟨b, hb⟩ := hbdd hS f
    obtain ⟨T, hT, hn⟩ := hSn (A b) ⟨b, .rfl⟩
    exact hn ((hanti (hb ⟨T, hT⟩)).trans (hf ⟨T, hT⟩))
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp hK.isCompact, inferInstance, ?_,
    fun hseq ↦ ?_⟩
  · choose g hg using fun x : ↥(K \ range e) ↦ hshort x.property
    let code (x : N → Bool) (b : I) : Set ℕ := ⋃₀ {A | x (b, A) = true}
    have hcode {x : N → Bool} (hx : x ∈ K \ range e) (b : I) (A : Set ℕ) :
        x (b, A) = true ↔ A.Infinite ∧ code x b = A := by
      have hval {C : Set ℕ} (hC : x (b, C) = true) : code x b = C := by
        refine subset_antisymm (sUnion_subset fun D hD ↦ ?_) (subset_sUnion_of_mem hC)
        exact (hunique hx hD hC).subset
      refine ⟨fun hA ↦ ⟨((hM b).1 (hmem hx.1 hA)).1, hval hA⟩, fun ⟨hA, he⟩ ↦ ?_⟩
      obtain ⟨n, hn⟩ := hA.nonempty
      obtain ⟨C, hC, -⟩ := he.symm.subset hn
      exact (hval hC).symm.trans he ▸ hC
    let F (a : I) : Set ↥(K \ range e) := {x | g x = a}
    have hF (a : I) : #(F a) ≤ 𝔠 := by
      have hinj : Function.Injective fun (x : F a) (b : Iio a) ↦ code x.val.val b.val := by
        intro x y hxy
        refine Subtype.ext (Subtype.ext (funext fun s ↦ ?_))
        rcases lt_or_ge s.1 a with h | h
        · refine Bool.eq_iff_iff.mpr ?_
          have h' : code x.val.val s.1 = code y.val.val s.1 := congrFun hxy ⟨s.1, h⟩
          rw [hcode x.val.property s.1 s.2, hcode y.val.property s.1 s.2, h']
        · have hx := hg x.val s.1 (x.property.trans_le h) s.2
          have hy := hg y.val s.1 (y.property.trans_le h) s.2
          exact hx.trans hy.symm
      refine (mk_le_of_injective hinj).trans ?_
      rw [mk_arrow, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0]
      refine (power_le_power_left continuum_ne_zero (hlt a)).trans ?_
      rw [← two_power_aleph0, ← power_mul, aleph0_mul_eq (aleph0_le_aleph 1), hp, two_power_aleph0]
    have h1 : #↥(K \ range e) ≤ 𝔠 := by
      have hcov : ⋃ a, F a = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨g x, rfl⟩
      rw [← mk_univ, ← hcov]
      refine (mk_iUnion_le _).trans ((mul_le_mul' (hIc.trans hc.symm).le (ciSup_le' hF)).trans ?_)
      exact (mul_eq_self aleph0_le_continuum).le
    have h2 : K ⊆ range e ∪ (K \ range e) := fun x hx ↦ by
      by_cases h : x ∈ range e
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩
    refine (mk_le_mk_of_subset h2).trans ((mk_union_le _ _).trans ?_)
    exact add_le_of_le aleph0_le_continuum
      (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum)) h1
  · obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ
      (x := fun k ↦ (⟨e k, subset_closure ⟨_, rfl⟩⟩ : K)) fun _ ↦ mem_univ _
    have hinf := infinite_range_of_injective hφ.injective
    -- The set of indices of the subsequence is divided by a member of one of the families.
    obtain ⟨S, hS, hS'⟩ : ∃ S, (range φ ∩ S).Infinite ∧ (range φ \ S).Infinite := by
      have hev : StrictMono fun k ↦ φ (2 * k) := fun i j h ↦ hφ (by omega)
      have hodd : StrictMono fun k ↦ φ (2 * k + 1) := fun i j h ↦ hφ (by omega)
      refine ⟨range fun k ↦ φ (2 * k), (infinite_range_of_injective hev.injective).mono ?_,
        (infinite_range_of_injective hodd.injective).mono ?_⟩
      · rintro _ ⟨k, rfl⟩
        exact ⟨⟨_, rfl⟩, k, rfl⟩
      · rintro _ ⟨k, rfl⟩
        refine ⟨⟨_, rfl⟩, ?_⟩
        rintro ⟨l, hl⟩
        have := hφ.injective hl
        omega
    obtain ⟨a, rfl⟩ := hB S
    obtain ⟨A, hA, hi⟩ := (hM a).2.2 _ hinf
    have hu := ((hM a).1 hA).2.1
    have hd : (range φ \ A).Infinite := by
      refine fun h ↦ hu ⟨(hS.sdiff h).mono ?_, (hS'.sdiff h).mono ?_⟩
      all_goals exact fun n hn ↦ ⟨by_contra fun h' ↦ hn.2 ⟨hn.1.1, h'⟩, hn.1.2⟩
    have hlim : ∀ᶠ k in atTop, e (φ k) (a, A) = z.val (a, A) :=
      (((continuous_apply _).comp continuous_subtypeVal).continuousAt.tendsto.comp hz).eventually
        ((isOpen_discrete ({z.val (a, A)} : Set Bool)).mem_nhds rfl)
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hlim
    cases hb : z.val (a, A)
    · refine hi ((hlim.image φ).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact of_decide_eq_false h ⟨hA, hk⟩
    · refine hd ((hlim.image φ).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact hk (of_decide_eq_true h).2

/-- If `𝔠 = 2 ^ ℵ₁ = ℵ₂` and every compact Hausdorff space of size at most `𝔠` is sequentially
compact, then there is a strong P-point. -/
theorem TopologicalAlternatives.ContinuumSizeSequences.not_noStrongPPoint
    (h : TopologicalAlternatives.ContinuumSizeSequences) (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (hp : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬ NoStrongPPoint := by
  intro hno
  obtain ⟨X, _, _, _, hX, hn⟩ := exists_compactum_of_noStrongPPoint hc hp (by
    by_contra! hle
    exact (h.lt_two_pow_distributivityNumber.trans_le
      (power_le_power_left two_ne_zero hle)).ne hp.symm) hno
  exact hn (h X hX)

end TopologyByExample
