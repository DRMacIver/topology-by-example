/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Theorems.UniverseProperties.MartinTower
import all TopologyByExample.Axioms.Independence.SigmaCentred
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Martin's axiom for restricted posets of a tower in a transitive model

We state the existence of a tower whose `σ`-centred posets satisfy Martin's axiom for `ℵ₁` dense
sets, for all restrictions, in a transitive model of ZFC. We express it by a closed sentence of set
theory, and we show that in the universe of all sets it has its usual meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The pair `(F₀, F₁)` is a condition of the poset of `A` and `C` in the model `M`, with `F₀`
contained in `S₀` and `F₁` contained in `S₁`. -/
@[expose] def IsRestrictedNSVIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C S₀ S₁ F₀ F₁ : ZFSet.{u}) : Prop :=
  ZFSet.pair F₀ F₁ ∈ nsvPosetP M A C ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁

/-- Martin's axiom for `ℵ₁` dense sets in the model `M`, for all restrictions of the poset of `A`
and `C`. A set `D` of triples `((ξ, F₀), F₁)` gives a family of sets of conditions with indices `ξ`
below `ω₁`. If all of them are dense, then the conditions in a set `G` form a filter which meets
each of them. Stronger conditions are those with larger coordinates. -/
@[expose] def MartinForRestrictedNSVIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C : ZFSet.{u}) : Prop :=
  ∀ S₀ ∈ M, ∀ S₁ ∈ M, ∀ D ∈ M,
    (∀ ξ ∈ aleph1In M, ∀ F₀ ∈ M, ∀ F₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ F₀ F₁ →
      ∃ H₀ ∈ M, ∃ H₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ H₀ H₁ ∧
        ZFSet.pair (ZFSet.pair ξ H₀) H₁ ∈ D ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) →
    ∃ G ∈ M,
      (∃ F₀ ∈ M, ∃ F₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G) ∧
      (∀ F₀ ∈ M, ∀ F₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ F₀ F₁ → ZFSet.pair F₀ F₁ ∈ G →
        ∀ H₀ ∈ M, ∀ H₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ H₀ H₁ → ZFSet.pair H₀ H₁ ∈ G →
          ∃ K₀ ∈ M, ∃ K₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ K₀ K₁ ∧ ZFSet.pair K₀ K₁ ∈ G ∧
            (F₀ ⊆ K₀ ∧ F₁ ⊆ K₁) ∧ H₀ ⊆ K₀ ∧ H₁ ⊆ K₁) ∧
      (∀ F₀ ∈ M, ∀ F₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ F₀ F₁ →
        ∀ H₀ ∈ M, ∀ H₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ H₀ H₁ → H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ →
          ZFSet.pair F₀ F₁ ∈ G → ZFSet.pair H₀ H₁ ∈ G) ∧
      ∀ ξ ∈ aleph1In M, ∃ F₀ ∈ M, ∃ F₁ ∈ M, IsRestrictedNSVIn M A C S₀ S₁ F₀ F₁ ∧
        ZFSet.pair F₀ F₁ ∈ G ∧ ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D

/-- In the model `M` there is an increasing tower of length `ω₁` such that, for each club `C`, the
poset of the tower and `C` is `σ`-centred and all its restrictions satisfy Martin's axiom for `ℵ₁`
dense sets. -/
@[expose] def ExistsMartinNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A, ∃ hA : A ∈ M, IsIncOmega1TowerIn M A ∧ ∀ C, ∀ hC : C ∈ M, IsClubIn M C →
    nsvIsSigmaCentredIn M (nsvPoset M A C hA hC) ∧ MartinForRestrictedNSVIn M A C

section Syntax

open PureDelta0

private def R (P S₀ S₁ F₀ F₁ : ZFSet.{u}) : Prop := ZFSet.pair F₀ F₁ ∈ P ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁

private theorem r_def (P S₀ S₁ F₀ F₁ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ R (ρ P) (ρ S₀) (ρ S₁) (ρ F₀) (ρ F₁)) :=
  (pair_mem F₀ F₁ P).and ((subset F₀ S₀).and (subset F₁ S₁))

private def FilterAt (T : Set ZFSet.{u}) (a P S₀ S₁ D : ZFSet.{u}) : Prop :=
  ∃ G ∈ T, (∃ F₀ ∈ T, ∃ F₁ ∈ T, R P S₀ S₁ F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G) ∧
    (∀ F₀ ∈ T, ∀ F₁ ∈ T, R P S₀ S₁ F₀ F₁ → ZFSet.pair F₀ F₁ ∈ G →
      ∀ H₀ ∈ T, ∀ H₁ ∈ T, R P S₀ S₁ H₀ H₁ → ZFSet.pair H₀ H₁ ∈ G →
        ∃ K₀ ∈ T, ∃ K₁ ∈ T, R P S₀ S₁ K₀ K₁ ∧ ZFSet.pair K₀ K₁ ∈ G ∧
          (F₀ ⊆ K₀ ∧ F₁ ⊆ K₁) ∧ H₀ ⊆ K₀ ∧ H₁ ⊆ K₁) ∧
    (∀ F₀ ∈ T, ∀ F₁ ∈ T, R P S₀ S₁ F₀ F₁ → ∀ H₀ ∈ T, ∀ H₁ ∈ T, R P S₀ S₁ H₀ H₁ →
      H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ → ZFSet.pair F₀ F₁ ∈ G → ZFSet.pair H₀ H₁ ∈ G) ∧
    ∀ ξ ∈ a, ∃ F₀ ∈ T, ∃ F₁ ∈ T, R P S₀ S₁ F₀ F₁ ∧
      ZFSet.pair F₀ F₁ ∈ G ∧ ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D

private theorem filterAt_def (a P S₀ S₁ D : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    FilterAt T (ρ a) (ρ P) (ρ S₀) (ρ S₁) (ρ D)) :=
  .ex ((PureFormula.ex (.ex ((r_def (P + 3) (S₀ + 3) (S₁ + 3) 1 0).and
      (pair_mem 1 0 2)).toPureFormula)).and
    ((PureFormula.all (.all ((r_def (P + 3) (S₀ + 3) (S₁ + 3) 1 0).toPureFormula.imp
      ((pair_mem 1 0 2).toPureFormula.imp (.all (.all
        ((r_def (P + 5) (S₀ + 5) (S₁ + 5) 1 0).toPureFormula.imp
          ((pair_mem 1 0 4).toPureFormula.imp (.ex (.ex
            ((r_def (P + 7) (S₀ + 7) (S₁ + 7) 1 0).and ((pair_mem 1 0 6).and
              (((subset 5 1).and (subset 4 0)).and
                ((subset 3 1).and (subset 2 0))))).toPureFormula)))))))))).and
    ((PureFormula.all (.all ((r_def (P + 3) (S₀ + 3) (S₁ + 3) 1 0).toPureFormula.imp
      (.all (.all ((r_def (P + 5) (S₀ + 5) (S₁ + 5) 1 0).imp
        (((subset 1 3).and (subset 0 2)).imp
          ((pair_mem 3 2 4).imp (pair_mem 1 0 4)))).toPureFormula))))).and
    (PureFormula.ball (a + 1) (.ex (.ex ((r_def (P + 4) (S₀ + 4) (S₁ + 4) 1 0).and
      ((pair_mem 1 0 3).and (tripleMem 2 1 0 (D + 4)))).toPureFormula))))))

private def MartinAt (T : Set ZFSet.{u}) (a P : ZFSet.{u}) : Prop :=
  ∀ S₀ ∈ T, ∀ S₁ ∈ T, ∀ D ∈ T,
    (∀ ξ ∈ a, ∀ F₀ ∈ T, ∀ F₁ ∈ T, R P S₀ S₁ F₀ F₁ →
      ∃ H₀ ∈ T, ∃ H₁ ∈ T, R P S₀ S₁ H₀ H₁ ∧
        ZFSet.pair (ZFSet.pair ξ H₀) H₁ ∈ D ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) → FilterAt T a P S₀ S₁ D

private theorem martinAt_def (a P : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ MartinAt T (ρ a) (ρ P)) :=
  .all (.all (.all (.imp (.ball (a + 3) (.all (.all
    ((r_def (P + 6) 5 4 1 0).toPureFormula.imp (.ex (.ex ((r_def (P + 8) 7 6 1 0).and
      ((tripleMem 4 1 0 5).and ((subset 3 1).and (subset 2 0)))).toPureFormula))))))
    (filterAt_def (a + 3) (P + 3) 2 1 0))))

private def CentredAt (T : Set ZFSet.{u}) (P w : ZFSet.{u}) : Prop :=
  ∃ f ∈ T, ZFSet.IsFunc P w f ∧ ∀ n ∈ w, ∀ F ∈ T, (F ⊆ P ∧ ∃ k ∈ w, HasInjectionIn T F k) →
    (∀ p ∈ F, ZFSet.pair p n ∈ f) → ∃ K₀ ∈ T, ∃ K₁ ∈ T, ZFSet.pair K₀ K₁ ∈ P ∧
      ∀ F₀ ∈ T, ∀ F₁ ∈ T, ZFSet.pair F₀ F₁ ∈ F → F₀ ⊆ K₀ ∧ F₁ ⊆ K₁

private theorem centredAt_def (P w : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CentredAt T (ρ P) (ρ w)) :=
  .ex ((isFunc (P + 1) (w + 1) 0).toPureFormula.and (.ball (w + 1) (.all
    ((PureFormula.finitePart 0 (P + 3) (w + 3)).imp
      ((ball 0 (pair_mem 0 2 3)).toPureFormula.imp (.ex (.ex
        ((pair_mem 1 0 (P + 5)).toPureFormula.and (.all (.all ((pair_mem 1 0 4).imp
          ((subset 1 3).and (subset 0 2))).toPureFormula))))))))))

/-- The sequence which begins with the given sets. -/
private def vec (q C A a p w : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => q
  | 1 => C
  | 2 => A
  | 3 => a
  | 4 => p
  | _ => w

private theorem realize_def (φ : ZFFormula) (q C A a p w : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      Realize T φ (vec (ρ q) (ρ C) (ρ A) (ρ a) (ρ p) (ρ w))) := by
  let f : ℕ → ℕ
    | 0 => q
    | 1 => C
    | 2 => A
    | 3 => a
    | 4 => p
    | _ => w
  have h : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Realize T φ ρ) :=
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine (h.reindex f).of_iff fun T _ ρ _ ↦ ?_
  have he : ρ ∘ f = vec (ρ q) (ρ C) (ρ A) (ρ a) (ρ p) (ρ w) := by
    funext i
    rcases i with _ | _ | _ | _ | _ | _ <;> rfl
  rw [he]

private def Statement (T : Set ZFSet.{u}) (_ a p w : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, Realize T (ZFFormula.isIncOmega1TowerF 5 4 3 2) (vec A A A a p w) ∧
    ∀ C ∈ T, Realize T (ZFFormula.isClubF 3 1) (vec A C A a p w) →
      ∃ P ∈ T, (∀ q ∈ T, q ∈ P ↔
        Realize T (ZFFormula.memNSVPosetPF 5 4 3 2 1 0) (vec q C A a p w)) ∧
        CentredAt T P w ∧ MartinAt T a P

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex ((realize_def _ 0 0 0 2 3 4).and (.all ((realize_def _ 1 0 1 3 4 5).imp
    (.ex ((PureFormula.all ((mem 0 1).toPureFormula.iff (realize_def _ 0 2 3 5 6 7))).and
      ((centredAt_def 0 6).and (martinAt_def 4 0)))))))

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem mem_of_pair_mem {A C F₀ F₁ : ZFSet.{u}} (hA : A ∈ M) (hC : C ∈ M)
    (h : ZFSet.pair F₀ F₁ ∈ nsvPosetP M A C) : F₀ ∈ M ∧ F₁ ∈ M := by
  obtain ⟨F₀', h₀, F₁', h₁, he, -⟩ := (mem_nsvPoset_P hA hC).mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC)).mp h₀).1,
    ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC)).mp h₁).1⟩

private theorem centredAt_iff {A C : ZFSet.{u}} (hA : A ∈ M) (hC : C ∈ M) :
    CentredAt M (nsvPosetP M A C) ZFSet.omega ↔ nsvIsSigmaCentredIn M (nsvPoset M A C hA hC) := by
  have hP : nsvPosetP M A C ∈ M := nsvPosetP_mem hA hC
  refine exists_congr fun f ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun n _ ↦ ?_
  constructor
  · intro h F hF hn
    obtain ⟨hFM, hs, hf⟩ := (mem_nsvFinSubsetsIn hP).mp hF
    obtain ⟨K₀, -, K₁, -, hK, h⟩ := h F hFM
      ⟨hs, (isFiniteIn_iff_exists_hasInjectionIn_omega hFM).mp hf⟩ hn
    refine ⟨_, hK, fun p hp ↦ ?_⟩
    obtain ⟨F₀, -, F₁, -, rfl, -⟩ := (mem_nsvPoset_P hA hC).mp (hs hp)
    obtain ⟨h₀, h₁⟩ := mem_of_pair_mem hA hC (hs hp)
    exact (nsvPoset_le_iff hA hC hK (hs hp)).mpr (h F₀ h₀ F₁ h₁ hp)
  · intro h F hFM ⟨hs, hf⟩ hn
    obtain ⟨r, hr, h⟩ := h F ((mem_nsvFinSubsetsIn hP).mpr
      ⟨hFM, hs, (isFiniteIn_iff_exists_hasInjectionIn_omega hFM).mpr hf⟩) hn
    obtain ⟨K₀, -, K₁, -, rfl, -⟩ := (mem_nsvPoset_P hA hC).mp hr
    obtain ⟨h₀, h₁⟩ := mem_of_pair_mem hA hC hr
    exact ⟨K₀, h₀, K₁, h₁, hr, fun F₀ _ F₁ _ hF ↦
      (nsvPoset_le_iff hA hC hr (hs hF)).mp (h _ hF)⟩

private theorem statement_iff : Statement M (aleph2In M) (aleph1In M) (powersetIn M ZFSet.omega)
    ZFSet.omega ↔ ExistsMartinNSVTowerIn M := by
  have key {A : ZFSet.{u}} (hA : A ∈ M) (ht : IsIncOmega1TowerIn M A) {C : ZFSet.{u}}
      (hC : C ∈ M) : (∃ P ∈ M, (∀ q ∈ M, q ∈ P ↔ Realize M (ZFFormula.memNSVPosetPF 5 4 3 2 1 0)
        (vec q C A (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega)) ∧
        CentredAt M P ZFSet.omega ∧ MartinAt M (aleph1In M) P) ↔
      nsvIsSigmaCentredIn M (nsvPoset M A C hA hC) ∧ MartinForRestrictedNSVIn M A C := by
    have hr {q : ZFSet.{u}} (hq : q ∈ M) : Realize M (ZFFormula.memNSVPosetPF 5 4 3 2 1 0)
        (vec q C A (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega) ↔ q ∈ nsvPosetP M A C :=
      realize_memNSVPosetPF (w := 5) (pw := 4) (w1 := 3) (A := 2) (C := 1) (p := 0)
        rfl rfl rfl hA hC hq ht.1
    have hP : nsvPosetP M A C ∈ M := nsvPosetP_mem hA hC
    constructor
    · rintro ⟨P, hPM, h, h₁, h₂⟩
      obtain rfl : P = nsvPosetP M A C := by
        ext q
        exact ⟨fun hq ↦ (hr (trans hPM hq)).mp ((h q (trans hPM hq)).mp hq),
          fun hq ↦ (h q (trans hP hq)).mpr ((hr (trans hP hq)).mpr hq)⟩
      exact ⟨(centredAt_iff hA hC).mp h₁, h₂⟩
    · exact fun ⟨h₁, h₂⟩ ↦ ⟨_, hP, fun q hq ↦ (hr hq).symm, (centredAt_iff hA hC).mpr h₁, h₂⟩
  have hT {A : ZFSet.{u}} (hA : A ∈ M) : Realize M (ZFFormula.isIncOmega1TowerF 5 4 3 2)
      (vec A A A (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega) ↔ IsIncOmega1TowerIn M A :=
    realize_isIncOmega1TowerF (w := 5) (pw := 4) (w1 := 3) (A := 2) rfl rfl rfl hA
  have hc {A C : ZFSet.{u}} (hC : C ∈ M) : Realize M (ZFFormula.isClubF 3 1)
      (vec A C A (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega) ↔ IsClubIn M C :=
    realize_isClubF (w1 := 3) (C := 1) rfl hC
  constructor
  · rintro ⟨A, hA, ht, h⟩
    exact ⟨A, hA, (hT hA).mp ht, fun C hC hCc ↦
      (key hA ((hT hA).mp ht) hC).mp (h C hC ((hc hC).mpr hCc))⟩
  · rintro ⟨A, hA, ht, h⟩
    exact ⟨A, hA, (hT hA).mpr ht, fun C hC hCc ↦
      (key hA ht hC).mpr (h C hC ((hc hC).mp hCc))⟩

/-- A closed sentence expressing in every transitive model that some tower has `σ`-centred posets
which satisfy Martin's axiom for `ℵ₁` dense sets for all restrictions. -/
theorem ExistsMartinNSVTowerIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ ExistsMartinNSVTowerIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans statement_iff⟩

end Syntax

section Universe

open Set OrdinalCombinatorics

private abbrev V := (Set.univ : Set ZFSet.{0})

private abbrev W := TopologyByExample.OmegaOne

private theorem all_index_iff {P : ZFSet.{0} → Prop} :
    (∀ ξ ∈ aleph1In V, P ξ) ↔ ∀ ξ : W, P (spaceOmegaOneIso ξ : ZFSet.{0}) := by
  refine ⟨fun h ξ ↦ h _ (spaceOmegaOneIso ξ).property, fun h ξ hξ ↦ ?_⟩
  obtain ⟨ξ, rfl⟩ := exists_spaceOmegaOneIso_eq hξ
  exact h ξ

section Martin

variable {Q : Type} {i j : Q → ZFSet.{0}} {R : ZFSet.{0} → ZFSet.{0} → Prop}
  (hR : ∀ F₀ F₁, R F₀ F₁ ↔ ∃ q, i q = F₀ ∧ j q = F₁)

include hR

private theorem all_iff {P : ZFSet.{0} → ZFSet.{0} → Prop} :
    (∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → P F₀ F₁) ↔ ∀ q, P (i q) (j q) := by
  refine ⟨fun h q ↦ h _ (mem_univ _) _ (mem_univ _) ((hR _ _).mpr ⟨q, rfl, rfl⟩),
    fun h F₀ _ F₁ _ hF ↦ ?_⟩
  obtain ⟨q, rfl, rfl⟩ := (hR _ _).mp hF
  exact h q

private theorem ex_iff {P : ZFSet.{0} → ZFSet.{0} → Prop} :
    (∃ F₀ ∈ V, ∃ F₁ ∈ V, R F₀ F₁ ∧ P F₀ F₁) ↔ ∃ q, P (i q) (j q) := by
  constructor
  · rintro ⟨F₀, -, F₁, -, hF, h⟩
    obtain ⟨q, rfl, rfl⟩ := (hR _ _).mp hF
    exact ⟨q, h⟩
  · exact fun ⟨q, h⟩ ↦ ⟨_, mem_univ _, _, mem_univ _, (hR _ _).mpr ⟨q, rfl, rfl⟩, h⟩

private theorem martin_iff [Preorder Q] (hinj : ∀ p q, i p = i q → j p = j q → p = q)
    (hle : ∀ p q, p ≤ q ↔ i p ⊆ i q ∧ j p ⊆ j q) :
    (∀ D ∈ V, (∀ ξ ∈ aleph1In V, ∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ∃ H₀ ∈ V, ∃ H₁ ∈ V,
        R H₀ H₁ ∧ ZFSet.pair (ZFSet.pair ξ H₀) H₁ ∈ D ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) →
      ∃ G ∈ V, (∃ F₀ ∈ V, ∃ F₁ ∈ V, R F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G) ∧
        (∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ZFSet.pair F₀ F₁ ∈ G →
          ∀ H₀ ∈ V, ∀ H₁ ∈ V, R H₀ H₁ → ZFSet.pair H₀ H₁ ∈ G →
            ∃ K₀ ∈ V, ∃ K₁ ∈ V, R K₀ K₁ ∧ ZFSet.pair K₀ K₁ ∈ G ∧
              (F₀ ⊆ K₀ ∧ F₁ ⊆ K₁) ∧ H₀ ⊆ K₀ ∧ H₁ ⊆ K₁) ∧
        (∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ∀ H₀ ∈ V, ∀ H₁ ∈ V, R H₀ H₁ →
          H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ → ZFSet.pair F₀ F₁ ∈ G → ZFSet.pair H₀ H₁ ∈ G) ∧
        ∀ ξ ∈ aleph1In V, ∃ F₀ ∈ V, ∃ F₁ ∈ V, R F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G ∧
          ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D) ↔
    ∀ D : W → Set Q, (∀ ξ, IsCofinal (D ξ)) →
      ∃ G, SetTheory.IsPosetFilter G ∧ ∀ ξ, (G ∩ D ξ).Nonempty := by
  let d (D : ZFSet.{0}) (ξ : W) : Set Q :=
    {q | ZFSet.pair (ZFSet.pair (spaceOmegaOneIso ξ : ZFSet.{0}) (i q)) (j q) ∈ D}
  let g (G : ZFSet.{0}) : Set Q := {q | ZFSet.pair (i q) (j q) ∈ G}
  have hd (D : W → Set Q) : ∃ z, d z = D := by
    refine ⟨ZFSet.range fun x : {x : W × Q // x.2 ∈ D x.1} ↦ ZFSet.pair (ZFSet.pair
      (spaceOmegaOneIso x.val.1 : ZFSet.{0}) (i x.val.2)) (j x.val.2), ?_⟩
    funext ξ
    ext q
    refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(ξ, q), h⟩, rfl⟩⟩
    rintro ⟨⟨⟨ξ', q'⟩, h⟩, he⟩
    obtain ⟨he, h₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp he
    obtain rfl := spaceOmegaOneIso.injective (Subtype.ext h₂)
    obtain rfl := hinj _ _ h₃ h₁
    exact h
  have hg (G : Set Q) : ∃ z, g z = G := by
    refine ⟨ZFSet.range fun q : G ↦ ZFSet.pair (i q.val) (j q.val), ?_⟩
    ext q
    refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨q, h⟩, rfl⟩⟩
    rintro ⟨⟨q', h⟩, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hinj _ _ h₁ h₂
    exact h
  have h₁ (D : ZFSet.{0}) : (∀ ξ ∈ aleph1In V, ∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ∃ H₀ ∈ V, ∃ H₁ ∈ V,
      R H₀ H₁ ∧ ZFSet.pair (ZFSet.pair ξ H₀) H₁ ∈ D ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) ↔
      ∀ ξ, IsCofinal (d D ξ) :=
    all_index_iff.trans (forall_congr' fun ξ ↦ (all_iff hR).trans (forall_congr' fun p ↦
      (ex_iff hR).trans (exists_congr fun q ↦ and_congr_right fun _ ↦ (hle p q).symm)))
  have h₂ (D G : ZFSet.{0}) : ((∃ F₀ ∈ V, ∃ F₁ ∈ V, R F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G) ∧
      (∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ZFSet.pair F₀ F₁ ∈ G →
        ∀ H₀ ∈ V, ∀ H₁ ∈ V, R H₀ H₁ → ZFSet.pair H₀ H₁ ∈ G →
          ∃ K₀ ∈ V, ∃ K₁ ∈ V, R K₀ K₁ ∧ ZFSet.pair K₀ K₁ ∈ G ∧
            (F₀ ⊆ K₀ ∧ F₁ ⊆ K₁) ∧ H₀ ⊆ K₀ ∧ H₁ ⊆ K₁) ∧
      (∀ F₀ ∈ V, ∀ F₁ ∈ V, R F₀ F₁ → ∀ H₀ ∈ V, ∀ H₁ ∈ V, R H₀ H₁ →
        H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ → ZFSet.pair F₀ F₁ ∈ G → ZFSet.pair H₀ H₁ ∈ G) ∧
      ∀ ξ ∈ aleph1In V, ∃ F₀ ∈ V, ∃ F₁ ∈ V, R F₀ F₁ ∧ ZFSet.pair F₀ F₁ ∈ G ∧
        ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D) ↔
      SetTheory.IsPosetFilter (g G) ∧ ∀ ξ, (g G ∩ d D ξ).Nonempty := by
    rw [SetTheory.IsPosetFilter, and_assoc, and_assoc]
    refine and_congr (ex_iff hR) (and_congr ?_ (and_congr ?_ ?_))
    · exact (all_iff hR).trans (forall₂_congr fun p _ ↦ (all_iff hR).trans
        (forall₂_congr fun q _ ↦ (ex_iff hR).trans (exists_congr fun r ↦ and_congr_right fun _ ↦
          and_congr (hle p r).symm (hle q r).symm)))
    · exact (all_iff hR).trans (forall_congr' fun p ↦ (all_iff hR).trans
        (forall_congr' fun q ↦ imp_congr (hle q p).symm Iff.rfl))
    · exact all_index_iff.trans (forall_congr' fun ξ ↦ ex_iff hR)
  constructor
  · intro h D hD
    obtain ⟨D, rfl⟩ := hd D
    obtain ⟨G, -, h⟩ := h D (mem_univ _) ((h₁ D).mpr hD)
    exact ⟨_, (h₂ D G).mp h⟩
  · intro h D _ hD
    obtain ⟨G, h⟩ := h (d D) ((h₁ D).mp hD)
    obtain ⟨G, rfl⟩ := hg G
    exact ⟨G, mem_univ _, (h₂ D G).mpr h⟩

end Martin

private theorem restricted_iff {A : W → Set ℕ} {C : Set W} :
    MartinForRestrictedNSVIn V (codeOmegaOneTower A) (codeSpaceClub C) ↔
      MartinForRestrictedNSV A C := by
  let s (S : ZFSet.{0}) : Set (nsvTriples C) := {t | codeNsvTriple t ∈ S}
  have hs (S : Set (nsvTriples C)) : ∃ z, s z = S := by
    refine ⟨ZFSet.range fun t : S ↦ codeNsvTriple t.val, ?_⟩
    ext t
    refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨t, h⟩, rfl⟩⟩
    rintro ⟨⟨t', h⟩, he⟩
    exact codeNsvTriple_injective he ▸ h
  have hsub {F : Finset (nsvTriples C)} {S : ZFSet.{0}} :
      codeNsvFinset F ⊆ S ↔ ∀ t ∈ F, t ∈ s S := by
    refine ⟨fun h t ht ↦ h (mem_codeNsvFinset_iff.mpr ⟨t, ht, rfl⟩), fun h x hx ↦ ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_codeNsvFinset_iff.mp hx
    exact h t ht
  have heq {F F' : Finset (nsvTriples C)} (h : codeNsvFinset F = codeNsvFinset F') : F = F' :=
    Finset.Subset.antisymm (codeNsvFinset_subset_iff.mp (h ▸ fun _ h ↦ h))
      (codeNsvFinset_subset_iff.mp (h ▸ fun _ h ↦ h))
  have key (S₀ S₁ : ZFSet.{0}) := martin_iff (Q := nsvRestricted A C (s S₀) (s S₁))
    (i := fun q ↦ codeNsvFinset q.val.val.1) (j := fun q ↦ codeNsvFinset q.val.val.2)
    (R := IsRestrictedNSVIn V (codeOmegaOneTower A) (codeSpaceClub C) S₀ S₁)
    (fun F₀ F₁ ↦ by
      constructor
      · rintro ⟨h, h₀, h₁⟩
        obtain ⟨p, hp⟩ := (nsvPosetOrderIso A C).surjective ⟨_, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (congrArg Subtype.val hp)
        exact ⟨⟨p, hsub.mp h₀, hsub.mp h₁⟩, rfl, rfl⟩
      · rintro ⟨q, rfl, rfl⟩
        exact ⟨(nsvPosetOrderIso A C q.val).property, hsub.mpr q.property.1,
          hsub.mpr q.property.2⟩)
    (fun p q h₀ h₁ ↦ Subtype.ext (Subtype.ext (Prod.ext (heq h₀) (heq h₁))))
    (fun p q ↦ (and_congr codeNsvFinset_subset_iff codeNsvFinset_subset_iff).symm)
  rw [martinForRestrictedNSV_iff]
  constructor
  · intro h S₀ S₁
    obtain ⟨S₀, rfl⟩ := hs S₀
    obtain ⟨S₁, rfl⟩ := hs S₁
    exact (key S₀ S₁).mp (h S₀ (mem_univ _) S₁ (mem_univ _))
  · exact fun h S₀ _ S₁ _ ↦ (key S₀ S₁).mpr (h _ _)

private theorem exists_tower {A : ZFSet.{0}} (h : IsIncOmega1TowerIn V A) :
    ∃ A', codeOmegaOneTower A' = A := by
  refine ⟨fun a ↦ decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0})), ?_⟩
  have hval (α : ZFSet.{0}) (hα : α ∈ aleph1In V) : codeSetNat (decodeSetNat (apply A
      (spaceOmegaOneIso (spaceOmegaOneIso.symm ⟨α, hα⟩) : ZFSet.{0}))) = apply A α := by
    rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat (h.2.1 α hα).1]
  refine Eq.trans ?_ (funGraph_apply_eq h.1)
  exact congrArg (funGraph _) (funext fun x ↦ hval x.val x.property)

private theorem exists_club {C : ZFSet.{0}} (h : C ⊆ aleph1In V) : ∃ C', codeSpaceClub C' = C := by
  refine ⟨{a | (spaceOmegaOneIso a : ZFSet.{0}) ∈ C}, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hx)
    exact spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hx
  · intro hx
    obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq (h hx)
    exact spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hx

/-- In the universe of all sets the internal principle has its usual meaning. -/
theorem existsMartinNSVTowerIn_univ_iff :
    ExistsMartinNSVTowerIn (Set.univ : Set ZFSet.{0}) ↔ ExistsMartinNSVTower := by
  have hc (A : W → Set ℕ) (C : Set W) : nsvIsSigmaCentredIn V (nsvPoset V (codeOmegaOneTower A)
      (codeSpaceClub C) (mem_univ _) (mem_univ _)) ↔
        SetTheory.IsSigmaCentred (OrdinalCombinatorics.nsvPoset A C) :=
    nsvIsSigmaCentredIn_univ_iff.trans
      ⟨isSigmaCentred_of_orderIso (nsvPosetOrderIso A C).symm,
        isSigmaCentred_of_orderIso (nsvPosetOrderIso A C)⟩
  constructor
  · rintro ⟨A, _, hA, h⟩
    obtain ⟨A, rfl⟩ := exists_tower hA
    refine ⟨A, isIncOmega1TowerIn_codeOmegaOneTower_iff.mp hA, fun C hC ↦ ?_⟩
    exact (h _ (mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC)).imp (hc A C).mp
      restricted_iff.mp
  · rintro ⟨A, hA, h⟩
    refine ⟨_, mem_univ _, isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hA, fun C _ hC ↦ ?_⟩
    obtain ⟨C, rfl⟩ := exists_club hC.1
    exact (h C (isClubIn_univ_codeSpaceClub_iff.mp hC)).imp (hc A C).mpr restricted_iff.mpr

end Universe

end TopologyByExample.Forcing
