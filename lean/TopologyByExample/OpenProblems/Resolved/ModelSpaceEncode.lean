/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceCoding
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFrame

/-!
# The conditions as sets

Conditions with the properties `IsFrame` are coded by sets. This shows that the universe satisfies
the sentence which says that there is an approximation of a space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing

variable {P K : Type} [LinearOrder K] {E : P → P → Prop} {T : P → K → ℕ → K → Prop}
  {c : K → ZFSet.{0}} {d : P → ZFSet.{0}} {κ S L X : ZFSet.{0}}

/-- The sets `κ`, `S`, `L` and `X` code the points, the conditions and their relations. -/
structure IsEncoded (E : P → P → Prop) (T : P → K → ℕ → K → Prop) (c : K → ZFSet.{0})
    (d : P → ZFSet.{0}) (κ S L X : ZFSet.{0}) : Prop where
  /-- The points are coded by an ordinal. -/
  code : IsCode c κ
  /-- The conditions are coded by the elements of `S`. -/
  all : ∀ {Q : ZFSet.{0} → Prop}, (∀ z ∈ S, Q z) ↔ ∀ p, Q (d p)
  /-- The conditions are coded by the elements of `S`. -/
  ex : ∀ {Q : ZFSet.{0} → Prop}, (∃ z ∈ S, Q z) ↔ ∃ p, Q (d p)
  /-- The elements of `L` are pairs. -/
  pairs : ∀ t ∈ L, ∃ q p, t = ZFSet.pair (d q) (d p)
  /-- The set `L` codes the extension relation. -/
  ext : ∀ {q p}, ZFSet.pair (d q) (d p) ∈ L ↔ E p q
  /-- The set `X` codes the sets of points. -/
  rel : ∀ {p α n x}, In₄ X (d p) (c α) (zfNat n) (c x) ↔ T p α n x

theorem exists_isEncoded [WellFoundedLT K] : ∃ (c : K → ZFSet.{0}) (d : P → ZFSet.{0})
    (κ S L X : ZFSet.{0}), IsEncoded E T c d κ S L X := by
  obtain ⟨c, hc⟩ := exists_code K
  let _ : LinearOrder P := IsWellOrder.linearOrder WellOrderingRel
  have _ : WellFoundedLT P := (inferInstance : IsWellOrder P WellOrderingRel).wf
  obtain ⟨d, hd⟩ := exists_code P
  obtain ⟨L, hL⟩ := exists_range fun t : {t : P × P // E t.2 t.1} ↦
    ZFSet.pair (d t.val.1) (d t.val.2)
  obtain ⟨X, hX⟩ := exists_range fun t : {t : P × K × ℕ × K // T t.1 t.2.1 t.2.2.1 t.2.2.2} ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (d t.val.1) (c t.val.2.1)) (zfNat t.val.2.2.1))
      (c t.val.2.2.2)
  refine ⟨c, d, _, _, L, X, hc, hd.all, hd.ex, fun t ht ↦ ?_, fun {q p} ↦ ?_,
    fun {p α n x} ↦ ?_⟩
  · obtain ⟨t, rfl⟩ := (hL t).mp ht
    exact ⟨_, _, rfl⟩
  · rw [hL]
    constructor
    · rintro ⟨⟨⟨q', p'⟩, h⟩, he⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
      exact hd.inj h₁ ▸ hd.inj h₂ ▸ h
    · exact fun h ↦ ⟨⟨(q, p), h⟩, rfl⟩
  · rw [In₄, hX]
    constructor
    · rintro ⟨⟨⟨p', α', n', x'⟩, h⟩, he⟩
      simp only [ZFSet.pair_inj, hd.inj.eq_iff, hc.inj.eq_iff, zfNat_injective.eq_iff] at he
      obtain ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩ := he
      exact h
    · exact fun h ↦ ⟨⟨(p, α, n, x), h⟩, rfl⟩

/-- A sequence of points is coded by a set. -/
theorem exists_sequence (hc : IsCode c κ) (e : ℕ → K) : ∃ f : ZFSet.{0},
    Single ZFSet.omega κ f ∧ ∀ j x, ZFSet.pair (zfNat j) (c x) ∈ f ↔ e j = x := by
  obtain ⟨f, hf⟩ := exists_range fun j ↦ ZFSet.pair (zfNat j) (c (e j))
  have hf' (j x) : ZFSet.pair (zfNat j) (c x) ∈ f ↔ e j = x := by
    simp only [hf, ZFSet.pair_inj, zfNat_injective.eq_iff, hc.inj.eq_iff, exists_eq_left]
  refine ⟨f, ?_, hf'⟩
  simp only [Single, forall_mem_omega, hc.all, hf']
  rintro j _ _ rfl rfl
  rfl

namespace IsEncoded

variable (he : IsEncoded E T c d κ S L X) (hf : IsFrame E T)

include he

theorem cov {k : ℕ} {e : ℕ → K} {f : ZFSet.{0}} {α x : K} {r : P}
    (hs : ∀ j x, ZFSet.pair (zfNat j) (c x) ∈ f ↔ e j = x) :
    Cov ∅ (zfNat k) (c α) X f (d r) (c x) ↔ ∃ j < k, e j < α ∧ T r (e j) 0 x := by
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [Cov, exists_mem_zfNat, he.code.exBelow, hs, h₀, he.rel]
  exact exists_congr fun j ↦ and_congr_right fun _ ↦
    ⟨fun ⟨_, h, h₁, h₂⟩ ↦ h₁ ▸ ⟨h, h₂⟩, fun ⟨h, h₂⟩ ↦ ⟨_, h, rfl, h₂⟩⟩

theorem covOmega {e : ℕ → K} {f : ZFSet.{0}} {α x : K} {r : P}
    (hs : ∀ j x, ZFSet.pair (zfNat j) (c x) ∈ f ↔ e j = x) :
    Cov ∅ ZFSet.omega (c α) X f (d r) (c x) ↔ ∃ j, e j < α ∧ T r (e j) 0 x := by
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [Cov, exists_mem_omega, he.code.exBelow, hs, h₀, he.rel]
  exact exists_congr fun j ↦
    ⟨fun ⟨_, h, h₁, h₂⟩ ↦ h₁ ▸ ⟨h, h₂⟩, fun ⟨h, h₂⟩ ↦ ⟨_, h, rfl, h₂⟩⟩

theorem closed {R : ZFSet.{0}} (hR : Closed Set.univ S L R) {p q : P} {x : ZFSet.{0}}
    (h : E p q) (hx : ZFSet.pair (d p) x ∈ R) : ZFSet.pair (d q) x ∈ R := by
  simp only [Closed, he.all, he.ext] at hR
  exact hR p q h x (Set.mem_univ x) hx

include hf

theorem isPoset (ho : ∃ o, ∀ p, E o p) : IsPoset S L := by
  simp only [IsPoset, he.all, he.ex, he.ext]
  exact ⟨he.pairs, hf.refl, fun p q r h₁ h₂ ↦ hf.trans r q p h₂ h₁, ho⟩

theorem isMono : IsMono ZFSet.omega κ S L X := by
  simp only [IsMono, he.all, he.ext, he.code.all, forall_mem_omega, he.rel]
  exact fun p q h α n x ↦ hf.mono p q α n x h

theorem isLow : IsLow ∅ ZFSet.omega κ S X := by
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [IsLow, he.all, he.code.all, forall_mem_omega, h₀, he.rel, he.code.inj.eq_iff,
    he.code.lt]
  exact fun p α n x h ↦ ⟨(hf.le p α n x h).eq_or_lt, hf.zero p α n x h⟩

theorem isSelf : IsSelf ZFSet.omega κ S L X := by
  simp only [IsSelf, he.all, he.ex, he.ext, he.code.all, forall_mem_omega, he.rel]
  exact hf.self

theorem isFin : IsFin Set.univ ∅ ZFSet.omega κ S L X := by
  simp only [IsFin, he.all, he.ex, he.ext, he.code.all, he.code.allBelow, forall_mem_omega]
  intro p β α hα n
  obtain ⟨q, hq, k, e, hk, h⟩ := hf.fin p α β n hα
  obtain ⟨f, hs, hf'⟩ := exists_sequence he.code e
  refine ⟨q, hq, zfNat k, zfNat_mem_omega k, f, Set.mem_univ f, hs, ?_⟩
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [he.all, he.ex, he.ext, he.code.all, he.rel, he.cov hf']
  simp only [h₀, he.rel]
  have key {r x} : (∃ j < k, e j < α ∧ T r (e j) 0 x) ↔ ∃ j < k, T r (e j) 0 x :=
    exists_congr fun j ↦ and_congr_right fun hj ↦ and_iff_right (hk j hj)
  simpa only [key] using h

theorem isBase : IsBase Set.univ ∅ ZFSet.omega κ S L X := by
  simp only [IsBase, he.all, he.ex, he.ext, he.code.all]
  intro p α R _
  obtain ⟨q, hq, e, h⟩ := hf.base p α fun r n ↦ ZFSet.pair (d r) (zfNat n) ∈ R
  obtain ⟨f, hs, hf'⟩ := exists_sequence he.code e
  refine ⟨q, hq, f, Set.mem_univ f, hs, ?_⟩
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [Cut, he.all, he.ex, he.ext, he.code.allBelow, exists_mem_omega, he.rel,
    he.covOmega hf']
  simp only [h₀, he.rel]
  exact fun r γ hγ hr ↦ h r γ hr hγ

theorem isUnb : IsUnb Set.univ ∅ κ S L X := by
  simp only [IsUnb, he.all, he.ex, he.ext, he.code.all]
  intro ι R _ hR p
  obtain ⟨q, hq, h⟩ := hf.unb ι (fun r ζ α ↦ In₃ R (d r) (c ζ) (c α))
    (fun p q ζ α h hp ↦ he.closed hR h hp) p
  refine ⟨q, hq, ?_⟩
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [UnbAt, Late, he.all, he.ex, he.ext, he.code.all, he.code.ex, he.code.allBelow,
    he.code.exBelow, he.code.lt, not_lt, h₀, he.rel]
  refine h.imp (fun ⟨β, h⟩ ↦ ⟨β, fun r ζ hζ hr ↦ ?_⟩)
    fun ⟨ζ, hζ, h⟩ ↦ ⟨ζ, hζ, fun ξ hξ hle r α hr ↦ h ξ hle hξ r hr α⟩
  obtain ⟨s, hs, ξ, hle, hξ, h⟩ := h r hr ζ hζ
  exact ⟨s, hs, ξ, hξ, hle, h⟩

theorem isUnc : IsUnc Set.univ ZFSet.omega κ S L := by
  obtain ⟨ι, h⟩ := hf.unc
  simp only [IsUnc, he.all, he.ex, he.ext, he.code.ex]
  refine ⟨ι, fun R _ hR p ↦ ?_⟩
  obtain ⟨q, hq, h⟩ := h (fun r n y ↦ In₃ R (d r) (zfNat n) (c y))
    (fun p q n y h hp ↦ he.closed hR h hp) p
  refine ⟨q, hq, ?_⟩
  simp only [UncAt, he.all, he.ext, he.code.ex, he.code.exBelow, forall_mem_omega,
    exists_mem_omega, ne_eq, he.code.inj.eq_iff]
  exact h

end IsEncoded

/-- The universe satisfies the statement that there is an approximation. -/
theorem hasFrame_univ [WellFoundedLT K] (hf : IsFrame E T) (hK : ∀ x : K, ∃ y, x < y)
    (ho : ∃ o, ∀ p, E o p) : HasFrame Set.univ := by
  obtain ⟨c, d, κ, S, L, X, he⟩ := exists_isEncoded (E := E) (T := T)
  refine ⟨∅, Set.mem_univ _, rfl, _, Set.mem_univ _, rfl, κ, Set.mem_univ _, S, Set.mem_univ _, L,
    Set.mem_univ _, X, Set.mem_univ _, ⟨he.code.ord, ?_⟩, he.isPoset hf ho, he.isMono hf,
    he.isLow hf, he.isSelf hf, he.isFin hf, he.isBase hf, he.isUnb hf, he.isUnc hf⟩
  simp only [he.code.all, he.code.ex, he.code.lt]
  exact hK

end TopologyByExample.OpenProblems.Resolved.GenericSpace
