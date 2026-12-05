module

public import Mathlib
public import Engelking.Glossary.S2_4

@[expose] public section

/-!
# Glossary for Engelking, Section 2.5 (Inverse systems and their limits)

Conventions as in `S1_1`. Item ids refer to `items/2.5.json`.

Summary of choices:
* An inverse system `S = {X_σ, π^σ_ρ, Idx}` over a preorder `Idx` is the structure `Engelking.InverseSystem`.
  Its bonding maps are total functions `S.bond σ ρ : X σ → X ρ`; the book only requires continuity, the
  composition law and the identity law for `ρ ≤ σ` (and `τ ≤ ρ ≤ σ`), and these are fields of the structure.
  Directedness of `Idx` is the field `directed`; it is equivalent to Mathlib's `IsDirected Idx (· ≤ ·)`
  (bridge `directed_iff_isDirected`).
* The limit `lim S` is the subtype of threads `Engelking.InverseSystem.Limit S`, with the subspace topology of
  the product (the Mathlib instance on subtypes of `∀ σ, X σ`).
* Inverse sequences are `Engelking.InverseSequence X`, the case `Idx = ℕ+` (positive integers, ordered as usual).
* Mappings of systems, limit mappings, constant systems and the two induced limit mappings are structures and
  definitions in the namespace `Engelking.InverseSystem`, each with its continuity and compatibility facts.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v w t

/-- Engelking 2.5.D.inverse-system: an inverse system `S = {X_σ, π^σ_ρ, Idx}` over a set `Idx` directed by
`≤`. `X σ` is the space `X_σ` (with its topology); `bond σ ρ` is the bonding mapping `π^σ_ρ : X_σ → X_ρ`,
which is continuous for `ρ ≤ σ`, satisfies `π^ρ_τ ∘ π^σ_ρ = π^σ_τ` for `τ ≤ ρ ≤ σ`, and `π^σ_σ = id`.
Values of `bond σ ρ` when `ρ ≰ σ` are not used by the book and carry no condition. -/
structure InverseSystem (Idx : Type v) [Preorder Idx] (X : Idx → Type u) [∀ σ, TopologicalSpace (X σ)] where
  /-- The bonding mappings `π^σ_ρ : X_σ → X_ρ` (meaningful for `ρ ≤ σ`). -/
  bond : ∀ σ ρ : Idx, X σ → X ρ
  /-- Each `π^σ_ρ` with `ρ ≤ σ` is continuous. -/
  continuous_bond : ∀ σ ρ : Idx, ρ ≤ σ → Continuous (bond σ ρ)
  /-- `π^ρ_τ ∘ π^σ_ρ = π^σ_τ` whenever `τ ≤ ρ ≤ σ`. -/
  bond_comp : ∀ σ ρ τ : Idx, τ ≤ ρ → ρ ≤ σ → bond ρ τ ∘ bond σ ρ = bond σ τ
  /-- `π^σ_σ = id`. -/
  bond_self : ∀ σ : Idx, bond σ σ = id
  /-- `Idx` is directed by `≤`: any two elements have a common upper bound. (Engelking does not require `Idx`
  to be non-empty here; the book says so explicitly where it is needed.) -/
  directed : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ

/-- Engelking 2.5.D.inverse-system (bridge): the field `directed` is Mathlib's `IsDirected Idx (· ≤ ·)`. -/
theorem directed_iff_isDirected (Idx : Type v) [Preorder Idx] :
    (∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) ↔ IsDirected Idx (· ≤ ·) :=
  ⟨fun h => ⟨h⟩, fun _ σ ρ => IsDirected.directed σ ρ⟩

/-- Engelking 2.5.D.inverse-sequence: an inverse sequence `{X_i, π^i_j}` is an inverse system indexed by the
positive integers `ℕ+` with their natural order. -/
abbrev InverseSequence (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] :=
  InverseSystem ℕ+ X

/-- Engelking 2.5.D.inverse-sequence: the positive integers are directed by their order (the field
`directed` for `ℕ+`). -/
theorem pnat_directed : ∀ a b : ℕ+, ∃ c : ℕ+, a ≤ c ∧ b ≤ c :=
  fun a b => ⟨max a b, le_max_left a b, le_max_right a b⟩

namespace InverseSystem

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]

/-- Engelking 2.5.D.thread-limit: `x = {x_σ}` (an element of `∏ X_σ`) is a *thread* of `S` iff
`π^σ_ρ(x_σ) = x_ρ` for all `ρ ≤ σ`. -/
def IsThread (S : InverseSystem Idx X) (x : ∀ σ, X σ) : Prop :=
  ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ (x σ) = x ρ

/-- Engelking 2.5.D.thread-limit: the limit `lim S` of an inverse system, as a type: the subspace of the
Cartesian product `∏ X_σ` consisting of all threads. Its topology is the subspace topology of the product
(see `limit_topology_eq`). Element `x : S.Limit` has coordinates `x.1 σ` and `x.2 : S.IsThread x.1`. -/
abbrev Limit (S : InverseSystem Idx X) :=
  {x : ∀ σ, X σ // S.IsThread x}

/-- Engelking 2.5.D.thread-limit (topology check): the topology of `S.Limit` is the topology induced from
the Cartesian product `∏ X_σ` (the subspace topology the book means). -/
theorem limit_topology_eq (S : InverseSystem Idx X) :
    (inferInstance : TopologicalSpace S.Limit) =
      TopologicalSpace.induced Subtype.val (inferInstance : TopologicalSpace (∀ σ, X σ)) :=
  rfl

/-- Engelking 2.5.D.projection-of-limit: the projection `π_σ = p_σ | lim S : lim S → X_σ` of the limit to `X_σ`. -/
def limProj (S : InverseSystem Idx X) (σ : Idx) : S.Limit → X σ :=
  fun x => x.1 σ

/-- Engelking 2.5.D.projection-of-limit (continuity asserted in the definition): `π_σ` is continuous. -/
theorem continuous_limProj (S : InverseSystem Idx X) (σ : Idx) : Continuous (S.limProj σ) :=
  (continuous_apply σ).comp continuous_subtype_val

/-- Engelking 2.5.D.projection-of-limit ("clearly" clause): for `ρ ≤ σ`, `π_ρ = π^σ_ρ ∘ π_σ`. -/
theorem bond_comp_limProj (S : InverseSystem Idx X) {σ ρ : Idx} (h : ρ ≤ σ) :
    S.bond σ ρ ∘ S.limProj σ = S.limProj ρ :=
  funext fun x => x.2 σ ρ h

/-- Engelking 2.5.D.mapping-of-systems: a mapping `{φ, f_σ'}` of an inverse system `S = {X_σ, π, Idx}` to an
inverse system `T = {Y_σ', π', Idx'}` consists of a non-decreasing `φ : Idx' → Idx` whose image is cofinal in `Idx`,
and continuous maps `f σ' : X_{φ σ'} → Y_σ'` such that `π'^σ'_ρ' ∘ f σ' = f ρ' ∘ π^{φ σ'}_{φ ρ'}`
for all `ρ' ≤ σ'`. -/
structure Mapping {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) where
  /-- The nondecreasing function `φ : Idx' → Idx`. -/
  phi : Idx' → Idx
  /-- `φ` is non-decreasing. -/
  phi_mono : Monotone phi
  /-- The image of `φ` is cofinal in `Idx`: every `σ` lies below some `φ σ'`. -/
  phi_cofinal : ∀ σ : Idx, ∃ σ' : Idx', σ ≤ phi σ'
  /-- The continuous maps `f σ' : X_{φ σ'} → Y_σ'`. -/
  f : ∀ σ' : Idx', X (phi σ') → Y σ'
  /-- Each `f σ'` is continuous. -/
  f_cont : ∀ σ' : Idx', Continuous (f σ')
  /-- Compatibility (Engelking's equation (4)): `π'^σ'_ρ' ∘ f σ' = f ρ' ∘ π^{φ σ'}_{φ ρ'}` for `ρ' ≤ σ'`. -/
  comm : ∀ σ' ρ' : Idx', ρ' ≤ σ' → T.bond σ' ρ' ∘ f σ' = f ρ' ∘ S.bond (phi σ') (phi ρ')

namespace Mapping

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]

/-- Engelking 2.5.D.limit-mapping (auxiliary): the family `y_σ' = f σ' (x_{φ σ'})` is a thread of `T`
when `x` is a thread of `S`. -/
theorem isThread_map {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T)
    (x : S.Limit) : T.IsThread (fun σ' => F.f σ' (x.1 (F.phi σ'))) := by
  intro σ' ρ' h
  have h1 : T.bond σ' ρ' (F.f σ' (x.1 (F.phi σ'))) = F.f ρ' (S.bond (F.phi σ') (F.phi ρ') (x.1 (F.phi σ'))) :=
    congrFun (F.comm σ' ρ' h) _
  have h2 : S.bond (F.phi σ') (F.phi ρ') (x.1 (F.phi σ')) = x.1 (F.phi ρ') :=
    x.2 (F.phi σ') (F.phi ρ') (F.phi_mono h)
  rw [h2] at h1
  exact h1

/-- Engelking 2.5.D.limit-mapping: the limit mapping `lim{φ, f_σ'} : lim S → lim T` induced by a mapping of
systems: `x = {x_σ} ↦ {f_σ'(x_{φ σ'})}_σ'`. -/
def limitMap {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) : S.Limit → T.Limit :=
  fun x => ⟨fun σ' => F.f σ' (x.1 (F.phi σ')), F.isThread_map x⟩

/-- Engelking 2.5.D.limit-mapping (continuity asserted in the definition): `lim{φ, f_σ'}` is continuous. -/
theorem continuous_limitMap {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) :
    Continuous F.limitMap :=
  Continuous.subtype_mk
    (continuous_pi fun σ' => (F.f_cont σ').comp ((continuous_apply _).comp continuous_subtype_val))
    F.isThread_map

/-- Engelking 2.5.D.limit-mapping ("(6)"): `π'_σ' ∘ lim{φ, f} = f σ' ∘ π_{φ σ'}`. -/
theorem limProj_limitMap {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) (σ' : Idx') :
    T.limProj σ' ∘ F.limitMap = F.f σ' ∘ S.limProj (F.phi σ') :=
  rfl

end Mapping

/-- Engelking 2.5.D.constant-inverse-system: the constant inverse system `S(Z, Idx)`: every `X_σ` is `Z` and
every bonding mapping is the identity. The directedness of `Idx` is the hypothesis `hdir`. -/
def constSystem (Z : Type u) [TopologicalSpace Z] (Idx : Type v) [Preorder Idx]
    (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) : InverseSystem Idx (fun _ : Idx => Z) where
  bond _ _ := id
  continuous_bond _ _ _ := continuous_id
  bond_comp _ _ _ _ _ := rfl
  bond_self _ := rfl
  directed := hdir

/-- Engelking 2.5.D.constant-inverse-system (auxiliary): in a thread of a constant system all coordinates
are equal, since `Idx` is directed. -/
theorem const_thread_eq {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (y : (constSystem Z Idx hdir).Limit) (σ ρ : Idx) :
    y.1 σ = y.1 ρ := by
  obtain ⟨τ, hστ, hρτ⟩ := hdir σ ρ
  have h1 : y.1 τ = y.1 σ := y.2 τ σ hστ
  have h2 : y.1 τ = y.1 ρ := y.2 τ ρ hρτ
  exact h1.symm.trans h2

/-- Engelking 2.5.D.constant-homeomorphism: for non-empty directed `Idx`, the map `x ↦ {x}_σ` (the diagonal
thread) is a homeomorphism of `Z` onto `lim S(Z, Idx)`. -/
noncomputable def constHomeomorph (Z : Type u) [TopologicalSpace Z] (Idx : Type v) [Preorder Idx] [Nonempty Idx]
    (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) : Z ≃ₜ (constSystem Z Idx hdir).Limit where
  toFun z := ⟨fun _ => z, fun _ _ _ => rfl⟩
  invFun y := y.1 (Classical.arbitrary Idx)
  left_inv _ := rfl
  right_inv y := by
    apply Subtype.ext
    funext σ
    exact const_thread_eq hdir y (Classical.arbitrary Idx) σ
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun _ => continuous_id) fun _ _ _ _ => rfl
  continuous_invFun := (continuous_apply _).comp continuous_subtype_val

/-- Engelking 2.5.D.induced-limit-mapping-from-X: for a family of continuous maps `f_σ : Z → X_σ` with
`π^σ_ρ ∘ f_σ = f_ρ` for `ρ ≤ σ`, the map `z ↦ {f_σ z}_σ` from `Z` into `lim S`. (The book defines it as the
composite `lim{id, f_σ} ∘ h`; see `limitMapFrom_eq_comp`.) -/
def limitMapFrom {Z : Type w} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ∀ σ, Z → X σ)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ) : Z → S.Limit :=
  fun z => ⟨fun σ => f σ z, fun σ ρ h => congrFun (hf σ ρ h) z⟩

/-- Engelking 2.5.D.induced-limit-mapping-from-X (continuity, a consequence of the book's construction). -/
theorem continuous_limitMapFrom {Z : Type w} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ∀ σ, Z → X σ)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ) (hc : ∀ σ, Continuous (f σ)) :
    Continuous (limitMapFrom S f hf) :=
  Continuous.subtype_mk (continuous_pi hc) fun z σ ρ h => congrFun (hf σ ρ h) z

/-- Engelking 2.5.D.induced-limit-mapping-from-X (auxiliary): the mapping `{id, f_σ}` of the constant system
`S(Z, Idx)` to `S`, used to express the induced limit mapping as a limit mapping. -/
def constMappingFrom {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ)
    (f : ∀ σ, Z → X σ) (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ)
    (hc : ∀ σ, Continuous (f σ)) : InverseSystem.Mapping (constSystem Z Idx hdir) S where
  phi := id
  phi_mono := monotone_id
  phi_cofinal σ := ⟨σ, le_rfl⟩
  f σ := f σ
  f_cont := hc
  comm σ' ρ' h := hf σ' ρ' h

/-- Engelking 2.5.D.induced-limit-mapping-from-X (bridge): the limit mapping induced by `{f_σ}` equals
`lim{id, f_σ} ∘ h`, where `h : Z ≃ₜ lim S(Z, Idx)` is the constant-system homeomorphism. -/
theorem limitMapFrom_eq_comp {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (f : ∀ σ, Z → X σ)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ) (hc : ∀ σ, Continuous (f σ)) :
    limitMapFrom S f hf =
      (constMappingFrom S hdir f hf hc).limitMap ∘ constHomeomorph Z Idx hdir :=
  rfl

/-- Engelking 2.5.D.induced-limit-mapping-to-X: for a family of continuous maps `f_σ : X_σ → Z` with
`f_ρ ∘ π^σ_ρ = f_σ` for `ρ ≤ σ`, the induced map `lim S → Z`, which is `h⁻¹ ∘ lim{id, f_σ}`. Its value at a
thread `x` is `f_σ (x_σ)` for any `σ` (independent of `σ`, see `limitMapInto_apply`); we pick `σ` as an
arbitrary element of the non-empty `Idx`. The hypothesis `_hf` is the compatibility condition, not used in the
formula. -/
noncomputable def limitMapInto {Z : Type w} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ∀ σ, X σ → Z)
    (_hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) : S.Limit → Z :=
  fun x => f (Classical.arbitrary Idx) (x.1 (Classical.arbitrary Idx))

/-- Engelking 2.5.D.induced-limit-mapping-to-X (well-definedness): `f σ (x_σ)` does not depend on `σ`. -/
theorem limitMapInto_apply {Z : Type w} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ∀ σ, X σ → Z)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) (x : S.Limit) (σ : Idx) :
    f σ (x.1 σ) = limitMapInto S f hf x := by
  have key : ∀ σ τ : Idx, σ ≤ τ → f σ (x.1 σ) = f τ (x.1 τ) := by
    intro σ τ hle
    have h1 : S.bond τ σ (x.1 τ) = x.1 σ := x.2 τ σ hle
    have h2 : f σ (S.bond τ σ (x.1 τ)) = f τ (x.1 τ) := congrFun (hf τ σ hle) (x.1 τ)
    calc f σ (x.1 σ) = f σ (S.bond τ σ (x.1 τ)) := by rw [h1]
      _ = f τ (x.1 τ) := h2
  obtain ⟨τ, h1, h2⟩ := S.directed σ (Classical.arbitrary Idx)
  exact (key σ τ h1).trans (key (Classical.arbitrary Idx) τ h2).symm

/-- Engelking 2.5.D.induced-limit-mapping-to-X (continuity, a consequence of the book's construction). -/
theorem continuous_limitMapInto {Z : Type w} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ∀ σ, X σ → Z)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) (hc : ∀ σ, Continuous (f σ)) :
    Continuous (limitMapInto S f hf) :=
  (hc _).comp ((continuous_apply _).comp continuous_subtype_val)

/-- Engelking 2.5.D.induced-limit-mapping-to-X (auxiliary): the mapping `{id, f_σ}` of `S` to the constant
system `S(Z, Idx)`. -/
def constMappingInto {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ)
    (f : ∀ σ, X σ → Z) (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ)
    (hc : ∀ σ, Continuous (f σ)) : InverseSystem.Mapping S (constSystem Z Idx hdir) where
  phi := id
  phi_mono := monotone_id
  phi_cofinal σ := ⟨σ, le_rfl⟩
  f σ := f σ
  f_cont := hc
  comm σ' ρ' h := (hf σ' ρ' h).symm

/-- Engelking 2.5.D.induced-limit-mapping-to-X (bridge): the induced map equals `h⁻¹ ∘ lim{id, f_σ}`, where
`h : Z ≃ₜ lim S(Z, Idx)` is the constant-system homeomorphism. -/
theorem limitMapInto_eq_comp {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (f : ∀ σ, X σ → Z)
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) (hc : ∀ σ, Continuous (f σ)) :
    limitMapInto S f hf =
      (constHomeomorph Z Idx hdir).symm ∘ (constMappingInto S hdir f hf hc).limitMap :=
  rfl

end InverseSystem

end Engelking

end
