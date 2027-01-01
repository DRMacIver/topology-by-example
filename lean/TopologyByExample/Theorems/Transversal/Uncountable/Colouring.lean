/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Basic
import TopologyByExample.Theorems.CantorColouring.Small

/-!
# Avoiding a coded graph in countably many Cantor images

At each stage choose an input to the current sequence of maps. For the
outputs locally determining this input, reserve the second coordinates of
their codes. Each stage reserves only countably many coordinates, and no
coordinate is reserved twice. This leaves a choice of first coordinate
avoiding every reserved code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths BernsteinRecursion

/-- A sequence of continuous maps is determined by countably many values. -/
private theorem enumerate :
    ∃ G : Index → ℕ → Path → Path, ∀ g : ℕ → Path → Path,
      (∀ i, Continuous (g i)) → ∃ a, G a = g := by
  let F := {g : ℕ → Path → Path // ∀ i, Continuous (g i)}
  have : Nonempty F := ⟨⟨fun _ ↦ id, fun _ ↦ continuous_id⟩⟩
  let r (g : F) (i n : ℕ) := g.val i (denseSeq Path n)
  have hr : Injective r := by
    intro g h eq
    exact Subtype.ext (funext fun i ↦ (denseRange_denseSeq Path).equalizer
      (g.property i) (h.property i) (congrFun eq i))
  have hle : #F ≤ #Index := by
    refine (mk_le_of_injective hr).trans_eq ?_
    rw [← power_def, ← power_def, mk_nat, CantorColouring.mk_cantor,
      continuum_power_aleph0, continuum_power_aleph0, cardinal_index]
  refine ⟨fun a ↦ (invFun hle.some a).val, fun g hg ↦ ?_⟩
  obtain ⟨a, ha⟩ := invFun_surjective hle.some.injective ⟨g, hg⟩
  exact ⟨a, congrArg Subtype.val ha⟩

/-- Inputs isolated in the fibre of some map at the specified output. -/
private def isolated (g : ℕ → Path → Path) (v : Path) : Set Path :=
  {t | ∃ i m : ℕ, g i t = v ∧
    ∀ u : Path, (∀ j < m, u j = t j) → g i u = v → u = t}

/-- The map index and an isolating prefix recover the input. -/
private theorem countable_isolated (g : ℕ → Path → Path) (v : Path) :
    (isolated g v).Countable := by
  choose i m hi hm using fun t : isolated g v ↦ t.property
  let f (t : isolated g v) := (i t, PiNat.res t.val (m t))
  refine (show Injective f from ?_).countable
  intro s t he
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
  have h : m s = m t := by
    simpa only [PiNat.res_length] using congrArg List.length h₂
  rw [h] at h₂
  refine Subtype.ext (hm t s (fun _ hj ↦ PiNat.res_eq_res.mp h₂ hj) ?_)
  rw [← h₁]
  exact hi s

variable {I : Type} (d : I × Path ↪ Path)

/-- Codes the graph must avoid to make this input work for the sequence. -/
private def forbidden (g : ℕ → Path → Path) (t : Path) : Set (I × Path) :=
  {p | t ∈ isolated g (d p)}

/-- The codes at one input inject into its countable list of outputs. -/
private theorem countable_forbidden (g : ℕ → Path → Path) (t : Path) :
    (forbidden d g t).Countable := by
  refine ((countable_range fun i ↦ g i t).preimage d.injective).mono ?_
  rintro p ⟨i, _, hi, -⟩
  exact ⟨i, hi⟩

/-- A uniform countable bound suffices even for a singular continuum. -/
private theorem small_union {J : Type} (hj : #J < 𝔠) (s : J → Set Path)
    (hs : ∀ j, (s j).Countable) : #(⋃ j, s j) < 𝔠 :=
  (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le hj
    ((ciSup_le' fun j ↦ (hs j).le_aleph0).trans_lt aleph0_lt_continuum))

variable (G : Index → ℕ → Path → Path) (hc : #I < 𝔠)

include hc in
/-- Avoid reusing any second coordinate from an earlier stage. -/
private theorem fresh (a : Index) (old : ∀ b, b < a → Path) :
    ∃ t, ∀ b (h : b < a), Disjoint (Prod.snd '' forbidden d (G a) t)
      (Prod.snd '' forbidden d (G b) (old b h)) := by
  let S := ⋃ b : Iio a, Prod.snd '' forbidden d (G b) (old b b.property)
  have hs : #S < 𝔠 := small_union (cardinal_initial a) _ fun _ ↦
    (countable_forbidden d _ _).image Prod.snd
  let B := ⋃ p : I × S, isolated (G a) (d (p.1, p.2))
  have hb : #B < 𝔠 := by
    refine small_union ?_ _ (fun _ ↦ countable_isolated _ _)
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hc hs
  obtain ⟨t, -, ht⟩ := exists_outside (C := (univ : Set Path))
    (by rw [mk_univ, CantorColouring.mk_cantor]) hb
  refine ⟨t, fun b h ↦ disjoint_left.mpr ?_⟩
  rintro _ ⟨p, hp, rfl⟩ hy
  have hs' : p.2 ∈ S := mem_iUnion.mpr ⟨⟨b, h⟩, hy⟩
  exact ht (mem_iUnion.mpr ⟨(p.1, ⟨p.2, hs'⟩), hp⟩)

/-- Choose the inputs by recursion along the initial ordinal of the continuum. -/
private noncomputable def pick : Index → Path :=
  wellFounded_lt.fix fun a old ↦ (fresh d G hc a old).choose

/-- Distinct stages use disjoint sets of second coordinates. -/
private theorem separate (a b : Index) (h : b < a) :
    Disjoint (Prod.snd '' forbidden d (G a) (pick d G hc a))
      (Prod.snd '' forbidden d (G b) (pick d G hc b)) := by
  rw [pick, WellFounded.fix_eq]
  exact (fresh d G hc a (fun b _ ↦ pick d G hc b)).choose_spec b h

/-- With uncountably many indices but fewer than continuum, one can choose
a graph so that the complement of its coded image is rich for all sequences
of continuous path maps. -/
theorem exists_rich (hi : ℵ₀ < #I) (hc : #I < 𝔠) (d : I × Path ↪ Path) :
    ∃ a : Path → I, Rich (range fun t ↦ d (a t, t))ᶜ := by
  classical
  obtain ⟨G, hG⟩ := enumerate
  let P (b : Index) := forbidden d (G b) (pick d G hc b)
  have : Uncountable I := aleph0_lt_mk_iff.mp hi
  have avoid (y : Path) : ∃ j : I, ∀ b, (j, y) ∉ P b := by
    by_contra! h
    obtain ⟨a, ha⟩ := h (Classical.arbitrary I)
    refine Set.not_countable_univ (((countable_forbidden d (G a) (pick d G hc a)).image
      Prod.fst).mono ?_)
    intro j _
    obtain ⟨b, hb⟩ := h j
    have hya : y ∈ Prod.snd '' P a := ⟨_, ha, rfl⟩
    have hyb : y ∈ Prod.snd '' P b := ⟨_, hb, rfl⟩
    have eq : b = a := le_antisymm
      (le_of_not_gt fun h' ↦ disjoint_left.mp (separate d G hc _ _ h') hyb hya)
      (le_of_not_gt fun h' ↦ disjoint_left.mp (separate d G hc _ _ h') hya hyb)
    exact ⟨(j, y), eq ▸ hb, rfl⟩
  choose a ha using avoid
  refine ⟨a, fun g hg ↦ ?_⟩
  obtain ⟨b, rfl⟩ := hG g hg
  refine ⟨pick d G hc b, fun i ↦ ?_⟩
  rintro ⟨m, hm⟩ ⟨y, hy⟩
  exact ha y b ⟨i, m, hy.symm, fun u hu he ↦ hm u hu (he.trans hy)⟩

end TopologyByExample.Alpha.Transversal.UncountableCutoff
