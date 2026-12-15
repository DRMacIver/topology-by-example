/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCube
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Data.Nat.Pairing

/-!
# Self-similarity of the Babel cubes

The *normal form* of the Babel cube is the product `∏_{(i, n) : Index × ℕ} Factor i`, in which
every homeomorphism class of nonempty finite spaces occurs countably infinitely often.

* `BabelCube.nonempty_homeomorph_normalForm_of_infinite`: a countable product of nonempty finite
  spaces in which every class occurs infinitely often is homeomorphic to the normal form;
* `BabelCube.nonempty_homeomorph_tail`: the product of the factors outside a finite set of
  classes is homeomorphic to the normal form, and so is the Babel cube itself;
* `BabelCube.nonempty_homeomorph_prod`, `BabelCube.nonempty_homeomorph_pi_nat`: the Babel cube
  absorbs countable products of nonempty finite spaces, and is homeomorphic to its countable
  power;
* `BabelCube.exists_open_homeomorph`: the Babel cube has a basis of open sets homeomorphic to it;
* `BabelCube.nonempty_homeomorph_of_isCompact_isOpen`: every nonempty compact open subset of the
  Babel cube is homeomorphic to it.

The same holds for the connected Babel cube, with connected finite spaces throughout.

The key step for the tails is that, for each pair `p = (i, n)`, the class of
`Factor i × Indiscrete (q - 1)` for a suitable prime `q = q p` lies outside the finite set, and
these classes are pairwise different: their cardinalities `|Factor i| * q` are, by primality,
when each `q p` exceeds the cardinality of `Factor i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

universe u

namespace TopologyByExample

namespace BabelCube

/-! ### Homeomorphisms of products -/

section Homeomorphs

/-- A product of binary products is the binary product of the products. -/
def piProdHomeomorph {P : Type*} (A B : P → Type*) [∀ p, TopologicalSpace (A p)]
    [∀ p, TopologicalSpace (B p)] : (∀ p, A p × B p) ≃ₜ (∀ p, A p) × ∀ p, B p where
  toFun f := (fun p ↦ (f p).1, fun p ↦ (f p).2)
  invFun g p := (g.1 p, g.2 p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Currying of products: a product of products is a product over pairs of indices. -/
def piCurryHomeomorph {M P : Type*} (G : P → Type*) [∀ p, TopologicalSpace (G p)] :
    (M → ∀ p, G p) ≃ₜ ∀ q : M × P, G q.2 where
  toFun f q := f q.1 q.2
  invFun g m p := g (m, p)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun q ↦ (continuous_apply q.2).comp (continuous_apply q.1)
  continuous_invFun := continuous_pi fun m ↦ continuous_pi fun p ↦ continuous_apply (m, p)

/-- The topologies on the factors of a family indexed by a sum, given by two families. -/
@[instance_reducible]
def sumElimTopology {S T : Type*} {A : S → Type u} {B : T → Type u} [∀ s, TopologicalSpace (A s)]
    [∀ t, TopologicalSpace (B t)] : ∀ x, TopologicalSpace (Sum.elim A B x)
  | .inl s => inferInstanceAs (TopologicalSpace (A s))
  | .inr t => inferInstanceAs (TopologicalSpace (B t))

attribute [local instance] sumElimTopology

end Homeomorphs

/-! ### Normal forms for an abstract family of classes -/

section Generic

attribute [local instance] sumElimTopology

variable {ι : Type} {F : ι → Type} [∀ i, TopologicalSpace (F i)]

/-- A product in which each factor is homeomorphic to `F (c k)` and every fibre of `c` is
infinite is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_of_fibre {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (c : K → ι) (hc : ∀ k, Nonempty (Y k ≃ₜ F (c k)))
    (hinf : ∀ i, {k | c k = i}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  have e1 : ∀ i, {k // c k = i} ≃ ℕ := fun i ↦
    have : Infinite {k // c k = i} := (hinf i).to_subtype
    (nonempty_denumerable {k // c k = i}).some.eqv
  let e : K ≃ ι × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd ι ℕ))
  exact ⟨Homeomorph.piCongr e fun k ↦ (hc k).some⟩

/-- A countable product in which every factor is homeomorphic to some `F i` and every class
occurs infinitely often is homeomorphic to `∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type}
    [Countable K] (Y : K → Type) [∀ k, TopologicalSpace (Y k)]
    (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) (h : ∀ i, {k | Nonempty (Y k ≃ₜ F i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  choose c hc using hex
  exact nonempty_homeomorph_pi_prod_of_fibre Y c hc fun i ↦
    (h i).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

/-- `∏_{(i, n)} F i` absorbs a countable product of spaces each homeomorphic to some `F i`. -/
theorem nonempty_homeomorph_pi_prod_prod [Countable ι]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j) {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] (hex : ∀ k, ∃ i, Nonempty (Y k ≃ₜ F i)) :
    Nonempty (((∀ p : ι × ℕ, F p.1) × ∀ k, Y k) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod huniq (Sum.elim (fun p : ι × ℕ ↦ F p.1) Y)
    (by
      rintro (p | k)
      · exact ⟨p.1, ⟨.refl _⟩⟩
      · exact hex k)
    fun i ↦ Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ Sum.inl (i, n))
      (fun m n h ↦ by simpa using h) fun n ↦ ⟨Homeomorph.refl (F i)⟩
  exact ⟨(Homeomorph.sumPiEquivProdPi _ _ _).symm.trans f⟩

/-- For a finite set `E` of classes there is an injective assignment `p ↦ φ p` of classes outside
`E` such that `F (φ p)` is homeomorphic to `F p.1 × Indiscrete (n p)`. -/
theorem exists_injective_prod_indiscrete [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Indiscrete n)) (E : Finset ι) :
    ∃ φ : ι × ℕ → ι, Injective φ ∧ (∀ p, φ p ∉ E) ∧
      ∃ n : ι × ℕ → ℕ, ∀ p, Nonempty (F (φ p) ≃ₜ F p.1 × Indiscrete (n p)) := by
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (ι × ℕ)
  let s : ι × ℕ → ℕ := fun p ↦ Nat.card (F p.1)
  let M : ℕ := E.sup fun e ↦ Nat.card (F e)
  let q : ι × ℕ → ℕ := fun p ↦ Nat.nth Nat.Prime (Nat.pair (enc p) (s p) + M)
  have hq : ∀ p, (q p).Prime := fun p ↦ Nat.prime_nth_prime _
  have hqs : ∀ p, s p < q p ∧ M < q p := fun p ↦ by
    have := Nat.add_two_le_nth_prime (Nat.pair (enc p) (s p) + M)
    have := Nat.right_le_pair (enc p) (s p)
    simp only [q]
    constructor <;> omega
  have hqinj : Injective q := fun p p' h ↦ henc
    (Nat.pair_eq_pair.1 (Nat.add_right_cancel (Nat.nth_injective Nat.infinite_setOfPred_prime h))).1
  have hspos : ∀ p, 0 < s p := fun p ↦ Nat.card_pos
  choose φ hφ using fun p : ι × ℕ ↦ hmul p.1 (q p - 1)
  have hcard : ∀ p, Nat.card (F (φ p)) = s p * q p := fun p ↦ by
    rw [Nat.card_congr (hφ p).some.toEquiv, Nat.card_prod, card_indiscrete]
    have := (hq p).two_le
    congr 1
    omega
  refine ⟨φ, fun p p' h ↦ ?_, fun p hp ↦ ?_, _, hφ⟩
  · by_contra hne
    have hqne : q p ≠ q p' := hqinj.ne hne
    have heq : s p * q p = s p' * q p' := by rw [← hcard, ← hcard, h]
    have h1 : q p ∣ s p' := ((hq p).dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p) (hq p')).1 hd)
    have h2 : q p' ∣ s p := ((hq p').dvd_mul.1 (heq ▸ dvd_mul_left _ _)).resolve_right
      fun hd ↦ hqne ((Nat.prime_dvd_prime_iff_eq (hq p') (hq p)).1 hd).symm
    have := Nat.le_of_dvd (hspos p') h1
    have := Nat.le_of_dvd (hspos p) h2
    have := (hqs p).1
    have := (hqs p').1
    omega
  · have hle : Nat.card (F (φ p)) ≤ M := Finset.le_sup (f := fun e ↦ Nat.card (F e)) hp
    rw [hcard] at hle
    have := Nat.le_mul_of_pos_left (q p) (hspos p)
    have := (hqs p).2
    omega

/-- The product of the factors outside a finite set of classes is homeomorphic to
`∏_{(i, n)} F i`. -/
theorem nonempty_homeomorph_pi_prod_tail [Countable ι] [∀ i, Finite (F i)] [∀ i, Nonempty (F i)]
    (huniq : ∀ i j, Nonempty (F i ≃ₜ F j) → i = j)
    (hmul : ∀ (i : ι) (n : ℕ), ∃ j, Nonempty (F j ≃ₜ F i × Indiscrete n))
    (hind : ∀ n, ∃ i, Nonempty (Indiscrete n ≃ₜ F i)) (E : Finset ι) :
    Nonempty ((∀ i : {i : ι // i ∉ E}, F i.val) ≃ₜ ∀ p : ι × ℕ, F p.1) := by
  classical
  obtain ⟨φ, hinj, hE, n, hφ⟩ := exists_injective_prod_indiscrete hmul E
  let φ' : ι × ℕ → {i : ι // i ∉ E} := fun p ↦ ⟨φ p, hE p⟩
  have hinj' : Injective φ' := fun p p' h ↦ hinj (congrArg Subtype.val h)
  let R : Type := {j : {i : ι // i ∉ E} // j ∉ range φ'}
  let h1 := Homeomorph.piEquivPiSubtypeProd (fun j ↦ j ∈ range φ')
    (fun j : {i : ι // i ∉ E} ↦ F j.val)
  let h2 : (∀ j : {j : {i : ι // i ∉ E} // j ∈ range φ'}, F j.val.val) ≃ₜ ∀ p, F (φ p) :=
    (Homeomorph.piCongrLeft (Y := fun j : {j : {i : ι // i ∉ E} // j ∈ range φ'} ↦ F j.val.val)
      (Equiv.ofInjective φ' hinj')).symm
  let h3 : (∀ p, F (φ p)) ≃ₜ (∀ p : ι × ℕ, F p.1) × ∀ p, Indiscrete (n p) :=
    (Homeomorph.piCongrRight fun p ↦ (hφ p).some).trans (piProdHomeomorph _ _)
  obtain ⟨f⟩ := nonempty_homeomorph_pi_prod_prod huniq
    (Sum.elim (fun p : ι × ℕ ↦ Indiscrete (n p)) (fun j : R ↦ F j.val.val)) (by
      rintro (p | j)
      · exact hind (n p)
      · exact ⟨j.val.val, ⟨.refl _⟩⟩)
  exact ⟨h1.trans ((h2.trans h3).prodCongr (.refl _) |>.trans <| (Homeomorph.prodAssoc _ _ _).trans
    <| ((Homeomorph.refl _).prodCongr (Homeomorph.sumPiEquivProdPi _ _ _).symm).trans f)⟩

end Generic

/-! ### The Babel cube -/

/-- Different classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : Index} (h : Nonempty (Factor i ≃ₜ Factor j)) : i = j := by
  rw [← Quotient.out_eq i, ← Quotient.out_eq j]
  exact Quotient.sound h

/-- The product of a factor with an indiscrete space is homeomorphic to a factor. -/
theorem exists_homeomorph_prod_indiscrete (i : Index) (n : ℕ) :
    ∃ j, Nonempty (Factor j ≃ₜ Factor i × Indiscrete n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i × Indiscrete n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the Babel cube: every class occurs countably infinitely often. -/
def NormalForm : Type := ∀ p : Index × ℕ, Factor p.1

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty finite spaces in which every homeomorphism class occurs
infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)]
    (h : ∀ i : Index, {k | Nonempty (Y k ≃ₜ Factor i)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the factors outside a finite set of classes is homeomorphic to the normal
form. -/
theorem nonempty_homeomorph_tail (E : Finset Index) :
    Nonempty ((∀ i : {i : Index // i ∉ E}, Factor i.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_indiscrete
    (fun n ↦ exists_homeomorph (Indiscrete n)) E

/-- The Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (BabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := Factor)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty finite spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The Babel cube absorbs a countable product of nonempty finite spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, Nonempty (Y k)] :
    Nonempty ((BabelCube × ∀ k, Y k) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The Babel cube absorbs a nonempty finite space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [Finite A] [Nonempty A] :
    Nonempty ((BabelCube × A) ≃ₜ BabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat : Nonempty ((ℕ → BabelCube) ≃ₜ BabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (Index × ℕ) ↦ Factor q.2.1) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : Index × ℕ ↦ Factor p.1)).trans (f.trans e.symm))⟩

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Different connected classes have non-homeomorphic factors. -/
theorem eq_of_homeomorph {i j : ConnectedIndex} (h : Nonempty (Factor i.val ≃ₜ Factor j.val)) :
    i = j :=
  Subtype.ext (BabelCube.eq_of_homeomorph h)

/-- Every nonempty connected finite space is homeomorphic to a connected factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [Finite Y] [ConnectedSpace Y] :
    ∃ i : ConnectedIndex, Nonempty (Y ≃ₜ Factor i.val) := by
  obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph Y
  exact ⟨⟨i, connectedSpace_of_homeomorph e⟩, ⟨e⟩⟩

/-- The product of a connected factor with an indiscrete space is homeomorphic to a connected
factor. -/
theorem exists_homeomorph_prod_indiscrete (i : ConnectedIndex) (n : ℕ) :
    ∃ j : ConnectedIndex, Nonempty (Factor j.val ≃ₜ Factor i.val × Indiscrete n) := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Factor i.val × Indiscrete n)
  exact ⟨j, ⟨e.symm⟩⟩

/-- The normal form of the connected Babel cube: every connected class occurs countably
infinitely often. -/
def NormalForm : Type := ∀ p : ConnectedIndex × ℕ, Factor p.1.val

instance : TopologicalSpace NormalForm := Pi.topologicalSpace

/-- A countable product of nonempty connected finite spaces in which every connected class occurs
infinitely often is homeomorphic to the normal form. -/
theorem nonempty_homeomorph_normalForm_of_infinite {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, ConnectedSpace (Y k)]
    (h : ∀ i : ConnectedIndex, {k | Nonempty (Y k ≃ₜ Factor i.val)}.Infinite) :
    Nonempty ((∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y (fun k ↦ exists_homeomorph (Y k)) h

/-- The product of the connected factors outside a finite set of classes is homeomorphic to the
normal form. -/
theorem nonempty_homeomorph_tail (E : Finset ConnectedIndex) :
    Nonempty ((∀ i : {i : ConnectedIndex // i ∉ E}, Factor i.val.val) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_tail (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) exists_homeomorph_prod_indiscrete
    (fun n ↦ exists_homeomorph (Indiscrete n)) E

/-- The connected Babel cube is homeomorphic to its normal form. -/
theorem nonempty_homeomorph_normalForm : Nonempty (ConnectedBabelCube ≃ₜ NormalForm) := by
  obtain ⟨f⟩ := nonempty_homeomorph_tail ∅
  exact ⟨(Homeomorph.piCongrLeft (Y := fun i : ConnectedIndex ↦ Factor i.val)
    (Equiv.subtypeUnivEquiv fun i ↦ Finset.notMem_empty i)).symm.trans f⟩

/-- The normal form absorbs a countable product of nonempty connected finite spaces. -/
theorem nonempty_homeomorph_normalForm_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((NormalForm × ∀ k, Y k) ≃ₜ NormalForm) :=
  nonempty_homeomorph_pi_prod_prod (F := fun i : ConnectedIndex ↦ Factor i.val)
    (fun _ _ ↦ eq_of_homeomorph) Y fun k ↦ exists_homeomorph (Y k)

/-- The connected Babel cube absorbs a countable product of nonempty connected finite spaces. -/
theorem nonempty_homeomorph_prod {K : Type} [Countable K] (Y : K → Type)
    [∀ k, TopologicalSpace (Y k)] [∀ k, Finite (Y k)] [∀ k, ConnectedSpace (Y k)] :
    Nonempty ((ConnectedBabelCube × ∀ k, Y k) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_prod Y
  exact ⟨(e.prodCongr (.refl _)).trans (f.trans e.symm)⟩

/-- The connected Babel cube absorbs a nonempty connected finite space. -/
theorem nonempty_homeomorph_prod_finite (A : Type) [TopologicalSpace A] [Finite A]
    [ConnectedSpace A] : Nonempty ((ConnectedBabelCube × A) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨f⟩ := nonempty_homeomorph_prod fun _ : Unit ↦ A
  exact ⟨((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit A).symm).trans f⟩

/-- The connected Babel cube is homeomorphic to its countable power. -/
theorem nonempty_homeomorph_pi_nat :
    Nonempty ((ℕ → ConnectedBabelCube) ≃ₜ ConnectedBabelCube) := by
  obtain ⟨e⟩ := nonempty_homeomorph_normalForm
  obtain ⟨f⟩ := nonempty_homeomorph_normalForm_of_infinite
    (fun q : ℕ × (ConnectedIndex × ℕ) ↦ Factor q.2.1.val) fun i ↦
      Set.infinite_of_injective_forall_mem (f := fun m : ℕ ↦ (m, (i, 0)))
        (fun m m' h ↦ by simpa using h) fun m ↦ ⟨Homeomorph.refl (Factor i.val)⟩
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    ((piCurryHomeomorph (fun p : ConnectedIndex × ℕ ↦ Factor p.1.val)).trans (f.trans e.symm))⟩

end ConnectedBabelCube

end TopologyByExample
