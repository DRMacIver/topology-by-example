module

public import Engelking.Glossary.Ch6

@[expose] public section

/-!
# Glossary for Engelking, Section 7.1 (Dimension theory of topological spaces: ind, Ind, dim)

Conventions (see `docs/glossary/7.1.md` for the plain-English version):
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6). Item ids refer to `items/7.1.json`.
* Dimension values are elements of `WithTop ℤ`: an integer `≥ -1`, or `⊤` for the book's "infinite number" `∞`.
  The book's convention `n ≤ ∞` and `n + ∞ = ∞` (7.1.D.ext-convention) is the order and addition of `WithTop ℤ`.
* Neighbourhoods are open sets containing the point (`IsNbhd`, §1.1), and the frontier `Fr U` is Mathlib's `frontier U`.
* Families. Covers and refinements in the definition of `dim` are finite and indexed by `Fin k` (as in §6.2, decision D1).
  The order of a family is counted by index (decision D1): `OrderLE A n` says any `n + 2` distinct indices give an empty
  intersection.
* The dimensions are defined by the book's recursive conditions. Each is encoded through a predicate on natural numbers
  `k`, meaning "the dimension is `≤ k - 1`" (so `k = 0` is the level `-1`). `levelValue` then takes the least such `k`.
  The predicates are defined for every space. The book defines `ind` only for regular spaces, `Ind` only for normal spaces,
  and `dim` only for Tychonoff spaces. Translators must add the appropriate hypothesis to each statement.
* `βX` is Mathlib's `StoneCech X`, and `X` sits in it through `stoneCechUnit`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ### The value of a dimension from its levels -/

open scoped Classical in
/-- Helper for 7.1.D.MU1-MU4, 7.1.D.BC1-BC4, 7.1.D.CL1-CL3: given `P k` meaning "the dimension is `≤ k - 1`", the value is
the least `k - 1` with `P k`, or `⊤` (the book's `∞`) if no `k` works. -/
noncomputable def levelValue (P : ℕ → Prop) : WithTop ℤ :=
  if h : ∃ k : ℕ, P k then (((Nat.find h : ℕ) : ℤ) - 1 : ℤ) else ⊤

/-- Helper: `levelValue P ≤ n` (for `n : ℕ`) says that `P (n + 1)`, when `P` is monotone. -/
theorem levelValue_le_iff {P : ℕ → Prop} (hP : Monotone P) (n : ℕ) :
    levelValue P ≤ ((n : ℤ) : WithTop ℤ) ↔ P (n + 1) := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    constructor
    · intro hle
      exact hP (by omega) (Nat.find_spec h)
    · intro hP'
      have := Nat.find_min' h hP'
      omega
  · constructor
    · intro hle
      simp at hle
    · intro hP'
      exact absurd ⟨n + 1, hP'⟩ h

/-- Helper: `levelValue P = -1` exactly when `P 0`. -/
theorem levelValue_eq_neg_one_iff (P : ℕ → Prop) :
    levelValue P = ((-1 : ℤ) : WithTop ℤ) ↔ P 0 := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_eq_coe]
    constructor
    · intro he
      have h0 : Nat.find h = 0 := by omega
      have hs := Nat.find_spec h
      rwa [h0] at hs
    · intro h0
      have : Nat.find h = 0 := le_antisymm (Nat.find_min' h h0) (Nat.zero_le _)
      rw [this]
      norm_num
  · constructor
    · intro he
      exact absurd he WithTop.top_ne_coe
    · intro h0
      exact absurd ⟨0, h0⟩ h

/-! ### Menger-Urysohn dimension `ind` (7.1.D.MU1-MU4, 7.1.D.ind-name) -/

/-- Engelking 7.1.D.MU1-MU4 (levels): `IndLEShift k X` says that `ind X ≤ k - 1`.
* `k = 0` (the level `-1`): `X` is empty (MU1).
* `k + 1` (the level `k`): for every point `x` and neighbourhood `V` of `x` there is an open `U` with `x ∈ U ⊆ V`
  and `ind (Fr U) ≤ k - 1` (MU2). The frontier is a subspace, so `IndLEShift k` is applied to `↥(frontier U)`. -/
def IndLEShift : ℕ → (X : Type u) → [TopologicalSpace X] → Prop
  | 0, X, _ => IsEmpty X
  | k + 1, X, _ => ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IndLEShift k ↥(frontier U)

open scoped Classical in
/-- Engelking 7.1.D.ind-name: the Menger-Urysohn (small inductive) dimension `ind X`, a value in `WithTop ℤ`
(`⊤` is the book's `∞`). Defined by the levels `IndLEShift`, so that `ind X = n` means that `n` is the least
integer with `ind X ≤ n` (MU3, MU4). Meaningful for regular `X`. -/
noncomputable def ind (X : Type u) [TopologicalSpace X] : WithTop ℤ :=
  levelValue (fun k => IndLEShift k X)

/-- Engelking 7.1.D.MU1-MU4 (monotonicity of the levels): a level `k` implies every higher level. -/
theorem indLEShift_succ (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IndLEShift k X → IndLEShift (k + 1) X := by
  induction k with
  | zero =>
    intro X _ h x V _
    have : IsEmpty X := h
    exact isEmptyElim x
  | succ k ih =>
    intro X _ h x V hV
    obtain ⟨U, hU, hUV, hk⟩ := h x V hV
    exact ⟨U, hU, hUV, ih _ hk⟩

/-- Engelking 7.1.D.MU1-MU4 (monotonicity): `IndLEShift` is monotone in the level. -/
theorem indLEShift_of_le {X : Type u} [TopologicalSpace X] {j k : ℕ} (hjk : j ≤ k)
    (h : IndLEShift j X) : IndLEShift k X := by
  induction hjk with
  | refl => exact h
  | step _ ih => exact indLEShift_succ _ _ ih

/-- Engelking 7.1.D.ind-name (bridge): `ind X ≤ n` (for `n ≥ 0`) is the level condition
`IndLEShift (n + 1) X`, i.e. MU2 at level `n`. -/
theorem ind_le_iff (X : Type u) [TopologicalSpace X] (n : ℕ) :
    ind X ≤ ((n : ℤ) : WithTop ℤ) ↔ IndLEShift (n + 1) X :=
  levelValue_le_iff (P := fun k => IndLEShift k X) (fun _ _ hab h => indLEShift_of_le hab h) n

/-- Engelking 7.1.D.MU1 (bridge): `ind X = -1` exactly when `X` is empty. -/
theorem ind_eq_neg_one_iff (X : Type u) [TopologicalSpace X] :
    ind X = ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X :=
  levelValue_eq_neg_one_iff _

/-! ### Brouwer-Čech dimension `Ind` (7.1.D.BC1-BC4, 7.1.D.Ind-name) -/

/-- Engelking 7.1.D.BC1-BC4 (levels): `IndLargeLEShift k X` says that `Ind X ≤ k - 1`, for a normal space `X`.
* `k = 0`: `X` is empty (BC1).
* `k + 1`: for every closed `A` and open `V ⊇ A` there is an open `U` with `A ⊆ U ⊆ V` and
  `Ind (Fr U) ≤ k - 1` (BC2). -/
def IndLargeLEShift : ℕ → (X : Type u) → [TopologicalSpace X] → Prop
  | 0, X, _ => IsEmpty X
  | k + 1, X, _ => ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U)

open scoped Classical in
/-- Engelking 7.1.D.Ind-name: the Brouwer-Čech (large inductive) dimension `Ind X`, a value in `WithTop ℤ`
(`⊤` is the book's `∞`). Meaningful for normal `X`. -/
noncomputable def Ind (X : Type u) [TopologicalSpace X] : WithTop ℤ :=
  levelValue (fun k => IndLargeLEShift k X)

/-- Engelking 7.1.D.BC1-BC4 (monotonicity of the levels). -/
theorem indLargeLEShift_succ (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IndLargeLEShift k X → IndLargeLEShift (k + 1) X := by
  induction k with
  | zero =>
    intro X _ h A V _ _ _
    have : IsEmpty X := h
    refine ⟨∅, isOpen_empty, fun x _ => isEmptyElim x, fun x _ => isEmptyElim x, ?_⟩
    show IsEmpty ↥(frontier (∅ : Set X))
    exact ⟨fun x => isEmptyElim x.1⟩
  | succ k ih =>
    intro X _ h A V hA hV hAV
    obtain ⟨U, hU, hAU, hUV, hk⟩ := h A V hA hV hAV
    exact ⟨U, hU, hAU, hUV, ih _ hk⟩

/-- Engelking 7.1.D.BC1-BC4 (monotonicity): `IndLargeLEShift` is monotone in the level. -/
theorem indLargeLEShift_of_le {X : Type u} [TopologicalSpace X] {j k : ℕ} (hjk : j ≤ k)
    (h : IndLargeLEShift j X) : IndLargeLEShift k X := by
  induction hjk with
  | refl => exact h
  | step _ ih => exact indLargeLEShift_succ _ _ ih

/-- Engelking 7.1.D.Ind-name (bridge): `Ind X ≤ n` (for `n ≥ 0`) is the level condition `IndLargeLEShift (n + 1) X`. -/
theorem Ind_le_iff (X : Type u) [TopologicalSpace X] (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔ IndLargeLEShift (n + 1) X :=
  levelValue_le_iff (P := fun k => IndLargeLEShift k X) (fun _ _ hab h => indLargeLEShift_of_le hab h) n

/-- Engelking 7.1.D.BC1 (bridge): `Ind X = -1` exactly when `X` is empty. -/
theorem Ind_eq_neg_one_iff (X : Type u) [TopologicalSpace X] :
    Ind X = ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X :=
  levelValue_eq_neg_one_iff _

/-! ### Order of a family (7.1.D.order) -/

/-- Engelking 7.1.D.order (predicate, indexed form): the order of the family `A = {A_s}_{s∈S}` is at most `n`,
i.e. for every finite set `F` of at least `n + 2` distinct indices, `⋂_{s∈F} A_s = ∅`. Counted by index (D1).
Meaningful for integers `n ≥ -1`. -/
def OrderLE {X S : Type*} (A : S → Set X) (n : ℤ) : Prop :=
  ∀ F : Finset S, n + 2 ≤ (F.card : ℤ) → ⋂ s ∈ F, A s = ∅

/-- Engelking 7.1.D.order (monotonicity): an order bound `≤ n` implies `≤ m` for `m ≥ n`. -/
theorem orderLE_of_le {X S : Type*} {A : S → Set X} {n m : ℤ} (h : OrderLE A n) (hnm : n ≤ m) :
    OrderLE A m := by
  intro F hF
  exact h F (by linarith)

open scoped Classical in
/-- Engelking 7.1.D.order: `ord A`, the order of the family `A`, a value in `WithTop ℤ` (`⊤` is the book's `∞`). -/
noncomputable def ord {X S : Type*} (A : S → Set X) : WithTop ℤ :=
  levelValue (fun k => OrderLE A ((k : ℤ) - 1))

/-- Engelking 7.1.D.order (bridge): `ord A ≤ n` (for `n ≥ 0`) is `OrderLE A n`. -/
theorem ord_le_iff {X S : Type*} (A : S → Set X) (n : ℕ) :
    ord A ≤ ((n : ℤ) : WithTop ℤ) ↔ OrderLE A (n : ℤ) := by
  unfold ord
  have key := levelValue_le_iff (P := fun k : ℕ => OrderLE A ((k : ℤ) - 1))
    (fun _ _ hab h => orderLE_of_le h (by omega)) n
  simpa using key

/-! ### Swellings and shrinkings (7.1.D.swelling, 7.1.D.shrinking) -/

section Swelling

variable {X : Type u}

/-- Engelking 7.1.D.swelling: `B` is a swelling of the family `A = {A_s}_{s∈S}` of subsets of `X`:
`A_s ⊆ B_s` for every `s`, and for every finite set `F` of indices, `⋂_{s∈F} A_s = ∅` iff `⋂_{s∈F} B_s = ∅`. -/
def IsSwelling {S : Type*} (A B : S → Set X) : Prop :=
  (∀ s, A s ⊆ B s) ∧ ∀ F : Finset S, (⋂ s ∈ F, A s = ∅ ↔ ⋂ s ∈ F, B s = ∅)

/-- Engelking 7.1.D.shrinking: `B` is a shrinking of the family `A = {A_s}_{s∈S}` of subsets of `X`: `B` is a cover of `X`
and `B_s ⊆ A_s` for every `s`. -/
def IsShrinking {S : Type*} (A B : S → Set X) : Prop :=
  IsCover B ∧ ∀ s, B s ⊆ A s

end Swelling

/-! ### Čech-Lebesgue (covering) dimension `dim` (7.1.D.CL1-CL3, 7.1.D.CL-name) -/

/-- Engelking 7.1.D.CL1: `DimLE n X` says `dim X ≤ n` for an integer `n ≥ -1`, for a Tychonoff space `X`:
every finite functionally open cover `U = (U_i)_{i<k}` of `X` has a finite functionally open refinement `V = (V_j)_{j<m}`
of order `≤ n`. A refinement is a cover each of whose members lies inside some member of `U` (`IsRefinement`, §3.1). -/
def DimLE (n : ℤ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
    ∃ (m : ℕ) (V : Fin m → Set X), IsFunctionallyOpenCover V ∧ IsRefinement V U ∧ OrderLE V n

open scoped Classical in
/-- Engelking 7.1.D.CL-name: the Čech-Lebesgue (covering) dimension `dim X`, a value in `WithTop ℤ`
(`⊤` is the book's `∞`). Meaningful for Tychonoff `X`. -/
noncomputable def dim (X : Type u) [TopologicalSpace X] : WithTop ℤ :=
  levelValue (fun k => DimLE ((k : ℤ) - 1) X)

/-- Engelking 7.1.D.CL1 (monotonicity): `DimLE n X` implies `DimLE m X` for `m ≥ n`. -/
theorem dimLE_of_le {X : Type u} [TopologicalSpace X] {n m : ℤ} (h : DimLE n X) (hnm : n ≤ m) :
    DimLE m X := by
  intro k U hU
  obtain ⟨j, V, hV, href, hord⟩ := h k U hU
  exact ⟨j, V, hV, href, orderLE_of_le hord hnm⟩

/-- Engelking 7.1.D.CL-name (bridge): `dim X ≤ n` (for `n ≥ 0`) is `DimLE n X`. -/
theorem dim_le_iff (X : Type u) [TopologicalSpace X] (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔ DimLE (n : ℤ) X := by
  unfold dim
  have key := levelValue_le_iff (P := fun k : ℕ => DimLE ((k : ℤ) - 1) X)
    (fun _ _ hab h => dimLE_of_le h (by omega)) n
  simpa using key

/-- Engelking 7.1.D.CL2 (bridge): `dim X = -1` exactly when `DimLE (-1) X`. -/
theorem dim_eq_neg_one_iff (X : Type u) [TopologicalSpace X] :
    dim X = ((-1 : ℤ) : WithTop ℤ) ↔ DimLE (-1) X := by
  unfold dim
  have key := levelValue_eq_neg_one_iff (fun k : ℕ => DimLE ((k : ℤ) - 1) X)
  simpa using key

/-- The whole space is functionally open (used in the bridge `dimLE_neg_one_iff`). -/
theorem dim_aux_isFunctionallyOpen_univ (X : Type u) [TopologicalSpace X] :
    IsFunctionallyOpen (univ : Set X) := by
  unfold IsFunctionallyOpen IsFunctionallyClosed
  exact ⟨fun _ => 1, continuous_const, by ext x; simp⟩

/-- Engelking 7.1.D.dim-zero (bridge): `DimLE (-1) X` holds exactly when `X` is empty. -/
theorem dimLE_neg_one_iff (X : Type u) [TopologicalSpace X] :
    DimLE (-1) X ↔ IsEmpty X := by
  constructor
  · intro h
    by_contra hne
    rw [not_isEmpty_iff] at hne
    obtain ⟨x⟩ := hne
    obtain ⟨m, V, hV, _, hord⟩ :=
      h 1 (fun _ => univ) ⟨by unfold IsCover; ext x; simp, fun _ => dim_aux_isFunctionallyOpen_univ X⟩
    have hcov : ⋃ s, V s = univ := hV.1
    have hx : x ∈ ⋃ s, V s := by rw [hcov]; exact mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    have h1 : V s = ∅ := by simpa using hord {s} (by norm_num)
    simp [h1] at hs
  · intro hE k U hU
    refine ⟨k, U, hU, fun t => ⟨t, subset_refl _⟩, ?_⟩
    intro F _
    exact Set.eq_empty_of_subset_empty (fun x _ => isEmptyElim x)

/-! ### The operator `Ex` on open sets (7.1.D.Ex) -/

/-- Engelking 7.1.D.Ex: for an open subset `U` of `X`, `Ex U = βX \ closure(X \ U)` in `βX = StoneCech X`, where `X` is
embedded by `stoneCechUnit` and the closure is taken in `βX`. The set `X \ U` is `Uᶜ`. -/
def Ex {X : Type u} [TopologicalSpace X] (U : Set X) : Set (StoneCech X) :=
  (closure (stoneCechUnit '' Uᶜ))ᶜ

/-- Engelking 7.1.D.Ex: `Ex U` is open in `βX`. -/
theorem isOpen_Ex {X : Type u} [TopologicalSpace X] (U : Set X) : IsOpen (Ex U) :=
  isOpen_compl_iff.2 isClosed_closure

/-- Engelking 7.1.D.Ex-monotone: `Ex` is monotone. -/
theorem Ex_mono {X : Type u} [TopologicalSpace X] {U V : Set X} (h : U ⊆ V) : Ex U ⊆ Ex V := by
  unfold Ex
  apply compl_subset_compl.2
  apply closure_mono
  exact image_mono (compl_subset_compl.2 h)

/-- Engelking 7.1.D.Ex-largest (trace): for a Tychonoff `X` and an open `U ⊆ X`, `Ex U` meets `X` in `U`. -/
theorem stoneCechUnit_preimage_Ex {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) {U : Set X}
    (hU : IsOpen U) : stoneCechUnit ⁻¹' Ex U = U := by
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  ext x
  constructor
  · intro hx
    by_contra hxU
    apply hx
    exact subset_closure ⟨x, hxU, rfl⟩
  · intro hxU hcl
    obtain ⟨O, hO, hOpre⟩ := (isInducing_stoneCechUnit (X := X)).isOpen_iff.1 hU
    have hmem : stoneCechUnit x ∈ O := by
      have : x ∈ stoneCechUnit ⁻¹' O := by rw [hOpre]; exact hxU
      exact this
    obtain ⟨y, hyO, z, hz, hzy⟩ := mem_closure_iff.1 hcl O hO hmem
    have hzO : stoneCechUnit z ∈ O := by rw [hzy]; exact hyO
    have hzU : z ∈ stoneCechUnit ⁻¹' O := hzO
    rw [hOpre] at hzU
    exact hz hzU

/-- Engelking 7.1.D.Ex-largest: `Ex U` is the largest open subset of `βX` whose trace on `X` is `U`. -/
theorem Ex_largest {X : Type u} [TopologicalSpace X] {U : Set X} {W : Set (StoneCech X)}
    (hW : IsOpen W) (hWU : stoneCechUnit ⁻¹' W = U) : W ⊆ Ex U := by
  intro p hpW
  show p ∉ closure (stoneCechUnit '' Uᶜ)
  intro hpcl
  obtain ⟨y, hyW, z, hz, hzy⟩ := mem_closure_iff.1 hpcl W hW hpW
  have hzW : stoneCechUnit z ∈ W := by rw [hzy]; exact hyW
  have hzW' : z ∈ stoneCechUnit ⁻¹' W := hzW
  rw [hWU] at hzW'
  exact hz hzW'

end Engelking

end
