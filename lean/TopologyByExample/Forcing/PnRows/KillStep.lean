/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.SouslinOrder
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SubOstaszewski.Iteration
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.CoveredNodes.Delta
import all TopologyByExample.Forcing.PnRows.SouslinOrder

/-!
# Names of orders which destroy a Souslin order

Let `P` be a partial order with the property of centred families, and let a relation on `ω₁` be
given by a set of pairs `(q, z)`. Below each condition there are a condition `p` and a name of an
order on `ω₁` with the countable chain condition, such that below `p` the order destroys the given
relation if this is a Souslin order. Moreover, uncountable families of conditions of the iteration
with the order can be treated as in `hasCentred_next`. The order is the reverse of the Souslin order
or the order of finite partial colourings of a set of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs CoherentTree HechlerSouslin SubOstaszewski

/-- The relation on `O` given by the set `U` of pairs `(q, z)` and the filter `K`. -/
@[expose] noncomputable def valRel (O U : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q ∈ K, ZFSet.pair q z ∈ U) (ZFSet.prod O O)

/-- Membership in the relation. -/
theorem mem_valRel {O U x y : ZFSet.{u}} {K : Set ZFSet.{u}} : ZFSet.pair x y ∈ valRel O U K ↔
    x ∈ O ∧ y ∈ O ∧ ∃ q ∈ K, Tr U q x y := by
  rw [valRel, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  rfl

/-- The set `U` of pairs `(q, (ξ, η))` gives orders on `ω₁` with the countable chain condition which
below `p` destroy the relation given by `U₀`. The last field is the assumption of the criterion
`hasCentred_next` for the property of centred families. -/
structure IsKiller (M : CTM.{u}) (Nice : CTM.{u} → Prop) (P : ForcingPoset M.carrier)
    (U₀ p U : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : U ∈ M.carrier
  /-- Stronger conditions force the same relations. -/
  mono : ∀ q r z, P.Le r q → ZFSet.pair q z ∈ U → ZFSet.pair r z ∈ U
  /-- The relations are orders with the countable chain condition. -/
  ccc : ∀ K, ∀ hK : IsGeneric P K,
    Book.IsCccOrder (M.extend P hK).carrier (aleph1In M.carrier) (valRel (aleph1In M.carrier) U K)
  /-- The orders destroy the given relation. -/
  destroys : ∀ K, ∀ hK : IsGeneric P K, p ∈ K → ∀ c, Destroys (M.extend P hK).carrier
    (Avoid.env (valRel (aleph1In M.carrier) U K) (valRel (aleph1In M.carrier) U₀ K)
      (aleph1In M.carrier) c)
  /-- Families of conditions have centred subfamilies. -/
  centred : ∀ q ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P q →
    ∀ s ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s →
      ∀ I ∈ M.carrier, I ⊆ aleph1In M.carrier → IsCofinalAleph1In M.carrier I →
        (∀ i ∈ I, ∀ r, P.Le r (apply q i) → ZFSet.pair r (ZFSet.pair ∅ (apply s i)) ∉ U) →
        ∃ q' : ZFSet.{u} → ZFSet.{u}, ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ I ∧
          (∀ i ∈ J, P.Le (q' i) (apply q i)) ∧
          IsCofinalAleph1In N.carrier J ∧ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
            ∃ ζ ∈ aleph1In M.carrier, ∃ p ∈ P.P, ∀ i ∈ F, P.Le p (q' i) ∧
              ZFSet.pair p (ZFSet.pair ζ (apply s i)) ∈ U

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {P : ForcingPoset M.carrier} {U₀ p₀ p : ZFSet.{u}}

/-- The full relation has the countable chain condition. -/
theorem isCccOrder_full {N : Set ZFSet.{u}} [TransitiveModel N] :
    Book.IsCccOrder N (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  refine ⟨fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩, fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h0⟩,
    fun ξ η ζ h1 h2 ↦ ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h1).1,
      (ZFSet.pair_mem_prod.mp h2).2⟩, fun A hA hAO ha ↦ ?_⟩
  refine SouslinPair.countable_of_relation hA omega_mem isCountableIn_omega (R := fun _ n ↦ n = ∅)
    (by zfdef) (fun _ _ ↦ ⟨∅, ZFSet.omega_zero, rfl⟩) fun x hx y hy _ _ _ _ ↦ ?_
  by_contra hne
  exact ha x hx y hy hne ⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hAO hx⟩,
    ZFSet.pair_mem_prod.mpr ⟨h0, hAO hy⟩⟩

/-- Forcing a statement about an element of `Z`, the generic filter and parameters. -/
private theorem exists_pairs (P : ForcingPoset M.carrier)
    {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hT : PureFormula T) {Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (l : List ZFSet.{u}) (hl : ∀ c ∈ l, c ∈ M.carrier) :
    ∃ U ∈ M.carrier, (∀ q r z, P.Le r q → ZFSet.pair q z ∈ U → ZFSet.pair r z ∈ U) ∧
      (∀ q z, ZFSet.pair q z ∈ U ↔ q ∈ P.P ∧ z ∈ Z ∧ ∀ K, ∀ hK : IsGeneric P K, q ∈ K →
        T (M.extend P hK).carrier (envCons z (envCons (genericSet P K) (envOfList l)))) ∧
      ∀ K, ∀ hK : IsGeneric P K, ∀ z ∈ Z,
        T (M.extend P hK).carrier (envCons z (envCons (genericSet P K) (envOfList l))) ↔
          ∃ q ∈ K, ZFSet.pair q z ∈ U := by
  obtain ⟨U, hU, h1, h2⟩ := exists_forcing_relation M P (names := []) (consts := l) hT hZ
    (by simp) hl
  refine ⟨U, hU, fun q r z hr hq ↦ ?_, h1, h2⟩
  obtain ⟨hqP, hz, h⟩ := (h1 q z).mp hq
  exact (h1 r z).mpr ⟨hr.mem_left, hz, fun K hK hrK ↦ h K hK (hK.upward hrK hqP hr)⟩

/-- In extensions for filters without `p` the relation is full. -/
private theorem valRel_eq_full {O U : ZFSet.{u}} {K : Set ZFSet.{u}}
    (h : ∀ x ∈ O, ∀ y ∈ O, ∃ q ∈ K, Tr U q x y) : valRel O U K = ZFSet.prod O O := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).1, fun hz ↦ ZFSet.mem_sep.mpr ⟨hz, ?_⟩⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact h x hx y hy

private theorem valRel_mem {U : ZFSet.{u}} (hU : U ∈ M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric P K) : valRel (aleph1In M.carrier) U K ∈ (M.extend P hK).carrier := by
  have hs : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet P K ∈ (M.extend P hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hO := hs (aleph1In_mem (M := M.carrier))
  have hUs := hs hU
  have h : valRel (aleph1In M.carrier) U K = ZFSet.sep (fun z ↦ ∃ q ∈ genericSet P K,
      ZFSet.pair q z ∈ U) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
    refine ZFSet.ext fun z ↦ ?_
    simp only [valRel, ZFSet.mem_sep, mem_genericSet hK.subset]
  exact h ▸ sep_mem_of_definable (by zfdef) (prod_mem hO hO)

/-! ### The trivial order -/

/-- If no extension of `p` forces the relation to be a Souslin order, take the full relation. -/
private theorem isKiller_full (hccc : HasCCC M.carrier P)
    (h : ∀ K, ∀ hK : IsGeneric P K, p ∈ K → ¬ IsSouslinOrder (M.extend P hK).carrier
      (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K)) :
    IsKiller M Nice P U₀ p (ZFSet.prod P.P
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) := by
  have hO := aleph1In_mem (M := M.carrier)
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hT {q x y} (hq : q ∈ P.P) (hx : x ∈ aleph1In M.carrier) (hy : y ∈ aleph1In M.carrier) :
      Tr (ZFSet.prod P.P (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) q x y :=
    ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩
  have hfull (K) (hK : IsGeneric P K) := valRel_eq_full (O := aleph1In M.carrier) (K := K)
    fun x hx y hy ↦ ⟨P.one, hK.one_mem, hT P.one_mem_P hx hy⟩
  refine ⟨prod_mem P.P_mem (prod_mem hO hO), fun q r z hr hq ↦ ZFSet.pair_mem_prod.mpr
    ⟨hr.mem_left, (ZFSet.pair_mem_prod.mp hq).2⟩, fun K hK ↦ ?_, fun K hK hpK c ↦
      ⟨?_, fun h' ↦ (h K hK hpK h').elim⟩, fun q hq hqf s hs hsf I _ hIO hIu h' ↦ ?_⟩
  · rw [hfull K hK, ← ccc_aleph1In_eq M P hccc hK]
    exact isCccOrder_full
  · change CountableTraces _ (valRel _ _ K)
    rw [hfull K hK]
    exact countableTraces_full
  · obtain ⟨i, hi, -⟩ := hIu ∅ h0
    have hqi := apply_mem_codomain hqf (hIO hi)
    exact (h' i hi _ (P.le_refl _ hqi) (hT hqi h0 (apply_mem_codomain hsf (hIO hi)))).elim

/-! ### The name of the tree -/

/-- The statement that `p₀` belongs to the filter and that `z` belongs to the relation. -/
private def Below (ρ : ℕ → ZFSet.{u}) : Prop := ρ 2 ∈ ρ 1 ∧ ∃ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 3

private theorem delta0_below : PureDelta0.{u} Below :=
  (PureDelta0.mem 2 1).and (.bex 1 (.pair_mem 0 1 4))

/-- If `p₀` forces the relation to be a tree order, then there are sets as in `IsTreeName`. -/
private theorem exists_treeName (hU₀ : U₀ ∈ M.carrier)
    (hp₀ : p₀ ∈ P.P) (h : ∀ K, ∀ hK : IsGeneric P K, p₀ ∈ K → IsSouslinOrder
      (M.extend P hK).carrier (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K)) :
    ∃ A B, IsTreeName M P A B ∧
      (∀ q x y, Tr A q x y → ∀ K, IsGeneric P K → q ∈ K →
        ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K) ∧
      (∀ q x y, Tr B q x y → ∀ K, IsGeneric P K → q ∈ K → p₀ ∈ K →
        ZFSet.pair x y ∉ valRel (aleph1In M.carrier) U₀ K) ∧
      ∀ K, IsGeneric P K → ∀ x ∈ aleph1In M.carrier, ∀ y ∈ aleph1In M.carrier,
        ZFSet.pair x y ∉ valRel (aleph1In M.carrier) U₀ K → ∃ q ∈ K, Tr B q x y := by
  have hO := aleph1In_mem (M := M.carrier)
  have hZ := prod_mem hO hO
  have hpM := trans P.P_mem hp₀
  have hl : ∀ c ∈ [p₀, U₀], c ∈ M.carrier := by simp [hpM, hU₀]
  obtain ⟨A, hA, hAm, hA1, hA2⟩ := exists_pairs P delta0_below.toPureFormula hZ _ hl
  obtain ⟨B, hB, hBm, hB1, hB2⟩ := exists_pairs P delta0_below.not.toPureFormula hZ _ hl
  have hb {K} (hK : IsGeneric P K) {x y} (hx : x ∈ aleph1In M.carrier)
      (hy : y ∈ aleph1In M.carrier) : Below (envCons (ZFSet.pair x y) (envCons (genericSet P K)
        (envOfList [p₀, U₀]))) ↔ p₀ ∈ K ∧ ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K := by
    rw [mem_valRel]
    change (p₀ ∈ genericSet P K ∧ ∃ q ∈ genericSet P K, ZFSet.pair q (ZFSet.pair x y) ∈ U₀) ↔ _
    simp only [mem_genericSet hK.subset, hx, hy, true_and]
    rfl
  have hA' {q x y} (h : Tr A q x y) : q ∈ P.P ∧ x ∈ aleph1In M.carrier ∧ y ∈ aleph1In M.carrier ∧
      ∀ K, IsGeneric P K → q ∈ K → p₀ ∈ K ∧ ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K := by
    obtain ⟨h1, h2, h3⟩ := (hA1 q _).mp h
    obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp h2
    exact ⟨h1, hx, hy, fun K hK hq ↦ (hb hK hx hy).mp (h3 K hK hq)⟩
  have hB' {q x y} (h : Tr B q x y) : q ∈ P.P ∧ x ∈ aleph1In M.carrier ∧ y ∈ aleph1In M.carrier ∧
      ∀ K, IsGeneric P K → q ∈ K →
        ¬ (p₀ ∈ K ∧ ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K) := by
    obtain ⟨h1, h2, h3⟩ := (hB1 q _).mp h
    obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp h2
    exact ⟨h1, hx, hy, fun K hK hq h' ↦ h3 K hK hq ((hb hK hx hy).mpr h')⟩
  have hBK {K} (hK : IsGeneric P K) {x y} (hx : x ∈ aleph1In M.carrier)
      (hy : y ∈ aleph1In M.carrier)
      (h' : ¬ (p₀ ∈ K ∧ ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K)) :
      ∃ q ∈ K, Tr B q x y :=
    (hB2 K hK _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mp fun h ↦ h' ((hb hK hx hy).mp h)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have htree {K} (hK : IsGeneric P K) (hp : p₀ ∈ K) := h K hK hp
  refine ⟨A, B, ⟨hA, hB, fun p q z ↦ hAm p q z, fun p q z ↦ hBm p q z, fun p hp y hy x hxy ↦ ?_,
    fun p x y z h1 h2 h3 ↦ ?_, fun p x y z h1 h2 hxy h3 ↦ ?_⟩, fun q x y h K hK hq ↦
      ((hA' h).2.2.2 K hK hq).2, fun q x y h K hK hq hp h' ↦ (hB' h).2.2.2 K hK hq ⟨hp, h'⟩,
        fun K hK x hx y hy h ↦ hBK hK hx hy fun h' ↦ h h'.2⟩
  · have hx := ho.isTransitive.mem_trans hxy hy
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    have key : ∃ q ∈ K, Tr A q x y ∨ Tr B q x y := by
      by_cases h' : p₀ ∈ K ∧ ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K
      · obtain ⟨q, hq, h⟩ := (hA2 K hK _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mp
          ((hb hK hx hy).mpr h')
        exact ⟨q, hq, .inl h⟩
      · obtain ⟨q, hq, h⟩ := hBK hK hx hy h'
        exact ⟨q, hq, .inr h⟩
    obtain ⟨q, hq, h'⟩ := key
    obtain ⟨r, hr, h1, h2⟩ := hK.directed hpK hq
    exact ⟨r, hK.subset hr, h1, h'.imp (hAm _ _ _ h2) (hBm _ _ _ h2)⟩
  · obtain ⟨hp, -, -, h3⟩ := hB' h3
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    obtain ⟨-, hx, hy, h1⟩ := hA' h1
    obtain ⟨-, -, hz, h2⟩ := hA' h2
    obtain ⟨h4, h1⟩ := h1 K hK hpK
    exact h3 K hK hpK ⟨h4, (htree hK h4).trans x hx y hy z hz h1 (h2 K hK hpK).2⟩
  · obtain ⟨hp, -, -, h3⟩ := hB' h3
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    obtain ⟨-, hx, hz, h1⟩ := hA' h1
    obtain ⟨-, hy, -, h2⟩ := hA' h2
    obtain ⟨h4, h1⟩ := h1 K hK hpK
    exact h3 K hK hpK ⟨h4, (htree hK h4).pred x hx y hy z hz h1 (h2 K hK hpK).2 hxy⟩

/-! ### The reverse of the tree -/

/-- The name of the reverse of the tree. -/
private def BranchPair (ρ : ℕ → ZFSet.{u}) : Prop := ∃ ξ ∈ ρ 4, ∃ η ∈ ρ 4, ρ 0 = ZFSet.pair ξ η ∧
  (ρ 2 ∈ ρ 1 → η = ∅ ∨ ξ = η ∨ ∃ q ∈ ρ 1, Tr (ρ 3) q η ξ)

private theorem delta0_branchPair : PureDelta0.{u} BranchPair :=
  .bex 4 (.bex 5 ((PureDelta0.isPair 1 0 2).and ((PureDelta0.mem 4 3).imp
    ((PureDelta0.isEmpty 0).or ((PureDelta0.eq 1 0).or (.bex 3 (Runs.delta0_tr 6 0 1 2)))))))

/-- A finite set of countable ordinals has a greatest member. -/
private theorem exists_greatest {ι : Type*} {F : Finset ι} (hF : F.Nonempty) (s : ι → ZFSet.{u})
    (hs : ∀ i ∈ F, s i ∈ aleph1In M.carrier) : ∃ j ∈ F, ∀ i ∈ F, s i ∈ s j ∨ s i = s j := by
  classical
  have ho := isOrdinal_aleph1In (M := M.carrier)
  induction hF using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, by simp, fun i hi ↦ .inr (by rw [Finset.mem_singleton.mp hi])⟩
  | cons a F _ _ ih =>
    obtain ⟨j, hj, h⟩ := ih fun i hi ↦ hs i (Finset.mem_cons_of_mem hi)
    have hj' := hs j (Finset.mem_cons_of_mem hj)
    have ha' := hs a (Finset.mem_cons_self _ _)
    rcases (ho.mem hj').mem_trichotomous (ho.mem ha') with h' | h' | h'
    · refine ⟨a, Finset.mem_cons_self _ _, fun i hi ↦ ?_⟩
      rcases Finset.mem_cons.mp hi with rfl | hi
      · exact .inr rfl
      · rcases h i hi with h | h
        · exact .inl ((ho.mem ha').isTransitive.mem_trans h h')
        · exact .inl (h ▸ h')
    · refine ⟨j, Finset.mem_cons_of_mem hj, fun i hi ↦ ?_⟩
      rcases Finset.mem_cons.mp hi with rfl | hi
      exacts [.inr h'.symm, h i hi]
    · refine ⟨j, Finset.mem_cons_of_mem hj, fun i hi ↦ ?_⟩
      rcases Finset.mem_cons.mp hi with rfl | hi
      exacts [.inl h', h i hi]

/-- If the iteration with the tree has the property of centred families, take the reverse of the
tree. -/
private theorem exists_killer_branch (hccc : HasCCC M.carrier P) (hU₀ : U₀ ∈ M.carrier)
    (hp₀ : p₀ ∈ P.P) (h : ∀ K, ∀ hK : IsGeneric P K, p₀ ∈ K → IsSouslinOrder
      (M.extend P hK).carrier (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K))
    {A : ZFSet.{u}} (hA : ∀ q x y, Tr A q x y → ∀ K, IsGeneric P K → q ∈ K →
        ZFSet.pair x y ∈ valRel (aleph1In M.carrier) U₀ K) (hb : BranchCentred M Nice P A p₀) :
    ∃ U, IsKiller M Nice P U₀ p₀ U := by
  have hO := aleph1In_mem (M := M.carrier)
  have hPM := P.P_mem
  have hle := P.le_mem
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hZ := prod_mem hO hO
  have hpM := trans P.P_mem hp₀
  obtain ⟨U, hU, hUm, hU1, hU2⟩ := exists_pairs P delta0_branchPair.toPureFormula hZ
    [p₀, U₀, aleph1In M.carrier] (by simp [hpM, hU₀, hO])
  let S := valRel (aleph1In M.carrier) U₀
  have hΦ {K} (hK : IsGeneric P K) {ξ η} (hξ : ξ ∈ aleph1In M.carrier)
      (hη : η ∈ aleph1In M.carrier) : BranchPair (envCons (ZFSet.pair ξ η) (envCons
        (genericSet P K) (envOfList [p₀, U₀, aleph1In M.carrier]))) ↔
          (p₀ ∈ K → η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S K) := by
    change (∃ a ∈ aleph1In M.carrier, ∃ b ∈ aleph1In M.carrier, ZFSet.pair ξ η = ZFSet.pair a b ∧
      (p₀ ∈ genericSet P K → b = ∅ ∨ a = b ∨ ∃ q ∈ genericSet P K, Tr U₀ q b a)) ↔ _
    simp only [S, mem_valRel, mem_genericSet hK.subset, hξ, hη, true_and]
    constructor
    · rintro ⟨a, -, b, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
  have hUK {K} (hK : IsGeneric P K) {ξ η} (hξ : ξ ∈ aleph1In M.carrier)
      (hη : η ∈ aleph1In M.carrier) : ZFSet.pair ξ η ∈ valRel (aleph1In M.carrier) U K ↔
        (p₀ ∈ K → η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S K) := by
    rw [mem_valRel, ← hΦ hK hξ hη, hU2 K hK _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)]
    simp only [hξ, hη, true_and]
    rfl
  have hUf {q ξ η} (hq : q ∈ P.P) (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
      (h : ∀ K, IsGeneric P K → q ∈ K → p₀ ∈ K → η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S K) :
      ZFSet.pair q (ZFSet.pair ξ η) ∈ U :=
    (hU1 q _).mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, fun K hK hqK ↦
      (hΦ hK hξ hη).mpr (h K hK hqK)⟩
  have hRO (K : Set ZFSet.{u}) : valRel (aleph1In M.carrier) U K ⊆
    ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  refine ⟨U, hU, hUm, fun K hK ↦ ?_, fun K hK hpK c ↦ ?_,
    fun q hq hqf s hs hsf I hI hIO hIu hno ↦ ?_⟩
  · have h1 := ccc_aleph1In_eq M P hccc hK
    by_cases hpK : p₀ ∈ K
    · have hS := h K hK hpK
      have hR ξ hξ η hη := (hUK hK (ξ := ξ) (η := η) hξ hη).trans (forall_prop_of_true hpK)
      have hRO := hRO K
      simp only [S] at hR
      rw [← h1] at hS hR hRO ⊢
      exact isCccOrder_branch hS hR hRO
    · rw [valRel_eq_full fun x hx y hy ↦ (mem_valRel.mp ((hUK hK hx hy).mpr
        fun h ↦ (hpK h).elim)).2.2, ← h1]
      exact isCccOrder_full
  · have h1 := ccc_aleph1In_eq M P hccc hK
    have hS := h K hK hpK
    have hR ξ hξ η hη := (hUK hK (ξ := ξ) (η := η) hξ hη).trans (forall_prop_of_true hpK)
    have hSm := valRel_mem hU₀ hK
    change CountableTraces (aleph1In M.carrier) _ ∧ (_ → AddsBranch _ (aleph1In M.carrier) _ _ ∨ _)
    simp only [S] at hR
    rw [← h1] at hS hR hSm ⊢
    exact ⟨countableTraces_branch hSm hS hR, fun _ ↦ .inl (addsBranch_branch hS hR)⟩
  · have hqi := isFunction_of_isFunc hqf
    have hsm {i} (hi : i ∈ I) := apply_mem_codomain hsf (hIO hi)
    have hqm {i} (hi : i ∈ I) := apply_mem_codomain hqf (hIO hi)
    have hqp {i} (hi : i ∈ I) : ZFSet.pair i (apply q i) ∈ q :=
      pair_apply_mem hqi ((dom_eq_of_isFunc hqf).symm ▸ hIO hi)
    -- no condition forces the node to be `∅`, and all are compatible with `p₀`
    have hs0 (i) (hi : i ∈ I) : apply s i ≠ ∅ := fun he ↦
      hno i hi _ (P.le_refl _ (hqm hi)) (hUf (hqm hi) h0 (hsm hi) fun K hK hqK hpK ↦ .inl he)
    obtain ⟨q', hq', hqf', hqe⟩ := exists_selector_of_definable hO hPM
      (P := fun i r ↦ i ∈ I → ZFSet.pair r p₀ ∈ P.le ∧ ∃ t ∈ P.P, ZFSet.pair i t ∈ q ∧
        ZFSet.pair r t ∈ P.le) (by zfdef) fun i _ ↦ by
          by_cases hi : i ∈ I
          · by_contra hc
            refine hno i hi _ (P.le_refl _ (hqm hi)) (hUf (hqm hi) h0 (hsm hi) fun K hK hqK hpK ↦
              (hc ?_).elim)
            obtain ⟨r, hr, h1, h2⟩ := hK.directed hqK hpK
            exact ⟨r, hK.subset hr, fun _ ↦ ⟨h2, _, hqm hi, hqp hi, h1⟩⟩
          · exact ⟨p₀, hp₀, fun h ↦ (hi h).elim⟩
    have hqe {i} (hi : i ∈ I) : P.Le (apply q' i) p₀ ∧ P.Le (apply q' i) (apply q i) := by
      obtain ⟨h1, t, -, ht, h2⟩ := hqe i (hIO hi) hi
      exact ⟨h1, apply_eq_of_mem hqi ht ▸ h2⟩
    obtain ⟨N, hN, J, hJ, hJI, hJu, h'⟩ := hb q' hq' hqf' s hs hsf I hI hIO hIu
      fun i hi ↦ (hqe hi).1
    refine ⟨apply q', N, hN, J, hJ, hJI, fun i hi ↦ (hqe (hJI hi)).2, hJu, fun F hF ↦ ?_⟩
    obtain ⟨p, hp, h2, h3⟩ := h' F hF
    rcases F.eq_empty_or_nonempty with rfl | hFn
    · exact ⟨∅, h0, p, hp, by simp⟩
    obtain ⟨j, hj, hmax⟩ := exists_greatest (M := M) hFn (apply s) fun i hi ↦ hsm (hJI (hF i hi))
    refine ⟨_, hsm (hJI (hF j hj)), p, hp, fun i hi ↦ ⟨h2 i hi, ?_⟩⟩
    refine hUf hp (hsm (hJI (hF j hj))) (hsm (hJI (hF i hi))) fun K hK hpK _ ↦ .inr ?_
    rcases hmax i hi with h4 | h4
    · exact .inr (hA _ _ _ (h3 i hi j hj h4) K hK hpK)
    · exact .inl h4.symm

/-! ### The finite partial colourings -/

/-- The relation with the number `ξ` fits, in terms of names. -/
private def FitsName (G O w U₀ V ρ ξ : ZFSet.{u}) : Prop :=
  ∀ x ∈ O, ∀ n ∈ w, Tr ρ ξ x n → (∃ q ∈ G, ZFSet.pair q x ∈ V) ∧
    ∀ y ∈ O, Tr ρ ξ y n → ¬ ∃ q ∈ G, Tr U₀ q x y

private theorem delta0_fitsName (G O w U V r ξ : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    FitsName (ρ G) (ρ O) (ρ w) (ρ U) (ρ V) (ρ r) (ρ ξ) :=
  .ball O (.ball (w + 1) ((Runs.delta0_tr (r + 2) (ξ + 2) 1 0).imp
    ((PureDelta0.bex (G + 2) (.pair_mem 0 2 (V + 3))).and (.ball (O + 2)
      ((Runs.delta0_tr (r + 3) (ξ + 3) 0 1).imp
        (PureDelta0.bex (G + 3) (Runs.delta0_tr (U + 4) 0 3 1)).not)))))

/-- The name of the order of the finite partial colourings. The parameters are `p₁`, the name of the
tree, `ω₁`, `ω`, the listing, and the name of the set of nodes. -/
private def SpecialPair (ρ : ℕ → ZFSet.{u}) : Prop := ∃ ξ ∈ ρ 4, ∃ η ∈ ρ 4, ρ 0 = ZFSet.pair ξ η ∧
  (ρ 2 ∈ ρ 1 → FitsName (ρ 1) (ρ 4) (ρ 5) (ρ 3) (ρ 7) (ρ 6) η →
    (∀ x ∈ ρ 4, ∀ n ∈ ρ 5, ¬ Tr (ρ 6) η x n) ∨
      (FitsName (ρ 1) (ρ 4) (ρ 5) (ρ 3) (ρ 7) (ρ 6) ξ ∧
        ∀ x ∈ ρ 4, ∀ n ∈ ρ 5, Tr (ρ 6) η x n → Tr (ρ 6) ξ x n))

private theorem delta0_specialPair : PureDelta0.{u} SpecialPair :=
  .bex 4 (.bex 5 ((PureDelta0.isPair 1 0 2).and ((PureDelta0.mem 4 3).imp
    ((delta0_fitsName 3 6 7 5 9 8 0).imp ((PureDelta0.ball 6 (.ball 8
      (Runs.delta0_tr 10 2 1 0).not)).or ((delta0_fitsName 3 6 7 5 9 8 1).and
        (.ball 6 (.ball 8 ((Runs.delta0_tr 10 2 1 0).imp (Runs.delta0_tr 10 3 1 0))))))))))

/-- The set of nodes `s i` for the indices `i ∈ I` with `f i` in the filter. -/
private noncomputable def nodeSet (M : CTM.{u}) (f s I : ZFSet.{u}) (K : Set ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ i ∈ I, apply f i ∈ K ∧ apply s i = x) (aleph1In M.carrier)

/-- Some condition below `p₀` forces the set of nodes to be uncountable. -/
private theorem exists_uncountable_nodes (hccc : HasCCC M.carrier P) (hp₀ : p₀ ∈ P.P)
    {f s I : ZFSet.{u}} (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc (aleph1In M.carrier) P.P f)
    (hs : s ∈ M.carrier) (hsf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s)
    (hI : I ∈ M.carrier) (hIO : I ⊆ aleph1In M.carrier) (hIu : IsCofinalAleph1In M.carrier I)
    (hfp : ∀ i ∈ I, P.Le (apply f i) p₀)
    (hinj : ∀ i ∈ I, ∀ j ∈ I, apply s i = apply s j → i = j) :
    ∃ p₁, P.Le p₁ p₀ ∧ ∀ K, ∀ hK : IsGeneric P K, p₁ ∈ K →
      nodeSet M f s I K ∈ (M.extend P hK).carrier ∧ ∀ γ ∈ aleph1In M.carrier,
        ∃ x ∈ nodeSet M f s I K, γ ∈ x := by
  have hO := aleph1In_mem (M := M.carrier)
  have hfi := isFunction_of_isFunc hff
  have hsi := isFunction_of_isFunc hsf
  have hfp' {i} (hi : i ∈ I) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hIO hi)
  have hsp' {i} (hi : i ∈ I) : ZFSet.pair i (apply s i) ∈ s :=
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hIO hi)
  -- the indices
  have hΦ {K} (hK : IsGeneric P K) : (∀ γ ∈ aleph1In M.carrier, ∃ i ∈ I, γ ∈ i ∧
      ∃ t ∈ genericSet P K, ZFSet.pair i t ∈ f) ↔
        ∀ γ ∈ aleph1In M.carrier, ∃ i ∈ I, γ ∈ i ∧ apply f i ∈ K := by
    refine forall₂_congr fun γ _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
      and_congr_right fun _ ↦ ?_
    simp only [mem_genericSet hK.subset]
    exact ⟨fun ⟨t, ht, h⟩ ↦ (apply_eq_of_mem hfi h).symm ▸ ht, fun h ↦ ⟨_, h, hfp' hi⟩⟩
  have hform : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ γ ∈ ρ 2, ∃ i ∈ ρ 3, γ ∈ i ∧
      ∃ t ∈ ρ 1, ZFSet.pair i t ∈ ρ 4 :=
    .ball 2 (.bex 4 ((PureDelta0.mem 1 0).and (.bex 3 (.pair_mem 1 0 7))))
  have hZ : insert ∅ ∅ ∈ M.carrier := insert_mem (empty_mem _) (empty_mem _)
  have h0 : ∅ ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨V, hV, -, hV1, hV2⟩ := exists_pairs P hform.toPureFormula hZ
    [aleph1In M.carrier, I, f] (by simp [hO, hI, hf])
  obtain ⟨K, hK, A, hA, hAI, hAu, hAK⟩ := exists_generic_uncountable M P hccc hI hIO
    (not_isCountableIn_of_cofinal hI hIO hIu) hf hff
  have h1 := ccc_aleph1In_eq M P hccc hK
  have hcof : ∀ γ ∈ aleph1In M.carrier, ∃ i ∈ I, γ ∈ i ∧ apply f i ∈ K := fun γ hγ ↦ by
    obtain ⟨i, hi, h⟩ := isCofinal_of_uncountable hA (h1.symm ▸ fun i hi ↦ hIO (hAI hi)) hAu γ
      (h1.symm ▸ hγ)
    exact ⟨i, hAI hi, h, hAK i hi⟩
  obtain ⟨r, hr, hrV⟩ := (hV2 K hK ∅ h0).mp ((hΦ hK).mpr hcof)
  obtain ⟨i, hi, -, hiK⟩ := hcof ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))
  obtain ⟨p₁, hp₁, h2, h3⟩ := hK.directed hr (hK.upward hiK hp₀ (hfp i hi))
  refine ⟨p₁, h3, fun K hK hpK ↦ ?_⟩
  have h1 := ccc_aleph1In_eq M P hccc hK
  have hcof := (hΦ hK).mp (((hV1 r ∅).mp hrV).2.2 K hK (hK.upward hpK h2.mem_right h2))
  have hsub : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet P K ∈ (M.extend P hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hfs := hsub hf
  have hss := hsub hs
  have hIs := hsub hI
  have hOs := hsub hO
  have he : nodeSet M f s I K = ZFSet.sep (fun x ↦ ∃ i ∈ I, ZFSet.pair i x ∈ s ∧
      ∃ t ∈ genericSet P K, ZFSet.pair i t ∈ f) (aleph1In M.carrier) := by
    refine ZFSet.ext fun x ↦ ?_
    simp only [nodeSet, ZFSet.mem_sep, mem_genericSet hK.subset]
    refine and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
    exact ⟨fun ⟨h, he⟩ ↦ ⟨he ▸ hsp' hi, _, h, hfp' hi⟩, fun ⟨h, t, ht, h'⟩ ↦
      ⟨(apply_eq_of_mem hfi h').symm ▸ ht, apply_eq_of_mem hsi h⟩⟩
  have hm : nodeSet M f s I K ∈ (M.extend P hK).carrier :=
    he ▸ sep_mem_of_definable (by zfdef) hOs
  refine ⟨hm, ?_⟩
  let I' := ZFSet.sep (fun i ↦ ∃ t ∈ genericSet P K, ZFSet.pair i t ∈ f) I
  have hI' : I' ∈ (M.extend P hK).carrier := sep_mem_of_definable (by zfdef) hIs
  have hIm {i} : i ∈ I' ↔ i ∈ I ∧ apply f i ∈ K := by
    simp only [I', ZFSet.mem_sep, mem_genericSet hK.subset]
    refine and_congr_right fun hi ↦ ⟨fun ⟨t, ht, h⟩ ↦ (apply_eq_of_mem hfi h).symm ▸ ht,
      fun h ↦ ⟨_, h, hfp' hi⟩⟩
  have hIO' : I' ⊆ aleph1In (M.extend P hK).carrier := fun i hi ↦ h1 ▸ hIO (hIm.mp hi).1
  have hu := isCofinal_of_uncountable hm (h1.symm ▸ ZFSet.sep_subset) fun hc ↦
    not_isCountableIn_of_cofinal hI' hIO' (fun γ hγ ↦ by
      obtain ⟨i, hi, h2, h3⟩ := hcof γ (h1 ▸ hγ)
      exact ⟨i, hIm.mpr ⟨hi, h3⟩, h2⟩) (SouslinPair.countable_of_relation hI' hm hc
        (R := fun i x ↦ ZFSet.pair i x ∈ s) (by zfdef) (fun i hi ↦ by
          obtain ⟨hi, h⟩ := hIm.mp hi
          exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hsf (hIO hi), i, hi, h, rfl⟩, hsp' hi⟩)
            fun i hi j hj x _ h2 h3 ↦ hinj i (hIm.mp hi).1 j (hIm.mp hj).1
              ((apply_eq_of_mem hsi h2).trans (apply_eq_of_mem hsi h3).symm))
  unfold IsCofinalAleph1In at hu
  rwa [h1] at hu

/-- The condition `r` decides why the relation with the number `η` fits: it puts the elements of the
domain into the set of nodes, and it forces elements with a common value to be incomparable. -/
private def Decided (P : ForcingPoset M.carrier) (B f s I ρ r η : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega, Tr ρ η x n →
    (∃ j ∈ I, ZFSet.pair j x ∈ s ∧ ∃ t ∈ P.P, ZFSet.pair j t ∈ f ∧ ZFSet.pair r t ∈ P.le) ∧
      ∀ y ∈ aleph1In M.carrier, Tr ρ η y n → x ∈ y → Tr B r x y

/-- If a relation fits in an extension, then a condition in the generic filter decides why. -/
private theorem exists_decided {A B f s₀ I₀ ρ η q : ZFSet.{u}}
    (hff : ZFSet.IsFunc (aleph1In M.carrier) P.P f)
    (hsf₀ : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s₀)
    (hIO₀ : I₀ ⊆ aleph1In M.carrier) (hl : IsFiniteListing (aleph1In M.carrier) ρ)
    (hAB : IsTreeName M P A B)
    (hB' : ∀ K, IsGeneric P K → ∀ x ∈ aleph1In M.carrier, ∀ y ∈ aleph1In M.carrier,
      ZFSet.pair x y ∉ valRel (aleph1In M.carrier) U₀ K → ∃ q ∈ K, Tr B q x y)
    (hη : η ∈ aleph1In M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric P K) (hqK : q ∈ K)
    (hF : Fits (nodeSet M f s₀ I₀ K) (valRel (aleph1In M.carrier) U₀ K) ρ η) :
    ∃ r ∈ K, P.Le r q ∧ Decided P B f s₀ I₀ ρ r η := by
  have hfp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hIO₀ hi)
  have hsp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply s₀ i) ∈ s₀ :=
    pair_apply_mem (isFunction_of_isFunc hsf₀) ((dom_eq_of_isFunc hsf₀).symm ▸ hIO₀ hi)
  have hma {ξ a} (h : ZFSet.pair ξ a ∈ ρ) : ∃ x ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
      a = ZFSet.pair x n := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hl.subset h)).2
  -- the finitely many requirements are decided by the generic filter
  have hfin := (hl.finite _ hη)
  have hdir (T : Set (ZFSet.{u} → Prop)) (hT : T.Finite) (hTm : ∀ t ∈ T, (∃ r ∈ K, t r) ∧
      ∀ r r', P.Le r' r → t r → t r') : ∃ r ∈ K, P.Le r q ∧ ∀ t ∈ T, t r := by
    induction T, hT using Set.Finite.induction_on with
    | empty => exact ⟨_, hqK, P.le_refl _ (hK.subset hqK), by simp⟩
    | @insert t T _ _ ih =>
      obtain ⟨r, hr, h1, h2⟩ := ih fun t ht ↦ hTm t (.inr ht)
      obtain ⟨⟨r', hr', h3⟩, h4⟩ := hTm t (.inl rfl)
      obtain ⟨v, hv, h5, h6⟩ := hK.directed hr hr'
      refine ⟨v, hv, P.le_trans h5 h1, fun t' ht' ↦ ?_⟩
      rcases ht' with rfl | ht'
      · exact h4 _ _ h6 h3
      · exact (hTm t' (.inr ht')).2 _ _ h5 (h2 t' ht')
  let T₁ (a r : ZFSet.{u}) : Prop := ∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
    a = ZFSet.pair x n → ∃ j ∈ I₀, ZFSet.pair j x ∈ s₀ ∧ ∃ t ∈ P.P, ZFSet.pair j t ∈ f ∧
      ZFSet.pair r t ∈ P.le
  let T₂ (a : ZFSet.{u} × ZFSet.{u}) (r : ZFSet.{u}) : Prop := ∀ x ∈ aleph1In M.carrier,
    ∀ n ∈ ZFSet.omega, a.1 = ZFSet.pair x n → ∀ y ∈ aleph1In M.carrier, a.2 = ZFSet.pair y n →
      x ∈ y → Tr B r x y
  obtain ⟨r, hr, h1, h2⟩ := hdir (T₁ '' {a | ZFSet.pair η a ∈ ρ} ∪
    T₂ '' ({a | ZFSet.pair η a ∈ ρ} ×ˢ {a | ZFSet.pair η a ∈ ρ}))
      ((hfin.image _).union ((hfin.prod hfin).image _)) fun t ht ↦ by
        rcases ht with ⟨a, ha, rfl⟩ | ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
        · obtain ⟨x, hx, n, hn, rfl⟩ := hma ha
          refine ⟨?_, fun r r' hr h x hx n hn he ↦ ?_⟩
          · obtain ⟨-, j, hj, h1, h2⟩ := ZFSet.mem_sep.mp (hF x n ha).1
            refine ⟨_, h1, fun x' _ n' _ he ↦ ?_⟩
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact ⟨j, hj, h2 ▸ hsp' hj, _, hK.subset h1, hfp' hj,
              P.le_refl _ (hK.subset h1)⟩
          · obtain ⟨j, hj, h1, t, ht, h2, h3⟩ := h x hx n hn he
            exact ⟨j, hj, h1, t, ht, h2, P.le_trans hr h3⟩
        · refine ⟨?_, fun r r' hr h x hx n hn he y hy he' hxy ↦
            hAB.apart_mono _ _ _ hr (h x hx n hn he y hy he' hxy)⟩
          by_cases hab : ∃ x ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧
              ∃ y ∈ aleph1In M.carrier, b = ZFSet.pair y n
          · obtain ⟨x, hx, n, hn, rfl, y, hy, rfl⟩ := hab
            obtain ⟨r, hr, h⟩ := hB' K hK x hx y hy ((hF x n ha).2 y hb)
            refine ⟨r, hr, fun x' _ n' _ he y' _ he' _ ↦ ?_⟩
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
            exact h
          · exact ⟨_, hqK, fun x hx n hn he y hy he' _ ↦
              (hab ⟨x, hx, n, hn, he, y, hy, he'⟩).elim⟩
  exact ⟨r, hr, h1, fun x hx n hn hxn ↦
    ⟨h2 _ (.inl ⟨_, hxn, rfl⟩) x hx n hn rfl, fun y hy hyn hxy ↦
      h2 _ (.inr ⟨(_, _), ⟨hxn, hyn⟩, rfl⟩) x hx n hn rfl y hy rfl hxy⟩⟩

/-- The set of nodes has a name. -/
private theorem exists_nodeName {f s₀ I₀ : ZFSet.{u}}
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc (aleph1In M.carrier) P.P f)
    (hs₀ : s₀ ∈ M.carrier) (hsf₀ : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s₀)
    (hI₀ : I₀ ∈ M.carrier) (hIO₀ : I₀ ⊆ aleph1In M.carrier) :
    ∃ V ∈ M.carrier, ∀ {K}, IsGeneric P K → ∀ {x}, (∃ q ∈ K, ZFSet.pair q x ∈ V) ↔
      x ∈ nodeSet M f s₀ I₀ K := by
  have hO := aleph1In_mem (M := M.carrier)
  have hPM := P.P_mem
  have hfi := isFunction_of_isFunc hff
  have hsi₀ := isFunction_of_isFunc hsf₀
  have hfp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hIO₀ hi)
  have hsp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply s₀ i) ∈ s₀ :=
    pair_apply_mem hsi₀ ((dom_eq_of_isFunc hsf₀).symm ▸ hIO₀ hi)
  let V := ZFSet.pairSep (fun t x ↦ ∃ i ∈ I₀, ZFSet.pair i t ∈ f ∧ ZFSet.pair i x ∈ s₀) P.P
    (aleph1In M.carrier)
  refine ⟨V, pairSep_mem (by zfdef) hPM hO, fun {K} hK {x} ↦ ?_⟩
  constructor
  · rintro ⟨q, hq, hqx⟩
    obtain ⟨q', -, x', hx, he, i, hi, h1, h2⟩ := ZFSet.mem_pairSep.mp hqx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_sep.mpr ⟨hx, i, hi, (apply_eq_of_mem hfi h1).symm ▸ hq,
      apply_eq_of_mem hsi₀ h2⟩
  · intro hx
    obtain ⟨hx, i, hi, h1, rfl⟩ := ZFSet.mem_sep.mp hx
    exact ⟨_, h1, ZFSet.mem_pairSep.mpr ⟨_, hK.subset h1, _, hx, rfl, i, hi, hfp' hi, hsp' hi⟩⟩

/-- If the iteration with the finite partial colourings of a set of nodes has the property of
centred families, take the order of the numbers of these colourings. -/
private theorem exists_killer_special (hccc : HasCCC M.carrier P) (hU₀ : U₀ ∈ M.carrier)
    (hp₀ : p₀ ∈ P.P) (h : ∀ K, ∀ hK : IsGeneric P K, p₀ ∈ K → IsSouslinOrder
      (M.extend P hK).carrier (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K))
    {A B : ZFSet.{u}} (hAB : IsTreeName M P A B)
    (hB : ∀ q x y, Tr B q x y → ∀ K, IsGeneric P K → q ∈ K → p₀ ∈ K →
      ZFSet.pair x y ∉ valRel (aleph1In M.carrier) U₀ K)
    (hB' : ∀ K, IsGeneric P K → ∀ x ∈ aleph1In M.carrier, ∀ y ∈ aleph1In M.carrier,
      ZFSet.pair x y ∉ valRel (aleph1In M.carrier) U₀ K → ∃ q ∈ K, Tr B q x y)
    {f s₀ I₀ : ZFSet.{u}} (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc (aleph1In M.carrier) P.P f)
    (hs₀ : s₀ ∈ M.carrier) (hsf₀ : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s₀)
    (hI₀ : I₀ ∈ M.carrier) (hIO₀ : I₀ ⊆ aleph1In M.carrier)
    (hIu₀ : IsCofinalAleph1In M.carrier I₀) (hfp : ∀ i ∈ I₀, P.Le (apply f i) p₀)
    (hinj : ∀ i ∈ I₀, ∀ j ∈ I₀, apply s₀ i = apply s₀ j → i = j)
    (hc : SpecialCentred M Nice P B f s₀ I₀) :
    ∃ p₁, P.Le p₁ p₀ ∧ ∃ U, IsKiller M Nice P U₀ p₁ U := by
  classical
  obtain ⟨p₁, hp₁, hE⟩ := exists_uncountable_nodes hccc hp₀ hf hff hs₀ hsf₀ hI₀ hIO₀ hIu₀ hfp hinj
  obtain ⟨ρ, hρ, hl⟩ := exists_finiteListing M.carrier
  have hO := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hPM := P.P_mem
  have hle := P.le_mem
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hZ := prod_mem hO hO
  have hW := prod_mem hO hw
  have hpM := trans hPM hp₁.mem_left
  have hBM := hAB.apart_mem
  have hfi := isFunction_of_isFunc hff
  have hsi₀ := isFunction_of_isFunc hsf₀
  have hfp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hIO₀ hi)
  have hsp' {i} (hi : i ∈ I₀) : ZFSet.pair i (apply s₀ i) ∈ s₀ :=
    pair_apply_mem hsi₀ ((dom_eq_of_isFunc hsf₀).symm ▸ hIO₀ hi)
  let S := valRel (aleph1In M.carrier) U₀
  let E := nodeSet M f s₀ I₀
  obtain ⟨V, hV, hVE⟩ := exists_nodeName hf hff hs₀ hsf₀ hI₀ hIO₀
  obtain ⟨U, hU, hUm, hU1, hU2⟩ := exists_pairs P delta0_specialPair.toPureFormula hZ
    [p₁, U₀, aleph1In M.carrier, ZFSet.omega, ρ, V] (by simp [hpM, hU₀, hO, hw, hρ, hV])
  have hm {ξ x n} (h : Tr ρ ξ x n) : ξ ∈ aleph1In M.carrier ∧ x ∈ aleph1In M.carrier ∧
      n ∈ ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hl.subset h)).imp_right ZFSet.pair_mem_prod.mp
  have hma {ξ a} (h : ZFSet.pair ξ a ∈ ρ) : ∃ x ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
      a = ZFSet.pair x n := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hl.subset h)).2
  have hfit {K} (hK : IsGeneric P K) {ξ} : FitsName (genericSet P K) (aleph1In M.carrier)
      ZFSet.omega U₀ V ρ ξ ↔ Fits (E K) (S K) ρ ξ := by
    unfold FitsName Fits
    simp only [mem_genericSet hK.subset, S, mem_valRel, hVE hK]
    constructor
    · intro h x n hx
      obtain ⟨-, hxO, hn⟩ := hm hx
      obtain ⟨h1, h2⟩ := h x hxO n hn hx
      exact ⟨h1, fun y hy h' ↦ h2 y (hm hy).2.1 hy h'.2.2⟩
    · intro h x hxO n _ hx
      obtain ⟨h1, h2⟩ := h x n hx
      exact ⟨h1, fun y hyO hy h' ↦ h2 y hy ⟨hxO, hyO, h'⟩⟩
  have hΦ {K} (hK : IsGeneric P K) {ξ η} (hξ : ξ ∈ aleph1In M.carrier)
      (hη : η ∈ aleph1In M.carrier) : SpecialPair (envCons (ZFSet.pair ξ η) (envCons
        (genericSet P K) (envOfList [p₁, U₀, aleph1In M.carrier, ZFSet.omega, ρ, V]))) ↔
          (p₁ ∈ K → SpecialLe (E K) (S K) ρ ξ η) := by
    change (∃ a ∈ aleph1In M.carrier, ∃ b ∈ aleph1In M.carrier, ZFSet.pair ξ η = ZFSet.pair a b ∧
      (p₁ ∈ genericSet P K → FitsName (genericSet P K) (aleph1In M.carrier) ZFSet.omega U₀ V ρ b →
        (∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega, ¬ Tr ρ b x n) ∨
          (FitsName (genericSet P K) (aleph1In M.carrier) ZFSet.omega U₀ V ρ a ∧
            ∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega, Tr ρ b x n → Tr ρ a x n))) ↔ _
    unfold SpecialLe
    simp only [hfit hK, mem_genericSet hK.subset]
    constructor
    · rintro ⟨a, -, b, -, he, h⟩ hp hη
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine (h hp hη).imp (fun h a ha ↦ ?_) fun h ↦ ⟨h.1, fun a ha ↦ ?_⟩ <;>
        obtain ⟨x, hx, n, hn, rfl⟩ := hma ha
      exacts [h x hx n hn ha, h.2 x hx n hn ha]
    · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, fun hp hη ↦ (h hp hη).imp (fun h _ _ _ _ ↦ h _)
        fun h ↦ ⟨h.1, fun _ _ _ _ ↦ h.2 _⟩⟩
  have hUK {K} (hK : IsGeneric P K) {ξ η} (hξ : ξ ∈ aleph1In M.carrier)
      (hη : η ∈ aleph1In M.carrier) : ZFSet.pair ξ η ∈ valRel (aleph1In M.carrier) U K ↔
        (p₁ ∈ K → SpecialLe (E K) (S K) ρ ξ η) := by
    rw [mem_valRel, ← hΦ hK hξ hη, hU2 K hK _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)]
    simp only [hξ, hη, true_and]
    rfl
  have hUf {q ξ η} (hq : q ∈ P.P) (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
      (h : ∀ K, IsGeneric P K → q ∈ K → p₁ ∈ K → SpecialLe (E K) (S K) ρ ξ η) :
      ZFSet.pair q (ZFSet.pair ξ η) ∈ U :=
    (hU1 q _).mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, fun K hK hqK ↦
      (hΦ hK hξ hη).mpr (h K hK hqK)⟩
  have hp₀K {K} (hK : IsGeneric P K) (hpK : p₁ ∈ K) : p₀ ∈ K := hK.upward hpK hp₀ hp₁
  refine ⟨p₁, hp₁, U, hU, hUm, fun K hK ↦ ?_, fun K hK hpK c ↦ ?_,
    fun q hq hqf s hs hsf I hI hIO hIu hno ↦ ?_⟩
  · have h1 := ccc_aleph1In_eq M P hccc hK
    by_cases hpK : p₁ ∈ K
    · have hS := h K hK (hp₀K hK hpK)
      have hR ξ hξ η hη := (hUK hK (ξ := ξ) (η := η) hξ hη).trans (forall_prop_of_true hpK)
      have hRO : valRel (aleph1In M.carrier) U K ⊆
        ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
      have hSm := valRel_mem hU₀ hK
      have hEO : E K ⊆ aleph1In M.carrier := ZFSet.sep_subset
      have hl' := hl
      simp only [S] at hR
      rw [← h1] at hS hR hRO hSm hEO hl' ⊢
      exact (isCccOrder_special hS hSm (hE K hK hpK).1 hEO
        (subset_genericExtension _ hK.one_mem hρ) hl' hR hRO).1
    · rw [valRel_eq_full fun x hx y hy ↦ (mem_valRel.mp ((hUK hK hx hy).mpr
        fun h ↦ (hpK h).elim)).2.2, ← h1]
      exact isCccOrder_full
  · have h1 := ccc_aleph1In_eq M P hccc hK
    have hS := h K hK (hp₀K hK hpK)
    have hR ξ hξ η hη := (hUK hK (ξ := ξ) (η := η) hξ hη).trans (forall_prop_of_true hpK)
    have hRO : valRel (aleph1In M.carrier) U K ⊆
      ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
    have hSm := valRel_mem hU₀ hK
    have hEO : E K ⊆ aleph1In M.carrier := ZFSet.sep_subset
    have hEu := (hE K hK hpK).2
    have hl' := hl
    have hρs : ρ ∈ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem hρ
    change CountableTraces (aleph1In M.carrier) _ ∧
      (_ → _ ∨ AddsColouring _ (aleph1In M.carrier) _ _)
    simp only [S] at hR
    rw [← h1] at hS hR hRO hSm hEO hEu hl' ⊢
    exact ⟨(isCccOrder_special hS hSm (hE K hK hpK).1 hEO hρs hl' hR hRO).2, fun _ ↦
      .inr (addsColouring_special hS hSm (hE K hK hpK).1 hEO hEu hρs hl' hR)⟩
  have hqi := isFunction_of_isFunc hqf
  have hsi := isFunction_of_isFunc hsf
  have hsm {i} (hi : i ∈ I) := apply_mem_codomain hsf (hIO hi)
  have hqm {i} (hi : i ∈ I) := apply_mem_codomain hqf (hIO hi)
  have hqp {i} (hi : i ∈ I) : ZFSet.pair i (apply q i) ∈ q :=
    pair_apply_mem hqi ((dom_eq_of_isFunc hqf).symm ▸ hIO hi)
  have hsp {i} (hi : i ∈ I) : ZFSet.pair i (apply s i) ∈ s :=
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hIO hi)
  have hρd : Definable3 M.carrier (Tr ρ) := by unfold Tr; zfdef
  have hBd : Definable3 M.carrier (Tr B) := by unfold Tr; zfdef
  -- stronger conditions which decide why the relation with the number `s i` fits
  let D := Decided P B f s₀ I₀ ρ
  have hDd : Definable2 M.carrier D := by unfold D Decided; zfdef [hρd, hBd]
  have hdec {i} (hi : i ∈ I) : ∃ r ∈ P.P, P.Le r (apply q i) ∧ D r (apply s i) := by
    by_contra hc
    refine hno i hi _ (P.le_refl _ (hqm hi)) (hUf (hqm hi) h0 (hsm hi) fun K hK hqK hpK hF ↦
      (hc ?_).elim)
    obtain ⟨r, hr, h1, h2⟩ := exists_decided hff hsf₀ hIO₀ hl hAB hB' (hsm hi) hK hqK hF
    exact ⟨r, hK.subset hr, h1, h2⟩
  obtain ⟨q', hq', hqf', hqe⟩ := exists_selector_of_definable hO hPM
    (P := fun i r ↦ i ∈ I → (∃ t ∈ P.P, ZFSet.pair i t ∈ q ∧ ZFSet.pair r t ∈ P.le) ∧
      ∃ η ∈ aleph1In M.carrier, ZFSet.pair i η ∈ s ∧ D r η) (by zfdef [hDd]) fun i _ ↦ by
        by_cases hi : i ∈ I
        · obtain ⟨r, hr, h1, h2⟩ := hdec hi
          exact ⟨r, hr, fun _ ↦ ⟨⟨_, hqm hi, hqp hi, h1⟩, _, hsm hi, hsp hi, h2⟩⟩
        · exact ⟨p₀, hp₀, fun h ↦ (hi h).elim⟩
  have hqe {i} (hi : i ∈ I) : P.Le (apply q' i) (apply q i) ∧ D (apply q' i) (apply s i) := by
    obtain ⟨⟨t, -, ht, h1⟩, η, -, hη, h2⟩ := hqe i (hIO hi) hi
    exact ⟨apply_eq_of_mem hqi ht ▸ h1, apply_eq_of_mem hsi hη ▸ h2⟩
  -- the family of finite partial colourings
  let g := ZFSet.pairSep (fun k a ↦ ∃ η ∈ aleph1In M.carrier, ZFSet.pair k η ∈ s ∧
    ZFSet.pair η a ∈ ρ) (aleph1In M.carrier) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hg : g ∈ M.carrier := pairSep_mem (by zfdef) hO hW
  have hgm {k a} (hk : k ∈ I) : ZFSet.pair k a ∈ g ↔ ZFSet.pair (apply s k) a ∈ ρ := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨k', _, a', _, he, η, _, h1, h2⟩ ↦ ?_, fun h ↦
      ⟨k, hIO hk, a, (ZFSet.pair_mem_prod.mp (hl.subset h)).2, rfl, _, hsm hk, hsp hk, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (apply_eq_of_mem hsi h1).symm ▸ h2
  have hspec : IsSpecialFamily M P B f s₀ I₀ q' g I := by
    refine ⟨fun z hz ↦ ?_, fun k hk ↦ ?_, fun k hk x n hx ↦ ?_, fun k hk x y n hx hy hxy ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · exact (hl.finite _ (hsm hk)).subset fun a ha ↦ (hgm hk).mp ha
    · have hx := (hgm hk).mp hx
      obtain ⟨⟨j, hj, h1, t, -, h2, h3⟩, -⟩ := (hqe hk).2 x (hm hx).2.1 n (hm hx).2.2 hx
      exact ⟨j, hj, apply_eq_of_mem hsi₀ h1, (apply_eq_of_mem hfi h2).symm ▸ h3⟩
    · have hx := (hgm hk).mp hx
      have hy := (hgm hk).mp hy
      exact ((hqe hk).2 x (hm hx).2.1 n (hm hx).2.2 hx).2 y (hm hy).2.1 hy hxy
  obtain ⟨N, hN, J, hJ, hJI, hJu, h'⟩ := hc q' hq' hqf' g hg I hI hIO hIu hspec
  refine ⟨apply q', N, hN, J, hJ, hJI, fun i hi ↦ (hqe (hJI hi)).1, hJu, fun F hF ↦ ?_⟩
  obtain ⟨p, hp, h2, h3⟩ := h' F hF
  have hfin : (⋃ i ∈ F, {a | ZFSet.pair (apply s i) a ∈ ρ}).Finite :=
    F.finite_toSet.biUnion fun i hi ↦ hl.finite _ (hsm (hJI (hF i hi)))
  obtain ⟨ζ, hζ, hζm⟩ := hl.surj hfin.toFinset fun a ha ↦ by
    obtain ⟨i, _, ha⟩ := Set.mem_iUnion₂.mp (hfin.mem_toFinset.mp ha)
    exact (ZFSet.pair_mem_prod.mp (hl.subset ha)).2
  have hζm (a) : ZFSet.pair ζ a ∈ ρ ↔ ∃ i ∈ F, ZFSet.pair (apply s i) a ∈ ρ := by
    rw [hζm, hfin.mem_toFinset, Set.mem_iUnion₂]
    simp only [Set.mem_ofPred_eq, exists_prop]
  refine ⟨ζ, hζ, p, hp, fun i hi ↦ ⟨h2 i hi, hUf hp hζ (hsm (hJI (hF i hi))) fun K hK hpK hp₁K _ ↦
    .inr ⟨fun x n hx ↦ ?_, fun a ha ↦ (hζm a).mpr ⟨i, hi, ha⟩⟩⟩⟩
  obtain ⟨k, hk, hxk⟩ := (hζm _).mp hx
  have hkI := hJI (hF k hk)
  obtain ⟨-, hxO, hn⟩ := hm hxk
  constructor
  · obtain ⟨⟨j, hj, h4, t, ht, h5, h6⟩, -⟩ := (hqe hkI).2 x hxO n hn hxk
    exact ZFSet.mem_sep.mpr ⟨hxO, j, hj, (apply_eq_of_mem hfi h5).symm ▸
      hK.upward hpK ht (P.le_trans (h2 k hk) h6), apply_eq_of_mem hsi₀ h4⟩
  · intro y hy hxy
    obtain ⟨l, hlF, hyl⟩ := (hζm _).mp hy
    exact hB _ _ _ (h3 k hk l hlF x n ((hgm hkI).mpr hxk) y ((hgm (hJI (hF l hlF))).mpr hyl)
      ((h K hK (hp₀K hK hp₁K)).mem hxy).2.2) K hK hpK (hp₀K hK hp₁K) hxy

/-- The statement that the relation is a Souslin order. -/
private def SouslinName (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ S ∈ T, ((∀ z ∈ S, z ∈ ρ 4 ∧ ∃ q ∈ ρ 1, ZFSet.pair q z ∈ ρ 2) ∧
    ∀ z ∈ ρ 4, (∃ q ∈ ρ 1, ZFSet.pair q z ∈ ρ 2) → z ∈ S) ∧ IsSouslinOrder T (ρ 3) S

private theorem pureFormula_souslinName : PureFormula.{u} SouslinName :=
  (((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (.bex 3 (.pair_mem 0 1 5)))).and
    (.ball 5 ((PureDelta0.bex 3 (.pair_mem 0 1 5)).imp (.mem 0 1)))).toPureFormula.and
      (pureFormula_isSouslinOrder 4 0)).ex

/-- **Destroying a Souslin order.** Let `P` have the countable chain condition and the property of
centred families, and let a relation on `ω₁` be given by a set of pairs. Then below each condition
there are a condition `p` and a set as in `IsKiller`. -/
theorem exists_killer (hN : IsThinning M Nice) (hccc : HasCCC M.carrier P)
    (hP : HasCentred M Nice P) (hU₀ : U₀ ∈ M.carrier) (hp : p ∈ P.P) :
    ∃ p', P.Le p' p ∧ ∃ U, IsKiller M Nice P U₀ p' U := by
  have hO := aleph1In_mem (M := M.carrier)
  have hZ : insert ∅ ∅ ∈ M.carrier := insert_mem (empty_mem _) (empty_mem _)
  have h0 : ∅ ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨V, hV, -, hV1, hV2⟩ := exists_pairs P pureFormula_souslinName hZ
    [U₀, aleph1In M.carrier, ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)]
      (by simp [hO, hU₀, prod_mem hO hO])
  have hΦ {K} (hK : IsGeneric P K) : SouslinName (M.extend P hK).carrier (envCons ∅ (envCons
      (genericSet P K) (envOfList [U₀, aleph1In M.carrier, ZFSet.prod (aleph1In M.carrier)
        (aleph1In M.carrier)]))) ↔ IsSouslinOrder (M.extend P hK).carrier (aleph1In M.carrier)
          (valRel (aleph1In M.carrier) U₀ K) := by
    constructor
    · rintro ⟨S, -, ⟨h1, h2⟩, h3⟩
      have he : S = valRel (aleph1In M.carrier) U₀ K := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz, q, hq, h⟩ := h1 z hz
          exact ZFSet.mem_sep.mpr ⟨hz, q, (mem_genericSet hK.subset).mp hq, h⟩
        · obtain ⟨hz, q, hq, h⟩ := ZFSet.mem_sep.mp hz
          exact h2 z hz ⟨q, (mem_genericSet hK.subset).mpr hq, h⟩
      exact he ▸ h3
    · intro h
      refine ⟨_, valRel_mem hU₀ hK, ⟨fun z hz ↦ ?_, fun z hz hq ↦ ?_⟩, h⟩
      · obtain ⟨hz, q, hq, h⟩ := ZFSet.mem_sep.mp hz
        exact ⟨hz, q, (mem_genericSet hK.subset).mpr hq, h⟩
      · obtain ⟨q, hq, h⟩ := hq
        exact ZFSet.mem_sep.mpr ⟨hz, q, (mem_genericSet hK.subset).mp hq, h⟩
  by_cases hno : ∀ K, ∀ hK : IsGeneric P K, p ∈ K → ¬ IsSouslinOrder (M.extend P hK).carrier
      (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K)
  · exact ⟨p, P.le_refl p hp, _, isKiller_full hccc hno⟩
  push Not at hno
  obtain ⟨K, hK, hpK, hS⟩ := hno
  obtain ⟨r, hr, hrV⟩ := (hV2 K hK ∅ h0).mp ((hΦ hK).mpr hS)
  obtain ⟨p₀, hp₀, h1, h2⟩ := hK.directed hr hpK
  have hp₀P := hK.subset hp₀
  have h : ∀ K, ∀ hK : IsGeneric P K, p₀ ∈ K → IsSouslinOrder (M.extend P hK).carrier
      (aleph1In M.carrier) (valRel (aleph1In M.carrier) U₀ K) := fun K hK hpK ↦
    (hΦ hK).mp (((hV1 r ∅).mp hrV).2.2 K hK (hK.upward hpK h1.mem_right h1))
  obtain ⟨A, B, hAB, hA, hB, hB'⟩ := exists_treeName hU₀ hp₀P h
  rcases hAB.branch_or_special hN hP p₀ with hb | ⟨f, hf, hff, s, hs, hsf, I, hI, hIO, hIu, hfp,
    hinj, hc⟩
  · exact ⟨p₀, h2, exists_killer_branch hccc hU₀ hp₀P h hA hb⟩
  · obtain ⟨p₁, hp₁, hU⟩ := exists_killer_special hccc hU₀ hp₀P h hAB hB hB' hf hff hs hsf hI hIO
      hIu hfp hinj hc
    exact ⟨p₁, P.le_trans hp₁ h2, hU⟩

assert_standard_axioms exists_killer

end TopologyByExample.Forcing.PnRows
