/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Submodels.HTheta
public import TopologyByExample.Forcing.Submodels.SkolemHullSize

/-!
# Elementary submodels of `H(θ)`

Elementary submodels of a set, and the downward Löwenheim–Skolem theorem in a transitive model. An
elementary submodel `N` of `H(θ)` contains the sets which are definable from its elements; it is
closed under pairs and unions, contains `ω` and `ω₁`, meets the dense sets it contains, and contains
its countable elements as subsets. If `N` is countable, then `N ∩ ω₁` is a countable ordinal.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `N` is an elementary submodel of `H` (`N ≺ H`) for all `ZFFormula`s. -/
def IsElemSubmodel (H N : ZFSet.{u}) : Prop :=
  N ⊆ H ∧ ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) →
    (Realize { z : ZFSet.{u} | z ∈ N } φ ρ ↔ Realize { z : ZFSet.{u} | z ∈ H } φ ρ)

/-- `N` is a countable elementary submodel of `H` inside `M`. -/
def IsCountableElemSubmodel (M : Set ZFSet.{u}) (N H : ZFSet.{u}) : Prop :=
  N ∈ M ∧ IsCountableIn M N ∧ IsElemSubmodel H N

/-- **Internal Downward Löwenheim–Skolem Theorem**: for any `H ∈ M` and any countable subset
`X ∈ M` of `H`, there exists `N ∈ M` with `X ⊆ N`, `IsCountableIn M N`, and `N ≺ H`. -/
theorem exists_countable_elemSubmodel {H X : ZFSet.{u}}
    (hHM : H ∈ M) (hXM : X ∈ M) (hXH : X ⊆ H) (hXCnt : IsCountableIn M X) :
    ∃ N ∈ M, X ⊆ N ∧ IsCountableElemSubmodel M N H := by
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M) hHM
  let N := skolemHull H R X
  refine ⟨N, skolemHull_mem hHM hRM hXM, skolemHull_subset_base hXH,
    skolemHull_mem hHM hRM hXM,
    isCountableIn_skolemHull hHM hRM hXM hXH hWO hXCnt,
    skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩

/-! ### Closure properties of elementary submodels of `H(θ)` -/

/-- **Unique-Definition Reflection**: if `N ≺ H` and `d ∈ H` is uniquely defined in `H` by a
formula `φ` with parameters in `N`, then `d ∈ N`. -/
theorem elemSubmodel_mem_of_unique_def {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    {d : ZFSet.{u}} (hdH : d ∈ H)
    (hDef : ∀ x ∈ H, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ) ↔ x = d) :
    d ∈ N := by
  have hExH : Realize { z : ZFSet.{u} | z ∈ H } (.ex φ) ρ :=
    ⟨d, hdH, (hDef d hdH).mpr rfl⟩
  obtain ⟨d', hd'N, hRealN⟩ := (hEl.2 (.ex φ) ρ hρ).mpr hExH
  have hRealH : Realize { z : ZFSet.{u} | z ∈ H } φ (envCons d' ρ) :=
    (hEl.2 φ (envCons d' ρ) (fun i => by cases i <;> [exact hd'N; exact hρ _])).mp hRealN
  have heq : d' = d := (hDef d' (hEl.1 hd'N)).mp hRealH
  exact heq ▸ hd'N

/-- **Definable-Subset Reflection**: if `N ≺ H`, `H` is transitive, `A ∈ N`, and `D ⊆ A` (`D ∈ H`)
is defined over `H` by a formula `φ` with parameters in `N`, then `D ∈ N`. -/
theorem elemSubmodel_sep_mem {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    (hHTrans : H.IsTransitive) {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    {A D : ZFSet.{u}} (hAN : A ∈ N) (hDH : D ∈ H) (hDsub : D ⊆ A)
    (hDef : ∀ r ∈ A, r ∈ D ↔ Realize { z : ZFSet.{u} | z ∈ H } φ (envCons r ρ)) :
    D ∈ N := by
  -- Formula `ψ(x, A, ρ)` saying `∀ r, r ∈ x ↔ r ∈ A ∧ φ(r, ρ)`.
  -- Free variables of `ψ`: `0=x, 1=A, i+2=ρ i`.
  -- Inside `all` (`0=r`): `0=r, 1=x, 2=A, i+3=ρ i`.
  let φ' := φ.reindex (fun | 0 => 0 | n + 1 => n + 3)
  let ψ : ZFFormula := ZFFormula.all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 2).and φ'))
  have hρ' : ∀ i, envCons A ρ i ∈ N := fun i => by cases i <;> [exact hAN; exact hρ _]
  refine elemSubmodel_mem_of_unique_def hEl (φ := ψ) hρ' hDH fun x hxH => ?_
  simp only [ψ, φ', realize_all, realize_iff, realize_mem, realize_and, realize_reindex,
    Set.mem_ofPred_eq]
  have hComp : ∀ r, (envCons r (envCons x (envCons A ρ)) ∘
      fun | 0 => 0 | n + 1 => n + 3) = envCons r ρ := fun r => by
    funext i; cases i <;> rfl
  simp only [hComp, envCons_zero, envCons_succ]
  constructor
  · intro hall
    ext r; constructor
    · intro hrx
      obtain ⟨hrA, hφr⟩ := (hall r (hHTrans x hxH hrx)).mp hrx
      exact (hDef r hrA).mpr hφr
    · intro hrD
      have hrA := hDsub hrD
      exact (hall r (hHTrans A (hEl.1 hAN) hrA)).mpr ⟨hrA, (hDef r hrA).mp hrD⟩
  · intro heq r hrH
    rw [heq]
    exact ⟨fun hrD => ⟨hDsub hrD, (hDef r (hDsub hrD)).mp hrD⟩,
      fun ⟨hrA, hφr⟩ => (hDef r hrA).mpr hφr⟩

/-- **Existential Witness Reflection**: if `N ≺ H`, `H` is transitive, `ρ` lies in `N`, and
`∃ x ∈ H, Realize H φ (envCons x ρ)`, then `∃ x ∈ N, Realize H φ (envCons x ρ)`. -/
theorem elemSubmodel_witness {H N : ZFSet.{u}} (hEl : IsElemSubmodel H N)
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    (hex : ∃ x ∈ H, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ)) :
    ∃ x ∈ N, Realize { z : ZFSet.{u} | z ∈ H } φ (envCons x ρ) := by
  obtain ⟨x, hxN, hRealN⟩ := (hEl.2 (.ex φ) ρ hρ).mpr hex
  exact ⟨x, hxN, (hEl.2 φ (envCons x ρ)
    (fun i => by cases i <;> [exact hxN; exact hρ _])).mp hRealN⟩

/-- If `N ≺ H(θ)^M` (`θ` regular uncountable) and `N` is nonempty, then `∅ ∈ N`. -/
theorem elemSubmodel_empty_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    (∅ : ZFSet.{u}) ∈ N := by
  obtain ⟨a₀, ha₀N⟩ := hNe
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isEmpty 0)
    (ρ := fun _ => a₀) (fun _ => ha₀N) (empty_mem_heredCardLtIn hθM hθReg.1 hWθ) fun x hxH => ?_
  exact realize_isEmpty (M := { z | z ∈ heredCardLtIn M θ }) (fun _ _ hx hy => hHTrans _ hx hy) hxH

/-- `N ≺ H(θ)^M` is closed under unordered pairs `{x, y}`. -/
theorem elemSubmodel_upair_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    ({x, y} : ZFSet.{u}) ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isUPair 1 2 0)
    (ρ := fun | 0 => x | _ => y) (fun i => by cases i <;> assumption)
    (upair_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hx) (hEl.1 hy)) fun z hzH => ?_
  exact realize_isUPair (M := { z | z ∈ heredCardLtIn M θ }) (fun _ _ hx hy => hHTrans _ hx hy) hzH

/-- `N ≺ H(θ)^M` is closed under Kuratowski ordered pairs `⟨x, y⟩`. -/
theorem elemSubmodel_pair_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    ZFSet.pair x y ∈ N :=
  elemSubmodel_upair_mem hθM hθReg hWθ hEl
    (by simpa using elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hx)
    (elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hy)

/-- If `⟨x, y⟩ ∈ N` for `N ≺ H(θ)^M`, then `x ∈ N` and `y ∈ N`. -/
theorem elemSubmodel_pair_proj_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hxy : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hxyH := hEl.1 hxy
  have hxH : x ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ hxyH (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hyH : y ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ hxyH (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have h1 : x ∈ N := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ b ∈ ρ 1, ∃ v ∈ b, ρ 1 = ZFSet.pair (ρ 0) v) :=
      PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.isPair 2 0 3))
    obtain ⟨φ, _, hφ⟩ := hP
    refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => ZFSet.pair x y)
      (fun _ => hxy) hxH fun a haH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact haH; exact hxyH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨_, _, v, _, hp⟩; exact (ZFSet.pair_inj.mp hp).1.symm
    · intro ha; subst ha
      exact ⟨{a, y}, ZFSet.mem_pair.mpr (Or.inr rfl), y,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩
  have h2 : y ∈ N := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ b ∈ ρ 1, ∃ u ∈ b, ρ 1 = ZFSet.pair u (ρ 0)) :=
      PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.isPair 0 2 3))
    obtain ⟨φ, _, hφ⟩ := hP
    refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => ZFSet.pair x y)
      (fun _ => hxy) hyH fun b hbH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hbH; exact hxyH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨_, _, u, _, hp⟩; exact (ZFSet.pair_inj.mp hp).2.symm
    · rintro rfl; exact ⟨{x}, ZFSet.mem_pair.mpr (Or.inl rfl), x,
        ZFSet.mem_singleton.mpr rfl, rfl⟩
  exact ⟨h1, h2⟩

/-- `N ≺ H(θ)^M` is closed under binary unions and `insert`. -/
theorem elemSubmodel_union_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    x ∪ y ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φ, _, hφ⟩ := PureDelta0.isUnion 1 2 0
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun | 0 => x | _ => y) (fun i => by cases i <;> assumption)
    (union_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hx) (hEl.1 hy)) fun z hzH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by rcases i with _ | _ | _ <;> [exact hzH; exact hEl.1 hx; exact hEl.1 hy])]
  rfl

theorem elemSubmodel_insert_mem {θ N x y : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hx : x ∈ N) (hy : y ∈ N) :
    insert x y ∈ N := by
  rw [ZFSet.insert_eq]
  exact elemSubmodel_union_mem hθM hθReg hWθ hEl
    (by simpa using elemSubmodel_upair_mem hθM hθReg hWθ hEl hx hx) hy

/-- If `N ≺ H(θ)^M` (`θ` regular uncountable) is nonempty, then `ω ∈ N` and `ω ⊆ N`. -/
theorem elemSubmodel_omega_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    ZFSet.omega.{u} ∈ N := by
  obtain ⟨a₀, ha₀N⟩ := hNe
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  refine elemSubmodel_mem_of_unique_def hEl (φ := ZFFormula.isOmega 0)
    (ρ := fun _ => a₀) (fun _ => ha₀N) (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) fun x hxH => ?_
  exact realize_isOmega_iff (M := { z | z ∈ heredCardLtIn M θ })
    (fun _ _ hu hv => hHTrans _ hu hv) hxH

theorem elemSubmodel_omega_subset {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    ZFSet.omega.{u} ⊆ N := by
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  clear hx
  induction n with
  | zero => exact elemSubmodel_empty_mem hθM hθReg hWθ hEl hNe
  | succ n ih => exact elemSubmodel_insert_mem hθM hθReg hWθ hEl ih ih

/-- **Countable Subset Inclusion**: if `N ≺ H(θ)^M` (`θ` regular uncountable), `A ∈ N`, and
`IsCountableIn M A`, then `A ⊆ N`! -/
theorem elemSubmodel_countable_subset {θ N A : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hAN : A ∈ N) (hACnt : IsCountableIn M A) :
    A ⊆ N := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a₀, ha₀A⟩
  · exact ZFSet.empty_subset _
  · have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hAH : A ∈ heredCardLtIn M θ := hEl.1 hAN
    have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
    have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl ⟨A, hAN⟩
    have hWSubN : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨A, hAN⟩
    obtain ⟨f, hfM, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hAM TransitiveModel.omega_mem ha₀A hACnt
    -- Since `f ⊆ ω × A` and `ω × A ∈ H(θ)`, `f ∈ H(θ)`!
    have hfH : f ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
        (prod_mem_heredCardLtIn hθM hθReg hWθ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) hAH)
        hfSurj.1.1
    -- `IsSurjection ω A f` is `PureDelta0`, so by elementarity there is a surjection `f' ∈ N`!
    have hSurjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSurjection (ρ 1) (ρ 2) (ρ 0)) :=
      ((PureDelta0.isFunc 1 2 0).and
        (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).of_iff fun _ => Iff.rfl
    obtain ⟨φ, _, hφ⟩ := hSurjP
    let ρ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | _ => A
    have hρN : ∀ i, ρ i ∈ N := fun i => by cases i <;> assumption
    have hExH : ∃ g ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } φ (envCons g ρ) := by
      refine ⟨f, hfH, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
        rcases i with _ | _ | _ <;> [exact hfH; exact hEl.1 hWN; exact hAH])).mpr hfSurj⟩
    obtain ⟨g, hgN, hgReal⟩ := elemSubmodel_witness hEl hρN hExH
    have hgSurj : IsSurjection ZFSet.omega.{u} A g :=
      (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
        rcases i with _ | _ | _ <;> [exact hEl.1 hgN; exact hEl.1 hWN; exact hAH])).mp hgReal
    intro y hyA
    obtain ⟨n, hnW, hny⟩ := hgSurj.2 y hyA
    -- `y` is the unique `z ∈ H(θ)` with `pair n z ∈ g`!
    obtain ⟨ψ, _, hψ⟩ := PureDelta0.pair_mem 1 0 2
    have hnN : n ∈ N := hWSubN hnW
    refine elemSubmodel_mem_of_unique_def hEl (φ := ψ)
      (ρ := fun | 0 => n | _ => g) (fun i => by cases i <;> assumption)
      (hHTrans A hAH hyA) fun z hzH => ?_
    rw [hψ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hzH; exact hEl.1 hnN; exact hEl.1 hgN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hnz => (isFunction_of_isFunc hgSurj.1).2 n z y hnz hny, fun h => h ▸ hny⟩

/-- For `N ≺ H(θ)^M` (`θ` regular with `ω₁^M ∈ θ`) nonempty, `ω₁^M ∈ N`. -/
theorem elemSubmodel_aleph1In_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N) :
    aleph1In M ∈ N := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl hNe
  -- In `H(θ)`, `IsCountableIn M x ↔ ∃ f ∈ H(θ), IsInjection x ω f` for every `x ∈ H(θ)`.
  have hCntAbs : ∀ x ∈ heredCardLtIn M θ,
      IsCountableIn M x ↔ ∃ f ∈ heredCardLtIn M θ, IsInjection x ZFSet.omega.{u} f := by
    intro x hxH
    constructor
    · rintro ⟨f, hfM, hfInj⟩
      exact ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
        (prod_mem_heredCardLtIn hθM hθReg hWθ hxH (omega_mem_heredCardLtIn hθM hθReg.1 hWθ))
        hfInj.1.1, hfInj⟩
    · rintro ⟨f, hfH, hfInj⟩
      exact ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hfInj⟩
  -- `ω₁^M` is the unique `x ∈ H(θ)` that is an ordinal, uncountable in `H(θ)`, with all
  -- elements countable in `H(θ)`.
  have hInjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsInjection (ρ 1) (ρ 2) (ρ 0)) :=
    ((PureDelta0.isFunc 1 2 0).and
      (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 2 0 3).imp
          ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))).of_iff fun _ => Iff.rfl
  have hChar : PureFormula (fun T ρ =>
      ZFSet.IsOrdinal (ρ 0) ∧
      (¬ ∃ f ∈ T, IsInjection (ρ 0) (ρ 1) f) ∧
      ∀ α ∈ ρ 0, ∃ f ∈ T, IsInjection α (ρ 1) f) :=
    (PureDelta0.isOrdinal 0).toPureFormula.and
      ((hInjP.toPureFormula.ex).not.and
        (PureFormula.ball 0
          ((hInjP.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).toPureFormula.ex)))
  obtain ⟨φ, hφ⟩ := hChar
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun _ => ZFSet.omega.{u}) (fun _ => hWN)
    (aleph1In_mem_heredCardLtIn hθM hθReg.1 h1θ) fun x hxH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by cases i <;> [exact hxH; exact hEl.1 hWN])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  rw [← hCntAbs x hxH]
  constructor
  · rintro ⟨hxOrd, hxUnc, hxMem⟩
    exact eq_aleph1In_of_char ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1 hxOrd hxUnc
      fun α hα => (hCntAbs α (hHTrans x hxH hα)).mpr (hxMem α hα)
  · rintro rfl
    exact ⟨isOrdinal_aleph1In, not_isCountableIn_aleph1In,
      fun α hα => (hCntAbs α (hHTrans _ (aleph1In_mem_heredCardLtIn hθM hθReg.1 h1θ) hα)).mp
        (isCountableIn_of_mem_aleph1In hα)⟩

/-- For any countable `N ≺ H(θ)^M` (`θ` regular with `ω₁^M ∈ θ`), `N ∩ ω₁^M` is a countable
ordinal `δ ∈ ω₁^M`. -/
theorem elemSubmodel_inter_aleph1In_isOrdinal {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ)) :
    ZFSet.IsOrdinal (N ∩ aleph1In M) ∧ N ∩ aleph1In M ∈ aleph1In M := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hOrd : ZFSet.IsOrdinal (N ∩ aleph1In M) := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun α hα β hβα => ?_, fun α hα => isOrdinal_aleph1In.mem (ZFSet.mem_inter.mp hα).2⟩
    obtain ⟨hαN, hα1⟩ := ZFSet.mem_inter.mp hα
    have hαSubN : α ⊆ N :=
      elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hαN (isCountableIn_of_mem_aleph1In hα1)
    exact ZFSet.mem_inter.mpr ⟨hαSubN hβα, isOrdinal_aleph1In.isTransitive _ hα1 hβα⟩
  have hInterM : N ∩ aleph1In M ∈ M := TransitiveModel.inter_mem hEl.1 aleph1In_mem
  have hCnt : IsCountableIn M (N ∩ aleph1In M) :=
    isCountableIn_of_subset hInterM hEl.1 (fun _ hx => (ZFSet.mem_inter.mp hx).1) hEl.2.1
  refine ⟨hOrd, ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous hOrd (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact hlt
  · exact (not_isCountableIn_aleph1In (heq ▸ hCnt)).elim
  · exact (not_isCountableIn_aleph1In
      (isCountableIn_of_subset aleph1In_mem hInterM (hOrd.isTransitive _ hgt) hCnt)).elim

/-- If `N ≺ H(θ)^M` contains `poset.P, poset.le, D, r` where `D` is dense in `poset` and
`r ∈ poset.P`, then there exists `d ∈ D ∩ N` with `poset.Le d r`. -/
theorem elemSubmodel_dense_witness {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (poset : ForcingPoset M) (_hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {D r : ZFSet.{u}} (hDN : D ∈ N) (hDense : poset.IsDense D)
    (hrP : r ∈ poset.P) (hrN : r ∈ N) :
    ∃ d ∈ D, d ∈ N ∧ poset.Le d r := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3) :=
    (PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3)
  obtain ⟨φ, _, hφ⟩ := hP
  let ρ : ℕ → ZFSet.{u} := fun | 0 => D | 1 => r | _ => poset.le
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  obtain ⟨d₀, hd₀D, hd₀Le⟩ := hDense r hrP
  have hd₀H : d₀ ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hDN) hd₀D
  have hExH : ∃ d ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons d ρ) :=
    ⟨d₀, hd₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hd₀H; exact hEl.1 hDN; exact hEl.1 hrN; exact hEl.1 hLeN])).mpr
      ⟨hd₀D, hd₀Le⟩⟩
  obtain ⟨d, hdN, hdReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hdSpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    rcases i with _ | _ | _ | _ <;>
      [exact hEl.1 hdN; exact hEl.1 hDN; exact hEl.1 hrN; exact hEl.1 hLeN])).mp hdReal
  exact ⟨d, hdSpec.1, hdN, hdSpec.2⟩

/-- If `N ≺ H(θ)^M` contains `poset.P, poset.le, D` where `D ⊆ poset.P` is dense in `poset`,
then there exists a maximal antichain `A ∈ N` of `poset` with `A ⊆ D`. -/
theorem elemSubmodel_exists_maxAntichain_in {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (poset : ForcingPoset M) (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {D : ZFSet.{u}} (hDN : D ∈ N) (hDSub : D ⊆ poset.P) (hDense : poset.IsDense D) :
    ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ D := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hDM : D ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
  obtain ⟨A₀, hA₀In, hA₀SubD, hA₀MaxD⟩ := exists_max_antichain_in_subset poset hDM hDSub
  obtain ⟨hA₀M, hA₀Anti⟩ := (mem_antichainsIn poset).mp hA₀In
  have hA₀Max : poset.IsMaxAntichain A₀ := by
    refine ⟨hA₀Anti, fun p hpP => ?_⟩
    obtain ⟨d, hdD, hdp⟩ := hDense p hpP
    obtain ⟨a, haA₀, r, hrP, hrd, hra⟩ := hA₀MaxD d hdD
    exact ⟨a, haA₀, r, hrP, hrd.trans hdp, hra⟩
  have hA₀H : A₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hA₀M (hEl.1 hPN) hA₀Anti.1
  -- `IsMaxAntichain A ∧ A ⊆ D` is `PureDelta0` in `(A, P, le, D)`!
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hMaxP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=P, 2=le, 3=D`
      ρ 0 ⊆ ρ 1 ∧
      (∀ p ∈ ρ 0, ∀ q ∈ ρ 0, p ≠ q →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w q ∈ ρ 2) ∧
      (∀ p ∈ ρ 1, ∃ a ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w p ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
      ρ 0 ⊆ ρ 3) :=
    (PureDelta0.subset 0 1).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 3 4).not))).and
       ((PureDelta0.ball 1 (PureDelta0.bex 1 (hCompat 1 0 3 4))).and
        (PureDelta0.subset 0 3)))
  obtain ⟨φ, _, hφ⟩ := hMaxP
  let ρ : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => D
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  have hExH : ∃ A ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons A ρ) :=
    ⟨A₀, hA₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hA₀H; exact hEl.1 hPN; exact hEl.1 hLeN; exact hEl.1 hDN])).mpr
      ⟨hA₀Max.1.1, hA₀Max.1.2, hA₀Max.2, hA₀SubD⟩⟩
  obtain ⟨A, hAN, hAReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hASpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    rcases i with _ | _ | _ | _ <;>
      [exact hEl.1 hAN; exact hEl.1 hPN; exact hEl.1 hLeN; exact hEl.1 hDN])).mp hAReal
  exact ⟨A, hAN, ⟨⟨hASpec.1, hASpec.2.1⟩, hASpec.2.2.1⟩, hASpec.2.2.2⟩

end TopologyByExample.Forcing
