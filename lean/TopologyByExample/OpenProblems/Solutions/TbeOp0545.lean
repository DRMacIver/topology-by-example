/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-0545: A compact Hausdorff space whose denumerable uniform box power is not normal

This file disproves `QagtPartQ2.NyikosWilliamsCompactUniformBoxPowerNormal` (Williams 2001;
Nyikos, *Proximal and semi-proximal spaces*, Q&A in General Topology 32(2) (2014), Problem 1,
p. 80) in ZFC.

## Proof overview

Let `Ω := TopologyByExample.OmegaOne` (the first uncountable ordinal `ω₁` as a `Type 0` type)
and let `X := Ω → Bool` carry the product uniformity of the discrete uniformity on `Bool`.
Then `X` is a compact Hausdorff uniform space (with its unique compatible uniformity).

Under the uniform box power topology `uniformBoxPowerTopology X` on `ℕ → X`, a set `S` is open
if and only if every `x ∈ S` admits a finite `F : Finset Ω` such that every `y : ℕ → X`
agreeing with `x` on `F` at all `n : ℕ` lies in `S`. Consequently, the map
`emb : (Ω → ℕ) → (ℕ → X)` given by `emb f n α := decide (n = f α)` is a closed topological
embedding of the Tychonoff product `ℕ^{ω₁}` into `(ℕ → X, uniformBoxPowerTopology X)`.

We pull back A. H. Stone's (1948) non-separable disjoint closed sets `H₀, H₁ ⊆ ℕ^{ω₁}`—where
`H_b` consists of functions taking every value `n ≠ b` at most once—along `emb` to disjoint
closed subsets `emb '' H₀` and `emb '' H₁` of `(ℕ → X, uniformBoxPowerTopology X)` and prove
by countable recursion that they admit no disjoint open neighborhoods.

## Main result

* `disproved`: `¬ NyikosWilliamsCompactUniformBoxPowerNormal`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0545

open Filter Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.QagtPartQ2

/-- Discrete uniformity on `Bool`, inducing the discrete topology. -/
private abbrev boolDiscUnif : UniformSpace Bool := ⊥

/-- The Cantor cube `2^{ω₁}` as a `Type 0` uniform space with the product uniformity. -/
private abbrev CantorCube : Type := OmegaOne → Bool

@[instance_reducible]
private def cantorCubeUnif : UniformSpace CantorCube :=
  @Pi.uniformSpace OmegaOne (fun _ => Bool) (fun _ => boolDiscUnif)

private lemma cantorCube_compact :
    @CompactSpace CantorCube cantorCubeUnif.toTopologicalSpace := by
  let _ : UniformSpace Bool := boolDiscUnif
  have _ : DiscreteTopology Bool := ⟨rfl⟩
  exact Pi.compactSpace

private lemma cantorCube_t2 :
    @T2Space CantorCube cantorCubeUnif.toTopologicalSpace := by
  let _ : UniformSpace Bool := boolDiscUnif
  have _ : DiscreteTopology Bool := ⟨rfl⟩
  exact Pi.t2Space

/-- Finite-coordinate entourage on `CantorCube`. -/
private def coordEnt (F : Finset OmegaOne) : Set (CantorCube × CantorCube) :=
  {p | ∀ α ∈ F, p.1 α = p.2 α}

private lemma uniformity_cantorCube_eq :
    @uniformity CantorCube cantorCubeUnif =
      ⨅ α : OmegaOne,
        comap (fun p : CantorCube × CantorCube => (p.1 α, p.2 α))
          (𝓟 {q : Bool × Bool | q.1 = q.2}) := by
  exact @Pi.uniformity OmegaOne (fun _ => Bool) (fun _ => boolDiscUnif)

private lemma coordEnt_mem_uniformity (F : Finset OmegaOne) :
    coordEnt F ∈ @uniformity CantorCube cantorCubeUnif := by
  rw [uniformity_cantorCube_eq]
  rw [show coordEnt F = ⋂ α ∈ (F : Set OmegaOne),
      (fun p : CantorCube × CantorCube => (p.1 α, p.2 α)) ⁻¹' {q : Bool × Bool | q.1 = q.2} by
    ext ⟨u, v⟩
    simp [coordEnt]]
  exact (biInter_mem F.finite_toSet).2 fun α _ =>
    mem_iInf_of_mem α (preimage_mem_comap (mem_principal_self _))

private lemma exists_coordEnt_of_mem_uniformity {D : Set (CantorCube × CantorCube)}
    (hD : D ∈ @uniformity CantorCube cantorCubeUnif) :
    ∃ F : Finset OmegaOne, coordEnt F ⊆ D := by
  rw [uniformity_cantorCube_eq, mem_iInf] at hD
  rcases hD with ⟨I, hIfin, V, hV, hsub⟩
  refine ⟨hIfin.toFinset, fun p hp => ?_⟩
  rw [hsub, mem_iInter]
  intro ⟨α, hα⟩
  have hVα := hV ⟨α, hα⟩
  rw [mem_comap] at hVα
  rcases hVα with ⟨W, hW, hWsub⟩
  rw [mem_principal] at hW
  exact hWsub (hW (hp α (hIfin.mem_toFinset.2 hα)))

/-- Generating family for `uniformBoxPowerTopology CantorCube`. -/
private def uboxGen : Set (Set (ℕ → CantorCube)) :=
  {S | ∀ x ∈ S, ∃ D ∈ @uniformity CantorCube cantorCubeUnif,
    ∀ y : ℕ → CantorCube, (∀ n : ℕ, (x n, y n) ∈ D) → y ∈ S}

private lemma isOpen_ubox_iff {S : Set (ℕ → CantorCube)} :
    @IsOpen (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) S ↔
      S ∈ uboxGen := by
  constructor
  · intro hS
    induction hS with
    | basic T hT => exact hT
    | univ =>
      intro x _
      exact ⟨univ, @univ_mem _ (@uniformity CantorCube cantorCubeUnif), fun _ _ => trivial⟩
    | inter T₁ T₂ _ _ ih₁ ih₂ =>
      intro x ⟨hx₁, hx₂⟩
      rcases ih₁ x hx₁ with ⟨D₁, hD₁, h₁⟩
      rcases ih₂ x hx₂ with ⟨D₂, hD₂, h₂⟩
      exact ⟨D₁ ∩ D₂, @inter_mem _ (@uniformity CantorCube cantorCubeUnif) _ _ hD₁ hD₂,
        fun y hy => ⟨h₁ y fun n => (hy n).1, h₂ y fun n => (hy n).2⟩⟩
    | sUnion 𝒮 _ ih =>
      intro x ⟨T, hT, hxT⟩
      rcases ih T hT x hxT with ⟨D, hD, h⟩
      exact ⟨D, hD, fun y hy => ⟨T, hT, h y hy⟩⟩
  · intro hS
    exact GenerateOpen.basic S hS

/-- Closed embedding `ℕ^{ω₁} ↪ (ℕ → CantorCube)`. -/
private def emb (f : OmegaOne → ℕ) : ℕ → CantorCube :=
  fun n α => decide (n = f α)

private lemma emb_injective : Function.Injective emb := by
  intro f g hfg
  funext α
  have h := congrFun (congrFun hfg (f α)) α
  simpa [emb] using h

private lemma exists_finset_of_isOpen_mem_emb {U : Set (ℕ → CantorCube)}
    (hU : @IsOpen (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) U)
    {f : OmegaOne → ℕ} (hf : emb f ∈ U) :
    ∃ F : Finset OmegaOne, ∀ g : OmegaOne → ℕ, (∀ α ∈ F, g α = f α) → emb g ∈ U := by
  rcases isOpen_ubox_iff.1 hU (emb f) hf with ⟨D, hD, hDU⟩
  rcases exists_coordEnt_of_mem_uniformity hD with ⟨F, hFD⟩
  refine ⟨F, fun g hg => hDU (emb g) fun n => hFD ?_⟩
  intro α hα
  simp [emb, hg α hα]

/-- A. H. Stone's closed sets `H₀` and `H₁` in `ℕ^{ω₁}`: every value other than `b` appears at
most once. -/
private def stoneSet (b : ℕ) : Set (OmegaOne → ℕ) :=
  {f | ∀ n : ℕ, n ≠ b → ∀ α₁ α₂ : OmegaOne, f α₁ = n → f α₂ = n → α₁ = α₂}

private lemma isClosed_image_stoneSet (b : ℕ) :
    @IsClosed (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif)
      (emb '' stoneSet b) := by
  let _ : TopologicalSpace (ℕ → CantorCube) := @uniformBoxPowerTopology CantorCube cantorCubeUnif
  rw [← isOpen_compl_iff]
  apply isOpen_ubox_iff.2
  intro x hx
  by_cases hrep : ∀ α : OmegaOne, ∃ k : ℕ, ∀ n : ℕ, x n α = decide (n = k)
  · choose f hf using hrep
    have hxf : x = emb f := by
      funext n α
      exact hf α n
    have hnot : f ∉ stoneSet b := fun hfmem => hx ⟨f, hfmem, hxf.symm⟩
    simp only [stoneSet, mem_ofPred_eq, not_forall] at hnot
    rcases hnot with ⟨k, hkb, α₁, α₂, h₁, h₂, hne⟩
    refine ⟨coordEnt {α₁, α₂}, coordEnt_mem_uniformity _, fun y hy => ?_⟩
    rintro ⟨g, hg, rfl⟩
    have hg₁ : g α₁ = k := by
      have h := hy k α₁ (by simp)
      rw [hxf] at h
      have h' : k = g α₁ := by simpa [emb, h₁] using h
      exact h'.symm
    have hg₂ : g α₂ = k := by
      have h := hy k α₂ (by simp)
      rw [hxf] at h
      have h' : k = g α₂ := by simpa [emb, h₂] using h
      exact h'.symm
    exact hne (hg k hkb α₁ α₂ hg₁ hg₂)
  · push Not at hrep
    rcases hrep with ⟨α, hα⟩
    refine ⟨coordEnt {α}, coordEnt_mem_uniformity _, fun y hy => ?_⟩
    rintro ⟨g, _, rfl⟩
    rcases hα (g α) with ⟨n, hn⟩
    exact hn (hy n α (by simp))

private lemma disjoint_image_stoneSets :
    Disjoint (emb '' stoneSet 0) (emb '' stoneSet 1) := by
  rw [Set.disjoint_left]
  rintro _ ⟨f, hf₀, rfl⟩ ⟨g, hg₁, hfg⟩
  have hfeq : g = f := emb_injective hfg
  subst hfeq
  have hinj : Function.Injective g := by
    intro α₁ α₂ h
    by_cases h0 : g α₁ = 0
    · exact hg₁ 0 (by decide) α₁ α₂ h0 (h.symm.trans h0)
    · exact hf₀ (g α₁) h0 α₁ α₂ rfl h.symm
  exact not_countable_univ (Set.countable_univ_iff.2 (Function.Injective.countable hinj))

/-- State of Stone's countable recursion: a finite domain `F` and an injection `val : Ω → ℕ` on `F`
taking values `≥ 2`. -/
private structure RecState where
  F : Finset OmegaOne
  val : OmegaOne → ℕ
  ge_two : ∀ α ∈ F, 2 ≤ val α
  inj : Set.InjOn val F

private lemma extend_recState (st : RecState) (E : Finset OmegaOne) :
    ∃ st' : RecState,
      st'.F = st.F ∪ E ∧
      (∀ α ∈ st.F, st'.val α = st.val α) := by
  classical
  let D : Finset OmegaOne := E \ st.F
  let M : ℕ := max 2 ((st.F.image st.val).sup id + 1)
  let e := Fintype.equivFin ↥D
  let val' : OmegaOne → ℕ := fun α =>
    if hα : α ∈ st.F then st.val α
    else if hD : α ∈ D then M + (e ⟨α, hD⟩).val
    else 0
  have hge : ∀ α ∈ st.F ∪ E, 2 ≤ val' α := by
    intro α hα
    by_cases h1 : α ∈ st.F
    · simp only [val', h1, ↓reduceDIte]
      exact st.ge_two α h1
    · have hD : α ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα).resolve_left h1, h1⟩
      simp only [val', h1, hD, ↓reduceDIte]
      omega
  have hltM : ∀ α ∈ st.F, st.val α < M := by
    intro α hα
    have hle : st.val α ≤ (st.F.image st.val).sup id :=
      Finset.le_sup (f := id) (Finset.mem_image_of_mem st.val hα)
    omega
  have hinj : Set.InjOn val' (st.F ∪ E : Finset OmegaOne) := by
    intro α₁ hα₁ α₂ hα₂ heq
    by_cases h1 : α₁ ∈ st.F <;> by_cases h2 : α₂ ∈ st.F
    · simp only [val', h1, h2, ↓reduceDIte] at heq
      exact st.inj h1 h2 heq
    · have hD₂ : α₂ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₂).resolve_left h2, h2⟩
      simp only [val', h1, h2, hD₂, ↓reduceDIte] at heq
      have := hltM α₁ h1
      omega
    · have hD₁ : α₁ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₁).resolve_left h1, h1⟩
      simp only [val', h1, hD₁, h2, ↓reduceDIte] at heq
      have := hltM α₂ h2
      omega
    · have hD₁ : α₁ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₁).resolve_left h1, h1⟩
      have hD₂ : α₂ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₂).resolve_left h2, h2⟩
      simp only [val', h1, hD₁, h2, hD₂, ↓reduceDIte] at heq
      have hfin : e ⟨α₁, hD₁⟩ = e ⟨α₂, hD₂⟩ := Fin.ext (Nat.add_left_cancel heq)
      exact congrArg Subtype.val (e.injective hfin)
  exact ⟨⟨st.F ∪ E, val', hge, hinj⟩, rfl, fun α hα => by simp [val', hα]⟩

private lemma not_normal_ubox_cantorCube :
    ¬ @NormalSpace (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) := by
  let _ : TopologicalSpace (ℕ → CantorCube) := @uniformBoxPowerTopology CantorCube cantorCubeUnif
  intro hNorm
  obtain ⟨U, V, hU, hV, hH₀U, hH₁V, hUV⟩ :=
    normal_separation (isClosed_image_stoneSet 0) (isClosed_image_stoneSet 1)
      disjoint_image_stoneSets
  have hstep : ∀ st : RecState, ∃ (E : Finset OmegaOne) (st' : RecState),
      (∀ g : OmegaOne → ℕ,
        (∀ α ∈ E, g α = if α ∈ st.F then st.val α else 0) → emb g ∈ U) ∧
      st'.F = st.F ∪ E ∧
      (∀ α ∈ st.F, st'.val α = st.val α) := by
    intro st
    classical
    let x : OmegaOne → ℕ := fun α => if α ∈ st.F then st.val α else 0
    have hx : x ∈ stoneSet 0 := by
      intro n hn α₁ α₂ h₁ h₂
      have hα₁ : α₁ ∈ st.F := by
        by_contra hc
        simp [x, hc] at h₁
        exact hn h₁.symm
      have hα₂ : α₂ ∈ st.F := by
        by_contra hc
        simp [x, hc] at h₂
        exact hn h₂.symm
      simp only [x, hα₁, hα₂, ↓reduceIte] at h₁ h₂
      exact st.inj hα₁ hα₂ (h₁.trans h₂.symm)
    obtain ⟨E, hEU⟩ := exists_finset_of_isOpen_mem_emb hU (hH₀U ⟨x, hx, rfl⟩)
    obtain ⟨st', hF', hval'⟩ := extend_recState st E
    exact ⟨E, st', hEU, hF', hval'⟩
  choose stepE stepSt hstepU hstepF hstepVal using hstep
  let st : ℕ → RecState := Nat.rec
    ⟨∅, fun _ => 0, fun _ h => False.elim (Finset.notMem_empty _ h),
      fun _ h => False.elim (Finset.notMem_empty _ h)⟩
    (fun _ prev => stepSt prev)
  have hF_mono : ∀ {m n : ℕ}, m ≤ n → (st m).F ⊆ (st n).F := by
    intro m n hmn
    induction hmn with
    | refl => exact Finset.Subset.refl _
    | step _ ih =>
      refine Finset.Subset.trans ih ?_
      change (st _).F ⊆ (stepSt (st _)).F
      rw [hstepF]
      exact Finset.subset_union_left
  have hval_coh : ∀ {m n : ℕ}, m ≤ n → ∀ α ∈ (st m).F, (st n).val α = (st m).val α := by
    intro m n hmn
    induction hmn with
    | refl => intro _ _; rfl
    | step hle ih =>
      intro α hα
      have hα' : α ∈ (st _).F := hF_mono hle hα
      exact (hstepVal (st _) α hα').trans (ih α hα)
  classical
  let y : OmegaOne → ℕ := fun α =>
    if h : ∃ k : ℕ, α ∈ (st k).F then (st (Nat.find h)).val α else 1
  have hy_eq : ∀ k : ℕ, ∀ α ∈ (st k).F, y α = (st k).val α := by
    intro k α hα
    have hex : ∃ m : ℕ, α ∈ (st m).F := ⟨k, hα⟩
    simp only [y, hex, ↓reduceDIte]
    have hle : Nat.find hex ≤ k := Nat.find_min' hex hα
    exact (hval_coh hle α (Nat.find_spec hex)).symm
  have hy : y ∈ stoneSet 1 := by
    intro n hn α₁ α₂ h₁ h₂
    have hex₁ : ∃ k : ℕ, α₁ ∈ (st k).F := by
      by_contra hc
      simp only [y, hc, ↓reduceDIte] at h₁
      exact hn h₁.symm
    have hex₂ : ∃ k : ℕ, α₂ ∈ (st k).F := by
      by_contra hc
      simp only [y, hc, ↓reduceDIte] at h₂
      exact hn h₂.symm
    rcases hex₁ with ⟨k₁, hk₁⟩
    rcases hex₂ with ⟨k₂, hk₂⟩
    let k := max k₁ k₂
    have hmem₁ : α₁ ∈ (st k).F := hF_mono (le_max_left _ _) hk₁
    have hmem₂ : α₂ ∈ (st k).F := hF_mono (le_max_right _ _) hk₂
    rw [hy_eq k α₁ hmem₁] at h₁
    rw [hy_eq k α₂ hmem₂] at h₂
    exact (st k).inj hmem₁ hmem₂ (h₁.trans h₂.symm)
  obtain ⟨B, hBV⟩ := exists_finset_of_isOpen_mem_emb hV (hH₁V ⟨y, hy, rfl⟩)
  let idx : OmegaOne → ℕ := fun α =>
    if h : ∃ m : ℕ, α ∈ (st m).F then Nat.find h else 0
  let k : ℕ := B.sup idx
  have hBk : ∀ α ∈ B, (∃ m : ℕ, α ∈ (st m).F) → α ∈ (st k).F := by
    intro α hα hex
    have hle : Nat.find hex ≤ k := by
      have : idx α ≤ k := Finset.le_sup (f := idx) hα
      simpa [idx, hex] using this
    exact hF_mono hle (Nat.find_spec hex)
  let E : Finset OmegaOne := stepE (st k)
  let xk : OmegaOne → ℕ := fun α => if α ∈ (st k).F then (st k).val α else 0
  let g : OmegaOne → ℕ := fun α => if α ∈ E then xk α else y α
  have hgU : emb g ∈ U :=
    hstepU (st k) g fun α hα => by
      have hαE : α ∈ E := hα
      simp [g, xk, hαE]
  have hgV : emb g ∈ V := by
    apply hBV g
    intro α hα
    by_cases hE : α ∈ E
    · have hmemF : α ∈ (st (k + 1)).F := by
        change α ∈ (stepSt (st k)).F
        rw [hstepF]
        exact Finset.mem_union_right _ hE
      have hmemFk : α ∈ (st k).F := hBk α hα ⟨k + 1, hmemF⟩
      simp only [g, hE, ↓reduceIte, xk, hmemFk]
      exact (hy_eq k α hmemFk).symm
    · simp [g, hE]
  exact Set.disjoint_left.1 hUV hgU hgV

/-- **Disproof of TBE-OP-0545 (`NyikosWilliamsCompactUniformBoxPowerNormal`)**:
the denumerable uniform box power of the compact Hausdorff Cantor cube `2^{ω₁}` is not normal. -/
theorem disproved : ¬ NyikosWilliamsCompactUniformBoxPowerNormal := by
  intro h
  have hNorm := @h CantorCube cantorCubeUnif cantorCube_compact cantorCube_t2
  exact not_normal_ubox_cantorCube hNorm

end TopologyByExample.OpenProblems.Solutions.TbeOp0545
