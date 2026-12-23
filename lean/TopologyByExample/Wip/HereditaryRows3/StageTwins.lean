/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Wip.HereditaryRows3.NormalCopies
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Wip.HereditaryRows3.FreeTwins
import TopologyByExample.Wip.HereditaryRows3.HechlerTwins

/-!
# Generic filters for two orders which agree on a countable ordinal

Consider normal copies of the poset of finite free sets, or of Hechler forcing, in two countable
models with the same `ω₁`. Suppose that the two orders agree on a countable ordinal `δ` which is
closed under the coding. Then both orders belong to the same kind of poset, and there are generic
filters for them which agree on `δ` and contain two given conditions, if one of these is trivial or
if they have the same code and the same finite part.

* `ClosedAt`: countable ordinals which are closed under a coding.
* `IsStage`: a normal copy of one of the two posets.
* `IsStage.exists_twin`: the statement above.
* `FirstZero`, `Hechler.exists_opposite`: for Hechler forcing there are generic filters whose reals
  have different first values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `δ` is closed under the coding, and each nonempty finite subset of `δ` is the finite set
coded by an element of `δ` which contains it. -/
structure ClosedAt (O J L δ : ZFSet.{u}) : Prop where
  mem : δ ∈ O
  zero : ∅ ∈ δ
  trans : ∀ i ∈ δ, i ⊆ δ
  down : ∀ ζ ∈ δ, ∀ a i, ZFSet.pair ζ (ZFSet.pair a i) ∈ J → a ⊆ δ ∧ i ∈ δ
  up : ∀ a, a ⊆ δ → {x | x ∈ a}.Finite → ∀ s ∈ Hechler.FS.{u}, ∀ i ∈ δ, ∃ ζ ∈ δ,
    ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair ζ (ZFSet.pair s i) ∈ L
  test : ∀ c, c ⊆ δ → {x | x ∈ c}.Finite → ∃ i ∈ δ, c ⊆ i ∧ ∃ j ∈ O,
    ZFSet.pair i (ZFSet.pair c j) ∈ J

/-- The relations agree on `δ`. -/
@[expose] def SameOn (δ R R' : ZFSet.{u}) : Prop :=
  ∀ ζ ∈ δ, ∀ η ∈ δ, ZFSet.pair ζ η ∈ R ↔ ZFSet.pair ζ η ∈ R'

theorem SameOn.symm {δ R R' : ZFSet.{u}} (h : SameOn δ R R') : SameOn δ R' R :=
  fun ζ hζ η hη ↦ (h ζ hζ η hη).symm

variable {O J L Q δ : ZFSet.{u}}

namespace FreePoset

/-- A normal copy of the poset of finite free sets for the thin relation `S`. -/
structure NormalCopy (N : Set ZFSet.{u}) [TransitiveModel N] (O J Q S R e φ : ZFSet.{u}) :
    Prop where
  index : aleph1In N = O
  thin : Thin N S
  sub : R ⊆ ZFSet.prod O O
  e_mem : e ∈ N
  copy : IsCopy (freeParts N S) (promises N S) R O e
  normal : Normal (freeParts N S) (boundedSets N S) (promises N S) O Q J e φ

namespace NormalCopy

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S R e φ : ZFSet.{u}}
  (h : NormalCopy N O J Q S R e φ) (hc : Coding O J L)
  (hQ : ∀ a, a ∈ Q ↔ a ⊆ O ∧ {x | x ∈ a}.Finite)
include h hc hQ

omit hc in
private theorem mem_Q {a : ZFSet.{u}} (ha : a ∈ freeParts N S) : a ∈ Q := by
  obtain ⟨-, h2, h3, -⟩ := mem_freeParts.mp ha
  exact (hQ a).mpr ⟨h.index ▸ h2, h3⟩

omit hc in
/-- The condition with the code `(a, i)` for a free set `a`. -/
private theorem cond {ζ a i F : ZFSet.{u}} (hζ : ζ ∈ O) (ha : a ∈ freeParts N S) (hi : i ∈ O)
    (hF : F ∈ promises N S) (hJ : ZFSet.pair ζ (ZFSet.pair a i) ∈ J)
    (hφ : ZFSet.pair i F ∈ φ) : ZFSet.pair ζ (ZFSet.pair a F) ∈ e :=
  h.normal.free ζ hζ a (h.mem_Q hQ ha) i hi F hF hJ hφ ha

omit hc hQ in
private theorem cond' {ζ a i F : ZFSet.{u}} (hζ : ζ ∈ O) (haQ : a ∈ Q) (ha : a ∉ freeParts N S)
    (hi : i ∈ O) (hF : F ∈ promises N S) (hJ : ZFSet.pair ζ (ZFSet.pair a i) ∈ J)
    (hφ : ZFSet.pair i F ∈ φ) : ZFSet.pair ζ (ZFSet.pair ∅ F) ∈ e := by
  obtain ⟨_, -, rfl, h1⟩ := h.normal.notFree ζ hζ a haQ i hi F hF hJ hφ ha
  exact h1

omit hc hQ in
private theorem zero_mem : ∅ ∈ O := by
  obtain ⟨_, h0, rfl, -⟩ := h.copy.zero
  exact h0

private theorem promise_zero {F : ZFSet.{u}} (hF : F ∈ promises N S)
    (hφ : ZFSet.pair ∅ F ∈ φ) : F = ∅ := by
  obtain ⟨_, h0, rfl, h1, h2, h3⟩ := h.copy.zero
  exact (h.copy.uniq h0 h1 h1 hF h2 (h.cond hQ h0 h1 h0 hF hc.zero.1 hφ) h3).2

/-- Whether a finite set is free can be read off from the order. -/
private theorem free_iff {η c : ZFSet.{u}} (hη : η ∈ O) (hcQ : c ∈ Q) (hc0 : c ≠ ∅)
    (hJ : ZFSet.pair η (ZFSet.pair c ∅) ∈ J) :
    c ∈ freeParts N S ↔ ZFSet.pair ∅ η ∉ R := by
  obtain ⟨_, h0, rfl, h1, h2, h3⟩ := h.copy.zero
  obtain ⟨F, hF, hφ⟩ := h.normal.val ∅ h0
  obtain rfl := h.promise_zero hc hQ hF hφ
  constructor
  · intro hcf hR
    have := ((h.copy.le_iff _ h0 _ hη _ h1 _ hcf _ h2 _ h2 h3
      (h.cond hQ hη hcf h0 hF hJ hφ)).mp hR).1
    exact hc0 ((ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (this hx))
  · intro hR
    by_contra hcf
    exact hR ((h.copy.le_iff _ h0 _ hη _ h1 _ h1 _ h2 _ h2 h3
      (h.cond' hη hcQ hcf h0 hF hJ hφ)).mpr .refl)

omit hc in
/-- Whether a point is in some promised set can be read off from the order. -/
private theorem promised_iff {ζ η α i F : ZFSet.{u}} (hζ : ζ ∈ O) (hη : η ∈ O) (hi : i ∈ O)
    (hα : α ∈ O) (hJ : ZFSet.pair ζ (ZFSet.pair {α} i) ∈ J)
    (hJ' : ZFSet.pair η (ZFSet.pair ∅ i) ∈ J) (hF : F ∈ promises N S)
    (hφ : ZFSet.pair i F ∈ φ) : (∃ z ∈ F, α ∈ z) ↔ ZFSet.pair ζ η ∉ R := by
  have hs : {α} ∈ freeParts N S := mem_freeParts.mpr ⟨singleton_mem (TransitiveModel.trans
    aleph1In_mem (h.index.symm ▸ hα)), fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ h.index.symm ▸ hα,
    by simp, fun α' h1 β' h2 h3 ↦ (ZFSet.mem_irrefl β' (((ZFSet.mem_singleton.mp h1).trans
      (ZFSet.mem_singleton.mp h2).symm) ▸ h3)).elim⟩
  rw [h.copy.le_iff ζ hζ η hη _ hs _ empty_mem_freeParts F hF F hF (h.cond hQ hζ hs hi hF hJ hφ)
    (h.cond hQ hη empty_mem_freeParts hi hF hJ' hφ)]
  constructor
  · rintro ⟨z, hz, hαz⟩ hle
    exact hle.2.2 α (ZFSet.mem_singleton.mpr rfl) (ZFSet.notMem_empty α) z hz hαz
  · intro hn
    by_contra! hno
    exact hn ⟨ZFSet.empty_subset _, fun _ h ↦ h, fun x hx _ z hz ↦
      ZFSet.mem_singleton.mp hx ▸ hno z hz⟩

end NormalCopy

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {S S' R R' e e' φ φ' :
  ZFSet.{u}}

/-- If the orders agree on `δ`, then the models agree about free and bounded finite subsets
of `δ`. -/
private theorem agree (h : NormalCopy N O J Q S R e φ) (h' : NormalCopy N' O J Q S' R' e' φ')
    (hc : Coding O J L) (hQ : ∀ a, a ∈ Q ↔ a ⊆ O ∧ {x | x ∈ a}.Finite) (hO : ZFSet.IsOrdinal O)
    (hδ : ClosedAt O J L δ) (hR : SameOn δ R R') : Agree N N' S S' δ := by
  have hδs := hO.isTransitive _ hδ.mem
  have h0 := hδ.zero
  refine ⟨h'.index.trans h.index.symm, h.index.symm ▸ hδ.mem, fun c hcδ hcf ↦ ?_,
    fun c hcδ hcf ↦ ?_⟩
  · by_cases hc0 : c = ∅
    · exact hc0 ▸ iff_of_true empty_mem_freeParts empty_mem_freeParts
    obtain ⟨η, hη, hJ, -⟩ := hδ.up c hcδ hcf ∅ empty_mem_finSeqs_omega ∅ h0
    have hcQ := (hQ c).mpr ⟨hcδ.trans hδs, hcf⟩
    rw [h.free_iff hc hQ (hδs hη) hcQ hc0 hJ, h'.free_iff hc hQ (hδs hη) hcQ hc0 hJ, hR ∅ h0 η hη]
  · by_cases hc0 : c = ∅
    · have key {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}} : ∅ ∈ boundedSets N S :=
        mem_boundedSets.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun d _ hd _ ↦
          ⟨_, omega_mem_aleph1In, fun α hα ↦ (ZFSet.notMem_empty α (hd hα)).elim⟩⟩
      exact hc0 ▸ iff_of_true key key
    obtain ⟨i, hi, hci, j, hj, hJ⟩ := hδ.test c hcδ hcf
    obtain ⟨α, hα⟩ : ∃ α, α ∈ c := by
      by_contra! hno
      exact hc0 ((ZFSet.eq_empty c).mpr hno)
    have hcQ := (hQ c).mpr ⟨hcδ.trans hδs, hcf⟩
    obtain ⟨ζ, hζ, hJ1, -⟩ := hδ.up {α} (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcδ hα) (by simp) ∅
      empty_mem_finSeqs_omega i hi
    obtain ⟨η, hη, hJ2, -⟩ := hδ.up ∅ (ZFSet.empty_subset _) (by simp) ∅
      empty_mem_finSeqs_omega i hi
    have key {N : Set ZFSet.{u}} [TransitiveModel N] {S R e φ : ZFSet.{u}}
        (h : NormalCopy N O J Q S R e φ) : c ∈ boundedSets N S ↔ ZFSet.pair ζ η ∉ R := by
      obtain ⟨F, hF, hφ⟩ := h.normal.val i (hδs hi)
      obtain ⟨h1, h2⟩ := h.normal.test i (hδs hi) c hcQ j hj hJ hc0 hci F hF hφ
      rw [← h.promised_iff hQ (hδs hζ) (hδs hη) (hδs hi) (hδs (hcδ hα)) hJ1 hJ2 hF hφ]
      refine ⟨fun h3 ↦ ⟨c, h1 h3, hα⟩, fun ⟨z, hz, _⟩ ↦ ?_⟩
      by_contra h3
      exact ZFSet.notMem_empty z (h2 h3 ▸ hz)
    rw [key h, key h', hR ζ hζ η hη]

/-- Free sets which agree on `δ` give filters which agree on `δ`. -/
private theorem mem_freeSet_of (h : NormalCopy N O J Q S R e φ)
    (h' : NormalCopy N' O J Q S' R' e' φ')
    (hc : Coding O J L) (hQ : ∀ a, a ∈ Q ↔ a ⊆ O ∧ {x | x ∈ a}.Finite) (hO : ZFSet.IsOrdinal O)
    (hδ : ClosedAt O J L δ) (hR : SameOn δ R R') {X X' : ZFSet.{u}}
    (hX : ∀ x ∈ δ, x ∈ X ↔ x ∈ X') {ζ : ZFSet.{u}} (hζ : ζ ∈ δ) (hm : ζ ∈ freeSet N S O e X) :
    ζ ∈ freeSet N' S' O e' X' := by
  have hδs := hO.isTransitive _ hδ.mem
  have ha := agree h h' hc hQ hO hδ hR
  obtain ⟨hζO, s, hs, F, hF, he, hsX⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨a, haO, haf, -, -, i, hi, hJ, -⟩ := hc.total ζ hζO
  obtain ⟨haδ, hiδ⟩ := hδ.down ζ hζ a i hJ
  have haQ := (hQ a).mpr ⟨haO, haf⟩
  obtain ⟨F₁, hF₁, hφ⟩ := h.normal.val i hi
  obtain ⟨F', hF', hφ'⟩ := h'.normal.val i hi
  -- the finite part of the condition is the same in both models
  have hsδ : s ⊆ δ ∧ ZFSet.pair ζ (ZFSet.pair s F₁) ∈ e ∧ s ∈ freeParts N' S' ∧
      ZFSet.pair ζ (ZFSet.pair s F') ∈ e' := by
    by_cases haf' : a ∈ freeParts N S
    · have h1 := h.cond hQ hζO haf' hi hF₁ hJ hφ
      obtain rfl := (h.copy.uniq hζO hs haf' hF hF₁ he h1).1
      have h2 := (ha.free s haδ haf).mp haf'
      exact ⟨haδ, h1, h2, h'.cond hQ hζO h2 hi hF' hJ hφ'⟩
    · have h1 := h.cond' hζO haQ haf' hi hF₁ hJ hφ
      obtain rfl := (h.copy.uniq hζO hs empty_mem_freeParts hF hF₁ he h1).1
      exact ⟨ZFSet.empty_subset _, h1, empty_mem_freeParts,
        h'.cond' hζO haQ (fun h ↦ haf' ((ha.free a haδ haf).mpr h)) hi hF' hJ hφ'⟩
  obtain ⟨hsδ, h1, h2, h3⟩ := hsδ
  obtain rfl := (h.copy.uniq hζO hs hs hF hF₁ he h1).2
  refine ZFSet.mem_sep.mpr ⟨hζO, s, h2, F', hF', h3, fun x hx ↦ (hX x (hsδ hx)).mp (hsX.1 hx),
    fun α hα hαs z hz hαz ↦ ?_⟩
  have hαδ := hδ.trans i hiδ (h'.normal.small i hi F' hF' hφ' z hz hαz)
  obtain ⟨ξ, hξ, hJ1, -⟩ := hδ.up {α} (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hαδ) (by simp) ∅
    empty_mem_finSeqs_omega i hiδ
  obtain ⟨η, hη, hJ2, -⟩ := hδ.up ∅ (ZFSet.empty_subset _) (by simp) ∅
    empty_mem_finSeqs_omega i hiδ
  have h4 := (h'.promised_iff hQ (hδs hξ) (hδs hη) hi (hδs hαδ) hJ1 hJ2 hF' hφ').mp ⟨z, hz, hαz⟩
  rw [← hR ξ hξ η hη] at h4
  obtain ⟨z', hz', hαz'⟩ := (h.promised_iff hQ (hδs hξ) (hδs hη) hi (hδs hαδ) hJ1 hJ2 hF₁ hφ).mpr h4
  exact hsX.2 α ((hX α hαδ).mpr hα) hαs z' hz' hαz'

/-- Generic filters which agree on `δ` for two posets of finite free sets. -/
private theorem exists_twin (h : NormalCopy N O J Q S R e φ) (h' : NormalCopy N' O J Q S' R' e' φ')
    (hN : N.Countable) (hN' : N'.Countable)
    (hc : Coding O J L) (hQ : ∀ a, a ∈ Q ↔ a ⊆ O ∧ {x | x ∈ a}.Finite) (hO : ZFSet.IsOrdinal O)
    (hδ : ClosedAt O J L δ) (hR : SameOn δ R R') {ζ ζ' : ZFSet.{u}} (hζ : ζ ∈ O)
    (hζζ : ζ' = ∅ ∨ ζ' = ζ ∧ ∀ a i, ZFSet.pair ζ (ZFSet.pair a i) ∈ J → ∃ η ∈ O,
      ZFSet.pair η (ZFSet.pair a ∅) ∈ J ∧ (ZFSet.pair ∅ η ∈ R ↔ ZFSet.pair ∅ η ∈ R')) :
    ∃ g g', Hechler.IsGenericSet N O R g ∧ Hechler.IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ζ' ∈ g' ∧
      ∀ ξ ∈ δ, ξ ∈ g ↔ ξ ∈ g' := by
  have hag := agree h h' hc hQ hO hδ hR
  have hON : O ∈ N := h.index ▸ aleph1In_mem
  have hON' : O ∈ N' := h'.index ▸ aleph1In_mem
  obtain ⟨s, hs, F, hF, he⟩ := h.copy.total ζ hζ
  obtain ⟨s', hs', F', hF', hss, he'⟩ : ∃ s' ∈ freeParts N' S', ∃ F' ∈ promises N' S',
      (∀ x ∈ δ, x ∈ s ↔ x ∈ s') ∧ (ζ' = ∅ ∨ ζ' = ζ ∧ ZFSet.pair ζ (ZFSet.pair s' F') ∈ e') := by
    rcases hζζ with rfl | ⟨rfl, hζζ⟩
    · obtain ⟨hsN, -, hsf, -⟩ := mem_freeParts.mp hs
      have hδN : δ ∈ N := TransitiveModel.trans aleph1In_mem hag.mem
      have hsf' : {x | x ∈ ZFSet.sep (· ∈ δ) s}.Finite :=
        hsf.subset fun x hx ↦ (ZFSet.mem_sep.mp hx).1
      have h1 : ZFSet.sep (· ∈ δ) s ∈ freeParts N S := by
        obtain ⟨-, h2, h3, h4⟩ := mem_freeParts.mp hs
        exact mem_freeParts.mpr ⟨sep_mem_of_definable (by zfdef) hsN,
          fun x hx ↦ h2 (ZFSet.mem_sep.mp hx).1, hsf',
          fun α hα β hβ ↦ h4 α (ZFSet.mem_sep.mp hα).1 β (ZFSet.mem_sep.mp hβ).1⟩
      exact ⟨_, (hag.free _ (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) hsf').mp h1, ∅,
        empty_mem_promises h'.thin.mem, fun x hx ↦ (ZFSet.mem_sep.trans (and_iff_left hx)).symm,
        .inl rfl⟩
    · obtain ⟨a, haO, haf, -, -, i, hi, hJ, -⟩ := hc.total ζ' hζ
      have haQ := (hQ a).mpr ⟨haO, haf⟩
      obtain ⟨F₁, hF₁, hφ⟩ := h.normal.val i hi
      obtain ⟨F', hF', hφ'⟩ := h'.normal.val i hi
      have hiff : a ∈ freeParts N S ↔ a ∈ freeParts N' S' := by
        by_cases ha0 : a = ∅
        · exact ha0 ▸ iff_of_true empty_mem_freeParts empty_mem_freeParts
        obtain ⟨η, hη, hJ', hR'⟩ := hζζ a i hJ
        rw [h.free_iff hc hQ hη haQ ha0 hJ', h'.free_iff hc hQ hη haQ ha0 hJ', hR']
      by_cases haf' : a ∈ freeParts N S
      · obtain rfl := (h.copy.uniq hζ hs haf' hF hF₁ he (h.cond hQ hζ haf' hi hF₁ hJ hφ)).1
        have h2 := hiff.mp haf'
        exact ⟨s, h2, F', hF', fun _ _ ↦ Iff.rfl, .inr ⟨rfl, h'.cond hQ hζ h2 hi hF' hJ hφ'⟩⟩
      · obtain rfl := (h.copy.uniq hζ hs empty_mem_freeParts hF hF₁ he
          (h.cond' hζ haQ haf' hi hF₁ hJ hφ)).1
        exact ⟨∅, empty_mem_freeParts, F', hF', fun _ _ ↦ Iff.rfl, .inr ⟨rfl,
          h'.cond' hζ haQ (fun h ↦ haf' (hiff.mpr h)) hi hF' hJ hφ'⟩⟩
  obtain ⟨X, X', hX, hX', h1, h2, h3⟩ :=
    exists_common_free hag h.thin h'.thin hN hN' hs hF hs' hF' hss
  have hg := hX.isGenericSet h.thin.mem h.copy hON h.sub h.e_mem
  have hg' := hX'.isGenericSet h'.thin.mem h'.copy hON' h'.sub h'.e_mem
  refine ⟨_, _, hg, hg', ZFSet.mem_sep.mpr ⟨hζ, s, hs, F, hF, he, h1⟩, ?_, fun ξ hξ ↦
    ⟨mem_freeSet_of h h' hc hQ hO hδ hR h3 hξ, mem_freeSet_of h' h hc hQ hO hδ hR.symm
      (fun x hx ↦ (h3 x hx).symm) hξ⟩⟩
  rcases he' with rfl | ⟨rfl, he'⟩
  · exact hg'.zero
  · exact ZFSet.mem_sep.mpr ⟨hζ, s', hs', F', hF', he', h2⟩

end FreePoset

namespace Hechler

/-- A normal copy of Hechler forcing. -/
structure NormalCopy (N : Set ZFSet.{u}) [TransitiveModel N] (O L R e φ : ZFSet.{u}) : Prop where
  index : aleph1In N = O
  sub : R ⊆ ZFSet.prod O O
  e_mem : e ∈ N
  copy : IsCopy N R O e
  normal : Normal (funsIn N FS ZFSet.omega) O L e φ

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {R R' e e' φ φ' :
  ZFSet.{u}}

namespace NormalCopy

private theorem O_mem (h : NormalCopy N O L R e φ) : O ∈ N := h.index ▸ aleph1In_mem

private theorem zero_mem (h : NormalCopy N O L R e φ) : ∅ ∈ O :=
  h.index ▸ omega_subset_aleph1In ZFSet.omega_zero

/-- The generic filter given by a generic real. -/
private theorem isGenericSet (h : NormalCopy N O L R e φ) {x : ZFSet.{u}} (hx : IsReal N x) :
    IsGenericSet N O R (realSet N O e x) :=
  hx.isGenericSet h.copy h.O_mem h.zero_mem h.sub h.e_mem

end NormalCopy

/-- One real gives filters which agree on `δ`. -/
private theorem mem_realSet_of (h : NormalCopy N O L R e φ) (h' : NormalCopy N' O L R' e' φ')
    (hc : Coding O J L) (hO : ZFSet.IsOrdinal O) (hδ : ClosedAt O J L δ) (hR : SameOn δ R R')
    {x ζ : ZFSet.{u}} (hζ : ζ ∈ δ) (hm : ζ ∈ realSet N O e x) : ζ ∈ realSet N' O e' x := by
  have hδs := hO.isTransitive _ hδ.mem
  obtain ⟨hζO, t, ht, F, hF, he, hf⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨a, -, -, s, hs, i, hi, hJ, hL⟩ := hc.total ζ hζO
  have hiδ := (hδ.down ζ hζ a i hJ).2
  obtain ⟨F₁, hF₁, hφ⟩ := h.normal.val i hi
  obtain ⟨F', hF', hφ'⟩ := h'.normal.val i hi
  obtain ⟨rfl, rfl⟩ := h.copy.uniq hζO ht hs hF hF₁ he (h.normal.cond ζ hζO s hs i hi _ hF₁ hL hφ)
  refine ZFSet.mem_sep.mpr ⟨hζO, t, ht, F', hF', h'.normal.cond ζ hζO t ht i hi _ hF' hL hφ',
    hf.1, fun u hu k hk htu hux ↦ ?_⟩
  have hsn := snoc_mem_finSeqs hu hk
  obtain ⟨η, hη, -, hL'⟩ := hδ.up ∅ (ZFSet.empty_subset _) (by simp) _ hsn i hiδ
  have h1 : ZFSet.pair η ζ ∈ R := (h.copy.le_iff η (hδs hη) ζ hζO _ hsn t ht F hF F hF
    (h.normal.cond η (hδs hη) _ hsn i hi F hF hL' hφ) he).mpr (hLe_iff.mpr
      ⟨⟨htu.trans (subset_snoc _ _), fun v hv j hj h1 h2 ↦ hf.2 v hv j hj h1 (h2.trans hux)⟩,
        fun _ _ _ h ↦ h⟩)
  rw [hR η hη ζ hζ] at h1
  exact ((h'.copy.le_iff η (hδs hη) ζ hζO _ hsn t ht F' hF' F' hF'
    (h'.normal.cond η (hδs hη) _ hsn i hi F' hF' hL' hφ')
      (h'.normal.cond ζ hζO t ht i hi _ hF' hL hφ')).mp h1).2.2 u hu k hk htu fun _ h ↦ h

/-- Generic filters which agree on `δ` for two copies of Hechler forcing. -/
private theorem exists_twin (h : NormalCopy N O L R e φ) (h' : NormalCopy N' O L R' e' φ')
    (hN : N.Countable) (hN' : N'.Countable) (hc : Coding O J L) (hO : ZFSet.IsOrdinal O)
    (hδ : ClosedAt O J L δ) (hR : SameOn δ R R') {ζ ζ' : ZFSet.{u}} (hζ : ζ ∈ O)
    (hζζ : ζ' = ∅ ∨ ζ' = ζ) :
    ∃ g g', IsGenericSet N O R g ∧ IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ζ' ∈ g' ∧
      ∀ ξ ∈ δ, ξ ∈ g ↔ ξ ∈ g' := by
  obtain ⟨-, -, -, s, hs, i, hi, -, hL⟩ := hc.total ζ hζ
  obtain ⟨F, hF, hφ⟩ := h.normal.val i hi
  obtain ⟨F', hF', hφ'⟩ := h'.normal.val i hi
  obtain ⟨x, hx, hx', h1, h2⟩ := exists_common_real hN hN' hs hF hF'
  refine ⟨_, _, h.isGenericSet hx, h'.isGenericSet hx', ZFSet.mem_sep.mpr
    ⟨hζ, s, hs, F, hF, h.normal.cond ζ hζ s hs i hi F hF hL hφ, h1⟩, ?_, fun ξ hξ ↦
      ⟨mem_realSet_of h h' hc hO hδ hR hξ,
        mem_realSet_of h' h hc hO hδ hR.symm hξ⟩⟩
  rcases hζζ with rfl | rfl
  · exact (h'.isGenericSet hx').zero
  · exact ZFSet.mem_sep.mpr ⟨hζ, s, hs, F', hF', h'.normal.cond _ hζ s hs i hi F' hF' hL hφ', h2⟩

end Hechler

/-- The first value of the generic real given by the filter `g` is `0`. -/
@[expose] def FirstZero (O L g : ZFSet.{u}) : Prop :=
  ∃ ζ ∈ g, ∃ s ∈ Hechler.FS.{u}, ∃ i ∈ O, ZFSet.pair ζ (ZFSet.pair s i) ∈ L ∧ snoc ∅ ∅ ⊆ s

namespace Hechler

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {R R' e e' φ φ' :
  ZFSet.{u}}

/-- The first value of the real can be read off from the filter. -/
private theorem firstZero_iff (h : NormalCopy N O L R e φ) (hc : Coding O J L) {x : ZFSet.{u}}
    (hx : IsReal N x) : FirstZero O L (realSet N O e x) ↔ snoc ∅ ∅ ⊆ x := by
  constructor
  · rintro ⟨ζ, hζ, s, hs, i, hi, hL, h0⟩
    obtain ⟨hζO, t, ht, F, hF, he, hf⟩ := ZFSet.mem_sep.mp hζ
    obtain ⟨H, hH, hφ⟩ := h.normal.val i hi
    obtain rfl := (h.copy.uniq hζO ht hs hF hH he (h.normal.cond ζ hζO s hs i hi H hH hL hφ)).1
    exact h0.trans hf.1
  · intro h0
    have hF : FS.{u} ∈ N := FS_mem
    have hG := funsIn_mem hF (omega_mem (M := N))
    let D := ZFSet.sep (fun p ↦ ∃ t ∈ FS.{u}, ∃ F ∈ funsIn N FS.{u} ZFSet.omega.{u},
      p = ZFSet.pair t F ∧ t ≠ ∅) (ZFSet.prod FS (funsIn N FS.{u} ZFSet.omega.{u}))
    have hD : D ∈ N := by
      refine sep_mem_of_definable ?_ (prod_mem hF hG)
      generalize funsIn N FS.{u} ZFSet.omega.{u} = G at *
      zfdef
    obtain ⟨t, ht, F, hF, htD, hf⟩ := hx.meets D hD fun s hs F hF ↦ by
      have hk := apply_mem_codomain ((mem_funsIn FS_mem omega_mem).mp hF).2 hs
      refine ⟨_, snoc_mem_finSeqs hs hk, F, hF, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨snoc_mem_finSeqs hs hk, hF⟩, _, snoc_mem_finSeqs hs hk, F, hF, rfl, fun h ↦ ?_⟩,
        HLe.step hs hk fun _ h ↦ h⟩
      exact ZFSet.notMem_empty _ (h ▸ mem_snoc.mpr (.inl rfl))
    obtain ⟨-, t', -, F', -, hp, ht0⟩ := ZFSet.mem_sep.mp htD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have he0 := empty_mem_finSeqs_omega.{u}
    have hs0 := snoc_mem_finSeqs he0 ZFSet.omega_zero
    have hst : snoc ∅ ∅ ⊆ t := by
      obtain ⟨r, hr, -, h1, h2⟩ := hx.branch t ht _ hs0 hf.1 h0
      rcases finSeqs_prefix_linear ht hs0 hr h1 h2 with h3 | h3
      · rcases (subset_snoc_iff ht he0 ZFSet.omega_zero).mp h3 with rfl | h3
        · exact fun _ h ↦ h
        · exact (ht0 ((ZFSet.eq_empty t).mpr fun y hy ↦ ZFSet.notMem_empty y (h3 hy))).elim
      · exact h3
    obtain ⟨ζ, hζ, he⟩ := h.copy.surj t ht F hF
    obtain ⟨-, -, -, s, hs, i, hi, -, hL⟩ := hc.total ζ hζ
    obtain ⟨H, hH, hφ⟩ := h.normal.val i hi
    obtain rfl := (h.copy.uniq hζ ht hs hF hH he (h.normal.cond ζ hζ s hs i hi H hH hL hφ)).1
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, t, ht, F, hF, he, hf⟩, t, ht, i, hi, hL, hst⟩

private theorem exists_opposite_aux (h : NormalCopy N O L R e φ) (h' : NormalCopy N' O L R' e' φ')
    (hN : N.Countable) (hN' : N'.Countable) (hc : Coding O J L) {ζ : ZFSet.{u}} (hζ : ζ ∈ O) :
    ∃ g g', IsGenericSet N O R g ∧ IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ∅ ∈ g' ∧
      (FirstZero O L g ↔ ¬FirstZero O L g') := by
  obtain ⟨s, hs, F, hF, he⟩ := h.copy.total ζ hζ
  obtain ⟨x, hx, -, h1, -⟩ := exists_common_real hN hN hs hF hF
  obtain ⟨F', hF', -⟩ := h'.copy.zero
  have he0 := empty_mem_finSeqs_omega.{u}
  have h1ω := ZFSet.omega_succ ZFSet.omega_zero.{u}
  obtain ⟨y, hy, hxy⟩ : ∃ y, IsReal N' y ∧ (snoc ∅ ∅ ⊆ x ↔ ¬snoc ∅ ∅ ⊆ y) := by
    by_cases h0 : snoc ∅ ∅ ⊆ x
    · obtain ⟨y, hy, -, h2, -⟩ := exists_common_real hN' hN' (snoc_mem_finSeqs he0 h1ω) hF' hF'
      refine ⟨y, hy, iff_of_true h0 fun h3 ↦ ?_⟩
      have hs0 := snoc_mem_finSeqs he0 ZFSet.omega_zero
      have hs1 := snoc_mem_finSeqs he0 h1ω
      have key : snoc ∅ ∅ = snoc ∅ (insert ∅ ∅) := by
        obtain ⟨r, hr, -, h4, h5⟩ := hy.branch _ hs0 _ hs1 h3 h2.1
        rcases finSeqs_prefix_linear hs0 hs1 hr h4 h5 with h6 | h6
        · refine ((subset_snoc_iff hs0 he0 h1ω).mp h6).resolve_right fun h7 ↦ ?_
          exact ZFSet.notMem_empty _ (h7 (mem_snoc.mpr (.inl rfl)))
        · refine (((subset_snoc_iff hs1 he0 ZFSet.omega_zero).mp h6).resolve_right
            fun h7 ↦ ?_).symm
          exact ZFSet.notMem_empty _ (h7 (mem_snoc.mpr (.inl rfl)))
      have := snoc_inj he0 ZFSet.omega_zero h1ω key
      have h8 : (∅ : ZFSet.{u}) ∈ insert ∅ (∅ : ZFSet.{u}) := ZFSet.mem_insert ∅ ∅
      rw [← this] at h8
      exact ZFSet.notMem_empty ∅ h8
    · obtain ⟨y, hy, -, h2, -⟩ :=
        exists_common_real hN' hN' (snoc_mem_finSeqs he0 ZFSet.omega_zero) hF' hF'
      exact ⟨y, hy, iff_of_false h0 (not_not.mpr h2.1)⟩
  have hg' := h'.isGenericSet hy
  exact ⟨_, _, h.isGenericSet hx, hg', ZFSet.mem_sep.mpr ⟨hζ, s, hs, F, hF, he, h1⟩, hg'.zero,
    by rw [firstZero_iff h hc hx, firstZero_iff h' hc hy, hxy]⟩

/-- **Opposite first values.** There are generic filters for two copies of Hechler forcing whose
reals have different first values, one of which contains a given condition. -/
theorem exists_opposite (h : NormalCopy N O L R e φ) (h' : NormalCopy N' O L R' e' φ')
    (hN : N.Countable) (hN' : N'.Countable) (hc : Coding O J L) {ζ ζ' : ZFSet.{u}} (hζ : ζ ∈ O)
    (hζ' : ζ' ∈ O) (h0 : ζ = ∅ ∨ ζ' = ∅) :
    ∃ g g', IsGenericSet N O R g ∧ IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ζ' ∈ g' ∧
      (FirstZero O L g ↔ ¬FirstZero O L g') := by
  rcases h0 with rfl | rfl
  · obtain ⟨g', g, h1, h2, h3, h4, h5⟩ := exists_opposite_aux h' h hN' hN hc hζ'
    exact ⟨g, g', h2, h1, h4, h3, by rw [h5, not_not]⟩
  · exact exists_opposite_aux h h' hN hN' hc hζ

end Hechler

/-- The relation `R` is a normal copy of the poset of finite free sets of a thin relation, or of
Hechler forcing. -/
@[expose] def IsStage (N : Set ZFSet.{u}) [TransitiveModel N] (O J L Q R : ZFSet.{u}) : Prop :=
  (∃ S e φ, FreePoset.NormalCopy N O J Q S R e φ) ∨ ∃ e φ, Hechler.NormalCopy N O L R e φ

/-- **Generic filters for two orders which agree on a countable ordinal.** The given conditions are
equal or one of them is `∅`. In the first case both orders must agree on whether the finite part is
free. -/
theorem IsStage.exists_twin {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    {R R' : ZFSet.{u}} (h : IsStage N O J L Q R) (h' : IsStage N' O J L Q R') (hN : N.Countable)
    (hN' : N'.Countable) (hc : Coding O J L) (hQ : ∀ a, a ∈ Q ↔ a ⊆ O ∧ {x | x ∈ a}.Finite)
    (hO : ZFSet.IsOrdinal O) (hδ : ClosedAt O J L δ) (hR : SameOn δ R R') {ζ ζ' : ZFSet.{u}}
    (hζ : ζ ∈ O) (hζ' : ζ' ∈ O) (hζζ : ζ' = ∅ ∨ ζ = ∅ ∨ ζ' = ζ ∧ ∀ a i,
      ZFSet.pair ζ (ZFSet.pair a i) ∈ J → ∃ η ∈ O, ZFSet.pair η (ZFSet.pair a ∅) ∈ J ∧
        (ZFSet.pair ∅ η ∈ R ↔ ZFSet.pair ∅ η ∈ R')) :
    ∃ g g', Hechler.IsGenericSet N O R g ∧ Hechler.IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ζ' ∈ g' ∧
      ∀ ξ ∈ δ, ξ ∈ g ↔ ξ ∈ g' := by
  have hδs := hO.isTransitive _ hδ.mem
  -- a mark in `δ` shows which poset is used
  obtain ⟨m, hm, hJ, hL⟩ := hδ.up {∅} (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hδ.zero) (by simp) ∅
    empty_mem_finSeqs_omega ∅ hδ.zero
  have hm1 {N : Set ZFSet.{u}} [TransitiveModel N] {S R e φ : ZFSet.{u}}
      (h : FreePoset.NormalCopy N O J Q S R e φ) : ZFSet.pair ∅ m ∉ R := by
    have h0 : ∅ ∈ O := hδs hδ.zero
    have hs0 : ({∅} : ZFSet.{u}) ⊆ O := fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ h0
    refine (h.free_iff hc hQ (hδs hm) ((hQ _).mpr ⟨hs0, by simp⟩) (fun h ↦ by
      have h8 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [h] at h8
      exact ZFSet.notMem_empty ∅ h8) hJ).mp ?_
    exact FreePoset.mem_freeParts.mpr ⟨singleton_mem (empty_mem N), h.index.symm ▸ hs0, by simp,
      fun α h1 β h2 h3 ↦ (ZFSet.mem_irrefl β (((ZFSet.mem_singleton.mp h1).trans
        (ZFSet.mem_singleton.mp h2).symm) ▸ h3)).elim⟩
  have hm2 {N : Set ZFSet.{u}} [TransitiveModel N] {R e φ : ZFSet.{u}}
      (h : Hechler.NormalCopy N O L R e φ) : ZFSet.pair ∅ m ∈ R := by
    have h0 : ∅ ∈ O := hδs hδ.zero
    have he0 := empty_mem_finSeqs_omega.{u}
    obtain ⟨F, hF, hφ⟩ := h.normal.val ∅ h0
    exact (h.copy.le_iff ∅ h0 m (hδs hm) ∅ he0 ∅ he0 F hF F hF
      (h.normal.cond ∅ h0 ∅ he0 ∅ h0 F hF hc.zero.2 hφ)
        (h.normal.cond m (hδs hm) ∅ he0 ∅ h0 F hF hL hφ)).mpr .refl
  have key {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
      {R R' : ZFSet.{u}} (h : IsStage N O J L Q R) (h' : IsStage N' O J L Q R') (hN : N.Countable)
      (hN' : N'.Countable) (hR : SameOn δ R R') {ζ ζ' : ZFSet.{u}}
      (hζ : ζ ∈ O) (hζζ : ζ' = ∅ ∨ ζ' = ζ ∧ ∀ a i,
        ZFSet.pair ζ (ZFSet.pair a i) ∈ J → ∃ η ∈ O, ZFSet.pair η (ZFSet.pair a ∅) ∈ J ∧
          (ZFSet.pair ∅ η ∈ R ↔ ZFSet.pair ∅ η ∈ R')) :
      ∃ g g', Hechler.IsGenericSet N O R g ∧ Hechler.IsGenericSet N' O R' g' ∧ ζ ∈ g ∧ ζ' ∈ g' ∧
        ∀ ξ ∈ δ, ξ ∈ g ↔ ξ ∈ g' := by
    have hiff := hR ∅ hδ.zero m hm
    rcases h with ⟨S, e, φ, h⟩ | ⟨e, φ, h⟩ <;> rcases h' with ⟨S', e', φ', h'⟩ | ⟨e', φ', h'⟩
    · exact FreePoset.exists_twin h h' hN hN' hc hQ hO hδ hR hζ hζζ
    · exact (hm1 h (hiff.mpr (hm2 h'))).elim
    · exact (hm1 h' (hiff.mp (hm2 h))).elim
    · exact Hechler.exists_twin h h' hN hN' hc hO hδ hR hζ (hζζ.imp_right And.left)
  rcases hζζ with h1 | h1 | h1
  · exact key h h' hN hN' hR hζ (.inl h1)
  · obtain ⟨g', g, h2, h3, h4, h5, h6⟩ := key h' h hN' hN hR.symm hζ' (.inl h1)
    exact ⟨g, g', h3, h2, h5, h4, fun ξ hξ ↦ (h6 ξ hξ).symm⟩
  · exact key h h' hN hN' hR hζ (.inr h1)

end TopologyByExample.Forcing
