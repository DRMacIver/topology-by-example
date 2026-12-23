/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Hit
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# A forcing axiom in the last model

The last model has a filter meeting `ℵ₁` given dense sets on every ccc poset of size at most `ℵ₁`
which has a countable directed colouring with a linking label. When the iteration also
uses relations that settle all countable families of questions, the same holds for posets with
that property, for example for Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The hypotheses on the data of the iteration. -/
structure Book.Ready {M : CTM.{u}} (B : Book M) (d : EscapeData.{u}) (I : ZFSet.{u})
    (s : Prop) : Prop where
  data : d.In M.carrier
  index : d.W = aleph1In M.carrier
  small : HasInjectionIn M.carrier d.Z (aleph1In M.carrier)
  zero_label : ∅ ∈ d.Z
  zero_finite : ∅ ∈ d.F
  questions : I ∈ M.carrier
  returns : B.ReturnsValues d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s

/-- A countable colouring `c` of a poset with directed colour classes and a labelling `e` for which
compatibility is an open condition on labels. -/
structure LinkedPoset {N : Set ZFSet.{u}} [TransitiveModel N] (d : EscapeData.{u})
    (Q : ForcingPoset N) (c e : ZFSet.{u}) : Prop where
  colour : ZFSet.IsFunc Q.P ZFSet.omega c
  label : ZFSet.IsFunc Q.P d.Z e
  directed : ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair p n ∈ c → ZFSet.pair q n ∈ c →
    ∃ r ∈ Q.P, ZFSet.pair r n ∈ c ∧ Q.Le r p ∧ Q.Le r q
  compat : ∀ p q, Q.Le p q → ∀ n ∈ ZFSet.omega, ZFSet.pair q n ∈ c → ∀ z ∈ d.Z,
    ZFSet.pair q z ∈ e → ∃ O ∈ d.F, Avoids O z ∧ ∀ r ∈ Q.P, ZFSet.pair r n ∈ c → ∀ z' ∈ d.Z,
      ZFSet.pair r z' ∈ e → Avoids O z' → Q.Compat p r

/-- Densely many conditions decide all questions in `I`. -/
@[expose] def SettlingPoset {N : Set ZFSet.{u}} [TransitiveModel N] (I : ZFSet.{u})
    (Q : ForcingPoset N) : Prop :=
  ∀ E ∈ N, (∀ p q, Q.Le p q → ∀ i ∈ I, ZFSet.pair q i ∈ E → ZFSet.pair p i ∈ E) →
    ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ∀ i ∈ I, ZFSet.pair q i ∈ E ∨ ∀ r, Q.Le r q → ZFSet.pair r i ∉ E

/-- A poset with a linked colouring is ccc. -/
theorem LinkedPoset.hasCCC {N : Set ZFSet.{u}} [TransitiveModel N] {d : EscapeData.{u}}
    {Q : ForcingPoset N} {c e : ZFSet.{u}} (hc : c ∈ N) (h : LinkedPoset d Q c e) :
    HasCCC N Q := by
  intro A hA hanti
  have hS : ZFSet.sep (fun z ↦ ∃ p ∈ A, ∃ n ∈ ZFSet.omega, z = ZFSet.pair p n) c ∈ N :=
    sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0
      2))).toDefinable1 (M := N) [A, ZFSet.omega] (by simp [hA, omega_mem])).of_iff
        fun _ _ ↦ Iff.rfl) hc
  refine ⟨_, hS, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩, fun p hp q hq n hn h1 h2 ↦ ?_⟩
  · obtain ⟨-, p, hp, n, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩
  · obtain ⟨n, hn, hu⟩ := h.colour.2 p (hanti.1 hp)
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, p, hp, n, (ZFSet.pair_mem_prod.mp (h.colour.1 hn)).2, rfl⟩,
      fun m hm ↦ hu m (ZFSet.mem_sep.mp hm).1⟩
  · by_contra hne
    obtain ⟨r, hr, -, hrp, hrq⟩ := h.directed n hn p (hanti.1 hp) q (hanti.1 hq)
      (ZFSet.mem_sep.mp h1).1 (ZFSet.mem_sep.mp h2).1
    exact hanti.2 p hp q hq hne ⟨r, hr, hrp, hrq⟩

section Pullback

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W P : ZFSet.{u}} {π : ZFSet.{u}}

/-- Composition of functions in a model. -/
private theorem exists_comp (hW : W ∈ N) (hP : P ∈ N) (hπ : π ∈ N) (hπf : ZFSet.IsFunc W P π)
    {Y c : ZFSet.{u}} (hY : Y ∈ N) (hc : c ∈ N) (hcf : ZFSet.IsFunc P Y c) :
    ∃ c' ∈ N, ZFSet.IsFunc W Y c' ∧
      ∀ ξ ∈ W, ∀ y, ZFSet.pair ξ y ∈ c' ↔ ZFSet.pair (apply π ξ) y ∈ c := by
  have hf := isFunction_of_isFunc hπf
  have hR : Definable2 N (fun ξ y ↦ ∃ p ∈ P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p y ∈ c) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
      (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := N) [P, π, c] (by simp [hP, hπ, hc])).of_iff
        fun _ _ ↦ Iff.rfl
  have hm (ξ : ZFSet.{u}) (hξ : ξ ∈ W) (y : ZFSet.{u}) : ZFSet.pair ξ y ∈ ZFSet.pairSep
      (fun ξ y ↦ ∃ p ∈ P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p y ∈ c) W Y ↔
        ZFSet.pair (apply π ξ) y ∈ c := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, p, hp, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem hf h1]
    · intro h
      obtain ⟨hp, hy⟩ := ZFSet.pair_mem_prod.mp (hcf.1 h)
      exact ⟨ξ, hξ, y, hy, rfl, _, hp, pair_apply_mem hf (dom_eq_of_isFunc hπf ▸ hξ), h⟩
  refine ⟨_, pairSep_mem hR hW hY, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, hm⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨y, hy, hu⟩ := hcf.2 _ (apply_mem_codomain hπf hξ)
    exact ⟨y, (hm ξ hξ y).mpr hy, fun y' hy' ↦ hu y' ((hm ξ hξ y').mp hy')⟩

/-- Finite sets of one colour have lower bounds when the colour classes are directed. -/
private theorem centredColours_of_directed {R c Fn : ZFSet.{u}} (h0 : ∅ ∈ W)
    (hFn : ∀ A ∈ Fn, A ⊆ W ∧ Set.Finite {x | x ∈ A}) (hrefl : ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R)
    (htrans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
      ZFSet.pair ξ ζ ∈ R)
    (h : ∀ n ∈ ZFSet.omega, ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
      ∃ ζ ∈ W, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) :
    CentredColours W Fn R c := by
  intro n hn A hA hAc
  obtain ⟨hAW, hAf⟩ := hFn A hA
  have key : ∀ S : Set ZFSet.{u}, S.Finite → (∀ ξ ∈ S, ξ ∈ W ∧ ZFSet.pair ξ n ∈ c) →
      S = ∅ ∨ ∃ ζ ∈ W, ZFSet.pair ζ n ∈ c ∧ ∀ ξ ∈ S, ZFSet.pair ζ ξ ∈ R := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ .inl rfl
    | @insert x S _ _ ih =>
      intro hall
      obtain ⟨hx, hxn⟩ := hall x (Set.mem_insert _ _)
      right
      rcases ih fun ξ hξ ↦ hall ξ (Set.mem_insert_of_mem _ hξ) with rfl | ⟨ζ, hζ, hζn, hb⟩
      · refine ⟨x, hx, hxn, fun ξ hξ ↦ ?_⟩
        rcases hξ with rfl | hξ
        exacts [hrefl _ hx, hξ.elim]
      · obtain ⟨ζ', hζ', hn', h1, h2⟩ := h n hn x hx ζ hζ hxn hζn
        refine ⟨ζ', hζ', hn', fun ξ hξ ↦ ?_⟩
        rcases hξ with rfl | hξ
        exacts [h1, htrans _ hζ' _ hζ _ (hall ξ (Set.mem_insert_of_mem _ hξ)).1 h2 (hb ξ hξ)]
  rcases key _ hAf fun ξ hξ ↦ ⟨hAW hξ, hAc ξ hξ⟩ with he | ⟨ζ, hζ, -, h⟩
  · exact ⟨∅, h0, fun ξ hξ ↦ ((Set.ext_iff.mp he ξ).mp hξ).elim⟩
  · exact ⟨ζ, hζ, h⟩

/-- A poset which is the image of `ω₁` gives a relation on `ω₁` which belongs to the class. -/
private theorem exists_pullback {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop} (hd : d.In N)
    (hW : d.W = aleph1In N) (hFn : ∀ A ∈ Fn, A ⊆ d.W ∧ Set.Finite {x | x ∈ A}) (hI : I ∈ N)
    (Q : ForcingPoset N) (hccc : HasCCC N Q)
    (hQ : (∃ c ∈ N, ∃ e ∈ N, LinkedPoset d Q c e) ∨ (s ∧ SettlingPoset I Q))
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc d.W Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ d.W, apply π ξ = p) :
    ∃ R ∈ N, R ⊆ ZFSet.prod d.W d.W ∧
      (∀ ξ ∈ d.W, ∀ η ∈ d.W, ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η)) ∧
      ∃ c ∈ N, c ⊆ ZFSet.prod d.W ZFSet.omega ∧ ∃ e ∈ N, e ⊆ ZFSet.prod d.W d.Z ∧
        NiceBy d Fn I s N R c e := by
  have hf := isFunction_of_isFunc hπf
  have hπP (ξ : ZFSet.{u}) (hξ : ξ ∈ d.W) : apply π ξ ∈ Q.P ∧ ZFSet.pair ξ (apply π ξ) ∈ π :=
    ⟨apply_mem_codomain hπf hξ, pair_apply_mem hf (dom_eq_of_isFunc hπf ▸ hξ)⟩
  have h0 : ∅ ∈ d.W := hW ▸ omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  let R₀ (ξ η : ZFSet.{u}) := ∃ p ∈ Q.P, ∃ q ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair η q ∈ π ∧
    ZFSet.pair p q ∈ Q.le
  have hR₀ : Definable2 N R₀ :=
    ((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.pair_mem 2 1 5).and
      ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.pair_mem 1 0 6))))).toDefinable2 (M := N)
        [Q.P, π, Q.le] (by simp [Q.P_mem, hπ, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  have hR (ξ : ZFSet.{u}) (hξ : ξ ∈ d.W) (η : ZFSet.{u}) (hη : η ∈ d.W) :
      ZFSet.pair ξ η ∈ ZFSet.pairSep R₀ d.W d.W ↔ Q.Le (apply π ξ) (apply π η) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, p, hp, q, hq, h1, h2, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [apply_eq_of_mem hf h1, apply_eq_of_mem hf h2]
      exact h
    · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, _, (hπP ξ hξ).1, _, (hπP η hη).1, (hπP ξ hξ).2,
        (hπP η hη).2, h⟩
  have hcomp {ξ η : ZFSet.{u}} (hξ : ξ ∈ d.W) (hη : η ∈ d.W)
      (h : Q.Compat (apply π ξ) (apply π η)) : ∃ ρ ∈ d.W,
        ZFSet.pair ρ ξ ∈ ZFSet.pairSep R₀ d.W d.W ∧ ZFSet.pair ρ η ∈ ZFSet.pairSep R₀ d.W d.W := by
    obtain ⟨r, hr, h1, h2⟩ := h
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    exact ⟨ρ, hρ, (hR ρ hρ ξ hξ).mpr h1, (hR ρ hρ η hη).mpr h2⟩
  have hrefl (ξ : ZFSet.{u}) (hξ : ξ ∈ d.W) : ZFSet.pair ξ ξ ∈ ZFSet.pairSep R₀ d.W d.W :=
    (hR ξ hξ ξ hξ).mpr (Q.le_refl _ (hπP ξ hξ).1)
  have htrans : ∀ ξ ∈ d.W, ∀ η ∈ d.W, ∀ ζ ∈ d.W, ZFSet.pair ξ η ∈ ZFSet.pairSep R₀ d.W d.W →
      ZFSet.pair η ζ ∈ ZFSet.pairSep R₀ d.W d.W → ZFSet.pair ξ ζ ∈ ZFSet.pairSep R₀ d.W d.W :=
    fun ξ hξ η hη ζ hζ h1 h2 ↦ (hR ξ hξ ζ hζ).mpr
      (Q.le_trans ((hR ξ hξ η hη).mp h1) ((hR η hη ζ hζ).mp h2))
  have hpre : BoundedPreorder N d.W (ZFSet.pairSep R₀ d.W d.W) := by
    refine ⟨hrefl, fun ξ hξ ↦ (hR ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hπP ξ hξ).1), htrans,
      fun A hA hanti ↦ ?_⟩
    have hAW : A ⊆ d.W := fun p hp ↦ (hanti p hp).1
    have hBd : Definable1 N (fun p ↦ ∃ ξ ∈ A, ZFSet.pair ξ p ∈ π) :=
      ((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N) [A, π]
        (by simp [hA, hπ])).of_iff fun _ _ ↦ Iff.rfl
    have hB := sep_mem_of_definable hBd Q.P_mem
    have hinj {ξ η : ZFSet.{u}} (hξ : ξ ∈ A) (hη : η ∈ A)
        (h : Q.Compat (apply π ξ) (apply π η)) : ξ = η := by
      by_contra hne
      exact (hanti ξ hξ).2 η hη hne (hcomp (hAW hξ) (hAW hη) h)
    have hBc := hccc _ hB ⟨ZFSet.sep_subset, fun p hp q hq hpq h ↦ by
      obtain ⟨-, ξ, hξ, hξp⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, η, hη, hηq⟩ := ZFSet.mem_sep.mp hq
      obtain rfl := apply_eq_of_mem hf hξp
      obtain rfl := apply_eq_of_mem hf hηq
      exact hpq (by rw [hinj hξ hη h])⟩
    have hAc : IsCountableIn N A := by
      refine hasInjectionIn_trans hA hB omega_mem ⟨restrict π A, restrict_mem hπ hA,
        ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun ξ hξ η hη p _ h1 h2 ↦ ?_⟩ hBc
      · obtain ⟨hz, ξ, hξ, p, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_sep.mpr
          ⟨(ZFSet.pair_mem_prod.mp (hπf.1 hz)).2, ξ, hξ, hz⟩⟩
      · exact ⟨_, mem_restrict.mpr ⟨(hπP ξ (hAW hξ)).2, ξ, hξ, _, rfl⟩, fun p hp ↦
          (apply_eq_of_mem hf (mem_restrict.mp hp).1).symm⟩
      · refine hinj hξ hη ?_
        rw [apply_eq_of_mem hf (mem_restrict.mp h1).1, apply_eq_of_mem hf (mem_restrict.mp h2).1]
        have hp := (ZFSet.pair_mem_prod.mp (hπf.1 (mem_restrict.mp h1).1)).2
        exact ⟨p, hp, Q.le_refl p hp, Q.le_refl p hp⟩
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hA (hW ▸ hAW) hAc
    refine ⟨β, hW ▸ hβ, fun ξ hξ hβξ ↦ ZFSet.mem_irrefl β ?_⟩
    exact (isOrdinal_aleph1In.mem hβ).isTransitive _ (hb ξ hξ) hβξ
  refine ⟨_, pairSep_mem hR₀ hd.W hd.W, fun z hz ↦ ?_, hR, ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  rcases hQ with ⟨c, hc, e, he, hL⟩ | ⟨hs, hS⟩
  · obtain ⟨c', hc', hcf, hcm⟩ := exists_comp hd.W Q.P_mem hπ hπf omega_mem hc hL.colour
    obtain ⟨e', he', hef, hem⟩ := exists_comp hd.W Q.P_mem hπ hπf hd.Z he hL.label
    refine ⟨c', hc', hcf.1, e', he', hef.1, hpre, .inl ⟨⟨hcf, hef,
      fun ζ hζ η hη hle n hn hηn z hz hηz ↦ ?_⟩, centredColours_of_directed h0 hFn hrefl htrans
        fun n hn ξ hξ η hη h1 h2 ↦ ?_⟩⟩
    · obtain ⟨O, hO, hOz, h⟩ := hL.compat _ _ ((hR ζ hζ η hη).mp hle) n hn ((hcm η hη n).mp hηn) z
        hz ((hem η hη z).mp hηz)
      exact ⟨O, hO, hOz, fun ξ hξ hξn z' hz' hξz' hOz' ↦ hcomp hζ hξ
        (h _ (hπP ξ hξ).1 ((hcm ξ hξ n).mp hξn) z' hz' ((hem ξ hξ z').mp hξz') hOz')⟩
    · obtain ⟨r, hr, hrn, h1, h2⟩ := hL.directed n hn _ (hπP ξ hξ).1 _ (hπP η hη).1
        ((hcm ξ hξ n).mp h1) ((hcm η hη n).mp h2)
      obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
      exact ⟨ρ, hρ, (hcm ρ hρ n).mpr hrn, (hR ρ hρ ξ hξ).mpr h1, (hR ρ hρ η hη).mpr h2⟩
  · have h0N := empty_mem N
    refine ⟨∅, h0N, ZFSet.empty_subset _, ∅, h0N, ZFSet.empty_subset _, hpre,
      .inr ⟨hs, fun E hE hEs hmono ζ hζ ↦ ?_⟩⟩
    let E₀ (p i : ZFSet.{u}) := ∃ ξ ∈ d.W, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair ξ i ∈ E
    have hE₀ : Definable2 N E₀ :=
      ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
        (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := N) [d.W, π, E]
          (by simp [hd.W, hπ, hE])).of_iff fun _ _ ↦ Iff.rfl
    have hEm (ξ : ZFSet.{u}) (hξ : ξ ∈ d.W) (i : ZFSet.{u}) :
        ZFSet.pair (apply π ξ) i ∈ ZFSet.pairSep E₀ Q.P I ↔ ZFSet.pair ξ i ∈ E := by
      rw [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨p, hp, j, hj, he, η, hη, h1, h2⟩
        obtain ⟨hep, rfl⟩ := ZFSet.pair_inj.mp he
        refine hmono ξ hξ η hη ((hR ξ hξ η hη).mpr ?_) i hj h2
        rw [hep, apply_eq_of_mem hf h1]
        exact Q.le_refl p hp
      · exact fun h ↦ ⟨_, (hπP ξ hξ).1, i, (ZFSet.pair_mem_prod.mp (hEs h)).2, rfl, ξ, hξ,
          (hπP ξ hξ).2, h⟩
    obtain ⟨q, hq, h⟩ := hS _ (pairSep_mem hE₀ Q.P_mem hI) (fun p q hpq i hi h ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hπs p hpq.mem_left
      obtain ⟨η, hη, rfl⟩ := hπs q hpq.mem_right
      exact (hEm ξ hξ i).mpr (hmono ξ hξ η hη ((hR ξ hξ η hη).mpr hpq) i hi ((hEm η hη i).mp h)))
        _ (hπP ζ hζ).1
    obtain ⟨ζ', hζ', rfl⟩ := hπs q hq.mem_left
    refine ⟨ζ', hζ', (hR ζ' hζ' ζ hζ).mpr hq, fun i hi ↦ (h i hi).imp (hEm ζ' hζ' i).mp
      fun h η hη hle hηi ↦ h _ ((hR η hη ζ' hζ').mp hle) ((hEm η hη i).mpr hηi)⟩

end Pullback

/-- A poset of size at most `ℵ₁` is the image of `ω₁` by a function taking `∅` to the largest
condition. -/
private theorem exists_enumeration {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasInjectionIn N Q.P (aleph1In N)) :
    ∃ π ∈ N, ZFSet.IsFunc (aleph1In N) Q.P π ∧ apply π ∅ = Q.one ∧
      ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p := by
  have hW := aleph1In_mem (M := N)
  obtain ⟨e, he, ⟨hef, hinj⟩, he1⟩ := fsIter_swap_inj Q hQ
  let R (ξ p : ZFSet.{u}) := ZFSet.pair p ξ ∈ e ∨ ((∀ q ∈ Q.P, ZFSet.pair q ξ ∉ e) ∧ p = Q.one)
  have hR : Definable2 N R :=
    (((PureDelta0.pair_mem 1 0 3).or ((PureDelta0.ball 2 (PureDelta0.pair_mem 0 1 4).not).and
      (PureDelta0.eq 1 4))).toDefinable2 (M := N) [Q.P, e, Q.one]
        (by simp [Q.P_mem, he, Q.one_mem])).of_iff fun _ _ ↦ Iff.rfl
  have hm (ξ p : ZFSet.{u}) : ZFSet.pair ξ p ∈ ZFSet.pairSep R (aleph1In N) Q.P ↔
      ξ ∈ aleph1In N ∧ p ∈ Q.P ∧ R ξ p := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, h, hab⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨ha, hb, hab⟩
    · exact fun ⟨h1, h2, h⟩ ↦ ⟨ξ, h1, p, h2, rfl, h⟩
  have hf : ZFSet.IsFunc (aleph1In N) Q.P (ZFSet.pairSep R (aleph1In N) Q.P) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · by_cases h : ∃ q ∈ Q.P, ZFSet.pair q ξ ∈ e
      · obtain ⟨q, hq, hqe⟩ := h
        refine ⟨q, (hm ξ q).mpr ⟨hξ, hq, .inl hqe⟩, fun p hp ↦ ?_⟩
        obtain ⟨-, hp, h | h⟩ := (hm ξ p).mp hp
        exacts [hinj p hp q hq ξ hξ h hqe, (h.1 q hq hqe).elim]
      · push Not at h
        refine ⟨Q.one, (hm ξ _).mpr ⟨hξ, Q.one_mem_P, .inr ⟨h, rfl⟩⟩, fun p hp ↦ ?_⟩
        obtain ⟨-, hp, h' | h'⟩ := (hm ξ p).mp hp
        exacts [(h p hp h').elim, h'.2]
  have hff := isFunction_of_isFunc hf
  refine ⟨_, pairSep_mem hR hW Q.P_mem, hf, apply_eq_of_mem hff ((hm _ _).mpr
    ⟨(ZFSet.pair_mem_prod.mp (hef.1 he1)).2, Q.one_mem_P, .inl he1⟩), fun p hp ↦ ?_⟩
  obtain ⟨ξ, hξ, -⟩ := hef.2 p hp
  have hξ1 := (ZFSet.pair_mem_prod.mp (hef.1 hξ)).2
  exact ⟨ξ, hξ1, apply_eq_of_mem hff ((hm _ _).mpr ⟨hξ1, hp, .inl hξ⟩)⟩

/-- The image of a filter for the pulled-back relation generates a filter on the poset. -/
private theorem exists_push {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    {W R π H' : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc W Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hR : ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η))
    (hH' : H' ∈ N) (hHW : H' ⊆ W) (h0 : ∅ ∈ H')
    (hdir : ∀ ξ ∈ H', ∀ η ∈ H', ∃ ζ ∈ H', ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) :
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ ξ ∈ H', apply π ξ ∈ H := by
  have hf := isFunction_of_isFunc hπf
  let S (q : ZFSet.{u}) := ∃ ξ ∈ H', ∃ p ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p q ∈ Q.le
  have hS : Definable1 N S :=
    ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.pair_mem 0 2 6)))).toDefinable1 (M := N) [H', Q.P, π, Q.le]
        (by simp [hH', Q.P_mem, hπ, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ H') : apply π ξ ∈ Q.P := apply_mem_codomain hπf (hHW hξ)
  have hm (q : ZFSet.{u}) : q ∈ ZFSet.sep S Q.P ↔ ∃ ξ ∈ H', Q.Le (apply π ξ) q := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, ξ, hξ, p, -, hp, h⟩
      exact ⟨ξ, hξ, (apply_eq_of_mem hf hp).symm ▸ h⟩
    · rintro ⟨ξ, hξ, h⟩
      exact ⟨h.mem_right, ξ, hξ, _, hπP hξ,
        pair_apply_mem hf (dom_eq_of_isFunc hπf ▸ hHW hξ), h⟩
  refine ⟨_, sep_mem_of_definable hS Q.P_mem, ZFSet.sep_subset, (hm _).mpr
    ⟨∅, h0, by rw [hπ0]; exact Q.le_refl _ Q.one_mem_P⟩, fun p hp q _ hpq ↦ ?_, fun p hp q hq ↦ ?_,
    fun ξ hξ ↦ (hm _).mpr ⟨ξ, hξ, Q.le_refl _ (hπP hξ)⟩⟩
  · obtain ⟨ξ, hξ, h⟩ := (hm p).mp hp
    exact (hm q).mpr ⟨ξ, hξ, Q.le_trans h hpq⟩
  · obtain ⟨ξ, hξ, h⟩ := (hm p).mp hp
    obtain ⟨η, hη, h'⟩ := (hm q).mp hq
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    exact ⟨_, (hm _).mpr ⟨ζ, hζ, Q.le_refl _ (hπP hζ)⟩,
      Q.le_trans ((hR ζ (hHW hζ) ξ (hHW hξ)).mp h1) h,
      Q.le_trans ((hR ζ (hHW hζ) η (hHW hη)).mp h2) h'⟩

/-- The forcing axiom of the last model: a poset of size at most `ℵ₁` in the class has a filter
meeting `ℵ₁` given dense sets, which are given as the sections of a relation `Δ`. -/
theorem Book.Ready.exists_filter {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    {s : Prop} (hr : B.Ready d I s) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (Q : ForcingPoset (M.extend _ hG).carrier) (hccc : HasCCC (M.extend _ hG).carrier Q)
    (hQ1 : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQ : (∃ c ∈ (M.extend _ hG).carrier, ∃ e ∈ (M.extend _ hG).carrier, LinkedPoset d Q c e) ∨
      (s ∧ SettlingPoset I Q)) {J Δ : ZFSet.{u}} (hJ : J ∈ (M.extend _ hG).carrier)
    (hJ1 : HasInjectionIn (M.extend _ hG).carrier J (aleph1In (M.extend _ hG).carrier))
    (hΔ : Δ ∈ (M.extend _ hG).carrier)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ j ∈ J, ∃ q ∈ H, ZFSet.pair j q ∈ Δ := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hW := aleph1In_mem (M := M.carrier)
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hdN := hr.data.mono hMN
  have hFin (A : ZFSet.{u}) (hA : A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier)) :
      A ⊆ d.W ∧ Set.Finite {x | x ∈ A} := by
    obtain ⟨-, hA, hf⟩ := (mem_b3FinSubsetsIn hW).mp hA
    exact ⟨hr.index ▸ hA, CohenSymmetry.finite_out hf⟩
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := exists_enumeration Q hQ1
  have hWN : d.W = aleph1In (M.extend _ hG).carrier := hr.index.trans h1.symm
  rw [← hWN] at hπf hπs
  obtain ⟨R, hR, hRs, hRm, c, hc, hcs, e, he, hes, hnice⟩ :=
    exists_pullback hdN hWN hFin (hMN hr.questions) Q hccc hQ hπ hπf hπ0 hπs
  obtain ⟨i, hi, hif, hiinj⟩ := hJ1
  rw [← hWN] at hif hiinj
  let S (γ ξ : ZFSet.{u}) := ∃ j ∈ J, ∃ p ∈ Q.P, ZFSet.pair j γ ∈ i ∧ ZFSet.pair ξ p ∈ π ∧
    ZFSet.pair j p ∈ Δ
  have hS : Definable2 (M.extend _ hG).carrier S :=
    ((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 2 6).and
      ((PureDelta0.pair_mem 3 0 7).and (PureDelta0.pair_mem 1 0 8))))).toDefinable2
        (M := (M.extend _ hG).carrier) [J, Q.P, i, π, Δ]
          (by simp [hJ, Q.P_mem, hi, hπ, hΔ])).of_iff fun _ _ ↦ Iff.rfl
  have hX := pairSep_mem hS hdN.W hdN.W
  have hWW : HasInjectionIn M.carrier (ZFSet.prod d.W d.W) (aleph1In M.carrier) := by
    have h := hasInjectionIn_of_subset (M := M.carrier) hW fun _ h ↦ h
    rw [hr.index]
    exact hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hW hW
      h h
  have hl : ∀ x ∈ niceParams d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I,
      x ∈ M.carrier := by
    simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hr.data.W, hr.data.Z, hr.data.F, b3FinSubsetsIn_mem hW, hr.questions, omega_mem,
      empty_mem M.carrier, prod_mem hr.data.W hr.questions⟩
  obtain ⟨α, hα, hgood, hrel, hXα⟩ := exists_stage hr.data hr.index hr.small hr.zero_label
    hr.zero_finite (fun A hA ↦ (hFin A hA).1) hl hr.returns hG hR hRs hc hcs he hes hnice hX
    (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) (prod_mem hr.data.W hr.data.W) hWW
  obtain ⟨hH, hHW, hH0, -, hHd, -⟩ := b3_fsIter_stage_filter_basic M B.mem B.func hα hgood hG
  change ∀ ξ ∈ _, ∀ η ∈ _, ∃ ζ ∈ _, ZFSet.pair ζ ξ ∈ B.rel hα (B.res G α) ∧
    ZFSet.pair ζ η ∈ B.rel hα (B.res G α) at hHd
  rw [hrel] at hHd
  obtain ⟨H, hHN, hHP, hH1, hHu, hHd, hHm⟩ :=
    exists_push hπ hπf hπ0 hRm hH (hr.index ▸ hHW) hH0 hHd
  refine ⟨H, hHN, hHP, hH1, hHu, hHd, fun j hj ↦ ?_⟩
  -- The generic filter of the stage meets the dense set with index `j`.
  have hα1 := B.index_succ hα
  have hs := B.index_subset hα1
  have hG1 := res_generic B.index_top hα1 hs hG
  have hαs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hKe : B.res (B.res G (insert α α)) α = B.res G α := res_res hα1 (B.index_lt hα) hαs
  have hK := res_generic B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hG
  have hK' : IsGeneric (B.poset (B.index_lt hα)) (B.res (B.res G (insert α α)) α) := hKe.symm ▸ hK
  obtain ⟨γ, hγ, -⟩ := hif.2 j hj
  have hγW := (ZFSet.pair_mem_prod.mp (hif.1 hγ)).2
  have hD : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ ZFSet.pairSep S d.W d.W) (aleph1In M.carrier) ∈
      (M.extend _ hK').carrier := by
    have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hK').carrier := by
      change genericExtension _ _ _ ⊆ genericExtension _ _ _
      rw [hKe]
    have hMK : M.carrier ⊆ (M.extend _ hK').carrier := subset_genericExtension _ hK'.one_mem
    have hXK := hsub (hXα hK)
    generalize ZFSet.pairSep S d.W d.W = X at hXK
    exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1
      (M := (M.extend _ hK').carrier) [γ, X] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMK (trans hr.data.W hγW), hXK⟩)).of_iff fun _ _ ↦ Iff.rfl) (hMK hW)
  have hff := isFunction_of_isFunc hπf
  obtain ⟨q, hq, hqd, hqD⟩ := exists_top_mem hα hG1 hK' hD fun ζ hζ ↦ by
    rw [hKe, hrel]
    rw [← hr.index] at hζ ⊢
    obtain ⟨p, hp, hpΔ⟩ := hdense j hj _ (apply_mem_codomain hπf hζ)
    obtain ⟨η, hη, rfl⟩ := hπs p hp.mem_left
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, ZFSet.mem_pairSep.mpr ⟨γ, hγW, η, hη, rfl, j, hj, _,
      hp.mem_left, hγ, pair_apply_mem hff (dom_eq_of_isFunc hπf ▸ hη), hpΔ⟩⟩, hη,
      (hRm η hη ζ hζ).mpr hp⟩
  obtain ⟨hξ, hqD⟩ := ZFSet.mem_sep.mp hqD
  obtain ⟨a, -, b, -, hab, j', hj', p, hp, h1, h2, h3⟩ := ZFSet.mem_pairSep.mp hqD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
  obtain rfl := hiinj j' hj' j hj _ hγW h1 hγ
  refine ⟨_, hHm _ (ZFSet.mem_sep.mpr ⟨hξ, q, (mem_genericSet hG.subset).mpr hq.1,
    (dom_apply hα1 hq.2 hqd).2⟩), ?_⟩
  rwa [apply_eq_of_mem hff h2]

end TopologyByExample.Forcing
