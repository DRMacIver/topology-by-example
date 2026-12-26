/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.OstaszewskiModels.TreePoset
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.RandomTreeIteration.Narrow
import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.OstaszewskiModels.TreePoset

/-!
# Tame posets

The poset which adds an antichain to a tree without uncountable chains is ccc and tame. A ccc poset
with a clustered colouring is tame.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration Narrow

variable {N : Set ZFSet.{u}} [TransitiveModel N] {E Φ S R e a b U V : ZFSet.{u}}

/-- Finitely many members of a family closed under intersections contain a common member. -/
private theorem exists_inter {𝒰 T : ZFSet.{u}} (hT : T ∈ 𝒰)
    (hi : ∀ A ∈ 𝒰, ∀ B ∈ 𝒰, A ∩ B ∈ 𝒰) {F : Set ZFSet.{u}} (hF : F.Finite)
    {s : ZFSet.{u} → ZFSet.{u}} (hs : ∀ x ∈ F, s x ∈ 𝒰) :
    ∃ X ∈ 𝒰, X ⊆ T ∧ ∀ x ∈ F, X ⊆ s x := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨T, hT, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert a F _ _ ih =>
    obtain ⟨X, hX, hXT, h⟩ := ih fun x hx ↦ hs x (.inr hx)
    refine ⟨_, hi X hX _ (hs a (.inl rfl)), fun x hx ↦ hXT (ZFSet.mem_inter.mp hx).1,
      fun x hx i hi ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hi
    rcases hx with rfl | hx
    exacts [h₂, h x hx h₁]

/-! ### Reduction to countable sets -/

/-- In a ccc poset every predense set has a countable predense subset. -/
private theorem exists_countable_predense {W : ZFSet.{u}} (P : ForcingPoset N) (hP : P.P = W)
    (hR : P.le = R) (hccc : HasCCC N P) {Q : ZFSet.{u}} (hQ : Q ∈ N) (hQW : Q ⊆ W)
    (hp : ∀ ζ ∈ W, ∃ η ∈ Q, Meet W R ζ η) :
    ∃ Q₀ ∈ N, Q₀ ⊆ Q ∧ IsCountableIn N Q₀ ∧ ∀ ζ ∈ W, ∃ η ∈ Q₀, Meet W R ζ η := by
  subst hP hR
  have hPN := P.P_mem
  have hlN := P.le_mem
  let D := ZFSet.sep (fun p ↦ ∃ q ∈ Q, ZFSet.pair p q ∈ P.le) P.P
  have hD : D ∈ N := sep_mem' hPN (by definable_terms)
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨hAN, hAa⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N)
    (P := fun p q ↦ ZFSet.pair p q ∈ P.le) hAN hQ (by unfold Definable2; definable_terms)
      fun p hp ↦ (ZFSet.mem_sep.mp (hAD hp)).2
  have hfi := isFunction_of_isFunc hff
  have hfr {p : ZFSet.{u}} (hp : p ∈ A) : apply f p ∈ ran f :=
    mem_ran.mpr ⟨p, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hp)⟩
  refine ⟨ran f, ran_mem hf, fun q hq ↦ ?_, ?_, fun ζ hζ ↦ ?_⟩
  · obtain ⟨p, hp⟩ := mem_ran.mp hq
    exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  · refine isCountableIn_of_hasSurjectionIn (ran_mem hf) hAN ?_ (hccc A hAN hAa)
    refine ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun q hq ↦ ?_⟩
    · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
    · obtain ⟨p, hp⟩ := mem_ran.mp hq
      exact ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩
  · obtain ⟨q, hq, c, hc, h₁, h₂⟩ := hp ζ hζ
    obtain ⟨p, hp, d, hd, h₃, h₄⟩ := hAm c (ZFSet.mem_sep.mpr ⟨hc, q, hq, h₂⟩)
    exact ⟨_, hfr hp, d, hd, P.le_trans h₃ h₁, P.le_trans h₄ (hfs p hp)⟩

/-- For a ccc poset it is enough to consider countable predense sets. -/
private theorem tame_of_countable {W : ZFSet.{u}} (P : ForcingPoset N) (hP : P.P = W)
    (hR : P.le = R) (hccc : HasCCC N P) {A : ZFSet.{u}} (hA : A ∈ N)
    (hrow : ∀ ζ ∈ W, ∃ y ∈ Φ, ∀ x ∈ W, ZFSet.pair ζ x ∈ A → x ∈ y)
    (h : ∀ Q ∈ N, Q ⊆ W → IsCountableIn N Q → (∀ ζ ∈ W, ∃ η ∈ Q, Meet W R ζ η) → ∀ y ∈ Φ,
      ∃ u ∈ Φ, u ⊆ Q ∧ ∃ β ∈ W, ∀ ζ ∈ W, Small W A β y ζ → ∃ η ∈ u, Meet W R ζ η) :
    Tame N W Φ R := by
  refine ⟨A, hA, hrow, fun Q hQ hQW hp y hy ↦ ?_⟩
  obtain ⟨Q₀, hQ₀, hs, hc, hp⟩ := exists_countable_predense P hP hR hccc hQ hQW hp
  obtain ⟨u, hu, huQ, h⟩ := h Q₀ hQ₀ (hs.trans hQW) hc hp y hy
  exact ⟨u, hu, huQ.trans hs, h⟩

/-- If finitely many members of a countable predense set never suffice for the conditions of a
definable class, then there is a sequence of such conditions, and the condition with index `j` is
incompatible with the first `j` terms of an enumeration of the predense set. -/
private theorem exists_bad_sequence (hΦ : IsFins (aleph1In N) Φ) (hR : R ∈ N)
    {Q : ZFSet.{u}} (hQ : Q ∈ N) (hQW : Q ⊆ aleph1In N) (hQc : IsCountableIn N Q)
    (hp : ∀ ζ ∈ aleph1In N, ∃ η ∈ Q, Meet (aleph1In N) R ζ η) {C : ZFSet.{u}} (hC : C ∈ N)
    (hno : ∀ u ∈ Φ, u ⊆ Q → ∃ ζ ∈ aleph1In N, ζ ∈ C ∧ ∀ η ∈ u, ¬ Meet (aleph1In N) R ζ η) :
    ∃ z ∈ N, ZFSet.IsFunc ZFSet.omega (aleph1In N) z ∧ (∀ j ∈ ZFSet.omega, apply z j ∈ C) ∧
      ∀ q ∈ Q, ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, m ∈ j →
        ¬ Meet (aleph1In N) R (apply z j) q := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  obtain ⟨q₀, hq₀, -⟩ := hp ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hQ hw hq₀ hQc
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable (M := N)
    (P := fun j ζ ↦ ζ ∈ C ∧ ∀ m ∈ j, ∀ q ∈ Q, ZFSet.pair m q ∈ g → ¬ Meet (aleph1In N) R ζ q)
    hw hW (by unfold Definable2 Meet; definable_terms) fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨u, hu, huS⟩ := hΦ.exists_eq (S := {q | ∃ m < j, ZFSet.pair (zfNat.{u} m) q ∈ g})
        (((Finset.range j).finite_toSet.image fun m : ℕ ↦ apply g (zfNat.{u} m)).subset (by
          rintro q ⟨m, hm, h⟩
          exact ⟨m, by simpa using hm, apply_eq_of_mem hgi h⟩))
        (by rintro q ⟨m, -, h⟩; exact hQW (ZFSet.pair_mem_prod.mp (hgf.1 h)).2)
      obtain ⟨ζ, hζ, hζC, h⟩ := hno u hu fun q hq ↦ by
        obtain ⟨m, -, h⟩ := (huS q).mp hq
        exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
      refine ⟨ζ, hζ, hζC, fun m hm q _ hmq ↦ h q ((huS q).mpr ?_)⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hm)
      exact ⟨m, zfNat_mem_iff.mp hm, hmq⟩
  refine ⟨z, hz, hzf, fun j hj ↦ (hzs j hj).1, fun q hq ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hgs q hq
  exact ⟨m, hm, fun j hj hmj ↦ (hzs j hj).2 m hmj q hq h⟩

/-! ### Clustered colourings -/

/-- A ccc poset with a clustered colouring is tame. -/
theorem tame_of_clustered (hΦ : IsFins (aleph1In N) Φ) (P : ForcingPoset N)
    (hP : P.P = aleph1In N) (hR : P.le = R) (hccc : HasCCC N P) {c : ZFSet.{u}} (hc : c ∈ N)
    (h : Clustered N (aleph1In N) R c) : Tame N (aleph1In N) Φ R := by
  classical
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hRN : R ∈ N := hR ▸ P.le_mem
  have hci := isFunction_of_isFunc h.func
  refine tame_of_countable P hP hR hccc hc (fun ζ hζ ↦ ?_) fun Q hQ hQW hQc hp y hy ↦ ?_
  · obtain ⟨n, hn, hu⟩ := h.func.2 ζ hζ
    obtain ⟨y, hy, hyS⟩ := hΦ.exists_eq (Set.finite_singleton n) (by
      rintro _ rfl
      exact omega_subset_aleph1In (ZFSet.pair_mem_prod.mp (h.func.1 hn)).2)
    exact ⟨y, hy, fun x _ hx ↦ (hyS x).mpr (hu x hx)⟩
  -- one colour
  have key (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : ∃ u ∈ Φ, u ⊆ Q ∧
      ∀ ζ ∈ aleph1In N, ZFSet.pair ζ n ∈ c → ∃ η ∈ u, Meet (aleph1In N) R ζ η := by
    by_contra! hno
    have hnN := trans hw hn
    obtain ⟨z, hz, hzf, hzC, hzq⟩ := exists_bad_sequence hΦ hRN hQ hQW hQc hp
      (C := ZFSet.sep (fun ζ ↦ ZFSet.pair ζ n ∈ c) (aleph1In N))
      (sep_mem' hW (by definable_terms)) fun u hu huQ ↦ by
        obtain ⟨ζ, hζ, h₁, h₂⟩ := hno u hu huQ
        exact ⟨ζ, hζ, ZFSet.mem_sep.mpr ⟨hζ, h₁⟩, h₂⟩
    obtain ⟨h0, h0c⟩ := ZFSet.mem_sep.mp (hzC ∅ ZFSet.omega_zero)
    obtain ⟨q, hq, -, hqc⟩ := h.cluster z hz hzf n hn _ h0 h0c fun j hj ↦
      (ZFSet.mem_sep.mp (hzC j hj)).2
    obtain ⟨η, hη, q', hq', h₁, h₂⟩ := hp q hq
    obtain ⟨m, hm, hbad⟩ := hzq η hη
    obtain ⟨j, hj, hmj, ρ, hρ, h₃, h₄⟩ := hqc q' hq' h₁ _ (ZFSet.omega_succ hm)
    exact hbad j hj (hmj (ZFSet.mem_insert m m)) ⟨ρ, hρ, h₄, by
      subst hR
      exact P.le_trans h₃ h₂⟩
  choose! f hf hfQ hfm using key
  have hyf := ((hΦ y).mp hy).2
  obtain ⟨u, hu, huS⟩ := hΦ.exists_eq
    (S := ⋃ n ∈ {n ∈ {n | n ∈ y} | n ∈ ZFSet.omega}, {x | x ∈ f n})
    ((hyf.subset (Set.sep_subset _ _)).biUnion fun n hn ↦
      ((hΦ _).mp (hf n hn.2)).2) fun x hx ↦ by
      obtain ⟨n, hn, hx⟩ := Set.mem_iUnion₂.mp hx
      exact hQW (hfQ n hn.2 hx)
  refine ⟨u, hu, fun x hx ↦ ?_, ZFSet.omega, omega_mem_aleph1In, fun ζ hζ hs ↦ ?_⟩
  · obtain ⟨n, hn, hx⟩ := Set.mem_iUnion₂.mp ((huS x).mp hx)
    exact hfQ n hn.2 hx
  · obtain ⟨n, hn, -⟩ := h.func.2 ζ hζ
    have hnw := (ZFSet.pair_mem_prod.mp (h.func.1 hn)).2
    have hny := hs n (omega_subset_aleph1In hnw) hn (.inl hnw)
    obtain ⟨η, hη, hm⟩ := hfm n hnw ζ hζ hn
    exact ⟨η, (huS η).mpr (Set.mem_iUnion₂.mpr ⟨n, ⟨hny, hnw⟩, hη⟩), hm⟩

/-! ### The poset of a tree -/

namespace IsTreeCopy

variable (h : IsTreeCopy N ZFSet.omega (aleph1In N) E Φ S R e)
include h

/-- The coordinates of the conditions are given by two relations in the model. -/
theorem exists_tables (hS : S ∈ N) (hEN : E ∈ N) (hΦN : Φ ∈ N) (he : e ∈ N) :
    ∃ T₁ ∈ N, ∃ T₂ ∈ N, ∀ ζ ∈ aleph1In N, ∀ a ∈ Φ, ∀ U ∈ N,
      TreeCond ZFSet.omega (aleph1In N) E Φ S a U → ZFSet.pair ζ (ZFSet.pair a U) ∈ e →
        ∀ x ∈ aleph1In N, (ZFSet.pair ζ x ∈ T₁ ↔ x ∈ a) ∧ (ZFSet.pair ζ x ∈ T₂ ↔ x ∈ U) := by
  have hW := aleph1In_mem (M := N)
  refine ⟨ZFSet.pairSep (fun ζ x ↦ ∃ a ∈ Φ, ∃ U ∈ N, TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧
      ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧ x ∈ a) (aleph1In N) (aleph1In N), pairSep_mem (by
        unfold Definable2 TreeCond Width Fits Comp
        definable_terms) hW hW,
    ZFSet.pairSep (fun ζ x ↦ ∃ a ∈ Φ, ∃ U ∈ N, TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧
      ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧ x ∈ U) (aleph1In N) (aleph1In N), pairSep_mem (by
        unfold Definable2 TreeCond Width Fits Comp
        definable_terms) hW hW, fun ζ hζ a ha U hU hc hζe x hx ↦ ⟨?_, ?_⟩⟩
  · refine Filling.pair_mem_pairSep.trans ⟨?_, fun hxa ↦ ⟨hζ, hx, a, ha, U, hU, hc, hζe, hxa⟩⟩
    rintro ⟨-, -, b, hb, V, hV, hc', h', hxb⟩
    exact (h.unique hζ ha hb hU hV hc hc' hζe h').1 ▸ hxb
  · refine Filling.pair_mem_pairSep.trans ⟨?_, fun hxa ↦ ⟨hζ, hx, a, ha, U, hU, hc, hζe, hxa⟩⟩
    rintro ⟨-, -, b, hb, V, hV, hc', h', hxb⟩
    exact (h.unique hζ ha hb hU hV hc hc' hζe h').2 ▸ hxb

/-- The poset of a tree is ccc. -/
theorem hasCCC (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) (hEN : E ∈ N)
    (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E) (hΦN : Φ ∈ N)
    (hΦ : IsFins (aleph1In N) Φ) (he : e ∈ N) (P : ForcingPoset N) (hP : P.P = aleph1In N)
    (hR : P.le = R) : HasCCC N P := by
  intro A hA hAa
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hAW : A ⊆ aleph1In N := hP ▸ hAa.1
  by_contra hnc
  have hu : ∀ β ∈ aleph1In N, ∃ ζ ∈ A, β ∈ ζ := by
    by_contra! hno
    obtain ⟨β, hβ, hno⟩ := hno
    refine hnc (isCountableIn_of_subset hA (TransitiveModel.trans hW (succ_mem_aleph1 hβ))
      (fun ζ hζ ↦ ?_) (isCountableIn_of_mem_aleph1In (succ_mem_aleph1 hβ)))
    rcases (hWo.mem (hAW hζ)).mem_trichotomous (hWo.mem hβ) with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert_iff.mpr (.inl h), (hno ζ hζ h).elim]
  obtain ⟨T₁, hT₁, T₂, hT₂, hT₁₂⟩ := h.exists_tables hS hEN hΦN he
  -- the width can be fixed
  obtain ⟨k, hk, hku⟩ := exists_unbounded_piece (N := N) hw isCountableIn_omega hA
    (R := fun k ζ ↦ ∃ a ∈ Φ, ∃ U ∈ N, TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧
      ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧ Width E Φ S k U) (by
        unfold Definable2 TreeCond Width Fits Comp
        definable_terms) hu hAW fun ζ hζ ↦ by
      obtain ⟨a, ha, U, hU, hc, h'⟩ := h.total ζ (hAW hζ)
      obtain ⟨k, hk, hkU⟩ := hc.2.1
      exact ⟨k, hk, a, ha, U, hU, hc, h', hkU⟩
  have hkN := TransitiveModel.trans hw hk
  let J₁ := ZFSet.sep (fun ζ ↦ ∃ a ∈ Φ, ∃ U ∈ N, TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧
    ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧ Width E Φ S k U) A
  have hJ₁ : J₁ ∈ N := by
    refine sep_mem' hA ?_
    unfold TreeCond Width Fits Comp
    definable_terms
  obtain ⟨J, hJ, hJJ, hJu, y, hy, hyJ, hyt⟩ := exists_root hT₁ hJ₁
    (ZFSet.sep_subset.trans hAW) (fun β hβ ↦ by
      obtain ⟨ζ, hζ, h', hβζ⟩ := hku β hβ
      exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, h'⟩, hβζ⟩) hΦ hΦN fun ζ hζ ↦ by
        obtain ⟨hζA, a, ha, U, hU, hc, h', -⟩ := ZFSet.mem_sep.mp hζ
        exact ⟨a, ha, fun x hx h'' ↦ (hT₁₂ ζ (hAW hζA) a ha U hU hc h' x hx).1.mp h''⟩
  have hJA : J ⊆ A := hJJ.trans ZFSet.sep_subset
  have hJW : J ⊆ aleph1In N := hJA.trans hAW
  obtain ⟨𝒱, h𝒱, hJ𝒱⟩ := exists_isUniformUltrafilterIn hJu hJ hJW
  -- the limit of the second coordinates
  let s (x : ZFSet.{u}) := ZFSet.sep (fun ζ ↦ ZFSet.pair ζ x ∈ T₂) (aleph1In N)
  have hsN {x : ZFSet.{u}} (hx : x ∈ aleph1In N) : s x ∈ N := by
    have := TransitiveModel.trans hW hx
    exact sep_mem' hW (by definable_terms)
  let L := ZFSet.sep (fun x ↦ s x ∈ 𝒱) (aleph1In N)
  have hL : L ∈ N := by
    have h𝒱N := h𝒱.mem
    have : L = ZFSet.sep (fun x ↦ ∃ X ∈ 𝒱, ∀ ζ ∈ aleph1In N, ζ ∈ X ↔ ZFSet.pair ζ x ∈ T₂)
        (aleph1In N) := by
      ext x
      refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun hx ↦ ?_) ZFSet.mem_sep.symm)
      refine ⟨fun h ↦ ⟨_, h, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩, ?_⟩
      rintro ⟨X, hX, hXj⟩
      have : s x = X := ZFSet.ext fun j ↦ ZFSet.mem_sep.trans
        ⟨fun h ↦ (hXj j h.1).mpr h.2, fun h ↦ ⟨h𝒱.subset X hX h, (hXj j (h𝒱.subset X hX h)).mp h⟩⟩
      exact this ▸ hX
    rw [this]
    exact sep_mem' hW (by definable_terms)
  have hdata {ζ : ZFSet.{u}} (hζ : ζ ∈ J) : ∃ a ∈ Φ, ∃ U ∈ N,
      TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧ ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧
        Width E Φ S k U := (ZFSet.mem_sep.mp (hJJ hζ)).2
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨β₀, hβ₀, hLβ⟩ := hT.exists_bound hS hE hΦ k L hL ZFSet.sep_subset (.of_limit
    fun y' hy' hyL ↦ by
      obtain ⟨X, hX, hXJ, hXs⟩ := exists_inter hJ𝒱 h𝒱.inter ((hΦ y').mp hy').2 (s := s)
        fun x hx ↦ (ZFSet.mem_sep.mp (hyL hx)).2
      obtain ⟨ζ, hζ, -⟩ := h𝒱.unbounded X hX ∅ (omega_subset_aleph1In ZFSet.omega_zero)
      obtain ⟨a, ha, U, hU, hc, h', hkU⟩ := hdata (hXJ hζ)
      exact ⟨U, fun x hx ↦ (hT₁₂ ζ (hJW (hXJ hζ)) a ha U hU hc h' x
        (((hΦ y').mp hy').1 hx)).2.mp (ZFSet.mem_sep.mp (hXs x hx hζ)).2, hkU⟩)
  obtain ⟨γ₀, hγ₀, hγ₀'⟩ := hyt β₀ hβ₀
  obtain ⟨ζ, hζ, hγζ⟩ := hJu γ₀ hγ₀
  have hζW := hJW hζ
  obtain ⟨a, ha, U, hU, hc, hζe, hkU⟩ := hdata hζ
  have haW := ((hΦ a).mp ha).1
  obtain ⟨β₁, hβ₁, hUβ⟩ := hT.exists_bound hS hE hΦ k U hU hc.1 hkU
  obtain ⟨γ₁, hγ₁, hγ₁'⟩ := hyt β₁ hβ₁
  obtain ⟨X, hX, hXJ, hXs⟩ := exists_inter hJ𝒱 h𝒱.inter (F := {x | x ∈ a ∧ x ∉ y})
    (((hΦ a).mp ha).2.subset fun x h ↦ h.1) (s := fun x ↦ aleph1In N \ s x) fun x hx ↦ by
      refine (h𝒱.ultra _ (hsN (haW hx.1)) ZFSet.sep_subset).resolve_left fun hs ↦ hx.2 ?_
      exact hγ₀' ζ hζ hγζ x (hLβ (ZFSet.mem_sep.mpr ⟨haW hx.1, hs⟩))
        ((hT₁₂ ζ hζW a ha U hU hc hζe x (haW hx.1)).1.mpr hx.1)
  obtain ⟨η, hη, h₁, h₂⟩ : ∃ η ∈ X, γ₁ ∈ η ∧ ζ ∈ η := by
    rcases (hWo.mem hγ₁).mem_trichotomous (hWo.mem hζW) with h' | rfl | h'
    · obtain ⟨η, hη, h⟩ := h𝒱.unbounded X hX ζ hζW
      exact ⟨η, hη, (hWo.mem (hJW (hXJ hη))).isTransitive.mem_trans h' h, h⟩
    · obtain ⟨η, hη, h⟩ := h𝒱.unbounded X hX _ hζW
      exact ⟨η, hη, h, h⟩
    · obtain ⟨η, hη, h⟩ := h𝒱.unbounded X hX γ₁ hγ₁
      exact ⟨η, hη, h, (hWo.mem (hJW (hXJ hη))).isTransitive.mem_trans h' h⟩
  have hηJ := hXJ hη
  have hηW := hJW hηJ
  obtain ⟨b, hb, V, hV, hc', hηe, -⟩ := hdata hηJ
  have hbW := ((hΦ b).mp hb).1
  have hyb {x : ZFSet.{u}} (hx : x ∈ y) : x ∈ b :=
    (hT₁₂ η hηW b hb V hV hc' hηe x (((hΦ y).mp hy).1 hx)).1.mp (hyJ η hηJ x hx)
  have hya {x : ZFSet.{u}} (hx : x ∈ y) : x ∈ a :=
    (hT₁₂ ζ hζW a ha U hU hc hζe x (((hΦ y).mp hy).1 hx)).1.mp (hyJ ζ hζ x hx)
  obtain ⟨c, hcW, h₃, h₄⟩ := (h.meet_iff hE hΦ hζW hηW ha hb hU hV hc hc' hζe hηe).mpr
    ⟨fun x hx hxV ↦ by
      by_cases hxy : x ∈ y
      · exact hc'.2.2.2 x (hyb hxy) hxV
      · exact (ZFSet.mem_sdiff.mp (hXs x ⟨hx, hxy⟩ hη)).2 (ZFSet.mem_sep.mpr ⟨hηW,
          (hT₁₂ η hηW b hb V hV hc' hηe x (haW hx)).2.mpr hxV⟩), fun x hx hxU ↦ by
      have hxy := hγ₁' η hηJ h₁ x (hUβ hxU)
        ((hT₁₂ η hηW b hb V hV hc' hηe x (hbW hx)).1.mpr hx)
      exact hc.2.2.2 x (hya hxy) hxU⟩
  exact hAa.2 ζ (hJA hζ) η (hJA hηJ) (fun h ↦ ZFSet.mem_irrefl _ (h ▸ h₂))
    ⟨c, hP.symm ▸ hcW, (hR.symm ▸ h₃ : ZFSet.pair c ζ ∈ P.le),
      (hR.symm ▸ h₄ : ZFSet.pair c η ∈ P.le)⟩

/-- **The poset of a tree is tame.** -/
theorem tame (hCH : CHIn N) (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) (hEN : E ∈ N)
    (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E) (hΦN : Φ ∈ N)
    (hΦ : IsFins (aleph1In N) Φ) (he : e ∈ N) (P : ForcingPoset N) (hP : P.P = aleph1In N)
    (hR : P.le = R) : Tame N (aleph1In N) Φ R := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hRN : R ∈ N := hR ▸ P.le_mem
  obtain ⟨T₁, hT₁, T₂, hT₂, hT₁₂⟩ := h.exists_tables hS hEN hΦN he
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun ζ k ↦
    ∃ a ∈ Φ, ∃ U ∈ N, TreeCond ZFSet.omega (aleph1In N) E Φ S a U ∧
      ZFSet.pair ζ (ZFSet.pair a U) ∈ e ∧ Width E Φ S k U) hW hw (by
        unfold Definable2 TreeCond Width Fits Comp
        definable_terms) fun ζ hζ ↦ by
      obtain ⟨a, ha, U, hU, hc, h'⟩ := h.total ζ hζ
      obtain ⟨k, hk, hkU⟩ := hc.2.1
      exact ⟨k, hk, a, ha, U, hU, hc, h', hkU⟩
  have hfi := isFunction_of_isFunc hff
  have hfp {ζ : ZFSet.{u}} (hζ : ζ ∈ aleph1In N) : ZFSet.pair ζ (apply f ζ) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hζ)
  let A := ZFSet.pairSep (fun ζ x ↦ ZFSet.pair ζ x ∈ T₁ ∨ ZFSet.pair ζ x ∈ f) (aleph1In N)
    (aleph1In N)
  have hA : A ∈ N := pairSep_mem (by unfold Definable2; definable_terms) hW hW
  have hAm {ζ x : ZFSet.{u}} (hζ : ζ ∈ aleph1In N) (hx : x ∈ aleph1In N) :
      ZFSet.pair ζ x ∈ A ↔ ZFSet.pair ζ x ∈ T₁ ∨ ZFSet.pair ζ x ∈ f :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hζ, hx, h⟩⟩
  refine tame_of_countable P hP hR (h.hasCCC hS hT hEN hE hΦN hΦ he P hP hR) hA (fun ζ hζ ↦ ?_)
    fun Q hQ hQW hQc hp y hy ↦ ?_
  · obtain ⟨a, ha, U, hU, hc, hζe⟩ := h.total ζ hζ
    obtain ⟨haW, haf⟩ := (hΦ a).mp ha
    obtain ⟨y, hy, hyS⟩ := hΦ.exists_eq (haf.insert (apply f ζ)) (by
      rintro x (rfl | hx)
      exacts [omega_subset_aleph1In (ZFSet.pair_mem_prod.mp (hff.1 (hfp hζ))).2, haW hx])
    refine ⟨y, hy, fun x hx hζx ↦ (hyS x).mpr (((hAm hζ hx).mp hζx).symm.imp (fun h ↦
      (apply_eq_of_mem hfi h).symm) (hT₁₂ ζ hζ a ha U hU hc hζe x hx).1.mp)⟩
  obtain ⟨hyW, hyf⟩ := (hΦ y).mp hy
  -- a bound for the second coordinates
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound (N := N) hQ hQc (R := fun q γ ↦
    ∀ x ∈ aleph1In N, ZFSet.pair q x ∈ T₂ → x ∈ γ) (by unfold Definable2; definable_terms)
      fun q hq ↦ by
        obtain ⟨a, ha, U, hU, hc, hqe⟩ := h.total q (hQW hq)
        obtain ⟨k, hk, hkU⟩ := hc.2.1
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨β, hβ, h'⟩ := hT.exists_bound hS hE hΦ k U hU hc.1 hkU
        exact ⟨β, hβ, fun x hx hqx ↦ h' ((hT₁₂ q (hQW hq) a ha U hU hc hqe x hx).2.mp hqx)⟩
  obtain ⟨β, hβ, hαβ, hωβ⟩ : ∃ β ∈ aleph1In N, α ⊆ β ∧ ZFSet.omega ⊆ β := by
    rcases (hWo.mem hα).mem_trichotomous (hWo.mem omega_mem_aleph1In) with h | rfl | h
    exacts [⟨_, omega_mem_aleph1In, isOrdinal_omega.isTransitive _ h, fun _ h ↦ h⟩,
      ⟨_, hα, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨α, hα, fun _ h ↦ h, (hWo.mem hα).isTransitive _ h⟩]
  by_contra! hno
  have hβN := TransitiveModel.trans hW hβ
  have hyN := TransitiveModel.trans hΦN hy
  obtain ⟨z, hz, hzf, hzC, hzq⟩ := exists_bad_sequence hΦ hRN hQ hQW hQc hp
    (C := ZFSet.sep (fun ζ ↦ Small (aleph1In N) A β y ζ) (aleph1In N))
    (sep_mem' hW (by unfold Small; definable_terms)) fun u hu huQ ↦ by
      obtain ⟨ζ, hζ, h₁, h₂⟩ := hno u hu huQ β hβ
      exact ⟨ζ, hζ, ZFSet.mem_sep.mpr ⟨hζ, h₁⟩, h₂⟩
  have hzi := isFunction_of_isFunc hzf
  have hzW {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) := (ZFSet.mem_sep.mp (hzC j hj)).1
  have hzs {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) := (ZFSet.mem_sep.mp (hzC j hj)).2
  have hzp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply z j) ∈ z :=
    pair_apply_mem hzi ((dom_eq_of_isFunc hzf).symm ▸ hj)
  obtain ⟨𝒰, h𝒰, hU1, hU2, hU3, hU4, hU5⟩ := b3_exists_nonprincipal_ultrafilter_of_ch hCH
  -- the indices whose conditions have `x` in the first or second coordinate
  let s (T x : ZFSet.{u}) := ZFSet.sep (fun j ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair j ζ ∈ z ∧
    ZFSet.pair ζ x ∈ T) ZFSet.omega
  have hs {T x j : ZFSet.{u}} : j ∈ s T x ↔ j ∈ ZFSet.omega ∧ ZFSet.pair (apply z j) x ∈ T := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hj ↦ ⟨?_, fun h ↦ ⟨_, hzW hj, hzp hj, h⟩⟩)
    rintro ⟨ζ, -, h1, h2⟩
    rwa [apply_eq_of_mem hzi h1]
  have hsN {T x : ZFSet.{u}} (hT : T ∈ N) (hx : x ∈ N) : s T x ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨sep_mem' hw (by definable_terms), ZFSet.sep_subset⟩
  have hco {T x : ZFSet.{u}} (hT : T ∈ N) (hx : x ∈ N) (h : s T x ∉ 𝒰) :
      ZFSet.omega \ s T x ∈ 𝒰 := (hU5 _ (hsN hT hx)).resolve_left h
  let L := ZFSet.sep (fun x ↦ s T₂ x ∈ 𝒰) (aleph1In N)
  have hL : L ∈ N := by
    have : L = ZFSet.sep (fun x ↦ ∃ X ∈ 𝒰, ∀ j ∈ ZFSet.omega.{u}, j ∈ X ↔
        ∃ ζ ∈ aleph1In N, ZFSet.pair j ζ ∈ z ∧ ZFSet.pair ζ x ∈ T₂) (aleph1In N) := by
      ext x
      refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun hx ↦ ?_) ZFSet.mem_sep.symm)
      refine ⟨fun h ↦ ⟨_, h, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩, ?_⟩
      rintro ⟨X, hX, hXj⟩
      have hXω := ((mem_powersetIn hw).mp (hU1 hX)).2
      have : s T₂ x = X := ZFSet.ext fun j ↦ ZFSet.mem_sep.trans
        ⟨fun h ↦ (hXj j h.1).mpr h.2, fun h ↦ ⟨hXω h, (hXj j (hXω h)).mp h⟩⟩
      exact this ▸ hX
    rw [this]
    exact sep_mem' hW (by definable_terms)
  obtain ⟨r, hr, hrS⟩ := hΦ.exists_eq (S := {x | x ∈ y ∧ s T₁ x ∈ 𝒰}) (hyf.subset fun x h ↦ h.1)
    fun x hx ↦ hyW hx.1
  obtain ⟨K, hK⟩ : ∃ K : ℕ, ∀ n : ℕ, zfNat.{u} n ∈ y → n ≤ K := by
    obtain ⟨K, hK⟩ := (hyf.preimage (f := zfNat.{u}) zfNat_injective.injOn).bddAbove
    exact ⟨K, fun n hn ↦ hK hn⟩
  -- two members of the ultrafilter have a common element
  have hmeet {X Y : ZFSet.{u}} (hX : X ∈ 𝒰) (hY : Y ∈ 𝒰) : ∃ j ∈ X, j ∈ Y := by
    obtain ⟨j, -, -, hj⟩ := hU3 _ (hU4 X hX Y hY) ∅ ZFSet.omega_zero
    exact ⟨j, (ZFSet.mem_inter.mp hj).1, (ZFSet.mem_inter.mp hj).2⟩
  have hdata {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) := h.total _ (hzW hj)
  have hc : TreeCond ZFSet.omega (aleph1In N) E Φ S r L := by
    refine ⟨ZFSet.sep_subset, ⟨_, zfNat_mem_omega K, .of_limit fun y' hy' hyL ↦ ?_⟩,
      fun t ht x hx hxt ↦ ?_, fun x hx hxL ↦ ?_⟩
    · obtain ⟨X, hX, hXω, hXs⟩ := exists_inter hU2 hU4 ((hΦ y').mp hy').2 (s := s T₂)
        fun x hx ↦ (ZFSet.mem_sep.mp (hyL hx)).2
      obtain ⟨j, hj, -, hjX⟩ := hU3 X hX ∅ ZFSet.omega_zero
      obtain ⟨a, ha, U, hU, hc, hje, hkU⟩ := hfs _ (hzW hj)
      have hk := (ZFSet.pair_mem_prod.mp (hff.1 (hfp (hzW hj)))).2
      have hky := hzs hj _ (omega_subset_aleph1In hk) ((hAm (hzW hj)
        (omega_subset_aleph1In hk)).mpr (.inr (hfp (hzW hj)))) (.inl (hωβ hk))
      obtain ⟨k, hk'⟩ := mem_omega_iff.mp hk
      rw [hk'] at hky hkU
      exact ⟨U, fun x hx ↦ (hT₁₂ _ (hzW hj) a ha U hU hc hje x
        (((hΦ y').mp hy').1 hx)).2.mp (hs.mp (hXs x hx hjX)).2, hkU.le hE hΦ hc.1 (hK k hky)⟩
    · by_contra hxL
      have hxs : s T₂ x ∉ 𝒰 := fun h ↦ hxL (ZFSet.mem_sep.mpr ⟨hx, h⟩)
      obtain ⟨j, h₁, h₂⟩ := hmeet ((hrS t).mp ht).2 (hco hT₂ (TransitiveModel.trans hW hx) hxs)
      obtain ⟨hj, h₁⟩ := hs.mp h₁
      obtain ⟨a, ha, U, hU, hc, hje⟩ := hdata hj
      have hta := (hT₁₂ _ (hzW hj) a ha U hU hc hje t (hyW ((hrS t).mp ht).1)).1.mp h₁
      exact (ZFSet.mem_sdiff.mp h₂).2 (hs.mpr ⟨hj, (hT₁₂ _ (hzW hj) a ha U hU hc hje x hx).2.mpr
        (hc.2.2.1 t hta x hx hxt)⟩)
    · obtain ⟨hxW, hxs⟩ := ZFSet.mem_sep.mp hxL
      obtain ⟨j, h₁, h₂⟩ := hmeet ((hrS x).mp hx).2 hxs
      obtain ⟨hj, h₁⟩ := hs.mp h₁
      obtain ⟨a, ha, U, hU, hc, hje⟩ := hdata hj
      have h₃ := hT₁₂ _ (hzW hj) a ha U hU hc hje x hxW
      exact hc.2.2.2 x (h₃.1.mp h₁) (h₃.2.mp (hs.mp h₂).2)
  obtain ⟨ρ, hρ, hρe⟩ := h.surj r hr L hL hc
  obtain ⟨q, hq, hρq⟩ := hp ρ hρ
  have hqW := hQW hq
  obtain ⟨b, hb, V, hV, hc', hqe⟩ := h.total q hqW
  have hbW := ((hΦ b).mp hb).1
  obtain ⟨hrV, hbL⟩ := (h.meet_iff hE hΦ hρ hqW hr hb hL hV hc hc' hρe hqe).mp hρq
  have hVβ {x : ZFSet.{u}} (hx : x ∈ V) : x ∈ β := by
    obtain ⟨γ, hγ, h'⟩ := hαb q hq
    have hxW := hc'.1 hx
    exact hαβ ((hWo.mem hα).isTransitive.mem_trans
      (h' x hxW ((hT₁₂ q hqW b hb V hV hc' hqe x hxW).2.mpr hx)) hγ)
  obtain ⟨m, hm, hbad⟩ := hzq q hq
  obtain ⟨X, hX, -, hXs⟩ := exists_inter hU2 hU4 ((hΦ b).mp hb).2
    (s := fun x ↦ ZFSet.omega \ s T₂ x) fun x hx ↦
      hco hT₂ (TransitiveModel.trans hW (hbW hx)) fun h ↦
        hbL x hx (ZFSet.mem_sep.mpr ⟨hbW hx, h⟩)
  obtain ⟨Y, hY, -, hYs⟩ := exists_inter hU2 hU4 (F := {x | x ∈ y ∧ x ∉ r})
    (hyf.subset fun x h ↦ h.1) (s := fun x ↦ ZFSet.omega \ s T₁ x) fun x hx ↦
      hco hT₁ (TransitiveModel.trans hW (hyW hx.1)) fun h ↦ hx.2 ((hrS x).mpr ⟨hx.1, h⟩)
  obtain ⟨j, hj, hmj, hjXY⟩ := hU3 _ (hU4 X hX Y hY) m hm
  obtain ⟨hjX, hjY⟩ := ZFSet.mem_inter.mp hjXY
  obtain ⟨a, ha, U, hU, hc'', hje⟩ := hdata hj
  have haW := ((hΦ a).mp ha).1
  refine hbad j hj hmj ((h.meet_iff hE hΦ (hzW hj) hqW ha hb hU hV hc'' hc' hje hqe).mpr
    ⟨fun x hx hxV ↦ ?_, fun x hx hxU ↦ (ZFSet.mem_sdiff.mp (hXs x hx hjX)).2 (hs.mpr ⟨hj,
      (hT₁₂ _ (hzW hj) a ha U hU hc'' hje x (hbW hx)).2.mpr hxU⟩)⟩)
  have hxT := (hT₁₂ _ (hzW hj) a ha U hU hc'' hje x (haW hx)).1.mpr hx
  have hxy := hzs hj x (haW hx) ((hAm (hzW hj) (haW hx)).mpr (.inl hxT)) (.inl (hVβ hxV))
  by_cases hxr : x ∈ r
  · exact hrV x hxr hxV
  · exact (ZFSet.mem_sdiff.mp (hYs x ⟨hxy, hxr⟩ hjY)).2 (hs.mpr ⟨hj, hxT⟩)

/-- An element which is not above a member of the first coordinate and does not belong to the second
coordinate can be added to a condition. -/
theorem exists_extend (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E) (hΦ : IsFins (aleph1In N) Φ)
    {ζ x : ZFSet.{u}} (hζ : ζ ∈ aleph1In N) (hx : x ∈ aleph1In N) (hxx : ZFSet.pair x x ∉ S)
    (ha : a ∈ Φ) (hU : U ∈ N) (hc : TreeCond ZFSet.omega (aleph1In N) E Φ S a U)
    (hζe : ZFSet.pair ζ (ZFSet.pair a U) ∈ e) (hxU : x ∉ U)
    (hxa : ∀ t ∈ a, ZFSet.pair t x ∉ S) :
    ∃ η ∈ aleph1In N, ZFSet.pair η ζ ∈ R ∧ ∃ b ∈ Φ, ∃ V ∈ N,
      TreeCond ZFSet.omega (aleph1In N) E Φ S b V ∧ ZFSet.pair η (ZFSet.pair b V) ∈ e ∧ x ∈ b := by
  have hW := aleph1In_mem (M := N)
  have hxN := TransitiveModel.trans hW hx
  let V := ZFSet.sep (fun t ↦ ZFSet.pair t x ∈ S) (aleph1In N)
  have hV : V ∈ N := sep_mem' hW (by definable_terms)
  obtain ⟨b, hb, hbx⟩ := hΦ.exists_eq (Set.finite_singleton x) (by rintro _ rfl; exact hx)
  have hc' : TreeCond ZFSet.omega (aleph1In N) E Φ S b V := by
    refine ⟨ZFSet.sep_subset, ⟨_, zfNat_mem_omega 1, .of_chain hE hΦ ZFSet.sep_subset
      fun t ht t' ht' ↦ hT.conn t (ZFSet.mem_sep.mp ht).1 t' (ZFSet.mem_sep.mp ht').1 x hx
        (ZFSet.mem_sep.mp ht).2 (ZFSet.mem_sep.mp ht').2⟩, fun t ht t' ht' h' ↦ ?_,
          fun t ht h' ↦ ?_⟩
    · obtain rfl : t = x := (hbx t).mp ht
      exact ZFSet.mem_sep.mpr ⟨ht', h'⟩
    · obtain rfl : t = x := (hbx t).mp ht
      exact hxx (ZFSet.mem_sep.mp h').2
  have hc₁ := hc.union hE hΦ hc' (fun t ht h' ↦ hxa t ht (ZFSet.mem_sep.mp h').2) fun t ht ↦ by
    obtain rfl : t = x := (hbx t).mp ht
    exact hxU
  have ha₁ := union_mem_fins hΦ ha hb
  have hU₁ := union_mem hU hV
  obtain ⟨η, hη, hηe⟩ := h.surj _ ha₁ _ hU₁ hc₁
  exact ⟨η, hη, (h.le_iff η hη ζ hζ _ ha₁ a ha _ hU₁ U hU hc₁ hc hηe hζe).mpr
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, _, ha₁, _,
      hU₁, hc₁, hηe, ZFSet.mem_union.mpr (.inr ((hbx x).mpr rfl))⟩

end IsTreeCopy

end TopologyByExample.Forcing.Runs
