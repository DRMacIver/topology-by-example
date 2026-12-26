/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiPreservation.Stages
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.Layer007
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.OstaszewskiModels.TaskBook
import TopologyByExample.Forcing.QSetIteration.Hit
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Martin's axiom for the posets which keep a dense system

Let `T` be a dense system of neighbourhoods on `ω₁` in a model of GCH. We iterate with finite
supports all posets on `ω₁` which keep `T`. Then `T` is dense in the last model, which satisfies
Martin's axiom for `ℵ₁` dense sets and the posets of size at most `ℵ₁` which keep `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel Runs CanjarIteration

/-! ### Syntax -/

/-- The sequence `υ` is bad for the sequence `ρ` of conditions. -/
private def BadSeq (w T X W ρ υ : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc W W υ ∧ ∀ c ∈ W, ∃ y ∈ W, ZFSet.pair c y ∈ υ ∧ c ∈ y ∧ ∃ x ∈ W, c ∈ x ∧ ∃ n ∈ w,
    ∀ c' ∈ W, ∀ y' ∈ W, ZFSet.pair c' y' ∈ υ → (∃ p ∈ W, ∃ p' ∈ W, ZFSet.pair c p ∈ ρ ∧
      ZFSet.pair c' p' ∈ ρ ∧ Meet W X p p') → ¬ Nb T x n y'

private theorem delta0_badSeq (w T X W ρ υ : ℕ) : PureDelta0 (fun σ : ℕ → ZFSet.{u} ↦
    BadSeq (σ w) (σ T) (σ X) (σ W) (σ ρ) (σ υ)) :=
  (PureDelta0.isFunc W W υ).and (PureDelta0.ball W (PureDelta0.bex (W + 1)
    ((PureDelta0.pair_mem 1 0 (υ + 2)).and ((PureDelta0.mem 1 0).and (PureDelta0.bex (W + 2)
      ((PureDelta0.mem 2 0).and (PureDelta0.bex (w + 3) (PureDelta0.ball (W + 4)
        (PureDelta0.ball (W + 5) ((PureDelta0.pair_mem 1 0 (υ + 6)).imp
          ((PureDelta0.bex (W + 6) (PureDelta0.bex (W + 7) ((PureDelta0.pair_mem 7 1 (ρ + 8)).and
            ((PureDelta0.pair_mem 3 0 (ρ + 8)).and (delta0_meet (W + 8) (X + 8) 1 0))))).imp
              (delta0_nb (T + 6) 3 2 0).not)))))))))))

private theorem badSeq_iff {T X W ρ υ : ZFSet.{u}} (hρ : ZFSet.IsFunc W W ρ) :
    BadSeq ZFSet.omega T X W ρ υ ↔
      IsBad W T υ fun c c' ↦ Meet W X (apply ρ c) (apply ρ c') := by
  have hρi := isFunction_of_isFunc hρ
  have hρp {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply ρ c) ∈ ρ :=
    pair_apply_mem hρi ((dom_eq_of_isFunc hρ).symm ▸ hc)
  refine and_congr_right fun hυ ↦ forall₂_congr fun c hc ↦ ?_
  have hυi := isFunction_of_isFunc hυ
  have hυp {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply υ c) ∈ υ :=
    pair_apply_mem hυi ((dom_eq_of_isFunc hυ).symm ▸ hc)
  constructor
  · rintro ⟨y, hy, hcy, h₁, x, hx, hcx, n, hn, h⟩
    refine ⟨(apply_eq_of_mem hυi hcy).symm ▸ h₁, x, hx, hcx, n, hn, fun c' hc' hm ↦ ?_⟩
    exact h c' hc' _ (apply_mem_codomain hυ hc') (hυp hc') ⟨_, apply_mem_codomain hρ hc, _,
      apply_mem_codomain hρ hc', hρp hc, hρp hc', hm⟩
  · rintro ⟨h₁, x, hx, hcx, n, hn, h⟩
    refine ⟨_, apply_mem_codomain hυ hc, hυp hc, h₁, x, hx, hcx, n, hn, ?_⟩
    rintro c' hc' y' - hy' ⟨p, -, p', -, hp, hp', hm⟩
    rw [← apply_eq_of_mem hυi hy']
    rw [← apply_eq_of_mem hρi hp, ← apply_eq_of_mem hρi hp'] at hm
    exact h c' hc' hm

/-- The relation `X` on `W` is a preorder with largest element `∅` and has no bad sequences in the
model. -/
private def Allowed (N : Set ZFSet.{u}) (T X W : ZFSet.{u}) : Prop :=
  X ⊆ ZFSet.prod W W ∧ ((∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ X) ∧ (∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ X) ∧
    ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ X → ZFSet.pair η ζ ∈ X → ZFSet.pair ξ ζ ∈ X) ∧
  ∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc W W ρ →
    ¬ IsBad W T υ fun c c' ↦ Meet W X (apply ρ c) (apply ρ c')

/-- The condition on the iterand `R` for the listed relation `S`. -/
private def Task (N : Set ZFSet.{u}) (T R S W : ZFSet.{u}) : Prop :=
  (Allowed N T S W ∧ R = S) ∨ (¬ Allowed N T S W ∧ R = ZFSet.prod W W)

private theorem exists_task_formula : ∃ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Θ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ∀ R S W T : ZFSet.{u}, ∅ ∈ W →
      (Θ N (Avoid.env R S W (ZFSet.pair T ZFSet.omega)) ↔ Task N T R S W) := by
  let A (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop :=
    (∀ z ∈ σ 3, ∃ a ∈ σ 4, ∃ b ∈ σ 4, z = ZFSet.pair a b) ∧
    ((∀ ξ ∈ σ 4, ZFSet.pair ξ ξ ∈ σ 3) ∧
      (∀ ξ ∈ σ 4, ∀ z ∈ σ 4, (∀ x ∈ z, x ≠ x) → ZFSet.pair ξ z ∈ σ 3) ∧
      ∀ ξ ∈ σ 4, ∀ η ∈ σ 4, ∀ ζ ∈ σ 4, ZFSet.pair ξ η ∈ σ 3 → ZFSet.pair η ζ ∈ σ 3 →
        ZFSet.pair ξ ζ ∈ σ 3) ∧
    ∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc (σ 4) (σ 4) ρ → ¬ BadSeq (σ 0) (σ 1) (σ 3) (σ 4) ρ υ
  have hA : PureFormula A := by
    refine PureFormula.and (PureDelta0.ball 3 (.bex 5 (.bex 6 (.isPair 1 0 2)))).toPureFormula
      (PureFormula.and (PureDelta0.toPureFormula (.and (.ball 4 (.pair_mem 0 0 4))
      (.and (.ball 4 (.ball 5 (.imp (.ball 0 (PureDelta0.eq 0 0).not) (.pair_mem 1 0 5))))
        (.ball 4 (.ball 5 (.ball 6 (.imp (.pair_mem 2 1 6) (.imp (.pair_mem 1 0 6)
          (.pair_mem 2 0 6)))))))))
      (PureFormula.all (PureFormula.all (PureFormula.imp (PureDelta0.isFunc 6 6 1).toPureFormula
        (delta0_badSeq 2 3 5 6 1 0).toPureFormula.not))))
  let Θ (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop := ∃ x y, σ 3 = ZFSet.pair x y ∧
    ((A N (envCons y (envCons x σ)) ∧ σ 0 = σ 1) ∨
      (¬ A N (envCons y (envCons x σ)) ∧ ((∀ z ∈ σ 0, ∃ a ∈ σ 2, ∃ b ∈ σ 2, z = ZFSet.pair a b) ∧
        ∀ a ∈ σ 2, ∀ b ∈ σ 2, ZFSet.pair a b ∈ σ 0)))
  refine ⟨Θ, PureFormula.bex_pair 3 ((hA.and (PureDelta0.eq 2 3).toPureFormula).or (hA.not.and
    (PureDelta0.and (.ball 2 (.bex 5 (.bex 6 (.isPair 1 0 2)))) (.ball 4 (.ball 5
      (.pair_mem 1 0 4)))).toPureFormula)), fun N _ R S W T h0 ↦ ?_⟩
  have hAi : A N (envCons ZFSet.omega (envCons T (Avoid.env R S W (ZFSet.pair T ZFSet.omega)))) ↔
      Allowed N T S W := by
    refine and_congr (forall₂_congr fun z _ ↦ ZFSet.mem_prod.symm)
      (and_congr (and_congr_right fun _ ↦
      and_congr_left fun _ ↦ ?_)
      (forall₄_congr fun ρ _ υ _ ↦ imp_congr_right fun hρ ↦ (badSeq_iff hρ).not))
    refine ⟨fun h ξ hξ ↦ ?_, fun h ξ hξ z hz hz0 ↦ ?_⟩
    · exact h ξ hξ ∅ h0 fun x hx ↦ (ZFSet.notMem_empty x hx).elim
    · obtain rfl : z = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ hz0 x hx rfl
      exact h ξ hξ
  have hRi : ((∀ z ∈ R, ∃ a ∈ W, ∃ b ∈ W, z = ZFSet.pair a b) ∧
      ∀ a ∈ W, ∀ b ∈ W, ZFSet.pair a b ∈ R) ↔ R = ZFSet.prod W W := by
    refine ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_prod.mpr (h₁ z hz), fun hz ↦ ?_⟩, ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact h₂ a ha b hb
    · rintro rfl
      exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz, fun a ha b hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
  constructor
  · rintro ⟨x, y, hxy, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair T ZFSet.omega = ZFSet.pair x y from hxy)
    exact h.imp (fun h ↦ ⟨hAi.mp h.1, h.2⟩) fun h ↦ ⟨mt hAi.mpr h.1, hRi.mp h.2⟩
  · exact fun h ↦ ⟨T, ZFSet.omega, rfl, h.imp (fun h ↦ ⟨hAi.mpr h.1, h.2⟩)
      fun h ↦ ⟨mt hAi.mp h.1, hRi.mpr h.2⟩⟩

/-! ### The iteration -/

variable {M : CTM.{u}} {B : Book M} {T : ZFSet.{u}}

/-- A stage is good if in every extension its relation is a preorder with largest element `∅` which
keeps the system. -/
private theorem good_of_allowed (hT : NeighbourhoodSystem.IsSystem (sys T)) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Allowed (M.extend _ hK).carrier T (B.rel hβ K) (aleph1In M.carrier)) : B.Good β := by
  have hF := Book.name_mem (B := B) hβ
  have htr (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (ξ η ζ : ZFSet.{u})
      (h1 : ZFSet.pair ξ η ∈ B.rel hβ K) (h2 : ZFSet.pair η ζ ∈ B.rel hβ K) :
      ZFSet.pair ξ ζ ∈ B.rel hβ K := by
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact (h K hK).2.1.2.2 ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) :=
    (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) hF).mpr fun K hK ↦
      ⟨(h K hK).2.1.1, (h K hK).2.1.2.1, htr K hK⟩
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) hF hpre
    (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ))).mpr fun K hK ↦ ?_⟩
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  refine Keeps.hasCCC (T := T) ?_ hT
  unfold Keeps
  rw [h1]
  exact (h K hK).2.2

/-- **The iteration.** The system `T` is dense in all extensions, and the last model satisfies
Martin's axiom for the posets of size at most `ℵ₁` which keep the system. -/
theorem exists_keep_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hT : T ∈ M.carrier)
    (hTd : IsDenseSystemIn M.carrier T) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      IsDenseSystemIn (M.extend _ hG).carrier T ∧
      ∀ Q : ForcingPoset (M.extend _ hG).carrier,
        HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier) →
        Keeps (M.extend _ hG).carrier T Q.P Q.le → ∀ 𝒟 ∈ (M.extend _ hG).carrier,
        HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier) →
        (∀ D ∈ 𝒟, Q.IsDense D) → ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨Θ, hΘ, hspec⟩ := exists_task_formula.{u}
  have hsK {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1K {B : Book M} {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset hα) K) : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK
  obtain ⟨B, hB, hlate⟩ := Book.exists_task_book M hGCH hΘ (pair_mem hT omega_mem)
    fun B α hα K hK S hS ↦ by
      have hWK := hsK hα hK h1
      by_cases hA : Allowed (M.extend _ hK).carrier T S (aleph1In M.carrier)
      · exact ⟨S, hS, hA.1, (hspec _ _ _ _ _ h0).mpr (.inl ⟨hA, rfl⟩)⟩
      · exact ⟨_, prod_mem hWK hWK, subset_rfl, (hspec _ _ _ _ _ h0).mpr (.inr ⟨hA, rfl⟩)⟩
  -- the full relation is allowed where the system is dense
  have hstage {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (hd : IsDenseIn (M.extend _ hK).carrier T) :
      Allowed (M.extend _ hK).carrier T (B.rel hβ K) (aleph1In M.carrier) := by
    obtain ⟨F₀, -, h⟩ := hB β hβ
    rcases (hspec _ _ _ _ _ h0).mp (h K hK) with ⟨hA, he⟩ | ⟨-, he⟩
    · exact he ▸ hA
    · rw [he]
      refine ⟨subset_rfl, ⟨fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩,
        fun ξ hξ _ _ ζ hζ _ _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩⟩, ?_⟩
      have := keeps_prod (B := aleph1In M.carrier) hd
      unfold Keeps at this
      rwa [h1K (B.index_lt hβ) hK] at this
  have hdense := isDenseIn_of_keeps (B := B) hT hTd.2.2.2 fun β hβ _ K hK hd ↦ by
    unfold Keeps
    rw [h1K (B.index_lt hβ) hK]
    exact (hstage hβ hK hd).2.2
  have hgood (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) : B.Good β :=
    good_of_allowed hTd.2.2.1 hβ fun K hK ↦ hstage hβ hK (hdense _ _ K hK)
  refine ⟨B, fun G hG ↦ ⟨hTd.mono (subset_genericExtension _ hG.one_mem) (h1K B.index_top hG)
    (hdense _ _ G hG), fun Q hQ hQk 𝒟 h𝒟 h𝒟i h𝒟d ↦ ?_⟩⟩
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1N : aleph1In N = aleph1In M.carrier := h1K B.index_top hG
  -- add the whole poset to the family
  obtain ⟨π, hπ, l, hl, E, hE, hπf, hπ0, hπs, hls, hlπ, hEs, hEd, hED⟩ :=
    FilteredBook.exists_transfer (N := N) Q hQ (𝒟 := 𝒟 ∪ {Q.P})
      (union_mem h𝒟 (singleton_mem Q.P_mem)) (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
        rfl))) (hasInjectionIn_union_aleph1 h𝒟 (singleton_mem Q.P_mem) h𝒟i
        (hasInjectionIn_trans (singleton_mem Q.P_mem) omega_mem aleph1In_mem
          (isCountableIn_singleton Q.P_mem)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))) fun D hD ↦ by
        rcases ZFSet.mem_union.mp hD with hD | hD
        · exact h𝒟d D hD
        · rw [ZFSet.mem_singleton.mp hD]
          exact fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
  have hlk : Keeps N T (aleph1In N) l := hQk.pullback aleph1In_mem Q.P_mem hπ hπf hπs hlπ
  rw [h1N] at hπf hπs hls hlπ hEs hEd hED
  -- names for the order and the dense sets
  obtain ⟨σ, hσ, hσn, rfl⟩ := hl
  obtain ⟨τ, hτ, hτn, rfl⟩ := hE
  obtain ⟨F, hF, hFσ⟩ := FilteredBook.exists_nice B.mem B.func hσ hσn
  obtain ⟨FE, hFE, hFEτ⟩ := FilteredBook.exists_nice B.mem B.func hτ hτn
  obtain ⟨α₀, hα₀, hFs⟩ := fsNicePreorder_support_bound hF
  obtain ⟨αE, hαE, hFEs⟩ := fsNicePreorder_support_bound hFE
  obtain ⟨α₁, hα₁, h01, hE1⟩ := FilteredBook.exists_max hα₀ hαE
  obtain ⟨α, hα, hα₁α, hαΘ⟩ := hlate F hF α₁ hα₁
  have hsub := (h2o.mem hα).isTransitive _ hα₁α
  have hK := FilteredBook.isGeneric_stage M B.mem B.func hα hG
  have hKT : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hKN : (M.extend _ hK).carrier ⊆ N :=
    Book.extend_mono B.index_top (B.index_lt hα) (h2o.isTransitive _ hα) hG hK
  have hval : fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα))
      {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = val G σ :=
    (FilteredBook.evalRel_eq B.mem B.func hα hα₀ (fun _ h ↦ hsub (h01 h)) hFs hG hK rfl).trans
      (hFσ G hG hls)
  have hvalE : fsEvalRel M.carrier FE (genericSet (B.poset (B.index_lt hα))
      {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = val G τ :=
    (FilteredBook.evalRel_eq B.mem B.func hα hαE (fun _ h ↦ hsub (hE1 h)) hFEs hG hK rfl).trans
      (hFEτ G hG hEs)
  have hgs := genericSet_mem_genericExtension _ hK.toIsFilter
  have hEK : val G τ ∈ (M.extend _ hK).carrier :=
    hvalE ▸ fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (hsK hα hK) hFE hgs
  -- the relation is used at the stage `α`
  have hrel : B.rel hα {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} = val G σ := by
    rcases (hspec _ _ _ _ _ h0).mp (hαΘ _ hK) with ⟨-, he⟩ | ⟨hno, -⟩
    · exact he.trans hval
    refine (hno ?_).elim
    rw [hval]
    refine ⟨hls, ⟨fun ξ hξ ↦ (hlπ ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ)),
      fun ξ hξ ↦ (hlπ ξ hξ ∅ h0).mpr (hπ0.symm ▸ Q.le_one _ (apply_mem_codomain hπf hξ)),
      fun ξ hξ η hη ζ hζ h₁ h₂ ↦ (hlπ ξ hξ ζ hζ).mpr
        (Q.le_trans ((hlπ ξ hξ η hη).mp h₁) ((hlπ η hη ζ hζ).mp h₂))⟩, ?_⟩
    have := hlk.anti hKN (h1N.trans (h1K (B.index_lt hα) hK).symm)
    unfold Keeps at this
    rwa [h1K (B.index_lt hα) hK, h1N] at this
  obtain ⟨H, hH, hHs, hH0, hHu, hHd, hHm⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα (hgood α hα) hG
  rw [show fsEvalRel M.carrier (apply B.f α) _ = val G σ from hrel] at hHu hHd hHm
  obtain ⟨H', hH', h3, h4, h5, h6, h7⟩ := b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH hHs
    hH0 hHd fun γ hγ ↦ by
      have hγK := hsK hα hK (trans h1 hγ)
      have h1M := hsK hα hK h1
      have hEγ : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ val G τ) (aleph1In M.carrier) ∈
          (M.extend _ hK).carrier := sep_mem' h1M (by definable_terms)
      obtain ⟨η, hη, hηE⟩ := hHm _ hEγ fun ξ hξ ↦ by
        obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hη, h2⟩
      exact ⟨η, hη, (ZFSet.mem_sep.mp hηE).2⟩
  exact ⟨H', hH', h3, h4, h5, h6, fun D hD ↦ h7 D (ZFSet.mem_union.mpr (.inl hD))⟩

end TopologyByExample.Forcing.SubOstaszewski
