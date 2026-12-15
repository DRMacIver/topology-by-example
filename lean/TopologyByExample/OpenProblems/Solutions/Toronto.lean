/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import Mathlib.SetTheory.Ordinal.Principal

/-!
# An ω-Toronto space

We formalize Gruenhage and Moore, *Countable Toronto spaces*, Fund. Math. 163
(2000), 143–162, §§2–3, especially Theorems 2.10 and 3.1
and Corollary 3.2. We use a direct decomposition of subspaces into sums,
with the singleton at level zero.

The space is the disjoint sum of spaces of increasing finite rank. At each
successor level we take copies of the preceding level indexed by ω^ω and
add an apex. A neighborhood of the apex must contain whole branches except
on a set of indices of smaller order type. This condition survives repeating
and reordering indices as in `reindex`.

Each finite level absorbs countably many lower pieces. To see what happens
in an arbitrary subspace, decompose its traces on the branches first.
At the apex choose the greatest height for which the corresponding pieces
meet a set of branches of full order type. Reindex those pieces and use
absorption to group the lower ones with them. This recovers a whole level.
The remaining pieces split off as a disjoint sum. Thus every subspace of
rank ω is a sum of pieces of unbounded finite heights, and any two such
sums absorb each other.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Topology TopologicalSpace
open Ordinal hiding univ
open scoped Ordinal Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Toronto

/-! ## The index ideal -/

private noncomputable abbrev θ := (ω ^ ω : Ordinal.{0})
private abbrev J := θ.ToType
private def Small (s : Set J) := typeLT s < θ

private theorem ltθ : ω < θ := by
  simpa using (opow_lt_opow_iff_right one_lt_omega0).mpr one_lt_omega0

private theorem mul_ltθ {a b : Ordinal.{0}} (ha : a < θ) (hb : b < θ) :
    a * b < θ := by
  have hm := isPrincipal_mul_omega0_opow_opow (1 : Ordinal.{0})
  rw [opow_one] at hm
  exact hm ha hb

private instance : Countable J := by
  rw [← Cardinal.mk_le_aleph0_iff, Cardinal.mk_toType]
  exact (card_opow_le _ _).trans (by simp)

private theorem ord_le {X Y : Type} [LinearOrder X] [LinearOrder Y]
    [WellFoundedLT X] [WellFoundedLT Y] (e : X → Y) (he : StrictMono e) :
    typeLT X ≤ typeLT Y :=
  (show ((· < ·) : X → X → Prop) ↪r ((· < ·) : Y → Y → Prop) from
    ⟨⟨e, he.injective⟩, he.lt_iff_lt⟩).ordinal_type_le

private theorem Small.subset {s t : Set J} (ht : Small t) (hst : s ⊆ t) : Small s :=
  (ord_le (Set.inclusion hst) fun _ _ h => h).trans_lt ht

private theorem large : ¬ Small univ := by
  intro h
  exact lt_irrefl θ <| (type_toType θ).symm.le.trans_lt <|
    (ord_le (fun x : J => (⟨x, mem_univ x⟩ : (univ : Set J))) fun _ _ h => h).trans_lt h

private theorem small_singleton (j : J) : Small {j} := by
  apply lt_of_le_of_lt _ ltθ
  rw [← type_nat_lt]
  exact ord_le (fun _ => 0) fun x y h => (h.ne (Subsingleton.elim x y)).elim

private theorem small_empty : Small ∅ := by
  obtain ⟨f⟩ := type_le_iff.mp (type_nat_lt.trans_le (ltθ.le.trans (type_toType θ).symm.le))
  exact (small_singleton (f 0)).subset (empty_subset _)

/-- Round a point up to the next point of s, using top past the end. -/
private theorem round_up (s : Set J) :
    ∃ p : J → WithTop s, Monotone p ∧ ∀ x y, x < y → x ∈ s → p x < p y := by
  have pick (x : J) : ∃ z : WithTop s, ∀ a : s, z ≤ a ↔ x ≤ a.val := by
    by_cases h : ∃ a : s, x ≤ a.val
    · obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {b : s | x ≤ b.val} h
      exact ⟨a, fun b => WithTop.coe_le_coe.trans
        ⟨fun hab => le_trans ha hab, fun hb => le_of_not_gt (hmin b hb)⟩⟩
    · exact ⟨⊤, fun a => iff_of_false (not_le_of_gt (WithTop.coe_lt_top a))
        (fun ha => h ⟨a, ha⟩)⟩
  choose p hp using pick
  refine ⟨p, fun x y h => ?_, fun x y h hx => ?_⟩
  · generalize he : p y = z
    cases z with
    | top => exact le_top
    | coe a => exact (hp _ _).mpr (h.trans ((hp _ a).mp he.le))
  · let a : s := ⟨x, hx⟩
    exact lt_of_le_of_lt ((hp x a).mpr le_rfl)
      (lt_of_not_ge fun hy => h.not_ge ((hp y a).mp hy))

private theorem Small.union {s t : Set J} (hs : Small s) (ht : Small t) :
    Small (s ∪ t) := by
  obtain ⟨p, hp, hp'⟩ := round_up s
  obtain ⟨q, _, hq'⟩ := round_up t
  let e (x : ↥(s ∪ t)) := toLex (p x.val, q x.val)
  have he : StrictMono e := by
    intro x y h
    apply Prod.Lex.lt_iff.mpr
    rcases (hp (show x.val ≤ y.val from h.le)).eq_or_lt with he|hl
    · right
      exact ⟨he, hq' _ _ h (x.property.resolve_left fun hx => (hp' _ _ h hx).ne he)⟩
    · exact .inl hl
  apply lt_of_le_of_lt (ord_le e he)
  rw [type_lt_prod_lex, type_lt_withTop, type_lt_withTop, ← Order.succ_eq_add_one,
    ← Order.succ_eq_add_one]
  have h := isSuccLimit_opow one_lt_omega0 (isSuccLimit_omega0.{0})
  exact mul_ltθ (h.succ_lt ht) (h.succ_lt hs)

private theorem compare_types {I : Type} [LinearOrder I] [WellFoundedLT I]
    (p : I → J) (u : I → ℕ) (he : StrictMono fun i => toLex (p i, u i)) :
    typeLT (range p) ≤ typeLT I ∧ typeLT I ≤ ω * typeLT (range p) := by
  constructor
  · have aux (a : range p) : ∃ i, p i = a.val := a.property
    choose s hs using aux
    apply ord_le s
    intro a b h
    apply he.lt_iff_lt.mp
    apply Prod.Lex.lt_iff.mpr
    exact Or.inl (show p (s a) < p (s b) by rw [hs, hs]; exact h)
  · let f (i : I) := toLex (rangeFactorization p i, u i)
    have hf : StrictMono f := by
      intro i j h
      rcases Prod.Lex.lt_iff.mp (he h) with h' | ⟨h', hu⟩
      · exact Prod.Lex.left _ _ h'
      · exact Prod.Lex.lt_iff.mpr (.inr ⟨Subtype.ext h', hu⟩)
    simpa [type_lt_prod_lex, type_nat_lt] using ord_le f hf

/-- Repeating each index countably often preserves the ideal. -/
private theorem reindex {I : Type} [Countable I] (π : I → J) (h : ¬ Small (range π)) :
    ∃ b : J ≃ I, ∀ s : Set I, Small (b ⁻¹' s) ↔ Small (π '' s) := by
  obtain ⟨v, hv⟩ := Countable.exists_injective_nat I
  let e (i : I) := toLex (π i, v i)
  have he : Injective e := fun _ _ h => hv (congrArg (fun t => (ofLex t).2) h)
  let d := Equiv.ofInjective e he
  have eqt : typeLT J = typeLT (range e) := by
    have hp : range (fun z : range e => (ofLex z.val).1) = range π := by
      ext x
      constructor
      · rintro ⟨⟨_, i, rfl⟩, rfl⟩
        exact ⟨i, rfl⟩
      · rintro ⟨i, rfl⟩
        exact ⟨⟨e i, i, rfl⟩, rfl⟩
    have hl := (compare_types (fun z : range e => (ofLex z.val).1)
      (fun z => (ofLex z.val).2) (fun _ _ h => h)).1
    rw [hp] at hl
    have hu := type_set_le (range e)
    rw [type_lt_prod_lex, type_nat_lt, type_toType] at hu
    have hw := mul_omega0_opow_opow (b := (1 : Ordinal.{0})) omega0_pos
    rw [opow_one] at hw
    rw [hw ltθ] at hu
    rw [type_toType]
    exact le_antisymm ((le_of_not_gt h).trans hl) hu
  obtain ⟨g⟩ := type_eq.mp eqt
  let b : J ≃ I := g.toEquiv.trans d.symm
  have hm : StrictMono (e ∘ b) := by
    intro x y hxy
    have heq (x : J) : e (b x) = (g x).val := congrArg Subtype.val (d.apply_symm_apply (g x))
    simp only [comp_apply, heq]
    exact g.map_rel_iff.mpr hxy
  refine ⟨b, fun s => ?_⟩
  let p (x : ↥(b ⁻¹' s)) := π (b x.val)
  have hp : range p = π '' s := by
    ext x
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨b z.val, z.property, rfl⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨⟨b.symm i, show b (b.symm i) ∈ s by simpa⟩, congrArg π (b.apply_symm_apply i)⟩
  have hs := compare_types p (fun x => v (b x.val)) (fun _ _ h => hm h)
  rw [hp] at hs
  exact ⟨fun h => hs.1.trans_lt h, fun h => hs.2.trans_lt (mul_ltθ ltθ h)⟩

/-! ## A fan with whole branches in the apex neighborhoods -/

private inductive Fan (X : Type) where
  | tip
  | arm (j : J) (x : X)

namespace Fan

variable {X : Type} [TopologicalSpace X]

private instance : TopologicalSpace (Fan X) where
  IsOpen U := (∀ j, IsOpen (arm j ⁻¹' U)) ∧
    (tip ∈ U → Small {j | ¬ range (arm j) ⊆ U})
  isOpen_univ := by
    refine ⟨by simp, fun _ => small_empty.subset ?_⟩
    simp
  isOpen_inter U V hU hV := by
    refine ⟨fun j => (hU.1 j).inter (hV.1 j), fun h =>
      ((hU.2 h.1).union (hV.2 h.2)).subset ?_⟩
    intro j hj
    by_contra h
    exact hj (subset_inter (not_not.mp (not_or.mp h).1) (not_not.mp (not_or.mp h).2))
  isOpen_sUnion S hS := by
    constructor
    · intro j
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU => (hS U hU).1 j
    · intro h
      obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
      exact ((hS U hU).2 ht).subset fun j hj hsub =>
        hj (hsub.trans (subset_sUnion_of_mem hU))

private theorem arm_open (j : J) : IsOpenEmbedding (arm (X := X) j) := by
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap
  · exact continuous_def.mpr fun _ h => h.1 j
  · intro x y h
    cases h
    rfl
  · intro U hU
    refine ⟨fun i => ?_, by simp⟩
    by_cases h : i = j
    · subst i
      simpa [preimage_image_eq _ (show Injective (arm (X := X) j) by
        intro x y e; cases e; rfl)] using hU
    · have hz : arm i ⁻¹' (arm j '' U) = ∅ := by ext; simp [Ne.symm h]
      rw [hz]
      exact isOpen_empty

private theorem tip_nhds {U : Set (Fan X)} :
    U ∈ 𝓝 tip ↔ tip ∈ U ∧ Small {j | ¬ range (arm j) ⊆ U} := by
  constructor
  · intro h
    obtain ⟨V, hV, ho, ht⟩ := mem_nhds_iff.mp h
    exact ⟨hV ht, (ho.2 ht).subset fun j hj hsub => hj (hsub.trans hV)⟩
  · rintro ⟨ht, hs⟩
    let V := insert (tip : Fan X) (⋃ j : {i | range (arm i) ⊆ U}, range (arm j.val))
    have eq (i : J) (x : X) : arm i x ∈ V ↔ range (arm i) ⊆ U := by
      simp [V]
    refine mem_nhds_iff.mpr ⟨V, insert_subset ht (iUnion_subset fun j => j.property),
      ⟨fun i => ?_, fun _ => hs.subset ?_⟩, mem_insert _ _⟩
    · by_cases h : range (arm i) ⊆ U
      · rw [show arm i ⁻¹' V = univ from by ext; simp only [mem_preimage, eq, h, mem_univ]]
        exact isOpen_univ
      · rw [show arm i ⁻¹' V = ∅ from by ext; simp [eq, h]]
        exact isOpen_empty
    · intro j hj hsub
      exact hj (fun _ ⟨x, hx⟩ => hx ▸ (eq j x).mpr hsub)

private instance [T2Space X] : T2Space (Fan X) := by
  have split (j : J) : IsOpen (range (arm (X := X) j))ᶜ := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro (_ | ⟨i, x⟩) hx
    · exact tip_nhds.mpr ⟨hx, (small_singleton j).subset fun i hi => by
        by_contra h
        exact hi (by rintro _ ⟨x, rfl⟩ ⟨y, e⟩; cases e; exact h rfl)⟩
    · have h : i ≠ j := by rintro rfl; exact hx ⟨x, rfl⟩
      apply Filter.mem_of_superset ((arm_open i).isOpen_range.mem_nhds (mem_range_self x))
      rintro _ ⟨x, rfl⟩ ⟨y, e⟩
      cases e
      exact h rfl
  rw [t2Space_iff]
  rintro (_ | ⟨i, x⟩) (_ | ⟨j, y⟩) h
  · exact (h rfl).elim
  · exact ⟨_, _, split j, (arm_open j).isOpen_range, by simp, mem_range_self _, disjoint_compl_left⟩
  · exact ⟨_, _, (arm_open i).isOpen_range, split i, mem_range_self _, by simp,
      disjoint_compl_right⟩
  by_cases hij : i = j
  · subst i
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ :=
      t2_separation (show x ≠ y from fun e => h (congrArg _ e))
    exact ⟨_, _, (arm_open j).isOpenMap _ hU, (arm_open j).isOpenMap _ hV,
      mem_image_of_mem _ hx, mem_image_of_mem _ hy, disjoint_image_of_injective
        (arm_open j).injective hd⟩
  exact ⟨_, _, (arm_open i).isOpen_range, split i, mem_range_self _, by simp [hij],
    disjoint_compl_right⟩

end Fan

private def T : ℕ → Type
  | 0 => Unit
  | n + 1 => Fan (T n)

private instance top : (n : ℕ) → TopologicalSpace (T n)
  | 0 => inferInstanceAs (TopologicalSpace Unit)
  | n + 1 => by
    letI := top n
    exact inferInstanceAs (TopologicalSpace (Fan (T n)))

private instance sep : (n : ℕ) → T2Space (T n)
  | 0 => inferInstanceAs (T2Space Unit)
  | n + 1 => by
    let := sep n
    exact inferInstanceAs (T2Space (Fan (T n)))

/-! ## Open pieces and gluing at a point -/

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {I : Type}

private structure Part (X : Type) [TopologicalSpace X] where
  ht : ℕ
  f : T ht → X
  oe : IsOpenEmbedding f

private def Part.car (a : Part X) : Set X := range a.f

private def Part.push (a : Part X) {g : X → Y} (hg : IsOpenEmbedding g) : Part Y :=
  ⟨a.ht, g ∘ a.f, hg.comp a.oe⟩

private theorem Part.car_push (a : Part X) {g : X → Y} (hg : IsOpenEmbedding g) :
    (a.push hg).car = g '' a.car := range_comp g a.f

private def Apart (a : I → Part X) := Pairwise (Disjoint on fun i => (a i).car)

private theorem Apart.unique {a : I → Part X} (h : Apart a) {i j : I}
    {x : X} (hi : x ∈ (a i).car) (hj : x ∈ (a j).car) : i = j := by
  by_contra hn
  exact disjoint_left.mp (h hn) hi hj

private theorem apart_of_unique {a : I → Part X}
    (h : ∀ ⦃i j : I⦄ ⦃x : X⦄, x ∈ (a i).car → x ∈ (a j).car → i = j) :
    Apart a :=
  fun _ _ hn => disjoint_left.mpr fun _ hi hj => hn (h hi hj)

/-- The topology is determined at the apex by the branches it may miss. -/
private def AtPoint (p : X) (a : I → Part X) (π : I → J) :=
  ∀ U : Set X, U ∈ 𝓝 p ↔ p ∈ U ∧ Small (π '' {i | ¬ (a i).car ⊆ U})

private theorem assemble {p : X} {k : ℕ} (a : J → Part X) (ha : Apart a)
    (hk : ∀ i, (a i).ht = k) (hp : ∀ i, p ∉ (a i).car) (hn : AtPoint p a id) :
    ∃ c : Part X, c.ht = k+1 ∧ c.car = insert p (⋃ i, (a i).car) := by
  have maps (i : J) : ∃ f : T k → X, IsOpenEmbedding f ∧ range f = (a i).car := by
    rw [← hk i]
    exact ⟨(a i).f, (a i).oe, rfl⟩
  choose f hf he using maps
  let g : Fan (T k) → X
    | .tip => p
    | .arm i x => f i x
  have mem (i : J) (x : T k) : f i x ∈ (a i).car := he i ▸ mem_range_self x
  have inj : Injective g := by
    rintro (_ | ⟨i, x⟩) (_ | ⟨j, y⟩) h
    · rfl
    · change p = f j y at h
      exact (hp j (h.symm ▸ mem j y)).elim
    · change f i x = p at h
      exact (hp i (h ▸ mem i x)).elim
    · change f i x = f j y at h
      have e := ha.unique (mem i x) (h.symm ▸ mem j y)
      subst j
      rw [(hf i).injective h]
  have hg (z) : Filter.map g (𝓝 z) = 𝓝 (g z) := by
    cases z with
    | tip =>
      ext U
      rw [Filter.mem_map, Fan.tip_nhds]
      change _ ↔ U ∈ 𝓝 p
      rw [hn, image_id]
      refine and_congr_right fun _ => ?_
      apply iff_of_eq
      congr 1
      ext j
      simp only [mem_ofPred_eq, ← he, range_subset_iff, mem_preimage]
      rfl
    | arm i x =>
      rw [← (Fan.arm_open i).map_nhds_eq, Filter.map_map]
      exact (hf i).map_nhds_eq x
  have ho : IsOpenEmbedding g := .of_continuous_injective_isOpenMap
    (continuous_iff_continuousAt.mpr fun x => (hg x).le) inj
    (.of_nhds_le fun x => (hg x).ge)
  refine ⟨⟨k+1, g, ho⟩, rfl, ?_⟩
  change range g = _
  ext x
  simp only [mem_range, mem_insert_iff, mem_iUnion, ← he]
  constructor
  · rintro ⟨(_ | ⟨j, y⟩), rfl⟩
    · exact .inl rfl
    · exact .inr ⟨j, y, rfl⟩
  · rintro (rfl | ⟨i, y, rfl⟩)
    · exact ⟨.tip, rfl⟩
    · exact ⟨.arm i y, rfl⟩

/-- The highest pieces provide one distinguished piece for each new branch.
Lower pieces keep their old index. -/
private theorem assign [Countable I] (D : Set I) (π : I → J) (hD : ¬ Small (π '' D)) :
    ∃ (g : J → I) (m : I → J), (∀ j, g j ∈ D) ∧ (∀ j, m (g j) = j) ∧
      (∀ i ∈ D, g (m i) = i) ∧ ∀ S, Small (m '' S) ↔ Small (π '' S) := by
  classical
  let q (x : D) := π x.val
  have hq : range q = π '' D := by ext; simp [q]
  obtain ⟨b, hb⟩ := reindex q (hq ▸ hD)
  let g (j : J) := (b j).val
  let m (i : I) := if hi : i ∈ D then b.symm ⟨i, hi⟩ else π i
  have mg (j) : m (g j) = j := by simp [m, g]
  have gm (i) (h : i ∈ D) : g (m i) = i := by simp [g, m, h]
  refine ⟨g, m, fun j => (b j).property, mg, gm, fun S => ?_⟩
  have h (s : Set I) : Small (m '' s) ↔ Small (π '' s) := by
    let t : Set D := Subtype.val ⁻¹' s
    have e : m '' s = b ⁻¹' t ∪ π '' (s \ D) := by
      ext j
      constructor
      · rintro ⟨i, hi, rfl⟩
        by_cases hd : i ∈ D
        · exact Or.inl (show g (m i) ∈ s by rw [gm i hd]; exact hi)
        · exact Or.inr ⟨i, ⟨hi, hd⟩, by simp [m, hd]⟩
      · rintro (hj | ⟨i, hi, rfl⟩)
        · exact ⟨g j, hj, mg j⟩
        · exact ⟨i, hi.1, by simp [m, hi.2]⟩
    have e' : π '' s = q '' t ∪ π '' (s \ D) := by
      ext j
      constructor
      · rintro ⟨i, hi, rfl⟩
        by_cases hd : i ∈ D
        · exact .inl ⟨⟨i, hd⟩, hi, rfl⟩
        · exact .inr ⟨i, ⟨hi, hd⟩, rfl⟩
      · rintro (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩)
        · exact ⟨_, hi, rfl⟩
        · exact ⟨_, hi.1, rfl⟩
    have sun (u v : Set J) : Small (u ∪ v) ↔ Small u ∧ Small v :=
      ⟨fun h => ⟨h.subset subset_union_left, h.subset subset_union_right⟩,
        fun h => h.1.union h.2⟩
    rw [e, e', sun, sun, hb]
  exact h S

/-- A piece at level k can absorb any countable family of lower pieces. -/
private def Absorb (k : ℕ) := ∀ {Y : Type} [TopologicalSpace Y] {L : Type} [Countable L]
    (c : Part Y) (a : L → Part Y), c.ht = k → (∀ i, (a i).ht < k) → Apart a →
      (∀ i, Disjoint c.car (a i).car) →
      ∃ d : Part Y, d.ht = k ∧ d.car = c.car ∪ ⋃ i, (a i).car

private theorem glue [Countable I] {p : X} {k : ℕ} (ha : Absorb k)
    (a : I → Part X) (π : I → J) (hd : Apart a) (hp : ∀ i, p ∉ (a i).car)
    (hn : AtPoint p a π) (hb : ∀ i, (a i).ht ≤ k)
    (hk : ¬ Small (π '' {i | (a i).ht = k})) :
    ∃ c : Part X, c.ht = k+1 ∧ c.car = insert p (⋃ i, (a i).car) := by
  obtain ⟨g, m, hg, mg, gm, hs⟩ := assign _ π hk
  have one (j : J) : ∃ c : Part X, c.ht = k ∧ ∀ x, x ∈ c.car ↔
      ∃ i, m i = j ∧ x ∈ (a i).car := by
    let L := {i : I // m i = j ∧ i ≠ g j}
    have hl (i : L) : (a i.val).ht < k := (hb i.val).lt_of_ne fun he =>
      i.property.2 ((gm _ he).symm.trans (congrArg g i.property.1))
    obtain ⟨c, hc, he⟩ := ha (a (g j)) (fun i : L => a i.val) (hg j) hl
      (fun _ _ h => hd (fun e => h (Subtype.ext e))) (fun i => hd i.property.2.symm)
    refine ⟨c, hc, fun x => ?_⟩
    rw [he, mem_union, mem_iUnion]
    constructor
    · rintro (hx | ⟨i, hi⟩)
      · exact ⟨g j, mg j, hx⟩
      · exact ⟨i.val, i.property.1, hi⟩
    · rintro ⟨i, hi, hx⟩
      by_cases h : i = g j
      · exact .inl (h ▸ hx)
      · exact .inr ⟨⟨i, hi, h⟩, hx⟩
  choose c hc he using one
  have hd' : Apart c := by
    apply apart_of_unique
    intro i j x hx hy
    obtain ⟨u, hu, hxu⟩ := (he _ _).mp hx
    obtain ⟨v, hv, hxv⟩ := (he _ _).mp hy
    exact hu.symm.trans ((congrArg m (hd.unique hxu hxv)).trans hv)
  have hp' (j) : p ∉ (c j).car := by
    intro h
    obtain ⟨i, _, hi⟩ := (he _ _).mp h
    exact hp i hi
  have hn' : AtPoint p c id := by
    intro U
    have eq : {j | ¬ (c j).car ⊆ U} = m '' {i | ¬ (a i).car ⊆ U} := by
      ext j
      simp only [mem_ofPred_eq, not_subset, mem_image, he]
      grind
    rw [hn, image_id, eq, hs]
  have e : (⋃ i, (a i).car) = ⋃ j, (c j).car := by ext; simp [he]
  rw [e]
  exact assemble c hd' hc hp' hn'

private theorem absorb (k : ℕ) : Absorb k := by
  induction k with
  | zero =>
    intro Y _ L _ c a hc h _ _
    refine ⟨c, hc, ?_⟩
    have : IsEmpty L := ⟨fun i => Nat.not_lt_zero _ (h i)⟩
    simp
  | succ n ih =>
    intro Y _ L _ c a hc h hd hca
    obtain ⟨m, f, hf⟩ := c
    change m = n + 1 at hc
    subst m
    change Fan (T n) → Y at f
    change IsOpenEmbedding f at hf
    obtain ⟨j₀, _⟩ := not_forall.mp (show ¬∀ j : J, False from fun h =>
      large (small_empty.subset fun j _ => (h j).elim))
    let b (j : J) : Part Y := ⟨n, f ∘ Fan.arm j, hf.comp (Fan.arm_open j)⟩
    let c' : J ⊕ L → Part Y := Sum.elim b a
    let π : J ⊕ L → J := Sum.elim id (fun _ => j₀)
    have hb (j : J) : (b j).car ⊆ range f := by
      rintro _ ⟨z, rfl⟩
      exact ⟨_, rfl⟩
    have hd' : Apart c' := by
      apply apart_of_unique
      rintro (j | i) (k | l) x hx hy
      · obtain ⟨u, rfl⟩ := hx
        obtain ⟨v, hv⟩ := hy
        have e := hf.injective (show f (Fan.arm k v) = f (Fan.arm j u) from hv)
        cases e
        rfl
      · exact (disjoint_left.mp (hca l) (hb _ hx) hy).elim
      · exact (disjoint_left.mp (hca i) (hb _ hy) hx).elim
      · exact congrArg Sum.inr (hd.unique hx hy)
    have hp (i) : f Fan.tip ∉ (c' i).car := by
      cases i with
      | inl j =>
        rintro ⟨x, hx⟩
        have := hf.injective (show f (Fan.arm j x) = f Fan.tip from hx)
        cases this
      | inr i => exact fun hx => disjoint_left.mp (hca i) (mem_range_self _) hx
    have hn : AtPoint (f Fan.tip) c' π := by
      intro U
      rw [← hf.map_nhds_eq, Filter.mem_map, Fan.tip_nhds]
      apply and_congr_right
      intro _
      constructor
      · intro hU
        apply (hU.union (small_singleton j₀)).subset
        rintro _ ⟨j | i, hj, rfl⟩
        · left
          intro hsub
          apply hj
          rintro _ ⟨x, rfl⟩
          exact hsub (mem_range_self x)
        · exact .inr rfl
      · intro hU
        apply hU.subset
        intro j hj
        refine ⟨.inl j, ?_, rfl⟩
        intro hsub
        apply hj
        rintro _ ⟨x, rfl⟩
        exact hsub (mem_range_self x)
    have hmax : ¬ Small (π '' {i | (c' i).ht = n}) :=
      fun h => large (h.subset fun j _ => ⟨.inl j, rfl, rfl⟩)
    obtain ⟨d, hh, he⟩ := glue ih c' π hd' hp hn
      (by
        rintro (j | i)
        · exact le_rfl
        · exact Nat.le_of_lt_succ (h i)) hmax
    refine ⟨d, hh, he.trans ?_⟩
    change _ = range f ∪ _
    ext y
    simp only [mem_insert_iff, mem_iUnion, mem_union]
    constructor
    · rintro (rfl | ⟨j | i, hy⟩)
      · exact .inl (mem_range_self _)
      · exact .inl (hb _ hy)
      · exact .inr ⟨i, hy⟩
    · rintro (⟨(_ | ⟨j, x⟩), rfl⟩ | ⟨i, hy⟩)
      · exact .inl rfl
      · exact .inr ⟨.inl j, x, rfl⟩
      · exact .inr ⟨.inr i, hy⟩

/-! ## Decomposition of arbitrary subspaces -/

private theorem single {p : X} (h : {p} ∈ 𝓝 p) :
    ∃ c : Part X, c.ht = 0 ∧ c.car = {p} := by
  have ho : IsOpen ({p} : Set X) := isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact h)
  let f : Unit → X := fun _ => p
  have he : IsOpenEmbedding f := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_const
      (injective_of_subsingleton f)
    intro U _
    rcases U.eq_empty_or_nonempty with rfl|⟨z, hz⟩
    · simp
    · rw [show f '' U = {p} from Subset.antisymm
        (image_subset_iff.mpr fun _ _ => rfl)
        (singleton_subset_iff.mpr ⟨z, hz, rfl⟩)]
      exact ho
  exact ⟨⟨0, f, he⟩, rfl, by change range f = _; simp [f]⟩

/-- Collect a maximal-height positive family and everything below that height
into the piece containing the apex. The remaining pieces are left untouched. -/
private theorem collect {p : X} (n : ℕ) {I : Type} [Countable I] (a : I → Part X) (π : I → J)
    (hd : Apart a) (hp : ∀ i, p ∉ (a i).car) (hn : AtPoint p a π)
    (hb : ∀ i, (a i).ht < n) :
    ∃ (c : Part X) (s : Set I), c.ht ≤ n ∧ c.car = insert p (⋃ i ∈ s, (a i).car) := by
  induction n generalizing I with
  | zero =>
    have hem : IsEmpty I := ⟨fun i => Nat.not_lt_zero _ (hb i)⟩
    have hs : {p} ∈ 𝓝 p := (hn _).mpr ⟨rfl,
       small_empty.subset (by rintro _ ⟨i, _⟩; exact isEmptyElim i)⟩
    obtain ⟨c, e, h⟩ := single hs
    exact ⟨c, ∅, e.le, by simpa using h⟩
  | succ k ih =>
    by_cases h : Small (π '' {i | (a i).ht = k})
    · let L := {i : I // (a i).ht < k}
      let b (i : L) := a i.val
      have hn' : AtPoint p b (π ∘ Subtype.val) := by
        intro U
        rw [hn]
        apply and_congr_right
        intro _
        constructor
        · intro hu
          apply hu.subset
          rintro _ ⟨i, hi, rfl⟩
          exact ⟨_, hi, rfl⟩
        · intro hu
          apply (hu.union h).subset
          rintro _ ⟨i, hi, rfl⟩
          rcases (Nat.le_of_lt_succ (hb i)).eq_or_lt with hi'|hi'
          · exact .inr ⟨i, hi', rfl⟩
          · exact .inl ⟨⟨i, hi'⟩, hi, rfl⟩
      obtain ⟨c, s, hck, hc⟩ := ih b _
        (fun _ _ hne => hd fun e => hne (Subtype.ext e))
        (fun _ => hp _) hn' (fun i => i.property)
      refine ⟨c, Subtype.val '' s, Nat.le_succ_of_le hck, ?_⟩
      rw [hc, biUnion_image]
    · obtain ⟨c, ch, hc⟩ := glue (absorb k) a π hd hp hn
        (fun i => Nat.le_of_lt_succ (hb i)) h
      exact ⟨c, univ, ch.le, by simpa using hc⟩

private def Whole (a : I → Part X) := Apart a ∧ ∀ x, ∃ i, x ∈ (a i).car

private def Split (X : Type) [TopologicalSpace X] (n : ℕ) :=
  ∃ (I : Type) (_ : Countable I) (a : I → Part X), Whole a ∧ ∀ i, (a i).ht ≤ n

private theorem with_apex [Countable I] {p : X} {n : ℕ} (a : I → Part X) (π : I → J)
    (hd : Apart a) (hp : ∀ i, p ∉ (a i).car) (hn : AtPoint p a π)
    (hb : ∀ i, (a i).ht < n) (hw : ∀ x, x ≠ p → ∃ i, x ∈ (a i).car) :
    Split X n := by
  obtain ⟨c, s, hc, he⟩ := collect n a π hd hp hn hb
  let D := {i : I // i ∉ s}
  let b : Option D → Part X
    | none => c
    | some i => a i.val
  have dh (i : D) {x} (hx : x ∈ c.car) (hy : x ∈ (a i.val).car) : False := by
    rw [he, mem_insert_iff, mem_iUnion₂] at hx
    rcases hx with rfl | ⟨u, hu, hx⟩
    · exact hp i.val hy
    exact i.property (hd.unique hx hy ▸ hu)
  refine ⟨Option D, inferInstance, b, ⟨?_, ?_⟩, ?_⟩
  · apply apart_of_unique
    rintro (_|i) (_|j) x hx hy
    · rfl
    · exact (dh j hx hy).elim
    · exact (dh i hy hx).elim
    · exact congrArg some (Subtype.ext (hd.unique hx hy))
  · intro x
    by_cases h : x = p
    · exact ⟨none, show x ∈ c.car by rw [he, h]; exact mem_insert _ _⟩
    obtain ⟨i, hi⟩ := hw x h
    by_cases h : i ∈ s
    · exact ⟨none, show x ∈ c.car by rw [he]; exact .inr (mem_iUnion₂.mpr ⟨i, h, hi⟩)⟩
    · exact ⟨some ⟨i, h⟩, hi⟩
  · rintro (_|i)
    · exact hc
    · exact (hb _).le

private theorem restrict_oe {f : X → Y} (hf : IsOpenEmbedding f) (s : Set Y) :
    IsOpenEmbedding (s.restrictPreimage f) := by
  rw [isOpenEmbedding_iff, range_restrictPreimage]
  exact ⟨IsEmbedding.subtypeVal.of_comp_iff.mp
    (hf.isEmbedding.comp (IsEmbedding.subtypeVal (p := fun x => f x ∈ s))),
    hf.isOpen_range.preimage continuous_subtypeVal⟩

/-- Decompose the traces on a disjoint family of open summands, keeping
the original index of each piece. -/
private theorem traces [Countable I] (V : I → Type) [∀ i, TopologicalSpace (V i)]
    (f : ∀ i, V i → X) (hf : ∀ i, IsOpenEmbedding (f i))
    (hd : ∀ ⦃i j⦄ ⦃x : V i⦄ ⦃y : V j⦄, f i x = f j y → i = j)
    (s : Set X) (n : I → ℕ) (hs : ∀ i, Split ↥(f i ⁻¹' s) (n i)) :
    ∃ (L : Type) (_ : Countable L) (a : L → Part s) (π : L → I),
      Apart a ∧ (∀ i, (a i).ht ≤ n (π i)) ∧
      ∀ (i : I) (x : s), x.val ∈ range (f i) ↔ ∃ j, π j = i ∧ x ∈ (a j).car := by
  choose B hB b hb using hs
  let L := Σ i, B i
  let a (z : L) := (b z.1 z.2).push (restrict_oe (hf z.1) s)
  have h (z : L) {x : s} (hx : x ∈ (a z).car) : x.val ∈ range (f z.1) := by
    obtain ⟨u, rfl⟩ := hx
    exact ⟨_, rfl⟩
  refine ⟨L, inferInstance, a, Sigma.fst, ?_, fun i => (hb i.1).2 i.2, fun i x => ?_⟩
  · apply apart_of_unique
    rintro ⟨i, u⟩ ⟨j, v⟩ x hx hy
    obtain ⟨t, ht⟩ := h _ hx
    obtain ⟨r, hr⟩ := h _ hy
    have he : i = j := hd (ht.trans hr.symm)
    subst j
    obtain ⟨p, rfl⟩ := hx
    obtain ⟨q, hq⟩ := hy
    have he := (restrict_oe (hf i) s).injective hq
    exact congrArg (Sigma.mk i) ((hb i).1.1.unique (mem_range_self _)
      (show _ ∈ (b i v).car from ⟨q, he⟩))
  · constructor
    · intro hx
      have hx' : x ∈ range (s.restrictPreimage (f i)) := by
        rw [range_restrictPreimage]
        exact hx
      obtain ⟨t, rfl⟩ := hx'
      obtain ⟨j, z, rfl⟩ := (hb i).1.2 t
      exact ⟨⟨i, j⟩, rfl, z, rfl⟩
    · rintro ⟨j, rfl, hj⟩
      exact h _ hj

private theorem split_fan {n : ℕ} (s : Set (Fan (T n)))
    (hs : ∀ t : Set (T n), Split t n) : Split s (n + 1) := by
  obtain ⟨L, hL, a, π, hd, hb, he⟩ := traces (fun _ : J => T n)
    (fun j => Fan.arm j) Fan.arm_open (by intros; simp_all) s (fun _ => n) (fun _ => hs _)
  have hw (x : s) (hx : x.val ≠ Fan.tip) : ∃ i, x ∈ (a i).car := by
    obtain ⟨(_ | ⟨i, y⟩), h⟩ := x
    · exact (hx rfl).elim
    obtain ⟨j, _, hj⟩ := (he i ⟨Fan.arm i y, h⟩).mp (mem_range_self _)
    exact ⟨j, hj⟩
  by_cases h : Fan.tip ∈ s
  · let p : s := ⟨Fan.tip, h⟩
    have hp (i) : p ∉ (a i).car := by
      intro hi
      obtain ⟨x, hx⟩ := (he (π i) p).mpr ⟨i, rfl, hi⟩
      cases hx
    refine with_apex a π hd hp ?_ (fun i => Nat.lt_succ_of_le (hb i))
      (fun x hx => hw x (fun hx' => hx (Subtype.ext hx')))
    intro U
    rw [nhds_subtype, Filter.mem_comap]
    constructor
    · rintro ⟨V, hv, hu⟩
      obtain ⟨ht, h'⟩ := Fan.tip_nhds.mp hv
      refine ⟨hu ht, h'.subset ?_⟩
      rintro _ ⟨i, hi, rfl⟩ hsub
      exact hi (fun x hx => hu (hsub ((he _ x).mpr ⟨i, rfl, hx⟩)))
    · rintro ⟨ht, hu⟩
      refine ⟨sᶜ ∪ Subtype.val '' U, Fan.tip_nhds.mpr ⟨.inr ⟨p, ht, rfl⟩, hu.subset ?_⟩, ?_⟩
      · intro j hj
        by_contra hmiss
        apply hj
        intro z hz
        by_cases hzs : z ∈ s
        · obtain ⟨i, rfl, hi⟩ := (he j ⟨z, hzs⟩).mp hz
          exact Or.inr ⟨⟨z, hzs⟩, by
            by_contra hno; exact hmiss ⟨i, fun hs => hno (hs hi), rfl⟩, rfl⟩
        · exact .inl hzs
      · rintro x (hx | ⟨y, hy, hxy⟩)
        · exact (hx x.property).elim
        · exact Subtype.ext hxy ▸ hy
  · exact ⟨L, hL, a, ⟨hd, fun x => hw x (fun e => h (e ▸ x.property))⟩,
      fun i => Nat.le_succ_of_le (hb i)⟩

private theorem split (n : ℕ) (s : Set (T n)) : Split s n := by
  induction n with
  | zero =>
    change Set Unit at s
    change Split s 0
    have h (i : s) : {i} ∈ 𝓝 i := by simp
    choose a ha he using fun i : s => single (h i)
    exact ⟨s, inferInstance, a, ⟨fun _ _ hn => (hn (Subsingleton.elim _ _)).elim,
      fun x => ⟨x, by rw [he]; exact rfl⟩⟩, fun i => (ha i).le⟩
  | succ n ih => exact split_fan s ih

/-! ## Sums of unbounded height -/

private theorem whole_homeo (a : I → Part X) (ha : Whole a) (h : I → ℕ)
    (hh : ∀ i, (a i).ht = h i) : Nonempty ((Σ i, T (h i)) ≃ₜ X) := by
  have maps (i : I) : ∃ f : T (h i) → X, IsOpenEmbedding f ∧ range f = (a i).car := by
    rw [← hh i]
    exact ⟨(a i).f, (a i).oe, rfl⟩
  choose f hf he using maps
  let g (z : Σ i, T (h i)) := f z.1 z.2
  have bij : Bijective g := by
    constructor
    · rintro ⟨i, x⟩ ⟨j, y⟩ hxy
      have hi : i = j := ha.1.unique (show g ⟨i, x⟩ ∈ (a i).car from he i ▸ mem_range_self x)
        (show g ⟨i, x⟩ ∈ (a j).car from by rw [hxy, ← he]; exact mem_range_self _)
      subst j
      exact congrArg (Sigma.mk i) ((hf i).injective hxy)
    · intro x
      obtain ⟨i, hi⟩ := ha.2 x
      rw [← he] at hi
      obtain ⟨z, rfl⟩ := hi
      exact ⟨⟨i, z⟩, rfl⟩
  exact ⟨(Equiv.ofBijective g bij).toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr fun i => (hf i).continuous)
    (isOpenMap_sigma.mpr fun i => (hf i).isOpenMap)⟩

private theorem absorb_sum {L : Type} [Countable L] (a : I → Part X) (ha : Whole a)
    (b : L → Part Y) (hb : Whole b) (hu : ∀ n, ∃ i, n < (a i).ht) :
    Nonempty (X ≃ₜ X ⊕ Y) := by
  choose m hm using fun u : L => hu (b u).ht
  let A (i) := (a i).push (IsOpenEmbedding.inl (Y := Y))
  let B (u) := (b u).push (IsOpenEmbedding.inr (X := X))
  have one (i : I) : ∃ c : Part (X ⊕ Y), c.ht = (a i).ht ∧
      (∀ x, Sum.inl x ∈ c.car ↔ x ∈ (a i).car) ∧
      (∀ y, Sum.inr y ∈ c.car ↔ ∃ u, m u = i ∧ y ∈ (b u).car) := by
    let R := {u : L // m u = i}
    have hB : Apart (fun u : R => B u.val) := by
      intro u v h
      exact disjoint_image_of_injective Sum.inr_injective
        (hb.1 (show u.val ≠ v.val from fun e => h (Subtype.ext e))) |>.mono
          (Part.car_push _ _).le (Part.car_push _ _).le
    have hd (u) : Disjoint (A i).car (B u).car := by
      exact disjoint_left.mpr (by rintro _ ⟨x, rfl⟩ ⟨y, e⟩; cases e)
    have hh (u : R) : (B u.val).ht < (a i).ht :=
      (hm u.val).trans_le (congrArg (fun t => (a t).ht) u.property).le
    obtain ⟨c, hc, he⟩ := absorb _ (A i) (fun u : R => B u.val) rfl hh hB
      (fun _ => hd _)
    refine ⟨c, hc, ?_, ?_⟩
    · intro x
      simp [he, A, B, Part.car_push]
    · intro y
      simp [he, A, B, Part.car_push, R]
  choose c hc hL hR using one
  have hw : Whole c := by
    constructor
    · apply apart_of_unique
      rintro i j (x|y) h₁ h₂
      · exact ha.1.unique ((hL _ _).mp h₁) ((hL _ _).mp h₂)
      · obtain ⟨u, hu, hy⟩ := (hR _ _).mp h₁
        obtain ⟨v, hv, hy'⟩ := (hR _ _).mp h₂
        exact hu.symm.trans ((congrArg m (hb.1.unique hy hy')).trans hv)
    · rintro (x|y)
      · obtain ⟨i, hi⟩ := ha.2 x
        exact ⟨i, (hL _ _).mpr hi⟩
      · obtain ⟨u, hy⟩ := hb.2 y
        exact ⟨m u, (hR _ _).mpr ⟨u, rfl, hy⟩⟩
  obtain ⟨e⟩ := whole_homeo a ha (fun i => (a i).ht) fun _ => rfl
  obtain ⟨f⟩ := whole_homeo c hw _ hc
  exact ⟨e.symm.trans f⟩

/-! ## Cantor–Bendixson derivatives -/

private def D (n : ℕ) (s : Set X) :=
  (fun S : Set X => {x ∈ S | x ∈ closure (S \ {x})})^[n] s

private theorem D_succ {n : ℕ} {s : Set X} {x : X} :
    x ∈ D (n + 1) s ↔ x ∈ D n s ∧ x ∈ closure (D n s \ {x}) := by
  simp only [D, iterate_succ_apply', mem_ofPred_eq]

private theorem D_mono (s : Set X) : Antitone (fun n => D n s) :=
  antitone_nat_of_succ_le fun _ _ h => (D_succ.mp h).1

private theorem D_mem {f : X → Y} (hf : IsOpenEmbedding f) (n : ℕ) (x : X) :
    f x ∈ D n univ ↔ x ∈ D n univ := by
  induction n generalizing x with
  | zero => exact iff_of_true (mem_univ _) (mem_univ _)
  | succ n ih =>
    rw [D_succ, D_succ, ih x, ← mem_preimage, hf.isOpenMap.preimage_closure_eq_closure_preimage
      hf.continuous]
    rw [show f ⁻¹' (D n univ \ {f x}) = D n univ \ {x} from by
      ext y; simp [ih, hf.injective.eq_iff]]

private theorem D_subtype (s : Set X) (n : ℕ) (x : X) :
    x ∈ D n s ↔ ∃ y : s, y.val = x ∧ y ∈ D n univ := by
  induction n generalizing x with
  | zero =>
    change x ∈ s ↔ ∃ y : s, y.val = x ∧ y ∈ univ
    simp
  | succ n ih =>
    have hd (y : s) :
        D n s \ {y.val} = Subtype.val '' (D n univ \ {y}) := by
      ext z
      rw [mem_sdiff, ih]
      simp only [mem_image, mem_sdiff, mem_singleton_iff]
      constructor
      · rintro ⟨⟨u, rfl, hu⟩, h⟩
        exact ⟨u, ⟨hu, fun e => h (congrArg Subtype.val e)⟩, rfl⟩
      · rintro ⟨u, ⟨hu, h⟩, rfl⟩
        exact ⟨⟨u, rfl, hu⟩, fun e => h (Subtype.ext e)⟩
    rw [D_succ, ih]
    constructor
    · rintro ⟨⟨y, rfl, hy⟩, hc⟩
      refine ⟨y, rfl, D_succ.mpr ⟨hy, ?_⟩⟩
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← hd]
      exact hc
    · rintro ⟨y, rfl, hy⟩
      obtain ⟨hy, hc⟩ := D_succ.mp hy
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← hd] at hc
      exact ⟨⟨y, rfl, hy⟩, hc⟩

private theorem rank_fan (n : ℕ) (h : (D n (univ : Set X)).Nonempty)
    (hz : D (n + 1) (univ : Set X) = ∅) :
    (D (n + 1) (univ : Set (Fan X))).Nonempty ∧ D (n + 2) (univ : Set (Fan X)) = ∅ := by
  obtain ⟨x, hx⟩ := h
  constructor
  · refine ⟨Fan.tip, ?_⟩
    suffices ∀ m ≤ n + 1, (Fan.tip : Fan X) ∈ D m univ from this _ le_rfl
    intro m
    induction m with
    | zero => exact fun _ => mem_univ _
    | succ m ih =>
      intro hm
      refine D_succ.mpr ⟨ih (Nat.le_of_succ_le hm), mem_closure_iff.mpr ?_⟩
      intro U hU ht
      have hs := (Fan.tip_nhds.mp (hU.mem_nhds ht)).2
      by_contra hno
      apply large
      apply hs.subset
      intro j _ hj
      exact hno ⟨Fan.arm j x, hj (mem_range_self _),
        (D_mem (Fan.arm_open j) m x).mpr (D_mono _ (Nat.le_of_succ_le_succ hm) hx),
        by simp⟩
  · have only_tip (z : Fan X) (h : z ∈ D (n + 1) univ) : z = Fan.tip := by
      cases z with
      | tip => rfl
      | arm j y =>
        have := (D_mem (Fan.arm_open j) (n + 1) y).mp h
        rw [hz] at this
        exact this.elim
    apply eq_empty_of_forall_notMem
    intro z h
    obtain ⟨hz, hc⟩ := D_succ.mp h
    have he : D (n + 1) univ \ {z} = ∅ := by
      apply eq_empty_of_forall_notMem
      exact fun y hy => hy.2 ((only_tip y hy.1).trans (only_tip z hz).symm)
    rw [he, closure_empty] at hc
    exact hc.elim

private theorem rank (n : ℕ) :
    (D n (univ : Set (T n))).Nonempty ∧ D (n + 1) (univ : Set (T n)) = ∅ := by
  induction n with
  | zero =>
    change (D 0 (univ : Set Unit)).Nonempty ∧ D 1 (univ : Set Unit) = ∅
    refine ⟨⟨(), mem_univ _⟩, eq_empty_of_forall_notMem fun x h => ?_⟩
    have hc := (D_succ.mp h).2
    simp [D] at hc
  | succ n ih => exact rank_fan n ih.1 ih.2

/-- Gruenhage and Moore's affirmative answer to Steprāns's Question 1.2. -/
public theorem op0530 : Opit1SetTheoretic.StepransOmegaTorontoSpace := by
  let X := Σ n, T n
  let a : ℕ → Part X := fun i => ⟨i, Sigma.mk i, .sigmaMk⟩
  have ha : Whole a := by
    constructor
    · apply apart_of_unique
      rintro i j _ ⟨x, rfl⟩ ⟨y, e⟩
      exact congrArg Sigma.fst e.symm
    · rintro ⟨i, x⟩
      exact ⟨i, x, rfl⟩
  refine ⟨X, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · intro n
    obtain ⟨x, hx⟩ := (rank n).1
    exact ⟨⟨n, x⟩, (D_mem (a n).oe n x).mpr hx⟩
  · apply eq_empty_of_forall_notMem
    rintro ⟨i, x⟩ hx
    have h := (D_mem (a i).oe (i + 1) x).mp (mem_iInter.mp hx (i + 1))
    change x ∈ D (i + 1) (univ : Set (T i)) at h
    rw [(rank i).2] at h
    exact h.elim
  · intro s hs _
    obtain ⟨L, hL, b, π, hd, _, he⟩ := traces T (fun i => Sigma.mk i)
      (fun _ => .sigmaMk) (fun _ _ _ _ h => congrArg Sigma.fst h)
      s id (fun _ => split _ _)
    have hb : Whole b := by
      refine ⟨hd, fun x => ?_⟩
      obtain ⟨⟨i, y⟩, hy⟩ := x
      obtain ⟨j, _, hj⟩ := (he i ⟨⟨i, y⟩, hy⟩).mp (mem_range_self y)
      exact ⟨j, hj⟩
    have hu (n) : ∃ j, n < (b j).ht := by
      obtain ⟨x, hx⟩ := hs (n + 1)
      obtain ⟨y, _, hy⟩ := (D_subtype s (n + 1) x).mp hx
      obtain ⟨j, z, rfl⟩ := hb.2 y
      refine ⟨j, lt_of_not_ge fun h => ?_⟩
      have hz := D_mono _ (Nat.succ_le_succ h) ((D_mem (b j).oe (n + 1) z).mp hy)
      change z ∈ D ((b j).ht + 1) (univ : Set (T (b j).ht)) at hz
      rw [(rank (b j).ht).2] at hz
      exact hz.elim
    obtain ⟨e⟩ := absorb_sum a ha b hb (fun n => ⟨n + 1, Nat.lt_succ_self n⟩)
    obtain ⟨f⟩ := absorb_sum b hb a ha hu
    exact ⟨f.trans ((Homeomorph.sumComm _ _).trans e.symm)⟩

end TopologyByExample.OpenProblems.Solutions.Toronto
