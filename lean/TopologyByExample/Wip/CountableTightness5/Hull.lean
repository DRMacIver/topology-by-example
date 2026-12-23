/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Families
public import TopologyByExample.Wip.CountableTightness5.PiBase
import TopologyByExample.Forcing.FarRelationRows.GoodSets
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TightnessModels.IncreasingEnumeration

/-!
# Families of subspaces of compact spaces without left-separated sequences

Suppose that for each index `i` the points of the space with index `i` belong to a compact regular
family of subsets of `ω₁` which is not left-separated; a point `x` is described by the set of all
numbers of basic sets which contain it. Then the finite products of these spaces have countable
local pi-bases.

We use the relation between basic sets which says that in the compact family the closure of the
first set is contained in the second one. An uncountable free system for this relation would give,
by compactness, a sequence of points `w a` of the compact family, with basic sets `g a`, such that
`w b` belongs to the set `g a` if `a ≤ b`, but not if `b < a`. This is a left-separated sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A H : ZFSet.{u}}
variable {L i t v w x y z β γ : ZFSet.{u}}

/-- The family with index `i` in the table `H`. -/
def hull (H i : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun w ↦ ZFSet.pair i w ∈ H) (ran H)

/-- The numbers of all basic sets which contain the point `x`. -/
def trace (V : Set ZFSet.{u}) [TransitiveModel V] (U i x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ At U i γ x) (aleph1In V)

theorem mem_hull : w ∈ hull H i ↔ ZFSet.pair i w ∈ H :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ mem_ran.mpr ⟨i, h⟩)

theorem hull_mem (hH : H ∈ V) (hi : i ∈ V) : hull H i ∈ V := by
  have h := ran_mem hH
  exact sep_mem_of_definable (by zfdef) h

/-- The points of the spaces belong to compact regular families which are not left-separated. -/
structure Hulls (V : Set ZFSet.{u}) [TransitiveModel V] (X U H : ZFSet.{u}) : Prop where
  mem : H ∈ V
  regular : ∀ i ∈ X, RegularFamilyIn (aleph1In V) (hull H i)
  compact : ∀ i ∈ X, CompactFamilyIn V (aleph1In V) ZFSet.omega (hull H i)
  separable : ∀ i ∈ X, ¬ LeftSeparatedIn V (aleph1In V) (hull H i)
  trace_mem : ∀ i ∈ X, ∀ x ∈ aleph1In V, trace V U i x ∈ hull H i

/-- In the compact family with index `i` the closure of the basic set `β` is contained in the basic
set `γ`. -/
def Shrinks (H i β γ : ZFSet.{u}) : Prop :=
  ∀ w ∈ ran H, ZFSet.pair i w ∈ H → γ ∈ w ∨ ∃ k ∈ w, ∀ z ∈ ran H, ZFSet.pair i z ∈ H →
    β ∈ z → k ∉ z

/-- The table of all pairs of basic sets which are related by `Shrinks`. -/
def shrinks (V : Set ZFSet.{u}) [TransitiveModel V] (X H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ i ∈ X, ∃ β ∈ aleph1In V, ∃ γ ∈ aleph1In V,
    e = ZFSet.pair i (ZFSet.pair β γ) ∧ Shrinks H i β γ)
    (ZFSet.prod X (ZFSet.prod (aleph1In V) (aleph1In V)))

theorem at_shrinks : At (shrinks V X H) i β γ ↔
    i ∈ X ∧ β ∈ aleph1In V ∧ γ ∈ aleph1In V ∧ Shrinks H i β γ := by
  constructor
  · intro h
    obtain ⟨-, i', hi, β', hβ, γ', hγ, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hi, hβ, hγ, h⟩
  · rintro ⟨hi, hβ, hγ, h⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hβ, hγ⟩⟩,
      i, hi, β, hβ, γ, hγ, rfl, h⟩

theorem mem_trace : γ ∈ trace V U i x ↔ γ ∈ aleph1In V ∧ At U i γ x := ZFSet.mem_sep

namespace Hulls

variable (K : Hulls V X U H)

include K

/-- **Compactness.** For a free system of related neighbourhoods and a countable ordinal `m` some
point of the compact family belongs to all sets `g a` with `a < m` and to no set `g b` with
`m ≤ b`. -/
theorem exists_point (hX : X ∈ V) (hi : i ∈ X) {C d g m : ZFSet.{u}} (hC : C ∈ V)
    (hC1 : C ⊆ aleph1In V) (hd : d ∈ V) (hdf : ZFSet.IsFunc (aleph1In V) (aleph1In V) d)
    (hg : g ∈ V) (hgf : ZFSet.IsFunc (aleph1In V) (aleph1In V) g)
    (hR : ∀ c ∈ C, Shrinks H i (apply d c) (apply g c)) (hf : IsFreeSystem V U i C d g)
    (hm : m ∈ aleph1In V) : ∃ w ∈ hull H i, (∀ a ∈ C, a ∈ m → apply g a ∈ w) ∧
      ∀ b ∈ C, b ∉ m → apply g b ∉ w := by
  have h1 := aleph1In_mem (M := V)
  have hH := K.mem
  have hHr := ran_mem hH
  have hiV := trans hX hi
  have hmV := trans h1 hm
  let I := ZFSet.sep (fun j ↦ (∃ b ∈ C, b ∉ m ∧ ZFSet.pair b j ∈ g) ∨ ∃ a ∈ C, a ∈ m ∧
    ∃ δ ∈ aleph1In V, ZFSet.pair a δ ∈ d ∧ ∀ z ∈ ran H, ZFSet.pair i z ∈ H → δ ∈ z → j ∉ z)
    (aleph1In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef) h1
  obtain ⟨w, hw, hwI⟩ := K.compact i hi I hI ZFSet.sep_subset fun c _ hc ↦ by
    have hcf := FarRelationRows.FarRel.finite_of_part hc
    have hcI := hc.1
    classical
    have hch : ∀ j ∈ {j | j ∈ c}, ∃ b ∈ C, (b ∉ m ∧ j = apply g b) ∨ (b ∈ m ∧
        ∀ z ∈ hull H i, apply d b ∈ z → j ∉ z) := by
      intro j hj
      obtain ⟨-, ⟨b, hb, hbm, h⟩ | ⟨a, ha, ham, δ, -, hδ, h⟩⟩ := ZFSet.mem_sep.mp (hcI hj)
      · exact ⟨b, hb, .inl ⟨hbm, ((pair_mem_func hgf).mp h).2⟩⟩
      · refine ⟨a, ha, .inr ⟨ham, fun z hz ↦ ?_⟩⟩
        rw [← ((pair_mem_func hdf).mp hδ).2]
        exact h z (ZFSet.mem_sep.mp hz).1 (mem_hull.mp hz)
    choose! F hFC hF using hch
    obtain ⟨p, hp, hpm⟩ := CccPrecaliber.exists_finite_mem hC (hcf.toFinset.image F) fun x hx ↦ by
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hx
      exact hFC j (hcf.mem_toFinset.mp hj)
    obtain ⟨hpC, hpf⟩ := (mem_finSubsetsIn_iff hC).mp hp
    have hs (P : ZFSet.{u} → Prop) : ZFSet.sep P p ∈ b3FinSubsetsIn V C :=
      (mem_finSubsetsIn_iff hC).mpr ⟨fun x hx ↦ hpC (ZFSet.mem_sep.mp hx).1,
        hpf.subset fun x hx ↦ (ZFSet.mem_sep.mp hx).1⟩
    obtain ⟨y, hy, hya, hyb⟩ := hf _ (hs (· ∈ m)) _ (hs (· ∉ m)) fun a ha b hb ↦ by
      obtain ⟨-, ha⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨hb, hbm⟩ := ZFSet.mem_sep.mp hb
      rcases (isOrdinal_aleph1In.mem (hC1 (hpC hb))).mem_trichotomous (isOrdinal_aleph1In.mem hm)
        with h | rfl | h
      exacts [(hbm h).elim, ha, (isOrdinal_aleph1In.mem (hC1 (hpC hb))).isTransitive.mem_trans ha h]
    refine ⟨_, K.trace_mem i hi y hy, fun j hj hjy ↦ ?_⟩
    have hjp : F j ∈ p := (hpm _).mpr (Finset.mem_image_of_mem _ (hcf.mem_toFinset.mpr hj))
    rcases hF j hj with ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact hyb _ (ZFSet.mem_sep.mpr ⟨hjp, h2⟩) (h3 ▸ (mem_trace.mp hjy).2)
    · exact h3 _ (K.trace_mem i hi y hy) (mem_trace.mpr ⟨apply_mem_codomain hdf (hC1 (hpC hjp)),
        hya _ (ZFSet.mem_sep.mpr ⟨hjp, h2⟩)⟩) hjy
  have hwo := ((K.regular i hi).1 w hw).1
  refine ⟨w, hw, fun a ha ham ↦ ?_, fun b hb hbm ↦ hwI _ (ZFSet.mem_sep.mpr
    ⟨apply_mem_codomain hgf (hC1 hb), .inl ⟨b, hb, hbm, mem_of_func hgf (hC1 hb)⟩⟩)⟩
  rcases hR a ha w (ZFSet.mem_sep.mp hw).1 (mem_hull.mp hw) with h | ⟨k, hk, h⟩
  · exact h
  · exact (hwI k (ZFSet.mem_sep.mpr ⟨hwo hk, .inr ⟨a, ha, ham, _,
      apply_mem_codomain hdf (hC1 ha), mem_of_func hdf (hC1 ha), h⟩⟩) hk).elim

/-- **No free systems.** The spaces satisfy the conditions of `TightBase`. -/
theorem tightBase (hX : X ∈ V) : TightBase V X U (shrinks V X H) := by
  have h1 := aleph1In_mem (M := V)
  have hH := K.mem
  have hHr := ran_mem hH
  refine ⟨?_, fun i hi β _ γ hγ h x hx hxγ ↦ ?_, fun i hi x hx γ hγ h ↦ ?_, fun i hi x _ C hC hC1
    hCu d hd hdf g hg hgf hdg hf ↦ ?_⟩
  · unfold shrinks Shrinks
    exact sep_mem_of_definable (by zfdef) (prod_mem hX (prod_mem h1 h1))
  · have ht (y) (hy : y ∈ aleph1In V) := mem_hull.mp (K.trace_mem i hi y hy)
    obtain h2 | ⟨k, hk, h2⟩ := (at_shrinks.mp h).2.2.2 _ (mem_ran.mpr ⟨i, ht x hx⟩) (ht x hx)
    · exact (hxγ (mem_trace.mp h2).2).elim
    · obtain ⟨hk, hkx⟩ := mem_trace.mp hk
      exact ⟨k, hk, hkx, fun y hy hky hyβ ↦ h2 _ (mem_ran.mpr ⟨i, ht y hy⟩) (ht y hy)
        (mem_trace.mpr ⟨‹_›, hyβ⟩) (mem_trace.mpr ⟨hk, hky⟩)⟩
  · obtain ⟨β, hβ, h2⟩ := (K.regular i hi).2.2 _ (K.trace_mem i hi x hx) γ
      (mem_trace.mpr ⟨hγ, h⟩)
    obtain ⟨hβ, hβx⟩ := mem_trace.mp hβ
    refine ⟨β, hβ, hβx, at_shrinks.mpr ⟨hi, hβ, hγ, fun w _ hw ↦ ?_⟩⟩
    exact (h2 w (mem_hull.mpr hw)).imp_right fun ⟨k, hk, h3⟩ ↦
      ⟨k, hk, fun z _ hz ↦ h3 z (mem_hull.mpr hz)⟩
  · have hiV := trans hX hi
    have hY := hull_mem hH hiV
    obtain ⟨e, he, hef, hem, -⟩ := exists_increasing_enumeration hC hC1 hCu
    have key (α) (hα : α ∈ aleph1In V) : ∃ w ∈ hull H i, ∃ z ∈ C, ZFSet.pair α z ∈ e ∧
        (∀ j ∈ aleph1In V, ZFSet.pair z j ∈ g → j ∈ w) ∧
        ∀ b ∈ C, z ∈ b → ∀ j ∈ aleph1In V, ZFSet.pair b j ∈ g → j ∉ w := by
      have hz := apply_mem_codomain hef hα
      obtain ⟨w, hw, h2, h3⟩ := K.exists_point hX hi hC hC1 hd hdf hg hgf
        (fun c hc ↦ (at_shrinks.mp (hdg c hc).2.2).2.2.2) hf
        (isLimitOrdinal_aleph1In.2.2 _ (hC1 hz))
      refine ⟨w, hw, _, hz, mem_of_func hef hα, fun j _ hj ↦ ?_, fun b hb hzb j _ hj ↦ ?_⟩
      · rw [((pair_mem_func hgf).mp hj).2]
        exact h2 _ hz (ZFSet.mem_insert _ _)
      · rw [((pair_mem_func hgf).mp hj).2]
        refine h3 b hb fun hbz ↦ ?_
        rcases ZFSet.mem_insert_iff.mp hbz with rfl | h
        exacts [ZFSet.mem_irrefl _ hzb, ZFSet.mem_asymm h hzb]
    obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable h1 hY (by zfdef) key
    refine K.separable i hi ⟨s, hs, hsf, fun α hα ↦ ⟨_, apply_mem_codomain hsf hα,
      mem_of_func hsf hα, ?_⟩⟩
    obtain ⟨z, hz, hαz, h2, -⟩ := hsP α hα
    have hgz := apply_mem_codomain hgf (hC1 hz)
    refine ⟨_, h2 _ hgz (mem_of_func hgf (hC1 hz)), fun β hβ w _ hβw ↦ ?_⟩
    have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hα
    obtain ⟨z', -, hβz, -, h3⟩ := hsP β hβ1
    rw [((pair_mem_func hsf).mp hβw).2]
    refine h3 z hz ?_ _ hgz (mem_of_func hgf (hC1 hz))
    rw [((pair_mem_func hef).mp hαz).2, ((pair_mem_func hef).mp hβz).2]
    exact hem α hα β hβ

/-- **Countable local pi-bases.** If the points of the spaces belong to compact regular families
which are not left-separated, then the subsets of finite products of the spaces have countable local
pi-bases. This is the condition `local_pibase` of `Relevant` and `Tame`. -/
theorem local_pibase (S : Spaces V X U A) (hv : v ∈ b3FinSubsetsIn V X) (hL : L ∈ V)
    (hLs : L ⊆ tuples V X v) (ht : t ∈ L) : ∃ P ∈ V, P ⊆ tuples V X v ∧ IsCountableIn V P ∧
      (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧
      ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p →
        Within V X U s ∅ o :=
  (K.tightBase S.index_mem).local_pibase S hv hL hLs ht

/-- The spaces are regular. This is the condition `regular` of `Relevant` and `Tame`. -/
theorem regular_at (hX : X ∈ V) (hi : i ∈ X) (hx : x ∈ aleph1In V) (hγ : γ ∈ aleph1In V)
    (h : At U i γ x) : ∃ β ∈ aleph1In V, At U i β x ∧ InsideAt V U A i β ∅ γ := by
  have T := K.tightBase hX
  obtain ⟨β, hβ, h2, h3⟩ := T.regular i hi x hx γ hγ h
  exact ⟨β, hβ, h2, fun y hy _ hn ↦ T.apart i hi β hβ γ hγ h3 y hy hn⟩

end Hulls

end TopologyByExample.Forcing.SpacePromise
