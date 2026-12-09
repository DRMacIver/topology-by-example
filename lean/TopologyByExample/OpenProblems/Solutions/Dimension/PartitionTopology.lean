/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.LindelofNarrow
public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
public import Mathlib.Topology.Algebra.OpenSubgroup

/-!
# Partition topologies on free Boolean groups

Let `P` be a family of equivalence relations on a set `X`. For `s ∈ P` the quotient map
`X → X / s` induces a homomorphism `FreeBoolean X →* FreeBoolean (X / s)` whose kernel is the
subgroup `H_s` of the elements meeting every class of `s` in an even number of points. The
*partition topology* `partTopology P` is the coarsest topology making all these homomorphisms
continuous for the discrete topologies on their targets. This file proves:

* `isTopologicalGroup_partTopology` and `nonarchimedeanGroup_partTopology`: it is a group topology
  in which the finite intersections of the subgroups `H_s`, `s ∈ P`, form a neighbourhood base of
  the identity (`nhds_one_partTopology`) consisting of open subgroups.
* `continuous_ι_partTopology`: if the classes of every `s ∈ P` are open in a topology on `X`, the
  generator map is continuous; `t2Space_partTopology`: the topology is Hausdorff as soon as every
  nontrivial element has a nontrivial image under one of the homomorphisms.
* `linTopology_eq_partTopology`: the linear topology is the partition topology of the family of
  all partitions into open sets. Hence the free Boolean group with the linear topology is a
  nonarchimedean group, and it is Lindelöf whenever every finite power of `X` is
  (`lindelofSpace_linFreeBoolean`).
* The *Cantor group* `CantorFreeBoolean`: the free Boolean group over the Cantor set `ℕ → Bool`
  with the partition topology of the partitions `levelSetoid n` ("agree on the first `n`
  coordinates"). It is a Hausdorff, `σ`-compact, second-countable nonarchimedean group, in which
  the Cantor set sits continuously (`continuous_ιK`). Distinct sequences differ at a coordinate,
  so a finite set of sequences is separated by some `levelSetoid n`; the group is the union of the
  continuous images of the compact powers of the Cantor set under the word maps; and its
  identity has the countable neighbourhood base of the subgroups `H_{levelSetoid n}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.FreeBoolean
open scoped Filter

namespace TopologyByExample.Dimension

universe u

variable {X : Type u}

/-! ### Partition topologies -/

/-- If `s` refines `t`, the subgroup `H_s` is contained in `H_t`. -/
theorem partitionSubgroup_mono {s t : Setoid X} (h : s ≤ t) :
    partitionSubgroup s ≤ partitionSubgroup t := by
  intro g hg
  let q : Quotient s → Quotient t :=
    Quotient.lift (Quotient.mk t) fun _ _ hab => Quotient.sound (h hab)
  have hq : (Quotient.mk t : X → Quotient t) = q ∘ Quotient.mk s := rfl
  rw [partitionSubgroup, MonoidHom.mem_ker] at hg ⊢
  rw [hq, map_comp, MonoidHom.comp_apply, hg, map_one]

/-- The partition topology of a family `P` of equivalence relations on `X`: the coarsest topology
on `FreeBoolean X` for which every homomorphism `FreeBoolean X →* FreeBoolean (X / s)` with
`s ∈ P` is continuous for the discrete topology on the target. -/
@[instance_reducible]
def partTopology (P : Set (Setoid X)) : TopologicalSpace (FreeBoolean X) :=
  ⨅ s ∈ P, TopologicalSpace.induced (map (Quotient.mk s)) ⊥

variable {P : Set (Setoid X)}

/-- A partition topology is finer than the topology induced by each of its homomorphisms. -/
theorem partTopology_le_induced {s : Setoid X} (hs : s ∈ P) :
    partTopology P ≤ TopologicalSpace.induced (map (Quotient.mk s)) ⊥ :=
  iInf₂_le s hs

/-- The cosets of the subgroups `H_s`, `s ∈ P`, are open in the partition topology. -/
theorem isOpen_partTopology_coset {s : Setoid X} (hs : s ∈ P) (g : FreeBoolean X) :
    IsOpen[partTopology P] {h | map (Quotient.mk s) h = map (Quotient.mk s) g} :=
  (TopologicalSpace.le_def.1 (partTopology_le_induced hs)) _
    ⟨{map (Quotient.mk s) g}, trivial, rfl⟩

/-- The subgroups `H_s`, `s ∈ P`, are open in the partition topology. -/
theorem isOpen_partTopology_partitionSubgroup {s : Setoid X} (hs : s ∈ P) :
    IsOpen[partTopology P] (partitionSubgroup s : Set (FreeBoolean X)) := by
  have := isOpen_partTopology_coset hs 1
  rw [map_one] at this
  exact this

variable (P) in
/-- A partition topology is a group topology. -/
theorem isTopologicalGroup_partTopology :
    @IsTopologicalGroup (FreeBoolean X) (partTopology P) _ := by
  refine isTopologicalGroup_iInf fun s => isTopologicalGroup_iInf fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  exact isTopologicalGroup_induced (map (Quotient.mk s))

variable (P) in
/-- The neighbourhood filter of the identity in a partition topology is generated by the
subgroups `H_s`, `s ∈ P`. -/
theorem nhds_one_partTopology :
    @nhds (FreeBoolean X) (partTopology P) 1 =
      ⨅ s ∈ P, 𝓟 (partitionSubgroup s : Set (FreeBoolean X)) := by
  rw [partTopology, nhds_iInf]
  refine iInf_congr fun s => ?_
  rw [nhds_iInf]
  refine iInf_congr fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  rw [nhds_induced, nhds_discrete, map_one, ← Filter.principal_singleton, Filter.comap_principal]
  rfl

/-- A set is a neighbourhood of the identity in a partition topology if and only if it contains
the intersection of the subgroups `H_s` over a finite subset of `P`. -/
theorem mem_nhds_one_partTopology {U : Set (FreeBoolean X)} :
    U ∈ @nhds (FreeBoolean X) (partTopology P) 1 ↔
      ∃ I : Set (Setoid X), I.Finite ∧ I ⊆ P ∧
        ⋂ s ∈ I, (partitionSubgroup s : Set (FreeBoolean X)) ⊆ U := by
  rw [nhds_one_partTopology, Filter.mem_biInf_principal]
  rfl

variable (P) in
/-- A partition topology makes the free Boolean group a nonarchimedean group. -/
theorem nonarchimedeanGroup_partTopology :
    @NonarchimedeanGroup (FreeBoolean X) _ (partTopology P) := by
  let _ := partTopology P
  have := isTopologicalGroup_partTopology P
  refine { is_nonarchimedean := fun U hU => ?_ }
  obtain ⟨I, hIf, hIP, hIU⟩ := mem_nhds_one_partTopology.1 hU
  let H : Subgroup (FreeBoolean X) := ⨅ s ∈ I, partitionSubgroup s
  have hH : (H : Set (FreeBoolean X)) = ⋂ s ∈ I, (partitionSubgroup s : Set _) := by
    simp [H]
  have hmem : (H : Set (FreeBoolean X)) ∈ 𝓝 (1 : FreeBoolean X) :=
    mem_nhds_one_partTopology.2 ⟨I, hIf, hIP, hH.ge⟩
  exact ⟨⟨H, Subgroup.isOpen_of_mem_nhds H hmem⟩, hH ▸ hIU⟩

/-- If the classes of every `s ∈ P` are open, the generator map is continuous for the partition
topology. -/
theorem continuous_ι_partTopology [TopologicalSpace X] (h : ∀ s ∈ P, IsOpenSetoid s) :
    Continuous[_, partTopology P] (ι : X → FreeBoolean X) := by
  refine continuous_iInf_rng.2 fun s => continuous_iInf_rng.2 fun hsP => ?_
  have hs := h s hsP
  rw [continuous_induced_rng]
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  refine continuous_discrete_rng.2 fun k => ?_
  by_cases hk : k ∈ range (ι : Quotient s → FreeBoolean (Quotient s))
  · obtain ⟨c, rfl⟩ := hk
    induction c using Quotient.inductionOn with
    | h x =>
      have : (map (Quotient.mk s) ∘ ι) ⁻¹' {ι (Quotient.mk s x)} = {y | s y x} := by
        ext y
        simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff, ι_inj,
          mem_ofPred_eq]
        exact Quotient.eq
      rw [this]
      exact hs x
  · have : (map (Quotient.mk s) ∘ ι) ⁻¹' {k} = ∅ := by
      ext y
      simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff,
        mem_empty_iff_false, iff_false]
      exact fun h => hk ⟨_, h⟩
    rw [this]
    exact isOpen_empty

/-- A partition topology is Hausdorff if every nontrivial element has a nontrivial image under
one of the homomorphisms induced by the members of `P`. -/
theorem t2Space_partTopology
    (h : ∀ g : FreeBoolean X, g ≠ 1 → ∃ s ∈ P, map (Quotient.mk s) g ≠ 1) :
    @T2Space (FreeBoolean X) (partTopology P) := by
  let _ := partTopology P
  refine ⟨fun g k hgk => ?_⟩
  obtain ⟨s, hs, hne⟩ := h (g * k) (by
    intro h'
    exact hgk (by rw [← mul_left_cancel_iff (a := g), mul_self, h']))
  refine ⟨_, _, isOpen_partTopology_coset hs g, isOpen_partTopology_coset hs k, rfl, rfl, ?_⟩
  refine Set.disjoint_left.2 fun m hm hm' => hne ?_
  simp only [mem_ofPred_eq] at hm hm'
  rw [map_mul, ← hm, ← hm', mul_self]

/-- The linear topology is the partition topology of the family of all open partitions. -/
theorem linTopology_eq_partTopology [TopologicalSpace X] :
    linTopology X = partTopology {s : Setoid X | IsOpenSetoid s} :=
  rfl

/-! ### The linear topology -/

instance [TopologicalSpace X] : NonarchimedeanGroup (LinFreeBoolean X) :=
  nonarchimedeanGroup_partTopology {s : Setoid X | IsOpenSetoid s}

/-- If every finite power of `X` is Lindelöf, so is the free Boolean group over `X` with the
linear topology. -/
theorem lindelofSpace_linFreeBoolean [TopologicalSpace X]
    (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) : LindelofSpace (LinFreeBoolean X) :=
  have := FreeBoolean.lindelofSpace h
  LindelofSpace.of_continuous_surjective continuous_toLin toLin.surjective

/-! ### The Cantor group -/

/-- The partition of the Cantor set `ℕ → Bool` into the classes of sequences agreeing on the
first `n` coordinates. -/
def levelSetoid (n : ℕ) : Setoid (ℕ → Bool) :=
  Setoid.ker fun (x : ℕ → Bool) (i : Fin n) => x i

/-- Two sequences are related by `levelSetoid n` iff they agree on the first `n` coordinates. -/
theorem levelSetoid_rel_iff {n : ℕ} {x y : ℕ → Bool} :
    levelSetoid n x y ↔ ∀ i < n, x i = y i := by
  change (fun i : Fin n => x i) = (fun i : Fin n => y i) ↔ _
  exact ⟨fun h i hi => congrFun h ⟨i, hi⟩, fun h => funext fun i => h i i.isLt⟩

/-- The classes of `levelSetoid n` are open in the Cantor set. -/
theorem isOpenSetoid_levelSetoid (n : ℕ) : IsOpenSetoid (levelSetoid n) := by
  intro x
  have : {y | levelSetoid n y x} =
      (fun (y : ℕ → Bool) (i : Fin n) => y i) ⁻¹' {fun i : Fin n => x i} := by
    ext y
    exact Iff.rfl
  rw [this]
  exact (isOpen_discrete _).preimage (continuous_pi fun i => continuous_apply _)

/-- A finite set of sequences is separated by some `levelSetoid n`. -/
theorem exists_levelSetoid_injOn (F : Finset (ℕ → Bool)) :
    ∃ n, Set.InjOn (Quotient.mk (levelSetoid n)) (F : Set (ℕ → Bool)) := by
  classical
  have hd : ∀ a b : ℕ → Bool, ∃ i, a ≠ b → a i ≠ b i := fun a b => by
    by_cases hab : a = b
    · exact ⟨0, fun h => absurd hab h⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 hab
      exact ⟨i, fun _ => hi⟩
  choose d hd using hd
  refine ⟨(F ×ˢ F).sup fun p => d p.fst p.snd + 1, fun a ha b hb hab => ?_⟩
  by_contra hne
  have hle : d a b + 1 ≤ (F ×ˢ F).sup fun p => d p.fst p.snd + 1 :=
    Finset.le_sup (f := fun p => d p.fst p.snd + 1) (b := (a, b)) (Finset.mem_product.2 ⟨ha, hb⟩)
  exact hd a b hne (levelSetoid_rel_iff.1 (Quotient.exact hab) _ (by omega))

/-- The free Boolean group over the Cantor set, with the partition topology of the partitions
`levelSetoid n`. -/
def CantorFreeBoolean : Type := FreeBoolean (ℕ → Bool)

namespace CantorFreeBoolean

instance : CommGroup CantorFreeBoolean := inferInstanceAs (CommGroup (FreeBoolean (ℕ → Bool)))

instance instTopologicalSpace : TopologicalSpace CantorFreeBoolean :=
  partTopology (Set.range levelSetoid)

instance : IsTopologicalGroup CantorFreeBoolean :=
  isTopologicalGroup_partTopology _

instance : NonarchimedeanGroup CantorFreeBoolean :=
  nonarchimedeanGroup_partTopology _

instance : T2Space CantorFreeBoolean := by
  classical
  refine t2Space_partTopology fun g hg => ?_
  obtain ⟨n, hinj⟩ := exists_levelSetoid_injOn (support g)
  refine ⟨_, mem_range_self n, fun h => hg ?_⟩
  have := congrArg support h
  rw [support_map hinj, support_one, Finset.image_eq_empty, support_eq_empty] at this
  exact this

end CantorFreeBoolean

/-- The generator map of the Cantor group. -/
def ιK : (ℕ → Bool) → CantorFreeBoolean := ι

theorem continuous_ιK : Continuous ιK :=
  continuous_ι_partTopology fun _ ⟨n, hn⟩ => hn ▸ isOpenSetoid_levelSetoid n

/-- The subgroups `H_{levelSetoid n}` are open in the Cantor group. -/
theorem isOpen_cantor_partitionSubgroup (n : ℕ) :
    IsOpen (X := CantorFreeBoolean)
      (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) :=
  isOpen_partTopology_partitionSubgroup (mem_range_self n)

/-- The word map `(ℕ → Bool)ⁿ → K`. -/
def wordK (n : ℕ) : (Fin n → (ℕ → Bool)) → CantorFreeBoolean := word n

/-- The word maps into the Cantor group are continuous. -/
theorem continuous_wordK (n : ℕ) : Continuous (wordK n) :=
  show Continuous fun w : Fin n → (ℕ → Bool) => ∏ i, ιK (w i) from
  continuous_finsetProd _ fun i _ => continuous_ιK.comp (continuous_apply i)

namespace CantorFreeBoolean

instance : SigmaCompactSpace CantorFreeBoolean :=
  ⟨⟨fun n => range (wordK n),
    fun n => isCompact_range (continuous_wordK n), iUnion_range_word⟩⟩

/-- The subgroups `H_{levelSetoid n}` generate the neighbourhood filter of the identity of the
Cantor group. -/
theorem nhds_one_eq :
    𝓝 (1 : CantorFreeBoolean) =
      ⨅ n : ℕ, 𝓟 (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) := by
  rw [show 𝓝 (1 : CantorFreeBoolean) = _ from nhds_one_partTopology (Set.range levelSetoid),
    iInf_range]

instance : (𝓝 (1 : CantorFreeBoolean)).IsCountablyGenerated :=
  nhds_one_eq ▸ Filter.isCountablyGenerated_seq _

instance : SecondCountableTopology CantorFreeBoolean :=
  secondCountableTopology_of_lindelofSpace

end CantorFreeBoolean

end TopologyByExample.Dimension
