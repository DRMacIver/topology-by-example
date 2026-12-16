/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02

/-!
# Removing a homologically weak point

Let `P` be a finite partial order with the upper-set topology (a finite T₀ space), `R` a
commutative ring and `x ∈ P`. If the punctured minimal open set `Û_x = {y | x < y}` of `x`, or its
punctured closure `F̂_x = {y | y < x}`, has trivial reduced homology with coefficients in `R`, then
the inclusion `P \ {x} → P` induces isomorphisms on singular homology with coefficients in `R` in
every degree (`OrderHomologyR.isIso_singularHomologyMap_compl_singleton_of_Ioi` and
`..._of_Iio`). Barmak calls `x` a *weak point* when `Û_x` or `F̂_x` is contractible; the statement
here assumes only acyclicity, and concludes only about homology.

The proof works with order complexes. Every chain of `P` either avoids `x` or consists of points
comparable to `x`, so `U = P \ {x}` and the closed star `V = {y | y ≤ x ∨ x ≤ y}` give a
Mayer–Vietoris short exact sequence of order complexes (`OrderHomologyR.orderMVShortExact`; `U` is
not open in general, so this is not the singular Mayer–Vietoris sequence of an open cover). The
order complex of `V` is a cone with apex `x`, and `U ∩ V`, the punctured star, is the ordinal sum
`F̂_x ⊕ Û_x`, whose order complex is the join of those of `F̂_x` and `Û_x`; it is acyclic as soon as
one of them is (`OrderHomologyR.orderComplexAcyclic_of_subset`). The general step
(`OrderHomologyR.quasiIso_orderChainMap_inclSub_of_cover`) compares the Mayer–Vietoris sequence
with the split sequence `0 → C(U ∩ V) → C(U) × C(U ∩ V) → C(U) → 0`: when `C(U ∩ V) → C(V)` is a
quasi-isomorphism, so is `C(U) → C(P)`. Acyclicity of order complexes glues along the same covers
(`OrderHomologyR.OrderComplexAcyclic.of_cover`).

Weak points are defined in Barmak, *Algebraic Topology of Finite Topological Spaces and
Applications*, Lecture Notes in Math. 2032, Definition 4.2.2, and removing one is a weak homotopy
equivalence (Proposition 4.2.4). The homological statement there (Proposition 6.2.3, proved by
the same Mayer–Vietoris argument on order complexes) is that removing `x` induces isomorphisms in
homology exactly when the link `Ĉ_x = Û_x ∪ F̂_x` is acyclic; Walker's thesis is cited there for the
earlier version assuming `Û_x` or `F̂_x` homotopically trivial.

## Main results

* `OrderHomologyR.OrderComplexAcyclic.of_cover`: Mayer–Vietoris for acyclicity.
* `OrderHomologyR.orderComplexAcyclic_of_subset`: if every point of `S \ B` is comparable to every
  point of `B` and `B` is acyclic, so is `S` (joins with an acyclic complex are acyclic).
* `OrderHomologyR.quasiIso_orderChainMap_of_acyclic`: an order embedding between acyclic partial
  orders induces a quasi-isomorphism of order complexes.
* `OrderHomologyR.quasiIso_orderChainMap_inclSub_of_cover`: the relative gluing step.
* `OrderHomologyR.quasiIso_orderChainMap_compl_singleton`: removing a point whose punctured star is
  acyclic.
* `OrderHomologyR.isIso_singularHomologyMap_compl_singleton_of_Ioi`, `..._of_Iio`: the weak-point
  lemma for singular homology; `FiniteT0.isIso_singularHomologyMap_compl_singleton_of_open` and
  `..._of_closure` state it for finite T₀ spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomology (inclSub inclInterLeft inclInterRight inclInterLeft_trans inclInterRight_trans
  subtypeWithin)

variable (R : Type) [CommRing R]

/-! ### Mayer–Vietoris for acyclicity -/

section Acyclic

variable {P : Type u} [PartialOrder P]

/-- In degree `0`, the order embedding of a nonempty chain module is the identity up to the
unique empty chain. -/
theorem mapChainSpace_zero {Q : Type u} [PartialOrder Q] (f : P ↪o Q) (z : ChainSpace R P 0) :
    mapChainSpace R f 0 z = Finsupp.single default (z default) := by
  rw [Finsupp.unique_single z, mapChainSpace_single, Subsingleton.elim (Chain.map f default)
    default, Finsupp.single_eq_same]

/-- A cycle of an acyclic order complex is a boundary; in degree `0` every element is the
image of the augmentation. -/
theorem OrderComplexAcyclic.exists_boundary_eq {α : Type u} [PartialOrder α]
    (h : OrderComplexAcyclic R α) {k : ℕ} (c : ChainSpace R α k)
    (hc : ∀ j (hj : k = j + 1), boundary R α j (hj ▸ c) = 0) :
    ∃ w, boundary R α k w = c := by
  cases k with
  | zero => exact h.surjective_boundary_zero c
  | succ j => exact h.ker_le_range j (hc j rfl)

/-- **Mayer–Vietoris for acyclicity.** If every chain of `P` lies in `U` or in `V`, and the order
complexes of `U`, `V` and `U ∩ V` are acyclic over `R`, so is that of `P`. -/
theorem OrderComplexAcyclic.of_cover (U V : Set P)
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    (hU : OrderComplexAcyclic R U) (hV : OrderComplexAcyclic R V)
    (hUV : OrderComplexAcyclic R ↥(U ∩ V)) : OrderComplexAcyclic R P := by
  refine ⟨fun z ↦ ?_, fun k z hz ↦ ?_⟩
  · obtain ⟨w, hw⟩ := hU.surjective_boundary_zero (Finsupp.single default (z default))
    refine ⟨mapChainSpace R (inclSub U) 1 w, ?_⟩
    rw [boundary_mapChainSpace, hw, mapChainSpace_zero, Finsupp.single_eq_same,
      ← Finsupp.unique_single z]
  obtain ⟨a, b, rfl⟩ := exists_split R U V hcov z
  rw [LinearMap.mem_ker, map_add, boundary_mapChainSpace, boundary_mapChainSpace,
    add_eq_zero_iff_eq_neg, ← map_neg] at hz
  obtain ⟨c, hc₁, hc₂⟩ := exists_inter_of_eq R U V hz
  obtain ⟨w, hw⟩ : ∃ w, boundary R _ k w = c := by
    refine hUV.exists_boundary_eq R c fun j hj ↦ ?_
    subst hj
    apply mapChainSpace_injective R (inclInterLeft U V) j
    rw [← boundary_mapChainSpace, hc₁, boundary_boundary, map_zero]
  have ha : a - mapChainSpace R (inclInterLeft U V) (k + 1) w ∈
      LinearMap.ker (boundary R U k) := by
    rw [LinearMap.mem_ker, map_sub, boundary_mapChainSpace, hw, hc₁, sub_self]
  have hb : b + mapChainSpace R (inclInterRight U V) (k + 1) w ∈
      LinearMap.ker (boundary R V k) := by
    rw [LinearMap.mem_ker, map_add, boundary_mapChainSpace, hw, hc₂, add_neg_cancel]
  obtain ⟨a', ha'⟩ := hU.ker_le_range k ha
  obtain ⟨b', hb'⟩ := hV.ker_le_range k hb
  refine ⟨mapChainSpace R (inclSub U) (k + 2) a' + mapChainSpace R (inclSub V) (k + 2) b', ?_⟩
  rw [map_add, boundary_mapChainSpace, boundary_mapChainSpace, ha', hb', map_sub, map_add,
    ← LinearMap.comp_apply (mapChainSpace R (inclSub U) (k + 1)),
    ← LinearMap.comp_apply (mapChainSpace R (inclSub V) (k + 1)), mapChainSpace_comp,
    mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans]
  abel

/-- The two-step inclusion of `A ⊆ W` into `W ⊆ P`, seen as a set of `W`, carries acyclicity. -/
theorem orderComplexAcyclic_preimage_iff {A W : Set P} (h : A ⊆ W) :
    OrderComplexAcyclic R ↥(Subtype.val ⁻¹' A : Set W) ↔ OrderComplexAcyclic R ↥A :=
  ⟨OrderComplexAcyclic.of_orderIso R (subtypeWithin h),
    OrderComplexAcyclic.of_orderIso R (subtypeWithin h).symm⟩

theorem orderComplexAcyclic_congr {A B : Set P} (h : A = B) :
    OrderComplexAcyclic R ↥A ↔ OrderComplexAcyclic R ↥B := by
  subst h
  rfl

/-- The closed star of `a`: the points comparable to `a`. -/
def closedStar (a : P) : Set P := {y | y ≤ a ∨ a ≤ y}

theorem mem_closedStar_self (a : P) : a ∈ closedStar a := Or.inl le_rfl

/-- Every chain either avoids `a` or lies in the closed star of `a`. -/
theorem chain_subset_compl_or_closedStar (a : P) {k : ℕ} (s : Chain P k) :
    (∀ x ∈ s.carrier, x ∈ ({a}ᶜ : Set P)) ∨ (∀ x ∈ s.carrier, x ∈ closedStar a) := by
  by_cases has : a ∈ s.carrier
  · right
    intro x hx
    rcases s.isChain.total hx has with h | h
    · exact Or.inl h
    · exact Or.inr h
  · left
    intro x hx hxa
    exact has (hxa ▸ hx)

/-- The order complex of a closed star is a cone, hence acyclic. -/
theorem orderComplexAcyclic_closedStar {S : Set P} {a : P} (ha : a ∈ S)
    (hS : S ⊆ closedStar a) : OrderComplexAcyclic R S :=
  orderComplexAcyclic_of_comparable R (a := ⟨a, ha⟩) fun y ↦ (hS y.property).symm

variable [Finite P]

/-- **Joins with an acyclic complex are acyclic.** If `B ⊆ S`, every point of `S \ B` is comparable
to every point of `B`, and the order complex of `B` is acyclic over `R`, then so is that of `S`.
(The order complex of `S` is then the join of those of `S \ B` and `B`.) -/
theorem orderComplexAcyclic_of_subset {S B : Set P} (hBS : B ⊆ S)
    (hcomp : ∀ y ∈ S, y ∉ B → ∀ b ∈ B, y ≤ b ∨ b ≤ y) (hB : OrderComplexAcyclic R B) :
    OrderComplexAcyclic R S := by
  classical
  induction hn : (S \ B).ncard using Nat.strong_induction_on generalizing S with
  | _ n ih =>
    rcases (S \ B).eq_empty_or_nonempty with hSB | ⟨a, haS, haB⟩
    · have : S = B := hBS.antisymm' (Set.sdiff_eq_empty.mp hSB)
      exact (orderComplexAcyclic_congr R this).mpr hB
    have hlt {T : Set P} (hTS : T ⊆ S) (haT : a ∉ T) : (T \ B).ncard < n := by
      rw [← hn]
      refine Set.ncard_lt_ncard ⟨fun y hy ↦ ⟨hTS hy.1, hy.2⟩, fun h ↦ ?_⟩
      exact haT (h ⟨haS, haB⟩).1
    have hBa : B ⊆ S \ {a} := fun b hb ↦ ⟨hBS hb, fun h ↦ haB ((mem_singleton_iff.mp h) ▸ hb)⟩
    let U : Set S := Subtype.val ⁻¹' (S \ {a})
    let V : Set S := Subtype.val ⁻¹' (S ∩ closedStar a)
    have hU : OrderComplexAcyclic R U :=
      (orderComplexAcyclic_preimage_iff R sdiff_subset).mpr (ih _ (hlt sdiff_subset
        fun h ↦ h.2 rfl) hBa (fun y hy hyB b hb ↦ hcomp y hy.1 hyB b hb) rfl)
    have hV : OrderComplexAcyclic R V :=
      (orderComplexAcyclic_preimage_iff R inter_subset_left).mpr
        (orderComplexAcyclic_closedStar R ⟨haS, mem_closedStar_self a⟩ inter_subset_right)
    have hUV : OrderComplexAcyclic R ↥(U ∩ V) := by
      have hsub : (S \ {a}) ∩ (S ∩ closedStar a) ⊆ S := fun y hy ↦ hy.1.1
      have hBsub : B ⊆ (S \ {a}) ∩ (S ∩ closedStar a) := fun b hb ↦
        ⟨hBa hb, hBS hb, (hcomp a haS haB b hb).symm⟩
      exact (orderComplexAcyclic_preimage_iff R hsub).mpr (ih _ (hlt hsub fun h ↦ h.1.2 rfl)
        hBsub (fun y hy hyB b hb ↦ hcomp y hy.1.1 hyB b hb) rfl)
    refine OrderComplexAcyclic.of_cover R U V (fun k s ↦ ?_) hU hV hUV
    rcases chain_subset_compl_or_closedStar (⟨a, haS⟩ : S) s with h | h
    · left
      intro y hy
      exact ⟨y.property, fun hya ↦ h y hy (Subtype.ext hya)⟩
    · right
      intro y hy
      exact ⟨y.property, h y hy⟩

end Acyclic

/-! ### The relative gluing step -/

section Relative

variable {K L : ChainComplex (ModuleCat.{u} R) ℕ}

/-- For a chain map `i : K ⟶ L`, the chain map `K ⟶ L × K`, `c ↦ (i c, -c)`. -/
def splitIn (i : K ⟶ L) : K ⟶ prodChainComplex L K where
  f n := ModuleCat.ofHom ((i.f n).hom.prod (-LinearMap.id))
  comm' p q _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro c
    refine Prod.ext ?_ ?_
    · exact congrArg (fun m : K.X p ⟶ L.X q ↦ m c) (i.comm p q)
    · change (K.d p q).hom (-c) = -(K.d p q).hom c
      exact map_neg _ _

/-- For a chain map `i : K ⟶ L`, the chain map `L × K ⟶ L`, `(a, b) ↦ a + i b`. -/
def splitOut (i : K ⟶ L) : prodChainComplex L K ⟶ L where
  f n := ModuleCat.ofHom (LinearMap.id.coprod (i.f n).hom)
  comm' p q _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    change (L.d p q).hom (a + (i.f p).hom b) = (L.d p q).hom a + (i.f q).hom ((K.d p q).hom b)
    rw [map_add]
    congr 1
    exact congrArg (fun m : K.X p ⟶ L.X q ↦ m b) (i.comm p q)

/-- The split short complex `0 ⟶ K ⟶ L × K ⟶ L ⟶ 0` of a chain map `i : K ⟶ L`. -/
def splitShortComplex (i : K ⟶ L) : ShortComplex (ChainComplex (ModuleCat.{u} R) ℕ) where
  X₁ := K
  X₂ := prodChainComplex L K
  X₃ := L
  f := splitIn R i
  g := splitOut R i
  zero := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (i.f n).hom c + (i.f n).hom (-c) = 0
    rw [map_neg, add_neg_cancel]

theorem splitShortExact (i : K ⟶ L) : (splitShortComplex R i).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · rintro ⟨a, b⟩
    change a + (i.f n).hom b = 0 ↔ ∃ c, ((i.f n).hom c, -c) = (a, b)
    constructor
    · intro hab
      refine ⟨-b, ?_⟩
      rw [map_neg, neg_neg, ← eq_neg_of_add_eq_zero_left hab]
    · rintro ⟨c, hc⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hc
      rw [map_neg, add_neg_cancel]
  · intro c c' h
    have h2 := congrArg Prod.snd h
    exact neg_injective h2
  · intro y
    refine ⟨(show L.X n from y, 0), ?_⟩
    change (show L.X n from y) + (i.f n).hom 0 = y
    rw [map_zero, add_zero]

variable {P : Type u} [PartialOrder P] (U V : Set P)

/-- The split sequence of `C(U ∩ V) ⟶ C(U)` maps to the Mayer–Vietoris sequence of `U` and
`V`. -/
def mvFromSplit : splitShortComplex R (orderChainMap R (inclInterLeft U V)) ⟶
    orderMVShortComplex R U V where
  τ₁ := 𝟙 (orderChainComplex R ↥(U ∩ V))
  τ₂ := McCord.prodChainMap (𝟙 (orderChainComplex R U)) (orderChainMap R (inclInterRight U V))
  τ₃ := orderChainMap R (inclSub U)
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (mapChainSpace R (inclInterLeft U V) (n + 1) c,
        -mapChainSpace R (inclInterRight U V) (n + 1) c) =
      (mapChainSpace R (inclInterLeft U V) (n + 1) c,
        mapChainSpace R (inclInterRight U V) (n + 1) (-c))
    exact Prod.ext rfl (map_neg (mapChainSpace R (inclInterRight U V) (n + 1))
      (show ChainSpace R ↥(U ∩ V) (n + 1) from c)).symm
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext ?_)
    rintro ⟨a, b⟩
    change mapChainSpace R (inclSub U) (n + 1) a +
        mapChainSpace R (inclSub V) (n + 1) (mapChainSpace R (inclInterRight U V) (n + 1) b) =
      mapChainSpace R (inclSub U) (n + 1) (a + mapChainSpace R (inclInterLeft U V) (n + 1) b)
    rw [map_add, ← LinearMap.comp_apply (mapChainSpace R (inclSub U) (n + 1)),
      ← LinearMap.comp_apply (mapChainSpace R (inclSub V) (n + 1)), mapChainSpace_comp,
      mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans]

/-- **Relative gluing.** If every chain of `P` lies in `U` or in `V`, and `C(U ∩ V) ⟶ C(V)` is a
quasi-isomorphism, then so is `C(U) ⟶ C(P)`. -/
theorem quasiIso_orderChainMap_inclSub_of_cover
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    (h : QuasiIso (orderChainMap R (inclInterRight U V))) :
    QuasiIso (orderChainMap R (inclSub U)) := by
  have h₁ : QuasiIso (mvFromSplit R U V).τ₁ := by
    change QuasiIso (𝟙 (orderChainComplex R ↥(U ∩ V)))
    infer_instance
  have h₂ : QuasiIso (mvFromSplit R U V).τ₂ := by
    change QuasiIso (McCord.prodChainMap (𝟙 (orderChainComplex R U))
      (orderChainMap R (inclInterRight U V)))
    exact McCord.prodChainMap_quasiIso _ _
  exact HomologicalComplex.HomologySequence.quasiIso_τ₃ (mvFromSplit R U V)
    (splitShortExact R _) (orderMVShortExact R U V hcov) h₁ h₂

/-- An order embedding between partial orders with acyclic order complexes induces a
quasi-isomorphism of order complexes. -/
theorem quasiIso_orderChainMap_of_acyclic {Q : Type u} [PartialOrder Q] (f : P ↪o Q)
    (hP : OrderComplexAcyclic R P) (hQ : OrderComplexAcyclic R Q) :
    QuasiIso (orderChainMap R f) := by
  have hdP : (orderChainComplex R P).d 1 0 = ModuleCat.ofHom (boundary R P 1) :=
    orderChainComplex_d R P 0
  have hdQ : (orderChainComplex R Q).d 1 0 = ModuleCat.ofHom (boundary R Q 1) :=
    orderChainComplex_d R Q 0
  rw [quasiIso_iff]
  rintro (_ | m)
  · refine quasiIsoAt_zero_of_surjective_mod_range R _ (fun y ↦ ?_) (fun x hx ↦ ?_)
    · rw [hdQ, ModuleCat.hom_ofHom]
      obtain ⟨x₀, hx₀⟩ := hP.surjective_boundary_zero (Finsupp.single default 1)
      refine ⟨augmentation R _ y • x₀, hQ.ker_le_range 0 ?_⟩
      change boundary R Q 0 (y - mapChainSpace R f 1 (augmentation R _ y • x₀)) = 0
      rw [map_sub, boundary_mapChainSpace, map_smul, hx₀, map_smul, mapChainSpace_zero,
        boundary_zero_apply]
      simp
    · rw [hdQ, ModuleCat.hom_ofHom] at hx
      rw [hdP, ModuleCat.hom_ofHom]
      obtain ⟨w, hw⟩ := hx
      refine hP.ker_le_range 0 ((boundary_zero_eq_zero_iff R x).mpr ?_)
      rw [← augmentation_mapChainSpace R f, ← (boundary_zero_eq_zero_iff R _)]
      change boundary R Q 0 ((orderChainMap R f).f 0 x) = 0
      rw [← hw, boundary_boundary]
  · rw [quasiIsoAt_iff_exactAt _ _ (exactAt_orderChainComplex_succ R hP m)]
    exact exactAt_orderChainComplex_succ R hQ m

end Relative

/-! ### Removing a point -/

section RemovePoint

variable {P : Type u} [PartialOrder P]

/-- The punctured star of `a`: the points other than `a` comparable to `a`. -/
abbrev puncturedStar (a : P) : Set P := ({a}ᶜ : Set P) ∩ closedStar a

/-- **Removing a point with acyclic punctured star.** If the order complex of the punctured star
of `a` is acyclic over `R`, the inclusion of `P \ {a}` induces a quasi-isomorphism of order
complexes with coefficients in `R`. -/
theorem quasiIso_orderChainMap_compl_singleton (a : P)
    (h : OrderComplexAcyclic R (puncturedStar a)) :
    QuasiIso (orderChainMap R (inclSub ({a}ᶜ : Set P))) :=
  quasiIso_orderChainMap_inclSub_of_cover R {a}ᶜ (closedStar a)
    (fun _ s ↦ chain_subset_compl_or_closedStar a s)
    (quasiIso_orderChainMap_of_acyclic R _ h
      (orderComplexAcyclic_closedStar R (mem_closedStar_self a) subset_rfl))

variable [Finite P]

/-- If the order complex of `{y | a < y}` is acyclic, so is that of the punctured star of `a`. -/
theorem orderComplexAcyclic_puncturedStar_of_Ioi (a : P) (h : OrderComplexAcyclic R (Ioi a)) :
    OrderComplexAcyclic R (puncturedStar a) := by
  refine orderComplexAcyclic_of_subset R (B := Ioi a)
    (fun y hy ↦ ⟨mem_compl_singleton_iff.mpr (ne_of_gt hy), Or.inr hy.le⟩)
    (fun y hy hyB b hb ↦ ?_) h
  rcases hy.2 with h' | h'
  · exact Or.inl (h'.trans (le_of_lt hb))
  · exact absurd (lt_of_le_of_ne h' (Ne.symm (mem_compl_singleton_iff.mp hy.1))) hyB

/-- If the order complex of `{y | y < a}` is acyclic, so is that of the punctured star of `a`. -/
theorem orderComplexAcyclic_puncturedStar_of_Iio (a : P) (h : OrderComplexAcyclic R (Iio a)) :
    OrderComplexAcyclic R (puncturedStar a) := by
  refine orderComplexAcyclic_of_subset R (B := Iio a)
    (fun y hy ↦ ⟨mem_compl_singleton_iff.mpr (ne_of_lt hy), Or.inl hy.le⟩)
    (fun y hy hyB b hb ↦ ?_) h
  rcases hy.2 with h' | h'
  · exact absurd (lt_of_le_of_ne h' (mem_compl_singleton_iff.mp hy.1)) hyB
  · exact Or.inr ((le_of_lt hb).trans h')

end RemovePoint

/-! ### Singular homology -/

section Singular

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P] [Finite P]

/-- A quasi-isomorphism of order complexes induced by the inclusion of `U` gives a
quasi-isomorphism of singular chains. -/
theorem quasiIso_concreteSingularChainMap_inclSub {U : Set P}
    (h : QuasiIso (orderChainMap R (inclSub U))) :
    QuasiIso (concreteSingularChainMap R ⟨(Subtype.val : U → P), continuous_subtypeVal⟩) := by
  have := quasiIso_comparison R U
  have := quasiIso_comparison R P
  have hc : comparison R U ≫
      concreteSingularChainMap R ⟨(Subtype.val : U → P), continuous_subtypeVal⟩ =
        orderChainMap R (inclSub U) ≫ comparison R P :=
    comparison_naturality R (inclSub U) (OrderHomology.continuous_orderEmbedding _)
  have : QuasiIso (comparison R U ≫
      concreteSingularChainMap R ⟨(Subtype.val : U → P), continuous_subtypeVal⟩) := by
    rw [hc]
    infer_instance
  exact quasiIso_of_comp_left (comparison R U) _

/-- A quasi-isomorphism of order complexes induced by the inclusion of `U` gives isomorphisms on
singular homology. -/
theorem isIso_singularHomologyMap_of_quasiIso {U : Set P}
    (h : QuasiIso (orderChainMap R (inclSub U))) (n : ℕ) :
    IsIso (singularHomologyMap R ⟨(Subtype.val : U → P), continuous_subtypeVal⟩ n) := by
  have := quasiIso_concreteSingularChainMap_inclSub R h
  have hnat := singularHomologyIsoConcrete_naturality R
    ⟨(Subtype.val : U → P), continuous_subtypeVal⟩ n
  have heq : singularHomologyMap R ⟨(Subtype.val : U → P), continuous_subtypeVal⟩ n =
      (singularHomologyIsoConcrete R U n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R
          ⟨(Subtype.val : U → P), continuous_subtypeVal⟩) n ≫
        (singularHomologyIsoConcrete R P n).inv := by
    rw [← Category.assoc, ← hnat, Category.assoc, Iso.hom_inv_id, Category.comp_id]
    rfl
  rw [heq]
  infer_instance

/-- **Removing a point with acyclic punctured star preserves homology.** -/
theorem isIso_singularHomologyMap_compl_singleton (a : P)
    (h : OrderComplexAcyclic R (puncturedStar a)) (n : ℕ) :
    IsIso (singularHomologyMap R
      ⟨(Subtype.val : ({a}ᶜ : Set P) → P), continuous_subtypeVal⟩ n) :=
  isIso_singularHomologyMap_of_quasiIso R (quasiIso_orderChainMap_compl_singleton R a h) n

/-- **The weak-point lemma for homology (open version).** If the punctured minimal open set
`{y | a < y}` of `a` has trivial reduced homology with coefficients in a nontrivial ring `R`
(it is path connected and its homology vanishes in positive degrees), then the inclusion
`P \ {a} → P` induces isomorphisms on homology with coefficients in `R` in every degree. -/
theorem isIso_singularHomologyMap_compl_singleton_of_Ioi [Nontrivial R] (a : P)
    (h : PathConnectedSpace (Ioi a) ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R (Ioi a) n))
    (n : ℕ) :
    IsIso (singularHomologyMap R
      ⟨(Subtype.val : ({a}ᶜ : Set P) → P), continuous_subtypeVal⟩ n) :=
  isIso_singularHomologyMap_compl_singleton R a (orderComplexAcyclic_puncturedStar_of_Ioi R a
    ((acyclicOver_iff_orderComplexAcyclic R).mp h)) n

/-- **The weak-point lemma for homology (closed version).** If the punctured closure
`{y | y < a}` of `a` has trivial reduced homology with coefficients in a nontrivial ring `R`,
then the inclusion `P \ {a} → P` induces isomorphisms on homology with coefficients in `R` in
every degree. -/
theorem isIso_singularHomologyMap_compl_singleton_of_Iio [Nontrivial R] (a : P)
    (h : PathConnectedSpace (Iio a) ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R (Iio a) n))
    (n : ℕ) :
    IsIso (singularHomologyMap R
      ⟨(Subtype.val : ({a}ᶜ : Set P) → P), continuous_subtypeVal⟩ n) :=
  isIso_singularHomologyMap_compl_singleton R a (orderComplexAcyclic_puncturedStar_of_Iio R a
    ((acyclicOver_iff_orderComplexAcyclic R).mp h)) n

end Singular

end TopologyByExample.OrderHomologyR

namespace TopologyByExample.FiniteT0

open OrderHomologyR

variable (R : Type) [CommRing R] [Nontrivial R] {X : Type u} [TopologicalSpace X] [Finite X]
  [T0Space X]

/-- **The weak-point lemma for finite T₀ spaces (open version).** If the minimal open set of `x`
with `x` removed, `{y | y ⤳ x ∧ y ≠ x}`, has trivial reduced homology with coefficients in a
nontrivial ring `R`, then removing `x` induces isomorphisms on homology with coefficients in `R`
in every degree. -/
theorem isIso_singularHomologyMap_compl_singleton_of_open (x : X)
    (h : PathConnectedSpace {y : X | y ⤳ x ∧ y ≠ x} ∧
      ∀ n, 1 ≤ n → Subsingleton (SingularHomology R {y : X | y ⤳ x ∧ y ≠ x} n)) (n : ℕ) :
    IsIso (singularHomologyMap R
      ⟨(Subtype.val : ({x}ᶜ : Set X) → X), continuous_subtypeVal⟩ n) := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have hset : {y : X | y ⤳ x ∧ y ≠ x} = Ioi x := by
    ext y
    rw [mem_Ioi, lt_iff_le_and_ne]
    exact ⟨fun h ↦ ⟨h.1, Ne.symm h.2⟩, fun h ↦ ⟨h.1, Ne.symm h.2⟩⟩
  rw [hset] at h
  exact isIso_singularHomologyMap_compl_singleton_of_Ioi R x h n

/-- **The weak-point lemma for finite T₀ spaces (closed version).** If the closure of `x` with `x`
removed, `{y | x ⤳ y ∧ y ≠ x}`, has trivial reduced homology with coefficients in a nontrivial
ring `R`, then removing `x` induces isomorphisms on homology with coefficients in `R` in every
degree. -/
theorem isIso_singularHomologyMap_compl_singleton_of_closure (x : X)
    (h : PathConnectedSpace {y : X | x ⤳ y ∧ y ≠ x} ∧
      ∀ n, 1 ≤ n → Subsingleton (SingularHomology R {y : X | x ⤳ y ∧ y ≠ x} n)) (n : ℕ) :
    IsIso (singularHomologyMap R
      ⟨(Subtype.val : ({x}ᶜ : Set X) → X), continuous_subtypeVal⟩ n) := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have hset : {y : X | x ⤳ y ∧ y ≠ x} = Iio x := by
    ext y
    rw [mem_Iio, lt_iff_le_and_ne]
    exact Iff.rfl
  rw [hset] at h
  exact isIso_singularHomologyMap_compl_singleton_of_Iio R x h n

assert_standard_axioms TopologyByExample.OrderHomologyR.OrderComplexAcyclic.of_cover
assert_standard_axioms TopologyByExample.OrderHomologyR.orderComplexAcyclic_of_subset
assert_standard_axioms TopologyByExample.OrderHomologyR.quasiIso_orderChainMap_compl_singleton
assert_standard_axioms isIso_singularHomologyMap_compl_singleton_of_open
assert_standard_axioms isIso_singularHomologyMap_compl_singleton_of_closure

end TopologyByExample.FiniteT0
