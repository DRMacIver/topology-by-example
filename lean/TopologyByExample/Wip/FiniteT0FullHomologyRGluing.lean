/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyRChains

/-!
# Order chains compute singular homology with coefficients in any commutative ring

For a finite partial order `P` with the upper-set topology and a commutative ring `R`, the
comparison chain map `OrderHomologyR.comparison R P` from the chain complex of the order complex
of `P` with coefficients in `R` to the singular chain complex of `P` with coefficients in `R` is a
quasi-isomorphism (`OrderHomologyR.quasiIso_comparison`). Hence the singular homology of a finite
T₀ space with coefficients in `R` (in particular integral homology) is the simplicial homology of
the order complex of its specialization order (`OrderHomologyR.homologyIsoSingularHomology`).

The proof is the rational one of `TopologyByExample.Slices.FiniteT0.HomologyGluing`, with the
coefficients made general. It is modelled on McCord's local-to-global proof of his Theorem 2
(*Singular homology groups and homotopy groups of finite topological spaces*, Duke Math. J. 33
(1966), 465–474), which glues over the basis-like cover by minimal open sets using his Theorem 6;
here the gluing is done on chains with Mayer–Vietoris sequences instead. The base case
is a cone: if some point `a` is comparable to every point, adding `a` to the chains not containing
it, with the sign `(-1) ^ #{y ∈ s | y < a}`, is a contracting homotopy of the augmented complex
(`OrderHomologyR.orderComplexAcyclic_of_comparable`). The gluing step is the Mayer–Vietoris
sequence of order complexes for two subsets such that every chain lies in one of them
(`OrderHomologyR.orderMVShortExact`), which holds for arbitrary subsets, open or not.

## Main results

* `OrderHomologyR.orderComplexAcyclic_of_comparable`: the order complex of a partial order with a
  point comparable to every point is acyclic over any ring.
* `OrderHomologyR.orderMVShortExact`: the Mayer–Vietoris sequence of order complexes.
* `OrderHomologyR.quasiIso_comparison`: the comparison is a quasi-isomorphism.
* `OrderHomologyR.homologyIsoSingularHomology`: `Hₙ` of the order complex with coefficients in
  `R` is `Hₙ(P; R)`; `OrderHomologyR.intHomologyIsoSingularHomology` is the integral case.
* `OrderHomologyR.quasiIso_comparison_rat`: the rational statement, recovered as a special case.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomology (inclSub inclInterLeft inclInterRight inclInterLeft_trans inclInterRight_trans
  continuous_orderEmbedding isSmallSimplex_simplex subtypeWithin simplex comp_simplex)

variable (R : Type) [CommRing R]

/-! ### Cones -/

section Cone

variable {α : Type u} [PartialOrder α]

theorem sign_mul_self (s : Finset α) (x : α) : sign R s x * sign R s x = 1 := by
  unfold sign
  rw [← mul_pow, neg_one_mul, neg_neg, one_pow]

open Classical in
theorem sign_insert_self (a : α) (s : Finset α) : sign R (insert a s) a = sign R s a := by
  classical
  unfold sign
  rw [Finset.filter_insert, ite_eq_right (lt_irrefl a)]

open Classical in
theorem sign_insert_of_notMem {a : α} {s : Finset α} (has : a ∉ s) (x : α) :
    sign R (insert a s) x = if a < x then -sign R s x else sign R s x := by
  have h := sign_erase R (Finset.mem_insert_self a s) (y := x)
  rw [Finset.erase_insert has] at h
  split_ifs at h ⊢ with hax
  · rw [h, neg_neg]
  · exact h.symm

open Classical in
/-- The cone construction on chains with apex `a`: add `a`, with the sign
`(-1) ^ #{y ∈ s | y < a}`, to each chain `s` not containing it, and send the other chains to
`0`. -/
def coneHom (a : α) (k : ℕ) : ChainSpace R α k →ₗ[R] ChainSpace R α (k + 1) :=
  Finsupp.linearCombination R fun s ↦
    if a ∈ s.carrier then 0 else sign R s.carrier a • vec R (k + 1) (insert a s.carrier)

open Classical in
theorem coneHom_vec {a : α} {k : ℕ} {t : Finset α} (ht : IsChain (· ≤ ·) (t : Set α))
    (hk : t.card = k) :
    coneHom R a k (vec R k t) = if a ∈ t then 0 else sign R t a • vec R (k + 1) (insert a t) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, coneHom,
    Finsupp.linearCombination_single, one_smul]

open Classical in
theorem coneHom_single {a : α} {k : ℕ} (s : Chain α k) :
    coneHom R a k (Finsupp.single s 1) =
      if a ∈ s.carrier then 0 else sign R s.carrier a • vec R (k + 1) (insert a s.carrier) := by
  rw [← vec_eq_single, coneHom_vec R s.isChain s.card_eq]

open Classical in
theorem isChain_insert_of_comparable {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) : IsChain (· ≤ ·) ((insert a t : Finset α) : Set α) := by
  rw [Finset.coe_insert]
  exact ht.insert fun b _ _ ↦ ha b

theorem coneHom_homotopy_zero (a : α) : boundary R α 0 ∘ₗ coneHom R a 0 = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.id_apply]
  have hs : s.carrier = ∅ := Finset.card_eq_zero.mp s.card_eq
  have h1 : sign R (∅ : Finset α) a = 1 := by simp [sign]
  have h2 : sign R ({a} : Finset α) a = 1 := by rw [← Finset.insert_empty, sign_insert_self, h1]
  rw [coneHom_single, hs, ite_eq_right (Finset.notMem_empty a), Finset.insert_empty, map_smul,
    boundary_vec R (by simp) (by simp), Finset.sum_singleton, Finset.erase_singleton, h1, h2,
    one_smul, one_smul, ← hs, vec_eq_single]

theorem coneHom_homotopy_succ {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) (k : ℕ) :
    boundary R α (k + 1) ∘ₗ coneHom R a (k + 1) + coneHom R a k ∘ₗ boundary R α k =
      LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
    LinearMap.id_apply]
  have hface (x : α) (hx : x ∈ s.carrier) : IsChain (· ≤ ·) ((s.carrier.erase x : Finset α) :
      Set α) := s.isChain.mono (by simp)
  have hcard (x : α) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel]
  by_cases has : a ∈ s.carrier
  · rw [coneHom_single, ite_eq_left has, map_zero, zero_add, boundary_single, map_sum,
      Finset.sum_eq_single_of_mem a has fun x hx hxa ↦ ?_]
    · rw [map_smul, coneHom_vec R (hface a has) (hcard a has),
        ite_eq_right (Finset.notMem_erase a _), Finset.insert_erase has, smul_smul,
        sign_erase R has, ite_eq_right (lt_irrefl a), sign_mul_self, one_smul, vec_eq_single]
    · rw [map_smul, coneHom_vec R (hface x hx) (hcard x hx),
        ite_eq_left (Finset.mem_erase.mpr ⟨Ne.symm hxa, has⟩), smul_zero]
  · have hcardi : (insert a s.carrier).card = k + 1 + 1 := by
      rw [Finset.card_insert_of_notMem has, s.card_eq]
    rw [coneHom_single, ite_eq_right has, map_smul,
      boundary_vec R (isChain_insert_of_comparable ha s.isChain) hcardi,
      Finset.sum_insert has, sign_insert_self, Finset.erase_insert has, boundary_single, map_sum,
      smul_add, smul_smul, sign_mul_self, one_smul, vec_eq_single, Finset.smul_sum, add_assoc,
      add_eq_left, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun x hx ↦ ?_
    have hxa : x ≠ a := fun h ↦ has (h ▸ hx)
    have hc : sign R s.carrier a * sign R (insert a s.carrier) x +
        sign R s.carrier x * sign R (s.carrier.erase x) a = 0 := by
      rw [sign_insert_of_notMem R has, sign_erase R hx]
      rcases ha x with h | h
      · have hlt : a < x := lt_of_le_of_ne h (Ne.symm hxa)
        rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt)]
        ring
      · have hlt : x < a := lt_of_le_of_ne h hxa
        rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt]
        ring
    rw [map_smul, coneHom_vec R (hface x hx) (hcard x hx),
      ite_eq_right fun h ↦ has (Finset.mem_of_mem_erase h), Finset.erase_insert_of_ne
      (Ne.symm hxa), smul_smul, smul_smul, ← add_smul, hc, zero_smul]

/-- **A cone is acyclic.** If some point of a partial order is comparable to every point, the
order complex is acyclic over any ring. -/
theorem orderComplexAcyclic_of_comparable {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) :
    OrderComplexAcyclic R α :=
  .of_homotopy R (coneHom R a) (coneHom_homotopy_zero R a) (coneHom_homotopy_succ R ha)

/-- The order complex of a partial order with a least element is acyclic over any ring. -/
theorem orderComplexAcyclic_of_bot {a : α} (ha : ∀ x, a ≤ x) : OrderComplexAcyclic R α :=
  orderComplexAcyclic_of_comparable R fun x ↦ Or.inl (ha x)

/-- The order complex of a partial order with a greatest element is acyclic over any ring. -/
theorem orderComplexAcyclic_of_top {a : α} (ha : ∀ x, x ≤ a) : OrderComplexAcyclic R α :=
  orderComplexAcyclic_of_comparable R fun x ↦ Or.inr (ha x)

end Cone

/-! ### Degree zero and exactness -/

section DegreeZero

variable {P : Type u} [PartialOrder P]

/-- A chain map of `ℕ`-indexed complexes of `R`-modules is an isomorphism on `H₀` when every
`0`-chain of the target is the image of a `0`-chain up to a boundary, and a `0`-chain whose image
is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_surjective_mod_range {K L : ChainComplex (ModuleCat.{u} R) ℕ}
    (φ : K ⟶ L) (hsurj : ∀ y, ∃ x, y - φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom)
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 := by
  have hp (M : ChainComplex (ModuleCat.{u} R) ℕ) (x : M.X 0) :
      M.pOpcycles 0 x = 0 ↔ x ∈ LinearMap.range (M.d 1 0).hom := by
    have h := (M.sc 0).moduleCat_pOpcycles_eq_zero_iff x
    have hprev : (ComplexShape.down ℕ).prev 0 = 1 := by simp
    change _ ↔ x ∈ LinearMap.range (M.d ((ComplexShape.down ℕ).prev 0) 0).hom at h
    rwa [hprev] at h
  have hcomm (x : K.X 0) : HomologicalComplex.opcyclesMap φ 0 (K.pOpcycles 0 x) =
      L.pOpcycles 0 (φ.f 0 x) := by
    have := HomologicalComplex.p_opcyclesMap φ 0
    exact congr($this x)
  have hsurjK : Function.Surjective (K.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hsurjL : Function.Surjective (L.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hmono : Mono (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.mono_iff_injective, injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, rfl⟩ := hsurjK z
    rw [hcomm, hp] at hz
    exact (hp K x).mpr (hrange x hz)
  have hepi : Epi (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.epi_iff_surjective]
    intro z
    obtain ⟨y, rfl⟩ := hsurjL z
    obtain ⟨x, hx⟩ := hsurj y
    refine ⟨K.pOpcycles 0 x, ?_⟩
    rw [hcomm]
    have := (hp L _).mpr hx
    rw [map_sub, sub_eq_zero] at this
    exact this.symm
  have hiso : IsIso (HomologicalComplex.opcyclesMap φ 0) := isIso_of_mono_of_epi _
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := ChainComplex.isoHomologyι₀_inv_naturality φ
  have heq : HomologicalComplex.homologyMap φ 0 = K.isoHomologyι₀.hom ≫
      HomologicalComplex.opcyclesMap φ 0 ≫ L.isoHomologyι₀.inv := by
    rw [← h, Iso.hom_inv_id_assoc]
  rw [heq]
  infer_instance

/-- A chain map is an isomorphism on `H₀` when it is bijective in degree `0` and a `0`-chain whose
image is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_bijective {K L : ChainComplex (ModuleCat.{u} R) ℕ} (φ : K ⟶ L)
    (hbij : Function.Bijective (φ.f 0))
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 :=
  quasiIsoAt_zero_of_surjective_mod_range R φ (fun y ↦ by
    obtain ⟨x, rfl⟩ := hbij.2 y
    exact ⟨x, by rw [sub_self]; exact zero_mem _⟩) hrange

theorem exactAt_orderChainComplex_succ (h : OrderComplexAcyclic R P) (m : ℕ) :
    (orderChainComplex R P).ExactAt (m + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range]
  change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom
  rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
  exact h.ker_le_range (m + 1)

/-- Conversely, exactness of the non-augmented complex in degree `m + 1` gives exactness of the
augmented complex there. -/
theorem ker_le_range_of_exactAt {m : ℕ} (h : (orderChainComplex R P).ExactAt (m + 1)) :
    LinearMap.ker (boundary R P (m + 1)) ≤ LinearMap.range (boundary R P (m + 2)) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range] at h
  change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom at h
  rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom] at h

theorem exactAt_of_subsingleton {K : ChainComplex (ModuleCat.{u} R) ℕ} (n : ℕ)
    (h : Subsingleton (K.X n)) : K.ExactAt n := by
  rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff]
  intro x _
  exact ⟨0, h.elim _ _⟩

theorem augmentation_concreteBoundary_zero {X : Type u} [TopologicalSpace X]
    (c : ConcreteChain R X 1) : augmentation R _ (concreteBoundary R X 0 c) = 0 := by
  have : augmentation R _ ∘ₗ concreteBoundary R X 0 = 0 := by
    refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
    simp [concreteBoundary_single, augmentation_single, Fin.sum_univ_two]
  exact congr($this c)

theorem exactAt_concreteSingularChainComplex {X : Type u} [TopologicalSpace X] (n : ℕ)
    (h : Subsingleton (SingularHomology R X n)) :
    (concreteSingularChainComplex R X).ExactAt n := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology]
  exact (ModuleCat.isZero_of_subsingleton _).of_iso (singularHomologyIsoConcrete R X n).symm

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem augmentation_compareChain_zero (x : ChainSpace R P 1) :
    augmentation R _ (compareChain R P 0 x) = augmentation R _ x := by
  have : augmentation R _ ∘ₗ compareChain R P 0 = augmentation R _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp [compareChain_single, augmentation_single]
  exact congr($this x)

/-- **Base case.** For a partial order with a least element, carrying the upper-set topology, the
comparison map from order chains to singular chains is a quasi-isomorphism. -/
theorem quasiIso_comparison_of_bot {a : P} (ha : ∀ x, a ≤ x) : QuasiIso (comparison R P) := by
  have hacyc := orderComplexAcyclic_of_bot R ha
  have : ContractibleSpace P := FinitePoset.contractibleSpace_of_forall_specializes a fun x ↦
    Topology.IsUpperSet.specializes_iff_le.mpr (ha x)
  rw [quasiIso_iff]
  rintro (_ | m)
  · refine quasiIsoAt_zero_of_bijective R _ ?_ fun x hx ↦ ?_
    · change Function.Bijective
        (Finsupp.mapDomain simplex : ChainSpace R P 1 → ConcreteChain R P 0)
      exact ⟨Finsupp.mapDomain_injective OrderHomology.simplex_zero_bijective.1,
        Finsupp.mapDomain_surjective OrderHomology.simplex_zero_bijective.2⟩
    · have hd : (concreteSingularChainComplex R P).d 1 0 =
          ModuleCat.ofHom (concreteBoundary R P 0) := concreteSingularChainComplex_d_succ R P 0
      have hd' : (orderChainComplex R P).d 1 0 = ModuleCat.ofHom (boundary R P 1) :=
        orderChainComplex_d R P 0
      rw [hd, ModuleCat.hom_ofHom] at hx
      rw [hd', ModuleCat.hom_ofHom]
      obtain ⟨y, hy⟩ := hx
      have haug : augmentation R _ x = 0 := by
        rw [← augmentation_compareChain_zero]
        change augmentation R _ ((comparison R P).f 0 x) = 0
        rw [← hy]
        exact augmentation_concreteBoundary_zero R y
      refine hacyc.ker_le_range 0 ?_
      rw [LinearMap.mem_ker, boundary_zero_apply, haug, zero_smul]
  · rw [quasiIsoAt_iff_exactAt _ _ (exactAt_orderChainComplex_succ R hacyc m)]
    exact exactAt_concreteSingularChainComplex R _
      (contractible_singularHomology_subsingleton R (by omega))

end DegreeZero

/-! ### The Mayer–Vietoris sequence of order complexes -/

section MayerVietoris

variable {P : Type u} [PartialOrder P] (U V : Set P)

/-- The first map of the Mayer–Vietoris sequence of order complexes, `c ↦ (c, -c)`. -/
def orderMVIn : orderChainComplex R ↥(U ∩ V) ⟶
    prodChainComplex (orderChainComplex R U) (orderChainComplex R V) :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace R (inclInterLeft U V) (n + 1)).prod
      (-mapChainSpace R (inclInterRight U V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ Prod.ext ?_ ?_)
    · change ((orderChainComplex R U).d (n + 1) n).hom _ =
        mapChainSpace R (inclInterLeft U V) (n + 1)
          (((orderChainComplex R _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
      exact boundary_mapChainSpace R (inclInterLeft U V) (n + 1) c
    · change ((orderChainComplex R V).d (n + 1) n).hom (-_) =
        -mapChainSpace R (inclInterRight U V) (n + 1)
          (((orderChainComplex R _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom,
        map_neg]
      exact congrArg Neg.neg (boundary_mapChainSpace R (inclInterRight U V) (n + 1) c)

/-- The second map of the Mayer–Vietoris sequence of order complexes, `(a, b) ↦ a + b`. -/
def orderMVOut : prodChainComplex (orderChainComplex R U) (orderChainComplex R V) ⟶
    orderChainComplex R P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace R (inclSub U) (n + 1)).coprod
      (mapChainSpace R (inclSub V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun ab ↦ ?_)
    change ((orderChainComplex R P).d (n + 1) n).hom (mapChainSpace R (inclSub U) (n + 2) ab.1 +
        mapChainSpace R (inclSub V) (n + 2) ab.2) =
      mapChainSpace R (inclSub U) (n + 1) (((orderChainComplex R U).d (n + 1) n).hom ab.1) +
        mapChainSpace R (inclSub V) (n + 1) (((orderChainComplex R V).d (n + 1) n).hom ab.2)
    rw [orderChainComplex_d, orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, map_add,
      boundary_mapChainSpace R (inclSub U) (n + 1) ab.1,
      boundary_mapChainSpace R (inclSub V) (n + 1) ab.2]

/-- The Mayer–Vietoris short complex of order chain complexes
`0 ⟶ C(U ∩ V) ⟶ C(U) × C(V) ⟶ C(P) ⟶ 0`. -/
abbrev orderMVShortComplex : ShortComplex (ChainComplex (ModuleCat.{u} R) ℕ) where
  X₁ := orderChainComplex R ↥(U ∩ V)
  X₂ := prodChainComplex (orderChainComplex R U) (orderChainComplex R V)
  X₃ := orderChainComplex R P
  f := orderMVIn R U V
  g := orderMVOut R U V
  zero := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change mapChainSpace R (inclSub U) (n + 1) (mapChainSpace R (inclInterLeft U V) (n + 1) c) +
      mapChainSpace R (inclSub V) (n + 1) (-mapChainSpace R (inclInterRight U V) (n + 1) c) = 0
    rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
      mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]

theorem orderMV_f_apply (n : ℕ) (c : ChainSpace R ↥(U ∩ V) (n + 1)) :
    (orderMVShortComplex R U V).f.f n c =
      (mapChainSpace R (inclInterLeft U V) (n + 1) c,
        -mapChainSpace R (inclInterRight U V) (n + 1) c) := rfl

theorem orderMV_g_apply (n : ℕ) (a : ChainSpace R U (n + 1)) (b : ChainSpace R V (n + 1)) :
    (orderMVShortComplex R U V).g.f n (a, b) =
      mapChainSpace R (inclSub U) (n + 1) a + mapChainSpace R (inclSub V) (n + 1) b := rfl

/-- Every chain-module vector of `P` splits as a sum of one supported in `U` and one supported in
`V` when every chain lies in `U` or in `V`. -/
theorem exists_split
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    {k : ℕ} (z : ChainSpace R P k) :
    ∃ a b, mapChainSpace R (inclSub U) k a + mapChainSpace R (inclSub V) k b = z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨0, 0, by simp⟩
  | add z z' hz hz' =>
    obtain ⟨a, b, rfl⟩ := hz
    obtain ⟨a', b', rfl⟩ := hz'
    exact ⟨a + a', b + b', by rw [map_add, map_add]; abel⟩
  | single s r =>
    rcases hcov k s with h | h
    · refine ⟨Finsupp.single (s.restrict U h) r, 0, ?_⟩
      rw [map_zero, add_zero, mapChainSpace_single, Chain.map_restrict]
    · refine ⟨0, Finsupp.single (s.restrict V h) r, ?_⟩
      rw [map_zero, zero_add, mapChainSpace_single, Chain.map_restrict]

/-- If a vector supported in `U` is also supported in `V`, it comes from `U ∩ V`. -/
theorem exists_inter_of_eq {k : ℕ} {a : ChainSpace R U k} {b : ChainSpace R V k}
    (h : mapChainSpace R (inclSub U) k a = mapChainSpace R (inclSub V) k b) :
    ∃ c, mapChainSpace R (inclInterLeft U V) k c = a ∧
      mapChainSpace R (inclInterRight U V) k c = b := by
  classical
  have hz : mapChainSpace R (inclSub U) k a ∈
      LinearMap.range (mapChainSpace R (inclSub (U ∩ V)) k) := by
    rw [mem_range_mapChainSpace_inclSub]
    intro s hs x hx
    refine ⟨mem_range_mapChainSpace_inclSub R |>.mp ⟨a, rfl⟩ s hs x hx, ?_⟩
    rw [h] at hs
    exact mem_range_mapChainSpace_inclSub R |>.mp ⟨b, rfl⟩ s hs x hx
  obtain ⟨c, hc⟩ := hz
  refine ⟨c, mapChainSpace_injective R (inclSub U) k ?_, mapChainSpace_injective R (inclSub V) k ?_⟩
  · rw [← hc, ← LinearMap.comp_apply, mapChainSpace_comp, inclInterLeft_trans]
  · rw [← h, ← hc, ← LinearMap.comp_apply, mapChainSpace_comp, inclInterRight_trans]

/-- The Mayer–Vietoris sequence of order complexes is short exact when every chain lies in `U` or
in `V`. -/
theorem orderMVShortExact
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V)) :
    (orderMVShortComplex R U V).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · rintro ⟨a, b⟩
    change (orderMVShortComplex R U V).g.f n (a, b) = 0 ↔
      (a, b) ∈ Set.range ((orderMVShortComplex R U V).f.f n)
    rw [orderMV_g_apply]
    constructor
    · intro hab
      have h : mapChainSpace R (inclSub U) (n + 1) a =
          mapChainSpace R (inclSub V) (n + 1) (-b) := by
        rw [map_neg]
        exact eq_neg_of_add_eq_zero_left hab
      obtain ⟨c, hc₁, hc₂⟩ := exists_inter_of_eq R U V h
      refine ⟨c, ?_⟩
      rw [orderMV_f_apply, hc₁, hc₂, neg_neg]
    · rintro ⟨c, hc⟩
      have hc' : (mapChainSpace R (inclInterLeft U V) (n + 1) c,
          -mapChainSpace R (inclInterRight U V) (n + 1) c) = (a, b) := hc
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hc'
      rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
        mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]
  · intro c c' h
    have h1 := congrArg Prod.fst h
    change ((orderMVShortComplex R U V).f.f n c).1 =
      ((orderMVShortComplex R U V).f.f n c').1 at h1
    rw [orderMV_f_apply, orderMV_f_apply] at h1
    exact mapChainSpace_injective R _ _ h1
  · intro z
    obtain ⟨a, b, h⟩ := exists_split R U V hcov z
    exact ⟨(a, b), h⟩

end MayerVietoris

/-! ### Comparing the two Mayer–Vietoris sequences -/

section Compare

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
variable (U V : Set P)
variable (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))

/-- In degree `n`, the comparison into `{U, V}`-small singular chains. -/
def smallCompareChain (n : ℕ) : ChainSpace R P (n + 1) →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R fun s ↦ ⟨simplex s, isSmallSimplex_simplex U V hcov s⟩

theorem smallChainIncl_comp_smallCompareChain (n : ℕ) :
    smallChainIncl R U V n ∘ₗ smallCompareChain R U V hcov n = compareChain R P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [smallChainIncl, smallCompareChain, compareChain_single]

/-- The comparison chain map into `{U, V}`-small singular chains. -/
def smallComparison : orderChainComplex R P ⟶ smallSingularChainComplex R U V :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (smallCompareChain R U V hcov n)) fun n ↦ by
    rw [orderChainComplex_d, smallSingularChainComplex_d_succ]
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ smallChainIncl_injective R U V n ?_)
    change smallChainIncl R U V n
        (smallBoundary R U V n (smallCompareChain R U V hcov (n + 1) c)) =
      smallChainIncl R U V n (smallCompareChain R U V hcov n (boundary R P (n + 1) c))
    rw [← LinearMap.comp_apply (smallChainIncl R U V n), smallChainIncl_comp_smallBoundary,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl R U V (n + 1)),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply (smallChainIncl R U V n),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply,
      concreteBoundary_comp_compareChain, LinearMap.comp_apply]

theorem smallComparison_comp_inclusion :
    smallComparison R U V hcov ≫ smallChainInclusion R U V = comparison R P :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (smallChainIncl_comp_smallCompareChain R U V hcov n)

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_f_apply (n : ℕ) (c : ConcreteChain R ↥(U ∩ V) n) :
    (mayerVietorisShortComplex R U V).f.f n c =
      (concreteMapChain R (mvInclUVToU U V) n c, -concreteMapChain R (mvInclUVToV U V) n c) := by
  apply Prod.ext
  · change concreteMapChain R (mvInclUVToU U V) n c - 0 = _
    rw [sub_zero]
  · change 0 - concreteMapChain R (mvInclUVToV U V) n c = _
    rw [zero_sub]

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_g_apply (n : ℕ) (a : ConcreteChain R U n) (b : ConcreteChain R V n) :
    (mayerVietorisShortComplex R U V).g.f n (a, b) =
      smallMapFromU R U V n a + smallMapFromV R U V n b := rfl

/-- The comparison maps the Mayer–Vietoris sequence of order complexes to the singular one. -/
def mvComparison : orderMVShortComplex R U V ⟶ mayerVietorisShortComplex R U V where
  τ₁ := comparison R ↥(U ∩ V)
  τ₂ := McCord.prodChainMap (comparison R U) (comparison R V)
  τ₃ := smallComparison R U V hcov
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (mayerVietorisShortComplex R U V).f.f n (compareChain R _ n c) =
      (McCord.prodChainMap (comparison R U) (comparison R V)).f n
        ((orderMVShortComplex R U V).f.f n c)
    rw [orderMV_f_apply, singularMV_f_apply]
    refine Prod.ext ?_ ?_
    · exact congr($(compareChain_naturality R (inclInterLeft U V)
        (continuous_orderEmbedding _) n) c).symm
    · change -_ = compareChain R V n (-_)
      rw [map_neg]
      exact congr(-$(compareChain_naturality R (inclInterRight U V)
        (continuous_orderEmbedding _) n) c).symm
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext ?_)
    rintro ⟨a, b⟩
    change (mayerVietorisShortComplex R U V).g.f n (compareChain R U n a, compareChain R V n b) =
      smallCompareChain R U V hcov n ((orderMVShortComplex R U V).g.f n (a, b))
    rw [orderMV_g_apply, singularMV_g_apply, map_add]
    symm
    congr 1
    · change (smallCompareChain R U V hcov n ∘ₗ mapChainSpace R (inclSub U) (n + 1)) a =
        (smallMapFromU R U V n ∘ₗ compareChain R U n) a
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromU, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub U) continuous_subtypeVal s).symm
    · change (smallCompareChain R U V hcov n ∘ₗ mapChainSpace R (inclSub V) (n + 1)) b =
        (smallMapFromV R U V n ∘ₗ compareChain R V n) b
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromV, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub V) continuous_subtypeVal s).symm

include hcov in
/-- **Gluing.** If every chain lies in one of two open sets `U` and `V`, and the comparison is a
quasi-isomorphism for `U`, `V` and `U ∩ V`, then it is one for the whole space. -/
theorem quasiIso_comparison_of_cover (hU : IsOpen U) (hV : IsOpen V)
    (hu : QuasiIso (comparison R U)) (hv : QuasiIso (comparison R V))
    (huv : QuasiIso (comparison R ↥(U ∩ V))) : QuasiIso (comparison R P) := by
  have hUV : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases hcov 1 ⟨{x}, by simp, by simp⟩ with h | h
    · exact Or.inl (h x (Finset.mem_singleton_self x))
    · exact Or.inr (h x (Finset.mem_singleton_self x))
  have h3 : QuasiIso (smallComparison R U V hcov) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mvComparison R U V hcov)
      (orderMVShortExact R U V hcov) (mayerVietorisShortExact R U V) huv
      (McCord.prodChainMap_quasiIso _ _)
  have hincl : QuasiIso (smallChainInclusion R U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R hU hV hUV n)
  rw [← smallComparison_comp_inclusion R U V hcov]
  infer_instance

end Compare

/-! ### Transport, the empty case and induction over upper sets -/

section Induction

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The comparison is a quasi-isomorphism for `P` if it is one for an order-isomorphic `Q`. -/
theorem quasiIso_comparison_of_orderIso {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (e : P ≃o Q) (h : QuasiIso (comparison R Q)) :
    QuasiIso (comparison R P) := by
  have hc : Continuous e.toOrderEmbedding := continuous_orderEmbedding _
  have hc' : Continuous e.symm.toOrderEmbedding := continuous_orderEmbedding _
  let he : P ≃ₜ Q := { e.toEquiv with continuous_toFun := hc, continuous_invFun := hc' }
  have hq : QuasiIso (concreteSingularChainMap R ⟨e.toOrderEmbedding, hc⟩) :=
    McCord.quasiIso_concreteSingularChainMap_of_homotopyEquiv R he.toHomotopyEquiv
  have := isIso_orderChainMap_of_orderIso R e
  have : QuasiIso (comparison R P ≫ concreteSingularChainMap R ⟨e.toOrderEmbedding, hc⟩) := by
    rw [comparison_naturality R e.toOrderEmbedding hc]
    infer_instance
  exact quasiIso_of_comp_right (comparison R P) (concreteSingularChainMap R ⟨_, hc⟩)

/-- The comparison is a quasi-isomorphism for the empty partial order. -/
theorem quasiIso_comparison_of_isEmpty [IsEmpty P] : QuasiIso (comparison R P) := by
  rw [quasiIso_iff]
  intro n
  have h1 : Subsingleton ((orderChainComplex R P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)⟩
  have h2 : Subsingleton ((concreteSingularChainComplex R P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun σ ↦ isEmptyElim (σ default)⟩
  rw [quasiIsoAt_iff_exactAt _ _ (exactAt_of_subsingleton R n h1)]
  exact exactAt_of_subsingleton R n h2

variable [Finite P]

/-- The comparison is a quasi-isomorphism on every upper set. -/
theorem quasiIso_comparison_upperSet (W : Set P) (hW : IsUpperSet W) :
    QuasiIso (comparison R W) := by
  classical
  induction W using (measure (Set.ncard : Set P → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      by_cases h_eq : W = Ici a
      · subst h_eq
        exact quasiIso_comparison_of_bot R (a := ⟨a, le_rfl⟩) fun x ↦ x.property
      let B : Set P := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : Ici a ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : Ici a ∩ B ⊂ W := (inter_subset_right : Ici a ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' Ici a
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        ((IsUpperSet.Ici a).preimage (Subtype.mono_coe _))
      have hB' : IsOpen B' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        (hB.preimage (Subtype.mono_coe _))
      refine quasiIso_comparison_of_cover R A' B' (fun k s ↦ ?_) hA' hB' ?_ ?_ ?_
      · by_cases has : (⟨a, ha.1⟩ : W) ∈ s.carrier
        · left
          intro x hx
          rcases s.isChain.total has hx with h | h
          · exact h
          · change a ≤ x.val
            exact le_of_eq (le_antisymm (show x.val ≤ a from h) (ha.2 x.property h)).symm
        · right
          intro x hx
          refine ⟨x.property, fun hxa ↦ has ?_⟩
          have : x = ⟨a, ha.1⟩ := Subtype.ext hxa
          rwa [← this]
      · exact quasiIso_comparison_of_bot R (a := ⟨⟨a, ha.1⟩, le_rfl⟩) fun x ↦ x.property
      · exact quasiIso_comparison_of_orderIso R (subtypeWithin (A := B) hBW)
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_comparison_of_orderIso R (subtypeWithin (A := Ici a ∩ B) hABW)
          (ih (Ici a ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst he
      exact quasiIso_comparison_of_isEmpty R

variable (P) in
/-- **The order complex computes singular homology with coefficients in any commutative ring.**
For a finite partial order with the upper-set topology, the comparison chain map from order
chains to singular chains with coefficients in `R` is a quasi-isomorphism. -/
theorem quasiIso_comparison : QuasiIso (comparison R P) :=
  quasiIso_comparison_of_orderIso R OrderIso.Set.univ.symm
    (quasiIso_comparison_upperSet R univ isUpperSet_univ)

variable (P) in
/-- The homology of the order complex of a finite partial order with coefficients in `R` is the
singular homology of its upper-set topology with coefficients in `R`. -/
def homologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex R P).homology n ≅ SingularHomology R P n :=
  have := quasiIso_comparison R P
  isoOfQuasiIsoAt (comparison R P) n ≪≫ (singularHomologyIsoConcrete R P n).symm

variable (P) in
/-- The integral homology of the order complex of a finite partial order is the integral singular
homology of its upper-set topology. -/
def intHomologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex ℤ P).homology n ≅ SingularHomology ℤ P n :=
  homologyIsoSingularHomology ℤ P n

variable (P) in
/-- The rational statement `TopologyByExample.OrderHomology.quasiIso_comparison`, recovered as a
special case. -/
theorem quasiIso_comparison_rat : QuasiIso (OrderHomology.comparison P) :=
  quasiIso_comparison ℚ P

end Induction

end TopologyByExample.OrderHomologyR
