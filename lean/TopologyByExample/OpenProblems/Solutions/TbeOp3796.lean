/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0265.RegularOpenStone

/-!
# TBE-OP-3796: a reduced extremally disconnected compactum of uncountable cellularity

Arhangel'skii (survey in *Topology Proceedings*, 2003, §3.3, p. 127) asks whether every *reduced*
extremally disconnected compact Hausdorff space `X` has countable cellularity; here `X` is reduced
when every nonempty clopen subspace has the same algebraic weight `n(X)` as `X`, the least size of
a family of clopen sets that generates all clopen sets under complements and closures of unions.

The answer, for the question as catalogued, is no. Let `D` be a discrete space of size `𝔠`, let
`C = 2^ℕ` be the Cantor set, and let `X` be the Stone space of the regular open algebra of
`D × C` (the Gleason cover of `D × C`). It is extremally disconnected, compact and Hausdorff. The
basic clopen sets of the points `{d} × C` form `𝔠` pairwise disjoint nonempty open sets, so
`c(X) = 𝔠`. On the other hand, every nonempty clopen subspace `V` of `X` has `n(V) = ℵ₀`:

* the countably many basic clopen sets of `A_n × C` and `D × B_k`, where `A_n ⊆ D` and `B_k ⊆ C`
  are the sets of sequences with `n`-th (`k`-th) term `true`, generate: the clopen set of a cell
  `{d} × [s]` is the interior of the intersection of countably many generators and complements of
  generators, and every clopen set is the closure of the union of the cells inside it;
* no finite family generates, because the regular open algebra of `D × C` has no atoms.

In Boolean-algebra terms, `X` is the Stone space of the product of `𝔠` copies of the regular open
algebra of the Cantor set, a complete atomless Boolean algebra that is countably completely
generated but not ccc. The argument is a short one of our own from these standard facts about
complete Boolean algebras; no published reference recording this answer to the question was found,
and it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.TbeOp0265

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3796

/-! ### Generation of clopen sets -/

section Generation

variable {Y : Type} [TopologicalSpace Y]

/-- A family `γ` of sets *generates* the clopen sets of `Y` if every family containing `γ` and
closed under complements and closures of unions contains every clopen set. This is the
generation condition in the definition of `edAlgebraicWeight`. -/
def Generates (γ : Set (Set Y)) : Prop :=
  ∀ V : Set Y, IsClopen V → ∀ ℬ : Set (Set Y),
    (∀ U ∈ γ, U ∈ ℬ) → (∀ U ∈ ℬ, Uᶜ ∈ ℬ) → (∀ Λ ⊆ ℬ, closure (⋃₀ Λ) ∈ ℬ) → V ∈ ℬ

/-- A finite family of clopen sets that does not separate two points `a, b` cannot generate a
clopen set containing `a` but not `b`. -/
theorem not_generates_of_finite {γ : Set (Set Y)} (hγ : γ.Finite) (hγc : ∀ U ∈ γ, IsClopen U)
    {a b : Y} {C : Set Y} (hC : IsClopen C) (hab : ∀ U ∈ γ, (a ∈ U ↔ b ∈ U)) (ha : a ∈ C)
    (hb : b ∉ C) : ¬ Generates γ := by
  intro hgen
  let R : Y → Y → Prop := fun x y ↦ ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)
  let ℬ : Set (Set Y) := {S | ∀ x y, R x y → x ∈ S → y ∈ S}
  have hR_symm : ∀ {x y}, R x y → R y x := fun h U hU ↦ (h U hU).symm
  have hcls : ∀ x, IsOpen {y | R x y} := by
    intro x
    have : {y | R x y} = ⋂ U ∈ γ, {y | x ∈ U ↔ y ∈ U} := by ext y; simp [R]
    rw [this]
    refine hγ.isOpen_biInter fun U hU ↦ ?_
    by_cases hx : x ∈ U
    · have : {y | x ∈ U ↔ y ∈ U} = U := by ext; simp [hx]
      rw [this]; exact (hγc U hU).isOpen
    · have : {y | x ∈ U ↔ y ∈ U} = Uᶜ := by ext; simp [hx]
      rw [this]; exact (hγc U hU).isClosed.isOpen_compl
  have hopen : ∀ S ∈ ℬ, IsOpen S := by
    intro S hS
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ⟨{y | R x y}, fun y hy ↦ hS x y hy hx,
      hcls x, fun U _ ↦ Iff.rfl⟩
  have hcompl : ∀ S ∈ ℬ, Sᶜ ∈ ℬ := fun S hS x y hxy hx hy ↦ hx (hS y x (hR_symm hxy) hy)
  have hmem := hgen C hC ℬ (fun U hU x y hxy hx ↦ (hxy U hU).1 hx) hcompl (fun Λ hΛ ↦ by
    have hU : ⋃₀ Λ ∈ ℬ := by
      rintro x y hxy ⟨S, hS, hx⟩
      exact ⟨S, hS, hΛ hS x y hxy hx⟩
    have hcl : IsClosed (⋃₀ Λ) := by
      rw [← isOpen_compl_iff]; exact hopen _ (hcompl _ hU)
    rw [hcl.closure_eq]; exact hU)
  exact hb (hmem a b hab ha)

/-- If every nonempty open set of a nonempty space is split by a clopen set, then every generating
family of clopen sets is infinite. -/
theorem aleph0_le_of_split [Nonempty Y]
    (hsplit : ∀ O : Set Y, IsOpen O → O.Nonempty →
      ∃ C, IsClopen C ∧ (O ∩ C).Nonempty ∧ (O \ C).Nonempty)
    (γ : Set (Set Y)) (hγc : ∀ U ∈ γ, IsClopen U) (hgen : Generates γ) : ℵ₀ ≤ #γ := by
  by_contra h
  have hγ : γ.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 h)
  obtain ⟨x⟩ := ‹Nonempty Y›
  have hO : IsOpen {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} := by
    have : {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} = ⋂ U ∈ γ, {y | x ∈ U ↔ y ∈ U} := by ext y; simp
    rw [this]
    refine hγ.isOpen_biInter fun U hU ↦ ?_
    by_cases hx : x ∈ U
    · have : {y | x ∈ U ↔ y ∈ U} = U := by ext; simp [hx]
      rw [this]; exact (hγc U hU).isOpen
    · have : {y | x ∈ U ↔ y ∈ U} = Uᶜ := by ext; simp [hx]
      rw [this]; exact (hγc U hU).isClosed.isOpen_compl
  obtain ⟨C, hC, ⟨a, ha, haC⟩, ⟨b, hb, hbC⟩⟩ :=
    hsplit {y | ∀ U ∈ γ, (x ∈ U ↔ y ∈ U)} hO ⟨x, fun U _ ↦ Iff.rfl⟩
  exact not_generates_of_finite hγ hγc hC (fun U hU ↦ (ha U hU).symm.trans (hb U hU)) haC hbC
    hgen

/-- A family `γ` generates if there is a family of "cells", each the interior of an intersection
of members of `γ` and complements of members of `γ`, such that every clopen set is the closure of
the union of the cells it contains. -/
theorem generates_of_cells {γ : Set (Set Y)} (𝒦 : Set (Set Y))
    (hK : ∀ K ∈ 𝒦, ∃ 𝒢 : Set (Set Y), (∀ G ∈ 𝒢, G ∈ γ ∨ Gᶜ ∈ γ) ∧ K = interior (⋂₀ 𝒢))
    (hC : ∀ C : Set Y, IsClopen C → C = closure (⋃₀ {K | K ∈ 𝒦 ∧ K ⊆ C})) : Generates γ := by
  intro V hV ℬ h1 h2 h3
  have hK' : ∀ K ∈ 𝒦, K ∈ ℬ := by
    intro K hK𝒦
    obtain ⟨𝒢, h𝒢, rfl⟩ := hK K hK𝒦
    have : interior (⋂₀ 𝒢) = (closure (⋃₀ (compl '' 𝒢)))ᶜ := by
      rw [← compl_sInter, closure_compl, compl_compl]
    rw [this]
    refine h2 _ (h3 _ ?_)
    rintro _ ⟨G, hG, rfl⟩
    rcases h𝒢 G hG with h | h
    · exact h2 _ (h1 _ h)
    · exact h1 _ h
  rw [hC V hV]
  exact h3 _ fun K hK ↦ hK' K hK.1

/-- A space split by clopen sets and generated by a countable family of clopen sets has algebraic
weight `ℵ₀`. -/
theorem edAlgebraicWeight_eq_aleph0 [Nonempty Y]
    (hsplit : ∀ O : Set Y, IsOpen O → O.Nonempty →
      ∃ C, IsClopen C ∧ (O ∩ C).Nonempty ∧ (O \ C).Nonempty)
    {γ : Set (Set Y)} (hγ : γ.Countable) (hγc : ∀ U ∈ γ, IsClopen U) (hgen : Generates γ) :
    edAlgebraicWeight Y = ℵ₀ := by
  have hmem : #γ ∈ {κ : Cardinal.{0} | ∃ γ : Set (Set Y), #γ = κ ∧ (∀ U ∈ γ, IsClopen U) ∧
      Generates γ} := ⟨γ, rfl, hγc, hgen⟩
  refine le_antisymm ((csInf_le' hmem).trans
    (Cardinal.mk_le_aleph0_iff.2 hγ.to_subtype)) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨γ', rfl, h1, h2⟩
  exact aleph0_le_of_split hsplit γ' h1 h2

end Generation

/-! ### The space -/

/-- A discrete space whose points are the binary sequences. -/
@[ext]
structure D : Type where
  /-- The underlying binary sequence. -/
  val : ℕ → Bool

instance : TopologicalSpace D := ⊥

instance : DiscreteTopology D := ⟨rfl⟩

/-- The product of the discrete space `D` with the Cantor set. -/
abbrev Q : Type := D × (ℕ → Bool)

/-- The Stone space of the regular open algebra of `Q`: our reduced extremally disconnected
compactum of uncountable cellularity. -/
abbrev X : Type := RegularOpenStone Q

/-- The coordinate functions of `Q`: `inl n` reads the `n`-th term of the discrete coordinate and
`inr k` the `k`-th term of the Cantor coordinate. -/
def P : ℕ ⊕ ℕ → Q → Bool
  | .inl n, q => q.1.val n
  | .inr k, q => q.2 k

/-- Each coordinate function is continuous. -/
theorem continuous_P (j : ℕ ⊕ ℕ) : Continuous (P j) := by
  cases j with
  | inl n => exact (continuous_of_discreteTopology (f := fun d : D ↦ d.val n)).comp continuous_fst
  | inr k => exact (continuous_apply k).comp continuous_snd

/-- A clopen set, as a regular open set. -/
def rc (s : Set Q) (hs : IsClopen s) : RegOpen Q :=
  ⟨s, by rw [hs.isClosed.closure_eq, hs.isOpen.interior_eq]⟩

/-- The points of `Q` on which the coordinate `j` takes the value `b`. -/
def fib (j : ℕ ⊕ ℕ) (b : Bool) : Set Q := {q | P j q = b}

/-- The fibres of a coordinate function are clopen. -/
theorem isClopen_fib (j : ℕ ⊕ ℕ) (b : Bool) : IsClopen (fib j b) :=
  (isClopen_discrete {b}).preimage (continuous_P j)

/-- The regular open set `fib j b`. -/
def A (j : ℕ ⊕ ℕ) (b : Bool) : RegOpen Q := rc (fib j b) (isClopen_fib j b)

/-- A point of `X` contains `fib j b` exactly when it assigns the value `b` to `fib j true`. -/
theorem map_A_iff (f : X) (j : ℕ ⊕ ℕ) (b : Bool) :
    f.val (A j b) = true ↔ f.val (A j true) = b := by
  cases b with
  | true => exact Iff.rfl
  | false =>
    have : f.val (A j false) = f.val (A j true).compl := by
      refine RegularOpenStone.map_eq_of_val_eq f ?_
      change fib j false = interior (fib j true)ᶜ
      rw [(isClopen_fib j true).isClosed.isOpen_compl.interior_eq]
      ext q; simp [fib]
    rw [this, RegularOpenStone.map_compl]
    cases f.val (A j true) <;> simp

/-- The cell of `q₀` cut out by the coordinates in `J`. -/
def cell (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : Set Q := {q | ∀ j ∈ J, P j q = P j q₀}

/-- Cells are closed. -/
theorem isClosed_cell (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : IsClosed (cell q₀ J) := by
  have : cell q₀ J = ⋂ j ∈ J, {q | P j q = P j q₀} := by ext; simp [cell]
  rw [this]
  exact isClosed_biInter fun j _ ↦ isClosed_eq (continuous_P j) continuous_const

/-- **Cells.** The basic clopen set of a clopen cell is the interior of an intersection of
generators and complements of generators. -/
theorem basic_cell_eq (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) (h : IsClopen (cell q₀ J)) :
    RegularOpenStone.basic (rc _ h) =
      interior (⋂ j ∈ J, {f : X | f.val (A j true) = P j q₀}) := by
  apply subset_antisymm
  · refine (RegularOpenStone.isClopen_basic _).isOpen.subset_interior_iff.2 fun f hf ↦
      mem_iInter₂.2 fun j hj ↦ ?_
    rw [mem_ofPred_eq, ← map_A_iff]
    exact RegularOpenStone.map_mono f (U := rc _ h) (V := A j (P j q₀))
      (fun q (hq : q ∈ cell q₀ J) ↦ (hq j hj : q ∈ fib j (P j q₀))) hf
  · intro f hf
    obtain ⟨U, hfU, hU⟩ := RegularOpenStone.exists_basic_subset isOpen_interior hf
    refine RegularOpenStone.map_mono f (fun q hq j hj ↦ ?_) hfU
    obtain ⟨g, hg⟩ := RegularOpenStone.exists_of_nonempty (U := U.inf (A j (P j q)))
      ⟨q, hq, rfl⟩
    simp only [RegularOpenStone.map_inf, Bool.and_eq_true] at hg
    have h1 : g.val (A j true) = P j q₀ := mem_iInter₂.1 (interior_subset (hU hg.1)) j hj
    have h2 : g.val (A j true) = P j q := (map_A_iff g j _).1 hg.2
    exact h2.symm.trans h1

/-- The coordinates fixing the discrete coordinate and the Cantor coordinates in `F`. -/
def J (F : Finset ℕ) : Set (ℕ ⊕ ℕ) := range Sum.inl ∪ Sum.inr '' (F : Set ℕ)

/-- The cell `cell q₀ (J F)` is `{q₀.1} × [q₀.2 ↾ F]`. -/
theorem cell_J (q₀ : Q) (F : Finset ℕ) :
    cell q₀ (J F) = Prod.fst ⁻¹' {q₀.1} ∩ ⋂ i ∈ F, (fun q : Q ↦ q.2 i) ⁻¹' {q₀.2 i} := by
  ext q
  simp only [cell, J, mem_union, mem_range, mem_image, Finset.mem_coe, mem_ofPred_eq,
    mem_inter_iff, mem_preimage, mem_singleton_iff, mem_iInter]
  constructor
  · intro h
    refine ⟨D.ext (funext fun n ↦ h (.inl n) (Or.inl ⟨n, rfl⟩)), fun i hi ↦
      h (.inr i) (Or.inr ⟨i, hi, rfl⟩)⟩
  · rintro ⟨h1, h2⟩ j (⟨n, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp [P, h1]
    · exact h2 i hi

/-- The cells `cell q₀ (J F)` are clopen. -/
theorem isClopen_cell_J (q₀ : Q) (F : Finset ℕ) : IsClopen (cell q₀ (J F)) := by
  refine ⟨isClosed_cell _ _, ?_⟩
  rw [cell_J]
  exact ((isOpen_discrete _).preimage continuous_fst).inter
    (isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage
      ((continuous_apply i).comp continuous_snd))

/-- The regular open set of the cell `cell q₀ (J F)`. -/
def N (q₀ : Q) (F : Finset ℕ) : RegOpen Q := rc _ (isClopen_cell_J q₀ F)

/-- A point lies in each of its cells. -/
theorem mem_cell_self (q₀ : Q) (J : Set (ℕ ⊕ ℕ)) : q₀ ∈ cell q₀ J := fun _ _ ↦ rfl

/-- The basic set of a cell is nonempty. -/
theorem basic_N_nonempty (q₀ : Q) (F : Finset ℕ) :
    (RegularOpenStone.basic (N q₀ F)).Nonempty :=
  RegularOpenStone.exists_of_nonempty ⟨q₀, mem_cell_self q₀ _⟩

/-- Every open set of `Q` contains a cell around each of its points. -/
theorem exists_cell_subset {U : Set Q} (hU : IsOpen U) {q : Q} (hq : q ∈ U) :
    ∃ F : Finset ℕ, cell q (J F) ⊆ U := by
  obtain ⟨u, v, hu, hv, hqu, hqv, huv⟩ := isOpen_prod_iff.1 hU q.1 q.2 hq
  obtain ⟨I, w, hw, hIw⟩ := isOpen_pi_iff.1 hv q.2 hqv
  refine ⟨I, fun q' hq' ↦ huv ?_⟩
  rw [cell_J] at hq'
  obtain ⟨h1, h2⟩ := hq'
  simp only [mem_preimage, mem_singleton_iff, mem_iInter] at h1 h2
  refine ⟨by rw [h1]; exact hqu, hIw fun i hi ↦ ?_⟩
  rw [h2 i hi]
  exact (hw i hi).2

/-- A regular open set contained in some point of `X` is nonempty. -/
theorem nonempty_val_of_map {f : X} {U : RegOpen Q} (h : f.val U = true) : U.val.Nonempty := by
  simpa using RegularOpenStone.nonempty_of_map f h h

/-- Every nonempty open set of `X` contains the basic set of some cell. -/
theorem exists_basic_N_subset {W : Set X} (hW : IsOpen W) {f : X} (hf : f ∈ W) :
    ∃ q F, ∃ U : RegOpen Q, cell q (J F) ⊆ U.val ∧ RegularOpenStone.basic U ⊆ W := by
  obtain ⟨U, hfU, hUW⟩ := RegularOpenStone.exists_basic_subset hW hf
  obtain ⟨q, hq⟩ := nonempty_val_of_map hfU
  obtain ⟨F, hF⟩ := exists_cell_subset U.isOpen hq
  exact ⟨q, F, U, hF, hUW⟩

/-- Basic sets are monotone in the regular open set. -/
theorem basic_mono {U V : RegOpen Q} (h : U.val ⊆ V.val) :
    RegularOpenStone.basic U ⊆ RegularOpenStone.basic V :=
  fun f hf ↦ RegularOpenStone.map_mono f h hf

/-- **Atomlessness.** Every nonempty open set of `X` contains two disjoint nonempty basic sets. -/
theorem exists_split {W : Set X} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ U V : RegOpen Q, (RegularOpenStone.basic U).Nonempty ∧
      (RegularOpenStone.basic V).Nonempty ∧ RegularOpenStone.basic U ⊆ W ∧
      RegularOpenStone.basic V ⊆ W ∧
      Disjoint (RegularOpenStone.basic U) (RegularOpenStone.basic V) := by
  obtain ⟨f, hf⟩ := hne
  obtain ⟨q, F, U, hF, hUW⟩ := exists_basic_N_subset hW hf
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  let q' : Q := (q.1, Function.update q.2 i (!q.2 i))
  have hsub : ∀ r : Q, r ∈ cell q (J F) → (∀ k ∈ F, r.2 k = q.2 k) := fun r hr k hk ↦
    hr (.inr k) (Or.inr ⟨k, hk, rfl⟩)
  have h1 : cell q (J (insert i F)) ⊆ cell q (J F) := fun r hr j hj ↦
    hr j (by rcases hj with h | ⟨k, hk, rfl⟩
             · exact Or.inl h
             · exact Or.inr ⟨k, Finset.mem_insert_of_mem hk, rfl⟩)
  have h2 : cell q' (J (insert i F)) ⊆ cell q (J F) := by
    intro r hr j hj
    have := hr j (by rcases hj with h | ⟨k, hk, rfl⟩
                     · exact Or.inl h
                     · exact Or.inr ⟨k, Finset.mem_insert_of_mem hk, rfl⟩)
    rcases hj with ⟨n, rfl⟩ | ⟨k, hk, rfl⟩
    · simpa [P, q'] using this
    · have hki : k ≠ i := fun h ↦ hi (h ▸ hk)
      simpa [P, q', Function.update_of_ne hki] using this
  have hdisj : Disjoint (cell q (J (insert i F))) (cell q' (J (insert i F))) := by
    rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro r ⟨ha, hb⟩
    have hJ : (Sum.inr i : ℕ ⊕ ℕ) ∈ J (insert i F) :=
      Or.inr ⟨i, Finset.mem_insert_self i F, rfl⟩
    have e1 := ha _ hJ
    have e2 := hb _ hJ
    simp only [P, q', Function.update_self] at e1 e2
    rw [e1] at e2
    cases h : q.2 i <;> simp [h] at e2
  refine ⟨N q (insert i F), N q' (insert i F), basic_N_nonempty _ _, basic_N_nonempty _ _,
    (basic_mono (h1.trans hF)).trans hUW, (basic_mono (h2.trans hF)).trans hUW, ?_⟩
  rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
  rintro g ⟨ha, hb⟩
  obtain ⟨r, hr⟩ := RegularOpenStone.nonempty_of_map g ha hb
  exact hdisj.ne_of_mem hr.1 hr.2 rfl

/-! ### Algebraic weight of open subspaces -/

/-- The countable family of generators of `X`. -/
def gen (j : ℕ ⊕ ℕ) : Set X := RegularOpenStone.basic (A j true)

/-- Every nonempty space openly embedded in `X` (in particular every nonempty clopen subspace of
`X`, and `X` itself) has algebraic weight `ℵ₀`. -/
theorem edAlgebraicWeight_of_isOpenEmbedding {Y : Type} [TopologicalSpace Y] [Nonempty Y]
    {e : Y → X} (he : IsOpenEmbedding e) : edAlgebraicWeight Y = ℵ₀ := by
  let γ : Set (Set Y) := (e ⁻¹' ·) '' range gen
  have hγc : ∀ U ∈ γ, IsClopen U := by
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    exact (RegularOpenStone.isClopen_basic _).preimage he.continuous
  refine edAlgebraicWeight_eq_aleph0 ?_ ((countable_range gen).image _) hγc ?_
  · intro O hO hne
    obtain ⟨U, V, hU, hV, hUW, hVW, hUV⟩ :=
      exists_split (he.isOpenMap O hO) (hne.image e)
    refine ⟨e ⁻¹' RegularOpenStone.basic U,
      (RegularOpenStone.isClopen_basic _).preimage he.continuous, ?_, ?_⟩
    · obtain ⟨f, hf⟩ := hU
      obtain ⟨y, hy, rfl⟩ := hUW hf
      exact ⟨y, hy, hf⟩
    · obtain ⟨f, hf⟩ := hV
      obtain ⟨y, hy, rfl⟩ := hVW hf
      exact ⟨y, hy, fun h ↦ hUV.ne_of_mem h hf rfl⟩
  · let 𝒦 : Set (Set Y) := {K | ∃ q F, K = e ⁻¹' RegularOpenStone.basic (N q F)}
    refine generates_of_cells 𝒦 ?_ ?_
    · rintro K ⟨q, F, rfl⟩
      refine ⟨(e ⁻¹' ·) '' ((fun j ↦ {f : X | f.val (A j true) = P j q}) '' J F), ?_, ?_⟩
      · rintro _ ⟨_, ⟨j, -, rfl⟩, rfl⟩
        cases hb : P j q with
        | true =>
          left
          refine ⟨_, ⟨j, rfl⟩, ?_⟩
          ext y; simp [gen, RegularOpenStone.basic, hb]
        | false =>
          right
          refine ⟨_, ⟨j, rfl⟩, ?_⟩
          ext y; simp [gen, RegularOpenStone.basic, hb]
      · rw [N, basic_cell_eq, he.isOpenMap.preimage_interior_eq_interior_preimage he.continuous]
        congr 1
        rw [sInter_image, biInter_image, preimage_iInter₂]
    · intro C hC
      refine subset_antisymm (fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_)
        (closure_minimal (sUnion_subset fun K hK ↦ hK.2) hC.isClosed)
      obtain ⟨q, F, U, hF, hUW⟩ :=
        exists_basic_N_subset (he.isOpenMap _ (ho.inter hC.isOpen)) ⟨y, ⟨hyo, hy⟩, rfl⟩
      have hNW := (basic_mono (U := N q F) hF).trans hUW
      obtain ⟨g, hg⟩ := basic_N_nonempty q F
      obtain ⟨y', hy', rfl⟩ := hNW hg
      refine ⟨y', hy'.1, e ⁻¹' RegularOpenStone.basic (N q F), ⟨⟨q, F, rfl⟩, ?_⟩, hg⟩
      intro z hz
      obtain ⟨w, hw, hwz⟩ := hNW hz
      rw [he.injective hwz] at hw
      exact hw.2

/-! ### Cellularity -/

/-- The cells `{d} × C`, `d ∈ D`, give `𝔠` pairwise disjoint nonempty open subsets of `X`. -/
theorem aleph0_lt_topCellularity : ℵ₀ < topCellularity X := by
  let z₀ : ℕ → Bool := fun _ ↦ false
  let U : D → Set X := fun d ↦ RegularOpenStone.basic (N (d, z₀) ∅)
  have hdisj : ∀ d d', d ≠ d' → Disjoint (U d) (U d') := by
    intro d d' hdd
    rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro g ⟨ha, hb⟩
    obtain ⟨r, hr1, hr2⟩ := RegularOpenStone.nonempty_of_map g ha hb
    have e1 : r.1 = d := by
      have h : r ∈ cell (d, z₀) (J ∅) := hr1
      rw [cell_J] at h; simpa using h.1
    have e2 : r.1 = d' := by
      have h : r ∈ cell (d', z₀) (J ∅) := hr2
      rw [cell_J] at h; simpa using h.1
    exact hdd (e1.symm.trans e2)
  have hinj : Function.Injective U := by
    intro d d' h
    by_contra hdd
    obtain ⟨g, hg⟩ := basic_N_nonempty (d, z₀) ∅
    exact (hdisj d d' hdd).ne_of_mem hg (h ▸ hg) rfl
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨#(Set X), ?_⟩
    rintro κ ⟨𝒰, -, -, rfl⟩
    exact Cardinal.mk_set_le 𝒰
  have hmem : #(range U) ∈ {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨range U, ?_, ?_, rfl⟩
    · rintro _ ⟨d, rfl⟩
      exact ⟨(RegularOpenStone.isClopen_basic _).isOpen, basic_N_nonempty _ _⟩
    · rintro _ ⟨d, rfl⟩ _ ⟨d', rfl⟩ hne
      exact hdisj d d' fun h ↦ hne (h ▸ rfl)
  have hD : #D = #(ℕ → Bool) :=
    Cardinal.mk_congr ⟨D.val, D.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  calc ℵ₀ < 2 ^ ℵ₀ := Cardinal.cantor _
    _ = #D := by rw [hD]; simp
    _ = #(range U) := (Cardinal.mk_range_eq U hinj).symm
    _ ≤ topCellularity X := le_csSup hbdd hmem

/-! ### The answer -/

/-- **TBE-OP-3796** is false: the Stone space `X` of the regular open algebra of `D × 2^ℕ` is a
reduced extremally disconnected compact Hausdorff space whose cellularity is uncountable. -/
theorem disproved : ¬ ArhangelskiiS33ReducedCompactEdCountableCellularity := by
  intro h
  have : Nonempty X := (basic_N_nonempty (⟨fun _ ↦ false⟩, fun _ ↦ false) ∅).to_subtype.map
    Subtype.val
  have hX : edAlgebraicWeight X = ℵ₀ :=
    edAlgebraicWeight_of_isOpenEmbedding (e := id) IsOpenEmbedding.id
  refine (not_le.2 aleph0_lt_topCellularity) (h X inferInstance inferInstance inferInstance ?_)
  intro U hU hne
  have : Nonempty U := hne.to_subtype
  rw [hX, edAlgebraicWeight_of_isOpenEmbedding hU.isOpen.isOpenEmbedding_subtypeVal]

end TopologyByExample.OpenProblems.Solutions.TbeOp3796
