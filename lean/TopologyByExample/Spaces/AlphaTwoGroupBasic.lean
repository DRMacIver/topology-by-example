/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Order.Filter.Finite
public import Mathlib.Algebra.Group.Hom.Basic

/-!
# Finite coordinate masks on the countable Boolean group

A mask is a character whose value depends on finitely many coordinates.
A family of sets to be made convergent should admit masks realising all
coordinate readings on a large set of rows even after imposing finitely
many vanishing conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

/-- Positions of the basis elements. -/
abbrev D := ℕ × ℕ

/-- Values of characters. -/
abbrev F := ZMod 2

/-- The underlying countable Boolean group. -/
abbrev V := D →₀ F

/-- The abstract characters of the group. -/
abbrev C := V →+ F

/-- Single basis vector. -/
def e (t : D) : V := Finsupp.single t 1

/-- Basis vectors in one row. -/
def row (n : ℕ) : Set V := range fun k ↦ e (n, k)

/-- Reading one coordinate. -/
def coord (t : D) : C where
  toFun v := v t
  map_zero' := rfl
  map_add' _ _ := rfl

theorem coord_e (t s : D) : coord t (e s) = if s = t then 1 else 0 :=
  Finsupp.single_apply

theorem e_injective : Injective e := by
  intro s t h
  by_contra hn
  have h' := congrArg (coord t) h
  simp only [coord_e, hn, ↓reduceIte] at h'
  exact (by decide : (0 : F) ≠ 1) h'

theorem eq_one {a : F} (h : a ≠ 0) : a = 1 :=
  (by decide : ∀ b : F, b ≠ 0 → b = 1) a h

variable {T : Type} {L : T → C} {c d : C} {s t : Finset T}

/-- The given finite list of readings determines the character. -/
def Uses (L : T → C) (s : Finset T) (c : C) : Prop :=
  ∀ x : V, (∀ i ∈ s, L i x = 0) → c x = 0

/-- The character depends on finitely many of these readings. -/
def Built (L : T → C) (c : C) : Prop := ∃ s, Uses L s c

/-- A finite coordinate test. -/
abbrev Mask := Built coord

theorem Uses.mono (h : Uses L s c) (hst : s ⊆ t) : Uses L t c :=
  fun x hx ↦ h x (fun i hi ↦ hx i (hst hi))

theorem Uses.zero : Uses L s 0 := fun _ _ ↦ rfl

theorem Uses.read {i : T} (hi : i ∈ s) : Uses L s (L i) := fun _ hx ↦ hx i hi

theorem Uses.sub (hc : Uses L s c) (hd : Uses L s d) : Uses L s (c - d) :=
  fun x hx ↦ by rw [AddMonoidHom.sub_apply, hc x hx, hd x hx, sub_zero]

theorem Uses.built (h : Uses L s c) : Built L c := ⟨s, h⟩

theorem Built.zero : Built L 0 := ⟨∅, Uses.zero⟩

theorem Built.read (L : T → C) (i : T) : Built L (L i) :=
  (Uses.read (Finset.mem_singleton_self i)).built

theorem Built.sub (hc : Built L c) (hd : Built L d) : Built L (c - d) := by
  classical
  obtain ⟨s, hs⟩ := hc
  obtain ⟨t, ht⟩ := hd
  exact ((hs.mono (Finset.subset_union_left (s₂ := t))).sub
    (ht.mono Finset.subset_union_right)).built

theorem Built.zero_of (h : Built L c) {x : V} (hx : ∀ i, L i x = 0) : c x = 0 := by
  obtain ⟨s, hs⟩ := h
  exact hs x fun i _ ↦ hx i

theorem Built.eq_of (h : Built L c) {x y : V} (hx : ∀ i, L i x = L i y) : c x = c y := by
  rw [← sub_eq_zero, ← map_sub]
  exact h.zero_of fun i ↦ by rw [map_sub, hx i, sub_self]

theorem Built.trans {J : Type} {K : J → C} (h : Built L c) (hh : ∀ i, Built K (L i)) :
    Built K c := by
  classical
  obtain ⟨s, hs⟩ := h
  choose t ht using hh
  exact ⟨s.biUnion t, fun x hx ↦ hs x fun i hi ↦ ht i x fun j hj ↦
    hx j (Finset.mem_biUnion.mpr ⟨i, hi, hj⟩)⟩

theorem Built.eventually {α : Type*} {f : Filter α} {x : α → V} (h : Built L c)
    (hx : ∀ i, ∀ᶠ m in f, L i (x m) = 0) : ∀ᶠ m in f, c (x m) = 0 := by
  obtain ⟨s, hs⟩ := h
  exact ((eventually_all_finset s).mpr fun i _ ↦ hx i).mono fun m hm ↦ hs (x m) hm

/-- The character vanishes on the whole set. -/
def Kills (c : C) (P : Set V) : Prop := ∀ x ∈ P, c x = 0

/-- The character vanishes on the set with finitely many exceptions. -/
def Null (c : C) (P : Set V) : Prop := {x ∈ P | c x ≠ 0}.Finite

theorem Built.null {P : Set V} (h : Built L c) (hp : ∀ i, Null (L i) P) : Null c P := by
  obtain ⟨s, hs⟩ := h
  refine (s.finite_toSet.biUnion (fun i _ ↦ hp i)).subset fun x hx ↦ ?_
  by_contra hn
  exact hx.2 (hs x fun i hi ↦ by_contra fun he ↦
    hn (mem_iUnion₂.mpr ⟨i, hi, hx.1, he⟩))

/-- The ultrafilter used to keep sufficiently many rows free. -/
def reserve := Ultrafilter.of (atTop : Filter ℕ)

theorem reserve_large {p : ℕ → Prop} (h : ∀ᶠ n in atTop, p n) :
    ∀ᶠ n in (reserve : Filter ℕ), p n := h.filter_mono (Ultrafilter.of_le _)

/-- Positions in a specified collection of basis rows. -/
abbrev Pos (R : Set ℕ) := {t : D // t.1 ∈ R}

/-- Even with the vanishing requirements on P, finite masks can read
each coordinate correctly on an entire large family of rows. -/
def Free (P : Set V) : Prop :=
  ∃ R ∈ reserve, ∃ L : Pos R → C, (∀ i, Mask (L i)) ∧ (∀ i, Kills (L i) P) ∧
    ∀ i j : Pos R, L i (e j.val) = coord i.val (e j.val)

theorem Free.mono {P Q : Set V} (h : Free Q) (hp : P ⊆ Q) : Free P := by
  obtain ⟨R, hr, L, hm, hk, he⟩ := h
  exact ⟨R, hr, L, hm, fun i x hx ↦ hk i x (hp hx), he⟩

/-- All masks vanishing on a finite selection of old sets and a finite
selection of points already vanish on this set. -/
def Controlled (A : Set (Set V)) (P : Set V) : Prop :=
  ∃ H ⊆ A, H.Finite ∧ ∃ E : Set V, E.Finite ∧
    ∀ c, Mask c → Kills c (⋃₀ H ∪ E) → Kills c P

/-- The invariant on a family of sets to be made convergent. -/
def Good (A : Set (Set V)) : Prop :=
  ∀ P, Controlled A P → Free P

variable {A : Set (Set V)} {P Q : Set V}

theorem Controlled.basic {H : Set (Set V)} (ha : H ⊆ A) (hh : H.Finite) (hp : P.Finite) :
    Controlled A (⋃₀ H ∪ P) := ⟨H, ha, hh, P, hp, fun _ _ h ↦ h⟩

theorem Controlled.finite (A : Set (Set V)) (hp : P.Finite) : Controlled A P :=
  ⟨∅, empty_subset _, finite_empty, P, hp, fun _ _ h x hx ↦ h x (Or.inr hx)⟩

theorem Controlled.union (hp : Controlled A P) (hq : Controlled A Q) :
    Controlled A (P ∪ Q) := by
  obtain ⟨H, ha, hh, E, he, hp⟩ := hp
  obtain ⟨I, hb, hi, D', hd, hq⟩ := hq
  refine ⟨H ∪ I, union_subset ha hb, hh.union hi, E ∪ D', he.union hd, fun c hc h x hx ↦ ?_⟩
  rcases hx with hx | hx
  · exact hp c hc (fun y hy ↦ h y (union_subset_union (sUnion_mono subset_union_left)
      subset_union_left hy)) x hx
  exact hq c hc (fun y hy ↦ h y (union_subset_union (sUnion_mono subset_union_right)
    subset_union_right hy)) x hx

theorem Good.of_basic (h : ∀ H ⊆ A, H.Finite → ∀ E : Set V, E.Finite → Free (⋃₀ H ∪ E)) :
    Good A := by
  rintro P ⟨H, ha, hh, E, he, hp⟩
  obtain ⟨R, hr, L, hm, hk, ht⟩ := h H ha hh E he
  exact ⟨R, hr, L, hm, fun i ↦ hp _ (hm i) (hk i), ht⟩

theorem Good.insert (h : ∀ P, Controlled A P → Free (P ∪ Q)) : Good (insert Q A) := by
  apply Good.of_basic
  intro H ha hh E he
  have hb : H \ {Q} ⊆ A := fun x hx ↦ (ha hx.1).resolve_left hx.2
  apply (h _ (Controlled.basic hb hh.sdiff he)).mono
  rintro x (hx | hx)
  · obtain ⟨S, hs, hx⟩ := mem_sUnion.mp hx
    by_cases hq : S = Q
    · exact Or.inr (hq ▸ hx)
    exact Or.inl (Or.inl (mem_sUnion.mpr ⟨S, ⟨hs, hq⟩, hx⟩))
  exact Or.inl (Or.inr hx)

theorem Free.misses_row (h : Free P) : ∃ n, Disjoint P (row n) := by
  obtain ⟨R, hr, L, hm, hk, he⟩ := h
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hr
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro x hx ⟨k, rfl⟩
  let i : Pos R := ⟨(n, k), hn⟩
  have hp := (he i i).symm.trans (hk i _ hx)
  simp only [coord_e, ↓reduceIte] at hp
  exact (by decide : (1 : F) ≠ 0) hp

end TopologyByExample.Alpha.RamseyGroup
