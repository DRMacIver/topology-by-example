/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.IndependentSplitting.Cohen
public import TopologyByExample.Forcing.IndependentSplitting.LaverPrikry
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.TowerQSet.Poset

/-!
# Two kinds of ideals which keep the covering property

The preservation theorem for Laver-Prikry forcing applies to the dual ideal of an ultrafilter which
gives nonempty limits to nonempty traces. It also applies to the ideal of the sets of natural
numbers each infinite subset of which meets one of some given sets in an infinite set. In the
second case the covering property gives the limits: a set outside the ideal has an infinite subset
all infinite subsets of which are outside the ideal.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler Forcing.Avoid CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {B S U O R c e h : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The sets of natural numbers in the model which are disjoint from a member of `U`. -/
noncomputable def dualIdeal (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun X ↦ ∃ D ∈ U, ∀ k ∈ D, k ∉ X) (powersetIn N ZFSet.omega)

/-- The sets of natural numbers in the model each infinite subset of which has infinite
intersection with some section of `B` whose index is related to `∅` by `S`. -/
noncomputable def smallIdeal (N : Set ZFSet.{u}) [TransitiveModel N] (B S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun X ↦ ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) → D ⊆ X → Caught B S D)
    (powersetIn N ZFSet.omega)

theorem mem_dualIdeal {X : ZFSet.{u}} : X ∈ dualIdeal N U ↔
    (X ∈ N ∧ X ⊆ ZFSet.omega) ∧ ∃ D ∈ U, ∀ k ∈ D, k ∉ X :=
  ZFSet.mem_sep.trans (and_congr_left fun _ ↦ mem_powersetIn omega_mem)

theorem mem_smallIdeal {X : ZFSet.{u}} : X ∈ smallIdeal N B S ↔
    (X ∈ N ∧ X ⊆ ZFSet.omega) ∧
      ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) → D ⊆ X → Caught B S D :=
  ZFSet.mem_sep.trans (and_congr_left fun _ ↦ mem_powersetIn omega_mem)

theorem isAssignments_dual (hU : U ∈ N) (hne : ∃ D, D ∈ U) (hω : ∀ D ∈ U, D ⊆ ZFSet.omega)
    (hd : ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') :
    IsAssignments N (dualIdeal N U) (Tower.dual N U) where
  mem := Tower.dual_mem hU
  ideal_mem := by
    have := powersetIn_mem (omega_mem (M := N))
    exact sep_mem_of_definable (by zfdef) this
  mem_iff φ := by
    refine Tower.mem_dual.trans (and_congr_right fun hφ ↦ and_congr_right fun _ ↦
      forall₂_congr fun w hw ↦ ?_)
    rw [mem_dualIdeal, and_iff_right ⟨natSection_mem hφ (trans natSeqs_mem hw), ZFSet.sep_subset⟩]
    exact exists_congr fun D ↦ and_congr_right fun hD ↦ forall₂_congr fun k hk ↦
      not_congr (mem_natSection.trans (and_iff_right (hω D hD hk))).symm
  down X hX Z hZ h := by
    obtain ⟨⟨-, h1⟩, D, hD, h2⟩ := mem_dualIdeal.mp hX
    exact mem_dualIdeal.mpr ⟨⟨hZ, h.trans h1⟩, D, hD, fun k hk hkZ ↦ h2 k hk (h hkZ)⟩
  union X hX Z hZ := by
    obtain ⟨⟨h1, h2⟩, D, hD, h3⟩ := mem_dualIdeal.mp hX
    obtain ⟨⟨h4, h5⟩, D', hD', h6⟩ := mem_dualIdeal.mp hZ
    obtain ⟨E, hE, h7, h8⟩ := hd D hD D' hD'
    exact mem_dualIdeal.mpr ⟨⟨union_mem h1 h4, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h2 ·)
      (h5 ·)⟩, E, hE, fun k hk hkZ ↦ (ZFSet.mem_union.mp hkZ).elim (h3 k (h7 hk)) (h6 k (h8 hk))⟩
  empty := by
    obtain ⟨D, hD⟩ := hne
    exact mem_dualIdeal.mpr ⟨⟨TransitiveModel.empty_mem N, ZFSet.empty_subset _⟩, D, hD,
      fun k _ ↦ ZFSet.notMem_empty k⟩

/-- Nonempty limits along an ultrafilter for all sequences of nonempty traces give positive limits
for the dual ideal. -/
theorem HasLimits.hasPositiveLimits (hl : HasLimits N e h U) (hU : IsUltraBase N U) :
    HasPositiveLimits N e h (dualIdeal N U) := by
  intro X hX hXω hXJ V hV ht
  have hO := aleph1In_mem (M := N)
  have hω := omega_mem (M := N)
  -- for the other indices the whole set `ω₁` is used
  have hm {j η : ZFSet.{u}} : ZFSet.pair j η ∈ ZFSet.pairSep (fun j η ↦ j ∈ X → ZFSet.pair j η ∈ V)
      ZFSet.omega (aleph1In N) ↔ j ∈ ZFSet.omega.{u} ∧ η ∈ aleph1In N ∧
        (j ∈ X → ZFSet.pair j η ∈ V) := pair_mem_pairSep
  have hseq : IsTraceSeq N e h ZFSet.omega (ZFSet.pairSep (fun j η ↦ j ∈ X → ZFSet.pair j η ∈ V)
      ZFSet.omega (aleph1In N)) := by
    refine ⟨fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · by_cases hjX : j ∈ X
      · have h2 := ht.trace j hjX
        have he : {x | ZFSet.pair j x ∈ ZFSet.pairSep (fun j η ↦ j ∈ X → ZFSet.pair j η ∈ V)
            ZFSet.omega (aleph1In N)} = {x | ZFSet.pair j x ∈ V} :=
          Set.ext fun η ↦ hm.trans ⟨fun h ↦ h.2.2 hjX, fun h ↦ ⟨hj, h2.subset h, fun _ ↦ h⟩⟩
        exact he ▸ h2
      · exact ⟨fun η hη ↦ (hm.mp hη).2.1, fun γ hγ _ ↦ hm.mpr ⟨hj, hγ, fun h ↦ (hjX h).elim⟩⟩
    · by_cases hjX : j ∈ X
      · obtain ⟨β, hβ⟩ := ht.nonempty j hjX
        exact ⟨β, hm.mpr ⟨hj, (ht.trace j hjX).subset hβ, fun _ ↦ hβ⟩⟩
      · exact ⟨∅, hm.mpr ⟨hj, zero_mem_aleph1, fun h ↦ (hjX h).elim⟩⟩
  obtain ⟨β, hβ, D, hD, h1⟩ := hl _ (pairSep_mem (P := fun j η ↦ j ∈ X → ZFSet.pair j η ∈ V)
    (by zfdef) hω hO) hseq
  have hβN := trans hO hβ
  refine ⟨β, hβ, fun h2 ↦ ?_⟩
  obtain ⟨-, D', hD', h3⟩ := mem_dualIdeal.mp h2
  obtain ⟨Y, hY, h4⟩ := hU.decides X hX
  obtain ⟨E, hE, h5, h6⟩ := hU.directed D hD D' hD'
  obtain ⟨E', hE', h7, h8⟩ := hU.directed E hE Y hY
  obtain ⟨j, hj, -⟩ := (hU.infinite E' hE').2 ∅ ZFSet.omega_zero
  rcases h4 with h4 | h4
  · have hjX := h4 j (h8 hj)
    exact h3 j (h6 (h7 hj)) (ZFSet.mem_sep.mpr ⟨hjX, (hm.mp (h1 j (h5 (h7 hj)))).2.2 hjX⟩)
  · exact hXJ (mem_dualIdeal.mpr ⟨⟨hX, hXω⟩, Y, hY, h4⟩)

theorem isAssignments_small (hB : B ∈ N) (hS : S ∈ N) :
    IsAssignments N (smallIdeal N B S) (small N B S) where
  mem := small_mem hB hS
  ideal_mem := by
    have hP := powersetIn_mem (omega_mem (M := N))
    have hw := omega_mem (M := N)
    have h0 := empty_mem N
    have hR := ran_mem hS
    exact sep_mem_of_definable (by unfold Caught Often; zfdef) hP
  mem_iff φ := by
    refine ZFSet.mem_sep.trans ?_
    rw [mem_powersetIn (prod_mem natSeqs_mem omega_mem), and_assoc]
    refine and_congr_right fun hφ ↦ and_congr_right fun _ ↦ forall₂_congr fun w hw ↦ ?_
    rw [mem_smallIdeal, and_iff_right ⟨natSection_mem hφ (trans natSeqs_mem hw), ZFSet.sep_subset⟩]
    refine forall₂_congr fun D hD ↦ imp_congr_right fun _ ↦ imp_congr_left ?_
    exact forall₂_congr fun k hk ↦ (mem_natSection.trans (and_iff_right
      (((mem_powersetIn omega_mem).mp hD).2 hk))).symm
  down X hX Z hZ h := by
    obtain ⟨⟨-, h1⟩, h2⟩ := mem_smallIdeal.mp hX
    exact mem_smallIdeal.mpr ⟨⟨hZ, h.trans h1⟩, fun D hD ho hDZ ↦ h2 D hD ho (hDZ.trans h)⟩
  union X hX Z hZ := by
    obtain ⟨⟨h1, h2⟩, h3⟩ := mem_smallIdeal.mp hX
    obtain ⟨⟨h4, h5⟩, h6⟩ := mem_smallIdeal.mp hZ
    refine mem_smallIdeal.mpr ⟨⟨union_mem h1 h4, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h2 ·)
      (h5 ·)⟩, fun D hD ho hDX ↦ ?_⟩
    have hω := omega_mem (M := N)
    obtain ⟨hDN, hDω⟩ := (mem_powersetIn hω).mp hD
    have key {W : ZFSet.{u}} (hW : W ∈ N) (h : ∀ E ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ E) →
        E ⊆ W → Caught B S E) (ho : Often (· ∈ D ∩ W)) : Caught B S D := by
      obtain ⟨ξ, hξ, h7, h8⟩ := h (D ∩ W) ((mem_powersetIn hω).mpr ⟨inter_mem hDN hW,
        fun x hx ↦ hDω (ZFSet.mem_inter.mp hx).1⟩) ho fun x hx ↦ (ZFSet.mem_inter.mp hx).2
      exact ⟨ξ, hξ, h7, h8.mono fun k _ hk ↦ ⟨(ZFSet.mem_inter.mp hk.1).1, hk.2⟩⟩
    by_cases h7 : Often (· ∈ D ∩ X)
    · exact key h1 h3 h7
    by_cases h8 : Often (· ∈ D ∩ Z)
    · exact key h4 h6 h8
    obtain ⟨m, hm, h9⟩ := not_often h7
    obtain ⟨n, hn, h10⟩ := not_often h8
    obtain ⟨j, hj, hmj, hjD⟩ := ho (m ∪ n) (union_mem_omega hm hn)
    refine (ZFSet.mem_asymm hmj (ZFSet.mem_union.mpr ?_)).elim
    exact (ZFSet.mem_union.mp (hDX hjD)).imp (fun h ↦ h9 j hj (ZFSet.mem_inter.mpr ⟨hjD, h⟩))
      fun h ↦ h10 j hj (ZFSet.mem_inter.mpr ⟨hjD, h⟩)
  empty := mem_smallIdeal.mpr ⟨⟨empty_mem N, ZFSet.empty_subset _⟩, fun D _ ho h ↦
    let ⟨_, _, _, hj⟩ := ho ∅ ZFSet.omega_zero; (ZFSet.notMem_empty _ (h hj)).elim⟩

private theorem exists_nat_bound {s : Set ZFSet.{u}} (hs : s.Finite) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ s, j ∈ ZFSet.omega.{u} → j ∈ m := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨m, hm, h1⟩ := ih
    by_cases ha : a ∈ ZFSet.omega.{u}
    · refine ⟨_, union_mem_omega hm (ZFSet.omega_succ ha), fun j hj hjω ↦ ZFSet.mem_union.mpr ?_⟩
      rcases hj with rfl | hj
      exacts [.inr (ZFSet.mem_insert _ _), .inl (h1 j hj hjω)]
    · refine ⟨m, hm, fun j hj hjω ↦ ?_⟩
      rcases hj with rfl | hj
      exacts [(ha hjω).elim, h1 j hj hjω]

theorem infinite_of_often {D : ZFSet.{u}} {Q : ZFSet.{u} → Prop} (h : Often fun j ↦ j ∈ D ∧ Q j) :
    {j | j ∈ D ∧ Q j}.Infinite := fun hf ↦ by
  obtain ⟨m, hm, h1⟩ := exists_nat_bound hf
  obtain ⟨j, hj, hmj, h2⟩ := h m hm
  exact ZFSet.mem_asymm hmj (h1 j h2 hj)

theorem often_of_infinite {Q : ZFSet.{u} → Prop} (hQ : ∀ j, Q j → j ∈ ZFSet.omega.{u})
    (h : {j | Q j}.Infinite) : Often Q := by
  by_contra hn
  obtain ⟨c, hc, h1⟩ := not_often hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hc
  refine h ((Set.finite_lt_nat n).image zfNat.{u} |>.subset fun j hj ↦ ?_)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hQ j hj)
  exact ⟨k, zfNat_mem_iff.mp (h1 _ (hQ _ hj) hj), rfl⟩

/-- A shared coordinate on infinitely many terms of each subsequence gives a coordinate
on a positive set of terms for the small ideal. -/
theorem exists_positive_small {X V : ZFSet.{u}} (hX : X ∈ N) (hXω : X ⊆ ZFSet.omega)
    (hXJ : X ∉ smallIdeal N B S) (hV : V ∈ N)
    (ho : ∀ D ∈ N, D ⊆ X → {j | j ∈ D}.Infinite →
      ∃ β ∈ aleph1In N, {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Infinite) :
    ∃ β ∈ aleph1In N, ZFSet.sep (fun j ↦ ZFSet.pair j β ∈ V) X ∉ smallIdeal N B S := by
  have hω := omega_mem (M := N)
  have h1 : ¬ ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) → D ⊆ X → Caught B S D :=
    fun h ↦ hXJ (mem_smallIdeal.mpr ⟨⟨hX, hXω⟩, h⟩)
  push Not at h1
  obtain ⟨D, hD, hDinf, hDX, hn⟩ := h1
  obtain ⟨hDN, hDω⟩ := (mem_powersetIn hω).mp hD
  obtain ⟨β, hβ, h2⟩ := ho D hDN hDX (by
    simpa using infinite_of_often (D := D) (Q := fun _ ↦ True)
      (hDinf.mono fun _ _ h ↦ ⟨h, trivial⟩))
  refine ⟨β, hβ, fun h3 ↦ hn ?_⟩
  have hβN := trans aleph1In_mem hβ
  obtain ⟨ξ, hξ, h4, h5⟩ := (mem_smallIdeal.mp h3).2 (ZFSet.sep (fun j ↦ ZFSet.pair j β ∈ V) D)
    ((mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hDN, fun x hx ↦
      hDω (ZFSet.mem_sep.mp hx).1⟩) ((often_of_infinite (fun j hj ↦ hDω hj.1) h2).mono
        fun j _ hj ↦ ZFSet.mem_sep.mpr hj) fun x hx ↦
          ZFSet.mem_sep.mpr ⟨hDX (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩
  exact ⟨ξ, hξ, h4, h5.mono fun k _ hk ↦ ⟨(ZFSet.mem_sep.mp hk.1).1, hk.2⟩⟩

/-- If the covering property holds, then the ideal has positive limits. -/
theorem hasPositiveLimits_small (hc : StationaryCoveringIn N e h)
    (hi : IsIndexing (aleph1In N) e) : HasPositiveLimits N e h (smallIdeal N B S) := by
  intro X hX hXω hXJ V hV ht
  exact exists_positive_small hX hXω hXJ hV fun D hD hDX hiD ↦
    hc.exists_often hi hD (fun _ h ↦ hXω (hDX h)) hiD hV
      (fun j hj ↦ ht.trace j (hDX hj)) fun j hj ↦ ht.nonempty j (hDX hj)

/-- Transport the generic filter and extension to the actual Laver-Prikry poset. -/
theorem IsGenExt.laver_copy {J F : ZFSet.{u}}
    (hX : IsGenExt N N' O R H) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hF : IsAssignments N J F) (hcp : IsCopy F R O c) (hc : c ∈ N) :
    ∃ H', IsGenExt N N' (ZFSet.prod natSeqs F) (laverLe F) H' ∧ ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H' := by
  have hQ := prod_mem (natSeqs_mem (V := N)) hF.mem
  have hX' : IsGenExt N N' (ZFSet.prod natSeqs F) (laverLe F)
      {q | q ∈ ZFSet.prod natSeqs F ∧ ∃ ξ ∈ H, ZFSet.pair ξ q ∈ c} := by
    refine hX.of_copy hQ (laverLe_mem hF.mem) hc (fun ξ hξ ↦ ?_) (fun q hq ↦ ?_)
      fun ξ hξ η hη p hp q hq h1 h2 ↦ ?_
    · obtain ⟨s, hs, φ, hφ, h1⟩ := hcp.total ξ hξ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩, h1⟩
    · obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hq
      exact hcp.surj s hs φ hφ
    · obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨t, ht, ψ, hψ, rfl⟩ := ZFSet.mem_prod.mp hq
      rw [hcp.le_iff ξ hξ η hη s hs t ht φ hφ ψ hψ h1 h2, pair_mem_laverLe hs hφ ht hψ]
  refine ⟨_, hX', ?_⟩
  obtain ⟨G, hG, hGm⟩ := hH
  have hN := hX.subset_model
  have hc' := hN hc
  exact ⟨ZFSet.sep (fun q ↦ ∃ ξ ∈ G, ZFSet.pair ξ q ∈ c) (ZFSet.prod natSeqs F),
    sep_mem_of_definable (by zfdef) (hN hQ), fun p ↦ ZFSet.mem_sep.trans
      (and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_left fun _ ↦ hGm ξ)⟩

/-- A step of an iteration with a copy of a Laver-Prikry poset keeps the covering property. -/
theorem IsGenExt.copy_stationaryCoveringIn {J F : ZFSet.{u}}
    (hX : IsGenExt N N' (aleph1In N) R H) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hF : IsAssignments N J F) (hcp : IsCopy F R (aleph1In N) c) (hc : c ∈ N)
    (hpos : HasPositiveLimits N e h J) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hs : StationaryCoveringIn N e h) : StationaryCoveringIn N' e h := by
  obtain ⟨_, hX', hH'⟩ := hX.laver_copy hH hF hcp hc
  exact hX'.laver_stationaryCoveringIn hH' hF hpos hi he hh hs

end TopologyByExample.IndependentSplitting
