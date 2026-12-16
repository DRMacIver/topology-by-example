/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Theorems.Consolidated.PerfectNormal

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.PerfectNormalPart02`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PerfectNormal/Dichotomy.lean
section _Consolidated_001

/-!
# Open sets in the ordinal block construction

A stationary correct guess of the complement of an open set constrains its
possible size. A countable complement has a finite cover by the blocks.
An uncountable complement has a correct guess that bounds the open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem clubAbove {b : ZFSet.{0}} (hb : b ∈ aleph1In M) :
    let C := ZFSet.sep (fun a => b ∈ a) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  intro C
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hbM := trans hW hb
  have hOrd := isOrdinal_aleph1In (M := M)
  have hDef : Definable1 M (fun a => b ∈ a) :=
    ((Delta0Pred.mem nonempty 0 1).spec hbM).toDefinable
  refine ⟨sep_mem_of_definable hDef hW, ZFSet.sep_subset, ?_, ?_⟩
  · intro a ha
    rcases (hOrd.mem ha).mem_trichotomous (hOrd.mem hb) with h | rfl | h
    · have hb' := isLimitOrdinal_aleph1In.2.2 b hb
      exact ⟨insert b b, ZFSet.mem_sep.mpr ⟨hb', ZFSet.mem_insert _ _⟩,
        ZFSet.mem_insert_of_mem _ h⟩
    · have hb' := isLimitOrdinal_aleph1In.2.2 a ha
      exact ⟨insert a a, ZFSet.mem_sep.mpr ⟨hb', ZFSet.mem_insert _ _⟩, ZFSet.mem_insert _ _⟩
    · have ha' := isLimitOrdinal_aleph1In.2.2 a ha
      exact ⟨insert a a, ZFSet.mem_sep.mpr ⟨ha', ZFSet.mem_insert_of_mem _ h⟩,
        ZFSet.mem_insert _ _⟩
  · intro a ha hne hlim
    rcases ZFSet.eq_empty_or_nonempty a with h | ⟨x, hx⟩
    · exact (hne h).elim
    · obtain ⟨y, hyC, _, hya⟩ := hlim x hx
      exact ZFSet.mem_sep.mpr ⟨ha, (hOrd.mem ha).mem_trans (ZFSet.mem_sep.mp hyC).2 hya⟩

private theorem finiteOrdinalBound {i : ZFSet.{0}} (hi : i.IsOrdinal) (hiNe : i ≠ ∅)
    {B : Set ZFSet.{0}} (hB : B.Finite) (hBi : B ⊆ i.toSet) :
    ∃ b ∈ i, ∀ c ∈ B, c = b ∨ c ∈ b := by
  refine Set.Finite.induction_on
    (motive := fun B _ => B ⊆ i.toSet → ∃ b ∈ i, ∀ c ∈ B, c = b ∨ c ∈ b) B hB ?_ ?_ hBi
  · intro _
    rcases ZFSet.eq_empty_or_nonempty i with h | ⟨b, hb⟩
    · exact (hiNe h).elim
    · exact ⟨b, hb, fun c hc => (Set.notMem_empty c hc).elim⟩
  · intro a C _ _ ih h
    have hai := h (Set.mem_insert _ _)
    obtain ⟨b, hbi, hC⟩ := ih fun c hc => h (Set.mem_insert_of_mem _ hc)
    rcases (hi.mem hai).mem_trichotomous (hi.mem hbi) with hab | rfl | hba
    · exact ⟨b, hbi, fun c hc => (Set.mem_insert_iff.mp hc).elim
        (fun h => Or.inr (h.symm ▸ hab)) (hC c)⟩
    · exact ⟨a, hai, fun c hc => (Set.mem_insert_iff.mp hc).elim Or.inl (hC c)⟩
    · refine ⟨a, hai, fun c hc => ?_⟩
      rcases Set.mem_insert_iff.mp hc with rfl | hc
      · exact Or.inl rfl
      · exact (hC c hc).elim (fun h => Or.inr (h.symm ▸ hba))
          (fun h => Or.inr ((hi.mem hai).mem_trans h hba))

/-- An internally open set in the block construction is internally countable or has
complement covered by finitely many blocks. -/
theorem open_dichotomy {D K : ZFSet.{0}}
    (hguess : ∀ A ∈ powersetIn M (aleph1In M), IsStationaryIn M
      (ZFSet.sep (fun a => apply D a = A ∩ a) (aleph1In M)))
    (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x))
    (hpersist : ∀ i ∈ aleph1In M, Large i K (apply D i) →
      ∀ x ∈ aleph1In M, i ∈ insert x x → Large x K (apply D i ∩ apply K x))
    {U : ZFSet.{0}} (hu : U ∈ M) (ho : BasicOpen (aleph1In M) K U) :
    IsCountableIn M U ∨ ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ (aleph1In M).toSet ∧
      ∀ x ∈ aleph1In M, x ∉ U → ∃ b ∈ B, x ∈ apply K b := by
  classical
  let W := aleph1In M
  let F := W \ U
  have hW : W ∈ M := aleph1In_mem
  have hOrd : W.IsOrdinal := isOrdinal_aleph1In
  have hFM : F ∈ M := sdiff_mem hW hu
  have hFW : F ⊆ W := fun _ h => (ZFSet.mem_sdiff.mp h).1
  have hGuesses := hguess F ((mem_powersetIn hW).mpr ⟨hFM, hFW⟩)
  have hOutside {i x : ZFSet.{0}} (hi : i ∈ W) (hL : Large i K (apply D i))
      (hDi : apply D i ⊆ F) (hx : x ∈ W) (hix : i ∈ insert x x) : x ∉ U := by
    intro hu
    obtain ⟨B, hBfin, hBx, hB⟩ := ho.2 x hu
    obtain ⟨y, hy, hAvoid⟩ := hpersist i hi hL x hx hix B hBfin hBx
    obtain ⟨hyD, hyK⟩ := ZFSet.mem_inter.mp hy
    exact (ZFSet.mem_sdiff.mp (hDi hyD)).2 (hB y hyK hAvoid)
  by_cases hCount : IsCountableIn M F
  · right
    by_contra hNoCover
    obtain ⟨b, hb, hFb⟩ := exists_bound_of_isCountableIn_aleph1 hFM hFW hCount
    obtain ⟨hCM, hClub⟩ := clubAbove hb
    obtain ⟨i, hiGuess, hiC⟩ := hGuesses.2 _ hCM hClub
    obtain ⟨hi, hDi⟩ := ZFSet.mem_sep.mp hiGuess
    have hbi := (ZFSet.mem_sep.mp hiC).2
    have hFi : F ⊆ i := fun _ hx => (hOrd.mem hi).mem_trans (hFb _ hx) hbi
    have heq : apply D i = F := by
      rw [hDi]
      exact ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_inter.mp hx).1,
        fun hx => ZFSet.mem_inter.mpr ⟨hx, hFi hx⟩⟩
    have hLarge : Large i K (apply D i) := by
      rw [heq]
      intro B hBfin hBi
      by_contra! hCover
      exact hNoCover ⟨B, hBfin, fun _ hb => hOrd.mem_trans (hBi hb) hi,
        fun x hx hxu => hCover x (ZFSet.mem_sdiff.mpr ⟨hx, hxu⟩)⟩
    have hiU : i ∈ U := by
      by_contra hiNot
      exact ZFSet.mem_irrefl i (hFi (ZFSet.mem_sdiff.mpr ⟨hi, hiNot⟩))
    exact hOutside hi hLarge (fun _ hy => heq ▸ hy) hi (ZFSet.mem_insert _ _) hiU
  · left
    obtain ⟨hCM, hClub⟩ := isClubIn_limitPoints hFM hFW hCount
    obtain ⟨i, hiGuess, hiC⟩ := hGuesses.2 _ hCM hClub
    obtain ⟨hi, hDi⟩ := ZFSet.mem_sep.mp hiGuess
    obtain ⟨_, hLim, hCof⟩ := ZFSet.mem_sep.mp hiC
    have hIo := hOrd.mem hi
    have hLarge : Large i K (apply D i) := by
      intro B hBfin hBi
      obtain ⟨b, hb, hAbove⟩ := finiteOrdinalBound hIo hLim.2.1 hBfin hBi
      obtain ⟨y, hyF, hby, hyi⟩ := hCof b hb
      refine ⟨y, hDi.symm ▸ ZFSet.mem_inter.mpr ⟨hyF, hyi⟩, fun c hc hyK => ?_⟩
      have hcW := hOrd.mem_trans (hBi hc) hi
      have hcy : c ∈ y := (hAbove c hc).elim
        (fun h => h.symm ▸ hby)
        (fun h => (hOrd.mem (hFW hyF)).mem_trans h hby)
      rcases ZFSet.mem_insert_iff.mp ((hs c hcW).2.1 hyK) with h | h
      · exact ZFSet.mem_irrefl _ (h ▸ hcy)
      · exact ZFSet.mem_asymm hcy h
    have hUsub : U ⊆ i := by
      intro x hxU
      have hx := ho.1 hxU
      rcases (hOrd.mem hx).mem_trichotomous hIo with h | rfl | h
      · exact h
      · exact (hOutside hi hLarge (fun _ hy => (ZFSet.mem_inter.mp (hDi ▸ hy)).1)
          hi (ZFSet.mem_insert _ _) hxU).elim
      · exact (hOutside hi hLarge (fun _ hy => (ZFSet.mem_inter.mp (hDi ▸ hy)).1)
          hx (ZFSet.mem_insert_of_mem _ h) hxU).elim
    exact isCountableIn_of_subset hu (trans hW hi) hUsub (isCountableIn_of_mem_aleph1In hi)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_001

-- Source: PerfectNormal/Descending.lean
section _Consolidated_002

/-!
# Descending open sets in a nonseparable space

Taking complements of closures of countable subsets gives a family of
nonempty opens. Every countable subfamily has a strict lower bound, since
we can add a point of each open to the union of the countable sets.
An internal recursion preserves this property with only ℵ₁ opens.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Every internally countable subfamily has a strict lower bound in the family. -/
def DescendingIn (M : Set ZFSet.{0}) (A : ZFSet.{0}) : Prop :=
  ∀ C ∈ M, C ⊆ A → IsCountableIn M C →
    ∃ V ∈ A, ∀ U ∈ C, V ⊆ U ∧ ∃ p ∈ U, p ∉ V

/-- A nonseparable space has a small family of opens with strict lower bounds. -/
theorem descending_opens (hx : X ∈ M) (ht : T ∈ M) (hb : IsTopologyIn M X T)
    (hn : ¬ SeparableIn M X T) :
    ∃ A ∈ M, A ⊆ T ∧ HasInjectionIn M A (aleph1In M) ∧ DescendingIn M A := by
  let R (U D : ZFSet.{0}) : Prop := IsCountableIn M D ∧
    (∃ p ∈ U, True) ∧ ∀ V ∈ T, (∀ x ∈ D, x ∉ V) → V ⊆ U
  let P := ZFSet.sep (fun U ↦ ∃ D ∈ powersetIn M X, R U D) T
  have hR : Definable2 M R := by
    have hne : DefinablePred M (fun ρ ↦ ∃ _p ∈ ρ 0, True) :=
      (DefinablePred.bex trans 0 (DefinablePred.eq nonempty 0 0)).of_iff
        fun _ _ ↦ by simp
    exact (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (hne.and (DefinablePred.ball_const trans ht
        ((DefinablePred.ball trans 2 (DefinablePred.mem nonempty 0 1).not).imp
          (Delta0Pred.subset trans nonempty 0 1).toDefinable)))
  have hp : P ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.bex_const trans (powersetIn_mem hx)
      (DefinablePred.reindex hR (fun | 0 => 1 | _ => 0))
  have hlt : Definable2 M (fun U V ↦ V ⊆ U ∧ ∃ p ∈ U, p ∉ V) :=
    (Delta0Pred.subset trans nonempty 1 0).toDefinable.and
      (DefinablePred.bex trans 0 (DefinablePred.mem nonempty 0 2).not)
  suffices h : DescendingIn M P by
    obtain ⟨A, ha, hs, hi, hd, _⟩ := longChain hp hlt h
    exact ⟨A, ha, hs.trans ZFSet.sep_subset, hi, hd⟩
  intro C hc hcs hcc
  obtain ⟨B, hm, hbs, hbc, hhit, hsmall⟩ :=
    selectCountable hc (powersetIn_mem hx) hcc hR (fun _ hu ↦ (ZFSet.mem_sep.mp (hcs hu)).2)
  obtain ⟨E, he, hex, hec, hpick, _⟩ :=
    selectCountable hc hx hcc (show Definable2 M (fun U p ↦ p ∈ U) from
      DefinablePred.mem nonempty 1 0) (by
        intro U hu
        obtain ⟨_, _, _, ⟨p, hpu, _⟩, _⟩ := (ZFSet.mem_sep.mp (hcs hu)).2
        exact ⟨p, hb.2.1 U (ZFSet.sep_subset (hcs hu)) hpu, hpu⟩)
  let D := ZFSet.sUnion B ∪ E
  have hd : D ∈ M := union_mem (sUnion_mem hm) he
  have hdx : D ⊆ X := by
    intro p hpd
    rcases ZFSet.mem_union.mp hpd with hp | hp
    · obtain ⟨F, hf, hpf⟩ := ZFSet.mem_sUnion.mp hp
      exact ((mem_powersetIn hx).mp (hbs hf)).2 hpf
    · exact hex hp
  have hdc : IsCountableIn M D :=
    isCountableIn_union (sUnion_mem hm) he
      (isCountableIn_sUnion_of_isCountableIn hm hbc fun F hf ↦ by
        obtain ⟨_, _, hfc, _⟩ := hsmall F hf
        exact hfc) hec
  let S := ZFSet.sep (fun V ↦ ∀ x ∈ D, x ∉ V) T
  have hsm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.ball_const trans hd (DefinablePred.mem nonempty 0 1).not
  have hv := union_open hb hsm (show S ⊆ T from ZFSet.sep_subset)
  have hdis : ∀ p ∈ D, p ∉ ZFSet.sUnion S := by
    intro p hpd hpv
    obtain ⟨U, hu, hpu⟩ := ZFSet.mem_sUnion.mp hpv
    exact (ZFSet.mem_sep.mp hu).2 p hpd hpu
  have hmax : ∀ U ∈ T, (∀ x ∈ D, x ∉ U) → U ⊆ ZFSet.sUnion S :=
    fun U hu h _ hp ↦ ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, h⟩, hp⟩
  have hne : ∃ _p ∈ ZFSet.sUnion S, True := by
    by_contra hf
    apply hn
    refine ⟨D, hd, hdx, hdc, fun U hu hh ↦ ?_⟩
    obtain ⟨p, hpu, _⟩ := hh
    by_contra h
    exact hf ⟨p, hmax U hu (fun x hx hxu ↦ h ⟨x, hx, hxu⟩) hpu, trivial⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hv, D, (mem_powersetIn hx).mpr ⟨hd, hdx⟩, hdc, hne,
    hmax⟩, fun U hu ↦ ?_⟩
  obtain ⟨F, hf, _, _, hs⟩ := hhit U hu
  obtain ⟨p, hpe, hpu⟩ := hpick U hu
  exact ⟨hs _ hv (fun x hxf ↦ hdis x
    (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sUnion.mpr ⟨F, hf, hxf⟩)))),
    p, hpu, hdis p (ZFSet.mem_union.mpr (Or.inr hpe))⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_002

-- Source: PerfectNormal/Martin.lean
section _Consolidated_003

/-!
# Intersections of dense opens under Martin's axiom

Countable shrunk covers of the prescribed opens generate a small poset of finite intersections.
The Lindelöf property of open subspaces gives the countable chain condition. Compactness
gives a point in the closed subspace which belongs to the ambient closure of every
condition in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T U A : ZFSet.{0}}

/-- Select small refinements that cover each original open by sets shrunk inside it. -/
private theorem martin_refinement (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M)) :
    ∃ B ∈ M, B ⊆ T ∧ HasInjectionIn M B (aleph1In M) ∧
      ∀ V ∈ A, ∀ x ∈ V, ∃ W ∈ B, x ∈ W ∧ Shrunk X T W V := by
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V C ↦
    IsCountableIn M C ∧ (∀ x ∈ V, ∃ W ∈ C, x ∈ W) ∧ ∀ W ∈ C, Shrunk X T W V
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      ((DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.mem nonempty 1 0))).and
        (DefinablePred.ball trans 1 (shrunk_definable hx ht)))
  obtain ⟨S, hs, hsub, hsi, hhit, hall⟩ :=
    selectFamily ha (powersetIn_mem ht) aleph1In_mem isOrdinal_aleph1In hi hd
      (fun _ hv ↦ shrink_one hx ht hb (hao hv))
  refine ⟨_, sUnion_mem hs, ?_, hasInjectionIn_sUnion_of_aleph1 hs hsi ?_, ?_⟩
  · intro W hw
    obtain ⟨C, hc, hW⟩ := ZFSet.mem_sUnion.mp hw
    exact ((mem_powersetIn ht).mp (hsub hc)).2 hW
  · intro C hc
    obtain ⟨_, _, hcc, _⟩ := hall C hc
    exact hasInjectionIn_trans (trans hs hc) omega_mem aleph1In_mem hcc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · intro V hv x hxV
    obtain ⟨C, hc, _, hcov, hsh⟩ := hhit V hv
    obtain ⟨W, hw, hxw⟩ := hcov x hxV
    exact ⟨W, ZFSet.mem_sUnion.mpr ⟨C, hc, hw⟩, hxw, hsh W hw⟩

/-- The intersection of a family of opens, taken relative to the space. -/
private def RelativeIntersection (X F W : ZFSet.{0}) : Prop :=
  ∀ x ∈ X, x ∈ W ↔ ∀ V ∈ F, x ∈ V

private theorem definable_relativeIntersection (hx : X ∈ M) :
    Definable2 M (RelativeIntersection X) :=
  (Delta0Pred.ball_const trans hx ((Delta0Pred.mem nonempty 0 2).iff
    (Delta0Pred.ball trans 1 (Delta0Pred.mem nonempty 1 0)))).toDefinable

omit [TransitiveModel M] in
private theorem relativeIntersection_exists {F : ZFSet.{0}}
    (htop : IsTopologyIn M X T) (hfin : IsFiniteIn M F) (hsub : F ⊆ T) :
    ∃ W ∈ T, RelativeIntersection X F W := by
  have hf := finite_members hfin
  suffices ∀ C : Set ZFSet.{0}, C.Finite → (∀ V ∈ C, V ∈ T) →
      ∃ W ∈ T, ∀ x ∈ X, x ∈ W ↔ ∀ V ∈ C, x ∈ V from
    this F.toSet hf hsub
  intro C hC
  induction C, hC using Set.Finite.induction_on with
  | empty => exact fun _ ↦ ⟨X, htop.1, fun x hx ↦ iff_of_true hx (by simp)⟩
  | @insert V C _ _ ih =>
    intro h
    obtain ⟨Y, hy, he⟩ := ih fun V hv ↦ h V (Set.mem_insert_of_mem _ hv)
    obtain ⟨W, hw, hW⟩ := htop.2.2.1 Y hy V (h V (Set.mem_insert _ _))
    refine ⟨W, hw, fun x hx ↦ (hW x hx).trans ?_⟩
    rw [he x hx]
    simp only [Set.mem_insert_iff, forall_eq_or_imp]

omit [TransitiveModel M] in
private theorem relativeIntersection_unique {F W V : ZFSet.{0}} (htop : IsTopologyIn M X T)
    (hw : W ∈ T) (hv : V ∈ T)
    (hW : RelativeIntersection X F W) (hV : RelativeIntersection X F V) : W = V :=
  ZFSet.ext fun x ↦ ⟨fun h ↦
    let hx := htop.2.1 W hw h
    (hV x hx).mpr ((hW x hx).mp h), fun h ↦
    let hx := htop.2.1 V hv h
    (hW x hx).mpr ((hV x hx).mp h)⟩

/-- The open conditions generated by a family of opens of size at most ω₁. -/
private theorem martin_poset {B : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (hu : U ∈ T) (hne : ∃ p ∈ X, p ∉ U)
    (hb : B ∈ M) (hbo : B ⊆ T) (hbi : HasInjectionIn M B (aleph1In M)) :
    ∃ Q : ForcingPoset M, HasInjectionIn M Q.P (aleph1In M) ∧ Q.P ⊆ T ∧
      (∀ W ∈ Q.P, ∃ x ∈ W, x ∉ U) ∧
      (∀ W ∈ Q.P, ∀ V ∈ Q.P, Q.Le W V ↔ W ⊆ V) ∧
      (∀ W ∈ Q.P, ∀ V ∈ B, (∃ x ∈ W, x ∉ U ∧ x ∈ V) →
        ∃ Y ∈ Q.P, Q.Le Y W ∧ Y ⊆ V) ∧
      ∀ W ∈ Q.P, ∀ V ∈ Q.P, (∃ x ∈ W, x ∉ U ∧ x ∈ V) → Q.Compat W V := by
  let F := nsvFinSubsetsIn M B
  have hf := nsvFinSubsetsIn_mem hb
  have hd := definable_relativeIntersection hx
  let P := ZFSet.sep (fun W ↦
    (∃ x ∈ W, x ∉ U) ∧ ∃ C ∈ F, RelativeIntersection X C W) T
  have hPdef : Definable1 M (fun W ↦
      (∃ x ∈ W, x ∉ U) ∧ ∃ C ∈ F, RelativeIntersection X C W) :=
    (DefinablePred.bex trans 0 (DefinablePred.mem_const (trans ht hu) 0).not).and
      (DefinablePred.bex_const trans hf hd)
  have hp : P ∈ M := sep_mem_of_definable hPdef ht
  have hone : X ∈ P := ZFSet.mem_sep.mpr ⟨htop.1, hne, ∅,
    (mem_nsvFinSubsetsIn hb).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
    fun x hx ↦ iff_of_true hx (fun V hv ↦ (ZFSet.notMem_empty V hv).elim)⟩
  let L := ZFSet.pairSep (fun W V : ZFSet.{0} ↦ W ⊆ V) P P
  have hl : L ∈ M := pairSep_mem (Delta0Pred.subset trans nonempty 0 1).toDefinable hp hp
  have hl_iff {W V : ZFSet.{0}} : ZFSet.pair W V ∈ L ↔ W ∈ P ∧ V ∈ P ∧ W ⊆ V := by
    constructor
    · intro h
      obtain ⟨W', hw, V', hv, eq, hsub⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ⟨hw, hv, hsub⟩
    · rintro ⟨hw, hv, hsub⟩
      exact ZFSet.mem_pairSep.mpr ⟨W, hw, V, hv, rfl, hsub⟩
  let Q : ForcingPoset M := {
    P := P, le := L, one := X, P_mem := hp, le_mem := hl, one_mem := hx, one_mem_P := hone
    le_subset := fun _ h ↦ by
      obtain ⟨W, hw, V, hv, rfl, _⟩ := ZFSet.mem_pairSep.mp h
      exact ZFSet.pair_mem_prod.mpr ⟨hw, hv⟩
    le_refl := fun W hw ↦ hl_iff.mpr ⟨hw, hw, fun _ h ↦ h⟩
    le_trans := by
      intro W V Y h₁ h₂
      obtain ⟨hW, _, hWV⟩ := hl_iff.mp h₁
      obtain ⟨_, hY, hVY⟩ := hl_iff.mp h₂
      exact hl_iff.mpr ⟨hW, hY, hWV.trans hVY⟩
    le_one := fun W hw ↦ hl_iff.mpr ⟨hw, hone, htop.2.1 _ (ZFSet.sep_subset hw)⟩ }
  obtain ⟨R, hr, hrt, hri, hhit, _⟩ := selectFamily hf ht aleph1In_mem isOrdinal_aleph1In
    (hasInjectionIn_nsvFinSubsetsIn hb aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hbi)
    hd (fun C hc ↦ relativeIntersection_exists htop
      ((mem_nsvFinSubsetsIn hb).mp hc).2.2 (((mem_nsvFinSubsetsIn hb).mp hc).2.1.trans hbo))
  have hpr : P ⊆ R := by
    intro W hw
    obtain ⟨hwT, _, C, hc, hW⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨Y, hy, hY⟩ := hhit C hc
    exact relativeIntersection_unique htop (hrt hy) hwT hY hW ▸ hy
  have hmeet : ∀ W ∈ P, ∀ V ∈ T, ∀ C ∈ F, RelativeIntersection X C V →
      (∃ x ∈ W, x ∉ U ∧ x ∈ V) → ∃ Y ∈ P, Q.Le Y W ∧ Y ⊆ V := by
    intro W hw V hv C hc hV hex
    obtain ⟨hwT, _, D, hdF, hW⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨hC, hCB, hCf⟩ := (mem_nsvFinSubsetsIn hb).mp hc
    obtain ⟨hD, hDB, hDf⟩ := (mem_nsvFinSubsetsIn hb).mp hdF
    have hCD := union_mem hC hD
    have hCDB : C ∪ D ⊆ B := fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h' ↦ hCB h') fun h' ↦ hDB h'
    have hCDf : IsFiniteIn M (C ∪ D) := isFiniteIn_union hC hD hCf hDf
    obtain ⟨Y, hy, hY⟩ := relativeIntersection_exists htop hCDf (hCDB.trans hbo)
    have hy' : Y ∈ P := ZFSet.mem_sep.mpr ⟨hy, by
      obtain ⟨x, hxw, hxu, hxv⟩ := hex
      have hxx := htop.2.1 _ hwT hxw
      exact ⟨x, (hY x hxx).mpr fun E he ↦ (ZFSet.mem_union.mp he).elim
        ((hV x hxx).mp hxv E) ((hW x hxx).mp hxw E), hxu⟩,
      C ∪ D, (mem_nsvFinSubsetsIn hb).mpr ⟨hCD, hCDB, hCDf⟩, hY⟩
    refine ⟨Y, hy', hl_iff.mpr ⟨hy', hw, fun y hyY ↦ ?_⟩, fun y hyY ↦ ?_⟩
    · have hyX := htop.2.1 _ hy hyY
      exact (hW y hyX).mpr fun E he ↦ (hY y hyX).mp hyY E (ZFSet.mem_union.mpr (Or.inr he))
    · have hyX := htop.2.1 _ hy hyY
      exact (hV y hyX).mpr fun E he ↦ (hY y hyX).mp hyY E (ZFSet.mem_union.mpr (Or.inl he))
  have hPt : P ⊆ T := ZFSet.sep_subset
  have hPne : ∀ W ∈ P, ∃ x ∈ W, x ∉ U := fun _ hw ↦ (ZFSet.mem_sep.mp hw).2.1
  refine ⟨Q, hasInjectionIn_trans hp hr aleph1In_mem (hasInjectionIn_of_subset hp hpr) hri,
    hPt, hPne,
    fun W hw V hv ↦ ⟨fun h ↦ (hl_iff.mp h).2.2, fun h ↦ hl_iff.mpr ⟨hw, hv, h⟩⟩, ?_, ?_⟩
  · intro W hw V hv hex
    have hvM := trans ht (hbo hv)
    have hVfin : IsFiniteIn M ({V} : ZFSet.{0}) := by
      simpa using isFiniteIn_insert hvM (empty_mem M) isFiniteIn_empty
    have hsing : ({V} : ZFSet.{0}) ∈ F :=
      (mem_nsvFinSubsetsIn hb).mpr ⟨singleton_mem hvM,
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hv, hVfin⟩
    exact hmeet W hw V (hbo hv) {V} hsing
      (fun x _ ↦ ⟨fun h E he ↦ (ZFSet.mem_singleton.mp he).symm ▸ h,
        fun h ↦ h V (ZFSet.mem_singleton.mpr rfl)⟩) hex
  · intro W hw V hv hex
    change V ∈ P at hv
    obtain ⟨hvT, _, C, hc, hV⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨Y, hy, hYW, hYV⟩ := hmeet W hw V hvT C hc hV hex
    exact ⟨Y, hy, hYW, hl_iff.mpr ⟨hy, hv, hYV⟩⟩

/-- Antichains are countable because their union has a countable subcover. -/
private theorem martin_ccc (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (Q : ForcingPoset M) (hsub : Q.P ⊆ T)
    (hne : ∀ W ∈ Q.P, ∃ x ∈ W, x ∉ U)
    (hcompat : ∀ W ∈ Q.P, ∀ V ∈ Q.P, (∃ x ∈ W, x ∉ U ∧ x ∈ V) → Q.Compat W V) :
    HasCCC M Q := by
  intro C hc hca
  obtain ⟨D, _, hDC, hDc, hcov⟩ := compact_subfamily hx ht hb hk hc (hca.1.trans hsub)
  have hCD : C ⊆ D := by
    intro W hw
    obtain ⟨x, hxw, hxu⟩ := hne W (hca.1 hw)
    obtain ⟨V, hv, hxv⟩ := ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sUnion.mpr ⟨W, hw, hxw⟩))
    have he : W = V := by
      by_contra h
      exact hca.2 W hw V (hDC hv) h (hcompat W (hca.1 hw) V (hca.1 (hDC hv)) ⟨x, hxw, hxu, hxv⟩)
    exact he ▸ hv
  exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ hDC h, fun h ↦ hCD h⟩ : D = C) ▸ hDc

/-- A directed family of opens meeting a closed subspace has a common closure point there. -/
private theorem martin_accumulation {H : ZFSet.{0}} (ht : T ∈ M)
    (hk : CompactIn M X T false) (hu : U ∈ T) (hh : H ∈ M) (hsub : H ⊆ T)
    (hne : ∀ V ∈ H, ∃ p ∈ V, p ∉ U)
    (htop : IsTopologyIn M X T) (hHne : H.Nonempty)
    (hdir : ∀ W ∈ H, ∀ V ∈ H, ∃ Y ∈ H, Y ⊆ W ∧ Y ⊆ V) :
    ∃ p ∈ X, p ∉ U ∧ ∀ V ∈ H, ∀ W ∈ T, p ∈ W → ∃ q ∈ W, q ∈ V := by
  classical
  by_contra! h
  let D := ZFSet.sep (fun W ↦ W = U ∨ ∃ V ∈ H, ∀ y ∈ W, y ∉ V) T
  have hDdef : Definable1 M (fun W ↦ W = U ∨ ∃ V ∈ H, ∀ y ∈ W, y ∉ V) :=
    (DefinablePred.eq_const (trans ht hu) 0).or (DefinablePred.bex_const trans hh
      (DefinablePred.ball trans 1 (DefinablePred.mem nonempty 0 1).not))
  have hd : D ∈ M := sep_mem_of_definable hDdef ht
  have hcov : Covers X D := by
    intro x hx
    by_cases hxU : x ∈ U
    · exact ⟨U, ZFSet.mem_sep.mpr ⟨hu, Or.inl rfl⟩, hxU⟩
    · obtain ⟨V, hv, W, hw, hxW, hVW⟩ := h x hx hxU
      exact ⟨W, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨V, hv, hVW⟩⟩, hxW⟩
  obtain ⟨F, hf, hFD, hFc, n, hn, hFi⟩ := hk D hd ⟨ZFSet.sep_subset, hcov⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hFf := finite_members (isFiniteIn_of_hasInjectionIn_zfNat hf hFi)
  have hgood : ∀ E : Set ZFSet.{0}, E.Finite → (∀ W ∈ E, W ∈ D) →
      ∃ V ∈ H, ∀ W ∈ E, W ≠ U → ∀ y ∈ V, y ∉ W := by
    intro E he
    induction E, he using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, hHne.choose_spec, by simp⟩
    | @insert W E _ _ ih =>
      intro hE
      obtain ⟨V, hv, hV⟩ := ih fun Z hz ↦ hE Z (Set.mem_insert_of_mem _ hz)
      obtain ⟨_, hW⟩ := ZFSet.mem_sep.mp (hE W (Set.mem_insert _ _))
      rcases hW with rfl | ⟨Y, hy, hWY⟩
      · exact ⟨V, hv, fun Z hz hzu ↦ hV Z ((Set.mem_insert_iff.mp hz).resolve_left hzu) hzu⟩
      · obtain ⟨Z, hz, hZV, hZY⟩ := hdir V hv Y hy
        refine ⟨Z, hz, fun O ho hOu y hyZ hyO ↦ ?_⟩
        rcases Set.mem_insert_iff.mp ho with rfl | ho'
        · exact hWY y hyO (hZY hyZ)
        · exact hV O ho' hOu y (hZV hyZ) hyO
  obtain ⟨V, hv, hV⟩ := hgood F.toSet hFf hFD
  obtain ⟨p, hp, hpU⟩ := hne V hv
  obtain ⟨W, hw, hpW⟩ := hFc p (htop.2.1 _ (hsub hv) hp)
  exact hV W hw (fun he ↦ hpU (he ▸ hpW)) p hp hpW

/-- In a compact perfectly normal space under Martin's axiom, at most ℵ₁ relatively dense
opens have a common point in each nonempty closed subspace. -/
theorem martin_intersection (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (hma : MartinAxiomAleph1In M) (hu : U ∈ T)
    (hne : ∃ p ∈ X, p ∉ U) (ha : A ∈ M) (hao : A ⊆ T)
    (hi : HasInjectionIn M A (aleph1In M))
    (hd : ∀ V ∈ A, ∀ W ∈ T, (∃ p ∈ W, p ∉ U) → ∃ p ∈ W, p ∉ U ∧ p ∈ V) :
    ∃ p ∈ X, p ∉ U ∧ ∀ V ∈ A, p ∈ V := by
  obtain ⟨B, hm, hbo, hbi, hB⟩ := martin_refinement hx ht hb ha hao hi
  obtain ⟨Q, hQi, hQo, hQne, hQle, hQmeet, hQcompat⟩ :=
    martin_poset hx ht hb.1 hu hne hm hbo hbi
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V D ↦
    ∀ W ∈ Q.P, W ∈ D ↔ Shrunk X T W V
  have hR : Definable2 M R := DefinablePred.ball_const trans Q.P_mem
    ((DefinablePred.mem nonempty 0 2).iff
      (DefinablePred.reindex (shrunk_definable hx ht) (fun | 0 => 0 | _ => 1)))
  have hDs : ∀ V ∈ A, ∃ D ∈ powersetIn M Q.P, R V D := by
    intro V hv
    have hV := trans ht (hao hv)
    let D := ZFSet.sep (fun W ↦ Shrunk X T W V) Q.P
    have hDef : Definable1 M (fun W ↦ Shrunk X T W V) :=
      (DefinablePred.reindex (shrunk_definable hx ht) (fun | 0 => 1 | _ => 0)).spec hV
    have hD : D ∈ M := sep_mem_of_definable hDef Q.P_mem
    exact ⟨D, (mem_powersetIn Q.P_mem).mpr ⟨hD, ZFSet.sep_subset⟩,
      fun W hw ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hw, h⟩⟩⟩
  obtain ⟨E, he, hEp, hEi, hhit, hall⟩ :=
    selectFamily ha (powersetIn_mem Q.P_mem) aleph1In_mem isOrdinal_aleph1In hi hR hDs
  have hDense : ∀ D ∈ E, Q.IsDense D := by
    intro D hD W hw
    obtain ⟨V, hv, hVD⟩ := hall D hD
    obtain ⟨x, hxw, hxu, hxv⟩ := hd V hv W (hQo hw) (hQne W hw)
    obtain ⟨Z, hz, hxz, hsh⟩ := hB V hv x hxv
    obtain ⟨Y, hy, hYW, hYZ⟩ := hQmeet W hw Z hz ⟨x, hxw, hxu, hxz⟩
    obtain ⟨J, hj, hJ, hZ⟩ := hsh
    exact ⟨Y, (hVD Y hy).mpr ⟨J, hj, hJ, fun _ hy' ↦ hZ _ (hYZ hy')⟩, hYW⟩
  obtain ⟨H, hh, hHQ, hone, _, hdir, hsat⟩ :=
    hma Q (martin_ccc hx ht hb hk Q hQo hQne hQcompat) hQi E he hEi hDense
  obtain ⟨p, hp, hpU, hpH⟩ := martin_accumulation ht hk hu hh (hHQ.trans hQo)
    (fun W hw ↦ hQne W (hHQ hw)) hb.1 ⟨Q.one, hone⟩ (by
      intro W hw V hv
      obtain ⟨Y, hy, hYW, hYV⟩ := hdir W hw V hv
      exact ⟨Y, hy, (hQle Y (hHQ hy) W (hHQ hw)).mp hYW, (hQle Y (hHQ hy) V (hHQ hv)).mp hYV⟩)
  refine ⟨p, hp, hpU, fun V hv ↦ ?_⟩
  obtain ⟨D, hD, hVD⟩ := hhit V hv
  obtain ⟨W, hw, hWD⟩ := hsat D hD
  obtain ⟨J, hj, hcover, hdisj⟩ := (hVD W (hHQ hw)).mp hWD
  refine (hcover p hp).resolve_right fun hpJ ↦ ?_
  obtain ⟨q, hqJ, hqW⟩ := hpH W hw J hj hpJ
  exact hdisj q hqW hqJ

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_003

-- Source: PerfectNormal/Positive.lean
section _Consolidated_004

/-!
# A perfectly normal countably compact noncompact space under diamond

Construct compact clopen neighbourhoods on the model's first uncountable ordinal.
The splitting requirement keeps every large prediction large. Diamond then
makes each open set either countable or the complement of a compact set.
The family of the designated neighbourhoods covers the space and has no finite
subcover. This gives an internal form of Ostaszewski's example.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- The ordinal construction yields a witness to the noncompactness sentence in M. -/
theorem witness_of_splitting {D : ZFSet.{0}} (hd : D ∈ M)
    (hsub : ∀ i ∈ aleph1In M, apply D i ⊆ i)
    (hguess : ∀ A ∈ powersetIn M (aleph1In M), IsStationaryIn M
      (ZFSet.sep (fun a ↦ apply D a = A ∩ a) (aleph1In M))) (hsplit : CanSplit M D) :
    Satisfies M sentence4864 := by
  obtain ⟨K, hk, hf, hs⟩ := build_blocks hd hsub hsplit
  have hx := fun x h ↦ (hs x h).1
  have hle := fun x h ↦ (hs x h).2.1
  obtain ⟨T, ht, htop, ho, hcl⟩ := basic_topology hk hf hx hle (fun x h ↦ (hs x h).2.2.1)
  refine satisfies4864.mpr ⟨aleph1In M, aleph1In_mem, T, ht, ?_⟩
  exact ostaszewski_properties hk hf ht htop hx hle ho hcl (fun U hu ↦
    open_dichotomy hguess hs (large_trace hs) (trans ht hu) ((ho U (trans ht hu)).mp hu))

/-- The implication from diamond holds inside each transitive model. -/
theorem diamond_witness (h : DiamondIn M) : Satisfies M sentence4864 := by
  obtain ⟨D, hd, hf, hsub, hguess⟩ := h
  refine witness_of_splitting hd hsub hguess ?_
  exact fun _ ha _ hr hrf hc hs ↦ split_blocks ha hr hrf hc hs hd hf hsub

/-- The diamond model supplies the positive half of the independence proof. -/
theorem model_of_4864 : ∃ N : CTM.{0}, Satisfies N.carrier sentence4864 := by
  obtain ⟨N, hd⟩ := exists_ctm_diamond.{0}
  exact ⟨N, diamond_witness hd⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_004

-- Source: PerfectNormal/Intersection.lean
section _Consolidated_005

/-!
# Intersections of directed families of opens

Consider an internal family of open sets in a perfectly normal compact space.
Suppose each internally countable subfamily has a strict lower bound in the
family under inclusion. Then the intersection is open. For a common point,
cover the largest open missing it by countably many opens whose closures
still miss it. The finite subfamilies suffice to find a neighbourhood
contained in the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

private theorem avoid_point {p : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hp : p ∈ X) :
    ∃ H ∈ M, H ⊆ T ∧ IsCountableIn M H ∧
      (∀ W ∈ H, ∃ V ∈ T, p ∈ V ∧ ∀ y ∈ V, y ∉ W) ∧
      ∀ U ∈ T, p ∈ U → X \ U ⊆ ZFSet.sUnion H := by
  let S := ZFSet.sep (fun W ↦ p ∉ W) T
  have hm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact (DefinablePred.const_mem (trans hx hp) 0).not
  have ho := union_open hb.1 hm (show S ⊆ T from ZFSet.sep_subset)
  have hpo : p ∉ ZFSet.sUnion S := by
    intro h
    obtain ⟨W, hw, hpw⟩ := ZFSet.mem_sUnion.mp h
    exact (ZFSet.mem_sep.mp hw).2 hpw
  obtain ⟨H, hh, hc, he, hs⟩ := shrink_one hx ht hb ho
  obtain ⟨hmH, hsub⟩ := (mem_powersetIn ht).mp hh
  refine ⟨H, hmH, hsub, hc, fun W hw ↦ ?_, fun U hu hpu x hxu ↦ ?_⟩
  · obtain ⟨V, hv, hcov, hd⟩ := hs W hw
    exact ⟨V, hv, (hcov p hp).resolve_left hpo, fun y hy hyw ↦ hd y hyw hy⟩
  · obtain ⟨hxx, hn⟩ := ZFSet.mem_sdiff.mp hxu
    obtain ⟨G, _, hgo, _, hG⟩ := hb.2.2.1 U hu
    have hex : ∃ W ∈ G, p ∉ W := by
      by_contra h
      exact (hG p hp).mpr (fun W hw ↦ of_not_not fun hpw ↦ h ⟨W, hw, hpw⟩) hpu
    obtain ⟨W, hw, hpw⟩ := hex
    apply ZFSet.mem_sUnion.mpr
    exact he x (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hgo hw, hpw⟩, (hG x hxx).mp hn W hw⟩)

private theorem finite_outside {H V : ZFSet.{0}} (ht : T ∈ M)
    (hk : CompactIn M X T false) (hh : H ∈ M) (hho : H ⊆ T)
    (hv : V ∈ T) (hcov : X \ V ⊆ ZFSet.sUnion H) :
    ∃ F ∈ nsvFinSubsetsIn M H, X \ V ⊆ ZFSet.sUnion F := by
  have hsub : insert V H ⊆ T := fun _ hu ↦ (ZFSet.mem_insert_iff.mp hu).elim
    (fun h ↦ h ▸ hv) (fun h ↦ hho h)
  have hc : Covers X (insert V H) := by
    intro x hxx
    by_cases hxv : x ∈ V
    · exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inl rfl), hxv⟩
    obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))
    exact ⟨U, ZFSet.mem_insert_iff.mpr (Or.inr hu), hxu⟩
  obtain ⟨G, hg, hgs, hgc, hfin⟩ := hk _ (insert_mem (trans ht hv) hh) ⟨hsub, hc⟩
  have hfm := inter_mem hg hh
  refine ⟨G ∩ H, (mem_nsvFinSubsetsIn hh).mpr ⟨hfm, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isFiniteIn_of_subset hfm hg (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      ((isFiniteIn_iff_exists_hasInjectionIn_omega hg).mpr hfin)⟩, ?_⟩
  intro x hxv
  obtain ⟨hxx, hnv⟩ := ZFSet.mem_sdiff.mp hxv
  obtain ⟨U, hu, hxu⟩ := hgc x hxx
  have hua := (ZFSet.mem_insert_iff.mp (hgs hu)).resolve_left (fun h ↦ hnv (h ▸ hxu))
  exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_inter.mpr ⟨hu, hua⟩, hxu⟩

private theorem common_neighbourhood {p : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hk : CompactIn M X T false)
    (ha : A ∈ M) (hao : A ⊆ T) (hd : DescendingIn M A)
    (hp : p ∈ X) (hpa : ∀ V ∈ A, p ∈ V) :
    ∃ W ∈ T, p ∈ W ∧ ∀ V ∈ A, W ⊆ V := by
  obtain ⟨H, hh, hho, hc, hdis, hcov⟩ := avoid_point hx ht hb hp
  let R (F V : ZFSet.{0}) : Prop := ∃ x ∈ X, x ∉ V ∧ ∀ U ∈ F, x ∉ U
  have hr : Definable2 M R :=
    DefinablePred.bex_const trans hx ((DefinablePred.mem nonempty 0 2).not.and
      (DefinablePred.ball trans 1 (DefinablePred.mem nonempty 1 0).not))
  let B := ZFSet.sep (fun F ↦ ∃ V ∈ A, R F V) (nsvFinSubsetsIn M H)
  have hbm : B ∈ M := by
    apply sep_mem_of_definable _ (nsvFinSubsetsIn_mem hh)
    exact DefinablePred.bex_const trans ha
      (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0))
  have hbc := isCountableIn_of_subset hbm (nsvFinSubsetsIn_mem hh) ZFSet.sep_subset
    (isCountableIn_nsvFinSubsetsIn hh hc)
  obtain ⟨C, hm, hs, hcc, hhit, _⟩ :=
    selectCountable hbm ha hbc hr (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  obtain ⟨V, hv, hlow⟩ := hd C hm hs hcc
  obtain ⟨F, hf, hfc⟩ := finite_outside ht hk hh hho (hao hv) (hcov V (hao hv) (hpa V hv))
  obtain ⟨_, hfs, hfin⟩ := (mem_nsvFinSubsetsIn hh).mp hf
  obtain ⟨W, hw, hpw, hwf⟩ := avoid_finite hb.1 hp hfin (fun U hu ↦ hdis U (hfs hu))
  refine ⟨W, hw, hpw, fun U hu x hxw ↦ ?_⟩
  by_contra hxu
  have hfb : F ∈ B := ZFSet.mem_sep.mpr ⟨hf, U, hu, x, hb.1.2.1 W hw hxw, hxu,
    fun Y hy ↦ hwf Y hy x hxw⟩
  obtain ⟨Y, hy, z, hz, hzy, hzF⟩ := hhit F hfb
  obtain ⟨Z, hZ, hzZ⟩ := ZFSet.mem_sUnion.mp
    (hfc (ZFSet.mem_sdiff.mpr ⟨hz, fun hzv ↦ hzy ((hlow Y hy).1 hzv)⟩))
  exact hzF Z hZ hzZ

/-- In this setting, the intersection of a descending family with lower bounds
for countable subfamilies is open. -/
theorem descending_intersection (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (ha : A ∈ M) (hao : A ⊆ T) (hd : DescendingIn M A) :
    ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ ∀ U ∈ A, p ∈ U := by
  let S := ZFSet.sep (fun W ↦ ∀ U ∈ A, W ⊆ U) T
  have hm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.ball_const trans ha (Delta0Pred.subset trans nonempty 1 0).toDefinable
  refine ⟨_, union_open hb.1 hm (show S ⊆ T from ZFSet.sep_subset), fun p hp ↦ ⟨?_, ?_⟩⟩
  · intro h U hu
    obtain ⟨W, hw, hpw⟩ := ZFSet.mem_sUnion.mp h
    exact (ZFSet.mem_sep.mp hw).2 U hu hpw
  · intro h
    obtain ⟨W, hw, hpw, hs⟩ := common_neighbourhood hx ht hb hk ha hao hd hp h
    exact ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, hs⟩, hpw⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_005

-- Source: PerfectNormal/Separability.lean
section _Consolidated_006

/-!
# Separability of perfectly normal compact spaces under Martin's axiom

We use the compact L-space exclusion argument of Juhász and Szentmiklóssy.
Given the descending family obtained from nonseparability, its intersection
is open. Remove all opens meeting some member only inside this intersection.
A countable subfamily suffices, so on the remaining nonempty closed set every
member is dense, while their intersection is empty. This contradicts Martin's
axiom. The argument works directly without a Hausdorff hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Under MA(ℵ₁), a family of at most ℵ₁ opens in a perfectly normal compact space
with strict lower bounds in the family for countable subfamilies cannot have open intersection. -/
theorem no_open_intersection (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (hma : MartinAxiomAleph1In M)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M))
    (hd : DescendingIn M A) {W : ZFSet.{0}} (hw : W ∈ T)
    (he : ∀ p ∈ X, p ∈ W ↔ ∀ U ∈ A, p ∈ U) : False := by
  let R (Y V : ZFSet.{0}) : Prop := ∀ p ∈ Y, p ∈ V → p ∈ W
  have hr : Definable2 M R := DefinablePred.ball trans 0
    ((DefinablePred.mem nonempty 0 2).imp (DefinablePred.mem_const (trans ht hw) 0))
  let S := ZFSet.sep (fun Y ↦ ∃ V ∈ A, R Y V) T
  have hs : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.bex_const trans ha (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0))
  have hso : S ⊆ T := ZFSet.sep_subset
  obtain ⟨B, hm, hbs, hc, hcover⟩ := compact_subfamily hx ht hb hk hs hso
  obtain ⟨C, hcm, hca, hcc, hhit, _⟩ :=
    selectCountable hm ha hc hr (fun _ hy ↦ (ZFSet.mem_sep.mp (hbs hy)).2)
  obtain ⟨V, hv, hlow⟩ := hd C hcm hca hcc
  have hpiece : ∀ p ∈ ZFSet.sUnion S, p ∈ V → p ∈ W := by
    intro p hp hpv
    obtain ⟨Y, hy, hpy⟩ := ZFSet.mem_sUnion.mp (hcover hp)
    obtain ⟨Z, hz, hr'⟩ := hhit Y hy
    exact hr' p hpy ((hlow Z hz).1 hpv)
  have hne : ∃ p ∈ X, p ∉ ZFSet.sUnion S := by
    have hvM := trans ha hv
    have hsub : ({V} : ZFSet.{0}) ⊆ A := fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hv
    obtain ⟨U, hu, hu'⟩ := hd _ (singleton_mem hvM) hsub (isCountableIn_singleton hvM)
    obtain ⟨p, hpv, hpu⟩ := (hu' V (ZFSet.mem_singleton.mpr rfl)).2
    have hpx := hb.1.2.1 V (hao hv) hpv
    exact ⟨p, hpx, fun hp ↦ hpu ((he p hpx).mp (hpiece p hp hpv) U hu)⟩
  have hdense : ∀ U ∈ A, ∀ Y ∈ T, (∃ p ∈ Y, p ∉ ZFSet.sUnion S) →
      ∃ p ∈ Y, p ∉ ZFSet.sUnion S ∧ p ∈ U := by
    rintro U hu Y hy ⟨p, hpy, hps⟩
    have hsub : insert U {V} ⊆ A := by
      intro Z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hu
      · exact (ZFSet.mem_singleton.mp hz) ▸ hv
    have hum := trans ha hu
    have hvm := trans ha hv
    obtain ⟨Z, hz, hZ⟩ := hd _ (insert_mem hum (singleton_mem hvm)) hsub
      (isCountableIn_insert hum (singleton_mem hvm) (isCountableIn_singleton hvm))
    have hzu := (hZ U (ZFSet.mem_insert_iff.mpr (Or.inl rfl))).1
    have hzv := (hZ V (ZFSet.mem_insert_iff.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)))).1
    by_contra h
    apply hps
    refine ZFSet.mem_sUnion.mpr ⟨Y, ZFSet.mem_sep.mpr ⟨hy, Z, hz, fun q hqy hqz ↦ ?_⟩, hpy⟩
    exact hpiece q (of_not_not fun hq ↦ h ⟨q, hqy, hq, hzu hqz⟩) (hzv hqz)
  obtain ⟨p, hp, hps, hpa⟩ := martin_intersection hx ht hb hk hma (union_open hb.1 hs hso)
    hne ha hao hi hdense
  exact hps (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, V, hv, fun _ h _ ↦ h⟩,
    (he p hp).mpr hpa⟩)

/-- The model's compact perfectly normal spaces are separable under MA(ℵ₁). -/
theorem separable_of_ma (hma : MartinAxiomAleph1In M) (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hk : CompactIn M X T false) : SeparableIn M X T := by
  by_contra hn
  obtain ⟨A, ha, hao, hi, hd⟩ := descending_opens hx ht hb.1 hn
  obtain ⟨W, hw, he⟩ := descending_intersection hx ht hb hk ha hao hd
  exact no_open_intersection hx ht hb hk hma ha hao hi hd hw he

/-- The Solovay–Tennenbaum model excludes both types of perfectly normal space. -/
theorem model4_joint :
    ∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829 := by
  obtain ⟨N, hma, _, hn⟩ := model4_refutes_4864
  refine ⟨N, hn, ?_⟩
  rw [satisfies4829]
  rintro ⟨X, hx, T, ht, hb, hk, hns⟩
  exact hns (separable_of_ma hma hx ht hb hk)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_006
