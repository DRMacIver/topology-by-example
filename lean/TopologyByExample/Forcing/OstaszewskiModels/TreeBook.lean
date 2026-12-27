/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Reals
public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.OstaszewskiModels.TreeTame
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.OstaszewskiModels.SouslinOrder
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.RandomTreeIteration.Model

/-!
# An iteration which adds antichains to all tree orders

A finite support iteration of length `ω₂` over a model of the generalised continuum hypothesis
handles every tree order on `ω₁` which has no uncountable chain. It adds an antichain to the tree
order. All other stages use the poset of sequences that avoid narrow sets. All stages are tame.
There is no Souslin tree in the last model, and `non(ℳ)` and `cov(ℳ)` are larger than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel Hechler Narrow

/-- A tree order belongs to smaller models with the same `ω₁`. -/
theorem IsTree.anti {N N' : Set ZFSet.{u}} {W S : ZFSet.{u}} (h : IsTree N W S) (hN : N' ⊆ N) :
    IsTree N' W S :=
  ⟨h.bdd, h.conn, fun C hC ↦ h.chain C (hN hC)⟩

/-- The square of `ω₁` is not a tree order. -/
private theorem not_isTree_prod {N : Set ZFSet.{u}} {W : ZFSet.{u}} (hW : W ∈ N) :
    ¬ IsTree N W (ZFSet.prod W W) := fun h ↦ by
  obtain ⟨β, hβ, hs⟩ := h.chain W hW (fun _ h ↦ h) fun x hx y hy ↦
    .inr (.inl (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩))
  exact ZFSet.mem_irrefl _ (hs hβ)

/-- A nice name for the square of `ω₁`. -/
private theorem exists_prod_name (M : CTM.{u}) : ∃ F ∈ fsNicePreorders M.carrier,
    ∀ {book : ZFSet.{u}} (B : Book M), B.f = book → ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      IsGeneric (B.poset (B.index_lt hα)) K →
        fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K) =
          ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
  have hW := aleph1In_mem (M := M.carrier)
  have hWW := prod_mem hW hW
  have hP := fsDomain_mem (M := M.carrier) aleph2In_mem
  have h0 := empty_mem_fsDomain (M := M.carrier) aleph2In_mem
  have hs : ({∅} : ZFSet.{u}) ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) :=
    (mem_cntSubsetsIn hP).mpr ⟨singleton_mem (empty_mem _), fun x hx ↦
      ZFSet.mem_singleton.mp hx ▸ h0, isCountableIn_of_subset (singleton_mem (empty_mem _))
        omega_mem (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.omega_zero) isCountableIn_omega⟩
  let F : ZFSet.{u} := ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {{∅}}
  have hF : F ∈ M.carrier := prod_mem hWW (singleton_mem (singleton_mem (empty_mem _)))
  have hFf : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))) F := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨{∅}, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hs⟩
  refine ⟨F, (mem_funsIn hWW (cntSubsetsIn_mem hP)).mpr ⟨hF, hFf⟩, fun B _ α hα K hK ↦ ?_⟩
  ext z
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_iff_left_of_imp fun hz ↦ ⟨∅, ?_, (mem_genericSet hK.subset).mpr hK.one_mem⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) (ZFSet.pair_mem_prod.mpr
    ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)]
  exact ZFSet.mem_singleton.mpr rfl

variable {M : CTM.{u}} {B : Book M} {E Φ S : ZFSet.{u}}

/-- A stage is good and tame if in every extension its relation is the order of a ccc poset and
is tame. -/
private theorem good_of_forall {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ B.rel hβ K) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ B.rel hβ K) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∀ ζ ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ B.rel hβ K → ZFSet.pair η ζ ∈ B.rel hβ K → ZFSet.pair ξ ζ ∈ B.rel hβ K) ∧
      ∀ P : ForcingPoset (M.extend _ hK).carrier, P.P = aleph1In M.carrier →
        P.le = B.rel hβ K → HasCCC (M.extend _ hK).carrier P ∧
          Runs.Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ K)) :
    B.Good β ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Runs.Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ K) := by
  have hF := Book.name_mem (B := B) hβ
  have htr (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (ξ η ζ : ZFSet.{u})
      (h1 : ZFSet.pair ξ η ∈ B.rel hβ K) (h2 : ZFSet.pair η ζ ∈ B.rel hβ K) :
      ZFSet.pair ξ ζ ∈ B.rel hβ K := by
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact (h K hK).2.2.1 ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) :=
    (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) hF).mpr fun K hK ↦
      ⟨(h K hK).1, (h K hK).2.1, htr K hK⟩
  refine ⟨⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) hF hpre
    (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ))).mpr fun K hK ↦
      ((h K hK).2.2.2 _ rfl rfl).1⟩, fun K hK ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact ((h K hK).2.2.2
    { P := aleph1In M.carrier
      le := B.rel hβ K
      one := ∅
      P_mem := hs aleph1In_mem
      le_mem := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      one_mem := empty_mem _
      le_subset := by unfold Book.rel fsEvalRel; exact ZFSet.sep_subset
      one_mem_P := omega_subset_aleph1In ZFSet.omega_zero
      le_refl := (h K hK).1
      le_trans := fun {ξ η ζ} h1 h2 ↦ htr K hK ξ η ζ h1 h2
      le_one := (h K hK).2.1 } rfl rfl).2

/-- At a stage which uses the poset of a tree order the generic filter gives an unbounded set of
elements which are not related. -/
private theorem exists_antichain (hEM : E ∈ M.carrier)
    (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In M.carrier)) E) (hΦM : Φ ∈ M.carrier)
    (hΦ : IsFins (aleph1In M.carrier) Φ) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hgood : B.Good β) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {e : ZFSet.{u}}
    (hS : S ∈ (M.extend _ hK).carrier)
    (hT : IsTree (M.extend _ hK).carrier (aleph1In M.carrier) S)
    (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSc : ∀ γ ∈ aleph1In M.carrier, ∃ c : ℕ → ZFSet.{u}, (∀ j, c j ∈ aleph1In M.carrier ∧
      γ ∈ c j ∧ ∃ y ∈ aleph1In M.carrier, ZFSet.pair (c j) y ∈ S) ∧
        (∀ j j', Comp S (c j) (c j') → j = j') ∧
          ∀ t j j', ZFSet.pair t (c j) ∈ S → ZFSet.pair t (c j') ∈ S → j = j')
    (he : e ∈ (M.extend _ hK).carrier)
    (hc : IsTreeCopy (M.extend _ hK).carrier ZFSet.omega (aleph1In M.carrier) E Φ S
      (B.rel hβ (B.res G β)) e) :
    ∃ X ∈ (M.extend _ hG).carrier, X ⊆ aleph1In M.carrier ∧
      (∀ x ∈ X, ∃ y ∈ aleph1In M.carrier, ZFSet.pair x y ∈ S) ∧
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) ∧ ∀ γ ∈ aleph1In M.carrier, ∃ x ∈ X, γ ∈ x := by
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    Book.extend_mono B.index_top (B.index_lt hβ) (isOrdinal_aleph2In.isTransitive _ hβ) hG hK
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  obtain ⟨H, hH, hHW, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M B.mem B.func hβ hgood hG
  have hW : aleph1In M.carrier ∈ (M.extend _ hK).carrier := hs aleph1In_mem
  have htab := by
    have hc' := hc
    rw [← h1] at hc'
    exact hc'.exists_tables hS (hs hEM) (hs hΦM) he
  rw [h1] at htab
  obtain ⟨T₁, hT₁, T₂, -, hT₁₂⟩ := htab
  have hdata {ξ x : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hx : x ∈ aleph1In M.carrier)
      (h : ZFSet.pair ξ x ∈ T₁) {a U : ZFSet.{u}} (ha : a ∈ Φ)
      (hU : U ∈ (M.extend _ hK).carrier)
      (hU' : TreeCond ZFSet.omega (aleph1In M.carrier) E Φ S a U)
      (h' : ZFSet.pair ξ (ZFSet.pair a U) ∈ e) : x ∈ a :=
    (hT₁₂ ξ hξ a ha U hU hU' h' x hx).1.mp h
  let X := ZFSet.sep (fun x ↦ (∃ y ∈ aleph1In M.carrier, ZFSet.pair x y ∈ S) ∧
    ∃ ξ ∈ H, ZFSet.pair ξ x ∈ T₁) (aleph1In M.carrier)
  have hX : X ∈ (M.extend _ hG).carrier := by
    have hSG := hKG hS
    have hTG := hKG hT₁
    have hWG := hKG hW
    exact CanjarIteration.sep_mem' hWG (by zfdef)
  refine ⟨X, hX, ZFSet.sep_subset, fun x hx ↦ (ZFSet.mem_sep.mp hx).2.1, fun x hx y hy hxy ↦ ?_,
    fun γ hγ ↦ ?_⟩
  · obtain ⟨hxW, -, ξ, hξ, hξx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hyW, -, η, hη, hηy⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨ζ, hζ, hζξ, hζη⟩ := hdir ξ hξ η hη
    obtain ⟨a, ha, U, hU, hU', h₁⟩ := hc.total ξ (hHW hξ)
    obtain ⟨b, hb, V, hV, hV', h₂⟩ := hc.total η (hHW hη)
    obtain ⟨d, hd, Z, hZ, hZ', h₃⟩ := hc.total ζ (hHW hζ)
    have h₄ := ((hc.le_iff ζ (hHW hζ) ξ (hHW hξ) d hd a ha Z hZ U hU hZ' hU' h₃ h₁).mp hζξ).1
      (hdata (hHW hξ) hxW hξx ha hU hU' h₁)
    have h₅ := ((hc.le_iff ζ (hHW hζ) η (hHW hη) d hd b hb Z hZ V hV hZ' hV' h₃ h₂).mp hζη).1
      (hdata (hHW hη) hyW hηy hb hV hV' h₂)
    exact hZ'.2.2.2 x h₄ (hZ'.2.2.1 y h₅ x hxW hxy)
  · -- density
    have hγN := trans hW hγ
    obtain ⟨ξ, hξ, hξD⟩ := hgen (ZFSet.sep (fun ξ ↦ ∃ x ∈ aleph1In M.carrier, γ ∈ x ∧
      (∃ y ∈ aleph1In M.carrier, ZFSet.pair x y ∈ S) ∧ ZFSet.pair ξ x ∈ T₁) (aleph1In M.carrier))
        (CanjarIteration.sep_mem' hW (by
          zfdef
          all_goals exact .const (by assumption))) fun ζ hζ ↦ by
      obtain ⟨a, ha, U, hU, hU', h₁⟩ := hc.total ζ hζ
      obtain ⟨c, hc₁, hc₂, hc₃⟩ := hSc γ hγ
      obtain ⟨k, hk, hkU⟩ := hU'.2.1
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      -- one of the elements avoids the condition
      have hfa : {j | ∃ t ∈ a, ZFSet.pair t (c j) ∈ S}.Finite := by
        have : {j | ∃ t ∈ a, ZFSet.pair t (c j) ∈ S} ⊆
            ⋃ t ∈ {t | t ∈ a}, {j | ZFSet.pair t (c j) ∈ S} := fun j ⟨t, ht, h⟩ ↦
          Set.mem_iUnion₂.mpr ⟨t, ht, h⟩
        refine (((hΦ a).mp ha).2.biUnion fun t _ ↦ ?_).subset this
        exact Set.Subsingleton.finite fun j hj j' hj' ↦ hc₃ t j j' hj hj'
      have hci : Function.Injective c := fun j j' h ↦ hc₂ j j' (.inl h)
      have hfU : {j | c j ∈ U}.Finite := by
        by_contra hinf
        have h := (width_iff hE hΦ hU'.1).mp hkU (c '' {j | c j ∈ U}) (by
          rintro _ ⟨j, hj, rfl⟩
          exact hj) (by
            rintro _ ⟨j, -, rfl⟩ _ ⟨j', -, rfl⟩ h
            rw [hc₂ j j' h])
        rw [hci.encard_image, Set.encard_eq_top (s := {j | c j ∈ U}) hinf] at h
        exact absurd h (by simp)
      obtain ⟨j, hj⟩ := (hfa.union hfU).exists_notMem
      have hj₁ : ∀ t ∈ a, ZFSet.pair t (c j) ∉ S := fun t ht h ↦ hj (.inl ⟨t, ht, h⟩)
      have hj₂ : c j ∉ U := fun h ↦ hj (.inr h)
      obtain ⟨hcj, hγj, hy⟩ := hc₁ j
      obtain ⟨η, hη, hηζ, b, hb, V, hV, hV', h₂, hcb⟩ : ∃ η ∈ aleph1In M.carrier,
          ZFSet.pair η ζ ∈ B.rel hβ (B.res G β) ∧ ∃ b ∈ Φ, ∃ V ∈ (M.extend _ hK).carrier,
            TreeCond ZFSet.omega (aleph1In M.carrier) E Φ S b V ∧
              ZFSet.pair η (ZFSet.pair b V) ∈ e ∧ c j ∈ b := by
        rw [← h1] at hc hT hE hΦ hζ hcj hU' ⊢
        exact hc.exists_extend hS hT hE hΦ hζ hcj (hSi _) ha hU hU' h₁ hj₂ hj₁
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, c j, hcj, hγj, hy,
        (hT₁₂ η hη b hb V hV hV' h₂ _ hcj).1.mpr hcb⟩, hη, hηζ⟩
    obtain ⟨-, x, hx, hγx, hy, h⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hy, ξ, hξ, h⟩, hγx⟩

/-- **The iteration.** All stages are good and tame, and there is no Souslin tree in the last
model. In this model `non(ℳ)` and `cov(ℳ)` are larger than `ℵ₁`. -/
theorem exists_tree_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ B : Book M, (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β ∧ ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Runs.Tame (M.extend _ hK).carrier
          (aleph1In M.carrier) (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (B.rel hβ K)) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
          ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
            ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW := aleph1In_mem (M := M.carrier)
  have hwW := prod_mem hw hW
  let Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier)
  let E := b3FinSubsetsIn M.carrier (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hΦM : Φ ∈ M.carrier := b3FinSubsetsIn_mem hW
  have hEM : E ∈ M.carrier := b3FinSubsetsIn_mem hwW
  have hΦ : IsFins (aleph1In M.carrier) Φ := isFins_b3FinSubsetsIn hW
  have hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In M.carrier)) E := isFins_b3FinSubsetsIn hwW
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨Θt, Θc, hΘt, hΘc, hspec⟩ := exists_treeProperty.{u}
  obtain ⟨Θn, hΘn, hspecn⟩ := Narrow.exists_property.{u}
  let p := ZFSet.pair ZFSet.omega (ZFSet.pair Φ E)
  let q := ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J))
  -- the task at one stage
  let Θ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ x y, ρ 3 = ZFSet.pair x y ∧
    ((Θt T (ρ ∘ id) ∧ Θc T (envCons y (envCons x ρ) ∘ fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 1)) ∨
      (¬ Θt T (ρ ∘ id) ∧ Θn T (envCons y (envCons x ρ) ∘ fun | 0 => 2 | 1 => 4 | _ => 0)))
  have hΘ : PureFormula Θ :=
    PureFormula.bex_pair 3 ((((hΘt.reindex id).reindex (· + 2)).and (hΘc.reindex _)).or
      (((hΘt.reindex id).reindex (· + 2)).not.and (hΘn.reindex _)))
  have hiff {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M.carrier ⊆ N) (R S : ZFSet.{u}) :
      Θ N (Avoid.env R S (aleph1In M.carrier) (ZFSet.pair p q)) ↔
        (IsTree N (aleph1In M.carrier) S ∧
          ∃ e ∈ N, IsTreeCopy N ZFSet.omega (aleph1In M.carrier) E Φ S R e) ∨
        (¬ IsTree N (aleph1In M.carrier) S ∧
          ∃ e ∈ N, IsCopy N ZFSet.omega FS (levels J) R (aleph1In M.carrier) e) := by
    have h₁ := (hspec N (Avoid.env R S (aleph1In M.carrier) (ZFSet.pair p q) ∘ id)).1
    have h₂ := (hspec N (envCons q (envCons p (Avoid.env R S (aleph1In M.carrier)
      (ZFSet.pair p q))) ∘ fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 1)).2 E (hMN hEM) Φ (hMN hΦM) rfl
    have h₃ := hspecn N (levels J) R (aleph1In M.carrier) (hMN hL)
    have h₄ : (envCons q (envCons p (Avoid.env R S (aleph1In M.carrier) (ZFSet.pair p q))) ∘
        fun | 0 => 2 | 1 => 4 | _ => 0 : ℕ → ZFSet.{u}) = FSBook.env R (aleph1In M.carrier) q := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | _ + 2 => rfl
    rw [← h₄] at h₃
    constructor
    · rintro ⟨x, y, hxy, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair p q = ZFSet.pair x y from hxy)
      exact h.imp (fun h ↦ ⟨h₁.mp h.1, h₂.mp h.2⟩) fun h ↦ ⟨mt h₁.mpr h.1, h₃.mp h.2⟩
    · exact fun h ↦ ⟨p, q, rfl, h.imp (fun h ↦ ⟨h₁.mpr h.1, h₂.mpr h.2⟩)
        fun h ↦ ⟨mt h₁.mp h.1, h₃.mpr h.2⟩⟩
  have hpq : ZFSet.pair p q ∈ M.carrier := pair_mem (pair_mem hw (pair_mem hΦM hEM))
    (pair_mem hw (pair_mem FS_mem hL))
  obtain ⟨B, hB, hlate⟩ := Book.exists_companions M hGCH hΘ hpq fun B α hα K hK S hS _ ↦ by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
    simp only [hiff hMK]
    by_cases hT : IsTree (M.extend _ hK).carrier (aleph1In M.carrier) S
    · have hΦi : HasInjectionIn (M.extend _ hK).carrier Φ (aleph1In M.carrier) := by
        obtain ⟨i, hi, hii⟩ := b3_hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In
          omega_subset_aleph1In (hasInjectionIn_refl hW)
        exact ⟨i, hMK hi, hii⟩
      have h := by
        rw [← h1] at hT hE hΦ hΦi
        exact exists_isTreeCopy (B.chIn_stage hCH hα hK) hS hT (hMK hEM) hE (hMK hΦM) hΦ hΦi
      rw [h1] at h
      obtain ⟨R, hR, hRs, h⟩ := h
      exact ⟨R, hR, hRs, .inl ⟨hT, h⟩⟩
    · obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
      rw [h1] at hRs h
      exact ⟨R, hR, hRs, .inr ⟨hT, h⟩⟩
  have hstage : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β ∧ ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Runs.Tame (M.extend _ hK).carrier
        (aleph1In M.carrier) Φ (B.rel hβ K) := fun β hβ ↦ by
    obtain ⟨F₀, hF₀, hβΘ⟩ := hB β hβ
    refine good_of_forall hβ fun K hK ↦ ?_
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hMK hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    have hCHK := B.chIn_stage hCH hβ hK
    rcases (hiff hMK _ _).mp (hβΘ K hK) with ⟨hT, e, he, hc⟩ | ⟨-, e, he, hc⟩
    · refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero hE hΦ h0 hξ,
        fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ, fun P hP hR ↦ ?_⟩
      rw [← h1] at hT hc hE hΦ hP ⊢
      exact ⟨hc.hasCCC hS hT (hMK hEM) hE (hMK hΦM) hΦ he P hP hR,
        hc.tame hCHK hS hT (hMK hEM) hE (hMK hΦM) hΦ he P hP hR⟩
    · refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ,
        fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ, fun P hP hR ↦ ?_⟩
      obtain ⟨c, hcN, h₁, h₂, -⟩ := hc.exists_clustered (hMK hL) (hMK hW) he
      have hccc : HasCCC (M.extend _ hK).carrier P :=
        hasCCC_of_colouring hcN (hP.symm ▸ h₁.func) (by rw [hP, hR]; exact h₂)
      rw [← h1] at h₁ hΦ hP ⊢
      exact ⟨hccc, tame_of_clustered hΦ P hP hR hccc hcN h₁⟩
  refine ⟨B, hstage, fun G hG ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨T, hTN, hT⟩
    have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
    obtain ⟨S, hS, hSs, hST, -, hSi, hSc, hSa⟩ := exists_order_of_souslinTree hTN hT
    rw [h1] at hSs hST hSc hSa
    obtain ⟨τ, hτ, hτn, hτS⟩ := hS
    obtain ⟨F, hF, hFτ⟩ := FilteredBook.exists_nice B.mem B.func hτ hτn
    obtain ⟨β, hβ, hFs⟩ := fsNicePreorder_support_bound hF
    obtain ⟨α, hα, hβα, h⟩ := hlate F hF β hβ
    have hβα := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
    have hK := Book.res_generic B.index_top (B.index_lt hα)
      (isOrdinal_aleph2In.isTransitive _ hα) hG
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hKG := Book.extend_mono B.index_top (B.index_lt hα)
      (isOrdinal_aleph2In.isTransitive _ hα) hG hK
    have hFS : B.listed (B.index_lt hα) F (B.res G α) = S :=
      (FilteredBook.evalRel_eq B.mem B.func hα hβ hβα hFs hG hK rfl).trans
        ((hFτ G hG (hτS ▸ hSs)).trans hτS)
    have hSK : S ∈ (M.extend _ hK).carrier := hFS ▸ fsEvalRel_mem_ext
      (N := (M.extend _ hK).carrier) hMK hF (genericSet_mem_genericExtension _ hK.toIsFilter)
    have hSTK := hST.anti hKG
    have h := (hiff hMK _ _).mp (h _ hK)
    rw [hFS] at h
    obtain ⟨-, e, he, hc⟩ := h.resolve_right fun h ↦ h.1 hSTK
    obtain ⟨X, hX, hXW, hXS, hXa, hXu⟩ := exists_antichain hEM hE hΦM hΦ hα (hstage α hα).1 hG hK
      hSK hSTK hSi hSc he hc
    obtain ⟨γ, hγ, hXγ⟩ := hSa X hX hXW hXS hXa
    obtain ⟨x, hx, hγx⟩ := hXu γ hγ
    exact ZFSet.mem_asymm hγx (hXγ hx)
  · obtain ⟨F, hF, hFp⟩ := exists_prod_name M
    refine not_meagreUniformity_and_not_meagreCovering hJ hJi hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hlate F hF γ hγ
    refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h := (hiff hMK _ _).mp (h K hK)
    rw [show B.listed (B.index_lt hα) F K = _ from hFp B rfl α hα K hK] at h
    exact (h.resolve_left fun h ↦ not_isTree_prod (hMK hW) h.1).2

end TopologyByExample.Forcing.Runs
