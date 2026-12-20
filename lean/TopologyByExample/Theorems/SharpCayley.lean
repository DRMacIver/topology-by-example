/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MeasurableExamples
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Order.Sum.Order

/-!
# Arbitrarily large uniquely homogeneous spaces

Take two copies of a well-order without a last element. Join the clique on the
first copy to the independent second copy according to the order. This rigid
graph is recovered on the immediate successors of every point of a Cayley
order by asking whether two successors have a common immediate successor.
Consequently every homeomorphism preserves each generator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SharpCayley

variable {I : Type} [LinearOrder I]

private abbrev V (I : Type) := I ⊕ I

private def edge : V I → V I → Prop
  | .inl _, .inl _ => True
  | .inl i, .inr j => i ≤ j
  | .inr i, .inl j => j ≤ i
  | .inr i, .inr j => i = j

private theorem edge_symm {i j : V I} (h : edge i j) : edge j i := by
  cases i <;> cases j <;> simp_all [edge]

private def fork (v : V I) : Prop := ∃ w z, edge v w ∧ edge v z ∧ ¬edge w z

private theorem fork_left [NoMaxOrder I] (i : I) : fork (.inl i) := by
  obtain ⟨j, hj⟩ := exists_gt i
  exact ⟨.inl j, .inr i, trivial, le_rfl, hj.not_ge⟩

private theorem no_fork_right (i : I) : ¬fork (.inr i) := by
  rintro ⟨a | a, b | b, ha, hb, hn⟩ <;> simp [edge] at * <;> grind

private theorem edge_rigid [NoMaxOrder I] [WellFoundedLT I]
    (e : V I ≃ V I) (h : ∀ i j, edge (e i) (e j) ↔ edge i j) (v : V I) : e v = v := by
  have hf (x : V I) : fork (e x) ↔ fork x := by
    constructor
    · rintro ⟨w, z, hw, hz, hn⟩
      obtain ⟨i, rfl⟩ := e.surjective w
      obtain ⟨j, rfl⟩ := e.surjective z
      exact ⟨i, j, (h _ _).mp hw, (h _ _).mp hz, mt (h _ _).mpr hn⟩
    · rintro ⟨i, j, hi, hj, hn⟩
      exact ⟨e i, e j, (h _ _).mpr hi, (h _ _).mpr hj, mt (h _ _).mp hn⟩
  have hl (i : I) : ∃ j, e (.inl i) = .inl j := by
    have hi := (hf _).mpr (fork_left i)
    cases hx : e (.inl i) with
    | inl j => exact ⟨j, rfl⟩
    | inr j => exact (no_fork_right j (hx ▸ hi)).elim
  choose f he using hl
  have hs : Function.Surjective f := by
    intro i
    obtain ⟨j | j, hj⟩ := e.surjective (.inl i)
    · exact ⟨j, Sum.inl.inj ((he j).symm.trans hj)⟩
    · exact (no_fork_right j ((hf _).mp (hj.symm ▸ fork_left i))).elim
  have hm (i j : I) : f i ≤ f j ↔ i ≤ j := by
    have eq (a b : I) : a ≤ b ↔ ∀ z, edge (.inl b) z → edge (.inl a) z := by
      refine ⟨fun hab z hz ↦ ?_, fun hh ↦ hh (.inr b) le_rfl⟩
      cases z with
      | inl c => trivial
      | inr c => exact hab.trans hz
    rw [eq, ← he, ← he, e.surjective.forall]
    simp only [h]
    exact (eq _ _).symm
  have fix (i : I) : f i = i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      apply le_antisymm
      · obtain ⟨j, hj⟩ := hs i
        by_contra! hi
        have hj' : j < i := lt_of_not_ge fun hij ↦ hi.not_ge ((hm _ _).mpr hij |>.trans hj.le)
        exact hj'.ne ((ih j hj').symm.trans hj)
      · by_contra! hi
        have := (hm i (f i)).mp (ih (f i) hi).symm.le
        exact hi.not_ge this
  have left (i : I) : e (.inl i) = .inl i := (he i).trans (congrArg _ (fix i))
  cases v with
  | inl i => exact left i
  | inr i =>
    cases hx : e (.inr i) with
    | inl j => exact (Sum.inr_ne_inl (e.injective (hx.trans (left j).symm))).elim
    | inr j =>
      have hm' (k : I) : k ≤ j ↔ k ≤ i := by
        simpa only [left, hx, edge] using h (.inl k) (.inr i)
      exact congrArg Sum.inr (le_antisymm ((hm' j).mp le_rfl) ((hm' i).mpr le_rfl))

private abbrev State (I : Type) := ℤ × (V I → ℤ) × (V I → ℤ)

private def bump (i k : V I) : ℤ := if i = k then 1 else 0

open scoped Classical in
private noncomputable def shear (i k : V I) (a : ℤ) : ℤ := if edge i k then 0 else a

private theorem shear_add (i j k : V I) (h : edge i j) (a : ℤ) :
    shear i k (a + bump j k) = shear i k a := by
  by_cases hj : j = k
  · subst k
    simp [shear, h]
  · simp [bump, hj]

private noncomputable def step (i : V I) : Equiv.Perm (State I) where
  toFun p := (p.1 + 1, fun k ↦ p.2.1 k + bump i k, fun k ↦ p.2.2 k + shear i k (p.2.1 k))
  invFun p := (p.1 - 1, fun k ↦ p.2.1 k - bump i k,
    fun k ↦ p.2.2 k - shear i k (p.2.1 k - bump i k))
  left_inv p := by simp
  right_inv p := by simp

private theorem step_inj : Function.Injective (step (I := I)) := by
  intro i j h
  have he := congrArg (fun f : Equiv.Perm (State I) ↦ (f 0).2.1 i) h
  by_contra hn
  change (0 : ℤ) + bump i i = 0 + bump j i at he
  simp [bump, Ne.symm hn] at he

private theorem commute_step {i j : V I} (h : edge i j) :
    step j * step i = step i * step j := by
  ext p k
  · rfl
  · exact add_right_comm _ _ _
  · change p.2.2 k + shear i k (p.2.1 k) + shear j k (p.2.1 k + bump i k) =
      p.2.2 k + shear j k (p.2.1 k) + shear i k (p.2.1 k + bump j k)
    rw [shear_add _ _ _ h, shear_add _ _ _ (edge_symm h), add_right_comm]

private theorem edge_of_square {i j k l : V I} (h : step k * step i = step l * step j) :
    edge i j := by
  by_contra hn
  have hij : i ≠ j := by
    rintro rfl
    cases i <;> simp [edge] at hn
  have hk : k = j := by
    have he := congrArg (fun f : Equiv.Perm (State I) ↦ (f 0).2.1 j) h
    change (0 : ℤ) + bump i j + bump k j = 0 + bump j j + bump l j at he
    by_contra hh
    simp [bump, hij, hh] at he
    split at he <;> omega
  subst k
  have he := congrArg (fun f : Equiv.Perm (State I) ↦ (f 0).2.2 i) h
  change 0 + shear i i 0 + shear j i (0 + bump i i) =
    0 + shear j i 0 + shear l i (0 + bump j i) at he
  simp [shear, bump, hij.symm, mt edge_symm hn] at he

private noncomputable abbrev Point (I : Type) [LinearOrder I] :=
  ↥(Subgroup.closure (range (step (I := I))))

private noncomputable def gen (i : V I) : Point I :=
  ⟨step i, Subgroup.subset_closure (mem_range_self i)⟩

private theorem gen_inj : Function.Injective (gen (I := I)) :=
  fun _ _ h ↦ step_inj (congrArg Subtype.val h)

private def ht (x : Point I) : ℤ := (x.val 0).1

private theorem ht_gen (i : V I) (x : Point I) : ht (gen i * x) = ht x + 1 := rfl

private instance pointTopology : TopologicalSpace (Point I) where
  IsOpen s := ∀ x ∈ s, ∀ i, gen i * x ∈ s
  isOpen_univ := fun _ _ _ ↦ trivial
  isOpen_inter _ _ hs ht := fun x hx i ↦ ⟨hs x hx.1 i, ht x hx.2 i⟩
  isOpen_sUnion s hs := by
    intro x hx i
    obtain ⟨t, ht, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨t, ht, hs _ ht x hx i⟩

private def reaches (x y : Point I) : Prop := ∀ s : Set (Point I), IsOpen s → x ∈ s → y ∈ s

private theorem reaches_gen (x : Point I) (i : V I) : reaches x (gen i * x) :=
  fun _ hs hx ↦ hs _ hx i

private theorem reaches_ht {x y : Point I} (h : reaches x y) : x = y ∨ ht x < ht y := by
  refine h {z | x = z ∨ ht x < ht z} ?_ (Or.inl rfl)
  intro z hz i
  right
  rw [ht_gen]
  rcases hz with rfl | hz <;> omega

private def nextTo (x y : Point I) : Prop :=
  reaches x y ∧ x ≠ y ∧ ∀ z, reaches x z → reaches z y → x = z ∨ z = y

private theorem nextTo_iff {x y : Point I} : nextTo x y ↔ ∃ i, gen i * x = y := by
  have ne (i : V I) : x ≠ gen i * x := by
    intro hx
    have := congrArg ht hx
    rw [ht_gen] at this
    omega
  constructor
  · rintro ⟨h, hx, hm⟩
    have hs : IsOpen {z | x = z ∨ ∃ i, reaches (gen i * x) z} := by
      intro z hz j
      right
      rcases hz with rfl | ⟨i, hi⟩
      · exact ⟨j, fun _ _ ha ↦ ha⟩
      · exact ⟨i, fun s ho ha ↦ ho _ (hi s ho ha) j⟩
    obtain ⟨i, hi⟩ := (show x = y ∨ ∃ i, reaches (gen i * x) y from
      h _ hs (Or.inl rfl)).resolve_left hx
    exact ⟨i, (hm _ (reaches_gen x i) hi).resolve_left (ne i)⟩
  · rintro ⟨i, rfl⟩
    refine ⟨reaches_gen x i, ne i, fun z hx hz ↦ ?_⟩
    rcases reaches_ht hx with h | h
    · exact .inl h
    right
    exact (reaches_ht hz).resolve_right (by rw [ht_gen]; omega)

private theorem map_reaches (e : Point I ≃ₜ Point I) {x y} (h : reaches x y) :
    reaches (e x) (e y) := fun _ ho hx ↦ h _ (ho.preimage e.continuous) hx

private theorem map_next (e : Point I ≃ₜ Point I) {x y} (h : nextTo x y) :
    nextTo (e x) (e y) := by
  refine ⟨map_reaches e h.1, e.injective.ne h.2.1, fun z hx hz ↦ ?_⟩
  obtain ⟨z, rfl⟩ := e.surjective z
  have he := h.2.2 z (by simpa using map_reaches e.symm hx)
    (by simpa using map_reaches e.symm hz)
  exact he.imp (congrArg e) (congrArg e)

private theorem square (x : Point I) (i j : V I) :
    (∃ z, nextTo (gen i * x) z ∧ nextTo (gen j * x) z) ↔ edge i j := by
  simp only [nextTo_iff]
  constructor
  · rintro ⟨_, ⟨k, rfl⟩, ⟨l, hl⟩⟩
    rw [← mul_assoc, ← mul_assoc, mul_right_cancel_iff] at hl
    exact edge_of_square (congrArg Subtype.val hl.symm)
  · intro h
    refine ⟨_, ⟨j, rfl⟩, ⟨i, ?_⟩⟩
    rw [← mul_assoc, ← mul_assoc]
    exact congrArg (· * x) (Subtype.ext (commute_step h).symm)

private theorem map_gen [NoMaxOrder I] [WellFoundedLT I] (e : Point I ≃ₜ Point I)
    (x : Point I) (i : V I) : e (gen i * x) = gen i * e x := by
  have ex (j : V I) : ∃ k, gen k * e x = e (gen j * x) :=
    nextTo_iff.mp (map_next e (nextTo_iff.mpr ⟨j, rfl⟩))
  choose f hf using ex
  have hb : Function.Bijective f := by
    constructor
    · intro j k h
      exact gen_inj (mul_right_cancel (e.injective (by rw [← hf, ← hf, h])))
    · intro j
      have hn := map_next e.symm ((nextTo_iff (x := e x)).mpr ⟨j, rfl⟩)
      rw [e.symm_apply_apply] at hn
      obtain ⟨k, hk⟩ := nextTo_iff.mp hn
      exact ⟨k, gen_inj (mul_right_cancel ((hf k).trans (by rw [hk, e.apply_symm_apply])))⟩
  have he (a b : V I) : edge (f a) (f b) ↔ edge a b := by
    rw [← square (e x), ← square x, hf, hf]
    constructor
    · rintro ⟨z, hz, hz'⟩
      exact ⟨e.symm z, by simpa using map_next e.symm hz,
        by simpa using map_next e.symm hz'⟩
    · rintro ⟨z, hz, hz'⟩
      exact ⟨e z, map_next e hz, map_next e hz'⟩
  have hi : f i = i := edge_rigid (Equiv.ofBijective f hb) he i
  rw [← hf, hi]

private theorem translate [NoMaxOrder I] [WellFoundedLT I] (e : Point I ≃ₜ Point I)
    (x : Point I) : e x = x * e 1 := by
  obtain ⟨x, hx⟩ := x
  induction hx using Subgroup.closure_induction_left with
  | one => exact (one_mul _).symm
  | mul_left g hg x hx ih =>
    obtain ⟨i, rfl⟩ := hg
    change e (gen i * ⟨x, hx⟩) = gen i * ⟨x, hx⟩ * e 1
    rw [map_gen, ih, mul_assoc]
  | inv_mul_cancel g hg x hx ih =>
    obtain ⟨i, rfl⟩ := hg
    change e ((gen i)⁻¹ * ⟨x, hx⟩) = (gen i)⁻¹ * ⟨x, hx⟩ * e 1
    apply mul_left_cancel (a := gen i)
    rw [← map_gen, mul_inv_cancel_left, ih, ← mul_assoc, mul_inv_cancel_left]

private theorem sharp [NoMaxOrder I] [WellFoundedLT I] : UniquelyHomogeneousSpace (Point I) := by
  have hc (a : Point I) : Continuous (fun t ↦ t * a) := by
    refine continuous_def.mpr fun s hs ↦ ?_
    intro x hx i
    change gen i * x * a ∈ s
    rw [mul_assoc]
    exact hs _ hx i
  constructor
  intro x y
  let a := x⁻¹ * y
  let e : Point I ≃ₜ Point I :=
    { Equiv.mulRight a with
      continuous_toFun := hc a
      continuous_invFun := hc a⁻¹ }
  refine ⟨e, show x * (x⁻¹ * y) = y from mul_inv_cancel_left _ _, ?_⟩
  intro f hf
  have he : f 1 = a := by rw [translate f x] at hf; exact (eq_inv_mul_iff_mul_eq.mpr hf)
  exact Homeomorph.ext fun z ↦ (translate f z).trans (congrArg (z * ·) he)

open BelowMeasurable

/-- A uniquely homogeneous space at least as large as the given set. -/
theorem exists_large (A : Type) :
    ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧ Nonempty (A ↪ X) := by
  classical
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT A := ⟨(IsWellOrder.wf (α := A) (r := WellOrderingRel)).apply⟩
  refine ⟨Point (A ⊕ₗ ℕ), inferInstance, sharp, ⟨⟨fun a ↦ gen (.inl (toLex (.inl a))), ?_⟩⟩⟩
  exact fun _ _ he ↦ Sum.inl.inj (toLex.injective (Sum.inl.inj (gen_inj he)))

/-- A measurable cardinal gives a uniquely homogeneous space failing the size bound. -/
theorem exists_not_below (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧ ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  obtain ⟨X, t, hx, ⟨e⟩⟩ := exists_large A
  exact ⟨X, t, hx, fun hb ↦ hA.not_below (of_injective e.injective hb)⟩

end TopologyByExample.SharpCayley
