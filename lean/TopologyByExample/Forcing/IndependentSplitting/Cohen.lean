/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.Combinatorics.RelationCopies
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The covering property after adding Cohen reals

The poset `cohen N` of finite partial functions from `ω₁` to `2` adds, by means of a pairing
function `d`, one Cohen real for each countable ordinal and one further bit, its coin.

* `IsGenExt.cohen_stationaryCoveringIn`: the poset keeps the covering property;
* `IsGenExt.cohen_new`: the covering property holds in the extension for the data given by the
  new reals along a branch of the smaller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {P R σ Y S e h d x r : ZFSet.{u}} {H : Set ZFSet.{u}}

/-! ### Extensions below a condition and copies -/

/-- The conditions below `r`. -/
noncomputable def cone (P R r : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun p ↦ ZFSet.pair p r ∈ R) P

namespace IsGenExt

/-- The part of the filter below one of its members is generic below it. -/
theorem below (hX : IsGenExt N N' P R H) (hr : r ∈ H) :
    IsGenExt N N' (cone P R r) R {p | p ∈ H ∧ ZFSet.pair p r ∈ R} := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hrP := hX.subset r hr
  have hrN := trans hP hrP
  have hc {p : ZFSet.{u}} : p ∈ cone P R r ↔ p ∈ P ∧ ZFSet.pair p r ∈ R := ZFSet.mem_sep
  refine ⟨hX.subset_model, hX.aleph1_eq, sep_mem_of_definable (by tvdef) hP, hR,
    fun p hp ↦ hX.le_refl p (hc.mp hp).1, fun p hp q hq s hs ↦ hX.le_trans p (hc.mp hp).1 q
      (hc.mp hq).1 s (hc.mp hs).1, fun p hp ↦ hc.mpr ⟨hX.subset p hp.1, hp.2⟩,
    ⟨r, hr, hX.le_refl r hrP⟩, fun p hp q hq h ↦ ⟨hX.upward p hp.1 q (hc.mp hq).1 h,
      (hc.mp hq).2⟩, fun p hp q hq ↦ ?_, fun D hD hd ↦ ?_, fun C hC ↦ ?_⟩
  · obtain ⟨s, hs, h1, h2⟩ := hX.directed p hp.1 q hq.1
    exact ⟨s, ⟨hs, hX.le_trans s (hX.subset s hs) p (hX.subset p hp.1) r hrP h1 hp.2⟩, h1, h2⟩
  · obtain ⟨q, hq, h1, h2⟩ := hX.meets_below (Φ := fun q ↦ q ∈ D) (by tvdef) hr fun q hq h ↦ by
      obtain ⟨s, h1, h2, h3⟩ := hd q (hc.mpr ⟨hq, h⟩)
      exact ⟨s, (hc.mp h2).1, h3, h1⟩
    exact ⟨q, ⟨hq, h1⟩, h2⟩
  · obtain ⟨Y, hY, hT⟩ := hX.exists_table hC
    refine ⟨Y, hY, fun p hp q hq ↦ hT.mono p (hc.mp hp).1 q (hc.mp hq).1, fun i hi ↦
      (hT.mem_iff i hi).trans ⟨fun ⟨q, hq, h⟩ ↦ ?_, fun ⟨q, hq, h⟩ ↦ ⟨q, hq.1, h⟩⟩⟩
    obtain ⟨s, hs, h1, h2⟩ := hX.directed q hq r hr
    exact ⟨s, ⟨hs, h2⟩, hT.mono q (hX.subset q hq) s (hX.subset s hs) i h1 h⟩

/-- A table remains a table below a member of the filter. -/
theorem isTable_below (hX : IsGenExt N N' P R H) (hr : r ∈ H) {I C : ZFSet.{u}}
    (hT : IsTable P R H I C Y) :
    IsTable (cone P R r) R {p | p ∈ H ∧ ZFSet.pair p r ∈ R} I C Y := by
  have hc {p : ZFSet.{u}} (hp : p ∈ cone P R r) := (ZFSet.mem_sep.mp hp).1
  refine ⟨fun p hp q hq ↦ hT.mono p (hc hp) q (hc hq), fun i hi ↦
      (hT.mem_iff i hi).trans ⟨fun ⟨q, hq, h⟩ ↦ ?_, fun ⟨q, hq, h⟩ ↦ ⟨q, hq.1, h⟩⟩⟩
  obtain ⟨s, hs, h1, h2⟩ := hX.directed q hq r hr
  exact ⟨s, ⟨hs, h2⟩, hT.mono q (hX.subset q hq) s (hX.subset s hs) i h1 h⟩

/-- A copy of the preorder has a corresponding generic filter. -/
theorem of_copy (hX : IsGenExt N N' P R H) {Q L c : ZFSet.{u}} (hQ : Q ∈ N) (hL : L ∈ N)
    (hc : c ∈ N) (ht : ∀ ξ ∈ P, ∃ q ∈ Q, ZFSet.pair ξ q ∈ c)
    (hs : ∀ q ∈ Q, ∃ ξ ∈ P, ZFSet.pair ξ q ∈ c)
    (hle : ∀ ξ ∈ P, ∀ η ∈ P, ∀ p ∈ Q, ∀ q ∈ Q, ZFSet.pair ξ p ∈ c → ZFSet.pair η q ∈ c →
      (ZFSet.pair ξ η ∈ R ↔ ZFSet.pair p q ∈ L)) :
    IsGenExt N N' Q L {q | q ∈ Q ∧ ∃ ξ ∈ H, ZFSet.pair ξ q ∈ c} := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  refine ⟨hX.subset_model, hX.aleph1_eq, hQ, hL, fun p hp ↦ ?_, fun p hp q hq r hr h1 h2 ↦ ?_,
    fun p hp ↦ hp.1, ?_, fun p ⟨hp, ξ, hξ, h1⟩ q hq h ↦ ?_,
    fun p ⟨hp, ξ, hξ, h1⟩ q ⟨hq, η, hη, h2⟩ ↦ ?_, fun D hD hd ↦ ?_, fun C hC ↦ ?_⟩
  · obtain ⟨ξ, hξ, h⟩ := hs p hp
    exact (hle ξ hξ ξ hξ p hp p hp h h).mp (hX.le_refl ξ hξ)
  · obtain ⟨ξ, hξ, h3⟩ := hs p hp
    obtain ⟨η, hη, h4⟩ := hs q hq
    obtain ⟨ζ, hζ, h5⟩ := hs r hr
    exact (hle ξ hξ ζ hζ p hp r hr h3 h5).mp (hX.le_trans ξ hξ η hη ζ hζ
      ((hle ξ hξ η hη p hp q hq h3 h4).mpr h1) ((hle η hη ζ hζ q hq r hr h4 h5).mpr h2))
  · obtain ⟨ξ, hξ⟩ := hX.nonempty
    obtain ⟨q, hq, h⟩ := ht ξ (hX.subset ξ hξ)
    exact ⟨q, hq, ξ, hξ, h⟩
  · obtain ⟨η, hη, h2⟩ := hs q hq
    exact ⟨hq, η, hX.upward ξ hξ η hη
      ((hle ξ (hX.subset ξ hξ) η hη p hp q hq h1 h2).mpr h), h2⟩
  · obtain ⟨ζ, hζ, h3, h4⟩ := hX.directed ξ hξ η hη
    have h5 := hX.subset
    obtain ⟨r, hr, h6⟩ := ht ζ (h5 ζ hζ)
    exact ⟨r, ⟨hr, ζ, hζ, h6⟩, (hle ζ (h5 ζ hζ) ξ (h5 ξ hξ) r hr p hp h6 h1).mp h3,
      (hle ζ (h5 ζ hζ) η (h5 η hη) r hr q hq h6 h2).mp h4⟩
  · obtain ⟨ξ, hξ, q, hqD, hq, h⟩ := hX.meets_dense
      (Φ := fun ξ ↦ ∃ q ∈ D, q ∈ Q ∧ ZFSet.pair ξ q ∈ c) (by tvdef) fun ξ hξ ↦ by
        obtain ⟨p, hp, h1⟩ := ht ξ hξ
        obtain ⟨q, hqD, hq, h2⟩ := hd p hp
        obtain ⟨η, hη, h3⟩ := hs q hq
        exact ⟨η, hη, (hle η hη ξ hξ q hq p hp h3 h1).mpr h2, q, hqD, hq, h3⟩
    exact ⟨q, ⟨hq, ξ, hξ, h⟩, hqD⟩
  · obtain ⟨Y, hY, hT⟩ := hX.exists_table hC
    have hm {q i : ZFSet.{u}} : ZFSet.pair q i ∈ ZFSet.pairSep (fun q i ↦ ∃ ξ ∈ P,
        ZFSet.pair ξ q ∈ c ∧ ZFSet.pair ξ i ∈ Y) Q (aleph1In N) ↔ q ∈ Q ∧ i ∈ aleph1In N ∧ ∃ ξ ∈ P,
          ZFSet.pair ξ q ∈ c ∧ ZFSet.pair ξ i ∈ Y := pair_mem_pairSep
    refine ⟨_, pairSep_mem (P := fun q i ↦ ∃ ξ ∈ P, ZFSet.pair ξ q ∈ c ∧ ZFSet.pair ξ i ∈ Y)
      (by tvdef) hQ aleph1In_mem, fun p hp q hq i h1 h2 ↦ ?_, fun i hi ↦ (hT.mem_iff i hi).trans
        ⟨fun ⟨ξ, hξ, h⟩ ↦ ?_, fun ⟨q, ⟨hq, ξ, hξ, h1⟩, h2⟩ ↦ ?_⟩⟩
    · obtain ⟨-, hi, ξ, hξ, h3, h4⟩ := hm.mp h2
      obtain ⟨η, hη, h5⟩ := hs q hq
      exact hm.mpr ⟨hq, hi, η, hη, h5, hT.mono ξ hξ η hη i
        ((hle η hη ξ hξ q hq p hp h5 h3).mpr h1) h4⟩
    · obtain ⟨q, hq, h1⟩ := ht ξ (hX.subset ξ hξ)
      exact ⟨q, ⟨hq, ξ, hξ, h1⟩, hm.mpr ⟨hq, hi, ξ, hX.subset ξ hξ, h1, h⟩⟩
    · obtain ⟨-, -, η, hη, h3, h4⟩ := hm.mp h2
      have hξP := hX.subset ξ hξ
      exact ⟨ξ, hξ, hT.mono η hη ξ hξP i ((hle ξ hξP η hη q hq q hq h1 h3).mpr
        ((hle ξ hξP ξ hξP q hq q hq h1 h1).mp (hX.le_refl ξ hξP))) h4⟩

end IsGenExt

/-! ### Finite partial functions -/

/-- The two values `0` and `1`. -/
noncomputable def two : ZFSet.{u} := {∅, {∅}}

/-- The poset of finite partial functions from `ω₁` to `2`. -/
noncomputable def cohen (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ p → ZFSet.pair ξ {∅} ∉ p)
    (finSubsetsIn N (ZFSet.prod (aleph1In N) two))

/-- The order of the poset of finite partial functions. -/
noncomputable def cohenLe (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ q ⊆ p) (cohen N) (cohen N)

theorem zero_ne_one : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦ by
  have h1 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  rw [← h] at h1
  exact ZFSet.notMem_empty _ h1

theorem mem_two {i : ZFSet.{u}} : i ∈ two ↔ i = ∅ ∨ i = {∅} := ZFSet.mem_pair

theorem one_mem (N : Set ZFSet.{u}) [TransitiveModel N] : ({∅} : ZFSet.{u}) ∈ N :=
  singleton_mem (empty_mem N)

theorem two_mem (N : Set ZFSet.{u}) [TransitiveModel N] : two ∈ N :=
  insert_mem (empty_mem N) (singleton_mem (one_mem N))

theorem prod_two_mem : ZFSet.prod (aleph1In N) two ∈ N := prod_mem aleph1In_mem (two_mem N)

theorem cohen_mem : cohen N ∈ N := by
  have hO := aleph1In_mem (M := N)
  have h0 := empty_mem N
  have h1 := one_mem N
  exact sep_mem_of_definable (by tvdef) (finSubsetsIn_mem prod_two_mem)

theorem cohenLe_mem : cohenLe N ∈ N :=
  pairSep_mem (((PureDelta0.subset.{u} 1 0).toDefinable2 (M := N) [] (by simp)).of_iff
    fun _ _ ↦ Iff.rfl) cohen_mem cohen_mem

theorem pair_mem_cohenLe {p q : ZFSet.{u}} :
    ZFSet.pair p q ∈ cohenLe N ↔ p ∈ cohen N ∧ q ∈ cohen N ∧ q ⊆ p := pair_mem_pairSep

theorem mem_cohen {p : ZFSet.{u}} : p ∈ cohen N ↔ {z | z ∈ p}.Finite ∧
    p ⊆ ZFSet.prod (aleph1In N) two ∧ ∀ ξ, ZFSet.pair ξ ∅ ∈ p → ZFSet.pair ξ {∅} ∉ p := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨h1, h2⟩ ↦ ⟨finite_of_mem_finSubsetsIn prod_two_mem h1,
    subset_of_mem_finSubsetsIn prod_two_mem h1, fun ξ h ↦ h2 ξ ?_ h⟩, fun ⟨h1, h2, h3⟩ ↦
      ⟨mem_finSubsetsIn_of_finite prod_two_mem h1 h2, fun ξ _ ↦ h3 ξ⟩⟩
  exact (ZFSet.pair_mem_prod.mp (subset_of_mem_finSubsetsIn prod_two_mem h1 h)).1

/-- The finite partial functions can be listed in the type `ω₁`. -/
theorem exists_cohenList : ∃ c ∈ N, ZFSet.IsFunc (aleph1In N) (cohen N) c ∧
    (∀ p ∈ cohen N, ∃ ξ ∈ aleph1In N, ZFSet.pair ξ p ∈ c) ∧ ZFSet.pair ∅ ∅ ∈ c := by
  have hO := aleph1In_mem (M := N)
  have hOt := prod_two_mem (N := N)
  have hOti : HasInjectionIn N (ZFSet.prod (aleph1In N) two) (aleph1In N) := by
    refine hasInjectionIn_trans hOt (prod_mem hO hO) hO (hasInjectionIn_of_subset hOt fun z hz ↦ ?_)
      (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In omega_subset_aleph1In)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In ?_⟩
    rcases ZFSet.mem_pair.mp hb with rfl | rfl
    · exact ZFSet.omega_zero
    · exact (ZFSet.ext fun x ↦ by simp : insert ∅ ∅ = ({∅} : ZFSet.{u})) ▸
        ZFSet.omega_succ ZFSet.omega_zero
  have hcs : cohen N ⊆ finSubsetsIn N (ZFSet.prod (aleph1In N) two) := ZFSet.sep_subset
  have hci : HasInjectionIn N (cohen N) (aleph1In N) :=
    hasInjectionIn_trans cohen_mem (finSubsetsIn_mem hOt) hO
      (hasInjectionIn_of_subset cohen_mem hcs) (hasInjectionIn_finSubsetsIn hOt hO
        isCardinalIn_aleph1In omega_subset_aleph1In hOti)
  have h0 : ∅ ∈ cohen N := mem_cohen.mpr
    ⟨by simp, ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact exists_pointed_surjection hO cohen_mem (omega_subset_aleph1In ZFSet.omega_zero) h0
    (hasSurjectionIn_of_hasInjectionIn cohen_mem hO h0 hci)

/-- The ordinals at which the condition `p` is defined and `r` is not. -/
noncomputable def cohenSupp (N : Set ZFSet.{u}) [TransitiveModel N] (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p ξ ↦ ∃ i ∈ two, ZFSet.pair ξ i ∈ p ∧ ZFSet.pair ξ i ∉ r) (cohen N)
    (aleph1In N)

theorem mem_cohen_of_subset {p q : ZFSet.{u}} (hp : p ∈ cohen N) (h : q ⊆ p) : q ∈ cohen N := by
  obtain ⟨h1, h2, h3⟩ := mem_cohen.mp hp
  exact mem_cohen.mpr ⟨h1.subset fun _ hz ↦ h hz, fun _ hz ↦ h2 (h hz),
    fun ξ h4 h5 ↦ h3 ξ (h h4) (h h5)⟩

theorem mem_cone_cohen {p : ZFSet.{u}} (hr : r ∈ cohen N) :
    p ∈ cone (cohen N) (cohenLe N) r ↔ p ∈ cohen N ∧ r ⊆ p :=
  ZFSet.mem_sep.trans (and_congr_right fun hp ↦ pair_mem_cohenLe.trans (by simp [hp, hr]))

theorem mem_cohenSupp {p ξ : ZFSet.{u}} : ZFSet.pair p ξ ∈ cohenSupp N r ↔ p ∈ cohen N ∧
    ξ ∈ aleph1In N ∧ ∃ i ∈ two, ZFSet.pair ξ i ∈ p ∧ ZFSet.pair ξ i ∉ r :=
  pair_mem_pairSep

/-- Two conditions which agree on the ordinals where both are defined have a union. -/
theorem union_mem_cohen {p q : ZFSet.{u}} (hp : p ∈ cohen N) (hq : q ∈ cohen N)
    (h : ∀ ξ, ∀ i ∈ two, ∀ j ∈ two, ZFSet.pair ξ i ∈ p → ZFSet.pair ξ j ∈ q → i = j) :
    p ∪ q ∈ cohen N := by
  obtain ⟨h1, h2, h3⟩ := mem_cohen.mp hp
  obtain ⟨h4, h5, h6⟩ := mem_cohen.mp hq
  have h0 : (∅ : ZFSet.{u}) ∈ two := mem_two.mpr (.inl rfl)
  have h7 : ({∅} : ZFSet.{u}) ∈ two := mem_two.mpr (.inr rfl)
  refine mem_cohen.mpr ⟨(h1.union h4).subset fun _ hz ↦ ZFSet.mem_union.mp hz,
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h2 ·) (h5 ·), fun ξ h8 h9 ↦ ?_⟩
  rcases ZFSet.mem_union.mp h8 with h8 | h8 <;> rcases ZFSet.mem_union.mp h9 with h9 | h9
  · exact h3 ξ h8 h9
  · exact zero_ne_one (h ξ _ h0 _ h7 h8 h9)
  · exact zero_ne_one (h ξ _ h7 _ h0 h9 h8).symm
  · exact h6 ξ h8 h9

/-- Below a fixed condition the poset has finite supports. -/
theorem hasSupports_cohen (hr : r ∈ cohen N) :
    HasSupports N (cone (cohen N) (cohenLe N) r) (cohenLe N) (cohenSupp N r) := by
  have hrN := trans cohen_mem hr
  have hO := aleph1In_mem (M := N)
  have h2 := two_mem N
  refine ⟨pairSep_mem (by tvdef) cohen_mem hO, fun p hp ↦ ?_,
    fun p _ η h ↦ (mem_cohenSupp.mp h).2.1,
    fun p hp q hq hd ↦ ?_⟩
  · obtain ⟨hp, -⟩ := (mem_cone_cohen hr).mp hp
    refine (((mem_cohen.mp hp).1.preimage (f := fun ξ ↦ ZFSet.pair ξ ∅)
      fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1).union ((mem_cohen.mp hp).1.preimage
        (f := fun ξ ↦ ZFSet.pair ξ {∅}) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)).subset ?_
    intro ξ hξ
    obtain ⟨-, -, i, hi, h, -⟩ := mem_cohenSupp.mp hξ
    rcases mem_two.mp hi with rfl | rfl
    exacts [.inl h, .inr h]
  · obtain ⟨hp, hrp⟩ := (mem_cone_cohen hr).mp hp
    obtain ⟨hq, hrq⟩ := (mem_cone_cohen hr).mp hq
    have hu : p ∪ q ∈ cohen N := union_mem_cohen hp hq fun ξ i hi j hj h3 h4 ↦ by
      have hξ := (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h3)).1
      have huniq {p : ZFSet.{u}} (hp : p ∈ cohen N) (h3 : ZFSet.pair ξ i ∈ p)
          (h4 : ZFSet.pair ξ j ∈ p) : i = j := by
        have h := (mem_cohen.mp hp).2.2 ξ
        rcases mem_two.mp hi with rfl | rfl <;> rcases mem_two.mp hj with rfl | rfl
        exacts [rfl, (h h3 h4).elim, (h h4 h3).elim, rfl]
      by_cases h5 : ZFSet.pair ξ i ∈ r
      · exact huniq hq (hrq h5) h4
      by_cases h6 : ZFSet.pair ξ j ∈ r
      · exact huniq hp h3 (hrp h6)
      exact (hd ξ (mem_cohenSupp.mpr ⟨hp, hξ, i, hi, h3, h5⟩)
        (mem_cohenSupp.mpr ⟨hq, hξ, j, hj, h4, h6⟩)).elim
    refine ⟨p ∪ q, (mem_cone_cohen hr).mpr ⟨hu, fun z hz ↦ ZFSet.mem_union.mpr (.inl (hrp hz))⟩,
      pair_mem_cohenLe.mpr ⟨hu, hp, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
      pair_mem_cohenLe.mpr ⟨hu, hq, fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩, fun ξ h ↦ ?_⟩
    obtain ⟨-, h1, i, hi, h, h'⟩ := mem_cohenSupp.mp h
    exact (ZFSet.mem_union.mp h).imp (fun h ↦ mem_cohenSupp.mpr ⟨hp, h1, i, hi, h, h'⟩)
      fun h ↦ mem_cohenSupp.mpr ⟨hq, h1, i, hi, h, h'⟩

namespace IsGenExt

/-- If members of the filter have a property for stationarily many countable ordinals, then there
is one condition `r` in the filter such that stationarily often a condition with the property is
an extension of `r` by later values. -/
theorem exists_root (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 N' Φ)
    (hS : S ∈ N') (hSs : IsStationaryIn N' S) (h : ∀ γ ∈ S, ∃ p ∈ H, Φ p γ) :
    ∃ r ∈ H, IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ cone (cohen N) (cohenLe N) r, Φ p γ ∧
      ∀ η ∈ γ, ZFSet.pair p η ∉ cohenSupp N r) (aleph1In N)) := by
  obtain ⟨G, hG, hGm⟩ := hH
  have h0 := empty_mem N'
  have h1 := one_mem N'
  have hO := aleph1In_mem (M := N')
  have hFin := finSubsetsIn_mem hO
  have hS1 := hX.aleph1_eq
  have hsep {p γ i η : ZFSet.{u}} (hη : η ∈ γ) :
      ZFSet.pair η i ∈ p ↔ η ∈ ZFSet.sep (fun η ↦ ZFSet.pair η i ∈ p) γ := by
    rw [ZFSet.mem_sep, and_iff_right hη]
  have hfin {p γ i : ZFSet.{u}} (hp : p ∈ H) (hγ : γ ∈ aleph1In N') :
      ZFSet.sep (fun η ↦ ZFSet.pair η i ∈ p) γ ∈ finSubsetsIn N' (aleph1In N') :=
    mem_finSubsetsIn_of_finite hO (((mem_cohen.mp (hX.subset p hp)).1.preimage (f :=
      fun ξ ↦ ZFSet.pair ξ i)
      fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1).subset fun η hη ↦ (ZFSet.mem_sep.mp hη).2)
        fun η hη ↦ mem_aleph1_trans (ZFSet.mem_sep.mp hη).1 hγ
  let Ψ (K L γ : ZFSet.{u}) := ∃ p ∈ G, Φ p γ ∧ (∀ η ∈ γ, ZFSet.pair η ∅ ∈ p ↔ η ∈ K) ∧
    ∀ η ∈ γ, ZFSet.pair η {∅} ∈ p ↔ η ∈ L
  obtain ⟨K, hK, hsK⟩ := hSs.press_finite hS (R := fun K γ ↦
    ∃ L ∈ finSubsetsIn N' (aleph1In N'), L ⊆ γ ∧ Ψ K L γ) (by unfold Ψ; tvdef [hΦ])
    fun γ hγ ↦ by
      obtain ⟨p, hp, hpγ⟩ := h γ hγ
      have hγ1 := hSs.1 hγ
      exact ⟨_, hfin (i := ∅) hp hγ1, ZFSet.sep_subset, _, hfin (i := {∅}) hp hγ1,
        ZFSet.sep_subset, p, (hGm p).mpr hp, hpγ, fun η hη ↦ hsep hη, fun η hη ↦ hsep hη⟩
  have hKN := trans hFin hK
  obtain ⟨L, hL, hs⟩ := hsK.press_finite (R := fun L γ ↦ Ψ K L γ)
    (sep_mem_of_definable (by unfold Ψ; tvdef [hΦ]) hS) (by unfold Ψ; tvdef [hΦ])
    fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2
  obtain ⟨α, hα, hb⟩ := exists_aleph1In_above_finite ((finite_of_mem_finSubsetsIn hO hK).union
    (finite_of_mem_finSubsetsIn hO hL)) fun x hx ↦
    hx.elim (subset_of_mem_finSubsetsIn hO hK ·) (subset_of_mem_finSubsetsIn hO hL ·)
  have hs := hs.above hα
  obtain ⟨γ₀, hγ₀, -⟩ := hs.2 _ (isClubIn_above hα).1 (isClubIn_above hα).2
  obtain ⟨hγ₀, hα₀⟩ := ZFSet.mem_sep.mp hγ₀
  have hγ₁ := hs.1 (ZFSet.mem_sep.mpr ⟨hγ₀, hα₀⟩)
  obtain ⟨-, p₀, hp₀, -, h2, h3⟩ := ZFSet.mem_sep.mp hγ₀
  have hp₀ := (hGm p₀).mp hp₀
  have hp₀P := hX.subset p₀ hp₀
  let r := ZFSet.sep (fun z ↦ (∃ η ∈ K, z = ZFSet.pair η ∅) ∨ ∃ η ∈ L, z = ZFSet.pair η {∅}) p₀
  have hrp : r ⊆ p₀ := ZFSet.sep_subset
  have hrP := mem_cohen_of_subset hp₀P hrp
  have hrm {η i : ZFSet.{u}} : ZFSet.pair η i ∈ r ↔ (η ∈ K ∧ i = ∅) ∨ (η ∈ L ∧ i = {∅}) := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ ↦ ?_, fun h ↦ ?_⟩
    · rcases h with ⟨ξ, hξ, h⟩ | ⟨ξ, hξ, h⟩ <;> obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exacts [.inl ⟨hξ, rfl⟩, .inr ⟨hξ, rfl⟩]
    · rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩
      · exact ⟨(h2 η (mem_aleph1In_trans hγ₁ (hb η (.inl h)) hα₀)).mpr h, .inl ⟨η, h, rfl⟩⟩
      · exact ⟨(h3 η (mem_aleph1In_trans hγ₁ (hb η (.inr h)) hα₀)).mpr h, .inr ⟨η, h, rfl⟩⟩
  refine ⟨r, hX.upward p₀ hp₀ r hrP (pair_mem_cohenLe.mpr ⟨hp₀P, hrP, hrp⟩),
    isStationaryIn_down hX.subset_model hX.aleph1_eq hs (fun γ hγ ↦ ?_) ZFSet.sep_subset⟩
  have hγ1 := hs.1 hγ
  obtain ⟨hγ, hαγ⟩ := ZFSet.mem_sep.mp hγ
  obtain ⟨-, p, hp, hpγ, h4, h5⟩ := ZFSet.mem_sep.mp hγ
  have hpP := hX.subset p ((hGm p).mp hp)
  refine ZFSet.mem_sep.mpr ⟨hS1 ▸ hγ1, p, (mem_cone_cohen hrP).mpr ⟨hpP, fun z hz ↦ ?_⟩, hpγ,
    fun η hη hs ↦ ?_⟩
  · obtain ⟨η, -, i, -, rfl⟩ := ZFSet.mem_prod.mp ((mem_cohen.mp hrP).2.1 hz)
    rcases hrm.mp hz with ⟨h, rfl⟩ | ⟨h, rfl⟩
    · exact (h4 η (mem_aleph1In_trans hγ1 (hb η (.inl h)) hαγ)).mpr h
    · exact (h5 η (mem_aleph1In_trans hγ1 (hb η (.inr h)) hαγ)).mpr h
  · obtain ⟨-, -, i, hi, h6, h7⟩ := mem_cohenSupp.mp hs
    rcases mem_two.mp hi with rfl | rfl
    · exact h7 (hrm.mpr (.inl ⟨(h4 η hη).mp h6, rfl⟩))
    · exact h7 (hrm.mpr (.inr ⟨(h5 η hη).mp h6, rfl⟩))

/-- Adding Cohen reals keeps the covering property. -/
theorem cohen_stationaryCoveringIn (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hh : h ∈ N) (hc : StationaryCoveringIn N e h) : StationaryCoveringIn N' e h := by
  intro S hS hSs
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hS
  have hYN := hX.subset_model hY
  have h1 := hX.aleph1_eq
  obtain ⟨r, hr, hs⟩ := hX.exists_root hH (Φ := fun p γ ↦ ZFSet.pair p γ ∈ Y) (by tvdef) hS hSs
    fun γ hγ ↦ (hT.mem_iff γ (h1 ▸ hSs.1 hγ)).mp hγ
  have hrP := hX.subset r hr
  have hXr := hX.below hr
  obtain ⟨F, hF, hw⟩ := hXr.exists_works_of_supports (hasSupports_cohen hrP) hc hi he hh hY
    (hX.isTable_below hr hT) hs
  exact ⟨F, h1.symm ▸ fin_up hX.subset_model aleph1In_mem hF, (works_iff (h1.symm ▸ hi)).mp hw⟩

end IsGenExt

end TopologyByExample.IndependentSplitting
