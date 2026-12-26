/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Thin
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Finite arrays along a bounding scale

Fix a strictly eventually increasing unbounded scale. In a cofinal array of rows we can
keep rows all of whose finite initial segments recur cofinally. A single scale function
separates representatives of these segments from a cofinal family of later rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order Filter
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale

local notation "Γ" => BoundingIndex

theorem regular : IsRegularCardinalOrder Γ :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, isRegular_boundingNumber.cof_ord]⟩

theorem uncountable_cof : ℵ₀ < cof Γ := by
  rw [Ordinal.cof_toType, isRegular_boundingNumber.cof_ord]
  exact aleph0_lt_boundingNumber

theorem nonempty : Nonempty Γ := by
  rw [← mk_ne_zero_iff, cardinal_boundingIndex]
  exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne'

theorem noMax : NoMaxOrder Γ :=
  (noTopOrder_iff_noMaxOrder Γ).mp (cof_ne_one_iff.mp
    (one_lt_aleph0.trans uncountable_cof).ne')

attribute [local instance] regular nonempty noMax

/-- A fixed strictly eventually increasing unbounded family. -/
def f : Γ → ℕ → ℕ := exists_bounding_scale.choose

theorem increasing (a : Γ) : StrictMono (f a) := exists_bounding_scale.choose_spec.1 a

theorem eventually_lt {a b : Γ} (h : a < b) : ∀ᶠ n in atTop, f a n < f b n :=
  exists_bounding_scale.choose_spec.2.1 a b h

theorem unbounded : IsUnbounded (range f) := exists_bounding_scale.choose_spec.2.2

theorem injective : Function.Injective f := by
  have h {a b : Γ} (hab : a < b) : f a ≠ f b := by
    obtain ⟨n, hn⟩ := (eventually_lt hab).exists
    exact fun e ↦ hn.ne (congrFun e n)
  exact fun _ _ e ↦ by_contra fun ne ↦ (lt_or_gt_of_ne ne).elim
    (fun l ↦ h l e) (fun l ↦ h l e.symm)

/-- A scale rank in each slot of a tuple, indexed by rows of length 𝔟. -/
abbrev Array (I : Type) := Γ → I → Γ

/-- Each slot tends to infinity along the rows in the given set. -/
def Escapes {I : Type} (s : Set Γ) (x : Array I) : Prop :=
  ∀ i, Grows s (fun a ↦ x a i)

variable {I : Type} {x : Array I} {s t : Set Γ}

theorem Escapes.mono (h : Escapes s x) (ht : t ⊆ s) : Escapes t x :=
  fun i ↦ (h i).mono ht

/-- Record all entries through a common finite length. -/
def record (x : Array I) (a : Γ) (n : ℕ) (i : I) (k : Fin n) : ℕ := f (x a i) k

theorem record_eq {a b : Γ} {n : ℕ} (h : record x a n = record x b n) (i : I)
    {k : ℕ} (hk : k < n) : f (x a i) k = f (x b i) k :=
  congrFun (congrFun h i) ⟨k, hk⟩

variable [Finite I]

/-- There is a cofinal set of rows on which each finite approximation recurs cofinally. -/
theorem good_rows (hs : IsCofinal s) (x : Array I) :
    IsCofinal {a ∈ s | ∀ n, IsCofinal {b ∈ s | record x b n = record x a n}} := by
  by_contra h
  obtain ⟨c, hc⟩ := not_isCofinal_iff.mp h
  let P (a : Γ) (p : Σ n : ℕ, I → Fin n → ℕ) :=
    record x a p.1 = p.2 ∧ ¬ IsCofinal {b ∈ s | record x b p.1 = p.2}
  have hp (a : Γ) (ha : a ∈ {a ∈ s | c < a}) : ∃ p, P a p := by
    have hn : ¬ ∀ n, IsCofinal {b ∈ s | record x b n = record x a n} :=
      fun h ↦ ha.2.asymm (hc a ⟨ha.1, h⟩)
    obtain ⟨n, hn⟩ := not_forall.mp hn
    exact ⟨⟨n, record x a n⟩, rfl, hn⟩
  obtain ⟨p, hp⟩ := concentrate (tail hs c) (mk_le_aleph0.trans_lt uncountable_cof) P hp
  obtain ⟨a, ha, _⟩ := hp c
  apply ha.2.2
  apply hp.mono
  exact fun _ h ↦ ⟨h.1.1, h.2.1⟩

/-- Every finite approximation has a representative strictly below a fixed rank. -/
theorem representatives (s : Set Γ) (x : Array I) :
    ∃ γ : Γ, ∀ a ∈ s, ∀ n, ∃ b ∈ s, (∀ i, x b i < γ) ∧ record x b n = record x a n := by
  let C := {p : Σ n : ℕ, I → Fin n → ℕ | ∃ a ∈ s, record x a p.1 = p.2}
  choose b hb he using fun p : C ↦ p.property
  obtain ⟨γ, hγ⟩ := bound (mk_le_aleph0.trans_lt uncountable_cof)
    (fun q : C × I ↦ x (b q.1) q.2)
  refine ⟨γ, fun a ha n ↦ ?_⟩
  let p : C := ⟨⟨n, record x a n⟩, a, ha, rfl⟩
  exact ⟨b p, hb p, fun i ↦ hγ (p, i), he p⟩

/-- All coordinates in sufficiently late rows exceed the prescribed rank. -/
theorem Escapes.above (h : Escapes s x) (hs : IsCofinal s) (γ : Γ) :
    IsCofinal {a ∈ s | ∀ i, γ < x a i} := by
  choose b hb using fun i ↦ h i γ
  obtain ⟨c, hc⟩ := bound (mk_le_aleph0.trans_lt uncountable_cof) b
  apply (tail hs c).mono
  exact fun a ha ↦ ⟨ha.1, fun i ↦ hb i a ha.1 ((hc i).trans ha.2).le⟩

/-- In a cofinal subfamily all functions dominate a fixed threshold after the same cutoff. -/
theorem late_rows (h : Escapes s x) (hs : IsCofinal s) (γ : Γ) :
    ∃ t ⊆ s, IsCofinal t ∧ ∃ N : ℕ, ∀ a ∈ t, ∀ i, γ < x a i ∧
      ∀ k ≥ N, f γ k < f (x a i) k := by
  let P (a : Γ) (N : ℕ) := ∀ k ≥ N, ∀ i, f γ k < f (x a i) k
  have hp (a : Γ) (ha : a ∈ {a ∈ s | ∀ i, γ < x a i}) : ∃ N, P a N :=
    eventually_atTop.1 (eventually_all.mpr fun i ↦ eventually_lt (ha.2 i))
  obtain ⟨N, hN⟩ := concentrate (h.above hs γ) (mk_le_aleph0.trans_lt uncountable_cof) P hp
  refine ⟨_, ?_, hN, N, fun _ ha i ↦ ⟨ha.1.2 i, fun k hk ↦ ha.2 k hk i⟩⟩
  exact fun _ ha ↦ ha.1.1

end TopologyByExample.TodorcevicPairs.Scale
