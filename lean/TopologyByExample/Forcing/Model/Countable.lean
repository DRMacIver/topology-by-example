/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Model.Mostowski
public import TopologyByExample.Forcing.Model.Naturals
import Mathlib.ModelTheory.Skolem

/-!
# Countable transitive models of ZFC

Let `S` be a nonempty subset of a transitive model `N` of ZFC such that every formula has the same
meaning in `S` and in `N` for assignments with values in `S`. Then the Mostowski collapse of `S` is
a transitive model of ZFC. With the downward Löwenheim–Skolem theorem it follows that for every
transitive model `N`, in particular for the class of all sets, there is a countable transitive model
which satisfies the same sentences as `N`. Hence a sentence which holds in all countable transitive
models of ZFC holds in the universe.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Collapse

variable {S N : Set ZFSet.{u}} [TransitiveModel N]

/-- If all formulas have the same meaning in `S` as in the transitive model `N ⊇ S`, then `S` is
extensional. -/
theorem isExtensionalIn_of_realize_iff (hSN : S ⊆ N)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ)) : IsExtensionalIn S := by
  intro x hx y hy hxy
  let ρ : ℕ → ZFSet.{u} := envCons x fun _ => y
  have h := (hS ((ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)) ρ
    (by rintro (_ | i) <;> assumption)).mpr
  simp only [realize_imp, realize_all, realize_iff, realize_mem, realize_eq, envCons_zero,
    envCons_succ, ρ] at h
  have hN : IsTransitiveClass N := TransitiveModel.trans
  exact h (fun h => ZFSet.ext fun z => ⟨fun hz => (h z (hN (hSN hx) hz)).mp hz,
    fun hz => (h z (hN (hSN hy) hz)).mpr hz⟩) hxy

private theorem mostowski_transfer (hSN : S ⊆ N)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ))
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ mostowskiCollapse S '' S) :
    ∃ ρ' : ℕ → ZFSet.{u}, (∀ i, ρ' i ∈ N) ∧
      (Realize (mostowskiCollapse S '' S) φ ρ ↔ Realize N φ ρ') := by
  choose ρ' hρ' hρ using hρ
  obtain rfl : mostowskiCollapse S ∘ ρ' = ρ := funext hρ
  exact ⟨ρ', fun i => hSN (hρ' i), (realize_mostowskiCollapse_image
    (isExtensionalIn_of_realize_iff hSN hS) φ ρ' hρ').trans (hS φ ρ' hρ')⟩

/-- If all formulas have the same meaning in `S` as in the transitive model `N ⊇ S`, then the
Mostowski collapse of `S` is a transitive model of ZFC. -/
theorem transitiveModel_mostowskiCollapse (hSN : S ⊆ N) (hne : S.Nonempty)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ)) :
    TransitiveModel (mostowskiCollapse S '' S) := by
  let M := mostowskiCollapse S '' S
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image S
  have hN : IsTransitiveClass N := TransitiveModel.trans
  have hMNe : M.Nonempty := hne.image _
  have h0M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨m₀, hm₀⟩ := hMNe
    obtain ⟨φ, hφ⟩ := (PureFormula.ex (PureDelta0.isEmpty.{u} 0).toPureFormula)
    obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS φ (fun _ => m₀) (fun _ => hm₀)
    have hL : Realize N φ ρ' :=
      (hφ N hN ρ' hρ'L).mpr
        ⟨∅, TransitiveModel.empty_mem N, rfl⟩
    obtain ⟨e, heM, rfl⟩ := (hφ M hTrans (fun _ => m₀) (fun _ => hm₀)).mp (hiff.mpr hL)
    exact heM
  refine {
    trans := hTrans
    nonempty := ⟨∅, h0M⟩
    upair_mem := fun x y hx hy => by
      have hIsUp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ({ρ 1, ρ 2} : ZFSet.{u})) :=
        ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.eq 0 3))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.mem 2 0))).of_iff fun ρ => by
          constructor
          · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_pair]
            exact ⟨fun hz => h1 z hz, fun h => h.elim (fun h => h ▸ h2) (fun h => h ▸ h3)⟩
          · intro heq; rw [heq]
            exact ⟨fun z hz => ZFSet.mem_pair.mp hz, ZFSet.mem_pair.mpr (Or.inl rfl),
              ZFSet.mem_pair.mpr (Or.inr rfl)⟩
      obtain ⟨φ, hφ⟩ := PureFormula.ex hIsUp.toPureFormula
      let ρ := envCons x (envCons y (fun _ => ∅))
      have hρ : ∀ i, ρ i ∈ M := fun i => by
        rcases i with _ | _ | i <;> [exact hx; exact hy; exact h0M]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS φ ρ hρ
      have hL : Realize N φ ρ' :=
        (hφ N hN ρ' hρ'L).mpr
          ⟨{ρ' 0, ρ' 1}, TransitiveModel.upair_mem (hρ'L 0) (hρ'L 1), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    sUnion_mem := fun x hx => by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isSUnion.{u} 1 0).toPureFormula
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS φ ρ hρ
      have hL : Realize N φ ρ' :=
        (hφ N hN ρ' hρ'L).mpr
          ⟨ZFSet.sUnion (ρ' 0), TransitiveModel.sUnion_mem (hρ'L 0), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    omega_mem := by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isOmega.{u} 0).toPureFormula
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS φ (fun _ => ∅) (fun _ => h0M)
      have hL : Realize N φ ρ' :=
        (hφ N hN ρ' hρ'L).mpr
          ⟨ZFSet.omega, TransitiveModel.omega_mem, rfl⟩
      obtain ⟨w, hwM, hwEq⟩ := (hφ M hTrans (fun _ => ∅) (fun _ => h0M)).mp (hiff.mpr hL)
      exact hwEq ▸ hwM
    powerset := fun x hx => by
      let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (ZFFormula.subset 0 2)))
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS powF ρ hρ
      have hL : Realize N powF ρ' := by
        obtain ⟨p, hpL, hp⟩ := TransitiveModel.powerset (hρ'L 0)
        refine ⟨p, hpL, ?_⟩
        rw [realize_all]; intro y hyL
        rw [realize_iff, realize_mem, realize_subset hN hyL]
        simpa only [envCons_succ, envCons_zero, hyL, true_and] using hp y
      obtain ⟨p, hpM, hp⟩ := hiff.mpr hL
      rw [realize_all] at hp
      refine ⟨p, hpM, fun y => ⟨fun hyp => ?_, fun ⟨hyM, hsub⟩ => ?_⟩⟩
      · have hyM := hTrans hpM hyp
        have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact ⟨hyM, hy.mp hyp⟩
      · have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact hy.mpr hsub
    separation := fun φ ρ hρ a ha => by
      let sepF : ZFFormula :=
        .ex (.all ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS sepF (envCons a ρ) hρa
      have hL : Realize N sepF ρ' := by
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.separation φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0)
        refine ⟨b, hbL, ?_⟩
        rw [realize_all]; intro x hxL
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
        have hcongr : Realize N φ
              (envCons x (envCons b ρ') ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize N φ (envCons x (fun i => ρ' (i + 1))) :=
          realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr]
        exact hb x
      obtain ⟨b, hbM, hb⟩ := hiff.mpr hL
      rw [realize_all] at hb
      refine ⟨b, hbM, fun x => ⟨fun hxb => ?_, fun ⟨hxa, hφx⟩ => ?_⟩⟩
      · have hxM := hTrans hbM hxb
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mp hxb
      · have hxM := hTrans ha hxa
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mpr ⟨hxa, hφx⟩
    collection := fun φ ρ hρ a ha hEx => by
      let collF : ZFFormula :=
        (ZFFormula.ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))).imp
          (.ex (ZFFormula.ball 1 (ZFFormula.bex 1
            (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS collF (envCons a ρ) hρa
      have hL : Realize N collF ρ' := by
        rw [realize_imp, realize_ball_of_transitive hN (hρ'L 0)]
        intro hPrem
        have hPrem' : ∀ x ∈ ρ' 0, ∃ y ∈ N,
            Realize N φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
          intro x hx
          obtain ⟨y, hyL, hR⟩ := hPrem x hx
          rw [realize_reindex] at hR
          exact ⟨y, hyL, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.collection φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0) hPrem'
        refine ⟨b, hbL, ?_⟩
        rw [realize_ball_of_transitive hN (by simpa using hρ'L 0)]
        intro x hx
        rw [realize_bex_of_transitive hN (by simpa using hbL)]
        obtain ⟨y, hyb, hR⟩ := hb x hx
        refine ⟨y, hyb, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      have hM := hiff.mpr hL
      rw [realize_imp, realize_ball_of_transitive hTrans ha] at hM
      obtain ⟨b, hbM, hb⟩ := hM fun x hx => by
        obtain ⟨y, hyM, hR⟩ := hEx x hx
        refine ⟨y, hyM, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      rw [realize_ball_of_transitive hTrans (by exact ha)] at hb
      refine ⟨b, hbM, fun x hx => ?_⟩
      have hbx := hb x hx
      rw [realize_bex_of_transitive hTrans (by exact hbM)] at hbx
      obtain ⟨y, hyb, hR⟩ := hbx
      rw [realize_reindex] at hR
      exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
    choice := fun a ha => by
      have hChF : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
          ∃ α ∈ T, ZFSet.IsOrdinal α ∧ ∃ f ∈ T, ZFSet.IsFunc α (ρ 0) f ∧
            ∀ y ∈ ρ 0, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f) :=
        PureFormula.ex ((PureDelta0.isOrdinal 0).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isFunc 1 2 0).and
            (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).toPureFormula))
      obtain ⟨φ, hφ⟩ := hChF
      let ρ := envCons a (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact ha; exact h0M]
      obtain ⟨ρ', hρ'L, hiff⟩ := mostowski_transfer hSN hS φ ρ hρ
      have hL : Realize N φ ρ' :=
        (hφ N hN ρ' hρ'L).mpr
          (TransitiveModel.choice (hρ'L 0))
      exact (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
  }

end Collapse

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) :=
  isExtensionalIn_of_realize_iff (Set.subset_univ _) (realize_elementarySubstructure_iff S)

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive model of
ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
  transitiveModel_mostowskiCollapse (Set.subset_univ _)
    ⟨_, (Classical.arbitrary S).property⟩ (realize_elementarySubstructure_iff S)

/-- Every transitive model of ZFC, in particular the class of all sets, satisfies the same sentences
as some countable transitive model. -/
theorem exists_ctm_equiv (N : Set ZFSet.{u}) [TransitiveModel N] :
    ∃ M : CTM.{u}, ∀ φ : ZFFormula, φ.IsSentence → (Satisfies M.carrier φ ↔ Satisfies N φ) := by
  let : setLang.Structure N :=
    ⟨fun f => Empty.elim f, fun {n} r xs => match n, r with | 2, () => (xs 0).val ∈ (xs 1).val⟩
  have : Infinite N := Infinite.of_injective
    (fun n : ℕ => (⟨zfNat n, TransitiveModel.trans TransitiveModel.omega_mem
      (zfNat_mem_omega n)⟩ : N)) fun _ _ h => zfNat_injective (congrArg Subtype.val h)
  obtain ⟨S, -, hcard⟩ := FirstOrder.Language.exists_elementarySubstructure_card_eq
    (L := setLang) (M := N) ∅ Cardinal.aleph0.{0} le_rfl (by simp)
    (by simpa using setLang_card_le_aleph0) (by simp)
  let e : S → ZFSet.{u} := fun x => x.val.val
  have hSN : Set.range e ⊆ N := by rintro _ ⟨x, rfl⟩; exact x.val.property
  have hS (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ Set.range e) :
      Realize (Set.range e) φ ρ ↔ Realize N φ ρ := by
    have h := realize_range_iff_of_elementaryEmbedding S.subtype (e' := Subtype.val)
      Subtype.val_injective (fun _ => Iff.rfl) φ ρ hρ
    rwa [Subtype.range_coe] at h
  have hc : (Set.range e).Countable := by
    have : Countable S := Cardinal.mk_le_aleph0_iff.mp (by simpa using hcard.le)
    exact Set.countable_range e
  obtain ⟨x⟩ : Nonempty S := inferInstance
  have hx : ∀ _ : ℕ, e x ∈ Set.range e := fun _ => ⟨x, rfl⟩
  have := transitiveModel_mostowskiCollapse hSN ⟨_, hx 0⟩ hS
  refine ⟨⟨mostowskiCollapse (Set.range e) '' Set.range e, hc.image _⟩, fun φ hφ => ?_⟩
  rw [← realize_of_isSentence hφ (mostowskiCollapse (Set.range e) ∘ fun _ => e x),
    ← realize_of_isSentence hφ fun _ => e x]
  exact (realize_mostowskiCollapse_image (isExtensionalIn_of_realize_iff hSN hS) φ _ hx).trans
    (hS φ _ hx)

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := (exists_ctm_equiv Set.univ).nonempty

/-- A sentence satisfied by every countable transitive model of ZFC in `ZFSet.{u}` is satisfied by
the universe `Set.univ : Set ZFSet.{u}`. -/
theorem satisfies_univ_of_forall_ctm {φ : ZFFormula} (hφ : φ.IsSentence)
    (h : ∀ M : CTM.{u}, Satisfies M.carrier φ) : Satisfies (Set.univ : Set ZFSet.{u}) φ :=
  let ⟨M, hM⟩ := exists_ctm_equiv (Set.univ : Set ZFSet.{u})
  (hM φ hφ).mp (h M)

/-- If every countable transitive model satisfies `φ → ψ`, then `ψ` holds in the universe whenever
`φ` does. -/
theorem satisfies_univ_imp_of_forall_ctm {φ ψ : ZFFormula} (hφ : φ.IsSentence)
    (hψ : ψ.IsSentence) (h : ∀ M : CTM.{u}, Satisfies M.carrier φ → Satisfies M.carrier ψ)
    (hu : Satisfies (Set.univ : Set ZFSet.{u}) φ) : Satisfies (Set.univ : Set ZFSet.{u}) ψ :=
  let ⟨M, hM⟩ := exists_ctm_equiv (Set.univ : Set ZFSet.{u})
  (hM ψ hψ).mp (h M ((hM φ hφ).mpr hu))

end TopologyByExample.Forcing
