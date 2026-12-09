/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-4554: Cartesian-closed subcategory of `Conv` with functorial specialization preorder

We prove `QagtPartQ3.YaoCartesianClosedConvSubcatFunctorialSpec` (Yao, QAGT 41(1), Question, p. 5):
there exists a full subcategory `𝒞` of convergence spaces containing all topological spaces, closed
under binary products and admitting continuous-evaluation exponential objects, on which every
continuous map preserves the specialization preorder `≤_lim`.

## Construction

Define `SpecClosed X lim` to hold when `(X, lim)` is a convergence space (`IsConvStruct X lim`)
whose specialization preorder is determined by principal filters:
`∀ x y : X, y ∈ lim (pure x) → convSpecLe lim x y`.

1. **Contains `Top`:** For any topological space `X`, `pure x ≤ 𝓝 y` implies `𝓝 x ≤ 𝓝 y`, so any
   filter `ℱ ≤ 𝓝 x` also satisfies `ℱ ≤ 𝓝 y`.
2. **Functorial specialization preorder:** If `x₁ ≤_lim x₂`, then `x₂ ∈ limX (pure x₁)`, so by
   continuity `f x₂ ∈ limY (pure (f x₁))`, which by `SpecClosed Y limY` yields `f x₁ ≤_lim f x₂`.
3. **Binary products:** Product convergence is defined coordinatewise and immediately preserves
   `SpecClosed`.
4. **Exponentials:** On `Exp = {f : X → Y // IsConvCont limX limY f}`, continuous convergence
   `f ∈ limExp Φ ↔ ∀ ℱ x, x ∈ limX ℱ → f x ∈ limY (map ev (Φ ×ˢ ℱ))` is a convergence structure
   that satisfies `SpecClosed` (using `pure f ×ˢ pure x = pure (f, x)` and `SpecClosed Y limY`),
   makes evaluation continuous (via `ℋ ≤ map fst ℋ ×ˢ map snd ℋ`), and admits continuous currying.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4554

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Filter Topology

/-- Convergence spaces whose specialization preorder is determined by principal filters. -/
def SpecClosed (X : Type) (lim : Filter X → Set X) : Prop :=
  IsConvStruct X lim ∧ ∀ x y : X, y ∈ lim (pure x) → convSpecLe lim x y

/-- Product convergence structure on `X × Y`. -/
def limProd {X Y : Type} (limX : Filter X → Set X) (limY : Filter Y → Set Y) :
    Filter (X × Y) → Set (X × Y) :=
  fun ℱ ↦ {p : X × Y | p.1 ∈ limX (Filter.map Prod.fst ℱ) ∧ p.2 ∈ limY (Filter.map Prod.snd ℱ)}

/-- Continuous convergence structure on the space of continuous maps `X → Y`. -/
def limExp {X Y : Type} (limX : Filter X → Set X) (limY : Filter Y → Set Y) :
    Filter {f : X → Y // IsConvCont limX limY f} →
      Set {f : X → Y // IsConvCont limX limY f} :=
  fun Φ ↦ {f | ∀ (ℱ : Filter X) (x : X), x ∈ limX ℱ →
    f.val x ∈ limY (Filter.map (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2)
      (Φ ×ˢ ℱ))}

lemma map_fst_prod_le {X Y : Type} (ℱ : Filter X) (𝒢 : Filter Y) :
    Filter.map Prod.fst (ℱ ×ˢ 𝒢) ≤ ℱ := by
  intro s hs
  exact Filter.mem_prod_iff.mpr ⟨s, hs, Set.univ, Filter.univ_mem, fun _ hp ↦ hp.1⟩

lemma map_snd_prod_le {X Y : Type} (ℱ : Filter X) (𝒢 : Filter Y) :
    Filter.map Prod.snd (ℱ ×ˢ 𝒢) ≤ 𝒢 := by
  intro t ht
  exact Filter.mem_prod_iff.mpr ⟨Set.univ, Filter.univ_mem, t, ht, fun _ hp ↦ hp.2⟩

lemma map_mk_le_pure_prod {X Y : Type} (x : X) (𝒢 : Filter Y) :
    Filter.map (fun y : Y ↦ (x, y)) 𝒢 ≤ pure x ×ˢ 𝒢 := by
  intro s hs
  rw [Filter.mem_map]
  obtain ⟨A, hA, B, hB, hAB⟩ := Filter.mem_prod_iff.mp hs
  exact Filter.mem_of_superset hB fun y hy ↦ hAB (show (x, y) ∈ A ×ˢ B from ⟨hA, hy⟩)

/-- Every topological space lies in `SpecClosed`. -/
lemma specClosed_top (X : Type) [TopologicalSpace X] :
    SpecClosed X (fun ℱ ↦ {x : X | ℱ ≤ 𝓝 x}) := by
  refine ⟨⟨fun x ↦ pure_le_nhds x, fun _ _ hle _ hx ↦ hle.trans hx⟩, ?_⟩
  intro x y hxy ℱ hℱ
  have hle : 𝓝 x ≤ 𝓝 y := by
    intro s hs
    obtain ⟨t, hts, hto, hyt⟩ := mem_nhds_iff.mp hs
    have hxt : x ∈ t := hxy (hto.mem_nhds hyt)
    exact Filter.mem_of_superset (hto.mem_nhds hxt) hts
  exact hℱ.trans hle

/-- Every continuous map between `SpecClosed` spaces preserves `convSpecLe`. -/
lemma convSpecLe_map {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) {f : X → Y}
    (hf : IsConvCont limX limY f) {x₁ x₂ : X} (hspec : convSpecLe limX x₁ x₂) :
    convSpecLe limY (f x₁) (f x₂) := by
  have hx₂ : x₂ ∈ limX (pure x₁) := hspec (pure x₁) (hX.1.1 x₁)
  have hfx₂ : f x₂ ∈ limY (pure (f x₁)) := by
    simpa only [Filter.map_pure] using hf (pure x₁) x₂ hx₂
  exact hY.2 (f x₁) (f x₂) hfx₂

/-- `SpecClosed` is closed under binary products. -/
lemma specClosed_prod {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) :
    SpecClosed (X × Y) (limProd limX limY) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro p
    exact ⟨by simpa only [Filter.map_pure] using hX.1.1 p.1,
      by simpa only [Filter.map_pure] using hY.1.1 p.2⟩
  · intro ℱ 𝒢 hle p hp
    exact ⟨hX.1.2 _ _ (Filter.map_mono hle) hp.1, hY.1.2 _ _ (Filter.map_mono hle) hp.2⟩
  · intro p q hq ℱ hp
    have hq1 : q.1 ∈ limX (pure p.1) := by simpa only [Filter.map_pure] using hq.1
    have hq2 : q.2 ∈ limY (pure p.2) := by simpa only [Filter.map_pure] using hq.2
    exact ⟨hX.2 p.1 q.1 hq1 _ hp.1, hY.2 p.2 q.2 hq2 _ hp.2⟩

/-- Continuous convergence on `Exp` lies in `SpecClosed`. -/
lemma specClosed_limExp {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) :
    SpecClosed {f : X → Y // IsConvCont limX limY f} (limExp limX limY) := by
  let ev : {f : X → Y // IsConvCont limX limY f} × X → Y := fun p ↦ p.1.val p.2
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro f ℱ x hx
    have hle : Filter.map ev (pure f ×ˢ ℱ) ≤ Filter.map f.val ℱ := by
      intro s hs
      exact Filter.mem_prod_iff.mpr
        ⟨{f}, Filter.mem_pure.mpr rfl, f.val ⁻¹' s, hs, fun p hp ↦ by
          have hp1 : p.1 = f := hp.1
          change p.1.val p.2 ∈ s
          rw [hp1]
          exact hp.2⟩
    exact hY.1.2 _ _ hle (f.property ℱ x hx)
  · intro Φ₁ Φ₂ hle f hf ℱ x hx
    exact hY.1.2 _ _ (Filter.map_mono (Filter.prod_mono hle le_rfl)) (hf ℱ x hx)
  · intro f g hg Φ hf ℱ x hx
    have hgx : g.val x ∈ limY (pure (f.val x)) := by
      have h := hg (pure x) x (hX.1.1 x)
      rwa [Filter.prod_pure_pure, Filter.map_pure] at h
    exact hY.2 (f.val x) (g.val x) hgx _ (hf ℱ x hx)

/-- Evaluation `Exp × X → Y` is continuous with respect to `limExp`. -/
lemma isConvCont_eval {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hY : SpecClosed Y limY) :
    IsConvCont (limProd (limExp limX limY) limX) limY
      (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2) := by
  intro ℋ p hp
  have hle : ℋ ≤ Filter.map Prod.fst ℋ ×ˢ Filter.map Prod.snd ℋ :=
    Filter.le_prod.mpr ⟨le_rfl, le_rfl⟩
  exact hY.1.2 _ _ (Filter.map_mono hle) (hp.1 (Filter.map Prod.snd ℋ) p.2 hp.2)

/-- Currying a continuous map `Z × X → Y` yields a continuous map `Z → Exp`. -/
lemma exists_curry {X Y Z : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    {limZ : Filter Z → Set Z} (hX : SpecClosed X limX) (hY : SpecClosed Y limY)
    (hZ : SpecClosed Z limZ) {g : Z × X → Y}
    (hg : IsConvCont (limProd limZ limX) limY g) :
    ∃ h : Z → {f : X → Y // IsConvCont limX limY f},
      IsConvCont limZ (limExp limX limY) h ∧ ∀ z x, (h z).val x = g (z, x) := by
  have hslice : ∀ z : Z, IsConvCont limX limY (fun x ↦ g (z, x)) := by
    intro z ℱ x hx
    have hprod : (z, x) ∈ limProd limZ limX (pure z ×ˢ ℱ) :=
      ⟨hZ.1.2 _ _ (map_fst_prod_le (pure z) ℱ) (hZ.1.1 z),
       hX.1.2 _ _ (map_snd_prod_le (pure z) ℱ) hx⟩
    have hg' := hg (pure z ×ˢ ℱ) (z, x) hprod
    have hle : Filter.map (fun x ↦ g (z, x)) ℱ ≤ Filter.map g (pure z ×ˢ ℱ) := by
      have heq : Filter.map (fun x ↦ g (z, x)) ℱ =
          Filter.map g (Filter.map (fun x ↦ (z, x)) ℱ) := by
        rw [Filter.map_map]
        rfl
      rw [heq]
      exact Filter.map_mono (map_mk_le_pure_prod z ℱ)
    exact hY.1.2 _ _ hle hg'
  let h : Z → {f : X → Y // IsConvCont limX limY f} := fun z ↦ ⟨fun x ↦ g (z, x), hslice z⟩
  refine ⟨h, ?_, fun _ _ ↦ rfl⟩
  intro 𝒢 z hz ℱ x hx
  have hprod : (z, x) ∈ limProd limZ limX (𝒢 ×ˢ ℱ) :=
    ⟨hZ.1.2 _ _ (map_fst_prod_le 𝒢 ℱ) hz, hX.1.2 _ _ (map_snd_prod_le 𝒢 ℱ) hx⟩
  have hg' := hg (𝒢 ×ˢ ℱ) (z, x) hprod
  have hmap : Filter.map (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2)
      (Filter.map h 𝒢 ×ˢ ℱ) = Filter.map g (𝒢 ×ˢ ℱ) := by
    conv_lhs => rw [← Filter.map_id (f := ℱ)]
    rw [Filter.prod_map_map_eq, Filter.map_map]
    rfl
  rw [hmap]
  exact hg'

/-- **TBE-OP-4554** is true: the full subcategory `SpecClosed` of convergence spaces whose
specialization preorder is determined by principal filters is Cartesian closed, contains `Top`,
and has functorial specialization preorder. -/
theorem proved : QagtPartQ3.YaoCartesianClosedConvSubcatFunctorialSpec := by
  refine ⟨SpecClosed, fun _ _ h ↦ h.1, specClosed_top, ?_, ?_, ?_⟩
  · intro _ _ _ _ hX hY _ hf _ _ hspec
    exact convSpecLe_map hX hY hf hspec
  · intro _ _ _ _ hX hY
    exact specClosed_prod hX hY
  · intro X limX Y limY hX hY
    refine ⟨limExp limX limY, specClosed_limExp hX hY, isConvCont_eval hY, ?_⟩
    intro Z limZ hZ g hg
    exact exists_curry hX hY hZ hg

end TopologyByExample.OpenProblems.Solutions.TbeOp4554
