/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouringRow.ColourStages
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.Layer007
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Stages
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Martin's axiom for the posets which keep two colouring posets ccc

Let `D` be a colour pair in a model of GCH. We iterate with finite supports, in length `ω₂`, all
allowed relations on `ω₁`. Besides, if `A` is a relation on `ω₁` and some allowed relation has a map
into the subsets of `ω₁` with all pairs in `A` whose union over a generic filter is uncountable,
then a relation of this kind is used. In the last model `D` is a colour pair, each poset of size
at most `ℵ₁` whose products with the two colouring posets are ccc has filters for `ℵ₁` dense sets,
and each relation `A` for which there are such allowed relations in the intermediate models has an
uncountable set with all pairs in `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin CanjarIteration

/-- The relation `e` gives to each condition of the order `R` on `O` a subset of `O` with all pairs
in `A`, which grows with the condition and can be extended to contain large elements. -/
structure IsCliqueMap (O A R e : ZFSet.{u}) : Prop where
  mono : ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R → ∀ ζ ∈ O, ZFSet.pair η ζ ∈ e → ZFSet.pair ξ ζ ∈ e
  clique : ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ ζ' ∈ O, ZFSet.pair ξ ζ ∈ e → ZFSet.pair ξ ζ' ∈ e → ζ ≠ ζ' →
    ZFSet.pair ζ ζ' ∈ A
  dense : ∀ ξ ∈ O, ∀ γ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ ζ ∈ O, γ ∈ ζ ∧ ZFSet.pair η ζ ∈ e

/-! ### Syntax -/

/-- The relation `R` is allowed and has a clique map for `A`. -/
private def Useful (N : Set ZFSet.{u}) (S₀ S₁ O A R : ZFSet.{u}) : Prop :=
  Allowed N S₀ S₁ R O ∧ ∃ e ∈ N, IsCliqueMap O A R e

/-- The condition on the iterand `R` for the listed relation `A`. -/
private def Task (N : Set ZFSet.{u}) (S₀ S₁ R A O : ZFSet.{u}) : Prop :=
  (Allowed N S₀ S₁ A O ∧ R = A) ∨ (¬ Allowed N S₀ S₁ A O ∧
    (Useful N S₀ S₁ O A R ∨ ((¬ ∃ R' ∈ N, Useful N S₀ S₁ O A R') ∧ R = ZFSet.prod O O)))

private theorem linked_def : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    HechlerSouslin.Linked T (ρ 2) (ρ 1) (ρ 0)) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have h5 := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact h5.toPureFormula.all.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Allowed relations as a property of the assignment `S₀, S₁, R, O`. -/
private def AllowedF (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop :=
  (∀ z ∈ σ 2, ∃ a ∈ σ 3, ∃ b ∈ σ 3, z = ZFSet.pair a b) ∧
    ((∀ ξ ∈ σ 3, ZFSet.pair ξ ξ ∈ σ 2) ∧
      (∀ ξ ∈ σ 3, ∀ z ∈ σ 3, (∀ x ∈ z, x ≠ x) → ZFSet.pair ξ z ∈ σ 2) ∧
      ∀ ξ ∈ σ 3, ∀ η ∈ σ 3, ∀ ζ ∈ σ 3, ZFSet.pair ξ η ∈ σ 2 → ZFSet.pair η ζ ∈ σ 2 →
        ZFSet.pair ξ ζ ∈ σ 2) ∧ HechlerSouslin.Linked N (σ 0) (σ 3) (σ 2) ∧
      HechlerSouslin.Linked N (σ 1) (σ 3) (σ 2)

private theorem allowedF_def : PureFormula (AllowedF.{u}) :=
  PureFormula.and (PureDelta0.ball 2 (.bex 4 (.bex 5 (.isPair 1 0 2)))).toPureFormula
    (PureFormula.and (PureDelta0.toPureFormula (.and (.ball 3 (.pair_mem 0 0 3))
      (.and (.ball 3 (.ball 4 (.imp (.ball 0 (PureDelta0.eq 0 0).not) (.pair_mem 1 0 4))))
        (.ball 3 (.ball 4 (.ball 5 (.imp (.pair_mem 2 1 5) (.imp (.pair_mem 1 0 5)
          (.pair_mem 2 0 5)))))))))
      ((linked_def.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
        (linked_def.reindex (fun | 0 => 2 | 1 => 3 | _ => 1))))

private theorem allowedF_iff {N : Set ZFSet.{u}} {σ : ℕ → ZFSet.{u}} (h0 : ∅ ∈ σ 3) :
    AllowedF N σ ↔ Allowed N (σ 0) (σ 1) (σ 2) (σ 3) := by
  constructor
  · rintro ⟨h1, ⟨h2, h3, h4⟩, h5, h6⟩
    exact ⟨fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz), h2, fun ξ hξ ↦ h3 ξ hξ ∅ h0 fun x hx ↦
      (ZFSet.notMem_empty x hx).elim, h4, h5, h6⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mp (h1 hz), ⟨h2, fun ξ hξ z _ hz0 ↦ ?_, h4⟩, h5, h6⟩
    obtain rfl : z = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ hz0 x hx rfl
    exact h3 ξ hξ

private theorem isCliqueMap_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsCliqueMap (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h1 := PureDelta0.ball.{u} 0 (.ball 1 (.imp (.pair_mem 1 0 4) (.ball 2
    (.imp (.pair_mem 1 0 6) (.pair_mem 2 0 6)))))
  have h2 := PureDelta0.ball.{u} 0 (.ball 1 (.ball 2 (.imp (.pair_mem 2 1 6)
    (.imp (.pair_mem 2 0 6) (.imp (PureDelta0.eq 1 0).not (.pair_mem 1 0 4))))))
  have h3 := PureDelta0.ball.{u} 0 (.ball 1 (.bex 2 (.and (.pair_mem 0 2 5) (.bex 3
    (.and (.mem 2 0) (.pair_mem 1 0 7))))))
  exact (h1.and (h2.and h3)).of_iff fun _ ↦
    ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

private theorem exists_task_formula : ∃ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Θ ∧ ∀ (N : Set ZFSet.{u}), ∀ R A O S₀ S₁ : ZFSet.{u}, ∅ ∈ O →
      (Θ N (Avoid.env R A O (ZFSet.pair S₀ S₁)) ↔ Task N S₀ S₁ R A O) := by
  -- the assignment `S₁, S₀, R, A, O`
  let P (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop := AllowedF N (σ ∘ fun
    | 0 => 1 | 1 => 0 | 2 => 3 | _ => 4)
  have hP : PureFormula P := allowedF_def.reindex _
  -- the assignment `R', S₁, S₀, R, A, O`
  let Q (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop :=
    AllowedF N (σ ∘ fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 5) ∧
      ∃ e ∈ N, IsCliqueMap (σ 5) (σ 4) (σ 0) e
  have hQ : PureFormula Q := (allowedF_def.reindex _).and
    ((isCliqueMap_def.reindex (fun | 0 => 6 | 1 => 5 | 2 => 1 | _ => 0)).toPureFormula.ex)
  let Θ (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop := ∃ x y, σ 3 = ZFSet.pair x y ∧
    ((P N (envCons y (envCons x σ)) ∧ σ 0 = σ 1) ∨ (¬ P N (envCons y (envCons x σ)) ∧
      (Q N (envCons (σ 0) (envCons y (envCons x σ))) ∨
        ((¬ ∃ R' ∈ N, Q N (envCons R' (envCons y (envCons x σ)))) ∧
          ((∀ z ∈ σ 0, ∃ a ∈ σ 2, ∃ b ∈ σ 2, z = ZFSet.pair a b) ∧
            ∀ a ∈ σ 2, ∀ b ∈ σ 2, ZFSet.pair a b ∈ σ 0)))))
  have hQ' : PureFormula fun N σ ↦ Q N (envCons (σ 2) σ) :=
    (hQ.reindex (fun | 0 => 2 | n + 1 => n)).of_iff fun N _ σ _ ↦ by
      have h : (σ ∘ fun | 0 => 2 | n + 1 => n : ℕ → ZFSet.{u}) = envCons (σ 2) σ := by
        funext i
        match i with
        | 0 => rfl
        | _ + 1 => rfl
      rw [h]
  refine ⟨Θ, PureFormula.bex_pair 3 ((hP.and (PureDelta0.eq 2 3).toPureFormula).or (hP.not.and
    (hQ'.or (hQ.ex.not.and
    (PureDelta0.and (.ball 2 (.bex 5 (.bex 6 (.isPair 1 0 2)))) (.ball 4 (.ball 5
      (.pair_mem 1 0 4)))).toPureFormula)))), fun N R A O S₀ S₁ h0 ↦ ?_⟩
  have hPi : P N (envCons S₁ (envCons S₀ (Avoid.env R A O (ZFSet.pair S₀ S₁)))) ↔
      Allowed N S₀ S₁ A O := allowedF_iff h0
  have hQi (R' : ZFSet.{u}) : Q N (envCons R' (envCons S₁ (envCons S₀ (Avoid.env R A O
      (ZFSet.pair S₀ S₁))))) ↔ Useful N S₀ S₁ O A R' := and_congr (allowedF_iff h0) Iff.rfl
  have hRi : ((∀ z ∈ R, ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
      ∀ a ∈ O, ∀ b ∈ O, ZFSet.pair a b ∈ R) ↔ R = ZFSet.prod O O := by
    refine ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_prod.mpr (h₁ z hz), fun hz ↦ ?_⟩, ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact h₂ a ha b hb
    · rintro rfl
      exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz, fun a ha b hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
  have hbody := or_congr (and_congr hPi (Iff.refl (R = A))) (and_congr (not_congr hPi)
    (or_congr (hQi R) (and_congr (not_congr (exists_congr fun R' ↦
      and_congr_right fun _ : R' ∈ N ↦ hQi R')) hRi)))
  constructor
  · rintro ⟨x, y, hxy, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair S₀ S₁ = ZFSet.pair x y from hxy)
    exact hbody.mp h
  · exact fun h ↦ ⟨S₀, S₁, rfl, hbody.mpr h⟩

/-! ### The iteration -/

variable {M : CTM.{u}} {B : Book M} {D : Bool → ZFSet.{u}}

/-- A stage is good if its relation is allowed in every extension. -/
private theorem good_of_allowed {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      IsColourPair (M.extend _ hK).carrier D ∧ Allowed (M.extend _ hK).carrier
        (conds M.carrier (D true)) (conds M.carrier (D false)) (B.rel hβ K) (aleph1In M.carrier)) :
    B.Good β := by
  have hF := Book.name_mem (B := B) hβ
  have htr (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (ξ η ζ : ZFSet.{u})
      (h1 : ZFSet.pair ξ η ∈ B.rel hβ K) (h2 : ZFSet.pair η ζ ∈ B.rel hβ K) :
      ZFSet.pair ξ ζ ∈ B.rel hβ K := by
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact (h K hK).2.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) :=
    (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) hF).mpr fun K hK ↦
      ⟨(h K hK).2.refl, (h K hK).2.top, htr K hK⟩
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) hF hpre
    (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ))).mpr fun K hK ↦ ?_⟩
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  have hc (i : Bool) : conds (M.extend _ hK).carrier (D i) = conds M.carrier (D i) :=
    conds_eq (subset_genericExtension _ hK.one_mem) h1
  have hA := (h K hK).2
  rw [← hc, ← hc, ← h1] at hA
  exact hasCCC_of_prod (T := colPoset (M.extend _ hK).carrier (D true) ((h K hK).1.mem true))
    (Allowed.prod_hasCCC (D := D) hA h1.symm true rfl fun s hs s' hs' ht ↦
      (colPoset_compat hs hs').mpr ht)

/-- The property of the iteration used below: all relations are allowed, and each name for a
relation is listed at late stages. -/
private structure Late (B : Book M) (D : Bool → ZFSet.{u}) : Prop where
  pair : ∀ {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G),
    IsColourPair (M.extend _ hG).carrier D
  good : ∀ β ∈ aleph2In M.carrier, B.Good β
  late : ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Task (M.extend _ hK).carrier (conds M.carrier (D true)) (conds M.carrier (D false))
        (B.rel hα K) (fsEvalRel M.carrier F₀ (genericSet (B.poset (B.index_lt hα)) K))
          (aleph1In M.carrier)

private theorem conds_extend {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset hα) K) (i : Bool) :
    conds (M.extend _ hK).carrier (D i) = conds M.carrier (D i) :=
  conds_eq (subset_genericExtension _ hK.one_mem)
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK)

/-- Martin's axiom for the posets with ccc products. -/
private theorem Late.hasFilters (hL : Late B D) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQk : ∀ i, HasCCC (M.extend _ hG).carrier (b3ProdPoset Q (colPoset (M.extend _ hG).carrier
      (D i) ((hL.pair B.index_top hG).mem i)))) : HasFilters (M.extend _ hG).carrier Q := by
  intro 𝒟 h𝒟 h𝒟i h𝒟d
  have h1 := aleph1In_mem (M := M.carrier)
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have hsK {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1N : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hcG (i : Bool) : conds N (D i) = conds M.carrier (D i) := conds_extend B.index_top hG i
  have hG' (_ : IsGeneric (B.poset B.index_top) G) : IsColourPair N D := hL.pair B.index_top hG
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
  have hlk := (hG' hG).allowed_of_prod hQk hπ hπf hπ0 hπs hls hlπ
  rw [h1N] at hπf hπs hls hlπ hEs hEd hED
  -- names for the order and the dense sets
  obtain ⟨σ, hσ, hσn, rfl⟩ := hl
  obtain ⟨τ, hτ, hτn, rfl⟩ := hE
  obtain ⟨F, hF, hFσ⟩ := FilteredBook.exists_nice B.mem B.func hσ hσn
  obtain ⟨FE, hFE, hFEτ⟩ := FilteredBook.exists_nice B.mem B.func hτ hτn
  obtain ⟨α₀, hα₀, hFs⟩ := fsNicePreorder_support_bound hF
  obtain ⟨αE, hαE, hFEs⟩ := fsNicePreorder_support_bound hFE
  obtain ⟨α₁, hα₁, h01, hE1⟩ := FilteredBook.exists_max hα₀ hαE
  obtain ⟨α, hα, hα₁α, hαΘ⟩ := hL.late F hF α₁ hα₁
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
    rcases hαΘ _ hK with ⟨-, he⟩ | ⟨hno, -⟩
    · exact he.trans hval
    refine (hno ?_).elim
    rw [hval]
    rw [hcG, hcG, h1N] at hlk
    exact hlk.anti hKN
  obtain ⟨H, hH, hHs, hH0, hHu, hHd, hHm⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα (hL.good α hα) hG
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

/-- Uncountable cliques. -/
private theorem Late.exists_clique (hL : Late B D) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) {A : ZFSet.{u}} (hA : A ∈ (M.extend _ hG).carrier)
    (hAs : A ⊆ ZFSet.prod (aleph1In (M.extend _ hG).carrier) (aleph1In (M.extend _ hG).carrier))
    (hA0 : ZFSet.pair ∅ ∅ ∉ A) (l : List ZFSet.{u})
    (hl : ∀ X ∈ l, X ∈ (M.extend _ hG).carrier ∧ ∃ J ∈ M.carrier,
      HasInjectionIn M.carrier J (aleph1In M.carrier) ∧ X ⊆ J)
    (hstep : ∀ K : CTM.{u}, M.carrier ⊆ K.carrier → K.carrier ⊆ (M.extend _ hG).carrier →
      aleph1In K.carrier = aleph1In (M.extend _ hG).carrier → CHIn K.carrier →
      IsColourPair K.carrier D → A ∈ K.carrier → (∀ X ∈ l, X ∈ K.carrier) →
      ∃ R ∈ K.carrier, Allowed K.carrier (conds K.carrier (D true)) (conds K.carrier (D false))
        R (aleph1In K.carrier) ∧ ∃ e ∈ K.carrier, IsCliqueMap (aleph1In K.carrier) A R e) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ aleph1In (M.extend _ hG).carrier ∧
      ¬ IsCountableIn (M.extend _ hG).carrier H ∧
        ∀ ζ ∈ H, ∀ ζ' ∈ H, ζ ≠ ζ' → ZFSet.pair ζ ζ' ∈ A := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hNT : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨β, hβ, hβl⟩ := Book.exists_stage_forall hG l hl
  have hA' := hA
  obtain ⟨σ, hσ, hσn, rfl⟩ := hA'
  obtain ⟨F, hF, hFσ⟩ := FilteredBook.exists_nice B.mem B.func hσ hσn
  obtain ⟨α₀, hα₀, hFs⟩ := fsNicePreorder_support_bound hF
  obtain ⟨α₁, hα₁, h01, hβ1⟩ := FilteredBook.exists_max hα₀ hβ
  obtain ⟨α, hα, hα₁α, hαΘ⟩ := hL.late F hF α₁ hα₁
  have hsub := (h2o.mem hα).isTransitive _ hα₁α
  have hK := Book.res_generic B.index_top (B.index_lt hα) (h2o.isTransitive _ hα) hG
  have hKT : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1K : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  have hKN : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    Book.extend_mono B.index_top (B.index_lt hα) (h2o.isTransitive _ hα) hG hK
  have hval : fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) (B.res G α)) =
      val G σ :=
    (FilteredBook.evalRel_eq B.mem B.func hα hα₀ (fun _ h ↦ hsub (h01 h)) hFs hG hK rfl).trans
      (hFσ G hG (h1N ▸ hAs))
  have hgs := genericSet_mem_genericExtension _ hK.toIsFilter
  have hAK : val G σ ∈ (M.extend _ hK).carrier :=
    hval ▸ fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hF hgs
  have hlK : ∀ X ∈ l, X ∈ (M.extend _ hK).carrier := fun X hX ↦ by
    have hK' := Book.res_generic B.index_top (B.index_lt hβ) (h2o.isTransitive _ hβ) hG
    exact Book.stage_mono (B.index_lt hα) (B.index_lt hβ) (fun _ h ↦ hsub (hβ1 h)) hK hK'
      (hβl hK' X hX)
  obtain ⟨R, hR, hRa, e, he, hem⟩ := hstep _ hsK hKN (h1K.trans h1N.symm) (B.chIn_stage hCH hα hK)
    (hL.pair _ hK) hAK hlK
  rw [conds_extend (B.index_lt hα) hK, conds_extend (B.index_lt hα) hK, h1K] at hRa
  rw [h1K] at hem
  obtain ⟨-, e, he, hem⟩ : Useful (M.extend _ hK).carrier (conds M.carrier (D true))
      (conds M.carrier (D false)) (aleph1In M.carrier) (val G σ) (B.rel hα (B.res G α)) := by
    have h := hαΘ _ hK
    rw [hval] at h
    rcases h with ⟨h, -⟩ | ⟨-, h | ⟨h, -⟩⟩
    · exact (hA0 (h.refl ∅ h0)).elim
    · exact h
    · exact (h ⟨R, hR, hRa, e, he, hem⟩).elim
  obtain ⟨H, hH, hHs, -, -, hHd, hHm⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα (hL.good α hα) hG
  have heN := hKN he
  have hWN := subset_genericExtension (B.poset B.index_top) hG.one_mem h1
  have hWK := hsK h1
  let X := ZFSet.sep (fun ζ ↦ ∃ ξ ∈ H, ZFSet.pair ξ ζ ∈ e) (aleph1In M.carrier)
  have hX : X ∈ (M.extend _ hG).carrier := sep_mem' hWN (by definable_terms)
  refine ⟨X, hX, h1N.symm ▸ ZFSet.sep_subset, fun hXc ↦ ?_, fun ζ hζ ζ' hζ' hne ↦ ?_⟩
  · obtain ⟨γ, hγ, hXγ⟩ := exists_bound_of_isCountableIn_aleph1 hX
      (h1N.symm ▸ ZFSet.sep_subset) hXc
    rw [h1N] at hγ
    have hγK := trans hWK hγ
    obtain ⟨η, hη, hηD⟩ := hHm (ZFSet.sep (fun η ↦ ∃ ζ ∈ aleph1In M.carrier, γ ∈ ζ ∧
      ZFSet.pair η ζ ∈ e) (aleph1In M.carrier)) (sep_mem' hWK (by definable_terms)) fun ξ hξ ↦ by
        obtain ⟨η, hη, h2, h3⟩ := hem.dense ξ hξ γ hγ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h3⟩, hη, h2⟩
    obtain ⟨-, ζ, hζ, hγζ, h⟩ := ZFSet.mem_sep.mp hηD
    exact ZFSet.mem_asymm hγζ (hXγ ζ (ZFSet.mem_sep.mpr ⟨hζ, η, hη, h⟩))
  · obtain ⟨hζ1, ξ, hξ, h2⟩ := ZFSet.mem_sep.mp hζ
    obtain ⟨hζ1', ξ', hξ', h3⟩ := ZFSet.mem_sep.mp hζ'
    obtain ⟨η, hη, h4, h5⟩ := hHd ξ hξ ξ' hξ'
    exact hem.clique η (hHs hη) ζ hζ1 ζ' hζ1' (hem.mono η (hHs hη) ξ (hHs hξ) h4 ζ hζ1 h2)
      (hem.mono η (hHs hη) ξ' (hHs hξ') h5 ζ' hζ1' h3) hne

/-- **The iteration.** -/
theorem exists_colour_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hD : IsColourPair M.carrier D) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      IsColourPair (M.extend _ hG).carrier D ∧
      (∀ Q : ForcingPoset (M.extend _ hG).carrier,
        HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier) →
        (∀ (h : ∀ i, D i ∈ (M.extend _ hG).carrier) (i : Bool), HasCCC (M.extend _ hG).carrier
          (b3ProdPoset Q (colPoset (M.extend _ hG).carrier (D i) (h i)))) →
        HasFilters (M.extend _ hG).carrier Q) ∧
      ∀ A ∈ (M.extend _ hG).carrier, A ⊆ ZFSet.prod (aleph1In (M.extend _ hG).carrier)
          (aleph1In (M.extend _ hG).carrier) → ZFSet.pair ∅ ∅ ∉ A →
        ∀ l : List ZFSet.{u}, (∀ X ∈ l, X ∈ (M.extend _ hG).carrier ∧ ∃ J ∈ M.carrier,
          HasInjectionIn M.carrier J (aleph1In M.carrier) ∧ X ⊆ J) →
        (∀ K : CTM.{u}, M.carrier ⊆ K.carrier → K.carrier ⊆ (M.extend _ hG).carrier →
          aleph1In K.carrier = aleph1In (M.extend _ hG).carrier → CHIn K.carrier →
          IsColourPair K.carrier D → A ∈ K.carrier → (∀ X ∈ l, X ∈ K.carrier) →
          ∃ R ∈ K.carrier, Allowed K.carrier (conds K.carrier (D true)) (conds K.carrier (D false))
            R (aleph1In K.carrier) ∧ ∃ e ∈ K.carrier, IsCliqueMap (aleph1In K.carrier) A R e) →
        ∃ H ∈ (M.extend _ hG).carrier, H ⊆ aleph1In (M.extend _ hG).carrier ∧
          ¬ IsCountableIn (M.extend _ hG).carrier H ∧
            ∀ ζ ∈ H, ∀ ζ' ∈ H, ζ ≠ ζ' → ZFSet.pair ζ ζ' ∈ A := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hCH := gchIn_implies_chIn hGCH
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  let S₀ := conds M.carrier (D true)
  let S₁ := conds M.carrier (D false)
  have hS (i : Bool) : conds M.carrier (D i) ∈ M.carrier := colourConditions_mem h1 (hD.mem i)
  obtain ⟨Θ, hΘ, hspec⟩ := exists_task_formula.{u}
  have hsK {B : Book M} {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset hα) K) :
      M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1K {B : Book M} {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset hα) K) : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK
  have hcK {B : Book M} {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset hα) K) (i : Bool) :
      conds (M.extend _ hK).carrier (D i) = conds M.carrier (D i) :=
    conds_eq (hsK hα hK) (h1K hα hK)
  obtain ⟨B, hB, hlate⟩ := Book.exists_companions M hGCH hΘ (pair_mem (hS true) (hS false))
    fun B α hα K hK A hA _ ↦ by
      have hWK := hsK (B.index_lt hα) hK h1
      by_cases hS : Allowed (M.extend _ hK).carrier S₀ S₁ A (aleph1In M.carrier)
      · exact ⟨A, hA, hS.sub, (hspec _ _ _ _ _ _ h0).mpr (.inl ⟨hS, rfl⟩)⟩
      by_cases hU : ∃ R ∈ (M.extend _ hK).carrier,
          Useful (M.extend _ hK).carrier S₀ S₁ (aleph1In M.carrier) A R
      · obtain ⟨R, hR, hU⟩ := hU
        exact ⟨R, hR, hU.1.sub, (hspec _ _ _ _ _ _ h0).mpr (.inr ⟨hS, .inl hU⟩)⟩
      · exact ⟨_, prod_mem hWK hWK, subset_rfl,
          (hspec _ _ _ _ _ _ h0).mpr (.inr ⟨hS, .inr ⟨hU, rfl⟩⟩)⟩
  have hstage {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (hd : IsColourPair (M.extend _ hK).carrier D) :
      Allowed (M.extend _ hK).carrier S₀ S₁ (B.rel hβ K) (aleph1In M.carrier) := by
    obtain ⟨F₀, -, h⟩ := hB β hβ
    rcases (hspec _ _ _ _ _ _ h0).mp (h K hK) with ⟨hA, he⟩ | ⟨-, hU | ⟨-, he⟩⟩
    · exact he ▸ hA
    · exact hU.1
    · rw [he]
      have := hd.allowed_full
      rwa [hcK (B.index_lt hβ) hK, hcK (B.index_lt hβ) hK, h1K (B.index_lt hβ) hK] at this
  have hpair {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
      IsColourPair (M.extend _ hG).carrier D :=
    isColourPair_stage hD (fun β hβ K hK h ↦ hstage hβ hK h) hα hG
  have hgood (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) : B.Good β :=
    good_of_allowed hβ fun K hK ↦ ⟨hpair _ hK, hstage hβ hK (hpair _ hK)⟩
  have hL : Late B D := ⟨hpair, hgood, fun F hF γ hγ ↦
    let ⟨α, hα, h, h'⟩ := hlate F hF γ hγ
    ⟨α, hα, h, fun K hK ↦ (hspec _ _ _ _ _ _ h0).mp (h' K hK)⟩⟩
  exact ⟨B, fun G hG ↦ ⟨hpair _ hG, fun Q hQ hQp ↦ hL.hasFilters hG Q hQ (hQp _),
    fun A hA hAs hA0 l hl hstep ↦ hL.exists_clique hCH hG hA hAs hA0 l hl hstep⟩⟩

end TopologyByExample.Forcing.KeptPair
