/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.StageName
public import TopologyByExample.Forcing.SequentialModels.MartinLast
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.SequentialModels.PrepareOrder
import TopologyByExample.Forcing.CreatureTower.Book
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.SymmetricSystems.Size
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Boolean.Extension

/-!
# The iteration which adds free sequences

We mix posets for Martin's axiom for a Souslin tree `S` with the chosen orders on pairs of ordinals.
The bookkeeping for Martin's axiom gives no task at the stages `α` and `α + 1` if `α` is not a
successor. If a splitting relation of being far is guessed at a stage `α` of uncountable
cofinality, and no branch of `S` adds a free sequence for it, then the iterands of the stages `α`
and `α + 1` add one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration StageReflect MillerReflect CodedMartin CoherentTree
open BoundedQSet hiding IsCode

variable {M : CTM.{u}}

/-! ### Bookkeeping -/

/-- The bookkeeping function gives the empty set at `γ` and at `γ + 1` if `γ` is not a
successor. -/
@[expose] def EmptyNearLimits (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph2In M.carrier, (∀ δ, γ ≠ insert δ δ) →
    ZFSet.pair γ ∅ ∈ b ∧ ZFSet.pair (insert γ γ) ∅ ∈ b

theorem succ_mem_aleph2 {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
    insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ

theorem succ_inj {γ δ : ZFSet.{u}} (h : insert γ γ = insert δ δ) : γ = δ := by
  have h1 : γ ∈ insert δ δ := h ▸ ZFSet.mem_insert γ γ
  have h2 : δ ∈ insert γ γ := h ▸ ZFSet.mem_insert δ δ
  rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
  · exact h1
  rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
  · exact h2.symm
  · exact (ZFSet.mem_asymm h1 h2).elim

/-- Over a model of GCH there is such a bookkeeping function. -/
theorem exists_nearBook (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, IsBookkeeping M b ∧ EmptyNearLimits M b := by
  obtain ⟨c, hc, hcf, hcs, -⟩ := CreatureTower.exists_oddBook_empty hGCH
  have hκ := aleph2In_mem (M := M.carrier)
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have h0 := empty_mem M.carrier
  have hS := PartitionForcing.small_mem (V := M.carrier)
  let R (β x : ZFSet.{u}) : Prop :=
    (∃ γ ∈ aleph2In M.carrier, β = insert (insert γ γ) (insert γ γ) ∧ ZFSet.pair γ x ∈ c) ∨
      (¬∃ γ ∈ aleph2In M.carrier, β = insert (insert γ γ) (insert γ γ)) ∧ x = ∅
  have hR : Definable2 M.carrier R := by unfold R; zfdef
  let b := ZFSet.pairSep R (aleph2In M.carrier) (PartitionForcing.Small M.carrier)
  have hm {β x : ZFSet.{u}} : ZFSet.pair β x ∈ b ↔ β ∈ aleph2In M.carrier ∧
      x ∈ PartitionForcing.Small M.carrier ∧ R β x := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨β, h, x, h', rfl, h''⟩⟩
    rintro ⟨_, h, _, h', he, h''⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h, h', h''⟩
  have hs0 := PartitionForcing.small_empty (V := M.carrier)
  refine ⟨b, pairSep_mem (by zfdef [hR]) hκ hS, ⟨⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩,
    fun x hx α hα ↦ ?_⟩, fun γ hγ hn ↦ ⟨hm.mpr ⟨hγ, hs0, .inr ⟨?_, rfl⟩⟩,
      hm.mpr ⟨succ_mem_aleph2 hγ, hs0, .inr ⟨?_, rfl⟩⟩⟩⟩
  · obtain ⟨β, hβ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩
  · by_cases h : ∃ γ ∈ aleph2In M.carrier, β = insert (insert γ γ) (insert γ γ)
    · obtain ⟨γ, hγ, rfl⟩ := id h
      obtain ⟨x, hx, hu⟩ := hcf.2 γ hγ
      refine ⟨x, hm.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hcf.1 hx)).2, .inl ⟨γ, hγ, rfl, hx⟩⟩,
        fun y hy ↦ ?_⟩
      rcases (hm.mp hy).2.2 with ⟨δ, -, he, hy⟩ | ⟨h', -⟩
      · exact hu y (succ_inj (succ_inj he) ▸ hy)
      · exact (h' h).elim
    · refine ⟨∅, hm.mpr ⟨hβ, hs0, .inr ⟨h, rfl⟩⟩, fun y hy ↦ ?_⟩
      rcases (hm.mp hy).2.2 with ⟨δ, hδ, he, -⟩ | ⟨-, h'⟩
      · exact (h ⟨δ, hδ, he⟩).elim
      · exact h'
  · obtain ⟨β, hβ, hαβ, -, h⟩ := hcs x hx α hα
    exact ⟨_, succ_mem_aleph2 (succ_mem_aleph2 hβ), fun z hz ↦ ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (hαβ hz)),
        hm.mpr ⟨succ_mem_aleph2 (succ_mem_aleph2 hβ), hx, .inl ⟨β, hβ, rfl, h⟩⟩⟩
  · rintro ⟨δ, -, h⟩
    exact hn _ h
  · rintro ⟨δ, -, h⟩
    exact hn _ (succ_inj h)

/-! ### The chosen orders in the iteration -/

section Supply

variable (D : Guides M) {S : ZFSet.{u}} (hS : S ∈ M.carrier)

/-- The value of the auxiliary name is a pair. -/
theorem chosen_stage {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Chosen StepF (Guides.condSet M) (val K (D.pairName β P.P P.le))
      (stepPar (aleph1In M.carrier) S (Guides.condSet M)) (M.extend P hK).carrier
        (val K ((D.choice hS).orders.name β P.P P.le)) := by
  have hsub : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  exact (D.chosen_iff hsub hS ⟨_, D.pairName_mem hβ P.P_mem, D.isName_pairName
    (ho ▸ P.one_mem_P), rfl⟩ ((D.choice hS).orders.order_mem P ho hK hβ)).mp
      ((D.choice hS).chosen hβ P ho hcc hs hK)

/-- The iterands satisfy the isomorphism condition and preserve the tree. -/
theorem supplies_choice : Supplies (D.choice hS).orders.spec fun N Q ↦ IsPicIn N.carrier Q ∧
    (IsBinarySouslinTreeIn N.carrier S →
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier S) := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  have hβM := trans aleph2In_mem hβ
  have hsub : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  rw [(D.choice hS).orders.eval_eq hβM P ho Q h₁ h₂ h₃ hK]
  rcases (D.choice hS).orders.trivial_or hβM P ho with h | h
  · exact Chosen.step _ _ (hsub hS) (hsub aleph1In_mem) (chosen_stage D hS hβM P ho h.1 h.2 hK)
  · exact trivial_step _ _ _ (h K hK) (hsub hS)

end Supply

/-! ### Successor stages -/

/-- The model of the next stage is a generic extension by the iterand. -/
theorem exists_step_eq {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hG : IsGeneric (full T) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M T hα).eval (PartitionForcing.generic_upTo hG hα)) H,
      stage hG (succ_mem_aleph2 hα) = (stage hG hα).extend _ hH := by
  have hs := succ_mem_aleph2 hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := PartitionForcing.generic_upTo hG hs
  let s : CSIterSucc.Stage := ⟨M, _, T, α, hα, hi, _, hJ⟩
  have hk : s.K = PartitionForcing.upTo (S := T) α G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono T s.index_mem (csIter_mem_M T hi) s.lo_subset h.1
  obtain ⟨H, hH, h, -⟩ :=
    PartitionForcing.split_full s (PartitionForcing.generic_upTo hG hα) hk rfl
  exact ⟨H, hH, CTM.eq_of_carrier_eq h⟩

/-! ### The steps at a limit stage -/

theorem sUnion_eq_self {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hn : ∀ δ, α ≠ insert δ δ) :
    ZFSet.sUnion α = α := by
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have ho := hκo.mem hα
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hz⟩
    exact ho.isTransitive _ hy hz
  · intro hz
    have hs : ZFSet.IsOrdinal (insert z z) :=
      hκo.mem (succ_mem_aleph2 (hκo.isTransitive _ hα hz))
    rcases hs.mem_trichotomous ho with h | h | h
    · exact ⟨_, h, ZFSet.mem_insert _ _⟩
    · exact (hn z h.symm).elim
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [(ZFSet.mem_irrefl _ hz).elim, (ZFSet.mem_asymm h hz).elim]

theorem sUnion_succ {α : ZFSet.{u}} (ho : ZFSet.IsOrdinal α) :
    ZFSet.sUnion (insert α α) = α := by
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hz⟩
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    exacts [hz, ho.isTransitive _ hy hz]
  · exact fun hz ↦ ⟨α, ZFSet.mem_insert _ _, hz⟩

/-- A countably bounded ordinal is not a successor. -/
theorem ne_succ_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {α : ZFSet.{u}}
    (hα : α ∈ N) (h : CountablyBounded N α) (δ : ZFSet.{u}) : α ≠ insert δ δ := by
  rintro rfl
  have hδ := trans hα (ZFSet.mem_insert δ δ)
  obtain ⟨β, hβ, h⟩ := h {δ} (singleton_mem hδ)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_insert _ _) (isCountableIn_singleton hδ)
  have hδβ := h (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
  exacts [ZFSet.mem_irrefl _ hδβ, ZFSet.mem_asymm hδβ hβ]

section Steps

variable (D : Guides M) {S : ZFSet.{u}} (hS : S ∈ M.carrier) {Λ b : ZFSet.{u}}
  (hΛ : Λ ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The mixed iteration. -/
@[expose] noncomputable def mixed : CSIterSpec M (aleph2In M.carrier) :=
  withMartin hΛ hb (D.choice hS).orders.spec

/-- The iterand at a stage without a task is the chosen order. -/
theorem eval_mixed {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hs : β ∉ tasks M b)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mixed D hS hΛ hb) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (mixed D hS hΛ hb) hβ).eval hK =
      (D.choice hS).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  refine (D.choice hS).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [mixed, withMartin, mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [mixed, withMartin, mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [mixed, withMartin, mix, ite_eq_right hs]; rfl)

theorem exists_isNext_of_eq {N : CTM.{u}} (hCH : CHIn N.carrier)
    (hP2 : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (aleph2In N.carrier)) {R T X : ZFSet.{u}} (hX : X ∈ N.carrier)
    (hXe : X = pairs (aleph2In N.carrier)) (hRM : R ∈ N.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R)
    (hTM : T ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier T)
    (hno : ∀ b (hb : IsGeneric (b3SouslinTreePoset T hTM hT) b),
      ¬ HasFreeSequenceOver N.carrier (N.extend _ hb).carrier R) :
    ∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn X s), IsNext N T R hX hs h' := by
  subst hXe
  exact exists_isNext hCH hP2 hRM hf hs hTM hT hno

/-- **The steps at a limit stage.** If a splitting relation of being far is guessed at the stage
`α`, and no branch of the tree adds a free sequence for it, then the last model contains one. -/
theorem hasFreeSequenceOver_mixed (hGCH : GCHIn M.carrier) (hbk : IsBookkeeping M b)
    (hbe : EmptyNearLimits M b) (hAll : AllPic (mixed D hS hΛ hb))
    (hPs : (full (mixed D hS hΛ hb)).P ⊆ PartitionForcing.Small M.carrier) {c ν : ZFSet.{u}}
    (hc : ∀ α ∈ aleph2In M.carrier, ∀ n ∈ α, ∀ p, ZFSet.pair n p ∈ c ↔ InList M.carrier D.W D.e
      (full (mixed D hS hΛ hb)).one (csIterP M (mixed D hS hΛ hb) α) n p)
    (hν : ∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := mixed D hS hΛ hb) hα)
      (triples M.carrier) ∧ ∀ t ∈ dom (check (full (mixed D hS hΛ hb)).one (triples M.carrier)),
        ∀ p ∈ (full (mixed D hS hΛ hb)).P, ZFSet.pair t p ∈ apply ν α ↔
          InGuess M (full (mixed D hS hΛ hb)).one (triples M.carrier) D.i D.e D.g c α t p)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (mixed D hS hΛ hb)) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hn : ∀ δ, α ≠ insert δ δ)
    (hTα : IsBinarySouslinTreeIn (stage hG hα).carrier S) :
    let R := decodeRel (stage hG hα).carrier α (val (upTo (S := mixed D hS hΛ hb) α G) (apply ν α))
    IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
    IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
    (∀ d (hd : IsGeneric (b3SouslinTreePoset S (ground_stage hG hα hS) hTα) d),
      ¬ HasFreeSequenceOver (stage hG hα).carrier ((stage hG hα).extend _ hd).carrier R) →
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R := by
  intro R hf hsp hno
  have hCH := gchIn_implies_chIn hGCH
  have hκ := aleph2In_mem (M := M.carrier)
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hαM := trans hκ hα
  have hβ := succ_mem_aleph2 hα
  have hβM := trans hκ hβ
  have hαo := hκo.mem hα
  have hfb := isFunction_of_isFunc hbk.1
  obtain ⟨hb1, hb2⟩ := hbe α hα hn
  have ht1 : α ∉ tasks M b := fun h ↦ ((mem_tasks hfb hα hb1).mp h).1 rfl
  have ht2 : insert α α ∉ tasks M b := fun h ↦ ((mem_tasks hfb hβ hb2).mp h).1 rfl
  let P {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) := poset (S := mixed D hS hΛ hb) hγ
  have hcc := hAll.aleph2CC hCH
  have hccs {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) : HasAleph2CC M.carrier (P hγ) :=
    csIter_stage_hasAleph2CC _ hcc _
  have hsm {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      (P hγ).P ⊆ PartitionForcing.Small M.carrier := fun p hp ↦
    hPs (csIterP_mono _ (trans hκ hγ) hκ (hκo.isTransitive _ hγ) hp)
  have hprop {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) : IsProperIn M.carrier (P hγ) :=
    hAll.isProper_stage _
  have e1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (stage hG hγ).carrier = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M (P hγ) (hprop hγ) (hccs hγ) _ 1
  have e2 : aleph2In (stage hG hα).carrier = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M (P hα) (hprop hα) (hccs hα) _ 2
  let N := stage hG hα
  let W := stage hG hβ
  let Y := val (upTo (S := mixed D hS hΛ hb) α G) (apply ν α)
  have hMN : M.carrier ⊆ N.carrier := ground_stage hG hα
  have hMW : M.carrier ⊆ W.carrier := ground_stage hG hβ
  have hY : Y ∈ N.carrier := by
    have h := D.guess_eq hc hν hα hα fun _ h ↦ h
    exact ⟨_, h ▸ D.guess_mem hαM (P hα).P_mem, h ▸ D.isName_guess (P hα).one_mem_P, rfl⟩
  -- The chosen orders at the two stages.
  have hc1 := chosen_stage D hS hαM (P hα) rfl (hccs hα) (hsm hα)
    (PartitionForcing.generic_upTo hG hα)
  have hv1 : val (PartitionForcing.upTo (S := mixed D hS hΛ hb) α G)
      (D.pairName α (P hα).P (P hα).le) =
      ZFSet.pair α Y :=
    D.val_pairName hc hν hα hα (fun _ h ↦ h) (sUnion_eq_self hα hn) hG
  have hc2 := chosen_stage D hS hβM (P hβ) rfl (hccs hβ) (hsm hβ)
    (PartitionForcing.generic_upTo hG hβ)
  have hv2 : val (PartitionForcing.upTo (S := mixed D hS hΛ hb) (insert α α) G)
      (D.pairName (insert α α) (P hβ).P (P hβ).le) = ZFSet.pair α Y :=
    D.val_pairName hc hν hα hβ (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (sUnion_succ hαo) hG
  rw [hv1, ← e1 hα] at hc1
  rw [hv2, ← e1 hβ] at hc2
  -- An order which prepares the relation.
  have hsize : HasInjectionIn M.carrier (P hα).P (aleph2In M.carrier) :=
    hasInjectionIn_trans (P hα).P_mem PartitionForcing.small_mem hκ
      (hasInjectionIn_of_subset (P hα).P_mem (hsm hα))
        (SymmetricSystems.hered_card (hGCH _ aleph1In_mem isCardinalIn_aleph1In
          omega_subset_aleph1In))
  have hex := exists_isNext_of_eq
    (ProperIteration.csIter_ch _ hCH hAll hα (PartitionForcing.generic_upTo hG hα))
    (powersetIn_aleph1_le_of_size M (P hα) hGCH (hprop hα) (hccs hα) hsize
      (PartitionForcing.generic_upTo hG hα)) (hMN Guides.condSet_mem)
        (congrArg pairs e2.symm) (decodeRel_mem (hMN hαM) hY) hf hsp (hMN hS) hTα hno
  -- The first step.
  obtain ⟨H, hH, he⟩ := exists_step_eq hG hα
  revert hH
  rw [eval_mixed D hS hΛ hb hα ht1]
  intro hH he
  have hNW : N.carrier ⊆ W.carrier :=
    (subset_genericExtension _ hH.one_mem).trans (congrArg CTM.carrier he).ge
  have h1 : HasFreeSequenceOver N.carrier W.carrier R ∨ IsReady N W S R (Guides.condSet M) := by
    suffices h : ∀ L : CTM.{u}, L = N.extend _ hH → HasFreeSequenceOver N.carrier L.carrier R ∨
        IsReady N L S R (Guides.condSet M) from h W he
    rintro _ rfl
    exact Chosen.free_or_ready Guides.empty_mem_condSet (hMN Guides.condSet_mem) _ (hMN hS)
      (hMN hαM) hY hc1 hex hH
  rcases h1 with h1 | h1
  · exact h1.mono hNW (stage_subset hG hβ) fun _ h ↦ h
  -- The second step.
  obtain ⟨K, hK, he'⟩ := exists_step_eq hG hβ
  revert hK
  rw [eval_mixed D hS hΛ hb hβ ht2]
  intro hK he'
  have h2 := Chosen.free_of_ready Guides.empty_mem_condSet (hMW Guides.condSet_mem) _ (hMW hS)
    (hMW hαM) (hNW hY) h1 hc2 hK
  have hcs := congrArg CTM.carrier he'
  exact h2.mono (hNW.trans (subset_genericExtension _ hK.one_mem))
    (hcs.ge.trans (stage_subset hG (succ_mem_aleph2 hβ))) fun _ h ↦ h

end Steps

end TopologyByExample.Forcing.NamedOrder
