/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Responses
public import TopologyByExample.Forcing.Laver.AgreementNode
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.LaverHitting.Elementary
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Neighbourhood requirements in Laver forcing

We express a pure extension meeting a requirement as a colour of a node.
Such colours propagate from arbitrarily late successors to the parent.
A pruning argument gives a criterion for the existence of witnesses at
each stem. If the witnesses give pure extensions for every sufficiently
late neighbourhood, reflection and fusion give one condition forcing all
sufficiently late neighbourhoods to be hit.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset LaverHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T A D p U s t x n : ZFSet.{u}}
    {H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The neighbourhood requirement can be met at a node without lengthening the stem. -/
@[expose] def LaverHit (V : Set ZFSet.{u}) [TransitiveModel V] (A D : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (U t x n : ZFSet.{u}) : Prop :=
  ∃ S ∈ laverP V, ((laverPoset V).Le S U ∧ IsLaverStem S t) ∧ ForcesHit (laverPoset V) A D H x n S

theorem definable_laverHit (hA : A ∈ V) (hD : D ∈ V) (hH : Definable3 V H)
    (hU : IsLaverTree V U) : Definable3 V (LaverHit V A D H U) := by
  have hpu := definable_forcesHit (laverPoset V) hA hD hH
  have hP := laverP_mem (M := V)
  have hst := definable2_laver_le_stem hU
  unfold LaverHit
  zfdef [hpu, hst]

/-- Success at arbitrarily late successors suffices. -/
theorem LaverHit.of_succ (hA : A ∈ V) (hD : IsFamily (laverPoset V) A D)
    (hH : Definable3 V H) (hx : x ∈ V) (hn : n ∈ V)
    (hU : IsLaverTree V U) (ht : t ∈ U)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ snoc t j ∈ U ∧
      LaverHit V A D H U (snoc t j) x n) : LaverHit V A D H U t x n := by
  obtain ⟨S, hS, hst, hp⟩ := LaverHasColor.of_succ hU
    (putters_mem (laverPoset V) hA hD.mem hH hx hn) ht fun i hi' ↦ by
      obtain ⟨j, hj, hij, hu, S, -, ⟨hle, hst⟩, hp⟩ := hi i hi'
      exact ⟨j, hj, hij, hu, S, hle, hst, hp.predense⟩
  exact ⟨S, hS.mem_left, ⟨hS, hst⟩, .of_predense hD hp⟩

/-- A definable property propagated from arbitrarily late successors holds at
the stem if subtrees with good stems are dense. -/
theorem laver_good_stem (hU : IsLaverTree V U) (hs : IsLaverStem U s)
    {Good : ZFSet.{u} → Prop} (hG : Definable1 V Good)
    (hi : ∀ t ∈ U, (∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      i ∈ j ∧ snoc t j ∈ U ∧ Good (snoc t j)) → Good t)
    (hd : ∀ R, (laverPoset V).Le R U → ∃ S, (laverPoset V).Le S R ∧
      ∀ t, IsLaverStem S t → Good t) : Good s := by
  by_contra hno
  obtain ⟨R, hR, -, hbad⟩ := laver_prune hU hs (P := fun t ↦ ¬ Good t)
    (by zfdef [hG]) hno fun t ht hst hb N hN ↦ by
      by_contra! hN'
      refine hb (hi t ht fun i hi ↦ ?_)
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨k, hk, hik, hu⟩ := hs.2.2 t ht hst _ (zfNat_mem_omega (max N i))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have hik := zfNat_mem_iff.mp hik
      have hNk := zfNat_mem_iff.{u}.mpr ((le_max_left N i).trans_lt hik)
      have hik := zfNat_mem_iff.{u}.mpr ((le_max_right N i).trans_lt hik)
      exact ⟨_, hk, hik, hu, hN' _ hk hNk hu⟩
  obtain ⟨S, hSR, hS⟩ := hd R hR
  obtain ⟨hS', -, hsub⟩ := laverPoset_le_iff.mp hSR
  obtain ⟨t, ht⟩ := hS'.2.2.2
  exact hbad t (hsub ht.1) (ht.subset_of_tree_subset hU.2.1
    (laverPoset_le_iff.mp (hSR.trans hR)).2.2 hs) (hS t ht)

/-- Pure extensions for all sufficiently late neighbourhoods can be fused,
even if the threshold for lateness depends on the condition. -/
theorem settle_laver (h : IsDenseSystemIn V T) (hT : T ∈ V) (hA : A ∈ V)
    (hD : IsFamily (laverPoset V) A D) (hH : Definable3 V H)
    (hwider : ∀ {x n y m F}, F ∈ A → H x n F →
      (∀ z ∈ aleph1In V, Nb T x n z → Nb T y m z) → H y m F)
    (hLate : ∀ U, IsLaverTree V U → ∀ t, IsLaverStem U t →
      ∃ β ∈ aleph1In V, ∀ x ∈ aleph1In V, β ∈ x → ∀ n ∈ ZFSet.omega.{u}, LaverHit V A D H U t x n)
    (hp : p ∈ laverP V) :
    ∃ q, (laverPoset V).Le q p ∧ ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a →
      ∀ n ∈ ZFSet.omega.{u}, ForcesHit (laverPoset V) A D H a n q := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := laverP_mem (M := V)
  have hL := laverLe_mem (M := V)
  have hDV := hD.mem
  have hsq := finSeqs_mem_of_mem hw
  have hst := definable2_laver_le_stem (M := V) finSeqs_omega_isLaverTree
  let R (t X Y : ZFSet.{u}) := (laverPoset V).Le Y X ∧
    ((laverPoset V).Le Y (finSeqs ZFSet.omega) ∧ IsLaverStem Y t)
  have hle := definable_le (laverPoset V)
  have hR : Definable3 V R := by unfold R; zfdef [hle, hst]
  obtain ⟨B, hB, C, hC, hri⟩ := exists_response_tables h hsq hP hP hR
    (L := fun _ Y q ↦ q = Y) (by zfdef) (definable_forcesHit _ hA hD.mem hH)
    fun hp hw ↦ hp.wide fun _ hF hf ↦ hwider hF hf hw
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [laverP V, laverLe V, T, B, C, p]
    (by simp [hP, hL, hT, hB, hC, trans hP hp])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hLK, hTK, hBK, hCK, hpK⟩ := hk
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  have hCx : Context V θ K := ⟨hK.mem, hK.regular, hK.omega, hK.elem, hPK, hLK⟩
  let Q := laverPoset V
  let N := ZFSet.pairSep (fun j X ↦ ∃ y ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair j (ZFSet.pair y n) ∈ e ∧
    ∀ s ∈ laverP V, s ∈ X ↔ ∃ F ∈ A, H y n F ∧ ZFSet.pair s F ∈ D)
    ZFSet.omega (powersetIn V (laverP V))
  have hN : N ∈ V := pairSep_mem (by zfdef [hH]) hw (powersetIn_mem hP)
  have hNm (j : ℕ) (X) : ZFSet.pair (zfNat j) X ∈ N ↔ X = putters Q A D H (x j) (zfNat (m j)) := by
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, hX, y, -, n, -, he, hr⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp he)
      exact ZFSet.ext fun s ↦ ⟨fun hs ↦
        let h := (mem_powersetIn hP).mp hX |>.2 hs
        ZFSet.mem_sep.mpr ⟨h, (hr s h).mp hs⟩, fun hs ↦
          let h := ZFSet.mem_sep.mp hs
          (hr s h.1).mpr h.2⟩
    · rintro rfl
      exact ⟨zfNat_mem_omega j, (mem_powersetIn hP).mpr ⟨putters_mem Q hA hDV hH
        (trans hW (hx j).1) (trans hw (zfNat_mem_omega _)), ZFSet.sep_subset⟩,
        _, (hx j).1, _, zfNat_mem_omega _, (hxe j _).mpr rfl,
        fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  have hNf : ZFSet.IsFunc ZFSet.omega (ran N) N := by
    refine ⟨fun z hz ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨j, hj, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hz⟩⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨_, (hNm j _).mpr rfl, fun X hX ↦ (hNm j X).mp hX⟩
  obtain ⟨q, hqp, hq⟩ := fusion (mem_laverP.mp hp) hpK hK.elem.1 hCx.cones
    (ran_mem hN) (isCountableIn_ran_of_isFunc_omega hN hNf) fun X hX U hUK hU s hs ↦ by
      obtain ⟨j, hj⟩ := mem_ran.mp hX
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hNf.1 hj)).1
      obtain rfl := (hNm j X).mp hj
      have hsK := hK.countable_subset hUK (isCountableIn_of_subset hU.1 hsq
        hU.2.1 isCountableIn_finSeqs_omega) hs.1
      obtain ⟨γ, hγ, hlate⟩ := hLate U hU s hs
      obtain ⟨S, hSK, -, ⟨hSU, -, hSs⟩, _, -, rfl, hSp⟩ :=
        hri hK hTK hPK hBK hCK (hU.2.1 hs.1) (mem_laverP.mpr hU) hsK hUK
          ⟨γ, hγ, fun y hy hγy n hn ↦ by
            obtain ⟨W, hW, ⟨hWU, hWs⟩, hWp⟩ := hlate y hy hγy n hn
            exact ⟨W, hW, ⟨hWU, Q.le_one W hW, hWs⟩, W, hW, rfl, hWp⟩⟩
          _ (hx j).1 (hx j).2 _ (zfNat_mem_omega (m j))
      exact ⟨_, hSU, hSs, .of_mem (ZFSet.mem_sep.mpr ⟨hSK, hSp.predense⟩)⟩
  refine ⟨q, hqp, β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  exact (ForcesHit.of_predense hD (hq _ (mem_ran.mpr ⟨_, (hNm j _).mpr rfl⟩))).wide
    fun _ hF hf ↦ hwider hF hf fun y _ ↦ hj y

end TopologyByExample.Forcing.SubOstaszewski
