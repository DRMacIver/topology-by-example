/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.QSetIteration.Class
public import TopologyByExample.Forcing.UniformisingRows.LargeTower
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Bookkeeping for a class of posets with witnesses

Let `Ψ` be a first-order property of a relation on `ω₁`, a second relation, which is a witness,
`ω₁` and a parameter `p`. Suppose that `2^ℵ₁ = ℵ₂`. Then there is a finite-support iteration of
length `ω₂` whose iterands have witnesses for `Ψ`, and which uses each name which is forced to
have a witness at all late stages. In the last model every poset of size at most `ℵ₁` which has a
witness has a filter meeting `ℵ₁` given dense sets.

* `FSBook.exists_book_always`: the iteration.
* `FSBook.exists_filter_witness`: the filters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSBook

/-- If `2^ℵ₁ = ℵ₂` then for each first-order property `Φ` of relations on `ω₁` there is an
iteration whose active iterands have property `Φ`, and which uses each name which has property `Φ`
at all late stages. -/
theorem exists_book_always (M : CTM.{u})
    (hpow : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {p : ZFSet.{u}}
    (hp : p ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
        FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) →
          Always M hb hbf Φ p (apply book β) hβ) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          Always M hb hbf Φ p F hα) → ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨φ, hφ⟩ := exists_formula hΦ
  have hL : Definable3 M.carrier fun α l F ↦ α ∈ aleph2In M.carrier ∧
      F ∈ fsNicePreorders M.carrier ∧ Loc M.carrier φ p α l ∅ F :=
    ((DefinablePred.mem_const aleph2In_mem 0).and ((DefinablePred.mem_const
      fsNicePreorders_mem 2).and ((definable_loc φ hp 1 2 0 3).spec
        (empty_mem M.carrier)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨book, hb, hbf, hbs, hhit⟩ := FilteredBook.exists_book_of_pow hpow hL
  exact ⟨book, hb, hbf, fun β hβ hg ↦
    (loc_iff M hb hbf hφ hp (apply_mem_codomain hbf hβ) hβ).mp (hbs β hβ hg),
    fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦
      (loc_iff M hb hbf hφ hp hF hα).mpr (h α hα h0)⟩

/-- The property of having a witness. -/
@[expose] def Witnessed (Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop := ∃ e ∈ T, Ψ T (envCons e ρ)

variable {M : CTM.{u}} {book p : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- Let `Ψ` be a first-order property which passes to smaller models and of which the full relation
has witnesses in extensions by all stages. A relation in the final model with a witness has
a name which has a witness in every generic extension by a late stage. -/
theorem exists_name_witness {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ)
    (hp : p ∈ M.carrier)
    (hdown : ∀ N N' : CTM.{u}, N.carrier ⊆ N'.carrier → ∀ X Y,
      Ψ N'.carrier (envCons Y (env X (aleph1In M.carrier) p)) →
        Ψ N.carrier (envCons Y (env X (aleph1In M.carrier) p)))
    (hfull : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (before M hb hbf hα) K), Witnessed Ψ (M.extend _ hK).carrier
        (env (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (aleph1In M.carrier) p))
    {G : Set ZFSet.{u}} (hG : IsGeneric (FilteredBook.final M hb hbf) G) {X Y : ZFSet.{u}}
    (hX : X ∈ (M.extend _ hG).carrier) (hY : Y ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hYs : Y ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hXY : Ψ (M.extend _ hG).carrier (envCons Y (env X (aleph1In M.carrier) p))) :
    ∃ F ∈ fsNicePreorders M.carrier, ∃ α₀ ∈ aleph2In M.carrier,
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        Always M hb hbf (Witnessed Ψ) p F hα ∧
        fsEvalRel M.carrier F (genericSet (before M hb hbf hα)
          {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = X := by
  have h2 := aleph2In_mem (M := M.carrier)
  have hw₁ := aleph1In_mem (M := M.carrier)
  have hw := prod_mem hw₁ hw₁
  let P := FilteredBook.final M hb hbf
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨υ, hυ, hυn, rfl⟩ := hY
  -- some condition forces the property of the two names
  obtain ⟨φ, hφ⟩ := ((PureDelta0.subset 0 2).and (PureDelta0.subset 1 2)).toPureFormula.and
    (hΨ.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | _ => 4))
  let ν : ℕ → ZFSet.{u} := envCons υ (envCons τ (envCons
    (check P.one (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) (envCons
      (check P.one (aleph1In M.carrier)) fun _ ↦ check P.one p)))
  have hν : ∀ i, ν i ∈ M.carrier
    | 0 => hυ
    | 1 => hτ
    | 2 => check_mem P.one_mem hw
    | 3 => check_mem P.one_mem hw₁
    | _ + 4 => check_mem P.one_mem hp
  have hνn : ∀ i, IsName P.P (ν i)
    | 0 => hυn
    | 1 => hτn
    | 2 => isName_check P.one_mem_P _
    | 3 => isName_check P.one_mem_P _
    | _ + 4 => isName_check P.one_mem_P _
  have htruth (H : Set ZFSet.{u}) (hH : IsGeneric P H) :
      ((val H υ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        val H τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ∧
        Ψ (M.extend P hH).carrier (envCons (val H υ) (env (val H τ) (aleph1In M.carrier) p))) ↔
          ∃ q ∈ H, Forces P φ q ν := by
    rw [← truth_lemma hH φ hν hνn]
    have : TransitiveModel (M.extend P hH).carrier := (M.extend P hH).model
    have hmem (i : ℕ) : (val H ∘ ν) i ∈ (M.extend P hH).carrier := ⟨ν i, hν i, hνn i, rfl⟩
    refine Iff.trans ?_ (hφ (M.extend P hH).carrier (trans (M := (M.extend P hH).carrier))
      _ hmem).symm
    have h2 : (val H ∘ ν) 2 = ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
      val_check hH.one_mem _
    have h3 : (val H ∘ ν) ∘ (fun | 0 => 0 | 1 => 1 | 2 => 3 | _ => 4 : ℕ → ℕ) =
        envCons (val H υ) (env (val H τ) (aleph1In M.carrier) p) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | 2 => exact val_check hH.one_mem _
      | _ + 3 => exact val_check hH.one_mem _
    rw [h3, h2]
    exact Iff.rfl
  obtain ⟨q, hqG, hq⟩ := (htruth G hG).mp ⟨⟨hYs, hXs⟩, hXY⟩
  have hqP := hG.subset hqG
  obtain ⟨F, hF, hFτ⟩ := FilteredBook.exists_nice hb hbf hτ hτn
  obtain ⟨E, hE, hEυ⟩ := FilteredBook.exists_nice hb hbf hυ hυn
  obtain ⟨αF, hαF, hFs⟩ := fsNicePreorder_support_bound hF
  obtain ⟨αE, hαE, hEs⟩ := fsNicePreorder_support_bound hE
  have hqM := trans P.P_mem hqP
  obtain ⟨αq, hαq, hqs⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (dom_mem hqM)
    ((mem_fsDomain_iff_dom_subset h2 h2 (fun _ h ↦ h)).mp hqP).2
    (hasInjectionIn_trans (dom_mem hqM) omega_mem aleph1In_mem
      (isCountableIn_of_isFiniteIn (dom_mem hqM) ((mem_fsDomain h2).mp hqP).2.2.2)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  obtain ⟨α₁, hα₁, hFα, hEα⟩ := FilteredBook.exists_max hαF hαE
  obtain ⟨α₀, hα₀, h1α, hqα⟩ := FilteredBook.exists_max hα₁ hαq
  have hqα₀ : q ∈ fsDomain M.carrier α₀ := (mem_fsDomain_iff_dom_subset (trans h2 hα₀) h2
    (isOrdinal_aleph2In.isTransitive _ hα₀)).mpr ⟨hqP, fun _ h ↦ hqα (hqs h)⟩
  obtain ⟨F', hF', hF'd⟩ := fsIter_conditioned_build M hb hbf hF hα₀ hqα₀
  refine ⟨F', hF', α₀, hα₀, fun α hα hα₀α ↦ ?_⟩
  have h0α := (isOrdinal_aleph2In.mem hα).isTransitive _ hα₀α
  have hα2 := isOrdinal_aleph2In.isTransitive _ hα
  have hqα' : q ∈ fsDomain M.carrier α := fsDomain_mono (trans h2 hα₀) (trans h2 hα) h0α hqα₀
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K) (hqK : q ∈ K)
      (H : Set ZFSet.{u}) (hH : IsGeneric P H) (hHK : {p | p ∈ H ∧ p ∈ fsDomain M.carrier α} = K)
      (hs : val H τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
      fsEvalRel M.carrier F' (genericSet (before M hb hbf hα) K) = val H τ := by
    rw [(hF'd α hα h0α K hK).1 hqK, ← hFτ H hH hs]
    exact FilteredBook.evalRel_eq hb hbf hα hαF (fun _ h ↦ h0α (h1α (hFα h))) hFs hH hK hHK
  refine ⟨fun K hK ↦ ?_, hval _ (FilteredBook.isGeneric_stage M hb hbf hα hG) ⟨hqG, hqα'⟩ G hG
    rfl hXs⟩
  by_cases hqK : q ∈ K
  · obtain ⟨H, hH, hqH, hHK⟩ := fsIter_generic_extend M hb hbf (ZFSet.mem_insert _ _)
      (ZFSet.mem_insert_of_mem _ hα) hα2 hK hqP
      (by rw [restrict_eq_self_of_mem_fsDomain (trans h2 hα) hqα']; exact hqK)
    obtain ⟨⟨hsυ, hsτ⟩, hHΨ⟩ := (htruth H hH).mpr ⟨q, hqH, hq⟩
    have he := hval K hK hqK H hH hHK hsτ
    have he' : fsEvalRel M.carrier E (genericSet (before M hb hbf hα) K) = val H υ := by
      rw [← hEυ H hH hsυ]
      exact FilteredBook.evalRel_eq hb hbf hα hαE (fun _ h ↦ h0α (h1α (hEα h))) hEs hH hK hHK
    rw [← he, ← he'] at hHΨ
    have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
    exact ⟨_, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
      (subset_genericExtension _ hK.one_mem) hE
        (genericSet_mem_genericExtension _ hK.toIsFilter),
      hdown _ _ (fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _)
        (ZFSet.mem_insert_of_mem _ hα) hα2 hK hH hHK) _ _ hHΨ⟩
  · rw [(hF'd α hα h0α K hK).2 hqK]
    exact hfull α hα K hK

/-- A name which always denotes a bounded preorder is admissible. -/
theorem stageGood_of_always {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : ∀ (N : Set ZFSet.{u}) (R : ZFSet.{u}), Φ N (env R (aleph1In M.carrier) p) →
      BoundedPreorder N (aleph1In M.carrier) R) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (h : Always M hb hbf Φ p F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hP := hΦ _ _ (h K hK)
    refine ⟨hP.refl, hP.top, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hP.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hccc := fsIter_hasCCC M hb hbf α hα'
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre hccc).mpr fun K hK A hA hanti ↦ ?_⟩
  by_contra hc
  have hu := (unbounded_aleph1_iff_not_isCountableIn_ext M _ hccc hK hA hanti.1).mpr hc
  obtain ⟨γ, hγ, hγA⟩ := (hΦ _ _ (h K hK)).bounded A hA fun p hp ↦
    ⟨hanti.1 hp, fun q hq hpq ⟨ρ, hρ, h1, h2⟩ ↦ hanti.2 p hp q hq hpq ⟨ρ, hρ, h1, h2⟩⟩
  obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
  exact hγA ξ hξ hγξ

/-- A family of dense sets given by the sections of a relation is a set of dense sets of at
most the same size. -/
private theorem exists_family {N : Set ZFSet.{u}} [TransitiveModel N] {κ J Δ P : ZFSet.{u}}
    (hκ : κ ∈ N) (hJ : J ∈ N) (hΔ : Δ ∈ N) (hP : P ∈ N) (hJκ : HasInjectionIn N J κ) :
    ∃ 𝒟 ∈ N, HasInjectionIn N 𝒟 κ ∧
      (∀ D ∈ 𝒟, ∃ j ∈ J, ∀ q ∈ P, q ∈ D ↔ ZFSet.pair j q ∈ Δ) ∧
      ∀ j ∈ J, ∃ D ∈ 𝒟, ∀ q ∈ P, q ∈ D ↔ ZFSet.pair j q ∈ Δ := by
  have hR : Definable2 N (fun j D ↦ ∀ q ∈ P, q ∈ D ↔ ZFSet.pair j q ∈ Δ) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 1 0 4))).toDefinable2
      (M := N) [P, Δ] (by simp [hP, hΔ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hJ (powersetIn_mem hP) hR fun j hj ↦
    ⟨ZFSet.sep (fun q ↦ ZFSet.pair j q ∈ Δ) P, (mem_powersetIn hP).mpr
      ⟨sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [j, Δ]
        (by simp [trans hJ hj, hΔ])).of_iff fun _ _ ↦ Iff.rfl) hP, ZFSet.sep_subset⟩,
          fun q hq ↦ by simp [ZFSet.mem_sep, hq]⟩
  have hFF := isFunction_of_isFunc hFf
  refine ⟨ran F, ran_mem hF, ?_, fun D hD ↦ ?_, fun j hj ↦ ?_⟩
  · refine hasInjectionIn_trans (ran_mem hF) hJ hκ
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hF) hJ ⟨F, hF, ⟨fun z hz ↦ ?_, hFf.2⟩,
        fun D hD ↦ ?_⟩) hJκ
    · obtain ⟨j, hj, D, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hz⟩⟩
    · obtain ⟨j, hj⟩ := mem_ran.mp hD
      exact ⟨j, (ZFSet.pair_mem_prod.mp (hFf.1 hj)).1, hj⟩
  · obtain ⟨j, hj⟩ := mem_ran.mp hD
    exact ⟨j, (ZFSet.pair_mem_prod.mp (hFf.1 hj)).1,
      apply_eq_of_mem hFF hj ▸ hFR j (ZFSet.pair_mem_prod.mp (hFf.1 hj)).1⟩
  · exact ⟨_, mem_ran.mpr ⟨j, pair_apply_mem hFF (dom_eq_of_isFunc hFf ▸ hj)⟩, hFR j hj⟩

/-- Suppose that the book uses each name which always has a witness for `Ψ` at late stages. Let `Q`
be a poset of size at most `ℵ₁` in the final model, such that the order on `ω₁` induced by any map
onto `Q` has a witness for `Ψ`. Then there is a filter on `Q` which meets the dense sets
given by the sections of a relation `Δ` with `ℵ₁` indices. -/
theorem exists_filter_witness {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ)
    (hp : p ∈ M.carrier)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        Always M hb hbf (Witnessed Ψ) p F hα) → ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    (hdown : ∀ N N' : CTM.{u}, N.carrier ⊆ N'.carrier → ∀ X Y,
      Ψ N'.carrier (envCons Y (env X (aleph1In M.carrier) p)) →
        Ψ N.carrier (envCons Y (env X (aleph1In M.carrier) p)))
    (hfull : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (before M hb hbf hα) K), Witnessed Ψ (M.extend _ hK).carrier
        (env (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (aleph1In M.carrier) p))
    (hpre : ∀ (N : Set ZFSet.{u}) (R : ZFSet.{u}),
      Witnessed Ψ N (env R (aleph1In M.carrier) p) → BoundedPreorder N (aleph1In M.carrier) R)
    {G : Set ZFSet.{u}} (hG : IsGeneric (FilteredBook.final M hb hbf) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In M.carrier))
    (hwit : ∀ π ∈ (M.extend _ hG).carrier, ∀ l ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In M.carrier, apply π ξ = p) →
      l ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      ∃ Y ∈ (M.extend _ hG).carrier, Y ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Ψ (M.extend _ hG).carrier (envCons Y (env l (aleph1In M.carrier) p)))
    {J Δ : ZFSet.{u}} (hJ : J ∈ (M.extend _ hG).carrier)
    (hJi : HasInjectionIn (M.extend _ hG).carrier J (aleph1In M.carrier))
    (hΔ : Δ ∈ (M.extend _ hG).carrier)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ j ∈ J, ∃ q ∈ H, ZFSet.pair j q ∈ Δ := by
  have hsN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟J, hJ𝒟⟩ := exists_family (hsN aleph1In_mem) hJ hΔ Q.P_mem hJi
  obtain ⟨H, hH, hHP, h1, hu, hd, hm⟩ := FilteredBook.exists_filter hb hbf
    (A := fun α _ F ↦ ∃ hα : α ∈ aleph2In M.carrier, Always M hb hbf (Witnessed Ψ) p F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ (h α hα h0).2) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ by
      obtain ⟨Y, hY, hYs, hYΨ⟩ := hwit π hπ l hl hπf hπ0 hπs hls hlπ
      obtain ⟨F, hF, α₀, hα₀, h⟩ :=
        exists_name_witness hb hbf hΨ hp hdown hfull hG hl hY hls hYs hYΨ
      exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨⟨hα, (h α hα h0).1⟩,
        stageGood_of_always hb hbf hpre hα hF (h α hα h0).1, (h α hα h0).2⟩⟩)
    h𝒟 h𝒟i fun D hD p hp ↦ by
      obtain ⟨j, hj, hjD⟩ := h𝒟J D hD
      obtain ⟨q, hq, hjq⟩ := hdense j hj p hp
      exact ⟨q, (hjD q hq.mem_left).mpr hjq, hq⟩
  refine ⟨H, hH, hHP, h1, hu, hd, fun j hj ↦ ?_⟩
  obtain ⟨D, hD, hjD⟩ := hJ𝒟 j hj
  obtain ⟨q, hq, hqD⟩ := hm D hD
  exact ⟨q, hq, (hjD q (hHP hq)).mp hqD⟩

end FSBook

end TopologyByExample.Forcing
