/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# A uniform covering property

Let `N` be an extension of a transitive model `M` with the same `ω₁`. The uniform covering property
for the data `h` concerns partial functions `r` from `ω₁` to a set `B` of `M` of size at most `ℵ₁`
with stationary domain, and countably many subsets `U_k` of `B`, given by a sequence in `M`. It
states that for some `δ` in the domain one finite set works for all sets
`{γ > α : r γ ∈ U_k}` for which `r δ ∈ U_k`. For a constant function this is the covering property
for stationary sets.

* `StrongIn`, `StrongIn.stationaryCoveringIn`;
* `IsGenExt.uniformAt_of_supports`: the property is preserved by orders with finite supports;
* `JointlyLinked`: the hypothesis on orders whose conditions have countably many
  colours, and labels which control the finite compatibility.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

/-- The ordinals `γ` above `α` with a value of `r` in the set with number `k`. -/
noncomputable def cell (O B r U k α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧ ZFSet.pair γ ρ ∈ r) O

/-- The ordinals with a value of `r`. -/
noncomputable def supp (O B r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ ∃ ρ ∈ B, ZFSet.pair γ ρ ∈ r) O

/-- The relation `r` has at most one value in `B` at each ordinal. -/
def Single (O B r : ZFSet.{u}) : Prop :=
  ∀ γ ∈ O, ∀ ρ ∈ B, ∀ ρ' ∈ B, ZFSet.pair γ ρ ∈ r → ZFSet.pair γ ρ' ∈ r → ρ = ρ'

/-- For some value `(δ, ρ)` of `r` one finite set works for all cells which contain `ρ`. -/
def UniformAt (N : Set ZFSet.{u}) [TransitiveModel N] (e h B K U r : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph1In N, ∃ ρ ∈ B, ZFSet.pair δ ρ ∈ r ∧ ∃ F ∈ finSubsetsIn N (aleph1In N),
    ∀ k ∈ K, ZFSet.pair k ρ ∈ U → ∀ α ∈ aleph1In N, Works N e h (cell (aleph1In N) B r U k α) F

/-- The uniform covering property. -/
def StrongIn (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] (e h : ZFSet.{u}) :
    Prop :=
  ∀ B ∈ M, HasInjectionIn M B (aleph1In M) → ∀ K ∈ M, IsCountableIn M K → ∀ U ∈ M, ∀ r ∈ N,
    Single (aleph1In N) B r → IsStationaryIn N (supp (aleph1In N) B r) → UniformAt N e h B K U r

variable {M N N' : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel N']
  {P R σ Y S T e h B K U r O F k α γ ρ δ : ZFSet.{u}} {H : Set ZFSet.{u}}

theorem mem_cell : γ ∈ cell O B r U k α ↔ γ ∈ O ∧ α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧
    ZFSet.pair γ ρ ∈ r := ZFSet.mem_sep

theorem mem_supp : γ ∈ supp O B r ↔ γ ∈ O ∧ ∃ ρ ∈ B, ZFSet.pair γ ρ ∈ r := ZFSet.mem_sep

theorem Works.mono (hw : Works N e h S F) (hST : S ⊆ T) : Works N e h T F := fun β hβ ↦
  let ⟨A, h1, h2, h3⟩ := hw β hβ; ⟨A, h1, fun _ h ↦ hST (h2 h), h3⟩

theorem cell_mem (hO : O ∈ N) (hB : B ∈ N) (hr : r ∈ N) (hU : U ∈ N) (hk : k ∈ N) (hα : α ∈ N) :
    cell O B r U k α ∈ N := by
  unfold cell
  exact sep_mem_of_definable (by tvdef) hO

theorem supp_mem (hO : O ∈ N) (hB : B ∈ N) (hr : r ∈ N) : supp O B r ∈ N := by
  unfold supp
  exact sep_mem_of_definable (by tvdef) hO

/-- The uniform covering property implies the covering property. -/
theorem StrongIn.stationaryCoveringIn (hc : StrongIn M N e h) (hN : M ⊆ N)
    (hi : IsIndexing (aleph1In N) e) : StationaryCoveringIn N e h := by
  intro S hS hSs
  have hO := aleph1In_mem (M := N)
  have h0 := empty_mem M
  have h1 : ({∅} : ZFSet.{u}) ∈ M := singleton_mem h0
  have hU : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ M := singleton_mem (pair_mem h0 h0)
  have hcnt : IsCountableIn M ({∅} : ZFSet.{u}) := isCountableIn_of_finite h1
    ((Set.finite_singleton ∅).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
  have hm {γ ρ : ZFSet.{u}} : ZFSet.pair γ ρ ∈ ZFSet.prod S {∅} ↔ γ ∈ S ∧ ρ = ∅ := by
    rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  obtain ⟨δ, -, ρ, hρ, -, F, hF, hw⟩ := hc _ h1 (hasInjectionIn_trans h1 omega_mem aleph1In_mem hcnt
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) _ h1 hcnt _ hU _
    (prod_mem hS (hN h1)) (fun γ _ ρ hρ ρ' hρ' _ _ ↦ (ZFSet.mem_singleton.mp hρ).trans
      (ZFSet.mem_singleton.mp hρ').symm) (hSs.mono (fun γ hγ ↦ mem_supp.mpr ⟨hSs.1 hγ, ∅,
        ZFSet.mem_singleton.mpr rfl, hm.mpr ⟨hγ, rfl⟩⟩) ZFSet.sep_subset)
  obtain rfl := ZFSet.mem_singleton.mp hρ
  refine ⟨F, hF, (works_iff hi).mp ((hw ∅ hρ (ZFSet.mem_singleton.mpr rfl) ∅
    zero_mem_aleph1).mono fun γ hγ ↦ ?_)⟩
  obtain ⟨-, -, ρ, -, -, h⟩ := mem_cell.mp hγ
  exact (hm.mp h).1

/-- There are tables for relations between `ω₁` and small sets of the ground model. -/
theorem IsGenExt.exists_table_prod (hX : IsGenExt N N' P R H) (hN : M ⊆ N) (hB : B ∈ M)
    (h1 : aleph1In N = aleph1In M) (hBi : HasInjectionIn M B (aleph1In M)) (hr : r ∈ N') :
    ∃ Y ∈ N, IsTable P R H (ZFSet.prod (aleph1In N) B) r Y := by
  have hO := aleph1In_mem (M := M)
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In
    omega_subset_aleph1In hO hB (hasInjectionIn_refl hO) hBi
  rw [h1]
  exact hX.exists_table_of_injection (hN (prod_mem hO hB)) ⟨f, hN hf, h1.symm ▸ hfi⟩ hr

theorem definable_uniform {f : ZFSet.{u}} (he : e ∈ N) (hh : h ∈ N) (hB : B ∈ N) (hK : K ∈ N)
    (hU : U ∈ N) (hf : f ∈ N) : Definable1 N (fun ρ ↦ ∃ F ∈ finSubsetsIn N (aleph1In N),
      ∀ k ∈ K, ZFSet.pair k ρ ∈ U → ∀ α ∈ aleph1In N,
        Works N e h (cell (aleph1In N) B f U k α) F) := by
  have hO := aleph1In_mem (M := N)
  have hF := finSubsetsIn_mem hO
  have hc := definable_covIn he hh
  simp only [Works, ZFSet.subset_def, mem_cell]
  tvdef [hc]

/-- **Orders with finite supports.** If conditions with late supports decide values of `r` at
stationarily many ordinals, then `r` has a uniform value in the extension. -/
theorem IsGenExt.uniformAt_of_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ)
    (hN : M ⊆ N) (hc : StrongIn M N e h) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hB : B ∈ M) (hBi : HasInjectionIn M B (aleph1In M)) (hK : K ∈ M) (hKc : IsCountableIn M K)
    (hU : U ∈ M) (hY : Y ∈ N) (hT : IsTable P R H (ZFSet.prod (aleph1In N) B) r Y)
    (hS : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, (∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y)
      ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N))) : UniformAt N' e h B K U r := by
  have hO := aleph1In_mem (M := N)
  have hFin := finSubsetsIn_mem hO
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hBN := hN hB
  have hKN := hN hK
  have hUN := hN hU
  obtain ⟨T, f, hf, hd⟩ := hs.exists_spread
    (Φ := fun p γ ↦ ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) hP (by tvdef) hS
  have hTN := hf.mem
  have hfN := hf.fun_mem
  -- the values which are decided by the spread
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) (I := T) (B := B)
    (P := fun γ ρ ↦ ∃ p ∈ P, ZFSet.pair γ p ∈ f ∧ ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) hTN hBN
    (by tvdef) fun γ hγ ↦ by
      obtain ⟨ρ, hρ, h1⟩ := hd γ hγ
      exact ⟨ρ, hρ, _, hf.apply_mem γ hγ, (hf.pair_iff γ hγ _).mpr rfl, h1⟩
  have hgF := isFunction_of_isFunc hgf
  have hgm {γ ρ : ZFSet.{u}} (h1 : ZFSet.pair γ ρ ∈ g) : γ ∈ T ∧ ρ ∈ B ∧
      ZFSet.pair (apply f γ) (ZFSet.pair γ ρ) ∈ Y := by
    obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp (hgf.1 h1)
    obtain ⟨p, -, h4, h5⟩ := hgs γ h2
    rw [(hf.pair_iff γ h2 p).mp h4, apply_eq_of_mem hgF h1] at h5
    exact ⟨h2, h3, h5⟩
  have hgp {γ : ZFSet.{u}} (h1 : γ ∈ T) : ZFSet.pair γ (apply g γ) ∈ g :=
    pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ h1)
  -- the uniform property for late parts
  have huni {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ∃ δ ∈ T, α ∈ δ ∧ ∃ ρ ∈ B, ZFSet.pair δ ρ ∈ g ∧
      ∃ F ∈ finSubsetsIn N (aleph1In N), ∀ k ∈ K, ZFSet.pair k ρ ∈ U → ∀ α ∈ aleph1In N,
        Works N e h (cell (aleph1In N) B g U k α) F := by
    have hαN := trans hO hα
    have hm {γ ρ : ZFSet.{u}} : ZFSet.pair γ ρ ∈ ZFSet.pairSep (fun γ ρ ↦ α ∈ γ ∧
        ZFSet.pair γ ρ ∈ g) T B ↔ γ ∈ T ∧ ρ ∈ B ∧ α ∈ γ ∧ ZFSet.pair γ ρ ∈ g :=
      pair_mem_pairSep
    obtain ⟨δ, -, ρ, hρ, h1, F, hF, hw⟩ := hc B hB hBi K hK hKc U hU
      (ZFSet.pairSep (fun γ ρ ↦ α ∈ γ ∧ ZFSet.pair γ ρ ∈ g) T B)
      (pairSep_mem (by tvdef) hTN hBN) (fun γ _ ρ _ ρ' _ h1 h2 ↦
        hgF.2 _ _ _ (hm.mp h1).2.2.2 (hm.mp h2).2.2.2) ((hf.stat.above hα).mono (fun γ hγ ↦ by
          obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hγ
          have h3 := apply_mem_codomain hgf h1
          exact mem_supp.mpr ⟨hf.stat.1 h1, _, h3, hm.mpr ⟨h1, h3, h2, hgp h1⟩⟩) ZFSet.sep_subset)
    obtain ⟨h1, -, h2, h3⟩ := hm.mp h1
    refine ⟨δ, h1, h2, ρ, hρ, h3, F, hF, fun k hk hkρ α' hα' ↦ (hw k hk hkρ α' hα').mono
      fun γ hγ ↦ ?_⟩
    obtain ⟨h4, h5, ρ', h6, h7, h8⟩ := mem_cell.mp hγ
    exact mem_cell.mpr ⟨h4, h5, ρ', h6, h7, (hm.mp h8).2.2.2⟩
  have hud := definable_uniform he hh hBN hKN hUN hg
  obtain ⟨q₀, hq₀, δ, hδ, ρ, hρ, h1, h2, F, hF, hw⟩ := hX.meets_dense (Φ := fun q ↦ ∃ δ ∈ T,
    ∃ ρ ∈ B, ZFSet.pair δ ρ ∈ g ∧ ZFSet.pair q (ZFSet.pair δ ρ) ∈ Y ∧
      ∃ F ∈ finSubsetsIn N (aleph1In N), ∀ k ∈ K, ZFSet.pair k ρ ∈ U → ∀ α ∈ aleph1In N,
        Works N e h (cell (aleph1In N) B g U k α) F) (by tvdef [hud]) fun q hq ↦ by
    obtain ⟨α, hα, hb⟩ := hs.exists_bound hq
    obtain ⟨δ, hδ, hαδ, ρ, hρ, h1, h2⟩ := huni hα
    obtain ⟨s, hs', h3, h4⟩ := hs.exists_amalg hX hf hq (Set.finite_singleton δ) fun γ hγ ↦
      (Set.mem_singleton_iff.mp hγ).symm ▸ ⟨hδ, fun η hη ↦
        mem_aleph1In_trans (hf.stat.1 hδ) (hb η hη) hαδ⟩
    exact ⟨s, hs', h3, δ, hδ, ρ, hρ, h1, hT.mono _ (hf.apply_mem δ hδ) s hs' _ (h4 δ rfl)
      (hgm h1).2.2, h2⟩
  have hS1 := hX.aleph1_eq
  have hrT {γ ρ : ZFSet.{u}} (h1 : γ ∈ aleph1In N) (h2 : ρ ∈ B) :=
    hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩)
  refine ⟨δ, hS1.symm ▸ hf.stat.1 hδ, ρ, hρ, (hrT (hf.stat.1 hδ) hρ).mpr ⟨q₀, hq₀, h2⟩, F,
    hS1.symm ▸ fin_up hX.subset_model hO hF, fun k hk hkρ α hα ↦ ?_⟩
  rw [hS1] at hα ⊢
  have hkN := trans hKN hk
  have hαN := trans hO hα
  have hcv := definable_covIn he hh
  have hFN := mem_of_mem_finSubsetsIn hO hF
  refine hX.works_of_dense hi (Φ := fun q β ↦ ∃ A ∈ finSubsetsIn N (aleph1In N),
    (∀ γ ∈ A, α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧ ZFSet.pair q (ZFSet.pair γ ρ) ∈ Y) ∧
      CovIn N (aleph1In N) e h F A β) (by tvdef [hcv]) hq₀
    (fun β hβ q hq _ ↦ ?_) fun β hβ q hq ⟨A, hA, h3, h4⟩ ↦ ⟨A, hA, fun γ hγ ↦ ?_,
      (covIn_iff hi hO (subset_of_mem_finSubsetsIn hO hA) hβ).mp h4⟩
  · obtain ⟨α', hα', hb⟩ := hs.exists_bound hq
    obtain ⟨α₁, hα₁, hb₁⟩ := exists_aleph1In_above_finite ((Set.finite_singleton α').insert α)
      fun x hx ↦ by rcases hx with rfl | rfl <;> assumption
    obtain ⟨A, hA, hAc, h3⟩ := hw k hk hkρ α₁ hα₁ β hβ
    have hAm {γ : ZFSet.{u}} (hγ : γ ∈ A) := mem_cell.mp (hAc hγ)
    obtain ⟨s, hs', h4, h5⟩ :=
      hs.exists_amalg hX hf hq (finite_of_mem_finSubsetsIn hO hA) fun γ hγ ↦ by
      obtain ⟨h5, h6, ρ', -, -, h7⟩ := hAm hγ
      exact ⟨(hgm h7).1, fun η hη ↦ mem_aleph1In_trans h5 (mem_aleph1In_trans hα₁ (hb η hη)
        (hb₁ α' (.inr rfl))) h6⟩
    refine ⟨s, hs', h4, A, hA, fun γ hγ ↦ ?_, h3⟩
    obtain ⟨h6, h7, ρ', h8, h9, h10⟩ := hAm hγ
    obtain ⟨h11, -, h12⟩ := hgm h10
    exact ⟨mem_aleph1In_trans h6 (hb₁ α (.inl rfl)) h7, ρ', h8, h9,
      hT.mono _ (hf.apply_mem γ h11) s hs' _ (h5 γ hγ) h12⟩
  · obtain ⟨h5, ρ', h6, h7, h8⟩ := h3 γ hγ
    have h9 := subset_of_mem_finSubsetsIn hO hA hγ
    exact mem_cell.mpr ⟨h9, h5, ρ', h6, h7, (hrT h9 h6).mpr ⟨q, hq, h8⟩⟩

/-! ### Conditions with colours and labels -/

/-- The conditions of `P` have countably many colours, given by `c`, and labels in `Z`, given by
`l`. For each condition `ζ` below a condition `η` some member `O` of the family `W` avoids the label
of `η`, such that `ζ` has a common extension with each finite set of conditions of the colour of `η`
whose labels avoid `O`. The relation `V` tells which labels avoid `O`. -/
structure JointlyLinked (P R c l Z W V : ZFSet.{u}) : Prop where
  color : ∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair p n ∈ c
  label : ∀ p ∈ P, ∃ z ∈ Z, ZFSet.pair p z ∈ l
  joint : ∀ ζ ∈ P, ∀ η ∈ P, ZFSet.pair ζ η ∈ R → ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
    ZFSet.pair η n ∈ c → ∀ z ∈ Z, ZFSet.pair η z ∈ l → ∃ O ∈ W, ZFSet.pair O z ∈ V ∧
      ∀ A : Set ZFSet.{u}, A.Finite → (∀ ξ ∈ A, ξ ∈ P ∧ ZFSet.pair ξ n ∈ c ∧
        ∃ z ∈ Z, ZFSet.pair ξ z ∈ l ∧ ZFSet.pair O z ∈ V) →
          ∃ s ∈ P, ZFSet.pair s ζ ∈ R ∧ ∀ ξ ∈ A, ZFSet.pair s ξ ∈ R

end TopologyByExample.IndependentSplitting
