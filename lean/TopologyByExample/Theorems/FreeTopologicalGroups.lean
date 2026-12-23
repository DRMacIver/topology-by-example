/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Ext
public import Mathlib.Data.Finsupp.SMulWithZero
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Order.Setoid.Basic
public import Mathlib.Topology.Algebra.Group.GroupTopology
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.TopologicalGroupDefinitions

/-!
# The Markov free and free abelian topological groups

For a topological space `X`:

* `FreeTopGroup X` is the free group on `X` with the finest group topology making the generator
  map `ι : X → FreeTopGroup X` continuous.
* `FreeAbelianTopGroup X` is the free abelian group on `X` (as `Multiplicative (X →₀ ℤ)`) with
  the finest group topology making `ι : X → FreeAbelianTopGroup X` continuous.

Main results:

* Universal properties `FreeTopGroup.continuous_lift` and `FreeAbelianTopGroup.continuous_lift`
  (with uniqueness `hom_ext`).
* Hausdorffness (`instT0Space`, `instT2Space`) for totally separated `X`, via homomorphisms to
  discrete free (abelian) groups on finite clopen partitions.
* Embedding of generators (`isEmbedding_ι`) for zero-dimensional `X`, via continuous extensions
  of clopen indicators valued in discrete `ℤ`.
* Satisfaction of the Markov universal properties `FreeTopGroup.isMarkovFreeTopGroup`,
  `FreeAbelianTopGroup.isFreeAbelianTopGroup`, `exists_isMarkovFreeTopGroup`, and
  `exists_isFreeAbelianTopGroup` for zero-dimensional `T₀` spaces.

Markov's theorem for arbitrary Tychonoff spaces is not formalized here; only the
zero-dimensional case is. The construction is the standard one (A. V. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, §7.1); the proofs are written for this
file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-! ### Auxiliary partition and free-group lemmas -/

private theorem freeGroup_map_eq_self_of_forall_mem_toWord {X : Type u} [DecidableEq X]
    (h : X → X) (w : FreeGroup X) (hw : ∀ p ∈ w.toWord, h p.1 = p.1) :
    FreeGroup.map h w = w := by
  conv_lhs => rw [← FreeGroup.mk_toWord (x := w)]
  rw [FreeGroup.map.mk]
  conv_rhs => rw [← FreeGroup.mk_toWord (x := w)]
  congr 1
  conv_rhs => rw [← List.map_id w.toWord]
  exact List.map_congr_left fun p hp => by rw [hw p hp]; rfl

private def setoidOfSet {X : Type u} (U : Set X) : Setoid X := Setoid.ker (· ∈ U)

private theorem isOpenSetoid_setoidOfSet {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) : ∀ x : X, IsOpen {y | setoidOfSet U y x} := by
  intro x
  by_cases hx : x ∈ U
  · have : {y | setoidOfSet U y x} = U := by
      ext y
      change ((y ∈ U) = (x ∈ U)) ↔ y ∈ U
      simp [hx]
    rw [this]; exact hU.isOpen
  · have : {y | setoidOfSet U y x} = Uᶜ := by
      ext y
      change ((y ∈ U) = (x ∈ U)) ↔ y ∈ Uᶜ
      simp [hx]
    rw [this]; exact hU.compl.isOpen

private theorem exists_isOpenSetoid_injOn {X : Type u} [TopologicalSpace X]
    [TotallySeparatedSpace X] (F : Finset X) :
    ∃ s : Setoid X, (∀ x, IsOpen {y | s y x}) ∧ Set.InjOn (Quotient.mk s) (F : Set X) := by
  classical
  have hsep : ∀ a b : X, ∃ U : Set X, IsClopen U ∧ (a ≠ b → a ∈ U ∧ b ∉ U) := by
    intro a b
    by_cases hab : a = b
    · exact ⟨univ, isClopen_univ, fun h => absurd hab h⟩
    · obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated hab
      exact ⟨U, hU, fun _ => ⟨ha, hb⟩⟩
  choose U hU hUsep using hsep
  let φ : X → (F → F → Prop) := fun y a b => y ∈ U a b
  refine ⟨Setoid.ker φ, fun x => ?_, fun a ha b hb hab => ?_⟩
  · have : {y | Setoid.ker φ y x} = ⋂ (a : F) (b : F), {y | setoidOfSet (U a b) y x} := by
      ext y
      simp only [mem_ofPred_eq, mem_iInter]
      change φ y = φ x ↔ ∀ (a b : F), (y ∈ U a b) = (x ∈ U a b)
      exact ⟨fun h a b => congrFun (congrFun h a) b, fun h => funext fun a => funext fun b => h a b⟩
    rw [this]
    exact isOpen_iInter_of_finite fun a => isOpen_iInter_of_finite fun b =>
      isOpenSetoid_setoidOfSet (hU a b) x
  · by_contra hne
    have hk : φ a = φ b := Quotient.exact hab
    have h1 := congrFun (congrFun hk ⟨a, ha⟩) ⟨b, hb⟩
    have h2 := hUsep a b hne
    simp only [φ] at h1
    exact h2.2 (h1 ▸ h2.1)

private theorem continuous_quotientMk_bot {X : Type u} [TopologicalSpace X] {s : Setoid X}
    (hs : ∀ x, IsOpen {y | s y x}) : Continuous[_, ⊥] (Quotient.mk s) := by
  refine @continuous_def _ _ _ ⊥ _ |>.2 fun U _ => ?_
  have : Quotient.mk s ⁻¹' U = ⋃ x ∈ Quotient.mk s ⁻¹' U, {y | s y x} := by
    ext y
    simp only [mem_preimage, mem_iUnion, exists_prop]
    exact ⟨fun hy => ⟨y, hy, Setoid.refl y⟩, fun ⟨x, hx, hyx⟩ => (Quotient.sound hyx) ▸ hx⟩
  rw [this]
  exact isOpen_biUnion fun x _ => hs x

/-! ### The Markov free topological group `FreeTopGroup` -/

/-- The free group on `X`, to be equipped with the Markov free topological group topology. -/
def FreeTopGroup (X : Type u) : Type u := FreeGroup X

namespace FreeTopGroup

variable {X : Type u}

instance : Group (FreeTopGroup X) := inferInstanceAs (Group (FreeGroup X))

/-- The identification with the abstract free group. -/
def toFreeGroup : FreeTopGroup X ≃* FreeGroup X := MulEquiv.refl _

/-- The generator map. -/
def ι (x : X) : FreeTopGroup X := toFreeGroup.symm (FreeGroup.of x)

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeTopGroup X) :=
  FreeGroup.of_injective

/-- The extension of a map to a group. -/
def lift {H : Type v} [Group H] (f : X → H) : FreeTopGroup X →* H :=
  (FreeGroup.lift f).comp toFreeGroup.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [Group H] (f : X → H) (x : X) : lift f (ι x) = f x :=
  FreeGroup.lift_apply_of

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [Group H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Monoid M] {φ ψ : FreeTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  FreeGroup.ext_hom φ ψ h

variable [TopologicalSpace X]

/-- The topology of the Markov free topological group: the infimum, in the lattice of group
topologies (where smaller means finer), of all group topologies for which `ι` is continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}) :=
  rfl

/-- The generator map is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `F(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `F(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism to a topological group is continuous if and only if its restriction to the
generators is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) : Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a topological group extends to a
continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-- Distinct words are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {w v : FreeTopGroup X}
    (hwv : w ≠ v) : ∃ (Q : Type u) (φ : FreeTopGroup X →* FreeGroup Q),
      Continuous[_, ⊥] φ ∧ φ w ≠ φ v := by
  classical
  let L : Finset X := ((toFreeGroup w).toWord ++ (toFreeGroup v).toWord).toFinset.image Prod.fst
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let φ : FreeTopGroup X →* FreeGroup (Quotient s) :=
    lift (fun x => FreeGroup.of (Quotient.mk s x))
  refine ⟨Quotient s, φ, ?_, ?_⟩
  · let _ : TopologicalSpace (FreeGroup (Quotient s)) := ⊥
    have : DiscreteTopology (FreeGroup (Quotient s)) := ⟨rfl⟩
    exact continuous_lift ((continuous_of_discreteTopology :
      Continuous (FreeGroup.of : Quotient s → FreeGroup (Quotient s))).comp
        (continuous_quotientMk_bot hs))
  · rcases isEmpty_or_nonempty X with hX | hX
    · exact absurd (Subsingleton.elim (α := FreeGroup X) _ _) hwv
    let g : Quotient s → X := Function.invFunOn (Quotient.mk s) (L : Set X)
    have hφ (u : FreeTopGroup X) : φ u = FreeGroup.map (Quotient.mk s) (toFreeGroup u) := by
      revert u
      refine DFunLike.congr_fun (hom_ext (ψ := (FreeGroup.map (Quotient.mk s)).comp
        toFreeGroup.toMonoidHom) fun x => ?_)
      change FreeGroup.lift _ (FreeGroup.of x) = FreeGroup.map _ (FreeGroup.of x)
      rw [FreeGroup.lift_apply_of, FreeGroup.map.of]
    have hback (u : FreeTopGroup X) (hu : ∀ p ∈ (toFreeGroup u).toWord, p.1 ∈ L) :
        FreeGroup.map g (φ u) = toFreeGroup u := by
      rw [hφ, FreeGroup.map.comp]
      exact freeGroup_map_eq_self_of_forall_mem_toWord _ _ fun p hp =>
        Function.invFunOn_eq (f := Quotient.mk s) ⟨p.1, hu p hp, rfl⟩ |> fun h =>
          hinj (Function.invFunOn_mem ⟨p.1, hu p hp, rfl⟩) (hu p hp) h
    intro h
    apply hwv
    have hw := hback w fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_left _ hp), rfl⟩
    have hv := hback v fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_right _ hp), rfl⟩
    rw [h] at hw
    exact toFreeGroup.injective (hw.symm.trans hv)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun w v hwv => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact hne' ((hwv.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeTopGroup X) := inferInstance

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `F(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeTopGroup X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeTopGroup

/-! ### The Markov free abelian topological group `FreeAbelianTopGroup` -/

/-- The free abelian group on `X`, as finitely supported integer-valued functions written
multiplicatively, to be equipped with the Markov free abelian topological group topology. -/
def FreeAbelianTopGroup (X : Type u) : Type u := Multiplicative (X →₀ ℤ)

namespace FreeAbelianTopGroup

variable {X : Type u}

instance : CommGroup (FreeAbelianTopGroup X) := inferInstanceAs (CommGroup (Multiplicative _))

/-- The identification with the multiplicative group of finitely supported functions. -/
def toFinsupp : FreeAbelianTopGroup X ≃* Multiplicative (X →₀ ℤ) := MulEquiv.refl _

/-- The generator map: the indicator function of a point. -/
def ι (x : X) : FreeAbelianTopGroup X := toFinsupp.symm (Multiplicative.ofAdd (Finsupp.single x 1))

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeAbelianTopGroup X) := fun _ _ h =>
  Finsupp.single_left_injective one_ne_zero (Multiplicative.ofAdd.injective h)

/-- The extension of a map to a commutative group. -/
def lift {H : Type v} [CommGroup H] (f : X → H) : FreeAbelianTopGroup X →* H :=
  (AddMonoidHom.toMultiplicativeLeft (Finsupp.liftAddHom fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x)))).comp toFinsupp.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [CommGroup H] (f : X → H) (x : X) : lift f (ι x) = f x := by
  change Additive.toMul (Finsupp.liftAddHom (fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x))) (Finsupp.single x 1)) = f x
  rw [Finsupp.liftAddHom_apply_single]
  simp

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [CommGroup H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms to a group that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Group M] {φ ψ : FreeAbelianTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ := by
  have key : φ.comp toFinsupp.symm.toMonoidHom = ψ.comp toFinsupp.symm.toMonoidHom := by
    refine Finsupp.mulHom_ext fun x n => ?_
    have hs : Multiplicative.ofAdd (Finsupp.single x n) =
        Multiplicative.ofAdd (Finsupp.single x (1 : ℤ)) ^ n := by
      rw [← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    simp only [MonoidHom.coe_comp, MulEquiv.coe_toMonoidHom, Function.comp_apply, hs, map_zpow]
    exact congrArg (· ^ n) (h x)
  ext g
  exact DFunLike.congr_fun key (toFinsupp g)

variable [TopologicalSpace X]

/-- The topology of the Markov free abelian topological group: the infimum, in the lattice of
group topologies (where smaller means finer), of all group topologies for which `ι` is
continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeAbelianTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology of `A(X)` as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}) :=
  rfl

/-- The generator map `X → A(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeAbelianTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `A(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeAbelianTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeAbelianTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `A(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism from `A(X)` to a topological group is continuous if and only if its
restriction to `X` is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) :
    Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a commutative topological group extends
to a continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-- Distinct elements are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {g h : FreeAbelianTopGroup X}
    (hgh : g ≠ h) : ∃ (Q : Type u) (φ : FreeAbelianTopGroup X →* Multiplicative (Q →₀ ℤ)),
      Continuous[_, ⊥] φ ∧ φ g ≠ φ h := by
  classical
  let L : Finset X := (toFinsupp g).toAdd.support ∪ (toFinsupp h).toAdd.support
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let _ : TopologicalSpace (Multiplicative (Quotient s →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Quotient s →₀ ℤ)) := ⟨rfl⟩
  let φ : FreeAbelianTopGroup X →* Multiplicative (Quotient s →₀ ℤ) :=
    lift fun x => Multiplicative.ofAdd (Finsupp.single (Quotient.mk s x) 1)
  refine ⟨Quotient s, φ, continuous_lift ((continuous_of_discreteTopology :
    Continuous fun q : Quotient s => Multiplicative.ofAdd (Finsupp.single q (1 : ℤ))).comp
      (continuous_quotientMk_bot hs)), ?_⟩
  have hφ (u : FreeAbelianTopGroup X) :
      φ u = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (toFinsupp u).toAdd) := by
    revert u
    refine DFunLike.congr_fun (hom_ext (ψ := (AddMonoidHom.toMultiplicative
      (Finsupp.mapDomain.addMonoidHom (Quotient.mk s))).comp toFinsupp.toMonoidHom)
      fun x => ?_)
    change φ (ι x) = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (Finsupp.single x 1))
    rw [Finsupp.mapDomain_single]
    exact lift_ι _ x
  intro heq
  rw [hφ, hφ] at heq
  apply hgh
  refine toFinsupp.injective (Multiplicative.toAdd.injective ?_)
  exact Finsupp.mapDomain_injOn (L : Set X) hinj
    (fun x hx => Finset.mem_union_left _ hx) (fun x hx => Finset.mem_union_right _ hx)
    (Multiplicative.ofAdd.injective heq)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeAbelianTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun g h hgh => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (Multiplicative (Q →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Q →₀ ℤ)) := ⟨rfl⟩
  exact hne' ((hgh.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeAbelianTopGroup X) := inferInstance

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `A(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeAbelianTopGroup X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeAbelianTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeAbelianTopGroup

/-! ### Existence for zero-dimensional `T₀` spaces -/

section Existence

variable {X : Type} [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X]

/-- A zero-dimensional `T₀` space is totally separated. -/
theorem totallySeparatedSpace_of_zeroDimensional : TotallySeparatedSpace X := inferInstance

/-- The Markov free topological group of a zero-dimensional `T₀` space has the universal property
of the Markov free topological group. -/
theorem FreeTopGroup.isMarkovFreeTopGroup :
    IsMarkovFreeTopGroup X (FreeTopGroup X) FreeTopGroup.ι := by
  refine ⟨inferInstance, inferInstance, FreeTopGroup.isEmbedding_ι, ?_⟩
  intro H _ _ hH _ f hf
  let _ := hH
  refine ⟨FreeTopGroup.lift f, ⟨FreeTopGroup.continuous_lift hf, FreeTopGroup.lift_ι f⟩, ?_⟩
  exact fun ψ hψ => FreeTopGroup.hom_ext fun x => (hψ.2 x).trans (FreeTopGroup.lift_ι f x).symm

/-- The Markov free abelian topological group of a zero-dimensional `T₀` space has the universal
property of the Markov free abelian topological group. -/
theorem FreeAbelianTopGroup.isFreeAbelianTopGroup :
    IsTopologicalGroup (FreeAbelianTopGroup X) ∧ T2Space (FreeAbelianTopGroup X) ∧
    IsEmbedding (FreeAbelianTopGroup.ι : X → FreeAbelianTopGroup X) ∧
    ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
        ∃! φ : FreeAbelianTopGroup X →* H,
          Continuous φ ∧ ∀ x : X, φ (FreeAbelianTopGroup.ι x) = f x := by
  refine ⟨inferInstance, inferInstance, FreeAbelianTopGroup.isEmbedding_ι, ?_⟩
  intro H _ _ hH _ f hf
  let _ := hH
  refine ⟨FreeAbelianTopGroup.lift f,
    ⟨FreeAbelianTopGroup.continuous_lift hf, FreeAbelianTopGroup.lift_ι f⟩, ?_⟩
  exact fun ψ hψ => FreeAbelianTopGroup.hom_ext fun x =>
    (hψ.2 x).trans (FreeAbelianTopGroup.lift_ι f x).symm

/-- Every zero-dimensional `T₀` space has a Markov free topological group. -/
theorem exists_isMarkovFreeTopGroup :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (ι : X → G),
      IsMarkovFreeTopGroup X G ι :=
  ⟨FreeTopGroup X, _, _, _, FreeTopGroup.isMarkovFreeTopGroup⟩

/-- Every zero-dimensional `T₀` space has a Markov free abelian topological group. -/
theorem exists_isFreeAbelianTopGroup :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (ι : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
      ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
        IsTopologicalGroup H → T2Space H → ∀ f : X → H, Continuous f →
          ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x :=
  ⟨FreeAbelianTopGroup X, _, _, _, FreeAbelianTopGroup.isFreeAbelianTopGroup⟩

end Existence

end TopologyByExample
