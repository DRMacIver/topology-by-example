/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Reaching
public import TopologyByExample.Forcing.ProperIteration.ReflectReals
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Families of reals at the stages of a countable support iteration

Consider a countable support iteration of proper posets of length `ω₂` with the `ℵ₂`-chain
condition and CH at all proper initial stages. These assumptions follow from the isomorphism
condition over a model of CH. A set of naturals belongs to the model of a stage if it is read by
a code with support in this stage. For a family `F` of sets of naturals in the last model we use
those members which are forced into `F` by conditions of the stage. An increasing test on the
sets of naturals which is definable in the last model holds at some stage of uncountable
cofinality for all sets of naturals of its model.

The arguments are those for the Laver iteration written by Codex (OpenAI's AI model) under the
direction of David R. MacIver, stated for all iterations of this kind.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

variable {M : CTM.{u}} (S : CSIterSpec M (aleph2In M.carrier))

/-- The iteration of full length. -/
abbrev full : ForcingPoset M.carrier := csIterPoset M S (ZFSet.mem_insert _ _)

variable {S} {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
  {Z A x a σ α β p : ZFSet.{u}} {T : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The model of a stage. -/
abbrev stage (hα : α ∈ aleph2In M.carrier) : CTM.{u} := M.extend _ (generic_upTo hG hα)

/-- The full generic extension. -/
abbrev finalModel := M.extend (full S) hG

/-- Ground sets remain in the full extension. -/
theorem ground_subset : M.carrier ⊆ (finalModel hG).carrier :=
  subset_genericExtension _ hG.one_mem

/-- Each initial stage is included in the full model. -/
theorem stage_subset {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    (stage hG hα).carrier ⊆ (finalModel hG).carrier := by
  have h := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- The final ω₂ agrees with the length of the iteration. -/
theorem length_eq_of_chStages (hAll : CHStages S) :
    aleph2In (finalModel hG).carrier = aleph2In M.carrier :=
  proper_and_aleph2CC_preserves_alephNat M _ (hAll.isProper_stage (ZFSet.mem_insert _ _))
    hAll.aleph2CC hG 2

/-- A power set of a countable ground set computed at an early stage
still has size at most ℵ₁ in the full extension. -/
theorem small_of_chStages (hAll : CHStages S) {α Z : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier)
    (hz : Z ∈ M.carrier) (hc : IsCountableIn M.carrier Z) :
    HasInjectionIn (finalModel hG).carrier
      (powersetIn (stage hG hα).carrier Z) (aleph1In (finalModel hG).carrier) := by
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)
  have hk := csIter_generic_restrict S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG
  let A := (stage hG hα).carrier
  have : TransitiveModel A := (stage hG hα).model
  have hg : M.carrier ⊆ A := subset_genericExtension P hk.one_mem
  have hp := hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hα)
  have he : aleph1In (finalModel hG).carrier = aleph1In A :=
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG).trans
      (proper_preserves_aleph1 M P hp hk).symm
  obtain ⟨f, hf, hfi⟩ := hc
  have hu : HasInjectionIn A Z ZFSet.omega := ⟨f, hg hf, hfi⟩
  obtain ⟨e, hem, hei⟩ := hasInjectionIn_trans (powersetIn_mem (hg hz))
    (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn (hg hz) omega_mem hu)
    (hAll.ch hα hk)
  rw [he]
  exact ⟨e, stage_subset hG hα hem, hei⟩

variable (S) in
/-- All the conditions in a code have support contained in the indicated stage. -/
def Early (Z σ β : ZFSet.{u}) : Prop :=
  ∀ t ∈ dom (check (full S).one Z), ∀ p ∈ (full S).P,
    ZFSet.pair t p ∈ σ → ∀ i ∈ dom p, i ∈ β

/-- This predicate is definable even in the full extension. -/
theorem early_def (hz : Z ∈ M.carrier) : Definable2 (finalModel hG).carrier (Early S Z) :=
  DefinablePred.ball_const trans (ground_subset hG
    (dom_mem (check_mem (full S).one_mem hz)))
    (DefinablePred.ball_const trans (ground_subset hG (full S).P_mem)
      ((PureDelta0.pair_mem 1 0 2).toDefinablePred.imp
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred))

/-- An early code remains early at all larger stages. -/
theorem Early.mono (he : Early S Z σ β) (h : β ⊆ α) : Early S Z σ α :=
  fun t ht p hp hy _ hi ↦ h (he t ht p hp hy _ hi)

variable (S) in
/-- A set is read by an early code. -/
def Appears (G : Set ZFSet.{u}) (Z x β : ZFSet.{u}) : Prop :=
  ∃ σ ∈ codes (full S) Z, val G σ = x ∧ Early S Z σ β

/-- The stage at which a set first appears can be tested in the full model. -/
theorem appears_def (hz : Z ∈ M.carrier) :
    Definable2 (finalModel hG).carrier (Appears S G Z) := by
  have he := code_eval_def (full S) hG
    (N := (finalModel hG).carrier) (fun _ h ↦ h) hz
  refine (DefinablePred.bex_const trans
    (ground_subset hG (codes_mem (full S) hz))
    ((he.reindex (fun | 0 => 0 | _ => 1)).and
      ((early_def hG hz).reindex (fun | 0 => 0 | _ => 2)))).of_iff fun ρ _ ↦ ?_
  exact ⟨fun ⟨σ, hs, ⟨_, he⟩, hn⟩ ↦ ⟨σ, hs, he, hn⟩,
    fun ⟨σ, hs, he, hn⟩ ↦ ⟨σ, hs, ⟨hs, he⟩, hn⟩⟩

/-- Appearing at an early stage implies appearing later. -/
theorem Appears.mono (ha : Appears S G Z x β) (h : β ⊆ α) : Appears S G Z x α := by
  obtain ⟨σ, hs, he, hn⟩ := ha
  exact ⟨σ, hs, he, Early.mono hn h⟩

/-- Initial segment poset. -/
abbrev poset (hβ : β ∈ aleph2In M.carrier) :=
  csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)

/-- Genericity of the restriction of the full filter. -/
abbrev stageGeneric (hβ : β ∈ aleph2In M.carrier) :=
  generic_upTo hG hβ

/-- Ground sets belong to every stage. -/
theorem ground_stage (hβ : β ∈ aleph2In M.carrier) :
    M.carrier ⊆ (stage hG hβ).carrier :=
  subset_genericExtension (poset (S := S) hβ) (stageGeneric hG hβ).one_mem

/-- Membership in the early poset amounts to a support bound. -/
theorem poset_iff (hβ : β ∈ aleph2In M.carrier) :
    p ∈ (poset (S := S) hβ).P ↔ p ∈ (full S).P ∧ dom p ⊆ β := by
  constructor
  · intro hp
    exact ⟨csIterP_mono S (trans aleph2In_mem hβ) aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ hβ) hp,
      ((mem_csIterP S (ZFSet.mem_insert_of_mem _ hβ)).mp hp).2.2.1⟩
  · rintro ⟨hp, hsub⟩
    have hh := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp
    have hr : restrict p β = p := by
      ext z
      rw [mem_restrict]
      refine ⟨fun h ↦ h.1, fun hz ↦ ?_⟩
      obtain ⟨γ, v, he⟩ := hh.2.1.1 z hz
      exact ⟨hz, γ, hsub (mem_dom.mpr ⟨v, he ▸ hz⟩), v, he⟩
    exact hr ▸ csIterP_restrict_mem S (isOrdinal_aleph2In.mem hβ)
      (trans aleph2In_mem hβ) aleph2In_mem hp

/-- Early codes are precisely the codes for the initial segment. -/
theorem code_iff (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier) :
    σ ∈ codes (poset (S := S) hβ) Z ↔ σ ∈ codes (full S) Z ∧ Early S Z σ β := by
  rw [mem_codes _ hz, mem_codes _ hz]
  constructor
  · rintro ⟨hs, hsub⟩
    refine ⟨⟨hs, fun y hy ↦ ?_⟩, fun t _ p _ he _ hi ↦
      ((poset_iff (S := S) hβ).mp (ZFSet.pair_mem_prod.mp (hsub he)).2).2 hi⟩
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ((poset_iff (S := S) hβ).mp hp).1⟩
  · rintro ⟨⟨hs, hsub⟩, he⟩
    refine ⟨hs, fun y hy ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, (poset_iff (S := S) hβ).mpr
      ⟨hp, fun _ hi ↦ he t ht p hp hy _ hi⟩⟩

include hG in
/-- Early codes have the same interpretation in the full generic. -/
theorem early_val (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hs : σ ∈ codes (poset (S := S) hβ) Z) :
    val (upTo (S := S) β G) σ = val G σ := by
  ext z
  rw [bit _ (stageGeneric hG hβ).one_mem hz hs,
    bit _ hG.one_mem hz ((code_iff (S := S) hβ hz).mp hs).1]
  exact ⟨fun ⟨p, hp, he⟩ ↦ ⟨p, hp.2, he⟩, fun ⟨p, hp, he⟩ ↦ ⟨p,
    ⟨(ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 he)).2, hp⟩, he⟩⟩

/-- For subsets of a ground set the code test detects membership in
the corresponding extension. -/
theorem appears_iff (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hsub : x ⊆ Z) : Appears S G Z x β ↔ x ∈ (stage hG hβ).carrier := by
  constructor
  · rintro ⟨σ, hs, he, hn⟩
    have hσ := (code_iff (S := S) hβ hz).mpr ⟨hs, hn⟩
    exact ⟨_, trans (codes_mem _ hz) hσ, code_name _ hz hσ, (early_val hG hβ hz hσ).trans he⟩
  · intro hx
    obtain ⟨σ, hs, he⟩ := exists_code _ (stageGeneric hG hβ) hz hx hsub
    exact ⟨_, ((code_iff (S := S) hβ hz).mp hs).1, (early_val hG hβ hz hs).symm.trans he,
      ((code_iff (S := S) hβ hz).mp hs).2⟩

/-- Each individual condition has bounded support if it occurs
by a stage of uncountable cofinality. -/
theorem bounded_support (hc : CountablyBounded (finalModel hG).carrier α)
    (hp : p ∈ (full S).P) (hs : dom p ⊆ α) :
    ∃ β ∈ α, dom p ⊆ β := by
  have hh := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp
  obtain ⟨e, he, hei⟩ := hh.2.2.2.1
  exact hc _ (ground_subset hG (dom_mem hh.1)) hs ⟨e, ground_subset hG he, hei⟩

variable (S) in
/-- The number `z` is put into the set by a condition with support in `β`. -/
def BitBy (G : Set ZFSet.{u}) (σ z β : ZFSet.{u}) :=
  ∃ p ∈ G, ZFSet.pair (check (full S).one z) p ∈ σ ∧ dom p ⊆ β

theorem bitBy_def (hs : σ ∈ M.carrier) :
    Definable2 (finalModel hG).carrier (BitBy S G σ) := by
  have hK : genericSet (full S) G ∈ (finalModel hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have ho := ground_subset hG (full S).one_mem
  have hd := definable2_check ho
  have hmem := (Delta0Pred.pair_mem_const trans nonempty (ground_subset hG hs) 1 0).toDefinable
  refine (DefinablePred.ex ((hd.reindex (fun | 0 => 1 | _ => 0)).and
    (DefinablePred.bex_const trans hK (hmem.and
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred)))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨t, _, rfl, p, hp, he, hi⟩
    exact ⟨p, (mem_genericSet hG.subset).mp hp, he, fun _ h ↦ hi _ h⟩
  · rintro ⟨p, hp, he, hi⟩
    exact ⟨_, check_mem ho (hρ 0), rfl, p, (mem_genericSet hG.subset).mpr hp, he, fun _ h ↦ hi h⟩

include hG in
theorem cut_down (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hs : σ ∈ codes (full S) Z)
    (hh : ∀ z ∈ val G σ, BitBy S G σ z β) : Appears S G Z (val G σ) β := by
  let T := dom (check (full S).one Z)
  let τ := ZFSet.pairSep (fun t p ↦ ZFSet.pair t p ∈ σ) T (poset (S := S) hβ).P
  have ht : τ ∈ codes (poset (S := S) hβ) Z := by
    have hd : Definable2 M.carrier (fun t p ↦ ZFSet.pair t p ∈ σ) :=
      (Delta0Pred.pair_mem_const trans nonempty
      (trans (codes_mem _ hz) hs) 0 1).toDefinable
    refine (mem_codes _ hz).mpr ⟨pairSep_mem hd
      (dom_mem (check_mem (full S).one_mem hz))
      (poset (S := S) hβ).P_mem, fun y hy ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩
  obtain ⟨ht', he⟩ := (code_iff (S := S) hβ hz).mp ht
  refine ⟨τ, ht', ZFSet.ext fun z ↦ ?_, he⟩
  rw [bit _ hG.one_mem hz ht']
  constructor
  · rintro ⟨p, hp, hm⟩
    obtain ⟨t, -, q, -, hq, hy⟩ := ZFSet.mem_pairSep.mp hm
    exact (bit _ hG.one_mem hz hs).mpr ⟨p, hp, hq.symm ▸ hy⟩
  · intro h
    obtain ⟨p, hp, hy, hdom⟩ := hh z h
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 hy)).1
    exact ⟨p, hp, ZFSet.mem_pairSep.mpr ⟨_, ht, _,
      (poset_iff (S := S) hβ).mpr ⟨hG.subset hp, hdom⟩, rfl, hy⟩⟩

/-- At a stage of uncountable cofinality all subsets of a countable
ground set have already appeared strictly earlier. -/
theorem earlier (ha : α ⊆ aleph2In M.carrier) (ho : α.IsOrdinal)
    (hm : α ∈ M.carrier) (hc : CountablyBounded (finalModel hG).carrier α)
    (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z)
    (hx : x ∈ (finalModel hG).carrier) (hsub : x ⊆ Z) (he : Appears S G Z x α) :
    ∃ β ∈ α, Appears S G Z x β := by
  obtain ⟨σ, hs, rfl, hn⟩ := he
  have hh (z) (hy : z ∈ val G σ) : ∃ β ∈ α, BitBy S G σ z β := by
    obtain ⟨p, hp, hj⟩ := (bit _ hG.one_mem hz hs).mp hy
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 hj)).1
    have hdom : dom p ⊆ α := fun _ hi ↦ hn _ ht p (hG.subset hp) hj _ hi
    obtain ⟨β, hb, hi⟩ := bounded_support hG hc (hG.subset hp) hdom
    exact ⟨β, hb, p, hp, hj, hi⟩
  obtain ⟨e, hem, hei⟩ := hzc
  have hx' := isCountableIn_of_subset hx (ground_subset hG hz) hsub
    ⟨e, ground_subset hG hem, hei⟩
  obtain ⟨β, hb, hh'⟩ := hc.bound (ground_subset hG hm) hx hx'
    (bitBy_def hG (trans (codes_mem _ hz) hs)) hh
  refine ⟨β, hb, cut_down hG (ha hb) hz hs fun z hy ↦ ?_⟩
  obtain ⟨γ, hg, p, hp, hj, hd⟩ := hh' z hy
  exact ⟨p, hp, hj, fun _ hi ↦ (ho.mem hb).isTransitive _ hg (hd hi)⟩

/-- The length of the iteration is regular in the full extension. -/
theorem regular_of_chStages (hAll : CHStages S) :
    IsRegularCardinalIn (finalModel hG).carrier (aleph2In M.carrier) := by
  rw [← length_eq_of_chStages hG hAll]
  exact (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).1

/-- The first uncountable cardinal of the full extension is below the length. -/
theorem first_lt_of_chStages (hAll : CHStages S) :
    aleph1In (finalModel hG).carrier ∈ aleph2In M.carrier := by
  rw [← length_eq_of_chStages hG hAll]
  exact aleph1In_mem_aleph2In

/-- Every subset of a countable ground set appears in some proper initial extension. -/
theorem appears_of_chStages (hAll : CHStages S) (hz : Z ∈ M.carrier)
    (hzc : IsCountableIn M.carrier Z)
    (hx : x ∈ (finalModel hG).carrier) (hsub : x ⊆ Z) :
    ∃ β ∈ aleph2In M.carrier, Appears S G Z x β := by
  obtain ⟨σ, hs, he⟩ := exists_code _ hG hz hx hsub
  have hc := countablyBounded_of_regular (ground_subset hG aleph2In_mem)
    (regular_of_chStages hG hAll)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  refine earlier hG (fun _ h ↦ h) isOrdinal_aleph2In aleph2In_mem hc hz hzc hx hsub
    ⟨σ, hs, he, fun _ _ p hp _ _ hi ↦ ?_⟩
  exact ((mem_csIterP S (ZFSet.mem_insert _ _)).mp hp).2.2.1 hi

/-- Bound the reflection stages needed on a family of size at most ℵ₁. -/
theorem uniform_of_chStages (hAll : CHStages S) (ha : A ∈ (finalModel hG).carrier)
    (hs : HasInjectionIn (finalModel hG).carrier A (aleph1In (finalModel hG).carrier))
    (hd : Definable2 (finalModel hG).carrier T)
    (h : ∀ x ∈ A, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ A, ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ β ∈ aleph2In M.carrier, ∀ x ∈ A, T x β := by
  obtain ⟨β, hb, hh⟩ := regular_bound (ground_subset hG aleph2In_mem) (regular_of_chStages hG hAll)
    (first_lt_of_chStages hG hAll) ha hs hd h
  refine ⟨β, hb, fun x hx ↦ ?_⟩
  obtain ⟨γ, hg, ht⟩ := hh x hx
  exact hm x hx γ β ((isOrdinal_aleph2In.mem hb).isTransitive _ hg) ht

/-- Reflect an increasing definable test on subsets of a countable ground set
to a stage of uncountable cofinality in any given reaching set. -/
theorem reflect_on {R : ZFSet.{u}} (hAll : CHStages S)
    (hR : TrivialGluing.Reaching (finalModel hG).carrier R) (hz : Z ∈ M.carrier)
    (hc : IsCountableIn M.carrier Z) (hd : Definable2 (finalModel hG).carrier T)
    (h : ∀ x ∈ powersetIn (finalModel hG).carrier Z, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ powersetIn (finalModel hG).carrier Z,
      ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ∈ R ∧ CountablyBounded (finalModel hG).carrier α ∧
      ∀ x ∈ powersetIn (stage hG hα).carrier Z, T x α := by
  let U := powersetIn (finalModel hG).carrier Z
  let P (β γ : ZFSet.{u}) := ∀ x ∈ U, Appears S G Z x β → T x γ
  have hz' := ground_subset hG hz
  have hP : Definable2 (finalModel hG).carrier P :=
    DefinablePred.ball_const trans (powersetIn_mem hz')
      (((appears_def hG hz).reindex (fun | 0 => 0 | _ => 1)).imp
        (hd.reindex (fun | 0 => 0 | _ => 2)))
  have hmono (β γ δ) (hsub : γ ⊆ δ) (hp : P β γ) : P β δ :=
    fun x hx he ↦ hm x hx γ δ hsub (hp x hx he)
  have hh (β) (hb : β ∈ aleph2In M.carrier) : ∃ γ ∈ aleph2In M.carrier, β ∈ γ ∧ P β γ := by
    let A := powersetIn (stage hG hb).carrier Z
    have ha : A ∈ (finalModel hG).carrier :=
      stage_subset hG hb (powersetIn_mem (ground_stage hG hb hz))
    have hsub : A ⊆ U := fun x hx ↦ by
      obtain ⟨hx', hs⟩ := (mem_powersetIn (ground_stage hG hb hz)).mp hx
      exact (mem_powersetIn hz').mpr ⟨stage_subset hG hb hx', hs⟩
    obtain ⟨γ, hg, hγ⟩ := uniform_of_chStages hG hAll ha (small_of_chStages hG hAll hb hz hc) hd
      (fun x hx ↦ h x (hsub hx)) (fun x hx ↦ hm x (hsub hx))
    have hpg : P β γ := fun x hx he ↦ by
      have hs := ((mem_powersetIn hz').mp hx).2
      exact hγ x ((mem_powersetIn (ground_stage hG hb hz)).mpr
        ⟨(appears_iff hG hb hz hs).mp he, hs⟩)
    rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
      hl | rfl | hl
    · exact ⟨γ, hg, hl, hpg⟩
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 β hb, ZFSet.mem_insert _ _,
        hmono _ _ _ (fun _ hh ↦ ZFSet.mem_insert_of_mem _ hh) hpg⟩
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 β hb, ZFSet.mem_insert _ _,
        hmono _ _ _ (fun _ hh ↦ ZFSet.mem_insert_of_mem _
          ((isOrdinal_aleph2In.mem hb).isTransitive _ hl hh)) hpg⟩
  have htest : TrivialAutomorphisms.ClosureTest (finalModel hG).carrier P := by
    refine ⟨hP, ?_, ?_⟩ <;> rw [length_eq_of_chStages hG hAll]
    · exact hh
    · exact fun β _ γ _ δ hd hg ↦ hmono β γ δ ((isOrdinal_aleph2In.mem hd).isTransitive _ hg)
  obtain ⟨α, ha, hαR, hca, hhα⟩ := hR P htest
  rw [length_eq_of_chStages hG hAll] at ha
  refine ⟨α, ha, hαR, hca, fun x hx ↦ ?_⟩
  obtain ⟨hxa, hs⟩ := (mem_powersetIn (ground_stage hG ha hz)).mp hx
  have hxf := stage_subset hG ha hxa
  obtain ⟨β, hb, he⟩ := earlier hG (isOrdinal_aleph2In.isTransitive _ ha)
    (isOrdinal_aleph2In.mem ha) (trans aleph2In_mem ha) hca hz hc hxf hs
    ((appears_iff hG ha hz hs).mpr hxa)
  obtain ⟨γ, hg, hbg, hp⟩ := hhα β hb
  exact hp x ((mem_powersetIn hz').mpr ⟨hxf, hs⟩)
    (Appears.mono he (((isOrdinal_aleph2In.mem ha).mem hg).isTransitive _ hbg))

/-- Reflect an increasing definable test on subsets of a countable ground set
to a single initial stage of uncountable cofinality. -/
theorem reflect_of_chStages (hAll : CHStages S) (hz : Z ∈ M.carrier)
    (hc : IsCountableIn M.carrier Z) (hd : Definable2 (finalModel hG).carrier T)
    (h : ∀ x ∈ powersetIn (finalModel hG).carrier Z, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ powersetIn (finalModel hG).carrier Z,
      ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∀ x ∈ powersetIn (stage hG hα).carrier Z, T x α :=
  let ⟨α, ha, _, h⟩ := reflect_on hG hAll TrivialGluing.reaching_aleph2 hz hc hd h hm
  ⟨α, ha, h⟩

variable (S) in
/-- The ground relation between conditions and codes recording forced membership in σ. -/
def witnesses (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p τ ↦ ForcesMem (full S) p τ σ)
    (full S).P (codes (full S) ZFSet.omega)

private theorem witnesses_mem (hs : σ ∈ M.carrier) : witnesses S σ ∈ M.carrier := by
  have hd : Definable2 M.carrier (fun p τ ↦ ForcesMem (full S) p τ σ) :=
    ((definable3_forcesMem (full S)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hs
  exact pairSep_mem hd (full S).P_mem (codes_mem _ omega_mem)

variable (S) in
/-- A real read by an early code, with membership certified by an early condition. -/
def Trace (G : Set ZFSet.{u}) (σ a β : ZFSet.{u}) : Prop :=
  ∃ τ ∈ codes (full S) ZFSet.omega, val G τ = a ∧ Early S ZFSet.omega τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ ZFSet.pair p τ ∈ witnesses S σ

/-- Enlarging the stage preserves witnessed membership. -/
theorem Trace.mono (ht : Trace S G σ a β) (hs : β ⊆ α) : Trace S G σ a α := by
  obtain ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ := ht
  exact ⟨τ, hτ, he, Early.mono hn hs, p, hp, fun _ h ↦ hs (hd h), hw⟩

/-- The final model can test when a real belongs to the trace. -/
theorem trace_def (hs : σ ∈ M.carrier) :
    Definable2 (finalModel hG).carrier (Trace S G σ) := by
  have he := code_eval_def (full S) hG
    (N := (finalModel hG).carrier) (fun _ h ↦ h) omega_mem
  have hw := ground_subset hG (witnesses_mem (S := S) hs)
  have hK : genericSet (full S) G ∈ (finalModel hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  refine (DefinablePred.bex_const trans
    (ground_subset hG (codes_mem (full S) omega_mem))
    (he.and (((early_def hG omega_mem).reindex (fun | 0 => 0 | _ => 2)).and
      (DefinablePred.bex_const trans hK
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred.and
          (Delta0Pred.pair_mem_const trans nonempty hw 0 1).toDefinable))))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩ ↦
    ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, hw⟩,
    fun ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ ↦
      ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h, hw⟩⟩

/-- Every real in the family belongs to the trace at some proper stage. -/
theorem trace_eventually_of_chStages (hAll : CHStages S) (hs : σ ∈ M.carrier)
    (hn : IsName (full S).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, Trace S G σ a α := by
  obtain ⟨ham, hsub⟩ := (mem_powersetIn omega_mem).mp has
  obtain ⟨β, hb, τ, ht, he, hearly⟩ := appears_of_chStages hG hAll omega_mem
    (hasInjectionIn_refl omega_mem) ham hsub
  rw [← he] at ha
  obtain ⟨p, hp, hw⟩ := (truth_mem hG (trans (codes_mem _ omega_mem) ht) hs
    (code_name _ omega_mem ht) hn).mp ha
  have hc := countablyBounded_of_regular (ground_subset hG aleph2In_mem)
    (regular_of_chStages hG hAll)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  obtain ⟨γ, hg, hd⟩ := bounded_support hG hc (hG.subset hp)
    ((mem_csIterP S (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
  have hh : ZFSet.pair p τ ∈ witnesses S σ :=
    ZFSet.mem_pairSep.mpr ⟨p, hG.subset hp, τ, ht, rfl, hw⟩
  rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
    hl | rfl | hl
  · exact ⟨γ, hg, τ, ht, he, Early.mono hearly ((isOrdinal_aleph2In.mem hg).isTransitive _ hl),
      p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp,
      fun _ h ↦ (isOrdinal_aleph2In.mem hb).isTransitive _ hl (hd h), hh⟩

/-- A trace member belongs to the actual family and to the indicated stage. -/
theorem trace_sound (hβ : β ∈ aleph2In M.carrier) (hs : σ ∈ M.carrier)
    (hn : IsName (full S).P σ) (ht : Trace S G σ a β) (has : a ⊆ ZFSet.omega) :
    a ∈ val G σ ∧ a ∈ (stage hG hβ).carrier := by
  obtain ⟨τ, hτ, rfl, he, p, hp, _, hw⟩ := ht
  obtain ⟨q, -, ρ, -, heq, hf⟩ := ZFSet.mem_pairSep.mp hw
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨(truth_mem hG (trans (codes_mem _ omega_mem) hτ) hs
    (code_name _ omega_mem hτ) hn).mpr ⟨_, hp, hf⟩,
    (appears_iff hG hβ omega_mem has).mp ⟨_, hτ, rfl, he⟩⟩

/-- The initial model can define its own trace using just the restricted generic. -/
theorem trace_early_def (hβ : β ∈ aleph2In M.carrier) (hs : σ ∈ M.carrier) :
    Definable1 (stage hG hβ).carrier (fun a ↦ Trace S G σ a β) := by
  let N := (stage hG hβ).carrier
  have : TransitiveModel N := (stage hG hβ).model
  have hk := stageGeneric hG hβ
  have hK : genericSet (poset (S := S) hβ) (upTo (S := S) β G) ∈ N :=
    genericSet_mem_genericExtension _ hk.toIsFilter
  have he := code_eval_def (poset (S := S) hβ) hk (N := N) (fun _ h ↦ h) omega_mem
  have hw := ground_stage hG hβ (witnesses_mem (S := S) hs)
  refine (DefinablePred.bex_const trans (ground_stage hG hβ (codes_mem (poset
    (S := S) hβ) omega_mem))
    (he.and (DefinablePred.bex_const trans hK
      (Delta0Pred.pair_mem_const trans nonempty hw 0 1).toDefinable))).of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨τ, ht, ⟨_, he⟩, p, hp, hw⟩
    obtain ⟨ht', hearly⟩ := (code_iff (S := S) hβ omega_mem).mp ht
    obtain ⟨hp', hpG⟩ := (mem_genericSet hk.subset).mp hp
    exact ⟨τ, ht', (early_val hG hβ omega_mem ht).symm.trans he, hearly, p, hpG,
      ((poset_iff (S := S) hβ).mp hp').2, hw⟩
  · rintro ⟨τ, ht, he, hearly, p, hp, hd, hw⟩
    have ht' := (code_iff (S := S) hβ omega_mem).mpr ⟨ht, hearly⟩
    exact ⟨τ, ht', ⟨ht', (early_val hG hβ omega_mem ht').trans he⟩,
      p, (mem_genericSet hk.subset).mpr ⟨(poset_iff (S := S) hβ).mpr ⟨hG.subset hp, hd⟩, hp⟩, hw⟩

/-! ### Iterations satisfying the isomorphism condition -/

section

variable (hAll : AllPic S) (hCH : CHIn M.carrier)
include hAll hCH

@[inherit_doc length_eq_of_chStages]
theorem length_eq : aleph2In (finalModel hG).carrier = aleph2In M.carrier :=
  length_eq_of_chStages hG (hAll.chStages hCH)

@[inherit_doc small_of_chStages]
theorem small {α Z : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hc : IsCountableIn M.carrier Z) :
    HasInjectionIn (finalModel hG).carrier
      (powersetIn (stage hG hα).carrier Z) (aleph1In (finalModel hG).carrier) :=
  small_of_chStages hG (hAll.chStages hCH) hα hz hc

@[inherit_doc regular_of_chStages]
theorem regular : IsRegularCardinalIn (finalModel hG).carrier (aleph2In M.carrier) :=
  regular_of_chStages hG (hAll.chStages hCH)

@[inherit_doc first_lt_of_chStages]
theorem first_lt : aleph1In (finalModel hG).carrier ∈ aleph2In M.carrier :=
  first_lt_of_chStages hG (hAll.chStages hCH)

@[inherit_doc appears_of_chStages]
theorem appears (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z)
    (hx : x ∈ (finalModel hG).carrier) (hsub : x ⊆ Z) :
    ∃ β ∈ aleph2In M.carrier, Appears S G Z x β :=
  appears_of_chStages hG (hAll.chStages hCH) hz hzc hx hsub

@[inherit_doc uniform_of_chStages]
theorem uniform (ha : A ∈ (finalModel hG).carrier)
    (hs : HasInjectionIn (finalModel hG).carrier A (aleph1In (finalModel hG).carrier))
    (hd : Definable2 (finalModel hG).carrier T)
    (h : ∀ x ∈ A, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ A, ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ β ∈ aleph2In M.carrier, ∀ x ∈ A, T x β :=
  uniform_of_chStages hG (hAll.chStages hCH) ha hs hd h hm

@[inherit_doc reflect_of_chStages]
theorem reflect (hz : Z ∈ M.carrier) (hc : IsCountableIn M.carrier Z)
    (hd : Definable2 (finalModel hG).carrier T)
    (h : ∀ x ∈ powersetIn (finalModel hG).carrier Z, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ powersetIn (finalModel hG).carrier Z,
      ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∀ x ∈ powersetIn (stage hG hα).carrier Z, T x α :=
  reflect_of_chStages hG (hAll.chStages hCH) hz hc hd h hm

@[inherit_doc trace_eventually_of_chStages]
theorem trace_eventually (hs : σ ∈ M.carrier) (hn : IsName (full S).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, Trace S G σ a α :=
  trace_eventually_of_chStages hG (hAll.chStages hCH) hs hn ha has

end

end TopologyByExample.Forcing.StageReflect
