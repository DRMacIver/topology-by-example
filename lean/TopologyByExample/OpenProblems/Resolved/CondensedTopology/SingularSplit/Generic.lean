/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Factor
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Order.Filter.Finite

/-!
# A generic list for compact promises

The list of opens in the extension splits every old injective converging
sequence not eventually contained in a promise. Different labels can
therefore take care of different old sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor

open Forcing Forcing.TransitiveModel Forcing.OpenSplit Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X a E i x m f : ZFSet.{u}}
  {G : Set ZFSet.{u}} {hX : X ∈ V}

/-- Properties of the compact promises for the density argument. -/
structure Promises (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  /-- Starting with no exclusions is allowed. -/
  empty : ∅ ∈ X
  /-- Any old point can be excluded. -/
  single : ∀ x ∈ cantorRealsIn V, {x} ∈ X
  /-- Finitely many promises can be merged. -/
  union : ∀ K ∈ X, ∀ L ∈ X, K ∪ L ∈ X
  /-- Outside a promise one can include a whole basic cylinder. -/
  closed : ∀ K ∈ X, ∀ x ∈ cantorRealsIn V, x ∉ K →
    ∃ s ∈ rndBinSeqs, s ⊆ x ∧ ∀ y ∈ K, ¬ s ⊆ y

/-- The requirement on an old sequence for this particular factor. -/
def Escapes (X f : ZFSet.{u}) : Prop :=
  ∀ K ∈ X, ∃ᶠ n : ℕ in atTop, apply f (zfNat n) ∉ K

private theorem union_finite (h : Promises V X) {S : Set ZFSet.{u}}
    (hs : S.Finite) (hsX : ∀ K ∈ S, K ∈ X) :
    ∃ L ∈ X, ∀ K ∈ S, K ⊆ L := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, h.empty, by simp⟩
  | @insert K S _ _ ih =>
    have hk := hsX K (Set.mem_insert _ _)
    obtain ⟨L, hl, hsub⟩ := ih (fun F hf ↦ hsX F (Set.mem_insert_of_mem _ hf))
    refine ⟨K ∪ L, h.union K hk L hl, ?_⟩
    rintro F (rfl | hf) y hy
    · exact ZFSet.mem_union.2 (Or.inl hy)
    exact ZFSet.mem_union.2 (Or.inr (hsub F hf hy))

private theorem bound (hX : X ∈ V) (h : Promises V X) (hE : E ∈ sepB V X) (i : ZFSet.{u}) :
    ∃ K ∈ X, ∀ y, Keeps X E i y → y ∈ K := by
  have hw := prod_mem (M := V) omega_mem hX
  have hs : Set.Finite {K | ZFSet.pair i K ∈ E} :=
    finite_section (finite_of_mem_finSubsetsIn hw hE)
  obtain ⟨K, hk, hsub⟩ := union_finite h hs fun _ hf ↦
    (ZFSet.pair_mem_prod.1 (subset_of_mem_finSubsetsIn hw hE hf)).2
  refine ⟨K, hk, ?_⟩
  rintro y ⟨F, _, hf, hy⟩
  exact hsub F hf hy

private theorem extend_keep (hX : X ∈ V) (h : Promises V X)
    (hp : ZFSet.pair a E ∈ conditions V X) (hi : i ∈ ZFSet.omega)
    (hx : x ∈ cantorRealsIn V) (hn : ¬ Covered a i x) :
    ∃ D, (poset hX).Le (ZFSet.pair a D) (ZFSet.pair a E) ∧ Keeps X D i x := by
  obtain ⟨ha, hE, hv⟩ := mem_conditions.1 hp
  let D := insert (ZFSet.pair i {x}) E
  have hd := insert_mem_finSubsetsIn (prod_mem omega_mem hX)
    (ZFSet.pair_mem_prod.2 ⟨hi, h.single _ hx⟩) hE
  have hq : ZFSet.pair a D ∈ conditions V X := by
    refine mem_conditions.2 ⟨ha, hd, ?_⟩
    rintro j hj y hy ⟨K, hk, hK, hyK⟩
    rcases ZFSet.mem_insert_iff.1 hK with he | he
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      exact (ZFSet.mem_singleton.1 hyK).symm ▸ hn
    exact hv _ hj _ hy ⟨K, hk, he, hyK⟩
  exact ⟨D, le_of_subset hq hp (fun _ hz ↦ hz) (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz),
    _, h.single x hx, ZFSet.mem_insert _ _, ZFSet.mem_singleton.2 rfl⟩

private theorem start (h : Promises V X) (hG : IsGeneric (poset hX) G)
    (hx : x ∈ cantorRealsIn V) :
    ∃ i ∈ ZFSet.omega, ∃ a E, ZFSet.pair a E ∈ G ∧ Keeps X E i x := by
  have hA : sepA V ∈ V := sepA_mem
  have hB := sepB_mem hX
  have hω : ZFSet.omega ∈ V := omega_mem
  have hxV := trans cantorRealsIn_mem hx
  let Q (p : ZFSet.{u}) := ∃ a ∈ sepA V, ∃ E ∈ sepB V X,
    p = ZFSet.pair a E ∧ ∃ i ∈ ZFSet.omega, Keeps X E i x
  have hd : Definable1 V Q := by unfold Q; zfdef [def_keeps hX]
  obtain ⟨_, hpG, ⟨a, _, E, _, rfl, i, hi, he⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd (by
      intro p hp _
      obtain ⟨a, ha, E, _, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
      have hf := finite_of_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem) ha
      have hmiss : ∃ n : ℕ, ¬ Covered a (zfNat n) x := by
        by_contra! hall
        choose s _ hs _ using hall
        have hinj : Function.Injective (fun n ↦ ZFSet.pair (zfNat n) (s n)) :=
          fun _ _ he ↦ zfNat_injective (ZFSet.pair_inj.1 he).1
        exact (Set.infinite_range_of_injective hinj) (hf.subset (by
          rintro _ ⟨n, rfl⟩
          exact hs n))
      obtain ⟨n, hn⟩ := hmiss
      obtain ⟨D, hle, he⟩ := extend_keep hX h hp (zfNat_mem_omega n) hx hn
      exact ⟨_, hle.mem_left, hle, a, ha, D, (mem_conditions.1 hle.mem_left).2.1,
        rfl, _, zfNat_mem_omega n, he⟩)
  exact ⟨i, hi, a, E, hpG, he⟩

private theorem hit (h : Promises V X) (hG : IsGeneric (poset hX) G)
    (hi : i ∈ ZFSet.omega) (hf : f ∈ V) (hfi : ZFSet.IsFunc ZFSet.omega (cantorRealsIn V) f)
    (he : Escapes X f) (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ a E, ZFSet.pair a E ∈ G ∧ Covered a i (apply f n) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB := sepB_mem hX
  have hω : ZFSet.omega ∈ V := omega_mem
  have hS : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hiV := trans hω hi
  have hmV := trans hω hm
  let Q (p : ZFSet.{u}) := ∃ a ∈ sepA V, ∃ E ∈ sepB V X, p = ZFSet.pair a E ∧
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ Covered a i (apply f n)
  have hd : Definable1 V Q := by unfold Q Covered; zfdef
  obtain ⟨_, hpG, ⟨a, _, E, _, rfl, n, hn, hm', he⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd (by
      intro p hp _
      obtain ⟨a, ha, E, hE, rfl, hv⟩ := ZFSet.mem_pairSep.1 hp
      obtain ⟨K, hk, hsub⟩ := bound hX h hE i
      obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
      obtain ⟨n, hn, hgood⟩ := frequently_atTop.1 (he K hk) (k + 1)
      obtain ⟨s, hs, hsx, hsK⟩ := h.closed K hk _
        (apply_mem_codomain hfi (zfNat_mem_omega n)) hgood
      let b := insert (ZFSet.pair i s) a
      have hb := insert_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
        (ZFSet.pair_mem_prod.2 ⟨hi, hs⟩) ha
      have hq : ZFSet.pair b E ∈ conditions V X := by
        refine mem_conditions.2 ⟨hb, hE, ?_⟩
        rintro j hj y hy hkeep ⟨t, ht, hbt, hty⟩
        rcases ZFSet.mem_insert_iff.1 hbt with he' | he'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he'
          exact hsK _ (hsub y hkeep) hty
        exact hv j hj y hy hkeep ⟨t, ht, he', hty⟩
      exact ⟨_, hq, le_of_subset hq hp (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz) (fun _ hz ↦ hz),
        b, hb, E, hE, rfl, _, zfNat_mem_omega n, zfNat_mem_iff.2 hn, s, hs,
        ZFSet.mem_insert _ _, hsx⟩)
  exact ⟨n, hn, hm', a, E, hpG, he⟩

private theorem miss (h : Promises V X) (hG : IsGeneric (poset hX) G)
    (hi : i ∈ ZFSet.omega) (hf : f ∈ V) (hfi : ZFSet.IsFunc ZFSet.omega (cantorRealsIn V) f)
    (hp : ZFSet.pair a E ∈ G) (hx : x ∈ cantorRealsIn V) (hk : Keeps X E i x)
    (hc : Converges f x) (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ b D, ZFSet.pair b D ∈ G → ¬ Covered b i (apply f n) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB := sepB_mem hX
  have hω : ZFSet.omega ∈ V := omega_mem
  have hiV := trans hω hi
  have hmV := trans hω hm
  let Q (p : ZFSet.{u}) := ∃ b ∈ sepA V, ∃ D ∈ sepB V X, p = ZFSet.pair b D ∧
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ Keeps X D i (apply f n)
  have hd : Definable1 V Q := by unfold Q Keeps; zfdef
  obtain ⟨_, hqG, ⟨b, _, D, _, rfl, n, hn, hm', he⟩, _⟩ :=
    hG.meets_definable_denseBelow hp hd (by
      intro p hp' hle
      obtain ⟨b, hb, D, _, rfl, hv⟩ := ZFSet.mem_pairSep.1 hp'
      have hxD := (le_iff.1 hle).2.2.2 i hi x hx hk
      have hs : Set.Finite {s | ZFSet.pair i s ∈ b} :=
        finite_section (finite_of_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem) hb)
      have hev : ∀ᶠ n : ℕ in atTop, ∀ s, ZFSet.pair i s ∈ b → ¬ s ⊆ apply f (zfNat n) := by
        refine (eventually_all_finite hs).2 fun s hsb ↦ ?_
        have hsr := (ZFSet.pair_mem_prod.1
          (subset_of_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem) hb hsb)).2
        exact hc s hsr (fun hsx ↦ hv i hi x hx hxD ⟨s, hsr, hsb, hsx⟩)
      obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
      obtain ⟨n, hn, hgood⟩ := ((eventually_gt_atTop k).and hev).exists
      obtain ⟨F, hF, hkeep⟩ := extend_keep hX h hp' hi
        (apply_mem_codomain hfi (zfNat_mem_omega n))
        (by rintro ⟨s, _, hs, hsf⟩; exact hgood s hs hsf)
      exact ⟨_, hF.mem_left, hF, b, hb, F, (mem_conditions.1 hF.mem_left).2.1,
        rfl, _, zfNat_mem_omega n, zfNat_mem_iff.2 hn, hkeep⟩)
  refine ⟨n, hn, hm', fun c F hr ↦ ?_⟩
  rintro ⟨s, hs, his, hsf⟩
  obtain ⟨p, hpG, hpb, hpc⟩ := hG.directed hqG hr
  obtain ⟨d, _, H, _, rfl, hv⟩ := ZFSet.mem_pairSep.1 (hG.subset hpG)
  have hfn := apply_mem_codomain hfi hn
  exact hv i hi _ hfn ((le_iff.1 hpb).2.2.2 i hi _ hfn he)
    ⟨s, hs, (le_iff.1 hpc).2.2.1 his, hsf⟩

/-- The coded list of opens obtained as the union of the generic inclusions. -/
def openList (hX : X ∈ V) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ sepA V, ∃ E ∈ sepB V X,
    ZFSet.pair a E ∈ genericSet (poset hX) G ∧ z ∈ a) (ZFSet.prod ZFSet.omega rndBinSeqs)

theorem openList_mem (hG : IsGeneric (poset hX) G) :
    openList hX G ∈ genericExtension V (poset hX).P G := by
  let W := genericExtension V (poset hX).P G
  let : TransitiveModel W := transitiveModel_genericExtension hG
  have hV : V ⊆ W := subset_genericExtension _ hG.one_mem
  have hA : sepA V ∈ W := hV sepA_mem
  have hB := hV (sepB_mem hX)
  have hH : genericSet (poset hX) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  unfold openList
  exact sep_mem_of_definable (by zfdef) (prod_mem omega_mem rndBinSeqs_mem)

/-- The generic list splits an old converging sequence whenever no promise
contains a tail of that sequence. -/
theorem split (h : Promises V X) (hG : IsGeneric (poset hX) G)
    (hf : f ∈ V) (hfi : ZFSet.IsFunc ZFSet.omega (cantorRealsIn V) f)
    (hx : x ∈ cantorRealsIn V) (hc : Converges f x) (he : Escapes X f) :
    OpenSplits (openList hX G) f := by
  obtain ⟨i, hi, a, E, hp, hk⟩ := start h hG hx
  refine ⟨i, hi, fun m hm ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨n, hn, hmn, b, D, hb, s, hs, hbs, hsf⟩ := hit h hG hi hf hfi he hm
    obtain ⟨hb', hD, _⟩ := mem_conditions.1 (hG.subset hb)
    exact ⟨n, hn, hmn, s, hs, ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2 ⟨hi, hs⟩,
      b, hb', D, hD, (mem_genericSet hG.subset).2 hb, hbs⟩, hsf⟩
  obtain ⟨n, hn, hmn, hmiss⟩ := miss h hG hi hf hfi hp hx hk hc hm
  refine ⟨n, hn, hmn, ?_⟩
  rintro ⟨s, hs, hbs, hsf⟩
  obtain ⟨_, b, _, D, _, hb, hbs'⟩ := ZFSet.mem_sep.1 hbs
  exact hmiss b D ((mem_genericSet hG.subset).1 hb) ⟨s, hs, hbs', hsf⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor
