/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Dense
public import TopologyByExample.Forcing.Capture.Signs.Small.Limits
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Preserving a small Q-set under one random real

Take a ground-model Q-set of size `ℵ₁`. For an arbitrary name for a subset, choose a sequence
of approximations from a countable dense family to each membership event. For each stage and
each possible code the corresponding fibre is relatively a countable union of closed sets.
In the extension, a point belongs to the named set just when the approximants eventually
accept it. Since `𝔟 > ℵ₁`, this eventual test is again a countable union of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X F C : ZFSet.{u}}

private theorem exists_small_qset (h : ExistsQSetIn V) :
    ∃ X ∈ V, HasInjectionIn V X (aleph1In V) ∧ HasInjectionIn V (aleph1In V) X ∧ IsQSetIn V X := by
  obtain ⟨Z, hZ, hu, hZC, hQ⟩ := h
  obtain ⟨e, he, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hZ hu
  have hr : ran e ⊆ Z := fun _ h ↦
    let ⟨_, h⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (hf.1 h)).2
  have h₁ : HasInjectionIn V (aleph1In V) (ran e) := by
    refine ⟨e, he, ⟨fun p hp ↦ ?_, hf.2⟩, fun a ha b hb z hz ↦ hi a ha b hb z (hr hz)⟩
    obtain ⟨a, ha, z, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hp⟩⟩
  refine ⟨_, ran_mem he, hasInjectionIn_ran_of_func aleph1In_mem he hf, h₁, fun z hz ↦ hZC (hr hz),
    fun Y hY hy ↦ ?_⟩
  obtain ⟨T, hT, ht, h⟩ := hQ Y hY (fun _ h ↦ hr (hy h))
  exact ⟨T, hT, ht, fun x hx ↦ h x (hr hx)⟩

private theorem fibre_codes (hX : X ∈ V) (hQ : IsQSetIn V X) (hC : C ∈ V) (hF : F ∈ V) :
    ∃ B ∈ V, ∃ D ∈ V, ZFSet.IsFunc (ZFSet.prod ZFSet.omega C) B D ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ C, ∀ T, ZFSet.pair (ZFSet.pair n c) T ∈ D →
        ∀ x ∈ X, ZFSet.pair (ZFSet.pair x n) c ∈ F ↔ InRows T x := by
  have hω := omega_mem (M := V)
  have hB := rndBinSeqs_mem (M := V)
  have hp := prod_mem hω hB
  have hP := powersetIn_mem hp
  let R (z T : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ c ∈ C, z = ZFSet.pair n c ∧
    ∀ x ∈ X, ZFSet.pair (ZFSet.pair x n) c ∈ F ↔ InRows T x
  have hr : Definable2 V R := by unfold R InRows; zfdef
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable (prod_mem hω hC) hP hr fun z hz ↦ by
    obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
    have hnV := trans hω hn
    have hcV := trans hC hc
    let Y := ZFSet.sep (fun x ↦ ZFSet.pair (ZFSet.pair x n) c ∈ F) X
    have hY : Y ∈ V := sep_mem_of_definable (by zfdef) hX
    obtain ⟨ℱ, hℱ, hcnt, h⟩ := hQ.2 _ hY ZFSet.sep_subset
    obtain ⟨T, hT, ht, hrow⟩ := exists_rows hℱ hcnt
    exact ⟨T, (mem_powersetIn hp).mpr ⟨hT, ht⟩, n, hn, c, hc, rfl,
      fun x hx ↦ (ZFSet.mem_sep.trans (and_iff_right hx)).symm.trans ((h x hx).trans (hrow x))⟩
  refine ⟨_, hP, D, hD, hDf, fun n hn c hc T hT ↦ ?_⟩
  obtain ⟨n', -, c', -, he, h⟩ := hDs _ (ZFSet.pair_mem_prod.mpr ⟨hn, hc⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [apply_eq_of_mem (isFunction_of_isFunc hDf) hT] at h

/-- The union of an arbitrary selection of the old fibres is a countable union of relatively
closed sets in the larger model, uniformly in the stage. -/
private theorem fibre_test (hX : X ∈ V) (hQ : IsQSetIn V X) (hC : C ∈ V)
    (hc : IsCountableIn V C) (hF : F ∈ V) (hsub : V ⊆ W) {U : ZFSet.{u}} (hU : U ∈ W) :
    ∃ R, Definable3 W R ∧ ∀ x ∈ X, ∀ n ∈ ZFSet.omega.{u},
      (∃ c ∈ C, c ∈ U ∧ ZFSet.pair (ZFSet.pair x n) c ∈ F) ↔
        ∃ j ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R n j s := by
  obtain ⟨B, hB, D, hD, hf, ht⟩ := fibre_codes hX hQ hC hF
  obtain ⟨e, he, hi⟩ := isCountableIn_prod hC omega_mem hc isCountableIn_omega
  have hCW := hsub hC
  have hBW := hsub hB
  have hDW := hsub hD
  have heW := hsub he
  let R (n j s : ZFSet.{u}) := ∃ c ∈ C, c ∈ U ∧ ∃ k ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair c k) j ∈ e ∧ ∃ T ∈ B, ZFSet.pair (ZFSet.pair n c) T ∈ D ∧
      ZFSet.pair k s ∈ T
  refine ⟨R, by unfold R; zfdef, fun x hx n hn ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨c, hc, hu, hfc⟩
    obtain ⟨T, hT, -⟩ := hf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hc⟩)
    obtain ⟨k, hk, h⟩ := (ht n hn c hc T hT x hx).mp hfc
    obtain ⟨j, hj, -⟩ := hi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hc, hk⟩)
    exact ⟨j, (ZFSet.pair_mem_prod.mp (hi.1.1 hj)).2, fun s hs hsx ↦
      ⟨c, hc, hu, k, hk, hj, T, (ZFSet.pair_mem_prod.mp (hf.1 hT)).2, hT, h s hs hsx⟩⟩
  · rintro ⟨j, hj, h⟩
    obtain ⟨c, hc, hu, k, hk, he, T, _, hT, -⟩ :=
      h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset x)
    refine ⟨c, hc, hu, (ht n hn c hc T hT x hx).mpr ⟨k, hk, fun s hs hsx ↦ ?_⟩⟩
    obtain ⟨c', hc', -, k', hk', he', T', -, hT', h'⟩ := h s hs hsx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hc, hk⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hc', hk'⟩) j hj he he')
    obtain rfl := (isFunction_of_isFunc hf).2 _ _ _ hT hT'
    exact h'

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}

/-- On almost every generic branch, a given name restricted to the Q-set is an eventual test
by countable unions of closed sets in the extension. -/
private theorem ae_fibre_test (D : DenseEvents m) {A : ZFSet.{u} → Set m.X} (hA : IsEvent m A)
    (hX : X ∈ M.carrier) (hQ : IsQSetIn M.carrier X) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      ∃ R, Definable3 (M.extend P hG).carrier R ∧ ∀ x ∈ X,
        r ∈ A x ↔ ∀ᶠ n : ℕ in atTop, ∃ j ∈ ZFSet.omega.{u},
          ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R (zfNat n) j s := by
  obtain ⟨F, hF, hf, hs⟩ := D.exists_codes hA hX
  filter_upwards [hs, D.event.trace D.mem] with r hr ht hG
  obtain ⟨R, hR, he⟩ := fibre_test (W := (M.extend P hG).carrier) hX hQ D.mem D.count hF
    (subset_genericExtension P hG.one_mem) (ht hG)
  refine ⟨R, hR, fun x hx ↦ ?_⟩
  constructor
  · intro h
    filter_upwards [hr x hx] with n hn
    obtain ⟨c, hc, -⟩ := hf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega n⟩)
    have hc' := (ZFSet.pair_mem_prod.mp (hf.1 hc)).2
    exact (he _ hx _ (zfNat_mem_omega n)).mp
      ⟨c, hc', ZFSet.mem_sep.mpr ⟨hc', (hn c hc).mp h⟩, hc⟩
  · intro h
    obtain ⟨n, hn, hj⟩ := ((hr x hx).and h).exists
    obtain ⟨c, -, hc, hfc⟩ := (he _ hx _ (zfNat_mem_omega n)).mpr hj
    exact (hn c hfc).mpr (ZFSet.mem_sep.mp hc).2

private theorem ae_fibre_tests (D : DenseEvents m)
    (hX : X ∈ M.carrier) (hQ : IsQSetIn M.carrier X) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r), ∀ Y ∈ (M.extend P hG).carrier,
      ∃ R, Definable3 (M.extend P hG).carrier R ∧ ∀ x ∈ X,
        x ∈ Y ↔ ∀ᶠ n : ℕ in atTop, ∃ j ∈ ZFSet.omega.{u},
          ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R (zfNat n) j s := by
  have hall : ∀ᵐ r ∂m.μ, ∀ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) →
      ∀ hG : IsGeneric P (m.pointFilter r),
        ∃ R, Definable3 (M.extend P hG).carrier R ∧ ∀ x ∈ X,
          r ∈ read m E x ↔ ∀ᶠ n : ℕ in atTop, ∃ j ∈ ZFSet.omega.{u},
            ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R (zfNat n) j s := by
    refine (ae_ball_iff M.countable).mpr fun E hE ↦ ?_
    by_cases hd : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E
    · exact (ae_fibre_test D (isEvent_read m hE hd) hX hQ).mono fun _ h _ ↦ h
    · exact .of_forall fun _ h ↦ (hd h).elim
  filter_upwards [hall] with r hr hG Y hY
  obtain ⟨E, hE, hd, he⟩ := exists_read hG hX hY
  obtain ⟨R, hR, h⟩ := hr E hE hd hG
  exact ⟨R, hR, fun x hx ↦ (he x hx).trans (h x hx)⟩

/-- A forcing represented by a separable probability space preserves existence of an
uncountable Q-set at almost every generic point if `ω₁` is preserved and `𝔟 > ℵ₁` holds
in the extension. -/
theorem ae_qset (D : DenseEvents m) (hQ : ExistsQSetIn M.carrier) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      aleph1In (M.extend P hG).carrier = aleph1In M.carrier →
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier →
        ExistsQSetIn (M.extend P hG).carrier := by
  obtain ⟨X, hX, hXs, hXu, hQ⟩ := exists_small_qset hQ
  filter_upwards [ae_fibre_tests D hX hQ] with r hr hG h1 hb
  let N := M.extend P hG
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hs : HasInjectionIn N.carrier X (aleph1In N.carrier) := by
    obtain ⟨e, he, hi⟩ := hXs
    rw [show aleph1In N.carrier = _ from h1]
    exact ⟨e, hsub he, hi⟩
  have hu : HasInjectionIn N.carrier (aleph1In N.carrier) X := by
    obtain ⟨e, he, hi⟩ := hXu
    rw [show aleph1In N.carrier = _ from h1]
    exact ⟨e, hsub he, hi⟩
  have hXC : X ⊆ cantorRealsIn N.carrier := by
    intro x hx
    obtain ⟨hxV, hxf⟩ := mem_cantorRealsIn.mp (hQ.1 hx)
    exact mem_cantorRealsIn.mpr ⟨hsub hxV, hxf⟩
  refine ⟨X, hsub hX, fun hc ↦ not_isCountableIn_aleph1In (M := N.carrier)
    (isCountableIn_of_hasInjectionIn aleph1In_mem (hsub hX) hu hc), hXC, fun Y hY _ ↦ ?_⟩
  obtain ⟨R, hR, he⟩ := hr hG Y hY
  exact exists_limit_trees hb (hsub hX) hs hXC hR he

end TopologyByExample.Forcing.CaptureSmall
