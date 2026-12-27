/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer

/-!
# Forcing axioms for a class of posets with a first-order property

Let `Φ` be a first-order property of relations on `ω₁` with a parameter. Suppose that a finite
support iteration of length `ω₂` uses each name which is forced to have the property `Φ` at all late
stages. In the last model let `Q` be a poset of size at most `ℵ₁`, and suppose that the orders on
`ω₁` induced by maps onto `Q` have the property `Φ`. Then `Q` has filters which meet `ℵ₁` given
dense sets.

There is a form for a property with a witness. Let `Ψ` be a first-order property of a relation on
`ω₁`, a second relation, which is a witness,
`ω₁` and a parameter `p`. Suppose that `2^ℵ₁ = ℵ₂`. Then there is a finite-support iteration of
length `ω₂` whose iterands have witnesses for `Ψ`, and which uses each name which is forced to
have a witness at all late stages. In the last model every poset of size at most `ℵ₁` which has a
witness has a filter meeting `ℵ₁` given dense sets.

* `FSBook.exists_book_always`: the iteration.
* `FSBook.exists_filter_always`: the filters for a property `Φ`.
* `FSBook.exists_filter_witness`: the filters for a property `Ψ` with a witness.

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

/-- A name which always denotes a bounded preorder is admissible. -/
theorem stageGood_of_always {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : ∀ (N : Set ZFSet.{u}) (R : ZFSet.{u}), Φ N (env R (aleph1In M.carrier) p) →
      BoundedPreorder N (aleph1In M.carrier) R) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (h : Always M hb hbf Φ p F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  exact FSFrame.cccPreorders_good hb aleph2In_mem isOrdinal_aleph2In hbf hα hF
    fun K hK ↦ hΦ _ _ (h K hK)

/-- **The forcing axiom for a property.** Let `Φ` be a first-order property which implies that a
relation on `ω₁` is a preorder with bounded antichains, which passes to smaller models, and which
the full relation has in the extensions by all stages. Suppose that the book uses each name which
has property `Φ` at all late stages. In the final model let `Q` be a poset of size at most `ℵ₁` such
that the orders on `ω₁` induced by maps onto `Q` have property `Φ`. Then there is a filter on `Q`
which meets any `ℵ₁` given dense sets. -/
theorem exists_filter_always {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    (hp : p ∈ M.carrier)
    (hpre : ∀ (N : Set ZFSet.{u}) (R : ZFSet.{u}), Φ N (env R (aleph1In M.carrier) p) →
      BoundedPreorder N (aleph1In M.carrier) R)
    (hdown : ∀ N N' : Set ZFSet.{u}, N ⊆ N' → ∀ X,
      Φ N' (env X (aleph1In M.carrier) p) → Φ N (env X (aleph1In M.carrier) p))
    (hfull : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (before M hb hbf hα) K),
        aleph1In (M.extend _ hK).carrier = aleph1In M.carrier → Φ (M.extend _ hK).carrier
          (env (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (aleph1In M.carrier) p))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α → Always M hb hbf Φ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (FilteredBook.final M hb hbf) G)
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQΦ : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier →
      ∀ π ∈ (M.extend _ hG).carrier, ∀ l ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In (M.extend _ hG).carrier, apply π ξ = p) →
      (∀ ξ ∈ aleph1In (M.extend _ hG).carrier, ∀ η ∈ aleph1In (M.extend _ hG).carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      Φ (M.extend _ hG).carrier (env l (aleph1In (M.extend _ hG).carrier) p))
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)) hG
  have hQΦ := hQΦ h1
  rw [h1] at hQ h𝒟i hQΦ
  refine FilteredBook.exists_filter hb hbf
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier, Always M hb hbf Φ p F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 h𝒟i h𝒟d
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name hb hbf hΦ
    (σ := envCons (aleph1In M.carrier) fun _ ↦ p) (fun | 0 => aleph1In_mem | _ + 1 => hp)
    (fun N N' hN X _ ↦ hdown _ _ hN X) (fun α hα K hK ↦ hfull α hα K hK
      (ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert_of_mem _ hα)) hK))
    hG hl hls (hQΦ π hπ l hl hπf hπ0 hπs hlπ)
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
    stageGood_of_always hb hbf hpre hα hF (hFα α hα h0).1, (hFα α hα h0).2⟩⟩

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
  have hσ : ∀ i, envCons (aleph1In M.carrier) (fun _ ↦ p) i ∈ M.carrier
    | 0 => aleph1In_mem
    | _ + 1 => hp
  have hw := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  obtain ⟨H, hH, hHP, h1, hu, hd, hm⟩ := FSFrame.cccPreorders_exists_filter hb aleph2In_mem
    isOrdinal_aleph2In hbf long_fsFrame hΨ hσ hw (hasInjectionIn_card_prod_self
      aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (fun N R Z hZ h ↦ hpre N R ⟨Z, hZ, h⟩)
    (fun N N' h X _ Z _ ↦ hdown N N' h X Z) hfull hhit hG Q hQ (fun π hπ hπf hπ0 hπs ↦ by
      have hw := subset_genericExtension (M := M.carrier) _ hG.one_mem aleph1In_mem
      refine hwit π hπ _ (pullback_le_mem Q hw hπ) hπf hπ0 hπs (fun z hz ↦ ?_) fun ξ hξ η hη ↦ ?_
      · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · rw [pair_mem_pairSep]
        exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩)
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
