/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeCentred.Coordinates
public import TopologyByExample.Forcing.TreeCentred.Obstacles
public import TopologyByExample.Forcing.TreeCentred.Reading
public import TopologyByExample.Forcing.TreeCentred.Rows
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Conflicts at a simultaneous limit

In a limit with incomparable coordinates, a condition has only finitely many
outgoing conflicts. Otherwise realise sufficiently many in a single extension.
Each chain obstructing the condition then meets at most one point of each
coordinate. The resulting finite bound is already known from its ground label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

/-- Conditions with fixed labels in a named copy of the free set forcing. -/
structure Labelled (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q S Z : P.Name)
    (A B q v I : ZFSet.{u}) (s n : ZFSet.{u} → ZFSet.{u}) : Prop where
  sub : I ⊆ aleph1In M.carrier
  value : ∀ i ∈ I, apply v i ∈ aleph1In M.carrier
  stem : ∀ i ∈ I, s i ∈ finSubsetsIn M.carrier (aleph1In M.carrier)
  number : ∀ i ∈ I, n i ∈ ZFSet.omega
  reads : ∀ G, ∀ hG : IsGeneric P G, ∀ x ∈ aleph1In M.carrier, ∀ y ∈ aleph1In M.carrier,
    (Reads A G x y ↔ ZFSet.pair x y ∈ S.eval hG) ∧
      (Reads B G x y ↔ Conflict (M.extend P hG).carrier (Z.eval hG) x y)
  active : ∀ G, ∀ hG : IsGeneric P G, ∀ i ∈ I, apply q i ∈ G →
    IsAronszajnOrder (M.extend P hG).carrier (aleph1In M.carrier) (S.eval hG) ∧
    TreeCopy (M.extend P hG).carrier (S.eval hG) (Q.eval hG) (Z.eval hG) ∧
    Label (M.extend P hG).carrier (Z.eval hG) (apply v i) (ZFSet.pair (s i) (n i))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q S Z : P.Name}
  {A B q v I R H : ZFSet.{u}} {s n : ZFSet.{u} → ZFSet.{u}}

/-- At an incomparable limit every condition has finite out-degree. -/
theorem Labelled.finite_conflicts (h : Labelled M P Q S Z A B q v I s n)
    (hp : HasCCC M.carrier P) {J} (hji : J ⊆ I) (hl : RelationLimits M P q J A B R H)
    {g : ℕ → ZFSet.{u}} {m : ℕ} (hg : ∀ k < m, Rising M.carrier I (g k))
    (he : ∀ i ∈ I, ∀ j ∈ I, ∀ x ∈ s i, x ∉ s j → ∃ k < m, apply (g k) i = x)
    (ha : ∀ k < m, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → Apart R (apply (g k) i) (apply (g k) j))
    {i} (hi : i ∈ J) : {j | j ∈ J ∧ ZFSet.pair (apply v i) (apply v j) ∈ H}.Finite := by
  classical
  have hii := hji hi
  have hvi := h.value i hii
  have hsf := ((mem_finSubsetsIn aleph1In_mem).mp (h.stem _ hii)).2.2.finite
  have hnf := finite_of_mem_omega (h.number _ hii)
  let := hsf.fintype
  let := hnf.fintype
  let Y := Fin m × TreeCopy.Index (s i) (n i)
  by_contra hf
  obtain ⟨F, hF, hcard⟩ := Set.Infinite.exists_subset_card_eq hf (Fintype.card Y + 1)
  have hj {j} (hj : j ∈ F) := (hF hj).1
  let E := insert (apply v i) ((F.image (apply v)) ∪
    (F ×ˢ Finset.range m).image (fun z ↦ apply (g z.2) z.1))
  obtain ⟨G, hG, hq, hr⟩ := hl (insert i F)
    (fun j hjF ↦ (Finset.mem_insert.mp hjF).elim (· ▸ hi) hj) E fun x hx ↦ by
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact hvi
      rcases Finset.mem_union.mp hx with hx | hx
      · obtain ⟨j, hj', rfl⟩ := Finset.mem_image.mp hx
        exact h.value j (hji (hj hj'))
      obtain ⟨⟨j,k⟩, hk, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨hj', hk⟩ := Finset.mem_product.mp hk
      exact apply_mem_codomain (hg k (Finset.mem_range.mp hk)).func (h.sub (hji (hj hj')))
  have h1 := ccc_aleph1In_eq M P hp hG
  obtain ⟨ht, hc, hi'⟩ := h.active G hG i hii (hq _ (Finset.mem_insert_self _ _))
  have ht' : IsTreeOrder (M.extend P hG).carrier (S.eval hG) :=
    CoherentTree.IndexTree.isTreeOrder (h1.symm ▸ ht.1)
  obtain ⟨C, hC, hits⟩ := hc.chains ht' (h1.symm ▸ hvi) hi'
  have blocked (j : F) : ∃ a : Y, apply (g a.1) j ∈ C a.2 := by
    have hj' := hji (hj j.property)
    have hv := h.value _ hj'
    have hvE : apply v j ∈ E := Finset.mem_insert_of_mem (Finset.mem_union_left _
      (Finset.mem_image_of_mem _ j.property))
    have hrel := (hr _ (Finset.mem_insert_self _ _) _ hvE).2.mp (hF j.property).2
    obtain ⟨x, hx, hnx, a, ha⟩ := hits _ (h1.symm ▸ hv) _ _
      (h.active G hG _ hj' (hq _ (Finset.mem_insert_of_mem j.property))).2.2
      ((h.reads _ hG _ hvi _ hv).2.mp hrel)
    obtain ⟨k, hk, rfl⟩ := he _ hj' _ hii x hx hnx
    exact ⟨(⟨k, hk⟩, a), ha⟩
  choose f hf using blocked
  have hIn (j : F) (k : Fin m) : apply (g k) j ∈ E := Finset.mem_insert_of_mem
    (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(j, k), Finset.mem_product.mpr
      ⟨j.property, Finset.mem_range.mpr k.isLt⟩, rfl⟩))
  have same (j j' : F) (k : Fin m) : ZFSet.pair (apply (g k) j) (apply (g k) j') ∈ R ↔
      ZFSet.pair (apply (g k) j) (apply (g k) j') ∈ S.eval hG :=
    have ord (j : F) := apply_mem_codomain (hg k k.isLt).func (h.sub (hji (hj j.property)))
    (hr _ (hIn j k) _ (hIn j' k)).1.trans (h.reads _ hG _ (ord j) _ (ord j')).1
  have inj : Function.Injective f := by
    intro j l e
    by_contra hne
    have ha := ha _ (f j).1.isLt _ (hj j.property) _ (hj l.property)
      (fun h ↦ hne (Subtype.ext h))
    have hl := hf l
    rw [← e] at hl
    exact hC _ _ (hf j) _ hl ⟨ha.1, fun h ↦ ha.2.1 ((same j l _).mpr h),
      fun h ↦ ha.2.2 ((same l j _).mpr h)⟩
  have hle := Fintype.card_le_of_injective f inj
  rw [Fintype.card_coe, hcard] at hle
  exact Nat.not_succ_le_self _ hle

assert_standard_axioms Labelled.finite_conflicts

local notation "O" => aleph1In M.carrier

/-- An unbounded subfamily with jointly realisable finite subsets. -/
theorem Labelled.centred {Nice : CTM.{u} → Prop} (h : Labelled M P Q S Z A B q v I s n)
    (hp : HasCCC M.carrier P) (hc : HasCentred M Nice P) (hn : IsThinning M Nice)
    (hI : I ∈ M.carrier) (hu : IsCofinalAleph1In M.carrier I) (hq : q ∈ M.carrier)
    (hf : ZFSet.IsFunc O P.P q) (ha : A ∈ M.carrier) (hb : B ∈ M.carrier)
    (hv : v ∈ M.carrier) {f : ZFSet.{u}} (hm : f ∈ M.carrier)
    (he : ∀ i ∈ I, apply f i = ZFSet.pair (s i) (n i)) :
    ∃ N, Nice N ∧ ∃ K ∈ N.carrier, K ⊆ I ∧ IsCofinalAleph1In N.carrier K ∧
      ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ K) → ∃ G, ∃ hG : IsGeneric P G,
        ∃ ζ ∈ O, ∀ i ∈ F, apply q i ∈ G ∧ ZFSet.pair ζ (apply v i) ∈ Q.eval hG := by
  classical
  obtain ⟨L, hL, hli, hlu, m, g, hg, ge⟩ := exists_rising_rows hI h.sub hu hm he h.stem
  have ht : AronszajnFamily M P A q L := by
    refine ⟨hL, hli.trans h.sub, hlu, hq, hf, ha, fun G hG i hi hq ↦
      ⟨_, S.mem_extend hG, (h.active G hG i (hli hi) hq).1, fun x hx y hy ↦
        (h.reads G hG x hx y hy).1.symm⟩⟩
  obtain ⟨N, hN, J, hJ, hjl, hju, R, -, H, hH, -, hd, hd'⟩ :=
    ht.incomparable hp hc hn hb hg
  have hl : Labelled M P Q S Z A B q v L s n :=
    ⟨ht.sub, fun i hi ↦ h.value i (hli hi), fun i hi ↦ h.stem i (hli hi),
      fun i hi ↦ h.number i (hli hi), h.reads, fun G hG i hi ↦ h.active G hG i (hli hi)⟩
  have hvN := hn.subset N hN hv
  have h1 := hn.aleph1 N hN
  obtain ⟨K, hK, hkj, hku, hfree⟩ := exists_independent hJ (h1.symm ▸ hjl.trans ht.sub) hju
    (D := fun i j ↦ ZFSet.pair (apply v i) (apply v j) ∈ H) (by zfdef)
    fun _ hi ↦ hl.finite_conflicts hp hjl hd hg ge hd' hi
  have hki := hkj.trans (hjl.trans hli)
  have val {i} (hi : i ∈ K) := h.value i (hki hi)
  refine ⟨N, hN, _, hK, hki, hku, fun F hF ↦ ?_⟩
  obtain ⟨i, hi, -⟩ := hku _ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨G, hG, hqG, hvG⟩ := hd (insert i F)
    (fun j hj ↦ hkj ((Finset.mem_insert.mp hj).elim (· ▸ hi) (hF j)))
    (F.image (apply v)) fun x hx ↦ by
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hx
      exact val (hF j hj)
  have hQ := (h.active G hG _ (hki hi) (hqG _ (Finset.mem_insert_self _ _))).2.1
  have hO := ccc_aleph1In_eq M P hp hG
  obtain ⟨ζ, hζ, hle⟩ := hQ.common F (apply v)
    (fun j hj ↦ hO.symm ▸ val (hF j hj)) fun j hj k hk hne hh ↦
      hfree j (hF j hj) k (hF k hk) hne
        ((hvG _ (Finset.mem_image_of_mem _ hj) _ (Finset.mem_image_of_mem _ hk)).2.mpr
          ((h.reads G hG _ (val (hF j hj)) _ (val (hF k hk))).2.mpr hh))
  exact ⟨G, hG, ζ, hO ▸ hζ, fun j hj ↦ ⟨hqG _ (Finset.mem_insert_of_mem hj), hle j hj⟩⟩

assert_standard_axioms Labelled.centred

end TopologyByExample.Forcing.PnRows
