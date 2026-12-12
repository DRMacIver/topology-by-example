/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeControl

/-!
# A supply of codes for the stages of He's dcpo

Each ordinal is assigned a type large enough to encode new blocks with
arbitrary prescribed upper sets in earlier stages. This only describes
the codes. The order axioms are imposed separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

private abbrev Tag (X : Type) := Set X × ℕ

private structure Block (X : Type) where
  info : Data
  height : Tag X → ℚ
  rel : Tag X → Tag X → Prop
  outward : Tag X → Set X

private def Stage : Rank → Type :=
  wellFounded_lt.fix fun a old ↦
    let X := Σ b : Iio a, old b b.property
    Block X × Tag X

private abbrev Old (a : Rank) := Σ b : Iio a, Stage b

private def e (a : Rank) : Stage a ≃ Block (Old a) × Tag (Old a) :=
  Equiv.cast (by
    conv_lhs => rw [Stage, WellFounded.fix_eq]
    rfl)

/-- A code can refer to a block and a position within it at an ordinal rank. -/
structure Raw where
  /-- The stage of the code. -/
  rk : Rank
  private code : Stage rk

namespace Raw

private def incl (a : Rank) (b : Old a) : Raw := ⟨b.1,b.2⟩

private theorem earlier {a : Rank} {p : Raw} (hp : p.rk < a) : ∃ i, incl a i = p :=
  ⟨⟨⟨_,hp⟩,p.code⟩,rfl⟩

private def elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) : Raw :=
  ⟨a,(e a).symm (B,t)⟩

private theorem elt_inj {a : Rank} (B : Block (Old a)) : Function.Injective (elt B) := by
  intro s t h
  have he : (e a).symm (B,s) = (e a).symm (B,t) := by simpa [elt, Raw.mk.injEq] using h
  exact (Prod.mk.inj ((e a).symm.injective he)).2

/-- An array naming the block. -/
def info (p : Raw) : Data := (e p.rk p.code).1.info

/-- The height written at a code. -/
def ht (p : Raw) : ℚ := (e p.rk p.code).1.height (e p.rk p.code).2

/-- The indicated upper set may contain other entries of the same block and old codes. -/
def up (p : Raw) : Set Raw :=
  let b := (e p.rk p.code).1
  let t := (e p.rk p.code).2
  (elt b '' {s | b.rel t s}) ∪ incl p.rk '' b.outward t

private theorem up_elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) :
    up (elt B t) = (elt B '' {s | B.rel t s}) ∪ incl a '' B.outward t := by
  dsimp only [up, elt]
  rw [Equiv.apply_symm_apply]


/-- The position of each prospective point is coded by a set of old points and a number. -/
@[expose] def FitsStage (a : Rank) (J : Type) : Prop :=
  ∃ c : J → Set Raw × ℕ, Function.Injective c ∧ ∀ i, ∀ p ∈ (c i).1, p.rk < a

/-- Every prescribed block has a copy at any stage large enough to encode it. -/
theorem realize {J : Type} (g : Data) (a : Rank) (hj : FitsStage a J) (h : J → ℚ)
    (r : J → J → Prop) (A : J → Set Raw) (ha : ∀ i, ∀ p ∈ A i, p.rk < a) :
    ∃ x : J → Raw, (∀ i, (x i).info = g) ∧ Function.Injective x ∧ (∀ i, (x i).rk = a) ∧
      (∀ i, (x i).ht = h i) ∧
      ∀ i p, p ∈ (x i).up ↔ (∃ j, r i j ∧ x j = p) ∨ p ∈ A i := by
  classical
  obtain ⟨c,hc,hca⟩ := hj
  let t : J → Tag (Old a) := fun i ↦ (incl a ⁻¹' (c i).1, (c i).2)
  have ht : Function.Injective t := by
    have he (i) : incl a '' (t i).1 = (c i).1 :=
      image_preimage_eq_of_subset fun p hp ↦ earlier (hca i p hp)
    intro i j hij
    apply hc
    exact Prod.ext (by rw [← he, ← he, hij]) (show (t i).2 = (t j).2 from congrArg Prod.snd hij)
  let B : Block (Old a) := {
    info := g
    height := Function.extend t h (fun _ ↦ 0)
    rel := Function.extend t (fun i s ↦ ∃ j, r i j ∧ t j = s) (fun _ _ ↦ False)
    outward := Function.extend t (fun i ↦ incl a ⁻¹' A i) (fun _ ↦ ∅) }
  refine ⟨fun i ↦ elt B (t i), ?_, (elt_inj B).comp ht, fun _ ↦ rfl, fun i ↦ ?_, fun i p ↦ ?_⟩
  · intro i
    dsimp only [Raw.info, elt]
    rw [Equiv.apply_symm_apply]
  · dsimp only [Raw.ht, elt]
    rw [Equiv.apply_symm_apply]
    exact ht.extend_apply h (fun _ ↦ 0) i
  · have hr : B.rel (t i) = fun s ↦ ∃ j, r i j ∧ t j = s := by
      dsimp only [B]
      rw [ht.extend_apply]
    have he : B.outward (t i) = incl a ⁻¹' A i := by
      dsimp only [B]
      rw [ht.extend_apply]
    have hs : A i ⊆ range (incl a) := fun q hq ↦ earlier (ha i q hq)
    rw [up_elt, hr, he, image_preimage_eq_of_subset hs, mem_union]
    refine or_congr ?_ Iff.rfl
    constructor
    · rintro ⟨s, ⟨j,hj,rfl⟩, rfl⟩
      exact ⟨j,hj,rfl⟩
    · rintro ⟨j,hj,rfl⟩
      exact ⟨t j, ⟨j,hj,rfl⟩, rfl⟩

end Raw

end TopologyByExample.He
