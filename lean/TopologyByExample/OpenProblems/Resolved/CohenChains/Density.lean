/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenChains.Syntax
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Density
import all TopologyByExample.OpenProblems.Resolved.CohenCompacta.Density
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import Mathlib.Data.Set.Finite.Lattice

/-!
# Simultaneous splitting by a Cohen row

Pick a sufficiently late point of a finite intersection. The original condition
has not assigned the requested bit there. Adjoining membership witnesses for
each of the names preserves this freedom, so either bit can still be written.

This file adapts the Cohen compacta arguments written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenMeets

open TransitiveModel SmallSplitting

open CohenSymmetry (meets_of_cofinal)

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {κ i m n b p D : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Membership witnesses for a single name at a condition. -/
def ReadsAt (F n p : ZFSet.{u}) : Prop :=
  ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, u ⊆ p

/-- A condition places a specified bit at a point in the intersection. -/
def Painted (w m i b D p : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, m ∈ n ∧ Entry p i n b ∧ ∀ F ∈ D, ReadsAt F n p

open PureDelta0 in
private theorem painted_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Painted (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) :=
  bex 0 ((mem 2 0).and ((entry_def 6 3 0 4).and
    (ball 5 (bex_ran 0 ((pair_mem 2 0 1).and (bex 0 (subset 0 9)))))))

private theorem painted_definable (hm : m ∈ M) (hi : i ∈ M) (hb : b ∈ M) (hd : D ∈ M) :
    Definable1 M (Painted ZFSet.omega m i b D) :=
  ((((painted_def.toDefinablePred.spec omega_mem).spec hm).spec hi).spec hb).spec hd

variable (hk : κ ∈ M) (hG : IsGeneric (cohenPoset M κ hk) G)

include hG in
private theorem add_witnesses {s : Set ZFSet.{u}} (hs : s.Finite)
    (hp : p ∈ G) (hf : ZFSet.pair i n ∉ dom p) (hn : n ∈ ZFSet.omega)
    (hh : ∀ F ∈ s, Hit F (genericSet (cohenPoset M κ hk) G) n)
    (hc : ∀ F ∈ s, Clean ZFSet.omega F ZFSet.omega i) :
    ∃ r ∈ G, p ⊆ r ∧ ZFSet.pair i n ∉ dom r ∧ ∀ F ∈ s, ReadsAt F n r := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, fun _ h ↦ h, hf, by simp⟩
  | @insert F s _ _ ih =>
    have hsub := Set.subset_insert F s
    obtain ⟨r, hr, hpr, hfr, hrd⟩ :=
      ih (fun _ h ↦ hh _ (hsub h)) (fun _ h ↦ hc _ (hsub h))
    have hF := Set.mem_insert F s
    obtain ⟨A, ha, hna, u, hu, hug⟩ := hh _ hF
    refine ⟨r ∪ u, union_in hk hG hr ((mem_genericSet hG.subset).mp hug),
      fun _ hz ↦ ZFSet.mem_union.mpr (.inl (hpr hz)), ?_, ?_⟩
    · intro h
      obtain ⟨b, hb⟩ := mem_dom.mp h
      rcases ZFSet.mem_union.mp hb with h | h
      · exact hfr (mem_dom.mpr ⟨b, h⟩)
      exact hc _ hF n hn A ha hna u hu n hn b (mem_ran.mpr ⟨_, h⟩) h
    · rintro J (rfl | hJ)
      · exact ⟨_, ha, hna, _, hu, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩
      obtain ⟨B, hb, hnb, v, hv, hvr⟩ := hrd J hJ
      exact ⟨_, hb, hnb, _, hv, fun _ hx ↦ ZFSet.mem_union.mpr (.inl (hvr hx))⟩

include hG

private theorem colour (hi : i ∈ κ) (hb : b ∈ zfNat 2) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M) (hfin : {F | F ∈ D}.Finite)
    (hc : ∀ F ∈ D, Clean ZFSet.omega F ZFSet.omega i)
    (ht : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      ∀ F ∈ D, Hit F (genericSet (cohenPoset M κ hk) G) n) :
    ∃ p ∈ G, Painted ZFSet.omega m i b D p := by
  have hbm := trans (trans (M := M) omega_mem (zfNat_mem_omega 2)) hb
  refine meets_of_cofinal hG (painted_definable (trans omega_mem hm) (trans hk hi) hbm hd) ?_
  intro p hp
  obtain ⟨n, hn, hmn, hh, hf⟩ := fresh hk (hG.subset hp) hm ht i
  obtain ⟨r, hr, hpr, hfr, hrw⟩ := add_witnesses hk hG hfin hp hf hn hh hc
  obtain ⟨q, hq, hrq, hbit⟩ := write hk (hG.subset hr) hi hn hb hfr
  refine ⟨q, hq, (cohenPoset_le_iff hk).mpr ⟨hq, hG.subset hp,
    fun _ hz ↦ hrq (hpr hz)⟩, n, hn, hmn, hbit, fun F hF ↦ ?_⟩
  obtain ⟨A, ha, hna, u, hu, hur⟩ := hrw F hF
  exact ⟨_, ha, hna, _, hu, fun _ hz ↦ hrq (hur hz)⟩

/-- Every fresh row splits every infinite intersection of finitely many nice names. -/
theorem meets_extension (T : Set ZFSet.{u}) :
    Meets T ZFSet.omega ∅ κ (funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hk)))
      (genericSet (cohenPoset M κ hk) G) := by
  let P := cohenPoset M κ hk
  intro D _ hf hs i hi hc ht m hm
  have hfin := (finiteAt_iff.mp hf).finite
  have hd := mem_of_mem_finSubsetsIn (funsIn_mem (M := M) omega_mem (antichainsIn_mem P))
    (mem_finSubsetsIn_of_finite (funsIn_mem omega_mem (antichainsIn_mem P)) hfin hs)
  have he (b : ZFSet.{u}) (hb : b ∈ zfNat 2) :
      ∃ n ∈ ZFSet.omega, m ∈ n ∧ (∀ F ∈ D, Hit F (genericSet P G) n) ∧
        Paint (genericSet P G) i n b := by
    obtain ⟨p, hp, n, hn, hmn, hbit, hh⟩ := colour hk hG hi hb hm hd hfin hc ht
    refine ⟨n, hn, hmn, fun F hF ↦ ?_, p, (mem_genericSet hG.subset).mpr hp, hbit⟩
    obtain ⟨_, _, ha, _, hu, hsub⟩ := hh F hF
    exact hit_below hk hG hp ((mem_funsIn omega_mem (antichainsIn_mem P)).mp (hs hF)).2
      hn ha hu hsub
  refine ⟨he _ (zfNat_mem_iff.mpr (show 0 < 2 by decide)), ?_⟩
  obtain ⟨n, hn, hmn, ha, p, hp, hb⟩ := he _ (zfNat_mem_iff.mpr (show 1 < 2 by decide))
  refine ⟨n, hn, hmn, ha, ?_⟩
  rintro ⟨q, hq, hz⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((mem_genericSet hG.subset).mp hp)
    ((mem_genericSet hG.subset).mp hq)
  exact zfNat_ne_of_ne (show 1 ≠ 0 by decide)
    (CohenSymmetry.compatible_bits hk (p := p) (q := q) ⟨r, hG.subset hr, hrp, hrq⟩ hb hz)

end TopologyByExample.Forcing.CohenMeets
