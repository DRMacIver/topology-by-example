/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Capture
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Unpredictable.GoodModel

/-!
# Tables indexed below the height of a countable submodel

With a fixed countable set of parameters, enumerate the hull at each countable ordinal
by distinct natural numbers. Each element of a hull occurs in a hull indexed below its
height, by finite character. A pairing function belonging to the model combines that
index and the natural number into a page number below the height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ S H R o e T K a i j : ZFSet.{u}}

private theorem enumerate_hulls (hH : H ∈ V) (hr : R ∈ V)
    (hwo : IsStrictWellOrder H R) (hS : S ∈ V) (hc : IsCountableIn V S)
    (hs : S ⊆ H) (ho : aleph1In V ⊆ H) :
    ∃ F ∈ V, ∀ a ∈ aleph1In V, IsInjection (skolemHull H R (a ∪ S)) ZFSet.omega (apply F a) := by
  let P (a f : ZFSet.{u}) := IsInjection (skolemHull H R (a ∪ S)) ZFSet.omega f
  have hd : Definable2 V P := by
    have hd := definable2_skolemHull hH hr
    have hm : Definable2 V fun a f ↦ ∃ X ∈ V, X = skolemHull H R (a ∪ S) ∧
        IsInjection X ZFSet.omega f := by
      unfold IsInjection
      zfdef [hd]
    refine hm.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦
      ⟨_, skolemHull_mem hH hr (union_mem (hρ 0) hS), rfl, h⟩⟩
    rintro ⟨_, _, rfl, h⟩
    exact h
  have hb := prod_mem hH (omega_mem (M := V))
  obtain ⟨F, hf, _, he⟩ := exists_selector_of_definable aleph1In_mem (powersetIn_mem hb) hd
    fun a ha ↦ by
      have haV := trans aleph1In_mem ha
      have has : a ∪ S ⊆ H := fun _ h ↦ (ZFSet.mem_union.mp h).elim
        (fun hi ↦ ho (isOrdinal_aleph1In.isTransitive _ ha hi)) (hs ·)
      obtain ⟨f, hf, hi⟩ := isCountableIn_skolemHull hH hr (union_mem haV hS) has hwo
        (isCountableIn_union haV hS (isCountableIn_of_mem_aleph1In ha) hc)
      refine ⟨f, (mem_powersetIn hb).mpr ⟨hf, ?_⟩, hi⟩
      intro z hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨skolemHull_subset_ambient hx, hy⟩
  exact ⟨F, hf, he⟩

private theorem hull_below (hm : Model V θ (skolemHull H R (a ∪ S)))
    (hs : S ⊆ H) (ho : aleph1In V ⊆ H) (ha : a ∈ aleph1In V)
    (hx : i ∈ skolemHull H R (a ∪ S)) :
    ∃ b ∈ Model.height V (skolemHull H R (a ∪ S)), i ∈ skolemHull H R (b ∪ S) := by
  let K := skolemHull H R (a ∪ S)
  have h₁ : a ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive a ha
  have h₂ : a ⊆ H := fun _ h ↦ ho (h₁ h)
  have h₃ : a ∪ S ⊆ H := fun _ h ↦ (ZFSet.mem_union.mp h).elim (h₂ ·) (hs ·)
  have h₄ : a ⊆ Model.height V K := fun _ h ↦ ZFSet.mem_inter.mpr
    ⟨skolemHull_subset_base h₃ (ZFSet.mem_union.mpr (.inl h)), h₁ h⟩
  have hlim (b) (hb : b ∈ Model.height V K) : ∃ c ∈ Model.height V K, b ∈ c := by
    obtain ⟨hbK, hbo⟩ := ZFSet.mem_inter.mp hb
    exact ⟨_, ZFSet.mem_inter.mpr
      ⟨elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2 hbK hbK,
        succ_mem_aleph1 hbo⟩, ZFSet.mem_insert _ _⟩
  obtain ⟨s, hs', hxs⟩ := skolemHull_finite_char h₂ hs i hx
  obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hs'
  have hsa : ran s ⊆ a := by
    intro x hx
    obtain ⟨_, h⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
  obtain ⟨b, hb, he⟩ := Unpredictable.exists_bound (isOrdinal_aleph1In.mem hm.height_mem)
    hlim ⟨_, subset_height hm hx ZFSet.omega_zero⟩
    (finite_ran_of_mem_finSeqs hs') fun _ h ↦ h₄ (hsa h)
  have hbo := isOrdinal_aleph1In.isTransitive _ (ZFSet.mem_inter.mp hb).2
  exact ⟨b, hb, skolemHull_mono
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ h₂ (hsa h)) (hs ·))
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ ho (hbo h)) (hs ·))
    (fun x hx ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp (he x) id)) hxs⟩

theorem pair_below (h : Model V θ K) (he : e ∈ K)
    (hi : IsInjection (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) e)
    (h₁ : i ∈ Model.height V K) (h₂ : j ∈ Model.height V K) :
    apply e (ZFSet.pair i j) ∈ Model.height V K := by
  obtain ⟨hiK, hio⟩ := ZFSet.mem_inter.mp h₁
  obtain ⟨hjK, hjo⟩ := ZFSet.mem_inter.mp h₂
  have hp := ZFSet.pair_mem_prod.mpr ⟨hio, hjo⟩
  exact ZFSet.mem_inter.mpr ⟨apply_in h he hi.1 (h.aleph1 he) (h.pair hiK hjK) hp,
    apply_mem_codomain hi.1 hp⟩

/-- A single table can enumerate all members of a suitable model for each stationary set
of heights. It need not have values at unused page numbers. -/
theorem exists_hull_table (he : e ∈ V)
    (hi : IsInjection (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) e)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ H ∈ V, ∃ B ∈ V, ∀ T, IsStationaryIn V T → ∃ θ K, Model V θ K ∧
      Model.height V K ∈ T ∧ e ∈ K ∧ (∀ x ∈ l, x ∈ K) ∧
      ∀ x ∈ K, x ∈ H ∧ ∃ i ∈ Model.height V K, ∀ y, ZFSet.pair i y ∈ B ↔ y = x := by
  obtain ⟨S, hS, hsf, hSe⟩ := exists_isFiniteIn_of_finite (M := V) (K := {x | x ∈ e :: l})
    (List.finite_toSet _) fun x hx ↦ (List.mem_cons.mp hx).elim (· ▸ he) (hl x)
  have hsc := isCountableIn_of_isFiniteIn hS hsf
  obtain ⟨θ, hθ, hθr, hθo, hsh⟩ := exists_regular_uncountable_cardinal_with hS
  let H := heredCardLtIn V θ
  have hH : H ∈ V := heredCardLtIn_mem hθ
  have hs : S ⊆ H := heredCardLtIn_isTransitive hθ hθr.1 S hsh
  have ho : aleph1In V ⊆ H := fun _ hx ↦
    ordinal_mem_heredCardLtIn hθ hθr.1 (hθr.1.1.isTransitive.mem_trans hx hθo)
  obtain ⟨R, hr, hwo⟩ := exists_strictWellOrder_mem hH
  obtain ⟨F, hF, hf⟩ := enumerate_hulls hH hr hwo hS hsc hs ho
  let B := ZFSet.pairSep (fun i x ↦ ∃ b ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
    i = apply e (ZFSet.pair b n) ∧ ZFSet.pair x n ∈ apply F b) (aleph1In V) H
  have hB : B ∈ V := pairSep_mem (by zfdef) aleph1In_mem hH
  refine ⟨H, hH, B, hB, ?_⟩
  intro T hT
  obtain ⟨a, ha, ht⟩ := exists_hull_height hθ hθr hθo hS hs hsc hT hr hwo
  let K := skolemHull H R (a ∪ S)
  have hav := trans aleph1In_mem ha
  have hsub : a ∪ S ⊆ H := fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ ho (isOrdinal_aleph1In.isTransitive _ ha h)) (hs ·)
  have hm : Model V θ K := model_hull hθ hθr hθo hr hwo (union_mem hav hS) hsub
    (isCountableIn_union hav hS (isCountableIn_of_mem_aleph1In ha) hsc)
  have hh (x) (hx : x ∈ e :: l) : x ∈ K :=
    skolemHull_subset_base hsub (ZFSet.mem_union.mpr (.inr ((hSe x).mpr hx)))
  have heK := hh e (List.mem_cons_self ..)
  refine ⟨θ, K, hm, ht, heK, fun x hx ↦ hh x (List.mem_cons.mpr (.inr hx)), ?_⟩
  intro x hx
  obtain ⟨b, hb, hxb⟩ := hull_below hm hs ho ha hx
  have hbo := (ZFSet.mem_inter.mp hb).2
  have hfb := hf _ hbo
  obtain ⟨n, hn, _⟩ := hfb.1.2 x hxb
  have hnw := (ZFSet.pair_mem_prod.mp (hfb.1.1 hn)).2
  have hno := omega_subset_aleph1In (M := V) hnw
  have hxH := hm.hered hx
  have hi' := pair_below hm heK hi hb (subset_height hm hx hnw)
  refine ⟨hxH, _, hi', ?_⟩
  intro y
  unfold B
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨_, _, c, hc, m, hm, hcm, hy⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨hbo, hno⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hc, omega_subset_aleph1In hm⟩) hcm)
    exact hfb.2 y (ZFSet.pair_mem_prod.mp (hfb.1.1 hy)).1 x hxb n hnw hy hn
  rintro rfl
  exact ⟨(ZFSet.mem_inter.mp hi').2, hxH, b, hbo, n, hnw, rfl, hn⟩

end TopologyByExample.Forcing.SplittingLimit
