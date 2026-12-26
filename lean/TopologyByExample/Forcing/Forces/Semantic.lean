/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Axioms

/-!
# Forcing and truth in all generic extensions

Over a countable transitive model a condition forces a formula if and only if the formula holds in
every generic extension by a filter containing the condition.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Semantic Characterization of Forcing over a `CTM` -/

/-- Over a countable transitive model `M : CTM`, `p ⊩* φ(ρ)` iff `φ(ρ^H)` holds in every generic
extension `M[H]` with `p ∈ H`. -/
theorem forces_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Forces poset φ p ρ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G →
        Realize (genericExtension M.carrier poset.P G) φ (val G ∘ ρ) := by
  constructor
  · intro hF G hG hpG
    exact (truth_lemma hG φ hρM hρN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine Forces.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_lemma hH φ hρM hρN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, htF.mono hrt⟩

/-- Over a `CTM`, `ForcesEq poset p σ τ` iff `σ^H = τ^H` for every `M`-generic `H` with `p ∈ H`. -/
theorem forcesEq_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    ForcesEq poset p σ τ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G → val G σ = val G τ := by
  constructor
  · intro hF G hG hpG
    exact (truth_eq hG hσM hτM hσN hτN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine ForcesEq.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_eq hH hσM hτM hσN hτN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, ForcesEq.mono htF hrt⟩

/-- Over a `CTM`, `ForcesMem poset p σ τ` iff `σ^H ∈ τ^H` for every `M`-generic `H` with `p ∈ H`. -/
theorem forcesMem_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    ForcesMem poset p σ τ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G → val G σ ∈ val G τ := by
  constructor
  · intro hF G hG hpG
    exact (truth_mem hG hσM hτM hσN hτN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine ForcesMem.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_mem hH hσM hτM hσN hτN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, ForcesMem.mono htF hrt⟩

/-! ### Definability of forcing a pair of elements of the ground model -/

theorem definable3_forcesPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  -- `∃ cx ∈ M, cx = check one x ∧ ∃ cy ∈ M, cy = check one y ∧ ∃ op ∈ M, op = opairName one cx cy ∧
  --   ForcesMem poset q op τ`
  -- Wait: use `hFM.spec` for `τ` by reindexing first!
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧
      ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨cx, _, rfl, cy, _, rfl, op, _, rfl, hF⟩; exact hF
  · intro hF
    have hcxM := check_mem poset.one_mem (hρ 1)
    have hcyM := check_mem poset.one_mem (hρ 2)
    have hopM := opairName_mem poset.one_mem hcxM hcyM
    exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, hopM, rfl, hF⟩

end TopologyByExample.Forcing
