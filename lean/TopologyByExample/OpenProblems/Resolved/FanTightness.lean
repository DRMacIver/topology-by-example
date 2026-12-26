/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Operators.CorePowerTransfers

/-!
# Reflection of separation and tightness of powers of the cofinite fan

A system assigns to each member of an index set `L` finitely many points of the plane `L × L`.
A set of members is separated when some subset of the plane has finite sections and contains a
point of each of those members. If separation reflects to subsystems of some size `κ < 𝔠`, then the
countable power of the real cofinite fan has tightness at most `κ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

/-- Some set with finite sections contains one of the first `n` points of each member of `B`. -/
def Separated {L : Type} (T : L → ℕ → L × L) (n : ℕ) (B : Set L) : Prop :=
  ∃ Z : Set (L × L), (∀ y, {x | (x, y) ∈ Z}.Finite) ∧ ∀ i ∈ B, ∃ k < n, T i k ∈ Z

/-- Separation of systems of points indexed by a set of size at least the continuum reflects to
subsystems of some infinite size below the continuum. -/
def SeparationReflects : Prop :=
  ∃ κ : Cardinal.{0}, ℵ₀ ≤ κ ∧ κ < 𝔠 ∧ ∃ L : Type, 𝔠 ≤ #L ∧ ∀ (n : ℕ) (T : L → ℕ → L × L),
    (∀ B : Set L, #B ≤ κ → Separated T n B) → Separated T n univ

open CorePowerTransfers CorePowerTransfers.RealCofiniteFan

private theorem eq_vertex_or (p : RealCofiniteFan) : p = vertex ∨ ∃ u y, p = pt u y := by
  cases p with
  | vertex => exact .inl rfl
  | pt u y => exact .inr ⟨u, y, rfl⟩

/-- A box of open neighbourhoods of the first `n` coordinates of `x` meets `B`. -/
private def Near (x : ℕ → RealCofiniteFan) (n : ℕ) (B : Set (ℕ → RealCofiniteFan)) : Prop :=
  ∀ V : ℕ → Set RealCofiniteFan, (∀ k, IsOpen (V k) ∧ x k ∈ V k) → ∃ b ∈ B, ∀ k < n, b k ∈ V k

private theorem near_of_mem_closure {x : ℕ → RealCofiniteFan} {A : Set (ℕ → RealCofiniteFan)}
    (h : x ∈ closure A) (n : ℕ) : Near x n A := by
  intro V hV
  have ho : IsOpen ((Iio n).pi V) := isOpen_set_pi (finite_Iio n) fun k _ ↦ (hV k).1
  obtain ⟨b, hb, hbA⟩ := mem_closure_iff.mp h _ ho fun k _ ↦ (hV k).2
  exact ⟨b, hbA, hb⟩

private theorem mem_closure_of_near {x : ℕ → RealCofiniteFan} {B : Set (ℕ → RealCofiniteFan)}
    (h : ∀ n, Near x n B) : x ∈ closure B := by
  classical
  refine mem_closure_iff.mpr fun o ho hx ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp ho x hx
  obtain ⟨b, hb, hbu⟩ := h (I.sup id + 1) (fun k ↦ if k ∈ I then u k else univ) fun k ↦ by
    by_cases hk : k ∈ I
    · simpa only [hk, ↓reduceIte] using hu k hk
    · simp only [hk, ↓reduceIte, isOpen_univ, mem_univ, and_self]
  refine ⟨b, hsub fun k hk ↦ ?_, hb⟩
  have := hbu k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
  simpa only [Finset.mem_coe.mp hk, ↓reduceIte] using this

private theorem exists_small_near {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {L : Type} (hL : 𝔠 ≤ #L) {n : ℕ}
    (hrefl : ∀ T : L → ℕ → L × L, (∀ B : Set L, #B ≤ κ → Separated T n B) → Separated T n univ)
    {x : ℕ → RealCofiniteFan} {A : Set (ℕ → RealCofiniteFan)} (hA : Near x n A)
    (hc : #A ≤ 𝔠) : ∃ B ⊆ A, #B ≤ κ ∧ Near x n B := by
  classical
  by_cases hex : ∃ a ∈ A, ∀ k < n, a k = x k
  · obtain ⟨a, ha, hax⟩ := hex
    refine ⟨{a}, singleton_subset_iff.mpr ha, ?_, fun V hV ↦ ⟨a, rfl, fun k hk ↦ ?_⟩⟩
    · rw [mk_singleton]
      exact one_le_aleph0.trans hκ
    · rw [hax k hk]
      exact (hV k).2
  by_contra hno
  push Not at hex hno
  let A' := {a | a ∈ A ∧ ∀ k < n, x k ≠ vertex → a k = x k}
  have hbox (k : ℕ) (W : Set RealCofiniteFan) (hW : IsOpen W) (hv : vertex ∈ W) :
      IsOpen (if x k = vertex then W else {x k}) ∧
        x k ∈ (if x k = vertex then W else {x k}) := by
    by_cases hk : x k = vertex
    · simp only [hk, ↓reduceIte]
      exact ⟨hW, hv⟩
    · simp only [hk, ↓reduceIte, mem_singleton_iff, and_true]
      obtain ⟨u, y, he⟩ := (eq_vertex_or (x k)).resolve_left hk
      rw [he]
      exact isOpen_singleton_pt u y
  have hA' : A'.Nonempty := by
    obtain ⟨a, ha, h⟩ := hA _ fun k ↦ hbox k univ isOpen_univ (mem_univ _)
    refine ⟨a, ha, fun k hk hx ↦ ?_⟩
    simpa only [hx, ↓reduceIte, mem_singleton_iff] using h k hk
  obtain ⟨a, ha⟩ : ∃ a : L → A', Function.Surjective a := by
    have := hA'.to_subtype
    obtain ⟨f⟩ := Cardinal.le_def _ _ |>.mp
      (((mk_le_mk_of_subset fun _ h ↦ h.1 : #A' ≤ #A).trans hc).trans hL)
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  obtain ⟨j⟩ := Cardinal.le_def _ _ |>.mp (mk_real.le.trans hL)
  have hcoord (i : L) (k : ℕ) : ∃ q : L × L, ∃ k' < n, ∃ u y, q = (j u, j y) ∧ x k' = vertex ∧
      (a i).val k' = pt u y ∧ (k < n → x k = vertex → (a i).val k ≠ vertex → k' = k) := by
    by_cases hk : k < n ∧ x k = vertex ∧ (a i).val k ≠ vertex
    · obtain ⟨u, y, he⟩ := (eq_vertex_or _).resolve_left hk.2.2
      exact ⟨_, k, hk.1, u, y, rfl, hk.2.1, he, fun _ _ _ ↦ rfl⟩
    · obtain ⟨m, hm, hne⟩ := hex _ (a i).property.1
      have hx : x m = vertex := by
        by_contra hx
        exact hne ((a i).property.2 m hm hx)
      obtain ⟨u, y, he⟩ := (eq_vertex_or ((a i).val m)).resolve_left fun h ↦ hne (h.trans hx.symm)
      exact ⟨_, m, hm, u, y, rfl, hx, he, fun h1 h2 h3 ↦ (hk ⟨h1, h2, h3⟩).elim⟩
  choose T hT using hcoord
  obtain ⟨Z, hZ, hsep⟩ := hrefl T fun B hB ↦ by
    have hsmall : #((fun i ↦ (a i).val) '' B) ≤ κ := mk_image_le.trans hB
    have hnear := hno ((fun i ↦ (a i).val) '' B)
      (by rintro _ ⟨i, _, rfl⟩; exact (a i).property.1) hsmall
    unfold Near at hnear
    push Not at hnear
    obtain ⟨V, hV, hav⟩ := hnear
    refine ⟨{q | ∃ k < n, x k = vertex ∧ ∃ u y, q = (j u, j y) ∧ pt u y ∉ V k}, fun w ↦ ?_,
      fun i hi ↦ ?_⟩
    · by_cases hw : ∃ y, j y = w
      · obtain ⟨y, rfl⟩ := hw
        have hs : {k | k < n ∧ x k = vertex}.Finite := (finite_Iio n).subset fun _ h ↦ h.1
        have hfin : (⋃ k ∈ {k | k < n ∧ x k = vertex}, {u | pt u y ∉ V k}).Finite :=
          hs.biUnion fun k hk ↦ (hV k).1 (hk.2 ▸ (hV k).2) y
        refine (hfin.image j).subset ?_
        rintro _ ⟨k, hk, hx, u, y', he, hu⟩
        obtain ⟨rfl, h2⟩ := Prod.mk.inj he
        cases j.injective h2
        exact ⟨u, mem_biUnion (show k ∈ {k | k < n ∧ x k = vertex} from ⟨hk, hx⟩) hu, rfl⟩
      · refine finite_empty.subset ?_
        rintro v ⟨_, _, _, _, y, he, _⟩
        exact hw ⟨y, (Prod.mk.inj he).2.symm⟩
    · obtain ⟨k, hk, hkv⟩ := hav _ (mem_image_of_mem _ hi)
      have hx : x k = vertex := by
        by_contra hx
        exact hkv ((a i).property.2 k hk hx ▸ (hV k).2)
      have hne : (a i).val k ≠ vertex := fun h ↦ hkv (h ▸ hx ▸ (hV k).2)
      obtain ⟨k', _, u, y, hq, _, hu, hkk⟩ := hT i k
      cases hkk hk hx hne
      exact ⟨k, hk, k, hk, hx, u, y, hq, hu ▸ hkv⟩
  let W : Set RealCofiniteFan := {p | ∀ u y, p = pt u y → (j u, j y) ∉ Z}
  have hW : IsOpen W := by
    intro _ y
    refine ((hZ (j y)).preimage j.injective.injOn).subset fun u hu ↦ ?_
    by_contra hn
    refine hu fun u' y' he ↦ ?_
    obtain ⟨rfl, rfl⟩ := RealCofiniteFan.pt.inj he
    exact hn
  have hv : vertex ∈ W := fun u y h ↦ RealCofiniteFan.noConfusion h
  obtain ⟨b, hb, hbV⟩ := hA _ fun k ↦ hbox k W hW hv
  have hbA : b ∈ A' := ⟨hb, fun k hk hx ↦ by
    simpa only [hx, ↓reduceIte, mem_singleton_iff] using hbV k hk⟩
  obtain ⟨i, hi⟩ := ha ⟨b, hbA⟩
  obtain ⟨k, _, hkZ⟩ := hsep i (mem_univ i)
  obtain ⟨m, hm, u, y, hq, hx, hu, _⟩ := hT i k
  rw [hi] at hu
  have h := hbV m hm
  simp only [hx, ↓reduceIte] at h
  exact h u y hu (hq ▸ hkZ)

/-- Reflection of separation bounds the tightness of the countable power of the real cofinite
fan below the continuum. -/
theorem tightness_lt_of_reflects (h : SeparationReflects) :
    Cardinals.tightness (ℕ → RealCofiniteFan) < 𝔠 := by
  obtain ⟨κ, hκ, hlt, L, hL, h⟩ := h
  refine lt_of_le_of_lt ((Cardinals.tightness_le_iff hκ).mpr fun A x hx ↦ ?_) hlt
  have hc : #A ≤ 𝔠 := by
    refine (mk_set_le A).trans ?_
    let e : RealCofiniteFan → Option (ℝ × ℝ)
      | .vertex => none
      | .pt x y => some (x, y)
    have hi : Function.Injective e := by rintro (_ | ⟨_, _⟩) (_ | ⟨_, _⟩) <;> simp [e]
    have h1 : #RealCofiniteFan ≤ 𝔠 := by
      apply (mk_le_of_injective hi).trans
      rw [mk_option, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum,
        add_one_eq aleph0_le_continuum]
    rw [← power_def, mk_nat]
    exact (power_le_power_right h1).trans continuum_power_aleph0.le
  choose B hBA hBc hB using fun n ↦
    exists_small_near hκ hL (h n) (near_of_mem_closure hx n) hc
  refine ⟨⋃ n, B n, iUnion_subset hBA, ?_, mem_closure_of_near fun n V hV ↦ ?_⟩
  · refine (mk_iUnion_le_sum_mk).trans ((sum_le_sum _ (fun _ ↦ κ) hBc).trans ?_)
    rw [sum_const, mk_nat, lift_id, lift_id]
    exact (aleph0_mul_eq hκ).le
  · obtain ⟨b, hb, h⟩ := hB n V hV
    exact ⟨b, mem_iUnion.mpr ⟨n, hb⟩, h⟩

end TopologyByExample.OpenProblems.Resolved.FanReflection
