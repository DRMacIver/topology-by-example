/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Points
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Tame families of spaces

A family of spaces on `ω₁` with decreasing sequences of closed sets is *tame* if it has the
topological properties which we use to show that the poset of promises is proper. The spaces are
regular, every sequence in a finite product has a cluster point, the closed subsets of finite
products have countable local pi-bases, and the closed sets of the sequence have countable
pi-bases. If the closure of the basic open set `B k` meets the closed set with the limit number
`ζ k` inside an open set `O`, for almost all natural numbers `k`, then this holds for smaller
numbers `r k < ζ k` and a slightly larger open set, where `r` does not depend on `O`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K b d e i o p s t v w x y z β γ θ : ZFSet.{u}}

/-- The functions from `v` to `ω₁`. They are used as tuples of points and as boxes. -/
def tuples (V : Set ZFSet.{u}) [TransitiveModel V] (X v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (ZFSet.IsFunc v (aleph1In V)) (boxes V X)

/-- At the index `i`, each point of the closed set with number `z` outside the basic set with number
`γ` has a neighbourhood disjoint from the basic set with number `β`. -/
def InsideAt (V : Set ZFSet.{u}) [TransitiveModel V] (U A i β z γ : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, At A i z x → ¬ At U i γ x →
    ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → ¬ At U i β y

/-- At each index the closure of the box `b` meets the closed set with number `z` inside the
box `e`. -/
def Inside (V : Set ZFSet.{u}) [TransitiveModel V] (X U A b z e : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ β ∈ aleph1In V, ∀ γ ∈ aleph1In V, ZFSet.pair i β ∈ b → ZFSet.pair i γ ∈ e →
    InsideAt V U A i β z γ

/-- A nonempty set of ordinals without a greatest element. -/
def Lim (z : ZFSet.{u}) : Prop := ∅ ∈ z ∧ ∀ γ ∈ z, ∃ β ∈ z, γ ∈ β

/-- The topological properties used in the proof of properness. -/
structure Tame (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : Prop
    extends Spaces V X U A where
  /-- The closed set with number `0` is the whole space. -/
  zero : ∀ i ∈ X, ∀ x ∈ aleph1In V, At A i ∅ x
  /-- Different indices belong to different spaces or closed sets. -/
  ext : ∀ i ∈ X, ∀ j ∈ X, (∀ γ ∈ aleph1In V, ∀ x ∈ aleph1In V,
    (At U i γ x ↔ At U j γ x) ∧ (At A i γ x ↔ At A j γ x)) → i = j
  /-- The spaces are regular. -/
  regular : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x →
    ∃ β ∈ aleph1In V, At U i β x ∧ InsideAt V U A i β ∅ γ
  /-- Sequences in finite products have cluster points. -/
  cluster : ∀ v ∈ b3FinSubsetsIn V X, ∀ N ∈ V, IsInfiniteSubOmega N → ∀ s ∈ V,
    ZFSet.IsFunc N (tuples V X v) s → ∃ t ∈ tuples V X v, ∀ o ∈ tuples V X v,
      Within V X U t ∅ o → ∀ n ∈ ZFSet.omega, ∃ k ∈ N, n ∈ k ∧ Within V X U (apply s k) ∅ o
  /-- Closed subsets of finite products have countable local pi-bases. -/
  local_pibase : ∀ v ∈ b3FinSubsetsIn V X, ∀ L ∈ V, L ⊆ tuples V X v →
    (∀ t ∈ tuples V X v, t ∉ L → ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧
      ∀ s ∈ L, ¬ Within V X U s ∅ o) →
    ∀ t ∈ L, ∃ P ∈ V, P ⊆ tuples V X v ∧ IsCountableIn V P ∧
      (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧
      ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p →
        Within V X U s ∅ o
  /-- The products of the closed sets with one number have countable pi-bases. -/
  pibase : ∀ v ∈ b3FinSubsetsIn V X, ∀ z ∈ aleph1In V, ∃ E ∈ V,
    E ⊆ ZFSet.prod ZFSet.omega (boxes V X) ∧
      (∀ n ∈ ZFSet.omega, ∀ b ∈ boxes V X, ∀ d ∈ boxes V X, ZFSet.pair n b ∈ E →
        ZFSet.pair n d ∈ E → b = d) ∧
      ∀ o ∈ tuples V X v, Meets V X U A z o → ∃ n ∈ ZFSet.omega, ∃ b ∈ tuples V X v,
        ZFSet.pair n b ∈ E ∧ Meets V X U A z b ∧ Inside V X U A b z o
  /-- For a sequence of boxes and of limit numbers, smaller numbers can be chosen uniformly. -/
  uniform : ∀ v ∈ b3FinSubsetsIn V X, ∀ N ∈ V, IsInfiniteSubOmega N → ∀ ζ ∈ V,
    ZFSet.IsFunc N (aleph1In V) ζ → (∀ k ∈ N, Lim (apply ζ k)) → ∀ s ∈ V,
      ZFSet.IsFunc N (tuples V X v) s → ∃ r ∈ V, ZFSet.IsFunc N (aleph1In V) r ∧
        (∀ k ∈ N, apply r k ∈ apply ζ k) ∧ ∀ o ∈ tuples V X v, ∀ e ∈ boxes V X,
          Inside V X U A o ∅ e → ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k →
            Inside V X U A (apply s k) (apply ζ k) o → Inside V X U A (apply s k) (apply r k) e
  /-- Late points belong to uncountably many boxes of each promise. -/
  safe : Safe V X U A

/-! ### Tuples -/

theorem mem_tuples : b ∈ tuples V X v ↔ b ∈ boxes V X ∧ ZFSet.IsFunc v (aleph1In V) b :=
  ZFSet.mem_sep

theorem tuples_mem (hX : X ∈ V) (hv : v ∈ V) : tuples V X v ∈ V := by
  have h := aleph1In_mem (M := V)
  exact sep_mem_of_definable (by zfdef) (boxes_mem hX)

theorem mem_of_func {B C f : ZFSet.{u}} (hf : ZFSet.IsFunc B C f) (hx : x ∈ B) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

theorem pair_mem_func {B C f : ZFSet.{u}} (hf : ZFSet.IsFunc B C f) :
    ZFSet.pair x y ∈ f ↔ x ∈ B ∧ y = apply f x :=
  ⟨fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hf.1 h)).1,
    (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm⟩, fun ⟨h, he⟩ ↦ he ▸ mem_of_func hf h⟩

theorem pair_mem_tuple (hb : b ∈ tuples V X v) :
    ZFSet.pair i γ ∈ b ↔ i ∈ v ∧ γ = apply b i :=
  pair_mem_func (mem_tuples.mp hb).2

theorem tuple_apply_mem (hb : b ∈ tuples V X v) (hi : i ∈ v) : apply b i ∈ aleph1In V :=
  apply_mem_codomain (mem_tuples.mp hb).2 hi

theorem fin_sub (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X) : v ⊆ X :=
  ((mem_finSubsetsIn_iff hX).mp hv).1

theorem fin_mem (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X) : v ∈ V :=
  trans (b3FinSubsetsIn_mem hX) hv

/-- Tuples can be given by their values. -/
theorem exists_tuple (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ v, ∃ γ ∈ aleph1In V, P i γ) : ∃ b ∈ tuples V X v, ∀ i ∈ v, P i (apply b i) := by
  classical
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  choose! f hf hP using h
  obtain ⟨b, hb, hm⟩ := CccPrecaliber.exists_finite_mem (M := V) (cells_mem hX)
    (hvf.toFinset.image fun i ↦ ZFSet.pair i (f i)) fun e he ↦ by
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp he
      have hi := hvf.mem_toFinset.mp hi
      exact ZFSet.pair_mem_prod.mpr ⟨hvX hi, hf i hi⟩
  have hm' {i γ} : ZFSet.pair i γ ∈ b ↔ i ∈ v ∧ γ = f i := by
    rw [hm, Finset.mem_image]
    constructor
    · rintro ⟨j, hj, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hvf.mem_toFinset.mp hj, rfl⟩
    · rintro ⟨hi, rfl⟩
      exact ⟨i, hvf.mem_toFinset.mpr hi, rfl⟩
  have hbf : ZFSet.IsFunc v (aleph1In V) b := by
    refine ⟨fun e he ↦ ?_, fun i hi ↦ ⟨f i, hm'.mpr ⟨hi, rfl⟩, fun y hy ↦ (hm'.mp hy).2⟩⟩
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ((hm e).mp he)
    have hi := hvf.mem_toFinset.mp hi
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hf i hi⟩
  refine ⟨b, mem_tuples.mpr ⟨hb, hbf⟩, fun i hi ↦ ?_⟩
  rw [(hm'.mp (mem_of_func hbf hi)).2]
  exact hP i hi

theorem within_iff (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X) (hw : w ⊆ v)
    (ht : t ∈ tuples V X v) (hb : b ∈ tuples V X w) :
    Within V X U t ∅ b ↔ ∀ i ∈ w, At U i (apply b i) (apply t i) := by
  constructor
  · exact fun h i hi ↦ h i (fin_sub hX hv (hw hi)) _ (tuple_apply_mem ht (hw hi))
      ((pair_mem_tuple ht).mpr ⟨hw hi, rfl⟩) (ZFSet.notMem_empty _) _ (tuple_apply_mem hb hi)
      ((pair_mem_tuple hb).mpr ⟨hi, rfl⟩)
  · intro h i _ x _ hx _ γ _ hγ
    obtain ⟨-, rfl⟩ := (pair_mem_tuple ht).mp hx
    obtain ⟨hi, rfl⟩ := (pair_mem_tuple hb).mp hγ
    exact h i hi

theorem inside_iff (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X)
    (hb : b ∈ tuples V X v) (he : e ∈ tuples V X v) :
    Inside V X U A b z e ↔ ∀ i ∈ v, InsideAt V U A i (apply b i) z (apply e i) := by
  constructor
  · exact fun h i hi ↦ h i (fin_sub hX hv hi) _ (tuple_apply_mem hb hi) _ (tuple_apply_mem he hi)
      ((pair_mem_tuple hb).mpr ⟨hi, rfl⟩) ((pair_mem_tuple he).mpr ⟨hi, rfl⟩)
  · intro h i _ β _ γ _ hβ hγ
    obtain ⟨hi, rfl⟩ := (pair_mem_tuple hb).mp hβ
    obtain ⟨-, rfl⟩ := (pair_mem_tuple he).mp hγ
    exact h i hi

theorem meets_iff (hX : X ∈ V) (hv : v ∈ b3FinSubsetsIn V X) (hb : b ∈ tuples V X v) :
    Meets V X U A z b ↔ ∀ i ∈ v, ∃ x ∈ aleph1In V, At A i z x ∧ At U i (apply b i) x := by
  constructor
  · exact fun h i hi ↦ h i (fin_sub hX hv hi) _ (tuple_apply_mem hb hi)
      ((pair_mem_tuple hb).mpr ⟨hi, rfl⟩)
  · intro h i _ γ _ hγ
    obtain ⟨hi, rfl⟩ := (pair_mem_tuple hb).mp hγ
    exact h i hi

/-- Points of a basic set belong to each set which contains its closure. -/
theorem InsideAt.at (h : InsideAt V U A i β z γ) (hx : x ∈ aleph1In V) (hA : At A i z x)
    (hU : At U i β x) : At U i γ x := by
  by_contra hn
  obtain ⟨η, -, h1, h2⟩ := h x hx hA hn
  exact h2 x hx h1 hU

/-- The outer basic set can be enlarged. -/
theorem InsideAt.mono {γ' : ZFSet.{u}} (h : InsideAt V U A i β z γ)
    (hγ : ∀ x ∈ aleph1In V, At U i γ x → At U i γ' x) : InsideAt V U A i β z γ' :=
  fun x hx hA hn ↦ h x hx hA fun h' ↦ hn (hγ x hx h')

namespace Tame

variable (S : Tame V X U A)

include S

theorem insideAt_anti {y : ZFSet.{u}} (hi : i ∈ X) (hz : z ∈ aleph1In V) (hy : y ∈ aleph1In V)
    (hyz : y ⊆ z) (h : InsideAt V U A i β y γ) : InsideAt V U A i β z γ :=
  fun x hx hA ↦ h x hx (S.closed_le hi hz hyz hy hx hA)

theorem inside_anti {y : ZFSet.{u}} (hz : z ∈ aleph1In V) (hy : y ∈ aleph1In V)
    (hyz : y ⊆ z) (h : Inside V X U A b y e) : Inside V X U A b z e :=
  fun i hi β hβ γ hγ h1 h2 ↦ S.insideAt_anti hi hz hy hyz (h i hi β hβ γ hγ h1 h2)

omit S in
theorem definable_inside (S : Spaces V X U A) : Definable3 V (Inside V X U A) := by
  have h1 := S.index_mem
  have h2 := S.open_mem
  have h3 := S.closed_mem
  have h4 := aleph1In_mem (M := V)
  unfold Inside InsideAt At
  zfdef

end Tame

end TopologyByExample.Forcing.SpacePromise
