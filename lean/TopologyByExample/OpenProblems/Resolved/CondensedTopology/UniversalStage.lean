/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.Square.Density
import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.Cardinals.Countable

/-!
# Reflection of a family of reals to intermediate stages

In a finite-support iteration of length ω₂ over CH, the trace of any family
of reals in the final model on the reals of an intermediate model belongs to
that model for all stages of uncountable cofinality in a fixed club. Number the names
for reals, then take a nice name for the set of numbers giving members of the
family. The supports of the antichains in this last name determine a second
closure test alongside the test used in the enumeration of real names.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Book MillerReflect OCAZFC PartitionForcing
  TopologyByExample.TrivialAutomorphisms TopologyByExample.IndependentSplitting

section Closure

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every closure test holds throughout a club from the model. -/
theorem club_closedFor (hP : ClosureTest V P) :
    ∃ C ∈ V, IsClubInAt (aleph2In V) C ∧ ∀ α ∈ C, ClosedFor P α := by
  obtain ⟨C, hC, hCclub, hc⟩ := exists_club_closed_at aleph2In_mem
    ⟨aleph2_regular, omega_mem_aleph2⟩ hP.definable fun i hi ↦ by
      obtain ⟨j, hj, -, hp⟩ := hP.cofinal i hi
      exact ⟨j, hj, hp⟩
  refine ⟨C, hC, hCclub, fun α hα β hβ ↦ ?_⟩
  have hα2 := hCclub.1 hα
  have ho := isOrdinal_aleph2In.mem hα2
  obtain ⟨γ, hγ, hβγ, -⟩ := (hc α hα).2 β hβ
  obtain ⟨δ, hδ, -, η, hη, hp⟩ := (hc α hα).2 γ hγ
  have hηα := ho.mem_trans hη hδ
  exact ⟨γ, hγ, hβγ, hP.mono γ (isOrdinal_aleph2In.mem_trans hγ hα2) η
    (isOrdinal_aleph2In.mem_trans hηα hα2) α hα2 hηα hp⟩

private def supportsBelow (τ i γ : ZFSet.{u}) : Prop := ∀ t ∈ apply τ i, dom t ⊆ γ

private theorem supportsBelow_test {τ : ZFSet.{u}} (hτ : τ ∈ ocaNames V (aleph2In V)) :
    ClosureTest V (fun x y ↦ ∀ i ∈ x, ∃ γ ∈ y, supportsBelow τ i γ) := by
  have h2 := aleph2In_mem (M := V)
  obtain ⟨hτV, hτf⟩ := (mem_ocaNames h2).mp hτ
  refine ClosureTest.of_bound (by unfold supportsBelow; zfdef) fun i hi ↦ ?_
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn (fsDomain_mem h2)).mp (apply_mem_codomain hτf hi)
  obtain ⟨γ, hγ, h⟩ := regular_bound h2 aleph2_regular omega_mem_aleph2 hv hc
    (P := fun t γ ↦ dom t ⊆ γ) (by zfdef) fun t ht ↦ by
      obtain ⟨htV, -, -, hf⟩ := (mem_fsDomain h2).mp (hs ht)
      have hd := dom_mem htV
      exact exists_bound_of_hasInjectionIn_aleph1_aleph2 hd
        (((mem_fsDomain_iff_dom_subset h2 h2 (fun _ h ↦ h)).mp (hs ht)).2)
        (hasInjectionIn_trans hd omega_mem aleph1In_mem (isCountableIn_of_isFiniteIn hd hf)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact ⟨γ, hγ, fun t ht ↦ let ⟨δ, hδ, h'⟩ := h t ht
    fun _ hx ↦ (isOrdinal_aleph2In.mem hγ).mem_trans (h' hx) hδ⟩

end Closure

section Stage

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E α W i τ : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

include hG in
/-- At stages closed under the supports of the antichains in a nice name for
a set of ordinals, its initial segment is computed by the restricted generic. -/
private theorem value_at_stage (hα : α ∈ aleph2In M.carrier)
    (hτ : τ ∈ ocaNames M.carrier (aleph2In M.carrier))
    (hc : ClosedFor (fun x y ↦ ∀ i ∈ x, ∃ γ ∈ y, supportsBelow τ i γ) α)
    (hv : nameValue (aleph2In M.carrier) τ (gs (G := G) B.index_top) = W)
    (hi : i ∈ α) :
    (∃ t ∈ apply τ i, t ∈ gs (G := G) (B.index_lt hα)) ↔ i ∈ W := by
  have h2 := aleph2In_mem (M := M.carrier)
  have hs := B.index_subset (B.index_lt hα)
  have hi2 := hs hi
  rw [← hv, mem_ocaVal, and_iff_right hi2]
  obtain ⟨x, -, hix, hc⟩ := hc i hi
  obtain ⟨γ, hγ, hg⟩ := hc i hix
  refine exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  have htop := ((mem_cntSubsetsIn (fsDomain_mem h2)).mp
    (apply_mem_codomain ((mem_ocaNames h2).mp hτ).2 hi2)).2.1 ht
  have hstage := (mem_fsDomain_iff_dom_subset (trans h2 hα) h2 hs).mpr
    ⟨htop, fun _ hx ↦ (isOrdinal_aleph2In.mem hα).mem_trans (hg t ht hx) hγ⟩
  rw [mem_gs hG, mem_gs hG]
  exact (and_iff_left hstage).trans (and_iff_left htop).symm

private def codes (κ D f E s i X : ZFSet.{u}) : Prop :=
  ∀ p ∈ D, p ∈ X ↔ ∃ n ∈ ZFSet.omega, ZFSet.pair p n ∈ f ∧ (i ∈ κ ∧ n ∈ realAt E s i)

variable (hE : RealNames M.carrier E)

include hE in
private theorem codes_definable {δ D f : ZFSet.{u}} (hδ : B.Index δ)
    (hD : D ∈ M.carrier) (hf : f ∈ M.carrier) :
    Definable2 (St hG hδ) (codes (aleph2In M.carrier) D f E (gs (G := G) hδ)) := by
  have hD' := ground_subset hG hδ hD
  have hf' := ground_subset hG hδ hf
  have hd := hE.definable (ground_subset hG hδ) (gs_mem hG hδ)
  unfold codes
  zfdef [hd]

include hE in
private theorem exists_code_stage {D f X : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hb : CountablyBounded M.carrier α) (hc : ClosedFor (RealClosed M.carrier E) α)
    (hf : f ∈ M.carrier) (hin : IsInjection D ZFSet.omega f)
    (hX : X ∈ St hG (B.index_lt hα)) (hXs : X ⊆ D) :
    ∃ i ∈ α, codes (aleph2In M.carrier) D f E (gs (G := G) (B.index_lt hα)) i X := by
  have hf' := ground_subset hG (B.index_lt hα) hf
  have hY : ZFSet.sep (fun n ↦ ∃ p ∈ X, ZFSet.pair p n ∈ f) ZFSet.omega ∈
      St hG (B.index_lt hα) := sep_mem_of_definable (by zfdef) omega_mem
  obtain ⟨i, hi, he⟩ := hE.exists_realAt_stage hG hα hb hc hY ZFSet.sep_subset
  refine ⟨i, hi, fun p hp ↦ ?_⟩
  rw [he]
  constructor
  · intro hx
    have hpn := (pair_mem_iff_eq_apply hin.1 hp).mpr rfl
    have hn := apply_mem_codomain hin.1 hp
    exact ⟨_, hn, hpn, B.index_subset (B.index_lt hα) hi, ZFSet.mem_sep.mpr ⟨hn, p, hx, hpn⟩⟩
  · rintro ⟨n, hn, hpn, -, hy⟩
    obtain ⟨-, q, hq, hqn⟩ := ZFSet.mem_sep.mp hy
    exact (hin.2 q (hXs hq) p hp n hn hqn hpn) ▸ hq

include hE hG in
private theorem codes_stage_iff {D f X : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hc : ClosedFor (RealClosed M.carrier E) α) (hi : i ∈ α) :
    codes (aleph2In M.carrier) D f E (gs (G := G) (B.index_lt hα)) i X ↔
      codes (aleph2In M.carrier) D f E (gs (G := G) B.index_top) i X := by
  unfold codes
  rw [hE.realAt_stage hG hα hc hi]

private theorem eq_of_codes {κ D f E s X Y : ZFSet.{u}} (hX : X ⊆ D) (hY : Y ⊆ D)
    (hx : codes κ D f E s i X) (hy : codes κ D f E s i Y) : X = Y :=
  ZFSet.ext fun p ↦ ⟨fun hp ↦ (hy p (hX hp)).mpr ((hx p (hX hp)).mp hp),
    fun hp ↦ (hx p (hY hp)).mpr ((hy p (hY hp)).mp hp)⟩

/-- A family of subsets of any countable ground-model set has an internal
trace at stages of uncountable cofinality closed under a suitable test. -/
theorem exists_trace_test (hCH : CHIn M.carrier) {A D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (hDc : IsCountableIn M.carrier D) (hA : A ∈ St hG B.index_top) (hAs : ∀ X ∈ A, X ⊆ D) :
    ∃ P, ClosureTest M.carrier P ∧
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α →
        ClosedFor P α → A ∩ powersetIn (St hG (B.index_lt hα)) D ∈ St hG (B.index_lt hα) := by
  obtain ⟨f, hf, hin⟩ := hDc
  obtain ⟨E, hE⟩ := exists_realNames_of_ch hCH
  have h2 := aleph2In_mem (M := M.carrier)
  let W := ZFSet.sep (fun i ↦ ∃ X ∈ A,
    codes (aleph2In M.carrier) D f E (gs (G := G) B.index_top) i X) (aleph2In M.carrier)
  have hd := codes_definable hG hE B.index_top hD hf
  have hW : W ∈ St hG B.index_top :=
    sep_mem_of_definable (by zfdef [hd]) (ground_subset hG B.index_top h2)
  obtain ⟨τ, hτ, -, hv⟩ := exists_ocaNames_stage (hBookM := B.mem) (hBookFunc := B.func)
    B.index_top (fun _ h ↦ h) (res_gen hG B.index_top) h2 hW ZFSet.sep_subset
  refine ⟨_, (hE.closureTest hCH).and (supportsBelow_test hτ), fun α hα hb hc ↦ ?_⟩
  have hcl := ClosedFor.mono hc (Q := RealClosed M.carrier E) fun _ _ h ↦ h.1
  have hs := ground_subset hG (B.index_lt hα)
  have hτα := hs ((mem_ocaNames h2).mp hτ).1
  have hαM := hs (trans h2 hα)
  have hg := gs_mem hG (B.index_lt hα)
  have hda := codes_definable hG hE (B.index_lt hα) hD hf
  have hT : ZFSet.sep (fun X ↦ ∃ i ∈ α,
      (∃ t ∈ apply τ i, t ∈ gs (G := G) (B.index_lt hα)) ∧
        codes (aleph2In M.carrier) D f E (gs (G := G) (B.index_lt hα)) i X)
      (powersetIn (St hG (B.index_lt hα)) D) ∈ St hG (B.index_lt hα) :=
    sep_mem_of_definable (by zfdef [hda]) (powersetIn_mem (hs hD))
  have hh {j} (hj : j ∈ α) :=
    value_at_stage hG hα hτ (ClosedFor.mono hc fun _ _ h ↦ h.2) hv hj
  convert hT using 1
  ext X
  rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
  refine and_congr_right fun hX ↦ ?_
  obtain ⟨hXM, hXs⟩ := (mem_powersetIn (hs hD)).mp hX
  constructor
  · intro hx
    obtain ⟨i, hi, hc⟩ := exists_code_stage hG hE hα hb hcl hf hin hXM hXs
    exact ⟨i, hi, (hh hi).mpr (ZFSet.mem_sep.mpr ⟨B.index_subset (B.index_lt hα) hi, X, hx,
      (codes_stage_iff hG hE hα hcl hi).mp hc⟩), hc⟩
  · rintro ⟨i, hi, ht, hc⟩
    obtain ⟨-, Y, hy, hc'⟩ := ZFSet.mem_sep.mp ((hh hi).mp ht)
    exact eq_of_codes (hAs Y hy) hXs hc' ((codes_stage_iff hG hE hα hcl hi).mp hc) ▸ hy

/-- Good stages of uncountable cofinality include a ground-model set
stationary in the extension. -/
theorem stationary_closedFor {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ClosureTest M.carrier P) :
    ∃ S ∈ M.carrier, IsStationaryInAt (St hG B.index_top) (aleph2In M.carrier) S ∧
      ∀ α ∈ S, CountablyBounded M.carrier α ∧ ClosedFor P α := by
  obtain ⟨C, hC, hc, h⟩ := club_closedFor hP
  have hκ := aleph2In_mem (M := M.carrier)
  have hr : IsRegularUncountableIn M.carrier (aleph2In M.carrier) :=
    ⟨aleph2_regular, omega_mem_aleph2⟩
  refine ⟨_, sep_mem_of_definable definable1_countablyBounded hC,
    ⟨fun _ hx ↦ hc.1 (ZFSet.mem_sep.mp hx).1, fun D hD hd ↦ ?_⟩,
    fun α hα ↦ ⟨(ZFSet.mem_sep.mp hα).2, h α (ZFSet.mem_sep.mp hα).1⟩⟩
  have hcc : HasKappaCC M.carrier (B.poset B.index_top) (aleph2In M.carrier) :=
    fun A hA ha ↦ ⟨_, omega_mem_aleph2, B.hasCCC B.index_top A hA ha⟩
  obtain ⟨D₀, hD₀, hd₀, hs⟩ := hcc.club_contains_ground_club M _ hκ hr
    (res_gen hG B.index_top) hD hd
  obtain ⟨hI, hi⟩ := isClubInAt_inter hκ hr hC hD₀ hc hd₀
  have hT := ClosureTest.of_bound (M := M.carrier) (R := fun i j ↦ j ∈ C ∩ D₀ ∧ i ∈ j)
    (by zfdef) fun i hi' ↦ by
      obtain ⟨j, hj, hij⟩ := hi.2.1 i hi'
      exact ⟨j, hi.1 hj, hj, hij⟩
  obtain ⟨α, hα, -, hb, hcl⟩ := hT.exists_closed omega_mem_aleph2
  obtain ⟨i, hii⟩ := countablyBounded_nonempty hb
  have hmem : α ∈ C ∩ D₀ := by
    refine hi.2.2 α hα (fun he ↦ ZFSet.notMem_empty _ (he ▸ hii)) fun β hβ ↦ ?_
    obtain ⟨x, -, hβx, ht⟩ := hcl β hβ
    obtain ⟨j, hj, hmem, hβj⟩ := ht β hβx
    exact ⟨j, hmem, hβj, hj⟩
  exact ⟨α, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp hmem).1, hb⟩, hs (ZFSet.mem_inter.mp hmem).2⟩

/-- For any family of Baire-space reals in the final model, stationarily
many stages of uncountable cofinality have the trace in their model. -/
theorem exists_stationary_trace (hCH : CHIn M.carrier) {A : ZFSet.{u}}
    (hA : A ∈ St hG B.index_top) (hAs : A ⊆ omegaFunsIn (St hG B.index_top)) :
    ∃ S ∈ M.carrier, IsStationaryInAt (St hG B.index_top) (aleph2In M.carrier) S ∧
      ∀ α ∈ S, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧
        A ∩ omegaFunsIn (St hG (B.index_lt hα)) ∈ St hG (B.index_lt hα) := by
  have hD := prod_mem (omega_mem (M := M.carrier)) omega_mem
  obtain ⟨P, hp, h⟩ := exists_trace_test hG hCH hD hasInjectionIn_omega_prod_omega hA
    fun _ hx ↦ (mem_omegaFunsIn.mp (hAs hx)).2.1
  obtain ⟨S, hS, hs, hc⟩ := stationary_closedFor hG hp
  refine ⟨S, hS, hs, fun α hα ↦ ⟨hs.1 hα, (hc α hα).1, ?_⟩⟩
  convert h α (hs.1 hα) (hc α hα).1 (hc α hα).2 using 1
  ext f
  rw [ZFSet.mem_inter, ZFSet.mem_inter, mem_omegaFunsIn, mem_powersetIn
    (ground_subset hG (B.index_lt (hs.1 hα)) hD)]
  refine and_congr_right fun hf ↦ ?_
  have hf' := (mem_omegaFunsIn.mp (hAs hf)).2
  rw [and_iff_left hf', and_iff_left hf'.1]

include hG hE in
private theorem mem_stage_of_codes {D f X : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hc : ClosedFor (RealClosed M.carrier E) α)
    (hD : D ∈ M.carrier) (hf : f ∈ M.carrier) (hXs : X ⊆ D) (hi : i ∈ α)
    (hx : codes (aleph2In M.carrier) D f E (gs (G := G) B.index_top) i X) :
    X ∈ St hG (B.index_lt hα) := by
  have hs := ground_subset hG (B.index_lt hα)
  have hf' := hs hf
  have hi' := hs (trans (trans aleph2In_mem hα) hi)
  have hd := hE.definable hs (gs_mem hG (B.index_lt hα))
  have hv := (codes_stage_iff hG hE hα hc hi).mpr hx
  have hy : ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair p n ∈ f ∧
      (i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) (B.index_lt hα)) i)) D ∈
      St hG (B.index_lt hα) := sep_mem_of_definable (by zfdef [hd]) (hs hD)
  convert hy using 1
  ext p
  rw [ZFSet.mem_sep]
  exact ⟨fun hp ↦ ⟨hXs hp, (hv p (hXs hp)).mp hp⟩, fun hp ↦ (hv p hp.1).mpr hp.2⟩

/-- In the final model one definable enumeration of Baire-space reals
restricts to enumerations of the reals at all suitable closed stages. -/
theorem exists_real_enumeration (hCH : CHIn M.carrier) :
    ∃ (R P : ZFSet.{u} → ZFSet.{u} → Prop), Definable2 (St hG B.index_top) R ∧
      ClosureTest M.carrier P ∧
      (∀ i, ∀ x ∈ omegaFunsIn (St hG B.index_top), ∀ y ∈ omegaFunsIn (St hG B.index_top),
        R i x → R i y → x = y) ∧
      (∀ x ∈ omegaFunsIn (St hG B.index_top), ∃ i ∈ aleph2In M.carrier, R i x) ∧
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α →
        ClosedFor P α → ∀ x ∈ omegaFunsIn (St hG B.index_top),
          (x ∈ omegaFunsIn (St hG (B.index_lt hα)) ↔ ∃ i ∈ α, R i x) := by
  obtain ⟨E, hE⟩ := exists_realNames_of_ch hCH
  have hp := hE.closureTest hCH
  have hD := prod_mem (omega_mem (M := M.carrier)) omega_mem
  obtain ⟨f, hf, hin⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  have hstage (α) (hα : α ∈ aleph2In M.carrier)
      (hb : CountablyBounded M.carrier α) (hc : ClosedFor (RealClosed M.carrier E) α)
      (x) (hx : x ∈ omegaFunsIn (St hG B.index_top)) :
      x ∈ omegaFunsIn (St hG (B.index_lt hα)) ↔ ∃ i ∈ α, codes (aleph2In M.carrier)
        (ZFSet.prod ZFSet.omega ZFSet.omega) f E (gs (G := G) B.index_top) i x := by
    have hx' := (mem_omegaFunsIn.mp hx).2
    rw [mem_omegaFunsIn, and_iff_left hx']
    constructor
    · intro hxM
      obtain ⟨i, hi, hv⟩ := exists_code_stage hG hE hα hb hc hf hin hxM hx'.1
      exact ⟨i, hi, (codes_stage_iff hG hE hα hc hi).mp hv⟩
    · rintro ⟨i, hi, hv⟩
      exact mem_stage_of_codes hG hE hα hc hD hf hx'.1 hi hv
  refine ⟨_, _, codes_definable hG hE B.index_top hD hf, hp,
    fun _ _ hx _ hy ↦ eq_of_codes (mem_omegaFunsIn.mp hx).2.1 (mem_omegaFunsIn.mp hy).2.1,
    fun x hx ↦ ?_, hstage⟩
  obtain ⟨hxM, hxF⟩ := mem_omegaFunsIn.mp hx
  obtain ⟨β, hβ, hxb⟩ := exists_stage_of_subset hG hD
    (hasInjectionIn_trans hD omega_mem aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hxM hxF.1
  obtain ⟨α, hα, hβα, hb, hc⟩ := hp.exists_closed hβ
  have hxa := st_mono hG (B.index_lt hα) (B.index_lt hβ) (B.subset_of_mem (B.index_lt hα) hβα) hxb
  obtain ⟨i, hi, hix⟩ := (hstage α hα hb hc x hx).mp (mem_omegaFunsIn.mpr ⟨hxa, hxF⟩)
  exact ⟨i, B.index_subset (B.index_lt hα) hi, hix⟩

end Stage

end TopologyByExample.Forcing.UniversalBaire
