module

public import Mathlib
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_4
public import Engelking.Glossary.S1_6
public import Engelking.Glossary.S2_3
public import Engelking.Glossary.S2_5

@[expose] public section

/-!
# Glossary for Engelking, Section 2.6 (Function spaces)

Conventions as in `S1_1`. Item ids refer to `items/2.6.json`.

**`Y^X` is the set of continuous maps** (the book says so at the start of §2.6), i.e. Mathlib's `C(X, Y)`.
(Corrected after the proof stage: the first version used all functions `X → Y`; see docs/DECISIONS.md D4.)

* `C(X, Y)` carries Mathlib's compact-open topology as an instance, which is not one of this section's
  topologies. The section's topologies are therefore named explicitly:
  - `pointwiseTopology X Y`, the topology of pointwise convergence (induced from the product `X → Y`);
  - `uniformTopology X`, the topology of uniform convergence on `ℝ^X = C(X, ℝ)` (induced from the
    uniform topology on all functions); `closure_uniformTopology` gives the book's formula (1):
    the closure of `A` is the set of uniform limits of sequences in `A`.
  Statements must name them, e.g. `IsOpen[uniformTopology X] U`, `@closure _ (pointwiseTopology X Y) A`.
* `M(A,B)` is `Mset A B`; the base of the pointwise topology is `pointwiseBase X Y`.
* `Φ_g`, `Ψ_h`, `Ω`, `i_Y`, `∇` are `Phi`, `Psi`, `evaluationMap`, `iPoint`, `nablaMap`, all on `C(·,·)`.
* Proper / admissible / acceptable topologies on `C(X, Y)`: `IsProperTopology O`, `IsAdmissibleTopology O`,
  `IsAcceptableTopology O`. `Λ` is `ContinuousMap.curry`; `Λ⁻¹(g)` is `fun p => g p.1 p.2`.
* The `…Fun` names (`MsetFun`, `uniformTopologyFun`, …) are the same notions on all functions `X → Y`.
  They are auxiliary, used to build the book's notions; book statements should not use them.
* Nets for continuous convergence use `Net.{u, max u v}` for the nets in `X` (see D5).
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v

/-! ### Sets `M(A,B)` and the topology of pointwise convergence -/

section Pointwise

variable {X Y : Type*}

/-- Engelking 2.6.D.M-notation: `M(A,B) = {f ∈ Y^X : f(A) ⊂ B}` for `A ⊂ X`, `B ⊂ Y`. -/
def MsetFun (A : Set X) (B : Set Y) : Set (X → Y) := {f | f '' A ⊆ B}

/-- Engelking 2.6.D.M-notation (bridge): `f ∈ M(A,B)` iff `f x ∈ B` for every `x ∈ A`. -/
theorem mem_MsetFun_iff {A : Set X} {B : Set Y} {f : X → Y} :
    f ∈ MsetFun A B ↔ ∀ x ∈ A, f x ∈ B := by
  show f '' A ⊆ B ↔ _
  exact ⟨fun h x hx => h ⟨x, hx, rfl⟩, fun h y hy => by
    obtain ⟨x, hx, rfl⟩ := hy
    exact h x hx⟩

/-- Engelking 2.6.D.pointwise-topology (bridge): the sets `M(A,B)` with `A` finite and `B` open
are open in the topology of pointwise convergence `Pi.topologicalSpace` on `X → Y`. -/
theorem isOpen_MsetFun [TopologicalSpace Y] {A : Set X} {B : Set Y} (hA : A.Finite) (hB : IsOpen B) :
    IsOpen (MsetFun A B) := by
  have e : MsetFun A B = ⋂ x ∈ A, (fun f : X → Y => f x) ⁻¹' B := by
    ext f
    simp [mem_MsetFun_iff]
  rw [e]
  exact hA.isOpen_biInter fun x _ => by
    have hc : Continuous (fun f : X → Y => f x) := continuous_apply x
    exact hc.isOpen_preimage B hB

/-- Engelking 2.6.D.pointwise-topology: the family `𝓑` of all sets `⋂_{i=1}^k M(A_i,U_i)` where
`A_i` is finite and `U_i` is open in `Y`. (Here `k : ℕ`, and `k = 0` gives the whole space.) -/
def pointwiseBaseFun (X Y : Type*) [TopologicalSpace Y] : Set (Set (X → Y)) :=
  {S | ∃ (k : ℕ) (A : Fin k → Set X) (U : Fin k → Set Y),
    (∀ i, (A i).Finite ∧ IsOpen (U i)) ∧ S = ⋂ i, MsetFun (A i) (U i)}

/-- Engelking 2.6.D.pointwise-topology (bridge): `pointwiseBaseFun X Y` is a base for the topology of
pointwise convergence, which is Mathlib's default topology on `X → Y`. -/
theorem isTopologicalBasis_pointwiseBaseFun (X Y : Type*) [TopologicalSpace Y] :
    IsTopologicalBasis (pointwiseBaseFun X Y) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro S ⟨k, A, U, hAU, rfl⟩
    exact isOpen_iInter_of_finite fun i => isOpen_MsetFun (hAU i).1 (hAU i).2
  · intro a u ha hu
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hu a ha
    let e := Fintype.equivFin (↥I)
    refine ⟨⋂ i : Fin (Fintype.card I),
        MsetFun {((e.symm i : I) : X)} (v ((e.symm i : I) : X)), ⟨Fintype.card I,
        fun i => {((e.symm i : I) : X)}, fun i => v ((e.symm i : I) : X),
        fun i => ⟨Set.finite_singleton _, (hv _ (e.symm i).2).1⟩, rfl⟩, ?_, ?_⟩
    · refine Set.mem_iInter.2 fun i => mem_MsetFun_iff.2 fun x hx => ?_
      rw [Set.mem_singleton_iff.1 hx]
      exact (hv _ (e.symm i).2).2
    · intro g hg
      apply hsub
      refine Set.mem_pi.2 fun x hx => ?_
      have h1 := Set.mem_iInter.1 hg (e ⟨x, Finset.mem_coe.1 hx⟩)
      have h2 := mem_MsetFun_iff.1 h1 _ (Set.mem_singleton _)
      simpa using h2

end Pointwise

/-! ### Closure operator and topology of uniform convergence on `ℝ^X` -/

section Uniform

variable {X : Type u}

/-- Engelking 2.6.D.closure-uniform: for `A ⊂ ℝ^X`, `f ∈ Ā` iff `f = lim f_i` for some sequence
`f_i ∈ A` (`i = 1, 2, …`; here indexed from `0`, which does not change the limit), i.e. the
sequence converges uniformly to `f`. -/
def uniformClosureFun (A : Set (X → ℝ)) : Set (X → ℝ) :=
  {f | ∃ fi : ℕ → X → ℝ, (∀ i, fi i ∈ A) ∧ IsUniformLimit fi f}

/-- Engelking 2.6.D.closure-uniform (bridge, auxiliary): `f ∈ Ā` iff for every `ε > 0` some
`g ∈ A` satisfies `|f(x) - g(x)| < ε` for all `x`. -/
theorem mem_uniformClosureFun_iff {A : Set (X → ℝ)} {f : X → ℝ} :
    f ∈ uniformClosureFun A ↔ ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε := by
  constructor
  · rintro ⟨fi, hA, hlim⟩ ε hε
    obtain ⟨k, hk⟩ := hlim ε hε
    exact ⟨fi k, hA k, fun x => hk x k le_rfl⟩
  · intro h
    choose g hgA hg using fun n : ℕ => h (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨g, hgA, ?_⟩
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun x i hi => ?_⟩
    have hNi : (N : ℝ) ≤ i := by exact_mod_cast hi
    have hle : (1 : ℝ) / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact ((hg i x).trans_le hle).trans hN

/-- Engelking 2.6.D.closure-uniform (bridge, auxiliary): the complement of `Ā` in terms of
`ε`-balls: `f ∉ Ā` iff some `ε > 0` has `|f(x) - g(x)| ≥ ε` at some `x`, for every `g ∈ A`. -/
theorem not_mem_uniformClosureFun_iff {A : Set (X → ℝ)} {f : X → ℝ} :
    f ∉ uniformClosureFun A ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ g ∈ A, ∃ x, ε ≤ |f x - g x| := by
  simp only [mem_uniformClosureFun_iff, not_forall, exists_prop, not_exists, not_and, not_lt]

theorem subset_uniformClosureFun {A : Set (X → ℝ)} : A ⊆ uniformClosureFun A := fun f hf =>
  mem_uniformClosureFun_iff.2 fun ε hε => ⟨f, hf, fun x => by simp [hε]⟩

theorem uniformClosureFun_mono {A B : Set (X → ℝ)} (h : A ⊆ B) :
    uniformClosureFun A ⊆ uniformClosureFun B := fun f hf =>
  mem_uniformClosureFun_iff.2 fun ε hε => by
    obtain ⟨g, hg, hfg⟩ := mem_uniformClosureFun_iff.1 hf ε hε
    exact ⟨g, h hg, hfg⟩

theorem uniformClosureFun_empty : uniformClosureFun (∅ : Set (X → ℝ)) = ∅ := by
  ext f
  constructor
  · intro hf
    obtain ⟨g, hg, -⟩ := mem_uniformClosureFun_iff.1 hf 1 one_pos
    simp at hg
  · intro hf
    simp at hf

theorem uniformClosureFun_union (A B : Set (X → ℝ)) :
    uniformClosureFun (A ∪ B) = uniformClosureFun A ∪ uniformClosureFun B := by
  apply subset_antisymm
  · intro f hf
    by_contra hnot
    simp only [mem_union, not_or] at hnot
    obtain ⟨ε₁, hε₁, h₁⟩ := not_mem_uniformClosureFun_iff.1 hnot.1
    obtain ⟨ε₂, hε₂, h₂⟩ := not_mem_uniformClosureFun_iff.1 hnot.2
    obtain ⟨g, hg, hfg⟩ := mem_uniformClosureFun_iff.1 hf (min ε₁ ε₂) (lt_min hε₁ hε₂)
    rcases hg with hgA | hgB
    · obtain ⟨x, hx⟩ := h₁ g hgA
      have h3 := hfg x
      have h4 := min_le_left ε₁ ε₂
      linarith
    · obtain ⟨x, hx⟩ := h₂ g hgB
      have h3 := hfg x
      have h4 := min_le_right ε₁ ε₂
      linarith
  · exact union_subset (uniformClosureFun_mono subset_union_left)
      (uniformClosureFun_mono subset_union_right)

theorem uniformClosureFun_uniformClosureFun (A : Set (X → ℝ)) :
    uniformClosureFun (uniformClosureFun A) = uniformClosureFun A := by
  apply subset_antisymm
  · intro f hf
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    obtain ⟨g, hg, hfg⟩ := mem_uniformClosureFun_iff.1 hf (ε / 2) (by linarith)
    obtain ⟨k, hk, hgk⟩ := mem_uniformClosureFun_iff.1 hg (ε / 2) (by linarith)
    refine ⟨k, hk, fun x => ?_⟩
    have h1 := hfg x
    have h2 := hgk x
    have h3 := abs_add_le (f x - g x) (g x - k x)
    rw [show f x - g x + (g x - k x) = f x - k x by ring] at h3
    linarith
  · exact fun f hf => subset_uniformClosureFun hf

/-- Engelking 2.6.1: the operator `Ā` of formula (1) satisfies (CO1)-(CO4) on `ℝ^X`. -/
theorem uniformClosureFun_axioms :
    ClosureOpAxioms (uniformClosureFun (X := X)) :=
  ⟨uniformClosureFun_empty, fun _ => subset_uniformClosureFun,
    fun A B => uniformClosureFun_union A B, uniformClosureFun_uniformClosureFun⟩

/-- Engelking 2.6.D.uniform-topology: the topology of uniform convergence on `ℝ^X`, i.e. the
topology generated by the closure operator `uniformClosureFun` (Proposition 1.2.7 construction).
It is a `def`, not an instance, because `X → ℝ` already has the pointwise topology. -/
@[instance_reducible]
def uniformTopologyFun (X : Type u) : TopologicalSpace (X → ℝ) :=
  topologyOfClosureOp (uniformClosureFun (X := X))

/-- Engelking 2.6.D.uniform-topology (bridge): a set is closed in the topology of uniform
convergence iff it is fixed by `uniformClosureFun`. -/
theorem isClosed_uniformTopologyFun_iff {F : Set (X → ℝ)} :
    IsClosed[uniformTopologyFun X] F ↔ uniformClosureFun F = F :=
  uniformClosureFun_axioms.isClosed_topologyOfClosureOp_iff

/-- Engelking 2.6.D.uniform-topology (bridge): a set is open in the topology of uniform
convergence iff its complement is fixed by `uniformClosureFun`. -/
theorem isOpen_uniformTopologyFun_iff {U : Set (X → ℝ)} :
    IsOpen[uniformTopologyFun X] U ↔ uniformClosureFun Uᶜ = Uᶜ :=
  uniformClosureFun_axioms.isOpen_topologyOfClosureOp_iff

/-- Engelking 2.6.D.closure-uniform / 2.6.D.uniform-topology (bridge): the closure in the topology
of uniform convergence is `uniformClosureFun`. -/
theorem closure_uniformTopologyFun (A : Set (X → ℝ)) :
    @closure (X → ℝ) (uniformTopologyFun X) A = uniformClosureFun A :=
  uniformClosureFun_axioms.closure_eq A

/-- Engelking 2.6.D.uniform-base: `U_i(f) = {g ∈ ℝ^X : there is a < 1/i with |f(x) - g(x)| < a
for all x ∈ X}`, for `i = 1, 2, …` (so `i : ℕ+`). -/
def uniformBallFun (f : X → ℝ) (i : ℕ+) : Set (X → ℝ) :=
  {g | ∃ a : ℝ, a < 1 / ((i : ℕ) : ℝ) ∧ ∀ x, |f x - g x| < a}

end Uniform

/-! ### Maps induced by continuous maps; evaluation; `∇`, `Δ`, `i_Y` -/

section Induced

/-- Engelking 2.6.D.PhiFun-PsiFun: `Φ_g(f) = g ∘ f` for `f ∈ Y^X`. (Engelking takes `g` continuous.) -/
def PhiFun {X Y Z : Type*} (g : Y → Z) : (X → Y) → (X → Z) := fun f => g ∘ f

/-- Engelking 2.6.D.PhiFun-PsiFun: `Ψ_h(f) = f ∘ h` for `f ∈ Y^X`, where `h : T → X`.
(Engelking takes `h` continuous.) -/
def PsiFun {X Y T : Type*} (h : T → X) : (X → Y) → (T → Y) := fun f => f ∘ h

theorem PhiFun_apply {X Y Z : Type*} (g : Y → Z) (f : X → Y) (x : X) : PhiFun g f x = g (f x) := rfl

theorem PsiFun_apply {X Y T : Type*} (h : T → X) (f : X → Y) (t : T) : PsiFun h f t = f (h t) := rfl

/-- Engelking 2.6.D.evaluation-mapping: the evaluation mapping `Ω(f, x) = f(x)` of `Y^X`. -/
def evaluationMapFun (X Y : Type*) : (X → Y) × X → Y := fun p => p.1 p.2

/-- Engelking 2.6.D.i_Y-homeomorphism: `i_Y(y)` is the element of `Y^{p}` with value `y`, where the
one-point space `{p}` is `Unit`. -/
def iPointFun (Y : Type*) : Y → (Unit → Y) := fun y _ => y

/-- Engelking 2.6.D.nabla-Delta-bijections: the combination `∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}`,
`∇(f)(⟨s, x⟩) = f_s(x)`, where `⊕_s X_s` is Mathlib's `Sigma` type. -/
def nablaMapFun {S : Type u} {X : S → Type u} {Y : Type u} (f : ∀ s, X s → Y) :
    (Σ s, X s) → Y :=
  fun p => f p.1 p.2

-- Engelking 2.6.D.nabla-Delta-bijections: the diagonal `Δ : ∏_s Y_s^X → (∏_s Y_s)^X` is
-- Section 2.3's `diagonalMap` (`fun f x s => f s x`); no new name is defined for it.

end Induced

/-! ### Proper, admissible and acceptable topologies on `Y^X` -/

section ProperAdmissible

/-- Engelking 2.6.D.proper: a topology `O` on `Y^X` is *proper* if for every space `Z` and every
continuous `f : Z × X → Y`, the exponential image `Λ(f) : Z → Y^X` is continuous with respect to `O`.
Here `Λ` is `Function.curry`. -/
def IsProperTopologyFun {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace (X → Y)) : Prop :=
  ∀ (Z : Type u) [TopologicalSpace Z] (f : Z × X → Y), Continuous f →
    @Continuous Z (X → Y) _ O (Function.curry f)

/-- Engelking 2.6.D.admissible: a topology `O` on `Y^X` is *admissible* if for every space `Z` and
every `O`-continuous `g : Z → Y^X`, the map `Λ⁻¹(g) = Function.uncurry g : Z × X → Y` is
continuous. -/
def IsAdmissibleTopologyFun {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace (X → Y)) : Prop :=
  ∀ (Z : Type u) [TopologicalSpace Z] (g : Z → X → Y),
    @Continuous Z (X → Y) _ O g → Continuous (Function.uncurry g)

/-- Engelking 2.6.D.acceptable: an *acceptable* topology on `Y^X` is one that is both proper and
admissible. -/
def IsAcceptableTopologyFun {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace (X → Y)) : Prop :=
  IsProperTopologyFun O ∧ IsAdmissibleTopologyFun O

end ProperAdmissible

/-! ### Continuous convergence of nets in `Y^X` -/

section ContinuousConvergence

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 2.6.D.continuous-convergence: a net `{f_σ}` (given by `F : Net (X → Y)`) converges
continuously to `f : X → Y` if for every net `{x_σ'}` in `X` (indexed in `Type (max u v)`, see D5)
and every `x` in `lim x_σ'`, the net `{f_σ(x_σ')}` indexed by `Σ × Σ'` with the product order
converges to `f(x)`. The convergence of this net is spelled out with neighbourhoods. -/
def IsContinuousConvergenceFun (F : Net.{u, v} (X → Y)) (f : X → Y) : Prop :=
  ∀ (N : Net.{u, max u v} X) (x : X), N.IsLimit x →
    ∀ U : Set Y, IsNbhd (f x) U →
      ∃ p₀ : F.Idx × N.Idx, ∀ p : F.Idx × N.Idx, p₀ ≤ p → F.pt p.1 (N.pt p.2) ∈ U

end ContinuousConvergence


/-! ### The book's function spaces: `Y^X = C(X, Y)` -/

section BookFunctionSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 2.6.D.M-notation: `M(A,B) = {f ∈ Y^X : f(A) ⊂ B}`, for continuous `f`. -/
def Mset (A : Set X) (B : Set Y) : Set C(X, Y) := {f | f '' A ⊆ B}

theorem mem_Mset_iff {A : Set X} {B : Set Y} {f : C(X, Y)} : f ∈ Mset A B ↔ ∀ x ∈ A, f x ∈ B :=
  Set.image_subset_iff

/-- Engelking 2.6.D.pointwise-topology: the topology of pointwise convergence on `Y^X = C(X, Y)`,
the topology induced from the product `∏_{x ∈ X} Y`. -/
@[instance_reducible]
def pointwiseTopology (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace C(X, Y) :=
  TopologicalSpace.induced (fun f : C(X, Y) => (f : X → Y)) Pi.topologicalSpace

/-- Engelking 2.6.D.pointwise-topology: the family of all sets `⋂_{i=1}^k M(A_i, U_i)` with `A_i` finite
and `U_i` open in `Y` (`k = 0` gives the whole space). -/
def pointwiseBase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Set (Set C(X, Y)) :=
  {S | ∃ (k : ℕ) (A : Fin k → Set X) (U : Fin k → Set Y),
    (∀ i, (A i).Finite ∧ IsOpen (U i)) ∧ S = ⋂ i, Mset (A i) (U i)}

/-- Engelking 2.6.D.uniform-topology: the topology of uniform convergence on `ℝ^X = C(X, ℝ)`. -/
@[instance_reducible]
def uniformTopology (X : Type*) [TopologicalSpace X] : TopologicalSpace C(X, ℝ) :=
  TopologicalSpace.induced (fun f : C(X, ℝ) => (f : X → ℝ)) (uniformTopologyFun X)

/-- Engelking 2.6.D.closure-uniform (formula (1)): the uniform limits of sequences in `A`. -/
def uniformClosure (A : Set C(X, ℝ)) : Set C(X, ℝ) :=
  {f | ∃ fi : ℕ → C(X, ℝ), (∀ i, fi i ∈ A) ∧ IsUniformLimit (fun i => (fi i : X → ℝ)) f}

/-- Engelking 2.6.D.closure-uniform (bridge): in the topology of uniform convergence, the closure of
`A` is given by formula (1). -/
theorem closure_uniformTopology (A : Set C(X, ℝ)) :
    @closure _ (uniformTopology X) A = uniformClosure A := by
  ext f
  change f ∈ @closure _ (TopologicalSpace.induced _ (uniformTopologyFun X)) A ↔ _
  rw [closure_induced (t := uniformTopologyFun X), closure_uniformTopologyFun]
  constructor
  · rintro ⟨fi, hfi, hlim⟩
    choose g hgA hg using hfi
    refine ⟨g, hgA, ?_⟩
    simpa [hg] using hlim
  · rintro ⟨fi, hfi, hlim⟩
    exact ⟨fun i => fi i, fun i => ⟨fi i, hfi i, rfl⟩, hlim⟩

/-- Engelking 2.6.D.uniform-base: `U_i(f) = {g ∈ ℝ^X : there is a < 1/i with |f(x) - g(x)| < a
for all x}`. -/
def uniformBall (f : C(X, ℝ)) (i : ℕ+) : Set C(X, ℝ) :=
  {g | ∃ a : ℝ, a < 1 / ((i : ℕ) : ℝ) ∧ ∀ x, |f x - g x| < a}

/-- Engelking 2.6.D.Phi-Psi: `Φ_g(f) = g ∘ f` for continuous `g : Y → Z`. -/
def Phi {Z : Type*} [TopologicalSpace Z] (g : C(Y, Z)) : C(X, Y) → C(X, Z) := fun f => g.comp f

/-- Engelking 2.6.D.Phi-Psi: `Ψ_h(f) = f ∘ h` for continuous `h : T → X`. -/
def Psi {T : Type*} [TopologicalSpace T] (h : C(T, X)) : C(X, Y) → C(T, Y) := fun f => f.comp h

/-- Engelking 2.6.D.evaluation-mapping: `Ω(f, x) = f(x)` on `Y^X × X`. -/
def evaluationMap (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : C(X, Y) × X → Y :=
  fun p => p.1 p.2

/-- Engelking 2.6.D.i_Y-homeomorphism: `i_Y(y)` is the constant map on the one-point space `Unit`. -/
def iPoint (Y : Type*) [TopologicalSpace Y] : Y → C(Unit, Y) := fun y => ContinuousMap.const Unit y

end BookFunctionSpaces

/-- Engelking 2.6.D.nabla-Delta-bijections: the combination `∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}`. -/
def nablaMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {Y : Type u}
    [TopologicalSpace Y] (f : ∀ s, C(X s, Y)) : C(Σ s, X s, Y) :=
  ⟨fun p => f p.1 p.2, continuous_sigma fun s => (f s).continuous⟩

/-- Engelking 2.6.D.proper: a topology `O` on `Y^X = C(X, Y)` is *proper* if for every space `Z` and
every continuous `f : Z × X → Y`, the map `Λ(f) : Z → Y^X`, `z ↦ f(z, ·)`, is `O`-continuous. -/
def IsProperTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace C(X, Y)) : Prop :=
  ∀ (Z : Type u) [TopologicalSpace Z] (f : C(Z × X, Y)),
    @Continuous Z C(X, Y) _ O (fun z => ContinuousMap.curry f z)

/-- Engelking 2.6.D.admissible: a topology `O` on `Y^X = C(X, Y)` is *admissible* if for every space
`Z` and every `O`-continuous `g : Z → Y^X`, the map `Λ⁻¹(g) : Z × X → Y`, `(z, x) ↦ g(z)(x)`, is
continuous. -/
def IsAdmissibleTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace C(X, Y)) : Prop :=
  ∀ (Z : Type u) [TopologicalSpace Z] (g : Z → C(X, Y)),
    @Continuous Z C(X, Y) _ O g → Continuous (fun p : Z × X => g p.1 p.2)

/-- Engelking 2.6.D.acceptable: proper and admissible. -/
def IsAcceptableTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (O : TopologicalSpace C(X, Y)) : Prop :=
  IsProperTopology O ∧ IsAdmissibleTopology O

/-- Engelking 2.6.D.continuous-convergence: a net `{f_σ}` in `Y^X = C(X, Y)` converges continuously to
`f` if for every net `{x_σ'}` in `X` converging to `x`, the net `{f_σ(x_σ')}` (indexed by `Σ × Σ'`)
converges to `f(x)`. -/
def IsContinuousConvergence {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (F : Net.{u, v} C(X, Y)) (f : C(X, Y)) : Prop :=
  ∀ (N : Net.{u, max u v} X) (x : X), N.IsLimit x →
    ∀ U : Set Y, IsNbhd (f x) U →
      ∃ p₀ : F.Idx × N.Idx, ∀ p : F.Idx × N.Idx, p₀ ≤ p → F.pt p.1 (N.pt p.2) ∈ U

end Engelking

end
