/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyChains
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import Mathlib.Algebra.Homology.HomologySequenceLemmas

/-!
# The comparison map for a finite partial order with a least element

If a partial order `P` has a least element `a`, its order complex is a cone with apex `a`: adding
`a` to chains not containing it is a contracting homotopy of the augmented chain complex
(`FiniteT0.Lefschetz.orderComplexAcyclic_of_bot`). With the upper-set topology `P` is contractible.
Both complexes therefore have the homology of a point, and the comparison chain map of
`TopologyByExample.Slices.FiniteT0.HomologyChains` is a quasi-isomorphism
(`OrderHomology.quasiIso_comparison_of_bot`). In degree `0` this rests on a general criterion,
`OrderHomology.quasiIsoAt_zero_of_bijective`, and on the augmentation, the sum of the coefficients
of a chain, which vanishes on boundaries.

This is the base case of the local-to-global argument of
`TopologyByExample.Slices.FiniteT0.HomologyGluing`, which follows McCord's proof (*Singular homology
groups and homotopy groups of finite topological spaces*, Duke Math. J. 33 (1966), not checked
against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

/-! ### The cone contraction -/

namespace TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

open Classical in
theorem sign_insert_self {a : P} (ha : ∀ x, a ≤ x) (s : Finset P) : sign (insert a s) a = 1 := by
  classical
  rw [sign_eq_rankIn]
  unfold rankIn
  rw [Finset.card_eq_zero.mpr]
  · rfl
  · exact Finset.filter_eq_empty_iff.mpr fun y _ hy ↦ not_le_of_gt hy (ha y)

open Classical in
theorem sign_insert_of_lt {a x : P} {s : Finset P} (has : a ∉ s) (hax : a < x) :
    sign (insert a s) x = -sign s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  unfold rankIn
  rw [Finset.filter_insert, ite_eq_left hax, Finset.card_insert_of_notMem
    (fun h ↦ has (Finset.mem_filter.mp h).1), pow_succ]
  ring

open Classical in
/-- The cone construction on chains: add the point `a` to each chain not containing it, and send
the other chains to `0`. -/
def coneHom (a : P) (k : ℕ) : ChainSpace P k →ₗ[ℚ] ChainSpace P (k + 1) :=
  Finsupp.linearCombination ℚ fun s ↦ if a ∈ s.carrier then 0 else vec (k + 1) (insert a s.carrier)

open Classical in
theorem isChain_insert {a : P} (ha : ∀ x, a ≤ x) {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) : IsChain (· ≤ ·) ((insert a t : Finset P) : Set P) := by
  rw [Finset.coe_insert]
  exact ht.insert fun b _ _ ↦ Or.inl (ha b)

open Classical in
theorem coneHom_vec {a : P} {k : ℕ} {t : Finset P} (ht : IsChain (· ≤ ·) (t : Set P))
    (hk : t.card = k) :
    coneHom a k (vec k t) = if a ∈ t then 0 else vec (k + 1) (insert a t) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain P k).carrier from rfl, vec_eq_single, coneHom,
    Finsupp.linearCombination_single, one_smul]

open Classical in
theorem coneHom_single {a : P} {k : ℕ} (s : Chain P k) :
    coneHom a k (Finsupp.single s 1) =
      if a ∈ s.carrier then 0 else vec (k + 1) (insert a s.carrier) := by
  rw [← vec_eq_single, coneHom_vec s.isChain s.card_eq]

open Classical in
/-- The boundary of the cone on a chain not containing the apex. -/
theorem boundary_vec_insert {a : P} (ha : ∀ x, a ≤ x) {k : ℕ} {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) (hk : t.card = k + 1) (hat : a ∉ t) :
    boundary P (k + 1) (vec (k + 2) (insert a t)) =
      vec (k + 1) t - ∑ x ∈ t, sign t x • vec (k + 1) (insert a (t.erase x)) := by
  classical
  rw [boundary_vec (isChain_insert ha ht) (by rw [Finset.card_insert_of_notMem hat, hk]),
    Finset.sum_insert hat, sign_insert_self ha, one_smul, Finset.erase_insert hat,
    sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  have hxa : a ≠ x := fun h ↦ hat (h ▸ hx)
  rw [sign_insert_of_lt hat (lt_of_le_of_ne (ha x) hxa), Finset.erase_insert_of_ne hxa, neg_smul]

theorem coneHom_homotopy_zero {a : P} (ha : ∀ x, a ≤ x) :
    boundary P 0 ∘ₗ coneHom a 0 = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.id_apply, coneHom_single]
  have hs : s.carrier = ∅ := Finset.card_eq_zero.mp s.card_eq
  rw [hs, ite_eq_right (Finset.notMem_empty a), Finset.insert_empty,
    boundary_vec (by simp) (by simp), Finset.sum_singleton, Finset.erase_singleton,
    show sign ({a} : Finset P) a = 1 from Finset.insert_empty (a := a) ▸ sign_insert_self ha ∅,
    one_smul, ← hs, vec_eq_single]

theorem coneHom_homotopy_succ {a : P} (ha : ∀ x, a ≤ x) (k : ℕ) :
    boundary P (k + 1) ∘ₗ coneHom a (k + 1) + coneHom a k ∘ₗ boundary P k = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
    LinearMap.id_apply, coneHom_single, boundary_single, map_sum, map_smul]
  have hface (x : P) (hx : x ∈ s.carrier) : IsChain (· ≤ ·) ((s.carrier.erase x : Finset P) :
      Set P) := s.isChain.mono (by simp)
  have hcard (x : P) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel]
  by_cases has : a ∈ s.carrier
  · rw [ite_eq_left has, map_zero, zero_add,
      Finset.sum_eq_single_of_mem a has fun x hx hxa ↦ ?_]
    · rw [coneHom_vec (hface a has) (hcard a has), ite_eq_right (Finset.notMem_erase a _),
        Finset.insert_erase has, ← sign_insert_self ha (s.carrier.erase a),
        Finset.insert_erase has, sign_eq_rankIn]
      have : sign s.carrier a = 1 := by
        rw [← Finset.insert_erase has]
        exact sign_insert_self ha _
      rw [← sign_eq_rankIn, this, one_smul, vec_eq_single]
    · rw [coneHom_vec (hface x hx) (hcard x hx),
        ite_eq_left (Finset.mem_erase.mpr ⟨Ne.symm hxa, has⟩), smul_zero]
  · rw [ite_eq_right has, boundary_vec_insert ha s.isChain s.card_eq has, vec_eq_single]
    rw [sub_add_eq_add_sub, add_sub_assoc, add_eq_left, sub_eq_zero]
    refine Finset.sum_congr rfl fun x hx ↦ ?_
    rw [coneHom_vec (hface x hx) (hcard x hx),
      ite_eq_right fun h ↦ has (Finset.mem_of_mem_erase h)]

/-- **A cone is acyclic.** The order complex of a partial order with a least element is
rationally acyclic. -/
theorem orderComplexAcyclic_of_bot {a : P} (ha : ∀ x, a ≤ x) : OrderComplexAcyclic P :=
  .of_homotopy (coneHom a) (coneHom_homotopy_zero ha) (coneHom_homotopy_succ ha)

end TopologyByExample.FiniteT0.Lefschetz

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

/-! ### Degree zero -/

/-- A chain map of `ℕ`-indexed complexes of rational vector spaces is an isomorphism on `H₀` when
it is bijective in degree `0` and a `0`-chain whose image is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_bijective {K L : ChainComplex (ModuleCat.{u} ℚ) ℕ} (φ : K ⟶ L)
    (hbij : Function.Bijective (φ.f 0))
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 := by
  have hp (M : ChainComplex (ModuleCat.{u} ℚ) ℕ) (x : M.X 0) :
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
    obtain ⟨x, rfl⟩ := hbij.2 y
    exact ⟨_, hcomm x⟩
  have hiso : IsIso (HomologicalComplex.opcyclesMap φ 0) := isIso_of_mono_of_epi _
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := ChainComplex.isoHomologyι₀_inv_naturality φ
  have heq : HomologicalComplex.homologyMap φ 0 = K.isoHomologyι₀.hom ≫
      HomologicalComplex.opcyclesMap φ 0 ≫ L.isoHomologyι₀.inv := by
    rw [← h, Iso.hom_inv_id_assoc]
  rw [heq]
  infer_instance

variable (ι : Type*) in
/-- The augmentation of a free vector space: the sum of the coefficients. -/
def augmentation : (ι →₀ ℚ) →ₗ[ℚ] ℚ := Finsupp.linearCombination ℚ fun _ ↦ 1

theorem augmentation_single {ι : Type*} (i : ι) (r : ℚ) :
    augmentation ι (Finsupp.single i r) = r := by
  simp [augmentation]

theorem augmentation_concreteBoundary_zero {X : Type u} [TopologicalSpace X]
    (c : ConcreteChain ℚ X 1) : augmentation _ (concreteBoundary ℚ X 0 c) = 0 := by
  have : augmentation _ ∘ₗ concreteBoundary ℚ X 0 = 0 := by
    refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
    simp [concreteBoundary_single, augmentation_single, Fin.sum_univ_two]
  exact congr($this c)

theorem boundary_zero_single (s : Chain P 1) :
    boundary P 0 (Finsupp.single s 1) = Finsupp.single default 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_one, sign_eq_rankIn, Chain.rank_vertex,
    Fin.val_zero, pow_zero, one_smul,
    show s.carrier.erase (s.vertex 0) = (s.face 0).carrier from rfl, vec_eq_single,
    Subsingleton.elim (s.face 0) default]

theorem boundary_zero_apply (x : ChainSpace P 1) :
    boundary P 0 x = augmentation _ x • Finsupp.single default 1 := by
  have : boundary P 0 = LinearMap.toSpanSingleton ℚ (ChainSpace P 0) (Finsupp.single default 1)
      ∘ₗ augmentation (Chain P 1) := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp [boundary_zero_single, augmentation_single]
  exact congr($this x)

theorem exactAt_orderChainComplex_succ (h : OrderComplexAcyclic P) (m : ℕ) :
    (orderChainComplex P).ExactAt (m + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range]
  change LinearMap.ker ((orderChainComplex P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex P).d (m + 2) (m + 1)).hom
  rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
  exact h.ker_le_range (m + 1)

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem augmentation_compareChain_zero (x : ChainSpace P 1) :
    augmentation _ (compareChain P 0 x) = augmentation _ x := by
  have : augmentation _ ∘ₗ compareChain P 0 = augmentation _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp [compareChain_single, augmentation_single]
  exact congr($this x)

theorem simplex_zero_apply (s : Chain P 1) (t : StdSimplex ℝ (Fin 1)) :
    simplex s t = s.vertex 0 := by
  rw [simplex_apply, Fin.eq_zero (lastIndex t)]

theorem simplex_zero_bijective :
    Function.Bijective (simplex : Chain P (0 + 1) → C(StdSimplex ℝ (Fin (0 + 1)), P)) := by
  constructor
  · intro s s' h
    have hv : s.vertex 0 = s'.vertex 0 := by
      rw [← simplex_zero_apply s default, ← simplex_zero_apply s' default, h]
    obtain ⟨y, hy⟩ := Finset.card_eq_one.mp s.card_eq
    obtain ⟨y', hy'⟩ := Finset.card_eq_one.mp s'.card_eq
    have h1 : s.vertex 0 = y := Finset.mem_singleton.mp (hy ▸ s.vertex_mem 0)
    have h2 : s'.vertex 0 = y' := Finset.mem_singleton.mp (hy' ▸ s'.vertex_mem 0)
    exact Chain.ext (by rw [hy, hy', ← h1, ← h2, hv])
  · intro σ
    let s : Chain P (0 + 1) := ⟨{σ default}, by simp, by simp⟩
    refine ⟨s, ContinuousMap.ext fun t ↦ ?_⟩
    rw [simplex_zero_apply, Subsingleton.elim t default]
    exact Finset.mem_singleton.mp (s.vertex_mem 0)

/-! ### The base case -/

theorem exactAt_concreteSingularChainComplex {X : Type u} [TopologicalSpace X] (n : ℕ)
    (h : Subsingleton (SingularHomology ℚ X n)) :
    (concreteSingularChainComplex ℚ X).ExactAt n := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology]
  exact (ModuleCat.isZero_of_subsingleton _).of_iso (singularHomologyIsoConcrete ℚ X n).symm

/-- **Base case.** For a finite partial order with a least element, carrying the upper-set
topology, the comparison map from order chains to singular chains is a quasi-isomorphism. -/
theorem quasiIso_comparison_of_bot {a : P} (ha : ∀ x, a ≤ x) : QuasiIso (comparison P) := by
  have hacyc := orderComplexAcyclic_of_bot ha
  have : ContractibleSpace P := FinitePoset.contractibleSpace_of_forall_specializes a fun x ↦
    Topology.IsUpperSet.specializes_iff_le.mpr (ha x)
  rw [quasiIso_iff]
  rintro (_ | m)
  · refine quasiIsoAt_zero_of_bijective _ ?_ fun x hx ↦ ?_
    · change Function.Bijective
        (Finsupp.mapDomain simplex : ChainSpace P 1 → ConcreteChain ℚ P 0)
      exact ⟨Finsupp.mapDomain_injective simplex_zero_bijective.1,
        Finsupp.mapDomain_surjective simplex_zero_bijective.2⟩
    · have hd : (concreteSingularChainComplex ℚ P).d 1 0 =
          ModuleCat.ofHom (concreteBoundary ℚ P 0) := concreteSingularChainComplex_d_succ ℚ P 0
      have hd' : (orderChainComplex P).d 1 0 = ModuleCat.ofHom (boundary P 1) :=
        orderChainComplex_d 0
      rw [hd, ModuleCat.hom_ofHom] at hx
      rw [hd', ModuleCat.hom_ofHom]
      obtain ⟨y, hy⟩ := hx
      have haug : augmentation _ x = 0 := by
        rw [← augmentation_compareChain_zero]
        change augmentation _ ((comparison P).f 0 x) = 0
        rw [← hy]
        exact augmentation_concreteBoundary_zero y
      refine hacyc.ker_le_range 0 ?_
      rw [LinearMap.mem_ker, boundary_zero_apply, haug, zero_smul]
  · rw [quasiIsoAt_iff_exactAt _ _ (exactAt_orderChainComplex_succ hacyc m)]
    exact exactAt_concreteSingularChainComplex _
      (contractible_singularHomology_subsingleton ℚ (by omega))

end TopologyByExample.OrderHomology
