/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Rule
public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceRows

/-!
# Guessing exact traces of families of reals

For a family containing the empty set in the final extension, index its complements
by the fixed enumeration of all real names. At an index whose real is outside
the family, use the complement of the empty set. A correct diamond guess at a
stage closed under the coding function and the support test then gives precisely
the complements of the members already present at that stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

section Codes

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E I : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Take the complement of the indexed real when it belongs to the family, and
the complement of the empty set otherwise. Code the sequence by a ground function. -/
private theorem exists_complement_code (hE : RealNames M.carrier E) (hI : I ∈ St hG B.index_top)
    (hIs : I ⊆ powersetIn (St hG B.index_top) ZFSet.omega) (h0 : ∅ ∈ I) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f ∧
      ∀ i ∈ aleph2In M.carrier, ∃ X ∈ I,
        (realAt E (gs (G := G) B.index_top) i ∈ I → realAt E (gs (G := G) B.index_top) i = X) ∧
        ∀ k ∈ (ZFSet.omega : ZFSet.{u}), k ∈ X ↔
          k ∉ realAt E (gs (G := G) B.index_top) (apply f i) := by
  classical
  let s := gs (G := G) B.index_top
  have hd := hE.definable (ground_subset hG B.index_top) (gs_mem hG B.index_top)
  have hw := omega_mem (M := St hG B.index_top)
  have h2 := ground_subset hG B.index_top (aleph2In_mem (M := M.carrier))
  let R (i Y : ZFSet.{u}) := ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
    k ∈ Y ↔ i ∈ aleph2In M.carrier ∧ k ∈ realAt E s i
  have hr : Definable2 (St hG B.index_top) R := by unfold R s; zfdef [hd]
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 (powersetIn_mem hw)
    (P := fun i v ↦ ∃ X ∈ I, (∀ Y ∈ I, R i Y → Y = X) ∧
      ∀ k ∈ (ZFSet.omega : ZFSet.{u}), k ∈ X ↔ k ∉ v) (by zfdef [hr]) fun i hi ↦ by
      obtain ⟨X, hx, he⟩ : ∃ X ∈ I, realAt E s i ∈ I → realAt E s i = X := by
        by_cases h : realAt E s i ∈ I
        · exact ⟨_, h, fun _ ↦ rfl⟩
        · exact ⟨_, h0, fun h' ↦ (h h').elim⟩
      have hxN := trans hI hx
      have hcom : Definable1 (St hG B.index_top) (fun k ↦ k ∉ X) := by zfdef
      refine ⟨_, (mem_powersetIn hw).mpr ⟨sep_mem_of_definable hcom hw, ZFSet.sep_subset⟩,
        X, hx, fun Y hy hY ↦ ?_, fun k hk ↦ ?_⟩
      · have hys := ((mem_powersetIn hw).mp (hIs hy)).2
        have hEq : Y = realAt E s i := by
          ext k
          exact ⟨fun h ↦ ((hY k (hys h)).mp h).2,
            fun h ↦ (hY k (realAt_subset h)).mpr ⟨hi, h⟩⟩
        exact hEq.trans (he (hEq ▸ hy))
      · rw [ZFSet.mem_sep, and_iff_right hk, not_not]
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  refine ⟨f, hf, hff, fun i hi ↦ ?_⟩
  obtain ⟨X, hx, he, hv⟩ := hus i hi
  refine ⟨X, hx, fun h ↦ he _ h ?_, fun k hk ↦ ?_⟩
  · exact fun _ _ ↦ (and_iff_right hi).symm
  · rw [hfs i hi]
    exact hv k hk

end Codes

/-- One bookkeeping sequence guesses the exact traces of families of subsets of the
natural numbers, for all finite support iterations and all generic filters. A row of
the listed relation is the complement of a member of the family. -/
public theorem exists_guesses (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hD : DiamondStatIn M.carrier) :
    ∃ raw ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw ∧
      ∀ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
        ∀ I ∈ St hG B.index_top, I ⊆ powersetIn (St hG B.index_top) ZFSet.omega → ∅ ∈ I →
          ∀ P, ClosureTest M.carrier P → ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
            CountablyBounded M.carrier α ∧ ClosedFor P α ∧
              ∀ X ∈ St hG (B.index_lt hα), X ⊆ ZFSet.omega →
                (X ∈ I ↔ ∃ a ∈ aleph1In M.carrier, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
                  k ∈ X ↔ ZFSet.pair a k ∉ B.listed (B.index_lt hα) (apply raw α) (B.res G α)) := by
  obtain ⟨E, hE⟩ := exists_realNames hGCH
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_named_guesses hE hD
  refine ⟨raw, hr, hrf, fun B G hG I hI hIs h0 P hp ↦ ?_⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_complement_code hG hE hI hIs h0
  obtain ⟨α, hα, hb, hc, hfc, rows⟩ :=
    hrs f hf hff _ (hp.and (hE.closureTest (gchIn_implies_chIn hGCH)))
  have hcl : ClosedFor (RealClosed M.carrier E) α := hc.mono fun _ _ h ↦ h.2
  have hs := isOrdinal_aleph2In.isTransitive _ hα
  obtain ⟨hleft, hright⟩ := rows (gs (G := G) (B.index_lt hα))
  refine ⟨α, hα, hb, hc.mono fun _ _ h ↦ h.1, fun X hx hxs ↦ ?_⟩
  constructor
  · intro hxi
    obtain ⟨i, hi, he⟩ := hE.exists_realAt_stage hG hα hb hcl hx hxs
    rw [hE.realAt_stage hG hα hcl hi] at he
    obtain ⟨Y, -, hy, hv⟩ := hfs i (hs hi)
    have hxy : X = Y := he.symm.trans (hy (he.symm ▸ hxi))
    obtain ⟨a, ha, hrow⟩ := hright i hi
    refine ⟨a, ha, fun k hk ↦ ?_⟩
    have hrk := hrow k hk
    rw [hE.realAt_stage hG hα hcl (hfc i hi)] at hrk
    exact hxy.symm ▸ (hv k hk).trans (not_congr hrk).symm
  · rintro ⟨a, ha, hrow⟩
    obtain ⟨i, hi, he⟩ := hleft a ha
    obtain ⟨Y, hy, -, hv⟩ := hfs i (hs hi)
    have hys := ((mem_powersetIn (omega_mem (M := St hG B.index_top))).mp (hIs hy)).2
    have hxy : X = Y := by
      ext k
      by_cases hk : k ∈ ZFSet.omega
      · have hrk := he k hk
        rw [hE.realAt_stage hG hα hcl (hfc i hi)] at hrk
        exact (hrow k hk).trans ((not_congr hrk).trans (hv k hk).symm)
      · exact iff_of_false (fun hx ↦ hk (hxs hx)) (fun hy ↦ hk (hys hy))
    exact hxy.symm ▸ hy

end TopologyByExample.Forcing.Malykhin
