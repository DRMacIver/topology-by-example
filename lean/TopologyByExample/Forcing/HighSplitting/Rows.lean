/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.SetTheory.Cardinal.NatCard
public import TopologyByExample.Cardinals.LargePowerSingularFamily
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.HighSplitting.Family

/-!
# High splitting families in the universe

In the model of all sets the internal family of branches is the same as a family of functions on
Mathlib's ordinal types with the corresponding properties. The rows of a relation are the branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Singular

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace Bridge

/-- The ordinal indexing the branches. -/
abbrev A := alephOmegaIn (Set.univ : Set ZFSet.{0})

/-- The ordinal indexing the levels. -/
abbrev H := aleph1In (Set.univ : Set ZFSet.{0})

/-- Identify the levels with the members of ω₁, in order. -/
def level : I ≃o H :=
  toZFSetOrderIsoOfEq (o := (aleph 1).ord) (by rw [H, ord_aleph, aleph1In_univ])

theorem level_mem {i j : I} : (level i).val ∈ (level j).val ↔ i < j := by
  rw [level, coe_toZFSetOrderIsoOfEq, coe_toZFSetOrderIsoOfEq, toZFSetOrderIso_mem_iff]

theorem exists_level {x : ZFSet.{0}} (hx : x ∈ H) : ∃ i : I, (level i).val = x := by
  obtain ⟨i, hi⟩ := level.surjective ⟨x, hx⟩
  exact ⟨i, congrArg Subtype.val hi⟩

theorem level_injective : Injective fun i ↦ (level i).val :=
  Subtype.val_injective.comp level.injective

theorem level_above (i : I) : ∃ j : I, i < j := by
  by_contra! h
  have hs : (Set.Iic i : Set I) = Set.univ := Set.eq_univ_of_forall h
  have hl := Cardinal.mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)
  rw [hs, mk_univ] at hl
  exact lt_irrefl _ hl

theorem mk_le_card {X : Type} {Y : ZFSet.{0}} {g : X → Y} (h : Injective g) :
    #X ≤ Y.card := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_le_mk {X : Type} {Y : ZFSet.{0}} {g : Y → X} (h : Injective g) :
    Y.card ≤ #X := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_range_le {X : Type} (g : X → ZFSet.{0}) : (ZFSet.range g).card ≤ #X := by
  simpa only [lift_id] using ZFSet.lift_card_range_le (f := g)

theorem mk_le_card_range {X : Type} {g : X → ZFSet.{0}} (hg : Injective g) :
    #X ≤ (ZFSet.range g).card :=
  mk_le_card (g := fun x ↦ ⟨g x, ZFSet.mem_range.mpr ⟨x, rfl⟩⟩)
    fun _ _ h ↦ hg (congrArg Subtype.val h)

theorem enum {X : Type} (hX : #X = aleph Ordinal.omega0) : Nonempty (X ≃ A) := by
  apply lift_mk_eq'.mp
  rw [ZFSet.cardinalMk_coe_sort, card_alephOmegaIn_univ, hX, lift_lift]

/-- A relation stores the bits of a set of branches in its rows. -/
structure Rows (B : Set Branch) (R : ZFSet.{0}) where
  /-- Identify each branch with its index. -/
  index : B ≃ A
  /-- The meaning of each pair in the relation. -/
  bit : ∀ b : B, ∀ i : I, ZFSet.pair (index b).val (level i).val ∈ R ↔ b.val i = true

section

variable {B : Set Branch} {R : ZFSet.{0}}

theorem Rows.same_bit (r : Rows B R) (a b : B) (i : I) :
    (ZFSet.pair (r.index a).val (level i).val ∈ R ↔
      ZFSet.pair (r.index b).val (level i).val ∈ R) ↔ a.val i = b.val i := by
  rw [r.bit, r.bit, ← Bool.eq_iff_iff]

theorem Rows.separated (r : Rows B R) : Separated A H R := by
  intro a ha b hb he
  obtain ⟨x, hx⟩ := r.index.surjective ⟨a, ha⟩
  obtain ⟨y, hy⟩ := r.index.surjective ⟨b, hb⟩
  have h : x = y := by
    refine Subtype.ext (funext fun i ↦ (r.same_bit x y i).mp ?_)
    rw [hx, hy]
    exact he _ (level i).property
  exact congrArg Subtype.val (hx.symm.trans ((congrArg r.index h).trans hy))

theorem of_separated (h : Separated A H R) :
    ∃ B : Set Branch, #B = aleph Ordinal.omega0 ∧ Nonempty (Rows B R) := by
  classical
  let X := (aleph.{0} Ordinal.omega0).ord.ToType
  obtain ⟨e⟩ := enum (mk_ord_toType (aleph.{0} Ordinal.omega0))
  let bits (x : X) (i : I) := decide (ZFSet.pair (e x).val (level i).val ∈ R)
  have hi : Injective bits := by
    intro x y he
    apply e.injective
    refine Subtype.ext (h _ (e x).property _ (e y).property ?_)
    intro z hz
    obtain ⟨i, rfl⟩ := exists_level hz
    simpa [bits] using (Bool.eq_iff_iff.mp (congrFun he i))
  let d := Equiv.ofInjective bits hi
  refine ⟨Set.range bits, (mk_range_eq _ hi).trans (mk_ord_toType _),
    ⟨⟨d.symm.trans e, fun b i ↦ ?_⟩⟩⟩
  obtain ⟨x, rfl⟩ := d.surjective b
  rw [Equiv.trans_apply, Equiv.symm_apply_apply]
  exact (decide_eq_true_iff).symm

theorem to_rows (hB : #B = aleph Ordinal.omega0) : ∃ R, Nonempty (Rows B R) := by
  obtain ⟨e⟩ := enum hB
  let D := {p : B × I // p.1.val p.2 = true}
  let g (p : D) := ZFSet.pair (e p.val.1).val (level p.val.2).val
  refine ⟨ZFSet.range g, ⟨⟨e, fun b i ↦ ⟨fun h ↦ ?_,
    fun h ↦ ZFSet.mem_range.mpr ⟨⟨(b, i), h⟩, rfl⟩⟩⟩⟩⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp h
  obtain ⟨hb, hi⟩ := ZFSet.pair_inj.mp hp
  rw [← e.injective (Subtype.ext hb), ← level_injective hi]
  exact p.property

assert_standard_axioms of_separated
assert_standard_axioms to_rows

end

section

variable {B : Set Branch} {R C : ZFSet.{0}}

/-- The actual prefixes through a fixed level. -/
abbrev Prefix (B : Set Branch) (i : I) :=
  Set.range (fun b : B ↦ fun j : Set.Iic i ↦ b.val j.val)

theorem Rows.prefixes (r : Rows B R) (h : SmallLevels Set.univ A H R) (i : I) :
    #(Prefix B i) ≤ aleph 1 := by
  obtain ⟨t, ht⟩ := level_above i
  obtain ⟨P, _, hp, hs⟩ := h _ (level t).property
  have hcard : P.card ≤ aleph 1 :=
    (hasInjectionIn_univ_iff.mp hp).trans_eq card_aleph1In_univ
  have code (p : Prefix B i) : ∃ s : P, ∀ j : Set.Iic i,
      (level j.val).val ∈ s.val ↔ p.val j = true := by
    obtain ⟨b, hb⟩ := p.property
    obtain ⟨s, hsP, he⟩ := hs _ (r.index b).property
    refine ⟨⟨s, hsP⟩, fun j ↦ ?_⟩
    have hj : j.val < t := j.property.trans_lt ht
    rw [← hb]
    exact (he _ (level_mem.mpr hj)).trans (r.bit b j.val)
  choose g hg using code
  have hi : Injective g := by
    intro p q he
    refine Subtype.ext (funext fun j ↦ Bool.eq_iff_iff.mpr ?_)
    rw [← hg p j, ← hg q j, he]
  exact (mk_le_card hi).trans hcard

theorem Rows.smallLevels (r : Rows B R) (h : ∀ i, #(Prefix B i) ≤ aleph 1) :
    SmallLevels Set.univ A H R := by
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  let g (p : Prefix B i) := ZFSet.range
    (fun j : {j : Set.Iic i // p.val j = true} ↦ (level j.val.val).val)
  refine ⟨ZFSet.range g, Set.mem_univ _, hasInjectionIn_univ_iff.mpr
    (((card_range_le g).trans (h i)).trans_eq card_aleph1In_univ.symm), fun a ha ↦ ?_⟩
  obtain ⟨b, hb⟩ := r.index.surjective ⟨a, ha⟩
  let p : Prefix B i := ⟨_, Set.mem_range_self b⟩
  refine ⟨g p, ZFSet.mem_range.mpr ⟨p, rfl⟩, fun j hj ↦ ?_⟩
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  have he : (r.index b).val = a := congrArg Subtype.val hb
  dsimp only [g]
  rw [← he, r.bit, ZFSet.mem_range]
  constructor
  · rintro ⟨l, hl⟩
    rw [← level_injective hl]
    exact l.property
  · exact fun hk ↦ ⟨⟨⟨k, (level_mem.mp hj).le⟩, hk⟩, rfl⟩

theorem of_boundedColors (h : BoundedColors H C) :
    ∃ c : I → ℕ, ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i := by
  have hb (i : I) : ∃ m : ℕ, ∀ n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ m := by
    obtain ⟨m, hm, hs⟩ := h _ (level i).property
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, fun n hn ↦ (zfNat_mem_iff.mp (hs _ (zfNat_mem_omega n) hn)).le⟩
  exact Classical.skolem.mp hb

theorem to_boundedColors (c : I → ℕ) :
    ∃ C : ZFSet.{0}, BoundedColors H C ∧
      ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C := by
  let D := {p : I × ℕ // p.2 ≤ c p.1}
  let g (p : D) := ZFSet.pair (level p.val.1).val (zfNat p.val.2)
  refine ⟨ZFSet.range g, ?_, fun i n h ↦ ZFSet.mem_range.mpr ⟨⟨(i, n), h⟩, rfl⟩⟩
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  refine ⟨zfNat (c i + 1), zfNat_mem_omega _, fun n _ hn ↦ ?_⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp hn
  obtain ⟨hi, he⟩ := ZFSet.pair_inj.mp hp
  rw [← he, ← level_injective hi]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le p.property)

theorem Rows.of_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    {n : ℕ} {x y : B} (h : High H R C (zfNat n) (r.index x).val (r.index y).val) :
    SingularTests.High c n x.val y.val := by
  intro i he hd
  refine hc i n (h _ (level i).property (fun j hj ↦ ?_) (fun h ↦ hd ((r.same_bit x y i).mp h)))
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  exact (r.same_bit x y k).mpr (he k (level_mem.mp hj))

theorem Rows.to_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    {n : ℕ} {x y : B} (h : SingularTests.High c n x.val y.val) :
    High H R C (zfNat n) (r.index x).val (r.index y).val := by
  intro t ht he hd
  obtain ⟨i, rfl⟩ := exists_level ht
  exact hc i n (h i (fun j hj ↦ (r.same_bit x y j).mp (he _ (level_mem.mpr hj)))
    (fun h ↦ hd ((r.same_bit x y i).mpr h)))

assert_standard_axioms Rows.prefixes
assert_standard_axioms Rows.smallLevels

end

/-- Identify a finite type of positions with the members of its finite ordinal. -/
def positions (n : ℕ) : Fin n ≃ zfNat.{0} n :=
  Equiv.ofBijective (fun i ↦ ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt⟩) (by
    refine ⟨fun _ _ h ↦ Fin.ext (zfNat_injective (congrArg Subtype.val h)), ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩)

variable {B : Set Branch} {R C : ZFSet.{0}} {c : I → ℕ}

theorem Rows.of_rich (r : Rows B R)
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    (h : Rich Set.univ A H R C) {J : Type} [Finite J] (E : Set (J → B))
    (he : aleph 1 < #E) (N : ℕ) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c N (x j).val (y j).val := by
  let k := Nat.card J
  let e := (Finite.equivFin J).trans (positions k)
  let g (x : E) := funGraph (zfNat k) (fun i ↦ (r.index (x.val (e.symm i))).val)
  have hval (x : E) (j : J) : apply (g x) (e j).val = (r.index (x.val j)).val := by
    dsimp only [g]
    rw [apply_funGraph _ (e j).property, Subtype.coe_eta, Equiv.symm_apply_apply]
  have hinj : Injective g := by
    intro x y heq
    refine Subtype.ext (funext fun j ↦ r.index.injective (Subtype.ext ?_))
    rw [← hval x j, ← hval y j, heq]
  by_contra hb
  have hs : HasInjectionIn Set.univ (ZFSet.range g) H := by
    apply h _ (zfNat_mem_omega k) _ (zfNat_mem_omega N) _ (Set.mem_univ _)
    · intro x hx
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
      exact isFunc_funGraph fun i ↦ (r.index (a.val (e.symm i))).property
    intro x hx y hy hm
    obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
    obtain ⟨b, rfl⟩ := ZFSet.mem_range.mp hy
    by_contra hn
    refine hb ⟨a.val, a.property, b.val, b.property,
      fun h ↦ hn (congrArg g (Subtype.ext h)), fun j ↦ r.of_high hc ?_⟩
    rw [← hval a j, ← hval b j]
    exact hm _ (e j).property
  exact he.not_ge ((mk_le_card_range hinj).trans
    ((hasInjectionIn_univ_iff.mp hs).trans_eq card_aleph1In_univ))

theorem Rows.to_rich (r : Rows B R)
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    (h : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
      ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c n (x j).val (y j).val) :
    Rich Set.univ A H R C := by
  intro n hn N hN S _ hS hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
  let e := positions k
  let g (x : S) (j : Fin k) := r.index.symm
    ⟨_, apply_mem_codomain (hS _ x.property) (e j).property⟩
  have hval (x : S) (j : Fin k) : (r.index (g x j)).val = apply x.val (e j).val := by
    dsimp only [g]
    rw [Equiv.apply_symm_apply]
  have heq (x y : S)
      (hp : ∀ j, SingularTests.High c m (g x j).val (g y j).val) : x = y := by
    refine Subtype.ext (hm _ x.property _ y.property (fun i hi ↦ ?_))
    obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
    have hji : (e j).val = i := congrArg Subtype.val hj
    rw [← hji, ← hval, ← hval]
    exact r.to_high hc (hp j)
  have hinj : Injective g := by
    intro x y he
    apply heq
    rw [he]
    exact fun _ _ _ h ↦ (h rfl).elim
  have hb : #(Set.range g) ≤ aleph 1 := by
    by_contra! hlt
    obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, hp⟩ := h _ hlt m
    exact hne (congrArg g (heq x y hp))
  have hi : S.card ≤ #(Set.range g) :=
    card_le_mk (g := fun x : S ↦ ⟨g x, Set.mem_range_self x⟩)
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact hasInjectionIn_univ_iff.mpr ((hi.trans hb).trans_eq card_aleph1In_univ.symm)

end Bridge

open Bridge

/-- The internal predicate in the universe expresses exactly the external
existence of a family of ℵ_ω branches. -/
theorem existsFamilyIn_univ_iff :
    ExistsFamilyIn (Set.univ : Set ZFSet.{0}) ↔
      Nonempty (SingularTests.Family (aleph.{0} Ordinal.omega0)) := by
  constructor
  · rintro ⟨R, _, C, _, hc, hs, hp, hr⟩
    obtain ⟨B, hb, ⟨r⟩⟩ := of_separated hs
    obtain ⟨c, h⟩ := of_boundedColors hc
    exact ⟨⟨c, B, hb, r.prefixes hp, r.of_rich h hr⟩⟩
  · rintro ⟨f⟩
    obtain ⟨R, ⟨r⟩⟩ := to_rows f.mk_B
    obtain ⟨C, hc, h⟩ := to_boundedColors f.color
    exact ⟨R, Set.mem_univ _, C, Set.mem_univ _, hc, r.separated,
      r.smallLevels f.prefixes, r.to_rich h f.rich⟩

assert_standard_axioms existsFamilyIn_univ_iff

end TopologyByExample.Forcing.Singular
