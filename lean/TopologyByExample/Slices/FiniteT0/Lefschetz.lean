/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.Order.Preorder.Chain
public import Mathlib.Order.Minimal
public import TopologyByExample.Slices.FiniteT0.LefschetzHopf

/-!
# The Lefschetz fixed-point theorem for finite partial orders

The *order complex* of a finite partial order `α` is the simplicial complex whose simplices are
the finite chains of `α`. Its augmented rational chain complex has, in degree `k`, the rational
vector space `ChainSpace α k` with basis the chains with `k` elements (degree `0` is spanned by
the empty chain and carries the augmentation). The boundary of a chain `s` is
`∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`, the sign recording the position of `x` in `s`.
The partial order is *rationally acyclic* (`OrderComplexAcyclic`) when this augmented complex is
exact, that is when the order complex is nonempty and has vanishing reduced rational homology.

A monotone map `f` induces a chain map `chainMap f k`, sending a chain `s` to `f '' s` when `f`
is injective on `s` and to `0` otherwise. No sign is needed: a monotone map injective on a chain
is strictly monotone on it, so it preserves the positions of the points.

The theorem (`exists_fixedPoint_of_orderComplexAcyclic`): every monotone self-map of a rationally
acyclic finite partial order has a fixed point. If `f` had none, it would map no nonempty chain
onto itself (the least point of such a chain is fixed), so its trace on `ChainSpace α k`, the
number of chains `f` maps onto themselves, is `0` for `k ≥ 1` and `1` for `k = 0`; the
alternating sum of the traces would be `1`, while the Hopf trace formula for exact complexes
(`TopologyByExample.Lefschetz.sum_alternating_trace_eq_zero`) makes it `0`.

The result is due to Baclawski and Björner (*Fixed points in partially ordered sets*, Adv. Math.
31 (1979), not checked against the source); it is also presented in Barmak's *Algebraic Topology
of Finite Topological Spaces and Applications* (Lecture Notes in Math. 2032, not checked against
the source).

## Main definitions and results

* `TopologyByExample.Lefschetz.ChainSpace`, `boundary`, `chainMap`: the augmented rational chain
  complex of the order complex and the chain map of a monotone map.
* `TopologyByExample.Lefschetz.boundary_comp_boundary`: `∂ ∘ ∂ = 0`.
* `TopologyByExample.Lefschetz.boundary_comp_chainMap`: monotone maps give chain maps.
* `TopologyByExample.Lefschetz.trace_chainMap`: the trace of `chainMap f k` is the number of
  `k`-chains mapped onto themselves.
* `TopologyByExample.Lefschetz.OrderComplexAcyclic`: vanishing reduced rational homology of the
  order complex; `OrderComplexAcyclic.of_homotopy` certifies it by a contracting homotopy.
* `TopologyByExample.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`: the fixed-point
  theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Module

namespace TopologyByExample.Lefschetz

/-- The chains of a partial order with `k` elements. -/
@[ext]
structure Chain (α : Type*) [PartialOrder α] (k : ℕ) where
  /-- The points of the chain. -/
  carrier : Finset α
  /-- Any two points of the chain are comparable. -/
  isChain : IsChain (· ≤ ·) (carrier : Set α)
  /-- The chain has `k` points. -/
  card_eq : carrier.card = k

/-- The degree-`k` term of the augmented rational chain complex of the order complex: the
rational vector space with basis the chains with `k` elements. -/
abbrev ChainSpace (α : Type*) [PartialOrder α] (k : ℕ) : Type _ := Chain α k →₀ ℚ

variable {α : Type*} [PartialOrder α]

instance [Finite α] (k : ℕ) : Finite (Chain α k) :=
  Finite.of_injective (fun s : Chain α k ↦ s.carrier) fun _ _ h ↦ Chain.ext h

noncomputable instance [Finite α] (k : ℕ) : Fintype (Chain α k) := Fintype.ofFinite _

/-- The only chain with no points is the empty chain. -/
instance : Unique (Chain α 0) where
  default := ⟨∅, by simp, by simp⟩
  uniq s := Chain.ext (Finset.card_eq_zero.mp s.card_eq)

open Classical in
/-- The basis vector of a finite set, `0` unless it is a chain with `k` elements. -/
noncomputable def vec (k : ℕ) (t : Finset α) : ChainSpace α k :=
  if h : IsChain (· ≤ ·) (t : Set α) ∧ t.card = k then Finsupp.single ⟨t, h.1, h.2⟩ 1 else 0

open Classical in
/-- The sign `(-1) ^ #{y ∈ s | y < x}` of the face of `s` opposite `x`. -/
noncomputable def sign (s : Finset α) (x : α) : ℚ := (-1) ^ (s.filter (· < x)).card

open Classical in
/-- The boundary map `ChainSpace α (k + 1) → ChainSpace α k` of the augmented chain complex of
the order complex: `∂ s = ∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`. -/
noncomputable def boundary (α : Type*) [PartialOrder α] (k : ℕ) :
    ChainSpace α (k + 1) →ₗ[ℚ] ChainSpace α k :=
  Finsupp.linearCombination ℚ fun s ↦
    ∑ x ∈ s.carrier, sign s.carrier x • vec k (s.carrier.erase x)

open Classical in
/-- The map induced on `ChainSpace α k` by a map `f`: a chain goes to its image if this still
has `k` elements, and to `0` otherwise. -/
noncomputable def chainMap (f : α → α) (k : ℕ) : Module.End ℚ (ChainSpace α k) :=
  Finsupp.linearCombination ℚ fun s ↦ vec k (s.carrier.image f)

/-! ### Basic lemmas -/

theorem vec_eq_single {k : ℕ} (s : Chain α k) : vec k s.carrier = Finsupp.single s 1 := by
  unfold vec
  rw [dite_eq_left ⟨s.isChain, s.card_eq⟩]

theorem vec_eq_zero_of_card_ne {k : ℕ} {t : Finset α} (h : t.card ≠ k) : vec k t = 0 := by
  unfold vec
  rw [dite_eq_right (fun h' ↦ h h'.2)]

open Classical in
theorem vec_apply {k : ℕ} (t : Finset α) (s : Chain α k) :
    vec k t s = if s.carrier = t then 1 else 0 := by
  by_cases hst : s.carrier = t
  · subst hst
    rw [vec_eq_single, ite_eq_left rfl, Finsupp.single_eq_same]
  · rw [ite_eq_right hst]
    unfold vec
    split_ifs with h
    · rw [Finsupp.single_apply, ite_eq_right]
      rintro rfl
      exact hst rfl
    · rfl

open Classical in
theorem boundary_single {k : ℕ} (s : Chain α (k + 1)) :
    boundary α k (Finsupp.single s 1) =
      ∑ x ∈ s.carrier, sign s.carrier x • vec k (s.carrier.erase x) := by
  simp [boundary]

open Classical in
theorem chainMap_single (f : α → α) {k : ℕ} (s : Chain α k) :
    chainMap f k (Finsupp.single s 1) = vec k (s.carrier.image f) := by
  simp [chainMap]

open Classical in
theorem chainMap_vec (f : α → α) {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k) :
    chainMap f k (vec k t) = vec k (t.image f) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, chainMap_single]

open Classical in
theorem boundary_vec {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k + 1) :
    boundary α k (vec (k + 1) t) = ∑ x ∈ t, sign t x • vec k (t.erase x) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α (k + 1)).carrier from rfl, vec_eq_single, boundary_single]

open Classical in
/-- Removing a point `x` of a chain changes the sign of the face opposite `y ≠ x` exactly when
`x < y`. -/
theorem sign_erase {s : Finset α} {x y : α} (hx : x ∈ s) :
    sign (s.erase x) y = if x < y then -sign s y else sign s y := by
  unfold sign
  have : (s.erase x).filter (· < y) = (s.filter (· < y)).erase x := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_erase]
    tauto
  rw [this]
  split_ifs with h
  · have hmem : x ∈ s.filter (· < y) := Finset.mem_filter.mpr ⟨hx, h⟩
    rw [Finset.card_erase_of_mem hmem]
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt (Finset.card_pos.mpr ⟨x, hmem⟩)
    rw [hm]
    simp [pow_succ]
  · rw [Finset.erase_eq_of_notMem (s := s.filter (· < y)) (a := x)
      (fun h' ↦ h (Finset.mem_filter.mp h').2)]

/-! ### `∂ ∘ ∂ = 0` -/

theorem boundary_boundary_single {k : ℕ} (s : Chain α (k + 2)) :
    boundary α k (boundary α (k + 1) (Finsupp.single s 1)) = 0 := by
  classical
  rw [boundary_single, map_sum]
  have hterm (x : α) (hx : x ∈ s.carrier) :
      boundary α k (sign s.carrier x • vec (k + 1) (s.carrier.erase x)) =
      ∑ y ∈ s.carrier, if y = x then 0 else
        (sign s.carrier x * sign (s.carrier.erase x) y) •
          vec k ((s.carrier.erase x).erase y) := by
    rw [map_smul, boundary_vec (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl),
      Finset.smul_sum, ← Finset.sum_erase_add _ _ hx, ite_eq_left rfl, add_zero]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [ite_eq_right (Finset.ne_of_mem_erase hy), smul_smul]
  rw [Finset.sum_congr rfl hterm]
  set G : α → α → ChainSpace α k := fun x y ↦ if y = x then 0 else
    (sign s.carrier x * sign (s.carrier.erase x) y) • vec k ((s.carrier.erase x).erase y)
  have hanti (x y : α) (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) : G x y = -G y x := by
    simp only [G]
    by_cases hxy : y = x
    · subst hxy
      simp
    rw [ite_eq_right hxy, ite_eq_right (Ne.symm hxy), sign_erase hx, sign_erase hy,
      Finset.erase_right_comm]
    rcases s.isChain.total hx hy with h | h
    · have hlt : x < y := lt_of_le_of_ne h (Ne.symm hxy)
      rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt), ← neg_smul]
      congr 1
      ring
    · have hlt : y < x := lt_of_le_of_ne h hxy
      rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt, ← neg_smul]
      congr 1
      ring
  have hS : ∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y =
      -∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun x hx ↦ hanti x y hx hy
  have h2 : (2 : ℚ) • ∑ x ∈ s.carrier, ∑ y ∈ s.carrier, G x y = 0 := by
    rw [two_smul]
    nth_rewrite 1 [hS]
    exact neg_add_cancel _
  exact (smul_eq_zero.mp h2).resolve_left two_ne_zero

/-- The boundary of a boundary is zero. -/
theorem boundary_comp_boundary (k : ℕ) : boundary α k ∘ₗ boundary α (k + 1) = 0 := by
  ext s
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply]
  rw [boundary_boundary_single]

/-! ### Monotone maps induce chain maps -/

section ChainMap

variable {f : α → α}

/-- The image of a chain under a monotone map is a chain. -/
theorem isChain_image [DecidableEq α] (hf : Monotone f) {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) : IsChain (· ≤ ·) ((t.image f : Finset α) : Set α) := by
  rw [Finset.coe_image]
  exact ht.image_of_map_rel _ _ f fun _ _ h ↦ hf h

omit [PartialOrder α] in
/-- If `f y = f x` for a point `y ≠ x` of `s`, removing `x` does not change the image. -/
theorem image_erase_eq [DecidableEq α] {s : Finset α} {x y : α} (hy : y ∈ s) (hne : y ≠ x)
    (h : f y = f x) : (s.erase x).image f = s.image f := by
  ext z
  simp only [Finset.mem_image, Finset.mem_erase]
  constructor
  · rintro ⟨w, ⟨_, hw⟩, rfl⟩
    exact ⟨w, hw, rfl⟩
  · rintro ⟨w, hw, rfl⟩
    by_cases hwx : w = x
    · subst hwx
      exact ⟨y, ⟨hne, hy⟩, h⟩
    · exact ⟨w, ⟨hwx, hw⟩, rfl⟩

/-- A monotone map injective on a chain is strictly monotone on it. -/
theorem lt_iff_of_injOn (hf : Monotone f) {s : Finset α} (hs : IsChain (· ≤ ·) (s : Set α))
    (hinj : Set.InjOn f s) {x y : α} (hx : x ∈ s) (hy : y ∈ s) : f y < f x ↔ y < x := by
  constructor
  · intro h
    have hne : y ≠ x := fun hyx ↦ h.ne (congrArg f hyx)
    rcases hs.total hy hx with h' | h'
    · exact lt_of_le_of_ne h' hne
    · exact absurd (hf h') (not_le_of_gt h)
  · intro h
    exact lt_of_le_of_ne (hf h.le) fun hfe ↦ h.ne (hinj hy hx hfe)

open Classical in
/-- The chain-map identity on a chain on which `f` is injective. -/
theorem boundary_chainMap_single_of_injOn (hf : Monotone f) {k : ℕ} (s : Chain α (k + 1))
    (hinj : Set.InjOn f s.carrier) :
    boundary α k (vec (k + 1) (s.carrier.image f)) =
      ∑ x ∈ s.carrier, sign s.carrier x • vec k ((s.carrier.erase x).image f) := by
  have hcard : (s.carrier.image f).card = k + 1 := by
    rw [Finset.card_image_of_injOn hinj, s.card_eq]
  rw [boundary_vec (isChain_image hf s.isChain) hcard, Finset.sum_image fun x hx y hy h ↦
    hinj hx hy h]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  have himg : (s.carrier.image f).erase (f x) = (s.carrier.erase x).image f := by
    ext z
    simp only [Finset.mem_erase, Finset.mem_image]
    constructor
    · rintro ⟨hz, w, hw, rfl⟩
      exact ⟨w, ⟨fun hwx ↦ hz (hwx ▸ rfl), hw⟩, rfl⟩
    · rintro ⟨w, ⟨hwx, hw⟩, rfl⟩
      exact ⟨fun h ↦ hwx (hinj hw hx h), w, hw, rfl⟩
  have hsign : sign (s.carrier.image f) (f x) = sign s.carrier x := by
    unfold sign
    have : (s.carrier.image f).filter (· < f x) = (s.carrier.filter (· < x)).image f := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_image]
      constructor
      · rintro ⟨⟨w, hw, rfl⟩, hlt⟩
        exact ⟨w, ⟨hw, (lt_iff_of_injOn hf s.isChain hinj hx hw).mp hlt⟩, rfl⟩
      · rintro ⟨w, ⟨hw, hlt⟩, rfl⟩
        exact ⟨⟨w, hw, rfl⟩, (lt_iff_of_injOn hf s.isChain hinj hx hw).mpr hlt⟩
    rw [this, Finset.card_image_of_injOn (hinj.mono fun z hz ↦ (Finset.mem_filter.mp hz).1)]
  rw [himg, hsign]

open Classical in
/-- The chain-map identity when two points `a < b` of the chain have the same image: the two
faces opposite `a` and `b` cancel, and every other face is collapsed by `f`. -/
theorem sum_sign_vec_image_eq_zero (hf : Monotone f) {k : ℕ} (s : Chain α (k + 1)) {a b : α}
    (ha : a ∈ s.carrier) (hb : b ∈ s.carrier) (hab : a < b) (hfab : f a = f b) :
    ∑ x ∈ s.carrier, sign s.carrier x • vec k ((s.carrier.erase x).image f) = 0 := by
  have hcardk (x : α) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl
  have hzero (x : α) (hx : x ∈ s.carrier) (hxa : x ≠ a ∧ x ≠ b) :
      sign s.carrier x • vec k ((s.carrier.erase x).image f) = 0 := by
    rw [vec_eq_zero_of_card_ne, smul_zero]
    intro hk
    have hinj : Set.InjOn f (s.carrier.erase x : Set α) :=
      Finset.card_image_iff.mp (hk.trans (hcardk x hx).symm)
    exact hab.ne (hinj (Finset.mem_erase.mpr ⟨hxa.1.symm, ha⟩)
      (Finset.mem_erase.mpr ⟨hxa.2.symm, hb⟩) hfab)
  rw [Finset.sum_eq_add_of_mem a b ha hb hab.ne hzero,
    image_erase_eq hb hab.ne' hfab.symm, image_erase_eq ha hab.ne hfab, ← add_smul]
  by_cases hc : (s.carrier.image f).card = k
  · -- no point of `s` lies strictly between `a` and `b`
    have hbetween : ∀ c ∈ s.carrier, a < c → ¬ c < b := by
      intro c hc' hac hcb
      have hfc : f c = f a := le_antisymm (hfab ▸ hf hcb.le) (hf hac.le)
      have h1 : ((s.carrier.erase a).erase c).image f = s.carrier.image f := by
        rw [image_erase_eq (Finset.mem_erase.mpr ⟨hab.ne', hb⟩) hcb.ne'
          (hfab.symm.trans hfc.symm),
          image_erase_eq hb hab.ne' hfab.symm]
      have h2 := Finset.card_image_le (s := (s.carrier.erase a).erase c) (f := f)
      rw [h1, hc, Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hac.ne', hc'⟩),
        Finset.card_erase_of_mem ha, s.card_eq] at h2
      have h3 : 1 < s.carrier.card := Finset.one_lt_card.mpr ⟨a, ha, b, hb, hab.ne⟩
      rw [s.card_eq] at h3
      omega
    have hfilter : s.carrier.filter (· < b) = insert a (s.carrier.filter (· < a)) := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_insert]
      constructor
      · rintro ⟨hy, hyb⟩
        rcases s.isChain.total hy ha with h | h
        · rcases eq_or_lt_of_le h with h | h
          · exact Or.inl h
          · exact Or.inr ⟨hy, h⟩
        · rcases eq_or_lt_of_le h with h | h
          · exact Or.inl h.symm
          · exact absurd hyb (hbetween y hy h)
      · rintro (rfl | ⟨hy, hya⟩)
        · exact ⟨ha, hab⟩
        · exact ⟨hy, hya.trans hab⟩
    have hsign : sign s.carrier a + sign s.carrier b = 0 := by
      unfold sign
      rw [hfilter, Finset.card_insert_of_notMem (by simp), pow_succ]
      ring
    rw [hsign, zero_smul]
  · rw [vec_eq_zero_of_card_ne hc, smul_zero]

/-- A monotone map induces a chain map of the augmented chain complex of the order complex. -/
theorem boundary_comp_chainMap (hf : Monotone f) (k : ℕ) :
    boundary α k ∘ₗ chainMap f (k + 1) = chainMap f k ∘ₗ boundary α k := by
  classical
  ext s : 2
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rw [chainMap_single, boundary_single, map_sum]
  have hrhs : ∀ x ∈ s.carrier, chainMap f k (sign s.carrier x • vec k (s.carrier.erase x)) =
      sign s.carrier x • vec k ((s.carrier.erase x).image f) := by
    intro x hx
    rw [map_smul, chainMap_vec f (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl)]
  rw [Finset.sum_congr rfl hrhs]
  by_cases hinj : Set.InjOn f s.carrier
  · exact boundary_chainMap_single_of_injOn hf s hinj
  · rw [vec_eq_zero_of_card_ne, map_zero]
    · simp only [Set.InjOn, not_forall] at hinj
      obtain ⟨a, ha, b, hb, hfab, hne⟩ := hinj
      rcases s.isChain.total ha hb with h | h
      · exact (sum_sign_vec_image_eq_zero hf s ha hb (lt_of_le_of_ne h hne) hfab).symm
      · exact (sum_sign_vec_image_eq_zero hf s hb ha (lt_of_le_of_ne h (Ne.symm hne))
          hfab.symm).symm
    · intro hk
      exact hinj (Finset.card_image_iff.mp (hk.trans s.card_eq.symm))

end ChainMap

/-! ### Traces -/

section Trace

variable [Finite α]

open Classical in
/-- The trace of `chainMap f k` is the number of `k`-chains that `f` maps onto themselves. -/
theorem trace_chainMap (f : α → α) (k : ℕ) :
    LinearMap.trace ℚ (ChainSpace α k) (chainMap f k) =
      ((Finset.univ.filter fun s : Chain α k ↦ s.carrier.image f = s.carrier).card : ℚ) := by
  rw [LinearMap.trace_eq_matrix_trace ℚ Finsupp.basisSingleOne, Matrix.trace]
  simp only [Matrix.diag, LinearMap.toMatrix_apply, Finsupp.coe_basisSingleOne,
    Finsupp.basisSingleOne_repr, LinearEquiv.refl_apply, chainMap_single, vec_apply]
  rw [Finset.sum_boole]
  congr 2
  ext s
  simp [eq_comm]

/-- A monotone map sending a nonempty chain onto itself has a fixed point: the least point of the
chain. -/
theorem exists_fixedPoint_of_image_eq [DecidableEq α] {f : α → α} (hf : Monotone f)
    {s : Finset α} (hs : IsChain (· ≤ ·) (s : Set α)) (hne : s.Nonempty)
    (himg : s.image f = s) : ∃ x, f x = x := by
  obtain ⟨m, hm⟩ := exists_minimal_of_wellFoundedLT (· ∈ s) hne
  have hmin : ∀ y ∈ s, m ≤ y := by
    intro y hy
    rcases hs.total hm.prop hy with h | h
    · exact h
    · exact hm.2 hy h
  refine ⟨m, le_antisymm ?_ (hmin _ (himg ▸ Finset.mem_image_of_mem f hm.prop))⟩
  have hm' : m ∈ s.image f := himg.symm ▸ hm.prop
  obtain ⟨x, hx, hfx⟩ := Finset.mem_image.mp hm'
  calc f m ≤ f x := hf (hmin x hx)
    _ = m := hfx

/-- Without fixed points, the trace of the chain map vanishes in every positive degree. -/
theorem trace_chainMap_eq_zero {f : α → α} (hf : Monotone f) (hfix : ∀ x, f x ≠ x) (k : ℕ) :
    LinearMap.trace ℚ (ChainSpace α (k + 1)) (chainMap f (k + 1)) = 0 := by
  classical
  rw [trace_chainMap]
  norm_cast
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro s _ himg
  have hne : s.carrier.Nonempty := by
    rw [← Finset.card_pos, s.card_eq]
    exact k.succ_pos
  obtain ⟨x, hx⟩ := exists_fixedPoint_of_image_eq hf s.isChain hne (by convert himg)
  exact hfix x hx

/-- The trace of the chain map in degree `0` is `1`. -/
theorem trace_chainMap_zero (f : α → α) :
    LinearMap.trace ℚ (ChainSpace α 0) (chainMap f 0) = 1 := by
  classical
  rw [trace_chainMap]
  norm_cast
  rw [Finset.card_eq_one]
  refine ⟨default, ?_⟩
  ext s
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
  constructor
  · exact fun _ ↦ Subsingleton.elim _ _
  · rintro rfl
    have : (default : Chain α 0).carrier = ∅ := Finset.card_eq_zero.mp (default : Chain α 0).card_eq
    convert (Finset.image_empty f).trans this.symm

end Trace

/-! ### The fixed-point theorem -/

/-- A partial order is *rationally acyclic* if the augmented rational chain complex of its order
complex is exact: the augmentation `ChainSpace α 1 → ChainSpace α 0` is surjective (the order is
nonempty) and every cycle is a boundary. Equivalently, the order complex is nonempty and its
reduced rational homology vanishes. -/
structure OrderComplexAcyclic (α : Type*) [PartialOrder α] : Prop where
  /-- The augmentation is surjective: the partial order is nonempty. -/
  surjective_boundary_zero : Function.Surjective (boundary α 0)
  /-- Every cycle is a boundary. -/
  ker_le_range : ∀ k, LinearMap.ker (boundary α k) ≤ LinearMap.range (boundary α (k + 1))

/-- A contracting homotopy of the augmented chain complex, maps `h k : ChainSpace α k →
ChainSpace α (k + 1)` with `∂ ∘ h + h ∘ ∂ = id`, certifies that the order complex is rationally
acyclic. -/
theorem OrderComplexAcyclic.of_homotopy (h : ∀ k, ChainSpace α k →ₗ[ℚ] ChainSpace α (k + 1))
    (h₀ : boundary α 0 ∘ₗ h 0 = LinearMap.id)
    (hsucc : ∀ k, boundary α (k + 1) ∘ₗ h (k + 1) + h k ∘ₗ boundary α k = LinearMap.id) :
    OrderComplexAcyclic α where
  surjective_boundary_zero y := ⟨h 0 y, congr($h₀ y)⟩
  ker_le_range k x hx := by
    refine ⟨h (k + 1) x, ?_⟩
    have := congr($(hsucc k) x)
    rw [LinearMap.mem_ker] at hx
    simpa [hx] using this

/-- There are no chains with more points than the partial order. -/
theorem isEmpty_chain_of_lt [Fintype α] {k : ℕ} (hk : Fintype.card α < k) :
    IsEmpty (Chain α k) :=
  ⟨fun s ↦ absurd (s.card_eq ▸ Finset.card_le_univ s.carrier) (not_le_of_gt hk)⟩

/-- **Lefschetz fixed-point theorem for finite partial orders** (Baclawski–Björner): every
monotone self-map of a finite partial order whose order complex is rationally acyclic has a fixed
point. -/
theorem exists_fixedPoint_of_orderComplexAcyclic [Finite α] (h : OrderComplexAcyclic α)
    {f : α → α} (hf : Monotone f) : ∃ x, f x = x := by
  by_contra hno
  simp only [not_exists] at hno
  have := Fintype.ofFinite α
  have : Subsingleton (ChainSpace α (Fintype.card α + 1)) := by
    have := isEmpty_chain_of_lt (α := α) (Nat.lt_succ_self (Fintype.card α))
    infer_instance
  have hsum := sum_alternating_trace_eq_zero (V := ChainSpace α) (boundary α)
    h.surjective_boundary_zero h.ker_le_range boundary_comp_boundary (chainMap f)
    (boundary_comp_chainMap hf) (Fintype.card α + 1) this
  rw [Finset.sum_range_succ'] at hsum
  simp only [trace_chainMap_eq_zero hf hno, mul_zero, Finset.sum_const_zero, zero_add,
    trace_chainMap_zero, pow_zero, mul_one] at hsum
  exact one_ne_zero hsum

end TopologyByExample.Lefschetz
