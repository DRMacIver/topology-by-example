/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
public import Mathlib.Data.Set.FiniteExhaustion

/-!
# Pointwise limits of permutations preserving a distance

We use the topology of agreement on finite sets, even when the metric on the underlying
countable space induces a coarser topology. The explicit conditions below let us work with
the two notions of convergence separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {D : Type} [MetricSpace D]

/-- Two isometries coincide on the prescribed finite set. -/
def Agree (A : Finset D) (f g : D ≃ᵢ D) : Prop := ∀ x ∈ A, f x = g x

/-- A pointwise stabilizer condition. -/
def Fixes (A : Finset D) (f : D ≃ᵢ D) : Prop := ∀ x ∈ A, f x = x

/-- Agreement passes to smaller sets. -/
theorem Agree.mono {A B : Finset D} {f g : D ≃ᵢ D} (h : Agree B f g) (hs : A ⊆ B) :
    Agree A f g := fun x hx ↦ h x (hs hx)

/-- Agreement is transitive. -/
theorem Agree.trans {A : Finset D} {f g k : D ≃ᵢ D} (h : Agree A f g) (h' : Agree A g k) :
    Agree A f k := fun x hx ↦ (h x hx).trans (h' x hx)

/-- Agreement is symmetric. -/
theorem Agree.symm {A : Finset D} {f g : D ≃ᵢ D} (h : Agree A f g) :
    Agree A g f := fun x hx ↦ (h x hx).symm

/-- A sequence of finite sets exhausting an arbitrary countable type. -/
theorem finite_cover (α : Type) [Countable α] : ∃ F : ℕ → Finset α, ∀ x, ∃ n, x ∈ F n := by
  let K := (Set.countable_univ (α := α)).finiteExhaustion
  refine ⟨fun n ↦ (K.finite n).toFinset, fun x ↦ ?_⟩
  have hx : x ∈ ⋃ n, K n := by rw [K.iUnion_eq]; exact Set.mem_univ x
  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hx
  exact ⟨n, (K.finite n).mem_toFinset.mpr hn⟩

/-- Compatible isometries on increasing finite domains give a global isometry
if both domains and images exhaust the space. -/
theorem exists_limit (A : ℕ → Finset D) (g : ℕ → (D ≃ᵢ D))
    (hmono : ∀ n, A n ⊆ A (n + 1)) (hstep : ∀ n, Agree (A n) (g (n + 1)) (g n))
    (hdom : ∀ x, ∃ n, x ∈ A n) (hran : ∀ y, ∃ n, (g n)⁻¹ y ∈ A n) :
    ∃ f : D ≃ᵢ D, ∀ n, Agree (A n) f (g n) := by
  have hm : Monotone A := monotone_nat_of_le_succ hmono
  have htail : ∀ n m, n ≤ m → Agree (A n) (g m) (g n) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih => exact ((hstep m).mono (hm h)).trans ih
  choose n hn using hdom
  let f := fun x ↦ g (n x) x
  have heq (i : ℕ) (x : D) (hx : x ∈ A i) : f x = g i x :=
    (htail (n x) _ (le_max_left _ i) x (hn x)).symm.trans
      (htail i _ (le_max_right _ _) x hx)
  have hf : Isometry f := by
    refine Isometry.of_dist_eq fun x y ↦ ?_
    rw [heq (max (n x) (n y)) x (hm (le_max_left _ _) (hn x)),
      heq _ y (hm (le_max_right (n x) (n y)) (hn y))]
    exact (g _).dist_eq _ _
  have hsurj : Function.Surjective f := by
    intro y
    obtain ⟨i, hi⟩ := hran y
    exact ⟨_, (heq _ _ hi).trans ((g i).apply_inv_self y)⟩
  exact ⟨⟨Equiv.ofBijective _ ⟨hf.injective, hsurj⟩, hf⟩, heq⟩

namespace FiniteAgreement

/-- The condition holds throughout some smaller open set in each basic open set. -/
def DenseCondition (P : (D ≃ᵢ D) → Prop) : Prop :=
  ∀ (g : D ≃ᵢ D) (A : Finset D), ∃ (h : D ≃ᵢ D) (B : Finset D),
    Agree A h g ∧ ∀ k, Agree B k h → P k

/-- A comeagre condition for the topology of finite agreement. -/
def Large (P : (D ≃ᵢ D) → Prop) : Prop :=
  ∃ Q : ℕ → (D ≃ᵢ D) → Prop, (∀ n, DenseCondition (Q n)) ∧
    ∀ g, (∀ n, Q n g) → P g

variable {P Q : (D ≃ᵢ D) → Prop}

/-- A dense open condition is comeagre. -/
theorem DenseCondition.large (h : DenseCondition P) : Large P :=
  ⟨fun _ ↦ P, fun _ ↦ h, fun _ hg ↦ hg 0⟩

/-- Weakening a comeagre condition. -/
theorem Large.mono (h : Large P) (hp : ∀ g, P g → Q g) : Large Q := by
  obtain ⟨R, hR, h⟩ := h
  exact ⟨R, hR, fun g hg ↦ hp g (h g hg)⟩

/-- Countable conjunctions of comeagre conditions are comeagre. -/
theorem large_forall {ι : Type} [Countable ι] {R : ι → (D ≃ᵢ D) → Prop}
    (h : ∀ i, Large (R i)) : Large (fun g ↦ ∀ i, R i g) := by
  cases isEmpty_or_nonempty ι with
  | inl hempty =>
    exact DenseCondition.large fun g A ↦ ⟨g, A, fun _ _ ↦ rfl, fun _ _ i ↦ isEmptyElim i⟩
  | inr hne =>
    choose T ht himp using h
    obtain ⟨e, he⟩ := exists_surjective_nat (ι × ℕ)
    refine ⟨fun n ↦ T (e n).1 (e n).2, fun n ↦ ht _ _, fun g hg i ↦ himp i g fun m ↦ ?_⟩
    obtain ⟨n, hn⟩ := he (i, m)
    have : T (e n).1 (e n).2 g := hg n
    rw [hn] at this
    exact this

/-- Two comeagre conditions may be imposed together. -/
theorem Large.and (h : Large P) (h' : Large Q) : Large (fun g ↦ P g ∧ Q g) := by
  let R := fun b : Bool ↦ if b then P else Q
  have ht : ∀ b, Large (R b) := by
    rintro (_ | _)
    · exact h'
    · exact h
  exact (large_forall ht).mono fun _ hg ↦ ⟨hg true, hg false⟩

/-- Left translation preserves comeagre conditions. -/
theorem Large.mul_left (h : Large P) (f : D ≃ᵢ D) : Large (fun g ↦ P (f * g)) := by
  obtain ⟨R, hR, himp⟩ := h
  refine ⟨fun n g ↦ R n (f * g), ?_, fun g hg ↦ himp _ hg⟩
  intro n g A
  obtain ⟨k, B, hk, hB⟩ := hR n (f * g) A
  refine ⟨f⁻¹ * k, B, fun x hx ↦ ?_, fun t ht ↦ hB _ fun x hx ↦ ?_⟩
  · exact f.injective ((f.apply_inv_self _).trans (hk x hx))
  · exact (congrArg f (ht x hx)).trans (f.apply_inv_self _)

/-- A countable family of dense open conditions can be met while retaining prescribed
finite values by fixing each point and each inverse image at a finite stage. -/
theorem Large.realize [Countable D] (h : Large P) (g : D ≃ᵢ D) (A : Finset D) :
    ∃ f, Agree A f g ∧ P f := by
  classical
  obtain ⟨R, hR, himp⟩ := h
  obtain ⟨E, hE⟩ := finite_cover D
  have step (n : ℕ) (p : (D ≃ᵢ D) × Finset D) :
      ∃ q : (D ≃ᵢ D) × Finset D, p.2 ⊆ q.2 ∧ Agree p.2 q.1 p.1 ∧ E n ⊆ q.2 ∧
        (∀ y ∈ E n, q.1⁻¹ y ∈ q.2) ∧ ∀ k, Agree q.2 k q.1 → R n k := by
    obtain ⟨k, B, hk, hB⟩ := hR n p.1 p.2
    refine ⟨(k, p.2 ∪ E n ∪ (E n).image (fun y ↦ k⁻¹ y) ∪ B), ?_, hk, ?_, ?_, ?_⟩
    · exact fun x hx ↦ by simp only [Finset.mem_union]; exact .inl (.inl (.inl hx))
    · exact fun x hx ↦ by simp only [Finset.mem_union]; exact .inl (.inl (.inr hx))
    · intro y hy
      simp only [Finset.mem_union]
      exact .inl (.inr (Finset.mem_image_of_mem _ hy))
    · exact fun t ht ↦ hB _ (ht.mono Finset.subset_union_right)
  choose next hnext using step
  let p : ℕ → (D ≃ᵢ D) × Finset D := Nat.rec (g, A) next
  obtain ⟨f, hf⟩ := exists_limit (fun n ↦ (p n).2) (fun n ↦ (p n).1)
    (fun n ↦ (hnext n (p n)).1) (fun n ↦ (hnext n (p n)).2.1)
    (fun x ↦ by
      obtain ⟨n, hn⟩ := hE x
      exact ⟨n + 1, (hnext n (p n)).2.2.1 hn⟩)
    (fun y ↦ by
      obtain ⟨n, hn⟩ := hE y
      exact ⟨n + 1, (hnext n (p n)).2.2.2.1 y hn⟩)
  exact ⟨f, hf 0, himp f fun n ↦ (hnext n (p n)).2.2.2.2 _ (hf (n + 1))⟩

end FiniteAgreement

end TopologyByExample.Urysohn
