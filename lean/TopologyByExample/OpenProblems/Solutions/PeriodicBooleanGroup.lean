/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.OpenProblems.Solutions.PeriodicBooleanDiagonal
import TopologyByExample.OpenProblems.Solutions.PeriodicBooleanHoles
import TopologyByExample.OpenProblems.Solutions.PeriodicBooleanRefine
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismQuestions
import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.TorsionLocalOrbits
import Mathlib.Topology.Instances.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# A Boolean group with periodic homeomorphisms

A matrix over the two-element field supplies a dense subgroup of infinite cardinality
`μ ≤ 𝔠`, arbitrary coordinate patterns on at most `μ` indices, and continuous scalar functions
interpolating on a sequence in each infinite subset. Van Mill's diagonal
lemma bounds the range of the displacement of a homeomorphism, and the
interpolation property turns that bound into finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace Function Module

namespace TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup

private abbrev F := ZMod 2

/-- The core is the direct sum of copies of the two-element field indexed by `bits`.
Separability of the full cube allows one sequence to meet every basic open set. -/
private class Setup (bits : outParam Type) where
  inf : Infinite bits
  sep : SeparableSpace (bits → F)

section

variable {bits : Type} [s : Setup bits]

-- The instance determines the implicit index type through its outParam. The abbreviation
-- reduces to that type, so its body needs no fields of the instance.
@[nolint unusedArguments]
private abbrev Index {ι : Type} [Setup ι] := ι
private instance : Infinite Index := s.inf
private instance : SeparableSpace (Index → F) := s.sep

private abbrev κ := (2 : Cardinal.{0}) ^ #Index
private abbrev D := Index →₀ F
private abbrev J := Module.Free.ChooseBasisIndex F (Dual F D)
private abbrev R := J →₀ F
private abbrev K := D × R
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

private instance : TopologicalSpace K := induced coord inferInstance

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

private def core (d : D) : K := (d, 0)

/-- Decode an extension from its values on the dense core, then project to the second
summand. This also assigns a value when the extension does not exist. -/
private def decode (u : D → K) (r : R) : R :=
  (limUnder (comap core (𝓝 ((0, r) : K))) u).2

omit s in
private theorem twice {V : Type} [AddCommGroup V] [Module F V] (x : V) : x + x = 0 := by
  simpa only [add_smul, one_smul, zero_smul] using
    (congrArg (fun a : F ↦ a • x) (show (1 : F) + 1 = 0 by decide))

private structure GroupData where
  H : AddSubgroup R
  proper : H ≠ ⊤
  patterns : ∀ U : Set J, #U ≤ #Index → ∀ z : J → F, ∃ r ∈ H, ∀ j ∈ U, M.col j r = z j
  small : ∀ u : D → K, (∀ r ∈ H, decode u r ∈ H) →
    ∃ A : Set R, #A < κ ∧ ∀ r : R, decode u r ∈ A ∨ decode u r + r ∈ A

private theorem group_exists : Nonempty GroupData := by
  have hcode : #(D → K) ≤ κ := by
    rw [mk_arrow, lift_id, lift_id, size_K, size_D, core_power]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ((prod_bound size_pat hcode).trans_eq size_J.symm)
  let u := invFun e
  have he (p : Pattern) (f : D → K) : u (e (p, f)) = (p, f) := leftInverse_invFun e.injective _
  let Y := fun p : Pattern ↦ {r : R | ∀ n, M.col (p n).1 r = code p (p n).1}
  obtain ⟨H, hne, hp, hs⟩ := VanMill.General.diagonal large (fun x : R ↦ twice x) size_J
    (fun j ↦ decode (u j).2) (fun j ↦ Y (u j).1) (fun j ↦ M.rows _)
  refine ⟨⟨H, hne, ?_, ?_⟩⟩
  · intro U hu z
    obtain ⟨p, hmem, heq⟩ := encode U hu z
    have hr := hp (e (p, 0))
    rw [he] at hr
    obtain ⟨⟨r, hr, hm⟩⟩ := mk_ne_zero_iff.mp (hr.trans_ne
      (aleph0_pos.trans large).ne')
    refine ⟨r, hm, fun j hj ↦ ?_⟩
    obtain ⟨n, rfl⟩ := hmem hj
    exact (hr n).trans (heq _ hj)
  · intro f hf
    let p : Pattern := fun _ ↦ (Classical.arbitrary J, 0)
    have ht := hs (e (p, f))
    rw [he] at ht
    exact ht.resolve_left fun ⟨r, hr, hn⟩ ↦ hn (hf r hr)

private def cfg : GroupData := group_exists.some

private def carrier : Submodule F K :=
  (AddSubgroup.toZModSubmodule 2 cfg.H).comap (LinearMap.snd F D R)

private abbrev X := ↥carrier

private def dPoint (d : D) : X := ⟨core d, cfg.H.zero_mem⟩

private def rPoint (r : cfg.H) : X := ⟨(0, r.val), r.property⟩

private def phi : X → J → F := coord ∘ Subtype.val

private theorem emb : IsEmbedding phi := coord_emb.comp IsEmbedding.subtypeVal

private theorem cylinder {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ I : Set J, I.Finite ∧ ∀ y : X, EqOn (phi y) (phi x) I → y ∈ U := by
  rw [emb.isInducing.nhds_eq_comap, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  rw [nhds_pi, Filter.mem_pi] at hv
  obtain ⟨I, hI, t, ht, h⟩ := hv
  exact ⟨I, hI, fun y he ↦ hs (h fun j hj ↦ (he hj).symm ▸ mem_of_mem_nhds (ht j))⟩

private theorem dense_d : DenseRange dPoint := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  obtain ⟨d, hd⟩ := dense_core I hi (phi x)
  exact ⟨dPoint d, hs _ (fun j hj ↦ by simpa [phi, coord_apply, dPoint, core] using hd j hj),
    mem_range_self _⟩

private theorem realize (U : Set J) (hu : #U ≤ #Index) (z : J → F) :
    ∃ r : cfg.H, EqOn (phi (rPoint r)) z U := by
  obtain ⟨r, hr, he⟩ := cfg.patterns U hu z
  exact ⟨⟨r, hr⟩, fun j hj ↦ by simpa [phi, coord_apply, rPoint] using he j hj⟩

private theorem dense_r : DenseRange rPoint := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  obtain ⟨r, hr⟩ := realize I (small_countable hi.countable) (phi x)
  exact ⟨rPoint r, hs _ hr, mem_range_self _⟩

/-- Following finite approximations to a target point, take a cluster point in the ambient
cube. Matching the coordinates of the corresponding basic neighbourhoods suffices. -/
private theorem surjective_bits (f : X → Index → F) (hc : Continuous f) (hd : DenseRange f) :
    Surjective (f ∘ rPoint) := by
  classical
  intro z
  let U (n : Finset Index) := ⋂ i ∈ n, {y : Index → F | y i = z i}
  have ho (n) : IsOpen (U n) := n.finite_toSet.isOpen_biInter fun i _ ↦
    (isOpen_discrete ({z i} : Set F)).preimage (continuous_apply (A := fun _ : Index ↦ F) i)
  have localTest (n : Finset Index) :
      ∃ (x : X) (I : Set J), I.Finite ∧ ∀ y, EqOn (phi y) (phi x) I → f y ∈ U n := by
    obtain ⟨_, hx, x, rfl⟩ := (show Dense (range f) from hd).inter_open_nonempty _
      (ho n) ⟨z, mem_iInter₂.mpr (fun _ _ ↦ rfl)⟩
    exact ⟨x, cylinder (hc.continuousAt ((ho n).mem_nhds hx))⟩
  choose x I hi hs using localTest
  let W := ⋃ n, I n
  have hw : #W ≤ #Index := union_bound (mk_finset_of_infinite _).le fun n ↦
    small_countable (hi n).countable
  obtain ⟨p, hp⟩ : ∃ p, MapClusterPt p atTop (phi ∘ x) :=
    exists_clusterPt_of_compactSpace _
  obtain ⟨r, hr⟩ := realize W hw p
  refine ⟨r, funext fun i ↦ ?_⟩
  have hu : ∀ᶠ y in 𝓝 (rPoint r), f y i = f (rPoint r) i :=
    ((continuous_apply i).comp hc).continuousAt.eventually
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨V, hv, hv'⟩ := cylinder hu
  have ht : ∀ᶠ y in 𝓝 p, ∀ j ∈ V, y j = p j :=
    (eventually_all_finite hv).mpr fun j _ ↦ (continuous_apply j).continuousAt.eventually
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨n, hpn, hin⟩ :=
    ((hp.frequently ht).and_eventually (eventually_ge_atTop ({i} : Finset Index))).exists
  obtain ⟨a, ha⟩ := realize (I n ∪ V) (small_countable ((hi n).countable.union hv.countable))
    fun j ↦ if j ∈ I n then phi (x n) j else phi (rPoint r) j
  have ha₁ : EqOn (phi (rPoint a)) (phi (x n)) (I n) := fun j hj ↦
    (ha (.inl hj)).trans (ite_eq_left hj)
  have ha₂ : EqOn (phi (rPoint a)) (phi (rPoint r)) V := by
    intro j hj
    rw [ha (.inr hj)]
    dsimp only
    split
    next h => exact (hpn j hj).trans (hr (mem_iUnion.mpr ⟨n, h⟩)).symm
    next => rfl
  exact (show f (rPoint a) i = f (rPoint r) i from hv' _ ha₂).symm.trans
    (mem_iInter₂.mp (hs n _ ha₁) i (hin (Finset.mem_singleton_self i)))

/-- An infinite image contains an interpolating sequence. The coordinate functions of
a dense sequence in the core cube then give a continuous map onto that cube. -/
private theorem finite_range (g : X → K) (hc : Continuous g) (hs : #↥(range (g ∘ rPoint)) < κ) :
    (range g).Finite := by
  by_contra hinf
  obtain ⟨u, hu, hi⟩ := interpolation hinf
  let d := denseSeq (Index → F)
  choose f hf he using fun i ↦ hi fun n ↦ d n i
  let a (y : K) (i : Index) := f i y
  have hd : DenseRange (a ∘ g) := by
    refine (show Dense (range d) from denseRange_denseSeq _).mono ?_
    rintro _ ⟨n, rfl⟩
    obtain ⟨x, hx⟩ := hu n
    exact ⟨x, funext fun i ↦ by simp [a, hx, he]⟩
  have ht := surjective_bits _ ((continuous_pi hf).comp hc) hd
  have hm : Surjective (fun x : range (g ∘ rPoint) ↦ a x.val) := fun y ↦ by
    obtain ⟨r, hr⟩ := ht y
    exact ⟨⟨_, mem_range_self r⟩, hr⟩
  exact hs.not_ge (size_bits.ge.trans (mk_le_of_surjective hm))

private theorem finite_displacement (e : X ≃ₜ X) :
    (range (fun x ↦ e x - x)).Finite := by
  let f (x : X) := (e x).val
  have hf : Continuous f := continuous_subtypeVal.comp e.continuous
  let u := f ∘ dPoint
  have he (r : cfg.H) : decode u r.val = (f (rPoint r)).2 := by
    let L := comap core (𝓝 ((0, r.val) : K))
    have hL : L = comap dPoint (𝓝 (rPoint r)) := by
      rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap, comap_comap]
      rfl
    have : NeBot L := by
      rw [hL]
      apply comap_neBot
      intro U hu
      obtain ⟨_, hx, a, rfl⟩ := mem_closure_iff_nhds.mp (dense_d (rPoint r)) U hu
      exact ⟨a, hx⟩
    have h : Tendsto u L (𝓝 (f (rPoint r))) := by
      rw [hL]
      exact (hf.tendsto _).comp tendsto_comap
    exact congrArg Prod.snd h.limUnder_eq
  have hm (r : R) (hr : r ∈ cfg.H) : decode u r ∈ cfg.H := by
    rw [he ⟨r, hr⟩]
    exact (e (rPoint ⟨r, hr⟩)).property
  obtain ⟨A, ha, h⟩ := cfg.small u hm
  let U := {r : cfg.H | decode u r.val ∈ A}
  have small : #U < κ := by
    let v : U → D × A := fun r ↦ ((f (rPoint r.val)).1, ⟨_, r.property⟩)
    have hi : Injective v := by
      intro r s h
      have hs : f (rPoint r.val) = f (rPoint s.val) :=
        Prod.ext (congrArg (fun y : D × A ↦ y.1) h)
          (((he r.val).symm.trans (congrArg (fun y ↦ y.2.val) h)).trans (he s.val))
      exact Subtype.ext (Subtype.ext (congrArg (fun y : X ↦ y.val.2)
        (e.injective (Subtype.ext hs))))
    refine (mk_le_of_injective hi).trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt large.le core_lt ha
  let g (x : X) := f x - x.val
  have hg : Continuous g := hf.sub continuous_subtypeVal
  have bound : #↥(range (g ∘ rPoint)) < κ := by
    have hs : range (g ∘ rPoint) ⊆ (g ∘ rPoint) '' U ∪ (Set.univ ×ˢ A) := by
      rintro _ ⟨r, rfl⟩
      rcases h r.val with hr | hr
      · exact .inl (mem_image_of_mem _ hr)
      · right
        refine ⟨trivial, ?_⟩
        change (f (rPoint r)).2 - r.val ∈ A
        rw [← he, sub_eq_add_neg, neg_eq_of_add_eq_zero_right (twice r.val)]
        exact hr
    refine (mk_le_mk_of_subset hs).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt large.le (mk_image_le.trans_lt small) ?_))
    rw [mk_setProd, mk_univ]
    exact mul_lt_of_lt large.le core_lt ha
  have hk := finite_range g hg bound
  exact (hk.preimage (f := Subtype.val) Subtype.val_injective.injOn).subset
    (range_subset_iff.mpr fun x ↦ mem_range_self x)

private instance torsion : TorsionHomeomorphismGroup X where
  out e := by
    let H := Submodule.span F (range (fun x ↦ e x - x))
    let : Fintype H := ((finite_displacement e).submoduleSpan F).fintype
    refine ⟨(Fintype.card H).factorial, Nat.factorial_pos _, ?_⟩
    funext x
    have hm (y : H) : e (x + y.val) - x ∈ H := by
      have h : e (x + y.val) - (x + y.val) ∈ H :=
        Submodule.subset_span (mem_range_self _)
      convert H.add_mem h y.property using 1
      abel
    let f : H → H := fun y ↦ ⟨_, hm y⟩
    have hi : Injective f := fun y z h ↦
      Subtype.ext (add_left_cancel (e.injective (sub_left_inj.mp (congrArg Subtype.val h))))
    have hc (n : ℕ) : e^[n] x = x + (f^[n] 0).val := by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [iterate_succ_apply', iterate_succ_apply', ih]
        exact (add_sub_cancel x (e (x + (f^[n] 0).val))).symm
    rw [hc, injective_iff_iterate_factorial_card_eq_id.mp hi]
    simp

open HomeoGroups

private instance : Uncountable X := by
  obtain ⟨j⟩ := (Cardinal.le_def _ _).mp ((Cardinal.cantor (#Index)).le.trans_eq size_J.symm)
  have hs : Surjective (fun x : X ↦ phi x ∘ j) := by
    intro b
    obtain ⟨r, hr⟩ := realize (range j) mk_range_le (Function.extend j b 0)
    exact ⟨rPoint r, funext fun n ↦
      (hr (mem_range_self n)).trans (j.injective.extend_apply b 0 n)⟩
  exact aleph0_lt_mk_iff.mp (large.trans_le (size_bits.ge.trans (mk_le_of_surjective hs)))
private instance [Countable Index] : SeparableSpace X := ⟨range dPoint, countable_range _, dense_d⟩

private instance : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx hu
  obtain ⟨I, hi, hs⟩ := cylinder (hu.mem_nhds hx)
  exact ⟨⋂ j ∈ I, {y : X | phi y j = phi x j},
    hi.isClopen_biInter (f := fun j ↦ {y : X | phi y j = phi x j}) (by
      intro j _
      exact (isClopen_discrete ({phi x j} : Set F)).preimage
        ((continuous_apply j).comp emb.continuous)),
    mem_iInter₂.mpr fun _ _ ↦ rfl, fun y hy ↦ hs y (fun _ hj ↦ mem_iInter₂.mp hy _ hj)⟩

private instance : AdmitsTopologicalGroupStructure X :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

private instance : HomogeneousSpace X where
  out x y := ⟨Homeomorph.addRight (y - x), add_sub_cancel x y⟩

private instance : StronglyTwoHomogeneousSpace X := stronglyTwoHomogeneous_of_totallySeparated

private instance : OpenOrbitsSpace X := homogeneous_openOrbits
private instance : StronglyLocallyHomogeneousSpace X := openOrbits_zeroDimensional_slh

private theorem not_compact : ¬ CompactSpace X := by
  intro h
  have hc : IsClosed (carrier : Set K) := (isCompact_iff_compactSpace.mpr h).isClosed
  apply cfg.proper
  apply top_unique
  intro r _
  have hh : (0, r) ∈ closure (carrier : Set K) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    rw [coord_emb.isInducing.nhds_eq_comap, mem_comap] at hu
    obtain ⟨V, hv, hs⟩ := hu
    rw [nhds_pi, Filter.mem_pi] at hv
    obtain ⟨I, hi, t, ht, ht'⟩ := hv
    obtain ⟨d, hd⟩ := dense_core I hi (coord (0, r))
    refine ⟨core d, hs (ht' fun j hj ↦ ?_), cfg.H.zero_mem⟩
    simpa [core, coord_apply, hd j hj] using mem_of_mem_nhds (ht j)
  rw [hc.closure_eq] at hh
  exact hh

private theorem not_metric : ¬ MetrizableSpace X := by
  intro _
  have : Finite X := finite_of_firstCountable_slh_torsion
  exact _root_.not_finite X

private theorem not_cdh [SeparableSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro _
  have : DiscreteTopology X := separable_t1_cdh_torsion_discrete
  have : Finite X := discrete_torsionHomeo_finite
  exact _root_.not_finite X

private theorem not_connected : ¬ PreconnectedSpace X := by
  intro _
  have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
  exact not_compact inferInstance

private theorem not_countable : ¬ CountableHomeomorphismGroup X :=
  fun _ ↦ _root_.not_countable (α := X) homogeneous_countableHomeo_countable

private theorem not_hfpp : ¬ HomeomorphismFixedPointProperty X := by
  intro _
  have : Subsingleton X := admitsGroup_hfpp_subsingleton
  exact not_compact inferInstance

private theorem not_cog : ¬ CompactOpenHomeoGroup X :=
  fun _ ↦ not_compact
    (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup not_connected)

private theorem inf : ¬Finite X := not_finite_iff_infinite.mpr inferInstance

private theorem crowded : ¬HasIsolatedPoint X := by
  intro _
  have : DiscreteTopology X := PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  exact inf discrete_torsionHomeo_finite

private theorem not_abelian : ¬AbelianHomeomorphismGroup X := by
  intro _
  have : DiscreteTopology X := stronglyTwoHomogeneous_abelian_t0_discrete
  exact inf discrete_torsionHomeo_finite

private theorem sum_profile (Y : Type) [TopologicalSpace Y] [Finite Y] [Nonempty Y]
    [DiscreteTopology Y] {P Q : Prop} (h : P) (q : Q) :
    T1Space (X ⊕ Y) ∧ T2Space (X ⊕ Y) ∧ ¬CompactSpace (X ⊕ Y) ∧ ¬MetrizableSpace (X ⊕ Y) ∧
      ¬CountableHomeomorphismGroup (X ⊕ Y) ∧ ¬AbelianHomeomorphismGroup (X ⊕ Y) ∧
      TorsionHomeomorphismGroup (X ⊕ Y) ∧ ¬CompactOpenHomeoGroup (X ⊕ Y) ∧
      ¬HomogeneousSpace (X ⊕ Y) ∧ FinitelyManyOrbitsSpace (X ⊕ Y) ∧ OpenOrbitsSpace (X ⊕ Y) ∧
      P ∧ StronglyLocallyHomogeneousSpace (X ⊕ Y) ∧ Q := by
  have : FiniteHomeomorphismGroup Y := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Y := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : StronglyLocallyHomogeneousSpace Y := discrete_slh
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Y) crowded
  have ht : TorsionHomeomorphismGroup (X ⊕ Y) := sum_torsion_of_inv inv
  have hs : StronglyLocallyHomogeneousSpace (X ⊕ Y) := sum_slh
  refine ⟨inferInstance, inferInstance, fun hc ↦ not_compact (compactSpace_sum_iff.mp hc).1,
    fun hm ↦ not_metric (metrizableSpace_sum_iff.mp hm).1,
    fun _ ↦ not_countable (sum_countableHomeo_reflects (Y := Y)).1,
    fun _ ↦ not_abelian (sum_abelian_reflects (Y := Y)).1, ht,
    fun _ ↦ not_cog (sum_compactOpenHomeoGroup_reflects_left (Y := Y)),
    sum_not_homogeneous_of_inv inv, finitelyManyOrbits_of_slh_torsion, slh_openOrbits, h, hs, q⟩

private theorem puncture (Y : Set X) (hy : ∀ r, rPoint r ∈ Y)
    (hf : Yᶜ.Finite) (hn : Yᶜ.Nonempty) : PeriodicBooleanHoles.Profile Y := by
  have hc : PeriodicBooleanHoles.Cube Y phi := by
    refine ⟨fun {_ _} ↦ cylinder, ?_, ?_⟩
    · intro x S hs
      have h : ∀ᶠ y in 𝓝 x, ∀ j ∈ S, phi y j = phi x j :=
        (eventually_all_finite hs).mpr fun j _ ↦
          ((continuous_apply j).comp emb.continuous).continuousAt.eventually
            ((isOpen_discrete _).mem_nhds (mem_singleton _))
      exact h.mono fun _ he j hj ↦ he j hj
    · intro S hs z
      obtain ⟨r, hr⟩ := realize S (small_countable hs) z
      exact ⟨rPoint r, hy r, hr⟩
  exact PeriodicBooleanHoles.profile hc hf hn (fun x ↦ twice x) not_compact finite_displacement

/-- Remove one or two nonzero points of the core. The other summand continues
to realize all countable coordinate patterns. -/
private theorem holes : ∃ p q : X, p ≠ q ∧ PeriodicBooleanHoles.Profile ({p}ᶜ : Set X) ∧
    PeriodicBooleanHoles.Profile ({p, q}ᶜ : Set X) := by
  have : Infinite D := aleph0_le_mk_iff.mp (size_D.ge.trans' (aleph0_le_mk Index))
  obtain ⟨d, hd⟩ := exists_ne (0 : D)
  obtain ⟨e, he⟩ := (finite_singleton (0 : D)).insert d |>.exists_notMem
  have hed : e ≠ d := fun h ↦ he (.inl h)
  have he0 : e ≠ 0 := fun h ↦ he (.inr h)
  have ne (u : D) (hu : u ≠ 0) (r : cfg.H) : rPoint r ≠ dPoint u :=
    fun h ↦ hu (congrArg (fun x : X ↦ x.val.1) h.symm)
  refine ⟨dPoint d, dPoint e, fun h ↦ hed (congrArg (fun x : X ↦ x.val.1) h.symm),
    puncture _ (ne d hd) (by simp) (by simp), puncture _ ?_ (by simp) (by simp)⟩
  exact fun r h ↦ h.elim (ne d hd r) (ne e he0 r)

/-- Delete subsets of finitely many fibres of the projection to the core.
The core itself remains dense, and each deleted fibre was dense before refinement. -/
private def frame {Y : Set X} (ho : IsOpen Y) (h : PeriodicBooleanHoles.Profile Y) :
    PeriodicBooleanRefine.Frame Y D where
  π y := y.val.val.1
  core := Subtype.val ⁻¹' range dPoint
  avoid U hu hn E he := by
    let V := Subtype.val '' U
    have hv : IsOpen V := ho.isOpenMap_subtypeVal U hu
    have ha : (V \ dPoint '' E).Nonempty := by
      by_contra hem
      have hs : V ⊆ dPoint '' E := fun x hx ↦ by_contra fun hh ↦ hem ⟨x, hx, hh⟩
      obtain ⟨x, _, hx⟩ := exists_isOpen_singleton_of_isOpen_finite
        ((he.image _).subset hs) (hn.image _) hv
      exact crowded ⟨x, hx⟩
    obtain ⟨x, ⟨⟨y, hy, rfl⟩, hx⟩, d, hd⟩ :=
      (show Dense (range dPoint) from dense_d).inter_open_nonempty _
        (hv.sdiff (he.image dPoint).isClosed) ha
    refine ⟨y, hy, ⟨d, hd⟩, fun he' ↦ hx ⟨d, ?_, hd⟩⟩
    exact (show d = y.val.val.1 from congrArg (fun a : X ↦ a.val.1) hd).symm ▸ he'
  fibre := by
    intro y
    refine mem_closure_iff.mpr fun U hu hy ↦ ?_
    obtain ⟨_, ⟨z, hz, rfl⟩, r, hr⟩ :=
      (show Dense (range rPoint) from dense_r).inter_open_nonempty _
        (ho.isOpenMap_subtypeVal U hu) ⟨y.val, mem_image_of_mem _ hy⟩
    exact ⟨z, hz, congrArg (fun a : X ↦ a.val.1) hr.symm⟩
  disp e := by
    refine ((h.disp e).image (fun x : X ↦ x.val.1)).subset ?_
    exact range_subset_iff.mpr fun y ↦ ⟨_, mem_range_self y, rfl⟩

private theorem refined {Y : Set X} (ho : IsOpen Y) (h : PeriodicBooleanHoles.Profile Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), StronglyTwoHomogeneousSpace Z ∧
      TorsionHomeomorphismGroup Z ∧ ¬CompactSpace Z ∧ T2Space Z ∧ ¬PreconnectedSpace Z ∧
      ¬MetrizableSpace Z ∧ ¬CountableHomeomorphismGroup Z ∧ ¬CompactOpenHomeoGroup Z ∧
      (HomeomorphismFixedPointProperty Z ↔ HomeomorphismFixedPointProperty Y) ∧
      ¬StronglyLocallyHomogeneousSpace Z ∧
      (Countable Index → ¬CountableDenseHomogeneousSpace Z) ∧
      (¬SeparableSpace X → CountableDenseHomogeneousSpace Z) ∧
      ¬AdmitsTopologicalGroupStructure Z := by
  have : Uncountable Y := h.large
  have : TorsionHomeomorphismGroup Y := h.periodic
  have : StronglyTwoHomogeneousSpace Y := h.two
  have : BihomogeneousSpace Y := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : ZeroDimensionalSpace Y := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, hcdh, ha⟩ :=
    PeriodicBooleanRefine.profile (frame ho h)
  refine ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, ?_, ?_, ha⟩
  · intro _
    exact hncdh ((countable_range dPoint).preimage Subtype.val_injective)
  · intro hns
    apply hcdh
    intro _
    have : CountableDenseHomogeneousSpace Y := h.cdh.mpr hns
    have : DiscreteTopology Y := separable_t1_cdh_torsion_discrete
    have : Finite Y := discrete_torsionHomeo_finite
    exact _root_.not_finite Y

private theorem not_separable (hi : #Index = 𝔠) : ¬SeparableSpace X := by
  classical
  intro _
  let d := denseSeq X
  let f (j : J) (n : ℕ) := phi (d n) j
  have hf : Injective f := by
    intro j k he
    have he' := (denseRange_denseSeq X).equalizer ((continuous_apply j).comp emb.continuous)
      ((continuous_apply k).comp emb.continuous) he
    by_contra hn
    let z : J → F := Function.update 0 j 1
    obtain ⟨r, hr⟩ := realize {j, k} (small_countable ((countable_singleton k).insert j)) z
    have ha : z j = z k := (hr (mem_insert _ _)).symm.trans
      ((congrFun he' (rPoint r)).trans (hr (mem_insert_of_mem _ (mem_singleton _))))
    simp [z, Ne.symm hn] at ha
  have h := mk_le_of_injective hf
  rw [size_J, mk_arrow, lift_id, lift_id, mk_nat, size_F, two_power_aleph0, ← hi] at h
  exact (Cardinal.cantor _).not_ge h

end

open HomeoGroups HomeomorphismProfiles FrontierMined

private theorem bool_not_hfpp : ¬HomeomorphismFixedPointProperty Bool := by
  intro _
  have : Subsingleton Bool := discrete_hfpp_subsingleton
  exact Bool.false_ne_true (Subsingleton.elim _ _)

section

local instance : Setup ℕ := ⟨inferInstance, inferInstance⟩

/-- A separable refinement after deleting two points. -/
public theorem op6268 : HomeomorphismProfile00001011101100001100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, _, ha⟩ :=
    refined ((finite_singleton q).insert p).isClosed.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    fun he ↦ h.pair p q hpq (compl_compl _) (hp.mp he), hs, hncdh inferInstance, ha⟩

/-- A separable refinement after deleting one point. -/
public theorem op6296 : HomeomorphismProfile00001011101110001100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, hncdh, _, _⟩ :=
    refined isClosed_singleton.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    hp.mpr (h.one p (compl_compl _)), hs, hncdh inferInstance⟩

/-- The separable refinement excludes countable dense and strong local homogeneity. -/
public theorem op11508 : HomeomorphismObstructionRowMUA11508 := by
  obtain ⟨Z, t, h₂, _, _, hd, _, _, hg, _, _, hs, hn⟩ := op6296
  exact ⟨Z, t, inferInstance, hg, h₂, hs, hn⟩

/-- A periodic doubly transitive group need not permit local motions. -/
public theorem op11514 : HomeomorphismObstructionRowMUA11514 := by
  obtain ⟨Z, t, h₂, ht, _, hd, _, _, _, _, _, hs, _⟩ := op6296
  exact ⟨Z, t, inferInstance, ht, h₂, hs, hd⟩

/-- Two punctures permit a fixed-point-free homeomorphism while ruling out
every compatible group structure. -/
public theorem op6286 : HomeomorphismProfile00001011101101001100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  exact ⟨↥({p, q}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.pair p q hpq (compl_compl _),
    h.slh, fun hc ↦ h.cdh.mp hc inferInstance, h.nogroup⟩

/-- A single puncture forces a fixed point for every homeomorphism. -/
public theorem op6306 : HomeomorphismProfile00001011101111001100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  exact ⟨↥({p}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.one p (compl_compl _),
    h.slh, fun hc ↦ h.cdh.mp hc inferInstance⟩

private theorem sum_not_cdh (Y : Type) [TopologicalSpace Y] [Finite Y] [DiscreteTopology Y] :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := by
  have : FiniteHomeomorphismGroup Y := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Y := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : TorsionHomeomorphismGroup (X ⊕ Y) :=
    sum_torsion_of_inv (sum_preserves_inl_of_noIso_discrete crowded)
  intro _
  have : DiscreteTopology (X ⊕ Y) := separable_t1_cdh_torsion_discrete
  have : Finite (X ⊕ Y) := discrete_torsionHomeo_finite
  exact inf (Finite.of_injective (Sum.inl : X → X ⊕ Y) Sum.inl_injective)

/-- An infinite Boolean group with strong local homogeneity and periodic homeomorphisms. -/
public theorem op6288 : HomeomorphismProfile00001011101101011100000 :=
  ⟨X, inferInstance, inferInstance, torsion, not_compact, inferInstance, not_connected,
    not_metric, not_countable, not_cog, not_hfpp, inferInstance, not_cdh, inferInstance⟩

/-- Adjoining one isolated point gives a space that fails bihomogeneity. -/
public theorem op5091 :
    HomeomorphismGroupsRowMUA3x078TorsionHomeomorphismGroupAndNotBihomogeneouHEC3690 :=
  exists_slh_torsion_not_bihomogeneous_iff.mpr
    ⟨X, inferInstance, inferInstance, torsion, inferInstance, inf⟩

/-- A pair of isolated points allows a fixed-point-free homeomorphism. -/
public theorem op6584 : HomeomorphismProfile00001000001101001100000 := by
  exact ⟨X ⊕ Bool, inferInstance, sum_profile Bool (sum_not_hfpp_of_both not_hfpp bool_not_hfpp)
    (sum_not_cdh Bool)⟩

/-- A single isolated point is fixed by every homeomorphism. -/
public theorem op6592 : HomeomorphismProfile00001000001111001100000 :=
  ⟨X ⊕ Unit, inferInstance, sum_profile Unit (sum_unit_hfpp crowded) (sum_not_cdh Unit)⟩

/-- Every countable intersection of neighbourhoods of a nonzero point of the
dense core meets the complementary summand. -/
public theorem op11453 : RankedTriple0793 := by
  refine ⟨X, inferInstance, ?_, inferInstance, torsion⟩
  intro _
  obtain ⟨d, hd⟩ := exists_ne (0 : D)
  obtain ⟨U, ho, he⟩ := (GDeltaSpace.points (dPoint d)).eq_iInter_nat
  have hu : dPoint d ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose I hi hs using fun n ↦ cylinder ((ho n).mem_nhds (mem_iInter.mp hu n))
  obtain ⟨r, hr⟩ := realize (⋃ n, I n) (small_countable (countable_iUnion fun n ↦
    (hi n).countable)) (phi (dPoint d))
  have h : rPoint r ∈ ({dPoint d} : Set X) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ hs n _ (fun j hj ↦ hr (mem_iUnion.mpr ⟨n, hj⟩))
  exact hd (congrArg (fun x : X ↦ x.val.1) (mem_singleton_iff.mp h).symm)

end

section

local instance : Setup (ℕ → Bool) :=
  ⟨inferInstance, CompactAbelian.separableSpace_pi_of_injective id injective_id⟩

private theorem large_core : ¬SeparableSpace X :=
  not_separable (by
    change #(ℕ → Bool) = 𝔠
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0])

/-- A nonseparable refinement after deleting two points. -/
public theorem op6277 : HomeomorphismProfile00001011101100101100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, _, hcdh, ha⟩ :=
    refined ((finite_singleton q).insert p).isClosed.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    fun he ↦ h.pair p q hpq (compl_compl _) (hp.mp he), hs, hcdh large_core, ha⟩

/-- A nonseparable refinement after deleting one point. -/
public theorem op6301 : HomeomorphismProfile00001011101110101100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  obtain ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk, hp, hs, _, hcdh, _⟩ :=
    refined isClosed_singleton.isOpen_compl h
  exact ⟨Z, t, h₂, ht, hc, hd, hn, hm, hg, hk,
    hp.mpr (h.one p (compl_compl _)), hs, hcdh large_core⟩

/-- A nonseparable two-point deletion with periodic homeomorphisms. -/
public theorem op6291 : HomeomorphismProfile00001011101101101100000 := by
  obtain ⟨p, q, hpq, _, h⟩ := holes
  exact ⟨↥({p, q}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.pair p q hpq (compl_compl _),
    h.slh, h.cdh.mpr large_core, h.nogroup⟩

/-- A nonseparable one-point deletion with the homeomorphism fixed-point property. -/
public theorem op6309 : HomeomorphismProfile00001011101111101100000 := by
  obtain ⟨p, _, _, h, _⟩ := holes
  exact ⟨↥({p}ᶜ : Set X), inferInstance, h.two, h.periodic, h.noncompact, inferInstance,
    h.disconnected, h.nonmetric, h.uncountable, h.nocog, h.one p (compl_compl _),
    h.slh, h.cdh.mpr large_core⟩

private theorem cdh {Y : Type} [TopologicalSpace Y] (hy : ¬SeparableSpace Y) :
    CountableDenseHomogeneousSpace Y :=
  ⟨fun D _ hc hd _ _ ↦ (hy ⟨D, hc, hd⟩).elim⟩

private theorem sum_cdh (Y : Type) [TopologicalSpace Y] :
    CountableDenseHomogeneousSpace (X ⊕ Y) :=
  cdh fun hs ↦ large_core (separableSpace_sum_iff.mp hs).1

/-- Increasing the size of the core yields a nonseparable group, so countable dense
homogeneity holds vacuously. -/
public theorem op6293 : HomeomorphismProfile00001011101101111100000 :=
  ⟨X, inferInstance, inferInstance, torsion, not_compact, inferInstance, not_connected,
    not_metric, not_countable, not_cog, not_hfpp, inferInstance, cdh large_core, inferInstance⟩

/-- The sum with two isolated points is still nonseparable. -/
public theorem op6586 : HomeomorphismProfile00001000001101101100000 :=
  ⟨X ⊕ Bool, inferInstance, sum_profile Bool (sum_not_hfpp_of_both not_hfpp bool_not_hfpp)
    (sum_cdh Bool)⟩

/-- The sum with one isolated point is still nonseparable. -/
public theorem op6594 : HomeomorphismProfile00001000001111101100000 :=
  ⟨X ⊕ Unit, inferInstance, sum_profile Unit (sum_unit_hfpp crowded) (sum_cdh Unit)⟩

end

/-- The refined punctured group is homogeneous and nonmetrizable but fails countable dense
homogeneity. -/
public theorem op11511 : HomeomorphismObstructionRowMUA11511 := by
  obtain ⟨Z, t, h₂, _, _, hd, _, hm, _, _, hp, _, hn⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, PolishSpaces.bihomogeneous_homogeneous, hp, hn, hd, hm⟩

/-- The refined punctured group is disconnected and homogeneous, and every homeomorphism fixes
a point. -/
public theorem op11521 : HomeomorphismObstructionRowMUA11521 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, hp, _, hn⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, PolishSpaces.bihomogeneous_homogeneous, hp, hn, hdis⟩

/-- Deleting a point forces fixed points while preserving periodicity and transitivity. -/
public theorem op11525 : HomeomorphismObstructionRowMUA11525 := by
  obtain ⟨Z, t, h₂, ht, _, hd, hdis, _, _, _, hp, _, _⟩ := op6296
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  exact ⟨Z, t, inferInstance, ht, PolishSpaces.bihomogeneous_homogeneous, hp, hdis⟩

/-- The nonseparable Boolean group has periodic homeomorphisms and fails the compact-open
condition. -/
public theorem op11540 : HomeomorphismObstructionRowMUA11540 := by
  obtain ⟨Z, t, _, ht, _, hd, _, _, _, hk, _, _, _, ha⟩ := op6293
  exact ⟨Z, t, inferInstance, ht, hk, ha⟩

/-- In the nonseparable Boolean group, countable dense homogeneity holds vacuously. -/
public theorem op11541 : HomeomorphismObstructionRowMUA11541 := by
  obtain ⟨Z, t, _, ht, _, hd, _, hm, _, _, _, _, hn, ha⟩ := op6293
  exact ⟨Z, t, inferInstance, ht, hn, ha, hm⟩

/-- Removing two points from the separable group rules out a compatible group law. -/
public theorem op11542 : HomeomorphismObstructionRowMUA11542 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, _, _, hn, ha⟩ := op6286
  exact ⟨Z, t, inferInstance, h₂, hn, ha, hdis⟩

/-- The refined punctured group admits double transitivity without strong local homogeneity. -/
public theorem op11561 : HomeomorphismObstructionRowMUA11561 := by
  obtain ⟨Z, t, h₂, _, _, hd, hdis, _, _, _, hp, hs, _⟩ := op6296
  exact ⟨Z, t, inferInstance, h₂, hp, hs, hdis⟩

end TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup
