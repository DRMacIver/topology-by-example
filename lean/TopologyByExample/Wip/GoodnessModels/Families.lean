/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels.Bundles
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Families of labelled sets in good submodels

We consider finitely many labelled sets of natural numbers and finitely many labelled sets of pairs
of a finite set of numbers and a finite set of patterns. All of them belong to a good submodel, and
each has its own label. Suppose that for each finite set `H` of ordinals below the height of the
submodel and for each colouring there are pairs in all sections of the second kind, with patterns
that miss `H`, such that all numbers in their first coordinates have the same colour and belong to
all sections of the first kind. Then there are finitely many pairs in the submodel which are enough
for all colourings, such that all patterns show a hit.

The labels are combined in one label, and the sections at a column of a label are sections of a
labelled set at the label itself.

* `pull`, `mem_zsect_pull`: sections at columns;
* `exists_base`: the intersection of finitely many sections of sets of numbers;
* `exists_tasks`: the labelled set of tasks for finitely many labelled sets;
* `GoodAt.exists_catch_family`: the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {O K R A C t v z θ e h x y H : ZFSet.{u}} {Z : Set ZFSet.{u}} {i n m : ℕ}

theorem stem_mem (z : ZFSet.{u}) (k : ℕ) : ZFSet.pair (zfNat k) (z ∩ zfNat k) ∈ stemSet :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, mem_fins.mpr ⟨fun _ hx ↦ zfNat_subset_omega k
    (ZFSet.mem_inter.mp hx).2, (finite_zfNat k).subset fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩

/-! ### Columns -/

section Columns

variable (hv : labelOf v = column i (labelOf z))

include hv

theorem mem_label_iff (j : ℕ) : zfNat j ∈ v ↔ zfNat (Nat.pair i j) ∈ z := by
  rw [← labelOf_eq_true, ← labelOf_eq_true, hv, column]

theorem stemOf_of_mem_columns {k : ℕ} {σ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair (ZFSet.pair
    (zfNat k) (z ∩ zfNat k)) (zfNat i)) σ ∈ columns) : StemOf v σ := by
  obtain ⟨-, l, i', j, a, b, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
  obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h4
  obtain ⟨h7, rfl⟩ := ZFSet.pair_inj.mp h5
  obtain rfl := zfNat_injective h6
  obtain rfl := zfNat_injective h7
  refine ⟨j, congrArg _ (ZFSet.ext fun x ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  constructor
  · intro hx
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega j (h2 hx))
    exact ⟨(mem_label_iff hv x).mpr (ZFSet.mem_inter.mp
      ((h3 x (zfNat_mem_iff.mp (h2 hx))).2.mp hx)).1, h2 hx⟩
  · rintro ⟨hx, hxj⟩
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega j hxj)
    obtain ⟨h8, h9⟩ := h3 x (zfNat_mem_iff.mp hxj)
    exact h9.mpr (ZFSet.mem_inter.mpr ⟨(mem_label_iff hv x).mp hx, zfNat_mem_iff.mpr h8⟩)

theorem exists_mem_columns (j : ℕ) : ∃ k, ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat k)
    (z ∩ zfNat k)) (zfNat i)) (ZFSet.pair (zfNat j) (v ∩ zfNat j)) ∈ columns := by
  obtain ⟨b, hb⟩ := ((finite_lt_nat j).image (Nat.pair i)).bddAbove
  have h1 {x : ℕ} (hx : x < j) : Nat.pair i x < b + 1 :=
    Nat.lt_succ_of_le (hb ⟨x, hx, rfl⟩)
  refine ⟨b + 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨stem_mem z _, zfNat_mem_omega i⟩, stem_mem v j⟩, _, i, j, _, _, rfl,
      fun x hx ↦ (ZFSet.mem_inter.mp hx).2, fun x hx ↦ ⟨h1 hx, ?_⟩⟩⟩
  rw [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left (zfNat_mem_iff.mpr hx),
    and_iff_left (zfNat_mem_iff.mpr (h1 hx)), mem_label_iff hv]

end Columns

theorem columns_upward {k l : ℕ} (hkl : k ≤ l) {q : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair
    (ZFSet.pair (zfNat k) (z ∩ zfNat k)) q) x ∈ columns) :
    ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat l) (z ∩ zfNat l)) q) x ∈ columns := by
  obtain ⟨h0, k', i', j, a, b, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
  obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.mp h4
  obtain ⟨h7, rfl⟩ := ZFSet.pair_inj.mp h5
  obtain rfl := zfNat_injective h7
  obtain ⟨h8, h9⟩ := ZFSet.pair_mem_prod.mp h0
  refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨stem_mem z _, zfNat_mem_omega _⟩, h9⟩, l, i', j, _, b, rfl, h2, fun x hx ↦ ?_⟩
  obtain ⟨h10, h11⟩ := h3 x hx
  refine ⟨h10.trans_le hkl, h11.trans ?_⟩
  rw [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left (zfNat_mem_iff.mpr h10),
    and_iff_left (zfNat_mem_iff.mpr (h10.trans_le hkl))]

/-- The labelled set whose section at a label is the section of `t` at column `i` of the label. -/
def pull (C t : ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ u ∈ stemSet, ∃ x ∈ C, p = ZFSet.pair u x ∧ ∃ σ ∈ stemSet,
    ZFSet.pair (ZFSet.pair u (zfNat i)) σ ∈ columns ∧ ZFSet.pair σ x ∈ t) (ZFSet.prod stemSet C)

theorem mem_pull {w : ZFSet.{u}} (ht : t ⊆ ZFSet.prod stemSet C) :
    ZFSet.pair w x ∈ pull C t i ↔
      w ∈ stemSet ∧ ∃ σ, ZFSet.pair (ZFSet.pair w (zfNat i)) σ ∈ columns ∧ ZFSet.pair σ x ∈ t := by
  rw [pull, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, u, hu, x', -, h1, σ, -, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact ⟨hu, σ, h2, h3⟩
  · rintro ⟨hu, σ, h2, h3⟩
    obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (ht h3)
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hu, h5⟩, w, hu, x, h5, rfl, σ, h4, h2, h3⟩

theorem mem_zsect_pull (ht : t ⊆ ZFSet.prod stemSet C)
    (hv : labelOf v = column i (labelOf z)) :
    x ∈ zsect (pull C t i) z ↔ x ∈ zsect t v := by
  constructor
  · rintro ⟨k, hk⟩
    obtain ⟨-, σ, h1, h2⟩ := (mem_pull ht).mp hk
    exact mem_zsect.mpr ⟨σ, stemOf_of_mem_columns hv h1, h2⟩
  · rintro ⟨j, hj⟩
    obtain ⟨k, hk⟩ := exists_mem_columns hv j
    exact ⟨k, (mem_pull ht).mpr ⟨stem_mem z k, _, hk, hj⟩⟩

theorem upward_pull (ht : t ⊆ ZFSet.prod stemSet C) : Upward (pull C t i) := by
  intro z q k l hkl hq
  obtain ⟨-, σ, h1, h2⟩ := (mem_pull ht).mp hq
  exact (mem_pull ht).mpr ⟨stem_mem z l, σ, columns_upward hkl h1, h2⟩

theorem pull_mem (hK : Model N θ K) (hW : Ample O K) (hC : C ∈ K) (ht : t ∈ K) :
    pull C t i ∈ K := by
  have hωK := hK.countable_subset (hK.omega_mem hC) isCountableIn_omega
  exact hK.sep (TreePoset.model_prod_mem hK hW.stems hC) (R := fun ρ ↦ ∃ u ∈ ρ 1, ∃ x ∈ ρ 2,
      ρ 0 = ZFSet.pair u x ∧ ∃ σ ∈ ρ 1, ZFSet.pair (ZFSet.pair u (ρ 3)) σ ∈ ρ 4 ∧
        ZFSet.pair σ x ∈ ρ 5) (by bounded)
    [stemSet, C, zfNat i, columns, t]
    (by simp [hW.stems, hC, hωK (zfNat_mem_omega _), hW.columns, ht]) fun _ _ ↦ Iff.rfl

/-! ### Intersections of sections -/

/-- The intersection of finitely many sections of labelled sets of numbers is, above a given number,
the section of a labelled set in the submodel. -/
theorem exists_base (hK : Model N θ K) (hW : Ample O K) (α a : ℕ → ZFSet.{u}) (k : ℕ)
    (hα : ∀ i < n, α i ∈ K ∧ α i ⊆ ZFSet.prod stemSet ZFSet.omega)
    (ha : ∀ i < n, labelOf (a i) = column i (labelOf z)) :
    ∃ A ∈ K, A ⊆ ZFSet.prod stemSet ZFSet.omega ∧ Upward A ∧ ∀ j, zfNat j ∈ zsect A z ↔
      k ≤ j ∧ ∀ i < n, zfNat j ∈ zsect (α i) (a i) := by
  have hω := hK.omega_mem hW.stems
  have hωK := hK.countable_subset hω isCountableIn_omega
  have hP := TreePoset.model_prod_mem hK hW.stems hω
  induction n with
  | zero =>
    have h1 {u x : ZFSet.{u}} : ZFSet.pair u x ∈ ZFSet.sep (fun p ↦ ∃ u ∈ stemSet,
        ∃ x ∈ ZFSet.omega.{u}, p = ZFSet.pair u x ∧ x ∉ zfNat k) (ZFSet.prod stemSet ZFSet.omega) ↔
        u ∈ stemSet ∧ x ∈ ZFSet.omega ∧ x ∉ zfNat k := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, u', hu, x', hx, h1, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨hu, hx, h2⟩
      · rintro ⟨hu, hx, h2⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hx⟩, u, hu, x, hx, rfl, h2⟩
    refine ⟨_, hK.sep hP (R := fun ρ ↦ ∃ u ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair u x ∧ x ∉ ρ 3)
      (by bounded) [stemSet, ZFSet.omega, zfNat k]
      (by simp [hW.stems, hω, hωK (zfNat_mem_omega _)]) fun _ _ ↦ Iff.rfl, ZFSet.sep_subset,
      fun z q _ l _ hq ↦ h1.mpr ⟨stem_mem z l, (h1.mp hq).2⟩, fun j ↦ ?_⟩
    refine Iff.trans ⟨fun ⟨l, hl⟩ ↦ (h1.mp hl).2.2, fun h ↦
      ⟨0, h1.mpr ⟨stem_mem z 0, zfNat_mem_omega j, h⟩⟩⟩ ?_
    rw [zfNat_mem_iff, not_lt]
    exact (and_iff_left fun i hi ↦ by omega).symm
  | succ n ih =>
    obtain ⟨A, hA, hAs, hAu, hAm⟩ := ih (fun i hi ↦ hα i (by omega)) fun i hi ↦ ha i (by omega)
    obtain ⟨h1, h2⟩ := hα n (by omega)
    have h3 := pull_mem (i := n) hK hW hω h1
    refine ⟨ZFSet.sep (· ∈ pull ZFSet.omega (α n) n) A, hK.sep hA (R := fun ρ ↦ ρ 0 ∈ ρ 1)
      (by bounded) [pull ZFSet.omega (α n) n] (by simp [h3]) fun _ _ ↦ Iff.rfl,
      fun x hx ↦ hAs (ZFSet.mem_sep.mp hx).1, fun z q k l hkl hq ↦ ?_, fun j ↦ ?_⟩
    · obtain ⟨h4, h5⟩ := ZFSet.mem_sep.mp hq
      exact ZFSet.mem_sep.mpr ⟨hAu z q k l hkl h4, upward_pull h2 z q k l hkl h5⟩
    · have h4 : zfNat j ∈ zsect (ZFSet.sep (· ∈ pull ZFSet.omega (α n) n) A) z ↔
          zfNat j ∈ zsect A z ∧ zfNat j ∈ zsect (pull ZFSet.omega (α n) n) z := by
        constructor
        · rintro ⟨l, hl⟩
          obtain ⟨h4, h5⟩ := ZFSet.mem_sep.mp hl
          exact ⟨⟨l, h4⟩, l, h5⟩
        · rintro ⟨⟨l, hl⟩, l', hl'⟩
          exact ⟨max l l', ZFSet.mem_sep.mpr ⟨hAu z _ _ _ (le_max_left _ _) hl,
            upward_pull h2 z _ _ _ (le_max_right _ _) hl'⟩⟩
      rw [h4, hAm, mem_zsect_pull h2 (ha n (by omega)), and_assoc]
      refine and_congr_right fun _ ↦ ⟨fun ⟨h5, h6⟩ i hi ↦ ?_, fun h5 ↦
        ⟨fun i hi ↦ h5 i (by omega), h5 n (by omega)⟩⟩
      obtain hi | rfl := Nat.lt_succ_iff_lt_or_eq.mp hi
      exacts [h5 i hi, h6]

/-! ### Tasks -/

/-- The union of two members of a submodel. -/
theorem model_union_mem (hK : Model N θ K) (hA : A ∈ K) (hC : C ∈ K) : A ∪ C ∈ K := by
  have h1 : ({A, C} : ZFSet.{u}) ∈ K := hK.finite_mem hA
      (((finite_singleton C).insert A).subset fun x hx ↦ ZFSet.mem_pair.mp hx) fun x hx ↦ by
    rcases ZFSet.mem_pair.mp hx with rfl | rfl
    exacts [hA, hC]
  have h2 := hK.sUnion_mem h1
  rwa [ZFSet.sUnion_pair] at h2

/-- The labelled sets of pairs of a finite set of numbers and a finite set of patterns which belong
to the submodel `K` and whose patterns can be extended. -/
structure IsFamily (O K t : ZFSet.{u}) : Prop where
  /-- The family belongs to the submodel. -/
  mem : t ∈ K
  /-- It is a labelled set of pairs. -/
  subset : t ⊆ ZFSet.prod stemSet (ZFSet.prod (fins ZFSet.omega) (fins (patterns O)))
  /-- The patterns can be extended. -/
  grow : ∀ σ s Y, ZFSet.pair σ (ZFSet.pair s Y) ∈ t → ∀ H ∈ fins O, ∃ Y',
    ZFSet.pair σ (ZFSet.pair s Y') ∈ t ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y

/-- The labelled set of tasks for finitely many labelled sets of pairs, where only finite subsets
of the section of `A` are used. -/
theorem exists_tasks (hK : Model N θ K) (hW : Ample O K) (hA : A ∈ K) (hAu : Upward A)
    (t a : ℕ → ZFSet.{u}) (b : ℕ) (ht : ∀ i < n, IsFamily O K (t i))
    (ha : ∀ i < n, labelOf (a i) = column (b + i) (labelOf z)) :
    ∃ R ∈ K, (∀ w q, ZFSet.pair w q ∈ R → q ∈ tasks O) ∧ Upward R ∧
      (∀ w i s Y, ZFSet.pair w (ZFSet.pair i (ZFSet.pair s Y)) ∈ R → ∀ H ∈ fins O, ∃ Y',
        ZFSet.pair w (ZFSet.pair i (ZFSet.pair s Y')) ∈ R ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) ∧
      ∀ i s Y, ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∈ zsect R z ↔
        i < n ∧ ZFSet.pair s Y ∈ zsect (t i) (a i) ∧ ∀ x ∈ s, x ∈ zsect A z := by
  have hω := hK.omega_mem hW.stems
  have hωK := hK.countable_subset hω isCountableIn_omega
  have hC := TreePoset.model_prod_mem hK hW.numbers hW.sets
  have hTK : tasks O ∈ K := TreePoset.model_prod_mem hK hω hC
  have hP := TreePoset.model_prod_mem hK hW.stems hTK
  set C := ZFSet.prod (fins ZFSet.omega.{u}) (fins (patterns O)) with hCdef
  induction n with
  | zero =>
    refine ⟨∅, hωK ZFSet.omega_zero, fun w q h ↦ (ZFSet.notMem_empty _ h).elim,
      fun z q _ l _ h ↦ (ZFSet.notMem_empty _ h).elim, fun w i s Y h ↦
        (ZFSet.notMem_empty _ h).elim, fun i s Y ↦ iff_of_false ?_ fun h ↦ by omega⟩
    rintro ⟨k, hk⟩
    exact ZFSet.notMem_empty _ hk
  | succ n ih =>
    obtain ⟨R, hR, hRT, hRu, hRg, hRm⟩ := ih (fun i hi ↦ ht i (by omega)) fun i hi ↦
      ha i (by omega)
    have ht := ht n (by omega)
    have ha := ha n (by omega)
    have h3 := pull_mem (i := b + n) hK hW hC ht.mem
    set T := pull C (t n) (b + n) with hT
    have hTC {w p : ZFSet.{u}} (h : ZFSet.pair w p ∈ T) : p ∈ C :=
      (ZFSet.pair_mem_prod.mp ((ZFSet.mem_sep.mp h).1)).2
    let R' := ZFSet.sep (fun r ↦ ∃ w ∈ stemSet, ∃ s ∈ fins ZFSet.omega, ∃ Y ∈ fins (patterns O),
      r = ZFSet.pair w (ZFSet.pair (zfNat n) (ZFSet.pair s Y)) ∧
        ZFSet.pair w (ZFSet.pair s Y) ∈ T ∧ ∀ x ∈ s, ZFSet.pair w x ∈ A)
      (ZFSet.prod stemSet (tasks O))
    have hR' : R' ∈ K := hK.sep hP (R := fun ρ ↦ ∃ w ∈ ρ 1, ∃ s ∈ ρ 2, ∃ Y ∈ ρ 3,
        ρ 0 = ZFSet.pair w (ZFSet.pair (ρ 4) (ZFSet.pair s Y)) ∧
          ZFSet.pair w (ZFSet.pair s Y) ∈ ρ 5 ∧ ∀ x ∈ s, ZFSet.pair w x ∈ ρ 6) (by bounded)
      [stemSet, fins ZFSet.omega, fins (patterns O), zfNat n, T, A]
      (by simp [hW.stems, hW.numbers, hW.sets, hωK (zfNat_mem_omega _), h3, hA]) fun _ _ ↦ Iff.rfl
    have hRm' {w i s Y : ZFSet.{u}} : ZFSet.pair w (ZFSet.pair i (ZFSet.pair s Y)) ∈ R' ↔
        i = zfNat n ∧ ZFSet.pair w (ZFSet.pair s Y) ∈ T ∧ ∀ x ∈ s, ZFSet.pair w x ∈ A := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, w', -, s', -, Y', -, h1, h2⟩
        obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, h5⟩ := ZFSet.pair_inj.mp h4
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
        exact ⟨rfl, h2⟩
      · rintro ⟨rfl, h2⟩
        have h4 := ((mem_pull ht.subset).mp h2.1).1
        obtain ⟨h5, h6⟩ := ZFSet.pair_mem_prod.mp (hTC h2.1)
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨h4, mem_tasks.mpr ⟨zfNat_mem_omega n, h5, h6⟩⟩, w, h4, s,
          h5, Y, h6, rfl, h2⟩
    have hRT' {w q : ZFSet.{u}} (h : ZFSet.pair w q ∈ R') : q ∈ tasks O :=
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1).2
    have hRu' : Upward R' := by
      intro z q k l hkl hq
      obtain ⟨i, -, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hRT' hq)
      obtain ⟨s, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨h4, h5, h6⟩ := hRm'.mp hq
      exact hRm'.mpr ⟨h4, upward_pull ht.subset z _ k l hkl h5, fun x hx ↦
        hAu z x k l hkl (h6 x hx)⟩
    refine ⟨R ∪ R', model_union_mem hK hR hR', fun w q h ↦ (ZFSet.mem_union.mp h).elim (hRT w q)
      hRT', fun z q k l hkl h ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp (hRu z q k l hkl)
        (hRu' z q k l hkl)), fun w i s Y h H hH ↦ ?_, fun i s Y ↦ ?_⟩
    · rcases ZFSet.mem_union.mp h with h | h
      · obtain ⟨Y', h4, h5⟩ := hRg w i s Y h H hH
        exact ⟨Y', ZFSet.mem_union.mpr (.inl h4), h5⟩
      · obtain ⟨h4, h5, h6⟩ := hRm'.mp h
        obtain ⟨h7, σ, h8, h9⟩ := (mem_pull ht.subset).mp h5
        obtain ⟨Y', h10, h11⟩ := ht.grow σ s Y h9 H hH
        exact ⟨Y', ZFSet.mem_union.mpr (.inr (hRm'.mpr ⟨h4, (mem_pull ht.subset).mpr
          ⟨h7, σ, h8, h10⟩, h6⟩)), h11⟩
    · have h4 {q : ZFSet.{u}} : q ∈ zsect (R ∪ R') z ↔ q ∈ zsect R z ∨ q ∈ zsect R' z := by
        simp only [zsect, mem_ofPred_eq, ZFSet.mem_union, exists_or]
      have h5 : ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∈ zsect R' z ↔
          i = n ∧ ZFSet.pair s Y ∈ zsect T z ∧ ∀ x ∈ s, x ∈ zsect A z := by
        constructor
        · rintro ⟨k, hk⟩
          obtain ⟨h5, h6, h7⟩ := hRm'.mp hk
          exact ⟨zfNat_injective h5, ⟨k, h6⟩, fun x hx ↦ ⟨k, h7 x hx⟩⟩
        · rintro ⟨rfl, ⟨k, hk⟩, h6⟩
          have h7 := (mem_fins.mp (ZFSet.pair_mem_prod.mp (hTC hk)).1).2
          obtain ⟨l, hl⟩ := hAu.exists_stem h7 h6
          exact ⟨max k l, hRm'.mpr ⟨rfl, upward_pull ht.subset z _ _ _ (le_max_left _ _) hk,
            hl _ (le_max_right _ _)⟩⟩
      rw [h4, hRm, h5, hT, mem_zsect_pull ht.subset ha]
      constructor
      · rintro (⟨h6, h7⟩ | ⟨rfl, h7⟩)
        exacts [⟨by omega, h7⟩, ⟨by omega, h7⟩]
      · rintro ⟨h6, h7⟩
        obtain h6 | rfl := Nat.lt_succ_iff_lt_or_eq.mp h6
        exacts [.inl ⟨h6, h7⟩, .inr ⟨rfl, h7⟩]

/-- **Families of labelled sets in good submodels.** The labelled sets `α i` of numbers are taken at
the labels `a i`, and the labelled sets `t i` of pairs at the labels `b i`. If for each finite set
`H` of ordinals below the height and each colouring there are pairs in all sections whose patterns
miss `H` and whose numbers have the same colour, are not below `k`, and belong to all sections of
sets of numbers, then the submodel contains finitely many such pairs which are enough for all
colourings and whose patterns show a hit. -/
theorem GoodAt.exists_catch_family (hK : Model N θ K) (hW : Ample O K)
    (hgood : GoodAt K Z O e h (Model.height N K)) (hZ : Proposal.Combines (labelOf '' Z))
    {n₁ : ℕ} {α a t b : ℕ → ZFSet.{u}} {k : ℕ}
    (hα : ∀ i < n₁, α i ∈ K ∧ α i ⊆ ZFSet.prod stemSet ZFSet.omega) (ha : ∀ i < n₁, a i ∈ Z)
    (ht : ∀ i < n, IsFamily O K (t i)) (hb : ∀ i < n, b i ∈ Z)
    (hc : ∀ H ∈ fins (Model.height N K), ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ s Y,
      ZFSet.pair s Y ∈ zsect (t i) (b i) ∧ (∀ y ∈ Y, Misses O H y) ∧
        ∀ j, zfNat j ∈ s → (k ≤ j ∧ ∀ i < n₁, zfNat j ∈ zsect (α i) (a i)) ∧ c j = e) :
    ∃ W ∈ K, W ⊆ K ∧ {q | q ∈ W}.Finite ∧
      (∀ q ∈ W, ∃ i < n, ∃ s Y, q = ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∧
        ZFSet.pair s Y ∈ zsect (t i) (b i) ∧
        (∀ y ∈ Y, Shows O e h (Model.height N K) y) ∧
          ∀ j, zfNat j ∈ s → k ≤ j ∧ ∀ i < n₁, zfNat j ∈ zsect (α i) (a i)) ∧
      ∀ c : ℕ → Fin m, ∃ e, ∀ i < n, ∃ s Y, ZFSet.pair (zfNat i) (ZFSet.pair s Y) ∈ W ∧
        ∀ j, zfNat j ∈ s → c j = e := by
  obtain ⟨_, ⟨z, hz, rfl⟩, hzc⟩ := hZ (n₁ + n)
    (fun i ↦ if i < n₁ then labelOf (a i) else labelOf (b (i - n₁))) fun i hi ↦ by
      by_cases h1 : i < n₁
      · simpa only [ite_eq_left h1] using mem_image_of_mem _ (ha i h1)
      · simpa only [ite_eq_right h1] using mem_image_of_mem _ (hb (i - n₁) (by omega))
  obtain ⟨A, hA, hAs, hAu, hAm⟩ := exists_base (n := n₁) (z := z) hK hW α a k hα fun i hi ↦ by
    rw [hzc i (by omega), ite_eq_left hi]
  obtain ⟨R, hR, hRT, hRu, hRg, hRm⟩ := exists_tasks (n := n) (z := z) hK hW hA hAu t b n₁ ht
    fun i hi ↦ by rw [hzc _ (by omega), ite_eq_right (by omega), Nat.add_sub_cancel_left]
  have hs {i : ℕ} (hi : i < n) {s Y x : ZFSet.{u}} (h1 : ZFSet.pair s Y ∈ zsect (t i) (b i))
      (hx : x ∈ s) : ∃ j, x = zfNat j := by
    obtain ⟨k, hk⟩ := h1
    have h2 := (ZFSet.pair_mem_prod.mp ((ht i hi).subset hk)).2
    obtain ⟨j, hj⟩ := mem_omega_iff.mp ((mem_fins.mp (ZFSet.pair_mem_prod.mp h2).1).1 hx)
    exact ⟨j, hj⟩
  obtain ⟨W, hWK, hWs, hWf, hWR, hhit, hcatch⟩ := hgood.exists_catch hK hW hz hR hRT hRu hRg
    (n := n) (m := m) fun H hH c ↦ by
      obtain ⟨e, he⟩ := hc H hH c
      refine ⟨e, fun i hi ↦ ?_⟩
      obtain ⟨s, Y, h1, h2, h3⟩ := he i hi
      refine ⟨s, Y, (hRm i s Y).mpr ⟨hi, h1, fun x hx ↦ ?_⟩, h2, fun j hj ↦ (h3 j hj).2⟩
      obtain ⟨j, rfl⟩ := hs hi h1 hx
      exact (hAm j).mpr (h3 j hx).1
  refine ⟨W, hWK, hWs, hWf, fun q hq ↦ ?_, hcatch⟩
  obtain ⟨l, hl⟩ := hWR q hq
  obtain ⟨i, hi, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hRT _ _ hl)
  obtain ⟨s, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨h1, h2, h3⟩ := (hRm i s Y).mp ⟨l, hl⟩
  exact ⟨i, h1, s, Y, rfl, h2, hhit _ s Y hq, fun j hj ↦ (hAm j).mp (h3 _ hj)⟩

end TopologyByExample.GoodnessModels
