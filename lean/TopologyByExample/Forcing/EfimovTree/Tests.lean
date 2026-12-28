/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Filtration
public import TopologyByExample.Forcing.EfimovTree.Codes
public import TopologyByExample.Forcing.Sorted.Reflection

/-!
# Finite tests of a coded family

The table `S` gives the branches with countable ordinals as codes. A test for a branch at
index `x` is either a singleton first difference with an earlier coded branch, or a member of
a family of finite sets. The test only uses the portions of the tables below `x`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting

namespace EfimovTree

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {δ τ 𝒦 S F E A S' F' 𝒦' x s s' t w b q L ζ α : ZFSet.{u}}

/-- A cut on first differences, or an unbounded family of finite subsets. -/
structure IsTests (N : Set ZFSet.{u}) [TransitiveModel N] (δ τ 𝒦 : ZFSet.{u}) : Prop where
  cut : τ = aleph1In N ∨ τ ∈ aleph1In N
  subset : τ ⊆ δ
  cases : (τ ≠ ∅ ∧ 𝒦 = ∅) ∨ (τ = ∅ ∧ δ = aleph1In N ∧ Sorted.IsUnbounded N 𝒦)

theorem IsTests.mem (h : IsTests N δ τ 𝒦) : τ ∈ N :=
  h.cut.elim (fun e ↦ e ▸ aleph1In_mem) (trans aleph1In_mem)

theorem IsTests.finite (h : IsTests N δ τ 𝒦) : 𝒦 ⊆ finSubsetsIn N (aleph1In N) :=
  h.cases.elim (fun h ↦ h.2 ▸ ZFSet.empty_subset _) (fun h ↦ h.2.2.subset)

theorem IsTests.full (h : IsTests N δ τ 𝒦) (hL : L ∈ 𝒦) : δ = aleph1In N :=
  h.cases.elim (fun h ↦ (ZFSet.notMem_empty L (h.2 ▸ hL)).elim) (fun h ↦ h.2.1)

/-- The row with code `t` of `S` and the branch `s` first disagree at `q`. -/
def Diverges (S t s q : ZFSet.{u}) : Prop :=
  (q ∈ s ↔ ZFSet.pair t q ∉ S) ∧ ∀ z ∈ q, z ∈ s ↔ ZFSet.pair t z ∈ S

/-- A finite set tested at index `x`, involving the coded family `F`. -/
def Test (S F τ 𝒦 x s L : ZFSet.{u}) : Prop :=
  (∃ w ∈ x, ∃ t ∈ x, ZFSet.pair w t ∈ F ∧ ∃ q ∈ w, q ∈ τ ∧ Diverges S t s q ∧ L = {q}) ∨
    (L ∈ 𝒦 ∧ L ⊆ x)

theorem Test.mono (h : Test S F τ 𝒦 x s L) (hF : F ⊆ F') : Test S F' τ 𝒦 x s L :=
  h.imp_left fun ⟨w, hw, t, ht, h, h'⟩ ↦ ⟨w, hw, t, ht, hF h, h'⟩

theorem Test.below (h : Test S F τ 𝒦 x s L) (hd : IsTests N δ τ 𝒦)
    (hx : x ∈ aleph1In N) : ∀ q ∈ L, q ∈ x ∧ q ∈ δ := by
  rcases h with ⟨w, hw, -, -, -, q, hq, hqτ, -, rfl⟩ | ⟨hL, hl⟩
  · intro z hz
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact ⟨mem_aleph1In_trans hx hq hw, hd.subset hqτ⟩
  exact fun _ hz ↦ ⟨hl hz, (hd.full hL).symm ▸ mem_aleph1_trans (hl hz) hx⟩

theorem Test.finite (h : Test S F τ 𝒦 x s L) (hd : IsTests N δ τ 𝒦) : {z | z ∈ L}.Finite := by
  rcases h with ⟨-, -, -, -, -, q, -, -, -, rfl⟩ | ⟨hL, -⟩
  · simp
  exact ((mem_finSubsetsIn_iff aleph1In_mem).mp (hd.finite hL)).2

theorem Test.mem_fin (h : Test S F τ 𝒦 x s L) (hd : IsTests N δ τ 𝒦)
    (hx : x ∈ aleph1In N) (hb : b ∈ aleph1In N) (hl : ∀ q ∈ x, q ∈ δ → q ∈ b) :
    L ∈ finSubsetsIn N b :=
  (mem_finSubsetsIn_iff (trans aleph1In_mem hb)).mpr
    ⟨fun z hz ↦ (h.below hd hx z hz).elim (hl z), h.finite hd⟩

/-- Restriction of the branch does not change the tested first differences. -/
theorem Diverges.inter (hxb : q ∈ b) (hb : b ∈ aleph1In N) :
    Diverges S t (s ∩ b) q ↔ Diverges S t s q := by
  have h {z : ZFSet.{u}} (hz : z ∈ b) : z ∈ s ∩ b ↔ z ∈ s := ZFSet.mem_inter.trans
    (and_iff_left hz)
  exact and_congr (iff_congr (h hxb) Iff.rfl)
    (forall₂_congr fun _ hz ↦ iff_congr (h (mem_aleph1In_trans hb hz hxb)) Iff.rfl)

/-- It suffices to read the three tables below `x` and the branch below `b`. -/
theorem test_congr (hd : IsTests N δ τ 𝒦) (hx : x ∈ aleph1In N) (hb : b ∈ aleph1In N)
    (hl : ∀ q ∈ x, q ∈ δ → q ∈ b)
    (hS : ∀ t ∈ x, ∀ z ∈ x, ZFSet.pair t z ∈ S' ↔ ZFSet.pair t z ∈ S)
    (hF : ∀ w ∈ x, ∀ t ∈ x, ZFSet.pair w t ∈ F' ↔ ZFSet.pair w t ∈ F)
    (hK : ∀ L, (L ∈ 𝒦' ∧ L ⊆ x) ↔ (L ∈ 𝒦 ∧ L ⊆ x)) :
    Test S' F' τ 𝒦' x (s ∩ b) L ↔ Test S F τ 𝒦 x s L := by
  refine or_congr (exists_congr fun w ↦ and_congr_right fun hw ↦ exists_congr fun t ↦
    and_congr_right fun ht ↦ and_congr (hF w hw t ht) (exists_congr fun q ↦ and_congr_right
      fun hq ↦ and_congr_right fun hqτ ↦ and_congr ?_ Iff.rfl)) (hK L)
  have hqx := mem_aleph1In_trans hx hq hw
  rw [Diverges.inter (hl q hqx (hd.subset hqτ)) hb]
  exact and_congr (iff_congr Iff.rfl (hS t ht q hqx).not)
    (forall₂_congr fun z hz ↦ iff_congr Iff.rfl (hS t ht z (mem_aleph1In_trans hx hz hqx)))

/-- Reflect the two possible kinds of tests to the same stage as the tables. -/
theorem reflect_tests [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hsort : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Sorted.SortedAt hG hβ)
    (hζ : ζ ∈ aleph2In M.carrier) (hS : S ∈ St hG (B.index_lt hζ)) (hE : E ∈ St hG (B.index_lt hζ))
    (hd : IsTests M.carrier δ τ 𝒦) (hK : 𝒦 ∈ St hG B.index_top)
    (hF : F ∈ St hG B.index_top) (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hD : Sorted.Allows S E τ F) (hP : Sorted.Meets E 𝒦 F)
    (hA : A ∈ St hG B.index_top) (hAs : IsStationaryIn (St hG B.index_top) A)
    (hFA : ∀ u ∈ A, ∃ t, ZFSet.pair u t ∈ F)
    (hloc : ∀ u ∈ A, ∀ t, ZFSet.pair u t ∈ F → Sorted.Local S τ u t) :
    ∃ F' ∈ St hG (B.index_lt hζ), ∃ 𝒦' ∈ St hG (B.index_lt hζ),
      F' ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      IsTests M.carrier δ τ 𝒦' ∧ Sorted.Allows S E τ F' ∧ Sorted.Meets E 𝒦' F' ∧
      ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧
        Sorted.Follows F' F A' := by
  have hO := aleph1In_mem (M := M.carrier)
  obtain ⟨α, hα, hs, hf⟩ := exists_later_subset hG hζ (prod_mem hO hO)
    Sorted.hasInjectionIn_square hF hFs
  have hfol : Sorted.Follows F F A := fun u hu ↦ let ⟨t, h⟩ := hFA u hu; ⟨t, h, h⟩
  rcases hd.cases with ⟨ht, rfl⟩ | ⟨rfl, rfl, hu⟩
  · obtain ⟨F', hF', hs', hd', ha⟩ := Sorted.reflect_drops_to hG hsort hα (B.index_lt hζ) hs
      hS hE (ground_subset hG _ hd.mem) hf hFs hD hF hA hAs hfol hloc
    exact ⟨F', hF', ∅, empty_mem _, hs', hd, hd',
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ha⟩
  obtain ⟨β, hβ, hs', hk⟩ := exists_later_subset hG hα (finSubsetsIn_mem hO)
    (hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In omega_subset_aleph1In
      (hasInjectionIn_refl hO)) hK hu.subset
  obtain ⟨F', hF', K', hK', hs'', hu', hm, ha⟩ := Sorted.reflect_places_to hG hsort hβ
    (B.index_lt hζ) (hs.trans hs') hE (st_mono hG _ (B.index_lt hα) hs' hf) hFs hk hu hP hF hA
    hAs hfol
  exact ⟨F', hF', K', hK', hs'', ⟨hd.cut, hd.subset, .inr ⟨rfl, rfl, hu'⟩⟩,
    fun _ _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim, hm, ha⟩

end EfimovTree

end TopologyByExample.Forcing
