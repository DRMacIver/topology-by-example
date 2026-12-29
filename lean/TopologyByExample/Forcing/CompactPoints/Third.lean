/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.FreeStage

/-!
# Acting on a guessed relation two stages later

When the first two steps preserve the reals the guess is still exactly the
trace of the final relation. The third step can be used for any one-step
formula, provided a good poset realising it exists for each such trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect NamedOrder FarRelationRows
open MillerReflect SymmetricSystems RowHitting

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop} {T : ZFSet.{u}}
  (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0)) (B : FarRelationRows.Book M)

/-- A choice of a good poset fulfilling the formula for the guess two steps earlier. -/
abbrev thirdChoice : Choice M (Pairs M) :=
  choiceAt hΨ B (s := ZFSet.sUnion) (fun _ hx ↦ sUnion_mem hx)
    (PureDelta0.isSUnion 1 0).toDefinablePred

/-- The choice is totally proper and satisfies the isomorphism condition. -/
theorem supplies_thirdChoice : Supplies (thirdChoice hΨ B).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q :=
  supplies_choiceAt hΨ B _ _

/-- The trace of any given relation on the reals is guessed at a limit. -/
theorem exists_trace_at_limit (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hT : T ∈ (finalModel hG).carrier)
    (ht : T ⊆ ZFSet.prod (realsIn (finalModel hG).carrier) (realsIn (finalModel hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, IsLimitOrdinal α ∧
      ∃ C ∈ (stage hG hα).carrier, C = decodeRel (stage hG hα).carrier α
        (val (upTo (S := S) α G) (guessName B α (poset (S := S) hα).P)) ∧
          ∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ (stage hG hα).carrier := by
  obtain ⟨c, hcm, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hSm
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll (gchIn_implies_chIn hGCH)
    B.g_mem B.guessing B.e_mem B.pairing hcm hcf hcs B.i_mem B.tripling
  obtain ⟨α, hα, hb, -, hh⟩ := hνG G hG T hT ht (fun _ _ ↦ True) (by zfdef)
    (fun x hx ↦ ⟨x, hx, trivial⟩) (fun _ _ _ _ _ _ _ h ↦ h)
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hb
  have hv := val_guessName_later B hG hα hα (fun _ h ↦ h) hcl (hν α hα).1 (hν α hα).2
  refine ⟨_, hα, hl, _, ?_, congrArg _ hv.symm, hh⟩
  exact decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα))
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩

/-- The trace of a binary relation on reals is unchanged by extensions adding no reals. -/
theorem trace_later {V V' W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
    [TransitiveModel W] {C : ZFSet.{u}} (h : V ⊆ V') (he : realsIn V' = realsIn V)
    (ht : T ⊆ ZFSet.prod (realsIn W) (realsIn W))
    (hc : ∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ V) :
    ∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ V' := by
  have hmem {a : ZFSet.{u}} (ha : a ∈ realsIn W) (ha' : a ∈ V') : a ∈ V := by
    have hb : a ∈ realsIn V' :=
      (mem_powersetIn omega_mem).mpr ⟨ha', ((mem_powersetIn omega_mem).mp ha).2⟩
    rw [he] at hb
    exact trans realsIn_mem hb
  intro z
  refine (hc z).trans (and_congr_right fun hz ↦ ⟨fun hz ↦ h hz, fun hz' ↦ ?_⟩)
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht hz)
  exact pair_mem (hmem ha (of_pair_mem hz').1) (hmem hb (of_pair_mem hz').2)

/-- **Realising a single-step formula on the support of the guesses.** A pair from the
ground model guarantees that the trace is nonempty. This suffices to leave limit stages
outside the support available for other iterands. -/
theorem exists_trace_at_third_on {U : ZFSet.{u}} (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hU : UsesFree B U S)
    (hE : ∀ β, (∀ k, β ∈ offsets M k ↔ 2 = k) → ChosenAt S β (thirdChoice hΨ B))
    (hT : T ∈ (finalModel hG).carrier)
    (ht : T ⊆ ZFSet.prod (realsIn (finalModel hG).carrier) (realsIn (finalModel hG).carrier))
    (h₀ : U = aleph2In M.carrier ∨ ∃ z ∈ M.carrier, z ∈ T) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, ∃ hs : insert β β ∈ aleph2In M.carrier,
      ∃ C ∈ (stage hG hβ).carrier, (∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ (stage hG hβ).carrier) ∧
        let N := stage hG hβ
        let x := ZFSet.pair (ZFSet.pair (aleph1In N.carrier) (realsIn N.carrier)) C
        (∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), Ψ (N.extend Q hH).carrier x) →
          Ψ (stage hG hs).carrier x := by
  obtain ⟨α, hα, hl, C, hc, he, ht'⟩ := exists_trace_at_limit B hAll hGCH hSm hG hT ht
  have hu : α ∈ U := by
    rcases h₀ with rfl | ⟨z, hz, hzt⟩
    · exact hα
    · have hz' := (ht' z).mpr ⟨hzt, ground_stage hG hα hz⟩
      rw [he] at hz'
      exact mem_of_mem_decodeRel hU hG hα hz'
  have h₁ := insert_self_mem_aleph2In hα
  have h₂ := insert_self_mem_aleph2In h₁
  have h₃ := insert_self_mem_aleph2In h₂
  have ho := offsets_limit hα hl
  have ho' := offsets_succ h₁ ho
  have hp := keepsRealsAt_of_totallyProper fun ha _ hK ↦
    (hU.limit α ((ho 0).mpr rfl) hu).stage supplies_inf_totallyProper ha hK
  have hq := keepsRealsAt_of_totallyProper fun hb _ hK ↦
    (hU.next _ succ_notMem_limits ((ho' 1).mpr rfl)).stage
      ((supplies_free_isPicIn B).mono fun _ _ h ↦ h.2) hb hK
  have hr := (hq.reals_succ hG h₁ h₂).trans (hp.reals_succ hG hα h₁)
  have hle : α ⊆ insert (insert α α) (insert α α) :=
    fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)
  have hm := stage_mono hG hα h₂ hle
  refine ⟨_, h₂, h₃, C, hm hc, trace_later hm hr ht ht', ?_⟩
  have h' := hE _ (offsets_succ h₂ ho')
  dsimp only
  intro hQ
  have hStages := hAll.chStages (gchIn_implies_chIn hGCH)
  refine stage_makes hG hStages hGCH hSm hΨ _ _ h' h₂ h₃ ?_ hQ
  simp only [sUnion_insert_self (isOrdinal_aleph2In.mem h₁),
    sUnion_insert_self (isOrdinal_aleph2In.mem hα),
    decode_later (B := B) hG hStages hGCH hSm hα h₂ hle, he]

/-- **Realising a single-step formula.** For any given relation in the last model,
at some third stage the formula holds in the next model for its trace, provided
some good poset makes it hold in all its generic extensions. -/
theorem exists_trace_at_third (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hU : UsesFree B (aleph2In M.carrier) S)
    (hE : ∀ β, (∀ k, β ∈ offsets M k ↔ 2 = k) → ChosenAt S β (thirdChoice hΨ B))
    (hT : T ∈ (finalModel hG).carrier)
    (ht : T ⊆ ZFSet.prod (realsIn (finalModel hG).carrier) (realsIn (finalModel hG).carrier)) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, ∃ hs : insert β β ∈ aleph2In M.carrier,
      ∃ C ∈ (stage hG hβ).carrier, (∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ (stage hG hβ).carrier) ∧
        let N := stage hG hβ
        let x := ZFSet.pair (ZFSet.pair (aleph1In N.carrier) (realsIn N.carrier)) C
        (∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), Ψ (N.extend Q hH).carrier x) →
          Ψ (stage hG hs).carrier x :=
  exists_trace_at_third_on hΨ B hAll hGCH hSm hG hU hE hT ht (.inl rfl)

end TopologyByExample.Forcing.CompactPoints
