/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Order.OrderIsoNat

/-!
# Symmetrizing a cofinite space of arbitrary cardinality

Use countably many levels of a well order with a top. Every nonempty
set passing the ball test contains all sufficiently high levels. On
each level the points of countable cofinality detect infinite sets of
missing coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem tests (I : Type*) [LinearOrder I] [WellFoundedLT I] [OrderTop I] :
    ∃ R : ℕ → I → Set I, (∀ a, Antitone fun n ↦ R n a) ∧
      (∀ a b, ∀ᶠ n in atTop, b ∉ R n a) ∧
      ∀ s : Set I, s.Infinite → ∃ a, ∀ n, (s ∩ R n a).Nonempty := by
  classical
  let Ladder (a : I) (f : ℕ → I) :=
    Monotone f ∧ (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b < f n
  have chooseCut (a : I) : ∃ g : ℕ → I, Monotone g ∧
      (∀ b < a, ∃ n, b < g n) ∧ ((∃ f, Ladder a f) → ∀ n, g n < a) := by
    by_cases h : ∃ f, Ladder a f
    · obtain ⟨f, hm, hl, he⟩ := h
      exact ⟨f, hm, he, fun _ ↦ hl⟩
    exact ⟨fun _ ↦ a, monotone_const, fun b hb ↦ ⟨0, hb⟩, fun he ↦ (h he).elim⟩
  choose g hm he hl using chooseCut
  refine ⟨fun n a ↦ Ioo (g a n) a, fun a _ _ h ↦ Ioo_subset_Ioo (hm a h) le_rfl,
    fun a b ↦ ?_, fun s hs ↦ ?_⟩
  · by_cases h : b < a
    · obtain ⟨n, hn⟩ := he a b h
      exact (eventually_ge_atTop n).mono fun m h hb ↦ (hn.trans_le (hm a h)).not_ge hb.1.le
    exact Eventually.of_forall fun _ hb ↦ h hb.2
  let : Infinite s := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · let A : Set I := {a | ∀ n, (f n).val ≤ a}
    have hA : A.Nonempty := ⟨⊤, fun _ ↦ le_top⟩
    let a := wellFounded_lt.min A hA
    have ha : a ∈ A := wellFounded_lt.min_mem A hA
    have hab (n) : (f n).val < a := lt_of_lt_of_le (hf (Nat.lt_succ_self n)) (ha _)
    have hco (b : I) (hb : b < a) : ∃ n, b < (f n).val := by
      by_contra! hn
      exact wellFounded_lt.not_lt_min A (show b ∈ A from hn) hb
    have hL : Ladder a (fun n ↦ (f n).val) :=
      ⟨fun _ _ h ↦ hf.monotone h, hab, hco⟩
    refine ⟨a, fun n ↦ ?_⟩
    obtain ⟨k, hk⟩ := hco _ (hl a ⟨_, hL⟩ n)
    exact ⟨_, (f k).property, hk, hab k⟩
  exact (not_strictAnti_of_wellFoundedLT f hf).elim

private theorem via_levels {I : Type*} [LinearOrder I] [WellFoundedLT I] [OrderTop I]
    (e : X ≃ ℕ × I) : Develop.Symmetrizable X := by
  obtain ⟨R, hm, he, ht⟩ := tests I
  let l (x : X) := (e x).1
  let c (x : X) := (e x).2
  let B (n : ℕ) (x : X) := {y | x = y ∨ n ≤ l x ∨ n ≤ l y ∨
    c y ∈ R n (c x) ∨ c x ∈ R n (c y)}
  have hd (x y : X) (h : x ≠ y) : ∀ᶠ n in atTop, y ∉ B n x := by
    filter_upwards [eventually_gt_atTop (l x), eventually_gt_atTop (l y),
      he (c x) (c y), he (c y) (c x)] with n hx hy hxy hyx
    simp [B, h, hx.not_ge, hy.not_ge, hxy, hyx]
  refine ⟨B, fun _ _ ↦ Or.inl rfl, ?_, ?_, ?_, fun U ↦ ?_⟩
  · intro n x y h
    simp only [B, mem_ofPred_eq] at *
    exact h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr (by tauto)
  · rintro x n m h y (h' | hx | hy | hxy | hyx)
    · exact Or.inl h'
    · exact Or.inr (Or.inl (h.trans hx))
    · exact Or.inr (Or.inr (Or.inl (h.trans hy)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (hm _ h hxy))))
    exact Or.inr (Or.inr (Or.inr (Or.inr (hm _ h hyx))))
  · intro x y h
    by_contra hn
    obtain ⟨n, hn⟩ := (hd x y hn).exists
    exact hn (h n)
  rw [HasCofiniteTopology.out]
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := ((eventually_all_finite (h ⟨x, hx⟩)).mpr fun y hy ↦
      hd x y (fun h ↦ hy (h ▸ hx))).exists
    exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
  rintro h ⟨x, hx⟩
  obtain ⟨n, hn⟩ := h x hx
  have hf : (c '' Uᶜ).Finite := by
    by_contra hi
    obtain ⟨a, ha⟩ := ht _ hi
    obtain ⟨w, hw⟩ := e.surjective (n, a)
    have hwU : w ∈ U := hn (Or.inr (Or.inr (Or.inl (by simp [l, hw]))))
    obtain ⟨m, hm⟩ := h w hwU
    obtain ⟨_, ⟨y, hy, rfl⟩, hR⟩ := ha m
    exact hy (hm (Or.inr (Or.inr (Or.inr (Or.inl (by simpa [c, hw] using hR))))))
  refine Set.Finite.of_injOn (f := e) ?_ e.injective.injOn ((finite_Iio n).prod hf)
  exact fun y hy ↦ ⟨lt_of_not_ge fun h ↦ hy (hn (Or.inr (Or.inr (Or.inl h)))),
    mem_image_of_mem _ hy⟩

/-- Every cofinite space is symmetrizable, regardless of cardinality. -/
theorem symmetrizable : Develop.Symmetrizable X := by
  classical
  cases finite_or_infinite X with
  | inl h =>
    refine ⟨fun _ x ↦ {x}, by simp, ?_, fun _ ↦ antitone_const, ?_, fun U ↦ ?_⟩
    · simp [eq_comm]
    · simp [eq_comm]
    rw [HasCofiniteTopology.out]
    simp [Set.toFinite]
  | inr h =>
    let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT X := IsWellOrder.wf (r := WellOrderingRel)
    have he : #X = #(ℕ × WithTop X) := by
      change #X = #(ℕ × Option X)
      rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_option, mk_add_one_eq, aleph0_mul_mk_eq]
    exact via_levels (Cardinal.eq.mp he).some

/-- A cofinite space in which every retract is closed must be finite. -/
theorem finite_of_closedRetracts [h : ClosedRetracts X] : Finite X := by
  classical
  by_contra! hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let f : X → X := fun x ↦ if x = a then b else x
  have hc : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ (HasCofiniteTopology.out _).mpr fun ⟨x, hx⟩ ↦ ?_
    have hf := (HasCofiniteTopology.out U).mp hu ⟨f x, hx⟩
    apply (hf.insert a).subset
    intro y hy
    by_cases h : y = a
    · exact Or.inl h
    exact Or.inr (show y ∉ U from fun hu ↦ hy (by simpa [f, h] using hu))
  have he := h.out {a}ᶜ f hc (by intro x; by_cases hh : x = a <;> simp [f, hh, hab.symm])
    (fun x hx ↦ by simp [f, show x ≠ a from hx])
  have ho : IsOpen ({a} : Set X) := by simpa using he.isOpen_compl
  have hf := (HasCofiniteTopology.out _).mp ho (singleton_nonempty a)
  exact infinite_univ ((hf.union (finite_singleton a)).subset (by simp))

end TopologyByExample.HasCofiniteTopology
