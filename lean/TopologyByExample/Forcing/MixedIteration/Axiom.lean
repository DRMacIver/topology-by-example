/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Book
public import TopologyByExample.Forcing.MixedIteration.Stages
import all TopologyByExample.Forcing.Constructible.Axioms

/-!
# Martin's axiom for filling posets

Fix a filling family of functions in a model of GCH. A finite-support iteration of length `ω₂`
whose iterands are all filling keeps the family filling. With bookkeeping, it gives a model in
which every filling poset of size at most `ℵ₁` has a filter meeting any `ℵ₁` given dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

/-- A filling poset is ccc. -/
theorem hasCCC_of_fillsRel {N : Set ZFSet.{u}} [TransitiveModel N] {f : ZFSet.{u}}
    (hf : IsFunction f) {P : ForcingPoset N} (h : FillsRel N (aleph1In N) f P.P P.le) :
    HasCCC N P := by
  intro A hA ⟨hAP, hAi⟩
  by_contra hc
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  have h1 := isFunction_of_isFunc hif
  obtain ⟨n, hn, h1n, ζ, hζ, hv⟩ := h i hi (fun z hz ↦ by
    obtain ⟨ξ, hξ, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hif.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hAP hp⟩) (fun γ hγ ↦ by
    have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
    obtain ⟨p, hp, -⟩ := hif.2 _ hs
    exact ⟨_, hs, p, hAP (ZFSet.pair_mem_prod.mp (hif.1 hp)).2, ZFSet.mem_insert _ _, hp⟩)
    (zfNat 1) (zfNat_mem_omega 1)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have h1n := zfNat_mem_iff.mp h1n
  obtain ⟨ξ, hξ, p, -, hp, hval, hζp⟩ := hv (zfNat 0) (zfNat_mem_iff.mpr (by omega))
  obtain ⟨ξ', hξ', p', -, hp', hval', hζp'⟩ := hv (zfNat 1) (zfNat_mem_iff.mpr h1n)
  have hpA := (ZFSet.pair_mem_prod.mp (hif.1 hp)).2
  have hpA' := (ZFSet.pair_mem_prod.mp (hif.1 hp')).2
  refine hAi p hpA p' hpA' (fun he ↦ ?_) ⟨ζ, hζ, hζp, hζp'⟩
  subst he
  obtain rfl := hii ξ hξ ξ' hξ' p hpA hp hp'
  exact absurd (zfNat_injective (hf.2 _ _ _ hval hval')) (by omega)

/-- The full relation is filling if the family is. -/
theorem fillsRel_full {N : Set ZFSet.{u}} [TransitiveModel N] {w f B : ZFSet.{u}} (hw : w ∈ N)
    (hB : B ∈ N) (h0 : ∅ ∈ B) (h : Fills N w f) : FillsRel N w f B (ZFSet.prod B B) := by
  intro W hW _ hu k hk
  let S := ZFSet.sep (fun ξ ↦ ∃ η ∈ B, ZFSet.pair ξ η ∈ W) w
  have hS : S ∈ N := sep_mem_of_definable ((DefinablePred.bex_const trans hB
    (Delta0Pred.pair_mem_const trans nonempty hW 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl) hw
  obtain ⟨n, hn, hkn, hv⟩ := h S hS ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, η, hη, hγξ, h⟩ := hu γ hγ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, η, hη, h⟩, hγξ⟩) k hk
  refine ⟨n, hn, hkn, ∅, h0, fun v hvn ↦ ?_⟩
  obtain ⟨ξ, hξ, hval⟩ := hv v hvn
  obtain ⟨hξ, η, hη, h⟩ := ZFSet.mem_sep.mp hξ
  exact ⟨ξ, hξ, η, hη, h, hval, ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩⟩

/-- A filling poset stays filling when each condition is replaced by an index in `B`. -/
theorem FillsRel.pullback {N : Set ZFSet.{u}} [TransitiveModel N] {w f B π l : ZFSet.{u}}
    {Q : ForcingPoset N} (h : FillsRel N w f Q.P Q.le) (hw : w ∈ N) (hB : B ∈ N) (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc B Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ B, apply π ξ = p)
    (hl : ∀ ξ ∈ B, ∀ η ∈ B, ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    FillsRel N w f B l := by
  intro W hW _ hu k hk
  have hπi := isFunction_of_isFunc hπf
  let R (ξ p : ZFSet.{u}) := ∃ η ∈ B, ZFSet.pair ξ η ∈ W ∧ ZFSet.pair η p ∈ π
  have hR : Definable2 N R :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 0 2 5))).toDefinable2
      (M := N) [B, W, π] (by simp [hB, hW, hπ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hkn, ζ, hζ, hv⟩ := h _ (pairSep_mem hR hw Q.P_mem) pairSep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, η, hη, hγξ, h⟩ := hu γ hγ
    obtain ⟨p, hp, -⟩ := hπf.2 η hη
    have hpP := (ZFSet.pair_mem_prod.mp (hπf.1 hp)).2
    exact ⟨ξ, hξ, p, hpP, hγξ, pair_mem_pairSep.mpr ⟨hξ, hpP, η, hη, h, hp⟩⟩) k hk
  obtain ⟨ζ, hζB, rfl⟩ := hπs ζ hζ
  refine ⟨n, hn, hkn, ζ, hζB, fun v hvn ↦ ?_⟩
  obtain ⟨ξ, hξ, p, -, hp, hval, hle⟩ := hv v hvn
  obtain ⟨-, -, η, hη, h1, h2⟩ := pair_mem_pairSep.mp hp
  refine ⟨ξ, hξ, η, hη, h1, hval, (hl ζ hζB η hη).mpr ?_⟩
  rw [apply_eq_of_mem hπi h2]
  exact hle

variable {M : CTM.{u}} {book f : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- An iterand which is filling in all extensions by the earlier stages makes a filling two-step
iteration. -/
theorem stageFills_of_fillsRel {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FilteredBook.stage M hb hbf hα) K),
      FillsRel (M.extend _ hK).carrier (aleph1In M.carrier) f (aleph1In M.carrier)
        (fsEvalRel M.carrier F (genericSet (FilteredBook.stage M hb hbf hα) K))) :
    StageFills M.carrier f α (fsIterLe M.carrier book α) F := by
  intro W hW hu k hk
  let P := FilteredBook.stage M hb hbf hα
  have h1 := aleph1In_mem (M := M.carrier)
  have hPP : fsDomain M.carrier α ∈ M.carrier := P.P_mem
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  -- uncountably many of the given conditions belong to a generic filter
  have hR : Definable2 M.carrier (fun ξ p ↦ ∃ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ (ZFSet.pair p η) ∈ W) :=
    ((PureDelta0.bex 2 (htriple 4 1 2 0)).toDefinable2 (M := M.carrier) [aleph1In M.carrier, W]
      (by simp [h1, hW])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨K, hK, hKu⟩ := exists_generic_unbounded M P (fsIter_hasCCC M hb hbf _ _)
    (pairSep_mem hR h1 hPP) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, p, hp, η, hη, hγξ, h⟩ := hu γ hγ
      exact ⟨ξ, hξ, p, hp, hγξ, pair_mem_pairSep.mpr ⟨hξ, hp, η, hη, h⟩⟩
  let N := (M.extend P hK).carrier
  have hN : TransitiveModel N := (M.extend P hK).model
  have hs : M.carrier ⊆ N := subset_genericExtension P hK.one_mem
  have hKN : genericSet P K ∈ N := genericSet_mem_genericExtension P hK.toIsFilter
  have hR' : Definable2 N (fun ξ η ↦ ∃ p ∈ genericSet P K, ZFSet.pair ξ (ZFSet.pair p η) ∈ W) :=
    ((PureDelta0.bex 2 (htriple 4 1 0 2)).toDefinable2 (M := N) [genericSet P K, W]
      (by simp [hKN, hs hW])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hkn, ζ, hζ, hv⟩ := h K hK _ (pairSep_mem (M := N) hR' (hs h1) (hs h1))
    pairSep_subset (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, p, hp, hγξ, h⟩ := hKu γ hγ
      obtain ⟨-, -, η, hη, h⟩ := pair_mem_pairSep.mp h
      exact ⟨ξ, hξ, η, hη, hγξ, pair_mem_pairSep.mpr
        ⟨hξ, hη, p, (mem_genericSet hK.subset).mpr hp, h⟩⟩) k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hle := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book) α
    (ZFSet.mem_insert_of_mem _ hα)).2.1
  obtain ⟨r, hr, hrv⟩ := hK.toIsFilter.exists_forall_lt
    (φ := fun v q ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ p ∈ fsDomain M.carrier α,
      ∃ η ∈ aleph1In M.carrier, ZFSet.pair ξ (ZFSet.pair p η) ∈ W ∧ Val f ξ (zfNat m) v ∧
        ZFSet.pair q p ∈ fsIterLe M.carrier book α ∧
        FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) F q ζ η) m fun v hvm ↦ by
      obtain ⟨ξ, hξ, η, hη, hW', hval, hζη⟩ := hv v hvm
      obtain ⟨-, -, p, hp, hW'⟩ := pair_mem_pairSep.mp hW'
      obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp hζη
      have htK := (mem_genericSet hK.subset).mp htK
      have hp := (mem_genericSet hK.subset).mp hp
      obtain ⟨q, hq, hqp, hqt⟩ := hK.directed hp htK
      refine ⟨q, hq, ξ, hξ, p, hK.subset hp, η, hη, hW', hval, hqp, fun u hu huq ↦ ?_⟩
      exact ⟨u, hu, P.le_refl u hu, t, ht, hK.subset htK, hle _ _ _ huq hqt⟩
  refine ⟨_, hn, hkn, r, hK.subset hr, ζ, hζ, fun v hvm ↦ ?_⟩
  obtain ⟨q, -, ⟨ξ, hξ, p, hp, η, hη, hW', hval, hqp, hname⟩, hrq⟩ := hrv v hvm
  exact ⟨ξ, hξ, p, hp, η, hη, hW', hval, hle _ _ _ hrq hqp, fsNameMem_of_le hle hrq hname⟩

/-- The condition on iterands is definable. -/
theorem definable_stageFills {M : Set ZFSet.{u}} [TransitiveModel M] {f : ZFSet.{u}}
    (hf : f ∈ M) : Definable3 M fun α l F ↦
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ StageFills M f α l F := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hP := fsDomain_mem h2
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have hdom (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  -- parameters `ω₁`, conditions, `f`, `ω`; then the set, the stage, its order and the name
  have hbody := (PureDelta0.ball 0 (PureDelta0.bex 1 (PureDelta0.bex 3 ((hdom 0 8).and
    (PureDelta0.bex 3 ((PureDelta0.mem 3 2).and (htriple 8 2 1 0))))))).imp
    (PureDelta0.ball 3 (PureDelta0.bex 4 ((PureDelta0.mem 1 0).and (PureDelta0.bex 3
      ((hdom 0 8).and (PureDelta0.bex 3 (PureDelta0.ball 2 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((hdom 0 12).and (PureDelta0.bex 7 ((htriple 12 2 1 0).and ((pureDelta0_val 10 2 6 3).and
          ((PureDelta0.pair_mem 5 1 14).and (pureDelta0_fsNameMem.reindex
            (fun | 0 => 13 | 1 => 14 | 2 => 15 | 3 => 5 | 4 => 4 | 5 => 0 | _ => 9))))))))))))))))
  refine ((DefinablePred.mem_const h2 0).and ((DefinablePred.mem_const fsNicePreorders_mem 2).and
    (((((hbody.toDefinablePred (M := M)).spec h1).spec hP).spec hf).spec
      omega_mem).all)).of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun hα ↦ and_congr_right fun hF ↦ forall₂_congr fun W hW ↦ ?_
  have hd (x : ZFSet.{u}) : x ∈ fsDomain M (ρ 0) ↔ x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ ρ 0 :=
    mem_fsDomain_iff_dom_subset (hρ 0) h2 (isOrdinal_aleph2In.isTransitive _ hα)
  have hFf := ((mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem hP)).mp hF).2
  have hFi := isFunction_of_isFunc hFf
  have hmem (p ξ η : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) :
      FSNameMem (fsDomain M (ρ 0)) (ρ 1) (ρ 2) p ξ η ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 := by
    have ha := pair_apply_mem hFi
      ((dom_eq_of_isFunc hFf).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hd, and_imp]
    refine forall₄_congr fun q _ _ _ ↦ exists_congr fun r ↦ ?_
    constructor
    · rintro ⟨⟨h1, h2⟩, h3, t, h4, ⟨h5, h6⟩, h7⟩
      exact ⟨h1, h2, h3, _, mem_ran.mpr ⟨_, ha⟩, ha, t, h4, h5, h6, h7⟩
    · rintro ⟨h1, h2, h3, S, -, h8, t, h4, h5, h6, h7⟩
      exact ⟨⟨h1, h2⟩, h3, t, hFi.2 _ _ _ h8 ha ▸ h4, ⟨h5, h6⟩, h7⟩
  refine imp_congr ?_ ?_
  · refine forall₂_congr fun γ _ ↦ exists_congr fun ξ ↦ and_congr_right fun _ ↦ ?_
    refine exists_congr fun p ↦ ?_
    rw [hd, and_assoc]
    exact Iff.rfl
  · refine forall₂_congr fun k _ ↦ exists_congr fun n ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun r ↦ ?_
    rw [hd, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun ζ ↦
      and_congr_right fun hζ ↦ forall₂_congr fun v _ ↦ exists_congr fun ξ ↦
      and_congr_right fun _ ↦ exists_congr fun p ↦ ?_
    rw [hd, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
      and_congr_right fun hη ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_
    exact (hmem r ζ η hζ hη).symm

/-- A preorder on `ω₁` with greatest element `∅` which is filling, as a first-order property of
the relation. The parameters are `ω₁`, its square, `ω`, `∅` and the family of functions. -/
private def Good (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧ (∀ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 4) ∈ ρ 0) ∧
    ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
      ZFSet.pair ξ ζ ∈ ρ 0) ∧
  ∀ W ∈ T, W ⊆ ρ 2 → (∀ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, γ ∈ ξ ∧ ZFSet.pair ξ η ∈ W) →
    ∀ k ∈ ρ 3, ∃ n ∈ ρ 3, k ∈ n ∧ ∃ ζ ∈ ρ 1, ∀ v ∈ n, ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1,
      ZFSet.pair ξ η ∈ W ∧ Val (ρ 5) ξ n v ∧ ZFSet.pair ζ η ∈ ρ 0

private theorem pureFormula_good : PureFormula (Good.{u}) := by
  have h1 := (PureDelta0.ball 1 (PureDelta0.pair_mem 0 0 1)).and
    ((PureDelta0.ball 1 (PureDelta0.pair_mem 0 5 1)).and
      (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 2 1 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))))
  have h2 := (PureDelta0.subset 0 3).imp ((PureDelta0.ball 2 (PureDelta0.bex 3 (PureDelta0.bex 4
    ((PureDelta0.mem 2 1).and (PureDelta0.pair_mem 1 0 3))))).imp
    (PureDelta0.ball 4 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
      (PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 6).and
        ((pureDelta0_val 12 1 4 2).and (PureDelta0.pair_mem 3 0 7)))))))))))
  exact (h1.toPureFormula.and h2.toPureFormula.all).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Suppose that all stages of the iteration are filling, and that the book uses each name which
makes a filling two-step iteration at all late stages. Then in the final model a filling poset of
size at most `ℵ₁` has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter (hf : f ∈ M.carrier) (hff : IsFunction f)
    (hs : ∀ α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      FillsRel M.carrier (aleph1In M.carrier) f (fsDomain M.carrier α) (fsIterLe M.carrier book α))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        StageFills M.carrier f α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (FilteredBook.final M hb hbf) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In M.carrier))
    (hQf : FillsRel (M.extend _ hG).carrier (aleph1In M.carrier) f Q.P Q.le)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In M.carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  refine FilteredBook.exists_filter hb hbf hhit hG Q hQ (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_)
    h𝒟 h𝒟i h𝒟d
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  have h0 : (∅ : ZFSet.{u}) ∈ w := omega_subset_aleph1In ZFSet.omega_zero
  let σ := envOfList [w, ZFSet.prod w w, ZFSet.omega, ∅, f]
  have hσ : ∀ i, σ i ∈ M.carrier := envOfList_mem
    (by simp [hw, prod_mem hw hw, omega_mem (M := M.carrier), empty_mem M.carrier, hf])
  have hgood (T : Set ZFSet.{u}) (X : ZFSet.{u}) : Good T (envCons X σ) ↔
      ((∀ ξ ∈ w, ZFSet.pair ξ ξ ∈ X) ∧ (∀ ξ ∈ w, ZFSet.pair ξ ∅ ∈ X) ∧
        ∀ ξ ∈ w, ∀ η ∈ w, ∀ ζ ∈ w, ZFSet.pair ξ η ∈ X → ZFSet.pair η ζ ∈ X →
          ZFSet.pair ξ ζ ∈ X) ∧ FillsRel T w f w X := Iff.rfl
  have : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
  have hsG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ w) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name hb hbf pureFormula_good hσ
    (fun N N' hN X _ h ↦ (hgood _ _).mpr ⟨((hgood _ _).mp h).1, ((hgood _ _).mp h).2.anti hN⟩)
    (fun α hα K hK ↦ (hgood _ _).mpr ⟨⟨fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
      fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩,
      fun ξ hξ η _ ζ hζ _ _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩⟩, by
        have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
        have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
        exact fillsRel_full (hsK hw) (hsK hw) h0
          (fills_of_fillsRel M _ hw hf (hs α (ZFSet.mem_insert_of_mem _ hα)) hK)⟩)
    hG hl hls ((hgood _ _).mpr ⟨⟨fun ξ hξ ↦ (hlπ ξ hξ ξ hξ).mpr (Q.le_refl _ (hπP hξ)),
      fun ξ hξ ↦ (hlπ ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hπP hξ)),
      fun ξ hξ η hη ζ hζ h1 h2 ↦ (hlπ ξ hξ ζ hζ).mpr
        (Q.le_trans ((hlπ ξ hξ η hη).mp h1) ((hlπ η hη ζ hζ).mp h2))⟩,
      hQf.pullback (hsG hw) (hsG hw) hπ hπf hπs hlπ⟩)
  refine ⟨F, hF, α₀, hα₀, fun α hα h0α ↦ ?_⟩
  obtain ⟨hK, hv⟩ := hFα α hα h0α
  have hαi : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hccc := fsIter_hasCCC M hb hbf α hαi
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    (fsIter_isPreorder_iff M hb hbf hαi hF).mpr fun K hKg ↦ by
      obtain ⟨⟨h1, h2, h3⟩, -⟩ := (hgood _ _).mp (hK K hKg)
      refine ⟨h1, h2, fun ξ η ζ hξη hηζ ↦ ?_⟩
      obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp hξη
      obtain ⟨-, hζ, -⟩ := mem_fsEvalRel.mp hηζ
      exact h3 ξ hξ η hη ζ hζ hξη hηζ
  refine ⟨stageFills_of_fillsRel hb hbf hα fun K hKg ↦ ((hgood _ _).mp (hK K hKg)).2,
    ⟨hpre, (fsIter_isCCC_iff M hb hbf hαi hF hpre hccc).mpr fun K hKg ↦ ?_⟩, hv⟩
  have : TransitiveModel (M.extend _ hKg).carrier := (M.extend _ hKg).model
  have h1 : aleph1In (M.extend _ hKg).carrier = w := ccc_aleph1In_eq M _ hccc hKg
  exact hasCCC_of_fillsRel hff (h1.symm ▸ ((hgood _ _).mp (hK K hKg)).2)

end Filling

end TopologyByExample.Forcing
