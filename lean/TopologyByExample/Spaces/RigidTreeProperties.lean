/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DispersionExtension
public import TopologyByExample.Spaces.ThirdRoot
public import TopologyByExample.Spaces.DenseTree
public import TopologyByExample.Theorems.ApexConsequences
public import TopologyByExample.Theorems.ClosedChildren
public import TopologyByExample.Theorems.DenseApex
public import TopologyByExample.Theorems.BranchP
public import TopologyByExample.Theorems.CountableObstructions
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.OrderedCountableClosed

/-!
# The rigid labelled tree and its variants

The labelled tree `RigidTree.Tree` is the tree of finite words over a large
alphabet, with the vertices labelled by distinct uncountable cardinals. It is
rigid, every countable set in it is closed, and it has no isolated points.

Adjoining one point whose neighbourhoods are the sets with nowhere dense
complement gives `RigidTree.DenseExtension`; adjoining one point whose
neighbourhoods are the cofinite sets gives `RigidTree.CofiniteExtension`. In
both the new point is a dispersion point and every homeomorphism is the
identity.

This file records the properties of these spaces, of the tree with only its
dense open sets (`DenseTree.Y`), and of the tree with two or three roots
(`SecondRoot.X`, `ThirdRoot.X`), and of the rigid ordered tree `OrderedTree.X`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
Claude (Anthropic's AI model) moved it out of a solution file into the library, under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces

namespace RigidTree

/-- Every vertex label of the tree is uncountable. -/
instance fact_large : Fact (∀ x, ℵ₀ < BranchCard.k x) := ⟨BranchCard.large⟩

/-- The rigid labelled tree. -/
abbrev Tree := Branch.X BranchCard.k

/-- The rigid tree with a point whose neighbourhoods have nowhere dense complement. -/
abbrev DenseExtension := Dispersion.Y Tree true

/-- The rigid tree with a point whose neighbourhoods are cofinite. -/
abbrev CofiniteExtension := Dispersion.Y Tree false

instance rigidSpace : RigidSpace Tree := Branch.rigid _ BranchCard.bound BranchCard.inj

/-- The tree has no isolated points. -/
theorem crowded : ∀ x : Tree, ¬IsOpen ({x} : Set Tree) :=
  Branch.crowded _ BranchCard.bound

/-- The tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Tree := fun ⟨x, h⟩ ↦ crowded x h

instance base : Dispersion.Base Tree :=
  ⟨Branch.closed_countable _, not_hasIsolatedPoint⟩

/-- The tree is a P-space. -/
theorem pSpace : PSpace Tree := BranchCard.pSpace

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk : 2 ^ 𝔠 < #Tree :=
  BranchCard.huge.trans_le (mk_le_of_injective (f := fun i ↦ Branch.pt BranchCard.k [i])
    (fun _ _ he ↦ (List.cons.inj he).1))

/-- The alphabet of the tree has more than `𝔠` letters. -/
theorem continuum_lt_mk_alphabet : 𝔠 < #BranchCard.I := (Cardinal.cantor _).trans BranchCard.huge

instance uncountable : Uncountable Tree :=
  Cardinal.aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((Cardinal.cantor _).trans
    two_pow_continuum_lt_mk))

/-- Every countable subset of the tree is closed. -/
theorem closed_countable (A : Set Tree) (ha : A.Countable) : IsClosed A :=
  Branch.closed_countable _ A ha

instance anticompactSpace : AnticompactSpace Tree := CountableClosed.anticompact closed_countable

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Tree :=
  CountableClosed.sequentiallyDiscrete closed_countable

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#Tree ≤ 2 ^ 𝔠 := two_pow_continuum_lt_mk.not_ge

/-- The tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Tree := by
  obtain ⟨D, hD, _, _⟩ := Branch.closed_discrete
  exact CountableClosed.notLindelof D hD

/-- The tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :=
  Apex.notCCC id IsOpenEmbedding.id

/-- The tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Tree :=
  CountableClosed.notCountablyTight closed_countable crowded

/-- The tree is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Tree := BranchCard.not_pseudocompact

/-- The tree is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Tree :=
  CountableClosed.notWeaklyLocallyCompact closed_countable crowded

/-- The tree is not core-compact. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace Tree :=
  CountableClosed.notCoreCompact closed_countable crowded

/-- The tree is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Tree :=
  Apex.notLocallyConnected id IsOpenEmbedding.id crowded

/-- Both one-point extensions of the tree have more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk_extension (b : Bool) : 2 ^ 𝔠 < #(Dispersion.Y Tree b) :=
  two_pow_continuum_lt_mk.trans_le (mk_le_of_injective (Dispersion.incl_injective b))

instance uncountable_extension (b : Bool) : Uncountable (Dispersion.Y Tree b) :=
  (Dispersion.incl_injective b (X := Tree)).uncountable

instance : AnticompactSpace DenseExtension :=
  CountableClosed.anticompact Dispersion.closed_countable
instance : KCSquare DenseExtension := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace DenseExtension := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace DenseExtension := uniqueSequentialLimitsSpace_of_kcSpace
instance : UniqueSequentialLimitsSpace CofiniteExtension := Dispersion.unique_false
instance : TotallyPathDisconnectedSpace DenseExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
instance : TotallyPathDisconnectedSpace CofiniteExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace

/-- Neither one-point extension of the tree is Hausdorff. -/
theorem not_t2Space_extension (b : Bool) : ¬T2Space (Dispersion.Y Tree b) :=
  fun _ ↦ Dispersion.meet b (Branch.pt BranchCard.k [])
    (disjoint_nhds_nhds.mpr (by
      intro he
      have hr : Dispersion.apex Tree b ∈ range (Dispersion.incl b) := ⟨_, he.symm⟩
      simp [Dispersion.range_incl] at hr))

/-- Neither one-point extension of the tree has an isolated point. -/
theorem crowded_extension (b : Bool) : ∀ x : Dispersion.Y Tree b, ¬IsOpen ({x} : Set _) := by
  intro x hx
  have h := (isClopen_iff.mp (show IsClopen ({x} : Set (Dispersion.Y Tree b)) from
    ⟨isClosed_singleton, hx⟩))
  simp at h

/-- Neither one-point extension of the tree is totally disconnected. -/
theorem not_totallyDisconnectedSpace_extension (b : Bool) :
    ¬TotallyDisconnectedSpace (Dispersion.Y Tree b) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Dispersion.Y Tree b)
  exact hxy (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

/-- Neither one-point extension of the tree is normal. -/
theorem not_normalSpace_extension (b : Bool) : ¬NormalSpace (Dispersion.Y Tree b) :=
  Apex.notNormal _ _ (Dispersion.range_incl b) (Dispersion.meet b)

/-- Both one-point extensions of the tree are meagre in themselves. -/
theorem isMeagre_univ_extension (b : Bool) : IsMeagre (Set.univ : Set (Dispersion.Y Tree b)) := by
  apply Apex.meagre _ (Dispersion.embedding Tree b)
  rw [DenseRange, Dispersion.range_incl, ← interior_eq_empty_iff_dense_compl]
  by_contra he
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  have eq : x = Dispersion.apex Tree b := interior_subset hx
  exact crowded_extension b (Dispersion.apex Tree b) (isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    rw [show y = x from (mem_singleton_iff.mp hy).trans eq.symm]
    exact mem_interior_iff_mem_nhds.mp hx)

namespace DenseExtension

/-- The dense-point extension of the tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space DenseExtension := not_t2Space_extension true

/-- The dense-point extension of the tree is not normal. -/
theorem not_normalSpace : ¬NormalSpace DenseExtension := not_normalSpace_extension true

/-- The dense-point extension of the tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DenseExtension :=
  Apex.notLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace DenseExtension :=
  Apex.notHereditarilyLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace DenseExtension :=
  Apex.notParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace DenseExtension :=
  Apex.notHereditarilyParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not Baire. -/
theorem not_baireSpace : ¬BaireSpace DenseExtension :=
  Apex.notBaire (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬HasNontrivialConvergentSequence DenseExtension :=
  CountableClosed.noSequence Dispersion.closed_countable

/-- The dense-point extension of the tree has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum DenseExtension :=
  Apex.notWeight (Dispersion.incl true) (Dispersion.embedding Tree true) continuum_lt_mk_alphabet

/-- The dense-point extension of the tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  Apex.notCCC (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DenseExtension :=
  CountableClosed.notCountablyTight Dispersion.closed_countable (crowded_extension true)

/-- The dense-point extension of the tree is of the first category in itself. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DenseExtension) :=
  not_not_intro (isMeagre_univ_extension true)

/-- The dense-point extension of the tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#DenseExtension ≤ 2 ^ 𝔠 :=
  (two_pow_continuum_lt_mk_extension true).not_ge

end DenseExtension

end RigidTree

namespace SecondRoot

/-- The two-root tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space X :=
  fun _ ↦ notKC kcSpace_of_t2Space

end SecondRoot

namespace ThirdRoot

/-- The three-root tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X :=
  fun _ ↦ CountableClosed.notSeparable (Branch.closed_countable BranchCard.k)
    emb.separableSpace

/-- The three-root tree is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology X :=
  fun _ ↦ CountableClosed.notFirstCountable (Branch.closed_countable _) RigidTree.crowded
    emb.toIsEmbedding.firstCountableTopology

end ThirdRoot

namespace DenseTree

instance : AnticompactSpace Y := CountableClosed.anticompact closed
instance : SequentiallyDiscreteSpace Y := CountableClosed.sequentiallyDiscrete closed
instance : KCSquare Y := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace Y := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace Y := uniqueSequentialLimitsSpace_of_kcSpace

/-- The tree with only its dense open sets is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Y :=
  Apex.notLindelof _ OpenDense.bijective.1 RigidTree.crowded OpenDense.closed_image
    Branch.closed_discrete

/-- The tree with only its dense open sets has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Y := by
  rintro ⟨C, hb, hC⟩
  let g (x : Y) : Set C := {U | x ∈ U.val}
  have hi : Function.Injective g := by
    intro x y he
    by_contra hxy
    obtain ⟨U, hU, hx, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set Y) from hxy) isClosed_singleton.isOpen_compl
    have hy : (⟨U, hU⟩ : C) ∈ g y := he ▸ (show (⟨U, hU⟩ : C) ∈ g x from hx)
    exact hs hy rfl
  have hle := (mk_le_of_injective (OpenDense.bijective (A := RigidTree.Tree)).1).trans
    (mk_le_of_injective hi)
  rw [mk_set] at hle
  exact RigidTree.two_pow_continuum_lt_mk.not_ge (hle.trans (power_le_power_left two_ne_zero hC))

/-- The tree with only its dense open sets is not sober. -/
theorem not_soberSpace : ¬SoberSpace Y := OpenDense.notSober

/-- The tree with only its dense open sets has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Y := fun ⟨x, h⟩ ↦ crowded x h

/-- The tree with only its dense open sets is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Y :=
  CountableClosed.notCountablyTight closed crowded

end DenseTree

namespace OrderedTree

/-- The rigid ordered tree carries the order topology of a linear order. -/
theorem linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The rigid ordered tree is a P-space. -/
theorem pSpace : PSpace X := CountableClosed.pSpace closed

/-- The rigid ordered tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint X := fun ⟨x, h⟩ ↦ crowded x h

/-- The rigid ordered tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace X :=
  CountableClosed.notCountablyTight closed crowded

/-- The rigid ordered tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X := CountableClosed.notSeparable closed

/-- The rigid ordered tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#X ≤ 2 ^ 𝔠 := huge.not_ge

end OrderedTree

end TopologyByExample.Spaces
