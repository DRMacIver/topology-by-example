/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Solution to TBE-OP-5088

Resolves `HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact` in the
affirmative using the compact, `T1`, homogeneous space `CoFiniteCantorFibers.Space = ℤ × (ℕ → Bool)`
where a nonempty set `U` is open iff every vertical slice `{c | (n, c) ∈ U}` is open in the Cantor
space `ℕ → Bool` and all but finitely many fibers `{n} × univ` are contained in `U`.

* `Space` is compact, `T1` (hence `T0`), and homogeneous (hence `OpenOrbitsSpace`).
* `Space` fails `CompactOpenHomeoGroup`: inversion is not continuous at `id` for the subbasic open
  set `M(univ ×ˢ {c₀}, {(0, c₁)}ᶜ)`, because any finite collection of compact-open constraints
  `M(Kᵢ, Uᵢ)` misses infinitely many fibers `m₀, m₁, ...` and allows a Hilbert-hotel homeomorphism
  splitting a small clopen cylinder `B₀ = B₀' ⊔ B₀''` around `c₁` in fiber `0`, mapping
  `{0} × B₀'' ≃ₜ {0} × B₀`, `{0} × B₀' ≃ₜ {m₀} × univ` (sending `(0, c₁) ↦ (m₀, c₀)`), and
  shifting `{mₖ} × univ ↦ {mₖ₊₁} × univ`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5088

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace CoFiniteCantorFibers

/-- The Cantor fiber `ℕ → Bool`. -/
abbrev Cantor : Type := ℕ → Bool

/-- Underlying carrier `ℤ × (ℕ → Bool)` with the co-finite-fiber Cantor topology. -/
structure Space where
  /-- Fiber index in `ℤ`. -/
  row : ℤ
  /-- Point in the Cantor fiber `ℕ → Bool`. -/
  col : Cantor

/-- The set of fiber indices where `U` omits at least one point. -/
def badRows (U : Set Space) : Set ℤ :=
  {n : ℤ | ∃ c : Cantor, ⟨n, c⟩ ∉ U}

/-- Vertical slice of `U` at fiber `n`. -/
def slice (U : Set Space) (n : ℤ) : Set Cantor :=
  {c : Cantor | ⟨n, c⟩ ∈ U}

/-- Openness predicate for `Space`. -/
def isFiberOpen (U : Set Space) : Prop :=
  U = ∅ ∨ ((badRows U).Finite ∧ ∀ n : ℤ, IsOpen (slice U n))

/-- The co-finite-fiber Cantor topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen := isFiberOpen
  isOpen_univ := Or.inr ⟨by simp [badRows], fun _ ↦ isOpen_univ⟩
  isOpen_inter U V hU hV := by
    by_cases hemp : U ∩ V = ∅
    · exact Or.inl hemp
    · have hUne : U ≠ ∅ := fun h ↦ hemp (by simp [h])
      have hVne : V ≠ ∅ := fun h ↦ hemp (by simp [h])
      obtain ⟨hUb, hUs⟩ := hU.resolve_left hUne
      obtain ⟨hVb, hVs⟩ := hV.resolve_left hVne
      refine Or.inr ⟨(hUb.union hVb).subset ?_, fun n ↦ (hUs n).inter (hVs n)⟩
      rintro n ⟨c, hc⟩
      by_cases h1 : ⟨n, c⟩ ∈ U
      · exact Or.inr ⟨c, fun h2 ↦ hc ⟨h1, h2⟩⟩
      · exact Or.inl ⟨c, h1⟩
  isOpen_sUnion ℱ hℱ := by
    by_cases hemp : ⋃₀ ℱ = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U₀, hU₀ℱ, hxU₀⟩ := ne_empty_iff_nonempty.1 hemp
      have hU₀ne : U₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x, hxU₀⟩
      obtain ⟨hU₀b, _⟩ := (hℱ U₀ hU₀ℱ).resolve_left hU₀ne
      refine Or.inr ⟨hU₀b.subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨c, fun hmem ↦ hc ⟨U₀, hU₀ℱ, hmem⟩⟩
      · have heq : slice (⋃₀ ℱ) n = ⋃ U ∈ ℱ, slice U n := by
          ext c; simp [slice]
        rw [heq]
        refine isOpen_biUnion fun U hUℱ ↦ ?_
        rcases hℱ U hUℱ with rfl | ⟨_, hUs⟩
        · simp [slice]
        · exact hUs n

/-- `Space` is `T1` (hence `T0`). -/
instance instT1Space : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨(finite_singleton x.row).subset ?_, fun n ↦ ?_⟩
    · rintro n ⟨c, hc⟩
      have heq : (⟨n, c⟩ : Space) = x := by
        by_contra hne; exact hc hne
      exact congrArg Space.row heq
    · by_cases hn : n = x.row
      · subst hn
        have heq : slice ({x}ᶜ) x.row = ({x.col}ᶜ : Set Cantor) := by
          cases x with | mk xr xc => ext c; simp [slice]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : slice ({x}ᶜ) n = univ := by
          ext c
          simp only [slice, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
          intro h; exact hn (congrArg Space.row h)
        rw [heq]
        exact isOpen_univ

/-- Every fiber embedding `c ↦ ⟨n, c⟩` is continuous. -/
theorem continuous_fiber (n : ℤ) : Continuous (fun c : Cantor ↦ (⟨n, c⟩ : Space)) := by
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨_, hUs⟩
  · exact isOpen_empty
  · exact hUs n

/-- `Space` is compact. -/
instance instCompactSpace : CompactSpace Space := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_⟩
  let x₀ : Space := ⟨0, fun _ ↦ false⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ x₀))
  have hU₀ne : U i₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x₀, hi₀⟩
  obtain ⟨hbad, _⟩ := (hUo i₀).resolve_left hU₀ne
  have hrow_cov : ∀ n : ℤ, ∃ t : Finset ι,
      ∀ c : Cantor, ∃ i ∈ t, (⟨n, c⟩ : Space) ∈ U i := fun n ↦ by
    have hVopen : ∀ i : ι, IsOpen ((fun c : Cantor ↦ (⟨n, c⟩ : Space)) ⁻¹' U i) := fun i ↦
      (hUo i).preimage (continuous_fiber n)
    have hVcov : (univ : Set Cantor) ⊆ ⋃ i, (fun c : Cantor ↦ (⟨n, c⟩ : Space)) ⁻¹' U i :=
      fun c _ ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ ⟨n, c⟩))
        exact mem_iUnion.2 ⟨i, hi⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ hVopen hVcov
    refine ⟨t, fun c ↦ ?_⟩
    obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht (mem_univ c))
    exact ⟨i, hi, hci⟩
  choose rowFin hrowFin using hrow_cov
  refine ⟨insert i₀ (hbad.toFinset.biUnion rowFin), fun x _ ↦ ?_⟩
  by_cases hx : x.row ∈ badRows (U i₀)
  · obtain ⟨i, hi, hxi⟩ := hrowFin x.row x.col
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem
      (Finset.mem_biUnion.2 ⟨x.row, hbad.mem_toFinset.2 hx, hi⟩), hxi⟩
  · have hmem : x ∈ U i₀ := by
      by_contra hnot
      exact hx ⟨x.col, hnot⟩
    exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hmem⟩

/-- `Space` is homogeneous (hence has open orbits). -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  let dx : ℤ := y.row - x.row
  let g : Cantor → Cantor := fun c k ↦ xor (c k) (xor (x.col k) (y.col k))
  have hg_cont : Continuous g :=
    continuous_pi fun k ↦
      (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (xor (x.col k) (y.col k)))).comp
        (continuous_apply k)
  have hg_invol : Involutive g := fun c ↦ funext fun k ↦ by
    change xor (xor (c k) (xor (x.col k) (y.col k))) (xor (x.col k) (y.col k)) = c k
    cases c k <;> cases x.col k <;> cases y.col k <;> rfl
  let f : Space → Space := fun z ↦ ⟨z.row + dx, g z.col⟩
  let finv : Space → Space := fun z ↦ ⟨z.row - dx, g z.col⟩
  have hf_left : LeftInverse finv f := fun z ↦ by
    cases z with | mk n c => simp [f, finv, hg_invol c]
  have hf_right : RightInverse finv f := fun z ↦ by
    cases z with | mk n c => simp [f, finv, hg_invol c]
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | ⟨hUb, hUs⟩
    · exact isOpen_empty
    · refine Or.inr ⟨(hUb.preimage (add_left_injective dx).injOn).subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨g c, hc⟩
      · have heq : slice (f ⁻¹' U) n = g ⁻¹' slice U (n + dx) := rfl
        rw [heq]
        exact (hUs (n + dx)).preimage hg_cont
  have hfinv_cont : Continuous finv := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | ⟨hUb, hUs⟩
    · exact isOpen_empty
    · refine Or.inr ⟨(hUb.preimage (sub_left_injective (b := dx)).injOn).subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨g c, hc⟩
      · have heq : slice (finv ⁻¹' U) n = g ⁻¹' slice U (n - dx) := rfl
        rw [heq]
        exact (hUs (n - dx)).preimage hg_cont
  refine ⟨⟨⟨f, finv, hf_left, hf_right⟩, hf_cont, hfinv_cont⟩, ?_⟩
  change (⟨x.row + (y.row - x.row), g x.col⟩ : Space) = y
  cases y with | mk yn yc =>
    simp only [Space.mk.injEq, add_sub_cancel, true_and]
    funext k
    change xor (x.col k) (xor (x.col k) (yc k)) = yc k
    cases x.col k <;> cases yc k <;> rfl

/-- Constant-`false` point of `Cantor`. -/
def c0 : Cantor := fun _ ↦ false

/-- Constant-`true` point of `Cantor`. -/
def c1 : Cantor := fun _ ↦ true

private theorem isCompact_zeroSlice : IsCompact {x : Space | x.col = c0} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  have h0 : (⟨0, c0⟩ : Space) ∈ {x : Space | x.col = c0} := rfl
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov h0)
  have hU₀ne : U i₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨⟨0, c0⟩, hi₀⟩
  obtain ⟨hbad, _⟩ := (hUo i₀).resolve_left hU₀ne
  have hex : ∀ n : ℤ, ∃ i : ι, (⟨n, c0⟩ : Space) ∈ U i := fun n ↦
    mem_iUnion.1 (hcov rfl)
  choose idx hidx using hex
  refine ⟨insert i₀ (hbad.toFinset.image idx), fun x hx ↦ ?_⟩
  have hxcol : x.col = c0 := hx
  by_cases hrow : x.row ∈ badRows (U i₀)
  · refine mem_iUnion₂.2 ⟨idx x.row, Finset.mem_insert_of_mem
      (Finset.mem_image.2 ⟨x.row, hbad.mem_toFinset.2 hrow, rfl⟩), ?_⟩
    cases x with | mk n c => simp only at hxcol; subst hxcol; exact hidx n
  · have hmem : x ∈ U i₀ := by
      by_contra hnot
      exact hrow ⟨x.col, hnot⟩
    exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hmem⟩

private theorem isClosed_slice_of_isCompact {K : Set Space} (hK : IsCompact K) (n : ℤ) :
    IsClosed (slice K n) := by
  have hKc : IsCompact (slice K n) := by
    refine isCompact_of_finite_subcover fun {ι} V hVo hcov ↦ ?_
    let W : ι → Set Space := fun i ↦ {x : Space | x.row ≠ n ∨ x.col ∈ V i}
    have hWo : ∀ i, IsOpen (W i) := fun i ↦ by
      refine Or.inr ⟨(finite_singleton n).subset ?_, fun m ↦ ?_⟩
      · rintro m ⟨c, hc⟩
        by_contra hne
        exact hc (Or.inl hne)
      · by_cases hm : m = n
        · subst hm
          have heq : slice (W i) m = V i := by ext c; simp [slice, W]
          rw [heq]; exact hVo i
        · have heq : slice (W i) m = univ := by ext c; simp [slice, W, hm]
          rw [heq]; exact isOpen_univ
    by_cases hι : Nonempty ι
    · obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo (fun x hx ↦ by
        by_cases hrow : x.row = n
        · have hc : x.col ∈ slice K n := by
            cases x with | mk r c => simp only at hrow; subst hrow; exact hx
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hc)
          exact mem_iUnion.2 ⟨i, Or.inr hi⟩
        · obtain ⟨i⟩ := hι
          exact mem_iUnion.2 ⟨i, Or.inl hrow⟩)
      refine ⟨t, fun c hc ↦ ?_⟩
      obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hc)
      exact mem_iUnion₂.2 ⟨i, hi, hci.resolve_left (by simp)⟩
    · refine ⟨∅, fun c hc ↦ ?_⟩
      obtain ⟨i, _⟩ := mem_iUnion.1 (hcov hc)
      exact (hι ⟨i⟩).elim
  exact hKc.isClosed

/-- Basic clopen cylinder `{c | ∀ j < N, c j = true}` around `c1`. -/
def cyl (N : ℕ) : Set Cantor :=
  {c : Cantor | ∀ j < N, c j = true}

/-- Upper half-cylinder `{c ∈ cyl N | c N = true}` containing `c1`. -/
def cylTrue (N : ℕ) : Set Cantor :=
  {c : Cantor | ∀ j ≤ N, c j = true}

/-- Lower half-cylinder `{c ∈ cyl N | c N = false}`. -/
def cylFalse (N : ℕ) : Set Cantor :=
  {c : Cantor | (∀ j < N, c j = true) ∧ c N = false}

private theorem isClopen_cyl (N : ℕ) : IsClopen (cyl N) := by
  have heq : cyl N = ⋂ j : Fin N, (fun c : Cantor ↦ c j.val) ⁻¹' {true} := by
    ext c
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h j ↦ h j.val j.isLt, fun h j hj ↦ h ⟨j, hj⟩⟩
  rw [heq]
  exact ⟨isClosed_iInter fun j ↦ (isClosed_discrete {true}).preimage (continuous_apply j.val),
    isOpen_iInter_of_finite fun j ↦ (isOpen_discrete {true}).preimage (continuous_apply j.val)⟩

private theorem isClopen_cylTrue (N : ℕ) : IsClopen (cylTrue N) := by
  have heq : cylTrue N = cyl (N + 1) := by
    ext c; simp only [cylTrue, cyl, mem_ofPred_eq, Nat.lt_succ_iff]
  rw [heq]; exact isClopen_cyl (N + 1)

private theorem isClopen_cylFalse (N : ℕ) : IsClopen (cylFalse N) := by
  have heq : cylFalse N = cyl N ∩ (fun c : Cantor ↦ c N) ⁻¹' {false} := by
    ext c; simp [cylFalse, cyl]
  rw [heq]
  exact (isClopen_cyl N).inter
    ⟨(isClosed_discrete {false}).preimage (continuous_apply N),
      (isOpen_discrete {false}).preimage (continuous_apply N)⟩

/-- Continuous shift mapping `cylFalse N` bijectively onto `cyl N`. -/
def alphaFwd (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ if j < N then true else c (j + 1)

/-- Inverse of `alphaFwd N`, mapping `cyl N` bijectively onto `cylFalse N`. -/
def alphaInv (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ if j < N then true else if j = N then false else c (j - 1)

/-- Continuous shift+flip mapping `cylTrue N` bijectively onto `univ` and `c1 ↦ c0`. -/
def betaFwd (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ !(c (j + N + 1))

/-- Inverse of `betaFwd N`, mapping `univ` bijectively onto `cylTrue N` and `c0 ↦ c1`. -/
def betaInv (N : ℕ) (d : Cantor) : Cantor :=
  fun j ↦ if j ≤ N then true else !(d (j - (N + 1)))

private theorem continuous_alphaFwd (N : ℕ) : Continuous (alphaFwd N) :=
  continuous_pi fun j ↦ by
    dsimp [alphaFwd]
    split_ifs
    · exact continuous_const
    · exact continuous_apply (j + 1)

private theorem continuous_alphaInv (N : ℕ) : Continuous (alphaInv N) :=
  continuous_pi fun j ↦ by
    dsimp [alphaInv]
    split_ifs
    · exact continuous_const
    · exact continuous_const
    · exact continuous_apply (j - 1)

private theorem continuous_betaFwd (N : ℕ) : Continuous (betaFwd N) :=
  continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply (j + N + 1))

private theorem continuous_betaInv (N : ℕ) : Continuous (betaInv N) :=
  continuous_pi fun j ↦ by
    dsimp [betaInv]
    split_ifs
    · exact continuous_const
    · exact (continuous_of_discreteTopology (f := Bool.not)).comp
        (continuous_apply (j - (N + 1)))

private theorem alphaFwd_mem {N : ℕ} {c : Cantor} : alphaFwd N c ∈ cyl N :=
  fun j hj ↦ by simp [alphaFwd, hj]

private theorem alphaInv_mem {N : ℕ} {c : Cantor} : alphaInv N c ∈ cylFalse N :=
  ⟨fun j hj ↦ by simp [alphaInv, hj], by simp [alphaInv]⟩

private theorem alphaInv_alphaFwd {N : ℕ} {c : Cantor} (hc : c ∈ cylFalse N) :
    alphaInv N (alphaFwd N c) = c := by
  funext j
  by_cases hj : j < N
  · simp [alphaInv, hj, hc.1 j hj]
  · by_cases hje : j = N
    · subst hje; simp [alphaInv, hc.2]
    · have hgt : ¬j - 1 < N := by omega
      have hadd : j - 1 + 1 = j := by omega
      simp [alphaInv, alphaFwd, hj, hje, hgt, hadd]

private theorem alphaFwd_alphaInv {N : ℕ} {c : Cantor} (hc : c ∈ cyl N) :
    alphaFwd N (alphaInv N c) = c := by
  funext j
  by_cases hj : j < N
  · simp [alphaFwd, hj, hc j hj]
  · have h1 : ¬j + 1 < N := by omega
    have h2 : j + 1 ≠ N := by omega
    simp [alphaFwd, alphaInv, hj, h1, h2]

private theorem betaInv_mem {N : ℕ} {d : Cantor} : betaInv N d ∈ cylTrue N :=
  fun j hj ↦ by simp [betaInv, hj]

private theorem betaInv_betaFwd {N : ℕ} {c : Cantor} (hc : c ∈ cylTrue N) :
    betaInv N (betaFwd N c) = c := by
  funext j
  by_cases hj : j ≤ N
  · simp [betaInv, hj, hc j hj]
  · have hadd : j - (N + 1) + N + 1 = j := by omega
    simp [betaInv, betaFwd, hj, hadd]

private theorem betaFwd_betaInv {N : ℕ} {d : Cantor} :
    betaFwd N (betaInv N d) = d := by
  funext j
  have h1 : ¬j + N + 1 ≤ N := by omega
  have h2 : j + N + 1 - (N + 1) = j := by omega
  simp [betaFwd, betaInv, h1, h2]

open Classical in
/-- Hilbert-hotel homeomorphism splitting `cyl N` at row `0` into rows `M, M + 1, ...` (`M > 0`). -/
noncomputable def hilbertHotelFun (N : ℕ) (M : ℤ) (x : Space) : Space :=
  if x.row = 0 then
    if x.col ∈ cylFalse N then ⟨0, alphaFwd N x.col⟩
    else if x.col ∈ cylTrue N then ⟨M, betaFwd N x.col⟩
    else x
  else if M ≤ x.row then ⟨x.row + 1, x.col⟩
  else x

open Classical in
/-- Inverse of `hilbertHotelFun N M` (for `0 < M`). -/
noncomputable def hilbertHotelInv (N : ℕ) (M : ℤ) (x : Space) : Space :=
  if x.row = 0 then
    if x.col ∈ cyl N then ⟨0, alphaInv N x.col⟩
    else x
  else if x.row = M then ⟨0, betaInv N x.col⟩
  else if M < x.row then ⟨x.row - 1, x.col⟩
  else x

private theorem hilbertHotel_left_inv (N : ℕ) {M : ℤ} (hM : 0 < M) :
    LeftInverse (hilbertHotelInv N M) (hilbertHotelFun N M) := by
  intro x
  cases x with | mk n c =>
    by_cases hn0 : n = 0
    · subst hn0
      by_cases hF : c ∈ cylFalse N
      · simp [hilbertHotelFun, hilbertHotelInv, hF, alphaFwd_mem, alphaInv_alphaFwd hF]
      · by_cases hT : c ∈ cylTrue N
        · have hM0 : M ≠ 0 := ne_of_gt hM
          simp [hilbertHotelFun, hilbertHotelInv, hF, hT, hM0, betaInv_betaFwd hT]
        · have hC : c ∉ cyl N := fun hc ↦ by
            cases hN : c N
            · exact hF ⟨hc, hN⟩
            · exact hT fun j hj ↦ by
                rcases lt_or_eq_of_le hj with hlt | rfl
                · exact hc j hlt
                · exact hN
          simp [hilbertHotelFun, hilbertHotelInv, hF, hT, hC]
    · by_cases hle : M ≤ n
      · have h1 : n + 1 ≠ 0 := by omega
        have h2 : n + 1 ≠ M := by omega
        have h3 : M < n + 1 := by omega
        simp [hilbertHotelFun, hilbertHotelInv, hn0, hle, h1, h2, h3]
      · have h1 : n ≠ M := by omega
        have h2 : ¬M < n := by omega
        simp [hilbertHotelFun, hilbertHotelInv, hn0, hle, h1, h2]

private theorem hilbertHotel_right_inv (N : ℕ) {M : ℤ} (hM : 0 < M) :
    RightInverse (hilbertHotelInv N M) (hilbertHotelFun N M) := by
  intro x
  cases x with | mk n c =>
    by_cases hn0 : n = 0
    · subst hn0
      by_cases hC : c ∈ cyl N
      · simp [hilbertHotelFun, hilbertHotelInv, hC, alphaInv_mem, alphaFwd_alphaInv hC]
      · have hF : c ∉ cylFalse N := fun h ↦ hC h.1
        have hT : c ∉ cylTrue N := fun h ↦ hC fun j hj ↦ h j hj.le
        simp [hilbertHotelFun, hilbertHotelInv, hC, hF, hT]
    · by_cases hnM : n = M
      · subst hnM
        have hT : betaInv N c ∈ cylTrue N := betaInv_mem
        have hF : betaInv N c ∉ cylFalse N := fun h ↦ by
          have := hT N le_rfl; rw [h.2] at this; exact Bool.noConfusion this
        simp [hilbertHotelFun, hilbertHotelInv, hn0, hT, hF, betaFwd_betaInv]
      · by_cases hgt : M < n
        · have h1 : n - 1 ≠ 0 := by omega
          have h2 : M ≤ n - 1 := by omega
          simp [hilbertHotelFun, hilbertHotelInv, hn0, hnM, hgt, h1, h2]
        · have hle : ¬M ≤ n := by omega
          simp [hilbertHotelFun, hilbertHotelInv, hn0, hnM, hgt, hle]

private theorem continuous_hilbertHotelFun (N : ℕ) (M : ℤ) :
    Continuous (hilbertHotelFun N M) := by
  classical
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hUb, hUs⟩
  · exact isOpen_empty
  · refine Or.inr ⟨?_, fun n ↦ ?_⟩
    · have hsub : badRows (hilbertHotelFun N M ⁻¹' U) ⊆
          ({0} ∪ badRows U ∪ ((· + 1) ⁻¹' badRows U)) := by
        rintro n ⟨c, hc⟩
        by_cases hn0 : n = 0
        · exact Or.inl (Or.inl hn0)
        · by_cases hle : M ≤ n
          · right
            have heq : hilbertHotelFun N M ⟨n, c⟩ = ⟨n + 1, c⟩ := by
              simp [hilbertHotelFun, hn0, hle]
            exact ⟨c, heq ▸ hc⟩
          · left; right
            have heq : hilbertHotelFun N M ⟨n, c⟩ = ⟨n, c⟩ := by
              simp [hilbertHotelFun, hn0, hle]
            exact ⟨c, heq ▸ hc⟩
      exact (((finite_singleton 0).union hUb).union
        (hUb.preimage (add_left_injective (1 : ℤ)).injOn)).subset hsub
    · by_cases hn0 : n = 0
      · subst hn0
        have heq : slice (hilbertHotelFun N M ⁻¹' U) 0 =
            (cylFalse N ∩ alphaFwd N ⁻¹' slice U 0) ∪
            (cylTrue N ∩ betaFwd N ⁻¹' slice U M) ∪
            ((cyl N)ᶜ ∩ slice U 0) := by
          ext c
          simp only [slice, mem_preimage, mem_union, mem_inter_iff, mem_compl_iff]
          by_cases hF : c ∈ cylFalse N
          · have hT : c ∉ cylTrue N := fun h ↦ by
              have := h N le_rfl; rw [hF.2] at this; exact Bool.noConfusion this
            have hC : c ∈ cyl N := hF.1
            simp [hilbertHotelFun, hF, hT, hC]
          · by_cases hT : c ∈ cylTrue N
            · have hC : c ∈ cyl N := fun j hj ↦ hT j hj.le
              simp [hilbertHotelFun, hF, hT, hC]
            · have hC : c ∉ cyl N := fun hc ↦ by
                cases hN : c N
                · exact hF ⟨hc, hN⟩
                · exact hT fun j hj ↦ by
                    rcases lt_or_eq_of_le hj with hlt | rfl
                    · exact hc j hlt
                    · exact hN
              simp [hilbertHotelFun, hF, hT, hC]
        rw [heq]
        exact (((isClopen_cylFalse N).isOpen.inter ((hUs 0).preimage (continuous_alphaFwd N))).union
          ((isClopen_cylTrue N).isOpen.inter ((hUs M).preimage (continuous_betaFwd N)))).union
          ((isClopen_cyl N).isClosed.isOpen_compl.inter (hUs 0))
      · by_cases hle : M ≤ n
        · have heq : slice (hilbertHotelFun N M ⁻¹' U) n = slice U (n + 1) := by
            ext c; simp [slice, hilbertHotelFun, hn0, hle]
          rw [heq]; exact hUs (n + 1)
        · have heq : slice (hilbertHotelFun N M ⁻¹' U) n = slice U n := by
            ext c; simp [slice, hilbertHotelFun, hn0, hle]
          rw [heq]; exact hUs n

private theorem continuous_hilbertHotelInv (N : ℕ) (M : ℤ) :
    Continuous (hilbertHotelInv N M) := by
  classical
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hUb, hUs⟩
  · exact isOpen_empty
  · refine Or.inr ⟨?_, fun n ↦ ?_⟩
    · have hsub : badRows (hilbertHotelInv N M ⁻¹' U) ⊆
          ({0, M} ∪ badRows U ∪ ((· - 1) ⁻¹' badRows U)) := by
        rintro n ⟨c, hc⟩
        by_cases hn0 : n = 0
        · exact Or.inl (Or.inl (Or.inl hn0))
        · by_cases hnM : n = M
          · exact Or.inl (Or.inl (Or.inr hnM))
          · by_cases hgt : M < n
            · right
              have heq : hilbertHotelInv N M ⟨n, c⟩ = ⟨n - 1, c⟩ := by
                simp [hilbertHotelInv, hn0, hnM, hgt]
              exact ⟨c, heq ▸ hc⟩
            · left; right
              have heq : hilbertHotelInv N M ⟨n, c⟩ = ⟨n, c⟩ := by
                simp [hilbertHotelInv, hn0, hnM, hgt]
              exact ⟨c, heq ▸ hc⟩
      exact (((((finite_singleton 0).union (finite_singleton M)).union hUb).union
        (hUb.preimage (sub_left_injective (b := (1 : ℤ))).injOn))).subset hsub
    · by_cases hn0 : n = 0
      · subst hn0
        have heq : slice (hilbertHotelInv N M ⁻¹' U) 0 =
            (cyl N ∩ alphaInv N ⁻¹' slice U 0) ∪ ((cyl N)ᶜ ∩ slice U 0) := by
          ext c
          by_cases hC : c ∈ cyl N <;> simp [slice, hilbertHotelInv, hC]
        rw [heq]
        exact ((isClopen_cyl N).isOpen.inter ((hUs 0).preimage (continuous_alphaInv N))).union
          ((isClopen_cyl N).isClosed.isOpen_compl.inter (hUs 0))
      · by_cases hnM : n = M
        · have hM0 : M ≠ 0 := hnM ▸ hn0
          have heq : slice (hilbertHotelInv N M ⁻¹' U) n = betaInv N ⁻¹' slice U 0 := by
            ext c; simp [slice, hilbertHotelInv, hnM, hM0]
          rw [heq]
          exact (hUs 0).preimage (continuous_betaInv N)
        · by_cases hgt : M < n
          · have heq : slice (hilbertHotelInv N M ⁻¹' U) n = slice U (n - 1) := by
              ext c; simp [slice, hilbertHotelInv, hn0, hnM, hgt]
            rw [heq]; exact hUs (n - 1)
          · have heq : slice (hilbertHotelInv N M ⁻¹' U) n = slice U n := by
              ext c; simp [slice, hilbertHotelInv, hn0, hnM, hgt]
            rw [heq]; exact hUs n

/-- `Space` fails `CompactOpenHomeoGroup` (inversion is discontinuous at `id`). -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space := by
  classical
  intro hco
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let K : Set Space := {x : Space | x.col = c0}
  let W : Set Space := ({⟨0, c1⟩} : Set Space)ᶜ
  have hKc : IsCompact K := isCompact_zeroSlice
  have hWo : IsOpen W := isClosed_singleton.isOpen_compl
  let Nset : Set (Space ≃ₜ Space) :=
    Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f K W}
  have hNopen : IsOpen Nset :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hKc hWo).preimage continuous_induced_dom
  have hidN : (Homeomorph.refl Space).symm ∈ Nset := fun x hx heq ↦ by
    have hcol : x.col = c1 := congrArg Space.col heq
    have h0 : c0 0 = c1 0 := congrFun (hx.symm.trans hcol) 0
    exact Bool.noConfusion h0
  have hinv_open : IsOpen ((Homeomorph.symm) ⁻¹' Nset) :=
    hNopen.preimage hco.continuous_symm
  rw [isOpen_induced_iff] at hinv_open
  obtain ⟨Ω, hΩo, hΩeq⟩ := hinv_open
  have hidΩ : (Homeomorph.refl Space).toContinuousMap ∈ Ω := by
    have : Homeomorph.refl Space ∈ (Homeomorph.symm) ⁻¹' Nset := hidN
    rwa [← hΩeq] at this
  rw [ContinuousMap.compactOpen_eq] at hΩo
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set Space) (U : Set Space) ↦ {f : C(Space, Space) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨ℬ, ⟨hℬfin, hℬsub⟩, rfl⟩, hidℬ, hℬΩ⟩ := hbasis.isOpen_iff.1 hΩo _ hidΩ
  have hgen : ∀ S ∈ ℬ, ∃ (Ki Ui : Set Space),
      IsCompact Ki ∧ IsOpen Ui ∧ MapsTo id Ki Ui ∧
      S = {f : C(Space, Space) | MapsTo f Ki Ui} := by
    intro S hS
    obtain ⟨Ki, hKi, Ui, hUi, hSeq⟩ := hℬsub hS
    have hmap : MapsTo id Ki Ui := by
      have hidS : (Homeomorph.refl Space).toContinuousMap ∈ S := hidℬ S hS
      rw [← hSeq] at hidS
      exact hidS
    exact ⟨Ki, Ui, hKi, hUi, hmap, hSeq.symm⟩
  choose genK genU hgenK hgenU hgenMaps hgenEq using hgen
  have hopen_c1 : ∀ S : ℬ, ∃ V : Set Cantor, IsOpen V ∧ c1 ∈ V ∧
      (c1 ∈ slice (genU S.val S.property) 0 → V ⊆ slice (genU S.val S.property) 0) ∧
      (c1 ∉ slice (genU S.val S.property) 0 → Disjoint V (slice (genK S.val S.property) 0)) := by
    intro S
    by_cases hc1 : c1 ∈ slice (genU S.val S.property) 0
    · rcases hgenU S.val S.property with hEmpty | ⟨_, hUs⟩
      · exfalso; rw [hEmpty] at hc1; exact hc1
      · exact ⟨slice (genU S.val S.property) 0, hUs 0, hc1,
          fun _ ↦ Subset.rfl, fun h ↦ (h hc1).elim⟩
    · have hc1notK : c1 ∉ slice (genK S.val S.property) 0 := fun hK0 ↦
        hc1 (hgenMaps S.val S.property hK0)
      have hcl : IsClosed (slice (genK S.val S.property) 0) :=
        isClosed_slice_of_isCompact (hgenK S.val S.property) 0
      exact ⟨(slice (genK S.val S.property) 0)ᶜ, hcl.isOpen_compl, hc1notK,
        fun h ↦ (hc1 h).elim, fun _ ↦ disjoint_compl_left⟩
  choose Vc hVco hVc1 hVcIn hVcOut using hopen_c1
  have : Finite ℬ := hℬfin.to_subtype
  let Vall : Set Cantor := ⋂ S : ℬ, Vc S
  have hVallo : IsOpen Vall := isOpen_iInter_of_finite hVco
  have hc1Vall : c1 ∈ Vall := mem_iInter.2 hVc1
  obtain ⟨F, t, ht, hFt⟩ := (isOpen_pi_iff.1 hVallo) c1 hc1Vall
  let N : ℕ := F.sup id + 1
  have hcyl_sub : cyl N ⊆ Vall := by
    intro c hc
    refine hFt fun j hj ↦ ?_
    have hjN : j < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hj)
    change c j ∈ t j
    rw [hc j hjN]
    exact (ht j hj).2
  have hbad_fin : (⋃ S : ℬ, if genU S.val S.property = ∅ then ∅
      else badRows (genU S.val S.property)).Finite := by
    refine finite_iUnion fun S ↦ ?_
    split_ifs with hE
    · exact finite_empty
    · exact ((hgenU S.val S.property).resolve_left hE).1
  let M : ℤ := (hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs : ℕ) + 1
  have hMpos : 0 < M := by positivity
  have hMfresh : ∀ S : ℬ, genU S.val S.property ≠ ∅ →
      ∀ m : ℤ, M ≤ m → m ∉ badRows (genU S.val S.property) := by
    intro S hne m hm hmbad
    have hmem : m ∈ hbad_fin.toFinset := hbad_fin.mem_toFinset.2
      (mem_iUnion.2 ⟨S, by simp [hne, hmbad]⟩)
    have hle : m.natAbs ≤ hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs :=
      Finset.le_sup (f := fun z : ℤ ↦ z.natAbs) hmem
    have : m ≤ (hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs : ℕ) := by
      have := Int.le_natAbs (a := m)
      omega
    omega
  let h : Space ≃ₜ Space :=
    { toFun := hilbertHotelFun N M
      invFun := hilbertHotelInv N M
      left_inv := hilbertHotel_left_inv N hMpos
      right_inv := hilbertHotel_right_inv N hMpos
      continuous_toFun := continuous_hilbertHotelFun N M
      continuous_invFun := continuous_hilbertHotelInv N M }
  have hh_mem : h.toContinuousMap ∈ ⋂₀ ℬ := by
    intro S hS
    rw [hgenEq S hS]
    intro x hxK
    let S' : ℬ := ⟨S, hS⟩
    have hUne : genU S hS ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x, hgenMaps S hS hxK⟩
    cases x with | mk n c =>
      by_cases hn0 : n = 0
      · subst hn0
        by_cases hF : c ∈ cylFalse N
        · have hC : c ∈ cyl N := hF.1
          have hc1U : c1 ∈ slice (genU S hS) 0 := by
            by_contra hnot
            have hdisj := hVcOut S' hnot
            exact Set.disjoint_left.1 hdisj (mem_iInter.1 (hcyl_sub hC) S') hxK
          have hmemV : alphaFwd N c ∈ Vc S' := mem_iInter.1 (hcyl_sub alphaFwd_mem) S'
          have : hilbertHotelFun N M ⟨0, c⟩ = ⟨0, alphaFwd N c⟩ := by
            simp [hilbertHotelFun, hF]
          change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
          rw [this]
          exact hVcIn S' hc1U hmemV
        · by_cases hT : c ∈ cylTrue N
          · have : hilbertHotelFun N M ⟨0, c⟩ = ⟨M, betaFwd N c⟩ := by
              simp [hilbertHotelFun, hF, hT]
            change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
            rw [this]
            by_contra hnot
            exact hMfresh S' hUne M le_rfl ⟨betaFwd N c, hnot⟩
          · have : hilbertHotelFun N M ⟨0, c⟩ = ⟨0, c⟩ := by
              simp [hilbertHotelFun, hF, hT]
            change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
            rw [this]
            exact hgenMaps S hS hxK
      · by_cases hle : M ≤ n
        · have : hilbertHotelFun N M ⟨n, c⟩ = ⟨n + 1, c⟩ := by
            simp [hilbertHotelFun, hn0, hle]
          change hilbertHotelFun N M ⟨n, c⟩ ∈ genU S hS
          rw [this]
          by_contra hnot
          exact hMfresh S' hUne (n + 1) (by omega) ⟨c, hnot⟩
        · have : hilbertHotelFun N M ⟨n, c⟩ = ⟨n, c⟩ := by
            simp [hilbertHotelFun, hn0, hle]
          change hilbertHotelFun N M ⟨n, c⟩ ∈ genU S hS
          rw [this]
          exact hgenMaps S hS hxK
  have hh_in_N : h.symm ∈ Nset := by
    have : h ∈ (Homeomorph.symm) ⁻¹' Nset := by
      rw [← hΩeq]
      exact hℬΩ hh_mem
    exact this
  have hmc0_K : (⟨M, c0⟩ : Space) ∈ K := rfl
  have hinv_mc0 : h.symm ⟨M, c0⟩ = ⟨0, c1⟩ := by
    change hilbertHotelInv N M ⟨M, c0⟩ = ⟨0, c1⟩
    have hM0 : M ≠ 0 := ne_of_gt hMpos
    simp only [hilbertHotelInv, hM0, ↓reduceIte]
    congr 1
    funext j
    by_cases hj : j ≤ N <;> simp [betaInv, c0, c1, hj]
  have hmemW : h.symm ⟨M, c0⟩ ∈ W := hh_in_N hmc0_K
  rw [hinv_mc0] at hmemW
  exact hmemW rfl

end CoFiniteCantorFibers

/-- TBE-OP-5088 holds: `CoFiniteCantorFibers.Space` is a compact, `T0`, homogeneous (hence
open-orbits) space whose homeomorphism group is not a topological group in the compact-open
topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact := by
  have : HomogeneousSpace CoFiniteCantorFibers.Space := CoFiniteCantorFibers.homogeneous
  exact ⟨CoFiniteCantorFibers.Space, inferInstance,
    inferInstance,
    CoFiniteCantorFibers.not_compactOpenHomeoGroup,
    HomeoGroups.homogeneous_openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5088
