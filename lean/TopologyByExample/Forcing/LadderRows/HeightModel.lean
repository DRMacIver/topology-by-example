/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.PressingDown
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Unpredictable.GoodModel

/-!
# Countable elementary submodels with height in a stationary set

Every stationary set of countable ordinals contains the height of a countable elementary submodel
of `H(θ)` which contains given parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PPointLimit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ S T : ZFSet.{u}}

/-- The Skolem hull of a countable set is a countable elementary submodel. -/
theorem model_hull (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : aleph1In V ∈ θ)
    {R X : ZFSet.{u}} (hR : R ∈ V) (hWO : IsStrictWellOrder (heredCardLtIn V θ) R) (hX : X ∈ V)
    (hXH : X ⊆ heredCardLtIn V θ) (hc : IsCountableIn V X) :
    Model V θ (skolemHull (heredCardLtIn V θ) R X) :=
  have hHM : heredCardLtIn V θ ∈ V := heredCardLtIn_mem hθ
  ⟨hθ, hr, h1, skolemHull_mem_general hHM hR hX, isCountableIn_skolemHull hHM hR hX hXH hWO hc,
    skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩

/-- A stationary set contains the height of the Skolem hull of the union of a given countable set
and a countable ordinal. -/
theorem exists_hull_height (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : aleph1In V ∈ θ)
    (hS : S ∈ V) (hSH : S ⊆ heredCardLtIn V θ) (hc : IsCountableIn V S)
    (hT : IsStationaryIn V T) {R : ZFSet.{u}} (hR : R ∈ V)
    (hWO : IsStrictWellOrder (heredCardLtIn V θ) R) :
    ∃ e ∈ aleph1In V, Model.height V (skolemHull (heredCardLtIn V θ) R (e ∪ S)) ∈ T := by
  let H := heredCardLtIn V θ
  have hHM : H ∈ V := heredCardLtIn_mem hθ
  have hHt : ZFSet.IsTransitive H := heredCardLtIn_isTransitive hθ hr.1
  have hwM : aleph1In V ∈ V := aleph1In_mem
  have hwo := isOrdinal_aleph1In (M := V)
  have hwH : aleph1In V ⊆ H := fun y hy ↦
    ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans hy h1)
  let Nm (e : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (e ∪ S)
  have hXH {e : ZFSet.{u}} (he : e ⊆ aleph1In V) : e ∪ S ⊆ H := fun y hy ↦
    (ZFSet.mem_union.mp hy).elim (fun h ↦ hwH (he h)) (hSH ·)
  have hbase {e : ZFSet.{u}} (he : e ⊆ aleph1In V) : e ∪ S ⊆ Nm e :=
    skolemHull_subset_base (hXH he)
  have hsub {e : ZFSet.{u}} (he : e ∈ aleph1In V) : e ⊆ aleph1In V := hwo.isTransitive _ he
  have hNmM {e : ZFSet.{u}} (he : e ∈ aleph1In V) : Nm e ∈ V :=
    skolemHull_mem_general hHM hR (union_mem (trans hwM he) hS)
  have hNmc {e : ZFSet.{u}} (he : e ∈ aleph1In V) : IsCountableIn V (Nm e) :=
    isCountableIn_skolemHull hHM hR (union_mem (trans hwM he) hS) (hXH (hsub he)) hWO
      (isCountableIn_union (trans hwM he) hS (isCountableIn_of_mem_aleph1In he) hc)
  obtain ⟨F, hF, hFf, hFd, hFa⟩ := mkFuncIn_mem hwM (F := Nm) (fun e he ↦ hNmM he) (by
    have hS' := definable2_skolemHull hHM hR
    have h : Definable2 V fun e Y ↦ ∃ X ∈ V, (∀ z ∈ X, z ∈ e ∨ z ∈ S) ∧
        (∀ z ∈ e, z ∈ X) ∧ (∀ z ∈ S, z ∈ X) ∧ Y = skolemHull H R X := by zfdef [hS']
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, union_mem (hρ 0) hS, fun z hz ↦
      ZFSet.mem_union.mp hz, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), fun z hz ↦
      ZFSet.mem_union.mpr (.inr hz), h⟩⟩
    rintro ⟨X, -, h1, h2, h3, h4⟩
    have : X = ρ 0 ∪ S := ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_union.mpr (h1 z hz), fun hz ↦
      (ZFSet.mem_union.mp hz).elim (h2 z) (h3 z)⟩
    rw [h4, this])
  have hFm {e Y : ZFSet.{u}} (he : e ∈ aleph1In V) : ZFSet.pair e Y ∈ F ↔ Y = Nm e := by
    rw [← hFa e he]
    refine ⟨fun h ↦ (apply_eq_of_mem hFf h).symm, ?_⟩
    rintro rfl
    exact pair_apply_mem hFf (hFd.symm ▸ he)
  obtain ⟨C, hC, hCc, hcl⟩ := exists_club_closed (M := V)
    (R := fun γ β ↦ ∀ Y ∈ V, ZFSet.pair γ Y ∈ F → ∀ α ∈ aleph1In V, α ∈ Y → α ∈ β)
    (by zfdef) fun γ hγ ↦ by
      obtain ⟨β, hβ, h⟩ := exists_countable_bound (hNmM hγ) (hNmc hγ)
        (R := fun D c ↦ D ∈ aleph1In V → D ∈ c) (by zfdef) fun D _ ↦ by
          by_cases h : D ∈ aleph1In V
          · exact ⟨_, succ_mem_aleph1 h, fun _ ↦ ZFSet.mem_insert _ _⟩
          · exact ⟨_, hγ, fun h' ↦ (h h').elim⟩
      refine ⟨β, hβ, fun Y _ hY α hα hαY ↦ ?_⟩
      obtain rfl := (hFm hγ).mp hY
      obtain ⟨c, hc, h⟩ := h α hαY
      exact mem_aleph1In_trans hβ (h hα) hc
  obtain ⟨e, heT, heC⟩ := hT.2 C hC hCc
  have he := hCc.1 heC
  obtain ⟨h0, hcl⟩ := hcl e heC
  refine ⟨e, he, ?_⟩
  convert heT using 1
  ext α
  constructor
  · intro h
    obtain ⟨hα, hα1⟩ := ZFSet.mem_inter.mp h
    obtain ⟨s, hs, hαs⟩ := skolemHull_finite_char (fun _ h ↦ hwH (hsub he h)) hSH α hα
    obtain ⟨n, -, hsf⟩ := mem_finSeqs.mp hs
    obtain ⟨b, hb, hbs⟩ := Unpredictable.exists_bound (hwo.mem he)
      (fun b hb ↦ let ⟨c, hc, h, _⟩ := hcl b hb; ⟨c, hc, h⟩) ⟨_, h0⟩
      (finite_ran_of_mem_finSeqs hs) fun x hx ↦ by
        obtain ⟨i, hi⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hsf.1 hi)).2
    have hbw := hsub (mem_aleph1_trans hb he)
    have hrb : ran s ⊆ b := fun x hx ↦ hbs x hx
    have hαb : α ∈ Nm b := skolemHull_mono (hXH fun x hx ↦ hbw (hrb hx)) (hXH hbw) (fun z hz ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp (hrb ·) id)) hαs
    obtain ⟨c, hc, -, c', hc', hr⟩ := hcl b hb
    have hbA := mem_aleph1_trans hb he
    exact mem_aleph1In_trans he (hr _ (hNmM hbA) ((hFm hbA).mpr rfl) α hα1 hαb)
      (mem_aleph1In_trans he hc' hc)
  · exact fun h ↦ ZFSet.mem_inter.mpr
      ⟨hbase (hsub he) (ZFSet.mem_union.mpr (.inl h)), hsub he h⟩

/-- A stationary set contains the height of a countable elementary submodel of `H(θ)` containing
the elements of a given countable set. -/
theorem exists_model_height (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : aleph1In V ∈ θ)
    (hS : S ∈ V) (hSH : S ⊆ heredCardLtIn V θ) (hc : IsCountableIn V S)
    (hT : IsStationaryIn V T) :
    ∃ K, Model V θ K ∧ S ⊆ K ∧ Model.height V K ∈ T := by
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := V) (heredCardLtIn_mem hθ)
  obtain ⟨e, he, h⟩ := exists_hull_height hθ hr h1 hS hSH hc hT hR hWO
  have heV := trans (aleph1In_mem (M := V)) he
  have hX : e ∪ S ⊆ heredCardLtIn V θ := fun y hy ↦ (ZFSet.mem_union.mp hy).elim
    (fun h ↦ ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans
      (mem_aleph1_trans h he) h1)) (hSH ·)
  exact ⟨_, model_hull hθ hr h1 hR hWO (union_mem heV hS) hX
    (isCountableIn_union heV hS (isCountableIn_of_mem_aleph1In he) hc), fun x hx ↦
      skolemHull_subset_base hX (ZFSet.mem_union.mpr (.inr hx)), h⟩

end TopologyByExample.Forcing.PPointLimit
