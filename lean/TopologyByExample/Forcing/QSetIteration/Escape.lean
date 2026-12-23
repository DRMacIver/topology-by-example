/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Reals escaping nowhere dense sets with parameters

Fix a sequence `l` of `ℵ₁` points of Cantor space and a set `Z` of subsets of `ω`. A neighbourhood
of a member `y` of `Z` is given by a finite set `O` disjoint from `y`. A set `C` of pairs `(t, O)`
codes the open set of all `(x, y)` with `t ⊆ x` and `O` disjoint from `y` for some pair in `C`. The
sequence escapes in a model if, for every code `C` in the model, all but countably many
of the points `l ξ` have this property: `(l ξ, y)` is in the open set whenever `y ∈ Z` and the
section at `y` is dense.

With `y = ∅` this says that the sequence is a Luzin set. The parameters are needed to keep the
property in iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sets `O` and `y` are disjoint. -/
@[expose] def Avoids (O y : ZFSet.{u}) : Prop := ∀ n ∈ O, n ∉ y

/-- The section at `y` of the open set coded by `C` is dense. -/
@[expose] def WideAt (F C y : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, s ⊆ t ∧ ∃ O ∈ F, Avoids O y ∧ ZFSet.pair t O ∈ C

/-- The point `(x, y)` is not in the open set coded by `C`. -/
@[expose] def Misses (F C x y : ZFSet.{u}) : Prop :=
  ∀ t ∈ rndBinSeqs, ∀ O ∈ F, ZFSet.pair t O ∈ C → t ⊆ x → ¬ Avoids O y

/-- A sequence `l` of points of `L` indexed by `W`, a set `Z` of parameters and the set `F` of
finite sets giving neighbourhoods. -/
structure EscapeData where
  /-- The index set. -/
  W : ZFSet.{u}
  /-- The sequence of points. -/
  l : ZFSet.{u}
  /-- A set containing the points. -/
  L : ZFSet.{u}
  /-- The parameters. -/
  Z : ZFSet.{u}
  /-- The finite sets. -/
  F : ZFSet.{u}

namespace EscapeData

variable (d : EscapeData.{u})

/-- The data belong to the model `N`. -/
structure In (N : Set ZFSet.{u}) : Prop where
  W : d.W ∈ N
  l : d.l ∈ N
  L : d.L ∈ N
  Z : d.Z ∈ N
  F : d.F ∈ N
  func : ZFSet.IsFunc d.W d.L d.l

/-- The point with index `ξ` fails to escape the set coded by `C` at `y`. -/
@[expose] def Bad (C ξ y : ZFSet.{u}) : Prop :=
  ξ ∈ d.W ∧ y ∈ d.Z ∧ WideAt d.F C y ∧ ∃ x ∈ d.L, ZFSet.pair ξ x ∈ d.l ∧ Misses d.F C x y

/-- The sequence escapes all codes in `N`, with countably many exceptions for each. -/
@[expose] def Escapes (N : Set ZFSet.{u}) : Prop :=
  ∀ C ∈ N, ∃ β ∈ d.W, ∀ ξ y, d.Bad C ξ y → β ∉ ξ

/-- The data as a list, for use as parameters of formulas. -/
@[expose] def params : List ZFSet.{u} := [d.W, d.l, d.L, d.Z, d.F, rndBinSeqs]

variable {d}

/-- The parameters belong to the model. -/
theorem In.params_mem {N : Set ZFSet.{u}} [TransitiveModel N] (h : d.In N) :
    ∀ c ∈ d.params, c ∈ N := by
  simp [params, h.W, h.l, h.L, h.Z, h.F, rndBinSeqs_mem (M := N)]

/-- The data belong to every larger model. -/
theorem In.mono {N N' : Set ZFSet.{u}} (h : d.In N) (hN : N ⊆ N') : d.In N' :=
  ⟨hN h.W, hN h.l, hN h.L, hN h.Z, hN h.F, h.func⟩

end EscapeData

/-- `Avoids` is a bounded formula. -/
theorem PureDelta0.avoids (O y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Avoids (ρ O) (ρ y)) :=
  PureDelta0.ball O (PureDelta0.mem 0 (y + 1)).not

/-- `WideAt` is a bounded formula, with the set `S` of finite binary sequences as a parameter. -/
theorem PureDelta0.wideAt (S F C y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ s ∈ ρ S, ∃ t ∈ ρ S, s ⊆ t ∧ ∃ O ∈ ρ F, Avoids O (ρ y) ∧ ZFSet.pair t O ∈ ρ C) :=
  PureDelta0.ball S (PureDelta0.bex (S + 1) ((PureDelta0.subset 1 0).and
    (PureDelta0.bex (F + 2) ((PureDelta0.avoids 0 (y + 3)).and (PureDelta0.pair_mem 1 0 (C + 3))))))

/-- `Misses` is a bounded formula, with the set `S` of finite binary sequences as a parameter. -/
theorem PureDelta0.misses (S F C x y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ t ∈ ρ S, ∀ O ∈ ρ F, ZFSet.pair t O ∈ ρ C → t ⊆ ρ x → ¬ Avoids O (ρ y)) :=
  PureDelta0.ball S (PureDelta0.ball (F + 1) ((PureDelta0.pair_mem 1 0 (C + 2)).imp
    ((PureDelta0.subset 1 (x + 2)).imp (PureDelta0.avoids 0 (y + 2)).not)))

/-- `EscapeData.Bad` is a bounded formula; the parameters start at position `k`. -/
theorem PureDelta0.bad (C ξ y k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ ξ ∈ ρ k ∧ ρ y ∈ ρ (k + 3) ∧
      (∀ s ∈ ρ (k + 5), ∃ t ∈ ρ (k + 5), s ⊆ t ∧
        ∃ O ∈ ρ (k + 4), Avoids O (ρ y) ∧ ZFSet.pair t O ∈ ρ C) ∧
      ∃ x ∈ ρ (k + 2), ZFSet.pair (ρ ξ) x ∈ ρ (k + 1) ∧
        ∀ t ∈ ρ (k + 5), ∀ O ∈ ρ (k + 4), ZFSet.pair t O ∈ ρ C → t ⊆ x → ¬ Avoids O (ρ y)) :=
  (PureDelta0.mem ξ k).and ((PureDelta0.mem y (k + 3)).and
    ((PureDelta0.wideAt (k + 5) (k + 4) C y).and
      (PureDelta0.bex (k + 2) ((PureDelta0.pair_mem (ξ + 1) 0 (k + 2)).and
        (PureDelta0.misses (k + 6) (k + 5) (C + 1) 0 (y + 1))))))

namespace EscapeData

variable {d : EscapeData.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]

/-- If the sequence escapes, then a relation `Y` with unboundedly many indices contains a pair
`(η, y)` such that the points paired with parameters in any given neighbourhood of `y`
are dense in one fixed basic open set. -/
theorem Escapes.exists_dense (hd : d.In N) (h : d.Escapes N) {Y : ZFSet.{u}} (hY : Y ∈ N)
    (hs : Y ⊆ ZFSet.prod d.W d.Z)
    (hu : ∀ β ∈ d.W, ∃ ξ y, ZFSet.pair ξ y ∈ Y ∧ β ∈ ξ) :
    ∃ η y, ZFSet.pair η y ∈ Y ∧ ∃ s ∈ rndBinSeqs, ∀ O ∈ d.F, Avoids O y →
      ∀ t ∈ rndBinSeqs, s ⊆ t → ∃ ξ x y', ZFSet.pair ξ y' ∈ Y ∧ ZFSet.pair ξ x ∈ d.l ∧
        t ⊆ x ∧ Avoids O y' := by
  by_contra! hno
  let R (t O : ZFSet.{u}) := ¬ ∃ ξ ∈ d.W, ∃ x ∈ d.L, ∃ y' ∈ d.Z, ZFSet.pair ξ y' ∈ Y ∧
    ZFSet.pair ξ x ∈ d.l ∧ t ⊆ x ∧ Avoids O y'
  have hR : Definable2 N R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ¬ ∃ ξ ∈ ρ 2, ∃ x ∈ ρ 3, ∃ y' ∈ ρ 4,
        ZFSet.pair ξ y' ∈ ρ 5 ∧ ZFSet.pair ξ x ∈ ρ 6 ∧ ρ 0 ⊆ x ∧ Avoids (ρ 1) y') :=
      (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.pair_mem 2 0 8).and
        ((PureDelta0.pair_mem 2 1 9).and
          ((PureDelta0.subset 3 1).and (PureDelta0.avoids 4 0))))))).not
    exact (h.toDefinable2 (M := N) [d.W, d.L, d.Z, Y, d.l]
      (by simp [hd.W, hd.L, hd.Z, hY, hd.l])).of_iff fun _ _ ↦ Iff.rfl
  have hC := pairSep_mem hR (rndBinSeqs_mem (M := N)) hd.F
  have hCm (t O : ZFSet.{u}) : ZFSet.pair t O ∈ ZFSet.pairSep R rndBinSeqs d.F ↔
      t ∈ rndBinSeqs ∧ O ∈ d.F ∧ R t O := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨t, ha, O, hb, rfl, h⟩⟩
  obtain ⟨β, hβ, hb⟩ := h _ hC
  obtain ⟨ξ, y, hy, hβξ⟩ := hu β hβ
  obtain ⟨hξ, hyZ⟩ := ZFSet.pair_mem_prod.mp (hs hy)
  obtain ⟨x, hx, -⟩ := hd.func.2 ξ hξ
  have hxL := (ZFSet.pair_mem_prod.mp (hd.func.1 hx)).2
  refine hb ξ y ⟨hξ, hyZ, fun s hsS ↦ ?_, x, hxL, hx, fun t _ O _ hto htx ha ↦
    ((hCm t O).mp hto).2.2 ⟨ξ, hξ, x, hxL, y, hyZ, hy, hx, htx, ha⟩⟩ hβξ
  obtain ⟨O, hO, ha, t, ht, hst, hn⟩ := hno ξ y hy s hsS
  exact ⟨t, ht, hst, O, hO, ha, (hCm t O).mpr ⟨ht, hO, fun ⟨ξ', _, x', _, y', _, h1, h2, h3, h4⟩ ↦
    hn ξ' x' y' h1 h2 h3 h4⟩⟩

omit [TransitiveModel N] in
/-- Only the pairs in `rndBinSeqs × F` of a code matter. So escaping is kept by an extension without
new subsets of this product. -/
theorem Escapes.of_no_new {N' : Set ZFSet.{u}} [TransitiveModel N'] (hd : d.In N')
    (h : d.Escapes N) (hn : ∀ C ∈ N', C ⊆ ZFSet.prod rndBinSeqs d.F → C ∈ N) :
    d.Escapes N' := by
  intro C hC
  have hp := prod_mem (rndBinSeqs_mem (M := N')) hd.F
  have hm : ZFSet.sep (· ∈ C) (ZFSet.prod rndBinSeqs d.F) ∈ N' :=
    sep_mem_of_definable (DefinablePred.mem_const hC 0) hp
  obtain ⟨β, hβ, hb⟩ := h _ (hn _ hm ZFSet.sep_subset)
  refine ⟨β, hβ, fun ξ y ⟨hξ, hy, hw, x, hxL, hx, hmi⟩ ↦ hb ξ y ⟨hξ, hy, fun s hs ↦ ?_, x, hxL, hx,
    fun t ht O hO hto ↦ hmi t ht O hO (ZFSet.mem_sep.mp hto).2⟩⟩
  obtain ⟨t, ht, hst, O, hO, ha, hto⟩ := hw s hs
  exact ⟨t, ht, hst, O, hO, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩, hto⟩⟩

/-- An escaping sequence of `ℵ₁` reals is not meagre. -/
theorem Escapes.meagreUniformityEqAleph1In (hd : d.In N) (h : d.Escapes N)
    (hW : d.W = aleph1In N) (hL : d.L ⊆ cantorRealsIn N) (hZ : ∅ ∈ d.Z) (hF : ∅ ∈ d.F) :
    MeagreUniformityEqAleph1In N := by
  have hav : Avoids (∅ : ZFSet.{u}) ∅ := fun n hn ↦ (ZFSet.notMem_empty n hn).elim
  have hran : ran d.l ⊆ d.L := fun x hx ↦ by
    obtain ⟨ξ, hξ⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hd.func.1 hξ)).2
  refine ⟨ran d.l, ran_mem hd.l, ?_, hran.trans hL, fun ℱ hℱ hc hT ↦ ?_⟩
  · refine hasInjectionIn_of_hasSurjectionIn (ran_mem hd.l) aleph1In_mem ⟨d.l, hd.l, ?_, ?_⟩
    · exact hW ▸ ⟨fun z hz ↦ by
        obtain ⟨ξ, hξ, x, -, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, hd.func.2⟩
    · intro x hx
      obtain ⟨ξ, hξ⟩ := mem_ran.mp hx
      exact ⟨ξ, hW ▸ (ZFSet.pair_mem_prod.mp (hd.func.1 hξ)).1, hξ⟩
  -- For each tree the indices of points in its body are bounded.
  let R (T β : ZFSet.{u}) := ∀ ξ ∈ d.W, ∀ x ∈ d.L, ZFSet.pair ξ x ∈ d.l →
    (∀ s ∈ rndBinSeqs, s ⊆ x → s ∈ T) → β ∉ ξ
  have hR : Definable2 N R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ∀ x ∈ ρ 3, ZFSet.pair ξ x ∈ ρ 4 →
        (∀ s ∈ ρ 5, s ⊆ x → s ∈ ρ 0) → ρ 1 ∉ ξ) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
        ((PureDelta0.ball 7 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))).imp
          (PureDelta0.mem 3 1).not)))
    exact (h.toDefinable2 (M := N) [d.W, d.L, d.l, rndBinSeqs]
      (by simp [hd.W, hd.L, hd.l, rndBinSeqs_mem (M := N)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound hℱ hc hR fun T hTℱ ↦ by
    let Q (t O : ZFSet.{u}) := t ∉ T
    have hQ : Definable2 N Q := (DefinablePred.mem_const (trans hℱ hTℱ) 0).not
    obtain ⟨β, hβ, hb⟩ := h _ (pairSep_mem hQ (rndBinSeqs_mem (M := N)) hd.F)
    have hCm (t O : ZFSet.{u}) : ZFSet.pair t O ∈ ZFSet.pairSep Q rndBinSeqs d.F ↔
        t ∈ rndBinSeqs ∧ O ∈ d.F ∧ t ∉ T := by
      rw [ZFSet.mem_pairSep]
      exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨t, ha, O, hb, rfl, h⟩⟩
    refine ⟨β, hW ▸ hβ, fun ξ hξ x hxL hx hbody ↦ hb ξ ∅ ⟨hξ, hZ, fun s hs ↦ ?_, x, hxL, hx,
      fun t ht O _ hto htx _ ↦ ((hCm t O).mp hto).2.2 (hbody t ht htx)⟩⟩
    obtain ⟨t, ht, hst, htT⟩ := (hT T hTℱ).2 s hs
    exact ⟨t, ht, hst, ∅, hF, hav, (hCm t ∅).mpr ⟨ht, hF, htT⟩⟩
  obtain ⟨x, hx, -⟩ := hd.func.2 α (hW ▸ hα)
  refine ⟨x, mem_ran.mpr ⟨α, hx⟩, fun T hTℱ hb ↦ ?_⟩
  obtain ⟨γ, hγ, hγT⟩ := hαb T hTℱ
  exact hγT α (hW ▸ hα) x (ZFSet.pair_mem_prod.mp (hd.func.1 hx)).2 hx hb hγ

end EscapeData

end TopologyByExample.Forcing
