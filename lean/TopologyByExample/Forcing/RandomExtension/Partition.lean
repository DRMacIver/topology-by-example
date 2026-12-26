/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import TopologyByExample.Forcing.RandomExtension.PartitionStage
import all TopologyByExample.Forcing.RandomExtension.PartitionReading
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.RandomExtension.PartitionStage
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory

/-!
# Closed partitions after adding random reals to a model of CH

If CH holds in the ground model, then after adding random reals Cantor space is the union of `ℵ₁`
disjoint nonempty closed sets. The closed sets are chosen in the ground model by a recursion of
length `ω₁`.

Suppose a real `x` of the extension avoids all the closed sets chosen. It is read from the generic
function along a countable support `d` by a relation `H` in the ground model, and some condition
`(d, T)` forces this. The pair `(T, H)` was considered at some stage. Since random forcing is
`ω^ω`-bounding, some closed nowhere dense set of the ground model contains `x` and is disjoint
from the sets chosen before that stage. The conditions of `T` mapped into it form a tree with a
generic branch, so it has positive measure. Hence the set chosen at that stage contains the
image of a subtree `S` of `T` of positive measure, and `(d, S)` forces `x` to lie in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel BorelIn

namespace RandomPartition

/-! ### Thin sets through a real -/

section Thin

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

private theorem isCountableIn_ran_of_func {f A X : ZFSet.{u}} (hf : f ∈ M) (hA : A ∈ M)
    (hff : ZFSet.IsFunc A X f) (hc : IsCountableIn M A) : IsCountableIn M (ran f) :=
  isCountableIn_of_hasInjectionIn (ran_mem hf) hA (hasInjectionIn_ran_of_func hA hf hff) hc

private theorem restrict_func {f A B C : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hC : C ⊆ A) :
    ZFSet.IsFunc C B (restrict f C) := by
  refine ⟨fun p hp ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨hp, i, hi, b, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
  · obtain ⟨b, hb, hu⟩ := hf.2 i (hC hi)
    exact ⟨b, pair_mem_restrict.mpr ⟨hb, hi⟩, fun c hc ↦ hu c (pair_mem_restrict.mp hc).1⟩

private theorem exists_real {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) :
    ∃ x ∈ cantorRealsIn M, s ⊆ x := by
  have hsM : s ∈ M := TransitiveModel.trans rndBinSeqs_mem hs
  obtain ⟨n, -, hf⟩ := exists_dom hs
  let P (i b : ZFSet.{u}) := ZFSet.pair i b ∈ s ∨ i ∉ dom s ∧ b = ∅
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
        ρ 0 ∉ dom (ρ 2) ∧ ρ 1 = ∅) :=
      (PureDelta0.pair_mem 0 1 2).or ((PureDelta0.mem_dom 0 2).not.and (PureDelta0.isEmpty 1))
    exact (h.toDefinable2 (M := M) [s] (by simp [hsM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hxf, hxs⟩ := exists_selector_of_definable (omega_mem (M := M))
    (zfNat_two_mem (M := M)) hP fun i _ ↦ by
      by_cases h : i ∈ dom s
      · obtain ⟨b, hb⟩ := mem_dom.mp h
        exact ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hb)).2, .inl hb⟩
      · exact ⟨∅, zero_mem_two, .inr ⟨h, rfl⟩⟩
  refine ⟨x, mem_cantorRealsIn.mpr ⟨hx, hxf⟩, fun p hp ↦ ?_⟩
  obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  have hi := isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi
  have hxi := pair_apply_mem (isFunction_of_isFunc hxf) ((dom_eq_of_isFunc hxf).symm ▸ hi)
  rcases hxs i hi with h | ⟨h, -⟩
  · rwa [(isFunction_of_isFunc hf).2 _ _ _ hp h]
  · exact (h (mem_dom.mpr ⟨b, hp⟩)).elim

private theorem down_singletonTree (x : ZFSet.{u}) : Down (singletonTree x) :=
  ⟨ZFSet.sep_subset, fun _ ht _ hs hst ↦ ZFSet.mem_sep.mpr
    ⟨hs, fun _ hp ↦ (ZFSet.mem_sep.mp ht).2 (hst hp)⟩⟩

private theorem eq_of_inTreeBody_singletonTree {x y : ZFSet.{u}} (hx : x ∈ cantorRealsIn N)
    (hy : y ∈ cantorRealsIn M) (h : InTreeBody x (singletonTree y)) : x = y := by
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hyf := (mem_cantorRealsIn.mp hy).2
  have hxy : x ⊆ y := fun p hp ↦ by
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hp)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact (ZFSet.mem_sep.mp (h _ (str_mem hx (n + 1)) str_subset)).2
      (pair_mem_restrict.mpr ⟨hp, zfNat_mem_iff.mpr n.lt_succ_self⟩)
  refine ZFSet.ext fun p ↦ ⟨fun hp ↦ hxy hp, fun hp ↦ ?_⟩
  obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hp)
  obtain ⟨c, hc, -⟩ := hxf.2 i hi
  rwa [(hyf.2 i hi).unique hp (hxy hc)]

/-- A countable family of old trees, whose bodies have no new points and are dense. -/
private theorem exists_dense_family (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ 𝒟 ∈ M, IsCountableIn M 𝒟 ∧ (∀ D ∈ 𝒟, ∃ z ∈ cantorRealsIn M, D = singletonTree z) ∧
      ∀ s ∈ rndBinSeqs, ∃ z ∈ cantorRealsIn M, s ⊆ z ∧ singletonTree z ∈ 𝒟 := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hC : cantorRealsIn M ∈ M := cantorRealsIn_mem
  let P (s D : ZFSet.{u}) := ∃ z ∈ cantorRealsIn M, s ⊆ z ∧ ∀ t ∈ rndBinSeqs, t ∈ D ↔ t ⊆ z
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ 2, ρ 0 ⊆ z ∧ ∀ t ∈ ρ 3,
        t ∈ ρ 1 ↔ t ⊆ z) :=
      PureDelta0.bex 2 ((PureDelta0.subset 1 0).and (PureDelta0.ball 4
        ((PureDelta0.mem 0 3).iff (PureDelta0.subset 0 1))))
    exact (h.toDefinable2 (M := M) [cantorRealsIn M, rndBinSeqs]
      (by simp [hB, hC])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hB (powersetIn_mem hB) hP fun s hs ↦ by
    obtain ⟨z, hz, hsz⟩ := exists_real (M := M) hs
    exact ⟨singletonTree z, (mem_powersetIn hB).mpr
      ⟨singletonTree_mem (mem_cantorRealsIn.mp hz).1, ZFSet.sep_subset⟩, z, hz, hsz,
      fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩
  have hfz (s) (hs : s ∈ rndBinSeqs) :
      ∃ z ∈ cantorRealsIn M, s ⊆ z ∧ apply f s = singletonTree z := by
    obtain ⟨z, hz, hsz, h⟩ := hfs s hs
    have hsub := ((mem_powersetIn hB).mp (apply_mem_codomain hff hs)).2
    exact ⟨z, hz, hsz, ZFSet.ext fun t ↦ ⟨fun ht ↦ ZFSet.mem_sep.mpr
      ⟨hsub ht, (h t (hsub ht)).mp ht⟩, fun ht ↦
        (h t (ZFSet.mem_sep.mp ht).1).mpr (ZFSet.mem_sep.mp ht).2⟩⟩
  refine ⟨ran f, ran_mem hf, isCountableIn_ran_of_func hf hB hff isCountableIn_rndBinSeqs,
    fun D hD ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨s, hs⟩ := mem_ran.mp hD
    obtain ⟨z, hz, -, h⟩ := hfz s (ZFSet.pair_mem_prod.mp (hff.1 hs)).1
    exact ⟨z, hz, (apply_eq_of_mem (isFunction_of_isFunc hff) hs).symm.trans h⟩
  · obtain ⟨z, hz, hsz, h⟩ := hfz s hs
    exact ⟨z, hz, hsz, h ▸ mem_ran.mpr ⟨s, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hs)⟩⟩

/-- If a real avoids countably many old closed sets, some old closed nowhere dense set contains
it and is disjoint from all of them. -/
private theorem exists_thin (hs : M ⊆ N) (hb : Bounds M N) {𝒜 x : ZFSet.{u}} (h𝒜 : 𝒜 ∈ M)
    (hc : IsCountableIn M 𝒜) (hd : ∀ A ∈ 𝒜, Down A) (hx : x ∈ cantorRealsIn N)
    (hxA : ∀ A ∈ 𝒜, ¬ InTreeBody x A) :
    ∃ K ∈ M, Thin K ∧ InTreeBody x K ∧ ∀ A ∈ 𝒜, Apart K A := by
  by_cases hxM : x ∈ M
  · have hxf := (mem_cantorRealsIn.mp hx).2
    refine ⟨singletonTree x, singletonTree_mem hxM, ⟨down_singletonTree x,
      singletonTree_isNowhereDense hxf⟩, fun s hs hsx ↦ ZFSet.mem_sep.mpr ⟨hs, hsx⟩,
      fun A hA ↦ ?_⟩
    obtain ⟨n, hn⟩ := (not_inTreeBody hx).mp (hxA A hA)
    refine ⟨zfNat n, zfNat_mem_omega n, fun t ht hdt ↦ ?_⟩
    rwa [eq_str_dom hx (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2 hdt]
  obtain ⟨𝒟, h𝒟, h𝒟c, h𝒟z, h𝒟s⟩ := exists_dense_family M
  obtain ⟨K, hK, hKd, hxK, hKA⟩ := exists_closed hs hb (union_mem h𝒜 h𝒟)
    (isCountableIn_union h𝒜 h𝒟 hc h𝒟c)
    (fun A hA ↦ by
      rcases ZFSet.mem_union.mp hA with hA | hA
      · exact hd A hA
      · obtain ⟨z, -, rfl⟩ := h𝒟z A hA
        exact down_singletonTree z) hx
    (fun A hA h ↦ by
      rcases ZFSet.mem_union.mp hA with hA | hA
      · exact hxA A hA h
      · obtain ⟨z, hz, rfl⟩ := h𝒟z A hA
        exact hxM (eq_of_inTreeBody_singletonTree hx hz h ▸ (mem_cantorRealsIn.mp hz).1))
  refine ⟨K, hK, ⟨hKd, hKd.1, fun s hs ↦ ?_⟩, hxK, fun A hA ↦
    hKA A (ZFSet.mem_union.mpr (.inl hA))⟩
  obtain ⟨z, hz, hsz, hzD⟩ := h𝒟s s hs
  obtain ⟨n, hn, h⟩ := hKA _ (ZFSet.mem_union.mpr (.inr hzD))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := eq_str hz hs hsz
  refine ⟨str z (max m n), str_mem hz _, str_mono (le_max_left m n), fun ht ↦ ?_⟩
  exact h _ (hKd.2 _ ht _ (str_mem hz n) (str_mono (le_max_right m n))) (dom_str hz n)
    (ZFSet.mem_sep.mpr ⟨str_mem hz n, str_subset⟩)

end Thin

/-! ### Forcing a real to avoid the closed sets -/

/-- The property to be forced. The variables are `g`, `y`, `x`, the generic filter, `κ`, `2`, `ω`,
the set of strings, `e`, `H` and `F`. -/
private def Escape (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ZFSet.IsFunc (ρ 4) (ρ 5) (ρ 0) ∧ ∀ p ∈ ρ 3, ∀ d T, p = ZFSet.pair d T →
    ∀ n ∈ ρ 6, ∃ t ∈ T, dom t = n ∧ Follows (ρ 0) d t) ∧
  (ZFSet.IsFunc (ρ 6) (ρ 5) (ρ 1) ∧ Follows (ρ 0) (ρ 8) (ρ 1)) ∧
  ZFSet.IsFunc (ρ 6) (ρ 5) (ρ 2) ∧
  ((∀ n ∈ ρ 6, ∃ s ∈ ρ 7, s ⊆ ρ 1 ∧ ∃ t ∈ ρ 7, dom t = n ∧ ZFSet.pair s t ∈ ρ 9) ∧
    ∀ s ∈ ρ 7, s ⊆ ρ 1 → ∀ t ∈ ρ 7, ZFSet.pair s t ∈ ρ 9 → t ⊆ ρ 2) ∧
  ∀ K ∈ ran (ρ 10), ¬ ∀ s ∈ ρ 7, s ⊆ ρ 2 → s ∈ K

private theorem pureDelta0_escape : PureDelta0 (Escape.{u}) := by
  refine PureDelta0.and ((PureDelta0.isFunc 4 5 0).and (PureDelta0.ball 3 (PureDelta0.ball_pair 0
    (PureDelta0.ball 9 (PureDelta0.bex 1 ((rnd_pureDelta0_domEq 0 1).and
      (pureDelta0_follows 5 3 0))))))) (((PureDelta0.isFunc 6 5 1).and
    (pureDelta0_follows 0 8 1)).and ((PureDelta0.isFunc 6 5 2).and (PureDelta0.and ?_ ?_)))
  · exact (PureDelta0.ball 6 (PureDelta0.bex 8 ((PureDelta0.subset 0 3).and (PureDelta0.bex 9
      ((rnd_pureDelta0_domEq 0 2).and (PureDelta0.pair_mem 1 0 12)))))).and
      (PureDelta0.ball 7 ((PureDelta0.subset 0 2).imp (PureDelta0.ball 8
        ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.subset 0 4)))))
  · exact PureDelta0.ball_ran 10 (PureDelta0.ball 8 ((PureDelta0.subset 0 4).imp
      (PureDelta0.mem 0 1))).not

/-- A real `x` read by `H` from the generic function along `e` which avoids the closed sets in the
range of `F`. -/
private def Escapes (N : Set ZFSet.{u}) [TransitiveModel N] (κ GS e H F g y x : ZFSet.{u}) :
    Prop :=
  g ∈ N ∧ GenericFun κ GS g ∧ Along N g e y ∧ x ∈ cantorRealsIn N ∧ Reads H y x ∧
    ∀ K ∈ ran F, ¬ InTreeBody x K

section Forced

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {e H F : ZFSet.{u}}

/-- An escaping real is forced to escape by some condition in the generic filter. -/
private theorem exists_forcing {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (he : e ∈ M.carrier) (hH : H ∈ M.carrier) (hF : F ∈ M.carrier) {g y x : ZFSet.{u}}
    (h : Escapes (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier κ
      (genericSet (randomPoset M.carrier κ hκ hω) G) e H F g y x) :
    ∃ p ∈ G, ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric (randomPoset M.carrier κ hκ hω) G'), p ∈ G' →
      ∃ g' y' x', Escapes (M.extend (randomPoset M.carrier κ hκ hω) hG').carrier κ
        (genericSet (randomPoset M.carrier κ hκ hω) G') e H F g' y' x' := by
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨⟨σ, hσ, hσn, rfl⟩, hgf, ⟨hy, hfy⟩, hx, hr, ha⟩ := h
  obtain ⟨⟨τ, hτ, hτn, rfl⟩, hyf⟩ := mem_cantorRealsIn.mp hy
  obtain ⟨⟨υ, hυ, hυn, rfl⟩, hxf⟩ := mem_cantorRealsIn.mp hx
  let ν : ℕ → ZFSet.{u}
    | 0 => σ | 1 => τ | 2 => υ | 3 => gDot P.P P.one | 4 => check P.one κ
    | 5 => check P.one (zfNat 2) | 6 => check P.one ZFSet.omega | 7 => check P.one rndBinSeqs
    | 8 => check P.one e | 9 => check P.one H | _ => check P.one F
  have h1 := P.one_mem
  have hν : ∀ i, ν i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _)
    · exact hσ
    · exact hτ
    · exact hυ
    · exact gDot_mem P
    · exact check_mem h1 hκ
    · exact check_mem h1 zfNat_two_mem
    · exact check_mem h1 omega_mem
    · exact check_mem h1 rndBinSeqs_mem
    · exact check_mem h1 he
    · exact check_mem h1 hH
    · exact check_mem h1 hF
  have hνn : ∀ i, IsName P.P (ν i) := by
    rintro (_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _)
    · exact hσn
    · exact hτn
    · exact hυn
    · exact isName_gDot P.one_mem_P
    all_goals exact isName_check P.one_mem_P _
  obtain ⟨φ, hφ⟩ := pureDelta0_escape.{u}.exists_formula
  have key (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') :
      (∃ p ∈ G', Forces P φ p ν) ↔ Escape (fun
        | 0 => val G' σ | 1 => val G' τ | 2 => val G' υ | 3 => genericSet P G' | 4 => κ
        | 5 => zfNat 2 | 6 => ZFSet.omega | 7 => rndBinSeqs | 8 => e | 9 => H | _ => F) := by
    have hm (i) : (val G' ∘ ν) i ∈ (M.extend P hG').carrier := ⟨_, hν i, hνn i, rfl⟩
    refine (truth_lemma hG' φ hν hνn).symm.trans
      ((hφ.2 (M.extend P hG').carrier trans _ hm).trans (Iff.of_eq (congrArg _ (funext ?_))))
    rintro (_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _)
    · rfl
    · rfl
    · rfl
    · exact val_gDot hG'.toIsFilter
    all_goals exact val_check hG'.one_mem _
  obtain ⟨p, hp, hpf⟩ := (key G hG).mpr ⟨hgf, ⟨hyf, hfy⟩, hxf, hr, ha⟩
  refine ⟨p, hp, fun G' hG' hp' ↦ ?_⟩
  obtain ⟨hgf, ⟨hyf, hfy⟩, hxf, hr, ha⟩ := (key G' hG').mp ⟨p, hp', hpf⟩
  exact ⟨_, _, _, ⟨σ, hσ, hσn, rfl⟩, hgf, ⟨mem_cantorRealsIn.mpr ⟨⟨τ, hτ, hτn, rfl⟩, hyf⟩, hfy⟩,
    mem_cantorRealsIn.mpr ⟨⟨υ, hυ, hυn, rfl⟩, hxf⟩, hr, ha⟩

/-- A string along `s₂` on the support `d` determines the string `s` on the support `e`. -/
private def Covers (e d s s₂ : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom s, ∀ ξ ∈ ran e, ZFSet.pair i ξ ∈ e →
    ∃ j ∈ dom s₂, ZFSet.pair j ξ ∈ d ∧ ∀ b ∈ ran s, ZFSet.pair i b ∈ s → ZFSet.pair j b ∈ s₂

private theorem exists_transfer {M : Set ZFSet.{u}} [TransitiveModel M] {e d H : ZFSet.{u}}
    (he : e ∈ M) (hd : d ∈ M) (hH : H ∈ M) :
    ∃ H₂ ∈ powersetIn M (ZFSet.prod rndBinSeqs rndBinSeqs), ∀ s₂ ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs,
      ZFSet.pair s₂ t ∈ H₂ ↔ ∃ s ∈ rndBinSeqs, ZFSet.pair s t ∈ H ∧ Covers e d s s₂ := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Q (s₂ t : ZFSet.{u}) := ∃ s ∈ rndBinSeqs, ZFSet.pair s t ∈ H ∧ Covers e d s s₂
  have hQ : Definable2 M Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s ∈ ρ 2, ZFSet.pair s (ρ 1) ∈ ρ 3 ∧
        ∀ i ∈ dom s, ∀ ξ ∈ ran (ρ 4), ZFSet.pair i ξ ∈ ρ 4 → ∃ j ∈ dom (ρ 0),
          ZFSet.pair j ξ ∈ ρ 5 ∧ ∀ b ∈ ran s, ZFSet.pair i b ∈ s → ZFSet.pair j b ∈ ρ 0) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.ball_dom 0
        (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.bex_dom 3
          ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.ball_ran 3
            ((PureDelta0.pair_mem 3 0 4).imp (PureDelta0.pair_mem 1 0 5)))))))))
    exact (h.toDefinable2 (M := M) [rndBinSeqs, H, e, d] (by simp [hB, hH, he, hd])).of_iff
      fun _ _ ↦ Iff.rfl
  refine ⟨_, (mem_powersetIn (prod_mem hB hB)).mpr ⟨pairSep_mem hQ hB hB, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨s, hs, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  · intro s₂ hs₂ t ht
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨s₂, hs₂, t, ht, rfl, h⟩⟩
    rintro ⟨s', -, t', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h

private theorem reads_transfer {N : Set ZFSet.{u}} [TransitiveModel N]
    {κ e d g y z x H H₂ : ZFSet.{u}} (hgf : ZFSet.IsFunc κ (zfNat 2) g)
    (hef : ZFSet.IsFunc ZFSet.omega κ e) (hdf : ZFSet.IsFunc ZFSet.omega κ d)
    (hed : ran e ⊆ ran d) (hy : Along N g e y) (hz : Along N g d z)
    (hH₂ : ∀ s₂ ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs,
      ZFSet.pair s₂ t ∈ H₂ ↔ ∃ s ∈ rndBinSeqs, ZFSet.pair s t ∈ H ∧ Covers e d s s₂)
    (h : Reads H y x) : Reads H₂ z x := by
  refine ⟨fun n hn ↦ ?_, fun s₂ hs₂ hsz t ht hst ↦ ?_⟩
  · obtain ⟨s, hs, hsy, t, ht, hdt, hst⟩ := h.1 n hn
    obtain ⟨m, rfl⟩ := eq_str hy.1 hs hsy
    obtain ⟨L, hL⟩ := exists_cover hef hdf hed m
    refine ⟨str z L, str_mem hz.1 L, str_subset, t, ht, hdt,
      (hH₂ _ (str_mem hz.1 L) t ht).mpr ⟨_, hs, hst, fun i hi ξ _ hiξ ↦ ?_⟩⟩
    obtain ⟨l, hl, hlξ⟩ := hL i (dom_str hy.1 m ▸ hi) ξ hiξ
    refine ⟨l, (dom_str hz.1 L).symm ▸ hl, hlξ, fun b _ hb ↦ pair_mem_restrict.mpr ⟨?_, hl⟩⟩
    exact hz.mem hgf (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hl) hlξ
      ((hy.follows m).apply hiξ hb)
  · obtain ⟨s, hs, hst, hc⟩ := (hH₂ s₂ hs₂ t ht).mp hst
    refine h.2 s hs (fun p hp ↦ ?_) t ht hst
    obtain ⟨m, -, hf⟩ := exists_dom hs
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    have hi := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
    obtain ⟨ξ, hξ, -⟩ := hef.2 i hi
    obtain ⟨j, -, hj, hb⟩ := hc i (mem_dom.mpr ⟨b, hp⟩) ξ (mem_ran.mpr ⟨i, hξ⟩) hξ
    exact hy.mem hgf hi hξ (hz.2.apply hj (hsz (hb b (mem_ran.mpr ⟨i, hp⟩) hp)))

/-- If some real escapes, then some condition `(d, T)` forces a real read along its own support to
escape. -/
private theorem exists_condition {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) (hF : F ∈ M.carrier) {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier)
    (ha : ∀ K ∈ ran F, ¬ InTreeBody x K) :
    ∃ d T, ZFSet.pair d T ∈ (randomPoset M.carrier κ hκ hω).P ∧
      ∃ H ∈ powersetIn M.carrier (ZFSet.prod rndBinSeqs rndBinSeqs),
        (∀ s ∈ rndBinSeqs, ∀ s' ∈ rndBinSeqs, s ⊆ s' → ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H →
          ZFSet.pair s' t ∈ H) ∧
        ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric (randomPoset M.carrier κ hκ hω) G'),
          ZFSet.pair d T ∈ G' →
          ∃ g y x, Escapes (M.extend (randomPoset M.carrier κ hκ hω) hG').carrier κ
            (genericSet (randomPoset M.carrier κ hκ hω) G') d H F g y x := by
  have hBB := prod_mem (rndBinSeqs_mem (M := M.carrier)) (rndBinSeqs_mem (M := M.carrier))
  obtain ⟨g, hgN, hg⟩ := exists_genericFun M hκ hω hG
  obtain ⟨e, he, hei, y, hy, H, hH, hr⟩ := exists_read M hκ hω hG hg hgN hx
  have hH := ((mem_powersetIn hBB).mp hH).1
  obtain ⟨p, hp, hpf⟩ := exists_forcing M hκ hω hG he hH hF ⟨hgN, hg, hy, hx, hr, ha⟩
  obtain ⟨e₀, T₀, rfl⟩ := exists_eq_cond hκ hω (hG.subset hp)
  obtain ⟨d, -, hed, hd, hle⟩ := exists_extend hκ hω (hG.subset hp) he hei.1
  obtain ⟨hdM, hdi, -⟩ := (cond_iff hκ hω).mp hd
  obtain ⟨H₂, hH₂M, hH₂⟩ := exists_transfer he hdM hH
  refine ⟨d, _, hd, H₂, hH₂M, fun s hs s' hs' hss t ht hst ↦ ?_, fun G' hG' hdG ↦ ?_⟩
  · obtain ⟨r, hr, hrt, hc⟩ := (hH₂ s hs t ht).mp hst
    refine (hH₂ s' hs' t ht).mpr ⟨r, hr, hrt, fun i hi ξ hξ hiξ ↦ ?_⟩
    obtain ⟨j, hj, hjξ, hb⟩ := hc i hi ξ hξ hiξ
    obtain ⟨c, hc⟩ := mem_dom.mp hj
    exact ⟨j, mem_dom.mpr ⟨c, hss hc⟩, hjξ, fun b hb' h ↦ hss (hb b hb' h)⟩
  · obtain ⟨g, y, x, hgN, hg, hy, hx, hr, ha⟩ := hpf G' hG' (hG'.upward hdG (hG.subset hp) hle)
    obtain ⟨z, hz⟩ := exists_along hgN (subset_genericExtension _ hG'.one_mem hdM) hg.1 hdi.1
    exact ⟨g, z, x, hgN, hg, hz, hx, reads_transfer hg.1 hei.1 hdi.1 hed hy hz hH₂ hr, ha⟩

/-- The trees which occur in conditions. -/
private theorem exists_positive_trees : ∃ 𝒜 ∈ M.carrier, ∀ d T S,
    ZFSet.pair d T ∈ (randomPoset M.carrier κ hκ hω).P →
      (S ∈ 𝒜 ↔ ZFSet.pair d S ∈ (randomPoset M.carrier κ hκ hω).P) := by
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨e, T₀, he⟩ := exists_eq_cond hκ hω P.one_mem_P
  have h0 : ZFSet.pair e T₀ ∈ P.P := he ▸ P.one_mem_P
  obtain ⟨heM, hei, hew, -⟩ := (cond_iff hκ hω).mp h0
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hd : Definable1 M.carrier (fun S ↦ ZFSet.pair e S ∈ P.P) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    exact (h.toDefinable1 (M := M.carrier) [e, P.P] (by simp [heM, P.P_mem])).of_iff
      fun _ _ ↦ Iff.rfl
  refine ⟨_, sep_mem_of_definable hd (powersetIn_mem hB), fun d T S hdT ↦ ?_⟩
  obtain ⟨hdM, hdi, hdw, -⟩ := (cond_iff hκ hω).mp hdT
  rw [ZFSet.mem_sep, mem_powersetIn hB, cond_iff hκ hω, cond_iff hκ hω]
  exact ⟨fun h ↦ ⟨hdM, hdi, hdw, h.2.2.2.2⟩, fun h ↦ ⟨⟨h.2.2.2.1, h.2.2.2.2.1.1.1⟩,
    heM, hei, hew, h.2.2.2⟩⟩

/-- If a condition `(d, T)` in the generic filter reads an escaping real, then some thin set
disjoint from countably many of the closed sets contains the image of a positive subtree. -/
private theorem exists_maps {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) {𝒜 𝒞 d T g y x : ZFSet.{u}}
    (h𝒜 : ∀ S, ZFSet.pair d S ∈ (randomPoset M.carrier κ hκ hω).P → S ∈ 𝒜)
    (hT : ZFSet.pair d T ∈ G) (hH : H ∈ M.carrier)
    (hup : ∀ s ∈ rndBinSeqs, ∀ s' ∈ rndBinSeqs, s ⊆ s' → ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H →
      ZFSet.pair s' t ∈ H)
    (h𝒞 : 𝒞 ∈ M.carrier) (h𝒞c : IsCountableIn M.carrier 𝒞) (h𝒞d : ∀ A ∈ 𝒞, Down A)
    (h𝒞F : 𝒞 ⊆ ran F)
    (h : Escapes (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier κ
      (genericSet (randomPoset M.carrier κ hκ hω) G) d H F g y x) :
    ∃ K ∈ M.carrier, Thin K ∧ Maps 𝒜 T H K ∧ ∀ A ∈ 𝒞, Apart K A := by
  obtain ⟨hgN, hg, hy, hx, hr, ha⟩ := h
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨hdM, hdi, -, hTM, hTp, -⟩ := (cond_iff hκ hω).mp (hG.subset hT)
  obtain ⟨K, hK, hKt, hxK, hKA⟩ := exists_thin
    (N := (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (bounds_of_eventually (randomPoset_omega_omega_bounding M hκ hω hG)) h𝒞 h𝒞c h𝒞d hx
    fun A hA ↦ ha A (h𝒞F hA)
  let Q (s : ZFSet.{u}) := ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H → t ∈ K
  have hQ : Definable1 M.carrier Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ t ∈ ρ 1, ZFSet.pair (ρ 0) t ∈ ρ 2 → t ∈ ρ 3) :=
      PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))
    exact (h.toDefinable1 (M := M.carrier) [rndBinSeqs, H, K] (by simp [hB, hH, hK])).of_iff
      fun _ _ ↦ Iff.rfl
  have hTd := down_iff.mpr hTp.1
  have hSt : rndIsTree (ZFSet.sep Q T) := down_iff.mp ⟨fun s hs ↦ hTd.1 (ZFSet.sep_subset hs),
    fun s' hs' s hs hss ↦ ZFSet.mem_sep.mpr ⟨hTd.2 s' (ZFSet.sep_subset hs') s hs hss,
      fun t ht hst ↦ (ZFSet.mem_sep.mp hs').2 t ht
        (hup s hs s' (hTd.1 (ZFSet.sep_subset hs')) hss t ht hst)⟩⟩
  have hSM := sep_mem_of_definable hQ hTM
  obtain ⟨S, hS, hSP, -⟩ := exists_shrink hκ hω (hG.subset hT) hSM hSt ZFSet.sep_subset
    (pos_of_branch M hκ hω hG hg hdM hdi hy hSM hSt fun n ↦ ZFSet.mem_sep.mpr
      ⟨str_mem_of_generic M hκ hω hG hg hT hy n, fun t ht hst ↦
        hxK t ht (hr.2 _ (str_mem hy.1 n) str_subset t ht hst)⟩)
  exact ⟨K, hK, hKt, ⟨S, h𝒜 S hSP, fun s hs ↦ ZFSet.sep_subset (hS hs), fun s hs ↦
    (ZFSet.mem_sep.mp (hS hs)).2⟩, hKA⟩

/-- If `(d, S)` is in the generic filter and `H` maps `S` into `K`, the real read by `H` lies in
the closed set of `K`. -/
private theorem inTreeBody_of_maps {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) {d S K g y x : ZFSet.{u}}
    (hS : ZFSet.pair d S ∈ G)
    (hK : ∀ s ∈ S, ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H → t ∈ K)
    (h : Escapes (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier κ
      (genericSet (randomPoset M.carrier κ hκ hω) G) d H F g y x) : InTreeBody x K := by
  obtain ⟨-, hg, hy, hx, hr, -⟩ := h
  refine (inTreeBody_iff_restrict (mem_cantorRealsIn.mp hx).2).mpr fun n ↦ ?_
  obtain ⟨s, hs, hsy, t, ht, hdt, hst⟩ := hr.1 _ (zfNat_mem_omega n)
  have htx := hr.2 s hs hsy t ht hst
  obtain ⟨m, rfl⟩ := eq_str hy.1 hs hsy
  have := hK _ (str_mem_of_generic M hκ hω hG hg hS hy m) t ht hst
  rwa [eq_str_dom hx ht htx hdt] at this

/-- Under CH there is a sequence of `ℵ₁` disjoint closed nowhere dense sets in the ground model
which covers the reals of every random extension. -/
private theorem exists_covering (hCH : CHIn M.carrier) :
    ∃ F ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier rndBinSeqs) F ∧
      (∀ α ∈ aleph1In M.carrier, Thin (apply F α)) ∧
      (∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, Apart (apply F α) (apply F β)) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G),
        ∀ x ∈ cantorRealsIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier,
          ∃ K ∈ ran F, InTreeBody x K := by
  obtain ⟨𝒜, h𝒜M, h𝒜⟩ := exists_positive_trees M hκ hω
  obtain ⟨F, hF, hFf, hFt, hFa, hFs⟩ := exists_stages hCH h𝒜M
  refine ⟨F, hF, hFf, hFt, hFa, fun G hG x hx ↦ ?_⟩
  by_contra! ha
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨d, T, hT, H, hH, hup, hesc⟩ := exists_condition M hκ hω hG hF hx ha
  have hHM := ((mem_powersetIn (prod_mem hB hB)).mp hH).1
  obtain ⟨-, -, -, hTM, hTp, -⟩ := (cond_iff hκ hω).mp hT
  obtain ⟨α, hα, hm⟩ := hFs T ((mem_powersetIn hB).mpr ⟨hTM, hTp.1.1⟩) H hH
  have hαM := TransitiveModel.trans aleph1In_mem hα
  have hsub {β : ZFSet.{u}} (hβ : β ∈ α) : ZFSet.pair β (apply F β) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ isOrdinal_aleph1In.isTransitive _ hα hβ)
  obtain ⟨G₁, hG₁, hT₁⟩ := exists_generic M _ hT
  obtain ⟨g₁, y₁, x₁, h₁⟩ := hesc G₁ hG₁ hT₁
  have hrM : restrict F α ∈ M.carrier := Forcing.restrict_mem hF hαM
  have hrf : ZFSet.IsFunc α (powersetIn M.carrier rndBinSeqs) (restrict F α) :=
    restrict_func hFf (isOrdinal_aleph1In.isTransitive _ hα)
  obtain ⟨K, hK, hKt, hKm, hKa⟩ := exists_maps M hκ hω hG₁ (fun S hS ↦ (h𝒜 d T S hT).mpr hS) hT₁
    hHM hup (ran_mem hrM) (isCountableIn_ran_of_func hrM hαM hrf (isCountableIn_of_mem_aleph1In hα))
    (fun A hA ↦ by
      obtain ⟨β, hβ⟩ := mem_ran.mp hA
      obtain ⟨h, hβ⟩ := pair_mem_restrict.mp hβ
      exact apply_eq_of_mem (isFunction_of_isFunc hFf) h ▸
        (hFt β (isOrdinal_aleph1In.isTransitive _ hα hβ)).1)
    (fun A hA ↦ by
      obtain ⟨β, hβ⟩ := mem_ran.mp hA
      exact mem_ran.mpr ⟨β, (pair_mem_restrict.mp hβ).1⟩) h₁
  obtain ⟨S, hS, hST, hSK⟩ := hm ⟨K, hK, hKt, hKm, fun β hβ ↦
    hKa _ (mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨hsub hβ, hβ⟩⟩)⟩
  have hSP := (h𝒜 d T S hT).mp hS
  obtain ⟨-, hdi, -, -, hSp, -⟩ := (cond_iff hκ hω).mp hSP
  obtain ⟨G₂, hG₂, hS₂⟩ := exists_generic M _ hSP
  obtain ⟨g₂, y₂, x₂, h₂⟩ := hesc G₂ hG₂ (hG₂.upward hS₂ hT ((randomPoset_le_iff hκ hω).mpr
    ⟨hSP, hT, fun _ h ↦ h, fun s hs ↦ (rndPullbackTree_self hdi hTp).symm ▸ hST hs⟩))
  exact h₂.2.2.2.2.2 _ (mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hFf)
    ((dom_eq_of_isFunc hFf).symm ▸ hα)⟩) (inTreeBody_of_maps M hκ hω hG₂ hS₂ hSK h₂)

end Forced

private theorem Apart.not_both {N : Set ZFSet.{u}} [TransitiveModel N] {S T x : ZFSet.{u}}
    (h : Apart S T) (hx : x ∈ cantorRealsIn N) (hS : InTreeBody x S) : ¬ InTreeBody x T := by
  obtain ⟨n, hn, h⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact fun hT ↦ h _ (hS _ (str_mem hx n) str_subset) (dom_str hx n)
    (hT _ (str_mem hx n) str_subset)

end RandomPartition

open RandomPartition

/-- After adding any number of random reals to a model of CH, Cantor space is the union of `ℵ₁`
disjoint nonempty closed sets. -/
theorem randomPoset_closedPartitionIn (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega.{u} ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) (hCH : CHIn M.carrier) :
    ClosedPartitionIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  let P := randomPoset M.carrier κ hκ hω
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  obtain ⟨F, hF, hFf, hFt, hFa, hFc⟩ := exists_covering M hκ hω hCH
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M P (randomPoset_hasCCC hκ hω) hG
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hC : cantorRealsIn N ∈ N := cantorRealsIn_mem
  have hrF : ran F ∈ N := ran_mem (hs hF)
  have hran {K : ZFSet.{u}} (hK : K ∈ ran F) : ∃ α ∈ aleph1In M.carrier, K = apply F α := by
    obtain ⟨α, hα⟩ := mem_ran.mp hK
    exact ⟨α, (ZFSet.pair_mem_prod.mp (hFf.1 hα)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hFf) hα).symm⟩
  let Q (K : ZFSet.{u}) := ∃ x ∈ cantorRealsIn N, InTreeBody x K
  have hQ : Definable1 N Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ρ 1, ∀ s ∈ ρ 2, s ⊆ x → s ∈ ρ 0) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))
    exact (h.toDefinable1 (M := N) [cantorRealsIn N, rndBinSeqs] (by simp [hC, hB])).of_iff
      fun _ _ ↦ Iff.rfl
  have h𝒦 := sep_mem_of_definable hQ hrF
  refine ⟨_, h𝒦, ?_, fun hc ↦ ?_, fun T hT ↦ (ZFSet.mem_sep.mp hT).2, fun x hx ↦ ?_⟩
  · exact hasInjectionIn_trans h𝒦 hrF aleph1In_mem
      (hasInjectionIn_of_subset h𝒦 ZFSet.sep_subset)
      (hasInjectionIn_ran_of_func aleph1In_mem (hs hF) (h1.symm ▸ hFf))
  · obtain ⟨x, hx, h⟩ := baire_avoid_countable_nwd h𝒦 hc fun T hT ↦ by
      obtain ⟨α, hα, rfl⟩ := hran (ZFSet.mem_sep.mp hT).1
      exact (hFt α hα).2
    obtain ⟨K, hK, hxK⟩ := hFc G hG x hx
    exact h K (ZFSet.mem_sep.mpr ⟨hK, x, hx, hxK⟩) hxK
  · obtain ⟨K, hK, hxK⟩ := hFc G hG x hx
    refine ⟨K, ⟨ZFSet.mem_sep.mpr ⟨hK, x, hx, hxK⟩, hxK⟩, ?_⟩
    rintro T ⟨hT, hxT⟩
    obtain ⟨α, hα, rfl⟩ := hran hK
    obtain ⟨β, hβ, rfl⟩ := hran (ZFSet.mem_sep.mp hT).1
    have ho := isOrdinal_aleph1In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
    · exact ((hFa β hβ α h).not_both hx hxT hxK).elim
    · rfl
    · exact ((hFa α hα β h).not_both hx hxK hxT).elim

/-- After adding `ℵ₂` random reals to a model of CH, Cantor space is the union of `ℵ₁` disjoint
nonempty closed sets. -/
theorem randomAleph2_closedPartitionIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomAleph2 M) G) (hCH : CHIn M.carrier) :
    ClosedPartitionIn (M.extend (randomAleph2 M) hG).carrier :=
  randomPoset_closedPartitionIn M _ _ hG hCH

end TopologyByExample.Forcing
