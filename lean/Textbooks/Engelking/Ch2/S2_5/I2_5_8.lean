import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_3
import Engelking.Ch2.S2_5.I2_5_7

open Set Topology

namespace Engelking

universe u

namespace I258

-- Auxiliary constructions for 2.5.8 (LOCAL DEFS). A closed `M` in `∏_t Z_t` is the limit of the
-- system indexed by the finite subsets of `T`: each `Ā_σ` is the closure of the projection of `M`
-- to the coordinates in `σ`, bonded by restriction.

variable {T : Type u} {Z : T → Type u} [∀ t, TopologicalSpace (Z t)]

/-- The coordinates of a point of `∏_t Z_t` on a finite index set `σ`. -/
def coordsOn (σ : Finset T) (p : ∀ t, Z t) : ∀ s : σ, Z s.1 :=
  fun s => p s.1

theorem continuous_coordsOn (σ : Finset T) : Continuous (coordsOn (Z := Z) σ) :=
  continuous_pi fun s => continuous_apply s.1

/-- Restriction of coordinates from a finite set `σ` to a smaller finite set `ρ`. -/
def restrictFin {σ ρ : Finset T} (h : ρ ≤ σ) (x : ∀ s : σ, Z s.1) : ∀ s : ρ, Z s.1 :=
  fun s => x ⟨s.1, h s.2⟩

theorem continuous_restrictFin {σ ρ : Finset T} (h : ρ ≤ σ) :
    Continuous (restrictFin (Z := Z) h) :=
  continuous_pi fun _ => continuous_apply _

/-- The closure of the projection of `M` to the coordinates in `σ`. -/
abbrev sysSet (M : Set (∀ t, Z t)) (σ : Finset T) : Set (∀ s : σ, Z s.1) :=
  closure (coordsOn σ '' M)

theorem restrictFin_mem (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ)
    {x : ∀ s : σ, Z s.1} (hx : x ∈ sysSet M σ) : restrictFin h x ∈ sysSet M ρ := by
  have hc : restrictFin (Z := Z) h '' closure (coordsOn σ '' M) ⊆ closure (coordsOn ρ '' M) := by
    refine (image_closure_subset_closure_image (continuous_restrictFin h)).trans (closure_mono ?_)
    rintro _ ⟨_, ⟨m, hm, rfl⟩, rfl⟩
    exact ⟨m, hm, rfl⟩
  exact hc (mem_image_of_mem _ hx)

open Classical in
/-- Bonding maps of the system: restriction when `ρ ≤ σ`. The book gives no values otherwise; we take
an arbitrary point, which exists unless `M` is empty, and then every `Ā_σ` is empty. -/
noncomputable def bondSys (M : Set (∀ t, Z t)) (σ ρ : Finset T) (x : sysSet M σ) : sysSet M ρ :=
  if h : ρ ≤ σ then ⟨restrictFin h x.1, restrictFin_mem M h x.2⟩
  else if hM : M.Nonempty then ⟨coordsOn ρ hM.some, subset_closure (mem_image_of_mem _ hM.some_mem)⟩
  else absurd x.2 (by simp [sysSet, Set.not_nonempty_iff_eq_empty.mp hM])

theorem bondSys_val (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ) (x : sysSet M σ) :
    (bondSys M σ ρ x).1 = restrictFin h x.1 := by
  unfold bondSys
  simp only [h, ↓reduceDIte]

theorem continuous_bondSys (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ) :
    Continuous (bondSys M σ ρ) := by
  have e : bondSys M σ ρ = fun x => ⟨restrictFin h x.1, restrictFin_mem M h x.2⟩ := by
    funext x
    exact Subtype.ext (bondSys_val M h x)
  rw [e]
  exact Continuous.subtype_mk ((continuous_restrictFin h).comp continuous_subtype_val)
    (fun x => restrictFin_mem M h x.2)

open Classical in
/-- The inverse system `{Ā_σ, bonds, Finset T}`. -/
noncomputable def finSystem (M : Set (∀ t, Z t)) :
    InverseSystem (Finset T) (fun σ => ↥(sysSet M σ)) where
  bond := bondSys M
  continuous_bond := fun _ _ h => continuous_bondSys M h
  bond_comp := by
    intro σ ρ τ hτ hρ
    funext x
    apply Subtype.ext
    rw [Function.comp_apply, bondSys_val M hτ, bondSys_val M hρ, bondSys_val M (hτ.trans hρ)]
    rfl
  bond_self := by
    intro σ
    funext x
    apply Subtype.ext
    rw [bondSys_val M (le_refl σ)]
    rfl
  directed := fun σ ρ => ⟨σ ⊔ ρ, le_sup_left, le_sup_right⟩

theorem mem_of_coords_closure {M : Set (∀ t, Z t)} (hM : IsClosed M) {p : ∀ t, Z t}
    (hp : ∀ σ : Finset T, coordsOn σ p ∈ closure (coordsOn σ '' M)) : p ∈ M := by
  by_contra hpM
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hM.isOpen_compl p hpM
  have hV : IsOpen (Set.pi (Set.univ : Set ↥I) fun s => u s.1) :=
    isOpen_set_pi Set.finite_univ fun s _ => (hu s.1 s.2).1
  have hpV : coordsOn I p ∈ Set.pi (Set.univ : Set ↥I) fun s => u s.1 :=
    Set.mem_univ_pi.mpr fun s => (hu s.1 s.2).2
  obtain ⟨w, hwV, m, hm, hmw⟩ := mem_closure_iff.mp (hp I) _ hV hpV
  have hbox : m ∈ (I : Set T).pi u := by
    refine Set.mem_pi.mpr fun a ha => ?_
    have h1 := Set.mem_univ_pi.mp hwV ⟨a, ha⟩
    rw [← hmw] at h1
    exact h1
  exact hsub hbox hm

/-- The set of threads of a system of Hausdorff spaces is closed in the product (the content of 2.5.1,
proved here directly). -/
theorem isClosed_threads_t2 {Idx : Type u} [Preorder Idx] {W : Idx → Type u}
    [∀ σ, TopologicalSpace (W σ)] [∀ σ, T2Space (W σ)] (S : InverseSystem Idx W) :
    IsClosed {x : ∀ σ, W σ | S.IsThread x} := by
  have hset : {x : ∀ σ, W σ | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ σ, W σ | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter]
    exact Iff.rfl
  rw [hset]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun hρ => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ hρ).comp (continuous_apply σ))
    (continuous_apply ρ)

theorem thread_coord (M : Set (∀ t, Z t)) (y : (finSystem M).Limit) {σ : Finset T} (s : σ) :
    (y.1 σ).1 s = (y.1 {s.1}).1 ⟨s.1, Finset.mem_singleton_self s.1⟩ := by
  have hle : ({s.1} : Finset T) ≤ σ := Finset.singleton_subset_iff.mpr s.2
  have h1 : bondSys M σ {s.1} (y.1 σ) = y.1 {s.1} := y.2 σ {s.1} hle
  have h2 : (bondSys M σ {s.1} (y.1 σ)).1 ⟨s.1, Finset.mem_singleton_self s.1⟩
      = (y.1 {s.1}).1 ⟨s.1, Finset.mem_singleton_self s.1⟩ := by
    rw [h1]
  rw [bondSys_val M hle] at h2
  exact h2

/-- The point of `∏_t Z_t` determined by a thread. -/
def limPoint (M : Set (∀ t, Z t)) (y : (finSystem M).Limit) : ∀ t, Z t :=
  fun t => (y.1 {t}).1 ⟨t, Finset.mem_singleton_self t⟩

theorem limPoint_mem {M : Set (∀ t, Z t)} (hM : IsClosed M) (y : (finSystem M).Limit) :
    limPoint M y ∈ M := by
  apply mem_of_coords_closure hM
  intro σ
  have e : coordsOn σ (limPoint M y) = (y.1 σ).1 :=
    funext fun s => (thread_coord M y s).symm
  rw [e]
  exact (y.1 σ).2

/-- The map `M → Lim(finSystem M)`, `m ↦ (π_σ m)_σ`. -/
def fwdFun (M : Set (∀ t, Z t)) (m : M) : ∀ σ : Finset T, ↥(sysSet M σ) :=
  fun σ => ⟨coordsOn σ m.1, subset_closure (mem_image_of_mem _ m.2)⟩

theorem fwdFun_isThread (M : Set (∀ t, Z t)) (m : M) : (finSystem M).IsThread (fwdFun M m) := by
  intro σ ρ h
  change bondSys M σ ρ (fwdFun M m σ) = fwdFun M m ρ
  apply Subtype.ext
  rw [bondSys_val M h]
  rfl

theorem continuous_fwdFun (M : Set (∀ t, Z t)) : Continuous (fwdFun M) := by
  apply continuous_pi
  intro σ
  exact Continuous.subtype_mk ((continuous_coordsOn σ).comp continuous_subtype_val)
    (fun m : M => subset_closure (mem_image_of_mem (coordsOn σ) m.2))

noncomputable def fwd (M : Set (∀ t, Z t)) (m : M) : (finSystem M).Limit :=
  ⟨fwdFun M m, fwdFun_isThread M m⟩

theorem continuous_fwd (M : Set (∀ t, Z t)) : Continuous (fwd M) :=
  Continuous.subtype_mk (continuous_fwdFun M) (fun m => fwdFun_isThread M m)

theorem continuous_limPoint (M : Set (∀ t, Z t)) : Continuous (limPoint M) := by
  apply continuous_pi
  intro t
  exact (continuous_apply (⟨t, Finset.mem_singleton_self t⟩ : ↥({t} : Finset T))).comp
    (continuous_subtype_val.comp ((continuous_apply ({t} : Finset T)).comp continuous_subtype_val))

noncomputable def bwd (M : Set (∀ t, Z t)) (hM : IsClosed M) (y : (finSystem M).Limit) : M :=
  ⟨limPoint M y, limPoint_mem hM y⟩

theorem continuous_bwd (M : Set (∀ t, Z t)) (hM : IsClosed M) : Continuous (bwd M hM) :=
  Continuous.subtype_mk (continuous_limPoint M) (fun y => limPoint_mem hM y)

/-- A closed subspace `M` of a product is homeomorphic to the limit of the system of its closures
`Ā_σ` over finite index sets `σ`. -/
noncomputable def homeoLimit (M : Set (∀ t, Z t)) (hM : IsClosed M) :
    M ≃ₜ (finSystem M).Limit where
  toFun := fwd M
  invFun := bwd M hM
  left_inv _ := Subtype.ext (funext fun _ => rfl)
  right_inv y := Subtype.ext (funext fun _ => Subtype.ext (funext fun s => (thread_coord M y s).symm))
  continuous_toFun := continuous_fwd M
  continuous_invFun := continuous_bwd M hM

end I258

/-- Engelking 2.5.8. For a property `P` that passes to closed subspaces and to finite products:
limits of inverse systems of Hausdorff `P`-spaces are, up to homeomorphism, exactly the closed
subspaces of products of Hausdorff `P`-spaces. (Index sets and spaces live in `Type u`.) -/
theorem homeomorphic_limit_iff_closed_subspace_of_product {P : SpaceProperty.{u}}
    (hHer : IsHereditaryWrtClosed P) (hMul : IsFinitelyMultiplicative P)
    (X : Type u) [TopologicalSpace X] :
    (∃ (Idx : Type u) (_ : Preorder Idx) (Y : Idx → Type u) (_ : ∀ σ, TopologicalSpace (Y σ))
        (S : InverseSystem Idx Y),
        (∀ σ, T2Space (Y σ) ∧ P (Y σ)) ∧ Nonempty (X ≃ₜ S.Limit)) ↔
    (∃ (T : Type u) (Z : T → Type u) (_ : ∀ t, TopologicalSpace (Z t)) (M : Set (∀ t, Z t)),
        (∀ t, T2Space (Z t) ∧ P (Z t)) ∧ IsClosed M ∧ Nonempty (X ≃ₜ ↥M)) := by
  constructor
  · rintro ⟨Idx, _, Y, inst, S, hY, ⟨e⟩⟩
    have : ∀ σ, T2Space (Y σ) := fun σ => (hY σ).1
    exact ⟨Idx, Y, inst, {x | S.IsThread x}, hY, I258.isClosed_threads_t2 S, ⟨e⟩⟩
  · rintro ⟨T, Z, inst, M, hZ, hM, ⟨e⟩⟩
    have : ∀ t, T2Space (Z t) := fun t => (hZ t).1
    have hP : ∀ σ : Finset T, P ↥(I258.sysSet M σ) := fun σ =>
      hHer (∀ s : σ, Z s.1)
        (hMul ↥σ (fun s : ↥σ => Z s.1) inferInstance (fun s => (hZ s.1).2))
        (I258.sysSet M σ) isClosed_closure
    exact ⟨Finset T, inferInstance, fun σ => ↥(I258.sysSet M σ), fun σ => inferInstance,
      I258.finSystem M, fun σ => ⟨inferInstance, hP σ⟩, ⟨e.trans (I258.homeoLimit M hM)⟩⟩

end Engelking
