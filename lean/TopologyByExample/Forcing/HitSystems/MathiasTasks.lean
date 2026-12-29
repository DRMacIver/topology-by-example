/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Responses
public import TopologyByExample.Forcing.Mathias.PureTasks
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Neighbourhood requirements in Mathias forcing

A pure extension keeps the stem and shrinks the infinite set. We give
two applications of fusion. A requirement attainable by shrinking at
every immediate successor is attainable by shrinking at the parent.
If every condition admits pure extensions for all sufficiently late
neighbourhoods, one condition forces hits for all sufficiently late
neighbourhoods. This second argument uses reflection and fusion inside
a countable elementary submodel.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T A D p X t x n : ZFSet.{u}}
    {H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The neighbourhood requirement can be met by shrinking the infinite part. -/
@[expose] def MathiasHit (V : Set ZFSet.{u}) [TransitiveModel V] (A D : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (t X x n : ZFSet.{u}) : Prop :=
  ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ ForcesHit (mathiasPoset V) A D H x n (code t Y)

/-- If every shrinking at an immediate successor can be shrunk to meet
the demand, a pure extension at the parent meets it. -/
theorem MathiasHit.of_children (hA : A ∈ V) (hD : IsFamily (mathiasPoset V) A D)
    (hH : Definable3 V H) (hx : x ∈ V) (hn : n ∈ V) (hX : Cond V t X)
    (hi : ∀ k ∈ X, ∀ Y ∈ parts V ZFSet.omega, Y ⊆ tail (snoc t k) X →
      MathiasHit V A D H (snoc t k) Y x n) : MathiasHit V A D H t X x n := by
  let R (u Z : ZFSet.{u}) := ForcesHit (mathiasPoset V) A D H x n (code u Z)
  have hR : Definable2 V R := (definable_forcesHit _ hA hD.mem hH).app
    (.const hx) (.const hn) (dt_code (.var 0) (.var 1))
  obtain ⟨Y, hY, hYX, hr⟩ := fusion_children hX hR
    (fun hZ hW hWZ h ↦ h.mono (hZ.le_shrink hW hWZ)) fun k hk Z hZ hZX ↦ by
      obtain ⟨W, hW, hWZ, hr⟩ := hi k hk Z (Cond.mem_parts hZ) (hZ.subset_tail hZX)
      exact ⟨W, Cond.of_mem_parts hZ hW hWZ, hWZ, hr⟩
  exact ⟨Y, Cond.mem_parts hY, hYX, .of_predense hD (predense_join hY fun k hk ↦
    (hr k hk).predense)⟩

/-- Reflection and fusion for a neighbourhood test on members of a table. -/
theorem settle_mathias (h : IsDenseSystemIn V T) (hT : T ∈ V) (hA : A ∈ V)
    (hD : IsFamily (mathiasPoset V) A D) (hH : Definable3 V H)
    (hwider : ∀ {x n y m F}, F ∈ A → H x n F →
      (∀ z ∈ aleph1In V, Nb T x n z → Nb T y m z) → H y m F)
    (hLate : ∀ t X, Cond V t X → ∃ β ∈ aleph1In V, ∀ x ∈ aleph1In V, β ∈ x →
      ∀ n ∈ ZFSet.omega.{u}, MathiasHit V A D H t X x n)
    (hp : p ∈ (mathiasPoset V).P) :
    ∃ q, (mathiasPoset V).Le q p ∧ ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a →
      ∀ n ∈ ZFSet.omega.{u}, ForcesHit (mathiasPoset V) A D H a n q := by
  obtain ⟨s, X, hX, rfl⟩ := mem_mathiasP.mp hp
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  have hI := parts_mem hw
  let Q := mathiasPoset V
  have hpu := definable_forcesHit Q hA hD.mem hH
  have hco : Definable3 V (fun t Y q ↦ q = code t Y) := definable_eq_code 2 0 1
  obtain ⟨B, hB, C, hC, hri⟩ := exists_response_tables h hF hI Q.P_mem
    (R := fun _ X Y ↦ Y ⊆ X) (by zfdef) hco hpu
    fun hp hw ↦ hp.wide fun _ hF hf ↦ hwider hF hf hw
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [T, B, C, parts V ZFSet.omega,
    finSeqs ZFSet.omega, X] (by simp [hT, hB, hC, hI, hF, hX.mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hTK, hBK, hCK, hIK, hFK, hXK⟩ := hk
  have hFs := hK.countable_subset hFK isCountableIn_finSeqs_omega
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  let R (j q : ZFSet.{u}) := ∀ y ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
    ZFSet.pair j (ZFSet.pair y n) ∈ e → ForcesHit Q A D H y n q
  have hR : Definable2 V R := by unfold R; zfdef [hpu]
  obtain ⟨W, hW, hWX, hr⟩ := fusion_in_model hX hK hXK hR
    (fun h hr y hy n hn he ↦ (h y hy n hn he).mono hr) fun j t Y hY hYK ↦ by
      obtain ⟨γ, hγ, hlate⟩ := hLate t Y hY
      obtain ⟨Z, hZK, hZ, hZY, _, -, rfl, hp⟩ :=
        hri hK hTK hIK hBK hCK hY.seq (Cond.mem_parts hY) (hFs hY.seq) hYK
          ⟨γ, hγ, fun y hy hγy n hn ↦ by
            obtain ⟨Z, hZ, hZY, hr⟩ := hlate y hy hγy n hn
            exact ⟨Z, hZ, hZY, _, code_mem_P (Cond.of_mem_parts hY hZ hZY), rfl, hr⟩⟩
          _ (hx j).1 (hx j).2 _ (zfNat_mem_omega (m j))
      refine ⟨Z, hZK, Cond.of_mem_parts hY hZ hZY, hZY, fun y _ n _ hje ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hje)
      exact hp
  refine ⟨_, hX.le_shrink hW hWX, β, hβ, fun a ha hβa n hn r _ hrW ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨q, hqr, hq⟩ := hr j r hrW
  obtain ⟨u, hu, huq, F, hF, hxF, huF⟩ :=
    hq _ (hx j).1 _ (zfNat_mem_omega _) ((hxe j _).mpr rfl) q hqr.mem_left (.refl hqr.mem_left)
  exact ⟨u, hu, huq.trans hqr, F, hF, hwider hF hxF (fun y _ ↦ hj y), huF⟩

end TopologyByExample.Forcing.SubOstaszewski
