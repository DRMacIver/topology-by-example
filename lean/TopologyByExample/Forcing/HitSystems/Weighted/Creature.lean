/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Assign
public import TopologyByExample.Forcing.HitSystems.Weighted.Table
public import TopologyByExample.Forcing.HitSystems.Creature
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Measured creature forcing preserves weighted hits

For each compact test, a fusion step reads masses missing it at every node of a finite
level. Average the masses backwards. The resulting family of averages is unbounded, and
each heavy finite set for an average admits a thinning that puts the set into the projected
table at every surviving node of the level. Apply the usual fusion for finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

open ProperIteration SubOstaszewski SubOstaszewski.Weighted MeasuredQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y Z E p a : ZFSet.{u}} {n l : ℕ}

/-- Each node of one level puts the same set into the projected table. -/
private def PutsSet (B q H : ZFSet.{u}) : Prop :=
  ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ q, dom v = L → ZFSet.pair (subtreeAt q v) H ∈ B

private theorem definable_putsSet (hE : E ∈ V) : Definable2 V (PutsSet E) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  unfold PutsSet
  zfdef
  exact .subtreeAt (.var _) (.var _)

/-- At the beginning of a prescribed step, all sufficiently late points can be hit. -/
private theorem IsCond.exists_at_level (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (hth : D.sys.Thins) (hZ : Z ∈ V)
    (hf : IsWeightedIn V Z) (k : ℕ)
    (hE : SubOstaszewski.IsFamily (D.poset hMV hT hY) (masses V) E)
    (hl : ∀ r ∈ D.conds V T Y, WLateFam Z (D.poset hMV hT hY) E r)
    (haV : a ∈ V) (hl1 : 1 ≤ l)
    (hd : ∀ 𝒟, D.OpenDense V T Y 𝒟 → ∃ q ∈ V, D.Step T Y p a (n + 1) l q ∧
      ∃ L ≥ l, ∀ v ∈ q, lh v = L → subtreeAt q v ∈ 𝒟) :
    ∃ β ∈ aleph1In V, ∀ x ∈ aleph1In V, β ∈ x → ∀ m ∈ ZFSet.omega.{u},
      ∃ q ∈ D.conds V T Y, D.StepOn V T Y p a (zfNat n) (zfNat l) q ∧
        PutsNear Z (finSets V) (heavyTable (D.poset hMV hT hY) E k) q x m := by
  have hCV := D.conds_mem hMV hT hY
  have hEV := hE.mem
  have hM := masses_mem (V := V)
  have hF := finSets_mem (N := V)
  have hsh := definable_miss_support hZ
  let B := heavyTable (D.poset hMV hT hY) E k
  have hB : B ∈ V := (heavyTable_isFamily hE k).mem
  have hc := definable_putsSet hB
  have hh := definable_heavy (V := V) (precision D l k)
  have hst : Definable1 V fun q ↦ D.StepOn V T Y p a (zfNat n) (zfNat l) q :=
    ((((definable_stepOn (D := D) hMV hT hY).spec hpV).spec haV).spec (zfNat_mem n)).spec
      (zfNat_mem l)
  let A := ZFSet.sep (fun G ↦ ∀ H ∈ finSets V, Heavy (precision D l k) G H →
    ∃ q ∈ D.conds V T Y, D.StepOn V T Y p a (zfNat n) (zfNat l) q ∧ PutsSet B q H) (masses V)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef [hh, hst, hc]) hM
  obtain ⟨β, hβ, hb⟩ := hf (precision D l k) A hA ZFSet.sep_subset fun c hc ↦ by
    have hcV := trans codes_mem hc
    let 𝒟 := ZFSet.sep (fun r ↦ ∃ F ∈ masses V, Miss V Z c (support F) ∧ ZFSet.pair r F ∈ E)
      (D.conds V T Y)
    have h𝒟 : D.OpenDense V T Y 𝒟 := by
      refine ⟨sep_mem_of_definable (by zfdef [hsh]) hCV,
        fun q hq ↦ ((mem_conds_of_valid hMV hv).mp (ZFSet.mem_sep.mp hq).1).2,
        fun q hq r hr hrc hrq ↦ ?_, fun r hr hrc ↦ ?_⟩
      · obtain ⟨hqC, F, hF, hFt, hqF⟩ := ZFSet.mem_sep.mp hq
        have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩
        exact ZFSet.mem_sep.mpr ⟨hrC, F, hF, hFt,
          hE.down hqF ((poset_le hMV hT hY).mpr ⟨hrC, hqC, hrq⟩)⟩
      · have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩
        obtain ⟨s, hsC, hsr, h'⟩ := hl r hrC r hrC (.refl hrC) c hc
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsC, h'⟩, ((poset_le hMV hT hY).mp hsr).2.2⟩
    obtain ⟨q, hqV, hq, L, hlL, hL⟩ := hd 𝒟 h𝒟
    have hL' (v) (hv' : v ∈ q) (hvL : lh v = L) := (ZFSet.mem_sep.mp (hL v hv' hvL)).2
    choose! F hFA hFt hFE using hL'
    obtain ⟨G, hG, hGs, hGm⟩ := exists_pruned_hits hq hqV hth hl1 hlL (F := F)
      (fun v hv' hvL ↦ ⟨hFA v hv' hvL, hFt v hv' hvL⟩) k
    refine ⟨G, ZFSet.mem_sep.mpr ⟨hG, fun H hH hGH ↦ ?_⟩, hGs⟩
    obtain ⟨r, hrV, hr, hrq, hpr⟩ := hGm H hGH
    refine ⟨r, (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr.cond⟩,
      (stepOn_iff hv hMV hp.tree).mpr ⟨hrV, hr⟩, _, zfNat_mem_omega L, fun v hv' hvL ↦ ?_⟩
    replace hvL : lh v = L := zfNat_injective ((dom_eq (hr.cond.tree.seq hv')).symm.trans hvL)
    have hsC := (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hrV (trans hrV hv'),
      hr.cond.isCond_cone hv'⟩
    refine mem_heavyTable.mpr ⟨hsC, hH, F v, hFA v (hrq hv') hvL, ?_, hpr v hv' hvL⟩
    refine hE.down (hFE v (hrq hv') hvL) ((poset_le hMV hT hY).mpr
      ⟨hsC, (ZFSet.pair_mem_prod.mp (hE.sub (hFE v (hrq hv') hvL))).1, fun y hy ↦ ?_⟩)
    obtain ⟨hy, hyv⟩ := mem_subtreeAt.mp hy
    exact mem_subtreeAt.mpr ⟨hrq hy, hyv⟩
  refine ⟨β, hβ, fun x hx hβx m hm ↦ ?_⟩
  obtain ⟨G, hG, H, hH, hGH, hnear⟩ := hb x hx hβx m hm
  obtain ⟨q, hq, hst, L, hL, hput⟩ := (ZFSet.mem_sep.mp hG).2 H hH hGH
  exact ⟨q, hq, hst, L, hL, fun v hv hvL ↦ ⟨H, hH, hnear, hput v hv hvL⟩⟩

/-- Bound the points to be omitted over all choices of the first level. -/
private theorem IsCond.exists_weighted_level (hp : D.IsCond T Y p) (hv : D.Valid V)
    (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (hth : D.sys.Thins)
    (hZ : Z ∈ V) (hf : IsWeightedIn V Z) (k : ℕ)
    (hE : SubOstaszewski.IsFamily (D.poset hMV hT hY) (masses V) E)
    (hl : ∀ r ∈ D.conds V T Y, WLateFam Z (D.poset hMV hT hY) E r)
    (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite) (n : ℕ) :
    ∃ γ ∈ aleph1In V, LevelHits D V T Y Z (finSets V)
      (heavyTable (D.poset hMV hT hY) E k) γ p a (zfNat n) := by
  obtain ⟨l₀, hd⟩ := hp.exists_step_decide hv hMV hT hY hpV haV ha haf (n + 1)
  let B := heavyTable (D.poset hMV hT hY) E k
  have hB : B ∈ V := (heavyTable_isFamily hE k).mem
  have hst : Definable2 V fun l q ↦ D.StepOn V T Y p a (zfNat n) l q :=
    (((definable_stepOn (D := D) hMV hT hY).spec hpV).spec haV).spec (zfNat_mem n)
  have hpu := definable_puts hZ (finSets_mem (N := V)) hB
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hC := D.conds_mem hMV hT hY
  have hbase : zfNat.{u} (max l₀ 1) ∈ V := zfNat_mem _
  let R (l β : ZFSet.{u}) := zfNat (max l₀ 1) ⊆ l → ∀ x ∈ aleph1In V, β ∈ x →
    ∀ m ∈ ZFSet.omega.{u}, ∃ q ∈ D.conds V T Y,
      D.StepOn V T Y p a (zfNat n) l q ∧ PutsNear Z (finSets V) B q x m
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hw isCountableIn_omega (R := R)
      (by unfold R; zfdef [hst, hpu]) fun l hlw ↦ by
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlw
    by_cases hll : max l₀ 1 ≤ l
    · obtain ⟨β, hβ, h⟩ := hp.exists_at_level hv hMV hT hY hpV hth hZ hf k hE hl haV
        (le_trans (le_max_right _ _) hll) (hd l (le_trans (le_max_left _ _) hll))
      exact ⟨β, hβ, fun _ ↦ h⟩
    · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun hs ↦
        (hll (zfNat_subset_iff.mp hs)).elim⟩
  refine ⟨γ, hγ, _, zfNat_mem_omega (max l₀ 1), fun l hlw hbl x hx hγx m hm ↦ ?_⟩
  obtain ⟨β, hβ, h⟩ := hb l hlw
  exact h hbl x hx ((isOrdinal_aleph1In.mem hx).isTransitive.mem_trans hβ hγx) m hm

/-- Measured creature forcing with thinable label sets preserves weighted hits. -/
theorem poset_isWeightedIn (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) (ht : D.sys.Thins) (hZ : Z ∈ N.carrier)
    (hs : IsDenseSystemIn N.carrier Z) (hf : IsWeightedIn N.carrier Z)
    {H : Set ZFSet.{u}} (hH : IsGeneric (D.poset hMN hT hY) H) :
    IsWeightedIn (N.extend _ hH).carrier Z := by
  refine isWeightedIn_extend_of_late hH (proper_preserves_aleph1 N _ (poset_isProper hMN hT hY) hH)
    hZ fun k E hE hl p hp ↦ ?_
  by_cases hv : D.Valid N.carrier
  · obtain ⟨q, hqp, β, hβ, hq⟩ := exists_settled_of_levels hv hMN hT hY hZ hs finSets_mem
      (fun _ h ↦ h) (heavyTable_isFamily hE k) hp fun _ hrV hr _ haV ha haf j ↦
        hr.exists_weighted_level hv hMN hT hY hrV ht hZ hf k hE hl haV ha haf j
    exact ⟨q, hqp, β, hβ, wSettledFam_of_heavyTable hq⟩
  have hu {q : ZFSet.{u}} (hq : q ∈ D.conds N.carrier T Y) : q = p :=
    (eq_full_of_not_valid hMN hv hq).trans (eq_full_of_not_valid hMN hv hp).symm
  let A := ZFSet.sep (fun F ↦ ZFSet.pair p F ∈ E) (masses N.carrier)
  have hpV := trans (D.conds_mem hMN hT hY) hp
  have hEV := hE.mem
  have hA : A ∈ N.carrier := sep_mem_of_definable (by zfdef) masses_mem
  obtain ⟨β, hβ, hb⟩ := hf k A hA ZFSet.sep_subset fun c hc ↦ by
    obtain ⟨s, hsC, -, F, hF, hFt, h⟩ := hl p hp p hp (.refl hp) c hc
    exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, hu hsC ▸ h⟩, hFt⟩
  refine ⟨p, .refl hp, β, hβ, fun x hx hβx n hn r hr hrp ↦ ?_⟩
  obtain ⟨F, hF, hFx⟩ := hb x hx hβx n hn
  obtain ⟨hF, h⟩ := ZFSet.mem_sep.mp hF
  exact ⟨r, hr, .refl hr, F, hF, hFx, hE.down h hrp⟩

end TopologyByExample.Forcing.CreatureQSet.Params
