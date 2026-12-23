/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverAlternation.Iteration
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.RandomGuess.PowerName
import TopologyByExample.Forcing.RandomGuess.System

/-!
# A large regular cardinal for all stages of an iteration

The iterated power sets of a set of the ground model in a generic extension have names which are
given by iterated power sets in the ground model. So for each iteration there is a regular cardinal
which stays regular at all stages, and which is larger than the iterated power sets of a given set
in the sense of all stages. We apply this to the alternation of Laver forcing with splitting posets
and Souslin trees, whose iterands all consist of subsets of one set of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionForcing RandomGuess LaverAlternation CreatureModel
open ProperIteration BoundedQSet

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {A E B : ZFSet.{u}}

/-! ### Names of iterated power sets -/

/-- The names of the elements of the iterated power sets of `A`. -/
private noncomputable def powNames (M : CTM.{u}) (o B A : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => checks o A
  | n + 1 => powersetIn M.carrier (ZFSet.prod (powNames M o B A n) B)

/-- The iterated power sets. -/
private noncomputable def pow (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) :
    ℕ → ZFSet.{u}
  | 0 => A
  | n + 1 => powersetIn V (pow V A n)

private theorem powNames_mem {o : ZFSet.{u}} (ho : o ∈ M.carrier) (hB : B ∈ M.carrier)
    (hA : A ∈ M.carrier) (n : ℕ) : powNames M o B A n ∈ M.carrier := by
  induction n with
  | zero => exact checks_mem ho hA
  | succ n ih => exact powersetIn_mem (prod_mem ih hB)

/-- The names for a smaller poset are names for a larger one. -/
private theorem powNames_mono {o B' : ZFSet.{u}} (ho : o ∈ M.carrier) (hB : B ∈ M.carrier)
    (hB' : B' ∈ M.carrier) (hA : A ∈ M.carrier) (h : B ⊆ B') (n : ℕ) :
    powNames M o B A n ⊆ powNames M o B' A n := by
  induction n with
  | zero => exact fun _ h ↦ h
  | succ n ih =>
    intro x hx
    obtain ⟨hx, hs⟩ := (mem_powersetIn (prod_mem (powNames_mem ho hB hA n) hB)).mp hx
    refine (mem_powersetIn (prod_mem (powNames_mem ho hB' hA n) hB')).mpr ⟨hx, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ih ha, h hb⟩

private theorem mem_val_prod (hG : IsGeneric P G) {x : ZFSet.{u}} :
    x ∈ val G (ZFSet.prod E {P.one}) ↔ ∃ σ ∈ E, x = val G σ := by
  rw [mem_val]
  constructor
  · rintro ⟨σ, p, h, -, rfl⟩
    exact ⟨σ, (ZFSet.pair_mem_prod.mp h).1, rfl⟩
  · rintro ⟨σ, hσ, rfl⟩
    exact ⟨σ, P.one, ZFSet.pair_mem_prod.mpr ⟨hσ, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, rfl⟩

private theorem isName_prod (hE : ∀ σ ∈ E, IsName P.P σ) : IsName P.P (ZFSet.prod E {P.one}) :=
  isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ho
    exact ⟨σ, _, rfl, P.one_mem_P, hE σ hσ⟩

/-- **A name of the power set of a set with a given set of names.** -/
private theorem val_power (hG : IsGeneric P G) (hE : E ∈ M.carrier) (hEn : ∀ σ ∈ E, IsName P.P σ) :
    val G (ZFSet.prod (powersetIn M.carrier (ZFSet.prod E P.P)) {P.one}) =
      powersetIn (M.extend P hG).carrier (val G (ZFSet.prod E {P.one})) := by
  have h1 := P.one_mem
  have hEP := prod_mem hE P.P_mem
  have hY : val G (ZFSet.prod E {P.one}) ∈ (M.extend P hG).carrier :=
    ⟨_, prod_mem hE (singleton_mem h1), isName_prod hEn, rfl⟩
  ext y
  rw [mem_val_prod hG, mem_powersetIn hY]
  constructor
  · rintro ⟨ν, hν, rfl⟩
    obtain ⟨hν, hνs⟩ := (mem_powersetIn hEP).mp hν
    have hn : IsName P.P ν := isName_iff.mpr fun z hz ↦ by
      obtain ⟨σ, hσ, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hνs hz)
      exact ⟨_, p, rfl, hp, hEn σ hσ⟩
    refine ⟨⟨ν, hν, hn, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨σ, p, h, -, rfl⟩ := mem_val.mp hx
    exact (mem_val_prod hG).mpr ⟨σ, (ZFSet.pair_mem_prod.mp (hνs h)).1, rfl⟩
  · rintro ⟨⟨τ, hτ, hn, rfl⟩, hs⟩
    have hd := definable3_forcesMem P
    have ht {σ : ZFSet.{u}} (hσ : σ ∈ E) : val G σ ∈ val G τ ↔ ∃ p ∈ G, ForcesMem P p σ τ :=
      truth_mem hG (trans hE hσ) hτ (hEn σ hσ) hn
    refine ⟨ZFSet.pairSep (fun e p ↦ ForcesMem P p e τ) E P.P,
      (mem_powersetIn hEP).mpr ⟨pairSep_mem (by zfdef [hd]) hE P.P_mem, fun z hz ↦ ?_⟩, ?_⟩
    · obtain ⟨e, he, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨he, hp⟩
    · ext x
      refine Iff.trans ⟨fun hx ↦ ?_, ?_⟩ mem_val.symm
      · obtain ⟨σ, hσ, rfl⟩ := (mem_val_prod hG).mp (hs hx)
        obtain ⟨p, hp, h⟩ := (ht hσ).mp hx
        exact ⟨_, p, pair_mem_pairSep.mpr ⟨hσ, hG.subset hp, h⟩, hp, rfl⟩
      · rintro ⟨e, p, h, hp, rfl⟩
        obtain ⟨he, -, h⟩ := pair_mem_pairSep.mp h
        exact (ht he).mpr ⟨p, hp, h⟩

/-- The names give the iterated power sets. -/
private theorem val_powNames (hG : IsGeneric P G) (hA : A ∈ M.carrier) (n : ℕ) :
    (∀ σ ∈ powNames M P.one P.P A n, IsName P.P σ) ∧
      val G (ZFSet.prod (powNames M P.one P.P A n) {P.one}) = pow (M.extend P hG).carrier A n := by
  induction n with
  | zero =>
    have hn : ∀ σ ∈ checks P.one A, IsName P.P σ := fun σ hσ ↦ by
      obtain ⟨x, -, rfl⟩ := mem_checks.mp hσ
      exact isName_check P.one_mem_P x
    refine ⟨hn, ZFSet.ext fun x ↦ (mem_val_prod hG).trans ⟨?_, fun hx ↦ ?_⟩⟩
    · rintro ⟨_, hσ, rfl⟩
      obtain ⟨x, hx, rfl⟩ := mem_checks.mp hσ
      rwa [val_check hG.one_mem]
    · exact ⟨_, mem_checks.mpr ⟨x, hx, rfl⟩, (val_check hG.one_mem x).symm⟩
  | succ n ih =>
    have hE := powNames_mem (B := P.P) P.one_mem P.P_mem hA n
    refine ⟨fun σ hσ ↦ isName_iff.mpr fun z hz ↦ ?_, ?_⟩
    · obtain ⟨τ, hτ, p, hp, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_powersetIn (prod_mem hE P.P_mem)).mp hσ).2 hz)
      exact ⟨_, p, rfl, hp, ih.1 τ hτ⟩
    · exact (val_power hG hE ih.1).trans (congrArg _ ih.2)

/-- **A regular cardinal above iterated power sets at all stages.** For each iteration, for sets
`A` and `x` of the ground model there is a regular cardinal `l > ℵ₁` which stays regular at all
stages, such that `x` belongs to `H(l)`, and such that at all stages the third power set of `A`
belongs to `H(l)`. -/
theorem exists_large_power {κ x : ZFSet.{u}} (S : CSIterSpec M κ) (hA : A ∈ M.carrier)
    (hx : x ∈ M.carrier) : ∃ l ∈ M.carrier, IsRegularCardinalIn M.carrier l ∧
      aleph1In M.carrier ∈ l ∧ x ∈ heredCardLtIn M.carrier l ∧
        ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
          IsRegularCardinalIn (M.extend _ hG).carrier l ∧
            powersetIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier
              (powersetIn (M.extend _ hG).carrier A)) ∈
                heredCardLtIn (M.extend _ hG).carrier l := by
  have hκ := ZFSet.mem_insert κ κ
  have hPκ := (csIterPoset M S hκ).P_mem
  have h0 := empty_mem M.carrier
  have hE := powNames_mem h0 hPκ hA 3
  obtain ⟨l, hl, hr, h1, hH⟩ := exists_regular_uncountable_cardinal_with (M := M.carrier)
    (insert_mem hx (insert_mem hE (singleton_mem hPκ)))
  have hHt := heredCardLtIn_isTransitive hl hr.1
  have hω : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  refine ⟨l, hl, hr, h1, hHt.mem_trans (ZFSet.mem_insert _ _) hH, fun β hβ G hG ↦ ?_⟩
  have hsub : (csIterPoset M S hβ).P ⊆ (csIterPoset M S hκ).P :=
    csIterP_mono S (csIter_mem_M S hβ) (csIter_mem_M S hκ) (csIter_subset_kappa S hβ)
  have hP := (csIterPoset M S hβ).P_mem
  have hPl : (csIterPoset M S hβ).P ∈ heredCardLtIn M.carrier l :=
    subset_mem_heredCardLtIn_of_mem hl hr.1 hP (hHt.mem_trans (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) hH) hsub
  refine ⟨isRegularCardinalIn_of_mem_heredCardLtIn M _ hl hr hω hPl hG, ?_⟩
  have ho : (csIterPoset M S hβ).one = ∅ := rfl
  obtain ⟨hn, hv⟩ := val_powNames hG hA 3
  change pow (M.extend _ hG).carrier A 3 ∈ _
  rw [← hv]
  refine val_mem_heredCardLtIn M _ hl hr hω hPl hG (prod_mem_heredCardLtIn hl hr hω ?_ ?_)
    (isName_prod hn)
  · refine subset_mem_heredCardLtIn_of_mem hl hr.1
      (powNames_mem (csIterPoset M S hβ).one_mem hP hA 3)
      (hHt.mem_trans (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)) hH) ?_
    rw [ho]
    exact powNames_mono h0 hP hPκ hA hsub 3
  · rw [ho]
    exact singleton_mem_heredCardLtIn hl hr hω (empty_mem_heredCardLtIn hl hr.1 hω)

/-! ### The iterands of the alternation -/

/-- A set of the ground model which contains all elements of conditions of the iterands. -/
private noncomputable def base (F : SplittingPoset M) : ZFSet.{u} :=
  (finSeqs ZFSet.omega ∪ F.E.X) ∪ ZFSet.prod (aleph1In M.carrier) (zfNat 2)

/-- The conditions of all iterands are subsets of one set. -/
private theorem subset_base {F : SplittingPoset M} {N : CTM.{u}} {hN : M.carrier ⊆ N.carrier}
    {Q : ForcingPoset N.carrier} (h1 : aleph1In N.carrier = aleph1In M.carrier)
    (h : IsIterand F N hN Q) {p : ZFSet.{u}} (hp : p ∈ Q.P) : p ⊆ base F := by
  intro z hz
  rcases h with rfl | ⟨hd, hg, rfl⟩ | ⟨hT, hS, rfl⟩ | rfl
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl ((mem_laverP.mp hp).2.1 hz))))
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inr (F.E.poset_subset N.carrier hN hd hg p hp hz))))
  · obtain ⟨α, hα, hf⟩ := hS.1 p hp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
      ⟨h1 ▸ isOrdinal_aleph1In.isTransitive.mem_trans ha hα, hb⟩))
  · obtain rfl := ZFSet.mem_singleton.mp hp
    exact (ZFSet.notMem_empty _ hz).elim

/-- **A large regular cardinal for the alternation.** It stays regular at all stages, a given set
`x` of the ground model belongs to `H(l)`, and at all stages the second power sets of all possible
iterands belong to `H(l)`. -/
theorem exists_large {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
    (hS : IsAlternation F S) {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    ∃ l ∈ M.carrier, IsRegularCardinalIn M.carrier l ∧ aleph1In M.carrier ∈ l ∧
      x ∈ heredCardLtIn M.carrier l ∧
        ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
          (hG : IsGeneric (csIterPoset M S hβ) G), IsRegularCardinalIn (M.extend _ hG).carrier l ∧
            ∀ Q, IsIterand F (M.extend _ hG) (subset_genericExtension _ hG.one_mem) Q →
              powersetIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier Q.P) ∈
                heredCardLtIn (M.extend _ hG).carrier l := by
  have hA : base F ∈ M.carrier := union_mem (union_mem (finSeqs_mem_of_mem omega_mem) F.E.X_mem)
    (prod_mem aleph1In_mem (trans omega_mem (zfNat_mem_omega 2)))
  obtain ⟨l, hl, hr, h1, hxl, h⟩ := exists_large_power S hA hx
  refine ⟨l, hl, hr, h1, hxl, fun β hβ G hG ↦ ⟨(h β hβ G hG).1, fun Q hQ ↦ ?_⟩⟩
  have hprop := hS.allPic.proper
  have hω₁ := proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)) hG
  obtain ⟨h2, h3⟩ := h β hβ G hG
  have hAG : base F ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hA
  have hlG : l ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hl
  have hpA := powersetIn_mem hAG
  have hQ1 := Q.P_mem
  have hQ2 := powersetIn_mem hQ1
  refine subset_mem_heredCardLtIn_of_mem hlG h2.1 (powersetIn_mem hQ2) h3 fun Y hY ↦ ?_
  obtain ⟨hY, hYs⟩ := (mem_powersetIn hQ2).mp hY
  refine (mem_powersetIn (powersetIn_mem hpA)).mpr ⟨hY, fun X hX ↦ ?_⟩
  obtain ⟨hX, hXs⟩ := (mem_powersetIn hQ1).mp (hYs hX)
  exact (mem_powersetIn hpA).mpr ⟨hX, fun p hp ↦
    (mem_powersetIn hAG).mpr ⟨trans hQ1 (hXs hp), subset_base hω₁ hQ (hXs hp)⟩⟩

end TopologyByExample.Forcing.SuppliedRates
