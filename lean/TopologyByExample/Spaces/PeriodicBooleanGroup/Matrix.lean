/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Algebra.Module.ZMod
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# A matrix over the two-element field

Let the core be a direct sum of `μ` copies of the two-element field, where `μ` is infinite and the
power of the field with exponent `μ` is separable. We construct a matrix whose columns define an
embedding of the sum of the core and a second group into a power of the field. The rows realize
arbitrary coordinate patterns on at most `μ` indices, and continuous scalar functions interpolate on
a sequence in each infinite subset.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace Function Module

namespace TopologyByExample.PeriodicBooleanGroup

/-- The two-element field. -/
public abbrev F := ZMod 2

/-- The core is the direct sum of copies of the two-element field indexed by `bits`.
Separability of the full cube allows one sequence to meet every basic open set. -/
public class Setup (bits : outParam Type) where
  /-- The core is infinite. -/
  inf : Infinite bits
  /-- The full cube is separable. -/
  sep : SeparableSpace (bits → F)

section

variable {bits : Type} [s : Setup bits]

-- The instance determines the implicit index type through its outParam. The abbreviation
-- reduces to that type, so its body needs no fields of the instance.
/-- The index set of the core. -/
@[nolint unusedArguments]
public abbrev Index {ι : Type} [Setup ι] := ι
private instance : Infinite Index := s.inf
private instance : SeparableSpace (Index → F) := s.sep

private abbrev κ := (2 : Cardinal.{0}) ^ #Index
/-- The core. -/
public abbrev D := Index →₀ F
/-- The index set of the coordinates: a basis of the dual space of the core. -/
public abbrev J := Module.Free.ChooseBasisIndex F (Dual F D)
/-- The second summand: a direct sum of copies of the field indexed by the coordinates. -/
public abbrev R := J →₀ F
/-- The sum of the core and the second summand. -/
public abbrev K := D × R
private def B : Basis J F (Dual F D) := Module.Free.chooseBasis F (Dual F D)

omit s in
private theorem size_F : #F = 2 := by
  rw [mk_fintype, ZMod.card, Nat.cast_ofNat]

private theorem large : ℵ₀ < κ := (aleph0_le_mk Index).trans_lt (Cardinal.cantor _)

private theorem size_D : #D = #Index := by
  unfold D
  rw [mk_finsupp_of_infinite, max_eq_left
    (le_trans (lt_aleph0_of_finite F).le (aleph0_le_mk Index))]

private theorem core_lt : #D < κ := size_D.trans_lt (Cardinal.cantor _)

private theorem core_power : κ ^ #Index = κ := by
  unfold κ
  rw [← power_mul, Cardinal.mul_eq_self (aleph0_le_mk Index)]

private theorem core_codes {A : Type} (ha : #A ≤ κ) : #(Index → A) ≤ κ := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right ha).trans_eq core_power

private theorem countable_codes {A : Type} (ha : #A ≤ κ) : #(ℕ → A) ≤ κ := by
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right ha).trans
    ((power_le_power_left (aleph0_pos.trans large).ne' (aleph0_le_mk Index)).trans_eq core_power)

private theorem small_countable {A : Type} {U : Set A} (hu : U.Countable) : #U ≤ #Index :=
  (le_aleph0_iff_set_countable.mpr hu).trans (aleph0_le_mk Index)

private theorem union_bound {A C : Type} {f : A → Set C}
    (ha : #A ≤ #Index) (hf : ∀ i, #(f i) ≤ #Index) : #(⋃ i, f i) ≤ #Index :=
  (mk_iUnion_le _).trans ((mul_le_mul' ha (ciSup_le' hf)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_mk Index)))

private theorem size_bits : #(Index → F) = κ := by
  rw [mk_arrow, lift_id, lift_id, size_F]

private theorem size_R : #R = κ := by
  rw [← size_bits]
  exact mk_congr (B.repr.symm.trans (Finsupp.llift F F F Index).symm).toEquiv

private instance : Infinite J := by
  by_contra! h
  have : Finite J := h
  have hf : Finite R := Finite.of_injective (fun r : R ↦ (r : J → F))
    fun _ _ he ↦ Finsupp.ext (congrFun he)
  exact (lt_aleph0_of_finite R).not_ge (size_R ▸ large.le)

private theorem size_J : #J = κ := by
  have h := size_R
  unfold R at h
  rw [mk_finsupp_of_infinite, max_eq_left
    (le_trans (lt_aleph0_of_finite F).le (aleph0_le_mk J))] at h
  exact h

private theorem size_K : #K = κ := by
  refine le_antisymm ?_ (size_R.ge.trans (mk_le_of_injective
    (f := fun r : R ↦ ((0, r) : K)) (fun _ _ h ↦ congrArg Prod.snd h)))
  unfold K
  rw [mk_prod, lift_id, lift_id, size_R]
  exact
    ((mul_le_mul' core_lt.le le_rfl).trans_eq
      (Cardinal.mul_eq_self large.le))

omit s in
private theorem prescribe {V : Type} [AddCommGroup V] [Module F V] (v : ℕ → V)
    (hi : LinearIndependent F v) (b : ℕ → F) : ∃ l : Dual F V, ∀ n, l (v n) = b n := by
  obtain ⟨l, hl⟩ := LinearMap.dualMap_surjective_of_injective
    (show Injective (Finsupp.linearCombination F v) from hi) (Finsupp.linearCombination F b)
  refine ⟨l, fun n ↦ ?_⟩
  have he := LinearMap.congr_fun hl (Finsupp.single n 1)
  simpa using he

private theorem dense_core (U : Set J) (hu : U.Finite) (x : J → F) :
    ∃ d : D, ∀ j ∈ U, B j d = x j := by
  have : Finite U := hu.to_subtype
  let u : U → Dual F D := fun j ↦ B j.val
  have hi : LinearIndependent F u := B.linearIndependent.comp _ Subtype.val_injective
  let L := Finsupp.linearCombination F u
  have hs : Surjective L.flip := LinearMap.flip_surjective_iff₁.mpr hi
  obtain ⟨d, hd⟩ := hs (Finsupp.linearCombination F fun j : U ↦ x j.val)
  refine ⟨d, fun j hj ↦ ?_⟩
  have he := LinearMap.congr_fun hd (Finsupp.single (⟨j, hj⟩ : U) 1)
  simpa [L, u] using he

private theorem core_sep {d : D} (h : ∀ j, B j d = 0) : d = 0 := by
  by_contra hn
  obtain ⟨l, hl⟩ := Projective.exists_dual_ne_zero F hn
  have hm : l ∈ Submodule.span F (range B) := B.mem_span l
  apply hl
  clear hl
  induction hm using Submodule.span_induction with
  | mem l hl => obtain ⟨j, rfl⟩ := hl; exact h j
  | zero => rfl
  | add x y _ _ hx hy => simp [hx, hy]
  | smul c x _ hx => simp [hx]

private abbrev Request := (ℕ → K) × (ℕ → F)
private abbrev Pattern := Index → J × F

private theorem prod_bound {A C : Type} (ha : #A ≤ κ) (hc : #C ≤ κ) : #(A × C) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hc).trans_eq (Cardinal.mul_eq_self large.le)

private theorem size_pat : #Pattern ≤ κ :=
  core_codes (prod_bound size_J.le ((lt_aleph0_of_finite F).le.trans large.le))

private theorem list_requests : ∃ t : J → Request, Surjective t := by
  have hi : #Request ≤ #J :=
    (prod_bound (countable_codes size_K.le)
      (countable_codes ((lt_aleph0_of_finite F).le.trans large.le))).trans_eq size_J.symm
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hi
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private theorem list_rows : Nonempty ((Pattern × J) ↪ J) :=
  (Cardinal.le_def _ _).mp ((prod_bound size_pat size_J.le).trans_eq size_J.symm)

private def code (p : Pattern) : J → F :=
  Function.extend (fun n ↦ (p n).1) (fun n ↦ (p n).2) 0

private theorem encode (U : Set J) (hu : #U ≤ #Index) (x : J → F) :
    ∃ p : Pattern, U ⊆ range (fun n ↦ (p n).1) ∧ ∀ j ∈ U, code p j = x j := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hu
  let g := Function.extend e (Subtype.val : U → J) (fun _ ↦ Classical.arbitrary J)
  let p : Pattern := fun n ↦ (g n, x (g n))
  have hm (j : J) (hj : j ∈ U) : j ∈ range g :=
    ⟨e ⟨j, hj⟩, e.injective.extend_apply _ _ _⟩
  refine ⟨p, fun j hj ↦ hm j hj, fun j hj ↦ ?_⟩
  change Function.extend g (x ∘ g) 0 j = x j
  rw [Function.extend_def, dite_eq_left (show ∃ n, g n = j from hm j hj)]
  exact congrArg x (hm j hj).choose_spec

/-- The rows realize patterns of size at most the dimension of the core. The columns
interpolate on any sequence that has independent projections to the other summand. -/
private structure MatrixData where
  col : J → Dual F R
  rows : ∀ p : Pattern, #( {r : R | ∀ n, col (p n).1 r = code p (p n).1} ) = κ
  tests : ∀ t : Request, (∀ j : J, ∃ l : Dual F R,
      ∀ n, B j (t.1 n).1 + l (t.1 n).2 = t.2 n) →
    ∃ j, ∀ n, B j (t.1 n).1 + col j (t.1 n).2 = t.2 n

/-- Start with repeated rows, then modify each column only on the union of the supports
of the sequence it must interpolate. Enough copies of each row survive every pattern test. -/
private theorem mk_matrix : Nonempty MatrixData := by
  classical
  obtain ⟨t, ht⟩ := list_requests
  obtain ⟨e⟩ := list_rows
  let goal (j : J) (l : Dual F R) := ∀ n, B j ((t j).1 n).1 + l ((t j).1 n).2 = (t j).2 n
  have pick (j : J) : ∃ l : Dual F R, (∃ l, goal j l) → goal j l := by
    by_cases h : ∃ l, goal j l
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨0, fun he ↦ (h he).elim⟩
  choose l hl using pick
  let supp (j : J) := ⋃ n, (((t j).1 n).2.support : Set J)
  let row (i : J) := code (invFun e i).1
  let v (j i : J) := if i ∈ supp j then l j (Finsupp.single i 1) else row i j
  let col (j : J) := Finsupp.linearCombination F (v j)
  refine ⟨⟨col, ?_, ?_⟩⟩
  · intro p
    let W := ⋃ n, supp (p n).1
    have hw : #W ≤ #Index := union_bound le_rfl fun _ ↦ small_countable
      (countable_iUnion fun _ ↦ Finset.countable_toSet _)
    let A := {a : J | e (p, a) ∈ W}
    have ha : #A ≤ #Index := (mk_le_of_injective (f := fun a : A ↦
      (⟨e (p, a.val), a.property⟩ : W)) (fun _ _ h ↦
        Subtype.ext (congrArg Prod.snd (e.injective (congrArg Subtype.val h))))).trans hw
    have hs : κ ≤ #↥Aᶜ := by
      by_contra! hn
      have he := add_lt_of_lt large.le
        (ha.trans_lt (Cardinal.cantor _)) hn
      exact he.not_ge (by simpa [size_J] using (mk_union_le A Aᶜ))
    refine le_antisymm ((mk_set_le _).trans_eq size_R) (hs.trans ?_)
    let f (a : ↥Aᶜ) : {r : R | ∀ n, col (p n).1 r = code p (p n).1} := by
      refine ⟨Finsupp.single (e (p, a.val)) 1, fun n ↦ ?_⟩
      have he : e (p, a.val) ∉ supp (p n).1 := fun h ↦ a.property (mem_iUnion.mpr ⟨n, h⟩)
      simp [col, v, he, row, leftInverse_invFun e.injective (p, a.val)]
    refine mk_le_of_injective (f := f) fun a b h ↦ ?_
    have he : (Finsupp.single (e (p, a.val)) (1 : F)) = Finsupp.single (e (p, b.val)) 1 :=
      congrArg Subtype.val h
    exact Subtype.ext (congrArg Prod.snd (e.injective
      (Finsupp.single_left_injective one_ne_zero he)))
  · intro q hq
    obtain ⟨j, rfl⟩ := ht q
    refine ⟨j, fun n ↦ ?_⟩
    have eq : col j ((t j).1 n).2 = l j ((t j).1 n).2 := by
      let w := (Finsupp.llift F F F J).symm (l j)
      have he : Finsupp.linearCombination F w = l j :=
        (Finsupp.llift F F F J).apply_symm_apply _
      conv => rhs; rw [← he]
      rw [show col j = Finsupp.linearCombination F (v j) from rfl,
        Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.sum]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      have hm : i ∈ supp j := mem_iUnion.mpr ⟨n, hi⟩
      simp only [v, hm, ↓reduceIte, w, Finsupp.llift_symm_apply]
    rw [eq]
    exact hl j (hq j) n

private def M : MatrixData := mk_matrix.some

private def coord : K →ₗ[F] (J → F) where
  toFun p j := B j p.1 + M.col j p.2
  map_add' x y := by ext; simp [add_add_add_comm]
  map_smul' c x := by ext; simp [mul_add]

private theorem coord_apply (x : K) (j : J) :
    coord x j = B j x.1 + M.col j x.2 := rfl

private theorem coord_injective : Injective coord := by
  apply (injective_iff_map_eq_zero coord).mpr
  rintro ⟨d, r⟩ h
  by_cases hr : r = 0
  · subst r
    have hd := core_sep (d := d) fun j ↦ by simpa [coord_apply] using congrFun h j
    exact Prod.ext hd rfl
  obtain ⟨l, hl⟩ := Projective.exists_dual_eq_one F hr
  let q : Request := (fun _ ↦ (d, r), fun _ ↦ 1)
  have ok (j) : ∃ f : Dual F R, ∀ n, B j (q.1 n).1 + f (q.1 n).2 = q.2 n := by
    refine ⟨(1 - B j d) • l, fun _ ↦ ?_⟩
    simp [q, hl]
  obtain ⟨j, hj⟩ := M.tests q ok
  exact one_ne_zero ((hj 0).symm.trans (congrFun h j) : (1 : F) = 0) |>.elim

/-- The topology induced by the coordinates. -/
@[no_expose] public instance : TopologicalSpace K := induced coord inferInstance

private theorem coord_emb : IsEmbedding coord := ⟨⟨rfl⟩, coord_injective⟩

private instance : T2Space K := T2Space.of_injective_continuous coord_injective coord_emb.continuous

private instance : IsTopologicalAddGroup K := isTopologicalAddGroup_induced coord

private theorem interpolation {A : Set K} (ha : A.Infinite) :
    ∃ x : ℕ → K, (∀ n, x n ∈ A) ∧ ∀ b : ℕ → F, ∃ f : K → F,
      Continuous f ∧ ∀ n, f (x n) = b n := by
  have independent {V : Type} [AddCommGroup V] [Module F V] (U : Set V) (hu : U.Infinite) :
      ∃ x : ℕ → V, (∀ n, x n ∈ U) ∧ LinearIndependent F x := by
    obtain ⟨s, hs, he, hi⟩ := exists_linearIndependent F U
    have inf : s.Infinite := by
      intro h
      exact hu ((h.submoduleSpan F).subset (fun _ h ↦ he.symm ▸ Submodule.subset_span h))
    let i := inf.to_subtype.natEmbedding _
    exact ⟨fun n ↦ (i n).val, fun _ ↦ hs (Subtype.property _), hi.comp _ i.injective⟩
  rcases (Prod.snd '' A).finite_or_infinite with h | h
  · have hh : ∃ r : R, {d : D | (d, r) ∈ A}.Infinite := by
      by_contra! hn
      exact ha ((h.biUnion fun r _ ↦ (hn r).image (fun d ↦ (d, r))).subset
        (fun x hx ↦ mem_iUnion₂.mpr ⟨x.2, mem_image_of_mem _ hx, x.1, hx, rfl⟩))
    obtain ⟨r, hr⟩ := hh
    obtain ⟨d, hd, hi⟩ := independent _ hr
    refine ⟨fun n ↦ (d n, r), hd, fun b ↦ ?_⟩
    obtain ⟨l, hl⟩ := prescribe d hi b
    have help (a : Dual F D) (ha : a ∈ Submodule.span F (range B)) :
        ∃ f : K → F, Continuous f ∧ ∀ d : D, f (d, r) = a d := by
      induction ha using Submodule.span_induction with
      | mem l hl =>
        obtain ⟨j, rfl⟩ := hl
        exact ⟨fun x ↦ coord x j - M.col j r,
          ((continuous_apply j).comp coord_emb.continuous).sub continuous_const,
          fun d ↦ add_sub_cancel_right _ _⟩
      | zero => exact ⟨fun _ ↦ 0, continuous_const, fun _ ↦ rfl⟩
      | add x y _ _ hx hy =>
        obtain ⟨f, hf, hx⟩ := hx
        obtain ⟨g, hg, hy⟩ := hy
        exact ⟨f + g, hf.add hg, fun d ↦ by simp [hx, hy]⟩
      | smul c x _ hx =>
        obtain ⟨f, hf, hx⟩ := hx
        exact ⟨c • f, hf.const_smul _, fun d ↦ by simp [hx]⟩
    obtain ⟨f, hf, he⟩ := help l (B.mem_span l)
    exact ⟨f, hf, fun n ↦ (he (d n)).trans (hl n)⟩
  obtain ⟨r, hr, hi⟩ := independent _ h
  choose x hx he using hr
  refine ⟨x, hx, fun b ↦ ?_⟩
  have ok (j) : ∃ f : Dual F R, ∀ n, B j (x n).1 + f (x n).2 = b n := by
    obtain ⟨f, hf⟩ := prescribe r hi (fun n ↦ b n - B j (x n).1)
    exact ⟨f, fun n ↦ by rw [he, hf, add_sub_cancel]⟩
  obtain ⟨j, hj⟩ := M.tests (x, b) ok
  exact ⟨_, (continuous_apply j).comp coord_emb.continuous, hj⟩

end

end TopologyByExample.PeriodicBooleanGroup
