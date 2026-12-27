/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Sequence.Binary

/-!
# An eventually splitting sequence

Under the continuum hypothesis there is a sequence of `ω₁` sets of natural numbers such that
every infinite set of natural numbers is split by all members of the sequence from some point on.
For countably many infinite sets one point suffices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

/-- The section of `A` at `η` splits the set defined by `P`. -/
@[expose] def Cuts (A η : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  Often (fun j ↦ ZFSet.pair η j ∈ A ∧ P j) ∧ Often fun j ↦ ZFSet.pair η j ∉ A ∧ P j

/-- Every infinite set of natural numbers in `N` is split by the sections of `A` from some point
on. -/
@[expose] def EventuallySplits (N : Set ZFSet.{u}) (A O : ZFSet.{u}) : Prop :=
  ∀ x ∈ N, Often (· ∈ x) → ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Cuts A η (· ∈ x)

/-- A property implied by a frequent property is frequent. -/
theorem Often.mono {P Q : ZFSet.{u} → Prop} (h : Often P)
    (hPQ : ∀ j ∈ ZFSet.omega.{u}, P j → Q j) : Often Q := fun m hm ↦ by
  obtain ⟨j, hj, hmj, hP⟩ := h m hm
  exact ⟨j, hj, hmj, hPQ j hj hP⟩

/-- Splitting depends only on the natural numbers with the property. -/
theorem Cuts.congr {A η : ZFSet.{u}} {P Q : ZFSet.{u} → Prop} (h : Cuts A η P)
    (hPQ : ∀ j ∈ ZFSet.omega.{u}, P j ↔ Q j) : Cuts A η Q :=
  ⟨h.1.mono fun j hj h ↦ ⟨h.1, (hPQ j hj).mp h.2⟩, h.2.mono fun j hj h ↦ ⟨h.1, (hPQ j hj).mp h.2⟩⟩

theorem delta0_often (w : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ ↦ ∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧ P (envCons j (envCons m ρ))) :=
  PureDelta0.ball w (PureDelta0.bex (w + 1) ((PureDelta0.mem 1 0).and hP))

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The row `i` of the relation `W` in `B`. -/
@[expose] noncomputable def sec (W B i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun j ↦ ZFSet.pair i j ∈ W) B

theorem sec_mem {W B i : ZFSet.{u}} (hW : W ∈ N) (hB : B ∈ N) (hi : i ∈ N) :
    sec W B i ∈ N :=
  sep_mem_of_definable (((PureDelta0.pair_mem 2 0 1).toDefinable1 (M := N) [W, i] (by
    simp [hW, hi])).of_iff fun _ _ ↦ Iff.rfl) hB

/-- The sections of a set form a set of the model, which is no larger than the index set. -/
theorem exists_family {W I B : ZFSet.{u}} (hW : W ∈ N) (hI : I ∈ N) (hB : B ∈ N) :
    ∃ F ∈ N, HasInjectionIn N F I ∧ (∀ i ∈ I, sec W B i ∈ F) ∧ ∀ T ∈ F, ∃ i ∈ I, T = sec W B i := by
  have hQ := powersetIn_mem hB
  have hC {i : ZFSet.{u}} (hi : i ∈ I) : sec W B i ∈ powersetIn N B :=
    (mem_powersetIn hB).mpr ⟨sec_mem hW hB (trans hI hi), ZFSet.sep_subset⟩
  let g := ZFSet.sep (fun p ↦ ∃ i ∈ I, ∃ X ∈ powersetIn N B, p = ZFSet.pair i X ∧
    ∀ ξ ∈ B, ξ ∈ X ↔ ZFSet.pair i ξ ∈ W) (ZFSet.prod I (powersetIn N B))
  have hg : g ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 2 0 7)))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [I, powersetIn N B, B, W]
      fun z hz ↦ ?_).of_iff fun p hp ↦ Iff.rfl) (prod_mem hI hQ)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl <;> assumption
  have hgm {s X : ZFSet.{u}} : ZFSet.pair s X ∈ g ↔ s ∈ I ∧ X = sec W B s := by
    constructor
    · intro hp
      obtain ⟨hp, s', hs, X', hX, he, hi⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hs, ZFSet.ext fun ξ ↦ ⟨fun hξ ↦ ?_, fun hξ ↦ ?_⟩⟩
      · have := ((mem_powersetIn hB).mp hX).2 hξ
        exact ZFSet.mem_sep.mpr ⟨this, (hi ξ this).mp hξ⟩
      · exact (hi ξ (ZFSet.mem_sep.mp hξ).1).mpr (ZFSet.mem_sep.mp hξ).2
    · rintro ⟨hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hC hs⟩, s, hs, _, hC hs, rfl,
        fun ξ hξ ↦ ZFSet.mem_sep.trans (and_iff_right hξ)⟩
  have hr : ran g ∈ N := ran_mem hg
  refine ⟨ran g, hr, hasInjectionIn_of_hasSurjectionIn hr hI ⟨g, hg, ⟨fun p hp ↦ ?_,
    fun s hs ↦ ⟨_, hgm.mpr ⟨hs, rfl⟩, fun X hX ↦ (hgm.mp hX).2⟩⟩, fun X hX ↦ ?_⟩,
    fun i hi ↦ mem_ran.mpr ⟨i, hgm.mpr ⟨hi, rfl⟩⟩, fun T hT ↦ ?_⟩
  · obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩
  · obtain ⟨s, hs⟩ := mem_ran.mp hX
    exact ⟨s, (hgm.mp hs).1, hs⟩
  · obtain ⟨s, hs⟩ := mem_ran.mp hT
    exact ⟨s, hgm.mp hs⟩

/-- One set splits each of countably many infinite sets. -/
private theorem exists_splits {D I : ZFSet.{u}} (hD : D ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) :
    ∃ a ∈ powersetIn N ZFSet.omega.{u}, ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ D) →
      Often (fun j ↦ j ∈ a ∧ ZFSet.pair i j ∈ D) ∧
      Often (fun j ↦ j ∉ a ∧ ZFSet.pair i j ∈ D) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ N := trans hw (zfNat_mem_omega 2)
  let K := ZFSet.prod I (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hww := prod_mem hw hw
  have hK : K ∈ N := prod_mem hI hww
  let T (i m b s : ZFSet.{u}) := ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ZFSet.pair i j ∈ D →
    ZFSet.pair j b ∉ s
  let W := ZFSet.sep (fun p ↦ ∃ i ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    ∃ s ∈ rndBinSeqs.{u}, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∃ k ∈ K,
      q = ZFSet.pair m b ∧ k = ZFSet.pair i q ∧ p = ZFSet.pair k s ∧ T i m b s)
    (ZFSet.prod K rndBinSeqs)
  have hW : W ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex 6
      (PureDelta0.bex 8 (PureDelta0.bex 10 ((PureDelta0.isPair 4 3 1).and
        ((PureDelta0.isPair 5 1 0).and ((PureDelta0.isPair 0 2 6).and
          (PureDelta0.ball 8 ((PureDelta0.mem 5 0).imp ((PureDelta0.pair_mem 6 0 13).imp
            (PureDelta0.pair_mem 0 4 3).not)))))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [I, ZFSet.omega, rndBinSeqs,
      ZFSet.prod ZFSet.omega ZFSet.omega, K, D] fun z hz ↦ ?_).of_iff fun p hp ↦ Iff.rfl)
        (prod_mem hK hB)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hWm {i m b s : ZFSet.{u}} (hi : i ∈ I) (hm : m ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u})
      (hs : s ∈ rndBinSeqs.{u}) : ZFSet.pair (ZFSet.pair i (ZFSet.pair m b)) s ∈ W ↔ T i m b s := by
    have h1 := ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩
    have h2 : ZFSet.pair i (ZFSet.pair m b) ∈ K := ZFSet.pair_mem_prod.mpr ⟨hi, h1⟩
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h2, hs⟩, i, hi, m, hm, b, hb,
      s, hs, _, h1, _, h2, rfl, rfl, rfl, h⟩⟩
    rintro ⟨-, i', -, m', -, b', -, s', -, q, -, k, -, rfl, rfl, hp, h⟩
    obtain ⟨hp₁, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, hp₂⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
    exact h
  obtain ⟨F, hF, hFi, hFs, -⟩ := exists_family hW hK hB
  have hKc : IsCountableIn N K := by
    have := hasInjectionIn_card_prod_self (M := N) hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h
    exact hasInjectionIn_trans hK (prod_mem hw hw) hw
      (hasInjectionIn_prod_map hI hww hw hw hc this) this
  let F' := ZFSet.sep IsNowhereDenseTree F
  have hF' : F' ∈ N := by
    have hraw := ((PureDelta0.subset.{u} 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 2
      ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := N) [rndBinSeqs] (by
      simp [hB])).of_iff fun p hp ↦ Iff.rfl) hF
  obtain ⟨x, hx, hxF⟩ := baire_avoid_countable_nwd hF' (hasInjectionIn_trans hF' hF hw
    (hasInjectionIn_of_subset hF' ZFSet.sep_subset) (hasInjectionIn_trans hF hK hw hFi hKc))
    fun T hT ↦ (ZFSet.mem_sep.mp hT).2
  have h2w : zfNat.{u} 2 ∈ ZFSet.omega := zfNat_mem_omega 2
  have hxf := (mem_funsIn hw h2).mp hx
  have key {i m b : ZFSet.{u}} (hi : i ∈ I) (ho : Often fun j ↦ ZFSet.pair i j ∈ D)
      (hm : m ∈ ZFSet.omega.{u}) (hb : b ∈ zfNat.{u} 2) :
      ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair i j ∈ D ∧ ZFSet.pair j b ∈ x := by
    have hbw := isOrdinal_omega.isTransitive _ h2w hb
    have hk : ZFSet.pair i (ZFSet.pair m b) ∈ K :=
      ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hm, hbw⟩⟩
    have hsm {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) :
        s ∈ sec W rndBinSeqs (ZFSet.pair i (ZFSet.pair m b)) ↔ T i m b s :=
      ZFSet.mem_sep.trans ((and_iff_right hs).trans (hWm hi hm hbw hs))
    have hnwd : IsNowhereDenseTree (sec W rndBinSeqs (ZFSet.pair i (ZFSet.pair m b))) := by
      refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
      have hds : dom s ∈ ZFSet.omega.{u} :=
        finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs)
      obtain ⟨j, hj, hmj, hjD⟩ := ho _ (omega_union hm hds)
      have hu : m ⊆ m ∪ dom s := fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)
      have hu' : dom s ⊆ m ∪ dom s := fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨t, ht, hst, hd, hfill⟩ := extend_const_mem_rndBinSeqs hs hb (n + 1)
      refine ⟨t, ht, hst, fun h ↦ (hsm ht).mp h _ hj (mem_of_subset_of_mem hm hj hu hmj) hjD
        (hfill _ (hd (zfNat_mem_iff.mpr n.lt_succ_self)) fun h ↦ ?_)⟩
      exact ZFSet.mem_asymm h (mem_of_subset_of_mem hds hj hu' hmj)
    have := hxF _ (ZFSet.mem_sep.mpr ⟨hFs _ hk, hnwd⟩)
    simp only [InTreeBody, not_forall] at this
    obtain ⟨s, hs, hsx, hns⟩ := this
    rw [hsm hs] at hns
    simp only [T, not_forall, not_not] at hns
    obtain ⟨j, hj, hmj, hjD, hjs⟩ := hns
    exact ⟨j, hj, hmj, hjD, hsx hjs⟩
  let a := ZFSet.sep (fun j ↦ ZFSet.pair j ∅ ∈ x) ZFSet.omega
  refine ⟨a, (mem_powersetIn hw).mpr ⟨?_, ZFSet.sep_subset⟩, fun i hi ho ↦
    ⟨fun m hm ↦ ?_, fun m hm ↦ ?_⟩⟩
  · exact sep_mem_of_definable (((PureDelta0.pair_mem 0 2 1).toDefinable1 (M := N) [x, ∅] (by
      simp [hxf.1, empty_mem N])).of_iff fun _ _ ↦ Iff.rfl) hw
  · obtain ⟨j, hj, hmj, hjD, hjx⟩ := key hi ho hm empty_mem_zfNat_two
    exact ⟨j, hj, hmj, ZFSet.mem_sep.mpr ⟨hj, hjx⟩, hjD⟩
  · obtain ⟨j, hj, hmj, hjD, hjx⟩ := key hi ho hm zfNat_one_mem_two
    refine ⟨j, hj, hmj, fun h ↦ empty_ne_zfNat_one ?_, hjD⟩
    exact (isFunction_of_isFunc hxf.2).2 _ _ _ (ZFSet.mem_sep.mp h).2 hjx

/-- A function with values in the subsets of `C` is coded by the relation of membership in its
values. -/
theorem exists_graph {I B C f : ZFSet.{u}} (hI : I ∈ N) (hC : C ∈ N) (hf : f ∈ N)
    (hff : ZFSet.IsFunc I B f) : ∃ D ∈ N, ∀ i j,
      ZFSet.pair i j ∈ D ↔ i ∈ I ∧ j ∈ C ∧ j ∈ apply f i := by
  have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5
    ((PureDelta0.isPair 2 1 3).and ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
  refine ⟨ZFSet.sep (fun p ↦ ∃ i ∈ I, ∃ j ∈ C, ∃ x ∈ ran f, p = ZFSet.pair i j ∧
    ZFSet.pair i x ∈ f ∧ j ∈ x) (ZFSet.prod I C), sep_mem_of_definable ((hraw.toDefinable1 (M := N)
      [I, C, f] (by simp [hI, hC, hf])).of_iff fun p hp ↦ Iff.rfl) (prod_mem hI hC), fun i j ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, hj, h⟩ ↦ ?_⟩
  · rintro ⟨-, i', hi, j', hj', x, -, hp, hx, hj⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) hx]
    exact ⟨hi, hj', hj⟩
  · have hx := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, i, hi, j, hj, _, mem_ran.mpr ⟨i, hx⟩, rfl, hx, h⟩

/-- The continuum hypothesis gives an eventually splitting sequence of length `ω₁`. -/
theorem exists_eventuallySplits (hCH : CHIn N) :
    ∃ A ∈ N, EventuallySplits N A (aleph1In N) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hQ := powersetIn_mem hw
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hQ h1 h0 hCH
  obtain ⟨D, hD, hDm⟩ := exists_graph h1 hw hg hgf
  have hraw := PureDelta0.ball.{u} 0 ((delta0_often 3 (PureDelta0.pair_mem 2 0 6)).imp
    ((delta0_often 3 ((PureDelta0.mem 0 4).and (PureDelta0.pair_mem 2 0 6))).and
      (delta0_often 3 ((PureDelta0.mem 0 4).not.and (PureDelta0.pair_mem 2 0 6)))))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun η a ↦ ∀ i ∈ η,
      Often (fun j ↦ ZFSet.pair i j ∈ D) → Often (fun j ↦ j ∈ a ∧ ZFSet.pair i j ∈ D) ∧
        Often (fun j ↦ j ∉ a ∧ ZFSet.pair i j ∈ D)) h1 hQ
    ((hraw.toDefinable2 (M := N) [ZFSet.omega, D] (by simp [hw, hD])).of_iff fun _ _ ↦ Iff.rfl)
    fun η hη ↦ exists_splits hD (trans h1 hη) (isCountableIn_of_mem_aleph1In hη)
  obtain ⟨A, hA, hAm⟩ := exists_graph h1 hw hf hff
  refine ⟨A, hA, fun x hx ho ↦ ?_⟩
  have hxw : x ∩ ZFSet.omega ∈ powersetIn N ZFSet.omega := by
    refine (mem_powersetIn hw).mpr ⟨?_, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    have : x ∩ ZFSet.omega = ZFSet.sep (· ∈ x) ZFSet.omega := by
      ext z
      rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
    rw [this]
    exact sep_mem_of_definable (((PureDelta0.mem 0 1).toDefinable1 (M := N) [x] (by
      simp [hx])).of_iff fun _ _ ↦ Iff.rfl) hw
  obtain ⟨ξ, hξ, hξx⟩ := hgs _ hxw
  have hgx := apply_eq_of_mem (isFunction_of_isFunc hgf) hξx
  have hrow (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : ZFSet.pair ξ j ∈ D ↔ j ∈ x := by
    rw [hDm, hgx, ZFSet.mem_inter, and_iff_left hj, and_iff_right hξ, and_iff_right hj]
  refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
  obtain ⟨h3, h4⟩ := hfs η hη ξ hlt (ho.mono fun j hj ↦ (hrow j hj).mpr)
  exact ⟨h3.mono fun j hj h ↦ ⟨(hAm η j).mpr ⟨hη, hj, h.1⟩, (hrow j hj).mp h.2⟩,
    h4.mono fun j hj h ↦ ⟨fun h' ↦ h.1 ((hAm η j).mp h').2.2, (hrow j hj).mp h.2⟩⟩

/-- One index serves for countably many sets. -/
theorem exists_uniform_index {A I W : ZFSet.{u}}
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N)
    (h : ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ W) → ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ξ ∈ η → Cuts A η fun j ↦ ZFSet.pair i j ∈ W) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Cuts A η fun j ↦ ZFSet.pair i j ∈ W := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hraw := (delta0_often 2 (PureDelta0.pair_mem.{u} 2 0 7)).imp (PureDelta0.ball 3
    ((PureDelta0.mem 2 0).imp ((delta0_often 3 ((PureDelta0.pair_mem 2 0 7).and
      (PureDelta0.pair_mem 3 0 8))).and (delta0_often 3 ((PureDelta0.pair_mem 2 0 7).not.and
        (PureDelta0.pair_mem 3 0 8))))))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun i ξ ↦
      Often (fun j ↦ ZFSet.pair i j ∈ W) → ∀ η ∈ aleph1In N, ξ ∈ η →
        Cuts A η fun j ↦ ZFSet.pair i j ∈ W) hI h1
    ((hraw.toDefinable2 (M := N) [ZFSet.omega, aleph1In N, A, W] (by
      simp [hw, h1, hA, hW])).of_iff fun _ _ ↦ Iff.rfl) fun i hi ↦ by
      by_cases ho : Often fun j ↦ ZFSet.pair i j ∈ W
      · obtain ⟨ξ, hξ, hs⟩ := h i hi ho
        exact ⟨ξ, hξ, fun _ ↦ hs⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (ho h).elim⟩
  have hr : ran f ∈ N := ran_mem hf
  have hfr : ran f ⊆ aleph1In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hr hfr
    (hasInjectionIn_trans hr hI hw (hasInjectionIn_of_hasSurjectionIn hr hI ⟨f, hf,
      ⟨fun p hp ↦ by
        obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩, hff.2⟩, fun X hX ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hX
        exact ⟨s, (ZFSet.pair_mem_prod.mp (hff.1 hs)).1, hs⟩⟩) hc)
  refine ⟨β, hβ, fun η hη hlt i hi ho ↦ hfs i hi ho η hη ?_⟩
  exact (isOrdinal_aleph1In.mem hη).isTransitive _ hlt (hb _ (mem_ran.mpr ⟨i,
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)⟩))

/-- An eventually splitting sequence splits countably many sets of the model from one index on. -/
theorem EventuallySplits.sections {A I W : ZFSet.{u}} (h : EventuallySplits N A (aleph1In N))
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Cuts A η fun j ↦ ZFSet.pair i j ∈ W := by
  refine exists_uniform_index hA hI hc hW fun i hi ho ↦ ?_
  have hr {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
      j ∈ sec W ZFSet.omega i ↔ ZFSet.pair i j ∈ W :=
    ZFSet.mem_sep.trans (and_iff_right hj)
  obtain ⟨ξ, hξ, hs⟩ := h _ (sec_mem hW omega_mem (trans hI hi))
    (ho.mono fun j hj ↦ (hr hj).mpr)
  exact ⟨ξ, hξ, fun η hη hlt ↦ (hs η hη hlt).congr fun j hj ↦ hr hj⟩

end Hechler

end TopologyByExample.Forcing
