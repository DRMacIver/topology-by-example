/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The ideal of sets far from an ultrafilter on every arm

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

/-- Distance at most the given radius within a single arm. -/
def near (r : ℕ) (a b : A) :=
  a.1 = b.1 ∧ a.2 ≤ b.2 + r ∧ b.2 ≤ a.2 + r

theorem nearSelf (r : ℕ) (a : A) : near r a a :=
  ⟨rfl, Nat.le_add_right _ _, Nat.le_add_right _ _⟩

theorem rev {r : ℕ} {a b : A} (h : near r a b) : near r b a :=
  ⟨h.1.symm, h.2.2, h.2.1⟩

theorem inc {r s : ℕ} {a b : A} (h : near r a b) (hle : r ≤ s) : near s a b :=
  ⟨h.1, h.2.1.trans (Nat.add_le_add_left hle _), h.2.2.trans (Nat.add_le_add_left hle _)⟩

theorem tri {r s : ℕ} {a b c : A} (h : near r a b) (h' : near s b c) :
    near (r + s) a c := by
  obtain ⟨h₁, h₂, h₃⟩ := h
  obtain ⟨h₁', h₂', h₃'⟩ := h'
  exact ⟨h₁.trans h₁', by omega, by omega⟩

/-- The closed neighbourhood in the union of the rays. -/
def N (r : ℕ) (B : Set A) := {a : A | ∃ b ∈ B, near r a b}

theorem ball (r : ℕ) (a : A) : {b | near r b a}.Finite := by
  refine ((finite_Iic (a.2 + r)).image (Prod.mk a.1)).subset ?_
  intro b hb
  exact ⟨b.2, mem_Iic.mpr hb.2.1, Prod.ext hb.1.symm rfl⟩

theorem finiteN {B : Set A} (hb : B.Finite) (r : ℕ) : (N r B).Finite := by
  refine (hb.biUnion fun a _ ↦ ball r a).subset ?_
  rintro x ⟨a, ha, hx⟩
  exact mem_iUnion₂.mpr ⟨a, ha, hx⟩

/-- A member of the ultrafilter in every row. -/
def Big (𝒰 : Ultrafilter ℕ) (C : Set A) := ∀ i : I, {n | (i, n) ∈ C} ∈ 𝒰

/-- A set whose intersection with each fixed thickening of a single
large set is finite. -/
def Small (𝒰 : Ultrafilter ℕ) (B : Set A) := ∃ C : Set A, Big 𝒰 C ∧ ∀ r, (B ∩ N r C).Finite

theorem finiteSmall {B : Set A} (hb : B.Finite) : Small 𝒰 B :=
  ⟨Set.univ, fun _ ↦ univ_mem, fun _ ↦ hb.subset inter_subset_left⟩

theorem subSmall {B D : Set A} (h : B ⊆ D) (hd : Small 𝒰 D) : Small 𝒰 B := by
  obtain ⟨C, hc, hf⟩ := hd
  exact ⟨C, hc, fun r ↦ (hf r).subset fun _ ha ↦ ⟨h ha.1, ha.2⟩⟩

theorem addSmall {B D : Set A} (hb : Small 𝒰 B) (hd : Small 𝒰 D) : Small 𝒰 (B ∪ D) := by
  obtain ⟨C, hc, hf⟩ := hb
  obtain ⟨E, he, hg⟩ := hd
  refine ⟨C ∩ E, fun i ↦ inter_mem (hc i) (he i), fun r ↦ ((hf r).union (hg r)).subset ?_⟩
  rintro x ⟨h, y, ⟨hy, hz⟩, hxy⟩
  exact h.elim (fun h ↦ Or.inl ⟨h, y, hy, hxy⟩) (fun h ↦ Or.inr ⟨h, y, hz, hxy⟩)

theorem thick {B : Set A} (hb : Small 𝒰 B) (r : ℕ) : Small 𝒰 (N r B) := by
  obtain ⟨C, hc, hf⟩ := hb
  refine ⟨C, hc, fun s ↦ (finiteN (hf (r + s)) r).subset ?_⟩
  rintro a ⟨⟨b, hb, hab⟩, c, hc, hac⟩
  exact ⟨b, ⟨hb, c, hc, tri (rev hab) hac⟩, hab⟩

theorem escape (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) {B : Set A} (hb : Small 𝒰 B) (i : I) (k : ℕ) :
    ∃ n : ℕ, k < n ∧ (i, n) ∉ B := by
  obtain ⟨C, hc, hf⟩ := hb
  have bad := ((hf 0).image Prod.snd).union (finite_Iic k)
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (hc i) (h𝒰 bad.compl_mem_cofinite))
  exact ⟨n, lt_of_not_ge (fun h ↦ hn' (Or.inr h)),
    fun h ↦ hn' (Or.inl ⟨(i, n), ⟨h, (i, n), hn, nearSelf _ _⟩, rfl⟩)⟩

end

end TopologyByExample.FenceArms
