/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Covers
public import TopologyByExample.Forcing.Cichon.Families.Small

/-!
# Covering problems on internal sets

A chart is a definable correspondence between Baire graphs and the
members of a class in a transitive model. Neither unique codes nor
unique decodings are required. The induced covering minimum is
independent of the chart if the tests agree at corresponding inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- A covering problem on sets of the model. -/
structure GraphProblem where
  /-- The objects to be covered. -/
  left : ZFSet.{u} → Prop
  /-- The objects available for a covering family. -/
  right : ZFSet.{u} → Prop
  /-- The second object covers the first. -/
  test : ZFSet.{u} → ZFSet.{u} → Prop

namespace GraphProblem

/-- An internal set of at most K right-hand objects covers every left-hand object. -/
def Covers (P : GraphProblem.{u}) (N : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  ∃ D, Small N K D ∧ (∀ y ∈ D, P.right y) ∧
    ∀ x ∈ N, P.left x → ∃ y ∈ D, P.test x y

/-- The least size of such a family in the model. -/
def Minimum (P : GraphProblem.{u}) (N : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  K ∈ N ∧ IsCardinalIn N K ∧ P.Covers N K ∧ ∀ a ∈ K, ¬ P.Covers N a

/-- Reverse the sides and negate the test. -/
def dual (P : GraphProblem.{u}) : GraphProblem.{u} :=
  ⟨P.right, P.left, fun x y => ¬ P.test y x⟩

/-- Order the sections of the left side by inclusion on the internal right side. -/
def inclusion (P : GraphProblem.{u}) (N : Set ZFSet.{u}) : GraphProblem.{u} :=
  ⟨P.left, P.left, fun x z => ∀ y ∈ N, P.right y → P.test x y → P.test z y⟩

theorem Minimum.unique {N : Set ZFSet.{u}} {P : GraphProblem.{u}} {K L : ZFSet.{u}}
    (h : P.Minimum N K) (k : P.Minimum N L) : K = L := by
  rcases ZFSet.IsOrdinal.mem_trichotomous h.2.1.1 k.2.1.1 with hkl | he | hlk
  · exact (k.2.2.2 _ hkl h.2.2.1).elim
  · exact he
  · exact (h.2.2.2 _ hlk k.2.2.1).elim

end GraphProblem

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {P : GraphProblem.{u}}

/-- A definable correspondence between the internal Baire functions and a class D. -/
structure Coordinates (N : Set ZFSet.{u}) [TransitiveModel N] (D : ZFSet.{u} → Prop)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- An internal choice of representatives can be made using this formula. -/
  definable : Definable2 N R
  /-- The correspondence assigns only objects in the prescribed class. -/
  sound : ∀ f ∈ omegaFunsIn N, ∀ z ∈ N, R f z → D z
  /-- Every code has a representative. -/
  total : ∀ f ∈ omegaFunsIn N, ∃ z ∈ N, R f z
  /-- Every object is represented. -/
  onto : ∀ z ∈ N, D z → ∃ f ∈ omegaFunsIn N, R f z

/-- A real presentation of a covering problem, with one chart for each side. -/
structure Certified (N : Set ZFSet.{u}) [TransitiveModel N]
    (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) (P : GraphProblem.{u}) : Prop where
  /-- Agreement is required at every pair of corresponding objects. -/
  charts : ∃ L R, Coordinates N P.left L ∧ Coordinates N P.right R ∧
    ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, ∀ a ∈ N, ∀ b ∈ N, L f a → R g b →
    ∀ x y, ReadsReal f x → ReadsReal g y → (P.test a b ↔ r x y)

/-- An internal real already comes with its own chart. -/
theorem coordinates_eq : Coordinates N (IsFunc omega omega) Eq :=
  ⟨DefinablePred.eq TransitiveModel.nonempty 0 1,
    fun _ hf _ _ he => he ▸ (mem_omegaFunsIn.mp hf).2,
    fun _ hf => ⟨_, (mem_omegaFunsIn.mp hf).1, rfl⟩,
    fun f hf ht => ⟨f, mem_omegaFunsIn.mpr ⟨hf, ht⟩, rfl⟩⟩

namespace Certified

theorem dual (h : Certified N r P) :
    Certified N (fun x y => ¬ r y x) P.dual := by
  obtain ⟨L, R, hl, hr, he⟩ := h
  exact ⟨R, L, hr, hl, fun f hf g hg a ha b hb hfa hgb x y hx hy =>
    not_congr (he g hg f hf b hb a ha hgb hfa y x hy hx)⟩

theorem inclusion (h : Certified N r P) :
    Certified N (fun x z => ∀ y, Inside N y → r x y → r z y) (P.inclusion N) := by
  obtain ⟨L, R, hl, hr, he⟩ := h
  refine ⟨L, L, hl, hl, fun f hf g hg a ha b hb hfa hgb x z hx hz => ⟨?_, ?_⟩⟩
  · intro hp y hy hxy
    obtain ⟨t, ht, hy⟩ := inside_iff.mp hy
    obtain ⟨d, hd, htd⟩ := hr.total t ht
    exact (he g hg t ht b hb d hd hgb htd z y hz hy).mp (hp d hd (hr.sound t ht d hd htd)
      ((he f hf t ht a ha d hd hfa htd x y hx hy).mpr hxy))
  · intro hp d hd hy hxy
    obtain ⟨t, ht, htd⟩ := hr.onto d hd hy
    obtain ⟨y, hi, hy⟩ := readsReal_inside ht
    exact (he g hg t ht b hb d hd hgb htd z y hz hy).mpr (hp y hi
      ((he f hf t ht a ha d hd hfa htd x y hx hy).mp hxy))

variable {K : ZFSet.{u}}

/-- Internal choice on either side of the right chart preserves the size bound. -/
theorem covers (h : Certified N r P) (hK : K ∈ N) :
    CoversIn N r K ↔ P.Covers N K := by
  obtain ⟨L, R, hl, hr, he⟩ := h
  rw [covers_iff hK]
  constructor
  · rintro ⟨D, hd, hi, hs, hc⟩
    obtain ⟨Y, hy, hm⟩ := TransitiveModel.collection_of_definable hr.definable hd
      (fun g hg => hr.total g (hs hg))
    obtain ⟨F, hf, hfy, hto, hback⟩ := Small.matching ⟨hd, hi⟩ hK hy hr.definable hm
    refine ⟨F, hf, ?_, ?_⟩
    · intro b hb
      obtain ⟨g, hg, hgb⟩ := hback b hb
      exact hr.sound g (hs hg) b (TransitiveModel.trans hy (hfy hb)) hgb
    · intro a ha ha'
      obtain ⟨f, hfm, hfa⟩ := hl.onto a ha ha'
      obtain ⟨x, hx, hfx⟩ := readsReal_inside hfm
      obtain ⟨g, hg, y, hgy, hxy⟩ := hc x hx
      obtain ⟨b, hb, hgb⟩ := hto g hg
      exact ⟨b, hb, (he f hfm g (hs hg) a ha b (TransitiveModel.trans hf.1 hb)
        hfa hgb x y hfx hgy).mpr hxy⟩
  · rintro ⟨D, hd, hs, hc⟩
    have hr' : Definable2 N (fun a g => R g a) :=
      hr.definable.reindex (fun | 0 => 1 | _ => 0)
    obtain ⟨F, hf, hfs, hto, _⟩ := hd.matching hK omegaFunsIn_mem hr'
      (fun b hb => hr.onto b (TransitiveModel.trans hd.1 hb) (hs b hb))
    refine ⟨F, hf.1, hf.2, hfs, fun x hx => ?_⟩
    obtain ⟨f, hfm, hfx⟩ := inside_iff.mp hx
    obtain ⟨a, ha, hfa⟩ := hl.total f hfm
    obtain ⟨b, hb, hab⟩ := hc a ha (hl.sound f hfm a ha hfa)
    obtain ⟨g, hg, hgb⟩ := hto b hb
    obtain ⟨y, _, hgy⟩ := readsReal_inside (hfs hg)
    exact ⟨g, hg, y, hgy, (he f hfm g (hfs hg) a ha b (TransitiveModel.trans hd.1 hb)
      hfa hgb x y hfx hgy).mp hab⟩

/-- The internal minimum can be computed in any certified coordinates. -/
theorem minimum (h : Certified N r P) :
    MinimumIn N r K ↔ P.Minimum N K := by
  refine and_congr_right fun hK => and_congr_right fun _ =>
    and_congr (h.covers hK) (forall_congr' fun _ => forall_congr' fun ha => ?_)
  exact not_congr (h.covers (TransitiveModel.trans hK ha))

theorem independent {s : (ℕ → ℕ) → (ℕ → ℕ) → Prop} (h : Certified N r P)
    (k : Certified N s P) : MinimumIn N r K ↔ MinimumIn N s K :=
  h.minimum.trans k.minimum.symm

end Certified

end TopologyByExample.Forcing.Reflection
