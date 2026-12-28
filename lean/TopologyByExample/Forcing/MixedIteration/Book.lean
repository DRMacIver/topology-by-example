/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.Iteration.FiniteSupport.Bookkeeping
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.Model.Sections

/-!
# Iterating the posets of a definable class

Let `A` be a definable condition on a stage of a finite-support iteration of length `ω₂` and the
name of an iterand. If `2^ℵ₁ = ℵ₂`, then there is a bookkeeping function such that every active
iterand satisfies `A`, and every name which satisfies `A` at all late stages is used cofinally
often.

A poset of size at most `ℵ₁` in the final model is isomorphic, up to equivalence of conditions,
to a relation on `ω₁`. If each such relation has a name of this kind then the final model has a
filter which meets any `ℵ₁` given dense sets. To find the name, let `Φ` be a first-order property
of relations on `ω₁` which passes to smaller models and holds for the full relation. A name for a
relation with property `Φ` in the final model can be changed to one which has property `Φ` in all
extensions by late stages. The new name denotes the full relation below conditions incompatible
with one which forces `Φ`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FilteredBook

/-- If `2^ℵ₁ = ℵ₂` then there is a bookkeeping function whose active iterands satisfy a definable
condition `A`, and which uses every name satisfying `A` at all late stages. -/
theorem exists_book_of_pow {M : Set ZFSet.{u}} [TransitiveModel M]
    (hp : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M))
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M fun α l F ↦ α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ A α l F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        A β (fsIterLe M book β) (apply book β)) ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α → A α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F :=
  FSFrame.cccPreorders_exists_restricted_book aleph2In_mem isOrdinal_aleph2In isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp) hA

/-- Under GCH there is a bookkeeping function whose active iterands satisfy a definable
condition `A`, and which uses every name satisfying `A` at all late stages. -/
theorem exists_book {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M fun α l F ↦ α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ A α l F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        A β (fsIterLe M book β) (apply book β)) ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α → A α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F :=
  FSFrame.cccPreorders_exists_restricted_book aleph2In_mem isOrdinal_aleph2In isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH) hA

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The final stage of an iteration of length `ω₂`. -/
noncomputable abbrev final : ForcingPoset M.carrier :=
  fsIterPoset M.carrier book hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)

/-- An earlier stage of an iteration of length `ω₂`. -/
noncomputable abbrev stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : ForcingPoset M.carrier :=
  fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)

/-- The part of a generic filter for the final stage in an earlier stage is generic. -/
theorem isGeneric_stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (final M hb hbf) G) :
    IsGeneric (stage M hb hbf hα) {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} :=
  fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
    (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hα h) hG

variable {M}

theorem exists_max {a b : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    (hb : b ∈ aleph2In M.carrier) : ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c :=
  (fsFrame M.carrier).exists_max ha hb

private theorem prod_le : HasInjectionIn M.carrier
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (aleph1In M.carrier) :=
  hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- A name bounded by a stage has the same value for a filter and its part in that stage. -/
theorem evalRel_eq {F α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hβα : β ⊆ α)
    (hF : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F z, t ∈ fsDomain M.carrier β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G) {K : Set ZFSet.{u}}
    (hK : IsGeneric (stage M hb hbf hα) K) (hGK : {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} = K) :
    fsEvalRel M.carrier F (genericSet (stage M hb hbf hα) K) =
      fsEvalRel M.carrier F (genericSet (final M hb hbf) G) := by
  have h2 := aleph2In_mem (M := M.carrier)
  ext z
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  rw [mem_genericSet hK.subset, mem_genericSet hG.subset, ← hGK]
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fsDomain_mono (trans h2 hβ) (trans h2 hα) hβα (hF z hz t ht)⟩⟩

/-- A relation on `ω₁` in the final model has a nice name, and any name for it has the values of
the nice one wherever it denotes a relation on `ω₁`. -/
theorem exists_nice {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier)
    (hτn : IsName (final M hb hbf).P τ) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ G, IsGeneric (final M hb hbf) G →
      val G τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      fsEvalRel M.carrier F (genericSet (final M hb hbf) G) = val G τ := by
  obtain ⟨F, hF, -, h⟩ := (fsFrame M.carrier).exists_nice_name hb hbf (ZFSet.mem_insert _ _)
    (fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)) (prod_mem aleph1In_mem aleph1In_mem) hτ hτn
  exact ⟨F, hF, h⟩

/-- Let `Φ` be a first-order property of relations on `ω₁`, with parameters from `M`, which
passes to smaller models and holds of the full relation in extensions by all stages. Each
relation with property `Φ` in the final model has a name which has property `Φ` in every generic
extension by a late stage. -/
theorem exists_name {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M.carrier)
    (hdown : ∀ N N' : CTM.{u}, N.carrier ⊆ N'.carrier → ∀ X ∈ N.carrier,
      Φ N'.carrier (envCons X σ) → Φ N.carrier (envCons X σ))
    (hfull : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (stage M hb hbf hα) K), Φ (M.extend _ hK).carrier
        (envCons (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) σ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G) {X : ZFSet.{u}}
    (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hXΦ : Φ (M.extend _ hG).carrier (envCons X σ)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∃ α₀ ∈ aleph2In M.carrier,
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (stage M hb hbf hα) K),
          Φ (M.extend _ hK).carrier (envCons (fsEvalRel M.carrier F
            (genericSet (stage M hb hbf hα) K)) σ)) ∧
        fsEvalRel M.carrier F (genericSet (stage M hb hbf hα)
          {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = X := by
  have hc : HasCCC M.carrier ((fsFrame M.carrier).poset book hb hbf _ (ZFSet.mem_insert _ _)) :=
    fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  obtain ⟨F, hF, α₀, hα₀, h⟩ := (fsFrame M.carrier).exists_late_name hb hbf
    (Ψ := fun T ρ ↦ Φ T (ρ ∘ Nat.succ)) (hΦ.reindex Nat.succ) hσ aleph1In_mem omega_subset_aleph1In
    long_fsFrame (prod_mem aleph1In_mem aleph1In_mem) prod_le (empty_mem _)
    (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    (prod_mem aleph1In_mem aleph1In_mem) subset_rfl (fun N N' h X hX _ _ ↦ hdown N N' h X hX)
    (fun α hα K hK ↦ ⟨∅, empty_mem (M.extend _ hK).carrier, hfull α hα K hK⟩)
    hc hG hX hXs (empty_mem (M.extend _ hG).carrier)
    (ZFSet.empty_subset _) hXΦ
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun K hK ↦ ((h α hα h0).1 K hK).elim fun _ h ↦ h.2,
    (h α hα h0).2⟩⟩

/-- Pull a poset of size at most `ℵ₁` and a family of dense sets back to `ω₁`. -/
theorem exists_transfer {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasInjectionIn N Q.P (aleph1In N)) {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ N) (_ : Q.P ∈ 𝒟)
    (h𝒟i : HasInjectionIn N 𝒟 (aleph1In N)) (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ π ∈ N, ∃ l ∈ N, ∃ E ∈ N, ZFSet.IsFunc (aleph1In N) Q.P π ∧ apply π ∅ = Q.one ∧
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) ∧
      l ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      (∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) ∧
      E ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      (∀ γ ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ l) ∧
      ∀ D ∈ 𝒟, ∃ γ ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D := by
  have h1 := aleph1In_mem (M := N)
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := exists_surjection_map_empty Q h1
    (omega_subset_aleph1In ZFSet.omega_zero) hQ
  obtain ⟨E, hE, hEs, hEd, hED⟩ := exists_dense_relation Q h1 hπ hπf hπs h𝒟 h𝒟i h𝒟d
  refine ⟨π, hπ, _, pullback_le_mem Q h1 hπ, E, hE, hπf, hπ0, hπs, fun z hz ↦ ?_,
    fun ξ hξ η hη ↦ ?_, hEs, fun γ hγ ξ hξ ↦ ?_, fun D hD ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩
  · obtain ⟨η, hη, h, h'⟩ := hEd γ hγ ξ hξ
    exact ⟨η, hη, h, pair_mem_pairSep.mpr ⟨hη, hξ, h'⟩⟩
  · obtain ⟨γ, hγ, h⟩ := hED D hD
    exact ⟨γ, hγ, fun ξ _ ↦ h ξ⟩

/-- Transfer the generic filter at one stage. The order is the pullback of `Q` by `π`.
The dense sets in `𝒟` are covered by sections of a single relation in the stage model,
as provided by `exists_transfer`. -/
theorem filter_of_transfer {α π l E 𝒟 : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hg : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G)
    (hl : fsEvalRel M.carrier (apply book α) (genericSet (stage M hb hbf hα)
      {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = l)
    (hE : E ∈ (M.extend _ (isGeneric_stage M hb hbf hα hG)).carrier)
    (Q : ForcingPoset (M.extend _ hG).carrier) (hπ : π ∈ (M.extend _ hG).carrier)
    (hπf : ZFSet.IsFunc (aleph1In M.carrier) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hlπ : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η))
    (hEd : ∀ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
      ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ l)
    (hED : ∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have hW : aleph1In M.carrier ∈ (M.extend _ (isGeneric_stage M hb hbf hα hG)).carrier :=
    subset_genericExtension _ (isGeneric_stage M hb hbf hα hG).one_mem aleph1In_mem
  obtain ⟨H, hH, hHs, hH0, -, hHd, hHm⟩ := fsIter_stage_generic_filter M hb hbf hα hg hG
  rw [hl] at hHd hHm
  refine fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH hHs hH0 hHd fun γ hγ ↦ ?_
  obtain ⟨η, hη, hηE⟩ := hHm _ (sectionIn_mem hE hW (trans hW hγ)) fun ξ hξ ↦ by
    obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
    exact ⟨η, mem_sectionIn.mpr ⟨hη, h1⟩, hη, h2⟩
  exact ⟨η, hη, (mem_sectionIn.mp hηE).2⟩

/-- Suppose the book uses each name which satisfies `A` at all late stages. Let `Q` be a poset of
size at most `ℵ₁` in the final model, and suppose the order on `ω₁` induced by any map onto `Q`
has a name which satisfies `A` and is admissible at all late stages. Then there is a filter on `Q`
which meets any `ℵ₁` given dense sets. -/
theorem exists_filter {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α → A α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (final M hb hbf) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In M.carrier))
    (hname : ∀ π ∈ (M.extend _ hG).carrier, ∀ l ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In M.carrier, apply π ξ = p) →
      l ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      ∃ F ∈ fsNicePreorders M.carrier, ∃ α₀ ∈ aleph2In M.carrier,
        ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          A α (fsIterLe M.carrier book α) F ∧
          FSStageGood M.carrier α (fsIterLe M.carrier book α) F ∧
          fsEvalRel M.carrier F (genericSet (stage M hb hbf hα)
            {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = l)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In M.carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have hc : HasCCC M.carrier ((fsFrame M.carrier).poset book hb hbf _ (ZFSet.mem_insert _ _)) :=
    fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  refine (fsFrame M.carrier).exists_filter hb hbf aleph1In_mem omega_subset_aleph1In long_fsFrame
    prod_le hc hhit hG Q hQ (fun π hπ hπf hπ0 hπs ↦ ?_) h𝒟 h𝒟i h𝒟d
  have hw : aleph1In M.carrier ∈ (M.extend _ hG).carrier :=
    subset_genericExtension _ hG.one_mem aleph1In_mem
  refine hname π hπ _ (pullback_le_mem Q hw hπ) hπf hπ0 hπs (fun z hz ↦ ?_) fun ξ hξ η hη ↦ ?_
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩

end FilteredBook

end TopologyByExample.Forcing
