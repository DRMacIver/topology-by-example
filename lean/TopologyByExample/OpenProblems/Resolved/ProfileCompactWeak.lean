/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import all TopologyByExample.OpenProblems.Resolved.ProfileTrimCs
import all TopologyByExample.OpenProblems.Resolved.ProfileFanK
import TopologyByExample.OpenProblems.Resolved.ProfileWeakFamilies
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Compact-finite weak bases from point-discrete cs* networks

Use sequences that are eventually in every assigned weak neighborhood
of their limit. These suffice to test openness by countability of each
local weak base. In a point-discrete layer trim at points of infinite
incidence, retaining members that meet every assigned weak neighborhood
away from the point. The resulting compact-finite layers still capture
the sequences being tested.

Finite unions now supply weak neighborhoods. To restrict the unions,
exclude all witnesses meeting infinitely many members of a given
layer by a single closed set of representatives missing the base point.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactWeak

open SpmAndArxivSurveys FanK
open TrimCs (finite_intersections heavy finite_heavy)

variable {X : Type} [TopologicalSpace X] {B : X → Set (Set X)} {P : Set (Set X)}

private def fits (B : X → Set (Set X)) (x : X) (s : ℕ → X) : Prop :=
  ∀ U ∈ B x, ∀ᶠ n in atTop, s n ∈ U

private theorem tendsto_of_fits (hb : IsWeakBase B) {x : X} {s : ℕ → X}
    (hs : fits B x s) : Tendsto s atTop (𝓝 x) := by
  refine tendsto_nhds.mpr ?_
  intro U hu hx
  obtain ⟨V, hv, hsub⟩ := (hb.2 U).mp hu x hx
  exact (hs V hv).mono fun _ hm ↦ hsub hm

private theorem tests (hb : IsWeakBase B) (hc : ∀ x, (B x).Countable) (x : X) :
    ∃ D : ℕ → Set X, (∀ n, D n ∈ B x) ∧
      ∀ s : ℕ → X, (∀ n, s n ∈ D n) → fits B x s := by
  let b : FilterBasis X := ⟨B x, (hb.1 x).1, fun hA hC ↦ (hb.1 x).2.2 _ hA _ hC⟩
  have : b.filter.IsCountablyGenerated :=
    (show b.filter.HasCountableBasis (· ∈ B x) id from ⟨b.hasBasis, hc x⟩).isCountablyGenerated
  obtain ⟨s, hs⟩ := b.filter.exists_antitone_basis
  choose D hd hD using fun n ↦ b.mem_filter_iff.mp (hs.mem n)
  refine ⟨D, hd, ?_⟩
  intro u hu U hU
  obtain ⟨k, hk⟩ := hs.mem_iff.mp (b.mem_filter_iff.mpr ⟨U, hU, Subset.rfl⟩)
  filter_upwards [eventually_ge_atTop k] with n hn
  exact hk (hs.antitone hn (hD n (hu n)))

private theorem open_of_catches (hb : IsWeakBase B) (hc : ∀ x, (B x).Countable)
    (U : Set X) (h : ∀ x ∈ U, Catches (fits B) x U) : IsOpen U := by
  apply (hb.2 U).mpr
  intro x hx
  obtain ⟨D, hd, hD⟩ := tests hb hc x
  by_contra hn
  choose s hs he using fun n ↦ not_subset.mp (fun ht ↦ hn ⟨_, hd n, ht⟩)
  obtain ⟨n, hn⟩ := (h x hx s (hD s hs)).exists
  exact he n hn

private def active (B : X → Set (Set X)) (x : X) (A : Set X) : Prop :=
  ∀ U ∈ B x, ∃ y ∈ U, y ∈ A ∧ y ≠ x

private theorem active_finite [T1Space X] (hb : IsWeakBase B)
    (hc : ∀ x, (B x).Countable) (hp : IsPointDiscreteFamily P) (x : X) :
    {A ∈ P | active B x A}.Finite := by
  let S := {A ∈ P | active B x A}
  by_contra h
  let a := Set.Infinite.natEmbedding S h
  obtain ⟨D, hd, hD⟩ := tests hb hc x
  choose s hs ha hn using fun n ↦ (a n).property.2 (D n) (hd n)
  have ht := tendsto_of_fits hb (hD s hs)
  obtain ⟨F, E, hf, he, hh⟩ := finite_intersections hp ht.isCompact_insert_range
  have hi : Injective (fun n ↦ (a n).val) := Subtype.val_injective.comp a.injective
  have hav := (hf.preimage hi.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hav
  have hev := ht.eventually_mem ((he.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (show x ∉ E \ {x} from fun h ↦ h.2 rfl))
  obtain ⟨n, hF, hE⟩ := (hav.and hev).exists
  exact hE ⟨hh _ (a n).property.1 hF ⟨ha n, Or.inr (mem_range_self _)⟩, hn n⟩


private def trim (B : X → Set (Set X)) (P : Set (Set X)) (A : Set X) :=
  {x ∈ A | x ∉ heavy P ∨ active B x A}

private def layer (B : X → Set (Set X)) (P : Set (Set X)) :=
  trim B P '' P ∪ (fun x ↦ {x}) '' heavy P

private theorem finite_layer [T1Space X] (hb : IsWeakBase B)
    (hc : ∀ x, (B x).Countable) (hp : IsPointDiscreteFamily P) :
    IsCompactFinite (layer B P) := by
  intro K hk
  obtain ⟨F, E, hf, he, h⟩ := finite_intersections hp hk
  have htrim (x : X) : {A ∈ P | x ∈ trim B P A}.Finite := by
    by_cases hx : x ∈ heavy P
    · exact (active_finite hb hc hp x).subset fun _ ha ↦
        ⟨ha.1, ha.2.2.resolve_left (not_not.mpr hx)⟩
    · exact (not_infinite.mp hx).subset fun _ ha ↦ ⟨ha.1, ha.2.1⟩
  have ht := hf.union (he.biUnion fun x _ ↦ htrim x)
  refine ((ht.image (trim B P)).union
    ((finite_heavy hp hk).image fun x ↦ {x})).subset ?_
  rintro A ⟨(⟨V, hv, rfl⟩ | ⟨x, hx, rfl⟩), y, hy, hk'⟩
  · refine Or.inl ⟨V, or_iff_not_imp_left.mpr fun hn ↦ ?_, rfl⟩
    exact mem_iUnion₂.mpr ⟨y, h V hv hn ⟨hy.1, hk'⟩, hv, hy⟩
  · obtain rfl : y = x := hy
    exact Or.inr ⟨y, ⟨hx, hk'⟩, rfl⟩

private theorem retains [T1Space X] (hb : IsWeakBase B) (hp : IsPointDiscreteFamily P)
    {x : X} {s : ℕ → X} {U : Set X} (hs : fits B x s) {A : Set X}
    (ha : A ∈ P) (hx : x ∈ A) (hsub : A ⊆ U) (hinf : {n | s n ∈ A}.Infinite) :
    ∃ V ∈ layer B P, x ∈ V ∧ V ⊆ U ∧ ∃ᶠ n in atTop, s n ∈ V := by
  have ht := tendsto_of_fits hb hs
  have hfreq : ∃ᶠ n in atTop, s n ∈ A := by
    rw [Nat.cofinite_eq_atTop.symm]
    exact fun h ↦ hinf ((show {n | s n ∉ A}ᶜ.Finite from h).subset fun _ hn he ↦ he hn)
  by_cases retain : x ∈ trim B P A
  · refine ⟨_, Or.inl ⟨A, ha, rfl⟩, retain, fun _ h ↦ hsub h.1, ?_⟩
    have hf : ((heavy P ∩ insert x (range s)) \ {x}).Finite :=
      (finite_heavy hp ht.isCompact_insert_range).sdiff
    have hev := ht.eventually_mem (hf.isClosed.isOpen_compl.mem_nhds
      (show x ∉ (heavy P ∩ insert x (range s)) \ {x} from fun h ↦ h.2 rfl))
    apply (hfreq.and_eventually hev).mono
    rintro n ⟨hn, he⟩
    by_cases h : s n = x
    · rwa [h]
    · exact ⟨hn, Or.inl fun hs ↦ he ⟨⟨hs, Or.inr (mem_range_self n)⟩, h⟩⟩
  · have hh : x ∈ heavy P := of_not_not fun h ↦ retain ⟨hx, Or.inl h⟩
    refine ⟨_, Or.inr ⟨x, hh, rfl⟩, rfl, singleton_subset_iff.mpr (hsub hx), ?_⟩
    by_contra h
    apply retain
    refine ⟨hx, Or.inr fun V hv ↦ ?_⟩
    obtain ⟨n, hn, hm, he⟩ := (hfreq.and_eventually ((hs V hv).and (not_frequently.mp h))).exists
    exact ⟨s n, hm, hn, he⟩

private theorem point_finite (hp : IsCompactFinite P) (x : X) :
    {A ∈ P | x ∈ A}.Finite := by
  refine (hp {x} isCompact_singleton).subset ?_
  exact fun _ ha ↦ ⟨ha.1, x, ha.2, rfl⟩

private theorem enough [T1Space X] (hb : IsWeakBase B) (hc : ∀ x, (B x).Countable)
    {P : ℕ → Set (Set X)} (hp : ∀ n, IsPointDiscreteFamily (P n))
    (hs : IsCsStarNetwork (⋃ n, P n)) : Enough (fits B) (upto fun n ↦ layer B (P n)) := by
  let Q := fun n ↦ layer B (P n)
  intro x U hu hx
  let F := fun n ↦ {A ∈ upto Q n | x ∈ A ∧ A ⊆ U}
  have hf (n : ℕ) : (F n).Finite := by
    refine ((finite_Iic n).biUnion fun i _ ↦
      point_finite (finite_layer hb hc (hp i)) x).subset ?_
    rintro A ⟨ha, h, -⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp ha
    exact mem_iUnion₂.mpr ⟨i, hi, ha, h⟩
  obtain ⟨D, hd, hD⟩ := tests hb hc x
  by_contra h
  have bad (n : ℕ) : ¬ D n ⊆ ⋃₀ F n := fun hsub ↦
    h ⟨n, F n, hf n, Subset.rfl, fun s hs ↦ (hs _ (hd n)).mono fun _ h ↦ hsub h⟩
  choose s hmem hn using fun n ↦ not_subset.mp (bad n)
  have hfits := hD s hmem
  obtain ⟨A, ha, hxa, hsub, hi⟩ := hs s x U (tendsto_of_fits hb hfits) hu hx
  obtain ⟨i, hai⟩ := mem_iUnion.mp ha
  obtain ⟨V, hv, hxv, hvu, hfreq⟩ := retains hb (hp i) hfits hai hxa hsub hi
  obtain ⟨n, hsn, hin⟩ := (hfreq.and_eventually (eventually_ge_atTop i)).exists
  exact hn n ⟨V, ⟨mem_upto (P := Q) hv hin, hxv, hvu⟩, hsn⟩

private def good (P : ℕ → Set (Set X)) (n : ℕ) (A : Set X) := (touch (P n) A).Finite

private theorem supply [T1Space X] (hb : IsWeakBase B) (hc : ∀ x, (B x).Countable)
    {P : ℕ → Set (Set X)} (hp : ∀ n, IsCompactFinite (P n)) : Supply P (good P) := by
  classical
  intro n x
  let Bad := {A ∈ ⋃ m, P m | x ∈ A ∧ ¬ good P n A}
  rcases Bad.eq_empty_or_nonempty with h | h
  · refine ⟨univ, isOpen_univ, trivial, fun m A ha hx _ ↦ of_not_not fun he ↦ ?_⟩
    exact notMem_empty A (h ▸ (show A ∈ Bad from ⟨mem_iUnion.mpr ⟨m, ha⟩, hx, he⟩))
  have hbad : Bad.Countable := by
    refine (countable_iUnion fun m ↦ (point_finite (hp m) x).countable).mono ?_
    rintro A ⟨ha, hx, -⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨m, hm, hx⟩
  obtain ⟨a, ha⟩ := hbad.exists_surjective h
  let T (i : ℕ) := touch (P n) (a i).val \ {A ∈ P n | x ∈ A}
  have ht (i : ℕ) : (T i).Infinite :=
    Set.Infinite.sdiff (a i).property.2.2 (point_finite (hp n) x)
  obtain ⟨f, hf, hmem⟩ := FanK.representatives T ht
  choose y hy hy' using fun i ↦ (hmem i).1.2
  have hn : x ∉ range y := by
    rintro ⟨i, hi⟩
    exact (hmem i).2 ⟨(hmem i).1.1, hi ▸ hy i⟩
  have ho : IsOpen (range y)ᶜ := by
    refine open_of_catches hb hc _ ?_
    intro z hz s hs
    have hs' := tendsto_of_fits hb hs
    let C := insert z (range s)
    have hfin := (hp n C hs'.isCompact_insert_range).preimage hf.injOn
    have hcl := (hfin.image y).isClosed.isOpen_compl
    have hnot : z ∉ y '' (f ⁻¹' touch (P n) C) :=
      fun h ↦ hz (image_subset_range _ _ h)
    filter_upwards [hs'.eventually_mem (hcl.mem_nhds hnot)] with k hk
    rintro ⟨i, hi⟩
    exact hk ⟨i, ⟨(hmem i).1.1, y i, hy i,
      Or.inr ⟨k, hi.symm⟩⟩, hi⟩
  refine ⟨_, ho, hn, ?_⟩
  intro m A hA hx hsub
  by_contra he
  obtain ⟨i, hi⟩ := ha ⟨A, mem_iUnion.mpr ⟨m, hA⟩, hx, he⟩
  have hm : y i ∈ A := (show (a i).val = A from congrArg Subtype.val hi) ▸ hy' i
  exact hsub hm (mem_range_self _)

private theorem upto_cf {P : ℕ → Set (Set X)} (hp : ∀ n, IsCompactFinite (P n))
    (n : ℕ) : IsCompactFinite (upto P n) := by
  intro K hk
  change (touch (upto P n) K).Finite
  rw [touch_upto]
  exact (finite_Iic n).biUnion fun i _ ↦ hp i K hk

private theorem pieces_cf {P : ℕ → Set (Set X)} (hp : ∀ n, IsCompactFinite (P n))
    (n : ℕ) : IsCompactFinite (pieces P (good P) n) := by
  intro K hk
  apply Set.Finite.subset _ (touch_pieces P (good P) n K)
  refine ((hp n.unpair.2 K hk).subset (sep_subset _ _)).biUnion ?_
  intro A ha
  have hf : (finSub (touch (P n.unpair.1) A)).Finite :=
    (Set.Finite.powerset ha.2).subset fun _ h ↦ h.2
  exact hf.image _

private theorem meets_cf {P : ℕ → Set (Set X)} (hp : ∀ n, IsCompactFinite (P n))
    (n : ℕ) : IsCompactFinite (meets P n) := by
  intro K hk
  have hf : (finSub (touch (upto P n) K)).Finite :=
    (upto_cf hp n K hk).powerset.subset fun _ h ↦ h.2
  exact (hf.image _).subset (touch_meets P n K)

/-- TBE-OP-4655. The weak base can be chosen σ-compact-finite. -/
public theorem op4655 : LinZhangGfCountableSigmaPointDiscreteCsStarWeakBase := by
  rintro X _ ⟨B, hb, hc⟩ ⟨_, ⟨P, rfl, hp⟩, hs⟩
  have : T1Space X := by
    constructor
    intro x
    obtain ⟨A, ha, hx, -⟩ := hs (fun _ ↦ x) x univ tendsto_const_nhds isOpen_univ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact TrimCs.closed_singleton (hp n) hn hx
  let Q := upto fun n ↦ layer B (P n)
  have hQ : ∀ n, IsCompactFinite (Q n) :=
    upto_cf fun n ↦ finite_layer hb hc (hp n)
  obtain ⟨C, hC, hsub⟩ := build (enough hb hc hp hs) (supply hb hc hQ)
    (fun x U h ↦ Eventually.of_forall fun _ ↦ (hb.1 x).2.1 U h) (open_of_catches hb hc)
  let R := meets (pieces Q (good Q))
  refine ⟨C, hC, (fun n ↦ R n ∩ ⋃ x, C x), ?_, ?_⟩
  · rw [← iUnion_inter]
    exact (inter_eq_self_of_subset_right hsub).symm
  · intro n K hk
    exact (meets_cf (pieces_cf hQ) n K hk).subset fun _ h ↦ ⟨h.1.1, h.2⟩

assert_standard_axioms op4655

end TopologyByExample.OpenProblems.Resolved.CompactWeak
