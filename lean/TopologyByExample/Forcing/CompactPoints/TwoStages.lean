/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Code
public import TopologyByExample.Forcing.CompactPoints.Iterand
public import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.Boolean.Extension
import TopologyByExample.Forcing.CompactPoints.Preserve

/-!
# Free sequences from two consecutive stages

We consider an iteration of proper posets with small conditions, the `ℵ₂`-chain condition
and CH at all proper initial stages.

* `ChosenAt S β E`: the iterand of `S` at the stage `β` is a copy of the order given by the
  choice `E`.
* `KeepsRealsAt S β`: the iterand of `S` at the stage `β` adds no sets of natural numbers.
* `stage_makes`: a chosen iterand makes a formula true if some good poset does so.
* `hasFreeSequenceOver_of_chosenAt`: suppose that the iterands at the stages `α`, `α + 1` and
  `α + 2` add no sets of natural numbers, and that the iterands at the stages `α + 3` and `α + 4`
  are chosen for the two formulas for two consecutive good posets. If the relation guessed at the
  stage `α` describes a sequentially compact family which omits the point of an ultrafilter, then
  the relation of being far which it describes has a free sequence in the last model.
* `chosenAt_withFree`: the iterands of `withFree B A` at the remaining stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting StageReflect
open MillerReflect SymmetricSystems FarRelationRows

variable {M : CTM.{u}}

/-- The iterand of `S` at the stage `β` is a copy of the order given by the choice `E`. -/
@[expose] def ChosenAt (S : CSIterSpec M (aleph2In M.carrier)) (β : ZFSet.{u})
    (E : Choice M (Pairs M)) : Prop :=
  ∀ (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) (hK : IsGeneric (poset (S := S) hβ) K),
    ∃ π, IsCopy ((csIterStageQ M S hβ).eval hK)
      (E.orders.stagePoset _ rfl hK (trans aleph2In_mem hβ)) π

/-- The iterand of `S` at the stage `β` adds no sets of natural numbers. -/
@[expose] def KeepsRealsAt (S : CSIterSpec M (aleph2In M.carrier)) (β : ZFSet.{u}) : Prop :=
  ∀ (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) (hK : IsGeneric (poset (S := S) hβ) K)
    (H : Set ZFSet.{u}) (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H),
    powersetIn ((M.extend _ hK).extend _ hH).carrier ZFSet.omega =
      powersetIn (M.extend _ hK).carrier ZFSet.omega

/-- Totally proper iterands add no sets of natural numbers. -/
theorem keepsRealsAt_of_totallyProper {S : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
    (h : ∀ (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (poset (S := S) hβ) K),
      TotallyProper (M.extend _ hK).carrier ((csIterStageQ M S hβ).eval hK)) :
    KeepsRealsAt S β := fun hβ K hK _ hH ↦ reals_extend (h hβ K hK) hH

/-- At the stages of the iteration `withFree B A` which are not reserved the iterand is a copy of
the chosen order. -/
theorem chosenAt_withFree {B : FarRelationRows.Book M} {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier) {β : ZFSet.{u}}
    {E : Choice M (Pairs M)} (hE : SameStage A E.orders.spec β) (h : β ∉ limits M)
    (h' : β ∉ nexts M) :
    ChosenAt (withFree B A) β E :=
  fun hβ _ hK ↦ withFree_iterand B hA hGCH (I := E.orders.iterand) hE hE (supplies_choice_small E)
    hβ h h' hK

/-- A property which is supplied by a choice holds for the chosen orders. -/
theorem supplies_stagePoset {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    {E : Choice M (Pairs M)} (ht : Supplies E.orders.spec Φ) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Φ (M.extend P hK) (E.orders.stagePoset P ho hK (trans aleph2In_mem hβ)) := by
  obtain ⟨Q, -, h₁, h₂, h₃⟩ := E.orders.spec.stage_forced β hβ P ho
  exact E.orders.eval_eq (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK ▸
    ht β hβ P ho Q h₁ h₂ h₃ K hK

/-- Copies of a chosen order add no sets of natural numbers if the chosen order is totally
proper. -/
theorem ChosenAt.keepsRealsAt {S : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
    {E : Choice M (Pairs M)} (hE : ChosenAt S β E)
    (ht : Supplies E.orders.spec fun N Q ↦ TotallyProper N.carrier Q) : KeepsRealsAt S β := by
  intro hβ K hK H hH
  obtain ⟨π, C⟩ := hE hβ K hK
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact (congrArg (fun N : CTM.{u} ↦ powersetIn N.carrier ZFSet.omega) (CTM.eq_of_carrier_eq
    he)).symm.trans
    (reals_extend (supplies_stagePoset ht hβ _ rfl hK) hH')

section Iteration

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)

/-- **The next model.** The model after a stage with a chosen order is an extension by this
order. -/
theorem ChosenAt.exists_extend {β : ZFSet.{u}} {E : Choice M (Pairs M)} (hE : ChosenAt S β E)
    (hβ : β ∈ aleph2In M.carrier) (hs : insert β β ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric (E.orders.stagePoset _ rfl (generic_upTo hG hβ)
      (trans aleph2In_mem hβ)) H, stage hG hs = (stage hG hβ).extend _ hH := by
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  obtain ⟨π, C⟩ := hE hβ _ (generic_upTo hG hβ)
  obtain ⟨H', hH', he'⟩ := C.exists_extend hH
  exact ⟨H', hH', CTM.eq_of_carrier_eq (he.trans he'.symm)⟩

/-- If the iterand adds no sets of natural numbers, then the next model has the same ones. -/
theorem KeepsRealsAt.reals_succ {β : ZFSet.{u}} (h : KeepsRealsAt S β)
    (hβ : β ∈ aleph2In M.carrier) (hs : insert β β ∈ aleph2In M.carrier) :
    powersetIn (stage hG hs).carrier ZFSet.omega =
      powersetIn (stage hG hβ).carrier ZFSet.omega := by
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  rw [CTM.eq_of_carrier_eq he]
  exact h hβ _ (generic_upTo hG hβ) H hH

variable {B : FarRelationRows.Book M} (hAll : CHStages S) (hGCH : GCHIn M.carrier)
  (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)

include hAll hGCH hSm

/-- The chosen iterand makes the formula true with a fixed ground parameter. -/
theorem stage_makes_with {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0)) {s : ZFSet.{u} → ZFSet.{u}}
    (hs : ∀ β ∈ M.carrier, s β ∈ M.carrier)
    (hsd : DefinablePred M.carrier fun ρ ↦ ρ 0 = s (ρ 1)) {β z : ZFSet.{u}}
    (hz : z ∈ M.carrier) (hE : ChosenAt S β (choiceWith hΨ B hs hsd hz))
    (hβ : β ∈ aleph2In M.carrier) (hβs : insert β β ∈ aleph2In M.carrier) {x : ZFSet.{u}}
    (hx : ZFSet.pair (ZFSet.pair z
      (powersetIn (stage hG hβ).carrier ZFSet.omega)) (decodeRel (stage hG hβ).carrier
        (ZFSet.sUnion (s β)) (val (upTo (S := S) β G) (guessName B (ZFSet.sUnion (s β))
          (poset (S := S) hβ).P))) = x)
    (hQ : ∃ Q, GoodPoset (stage hG hβ) Q ∧ ∀ H (hH : IsGeneric Q H),
      Ψ ((stage hG hβ).extend Q hH).carrier x) : Ψ (stage hG hβs).carrier x := by
  subst hx
  obtain ⟨hcc, hsm, hpw, -, -, h2⟩ :=
    stage_facts_of_chStages hAll hGCH hSm hβ (generic_upTo hG hβ)
  obtain ⟨H, hH, he⟩ := hE.exists_extend hG hβ hβs
  obtain ⟨Q, hQ, hQh⟩ := hQ
  rw [he]
  exact choiceWith_of_poset hΨ B hs hsd (trans aleph2In_mem hβ) _ rfl (generic_upTo hG hβ)
    hz hcc hsm hpw h2 Q hQ.small hQ.pic hQ.totallyProper hQh hH

/-- **A formula becomes true.** If the iterand makes `Ψ` true for the relation guessed at an
earlier stage, and some good poset does so, then `Ψ` is true in the next model. -/
theorem stage_makes {Ψ : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 0)) {s : ZFSet.{u} → ZFSet.{u}}
    (hs : ∀ β ∈ M.carrier, s β ∈ M.carrier)
    (hsd : DefinablePred M.carrier fun ρ ↦ ρ 0 = s (ρ 1)) {β : ZFSet.{u}}
    (hE : ChosenAt S β (choiceAt hΨ B hs hsd)) (hβ : β ∈ aleph2In M.carrier)
    (hβs : insert β β ∈ aleph2In M.carrier) {x : ZFSet.{u}}
    (hx : ZFSet.pair (ZFSet.pair (aleph1In (stage hG hβ).carrier)
      (powersetIn (stage hG hβ).carrier ZFSet.omega)) (decodeRel (stage hG hβ).carrier
        (ZFSet.sUnion (s β)) (val (upTo (S := S) β G) (guessName B (ZFSet.sUnion (s β))
          (poset (S := S) hβ).P))) = x)
    (hQ : ∃ Q, GoodPoset (stage hG hβ) Q ∧ ∀ H (hH : IsGeneric Q H),
      Ψ ((stage hG hβ).extend Q hH).carrier x) : Ψ (stage hG hβs).carrier x := by
  obtain ⟨-, -, -, -, h1, -⟩ :=
    stage_facts_of_chStages hAll hGCH hSm hβ (generic_upTo hG hβ)
  rw [h1] at hx
  exact stage_makes_with hG hAll hGCH hSm hΨ hs hsd aleph1In_mem hE hβ hβs hx hQ

/-- **The guess at later stages.** The relation guessed at the stage `α` is the same in the models
of all later stages. -/
theorem decode_later {α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (h : α ⊆ β) :
    decodeRel (stage hG hβ).carrier α (val (upTo (S := S) β G)
      (guessName B α (poset (S := S) hβ).P)) =
    decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G)
      (guessName B α (poset (S := S) hα).P)) := by
  obtain ⟨c, hc, ⟨hcf, hcs⟩, hcl⟩ := exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing
    hSm
  obtain ⟨ν, -, -, hν, -⟩ := exists_guessing_relations_of_chStages hAll B.g_mem B.guessing B.e_mem
    B.pairing hc hcf hcs B.i_mem B.tripling
  have hv {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) (h : α ⊆ γ) :
      val (upTo (S := S) γ G) (guessName B α (poset (S := S) hγ).P) =
        val (upTo (S := S) α G) (apply ν α) :=
    val_guessName_later B hG hα hγ h hcl (hν α hα).1 (hν α hα).2
  have hY : val (upTo (S := S) α G) (apply ν α) ∈ (stage hG hα).carrier :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  rw [hv hβ h, hv hα fun _ h ↦ h]
  exact decodeRel_eq (stage_mono hG hα hβ h) (ground_stage hG hα (trans aleph2In_mem hα)) hY

/-- **Free sequences for guessed families.** Suppose that the iterands at the stages `α`, `α + 1`
and `β = α + 2` add no sets of natural numbers, and that the iterands at the stages `γ = α + 3` and
`δ = α + 4` are chosen for the two formulas for two consecutive steps. If the relation guessed at
the stage `α` describes a sequentially compact family which omits the point of an ultrafilter, then
the relation of being far has a free sequence in the last model. -/
theorem hasFreeSequenceOver_of_chosenAt {α β γ δ : ZFSet.{u}} (hα' : α ∈ aleph2In M.carrier)
    (hβ : β = insert (insert α α) (insert α α)) (hγ : γ = insert β β) (hδ : δ = insert γ γ)
    (ht0 : KeepsRealsAt S α) (ht1 : KeepsRealsAt S (insert α α)) (ht2 : KeepsRealsAt S β)
    {s t : ZFSet.{u} → ZFSet.{u}} (hs : ∀ β ∈ M.carrier, s β ∈ M.carrier)
    (hsd : DefinablePred M.carrier fun ρ ↦ ρ 0 = s (ρ 1)) (htm : ∀ β ∈ M.carrier, t β ∈ M.carrier)
    (htd : DefinablePred M.carrier fun ρ ↦ ρ 0 = t (ρ 1))
    (hsγ : ZFSet.sUnion (s γ) = α) (htδ : ZFSet.sUnion (t δ) = α)
    (h₁ : ChosenAt S γ (choiceAt (pure_afterF pure_codedFreeF) B hs hsd))
    (h₂ : ChosenAt S δ (choiceAt pure_codedFreeF B htm htd)) {C p : ZFSet.{u}}
    (hC : C = decodeRel (stage hG hα').carrier α (val
      (upTo (S := S) α G) (guessName B α (poset (S := S) hα').P)))
    (hp : p = powersetIn (stage hG hα').carrier ZFSet.omega)
    (hS : Omits (stage hG hα').carrier (relOf p C) (famOf p C) (ultOf p C)) :
    HasFreeSequenceOver (stage hG hα').carrier (finalModel hG).carrier (relOf p C) := by
  subst hp
  have hs1 := insert_self_mem_aleph2In hα'
  have hs2 := insert_self_mem_aleph2In hs1
  have hs3 := insert_self_mem_aleph2In hs2
  have hs4 := insert_self_mem_aleph2In hs3
  have hs5 := insert_self_mem_aleph2In hs4
  rw [← hβ] at hs2 hs3 hs4 hs5
  rw [← hγ] at hs3 hs4 hs5
  rw [← hδ] at hs4 hs5
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hαβ : α ⊆ β := hβ ▸ (hsub α).trans (hsub _)
  have hαγ : α ⊆ γ := hαβ.trans (hγ ▸ hsub β)
  have hαδ : α ⊆ δ := hαγ.trans (hδ ▸ hsub γ)
  -- the first four stages add no sets of natural numbers
  have hr2 : powersetIn (stage hG hs2).carrier ZFSet.omega =
      powersetIn (stage hG hα').carrier ZFSet.omega := by
    subst hβ
    exact (ht1.reals_succ hG hs1 hs2).trans (ht0.reals_succ hG hα' hs1)
  have hr3 : powersetIn (stage hG hs3).carrier ZFSet.omega =
      powersetIn (stage hG hα').carrier ZFSet.omega := by
    subst hγ
    exact (ht2.reals_succ hG hs2 hs3).trans hr2
  have hr4 : powersetIn (stage hG hs4).carrier ZFSet.omega =
      powersetIn (stage hG hα').carrier ZFSet.omega := by
    subst hδ
    have h := h₁.keepsRealsAt ((supplies_choiceAt _ B hs hsd).mono fun _ _ h ↦ h.2)
    exact (h.reals_succ hG hs3 hs4).trans hr3
  obtain ⟨-, -, -, -, h10, -⟩ :=
    stage_facts_of_chStages hAll hGCH hSm hα' (generic_upTo hG hα')
  obtain ⟨-, -, hpw3, hCH3, h13, -⟩ :=
    stage_facts_of_chStages hAll hGCH hSm hs3 (generic_upTo hG hs3)
  obtain ⟨-, -, hpw4, -, h14, -⟩ :=
    stage_facts_of_chStages hAll hGCH hSm hs4 (generic_upTo hG hs4)
  have he3 : aleph1In (stage hG hs3).carrier = aleph1In (stage hG hα').carrier := h13.trans h10.symm
  have he4 : aleph1In (stage hG hs4).carrier = aleph1In (stage hG hα').carrier := h14.trans h10.symm
  have hm3 := stage_mono hG hα' hs3 hαγ
  have hm4 := stage_mono hG hα' hs4 hαδ
  have hCm : C ∈ (stage hG hα').carrier := by
    rw [hC]
    exact decodeRel_mem (ground_stage hG hα' (trans aleph2In_mem hα'))
      ⟨_, guessName_mem B (trans aleph2In_mem hα') (ForcingPoset.P_mem _),
        code_name _ triples_mem (guessName_mem_codes B _ rfl (trans aleph2In_mem hα')), rfl⟩
  have hpm := powersetIn_mem (omega_mem (M := (stage hG hα').carrier))
  -- the first step
  have hstep : AfterF pure_codedFreeF (stage hG hs4).carrier (ZFSet.pair (ZFSet.pair
      (aleph1In (stage hG hα').carrier) (powersetIn (stage hG hα').carrier ZFSet.omega)) C) := by
    subst hδ
    refine stage_makes hG hAll hGCH hSm _ hs hsd h₁ hs3 hs4 ?_ ?_
    · rw [he3, hr3, hsγ, decode_later hG hAll hGCH hSm hα' hs3 hαγ, hC]
    obtain ⟨Q, hQ, hQc, h⟩ := (hS.lift hm3 hr3).exists_step hCH3 fun w hw ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨(congrArg (a ∈ ·) hr3).mpr ha,
        (congrArg (b ∈ ·) hr3).mpr hb⟩
    refine ⟨Q, hQ, fun H hH ↦ ?_⟩
    have hsH : (stage hG hs3).carrier ⊆ ((stage hG hs3).extend Q hH).carrier :=
      subset_genericExtension Q hH.one_mem
    have h1 : aleph1In ((stage hG hs3).extend Q hH).carrier = aleph1In (stage hG hα').carrier :=
      (proper_preserves_aleph1 _ _ hQ.totallyProper.isProperIn hH).trans he3
    rw [← h1]
    refine (afterF_iff _ _ (powerLe_extend hpw3 hQ.totallyProper.isProperIn hQc hH)
      (hsH (hm3 hpm)) (hsH (hm3 hCm))).mpr ?_
    obtain ⟨Q', hQ', h⟩ := h H hH
    refine ⟨Q', hQ', fun H' hH' ↦ ?_⟩
    have hsH' : ((stage hG hs3).extend Q hH).carrier ⊆
        (((stage hG hs3).extend Q hH).extend Q' hH').carrier :=
      subset_genericExtension Q' hH'.one_mem
    rw [h1]
    refine (codedFreeF_iff (hm3.trans (hsH.trans hsH')) hCm).mpr ?_
    have h := h H' hH'
    unfold HasFreeSequenceOver at h ⊢
    rwa [he3, hr3] at h
  -- the second step
  have hstep' : CodedFreeF (stage hG hs5).carrier (ZFSet.pair (ZFSet.pair
      (aleph1In (stage hG hα').carrier) (powersetIn (stage hG hα').carrier ZFSet.omega)) C) := by
    refine stage_makes hG hAll hGCH hSm _ htm htd h₂ hs4 hs5 ?_ ?_
    · rw [he4, hr4, htδ, decode_later hG hAll hGCH hSm hα' hs4 hαδ, hC]
    rw [← he4] at hstep ⊢
    exact (afterF_iff _ _ hpw4 (hm4 hpm) (hm4 hCm)).mp hstep
  have hm5 := stage_mono hG hα' hs5 (hαδ.trans (hsub δ))
  exact ((codedFreeF_iff hm5 hCm).mp hstep').mono hm5 (stage_subset hG hs5) fun _ h ↦ h

end Iteration

end TopologyByExample.Forcing.CompactPoints
