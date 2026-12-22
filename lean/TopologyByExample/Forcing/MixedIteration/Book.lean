/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Iterating the posets of a definable class

Let `A` be a definable condition on a stage of a finite-support iteration of length `ω₂` and the
name of an iterand. Under GCH there is a bookkeeping function such that every active iterand
satisfies `A`, and every name which satisfies `A` at all late stages is used cofinally often.

A poset of size at most `ℵ₁` in the final model is isomorphic, up to equivalence of conditions,
to a relation on `ω₁`. If each such relation has a name of this kind then the final model has a
filter which meets any `ℵ₁` given dense sets. To find the name, let `Φ` be a first-order property
of relations on `ω₁` which passes to smaller models and holds for the full relation. A name for a
relation with property `Φ` in the final model can be changed to one which has property `Φ` in all
extensions by late stages. The new name denotes the full relation below conditions incompatible
with one which forces `Φ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FilteredBook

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
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M) hGCH
  have hN : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hri := isFunction_of_isFunc hrf
  have hB : b3FBad M ∈ fsNicePreorders M := b3FBad_mem_fsNicePreorders
  let Good (α l F : ZFSet.{u}) : Prop :=
    ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ A α l F
  have hG : Definable3 M Good :=
    ((Delta0Pred.pair_mem_const trans nonempty hr 0 2).toDefinable.and hA).of_iff
      fun _ _ ↦ Iff.rfl
  have hE : DefinablePred M (fun ρ ↦ ∃ F ∈ M, Good (ρ 0) (ρ 1) F) :=
    (DefinablePred.reindex hG (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let Choose (α l F : ZFSet.{u}) : Prop :=
    Good α l F ∨ (¬ ∃ F' ∈ M, Good α l F') ∧ F = b3FBad M
  have hC : Definable3 M Choose :=
    DefinablePred.or hG (hE.not.and (DefinablePred.eq_const (trans hN hB) 2))
  obtain ⟨book, hb, hbf, hbs⟩ := b3_exists_dynamic_fsBook hC fun α _ l _ ↦ by
    by_cases h : ∃ F' ∈ M, Good α l F'
    · obtain ⟨F, hF, hFG⟩ := h
      refine ⟨F, ⟨hFG.2.2.1, .inl hFG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨h', -⟩
      · exact hri.2 _ _ _ h'.1 hFG.1
      · exact (h' ⟨F, hF, hFG⟩).elim
    · refine ⟨b3FBad M, ⟨hB, .inr ⟨h, rfl⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨-, h'⟩
      · exact (h ⟨F', trans hN hF', h'⟩).elim
      · exact h'
  refine ⟨book, hb, hbf, fun β hβ hg ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_⟩
  · rcases hbs β hβ with h | ⟨-, h⟩
    · exact h.2.2.2
    · let P := fsIterPoset M book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
      rw [h] at hg
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hg.1).elim
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    have hp : ZFSet.pair α F ∈ raw :=
      hrα ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
    have hFG : Good α (fsIterLe M book α) F := ⟨hp, hα, hF, h α hα hα₀α⟩
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbs α hα with h' | ⟨h', -⟩
    · exact hri.2 _ _ _ h'.1 hp
    · exact (h' ⟨F, trans hN hF, hFG⟩).elim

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

private theorem exists_max {a b : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    (hb : b ∈ aleph2In M.carrier) : ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := by
  rcases (isOrdinal_aleph2In.mem ha).mem_trichotomous (isOrdinal_aleph2In.mem hb) with h | rfl | h
  · exact ⟨b, hb, fun _ hx ↦ (isOrdinal_aleph2In.mem hb).isTransitive _ h hx, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, fun _ hx ↦ (isOrdinal_aleph2In.mem ha).isTransitive _ h hx⟩

/-- A name bounded by a stage has the same value for a filter and its part in that stage. -/
private theorem evalRel_eq {F α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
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
private theorem exists_nice {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier)
    (hτn : IsName (final M hb hbf).P τ) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ G, IsGeneric (final M hb hbf) G →
      val G τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      fsEvalRel M.carrier F (genericSet (final M hb hbf) G) = val G τ := by
  have hP := (final M hb hbf).P_mem
  have hw := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (final M hb hbf) hw hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hw (antichainsIn_mem _)).mp hF
  refine ⟨F, (mem_funsIn hw (cntSubsetsIn_mem hP)).mpr ⟨hFM, fun z hz ↦ ?_, hFf.2⟩,
    fun G hG hs ↦ ZFSet.ext fun z ↦ ?_⟩
  · obtain ⟨x, hx, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    obtain ⟨hSM, hSa⟩ := (mem_antichainsIn _).mp hS
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hP).mpr
      ⟨hSM, hSa.1, fsIter_hasCCC M hb hbf _ _ S hSM hSa⟩⟩
  · simp only [fsEvalRel, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, t, ht, htG⟩
      exact (hFτ z hz G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hz
      obtain ⟨t, ht, htG⟩ := (hFτ z (hs hz) G hG).mp hz
      exact ⟨hs hz, t, ht, (mem_genericSet hG.subset).mpr htG⟩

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
  have h2 := aleph2In_mem (M := M.carrier)
  have hw := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  let P := final M hb hbf
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  -- some condition forces the property of the name
  obtain ⟨φ, hφ⟩ := (PureDelta0.subset 0 1).toPureFormula.and
    (hΦ.reindex (fun | 0 => 0 | i + 1 => i + 2))
  let ν : ℕ → ZFSet.{u} := envCons τ (envCons
    (check P.one (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) fun i ↦ check P.one (σ i))
  have hν : ∀ i, ν i ∈ M.carrier
    | 0 => hτ
    | 1 => check_mem P.one_mem hw
    | i + 2 => check_mem P.one_mem (hσ i)
  have hνn : ∀ i, IsName P.P (ν i)
    | 0 => hτn
    | 1 => isName_check P.one_mem_P _
    | i + 2 => isName_check P.one_mem_P _
  have htruth (H : Set ZFSet.{u}) (hH : IsGeneric P H) :
      (val H τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend P hH).carrier (envCons (val H τ) σ)) ↔ ∃ p ∈ H, Forces P φ p ν := by
    rw [← truth_lemma hH φ hν hνn]
    have : TransitiveModel (M.extend P hH).carrier := (M.extend P hH).model
    have hmem (i : ℕ) : (val H ∘ ν) i ∈ (M.extend P hH).carrier := ⟨ν i, hν i, hνn i, rfl⟩
    refine Iff.trans ?_ (hφ (M.extend P hH).carrier (trans (M := (M.extend P hH).carrier))
      _ hmem).symm
    have h1 : (val H ∘ ν) 1 = ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
      val_check hH.one_mem _
    have h3 : (val H ∘ ν) ∘ (fun | 0 => 0 | i + 1 => i + 2 : ℕ → ℕ) = envCons (val H τ) σ := by
      funext i
      match i with
      | 0 => rfl
      | i + 1 => exact val_check hH.one_mem _
    rw [h3, h1]
    exact Iff.rfl
  obtain ⟨p, hpG, hp⟩ := (htruth G hG).mp ⟨hXs, hXΦ⟩
  have hpP := hG.subset hpG
  obtain ⟨F, hF, hFτ⟩ := exists_nice hb hbf hτ hτn
  obtain ⟨αF, hαF, hFs⟩ := fsNicePreorder_support_bound hF
  have hpM := trans P.P_mem hpP
  obtain ⟨αp, hαp, hps⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (dom_mem hpM)
    ((mem_fsDomain_iff_dom_subset h2 h2 (fun _ h ↦ h)).mp hpP).2
    (hasInjectionIn_trans (dom_mem hpM) omega_mem aleph1In_mem
      (isCountableIn_of_isFiniteIn (dom_mem hpM) ((mem_fsDomain h2).mp hpP).2.2.2)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  obtain ⟨α₀, hα₀, hFα, hpα⟩ := exists_max hαF hαp
  have hpα₀ : p ∈ fsDomain M.carrier α₀ := (mem_fsDomain_iff_dom_subset (trans h2 hα₀) h2
    (isOrdinal_aleph2In.isTransitive _ hα₀)).mpr ⟨hpP, fun _ h ↦ hpα (hps h)⟩
  obtain ⟨F', hF', hF'd⟩ := fsIter_conditioned_build M hb hbf hF hα₀ hpα₀
  refine ⟨F', hF', α₀, hα₀, fun α hα hα₀α ↦ ?_⟩
  have h0α := (isOrdinal_aleph2In.mem hα).isTransitive _ hα₀α
  have hα2 := isOrdinal_aleph2In.isTransitive _ hα
  have hpα' : p ∈ fsDomain M.carrier α := fsDomain_mono (trans h2 hα₀) (trans h2 hα) h0α hpα₀
  have hFα' : αF ⊆ α := fun _ h ↦ h0α (hFα h)
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (stage M hb hbf hα) K) (hpK : p ∈ K)
      (H : Set ZFSet.{u}) (hH : IsGeneric P H) (hHK : {p | p ∈ H ∧ p ∈ fsDomain M.carrier α} = K)
      (hs : val H τ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
      fsEvalRel M.carrier F' (genericSet (stage M hb hbf hα) K) = val H τ := by
    rw [(hF'd α hα h0α K hK).1 hpK, ← hFτ H hH hs]
    exact evalRel_eq hb hbf hα hαF hFα' hFs hH hK hHK
  refine ⟨fun K hK ↦ ?_, hval _ (isGeneric_stage M hb hbf hα hG) ⟨hpG, hpα'⟩ G hG rfl hXs⟩
  by_cases hpK : p ∈ K
  · obtain ⟨H, hH, hpH, hHK⟩ := fsIter_generic_extend M hb hbf (ZFSet.mem_insert _ _)
      (ZFSet.mem_insert_of_mem _ hα) hα2 hK hpP
      (by rw [restrict_eq_self_of_mem_fsDomain (trans h2 hα) hpα']; exact hpK)
    obtain ⟨hs, hHΦ⟩ := (htruth H hH).mpr ⟨p, hpH, hp⟩
    have he := hval K hK hpK H hH hHK hs
    rw [← he] at hHΦ
    have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
    exact hdown _ _ (fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _)
      (ZFSet.mem_insert_of_mem _ hα) hα2 hK hH hHK) _
      (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem) hF'
        (genericSet_mem_genericExtension _ hK.toIsFilter)) hHΦ
  · rw [(hF'd α hα h0α K hK).2 hpK]
    exact hfull α hα K hK

/-- Pull a poset of size at most `ℵ₁` and a family of dense sets back to `ω₁`. -/
private theorem exists_transfer {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasInjectionIn N Q.P (aleph1In N)) {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ N) (h0 : Q.P ∈ 𝒟)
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
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQ
  obtain ⟨l, hl, hls, hlπ⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  obtain ⟨d, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟 h1 h0 h𝒟i
  have hπi := isFunction_of_isFunc hπf
  have hdi := isFunction_of_isFunc hdf
  let R (γ ξ : ZFSet.{u}) := ∃ D ∈ 𝒟, ZFSet.pair γ D ∈ d ∧ ∃ p ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ p ∈ D
  have hR : Definable2 N R :=
    (((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 5
      ((PureDelta0.pair_mem 3 0 7).and (PureDelta0.mem 0 1))))).toDefinable2 (M := N)
      [𝒟, d, Q.P, π] (by simp [h𝒟, hd, Q.P_mem, hπ]))).of_iff fun _ _ ↦ Iff.rfl
  have hE {γ ξ : ZFSet.{u}} : ZFSet.pair γ ξ ∈ ZFSet.pairSep R (aleph1In N) (aleph1In N) ↔
      γ ∈ aleph1In N ∧ ξ ∈ aleph1In N ∧ R γ ξ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨γ, ha, ξ, hb, rfl, h⟩⟩
  have hπa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  refine ⟨π, hπ, l, hl, _, pairSep_mem hR h1 h1, hπf, hπ0, hπs, hls, hlπ, fun z hz ↦ ?_,
    fun γ hγ ξ hξ ↦ ?_, fun D hD ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨D, hD, -⟩ := hdf.2 γ hγ
    have hD𝒟 := (ZFSet.pair_mem_prod.mp (hdf.1 hD)).2
    obtain ⟨q, hq, hqξ⟩ := h𝒟d D hD𝒟 _ (ZFSet.pair_mem_prod.mp (hπf.1 (hπa hξ))).2
    obtain ⟨η, hη, rfl⟩ := hπs q hqξ.mem_left
    exact ⟨η, hη, hE.mpr ⟨hγ, hη, D, hD𝒟, hD, _, hqξ.mem_left, hπa hη, hq⟩,
      (hlπ η hη ξ hξ).mpr hqξ⟩
  · obtain ⟨γ, hγ, hD'⟩ := hds D hD
    refine ⟨γ, hγ, fun ξ hξ h ↦ ?_⟩
    obtain ⟨-, -, D', -, h1, p, -, h2, h3⟩ := hE.mp h
    rwa [hdi.2 _ _ _ hD' h1, apply_eq_of_mem hπi h2]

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
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1N : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have h1 := aleph1In_mem (M := M.carrier)
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  -- add the whole poset to the family
  obtain ⟨π, hπ, l, hl, E, hE, hπf, hπ0, hπs, hls, hlπ, hEs, hEd, hED⟩ :=
    exists_transfer (N := N) Q (h1N.symm ▸ hQ) (𝒟 := 𝒟 ∪ {Q.P})
      (union_mem h𝒟 (singleton_mem Q.P_mem)) (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
        rfl))) (hasInjectionIn_union_aleph1 h𝒟 (singleton_mem Q.P_mem) (h1N.symm ▸ h𝒟i)
        (hasInjectionIn_trans (singleton_mem Q.P_mem) omega_mem aleph1In_mem
          (isCountableIn_singleton Q.P_mem)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))) fun D hD ↦ by
        rcases ZFSet.mem_union.mp hD with hD | hD
        · exact h𝒟d D hD
        · rw [ZFSet.mem_singleton.mp hD]
          exact fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
  rw [h1N] at hπf hπs hls hlπ hEs hEd hED
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := hname π hπ l hl hπf hπ0 hπs hls hlπ
  obtain ⟨τ, hτ, hτn, rfl⟩ := hE
  obtain ⟨FE, hFE, hFEτ⟩ := exists_nice hb hbf hτ hτn
  obtain ⟨αE, hαE, hFEs⟩ := fsNicePreorder_support_bound hFE
  obtain ⟨α₁, hα₁, h01, hE1⟩ := exists_max hα₀ hαE
  obtain ⟨α, hα, hα₁α, hbα⟩ := hhit F hF α₁ hα₁ fun α hα h ↦ (hFα α hα (by
    rcases (isOrdinal_aleph2In.mem hα₀).mem_trichotomous (isOrdinal_aleph2In.mem hα) with h' | rfl |
      h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (h01 h)).elim
    · exact (ZFSet.mem_asymm h (h01 h')).elim)).1
  have h0α : α₀ ∈ α := by
    rcases (isOrdinal_aleph2In.mem hα₀).mem_trichotomous (isOrdinal_aleph2In.mem hα) with h' | rfl |
      h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (h01 hα₁α)).elim
    · exact (ZFSet.mem_asymm hα₁α (h01 h')).elim
  obtain ⟨-, hgood, hval⟩ := hFα α hα h0α
  have hK := isGeneric_stage M hb hbf hα hG
  have hKT : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hEK : val G τ ∈ (M.extend _ hK).carrier := by
    rw [← hFEτ G hG hEs, ← evalRel_eq hb hbf hα hαE (fun _ h ↦
      (isOrdinal_aleph2In.mem hα).isTransitive _ hα₁α (hE1 h)) hFEs hG hK rfl]
    exact fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hFE
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨H, hH, hHs, hH0, hHu, hHd, hHm⟩ :=
    b3_fsIter_stage_generic_filter M hb hbf hα (hbα.symm ▸ hgood) hG
  rw [hbα, hval] at hHu hHd hHm
  obtain ⟨H', hH', h3, h4, h5, h6, h7⟩ := b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH hHs
    hH0 hHd fun γ hγ ↦ by
      have hEγ : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ val G τ) (aleph1In M.carrier) ∈
          (M.extend _ hK).carrier := sep_mem_of_definable
        (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := (M.extend _ hK).carrier) [γ, val G τ]
          (by simp [hsK (trans h1 hγ), hEK])).of_iff fun _ _ ↦ Iff.rfl) (hsK h1)
      obtain ⟨η, hη, hηE⟩ := hHm _ hEγ fun ξ hξ ↦ by
        obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hη, h2⟩
      exact ⟨η, hη, (ZFSet.mem_sep.mp hηE).2⟩
  exact ⟨H', hH', h3, h4, h5, h6, fun D hD ↦ h7 D (ZFSet.mem_union.mpr (.inl hD))⟩

end FilteredBook

end TopologyByExample.Forcing
