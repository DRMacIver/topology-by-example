import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_10
import Engelking.Ch2.S2_5.I2_5_11
import Engelking.Ch3.S3_2.I3_2_13
open Set Topology
namespace Engelking

universe u v w t

/-- If `y` is a thread of `T` and `u` lies over `y σ` (that is, `f σ u = y σ`), then its image
under the bonding map `π^{φσ}_{φρ}` lies over `y ρ` whenever `ρ ≤ σ`. -/
private theorem fiber_bond_mem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y) {σ ρ : Idx'}
    (h : ρ ≤ σ) {u : X (F.phi σ)} (hu : F.f σ u = y σ) :
    F.f ρ (S.bond (F.phi σ) (F.phi ρ) u) = y ρ := by
  have h1 := congrFun (F.comm σ ρ h) u
  change T.bond σ ρ (F.f σ u) = F.f ρ (S.bond (F.phi σ) (F.phi ρ) u) at h1
  rw [← h1, hu]
  exact hy σ ρ h

open Classical in
/-- The bonding maps of the auxiliary system of fibres: for `ρ ≤ σ` a fibre point is pushed
down along `π^{φσ}_{φρ}`; otherwise a fixed point of the fibre over `ρ` is used (never relevant). -/
private noncomputable def fiberBond {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') (σ ρ : Idx')
    (u : ↥{u : X (F.phi σ) | F.f σ u = y σ}) : ↥{u : X (F.phi ρ) | F.f ρ u = y ρ} :=
  if h : ρ ≤ σ then ⟨S.bond (F.phi σ) (F.phi ρ) u.1, fiber_bond_mem F hy h u.2⟩
  else ⟨Classical.choose (hfib ρ), Classical.choose_spec (hfib ρ)⟩

private theorem fiberBond_val {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') {σ ρ : Idx'} (h : ρ ≤ σ)
    (u : ↥{u : X (F.phi σ) | F.f σ u = y σ}) :
    (fiberBond F hy hfib σ ρ u).1 = S.bond (F.phi σ) (F.phi ρ) u.1 := by
  simp [fiberBond, h]

/-- The auxiliary inverse system `S''' = {Z_σ', π̄, Idx'}` of fibres of `f σ'` over the thread `y`. -/
private noncomputable def fiberSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w}
    [∀ σ', TopologicalSpace (Y σ')] {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) {y : ∀ σ', Y σ'} (hy : T.IsThread y)
    (hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y σ') :
    InverseSystem Idx' (fun σ' => ↥{u : X (F.phi σ') | F.f σ' u = y σ'}) where
  bond := fiberBond F hy hfib
  continuous_bond σ ρ h := by
    have key : (Subtype.val ∘ fiberBond F hy hfib σ ρ) =
        fun u => S.bond (F.phi σ) (F.phi ρ) u.1 :=
      funext fun u => fiberBond_val F hy hfib h u
    refine continuous_induced_rng.2 ?_
    rw [key]
    exact (S.continuous_bond _ _ (F.phi_mono h)).comp continuous_subtype_val
  bond_comp σ ρ τ hτ hρ := by
    funext u
    apply Subtype.ext
    show (fiberBond F hy hfib ρ τ (fiberBond F hy hfib σ ρ u)).1 =
      (fiberBond F hy hfib σ τ u).1
    rw [fiberBond_val F hy hfib hτ, fiberBond_val F hy hfib hρ,
      fiberBond_val F hy hfib (hτ.trans hρ)]
    exact congrFun (S.bond_comp (F.phi σ) (F.phi ρ) (F.phi τ) (F.phi_mono hτ) (F.phi_mono hρ)) u.1
  bond_self σ := by
    funext u
    apply Subtype.ext
    show (fiberBond F hy hfib σ σ u).1 = u.1
    rw [fiberBond_val F hy hfib (le_refl σ)]
    exact congrFun (S.bond_self (F.phi σ)) u.1
  directed := T.directed

/-- Elements of a thread of `S` that agree at one index: the value at `σ` can be read off from any
index `σ0` above it, as long as the thread is compatible. -/
private theorem lift_const {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] {Idx' : Type t} [Preorder Idx'] (S : InverseSystem Idx X)
    (phi : Idx' → Idx) (hmono : Monotone phi) (x'' : ∀ σ', X (phi σ'))
    (hthr : ∀ σ' ρ' : Idx', ρ' ≤ σ' → S.bond (phi σ') (phi ρ') (x'' σ') = x'' ρ')
    (σ : Idx) {σ0 τ : Idx'} (hst : σ0 ≤ τ) (hσ : σ ≤ phi σ0) :
    S.bond (phi σ0) σ (x'' σ0) = S.bond (phi τ) σ (x'' τ) := by
  have h1 := congrFun (S.bond_comp (phi τ) (phi σ0) σ hσ (hmono hst)) (x'' τ)
  have h2 := hthr τ σ0 hst
  rw [Function.comp_apply, h2] at h1
  exact h1

/-- Engelking 3.2.14. Limits preserve surjectivity for mappings of inverse systems. Let `S` be an
inverse system of compact spaces and `T` an inverse system of `T₁`-spaces, and let `F` be a mapping
of `S` to `T`. If every component map `f σ'` is onto, then the limit mapping `lim F` is onto. -/
theorem surjective_limitMap_of_surjective_components
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y)
    (F : InverseSystem.Mapping S T)
    (hX : ∀ σ, Engelking.IsCompactSpace (X σ))
    (_hY : ∀ σ', T1Space (Y σ'))
    (hF : ∀ σ', Function.Surjective (F.f σ')) :
    Function.Surjective F.limitMap := by
  classical
  intro y
  -- Step 1: the fibres of `f σ'` over `y σ'` are nonempty compact sets.
  have hfib : ∀ σ', ∃ u : X (F.phi σ'), F.f σ' u = y.1 σ' := fun σ' => hF σ' (y.1 σ')
  have hcpt : ∀ σ', Engelking.IsCompactSpace ↥{u : X (F.phi σ') | F.f σ' u = y.1 σ'} := by
    intro σ'
    have hXc := Engelking.isCompactSpace_iff.mp (hX (F.phi σ'))
    have := hXc.1
    have := hXc.2
    have hcl : IsClosed {u : X (F.phi σ') | F.f σ' u = y.1 σ'} := by
      have := _hY σ'
      exact (isClosed_singleton (x := y.1 σ')).preimage (F.f_cont σ')
    exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hcl.isCompact⟩
  have hnon : ∀ σ', Nonempty ↥{u : X (F.phi σ') | F.f σ' u = y.1 σ'} := fun σ' => by
    obtain ⟨u, hu⟩ := hfib σ'
    exact ⟨⟨u, hu⟩⟩
  -- Step 2: a thread `x'` of the fibre system, which exists by 3.2.13.
  obtain ⟨x'⟩ := nonempty_limit_of_inverseSystem (fiberSystem F y.2 hfib) hcpt hnon
  obtain ⟨g, hg⟩ : ∃ g : ∀ σ', X (F.phi σ'), ∀ σ', g σ' = (x'.1 σ').1 :=
    ⟨fun σ' => (x'.1 σ').1, fun _ => rfl⟩
  have hgthr : ∀ σ' ρ' : Idx', ρ' ≤ σ' → S.bond (F.phi σ') (F.phi ρ') (g σ') = g ρ' := by
    intro σ' ρ' h
    have h1 : (fiberBond F y.2 hfib σ' ρ' (x'.1 σ')).1 = (x'.1 ρ').1 :=
      congrArg Subtype.val (x'.2 σ' ρ' h)
    rw [fiberBond_val F y.2 hfib h, hg, hg] at *
    exact h1
  -- Step 3: lift the thread `g` to a thread `x` of `S` (choose a cofinal preimage index).
  choose c hc using F.phi_cofinal
  obtain ⟨x, hx⟩ : ∃ x : ∀ σ, X σ, ∀ σ, x σ = S.bond (F.phi (c σ)) σ (g (c σ)) :=
    ⟨fun σ => S.bond (F.phi (c σ)) σ (g (c σ)), fun _ => rfl⟩
  have hx_eq : ∀ (σ : Idx) (σ'' : Idx'), σ ≤ F.phi σ'' → x σ = S.bond (F.phi σ'') σ (g σ'') := by
    intro σ σ'' hσ
    obtain ⟨τ, h1, h2⟩ := T.directed (c σ) σ''
    rw [hx σ, lift_const S F.phi F.phi_mono g hgthr σ h1 (hc σ),
      lift_const S F.phi F.phi_mono g hgthr σ h2 hσ]
  have hxthr : S.IsThread x := by
    intro σ ρ h
    rw [hx σ, hx_eq ρ (c σ) (h.trans (hc σ))]
    exact congrFun (S.bond_comp (F.phi (c σ)) σ ρ h (hc σ)) (g (c σ))
  -- Step 4: the lifted thread maps onto `y`.
  refine ⟨⟨x, hxthr⟩, Subtype.ext (funext fun σ' => ?_)⟩
  have hxg : x (F.phi σ') = g σ' := by
    rw [hx_eq (F.phi σ') σ' le_rfl]
    exact congrFun (S.bond_self (F.phi σ')) (g σ')
  show F.f σ' (x (F.phi σ')) = y.1 σ'
  rw [hxg, hg σ']
  exact (x'.1 σ').2

end Engelking
