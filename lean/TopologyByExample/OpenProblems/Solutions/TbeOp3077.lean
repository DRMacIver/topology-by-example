/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# TBE-OP-3077: Discrete fibrations on `f` and `Conv(f)` need not be local homeomorphisms

We disprove `Opit2Ch38To55.ClementinoHofmannConvDiscreteFibrationIsLocalHomeo`
(Clementino–Hofmann–Janelidze, Open Problems in Topology II, Ch. 39, Question 9, p. 372): there
exist countable zero-dimensional Tychonoff spaces `X, Y` and a continuous map `f : X → Y` such
that both `f` and `Conv(f)` are discrete fibrations for ultrafilter convergence, yet `f` fails to
be a local homeomorphism.

## Counterexample

Fix a non-principal ultrafilter `v` on `ℕ` (extending `Filter.cofinite`) and let
`u := v.bind (fun n ↦ v.map (Prod.mk n))` be the Fubini product `v ⊗ v` on `ℕ × ℕ`. Equip
`Y := Option ℕ` with the single-ultrafilter topology `ultraTop v` (every `some n` isolated;
neighborhoods of `none` are `{U | none ∈ U ∧ some ⁻¹' U ∈ v}`), equip `X := Option (ℕ × ℕ)` with
`ultraTop u`, and let `f := Option.map Prod.fst : X → Y`.

- Since `u.map Prod.fst = v`, `f` is continuous.
- In `ultraTop w`, the only ultrafilter converging to `some a` is `pure (some a)`, and the only
  ultrafilters converging to `none` are `pure none` and `w.map some`. Thus `f` is a discrete
  fibration, and `Conv(f)` is also a discrete fibration (principal base ultrafilters lift uniquely
  via finite fibers; non-principal `u.map some` lifts uniquely via the singleton sections over
  `range some`).
- Every open neighborhood of `none` in `X` has `some`-preimage `A ∈ u = v ⊗ v`, which contains two
  distinct pairs `(n, k₁) ≠ (n, k₂)` with the same first coordinate; hence `f` is not locally
  injective at `none`, so `f` is not a local homeomorphism.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3077

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch38To55
open Set Topology Filter

/-- Single-ultrafilter topology on `Option α`: every `some a` is isolated, and `U ∋ none` is open
iff `some ⁻¹' U ∈ w`. -/
@[instance_reducible]
def ultraTop {α : Type} (w : Ultrafilter α) : TopologicalSpace (Option α) where
  IsOpen U := none ∈ U → some ⁻¹' U ∈ w
  isOpen_univ _ := Filter.univ_mem
  isOpen_inter U V hU hV hmem := by
    rw [preimage_inter]
    exact Filter.inter_mem (hU hmem.1) (hV hmem.2)
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hnU⟩ := mem_sUnion.mp hmem
    exact Filter.mem_of_superset (hS U hUS hnU) fun a ha ↦ mem_sUnion.mpr ⟨U, hUS, ha⟩

lemma isOpen_ultraTop_singleton_some {α : Type} (w : Ultrafilter α) (a : α) :
    @IsOpen (Option α) (ultraTop w) {some a} :=
  fun h ↦ by cases h

lemma nhds_ultraTop_some {α : Type} (w : Ultrafilter α) (a : α) :
    @nhds (Option α) (ultraTop w) (some a) = pure (some a) := by
  let : TopologicalSpace (Option α) := ultraTop w
  exact le_antisymm
    (le_pure_iff.mpr ((isOpen_ultraTop_singleton_some w a).mem_nhds rfl))
    (pure_le_nhds (some a))

lemma conv_ultraTop_some {α : Type} (w : Ultrafilter α) (a : α) (z : Ultrafilter (Option α))
    (hz : (z : Filter (Option α)) ≤ @nhds (Option α) (ultraTop w) (some a)) :
    z = pure (some a) := by
  rw [nhds_ultraTop_some] at hz
  exact Ultrafilter.eq_of_le hz

lemma map_some_conv_none {α : Type} (w : Ultrafilter α) :
    ((w.map some : Ultrafilter (Option α)) : Filter (Option α)) ≤
      @nhds (Option α) (ultraTop w) none := by
  let : TopologicalSpace (Option α) := ultraTop w
  intro U hU
  obtain ⟨V, hVsub, hVo, hnV⟩ := mem_nhds_iff.mp hU
  change some ⁻¹' U ∈ w
  exact Filter.mem_of_superset (hVo hnV) fun a ha ↦ hVsub ha

lemma conv_ultraTop_none {α : Type} (w : Ultrafilter α) (z : Ultrafilter (Option α))
    (hz : (z : Filter (Option α)) ≤ @nhds (Option α) (ultraTop w) none) :
    z = pure none ∨ z = w.map some := by
  let : TopologicalSpace (Option α) := ultraTop w
  by_cases hn : ({none} : Set (Option α)) ∈ z
  · left
    exact Ultrafilter.eq_of_le (le_pure_iff.mpr hn)
  · right
    have hrange : range (some : α → Option α) ∈ z := by
      have hcompl : ({none} : Set (Option α))ᶜ ∈ z := Ultrafilter.compl_mem_iff_notMem.mpr hn
      refine Filter.mem_of_superset hcompl fun x hx ↦ ?_
      cases x with
      | none => exact False.elim (hx rfl)
      | some a => exact ⟨a, rfl⟩
    apply Ultrafilter.eq_of_le
    intro S hS
    change some ⁻¹' S ∈ w at hS
    let U : Set (Option α) := insert none (some '' (some ⁻¹' S))
    have hUo : IsOpen U := by
      intro _
      refine Filter.mem_of_superset hS fun a ha ↦ Or.inr ⟨a, ha, rfl⟩
    have hUz : U ∈ z := hz (hUo.mem_nhds (Or.inl rfl))
    refine Filter.mem_of_superset (Filter.inter_mem hUz hrange) ?_
    rintro x ⟨hxU, ⟨a, rfl⟩⟩
    rcases hxU with h | ⟨b, hb, heq⟩
    · cases h
    · exact (Option.some.inj heq) ▸ hb

lemma pure_none_ne_map_some {α : Type} (w : Ultrafilter α) :
    (pure none : Ultrafilter (Option α)) ≠ w.map some := by
  intro heq
  have h1 : ({none} : Set (Option α)) ∈ (pure none : Ultrafilter (Option α)) := rfl
  rw [heq] at h1
  have hemp : (∅ : Set α) ∈ w := by
    have : some ⁻¹' ({none} : Set (Option α)) = ∅ := by ext a; simp
    exact this ▸ h1
  exact Ultrafilter.empty_notMem hemp

/-- Non-principal ultrafilter `v` on `ℕ` extending `Filter.cofinite`. -/
noncomputable def v : Ultrafilter ℕ :=
  Ultrafilter.of Filter.cofinite

lemma infinite_of_mem_v {S : Set ℕ} (hS : S ∈ v) : S.Infinite := by
  intro hfin
  have hcompl : Sᶜ ∈ v := Ultrafilter.of_le Filter.cofinite hfin.compl_mem_cofinite
  exact (Ultrafilter.compl_mem_iff_notMem.mp hcompl) hS

/-- Fubini product ultrafilter `u = v ⊗ v` on `ℕ × ℕ`. -/
noncomputable def u : Ultrafilter (ℕ × ℕ) :=
  v.bind fun n ↦ v.map (Prod.mk n)

lemma mem_u_iff {A : Set (ℕ × ℕ)} :
    A ∈ u ↔ {n : ℕ | {k : ℕ | (n, k) ∈ A} ∈ v} ∈ v :=
  Iff.rfl

lemma u_map_fst : u.map Prod.fst = v := by
  apply Ultrafilter.eq_of_le
  intro V hV
  change Prod.fst ⁻¹' V ∈ u
  rw [mem_u_iff]
  have heq : {n : ℕ | {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∈ v} = V := by
    ext n
    by_cases hn : n ∈ V
    · refine iff_of_true ?_ hn
      have h1 : {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} = univ := by ext k; simp [hn]
      change {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∈ (v : Filter ℕ)
      rw [h1]; exact Filter.univ_mem
    · refine iff_of_false ?_ hn
      have h0 : {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} = ∅ := by ext k; simp [hn]
      change {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∉ v
      rw [h0]; exact Ultrafilter.empty_notMem
  rw [heq]
  exact hV

/-- The counterexample map `f = Option.map Prod.fst : Option (ℕ × ℕ) → Option ℕ`. -/
def fMap : Option (ℕ × ℕ) → Option ℕ :=
  Option.map Prod.fst

lemma continuous_fMap :
    @Continuous (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let : TopologicalSpace (Option ℕ) := ultraTop v
  rw [continuous_def]
  intro W hWo hn
  have hnW : none ∈ W := hn
  have hpre : some ⁻¹' W ∈ v := hWo hnW
  have heq : some ⁻¹' (fMap ⁻¹' W) = Prod.fst ⁻¹' (some ⁻¹' W) := by
    ext ⟨n, k⟩; rfl
  rw [heq]
  rw [← u_map_fst] at hpre
  exact hpre

lemma isDiscreteFibration_fMap :
    @IsDiscreteFibration (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let : TopologicalSpace (Option ℕ) := ultraTop v
  refine ⟨continuous_fMap, fun x₀ w hw ↦ ?_⟩
  cases x₀ with
  | some p =>
    have hw_eq : w = pure (some p.1) := conv_ultraTop_some v p.1 w hw
    subst hw_eq
    refine ⟨pure (some p), ⟨le_of_eq (nhds_ultraTop_some u p).symm, rfl⟩, ?_⟩
    rintro z ⟨hz, _⟩
    exact conv_ultraTop_some u p z hz
  | none =>
    rcases conv_ultraTop_none v w hw with rfl | rfl
    · refine ⟨pure none, ⟨pure_le_nhds none, rfl⟩, ?_⟩
      rintro z ⟨hz, hmap⟩
      rcases conv_ultraTop_none u z hz with rfl | rfl
      · rfl
      · exfalso
        have hcomp : (u.map some).map fMap = v.map some := by
          rw [Ultrafilter.map_map]
          have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
          rw [hfn, ← Ultrafilter.map_map, u_map_fst]
        exact pure_none_ne_map_some v (hmap.symm.trans hcomp)
    · have hcomp : (u.map some).map fMap = v.map some := by
        rw [Ultrafilter.map_map]
        have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
        rw [hfn, ← Ultrafilter.map_map, u_map_fst]
      refine ⟨u.map some, ⟨map_some_conv_none u, hcomp⟩, ?_⟩
      rintro z ⟨hz, hmap⟩
      rcases conv_ultraTop_none u z hz with rfl | rfl
      · exfalso
        exact pure_none_ne_map_some v hmap
      · rfl

/-- Auxiliary uniqueness lemma: an ultrafilter on `ConvSpace (Option α)` whose projection to
`Option α` equals `w.map some` must equal `w.map σ`, where `σ a = (pure (some a), some a)`. -/
lemma eq_map_section_of_map_snd {α : Type} (w : Ultrafilter α)
    (U : Ultrafilter (@ConvSpace (Option α) (ultraTop w)))
    (hU : U.map (fun q ↦ q.val.2) = w.map some) :
    U = w.map (fun a ↦ (⟨(pure (some a), some a),
      le_of_eq (nhds_ultraTop_some w a).symm⟩ : @ConvSpace (Option α) (ultraTop w))) := by
  let : TopologicalSpace (Option α) := ultraTop w
  let σ : α → ConvSpace (Option α) := fun a ↦
    ⟨(pure (some a), some a), le_of_eq (nhds_ultraTop_some w a).symm⟩
  have hS : range σ ∈ U := by
    have hrange : range (some : α → Option α) ∈ U.map (fun q ↦ q.val.2) := by
      rw [hU]
      change some ⁻¹' range some ∈ w
      have : some ⁻¹' range (some : α → Option α) = univ := by ext a; simp
      rw [this]
      exact Filter.univ_mem
    refine Filter.mem_of_superset hrange ?_
    rintro ⟨⟨z, x⟩, hzx⟩ ⟨a, ha⟩
    change some a = x at ha
    subst ha
    have hz : z = pure (some a) := conv_ultraTop_some w a z hzx
    refine ⟨a, Subtype.ext ?_⟩
    exact Prod.ext hz.symm rfl
  apply Ultrafilter.eq_of_le
  intro B hB
  change σ ⁻¹' B ∈ w at hB
  have himg : some '' (σ ⁻¹' B) ∈ U.map (fun q ↦ q.val.2) := by
    rw [hU]
    change some ⁻¹' (some '' (σ ⁻¹' B)) ∈ w
    refine Filter.mem_of_superset hB fun a ha ↦ ⟨a, ha, rfl⟩
  refine Filter.mem_of_superset (Filter.inter_mem hS himg) ?_
  rintro q ⟨⟨a, rfl⟩, ⟨b, hb, hab⟩⟩
  have hba : b = a := Option.some.inj hab
  exact hba ▸ hb

lemma isConvDiscreteFibration_fMap :
    @IsConvDiscreteFibration (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let tX : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let tY : TopologicalSpace (Option ℕ) := ultraTop v
  refine ⟨continuous_fMap, fun p₀ V hV ↦ ?_⟩
  rcases p₀ with ⟨⟨u₀, x₀⟩, hu₀⟩
  have hcases : u₀ = pure x₀ ∨ (x₀ = none ∧ u₀ = u.map some) := by
    cases x₀ with
    | some p => exact Or.inl (conv_ultraTop_some u p u₀ hu₀)
    | none =>
      rcases conv_ultraTop_none u u₀ hu₀ with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr ⟨rfl, rfl⟩
  rcases hcases with rfl | ⟨rfl, rfl⟩
  · -- Case A: `u₀ = pure x₀`, so `V` concentrates on the finite fiber over `fMap x₀`.
    have hVpure : V.map (fun q ↦ q.val.2) = pure (fMap x₀) := hV
    let FY : Set (@ConvSpace (Option ℕ) tY) := {q | q.val.2 = fMap x₀}
    have hFYmem : FY ∈ V := by
      have : ({fMap x₀} : Set (Option ℕ)) ∈ V.map (fun q ↦ q.val.2) := by
        rw [hVpure]; rfl
      exact this
    have hex_q₀ : ∃ q₀ ∈ FY, V = pure q₀ := by
      cases hfx : fMap x₀ with
      | some n =>
        let q₀ : @ConvSpace (Option ℕ) tY :=
          ⟨(pure (some n), some n), le_of_eq (nhds_ultraTop_some v n).symm⟩
        have hsub : FY ⊆ {q₀} := by
          rintro ⟨⟨w, y⟩, hwy⟩ hy
          have hyeq : y = some n := hy.trans hfx
          subst hyeq
          have hw : w = pure (some n) := conv_ultraTop_some v n w hwy
          exact Subtype.ext (Prod.ext hw rfl)
        exact ⟨q₀, hfx.symm,
          Ultrafilter.eq_of_le (le_pure_iff.mpr (Filter.mem_of_superset hFYmem hsub))⟩
      | none =>
        let q₁ : @ConvSpace (Option ℕ) tY := ⟨(pure none, none), pure_le_nhds none⟩
        let q₂ : @ConvSpace (Option ℕ) tY := ⟨(v.map some, none), map_some_conv_none v⟩
        have hsub : FY ⊆ ({q₁} : Set (@ConvSpace (Option ℕ) tY)) ∪ {q₂} := by
          rintro ⟨⟨w, y⟩, hwy⟩ hy
          have hyeq : y = none := hy.trans hfx
          subst hyeq
          rcases conv_ultraTop_none v w hwy with rfl | rfl
          · exact Or.inl rfl
          · exact Or.inr rfl
        have hunion : ({q₁} : Set (@ConvSpace (Option ℕ) tY)) ∪ {q₂} ∈ V :=
          Filter.mem_of_superset hFYmem hsub
        rcases (Ultrafilter.union_mem_iff.mp hunion) with h1 | h2
        · exact ⟨q₁, hfx.symm, Ultrafilter.eq_of_le (le_pure_iff.mpr h1)⟩
        · exact ⟨q₂, hfx.symm, Ultrafilter.eq_of_le (le_pure_iff.mpr h2)⟩
    obtain ⟨q₀, hq₀FY, hVeq⟩ := hex_q₀
    have hq₀_snd : q₀.val.2 = fMap x₀ := hq₀FY
    have hq₀_conv : (q₀.val.1 : Filter (Option ℕ)) ≤ @nhds (Option ℕ) tY (fMap x₀) :=
      hq₀_snd ▸ q₀.property
    obtain ⟨u₁, ⟨hu₁_conv, hu₁_map⟩, hu₁_uniq⟩ :=
      isDiscreteFibration_fMap.2 x₀ q₀.val.1 hq₀_conv
    let r₀ : @ConvSpace (Option (ℕ × ℕ)) tX := ⟨(u₁, x₀), hu₁_conv⟩
    refine ⟨pure r₀, ⟨rfl, ?_⟩, ?_⟩
    · rw [hVeq]
      change pure (u₁.map fMap, fMap x₀) = pure q₀.val
      congr 1
      exact Prod.ext hu₁_map hq₀_snd.symm
    · intro U ⟨hU1, hU2⟩
      have h1 : {r : @ConvSpace (Option (ℕ × ℕ)) tX | r.val.2 = x₀} ∈ U := by
        have : ({x₀} : Set (Option (ℕ × ℕ))) ∈ U.map (fun r ↦ r.val.2) := by rw [hU1]; rfl
        exact this
      have h2 : {r : @ConvSpace (Option (ℕ × ℕ)) tX |
          (r.val.1.map fMap, fMap r.val.2) = q₀.val} ∈ U := by
        have : ({q₀.val} : Set (Ultrafilter (Option ℕ) × Option ℕ)) ∈
            U.map (fun r ↦ (r.val.1.map fMap, fMap r.val.2)) := by
          rw [hU2, hVeq]; rfl
        exact this
      have hsing : ({r₀} : Set (@ConvSpace (Option (ℕ × ℕ)) tX)) ∈ U := by
        refine Filter.mem_of_superset (Filter.inter_mem h1 h2) ?_
        rintro ⟨⟨z, x⟩, hzx⟩ ⟨hx, hq⟩
        change x = x₀ at hx
        subst hx
        have hzmap : z.map fMap = q₀.val.1 := congrArg Prod.fst hq
        have hzeq : z = u₁ := hu₁_uniq z ⟨hzx, hzmap⟩
        exact Subtype.ext (Prod.ext hzeq rfl)
      exact Ultrafilter.eq_of_le (le_pure_iff.mpr hsing)
  · -- Case B: `u₀ = u.map some`, lifted uniquely via the singleton section over `range some`.
    have hVmap : V.map (fun q ↦ q.val.2) = v.map some := by
      rw [hV, Ultrafilter.map_map]
      have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
      rw [hfn, ← Ultrafilter.map_map, u_map_fst]
    let σX : ℕ × ℕ → @ConvSpace (Option (ℕ × ℕ)) tX := fun p ↦
      ⟨(pure (some p), some p), le_of_eq (nhds_ultraTop_some u p).symm⟩
    let σY : ℕ → @ConvSpace (Option ℕ) tY := fun n ↦
      ⟨(pure (some n), some n), le_of_eq (nhds_ultraTop_some v n).symm⟩
    have hVeq : V = v.map σY := eq_map_section_of_map_snd v V hVmap
    refine ⟨u.map σX, ⟨?_, ?_⟩, ?_⟩
    · rw [Ultrafilter.map_map]; rfl
    · rw [hVeq, Ultrafilter.map_map, Ultrafilter.map_map]
      have hfn : (fun p : ℕ × ℕ ↦
          ((pure (some p) : Ultrafilter (Option (ℕ × ℕ))).map fMap, fMap (some p))) =
          (fun n : ℕ ↦ ((pure (some n) : Ultrafilter (Option ℕ)), some n)) ∘ Prod.fst := by
        funext p; rfl
      change u.map (fun p : ℕ × ℕ ↦
        ((pure (some p) : Ultrafilter (Option (ℕ × ℕ))).map fMap, fMap (some p))) =
        v.map (fun n : ℕ ↦ ((pure (some n) : Ultrafilter (Option ℕ)), some n))
      rw [hfn, ← Ultrafilter.map_map, u_map_fst]
    · intro U ⟨hU1, _⟩
      exact eq_map_section_of_map_snd u U hU1

lemma not_isLocalHomeoMap_fMap :
    ¬ @IsLocalHomeoMap (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  rintro ⟨_, _, hloc⟩
  obtain ⟨U, hUo, hnU, hinj⟩ := hloc none
  have hAu : some ⁻¹' U ∈ u := hUo hnU
  rw [mem_u_iff] at hAu
  have hSnonempty : {n : ℕ | {k : ℕ | (n, k) ∈ some ⁻¹' U} ∈ v}.Nonempty :=
    Ultrafilter.nonempty_of_mem hAu
  obtain ⟨n, hn⟩ := hSnonempty
  have hKinf : {k : ℕ | (n, k) ∈ some ⁻¹' U}.Infinite := infinite_of_mem_v hn
  obtain ⟨k₁, hk₁, k₂, hk₂, hne⟩ := hKinf.nontrivial
  have heq : fMap (some (n, k₁)) = fMap (some (n, k₂)) := rfl
  have hpair := hinj hk₁ hk₂ heq
  exact hne (congrArg Prod.snd (Option.some.inj hpair))

/-- **TBE-OP-3077** is false: `Option.map Prod.fst : (Option (ℕ × ℕ), ultraTop (v ⊗ v)) →
(Option ℕ, ultraTop v)` has both `f` and `Conv(f)` discrete fibrations, yet is not a local
homeomorphism. -/
theorem disproved : ¬ Opit2Ch38To55.ClementinoHofmannConvDiscreteFibrationIsLocalHomeo := by
  intro h
  exact not_isLocalHomeoMap_fMap
    (@h (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap
      isDiscreteFibration_fMap isConvDiscreteFibration_fMap)

end TopologyByExample.OpenProblems.Solutions.TbeOp3077
