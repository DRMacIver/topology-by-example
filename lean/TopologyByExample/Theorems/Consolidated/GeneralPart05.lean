/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Algebra.Order.Group.OrderIso
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.LinearPMap
public import Mathlib.Logic.Function.DependsOn
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Bounds.OrderIso
public import Mathlib.Order.CompactlyGenerated.Basic
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Directed
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.OrdConnectedComponent
public import Mathlib.Order.Interval.Set.OrderIso
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.LeftRight
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Separation
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Submetrizable

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart05`

Consolidated from 28 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1927/Hausdorff.lean
section _Consolidated_001

/-!
# Lindelöf Hausdorff paratopological groups have countable Hausdorff number

Let `L` be a Hausdorff paratopological group (multiplication jointly continuous) that is a
Lindelöf space, and let `U` be an open neighbourhood of `1`. We show that there is a countable
family `(W k)` of open neighbourhoods of `1` such that every `y` with `y ∈ W k * (W k)⁻¹` for all
`k` lies in `U`. In M. Tkachenko's terminology the *Hausdorff number* `Hs L` is countable; this
is stated in M. Tkachenko, *Topology Appl.* 156 (2009), Proposition 2.4, and quoted in
M. Tkachenko's 2019 report in *Questions Answers Gen. Topology* 37. We did not read the 2009
paper: the argument below is a reconstruction (outlined in a literature report written with
OpenAI Codex), not taken from it.

For `x ∉ U`, the Hausdorff property gives an open `V ∋ 1` with `x V ∩ V = ∅`, and joint
continuity gives an open `W ∋ 1` with `W W ⊆ V`; then no point of `x W` lies in `W W⁻¹`.
The closed set `Uᶜ` is Lindelöf, so countably many of the open sets `x W` cover it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1927

open Set Filter Topology

universe u

variable {L : Type u} [Group L] [TopologicalSpace L]

/-- In a Hausdorff group with jointly continuous multiplication, a point `x ≠ 1` has an open
neighbourhood `W` of `1` such that no point of `x W` lies in `W W⁻¹`. -/
theorem exists_nhd_not_mem_mul_inv [T2Space L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {x : L} (hx : x ≠ 1) :
    ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, x * w * b ≠ a := by
  obtain ⟨P, Q, hP, hQ, hxP, h1Q, hPQ⟩ := t2_separation hx
  have hleft : Continuous fun z : L => x * z := hL.comp (continuous_const.prodMk continuous_id)
  set V : Set L := Q ∩ (fun z => x * z) ⁻¹' P with hV
  have hVo : IsOpen V := hQ.inter (hP.preimage hleft)
  have h1V : (1 : L) ∈ V := ⟨h1Q, by simpa using hxP⟩
  have hmem : (fun p : L × L => p.1 * p.2) ⁻¹' V ∈ 𝓝 ((1 : L), (1 : L)) :=
    hL.continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hmem
  refine ⟨interior (u ∩ v), isOpen_interior,
    mem_interior_iff_mem_nhds.2 (inter_mem hu hv), ?_⟩
  intro w hw a ha b hb hab
  have hw' := interior_subset hw
  have ha' := interior_subset ha
  have hb' := interior_subset hb
  have hwb : w * b ∈ V := huv (mk_mem_prod hw'.1 hb'.2)
  have ha1 : a * 1 ∈ V := huv (mk_mem_prod ha'.1 (mem_of_mem_nhds hv))
  rw [mul_one] at ha1
  have hxP' : x * (w * b) ∈ P := hwb.2
  rw [← mul_assoc, hab] at hxP'
  exact hPQ.ne_of_mem hxP' ha1.1 rfl

/-- **Countable Hausdorff number.** In a Lindelöf Hausdorff group with jointly continuous
multiplication, every open neighbourhood `U` of `1` admits a countable family `W` of open
neighbourhoods of `1` such that `⋂ k, W k * (W k)⁻¹ ⊆ U` (stated with `y * b = a` in place of
`y = a * b⁻¹`). -/
theorem exists_countable_mul_inv_subset [T2Space L] [LindelofSpace L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {U : Set L} (hU : IsOpen U) (h1U : (1 : L) ∈ U) :
    ∃ (κ : Type u) (_ : Countable κ) (W : κ → Set L), (∀ k, IsOpen (W k) ∧ (1 : L) ∈ W k) ∧
      ∀ y : L, (∀ k, ∃ a ∈ W k, ∃ b ∈ W k, y * b = a) → y ∈ U := by
  have hW : ∀ x : (Uᶜ : Set L), ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, (x : L) * w * b ≠ a := fun x =>
    exists_nhd_not_mem_mul_inv hL (fun h => x.property (h ▸ h1U))
  choose W hWo hW1 hWx using hW
  have hinv : ∀ x : L, Continuous fun z : L => x⁻¹ * z := fun x =>
    hL.comp (continuous_const.prodMk continuous_id)
  obtain ⟨r, hr, hcover⟩ := hU.isClosed_compl.isLindelof.elim_countable_subcover
    (fun x : (Uᶜ : Set L) => (fun z => (x : L)⁻¹ * z) ⁻¹' W x)
    (fun x => (hWo x).preimage (hinv x))
    (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, by simpa using hW1 ⟨x, hx⟩⟩)
  have : Countable r := hr.to_subtype
  refine ⟨r, inferInstance, fun k => W k, fun k => ⟨hWo k, hW1 k⟩, ?_⟩
  intro y hy
  by_contra hyU
  obtain ⟨x, hxr, hyx⟩ := mem_iUnion₂.1 (hcover hyU)
  obtain ⟨a, ha, b, hb, hab⟩ := hy ⟨x, hxr⟩
  refine hWx x _ hyx a ha b hb ?_
  simpa [mul_assoc] using hab

end TopologyByExample.OpenProblems.Solutions.TbeOp1927

end
end _Consolidated_001

-- Source: TbeOp1944/CountableDecomposition.lean
section _Consolidated_002

/-!
# Every abelian group embeds in a direct sum of countable groups

We prove that every abelian group `A` admits an injective homomorphism into a direct sum
`⨁ i, C i` of countable abelian groups (`exists_injective_directSum`).

The usual route is through the structure theorem for divisible groups: `A` embeds in its divisible
hull, which is a direct sum of copies of `ℚ` and of Prüfer groups. We avoid the structure theorem.
The group `A` embeds in the divisible group `CharacterModule A → AddCircle (1 : ℚ)`, since
characters separate points. In any divisible abelian group `D`, a maximal independent family of
countable divisible subgroups (it exists by Zorn's lemma) generates `D`: its supremum `S` is
divisible, hence injective (Baer's criterion), so `S` is a retract of `D`; the kernel of a
retraction is divisible, and if it contained a nonzero element, the countable divisible subgroup
generated by iterated roots of that element could be added to the family. The independent family
then exhibits `D` as an internal direct sum of countable groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944.CountableDecomposition

universe u

variable {D : Type*} [AddCommGroup D]

/-- A `ℤ`-submodule is *divisible* if every element has an `n`-th root in it for each `n ≠ 0`. -/
def IsDivisibleSubmodule (N : Submodule ℤ D) : Prop :=
  ∀ x ∈ N, ∀ n : ℤ, n ≠ 0 → ∃ y ∈ N, n • y = x

/-- The supremum of divisible submodules is divisible. -/
theorem isDivisibleSubmodule_sSup {s : Set (Submodule ℤ D)}
    (h : ∀ N ∈ s, IsDivisibleSubmodule N) : IsDivisibleSubmodule (sSup s) := by
  intro x hx
  rw [sSup_eq_iSup'] at hx ⊢
  refine Submodule.iSup_induction _ (motive := fun x =>
    ∀ n : ℤ, n ≠ 0 → ∃ y ∈ ⨆ N : s, (N : Submodule ℤ D), n • y = x) hx ?_ ?_ ?_
  · intro N x hx n hn
    obtain ⟨y, hy, rfl⟩ := h N N.property x hx n hn
    exact ⟨y, Submodule.mem_iSup_of_mem N hy, rfl⟩
  · exact fun n _ => ⟨0, zero_mem _, smul_zero n⟩
  · intro x y hx hy n hn
    obtain ⟨a, ha, rfl⟩ := hx n hn
    obtain ⟨b, hb, rfl⟩ := hy n hn
    exact ⟨a + b, add_mem ha hb, smul_add n a b⟩

/-- Adding an element disjoint from the supremum preserves independence (in a modular lattice). -/
theorem sSupIndep_insert_of_disjoint {α : Type*} [CompleteLattice α] [IsModularLattice α]
    {s : Set α} {c : α} (hs : sSupIndep s) (hc : Disjoint c (sSup s)) (hcs : c ∉ s) :
    sSupIndep (insert c s) := by
  intro a ha
  rcases ha with rfl | ha
  · refine hc.mono_right (sSup_le_sSup ?_)
    rintro x ⟨hx1, hx2⟩
    exact hx1.resolve_left hx2
  · have h1 : Disjoint a (sSup (s \ {a})) := hs ha
    have h2 : Disjoint (a ⊔ sSup (s \ {a})) c := by
      refine hc.symm.mono_left (sup_le (le_sSup ha) (sSup_le_sSup Set.sdiff_subset))
    refine (h1.disjoint_sup_right_of_disjoint_sup_left h2).mono_right (sSup_le ?_)
    rintro x ⟨hx1 | hx1, hx2⟩
    · exact hx1 ▸ le_sup_right
    · exact le_sup_of_le_left (le_sSup ⟨hx1, hx2⟩)

/-- Given a submodule `T` with a root function `ρ` that stays in `T`, every element of `T` lies in
a countable divisible submodule contained in `T`. -/
theorem exists_countable_divisible {T : Submodule ℤ D} (ρ : D → ℤ → D)
    (hρ : ∀ y ∈ T, ∀ n : ℤ, n ≠ 0 → n • ρ y n = y) (hρT : ∀ y ∈ T, ∀ n, ρ y n ∈ T)
    {t : D} (ht : t ∈ T) :
    ∃ C : Submodule ℤ D, Countable C ∧ IsDivisibleSubmodule C ∧ t ∈ C ∧ C ≤ T := by
  let f : List ℤ → D := fun l => l.foldr (fun n y => ρ y n) t
  have hf_cons : ∀ n l, f (n :: l) = ρ (f l) n := fun _ _ => rfl
  have hfT : ∀ l, f l ∈ T := by
    intro l
    induction l with
    | nil => exact ht
    | cons n l ih => rw [hf_cons]; exact hρT _ ih n
  refine ⟨Submodule.span ℤ (Set.range f), ?_, ?_, Submodule.subset_span ⟨[], rfl⟩, ?_⟩
  · rw [← Finsupp.range_linearCombination]
    exact (Set.countable_range (Finsupp.linearCombination ℤ f)).to_subtype
  · intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨l, rfl⟩ := hx
      intro n hn
      exact ⟨f (n :: l), Submodule.subset_span ⟨_, rfl⟩, by rw [hf_cons]; exact hρ _ (hfT l) n hn⟩
    | zero => exact fun n _ => ⟨0, zero_mem _, smul_zero n⟩
    | add x y _ _ hx hy =>
      intro n hn
      obtain ⟨a, ha, rfl⟩ := hx n hn
      obtain ⟨b, hb, rfl⟩ := hy n hn
      exact ⟨a + b, add_mem ha hb, smul_add n a b⟩
    | smul k x _ hx =>
      intro n hn
      obtain ⟨a, ha, rfl⟩ := hx n hn
      exact ⟨k • a, Submodule.smul_mem _ k ha, smul_comm n k a⟩
  · rw [Submodule.span_le]
    rintro _ ⟨l, rfl⟩
    exact hfT l

/-- The families of countable divisible submodules that are independent. -/
def Admissible (s : Set (Submodule ℤ D)) : Prop :=
  (∀ N ∈ s, Countable N ∧ IsDivisibleSubmodule N) ∧ sSupIndep s

/-- In a divisible abelian group, a maximal admissible family has supremum `⊤`. -/
theorem sSup_eq_top_of_maximal [DivisibleBy D ℤ] {m : Set (Submodule ℤ D)}
    (hm : Maximal Admissible m) : sSup m = ⊤ := by
  set S := sSup m with hS_def
  have hSdiv : IsDivisibleSubmodule S := isDivisibleSubmodule_sSup fun N hN => (hm.1.1 N hN).2
  let _ : DivisibleBy S ℤ := divisibleByOfSMulRightSurj S ℤ fun {n} hn y => by
    obtain ⟨z, hz, hzy⟩ := hSdiv y y.property n hn
    exact ⟨⟨z, hz⟩, Subtype.ext hzy⟩
  obtain ⟨r, hr⟩ := (Module.Baer.of_divisible S).extension_property_addMonoidHom
    S.subtype.toAddMonoidHom Subtype.val_injective (AddMonoidHom.id S)
  have hr' : ∀ s : S, r s = s := fun s => DFunLike.congr_fun hr s
  by_contra hne
  obtain ⟨x, -, hxS⟩ := exists_mem_notMem_of_lt (lt_top_iff_ne_top.2 hne)
  let T : Submodule ℤ D := LinearMap.ker r.toIntLinearMap
  have hmemT : ∀ y, y ∈ T ↔ r y = 0 := fun y => Iff.rfl
  have hretr : ∀ d : D, d - (r d : D) ∈ T := by
    intro d
    rw [hmemT, map_sub, hr', sub_self]
  let ρ : D → ℤ → D := fun y n => DivisibleBy.div y n - (r (DivisibleBy.div y n) : D)
  have hρ : ∀ y ∈ T, ∀ n : ℤ, n ≠ 0 → n • ρ y n = y := by
    intro y hy n hn
    have hy' : r y = 0 := hy
    simp only [ρ, smul_sub]
    rw [← Submodule.coe_smul, ← map_zsmul, DivisibleBy.div_cancel y hn, hy',
      Submodule.coe_zero, sub_zero]
  have hρT : ∀ y ∈ T, ∀ n, ρ y n ∈ T := fun y _ n => hretr _
  have htT : x - (r x : D) ∈ T := hretr x
  obtain ⟨C, hCc, hCd, htC, hCT⟩ := exists_countable_divisible ρ hρ hρT htT
  have hdisjTS : Disjoint T S := by
    rw [Submodule.disjoint_def]
    intro z hzT hzS
    have h1 : r z = 0 := hzT
    have h2 := hr' ⟨z, hzS⟩
    rw [h1] at h2
    exact (congrArg Subtype.val h2).symm
  have hdisj : Disjoint C S := hdisjTS.mono_left hCT
  have ht0 : x - (r x : D) ≠ 0 := by
    intro h
    exact hxS (sub_eq_zero.1 h ▸ (r x).property)
  have hCm : C ∉ m := by
    intro hC
    have hCS : C ≤ S := le_sSup hC
    exact ht0 (Submodule.disjoint_def.1 hdisj _ htC (hCS htC))
  have hadm : Admissible (insert C m) := by
    refine ⟨?_, sSupIndep_insert_of_disjoint hm.1.2 hdisj hCm⟩
    rintro N (rfl | hN)
    · exact ⟨hCc, hCd⟩
    · exact hm.1.1 N hN
  exact hCm (hm.2 hadm (Set.subset_insert C m) (Set.mem_insert C m))

/-- Every divisible abelian group is generated by an independent family of countable
submodules. -/
theorem exists_sSupIndep_countable [DivisibleBy D ℤ] :
    ∃ s : Set (Submodule ℤ D), (∀ N ∈ s, Countable N) ∧ sSupIndep s ∧ sSup s = ⊤ := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {s : Set (Submodule ℤ D) | Admissible s}
    (fun c hcS hc _ => by
    refine ⟨⋃₀ c, ⟨?_, iSupIndep_sUnion_of_directed hc.directedOn fun a ha => (hcS ha).2⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    rintro N ⟨s, hs, hN⟩
    exact (hcS hs).1 N hN) ∅ ⟨fun _ h => h.elim, sSupIndep_empty⟩
  exact ⟨m, fun N hN => (hm.1.1 N hN).1, hm.1.2, sSup_eq_top_of_maximal hm⟩

/-- Evaluation of characters: the canonical map of `A` into a product of copies of `ℚ ⧸ ℤ`. -/
def evalCharacters (A : Type*) [AddCommGroup A] :
    A →+ (CharacterModule A → AddCircle (1 : ℚ)) where
  toFun a χ := χ a
  map_zero' := funext fun χ => map_zero χ
  map_add' a b := funext fun χ => map_add χ a b

/-- Characters separate the points of an abelian group. -/
theorem evalCharacters_injective (A : Type*) [AddCommGroup A] :
    Function.Injective (evalCharacters A) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  by_contra h
  obtain ⟨χ, hχ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero h
  exact hχ (congr_fun ha χ)

/-- **Every abelian group embeds in a direct sum of countable abelian groups.** -/
theorem exists_injective_directSum (A : Type u) [AddCommGroup A] :
    ∃ (I : Type u) (C : I → Type u) (_ : ∀ i, AddCommGroup (C i)) (_ : ∀ i, Countable (C i))
      (f : A →+ DirectSum I C), Function.Injective f := by
  classical
  set D := CharacterModule A → AddCircle (1 : ℚ)
  obtain ⟨s, hsc, hsi, hst⟩ := exists_sSupIndep_countable (D := D)
  have hint : DirectSum.IsInternal fun i : s => (i : Submodule ℤ D) :=
    DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top ((sSupIndep_iff s).1 hsi)
      (by rw [← sSup_eq_iSup']; exact hst)
  let e := AddEquiv.ofBijective _ hint
  refine ⟨s, fun i => (i : Submodule ℤ D), fun _ => inferInstance, fun i => hsc i i.property,
    e.symm.toAddMonoidHom.comp (evalCharacters A), ?_⟩
  exact e.symm.injective.comp (evalCharacters_injective A)

end TopologyByExample.OpenProblems.Solutions.TbeOp1944.CountableDecomposition

end
end _Consolidated_002

-- Source: TbeOp1984/HyperspaceLimits.lean
section _Consolidated_003

/-!
# Hyperspaces commute with sequential compact inverse limits

A compact set in the limit is determined by its coordinate images. Conversely, compatible
nonempty compact sets are precisely the coordinate images of their restricted inverse limit.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1984

open SequentialInverseLimit

/-- Sending a nonempty compact set to its continuous image. -/
def expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q] (f : C(P, Q)) :
    C(NonemptyCompacts P, NonemptyCompacts Q) :=
  ⟨NonemptyCompacts.map f f.continuous, f.continuous.nonemptyCompacts_map⟩

/-- The hyperspace map of a compact-to-Hausdorff surjection is surjective. -/
theorem surjective_expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
    [CompactSpace P] [T2Space Q] (f : C(P, Q)) (hf : Surjective f) : Surjective (expMap f) := by
  intro B
  let A : NonemptyCompacts P :=
    ⟨⟨f ⁻¹' (B : Set Q), (B.isCompact.isClosed.preimage f.continuous).isCompact⟩,
      B.nonempty.preimage hf⟩
  exact ⟨A, SetLike.coe_injective (image_preimage_eq _ hf)⟩

variable {P : ℕ → Type} [∀ n, TopologicalSpace (P n)]
variable (f : ∀ n, C(P (n + 1), P n))

private def imageFamily :
    C(NonemptyCompacts (Limit f), Limit (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n))) :=
  lift _ (fun n => expMap (projection f n)) fun n A =>
    SetLike.coe_injective (bonding_image_projection f (A : Set (Limit f)) n)

variable [∀ n, T2Space (P n)]

private theorem injective_imageFamily : Injective (imageFamily f) := by
  intro A B he
  have eqn (n : ℕ) : projection f n '' (A : Set (Limit f)) = projection f n '' B :=
    congrArg (fun u => ((projection (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n)) n u) : Set (P n))) he
  apply SetLike.ext
  intro x
  change x ∈ (A : Set (Limit f)) ↔ x ∈ (B : Set (Limit f))
  rw [mem_compact_iff_projections f A.isCompact,
    mem_compact_iff_projections f B.isCompact]
  simp_rw [eqn]

private theorem surjective_imageFamily : Surjective (imageFamily f) := by
  intro a
  let S (n : ℕ) := (a.val n : Set (P n))
  have he (n : ℕ) : f n '' S (n + 1) = S n :=
    congrArg SetLike.coe (a.property n)
  have hS (n : ℕ) : MapsTo (f n) (S (n + 1)) (S n) :=
    fun x hx => he n ▸ mem_image_of_mem _ hx
  let g := restrictBonding f S hS
  let j := restrictInclusion f S hS
  have hg (n : ℕ) : Surjective (g n) := by
    intro y
    have hy : y.val ∈ f n '' S (n + 1) := (he n).symm ▸ y.property
    obtain ⟨x, hx, hx'⟩ := hy
    exact ⟨⟨x, hx⟩, Subtype.ext hx'⟩
  let (n : ℕ) : CompactSpace (S n) := (a.val n).toCompactSpace
  let (n : ℕ) : Nonempty (S n) := (a.val n).toNonempty
  let A : NonemptyCompacts (Limit f) :=
    ⟨⟨range j, isCompact_range j.continuous⟩, range_nonempty _⟩
  refine ⟨A, Subtype.ext (funext fun n => SetLike.ext fun x => ?_)⟩
  change x ∈ projection f n '' range j ↔ x ∈ S n
  constructor
  · rintro ⟨_, ⟨z, rfl⟩, rfl⟩
    exact (z.val n).property
  · intro hx
    obtain ⟨z, hz⟩ := surjective_projection (X := fun n => S n) g hg n ⟨x, hx⟩
    exact ⟨j z, mem_range_self _, congrArg Subtype.val hz⟩

/-- The nonempty compact subsets of a compact Hausdorff inverse limit form the inverse
limit of the nonempty hyperspaces of its stages. -/
def expLimitHomeo [∀ n, CompactSpace (P n)] :
    NonemptyCompacts (Limit f) ≃ₜ
      Limit (X := fun n => NonemptyCompacts (P n)) (fun n => expMap (f n)) :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (imageFamily f) ⟨injective_imageFamily f, surjective_imageFamily f⟩)
    (imageFamily f).continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp1984

end
end _Consolidated_003

-- Source: TbeOp2007/SubmetrizableDieudonne.lean
section _Consolidated_004

/-!
# Tychonoff submetrizable spaces are Dieudonné complete

A space is *Dieudonné complete* if its topology is induced by a complete uniformity. We prove
that a completely regular space admitting a continuous injection into a metric space is
Dieudonné complete; in particular every completely regular submetrizable space is.

This is a standard fact, stated without proof for instance by F. Lin and C. Liu (*On
paratopological groups*, arXiv:1302.4190, after Corollary 3.9). The proof here is our own
write-up of a standard argument. Let `ι : X → M` be a continuous injection into a metric space
and `M̂` the completion of `M`. Embed `X` into the complete uniform space `M̂ × ℝ ^ C(X, ℝ)` by
`x ↦ (ι x, (f x)_f)`. The real coordinates alone already induce the topology of a completely
regular space, so the map is a topological embedding, and the uniformity pulled back along it
is compatible. It is complete as soon as the image is closed. Let `(y, g)` lie in the closure of
the image, and let `F` be the trace on `X` of the neighbourhood filter of `(y, g)`.

* If `y` is not of the form `ι x`, then `x ↦ 1 / d(ι x, y)` is a continuous real function
  which is unbounded along `F`, while its coordinate converges along `F`.
* If `y = ι x₀` but `g f ≠ f x₀` for some `f`, put `ε = |g f - f x₀| / 2`. Then
  `x ↦ max 0 (|f x - f x₀| - ε) / d(ι x, ι x₀)` vanishes near `x₀`, so it is continuous, and it
  is again unbounded along `F`.

Both cases are impossible, so `(y, g)` is the image of `x₀`.

## Main results

* `SubmetrizableDieudonne.exists_completeSpace_of_injective`: a completely regular space with a
  continuous injection into a metric space admits a compatible complete uniformity.
* `SubmetrizableDieudonne.exists_completeSpace`: the same for completely regular submetrizable
  spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne

universe u

/-- A real function tending to a finite limit along a nontrivial filter is not eventually
above every bound. -/
theorem false_of_tendsto_of_eventually_lt {X : Type*} {F : Filter X} [F.NeBot] {k : X → ℝ}
    {c : ℝ} (hk : Tendsto k F (𝓝 c)) (hR : ∀ R : ℝ, ∀ᶠ x in F, R < k x) : False := by
  have h1 : ∀ᶠ x in F, k x < c + 1 := hk (Iio_mem_nhds (lt_add_one c))
  obtain ⟨x, hx1, hx2⟩ := (h1.and (hR (c + 1))).exists
  exact lt_asymm hx1 hx2

/-- A quotient whose numerator stays above a positive constant and whose positive denominator
tends to `0` is eventually above every bound. -/
theorem eventually_lt_div {X : Type*} {F : Filter X} {n δ : X → ℝ} {a : ℝ} (ha : 0 < a)
    (hn : ∀ᶠ x in F, a < n x) (hδ : Tendsto δ F (𝓝 0)) (hpos : ∀ᶠ x in F, 0 < δ x) (R : ℝ) :
    ∀ᶠ x in F, R < n x / δ x := by
  have hb : (0 : ℝ) < |R| + 1 := by positivity
  filter_upwards [hn, hpos, hδ (Iio_mem_nhds (div_pos ha hb))] with x hnx hδx hδε
  have h1 : δ x * (|R| + 1) < a := (lt_div_iff₀ hb).1 hδε
  have h2 : |R| + 1 < a / δ x := (lt_div_iff₀ hδx).2 (by linarith)
  calc R ≤ |R| := le_abs_self R
    _ < |R| + 1 := lt_add_one _
    _ < a / δ x := h2
    _ ≤ n x / δ x := by gcongr

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- The embedding of `X` into the product of the completion of `M` with `ℝ ^ C(X, ℝ)`. -/
noncomputable def embed (ι : X → M) (x : X) : UniformSpace.Completion M × (C(X, ℝ) → ℝ) :=
  ((ι x : UniformSpace.Completion M), fun f ↦ f x)

variable {ι : X → M}

/-- The embedding is continuous. -/
theorem continuous_embed (hι : Continuous ι) : Continuous (embed ι) :=
  ((UniformSpace.Completion.continuous_coe M).comp hι).prodMk
    (continuous_pi fun f ↦ f.continuous)

/-- For a completely regular space the embedding induces the topology. -/
theorem induced_embed [CompletelyRegularSpace X] (hι : Continuous ι) :
    TopologicalSpace.induced (embed ι) inferInstance = ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 (continuous_embed hι))
  rw [TopologicalSpace.le_def]
  intro s hs
  rw [isOpen_induced_iff]
  refine ⟨⋃ g ∈ {g : C(X, ℝ) | ∀ y, g y < 1 → y ∈ s}, {p | p.2 g < 1},
    isOpen_biUnion fun g _ ↦ isOpen_lt ((continuous_apply g).comp continuous_snd)
      continuous_const, ?_⟩
  ext y
  simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, exists_prop, embed]
  constructor
  · rintro ⟨g, hg, hgy⟩
    exact hg y hgy
  · intro hy
    obtain ⟨f, hf, hfy, hf1⟩ :=
      CompletelyRegularSpace.completely_regular y sᶜ hs.isClosed_compl fun h ↦ h hy
    refine ⟨⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf⟩, fun z hz ↦ ?_, by simp [hfy]⟩
    by_contra hzs
    have hfz : f z = 1 := hf1 hzs
    simp [hfz] at hz

/-- If `ι` is injective, the image of the embedding is closed. -/
theorem isClosed_range_embed (hι : Continuous ι) (hinj : Injective ι) :
    IsClosed (range (embed ι)) := by
  refine closure_subset_iff_isClosed.1 fun p hp ↦ ?_
  set F := comap (embed ι) (𝓝 p)
  have hF : F.NeBot := comap_neBot fun t ht ↦ by
    obtain ⟨_, htp, x, rfl⟩ := mem_closure_iff_nhds.1 hp t ht
    exact ⟨x, htp⟩
  have hΦ : Tendsto (embed ι) F (𝓝 p) := tendsto_comap
  have h1 : Tendsto (fun x ↦ (ι x : UniformSpace.Completion M)) F (𝓝 p.1) :=
    (continuous_fst.tendsto p).comp hΦ
  have h2 : ∀ f : C(X, ℝ), Tendsto f F (𝓝 (p.2 f)) := fun f ↦
    ((continuous_apply f).tendsto _).comp ((continuous_snd.tendsto p).comp hΦ)
  have hcι : Continuous fun x ↦ (ι x : UniformSpace.Completion M) :=
    (UniformSpace.Completion.continuous_coe M).comp hι
  by_cases hp1 : ∃ x₀, (ι x₀ : UniformSpace.Completion M) = p.1
  · obtain ⟨x₀, hx₀⟩ := hp1
    refine ⟨x₀, Prod.ext hx₀ (funext fun f ↦ ?_)⟩
    by_contra hne
    change f x₀ ≠ p.2 f at hne
    set ε := |p.2 f - f x₀| / 2 with hε_def
    have hε : 0 < ε := half_pos (abs_pos.2 (sub_ne_zero.2 (Ne.symm hne)))
    set n : X → ℝ := fun x ↦ max 0 (|f x - f x₀| - ε) with hn_def
    set δ : X → ℝ := fun x ↦ dist (ι x) (ι x₀) with hδ_def
    have hk : Continuous fun x ↦ n x / δ x := by
      refine continuous_iff_continuousAt.2 fun x ↦ ?_
      by_cases hx : x = x₀
      · subst hx
        have hc : Continuous fun y ↦ |f y - f x| := (f.continuous.sub continuous_const).abs
        have hO : IsOpen {y | |f y - f x| < ε} := isOpen_lt hc continuous_const
        refine (continuousAt_const : ContinuousAt (fun _ : X ↦ (0 : ℝ)) x).congr
          (Filter.eventuallyEq_of_mem (hO.mem_nhds (by simpa using hε)) fun y hy ↦ ?_)
        have hy' : |f y - f x| < ε := hy
        simp [hn_def, max_eq_left (by linarith : |f y - f x| - ε ≤ 0)]
      · exact ((continuous_const.max ((f.continuous.sub continuous_const).abs.sub
          continuous_const)).continuousAt).div (hι.dist continuous_const).continuousAt
          (dist_ne_zero.2 (hinj.ne hx))
    have hn : ∀ᶠ x in F, ε / 2 < n x := by
      have ht : Tendsto (fun x ↦ |f x - f x₀| - ε) F (𝓝 (|p.2 f - f x₀| - ε)) :=
        (((h2 f).sub_const _).abs).sub_const _
      have hlt : ε / 2 < |p.2 f - f x₀| - ε := by linarith
      filter_upwards [ht (Ioi_mem_nhds hlt)] with x hx
      exact lt_of_lt_of_le hx (le_max_right _ _)
    have hδ : Tendsto δ F (𝓝 0) := by
      have := tendsto_iff_dist_tendsto_zero.1 (hx₀ ▸ h1)
      simpa [hδ_def, UniformSpace.Completion.dist_eq] using this
    have hpos : ∀ᶠ x in F, 0 < δ x := hn.mono fun x hx ↦ dist_pos.2 fun h ↦ by
      have hx' : n x = 0 := by simp [hn_def, hinj h, hε.le]
      linarith
    exact false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩)
      (eventually_lt_div (half_pos hε) hn hδ hpos)
  · exfalso
    have hne : ∀ x, dist (ι x : UniformSpace.Completion M) p.1 ≠ 0 := fun x h ↦
      hp1 ⟨x, dist_eq_zero.1 h⟩
    have hk : Continuous fun x ↦ 1 / dist (ι x : UniformSpace.Completion M) p.1 :=
      continuous_const.div (hcι.dist continuous_const) hne
    refine false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩) (eventually_lt_div one_half_pos
      (Eventually.of_forall fun _ ↦ one_half_lt_one) (tendsto_iff_dist_tendsto_zero.1 h1)
      (Eventually.of_forall fun x ↦ (dist_nonneg.lt_of_ne (hne x).symm)))

/-- **Tychonoff spaces with a continuous injection into a metric space are Dieudonné
complete.** -/
theorem exists_completeSpace_of_injective [CompletelyRegularSpace X] (hι : Continuous ι)
    (hinj : Injective ι) :
    ∃ u : UniformSpace X, u.toTopologicalSpace = ‹TopologicalSpace X› ∧ @CompleteSpace X u := by
  refine ⟨UniformSpace.comap (embed ι) inferInstance, ?_, ?_⟩
  · rw [UniformSpace.toTopologicalSpace_comap]
    exact induced_embed hι
  · let := UniformSpace.comap (embed ι) inferInstance
    exact (completeSpace_iff_isComplete_range (f := embed ι)
      (isUniformInducing_iff_uniformSpace.2 rfl)).2 (isClosed_range_embed hι hinj).isComplete

/-- A submetrizable space admits a continuous injection into a metric space. -/
theorem exists_metricSpace_injective {Y : Type u} [TopologicalSpace Y] [SubmetrizableSpace Y] :
    ∃ (N : Type u) (_ : MetricSpace N) (j : Y → N), Continuous j ∧ Injective j := by
  obtain ⟨t', hle, hmet⟩ := SubmetrizableSpace.exists_metrizable_le (X := Y)
  exact ⟨Y, @TopologicalSpace.metrizableSpaceMetric Y t' hmet, id, continuous_id_of_le hle,
    injective_id⟩

/-- **Tychonoff submetrizable spaces are Dieudonné complete.** -/
theorem exists_completeSpace {Y : Type u} [TopologicalSpace Y] [CompletelyRegularSpace Y]
    [SubmetrizableSpace Y] :
    ∃ u : UniformSpace Y, u.toTopologicalSpace = ‹TopologicalSpace Y› ∧ @CompleteSpace Y u := by
  obtain ⟨N, _, j, hj, hinj⟩ := exists_metricSpace_injective (Y := Y)
  exact exists_completeSpace_of_injective hj hinj

end TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne

end
end _Consolidated_004

-- Source: TbeOp2156/Cubic.lean
section _Consolidated_005

/-!
# Polynomial identities at the cubic Bernoulli parameter

An integral polynomial identity at the parameter transfers to every root of the cubic,
including its root modulo five.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

/-- The cubic polynomial defining the parameter in Mauldin's question. -/
@[expose] noncomputable def cubic : ℤ[X] := X ^ 3 + X ^ 2 - 1

private theorem cubic_monic : cubic.Monic := by
  unfold cubic
  monicity <;> decide

private theorem cubic_natDegree : cubic.natDegree = 3 := by
  unfold cubic
  compute_degree!

private theorem cubic_irreducible : Irreducible cubic := by
  apply (cubic_monic.irreducible_iff_roots_eq_zero_of_degree_le_three
    (by rw [cubic_natDegree]; decide) (by rw [cubic_natDegree])).mpr
  rw [roots_eq_zero_iff_not_isRoot cubic_monic.ne_zero]
  intro k h
  have h₁ : k ^ 2 * (k + 1) = 1 := by
    simp only [cubic, IsRoot, eval_sub, eval_add, eval_pow, eval_X, eval_one] at h
    linarith only [h, show k ^ 2 * (k + 1) = k ^ 3 + k ^ 2 by ring]
  rcases lt_trichotomy k 0 with hneg | rfl | hpos
  · have := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg k) (show k + 1 ≤ 0 by omega)
    omega
  · norm_num at h₁
  · have := mul_le_mul_of_nonneg_right (show 1 ≤ k + 1 by omega) (sq_nonneg k)
    nlinarith [sq_nonneg (k - 1)]

/-- Every integral polynomial identity at the real parameter holds at every root of its cubic. -/
theorem transfer_zero {r : ℝ} (hr : r ^ 3 + r ^ 2 - 1 = 0) {p : ℤ[X]}
    (hp : aeval r p = 0) {A : Type*} [CommRing A] (x : A)
    (hx : x ^ 3 + x ^ 2 - 1 = 0) : aeval x p = 0 := by
  have he : aeval r cubic = 0 := by simpa [cubic] using hr
  have hi : IsIntegral ℤ r := ⟨cubic, cubic_monic, he⟩
  obtain ⟨q, hq⟩ := minpoly.isIntegrallyClosed_dvd hi he
  have hqu : IsUnit q := (cubic_irreducible.isUnit_or_isUnit hq).resolve_left
    (minpoly.not_isUnit ℤ r)
  have hd : cubic ∣ p := by
    rw [hq]
    exact (associated_mul_unit_right _ _ hqu).dvd_iff_dvd_left.mp
      (minpoly.isIntegrallyClosed_dvd hi hp)
  obtain ⟨v, rfl⟩ := hd
  simp [cubic, hx]

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_005

-- Source: TbeOp2203/Local.lean
section _Consolidated_006

/-!
# Local dependence of maps into the remainder

We prove the two-factor case with target ℕ* of Theorem 4 of I. Farah,
*Nonhomogeneity in products with βℕ-spaces* (doi:10.1016/j.topol.2007.02.012).
Each clopen test of the values of a map on a compact product admits an infinite
subsequence of identical rows along any sequence of first coordinates. Countable
clopen separation in ℕ* allows us to test infinitely many disjoint regions at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

local notation "S" => StoneCechRemainder

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
variable {f : A × B → S}

/-- A clopen test is constant along an infinite subsequence of rows, uniformly in
the column. At a cluster point a single neighborhood works for every column. -/
private theorem equal_rows [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (C : Clopens S) (x : ℕ → A) :
    ∃ k : ℕ → ℕ, StrictMono k ∧
      ∀ i j y, f (x (k i), y) ∈ C ↔ f (x (k j), y) ∈ C := by
  obtain ⟨a, ha⟩ := exists_clusterPt_of_compactSpace (map x atTop)
  let g : A × B → S := fun p ↦ f (a, p.2)
  have hg : Continuous g := hf.comp (continuous_const.prodMk continuous_snd)
  have ho : IsOpen {p | f p ∈ C ↔ g p ∈ C} := by
    have h := C.isClopen.preimage hf
    have h' := C.isClopen.preimage hg
    convert ((h.inter h').union (h.compl.inter h'.compl)).isOpen using 1
    ext p
    simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
    tauto
  obtain ⟨u, v, hu, -, hau, hv, huv⟩ :=
    generalized_tube_lemma (isCompact_singleton (x := a)) isCompact_univ ho (by
      rintro ⟨z, y⟩ ⟨hz : z = a, -⟩
      subst z
      exact Iff.rfl)
  have hfreq : ∃ᶠ z in map x atTop, z ∈ u :=
    ha.frequently (hu.mem_nhds (hau (mem_singleton a)))
  obtain ⟨k, hk, hk'⟩ := extraction_of_frequently_atTop (frequently_map.mp hfreq)
  have hrow (i : ℕ) (y : B) : f (x (k i), y) ∈ C ↔ f (a, y) ∈ C :=
    huv (show (x (k i), y) ∈ u ×ˢ v from ⟨hk' i, hv (mem_univ _)⟩)
  exact ⟨k, hk, fun i j y ↦ (hrow i y).trans (hrow j y).symm⟩

/-- Two disjoint countable families can be tested simultaneously. -/
private theorem separate (U V : ℕ → Clopens S)
    (h : ∀ i j, Disjoint (U i : Set S) (V j)) :
    ∃ C : Clopens S, (∀ i, (U i : Set S) ⊆ C) ∧ (∀ i, (V i : Set S) ⊆ (C : Set S)ᶜ) := by
  obtain ⟨C, hC, hC'⟩ := StoneCechRemainder.countableSeparation U V
    (disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr (h i))
  exact ⟨C, fun i ↦ (subset_iUnion _ i).trans hC, fun i ↦ (subset_iUnion _ i).trans hC'⟩

/-- Separate the even and odd shells. -/
private theorem alternate {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ C : Clopens S, (∀ i, (U (2 * i) : Set S) ⊆ C) ∧
      (∀ i, (U (2 * i + 1) : Set S) ⊆ (C : Set S)ᶜ) :=
  separate (fun i ↦ U (2 * i)) (fun i ↦ U (2 * i + 1)) fun i j ↦ h _ _ (by omega)

/-- Retain infinitely many shells inside one clopen set missing a prescribed point. -/
private theorem thin (s : S) {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ (k : ℕ → ℕ) (C : Clopens S), StrictMono k ∧ s ∉ C ∧ ∀ i, (U (k i) : Set S) ⊆ C := by
  obtain ⟨C, h₀, h₁⟩ := alternate h
  by_cases hs : s ∈ C
  · exact ⟨fun i ↦ 2 * i + 1, ⟨_, C.isClopen.compl⟩, by intro i j hij; dsimp; omega,
      fun h' ↦ h' hs, h₁⟩
  · exact ⟨fun i ↦ 2 * i, C, by intro i j hij; dsimp; omega, hs, h₀⟩

/-- Within a clopen set collect finitely many prescribed values, except for the
distinguished point, into a clopen set avoiding that point. -/
private theorem collect (s : S) {V : Set S} (hV : IsClopen V) {F : Set S} (hF : F.Finite) :
    ∃ T : Clopens S, s ∉ T ∧ (T : Set S) ⊆ V ∧ ∀ z ∈ F, z ∈ V → z ≠ s → z ∈ T := by
  obtain ⟨H, hH, hs, h⟩ := exists_isClopen_mem_of_isOpen
    (hF.sdiff (t := {s})).isClosed.isOpen_compl (show s ∈ (F \ {s})ᶜ from fun hz ↦ hz.2 rfl)
  exact ⟨⟨_, hV.inter hH.compl⟩, fun hz ↦ hz.2 hs, inter_subset_left,
    fun z hz hzV hne ↦ ⟨hzV, fun hzH ↦ h hzH ⟨hz, hne⟩⟩⟩

/-- Independently of any variation in the second axis, values on the first axis
distinct from the base value force the values in the corresponding rows locally. -/
private theorem axis [CompactSpace A] [CompactSpace B] (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) → f p = f (p.1, b) := by
  by_contra hn
  have hbad : ∃ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) ∧ f p ≠ f (p.1, b) :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let s := f (a, b)
  let W := (A × B) × Clopens S × Clopens S
  let U (w : W) : Set S := (w.2.1 : Set S) ∪ w.2.2
  let P (w : W) := s ∉ U w ∧ Disjoint (w.2.1 : Set S) w.2.2 ∧
    f (w.1.1, b) ∈ w.2.1 ∧ (f w.1 ≠ s → f w.1 ∈ w.2.2)
  let r (v w : W) := Disjoint (U v) (U w) ∧ f (v.1.1, w.1.2) ∈ v.2.1
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, U w)ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset
      fun w _ ↦ w.2.1.isClopen.union w.2.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ v.2.1 := by
      apply F.eventually_all.mpr
      intro v hv
      exact ((v.2.1.isClopen.isOpen.preimage
        (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds (hF v hv).2.2.1)
    have hx : ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ∈ V :=
      (hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds hs
    obtain ⟨p, ⟨hne, hd⟩, hp, hpx, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and (hx.and hrow))).exists
    obtain ⟨R, hR, hR₁, hR₂⟩ := exists_isClopen_mem_of_isOpen
      (hV.isOpen.inter ((isClosed_singleton (x := s)).union
        (isClosed_singleton (x := f p))).isOpen_compl)
      (show f (p.1, b) ∈ V ∩ ({s} ∪ {f p})ᶜ from ⟨hpx, fun h ↦ h.elim hne hd.symm⟩)
    have hsR : s ∉ R := fun h ↦ (hR₂ h).2 (Or.inl rfl)
    have hdR : f p ∉ R := fun h ↦ (hR₂ h).2 (Or.inr rfl)
    obtain ⟨T, hsT, hT, hdT⟩ := collect s (hV.inter hR.compl) (finite_singleton (f p))
    refine ⟨(p, ⟨R, hR⟩, T), ⟨fun h ↦ h.elim hsR hsT, disjoint_left.mpr
      (fun _ hz hz' ↦ (hT hz').2 hz), hR₁, hdT _ rfl ⟨hp, hdR⟩⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr ?_, hpr v hv⟩
    intro z hz hz'
    have hzV : z ∈ V := hz'.elim (fun h ↦ (hR₂ h).1) (fun h ↦ (hT h).1)
    exact hzV (mem_iUnion₂.mpr ⟨v, hv, hz⟩)
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint (U (w i)) (U (w j)) := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨C, hC, hC'⟩ := separate (fun i ↦ (w i).2.1) (fun i ↦ (w i).2.2) (by
    intro i j
    by_cases hij : i = j
    · subst j
      exact (hw i).2.1
    · exact (hd i j hij).mono subset_union_left subset_union_right)
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2.1)
    (fun i j hij ↦ (hd i j hij).mono subset_union_left subset_union_left)
  obtain ⟨l, hl, he⟩ := equal_rows hf (C ⊓ D) (fun i ↦ (w (k i)).1.1)
  have hcross := (hr _ _ (hk (hl (Nat.zero_lt_one)))).2
  have hdiag : f (w (k (l 1))).1 ∈ C ⊓ D :=
    (he 0 1 (w (k (l 1))).1.2).mp ⟨hC _ hcross, hD _ hcross⟩
  have hne : f (w (k (l 1))).1 ≠ s := fun h ↦ hs (h ▸ hdiag.2)
  exact hC' _ ((hw _).2.2.2 hne) hdiag.1

/-- When both axes take the base value, the product must do so as well locally.
Choose disjoint shells indexed by the later entry of a pair. A first clopen test
eliminates all occurrences of the base value on a submatrix. A second, alternating
test then distinguishes any two even rows. -/
private theorem axes_base [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) = f (a, b) ∧ f (a, p.2) = f (a, b) → f p = f (a, b) := by
  by_contra hn
  let s := f (a, b)
  have hbad : ∃ᶠ p in 𝓝 (a, b), (f (p.1, b) = s ∧ f (a, p.2) = s) ∧ f p ≠ s :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let W := (A × B) × Clopens S
  let P (w : W) := s ∉ w.2 ∧ (f (w.1.1, b) = s ∧ f (a, w.1.2) = s) ∧ f w.1 ∈ w.2
  let r (v w : W) := Disjoint (v.2 : Set S) w.2 ∧
    (f (v.1.1, w.1.2) ≠ s → f (v.1.1, w.1.2) ∈ w.2) ∧
    (f (w.1.1, v.1.2) ≠ s → f (w.1.1, v.1.2) ∈ w.2)
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, (w.2 : Set S))ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset fun w _ ↦ w.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ V ∧ f (p.1, v.1.2) ∈ V := by
      apply F.eventually_all.mpr
      intro v hv
      have h₁ : f (v.1.1, b) ∈ V := (hF v hv).2.1.1.symm ▸ hs
      have h₂ : f (a, v.1.2) ∈ V := (hF v hv).2.1.2.symm ▸ hs
      exact Eventually.and
        ((hV.isOpen.preimage (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds h₁)
        ((hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds h₂)
    obtain ⟨p, ⟨heq, hne⟩, hp, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and hrow)).exists
    obtain ⟨T, hsT, hT, hmem⟩ := collect s hV
      (((F.finite_toSet.image fun v ↦ f (v.1.1, p.2)).union
        (F.finite_toSet.image fun v ↦ f (p.1, v.1.2))).insert (f p))
    refine ⟨(p, T), ⟨hsT, heq, hmem _ (mem_insert _ _) hp hne⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr (fun _ hz hz' ↦ hT hz' (mem_iUnion₂.mpr ⟨v, hv, hz⟩)),
      hmem _ (Or.inr (Or.inl ⟨v, hv, rfl⟩)) (hpr v hv).1,
      hmem _ (Or.inr (Or.inr ⟨v, hv, rfl⟩)) (hpr v hv).2⟩
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint ((w i).2 : Set S) (w j).2 := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2) hd
  obtain ⟨l, hl, he⟩ := equal_rows hf D (fun i ↦ (w (k i)).1.1)
  let u := k ∘ l
  have hu : StrictMono u := hk.comp hl
  let x (i : ℕ) := (w (u i)).1.1
  let y (j : ℕ) := (w (u j)).1.2
  have hne (i j : ℕ) : f (x i, y j) ≠ s := by
    have hmem : f (x i, y j) ∈ D := (he i j (y j)).mpr (hD (l j) (hw _).2.2)
    exact fun h ↦ hs (h ▸ hmem)
  obtain ⟨C, h₀, h₁⟩ := alternate (U := fun i ↦ (w (u i)).2)
    (fun i j hij ↦ hd _ _ (hu.injective.ne hij))
  obtain ⟨m, hm, he'⟩ := equal_rows hf C (fun i ↦ x (2 * i))
  have hlt := hm Nat.zero_lt_one
  have hlo : 2 * m 0 < 2 * m 0 + 1 := by omega
  have hhi : 2 * m 0 + 1 < 2 * m 1 := by omega
  have hout := h₁ (m 0) ((hr _ _ (hu hlo)).2.1 (hne _ _))
  have hin := h₀ (m 1) ((hr _ _ (hu hhi)).2.2 (hne _ _))
  exact hout ((he' 0 1 (y (2 * m 0 + 1))).mpr hin)

/-- The two axes cannot both vary arbitrarily close to the base point. Otherwise
their values can be chosen distinct and each must equal the value at the opposite
corner of the rectangle. -/
private theorem constant_axis [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ x in 𝓝 a, f (x, b) = f (a, b)) ∨ (∀ᶠ y in 𝓝 b, f (a, y) = f (a, b)) := by
  by_contra hn
  obtain ⟨hx, hy⟩ := not_or.mp hn
  have h := (axis hf a b).and ((continuous_swap.tendsto (a, b)).eventually
    (axis (hf.comp continuous_swap) b a))
  rw [eventually_iff, nhds_prod_eq, mem_prod_iff] at h
  obtain ⟨U, hU, V, hV, hUV⟩ := h
  obtain ⟨x, hne, hxu⟩ :=
    ((not_eventually.mp hx).and_eventually (eventually_mem_set.mpr hU)).exists
  have hdiff : ∀ᶠ y in 𝓝 b, f (a, y) ≠ f (x, b) :=
    ((isClosed_singleton (x := f (x, b))).isOpen_compl.preimage
      (hf.comp (Continuous.prodMk_right a))).mem_nhds (Ne.symm hne)
  obtain ⟨y, hne', hyv, hd⟩ :=
    ((not_eventually.mp hy).and_eventually ((eventually_mem_set.mpr hV).and hdiff)).exists
  obtain ⟨h₁, h₂⟩ := hUV (show (x, y) ∈ U ×ˢ V from ⟨hxu, hyv⟩)
  exact hd ((h₂ hne').symm.trans (h₁ hne))

/-- Every continuous map from a product of two compact spaces to ℕ* depends
on at most one coordinate on a neighborhood of each point. -/
theorem local_factor {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] [CompactSpace B] {f : A × B → S} (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ p in 𝓝 (a, b), f p = f (p.1, b)) ∨ (∀ᶠ p in 𝓝 (a, b), f p = f (a, p.2)) := by
  have h := axes_base hf a b
  rcases constant_axis hf a b with hx | hy
  · right
    have h' := (continuous_swap.tendsto (a, b)).eventually (axis (hf.comp continuous_swap) b a)
    filter_upwards [h, h', (continuous_fst.tendsto (a, b)).eventually hx] with p hp hp' h₁
    by_cases h₂ : f (a, p.2) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₂.symm
    · exact hp' h₂
  · left
    filter_upwards [h, axis hf a b, (continuous_snd.tendsto (a, b)).eventually hy]
      with p hp hp' h₂
    by_cases h₁ : f (p.1, b) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₁.symm
    · exact hp' h₁

end TopologyByExample.OpenProblems.Solutions.TbeOp2203

end
end _Consolidated_006

-- Source: TbeOp2212/Bernstein.lean
section _Consolidated_007

/-!
# Splitting compact connected subsets of a separable metric space

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {M : Type} [MetricSpace M] [SecondCountableTopology M]

private theorem cardinal_preconnected {C : Set M} (hC : IsPreconnected C)
    (h : C.Nontrivial) : #C = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  let : PreconnectedSpace C := Subtype.preconnectedSpace hC
  let f : C → ℝ := fun z ↦ dist z.val x
  have hf : Continuous f := continuous_subtypeVal.dist continuous_const
  have h₀ : 0 ∈ range f := ⟨⟨x, hx⟩, dist_self x⟩
  have h₁ : dist y x ∈ range f := ⟨⟨y, hy⟩, rfl⟩
  have hi := (isPreconnected_range hf).Icc_subset h₀ h₁
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real (dist_pos.mpr hxy.symm)).symm ▸ mk_le_mk_of_subset hi
  exact hc.trans mk_range_le

/-- Some subset of a second-countable metric space splits every nondegenerate subcontinuum. -/
theorem exists_splitting_set (M : Type) [MetricSpace M] [SecondCountableTopology M] :
    ∃ S : Set M, ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty := by
  classical
  let F := {K : NonemptyCompacts M // IsPreconnected (K : Set M) ∧ (K : Set M).Nontrivial}
  cases isEmpty_or_nonempty F with
  | inl hempty =>
    refine ⟨∅, fun C hK hC hn ↦ ?_⟩
    exact (hempty.false ⟨⟨⟨C, hK⟩, hn.nonempty⟩, hC, hn⟩).elim
  | inr hnon =>
    let := hnon
    have hcard : #F ≤ #BernsteinRecursion.Index := by
      rw [BernsteinRecursion.cardinal_index]
      exact cardinal_mk_le_continuum_of_secondCountable_t0
    obtain ⟨e⟩ := hcard
    let enum := Function.invFun e
    have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
    let C (a : BernsteinRecursion.Index) : Set M := (enum a).val
    have hc (a) : #(C a) = continuum :=
      cardinal_preconnected (enum a).property.1 (enum a).property.2
    let p := BernsteinRecursion.pairs C hc
    refine ⟨range (fun a ↦ (p a).1), fun K hK hC hn ↦ ?_⟩
    let k : F := ⟨⟨⟨K, hK⟩, hn.nonempty⟩, hC, hn⟩
    obtain ⟨a, ha⟩ := hon k
    have he : C a = K := congrArg (fun t : F ↦ (t.val : Set M)) ha
    have hs := BernsteinRecursion.pairs_spec C hc a
    refine ⟨⟨(p a).1, he ▸ hs.1, ⟨a, rfl⟩⟩, (p a).2, he ▸ hs.2.1, ?_⟩
    exact fun h ↦ disjoint_left.1 (BernsteinRecursion.disjoint_ranges C hc) h ⟨a, rfl⟩

omit [SecondCountableTopology M] in
/-- A monochromatic compactum for a splitting set is totally disconnected. -/
theorem totallyDisconnected_of_splitting {S K : Set M} (hK : IsCompact K)
    (hs : ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty) (hm : K ⊆ S ∨ K ⊆ Sᶜ) :
    TotallyDisconnectedSpace K := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  intro x
  by_contra h
  have hn := not_subsingleton_iff.mp h
  let A := Subtype.val '' connectedComponent x
  have hc : IsCompact A := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hp : IsPreconnected A :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have ha : A.Nontrivial := hn.image Subtype.val_injective
  obtain ⟨⟨a, ⟨a', _, rfl⟩, ha⟩, ⟨b, ⟨b', _, rfl⟩, hb⟩⟩ := hs A hc hp ha
  exact hm.elim (fun H ↦ hb (H b'.property)) (fun H ↦ H a'.property ha)

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

end
end _Consolidated_007

-- Source: TbeOp2238/Algebra.lean
section _Consolidated_008

/-!
# A countable space generated by a maximal algebra of infinite sets

Call a family `𝒜` of subsets of `ℚ` *good* if it contains every clopen subset of `ℚ` (for the
usual topology), is closed under complements and binary intersections, and every nonempty member
of `𝒜` is infinite. The clopen subsets of `ℚ` form a good family, and the union of a nonempty
chain of good families is good, so by Zorn's lemma there is a maximal good family `maxAlg`.

`MaxSpace` is `ℚ` with the topology generated by `maxAlg`. The members of `maxAlg` are clopen and
form a basis (it is closed under intersections and contains `univ`), so the space is countable,
Hausdorff (clopen subsets of `ℚ` separate points) and regular. Every nonempty open set is
infinite. The maximality of `maxAlg` gives the key criterion `mem_maxAlg_of_forall`: a set `S`
belongs to `maxAlg` as soon as `U ∩ S` and `U \ S` are each empty or infinite for every
`U ∈ maxAlg`. From it:

* the closure of an open set belongs to `maxAlg`, so `MaxSpace` is extremally disconnected;
* no set `A` has both `A` and its complement dense (`MaxSpace` is irresolvable).

The space plays the role of van Douwen's countable maximal space, used by Dow, Tkachenko, Tkachuk
and Wilson (Glasnik Mat. 37(57) (2002), Example 3.4, read); it is not shown here to be maximal,
only extremally disconnected and irresolvable. Van Douwen's original paper was not read. The
construction through a maximal good algebra was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by
Lean; it is not claimed as new and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

/-- A *good* family of subsets of `ℚ`: it contains the clopen sets of `ℚ`, is closed under
complement and binary intersection, and its nonempty members are infinite. -/
def IsGoodAlgebra (𝒜 : Set (Set ℚ)) : Prop :=
  {U : Set ℚ | IsClopen U} ⊆ 𝒜 ∧ (∀ U ∈ 𝒜, Uᶜ ∈ 𝒜) ∧ (∀ U ∈ 𝒜, ∀ V ∈ 𝒜, U ∩ V ∈ 𝒜) ∧
    ∀ U ∈ 𝒜, U.Nonempty → U.Infinite

/-- A nonempty open subset of `ℚ` is infinite. -/
theorem rat_infinite_of_isOpen {U : Set ℚ} (hU : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset.1 (hU.mem_nhds hx))
  exact (Ioo_infinite (hl.trans hu)).mono hsub

/-- The clopen subsets of `ℚ` form a good family. -/
theorem isGoodAlgebra_isClopen : IsGoodAlgebra {U : Set ℚ | IsClopen U} :=
  ⟨subset_rfl, fun _ hU => hU.compl, fun _ hU _ hV => hU.inter hV,
    fun _ hU hne => rat_infinite_of_isOpen hU.isOpen hne⟩

/-- The union of a nonempty chain of good families is good. -/
theorem isGoodAlgebra_sUnion {c : Set (Set (Set ℚ))} (hc : c ⊆ {𝒜 | IsGoodAlgebra 𝒜})
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsGoodAlgebra (⋃₀ c) := by
  obtain ⟨𝒜₀, h𝒜₀⟩ := hne
  refine ⟨fun U hU => ⟨𝒜₀, h𝒜₀, (hc h𝒜₀).1 hU⟩, ?_, ?_, ?_⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩
    exact ⟨𝒜, h𝒜, (hc h𝒜).2.1 U hU⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩ V ⟨ℬ, hℬ, hV⟩
    rcases hch.total h𝒜 hℬ with h | h
    · exact ⟨ℬ, hℬ, (hc hℬ).2.2.1 U (h hU) V hV⟩
    · exact ⟨𝒜, h𝒜, (hc h𝒜).2.2.1 U hU V (h hV)⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩ hUne
    exact (hc h𝒜).2.2.2 U hU hUne

/-- There is a maximal good family. -/
theorem exists_maximal_isGoodAlgebra : ∃ 𝒜, Maximal (· ∈ {𝒜 | IsGoodAlgebra 𝒜}) 𝒜 := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝒜 | IsGoodAlgebra 𝒜}
    (fun c hc hch hne =>
      ⟨⋃₀ c, isGoodAlgebra_sUnion hc hch hne, fun _ hs => subset_sUnion_of_mem hs⟩)
    _ isGoodAlgebra_isClopen
  exact ⟨m, hm⟩

/-- A fixed maximal good family of subsets of `ℚ`. -/
noncomputable def maxAlg : Set (Set ℚ) := exists_maximal_isGoodAlgebra.choose

/-- `maxAlg` is a maximal good family. -/
theorem maximal_maxAlg : Maximal (· ∈ {𝒜 | IsGoodAlgebra 𝒜}) maxAlg :=
  exists_maximal_isGoodAlgebra.choose_spec

/-- `maxAlg` is a good family. -/
theorem isGoodAlgebra_maxAlg : IsGoodAlgebra maxAlg := maximal_maxAlg.1

/-- `maxAlg` is closed under complements. -/
theorem compl_mem_maxAlg {U : Set ℚ} (hU : U ∈ maxAlg) : Uᶜ ∈ maxAlg :=
  isGoodAlgebra_maxAlg.2.1 U hU

/-- `maxAlg` is closed under binary intersections. -/
theorem inter_mem_maxAlg {U V : Set ℚ} (hU : U ∈ maxAlg) (hV : V ∈ maxAlg) : U ∩ V ∈ maxAlg :=
  isGoodAlgebra_maxAlg.2.2.1 U hU V hV

/-- Every nonempty member of `maxAlg` is infinite. -/
theorem infinite_of_mem_maxAlg {U : Set ℚ} (hU : U ∈ maxAlg) (hne : U.Nonempty) : U.Infinite :=
  isGoodAlgebra_maxAlg.2.2.2 U hU hne

/-- Every clopen subset of `ℚ` belongs to `maxAlg`. -/
theorem mem_maxAlg_of_isClopen {U : Set ℚ} (hU : IsClopen U) : U ∈ maxAlg :=
  isGoodAlgebra_maxAlg.1 hU

/-- **Maximality criterion.** If, for every `U ∈ maxAlg`, the sets `U ∩ S` and `U \ S` are each
empty or infinite, then `S ∈ maxAlg`. -/
theorem mem_maxAlg_of_forall {S : Set ℚ}
    (h : ∀ U ∈ maxAlg, (U ∩ S = ∅ ∨ (U ∩ S).Infinite) ∧ (U \ S = ∅ ∨ (U \ S).Infinite)) :
    S ∈ maxAlg := by
  set ℬ : Set (Set ℚ) := {W | ∃ U ∈ maxAlg, ∃ V ∈ maxAlg, W = (U ∩ S) ∪ (V \ S)} with hℬ
  have hsub : maxAlg ⊆ ℬ := fun W hW => ⟨W, hW, W, hW, by rw [inter_union_sdiff]⟩
  have hgood : IsGoodAlgebra ℬ := by
    refine ⟨fun W hW => hsub (mem_maxAlg_of_isClopen hW), ?_, ?_, ?_⟩
    · rintro W ⟨U, hU, V, hV, rfl⟩
      refine ⟨Uᶜ, compl_mem_maxAlg hU, Vᶜ, compl_mem_maxAlg hV, ?_⟩
      ext x; simp only [mem_compl_iff, mem_union, mem_inter_iff, mem_sdiff]; tauto
    · rintro W ⟨U, hU, V, hV, rfl⟩ W' ⟨U', hU', V', hV', rfl⟩
      refine ⟨U ∩ U', inter_mem_maxAlg hU hU', V ∩ V', inter_mem_maxAlg hV hV', ?_⟩
      ext x; simp only [mem_union, mem_inter_iff, mem_sdiff]; tauto
    · rintro W ⟨U, hU, V, hV, rfl⟩ hne
      rcases (union_nonempty.1 hne) with h1 | h1
      · rcases (h U hU).1 with h2 | h2
        · exact absurd h2 h1.ne_empty
        · exact h2.mono subset_union_left
      · rcases (h V hV).2 with h2 | h2
        · exact absurd h2 h1.ne_empty
        · exact h2.mono subset_union_right
  have hle : ℬ ⊆ maxAlg := maximal_maxAlg.2 hgood hsub
  refine hle ⟨univ, mem_maxAlg_of_isClopen isClopen_univ, ∅,
    mem_maxAlg_of_isClopen isClopen_empty, ?_⟩
  simp

/-- `ℚ` with the topology generated by the maximal good family `maxAlg`. -/
def MaxSpace : Type := ℚ

namespace MaxSpace

/-- `MaxSpace` is countable. -/
instance : Countable MaxSpace := inferInstanceAs (Countable ℚ)

/-- `MaxSpace` is nonempty. -/
instance : Nonempty MaxSpace := inferInstanceAs (Nonempty ℚ)

/-- The members of `maxAlg`, as subsets of `MaxSpace`. -/
noncomputable def basis : Set (Set MaxSpace) := maxAlg

/-- The topology of `MaxSpace`, generated by `maxAlg`. -/
noncomputable instance : TopologicalSpace MaxSpace := generateFrom basis

/-- The members of `maxAlg` form a basis of the topology of `MaxSpace`. -/
theorem isTopologicalBasis_basis : IsTopologicalBasis basis where
  exists_subset_inter t₁ h₁ t₂ h₂ _ hx := ⟨t₁ ∩ t₂, inter_mem_maxAlg h₁ h₂, hx, subset_rfl⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun _ => ⟨univ, mem_maxAlg_of_isClopen isClopen_univ, trivial⟩
  eq_generateFrom := rfl

/-- **Maximality criterion**, stated for subsets of `MaxSpace`. -/
theorem mem_basis_of_forall {S : Set MaxSpace}
    (h : ∀ U ∈ basis, (U ∩ S = ∅ ∨ (U ∩ S).Infinite) ∧ (U \ S = ∅ ∨ (U \ S).Infinite)) :
    S ∈ basis :=
  mem_maxAlg_of_forall h

/-- Every member of `maxAlg` is clopen in `MaxSpace`. -/
theorem isClopen_of_mem_basis {U : Set MaxSpace} (hU : U ∈ basis) : IsClopen U :=
  ⟨isOpen_compl_iff.1 (isOpen_generateFrom_of_mem (compl_mem_maxAlg hU)),
    isOpen_generateFrom_of_mem hU⟩

/-- The clopen subsets of `MaxSpace` form a basis of its topology. -/
theorem isTopologicalBasis_isClopen : IsTopologicalBasis {U : Set MaxSpace | IsClopen U} :=
  isTopologicalBasis_basis.of_isOpen_of_subset (fun _ hU => hU.isOpen)
    fun _ hU => isClopen_of_mem_basis hU

/-- `MaxSpace` is Hausdorff: clopen subsets of `ℚ` separate points. -/
instance : T2Space MaxSpace where
  t2 x y hxy := by
    obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (α := ℚ) hxy
    have hUb : U ∈ basis := mem_maxAlg_of_isClopen hU
    exact ⟨U, Uᶜ, (isClopen_of_mem_basis hUb).isOpen, (isClopen_of_mem_basis hUb).compl.isOpen,
      hx, hy, disjoint_compl_right⟩

/-- `MaxSpace` is regular: it has a basis of clopen sets. -/
instance : RegularSpace MaxSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨U, hU, hxU, hUs⟩ := isTopologicalBasis_basis.mem_nhds_iff.1 hs
  exact ⟨U, (isClopen_of_mem_basis hU).isOpen.mem_nhds hxU, (isClopen_of_mem_basis hU).isClosed,
    hUs⟩

/-- Every nonempty open subset of `MaxSpace` is infinite. -/
theorem infinite_of_isOpen {W : Set MaxSpace} (hW : IsOpen W) (hne : W.Nonempty) :
    W.Infinite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hU, hxU, hUW⟩ := isTopologicalBasis_basis.isOpen_iff.1 hW x hx
  exact (infinite_of_mem_maxAlg hU ⟨x, hxU⟩).mono hUW

/-- Every open subset of `MaxSpace` is empty or infinite. -/
theorem eq_empty_or_infinite_of_isOpen {W : Set MaxSpace} (hW : IsOpen W) :
    W = ∅ ∨ W.Infinite := by
  rcases W.eq_empty_or_nonempty with h | h
  · exact Or.inl h
  · exact Or.inr (infinite_of_isOpen hW h)

/-- The closure of an open subset of `MaxSpace` belongs to `maxAlg`. -/
theorem closure_mem_basis {W : Set MaxSpace} (hW : IsOpen W) : closure W ∈ basis := by
  refine mem_basis_of_forall fun U hU => ⟨?_, ?_⟩
  · rcases (U ∩ closure W).eq_empty_or_nonempty with h | ⟨z, hzU, hzW⟩
    · exact Or.inl h
    · right
      have hUo := (isClopen_of_mem_basis hU).isOpen
      have hne : (U ∩ W).Nonempty := mem_closure_iff.1 hzW U hUo hzU
      exact (infinite_of_isOpen (hUo.inter hW) hne).mono
        (inter_subset_inter_right _ subset_closure)
  · exact eq_empty_or_infinite_of_isOpen
      ((isClopen_of_mem_basis hU).isOpen.sdiff isClosed_closure)

/-- `MaxSpace` is extremally disconnected: the closure of an open set is in `maxAlg`. -/
instance : ExtremallyDisconnected MaxSpace where
  open_closure _ hW := (isClopen_of_mem_basis (closure_mem_basis hW)).isOpen

/-- If `A` and its complement are both dense, then `A` meets every member of `maxAlg` in an
empty or infinite set. -/
theorem inter_eq_empty_or_infinite_of_dense {A : Set MaxSpace} (hA : Dense A) (hAc : Dense Aᶜ)
    {U : Set MaxSpace} (hU : U ∈ basis) : U ∩ A = ∅ ∨ (U ∩ A).Infinite := by
  by_contra hcon
  rw [not_or, not_infinite] at hcon
  obtain ⟨hne, hfin⟩ := hcon
  have hUo := (isClopen_of_mem_basis hU).isOpen
  have hUne : U.Nonempty := (ne_empty_iff_nonempty.1 hne).mono inter_subset_left
  have hopen : IsOpen (U ∩ Aᶜ) := by
    have : U ∩ Aᶜ = U ∩ (U ∩ A)ᶜ := by ext x; simp only [mem_inter_iff, mem_compl_iff]; tauto
    rw [this]
    exact hUo.inter hfin.isClosed.isOpen_compl
  obtain ⟨y, hy⟩ := hA.inter_open_nonempty _ hopen (hAc.inter_open_nonempty U hUo hUne)
  exact hy.1.2 hy.2

/-- `MaxSpace` is irresolvable: no set and its complement are both dense. -/
theorem not_dense_compl_of_dense {A : Set MaxSpace} (hA : Dense A) : ¬ Dense Aᶜ := by
  intro hAc
  have hmem : A ∈ basis := by
    refine mem_basis_of_forall fun U hU => ⟨inter_eq_empty_or_infinite_of_dense hA hAc hU, ?_⟩
    rw [sdiff_eq]
    exact inter_eq_empty_or_infinite_of_dense hAc (by rwa [compl_compl]) hU
  have hAo := (isClopen_of_mem_basis hmem).isOpen
  obtain ⟨y, hy⟩ := hAc.inter_open_nonempty A hAo (hA.nonempty)
  exact hy.2 hy.1

end MaxSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end
end _Consolidated_008

-- Source: TbeOp2238/Sequences.lean
section _Consolidated_009

/-!
# Extremally disconnected spaces with a clopen basis have no convergent sequences

Let `X` be a `T₁` extremally disconnected space whose clopen sets form a basis. Then no sequence
of points different from `c` converges to `c` (`not_tendsto_of_forall_ne`). Choose clopen sets
`W n` containing `x n` and missing `c`, make them disjoint by removing earlier ones, and split the
indices that are actually used into two infinite classes; the two resulting unions are disjoint
open sets each with `c` in its closure, which is impossible because the closure of an open set is
open. Consequently every metrizable subspace of `X` is discrete
(`isDiscrete_of_metrizableSpace`): at a non-isolated point a metrizable subspace would contain a
nontrivial convergent sequence.

The argument is a standard one for extremally disconnected spaces, arranged here so that the
disjoint clopen sets are chosen without a recursion. It was proposed, for this problem, together
with the deduction that metrizable subspaces are discrete, by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help, and checked by the agents and by Lean; it is not claimed as new
and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

variable {X : Type*} [TopologicalSpace X] [T1Space X] [ExtremallyDisconnected X]

/-- In a `T₁` extremally disconnected space with a clopen basis, no sequence of points different
from `c` converges to `c`. -/
theorem not_tendsto_of_forall_ne (hB : IsTopologicalBasis {U : Set X | IsClopen U}) {c : X}
    {x : ℕ → X} (hx : ∀ n, x n ≠ c) : ¬ Tendsto x atTop (𝓝 c) := by
  intro ht
  classical
  -- clopen neighbourhoods of the `x n` missing `c`
  have hW : ∀ n, ∃ W : Set X, IsClopen W ∧ x n ∈ W ∧ c ∉ W := fun n => by
    obtain ⟨W, hW, hxW, hWc⟩ :=
      hB.exists_subset_of_mem_open (mem_compl_singleton_iff.2 (hx n)) isOpen_compl_singleton
    exact ⟨W, hW, hxW, fun h => hWc h rfl⟩
  choose W hWc hxW hcW using hW
  -- the disjointified sets
  set W' : ℕ → Set X := fun j => W j \ ⋃ i ∈ Finset.range j, W i with hW'
  have hW'o : ∀ j, IsOpen (W' j) := fun j =>
    (hWc j).isOpen.sdiff (isClosed_biUnion_finset fun i _ => (hWc i).isClosed)
  have hW'd : ∀ i j, i ≠ j → Disjoint (W' i) (W' j) := by
    have key : ∀ i j, i < j → Disjoint (W' i) (W' j) := fun i j hij =>
      disjoint_left.2 fun z hzi hzj =>
        hzj.2 (mem_biUnion (Finset.mem_range.2 hij) hzi.1)
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm
  -- the first index of a set containing `x n`
  set m : ℕ → ℕ := fun n => Nat.find (⟨n, hxW n⟩ : ∃ j, x n ∈ W j) with hm
  have hmW' : ∀ n, x n ∈ W' (m n) := fun n => by
    refine ⟨Nat.find_spec (⟨n, hxW n⟩ : ∃ j, x n ∈ W j), ?_⟩
    simp only [mem_iUnion, Finset.mem_range, not_exists]
    exact fun i hi => Nat.find_min _ hi
  have hmle : ∀ n, m n ≤ n := fun n => Nat.find_min' _ (hxW n)
  -- `m` is unbounded
  have hmub : ∀ j, ∃ n, j ≤ m n := by
    intro j
    have hnhds : (⋃ i ∈ Finset.range j, W i)ᶜ ∈ 𝓝 c := by
      refine (isClosed_biUnion_finset fun i _ => (hWc i).isClosed).isOpen_compl.mem_nhds ?_
      simp only [mem_compl_iff, mem_iUnion, not_exists]
      exact fun i _ => hcW i
    obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.2 hnhds)).exists
    refine ⟨n, ?_⟩
    by_contra hlt
    push Not at hlt
    exact hn (mem_biUnion (Finset.mem_range.2 hlt) (hmW' n).1)
  have hR : (range m).Infinite := by
    refine infinite_of_not_bddAbove fun ⟨b, hb⟩ => ?_
    obtain ⟨n, hn⟩ := hmub (b + 1)
    have := hb ⟨n, rfl⟩
    omega
  set e : ℕ → ℕ := fun k => (hR.natEmbedding _ k : ℕ) with he
  have heinj : Function.Injective e := Subtype.val_injective.comp (hR.natEmbedding _).injective
  have hψ : ∀ k, ∃ n, m n = e k := fun k => (hR.natEmbedding _ k).property
  choose ψ hψ using hψ
  -- `c` is in the closure of the union over any injectively indexed class
  have hcl : ∀ f : ℕ → ℕ, Function.Injective f → c ∈ closure (⋃ k, W' (e (f k))) := by
    intro f hf
    rw [mem_closure_iff_nhds]
    intro t ht'
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht ht')
    have hinj : Function.Injective (fun k => e (f k)) := heinj.comp hf
    have htend : Tendsto (fun k => e (f k)) atTop atTop := by
      rw [← Nat.cofinite_eq_atTop]
      exact hinj.tendsto_cofinite
    obtain ⟨k, hk⟩ := (htend.eventually (eventually_ge_atTop N)).exists
    have hNk : N ≤ ψ (f k) := hk.trans ((hψ (f k)).symm ▸ hmle (ψ (f k)))
    refine ⟨x (ψ (f k)), hN _ hNk, mem_iUnion.2 ⟨k, ?_⟩⟩
    rw [← hψ (f k)]
    exact hmW' _
  have hf2 : Function.Injective (fun k : ℕ => 2 * k) := fun a b h => by simp only at h; omega
  have hf2' : Function.Injective (fun k : ℕ => 2 * k + 1) := fun a b h => by simp only at h; omega
  set Oe := ⋃ k, W' (e (2 * k)) with hOe
  set Oo := ⋃ k, W' (e (2 * k + 1)) with hOo
  have hOeo : IsOpen Oe := isOpen_iUnion fun k => hW'o _
  have hOoo : IsOpen Oo := isOpen_iUnion fun k => hW'o _
  have hdisj : Disjoint Oo Oe := by
    refine disjoint_iUnion_left.2 fun k => disjoint_iUnion_right.2 fun k' => hW'd _ _ ?_
    intro h
    have := heinj h
    omega
  have hce : c ∈ closure Oe := hcl _ hf2
  have hco : c ∈ closure Oo := hcl _ hf2'
  have hopen : IsOpen (closure Oe) := ExtremallyDisconnected.open_closure _ hOeo
  obtain ⟨z, hz⟩ := mem_closure_iff.1 hco _ hopen hce
  exact (hdisj.closure_right hOoo).ne_of_mem hz.2 hz.1 rfl

/-- In a `T₁` extremally disconnected space with a clopen basis, every metrizable subspace is
discrete. -/
theorem isDiscrete_of_metrizableSpace (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    (C : Set X) (hC : MetrizableSpace C) : IsDiscrete C := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_nhds_ne]
  by_contra hcon
  push Not at hcon
  obtain ⟨c, hc⟩ := hcon
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] c)
  rw [tendsto_nhdsWithin_iff] at hu
  obtain ⟨hu, hne⟩ := hu
  obtain ⟨N, hN⟩ := eventually_atTop.1 hne
  refine not_tendsto_of_forall_ne hB (c := (c : X)) (x := fun n => (u (n + N) : X))
    (fun n h => hN (n + N) (Nat.le_add_left N n) (Subtype.ext h)) ?_
  exact (continuous_subtypeVal.tendsto c).comp ((tendsto_add_atTop_iff_nat N).2 hu)

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end
end _Consolidated_009

-- Source: TbeOp2238/Verner.lean
section _Consolidated_010

/-!
# A point outside the closure of every discrete set avoiding it

Let `X` be a nonempty countable `T₁` space whose clopen sets form a basis, and suppose `X` is
irresolvable: no set and its complement are both dense. Then some point `p` of `X` is not in the
closure of any discrete subset of `X \ {p}` (`exists_forall_isDiscrete_not_mem_closure`).

Suppose instead that every point `x` is in the closure of a discrete set `D x` not containing it.
Enumerate `X` as `s 0, s 1, …`. Starting from `{s 0}`, build discrete sets `D n` such that
`s n ∈ closure (D n)`, `D n ⊆ closure (D (n + 1))` and `D (n + 1)` misses `closure (D n)`. The
step (`exists_step`) separates the points `d` of a discrete set by pairwise disjoint open sets,
each meeting `closure (D n)` only in `d`, and replaces `d` by the part of `D d` inside its open
set; the next point of the enumeration is added if it is not yet in the closure. The sets `D n`
are then pairwise disjoint, every point lies in the closure of all but finitely many of them, and
the union of the even-indexed ones and its complement are both dense, a contradiction.

The recursion follows J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54
(2013) 105–110, proof of Theorem 3.5 (first claim), which was read. There the claim is stated for
countable maximal regular spaces, as a step towards van Douwen's theorem on open perfectly
disconnected subspaces; the version here assumes only what the argument uses (`T₁`, a clopen
basis and irresolvability). The pairwise disjoint open sets are obtained by removing from the
clopen neighbourhood of each point those of the points earlier in a fixed injection into `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

variable {X : Type*} [TopologicalSpace X]

/-- Adding a point outside the closure of a discrete set keeps it discrete (in a `T₁` space). -/
theorem isDiscrete_insert_of_notMem_closure [T1Space X] {E : Set X} {x : X} (hE : IsDiscrete E)
    (hx : x ∉ closure E) : IsDiscrete (insert x E) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hE ⊢
  rintro y (rfl | hy)
  · refine ⟨(closure E)ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hz, rfl | hz'⟩
      · rfl
      · exact absurd (subset_closure hz') hz
    · rintro rfl
      exact ⟨hx, Or.inl rfl⟩
  · obtain ⟨O, hO, hOE⟩ := hE y hy
    have hxy : y ≠ x := fun h => hx (h ▸ subset_closure hy)
    refine ⟨O ∩ {x}ᶜ, hO.inter isOpen_compl_singleton, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hzO, hzx⟩, rfl | hz⟩
      · exact absurd rfl hzx
      · have : z ∈ O ∩ E := ⟨hzO, hz⟩
        rw [hOE] at this
        exact this
    · rintro rfl
      have : z ∈ O ∩ E := by rw [hOE]; rfl
      exact ⟨⟨this.1, hxy⟩, Or.inr this.2⟩

/-- **The step of the recursion.** If every point `x` is in the closure of a discrete set `Dx x`
not containing `x`, then every discrete set `D` admits a discrete set `E` missing the closure of
`D` and with `D` in its closure. -/
theorem exists_step [T1Space X] (hB : IsTopologicalBasis {U : Set X | IsClopen U}) {f : X → ℕ}
    (hf : Function.Injective f) {Dx : X → Set X}
    (hDx : ∀ x, Dx x ⊆ {x}ᶜ ∧ IsDiscrete (Dx x) ∧ x ∈ closure (Dx x)) {D : Set X}
    (hD : IsDiscrete D) : ∃ E, IsDiscrete E ∧ Disjoint E (closure D) ∧ D ⊆ closure E := by
  classical
  have hU : ∀ x, ∃ U : Set X, IsClopen U ∧ (x ∈ D → x ∈ U ∧ U ∩ closure D ⊆ {x}) := by
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨V, hV, hVD⟩ := (isDiscrete_iff_forall_mem_exists_isOpen.1 hD) x hx
      have hxV : x ∈ V := (hVD.symm ▸ mem_singleton x : x ∈ V ∩ D).1
      obtain ⟨U, hUc, hxU, hUV⟩ := hB.exists_subset_of_mem_open hxV hV
      refine ⟨U, hUc, fun _ => ⟨hxU, ?_⟩⟩
      calc U ∩ closure D ⊆ V ∩ closure D := inter_subset_inter_left _ hUV
        _ ⊆ closure (V ∩ D) := hV.inter_closure
        _ = {x} := by rw [hVD, closure_singleton]
    · exact ⟨∅, isClopen_empty, fun h => absurd h hx⟩
  choose U hUc hUD using hU
  set U' : X → Set X := fun x => U x \ ⋃ y ∈ {y | y ∈ D ∧ f y < f x}, U y with hU'
  have hfin : ∀ x, {y | y ∈ D ∧ f y < f x}.Finite := fun x =>
    ((finite_Iio (f x)).preimage hf.injOn).subset fun y hy => hy.2
  have hU'o : ∀ x, IsOpen (U' x) := fun x =>
    (hUc x).isOpen.sdiff ((hfin x).isClosed_biUnion fun y _ => (hUc y).isClosed)
  have hmem : ∀ x ∈ D, x ∈ U' x := by
    intro x hx
    refine ⟨(hUD x hx).1, ?_⟩
    simp only [mem_iUnion, not_exists]
    rintro y ⟨hy, hlt⟩ hxy
    have : x ∈ ({y} : Set X) := (hUD y hy).2 ⟨hxy, subset_closure hx⟩
    rw [mem_singleton_iff] at this
    subst this
    exact lt_irrefl _ hlt
  have hdisj : ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint (U' x) (U' y) := by
    have key : ∀ x ∈ D, ∀ y ∈ D, f y < f x → Disjoint (U' x) (U' y) := by
      intro x hx y hy hlt
      refine disjoint_left.2 fun z hzx hzy => hzx.2 ?_
      exact mem_biUnion (show y ∈ {y | y ∈ D ∧ f y < f x} from ⟨hy, hlt⟩) hzy.1
    intro x hx y hy hxy
    rcases lt_or_gt_of_ne (hf.ne hxy) with h | h
    · exact (key y hy x hx h).symm
    · exact key x hx y hy h
  set E : Set X := ⋃ x ∈ D, Dx x ∩ U' x with hE
  refine ⟨E, ?_, ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro z hz
    simp only [hE, mem_iUnion] at hz
    obtain ⟨x, hx, hzD, hzU⟩ := hz
    obtain ⟨O, hO, hOD⟩ := (isDiscrete_iff_forall_mem_exists_isOpen.1 (hDx x).2.1) z hzD
    refine ⟨O ∩ U' x, hO.inter (hU'o x), ?_⟩
    ext w
    simp only [hE, mem_inter_iff, mem_iUnion, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hwO, hwU⟩, y, hy, hwD, hwU'⟩
      have hyx : y = x := by
        by_contra hne
        exact (hdisj y hy x hx hne).ne_of_mem hwU' hwU rfl
      subst hyx
      have : w ∈ O ∩ Dx y := ⟨hwO, hwD⟩
      rwa [hOD] at this
    · rintro rfl
      have : w ∈ O ∩ Dx x := by rw [hOD]; rfl
      exact ⟨⟨this.1, hzU⟩, x, hx, hzD, hzU⟩
  · refine disjoint_left.2 fun z hz hzc => ?_
    simp only [hE, mem_iUnion] at hz
    obtain ⟨x, hx, hzD, hzU⟩ := hz
    have : z ∈ ({x} : Set X) := (hUD x hx).2 ⟨hzU.1, hzc⟩
    exact (hDx x).1 hzD this
  · intro x hx
    have h1 : x ∈ U' x ∩ closure (Dx x) := ⟨hmem x hx, (hDx x).2.2⟩
    refine closure_mono ?_ ((hU'o x).inter_closure h1)
    intro z hz
    simp only [hE, mem_iUnion]
    exact ⟨x, hx, hz.2, hz.1⟩

/-- The recursion: `D 0 = {s 0}`, and `D (n + 1)` is `S (D n)`, with `s (n + 1)` added when it
is not already in the closure of `S (D n)`. -/
noncomputable def vernerSeq (S : Set X → Set X) (s : ℕ → X) : ℕ → Set X
  | 0 => {s 0}
  | n + 1 => by
    classical
    exact if s (n + 1) ∈ closure (S (vernerSeq S s n)) then S (vernerSeq S s n)
      else insert (s (n + 1)) (S (vernerSeq S s n))

/-- In a nonempty countable irresolvable `T₁` space with a clopen basis, some point `p` is not in
the closure of any discrete subset of `X \ {p}`. -/
theorem exists_forall_isDiscrete_not_mem_closure [T1Space X] [Countable X] [Nonempty X]
    (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    (hirr : ∀ A : Set X, Dense A → ¬ Dense Aᶜ) :
    ∃ p : X, ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D := by
  classical
  by_contra hcon
  push Not at hcon
  choose Dx hDsub hDdisc hDcl using hcon
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  obtain ⟨s, hs⟩ := exists_surjective_nat X
  have hstep : ∀ D : Set X, ∃ E, IsDiscrete D →
      IsDiscrete E ∧ Disjoint E (closure D) ∧ D ⊆ closure E := by
    intro D
    by_cases hD : IsDiscrete D
    · obtain ⟨E, hE⟩ := exists_step hB hf (fun x => ⟨hDsub x, hDdisc x, hDcl x⟩) hD
      exact ⟨E, fun _ => hE⟩
    · exact ⟨∅, fun h => absurd h hD⟩
  choose S hS using hstep
  set D := vernerSeq S s with hDdef
  have hsucc : ∀ n, D (n + 1) = if s (n + 1) ∈ closure (S (D n)) then S (D n)
      else insert (s (n + 1)) (S (D n)) := fun n => rfl
  -- the main induction: each `D n` is discrete and has `s n` in its closure
  have hmain : ∀ n, IsDiscrete (D n) ∧ s n ∈ closure (D n) := by
    intro n
    induction n with
    | zero =>
      refine ⟨?_, subset_closure (mem_singleton _)⟩
      change IsDiscrete ({s 0} : Set X)
      exact Set.subsingleton_singleton.isDiscrete
    | succ n ih =>
      obtain ⟨hE, -, -⟩ := hS (D n) ih.1
      rw [hsucc]
      split_ifs with h
      · exact ⟨hE, h⟩
      · exact ⟨isDiscrete_insert_of_notMem_closure hE h, subset_closure (mem_insert _ _)⟩
  have hsub : ∀ n, D n ⊆ closure (D (n + 1)) := by
    intro n
    obtain ⟨-, -, hDE⟩ := hS (D n) (hmain n).1
    refine hDE.trans (closure_mono ?_)
    rw [hsucc]
    split_ifs
    · exact subset_rfl
    · exact subset_insert _ _
  have hnew : ∀ n, Disjoint (D (n + 1)) (closure (D n)) := by
    intro n
    obtain ⟨-, hdE, hDE⟩ := hS (D n) (hmain n).1
    rw [hsucc]
    split_ifs with h
    · exact hdE
    · refine disjoint_insert_left.2 ⟨fun hc => h ?_, hdE⟩
      exact closure_minimal hDE isClosed_closure hc
  have hmono : Monotone fun n => closure (D n) :=
    monotone_nat_of_le_succ fun n => closure_minimal (hsub n) isClosed_closure
  have hlt : ∀ i j, i < j → Disjoint (D i) (D j) := by
    intro i j hij
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hij
    refine ((hnew (i + k)).mono_right ?_).symm
    exact subset_closure.trans (hmono (Nat.le_add_right i k))
  have hne : ∀ i j, i ≠ j → Disjoint (D i) (D j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hlt i j h
    · exact (hlt j i h).symm
  have hdense : ∀ g : ℕ → ℕ, (∀ i, i ≤ g i) → Dense (⋃ k, D (g k)) := by
    intro g hg y
    obtain ⟨i, rfl⟩ := hs y
    exact closure_mono (subset_iUnion (fun k => D (g k)) i) (hmono (hg i) (hmain i).2)
  set A := ⋃ k, D (2 * k) with hA
  have hAd : Dense A := hdense (fun k => 2 * k) fun i => by omega
  have hBd : Dense (⋃ k, D (2 * k + 1)) := hdense (fun k => 2 * k + 1) fun i => by omega
  refine hirr A hAd (hBd.mono ?_)
  refine iUnion_subset fun k => ?_
  rw [subset_compl_iff_disjoint_right, hA, disjoint_iUnion_right]
  intro k'
  exact hne _ _ (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end
end _Consolidated_010

-- Source: TbeOp2241/Data.lean
section _Consolidated_011

/-!
# The data used in the non-orderability argument of Nikiel, Purisch and Treybig

`TopologyByExample.NikielPurischTreybig.NptData X` packages exactly the features of a space `X`
that the proof of non-orderability in J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, Theorem 4.2, uses: a closed set `Y` whose complement is a countable set of
isolated points, a projection `proj` to the reals, the clopen "cuts" `K p` at irrational
`p ∈ (0, 1)`, and the map `γ` sending an isolated point over the rational `q` to the unique point
of `Y` over `q`.

Separating these data from the concrete space lets the order-theoretic argument be stated for any
space carrying them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

/-- The data of the Nikiel–Purisch–Treybig example used in its non-orderability proof. -/
structure NptData (X : Type*) [TopologicalSpace X] where
  /-- The non-isolated part (a copy of `[0, 1] × {0} ∪ P × {1}`). -/
  Y : Set X
  isClosed_Y : IsClosed Y
  isOpen_singleton : ∀ x ∉ Y, IsOpen ({x} : Set X)
  countable_compl : Yᶜ.Countable
  /-- The first coordinate. -/
  proj : X → ℝ
  /-- The cut at `p`: the points lying below `p`. -/
  K : ℝ → Set X
  isClopen_K : ∀ p, Irrational p → 0 < p → p < 1 → IsClopen (K p)
  mem_K_of_lt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, proj y < p → y ∈ K p
  not_mem_K_of_gt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, p < proj y → y ∉ K p
  mem_K_iff : ∀ p, Irrational p → 0 < p → p < 1 → ∀ x ∉ Y, (x ∈ K p ↔ proj x < p)
  injOn_proj : Set.InjOn proj Yᶜ
  proj_compl_rat : ∀ x ∉ Y, ∃ q : ℚ, proj x = q
  exists_compl : ∀ q : ℚ, 0 < (q : ℝ) → (q : ℝ) < 1 → ∃ x ∉ Y, proj x = q
  /-- The point of `Y` over the same rational as an isolated point. -/
  γ : X → X
  γ_mem : ∀ x ∉ Y, γ x ∈ Y
  proj_γ : ∀ x ∉ Y, proj (γ x) = proj x
  eq_γ : ∀ x ∉ Y, ∀ y ∈ Y, proj y = proj x → y = γ x
  two_points : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b

end TopologyByExample.NikielPurischTreybig

end
end _Consolidated_011

-- Source: TbeOp2241/GapFunction.lean
section _Consolidated_012

/-!
# A gap function on a compact linearly ordered space

Let `X` be a compact linearly ordered topological space, `Y ⊆ X` a closed set with at least two
points whose complement consists of isolated points, and `γ : X → X` injective on `Yᶜ`. We
construct `f : X → X` sending each point of `Yᶜ` into `Y`, avoiding `γ`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet (`exists_gap_function`).

For `q ∉ Y` let `a q` be the greatest point of `Y` below `q` and `b q` the least point of `Y`
above `q` (when they exist), and let `c q` be a point chosen in the order-connected component of
`q` in `Yᶜ` (depending only on the component). Then `f q` is `a q` if `q ≤ c q` and `b q`
otherwise, except that `f q` must avoid `γ q`, in which case the other endpoint (or, failing that,
any point of `Y` other than `γ q`) is used. An infinite `A ⊆ Yᶜ` accumulates at some `x ∈ Y`,
from the left or from the right. If `Y` accumulates at `x` from the same side, the endpoints of
the gaps of points of `A` near `x` also tend to `x`; otherwise the points of `A` near `x` lie in a
single gap whose chosen point is on the far side, so `f` sends them to `x` itself.

This abstracts the map `f` and Claim 1 in the proof of Theorem 4.2 of J. Nikiel, S. Purisch,
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56; the argument here (one-sided accumulation
instead of monotone sequences) is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set Filter Topology

namespace GapFun

variable {X : Type*}

/-- A chosen point of `S` if `S` is nonempty, and `d` otherwise. -/
noncomputable def pick (S : Set X) (d : X) : X :=
  open Classical in if h : S.Nonempty then h.some else d

/-- `pick S d` lies in `S` when `S` is nonempty. -/
theorem pick_mem {S : Set X} (h : S.Nonempty) (d : X) : pick S d ∈ S := by
  rw [pick, dite_eq_left h]; exact h.some_mem

/-- For nonempty `S`, `pick S d` does not depend on `d`. -/
theorem pick_congr {S : Set X} (h : S.Nonempty) (d d' : X) : pick S d = pick S d' := by
  rw [pick, pick, dite_eq_left h, dite_eq_left h]

variable [LinearOrder X]

/-- The chosen point of the order-connected component of `q` in `Yᶜ`. -/
noncomputable def cpt (Y : Set X) (q : X) : X := pick (ordConnectedComponent Yᶜ q) q

/-- The greatest point of `Y` below `q`, when there is one. -/
noncomputable def below (Y : Set X) (q : X) : X := pick {y | IsGreatest (Y ∩ Iic q) y} q

/-- The least point of `Y` above `q`, when there is one. -/
noncomputable def above (Y : Set X) (q : X) : X := pick {y | IsLeast (Y ∩ Ici q) y} q

/-- The gap function: an endpoint of the gap of `q` in `Y`, avoiding `γ q`. The points `y₀`, `y₁`
are two distinct points of `Y` used as a last resort. -/
noncomputable def gapFun (Y : Set X) (γ : X → X) (y₀ y₁ : X) (q : X) : X :=
  open Classical in
  if q ≤ cpt Y q then
    (if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if γ q = y₀ then y₁ else y₀)
  else
    (if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if γ q = y₀ then y₁ else y₀)

/-- Points of the same component of `Yᶜ` have the same chosen point. -/
theorem cpt_eq {Y : Set X} {q₀ q : X} (hq₀ : q₀ ∉ Y) (h : uIcc q₀ q ⊆ Yᶜ) :
    cpt Y q = cpt Y q₀ := by
  rw [cpt, cpt, ← ordConnectedComponent_eq h]
  exact pick_congr (nonempty_ordConnectedComponent.2 hq₀) _ _

/-- For `q ∉ Y`, the chosen point lies in the component of `q` in `Yᶜ`. -/
theorem cpt_mem {Y : Set X} {q : X} (hq : q ∉ Y) : cpt Y q ∈ ordConnectedComponent Yᶜ q :=
  pick_mem (nonempty_ordConnectedComponent.2 hq) _

/-- If `q ≤ cpt Y q`, the gap function prefers the lower endpoint. -/
theorem gapFun_of_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : q ≤ cpt Y q)
    (hA : (Y ∩ Iic q).Nonempty) (hγ : below Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = below Y q := by
  rw [gapFun, ite_eq_left hc, ite_eq_left ⟨hA, hγ⟩]

/-- If `cpt Y q < q`, the gap function prefers the upper endpoint. -/
theorem gapFun_of_not_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : ¬ q ≤ cpt Y q)
    (hB : (Y ∩ Ici q).Nonempty) (hγ : above Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = above Y q := by
  rw [gapFun, ite_eq_right hc, ite_eq_left ⟨hB, hγ⟩]

variable [TopologicalSpace X] [OrderTopology X] [CompactSpace X]

/-- `below Y q` is the greatest point of `Y` below `q`, when one exists. -/
theorem isGreatest_below {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Iic q).Nonempty) :
    IsGreatest (Y ∩ Iic q) (below Y q) :=
  pick_mem (S := {y | IsGreatest (Y ∩ Iic q) y})
    ((hY.inter isClosed_Iic).isCompact.exists_isGreatest h) q

/-- `above Y q` is the least point of `Y` above `q`, when one exists. -/
theorem isLeast_above {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Ici q).Nonempty) :
    IsLeast (Y ∩ Ici q) (above Y q) :=
  pick_mem (S := {y | IsLeast (Y ∩ Ici q) y}) ((hY.inter isClosed_Ici).isCompact.exists_isLeast h) q

/-- For `q ∉ Y`, the lower endpoint is strictly below `q`. -/
theorem below_lt {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Iic q).Nonempty) :
    below Y q < q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isGreatest_below hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- For `q ∉ Y`, the upper endpoint is strictly above `q`. -/
theorem lt_above {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Ici q).Nonempty) :
    q < above Y q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isLeast_above hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- The gap function takes values in `Y` avoiding `γ`. -/
theorem gapFun_mem {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ : X} (h₀ : y₀ ∈ Y)
    (h₁ : y₁ ∈ Y) (h₀₁ : y₀ ≠ y₁) (q : X) :
    gapFun Y γ y₀ y₁ q ∈ Y ∧ gapFun Y γ y₀ y₁ q ≠ γ q := by
  rw [gapFun]
  split_ifs with hc hA hB he hB' hA' he'
  · exact ⟨(isGreatest_below hY hA.1).1.1, hA.2⟩
  · exact ⟨(isLeast_above hY hB.1).1.1, hB.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he h.symm⟩
  · exact ⟨(isLeast_above hY hB'.1).1.1, hB'.2⟩
  · exact ⟨(isGreatest_below hY hA'.1).1.1, hA'.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he'.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he' h.symm⟩

/-- When both endpoints exist, the gap function picks one of them. -/
theorem gapFun_eq_or {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ q : X} (hq : q ∉ Y)
    (hA : (Y ∩ Iic q).Nonempty) (hB : (Y ∩ Ici q).Nonempty) :
    gapFun Y γ y₀ y₁ q = below Y q ∨ gapFun Y γ y₀ y₁ q = above Y q := by
  have hne : below Y q ≠ above Y q := (below_lt hY hq hA).trans (lt_above hY hq hB) |>.ne
  have key : below Y q ≠ γ q ∨ above Y q ≠ γ q := by
    by_contra h
    push Not at h
    exact hne (h.1.trans h.2.symm)
  rw [gapFun]
  split_ifs <;> first
    | exact Or.inl rfl
    | exact Or.inr rfl
    | (exfalso; rcases key with k | k <;> simp_all)

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the left, then `x` lies in the
closure of its image under the gap function. -/
theorem mem_closure_image_of_left {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[<] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w < x, ∃ z ∈ A, z ∈ Ioo w x := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsLT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ v < x, (Y ∩ Ioo v x).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.2
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨u, huY, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨hu.1.trans_le (ha.2 ⟨huY, hq.1.le⟩), (below_lt hY hqY hA).le.trans hq.2.le⟩
    · exact ⟨hu.1.trans (hq.1.trans (lt_above hY hqY hB)), hb.2 ⟨hx, hq.2.le⟩⟩
  · push Not at hC
    obtain ⟨v, hv, hvY⟩ := hC
    have hvY' : ∀ y ∈ Y, y ∉ Ioo v x := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hvY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex v hv
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : cpt Y q₀ < x := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inl ⟨hq₀.2.le, h⟩)) hx
    have key : ∀ q ∈ A, max v (cpt Y q₀) < q → q < x → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hvq hqx hγq
      have hq : q ∈ Ioo v x := ⟨(le_max_left _ _).trans_lt hvq, hqx⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hvY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : ¬ q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub, not_le]
        exact (le_max_right _ _).trans_lt hvq
      have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hqx.le⟩
      have hb := isLeast_above hY hB
      have hbx : above Y q = x := by
        refine le_antisymm (hb.2 ⟨hx, hqx.le⟩) (not_lt.1 fun h => hvY' _ hb.1.1 ⟨?_, h⟩)
        exact hq.1.trans_le hb.1.2
      rw [gapFun_of_not_le hc hB (hbx ▸ hγq.symm), hbx]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (max_lt hv hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.2
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.1.ne' (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A (hq₁.1.trans hq₂.1) hq₂.2 hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the right, then `x` lies in the closure of its
image under the gap function. -/
theorem mem_closure_image_of_right {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[>] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w, x < w → ∃ z ∈ A, z ∈ Ioo x w := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsGT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ w, x < w → (Y ∩ Ioo x w).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ico_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.1
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨u, huY, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨ha.2 ⟨hx, hq.1.le⟩, ((below_lt hY hqY hA).trans hq.2).trans hu.2⟩
    · exact ⟨hq.1.le.trans (lt_above hY hqY hB).le, (hb.2 ⟨huY, hq.2.le⟩).trans_lt hu.2⟩
  · push Not at hC
    obtain ⟨w, hw, hwY⟩ := hC
    have hwY' : ∀ y ∈ Y, y ∉ Ioo x w := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hwY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex w hw
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : x < cpt Y q₀ := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inr ⟨h, hq₀.1.le⟩)) hx
    have key : ∀ q ∈ A, x < q → q < min w (cpt Y q₀) → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hxq hqw hγq
      have hq : q ∈ Ioo x w := ⟨hxq, hqw.trans_le (min_le_left _ _)⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hwY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub]
        exact (hqw.trans_le (min_le_right _ _)).le
      have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hxq.le⟩
      have ha := isGreatest_below hY hA
      have hax : below Y q = x := by
        refine le_antisymm (not_lt.1 fun h => hwY' _ ha.1.1 ⟨h, ?_⟩) (ha.2 ⟨hx, hxq.le⟩)
        exact ha.1.2.trans_lt hq.2
      rw [gapFun_of_le hc hA (hax ▸ hγq.symm), hax]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (lt_min hw hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.1
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.2.ne (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A hq₂.1 (hq₂.2.trans hq₁.2) hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

end GapFun

open GapFun in
/-- **Gap function.** In a compact linearly ordered space, let `Y` be a closed set with at least two
points whose complement consists of isolated points, and let `γ` be injective on `Yᶜ`. Then there
is `f : X → X` sending each point `x ∉ Y` to a point of `Y` other than `γ x`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet. -/
theorem exists_gap_function {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [CompactSpace X] {Y : Set X} (hY : IsClosed Y) (hiso : ∀ x ∉ Y, IsOpen ({x} : Set X))
    (γ : X → X) (hγ : Set.InjOn γ Yᶜ) (hY2 : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b) :
    ∃ f : X → X, (∀ x ∉ Y, f x ∈ Y ∧ f x ≠ γ x) ∧
      ∀ A ⊆ Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty := by
  obtain ⟨y₀, h₀, y₁, h₁, h₀₁⟩ := hY2
  refine ⟨gapFun Y γ y₀ y₁, fun x _ => gapFun_mem hY h₀ h₁ h₀₁ x, fun A hAY hA => ?_⟩
  obtain ⟨x, hx⟩ := hA.exists_accPt_principal
  have hcl : x ∈ closure A := mem_closure_iff_clusterPt.2 hx.clusterPt
  rw [accPt_iff_frequently_nhdsNE] at hx
  have hxY : x ∈ Y := by
    by_contra hxY
    refine hx ?_
    filter_upwards [nhdsWithin_le_nhds ((hiso x hxY).mem_nhds rfl), self_mem_nhdsWithin]
      with y h1 h2 using absurd h1 h2
  rw [← nhdsLT_sup_nhdsGT, frequently_sup] at hx
  rcases hx with hx | hx
  · exact ⟨x, hcl, mem_closure_image_of_left hY hγ y₀ y₁ hAY hxY hx⟩
  · exact ⟨x, hcl, mem_closure_image_of_right hY hγ y₀ y₁ hAY hxY hx⟩

end TopologyByExample.NikielPurischTreybig

end
end _Consolidated_012

-- Source: TbeOp2252/Refinement.lean
section _Consolidated_013

/-!
# Adjoining a closed set to a compact space

Every open cover in the finer topology covers the complement with finitely many members.
If the adjoined closed set was countably compact, the full space remains countably compact.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2252

variable {K : Type*} [TopologicalSpace K]

/-- A copy of the space in which the set `A` is declared closed. -/
structure Adjoined (A : Set K) where
  /-- The underlying point. -/
  val : K

namespace Adjoined

variable {A : Set K}

/-- The topology generated by the original opens and the complement of the adjoined set. -/
instance : TopologicalSpace (Adjoined A) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Adjoined A, y.val ∈ V → (x.val ∈ A ∨ y.val ∉ A) → y ∈ U
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨B, hB, hxB, hBU⟩ := hU x hx.1
    obtain ⟨C, hC, hxC, hCV⟩ := hV x hx.2
    exact ⟨B ∩ C, hB.inter hC, ⟨hxB, hxC⟩,
      fun y hy h => ⟨hBU y hy.1 h, hCV y hy.2 h⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := hx
    obtain ⟨V, hV, hxV, ho⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hy h => mem_sUnion_of_mem (ho y hy h) hUS⟩

/-- Every old open set remains open. -/
theorem continuous_val : Continuous (val : Adjoined A → K) := by
  refine continuous_def.mpr fun U hU x hx => ?_
  exact ⟨U, hU, hx, fun _ hy _ => hy⟩

/-- The complement of the adjoined set is open. -/
theorem isOpen_outside : IsOpen {x : Adjoined A | x.val ∉ A} := by
  intro x hx
  exact ⟨univ, isOpen_univ, trivial, fun _ _ h => h.resolve_left hx⟩

/-- The finer topology inherits Hausdorff separation from the original space. -/
instance [T2Space K] : T2Space (Adjoined A) :=
  T2Space.of_injective_continuous (fun x y h => by cases x; cases y; simp_all) continuous_val

/-- The adjoined closed set keeps its original subspace topology in the finer space. -/
theorem continuous_inclusion : Continuous (fun a : A => (⟨a.val⟩ : Adjoined A)) := by
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_forall_mem_open.mpr
  intro a ha
  obtain ⟨V, hV, haV, hs⟩ := hU ⟨a.val⟩ ha
  exact ⟨Subtype.val ⁻¹' V, fun b hb => hs ⟨b.val⟩ hb (.inl a.property),
    hV.preimage continuous_subtypeVal, haV⟩

/-- Every open cover of the whole refinement covers its exterior by a finite subfamily. -/
theorem outside_finite_cover [CompactSpace K] {ι : Type*} (U : ι → Set (Adjoined A))
    (hU : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ t : Finset ι, ∀ x : Adjoined A, x.val ∉ A → ∃ i ∈ t, x ∈ U i := by
  classical
  choose i hi using fun k : K => hc ⟨k⟩
  choose V hVo hV hVU using fun k : K => hU (i k) ⟨k⟩ (hi k)
  have hcover : (univ : Set K) ⊆ ⋃ k, V k := fun k _ => mem_iUnion.mpr ⟨k, hV k⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hVo hcover
  refine ⟨s.image i, fun x hx => ?_⟩
  obtain ⟨k, hk, hxV⟩ := mem_iUnion₂.mp (hs (mem_univ x.val))
  exact ⟨i k, Finset.mem_image_of_mem i hk, hVU k x hxV (.inr hx)⟩

/-- Adjoining a countably compact closed set to a compact space preserves countable compactness. -/
theorem countablyCompactSpace [CompactSpace K] (hA : IsCountablyCompact A) :
    CountablyCompactSpace (Adjoined A) := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U hU hc => ?_⟩
  obtain ⟨s, hs⟩ := outside_finite_cover U hU fun x => mem_iUnion.mp (hc (mem_univ x))
  have hI := (isCountablyCompact_iff_isCountablyCompact_univ.mp hA).image continuous_inclusion
  obtain ⟨t, ht⟩ := hI.elim_finite_subcover hU (subset_univ _ |>.trans hc)
  refine ⟨s ∪ t, fun x _ => ?_⟩
  by_cases hx : x.val ∈ A
  · have hxi : x ∈ (fun a : A => (⟨a.val⟩ : Adjoined A)) '' univ :=
      ⟨⟨x.val, hx⟩, trivial, rfl⟩
    obtain ⟨n, hn, hnx⟩ := mem_iUnion₂.mp (ht hxi)
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_right _ hn, hnx⟩
  · obtain ⟨n, hn, hnx⟩ := hs x hx
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_left _ hn, hnx⟩

/-- If the adjoined set was not already closed, the Hausdorff refinement is noncompact. -/
theorem not_compactSpace [T2Space K] (hA : ¬IsClosed A) : ¬CompactSpace (Adjoined A) := by
  intro h
  have hclosed : IsClosed (val ⁻¹' A : Set (Adjoined A)) :=
    isOpen_compl_iff.mp isOpen_outside
  have hi := continuous_val.isClosedMap _ hclosed
  have he : val '' (val ⁻¹' A : Set (Adjoined A)) = A :=
    image_preimage_eq _ (fun k => ⟨⟨k⟩, rfl⟩)
  exact hA (he ▸ hi)

end Adjoined

end TopologyByExample.OpenProblems.Solutions.TbeOp2252

end
end _Consolidated_013

-- Source: TbeOp2253/Lattice.lean
section _Consolidated_014

/-!
# Join-prime and compact elements of a partial order

These order-theoretic notions are used to transport information through an order isomorphism of
lattices of Scott-closed sets. In a partial order `L`:

* `IsJP a`: `a` is not a least element and lies below one of `b`, `c` whenever it lies below a
  least upper bound of `b` and `c` (for Scott-closed sets: nonempty irreducible sets);
* `IsSClosedFam 𝓕`: `𝓕` consists of join-prime elements, is downward closed among join-prime
  elements and contains every least upper bound of a nonempty directed subfamily (for
  Scott-closed sets: a Scott-closed set of the order sobrification);
* `IsCompactEl t`: `t` belongs to every such family whose least upper bound lies above `t`.

All three notions, and finiteness of principal lower sets, are invariant under order isomorphisms.
The notion of compactness is a variant, without the irreducibility of the family, of the
relation `≺` of Ho, Goubault-Larrecq, Jung and Xi, as quoted by Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Section 4.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

variable {L M : Type*} [PartialOrder L] [PartialOrder M]

/-- A join-prime element: not least, and below `b` or `c` whenever below a least upper bound
of `b` and `c`. -/
def IsJP (a : L) : Prop :=
  (∃ b, ¬ a ≤ b) ∧ ∀ b c s, IsLUB ({b, c} : Set L) s → a ≤ s → a ≤ b ∨ a ≤ c

/-- A family of join-prime elements, downward closed among join-prime elements and closed under
least upper bounds of nonempty directed subfamilies. -/
structure IsSClosedFam (𝓕 : Set L) : Prop where
  jp : ∀ a ∈ 𝓕, IsJP a
  lower : ∀ a ∈ 𝓕, ∀ b, IsJP b → b ≤ a → b ∈ 𝓕
  dir : ∀ 𝒟 ⊆ 𝓕, 𝒟.Nonempty → DirectedOn (· ≤ ·) 𝒟 → ∀ s, IsLUB 𝒟 s → s ∈ 𝓕

/-- A compact element: it belongs to every `IsSClosedFam` family whose least upper bound lies
above it. -/
def IsCompactEl (t : L) : Prop :=
  ∀ 𝓕 : Set L, IsSClosedFam 𝓕 → ∀ s, IsLUB 𝓕 s → t ≤ s → t ∈ 𝓕

/-- Join-primeness is preserved by order isomorphisms. -/
theorem IsJP.map (f : L ≃o M) {a : L} (h : IsJP a) : IsJP (f a) := by
  obtain ⟨⟨b, hb⟩, h2⟩ := h
  refine ⟨⟨f b, fun hle ↦ hb (f.le_iff_le.1 hle)⟩, fun b' c' s' hs hle ↦ ?_⟩
  have hs' : IsLUB ({f.symm b', f.symm c'} : Set L) (f.symm s') := by
    rw [← image_pair, f.symm.isLUB_image, OrderIso.symm_symm, f.apply_symm_apply]; exact hs
  have hle' : a ≤ f.symm s' := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hle
  rcases h2 _ _ _ hs' hle' with h | h
  · left; rw [← f.apply_symm_apply b']; exact f.le_iff_le.2 h
  · right; rw [← f.apply_symm_apply c']; exact f.le_iff_le.2 h

/-- Join-primeness is reflected by order isomorphisms. -/
theorem isJP_map_iff (f : L ≃o M) {a : L} : IsJP (f a) ↔ IsJP a :=
  ⟨fun h ↦ by simpa using h.map f.symm, fun h ↦ h.map f⟩

/-- The preimage of an `IsSClosedFam` family under an order isomorphism is one. -/
theorem IsSClosedFam.comap (f : L ≃o M) {𝓕 : Set M} (h : IsSClosedFam 𝓕) :
    IsSClosedFam (f ⁻¹' 𝓕) where
  jp a ha := (isJP_map_iff f).1 (h.jp _ ha)
  lower a ha b hb hba := h.lower _ ha _ (hb.map f) (f.le_iff_le.2 hba)
  dir 𝒟 h𝒟 hne hdir s hs := by
    refine h.dir (f '' 𝒟) (image_subset_iff.2 h𝒟) (hne.image f) ?_ (f s)
      ((f.isLUB_image').2 hs)
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨f z, mem_image_of_mem f hz, f.le_iff_le.2 hxz, f.le_iff_le.2 hyz⟩

/-- Compactness is preserved by order isomorphisms. -/
theorem IsCompactEl.map (f : L ≃o M) {t : L} (h : IsCompactEl t) : IsCompactEl (f t) := by
  intro 𝓕 h𝓕 s hs hts
  have hs' : IsLUB (f ⁻¹' 𝓕) (f.symm s) := by
    rw [f.isLUB_preimage, f.apply_symm_apply]; exact hs
  have hle : t ≤ f.symm s := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hts
  exact h _ (h𝓕.comap f) _ hs' hle

/-- Finiteness of the principal lower set is preserved by order isomorphisms. -/
theorem finite_Iic_map (f : L ≃o M) {a : L} (h : (Iic a).Finite) : (Iic (f a)).Finite := by
  rw [← f.image_Iic]; exact h.image f

/-- A least upper bound of a nonempty directed family of join-prime elements is join-prime. -/
theorem isJP_of_directed {𝒟 : Set L} (hne : 𝒟.Nonempty) (hdir : DirectedOn (· ≤ ·) 𝒟)
    (hjp : ∀ d ∈ 𝒟, IsJP d) {s : L} (hs : IsLUB 𝒟 s) : IsJP s := by
  obtain ⟨d₀, hd₀⟩ := hne
  refine ⟨?_, fun b c t hbc hst ↦ ?_⟩
  · obtain ⟨b, hb⟩ := (hjp d₀ hd₀).1
    exact ⟨b, fun h ↦ hb ((hs.1 hd₀).trans h)⟩
  have hd : ∀ d ∈ 𝒟, d ≤ b ∨ d ≤ c := fun d hd ↦
    (hjp d hd).2 b c t hbc ((hs.1 hd).trans hst)
  by_cases hb : ∀ d ∈ 𝒟, d ≤ b
  · exact Or.inl (hs.2 hb)
  · right
    refine hs.2 fun d hd' ↦ ?_
    push Not at hb
    obtain ⟨d₁, hd₁, hd₁b⟩ := hb
    obtain ⟨d₂, hd₂, h₁, h₂⟩ := hdir d₁ hd₁ d hd'
    rcases hd d₂ hd₂ with h | h
    · exact absurd (h₁.trans h) hd₁b
    · exact h₂.trans h

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end
end _Consolidated_014

-- Source: TbeOp2339/Circle.lean
section _Consolidated_015

/-!
# The Sorgenfrey circle

The *Sorgenfrey circle* is the quotient of the Sorgenfrey line `ℝₗ` by the subgroup `ℤ`, with the
quotient topology. It is a Hausdorff abelian group with jointly continuous addition, in which the
images of the half-open intervals `[a, a + ε)` form a neighbourhood base at the image of `a`.

We record the facts used for TBE-OP-2339:

* addition is jointly continuous and the space is Hausdorff;
* the arcs `[0, 1/n)` form an antitone neighbourhood base at `0`, and every point lies in a
  translate of the arc `[0, 1/n)` by one of the rational points `j / n`, `0 ≤ j < n`;
* the antidiagonal `{(u, v) | u + v = 0}` of the square is closed and discrete: the box
  `[a, a + 1/2) × [-a, -a + 1/2)` meets it only at the image of `(a, -a)`.

This is the circle of M. Tkachenko's construction (Topol. Algebra Appl. 1 (2013), Theorem 6),
as described in a reconstruction of that proof written with OpenAI Codex; the paper itself was
not read. The arguments here are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- The Sorgenfrey circle: the Sorgenfrey line modulo the integers. -/
abbrev SorgenfreyCircle : Type := ℝₗ ⧸ AddSubgroup.zmultiples (1 : ℝₗ)

namespace SorgenfreyCircle

/-- The quotient map from the Sorgenfrey line. -/
abbrev mk (x : ℝₗ) : SorgenfreyCircle := (x : SorgenfreyCircle)

/-- The quotient map is surjective. -/
theorem mk_surjective : Function.Surjective mk := QuotientAddGroup.mk_surjective

/-- The quotient map is continuous. -/
theorem continuous_mk : Continuous mk := QuotientAddGroup.continuous_mk

/-- The quotient map is open. -/
theorem isOpenMap_mk : IsOpenMap mk := QuotientAddGroup.isOpenMap_coe

/-- A point of the Sorgenfrey line maps to `0` exactly when it is an integer. -/
theorem mk_eq_zero_iff {x : ℝₗ} : mk x = 0 ↔ ∃ k : ℤ, (k : ℝₗ) = x := by
  simp [mk, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff]

/-- Addition on the Sorgenfrey circle is jointly continuous. -/
instance instContinuousAdd : ContinuousAdd SorgenfreyCircle where
  continuous_add := by
    rw [← (QuotientAddGroup.isOpenQuotientMap_mk.prodMap
      QuotientAddGroup.isOpenQuotientMap_mk).continuous_comp_iff]
    exact QuotientAddGroup.continuous_mk.comp continuous_add

/-- The comparison map to the usual circle. -/
def toAddCircle : SorgenfreyCircle →+ AddCircle (1 : ℝ) :=
  QuotientAddGroup.map _ _ SorgenfreyLine.toReal.toAddMonoidHom
    ((AddSubgroup.zmultiples_le (G := ℝₗ)).2 (AddSubgroup.mem_comap.2 (by
      change SorgenfreyLine.toReal (1 : ℝₗ) ∈ AddSubgroup.zmultiples (1 : ℝ)
      rw [map_one]
      exact AddSubgroup.mem_zmultiples _)))

/-- The comparison map on the image of a point. -/
theorem toAddCircle_mk (a : ℝₗ) :
    toAddCircle (mk a) = ((SorgenfreyLine.toReal a : ℝ) : AddCircle (1 : ℝ)) :=
  rfl

/-- The comparison map to the usual circle is injective. -/
theorem toAddCircle_injective : Function.Injective toAddCircle := by
  intro x y hxy
  obtain ⟨a, rfl⟩ := mk_surjective x
  obtain ⟨b, rfl⟩ := mk_surjective y
  rw [toAddCircle_mk, toAddCircle_mk, QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hxy
  obtain ⟨k, hk⟩ := hxy
  refine (QuotientAddGroup.eq).2 (AddSubgroup.mem_zmultiples_iff.2 ⟨k, ?_⟩)
  apply SorgenfreyLine.toReal.injective
  rw [map_zsmul, map_one, map_add, map_neg, hk]

/-- The comparison map to the usual circle is continuous. -/
theorem continuous_toAddCircle : Continuous toAddCircle := by
  refine (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.2 ?_
  have : (toAddCircle ∘ QuotientAddGroup.mk) =
      ((↑) : ℝ → AddCircle (1 : ℝ)) ∘ SorgenfreyLine.toReal := rfl
  rw [this]
  exact QuotientAddGroup.continuous_mk.comp SorgenfreyLine.continuous_toReal

/-- The Sorgenfrey circle is Hausdorff (its topology is finer than the usual one). -/
instance instT2Space : T2Space SorgenfreyCircle :=
  .of_injective_continuous toAddCircle_injective continuous_toAddCircle

/-- The arc `[0, 1/n)`. -/
def arc (n : ℕ+) : Set SorgenfreyCircle := mk '' Ico 0 (0 + (n : ℝₗ)⁻¹)

/-- The arcs `[0, 1/n)` form an antitone neighbourhood base at `0`. -/
theorem nhds_zero_hasAntitoneBasis : (𝓝 (0 : SorgenfreyCircle)).HasAntitoneBasis arc := by
  have h := (SorgenfreyLine.nhds_antitone_basis_Ico_inv_pnat (0 : ℝₗ)).map mk
  rwa [← QuotientAddGroup.nhds_eq, QuotientAddGroup.mk_zero] at h

/-- Every point of the circle lies in a translate of `[0, 1/n)` by some `j / n`, `j < n`. -/
theorem exists_sub_mem_arc (n : ℕ+) (x : SorgenfreyCircle) :
    ∃ j : ℕ, j < n ∧ x - mk ((j : ℝₗ) / (n : ℝₗ)) ∈ arc n := by
  let _ : FloorRing ℝₗ := Archimedean.floorRing ℝₗ
  obtain ⟨r, rfl⟩ := mk_surjective x
  set f := Int.fract r with hf
  have hn : (0 : ℝₗ) < n := by exact_mod_cast n.pos
  have hf0 : 0 ≤ f := Int.fract_nonneg r
  have hf1 : f < 1 := Int.fract_lt_one r
  set k := ⌊f * n⌋ with hk
  have hk0 : 0 ≤ k := Int.floor_nonneg.2 (mul_nonneg hf0 hn.le)
  have hkn : k < (n : ℤ) := by
    rw [hk, Int.floor_lt]
    push_cast
    nlinarith
  have hk1 : (k : ℝₗ) ≤ f * n := Int.floor_le _
  have hk2 : f * n < k + 1 := Int.lt_floor_add_one _
  refine ⟨k.toNat, by omega, ?_⟩
  have hkc : ((k.toNat : ℕ) : ℝₗ) = (k : ℝₗ) := by exact_mod_cast Int.toNat_of_nonneg hk0
  rw [hkc]
  refine ⟨f - k / n, ⟨?_, ?_⟩, ?_⟩
  · rw [sub_nonneg, div_le_iff₀ hn]; exact hk1
  · rw [zero_add, sub_lt_iff_lt_add, inv_eq_one_div, ← add_div, lt_div_iff₀ hn]
    linarith
  · change ((f - k / n : ℝₗ) : SorgenfreyCircle) = ((r : ℝₗ) : SorgenfreyCircle) - _
    rw [← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_iff_sub_mem]
    refine AddSubgroup.mem_zmultiples_iff.2 ⟨-⌊r⌋, ?_⟩
    rw [zsmul_eq_mul, mul_one, hf, Int.fract]
    push_cast
    ring

/-- The antidiagonal of the square of the Sorgenfrey circle. -/
def antidiag : Set (SorgenfreyCircle × SorgenfreyCircle) := {p | p.1 + p.2 = 0}

/-- The antidiagonal is closed. -/
theorem isClosed_antidiag : IsClosed antidiag :=
  isClosed_singleton.preimage continuous_add

/-- The antidiagonal is discrete: each of its points has an open neighbourhood meeting it only
at that point. -/
theorem exists_isOpen_inter_antidiag (d : SorgenfreyCircle × SorgenfreyCircle)
    (hd : d ∈ antidiag) : ∃ V, IsOpen V ∧ d ∈ V ∧ V ∩ antidiag ⊆ {d} := by
  obtain ⟨u, v⟩ := d
  obtain ⟨a, rfl⟩ := mk_surjective u
  have hv : v = mk (-a) := by
    have : mk a + v = 0 := hd
    change v = ((-a : ℝₗ) : SorgenfreyCircle)
    rw [QuotientAddGroup.mk_neg]
    exact eq_neg_iff_add_eq_zero.2 (by rw [add_comm]; exact this)
  subst hv
  refine ⟨(mk '' Ico a (a + 2⁻¹)) ×ˢ (mk '' Ico (-a) (-a + 2⁻¹)),
    (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)).prod
      (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)),
    ⟨⟨a, ⟨le_rfl, by norm_num⟩, rfl⟩, ⟨-a, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨⟨x, ⟨hx1, hx2⟩, rfl⟩, ⟨y, ⟨hy1, hy2⟩, rfl⟩⟩, hxy⟩
  have h0 : mk (x + y) = 0 := by
    change (mk x + mk y) = 0 at hxy
    simpa [mk] using hxy
  obtain ⟨k, hk⟩ := mk_eq_zero_iff.1 h0
  have hk0 : (0 : ℝₗ) ≤ k := by rw [hk]; linarith
  have hk1 : (k : ℝₗ) < 1 := by rw [hk]; linarith
  have hk' : k = 0 := by
    have h1 : (0 : ℤ) ≤ k := by exact_mod_cast hk0
    have h2 : k < 1 := by exact_mod_cast hk1
    omega
  rw [hk', Int.cast_zero] at hk
  have hxa : x = a := by linarith
  have hya : y = -a := by linarith
  simp [hxa, hya]

end SorgenfreyCircle

end TopologyByExample.OpenProblems.Solutions.TbeOp2339

end
end _Consolidated_015

-- Source: TbeOp2339/Hamel.lean
section _Consolidated_016

/-!
# An uncountable family of reals independent modulo the integers

We extend `{1}` to a basis of `ℝ` over `ℚ` (a Hamel basis) and keep the basis elements other
than `1`. The resulting family `e : Γ → ℝ` is indexed by an uncountable type, and no nontrivial
integer combination of its members is an integer: if `∑ f γ • e γ = m` with `f` finitely
supported and `m ∈ ℤ`, then `f = 0`. Equivalently, the images of the `e γ` in `ℝ / ℤ` are
independent over `ℤ`. This is used for TBE-OP-2339.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Module

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- There is an uncountable family of reals such that no nontrivial integer combination of its
members is an integer. -/
theorem exists_uncountable_indep_mod_int :
    ∃ (Γ : Type) (e : Γ → ℝ), Uncountable Γ ∧
      ∀ (f : Γ →₀ ℤ) (m : ℤ), Finsupp.linearCombination ℤ e f = m → f = 0 := by
  classical
  have hs : LinearIndepOn ℚ id ({1} : Set ℝ) := (linearIndepOn_singleton_iff ℚ).2 one_ne_zero
  set B := hs.extend (subset_univ _) with hB
  let b : Basis B ℚ ℝ := Basis.extend hs
  have hb : ∀ x, b x = (x : ℝ) := Basis.extend_apply_self hs
  have h1 : (1 : ℝ) ∈ B := Basis.subset_extend hs rfl
  let Γ := {x : B // (x : ℝ) ≠ 1}
  let φ : Option Γ → B := fun o => o.elim ⟨1, h1⟩ (fun γ => γ.val)
  have hφ : Function.Injective φ := by
    rintro (_ | ⟨x, hx⟩) (_ | ⟨y, hy⟩) h
    · rfl
    · exact absurd (congrArg Subtype.val h).symm hy
    · exact absurd (congrArg Subtype.val h) hx
    · simp only [Option.elim_some, φ] at h
      subst h
      rfl
  have hli : LinearIndependent ℤ (b ∘ φ) :=
    (b.linearIndependent.comp φ hφ).restrict_scalars' ℤ
  refine ⟨Γ, fun γ => (γ.val : ℝ), ?_, ?_⟩
  · rw [← not_countable_iff]
    intro hΓ
    have hBc : Countable B := by
      have : Function.Surjective φ := by
        intro x
        by_cases hx : (x : ℝ) = 1
        · exact ⟨none, Subtype.ext hx.symm⟩
        · exact ⟨some ⟨x, hx⟩, rfl⟩
      exact this.countable
    have : Countable ℝ := b.repr.toEquiv.injective.countable
    exact not_countable_iff.2 (inferInstance : Uncountable ℝ) this
  · intro f m hfm
    let g : Option Γ →₀ ℤ := f.mapDomain some - Finsupp.single none m
    have hg : Finsupp.linearCombination ℤ (b ∘ φ) g = 0 := by
      have he : (b ∘ φ) ∘ some = fun γ : Γ => (γ.val : ℝ) := by
        funext γ
        simp [φ, hb]
      simp only [g, map_sub, Finsupp.linearCombination_mapDomain, he, hfm,
        Finsupp.linearCombination_single]
      simp [φ, hb]
    have hg0 := linearIndependent_iff.1 hli g hg
    ext γ
    have := congrArg (fun l : Option Γ →₀ ℤ => l (some γ)) hg0
    simpa [g, Finsupp.mapDomain_apply_of_injective (Option.some_injective _) f γ] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp2339

end
end _Consolidated_016

-- Source: TbeOp2408/Group.lean
section _Consolidated_017

/-!
# The order automorphisms of the rationals of the unit interval as a Polish group

Let `D` be the set of rational points of the open unit interval, viewed inside
`unitInterval`. The group `Aut` of order automorphisms of `D` carries the topology of pointwise
convergence on `D` with the discrete topology; we realise it as the topology induced by
`g ↦ (enc ∘ g, enc ∘ g⁻¹)` into `(D → ℕ) × (D → ℕ)` for an injection `enc : D → ℕ`. This is a
Polish topological group. Every `g : Aut` extends to an increasing homeomorphism `act g` of the
unit interval, giving continuous actions of `Aut` on `D` and on the unit interval, so `D` embeds
equivariantly into a compact metric `Aut`-space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-- The rational points of the open unit interval, as a subset of `unitInterval`. -/
def D : Set I := {x | 0 < x ∧ x < 1 ∧ ∃ q : ℚ, (q : ℝ) = x}

/-- `D` is countable. -/
theorem countable_D : D.Countable := by
  refine ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono ?_
  rintro x ⟨-, -, q, hq⟩
  exact ⟨q, hq⟩

/-- `D` is dense in the unit interval. -/
theorem dense_D : Dense D := by
  refine dense_of_exists_between fun a b hab ↦ ?_
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn (show (a : ℝ) < b from hab)
  have h0 : (0 : ℝ) < q := lt_of_le_of_lt a.property.1 haq
  have h1 : (q : ℝ) < 1 := lt_of_lt_of_le hqb b.property.2
  exact ⟨⟨q, h0.le, h1.le⟩, ⟨h0, h1, q, rfl⟩, haq, hqb⟩

/-- Points of `D` are positive. -/
theorem mem_D_pos {x : I} (hx : x ∈ D) : 0 < x := hx.1

/-- Points of `D` are less than `1`. -/
theorem mem_D_lt_one {x : I} (hx : x ∈ D) : x < 1 := hx.2.1

/-- `D` is countable, as a type. -/
instance : Countable D := countable_D.to_subtype

/-- `D` is nonempty. -/
instance : Nonempty D := dense_D.nonempty.to_subtype

/-- The group of order automorphisms of `D`. -/
abbrev Aut : Type := D ≃o D

/-- A fixed injection of `D` into `ℕ`. -/
def enc : D → ℕ := (Countable.exists_injective_nat D).choose

/-- `enc` is injective. -/
theorem enc_injective : Injective enc := (Countable.exists_injective_nat D).choose_spec

/-- A left inverse of `enc`. -/
def dec : ℕ → D := invFun enc

@[simp] theorem dec_enc (d : D) : dec (enc d) = d := leftInverse_invFun enc_injective d

/-- The coding map whose induced topology is the pointwise topology. -/
def code (g : Aut) : (D → ℕ) × (D → ℕ) := (enc ∘ g, enc ∘ g.symm)

/-- The topology of pointwise convergence on `Aut`, induced by `code`. -/
instance : TopologicalSpace Aut := TopologicalSpace.induced code inferInstance

/-- `code` is injective. -/
theorem code_injective : Injective code := by
  intro g h h
  ext d
  have := congr_fun (congr_arg Prod.fst h) d
  rw [enc_injective this]

/-- `code` is an embedding. -/
theorem isEmbedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

/-- `code` is continuous. -/
theorem continuous_code : Continuous code := isEmbedding_code.continuous

/-- Evaluation at an index that depends continuously, through a discrete space, on the
parameter. -/
theorem continuous_apply_of_discrete {Z J ι β : Type*} [TopologicalSpace Z]
    [TopologicalSpace J] [DiscreteTopology J] [TopologicalSpace β] {f : Z → ι → β}
    {g : Z → J} (k : J → ι) (hf : Continuous f) (hg : Continuous g) :
    Continuous fun z ↦ f z (k (g z)) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  have hev : ∀ᶠ w in 𝓝 z, g w = g z :=
    (hg.isOpen_preimage {g z} (isOpen_discrete _)).mem_nhds rfl
  refine ContinuousAt.congr (((continuous_apply (k (g z))).comp hf).continuousAt) ?_
  filter_upwards [hev] with w hw
  simp [hw]

/-- The set of codes of automorphisms. -/
def codeSet : Set ((D → ℕ) × (D → ℕ)) :=
  {p | (∀ d, enc (dec (p.1 d)) = p.1 d) ∧ (∀ d, enc (dec (p.2 d)) = p.2 d) ∧
    (∀ d, p.2 (dec (p.1 d)) = enc d) ∧ (∀ d, p.1 (dec (p.2 d)) = enc d) ∧
    (∀ a b : D, a ≤ b → dec (p.1 a) ≤ dec (p.1 b)) ∧
    (∀ a b : D, a ≤ b → dec (p.2 a) ≤ dec (p.2 b))}

/-- The codes of automorphisms are exactly the points of `codeSet`. -/
theorem range_code : range code = codeSet := by
  ext p
  constructor
  · rintro ⟨g, rfl⟩
    refine ⟨fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun a b hab ↦ ?_, fun a b hab ↦ ?_⟩
    · simp [code]
    · simp [code]
    · simp [code]
    · simp [code]
    · simpa [code] using g.monotone hab
    · simpa [code] using g.symm.monotone hab
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    let e : D ≃ D :=
      { toFun := fun d ↦ dec (p.1 d)
        invFun := fun d ↦ dec (p.2 d)
        left_inv := fun d ↦ by simp [h3]
        right_inv := fun d ↦ by simp [h4] }
    refine ⟨e.toOrderIso (fun a b h ↦ h5 a b h) (fun a b h ↦ h6 a b h), ?_⟩
    ext d
    · exact h1 d
    · exact h2 d

/-- `codeSet` is closed, each of its conditions involving finitely many coordinates. -/
theorem isClosed_codeSet : IsClosed codeSet := by
  have hc : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.1 d := fun d ↦ by fun_prop
  have hc' : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.2 d := fun d ↦ by fun_prop
  have hord : ∀ a b : D, ∀ f : (D → ℕ) × (D → ℕ) → D → ℕ, Continuous f →
      IsClosed (⋂ (_ : a ≤ b), {p | dec (f p a) ≤ dec (f p b)}) := fun a b f hf ↦
    isClosed_iInter fun _ ↦ (isClosed_discrete {x : ℕ × ℕ | dec x.1 ≤ dec x.2}).preimage
      (((continuous_apply a).comp hf).prodMk ((continuous_apply b).comp hf))
  simp only [codeSet, ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc' d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_fst)
      (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_snd)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc d)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc' d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.2) dec
      continuous_snd (hc d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.1) dec
      continuous_fst (hc' d)

/-- `Aut` is Polish: `code` is a closed embedding into a Polish space. -/
instance : PolishSpace Aut :=
  (IsClosedEmbedding.mk isEmbedding_code (range_code ▸ isClosed_codeSet)).polishSpace

/-- The inverse in `Aut` is the inverse order isomorphism. -/
theorem coe_inv (g : Aut) : ⇑g⁻¹ = g.symm := rfl

/-- Multiplication in `Aut` is composition. -/
theorem coe_mul (g h : Aut) : ⇑(g * h) = g ∘ h := rfl

/-- `Aut` is a topological group. -/
instance : IsTopologicalGroup Aut where
  continuous_mul := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun p : Aut × Aut ↦ p.1 * p.2) = fun p ↦
        ((fun d ↦ (code p.1).1 (dec ((code p.2).1 d))),
          (fun d ↦ (code p.2).2 (dec ((code p.1).2 d)))) := by
      funext p
      ext d <;> simp [code]
      rfl
    rw [this]
    have h1 : Continuous fun p : Aut × Aut ↦ code p.1 := continuous_code.comp continuous_fst
    have h2 : Continuous fun p : Aut × Aut ↦ code p.2 := continuous_code.comp continuous_snd
    refine Continuous.prodMk (continuous_pi fun d ↦ ?_) (continuous_pi fun d ↦ ?_)
    · exact continuous_apply_of_discrete dec (continuous_fst.comp h1)
        ((continuous_apply d).comp (continuous_fst.comp h2))
    · exact continuous_apply_of_discrete dec (continuous_snd.comp h2)
        ((continuous_apply d).comp (continuous_snd.comp h1))
  continuous_inv := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun g : Aut ↦ g⁻¹) = Prod.swap ∘ code := by
      funext g
      rfl
    rw [this]
    exact continuous_swap.comp continuous_code

/-- The basic open sets `{g | g p = q}` of the pointwise topology. -/
theorem isOpen_setOf_apply_eq (p q : D) : IsOpen {g : Aut | g p = q} := by
  have : {g : Aut | g p = q} = code ⁻¹' {x | x.1 p = enc q} := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, code, comp_apply]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ enc_injective h⟩
  rw [this]
  exact ((isOpen_discrete {enc q}).preimage (by fun_prop)).preimage continuous_code

/-! ### The action on the unit interval -/

/-- The increasing homeomorphism of the unit interval extending `g`. -/
def act (g : Aut) : I → I := DendriteTheory.denseOrderExtension g

/-- `act g` extends `g`. -/
theorem act_apply (g : Aut) (d : D) : act g d = g d :=
  DendriteTheory.denseOrderExtension_apply g d

/-- `act g` is strictly increasing. -/
theorem strictMono_act (g : Aut) : StrictMono (act g) :=
  DendriteTheory.strictMono_denseOrderExtension g dense_D

/-- `act g` is continuous. -/
theorem continuous_act (g : Aut) : Continuous (act g) :=
  DendriteTheory.continuous_denseOrderExtension g dense_D

/-- The identity acts trivially on the unit interval. -/
theorem act_one : act 1 = id :=
  (continuous_act 1).ext_on dense_D continuous_id fun x hx ↦ act_apply 1 ⟨x, hx⟩

/-- `act` is compatible with multiplication. -/
theorem act_mul (g h : Aut) : act (g * h) = act g ∘ act h :=
  (continuous_act _).ext_on dense_D ((continuous_act g).comp (continuous_act h)) fun x hx ↦ by
    simp only [comp_apply]
    rw [act_apply _ ⟨x, hx⟩, act_apply h ⟨x, hx⟩, act_apply g]
    rfl

/-- `act g⁻¹` is a left inverse of `act g`. -/
theorem act_inv_act (g : Aut) (x : I) : act g⁻¹ (act g x) = x := by
  rw [← comp_apply (f := act g⁻¹), ← act_mul, inv_mul_cancel, act_one, id]

/-- The action of `Aut` on the unit interval is jointly continuous. -/
theorem continuous_act₂ : Continuous fun p : Aut × I ↦ act p.1 p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨g₀, x₀⟩ ↦ tendsto_order.2 ⟨fun a ha ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hay, hyx⟩ := dense_D.exists_between ha
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : (p : I) < x₀ := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hyx
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Ioi_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc a < y := hay
      _ = act g p := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < act g x := strictMono_act g hx
  · intro b hb
    obtain ⟨y, hy, hxy, hyb⟩ := dense_D.exists_between hb
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : x₀ < (p : I) := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hxy
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Iio_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc act g x < act g p := strictMono_act g hx
      _ = y := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < b := hyb

/-- The action of `Aut` on `D`. -/
def actD (g : Aut) (d : D) : D := g d

/-- The action of `Aut` on `D` is jointly continuous. -/
theorem continuous_actD₂ : Continuous fun p : Aut × D ↦ actD p.1 p.2 := by
  rw [IsEmbedding.subtypeVal.isInducing.continuous_iff]
  have : (Subtype.val ∘ fun p : Aut × D ↦ actD p.1 p.2) =
      (fun p : Aut × I ↦ act p.1 p.2) ∘ fun p : Aut × D ↦ (p.1, (p.2 : I)) := by
    funext p
    exact (act_apply p.1 p.2).symm
  rw [this]
  exact continuous_act₂.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end
end _Consolidated_017

-- Source: TbeOp2446/Norm.lean
section _Consolidated_018

/-!
# Norm facts on the additive unit circle

On `UnitAddCircle = ℝ / ℤ` the norm `‖x‖` is the distance from a representative to the nearest
integer. We record that `‖n • x‖ = |n| * ‖x‖` as soon as `|n| * ‖x‖ ≤ 1 / 2`, that the
`c`-torsion of the circle is countable for `c ≠ 0`, and that a sequence of multiples `u n • x`
tending to `0` forces `c • x = 0` when `u n = c` infinitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CharacterizedFSigma

/-- The period `1` of `UnitAddCircle` is positive (scoped to this development). -/
scoped instance fact_zero_lt_one_real : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- Every point of the unit circle has a representative of absolute value its norm. -/
theorem exists_coe_eq_abs_eq_norm (x : UnitAddCircle) :
    ∃ t : ℝ, (t : UnitAddCircle) = x ∧ |t| = ‖x‖ := by
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective x
  refine ⟨s - round s, ?_, ?_⟩
  · have h : ((round s : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨round s, by simp⟩
    change ((s - round s : ℝ) : UnitAddCircle) = (s : UnitAddCircle)
    rw [AddCircle.coe_sub, h, sub_zero]
  · change |s - round s| = ‖((s : ℝ) : UnitAddCircle)‖
    rw [UnitAddCircle.norm_eq]

/-- On the unit circle, `‖n • x‖ = |n| * ‖x‖` when `|n| * ‖x‖ ≤ 1 / 2`. -/
theorem norm_zsmul_eq_of_le {n : ℤ} {x : UnitAddCircle} (h : |(n : ℝ)| * ‖x‖ ≤ 1 / 2) :
    ‖n • x‖ = |(n : ℝ)| * ‖x‖ := by
  obtain ⟨t, rfl, ht⟩ := exists_coe_eq_abs_eq_norm x
  rw [← ht] at h ⊢
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, ← abs_mul]
  refine (AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero).2 ?_
  rw [abs_mul]; simpa using h

/-- On the unit circle, `‖k • x‖ = k * ‖x‖` when `k * ‖x‖ ≤ 1 / 2`. -/
theorem norm_nsmul_eq_of_le {k : ℕ} {x : UnitAddCircle} (h : (k : ℝ) * ‖x‖ ≤ 1 / 2) :
    ‖k • x‖ = k * ‖x‖ := by
  have h' : |((k : ℤ) : ℝ)| * ‖x‖ ≤ 1 / 2 := by simpa using h
  simpa using norm_zsmul_eq_of_le h'

/-- The upper bound `‖n • x‖ ≤ |n| * ‖x‖`. -/
theorem norm_zsmul_le_abs (n : ℤ) (x : UnitAddCircle) : ‖n • x‖ ≤ |(n : ℝ)| * ‖x‖ := by
  simpa [Int.norm_eq_abs] using norm_zsmul_le n x

/-- For `c ≠ 0`, the `c`-torsion of the unit circle is countable. -/
theorem countable_zsmul_eq_zero {c : ℤ} (hc : c ≠ 0) :
    {x : UnitAddCircle | c • x = 0}.Countable := by
  refine (countable_range fun k : ℤ => (((k : ℝ) / c : ℝ) : UnitAddCircle)).mono ?_
  intro x hx
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective x
  change c • ((t : ℝ) : UnitAddCircle) = 0 at hx
  rw [← AddCircle.coe_zsmul, AddCircle.coe_eq_zero_iff] at hx
  obtain ⟨k, hk⟩ := hx
  refine ⟨k, ?_⟩
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  simp only [zsmul_eq_mul, mul_one] at hk
  change (((k : ℝ) / c : ℝ) : UnitAddCircle) = ((t : ℝ) : UnitAddCircle)
  rw [hk, mul_div_cancel_left₀ _ hc']

/-- If `u n • x → 0` and `u n = c` for infinitely many `n`, then `c • x = 0`. -/
theorem zsmul_eq_zero_of_tendsto {u : ℕ → ℤ} {c : ℤ} {x : UnitAddCircle}
    (hx : Tendsto (fun n => u n • x) atTop (𝓝 0)) (hc : {n | u n = c}.Infinite) :
    c • x = 0 := by
  refine norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_)
  have hev : ∀ᶠ n in atTop, ‖u n • x‖ < ε := by
    simpa [dist_zero_right] using (Metric.tendsto_nhds.1 hx) ε hε
  obtain ⟨n, hn, hn'⟩ := ((Nat.frequently_atTop_iff_infinite.2 hc).and_eventually hev).exists
  rw [zero_add, ← hn]
  exact hn'.le

end TopologyByExample.CharacterizedFSigma

end
end _Consolidated_018

-- Source: TbeOp2456/Pinch.lean
section _Consolidated_019

/-!
# A separately continuous collapse of the torus onto its coordinate circles

In one coordinate, a loop of degree one travels along a short interval whose
position depends on the other coordinate. The interval collapses from one side
of its limiting point, so every individual section is continuous.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

/-- The circle with period one. -/
abbrev C₁ := AddCircle (1 : ℝ)

/-- The two coordinate circles with their common origin. -/
abbrev W := {p : C₁ × C₁ // p.1 = 0 ∨ p.2 = 0}

private def radius (t : ℝ) := min t (1 - t)

private theorem radius_le (t : ℝ) : radius t ≤ 1 / 2 := by
  have := min_le_left t (1 - t)
  have := min_le_right t (1 - t)
  dsimp [radius]
  linarith

private theorem continuous_radius : Continuous radius := by unfold radius; fun_prop

private def leftEnd (a : ℝ) := 1 - a - (1 - 2 * a) ^ 2

private def clipped (s a : ℝ) := max 0 (min 1 ((s - leftEnd a) / (1 - 2 * a) ^ 2))

private def arc (s a : ℝ) : C₁ := if a = 1 / 2 then 0 else ↑(clipped s a)

private theorem arc_left {s a : ℝ} (h : s ≤ leftEnd a) : arc s a = 0 := by
  have hr : (s - leftEnd a) / (1 - 2 * a) ^ 2 ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sq_nonneg _)
  simp [arc, clipped, max_eq_left ((min_le_right _ _).trans hr)]

private theorem arc_right {s a : ℝ} (h : 1 - a ≤ s) : arc s a = 0 := by
  by_cases ha : a = 1 / 2
  · simp [arc, ha]
  have hp := sq_pos_of_ne_zero (show 1 - 2 * a ≠ 0 by intro H; apply ha; linarith)
  have hr : 1 ≤ (s - leftEnd a) / (1 - 2 * a) ^ 2 := by
    apply (le_div_iff₀ hp).2
    dsimp [leftEnd]
    linarith
  rw [arc, ite_eq_right ha, clipped, min_eq_left hr, max_eq_right zero_le_one]
  exact AddCircle.coe_period 1

private theorem continuous_arc_left (a : ℝ) : Continuous (arc · a) := by
  by_cases h : a = 1 / 2
  · simpa [arc, h] using (continuous_const : Continuous fun _ : ℝ ↦ (0 : C₁))
  simp only [arc, ite_eq_right h, clipped]
  apply (AddCircle.continuous_mk' 1).comp
  fun_prop

private theorem arc_center (s : ℝ) :
    ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), arc s a = 0 := by
  rcases le_or_gt s (1 / 2) with hs | hs
  · have h₁ : ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), 1 / 4 < a :=
      eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds (by norm_num))
    filter_upwards [h₁, self_mem_nhdsWithin] with a ha hb
    apply arc_left
    have hm := mul_nonneg (sub_nonneg.mpr (show (1 / 4 : ℝ) ≤ a from ha.le))
      (sub_nonneg.mpr (show a ≤ (1 / 2 : ℝ) from hb))
    dsimp [leftEnd]
    nlinarith
  · have h₁ : 1 - s < 1 / 2 := by linarith
    filter_upwards [eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds h₁)] with a ha
    exact arc_right (by linarith)

private theorem continuous_arc_radius (s : ℝ) : Continuous (fun t ↦ arc s (radius t)) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases h : radius t = 1 / 2
  · have ht : Tendsto radius (𝓝 t) (𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2)) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨h ▸ continuous_radius.continuousAt, Eventually.of_forall radius_le⟩
    apply ContinuousAt.congr_of_eventuallyEq (f := fun _ : ℝ ↦ (0 : C₁)) continuousAt_const
    exact ht.eventually (arc_center s)
  · have ht := continuous_radius.continuousAt (x := t)
    have hn : 1 - 2 * radius t ≠ 0 := by intro he; apply h; linarith
    have he : (fun u ↦ arc s (radius u)) =ᶠ[𝓝 t]
        (fun u ↦ ((clipped s (radius u) : ℝ) : C₁)) := by
      filter_upwards [ht.eventually_ne h] with u hu
      simp only [arc, ite_eq_right hu]
    apply ContinuousAt.congr_of_eventuallyEq _ he
    apply (AddCircle.continuous_mk' 1).continuousAt.comp
    unfold clipped leftEnd
    fun_prop (disch := positivity)

private theorem arc_base (s : ℝ) (hs : s ∈ Icc 0 1) : arc s 0 = ↑s := by
  simp [arc, clipped, leftEnd, min_eq_right hs.2, max_eq_right hs.1]

private theorem arc_outside {s t : ℝ} (ht : t ∈ Icc 0 1)
    (h : radius s ≤ radius t) : arc s (radius t) = 0 := by
  let a := radius t
  have ha : 0 ≤ a := le_min ht.1 (sub_nonneg.mpr ht.2)
  have hb : a ≤ 1 / 2 := radius_le _
  have hleft : a ≤ leftEnd a := by
    dsimp [leftEnd]
    nlinarith [mul_nonneg ha (sub_nonneg.mpr hb)]
  rcases le_or_gt s (1 - s) with hs | hs
  · change min s (1 - s) ≤ a at h
    rw [min_eq_left hs] at h
    exact arc_left (h.trans hleft)
  · apply arc_right
    have : 1 - s ≤ a := by change min s (1 - s) ≤ a at h; rwa [min_eq_right hs.le] at h
    linarith

private def rep (x : C₁) : ℝ := AddCircle.equivIco (1 : ℝ) 0 x

private theorem rep_mem (x : C₁) : rep x ∈ Icc 0 1 := by
  exact Ico_subset_Icc_self (by simpa [rep] using
    (AddCircle.equivIco (1 : ℝ) 0 x).property)

private theorem rep_zero : rep 0 = 0 := by
  exact AddCircle.equivIco_coe_of_mem (by norm_num)

private theorem rep_coe (x : C₁) : (rep x : C₁) = x := AddCircle.coe_equivIco

private def coord (x y : C₁) := arc (rep x) (radius (rep y))

private theorem cont_coord_first (y : C₁) : Continuous (coord · y) := by
  let a := radius (rep y)
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ)) (f := fun s ↦ arc s a)
  · have h₀ : radius 0 = 0 := by norm_num [radius]
    have h₁ : radius 1 = 0 := by norm_num [radius]
    have h : 0 ≤ a := le_min (rep_mem y).1 (sub_nonneg.mpr (rep_mem y).2)
    exact (arc_outside (s := 0) (rep_mem y) (h₀.symm ▸ h)).trans
      (arc_outside (s := 1) (rep_mem y) (h₁.symm ▸ h)).symm
  · exact (continuous_arc_left a).continuousOn

private theorem cont_coord_second (x : C₁) : Continuous (coord x) := by
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ))
    (f := fun t ↦ arc (rep x) (radius t))
  · norm_num [radius]
  · exact (continuous_arc_radius _).continuousOn

/-- A retraction of the torus onto the figure eight which is continuous on horizontal and
vertical circles separately. -/
private def pinch (x y : C₁) : W := by
  exact ⟨(coord x y, coord y x), (le_total (radius (rep x)) (radius (rep y))).elim
    (fun h ↦ Or.inl (arc_outside (rep_mem y) h))
    (fun h ↦ Or.inr (arc_outside (rep_mem x) h))⟩

/-- Continuity of a horizontal section of the retraction. -/
private theorem continuous_pinch_first (y : C₁) : Continuous (pinch · y) :=
  ((cont_coord_first y).prodMk (cont_coord_second y)).subtype_mk _

/-- Continuity of a vertical section of the retraction. -/
private theorem continuous_pinch_second (x : C₁) : Continuous (pinch x) :=
  ((cont_coord_second x).prodMk (cont_coord_first x)).subtype_mk _

/-- The retraction fixes the two circle axes. -/
private theorem pinch_fix (p : W) : pinch p.val.1 p.val.2 = p := by
  have h (x : C₁) : coord x 0 = x := by
    simp only [coord, rep_zero, show radius 0 = 0 by norm_num [radius], arc_base _ (rep_mem x),
      rep_coe]
  have k (x : C₁) : coord 0 x = 0 := by
    apply arc_outside (rep_mem x)
    rw [rep_zero, show radius 0 = 0 by norm_num [radius]]
    exact le_min (rep_mem x).1 (sub_nonneg.mpr (rep_mem x).2)
  rcases p with ⟨⟨x,y⟩, hx | hy⟩ <;> apply Subtype.ext
  · change x = 0 at hx
    subst x
    exact Prod.ext (k _) (h _)
  · change y = 0 at hy
    subst y
    exact Prod.ext (h _) (k _)

/-- The figure eight is a retract of the torus by a map with continuous coordinate sections. -/
theorem exists_pinch : ∃ r : C₁ → C₁ → W,
    (∀ y, Continuous (r · y)) ∧ (∀ x, Continuous (r x)) ∧ ∀ p : W, r p.val.1 p.val.2 = p :=
  ⟨pinch, continuous_pinch_first, continuous_pinch_second, pinch_fix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2456

end
end _Consolidated_019

-- Source: TbeOp2578/CountableDependence.lean
section _Consolidated_020

/-!
# Continuous functions on compact products depend on countably many coordinates

Let `X = ∀ i, α i` be a product of uniform spaces which is compact, and let `g : X → β` be a
continuous map into a Hausdorff (T₀) uniform space whose uniformity is countably generated (for
instance a metric space). Then there is a countable set `A` of coordinates such that `g x` depends
only on the coordinates of `x` in `A` (`exists_countable_dependsOn_of_compactSpace`). The special
case of maps from the Tychonoff cube `[0, 1]^J` to `[0, 1]` is `exists_countable_dependsOn`.

This is Theorem 2 in P. Koszmider, Canad. Math. Bull. 35 (1992), stated there for products of
compact spaces with values in a metric space and attributed to Y. Mibu (1944). The argument is
the standard one: `g` is uniformly continuous, each basic entourage of the target pulls back to
an entourage of the product that is controlled by finitely many coordinates, and the countably
many finite sets so obtained form `A`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Filter Set
open scoped Uniformity

/-- **Mibu's theorem**, general form: a continuous map from a compact product of uniform spaces
into a T₀ uniform space with countably generated uniformity depends on countably many
coordinates. -/
theorem exists_countable_dependsOn_of_compactSpace {ι : Type*} {α : ι → Type*}
    [∀ i, UniformSpace (α i)] [CompactSpace (∀ i, α i)] {β : Type*} [UniformSpace β]
    [T0Space β] [(𝓤 β).IsCountablyGenerated] (g : (∀ i, α i) → β) (hg : Continuous g) :
    ∃ A : Set ι, A.Countable ∧ DependsOn g A := by
  obtain ⟨t, ht⟩ := (𝓤 β).exists_antitone_basis
  have hu := CompactSpace.uniformContinuous_of_continuous hg
  have hmem : ∀ n, (fun p : (∀ i, α i) × (∀ i, α i) ↦ (g p.1, g p.2)) ⁻¹' t n ∈
      ⨅ i, comap (fun a : (∀ i, α i) × (∀ i, α i) ↦ (a.1 i, a.2 i)) (𝓤 (α i)) := by
    intro n
    rw [← Pi.uniformity]
    exact hu (ht.mem n)
  choose I hIfin V hV hVeq using fun n ↦ Filter.mem_iInf.1 (hmem n)
  refine ⟨⋃ n, I n, countable_iUnion fun n ↦ (hIfin n).countable, ?_⟩
  intro x y hxy
  refine eq_of_uniformity_basis ht.toHasBasis fun {n} _ ↦ ?_
  have hx : (x, y) ∈ ⋂ i, V n i := by
    refine mem_iInter.2 fun i ↦ ?_
    obtain ⟨s, hs, hsV⟩ := hV n i
    apply hsV
    have hi : x i = y i := hxy i (mem_iUnion.2 ⟨n, i.property⟩)
    simp only [mem_preimage, hi]
    exact refl_mem_uniformity hs
  rw [← hVeq n] at hx
  exact hx

/-- **Mibu's theorem** for the Tychonoff cube: a continuous map `[0, 1]^J → [0, 1]` depends on
countably many coordinates. -/
theorem exists_countable_dependsOn {J : Type*} (g : (J → unitInterval) → unitInterval)
    (hg : Continuous g) : ∃ A : Set J, A.Countable ∧ DependsOn g A :=
  exists_countable_dependsOn_of_compactSpace g hg

end TopologyByExample.CompleteInvariance

end
end _Consolidated_020

-- Source: TbeOp2578/CubeFixedPoint.lean
section _Consolidated_021

/-!
# Tychonoff cubes have the fixed-point property

Every continuous self-map of a Tychonoff cube `[0, 1]^J`, for an arbitrary index type `J`, has a
fixed point (`fixedPointProperty_pi_unitInterval`).

This is the classical fixed-point property of Tychonoff cubes; it is Theorem 4 in P. Koszmider,
Canad. Math. Bull. 35 (1992), derived there from Schauder's theorem for finite subproducts and a
compactness argument for which E. Dyer (1956) is cited. The proof here is the standard reduction
to Brouwer's theorem. Given `f`, for a finite set `S` of coordinates let
`C S` be the closed set of points `x` with `f x i = x i` for every `i ∈ S`. Identifying `[0, 1]^S`
with `[0, 1]^n`, Brouwer's theorem applied to `u ↦ (i ↦ f (ext u) i)`, where `ext u` extends `u`
by `0` off `S`, shows that `C S` is nonempty. The sets `C S` form a family directed by reverse
inclusion (`C (S ∪ T) ⊆ C S ∩ C T`) in a compact space, so they have a common point, which is a
fixed point of `f`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Set

/-- Brouwer's theorem for `[0, 1]^S` with `S` a finite set of coordinates. -/
theorem fixedPointProperty_finset_unitInterval {J : Type*} (S : Finset J) :
    FixedPointProperty (S → unitInterval) := by
  have := PolishSpaces.fixedPointProperty_fin_unitInterval S.card
  exact Homeomorph.fixedPointProperty_of_homeomorph
    (Homeomorph.piCongrLeft (Y := fun _ : S ↦ unitInterval) S.equivFin.symm)

/-- **Tychonoff cubes have the fixed-point property** (Dyer): every continuous self-map of
`[0, 1]^J` has a fixed point. -/
theorem fixedPointProperty_pi_unitInterval (J : Type*) :
    FixedPointProperty (J → unitInterval) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let C : Finset J → Set (J → unitInterval) := fun S ↦ {x | ∀ i ∈ S, f x i = x i}
  have hCcl : ∀ S, IsClosed (C S) := fun S ↦ by
    simp only [C, ofPred_forall]
    exact isClosed_biInter fun i _ ↦
      isClosed_eq ((continuous_apply i).comp hf) (continuous_apply i)
  have hCne : ∀ S, (C S).Nonempty := by
    intro S
    let ext : (S → unitInterval) → J → unitInterval :=
      fun u j ↦ if h : j ∈ S then u ⟨j, h⟩ else 0
    have hext : Continuous ext := continuous_pi fun j ↦ by
      by_cases h : j ∈ S
      · simpa [ext, h] using continuous_apply (⟨j, h⟩ : S)
      · simpa [ext, h] using continuous_const
    obtain ⟨u, hu⟩ := (fixedPointProperty_finset_unitInterval S).out
      (fun u i ↦ f (ext u) i)
      (continuous_pi fun i ↦ (continuous_apply (i : J)).comp (hf.comp hext))
    refine ⟨ext u, fun i hi ↦ ?_⟩
    have := congrFun hu ⟨i, hi⟩
    simpa [ext, hi] using this
  have hdir : Directed (· ⊇ ·) C := fun S T ↦
    ⟨S ∪ T, fun x hx i hi ↦ hx i (Finset.mem_union_left T hi),
      fun x hx i hi ↦ hx i (Finset.mem_union_right S hi)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hdir hCne
    (fun S ↦ (hCcl S).isCompact) hCcl
  refine ⟨x, funext fun i ↦ ?_⟩
  exact (mem_iInter.1 hx {i}) i (Finset.mem_singleton_self i)

end TopologyByExample.CompleteInvariance

end
end _Consolidated_021

-- Source: TbeOp2578/Perturbation.lean
section _Consolidated_022

/-!
# A perturbation lemma for fixed points in Tychonoff cubes

Let `I = [0, 1]` and suppose the cube `J → I` has the fixed-point property. Let
`H : (J → I) → (J → I) → (J → I)` be jointly continuous, viewed as a family of self-maps `H z` of
the cube indexed by `z`. If a parameter `w` lies in the closure of two sets `Z₀` and `Z₁` such
that every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1` for
`z ∈ Z₁`, then `H w` has a fixed point whose coordinate `α` is neither `0` nor `1`
(`false_of_perturbation` derives a contradiction from the opposite assumption).

The proof is a "continuity of fixed points" argument. On the compact slab `K` of points whose
coordinate `α` lies in `[1/4, 3/4]`, the map `H w` moves every point, and a finite subcover yields
finitely many coordinates and an `ε > 0` such that each point of `K` is moved by more than `2ε` in
one of these coordinates. By uniform convergence of `H z` to `H w` as `z → w`, there are
`z₀ ∈ Z₀` and `z₁ ∈ Z₁` with `H z₀` and `H z₁` within `ε` of `H w` in those coordinates. The map
interpolating between `H z₁` (where coordinate `α` is below `1/4`) and `H z₀` (where it is above
`3/4`) then has no fixed point, against the fixed-point property.

This is the agents' own streamlining of Lemmas 5 and 6 of Koszmider's paper on fixed-point
properties of products (Canad. Math. Bull. 35 (1992)), merging them into one interpolation step
and avoiding metrics on the cube; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The cut-off function `t ↦ max 0 (min 1 (3/2 - 2t))`: equal to `1` for `t ≤ 1/4`, to `0` for
`t ≥ 3/4`, continuous, with values in `[0, 1]`. -/
noncomputable def perturbationCutoff (t : ℝ) : ℝ := max 0 (min 1 (3 / 2 - 2 * t))

/-- The cut-off is nonnegative. -/
lemma perturbationCutoff_nonneg (t : ℝ) : 0 ≤ perturbationCutoff t := le_max_left _ _

/-- The cut-off is at most `1`. -/
lemma perturbationCutoff_le_one (t : ℝ) : perturbationCutoff t ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

/-- The cut-off is continuous. -/
lemma continuous_perturbationCutoff : Continuous perturbationCutoff := by
  unfold perturbationCutoff; fun_prop

/-- The cut-off equals `1` at and below `1/4`. -/
lemma perturbationCutoff_of_le {t : ℝ} (ht : t ≤ 1 / 4) : perturbationCutoff t = 1 := by
  unfold perturbationCutoff
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

/-- The cut-off equals `0` at and above `3/4`. -/
lemma perturbationCutoff_of_ge {t : ℝ} (ht : 3 / 4 ≤ t) : perturbationCutoff t = 0 := by
  unfold perturbationCutoff
  rw [min_eq_right (by linarith), max_eq_left (by linarith)]

/-- **Perturbation lemma.** Suppose the cube `J → [0, 1]` has the fixed-point property and `H` is
a jointly continuous family of self-maps of the cube. If `w` is in the closure of `Z₀` and of
`Z₁`, every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1`
for `z ∈ Z₁`, then some fixed point of `H w` has coordinate `α` different from `0` and `1`. -/
theorem false_of_perturbation {J : Type*} [FixedPointProperty (J → unitInterval)]
    (α : J) (H : (J → unitInterval) → (J → unitInterval) → (J → unitInterval))
    (hH : Continuous (Function.uncurry H)) (w : J → unitInterval)
    (Z₀ Z₁ : Set (J → unitInterval)) (h₀ : w ∈ closure Z₀) (h₁ : w ∈ closure Z₁)
    (ha₀ : ∀ z ∈ Z₀, ∀ y, H z y = y → y α = 0)
    (ha₁ : ∀ z ∈ Z₁, ∀ y, H z y = y → y α = 1)
    (hb : ∀ y, H w y = y → y α = 0 ∨ y α = 1) : False := by
  classical
  have hev : Continuous fun y : J → unitInterval => ((y α : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply α)
  have hHz : ∀ z, Continuous (H z) := fun z => hH.comp (Continuous.prodMk_right z)
  -- The compact slab `K` and a finite subcover by "moved in coordinate `i`" sets.
  set K : Set (J → unitInterval) := {y | (1 / 4 : ℝ) ≤ y α ∧ (y α : ℝ) ≤ 3 / 4} with hK
  have hKc : IsCompact K :=
    ((isClosed_le continuous_const hev).inter (isClosed_le hev continuous_const)).isCompact
  let O : J × ℕ → Set (J → unitInterval) :=
    fun p => {y | 1 / ((p.2 : ℝ) + 1) < dist (H w y p.1) (y p.1)}
  have hO : ∀ p, IsOpen (O p) := fun p =>
    isOpen_lt continuous_const (((continuous_apply p.1).comp (hHz w)).dist (continuous_apply p.1))
  have hcover : K ⊆ ⋃ p, O p := by
    intro y hy
    have hne : H w y ≠ y := by
      intro h
      rcases hb y h with h0 | h1
      · have := hy.1; rw [h0] at this; norm_num at this
      · have := hy.2; rw [h1] at this; norm_num at this
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hi)
    exact mem_iUnion.mpr ⟨(i, n), hn⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover O hO hcover
  set N := t.sup Prod.snd
  set ε : ℝ := 1 / (2 * ((N : ℝ) + 1)) with hεdef
  have hε : 0 < ε := by positivity
  have hmoved : ∀ y ∈ K, ∃ p ∈ t, 2 * ε < dist (H w y p.1) (y p.1) := by
    intro y hy
    obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp (ht hy)
    refine ⟨p, hp, lt_of_le_of_lt ?_ hyp⟩
    have hle : (p.2 : ℝ) + 1 ≤ N + 1 := by
      have : p.2 ≤ N := Finset.le_sup (f := Prod.snd) hp
      exact_mod_cast Nat.succ_le_succ this
    have h2 : 2 * ε = 1 / ((N : ℝ) + 1) := by
      rw [hεdef]; field_simp
    rw [h2]
    exact one_div_le_one_div_of_le (by positivity) hle
  -- Uniform closeness of `H z` to `H w` in the finitely many relevant coordinates.
  have hunif : ∀ i, ∀ᶠ z in 𝓝 w, ∀ y, dist (H z y i) (H w y i) < ε := by
    intro i
    have hc : Continuous (Function.uncurry fun z y => H z y i) := (continuous_apply i).comp hH
    have hu := Metric.tendstoUniformly_iff.mp
      (Continuous.tendstoUniformly (fun z y => H z y i) hc w) ε hε
    filter_upwards [hu] with z hz y
    rw [dist_comm]; exact hz y
  have hall : ∀ᶠ z in 𝓝 w, ∀ p ∈ t, ∀ y, dist (H z y p.1) (H w y p.1) < ε :=
    (eventually_all_finset t).2 fun p _ => hunif p.1
  obtain ⟨z₀, hz₀, hcl₀⟩ := ((mem_closure_iff_frequently.mp h₀).and_eventually hall).exists
  obtain ⟨z₁, hz₁, hcl₁⟩ := ((mem_closure_iff_frequently.mp h₁).and_eventually hall).exists
  -- The interpolated map.
  let β : (J → unitInterval) → ℝ := fun y => perturbationCutoff (y α)
  have hβ0 : ∀ y, 0 ≤ β y := fun y => perturbationCutoff_nonneg _
  have hβ1 : ∀ y, β y ≤ 1 := fun y => perturbationCutoff_le_one _
  have hmem : ∀ y i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) ∈ unitInterval := by
    intro y i
    have a0 := (H z₁ y i).property.1; have a1 := (H z₁ y i).property.2
    have c0 := (H z₀ y i).property.1; have c1 := (H z₀ y i).property.2
    have b0 := hβ0 y; have b1 := hβ1 y
    constructor <;> nlinarith [mul_nonneg b0 a0, mul_nonneg (sub_nonneg.2 b1) c0,
      mul_nonneg b0 (sub_nonneg.2 a1), mul_nonneg (sub_nonneg.2 b1) (sub_nonneg.2 c1)]
  let g : (J → unitInterval) → (J → unitInterval) :=
    fun y i => ⟨β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ), hmem y i⟩
  have hβc : Continuous β := continuous_perturbationCutoff.comp hev
  have hgc : Continuous g := by
    refine continuous_pi fun i => Continuous.subtype_mk ?_ _
    have h1 : Continuous fun y => (H z₁ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₁))
    have h0 : Continuous fun y => (H z₀ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₀))
    exact (hβc.mul h1).add ((continuous_const.sub hβc).mul h0)
  obtain ⟨y, hy⟩ := FixedPointProperty.out g hgc
  have hyi : ∀ i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) = y i := fun i =>
    congrArg Subtype.val (congrFun hy i)
  by_cases hlo : (y α : ℝ) < 1 / 4
  · have hβy : β y = 1 := perturbationCutoff_of_le hlo.le
    have hfix : H z₁ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₁ z₁ hz₁ y hfix
    rw [this] at hlo; norm_num at hlo
  by_cases hhi : 3 / 4 < (y α : ℝ)
  · have hβy : β y = 0 := perturbationCutoff_of_ge hhi.le
    have hfix : H z₀ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₀ z₀ hz₀ y hfix
    rw [this] at hhi; norm_num at hhi
  obtain ⟨p, hp, hfar⟩ := hmoved y ⟨not_lt.mp hlo, not_lt.mp hhi⟩
  have e1 := hcl₁ p hp y
  have e0 := hcl₀ p hp y
  rw [Subtype.dist_eq, Real.dist_eq] at e1 e0 hfar
  rw [← hyi p.1] at hfar
  set a : ℝ := (H z₁ y p.1 : ℝ)
  set c : ℝ := (H z₀ y p.1 : ℝ)
  set d : ℝ := (H w y p.1 : ℝ)
  have b0 := hβ0 y
  have b1 := hβ1 y
  have key : |d - (β y * a + (1 - β y) * c)| ≤ ε := by
    rw [abs_le]
    obtain ⟨e1l, e1r⟩ := abs_lt.mp e1
    obtain ⟨e0l, e0r⟩ := abs_lt.mp e0
    constructor <;> nlinarith [mul_nonneg b0 (sub_nonneg.2 b1)]
  linarith

end TopologyByExample.CompleteInvariance

end
end _Consolidated_022

-- Source: TbeOp2578/Splitting.lean
section _Consolidated_023

/-!
# A splitting set in the cube indexed by `ω₁ ⊕ ω₁`

This file holds the combinatorial half of the proof that `[0, 1]^{ω₁}` does not have the complete
invariance property. The index set is `J = ω₁ ⊕ ω₁`: the coordinates `Sum.inl γ` are
*constrained* and the coordinates `Sum.inr γ` are *free*, and both have rank `γ` (`rk`).

* `exists_closed_rank`: for any assignment of countable sets `A j ⊆ J`, there is a countable
  ordinal `δ`, the supremum of a strictly increasing sequence below it, such that the set of
  coordinates of rank below `δ` is closed under `A`. This replaces the club-set argument of
  Koszmider's Lemma 3 and Theorem 12 (only one such ordinal is needed).
* `splitSet`: the closed set of `{0, 1}`-valued points `x` such that, for each `δ` that is the
  limit of a strictly increasing sequence, the value at the constrained coordinate `δ` is forced
  by the free coordinates along a fixed cofinal sequence `seq δ`: a `0` at position `n` forces
  the parity of `n`. This explicit set replaces the inverse-limit recursion of Koszmider's
  Theorem 13; it has the same role (a "splitting set").
* `approx δ m`: points of `splitSet` that agree with the constant `1` on more and more
  coordinates of rank below `δ`, and whose constrained coordinate `δ` is forced to be the parity
  of `m` (`tendsto_approx`, `approx_mem_splitSet`).

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229 (read in full). The construction here is the agents' own
simplification of the paper's splitting set; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The rank of a coordinate of `OmegaOne ⊕ OmegaOne`: its ordinal in either copy. -/
def rk : OmegaOne ⊕ OmegaOne → OmegaOne := Sum.elim id id

/-- `s` is a strictly increasing sequence below `δ` with supremum `δ`. -/
def IsCof (δ : OmegaOne) (s : ℕ → OmegaOne) : Prop :=
  StrictMono s ∧ (∀ n, s n < δ) ∧ ∀ γ < δ, ∃ n, γ < s n

/-- The coordinates of rank at most `γ` form a countable set. -/
theorem countable_rk_le (γ : OmegaOne) : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ}.Countable := by
  have h : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ} = Sum.inl '' Iic γ ∪ Sum.inr '' Iic γ := by
    ext (j | j) <;> simp [rk]
  rw [h]
  exact ((OmegaOne.countable_Iic γ).image _).union ((OmegaOne.countable_Iic γ).image _)

/-- **Closure ordinal.** For countable sets `A j`, some `δ`, the supremum of a strictly increasing
sequence below it, has the set of coordinates of rank below `δ` closed under `A`. -/
theorem exists_closed_rank (A : OmegaOne ⊕ OmegaOne → Set (OmegaOne ⊕ OmegaOne))
    (hA : ∀ j, (A j).Countable) :
    ∃ δ s, IsCof δ s ∧ ∀ j, rk j < δ → ∀ k ∈ A j, rk k < δ := by
  have hS : ∀ γ : OmegaOne, ∃ b, γ < b ∧ ∀ j, rk j ≤ γ → ∀ k ∈ A j, rk k < b := by
    intro γ
    have hc : (⋃ j ∈ {j | rk j ≤ γ}, rk '' A j).Countable :=
      (countable_rk_le γ).biUnion fun j _ ↦ (hA j).image _
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.insert γ)
    refine ⟨Order.succ b, (hb (mem_insert _ _)).trans_lt (Order.lt_succ b), ?_⟩
    intro j hj k hk
    refine (hb (mem_insert_of_mem _ ?_)).trans_lt (Order.lt_succ b)
    exact mem_biUnion hj (mem_image_of_mem _ hk)
  choose g hg using hS
  let d : ℕ → OmegaOne := fun n ↦ g^[n] ⊥
  have hd : ∀ n, d (n + 1) = g (d n) := fun n ↦ Function.iterate_succ_apply' g n ⊥
  have hmono : StrictMono d := strictMono_nat_of_lt_succ fun n ↦ by rw [hd]; exact (hg _).1
  have hbdd : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
  have hle : ∀ n, d n ≤ ⨆ n, d n := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ n, d n < ⨆ n, d n := fun n ↦ (hmono (Nat.lt_succ_self n)).trans_le (hle _)
  refine ⟨⨆ n, d n, d, ⟨hmono, hlt, fun γ hγ ↦ (lt_ciSup_iff hbdd).1 hγ⟩, ?_⟩
  intro j hj k hk
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hj
  exact ((hg (d n)).2 j hn.le k hk).trans_le (by rw [← hd]; exact hle _)

/-- A fixed cofinal sequence for each `δ` that has one (an arbitrary sequence otherwise). -/
noncomputable def seq (δ : OmegaOne) : ℕ → OmegaOne :=
  open Classical in if h : ∃ s, IsCof δ s then h.choose else fun _ ↦ ⊥

/-- The chosen sequence is cofinal whenever some cofinal sequence exists. -/
theorem seq_spec {δ : OmegaOne} (h : ∃ s, IsCof δ s) : IsCof δ (seq δ) := by
  unfold seq
  split_ifs
  exact h.choose_spec

/-- The parity of `n` as a point of `[0, 1]`: `0` for even `n`, `1` for odd `n`. -/
noncomputable def par (n : ℕ) : unitInterval :=
  open Classical in if Even n then 0 else 1

/-- The splitting set: `{0, 1}`-valued points in which, for every `δ` with a cofinal sequence, a
`0` at the free coordinate `seq δ n` forces the value `par n` at the constrained coordinate `δ`. -/
def splitSet : Set (OmegaOne ⊕ OmegaOne → unitInterval) :=
  {x | (∀ j, x j = 0 ∨ x j = 1) ∧
    ∀ δ, (∃ s, IsCof δ s) → ∀ n, x (Sum.inr (seq δ n)) = 1 ∨ x (Sum.inl δ) = par n}

/-- The splitting set is closed. -/
theorem isClosed_splitSet : IsClosed splitSet := by
  have h01 : ∀ (j : OmegaOne ⊕ OmegaOne) (c : unitInterval),
      IsClosed {x : OmegaOne ⊕ OmegaOne → unitInterval | x j = c} :=
    fun j c ↦ isClosed_eq (continuous_apply j) continuous_const
  rw [splitSet, ofPred_and]
  refine IsClosed.inter ?_ ?_
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun j ↦ (h01 j 0).union (h01 j 1)
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun δ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun n ↦
      (h01 _ 1).union (h01 _ _)

/-- The constant point `1` lies in the splitting set. -/
theorem one_mem_splitSet : (fun _ ↦ 1 : OmegaOne ⊕ OmegaOne → unitInterval) ∈ splitSet :=
  ⟨fun _ ↦ Or.inr rfl, fun _ _ _ ↦ Or.inl rfl⟩

/-- In a point of the splitting set, a `0` at the free coordinate `seq δ n` forces the
constrained coordinate `δ` to be `par n`. -/
theorem splitSet_forced {x : OmegaOne ⊕ OmegaOne → unitInterval} (hx : x ∈ splitSet)
    {δ : OmegaOne} (hδ : ∃ s, IsCof δ s) {n : ℕ} (h0 : x (Sum.inr (seq δ n)) = 0) :
    x (Sum.inl δ) = par n := by
  refine (hx.2 δ hδ n).resolve_left ?_
  rw [h0]
  exact fun h ↦ zero_ne_one (congrArg Subtype.val h)

/-- The approximating points: `0` at the free coordinate `seq δ m` and at the constrained
coordinates that this forces to be `0`, and `1` elsewhere. -/
noncomputable def approx (δ : OmegaOne) (m : ℕ) : OmegaOne ⊕ OmegaOne → unitInterval :=
  open Classical in
  Sum.elim (fun γ ↦ if (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m then 0 else 1)
    (fun η ↦ if η = seq δ m then 0 else 1)

/-- The approximating points lie in the splitting set. -/
theorem approx_mem_splitSet (δ : OmegaOne) (m : ℕ) : approx δ m ∈ splitSet := by
  classical
  refine ⟨fun j ↦ ?_, fun γ hγ n ↦ ?_⟩
  · rcases j with γ | η <;> simp only [approx, Sum.elim_inl, Sum.elim_inr] <;>
      split_ifs <;> simp
  · simp only [approx, Sum.elim_inl, Sum.elim_inr]
    by_cases he : seq γ n = seq δ m
    · right
      by_cases hn : Even n
      · have h1 : (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m := ⟨hγ, n, hn, he⟩
        simp only [h1, par, hn, and_self, ite_true]
      · have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
          rintro ⟨-, n', hn', he'⟩
          have := (seq_spec hγ).1.injective (he'.trans he.symm)
          exact hn (this ▸ hn')
        simp only [this, par, hn, ite_false]
    · left
      simp only [he, ite_false]

/-- The approximating point `approx δ m` has `0` at the free coordinate `seq δ m`. -/
theorem approx_inr_seq (δ : OmegaOne) (m : ℕ) : approx δ m (Sum.inr (seq δ m)) = 0 := by
  simp [approx]

/-- On each coordinate of rank below `δ`, the approximating points are eventually `1`. -/
theorem eventually_approx_eq_one {δ : OmegaOne} (hδ : ∃ s, IsCof δ s)
    {j : OmegaOne ⊕ OmegaOne} (hj : rk j < δ) : ∀ᶠ m in atTop, approx δ m j = 1 := by
  classical
  obtain ⟨hmono, -, hcof⟩ := seq_spec hδ
  obtain ⟨N, hN⟩ := hcof (rk j) hj
  filter_upwards [eventually_ge_atTop N] with m hm
  have hlt : rk j < seq δ m := hN.trans_le (hmono.monotone hm)
  rcases j with γ | η
  · simp only [approx, Sum.elim_inl]
    have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
      rintro ⟨hγ, n, -, he⟩
      have : seq γ n < γ := (seq_spec hγ).2.1 n
      exact absurd (he ▸ this) (not_lt.2 hlt.le)
    simp only [this, ite_false]
  · simp only [approx, Sum.elim_inr]
    have hne : η ≠ seq δ m := hlt.ne
    simp only [hne, ite_false]

end TopologyByExample.CompleteInvariance

end
end _Consolidated_023

-- Source: TbeOp2708/JSSSpace.lean
section _Consolidated_024

/-!
# A first countable space without a point-countable `π`-base

For `k : ℕ` let `W k` be the initial ordinal `ω_k`, a well-ordered set of cardinality `ℵ_k`.
The Juhász–Soukup–Szentmiklóssy space `JSSSpace` is the set `∏_k W k` with the topology
generated by the sets
`U_n(f) = {g | f ≤ g pointwise and g i = f i for i < n}`.

* If `g ∈ U_n(f)` and `n ≤ m` then `U_m(g) ⊆ U_n(f)`; so these sets form a basis and
  `U_0(f) ⊇ U_1(f) ⊇ ⋯` is a neighbourhood base at `f`: the space is first countable.
* Each `U_n(f)` is closed, and two points differing at `k` are separated by `U_{k+1}`; so the
  space is Hausdorff with a basis of clopen sets, hence Tychonoff.
* It has no point-countable `π`-base. Given one, `P`, choose for each `U ∈ P` a basic set
  `U_{n_U}(f_U) ⊆ U` with `n_U ≥ 2`. The members of `P` with the same `n_U` and the same
  restriction `f_U|n_U` form a countable family: from `ℵ₁` of them one builds a point lying in
  all of them, using strict upper bounds in the regular cardinals `ω_i`, `i ≥ 2`. Counting
  these classes, at most `ℵ_n` members of `P` have `n_U ≤ n`. Let `h (n+1)` be a strict upper
  bound of `{f_U (n+1) | n_U ≤ n}` in `ω_{n+1}`. Some `U ∈ P` lies in `U_0(h)`, so `h ≤ f_U`,
  contradicting `f_U (n_U+1) < h (n_U+1)`.

## Main statements

* `JSSSpace`: the space, with its `FirstCountableTopology`, `T2Space` and `T35Space` instances.
* `JSSSpace.not_hasPointCountablePiBase`: it has no point-countable `π`-base.

Both live in the namespace `TopologyByExample.OpenProblems.Solutions.TbeOp2708`.

## References and sources

* I. Juhász, L. Soukup and Z. Szentmiklóssy, "First countable spaces without point-countable
  π-bases", *Fundamenta Mathematicae* 196 (2007), 139–149, Theorem 2 (read, in the arXiv
  preprint math/0703728): a first countable, zero-dimensional Hausdorff space whose π-bases all
  have order at least `ℵ_ω`. The space is theirs; the proof that it has no point-countable
  π-base reorganizes their counting into a direct argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2708

/-- The `k`-th factor `ω_k` of the Juhász–Soukup–Szentmiklóssy space: the initial ordinal of
`ℵ_k`, as a well-ordered type. -/
abbrev JSSFactor (k : ℕ) : Type := (ℵ_ (k : Ordinal.{0})).ord.ToType

namespace JSSFactor

/-- Every `ℵ_k` with `k` finite is a regular cardinal. -/
theorem isRegular (k : ℕ) : (ℵ_ (k : Ordinal.{0})).IsRegular := by
  cases k with
  | zero => simpa using isRegular_aleph0
  | succ n => simpa using isRegular_aleph_add_one (n : Ordinal)

/-- The factor `ω_k` has cardinality `ℵ_k`. -/
theorem mk_eq (k : ℕ) : #(JSSFactor k) = ℵ_ (k : Ordinal.{0}) :=
  mk_ord_toType _

/-- A subset of `ω_k` of cardinality less than `ℵ_k` has a strict upper bound. -/
theorem exists_strict_upper_bound {k : ℕ} (S : Set (JSSFactor k))
    (hS : #S < ℵ_ (k : Ordinal.{0})) : ∃ b : JSSFactor k, ∀ a ∈ S, a < b := by
  by_contra! h
  have hcof : Order.cof (JSSFactor k) = ℵ_ (k : Ordinal.{0}) := by
    rw [Ordinal.cof_toType, (isRegular k).cof_ord]
  have hle : Order.cof (JSSFactor k) ≤ #S := Order.cof_le fun b => h b
  exact (hcof ▸ hle).not_gt hS

end JSSFactor

/-- The Juhász–Soukup–Szentmiklóssy space: the set `∏_k ω_k`, topologized by the sets
`JSSSpace.basic n f`. -/
def JSSSpace : Type := ∀ k : ℕ, JSSFactor k

namespace JSSSpace

/-- The basic set `U_n(f) = {g | f ≤ g pointwise and g i = f i for i < n}`. -/
def basic (n : ℕ) (f : JSSSpace) : Set JSSSpace :=
  {g | (∀ i, f i ≤ g i) ∧ ∀ i < n, g i = f i}

/-- Each point lies in its own basic sets. -/
theorem mem_basic_self (n : ℕ) (f : JSSSpace) : f ∈ basic n f :=
  ⟨fun _ => le_rfl, fun _ _ => rfl⟩

/-- If `g ∈ U_n(f)` and `n ≤ m` then `U_m(g) ⊆ U_n(f)`. -/
theorem basic_subset {n m : ℕ} {f g : JSSSpace} (hg : g ∈ basic n f) (hnm : n ≤ m) :
    basic m g ⊆ basic n f := fun _ hh =>
  ⟨fun i => (hg.1 i).trans (hh.1 i),
    fun i hi => (hh.2 i (hi.trans_le hnm)).trans (hg.2 i hi)⟩

/-- The basic sets at a point decrease with `n`. -/
theorem basic_anti {n m : ℕ} (f : JSSSpace) (hnm : n ≤ m) : basic m f ⊆ basic n f :=
  basic_subset (mem_basic_self n f) hnm

/-- The family of all basic sets `U_n(f)`. -/
def basis : Set (Set JSSSpace) := range fun p : ℕ × JSSSpace => basic p.1 p.2

instance : TopologicalSpace JSSSpace := generateFrom basis

/-- The sets `U_n(f)` form a basis of the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis basis where
  exists_subset_inter := by
    rintro _ ⟨⟨n, f⟩, rfl⟩ _ ⟨⟨n', f'⟩, rfl⟩ g ⟨hg, hg'⟩
    exact ⟨basic (max n n') g, ⟨(max n n', g), rfl⟩, mem_basic_self _ _,
      subset_inter (basic_subset hg (le_max_left _ _)) (basic_subset hg' (le_max_right _ _))⟩
  sUnion_eq := eq_univ_of_forall fun f =>
    mem_sUnion.2 ⟨basic 0 f, ⟨(0, f), rfl⟩, mem_basic_self _ _⟩
  eq_generateFrom := rfl

/-- Each basic set is open. -/
theorem isOpen_basic (n : ℕ) (f : JSSSpace) : IsOpen (basic n f) :=
  isTopologicalBasis.isOpen ⟨(n, f), rfl⟩

/-- The sets `U_n(f)` form a neighbourhood base at `f`. -/
theorem hasBasis_nhds (f : JSSSpace) :
    (𝓝 f).HasBasis (fun _ : ℕ => True) (fun n => basic n f) := by
  refine ⟨fun s => ⟨fun hs => ?_, fun ⟨n, _, hn⟩ =>
    Filter.mem_of_superset ((isOpen_basic n f).mem_nhds (mem_basic_self n f)) hn⟩⟩
  obtain ⟨_, ⟨⟨n, g⟩, rfl⟩, hf, hs'⟩ := isTopologicalBasis.mem_nhds_iff.1 hs
  exact ⟨n, trivial, (basic_subset hf le_rfl).trans hs'⟩

instance : FirstCountableTopology JSSSpace :=
  ⟨fun f => (hasBasis_nhds f).isCountablyGenerated⟩

/-- A point outside `U_n(f)` has a basic neighbourhood disjoint from it. -/
theorem exists_disjoint_basic {n : ℕ} {f g : JSSSpace} (hg : g ∉ basic n f) :
    ∃ m, Disjoint (basic m g) (basic n f) := by
  by_cases h1 : ∀ i, f i ≤ g i
  · obtain ⟨i, hin, hi⟩ : ∃ i < n, g i ≠ f i := by
      by_contra! h2
      exact hg ⟨h1, h2⟩
    exact ⟨n, disjoint_left.2 fun h hh hh' => hi ((hh.2 i hin).symm.trans (hh'.2 i hin))⟩
  · push Not at h1
    obtain ⟨i, hi⟩ := h1
    refine ⟨i + 1, disjoint_left.2 fun h hh hh' => ?_⟩
    exact lt_irrefl _ (hi.trans_le ((hh'.1 i).trans (hh.2 i i.lt_succ_self).le))

/-- Each basic set is clopen. -/
theorem isClopen_basic (n : ℕ) (f : JSSSpace) : IsClopen (basic n f) := by
  refine ⟨⟨isOpen_iff_forall_mem_open.2 fun g hg => ?_⟩, isOpen_basic n f⟩
  obtain ⟨m, hm⟩ := exists_disjoint_basic hg
  exact ⟨basic m g, hm.subset_compl_right, isOpen_basic m g, mem_basic_self m g⟩

instance : T2Space JSSSpace := by
  refine ⟨fun f g hfg => ?_⟩
  obtain ⟨k, hk⟩ : ∃ k, f k ≠ g k := by
    by_contra! h
    exact hfg (funext h)
  refine ⟨basic (k + 1) f, basic (k + 1) g, isOpen_basic _ _, isOpen_basic _ _,
    mem_basic_self _ _, mem_basic_self _ _, disjoint_left.2 fun h h1 h2 => hk ?_⟩
  exact (h1.2 k k.lt_succ_self).symm.trans (h2.2 k k.lt_succ_self)

instance : ZeroDimensionalSpace JSSSpace :=
  zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 <|
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) fun f s hf hs => by
      obtain ⟨_, ⟨⟨n, g⟩, rfl⟩, hfb, hb⟩ := isTopologicalBasis.mem_nhds_iff.1 (hs.mem_nhds hf)
      exact ⟨_, isClopen_basic n g, hfb, hb⟩

instance : T35Space JSSSpace where

instance : Nonempty JSSSpace :=
  ⟨fun k => Classical.choose (JSSFactor.exists_strict_upper_bound (∅ : Set (JSSFactor k))
    (by simpa using aleph0_pos.trans_le (aleph0_le_aleph _)))⟩

/-- The Juhász–Soukup–Szentmiklóssy space has no point-countable `π`-base. -/
theorem not_hasPointCountablePiBase :
    ¬ ∃ P : Set (Set JSSSpace),
      (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V : Set JSSSpace, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧
      ∀ x : JSSSpace, {U ∈ P | x ∈ U}.Countable := by
  rintro ⟨P, hPo, hPb, hPc⟩
  have hex : ∀ U ∈ P, ∃ n : ℕ, ∃ f : JSSSpace, 2 ≤ n ∧ basic n f ⊆ U := by
    intro U hU
    obtain ⟨f, hf⟩ := (hPo U hU).2
    obtain ⟨n, -, hn⟩ := (hasBasis_nhds f).mem_iff.1 ((hPo U hU).1.mem_nhds hf)
    exact ⟨n + 2, f, by omega, (basic_anti f (by omega)).trans hn⟩
  choose! N F hN2 hNF using hex
  -- Members of `P` with the same `N U` and the same restriction of `F U` are countably many.
  have hclass : ∀ G ⊆ P, (∀ U ∈ G, ∀ V ∈ G, N U = N V ∧ ∀ i < N U, F U i = F V i) →
      G.Countable := by
    intro G hGP hG
    by_contra hGc
    obtain ⟨U₀, hU₀⟩ : G.Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty] at h
      exact hGc (h ▸ countable_empty)
    have h1 : ℵ₁ ≤ #G :=
      aleph_one_le_iff.2 (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
    obtain ⟨H, hHG, hH⟩ := le_mk_iff_exists_subset.1 h1
    have hbound : ∀ i, ¬ i < N U₀ → #((fun U => F U i) '' H) < ℵ_ (i : Ordinal.{0}) :=
      fun i hi => mk_image_le.trans_lt <| by
        have := hN2 U₀ (hGP hU₀)
        rw [hH]
        exact aleph_lt_aleph.2 (by exact_mod_cast (by omega : 1 < i))
    let g : JSSSpace := fun i => if hi : i < N U₀ then F U₀ i else
      Classical.choose (JSSFactor.exists_strict_upper_bound _ (hbound i hi))
    have hgU : ∀ U ∈ H, g ∈ U := by
      intro U hU
      have hUG := hHG hU
      obtain ⟨hNU, hFU⟩ := hG U₀ hU₀ U hUG
      refine hNF U (hGP hUG) ⟨fun i => ?_, fun i hi => ?_⟩
      · by_cases hi : i < N U₀
        · simp only [g, hi, ↓reduceDIte]
          exact (hFU i hi).ge
        · simp only [g, hi, ↓reduceDIte]
          exact (Classical.choose_spec (JSSFactor.exists_strict_upper_bound
            ((fun U => F U i) '' H) (hbound i hi)) _ ⟨U, hU, rfl⟩).le
      · rw [← hNU] at hi
        simp only [g, hi, ↓reduceDIte]
        exact hFU i hi
    have hHc : H.Countable :=
      (hPc g).mono (show H ⊆ {U ∈ P | g ∈ U} from fun U hU => ⟨hGP (hHG hU), hgU U hU⟩)
    have := mk_le_aleph0_iff.2 hHc.to_subtype
    rw [hH] at this
    exact this.not_gt aleph0_lt_aleph_one
  -- At most `ℵ_n` members of `P` have `N U ≤ n`.
  have hcount : ∀ n : ℕ, #{U ∈ P | N U ≤ n} ≤ ℵ_ (n : Ordinal.{0}) := by
    intro n
    have hn0 := aleph0_le_aleph (n : Ordinal.{0})
    let G : ℕ × (∀ i : Fin n, JSSFactor i) → Set (Set JSSSpace) := fun b =>
      {U ∈ P | N U ≤ n ∧ N U = b.1 ∧ ∀ i : Fin n, F U i = b.2 i}
    have hsub : {U ∈ P | N U ≤ n} ⊆ ⋃ b, G b := fun U hU =>
      mem_iUnion.2 ⟨(N U, fun i => F U i), hU.1, hU.2, rfl, fun _ => rfl⟩
    have hG : ∀ b, (G b).Countable := fun b => hclass _ (fun U hU => hU.1) fun U hU V hV =>
      ⟨hU.2.2.1.trans hV.2.2.1.symm, fun i hi =>
        (hU.2.2.2 ⟨i, hi.trans_le hU.2.1⟩).trans
          (hV.2.2.2 ⟨i, hi.trans_le hU.2.1⟩).symm⟩
    have hpi : #(∀ i : Fin n, JSSFactor i) ≤ ℵ_ (n : Ordinal.{0}) := by
      rw [mk_pi]
      calc prod (fun i : Fin n => #(JSSFactor i))
          ≤ prod (fun _ : Fin n => ℵ_ (n : Ordinal.{0})) :=
            prod_le_prod _ _ fun i => by
              rw [JSSFactor.mk_eq]
              exact aleph_le_aleph.2 (by exact_mod_cast i.isLt.le)
        _ = ℵ_ (n : Ordinal.{0}) ^ (n : Cardinal) := by rw [prod_const', mk_fin]
        _ ≤ ℵ_ (n : Ordinal.{0}) := power_nat_le hn0
    have hidx : #(ℕ × ∀ i : Fin n, JSSFactor i) ≤ ℵ_ (n : Ordinal.{0}) := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' hn0 hpi).trans (mul_eq_self hn0).le
    calc #{U ∈ P | N U ≤ n} ≤ #(⋃ b, G b) := mk_le_mk_of_subset hsub
      _ ≤ #(ℕ × ∀ i : Fin n, JSSFactor i) * ⨆ b, #(G b) := mk_iUnion_le _
      _ ≤ ℵ_ (n : Ordinal.{0}) * ℵ_ (n : Ordinal.{0}) :=
          mul_le_mul' hidx (ciSup_le' fun b => (mk_le_aleph0_iff.2 (hG b).to_subtype).trans hn0)
      _ = ℵ_ (n : Ordinal.{0}) := mul_eq_self hn0
  -- The diagonal point `h`.
  have hlt : ∀ k : ℕ, #((fun U => F U k) '' {U ∈ P | N U < k}) < ℵ_ (k : Ordinal.{0}) := by
    intro k
    refine mk_image_le.trans_lt ?_
    cases k with
    | zero => simpa using aleph0_pos
    | succ n =>
      have : {U ∈ P | N U < n + 1} = {U ∈ P | N U ≤ n} := by
        ext U
        simp
      rw [this]
      exact (hcount n).trans_lt (aleph_lt_aleph.2 (by exact_mod_cast n.lt_succ_self))
  let h : JSSSpace := fun k => Classical.choose (JSSFactor.exists_strict_upper_bound _ (hlt k))
  obtain ⟨U, hUP, hU⟩ := hPb (basic 0 h) (isOpen_basic 0 h) ⟨h, mem_basic_self 0 h⟩
  have hle := (hU (hNF U hUP (mem_basic_self _ _))).1 (N U + 1)
  have hlt' := Classical.choose_spec (JSSFactor.exists_strict_upper_bound _ (hlt (N U + 1)))
    (F U (N U + 1)) ⟨U, ⟨hUP, (N U).lt_succ_self⟩, rfl⟩
  exact lt_irrefl _ (hle.trans_lt hlt')

end JSSSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2708

end
end _Consolidated_024

-- Source: TbeOp2810/Embedding.lean
section _Consolidated_025

/-!
# Embedding an abelian group into a direct sum of countable circle subgroups

Let `D₀` be the image of `ℚ + √2 ℚ` in the additive circle `ℝ/ℤ`. It is a countable divisible
subgroup containing elements of every additive order (finite or infinite). Every abelian group `G`
admits an injective homomorphism into the direct sum of `G` copies of `D₀`, that is, into the
finitely supported functions `G →₀ D₀`. This is a standard algebraic fact; it is proved here by a
Zorn argument over partial injective homomorphisms whose supports lie inside their domains, each
of which extends to one more element because `D₀` is divisible and has elements of every order.
Transporting along the injective homomorphism from the additive circle to the unit circle gives
`exists_embedding`: an injective homomorphism `h : G →* (G → Circle)` such that each `h x` has
finite support and all values of `h` lie in a fixed countable subset of the circle.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) for Open
Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
and checked by the agents and by Lean. An alternative route through divisible hulls appears in
M. Tkachenko, *Report on solutions to open problems from the book "Topological Groups and Related
Structures"*, Questions Answers Gen. Topology 37 (2019), proof of Theorem 3.6, which was read.
A related statement, that every abelian group embeds in a direct sum of countable abelian groups,
is `TbeOp1944.CountableDecomposition.exists_injective_directSum`; here every summand is the same
countable subgroup `D₀` of the circle, which gives the characters needed directly.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

/-- The homomorphism `(a, b) ↦ a + √2 b` from `ℚ × ℚ` to the additive circle `ℝ/ℤ`. -/
noncomputable def ratSqrtTwoHom : ℚ × ℚ →+ AddCircle (1 : ℝ) where
  toFun p := ((p.1 + √2 * p.2 : ℝ) : AddCircle (1 : ℝ))
  map_zero' := by simp
  map_add' p q := by
    rw [← AddCircle.coe_add]
    congr 1
    simp only [Prod.fst_add, Prod.snd_add]
    push_cast
    ring

/-- The countable divisible subgroup `D₀` of `ℝ/ℤ`: the image of `ℚ + √2 ℚ`. -/
noncomputable def circleSub : AddSubgroup (AddCircle (1 : ℝ)) := ratSqrtTwoHom.range

/-- `D₀` is countable. -/
theorem circleSub_countable : (circleSub : Set (AddCircle (1 : ℝ))).Countable := by
  have : (circleSub : Set (AddCircle (1 : ℝ))) = Set.range ratSqrtTwoHom := by
    ext x
    simp [circleSub]
  rw [this]
  exact Set.countable_range _

/-- `D₀` is divisible. -/
theorem exists_nsmul_eq_of_mem {d : AddCircle (1 : ℝ)} (hd : d ∈ circleSub) {n : ℕ}
    (hn : n ≠ 0) : ∃ y ∈ circleSub, n • y = d := by
  obtain ⟨p, rfl⟩ := hd
  refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹ • p), ⟨_, rfl⟩, ?_⟩
  rw [← map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul,
    mul_inv_cancel₀ (by exact_mod_cast hn), one_smul]

/-- `D₀` has elements of every additive order `n`, where order `0` means infinite order. -/
theorem exists_mem_addOrderOf_eq (n : ℕ) : ∃ c ∈ circleSub, addOrderOf c = n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨ratSqrtTwoHom (0, 1), ⟨_, rfl⟩, ?_⟩
    rw [addOrderOf_eq_zero_iff']
    intro k hk hzero
    change k • ((((0 : ℚ) : ℝ) + √2 * ((1 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = 0 at hzero
    rw [← AddCircle.coe_nsmul, AddCircle.coe_eq_zero_iff] at hzero
    obtain ⟨m, hm⟩ := hzero
    apply irrational_sqrt_two
    refine ⟨(m : ℚ) / k, ?_⟩
    have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
    simp only [zsmul_eq_mul, nsmul_eq_mul, mul_one, Rat.cast_zero, Rat.cast_one, zero_add] at hm
    push_cast
    rw [hm]
    field_simp
  · refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹, 0), ⟨_, rfl⟩, ?_⟩
    have : ratSqrtTwoHom ((n : ℚ)⁻¹, 0) = (((1 : ℝ) / n : ℝ) : AddCircle (1 : ℝ)) := by
      change ((((n : ℚ)⁻¹ : ℚ) + √2 * ((0 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
      push_cast
      simp
    rw [this, AddCircle.addOrderOf_period_div hn]

/-- Coordinatewise division in `D₀` with support control. -/
theorem exists_root_finsupp {ι : Type*} (d : ι →₀ AddCircle (1 : ℝ)) (hd : ∀ i, d i ∈ circleSub)
    {n : ℕ} (hn : n ≠ 0) :
    ∃ y : ι →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧ (∀ i, y i ≠ 0 → d i ≠ 0) ∧
      n • y = d := by
  classical
  let r : AddCircle (1 : ℝ) → AddCircle (1 : ℝ) := fun x =>
    if h : x ∈ circleSub ∧ x ≠ 0 then (exists_nsmul_eq_of_mem h.1 hn).choose else 0
  have r0 : r 0 = 0 := by simp [r]
  refine ⟨d.mapRange r r0, fun i => ?_, fun i => ?_, ?_⟩
  · rw [Finsupp.mapRange_apply]
    by_cases h : d i ∈ circleSub ∧ d i ≠ 0
    · dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h)]
      exact (exists_nsmul_eq_of_mem h.1 hn).choose_spec.1
    · dsimp only [r]
      rw [dite_eq_right_of_eq_false (eq_false h)]
      exact zero_mem _
  · rw [Finsupp.mapRange_apply]
    intro hne hzero
    exact hne (by rw [hzero, r0])
  · ext i
    rw [Finsupp.smul_apply, Finsupp.mapRange_apply]
    by_cases h : d i = 0
    · rw [h, r0, smul_zero]
    · have h' : d i ∈ circleSub ∧ d i ≠ 0 := ⟨hd i, h⟩
      dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h')]
      exact (exists_nsmul_eq_of_mem h'.1 hn).choose_spec.2

variable {M : Type*} [AddCommGroup M]

/-- A partial homomorphism `f` into `M →₀ ℝ/ℤ` is *good* if it is injective, the support of each
value lies inside the domain of `f`, and all coordinates lie in `D₀`. -/
def IsGood (f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) : Prop :=
  (∀ x : f.domain, f x = 0 → (x : M) = 0) ∧ (∀ (x : f.domain) (i : M), f x i ≠ 0 → i ∈ f.domain) ∧
    ∀ (x : f.domain) (i : M), f x i ∈ circleSub

/-- The empty partial homomorphism is good. -/
theorem isGood_bot : IsGood (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) := by
  have h0 : ∀ x : (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))).domain, x = 0 := fun x =>
    Subtype.ext ((Submodule.mem_bot ℤ).1 x.property)
  refine ⟨fun x _ => by rw [h0 x]; rfl, fun x i hi => ?_, fun x i => ?_⟩
  · rw [h0 x, LinearPMap.map_zero] at hi
    exact absurd rfl hi
  · rw [h0 x, LinearPMap.map_zero]
    exact zero_mem _

/-- One-step extension of a good partial homomorphism to a new element `g`. -/
theorem exists_good_extension {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))} (hf : IsGood f) {g : M}
    (hg : g ∉ f.domain) : ∃ F, IsGood F ∧ f ≤ F ∧ g ∈ F.domain := by
  classical
  obtain ⟨hf1, hf2, hf3⟩ := hf
  set n := addOrderOf (QuotientAddGroup.mk g : M ⧸ f.domain.toAddSubgroup) with hn_def
  have hk : ∀ k : ℤ, k • g ∈ f.domain ↔ (n : ℤ) ∣ k := by
    intro k
    rw [hn_def, addOrderOf_dvd_iff_zsmul_eq_zero, ← QuotientAddGroup.mk_zsmul,
      QuotientAddGroup.eq_zero_iff]
    rfl
  obtain ⟨c, hcD, hc⟩ := exists_mem_addOrderOf_eq n
  have hcz : ∀ k : ℤ, k • c = 0 ↔ (n : ℤ) ∣ k := fun k => by
    rw [← hc]
    exact addOrderOf_dvd_iff_zsmul_eq_zero.symm
  have hng : (n : ℤ) • g ∈ f.domain := (hk n).2 dvd_rfl
  obtain ⟨y, hyD, hysupp, hy⟩ : ∃ y : M →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧
      (∀ i, y i ≠ 0 → i ∈ f.domain) ∧ (n : ℤ) • y = f ⟨_, hng⟩ := by
    by_cases hn0 : n = 0
    · refine ⟨0, fun _ => zero_mem _, fun i hi => absurd rfl hi, ?_⟩
      have : (⟨(n : ℤ) • g, hng⟩ : f.domain) = 0 := Subtype.ext (by simp [hn0])
      rw [this, LinearPMap.map_zero, smul_zero]
    · obtain ⟨y, hyD, hys, hy⟩ := exists_root_finsupp (f ⟨_, hng⟩) (hf3 _) hn0
      exact ⟨y, hyD, fun i hi => hf2 _ i (hys i hi), by rw [natCast_zsmul, hy]⟩
  set z := y + Finsupp.single g c with hz
  have H : ∀ (k : ℤ) (h : k • g ∈ f.domain), f ⟨k • g, h⟩ = k • z := by
    intro k h
    obtain ⟨m, rfl⟩ := (hk k).1 h
    have : (⟨((n : ℤ) * m) • g, h⟩ : f.domain) = m • ⟨_, hng⟩ :=
      Subtype.ext (by simp [mul_comm, mul_smul])
    rw [this, LinearPMap.map_smul, ← hy, hz, smul_add, Finsupp.smul_single,
      (hcz _).2 (dvd_mul_right _ _), Finsupp.single_zero, add_zero, smul_smul, mul_comm]
  have H0 : ∀ k : ℤ, k • g = 0 → (RingHom.id ℤ) k • z = 0 := by
    intro k hk0
    rw [RingHom.id_apply, ← H k (by rw [hk0]; exact zero_mem _)]
    have : (⟨k • g, by rw [hk0]; exact zero_mem _⟩ : f.domain) = 0 := Subtype.ext hk0
    rw [this, LinearPMap.map_zero]
  set G' := LinearPMap.mkSpanSingleton' g z H0
  have hG' : ∀ (k : ℤ) (h), G' ⟨k • g, h⟩ = k • z := fun k h =>
    LinearPMap.mkSpanSingleton'_apply g z H0 k h
  have compat : ∀ (x : f.domain) (w : G'.domain), (x : M) = w → f x = G' w := by
    rintro ⟨x, hx⟩ ⟨w, hw⟩ hxw
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hw
    simp only at hxw
    subst hxw
    rw [H, hG']
  set F := f.sup G' compat
  have hF : ∀ x : F.domain, ∃ (a : f.domain) (k : ℤ), (a : M) + k • g = x ∧
      F x = f a + k • z := by
    intro x
    obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 x.property
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hb
    refine ⟨⟨a, ha⟩, k, hab, ?_⟩
    rw [LinearPMap.sup_apply compat ⟨a, ha⟩ ⟨k • g, hb⟩ x hab, hG']
  have hfg : ∀ a : f.domain, f a g = 0 := fun a => by
    by_contra h
    exact hg (hf2 a g h)
  have hle : f ≤ F := LinearPMap.left_le_sup f G' compat
  refine ⟨F, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩, hle,
    Submodule.mem_sup_right (Submodule.mem_span_singleton_self g)⟩
  · obtain ⟨a, k, hax, hFx⟩ := hF x
    have hcoord : k • c = 0 := by
      have := congrArg (fun v => v g) (hFx.symm.trans hx)
      have hyg : y g = 0 := by
        by_contra h
        exact hg (hysupp g h)
      simpa [hz, hfg a, hyg] using this
    have hkg := (hk k).2 ((hcz k).1 hcoord)
    have hsum : (⟨(a : M) + k • g, add_mem a.property hkg⟩ : f.domain) = a + ⟨k • g, hkg⟩ :=
      rfl
    rw [← hax]
    exact hf1 ⟨_, add_mem a.property hkg⟩ (by rw [hsum, LinearPMap.map_add, H, ← hFx, hx])
  · obtain ⟨a, k, -, hFx⟩ := hF x
    by_contra hiF
    have hif : i ∉ f.domain := fun h => hiF (hle.1 h)
    have hfa : f a i = 0 := by
      by_contra h
      exact hif (hf2 a i h)
    have hyi : y i = 0 := by
      by_contra h
      exact hif (hysupp i h)
    have hgi : g ≠ i := by
      rintro rfl
      exact hiF (Submodule.mem_sup_right (Submodule.mem_span_singleton_self g))
    apply hi
    simp [hFx, hz, hfa, hyi, hgi]
  · obtain ⟨a, k, -, hFx⟩ := hF x
    rw [hFx, Finsupp.add_apply, Finsupp.smul_apply, hz, Finsupp.add_apply, Finsupp.single_apply]
    refine add_mem (hf3 a i) (zsmul_mem (add_mem (hyD i) ?_) k)
    split_ifs
    · exact hcD
    · exact zero_mem _

/-- A good partial homomorphism defined on all of `M`. -/
theorem exists_good_top :
    ∃ f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)), IsGood f ∧ f.domain = ⊤ := by
  obtain ⟨m, -, hm⟩ := zorn_le_nonempty₀ {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)) | IsGood f}
    (fun c hcs hc y hy => by
      have hdir := hc.directedOn
      set S := LinearPMap.sSup c hdir
      have hS : ∀ x : S.domain, ∃ f ∈ c, ∃ hx : (x : M) ∈ f.domain, S x = f ⟨x, hx⟩ := by
        intro x
        obtain ⟨f, hfc, hx⟩ := (LinearPMap.mem_domain_sSup_iff ⟨y, hy⟩ hdir).1 x.property
        exact ⟨f, hfc, hx, LinearPMap.sSup_apply hdir hfc ⟨x, hx⟩⟩
      refine ⟨S, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩,
        fun f hf => LinearPMap.le_sSup hdir hf⟩
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (hcs hfc).1 ⟨x, hxf⟩ (he ▸ hx)
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (LinearPMap.le_sSup hdir hfc).1 ((hcs hfc).2.1 ⟨x, hxf⟩ i (he ▸ hi))
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        rw [he]
        exact (hcs hfc).2.2 ⟨x, hxf⟩ i)
    ⊥ isGood_bot
  refine ⟨m, hm.1, eq_top_iff.2 fun g _ => ?_⟩
  by_contra hg
  obtain ⟨F, hF, hle, hgF⟩ := exists_good_extension hm.1 hg
  exact hg ((hm.2 hF hle).1 hgF)

/-- Every abelian group embeds into the finitely supported functions `M →₀ D₀`. -/
theorem exists_addEmbedding (M : Type*) [AddCommGroup M] :
    ∃ h : M →+ (M →₀ AddCircle (1 : ℝ)), Injective h ∧ ∀ x i, h x i ∈ circleSub := by
  obtain ⟨f, ⟨hf1, -, hf3⟩, htop⟩ := exists_good_top (M := M)
  have hmem : ∀ x : M, x ∈ f.domain := fun x => htop ▸ Submodule.mem_top
  let h : M →+ (M →₀ AddCircle (1 : ℝ)) :=
    { toFun x := f ⟨x, hmem x⟩
      map_zero' := f.map_zero
      map_add' x y := f.map_add ⟨x, hmem x⟩ ⟨y, hmem y⟩ }
  refine ⟨h, (injective_iff_map_eq_zero h).2 fun x hx => hf1 ⟨x, hmem x⟩ hx,
    fun x i => hf3 _ i⟩

/-- Every abelian group `G` admits an injective homomorphism `h : G →* (G → Circle)` such that
each `h x` differs from `1` at only finitely many coordinates and all values of `h` lie in a fixed
countable subset `D` of the circle. -/
theorem exists_embedding (G : Type*) [CommGroup G] :
    ∃ (h : G →* (G → Circle)) (D : Set Circle), D.Countable ∧ Function.Injective h ∧
      (∀ x, {i | h x i ≠ 1}.Finite) ∧ ∀ x i, h x i ∈ D := by
  obtain ⟨hA, hinj, hD⟩ := exists_addEmbedding (Additive G)
  let h : G →* (G → Circle) :=
    { toFun x := fun i => AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i))
      map_one' := by
        funext i
        simp
      map_mul' x y := by
        funext i
        simp [AddCircle.toCircle_add] }
  refine ⟨h, AddCircle.toCircle '' (circleSub : Set (AddCircle (1 : ℝ))),
    circleSub_countable.image _, fun x y hxy => ?_, fun x => ?_, fun x i => ⟨_, hD _ _, rfl⟩⟩
  · have : hA (Additive.ofMul x) = hA (Additive.ofMul y) := by
      ext j
      exact AddCircle.injective_toCircle one_ne_zero (congrFun hxy (Additive.toMul j))
    exact Additive.ofMul.injective (hinj this)
  · refine ((hA (Additive.ofMul x)).support.finite_toSet.preimage
      Additive.ofMul.injective.injOn).subset fun i hi => ?_
    simp only [Set.mem_preimage, Finset.mem_coe, Finsupp.mem_support_iff]
    intro h0
    apply hi
    change AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i)) = 1
    rw [h0, AddCircle.toCircle_zero]

end TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

end
end _Consolidated_025

-- Source: TbeOp2872/FreeProjections.lean
section _Consolidated_026

/-!
# Projections onto finitely generated free groups

Deleting letters outside a finite set gives a countable system of values for each projection.
Together the projections separate points in a free group of arbitrary rank.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

variable {I : Type*}

/-- The free-group homomorphism deleting letters outside the indicated finite alphabet. -/
def project (J : Finset I) : FreeGroup I →* FreeGroup J := by
  classical
  exact FreeGroup.lift fun i => if hi : i ∈ J then FreeGroup.of ⟨i, hi⟩ else 1

/-- Projection preserves a generator inside the chosen alphabet. -/
theorem project_of_mem {J : Finset I} {i : I} (hi : i ∈ J) :
    project J (FreeGroup.of i) = FreeGroup.of ⟨i, hi⟩ := by simp [project, hi]

/-- Projection sends a generator outside the chosen alphabet to the identity. -/
theorem project_of_notMem {J : Finset I} {i : I} (hi : i ∉ J) :
    project J (FreeGroup.of i) = 1 := by simp [project, hi]

/-- Including a word over a finite alphabet is a section of the corresponding projection. -/
theorem project_include (J : Finset I) (w : FreeGroup J) :
    project J (FreeGroup.map Subtype.val w) = w := by
  have h : (project J).comp (FreeGroup.map Subtype.val) = MonoidHom.id _ := by
    apply FreeGroup.ext_hom
    intro j
    simp [project, j.prop]
  exact congr($(h) w)

/-- Agreement after projection onto a larger alphabet implies agreement on a smaller one. -/
theorem project_eq_of_subset {J K : Finset I} (hJK : J ⊆ K) {x y : FreeGroup I}
    (h : project K x = project K y) : project J x = project J y := by
  let q : FreeGroup K →* FreeGroup J := FreeGroup.lift fun k => project J (FreeGroup.of k.val)
  have hfac : q.comp (project K) = project J := by
    apply FreeGroup.ext_hom
    intro i
    by_cases hi : i ∈ K
    · simp [q, project, hi]
    · have hj : i ∉ J := fun hj => hi (hJK hj)
      simp [project, hi, hj]
  simpa only [← hfac, MonoidHom.comp_apply] using congrArg q h

private theorem eventually_retained (w : FreeGroup I) :
    ∃ J : Finset I, ∀ K : Finset I, J ⊆ K → FreeGroup.map Subtype.val (project K w) = w := by
  classical
  induction w with
  | one => exact ⟨∅, fun _ _ => by simp⟩
  | of i =>
    exact ⟨{i}, fun K h => by simp [project, h (Finset.mem_singleton_self i)]⟩
  | inv_of i ih =>
    obtain ⟨J, h⟩ := ih
    exact ⟨J, fun K hk => by simp [h K hk]⟩
  | mul x y ihx ihy =>
    obtain ⟨J, h⟩ := ihx
    obtain ⟨K, k⟩ := ihy
    exact ⟨J ∪ K, fun S hs => by
      simp [h S (Finset.subset_union_left.trans hs), k S (Finset.subset_union_right.trans hs)]⟩

/-- Two different words are distinguished by projection to some finite alphabet. -/
theorem exists_project_ne {x y : FreeGroup I} (h : x ≠ y) :
    ∃ J : Finset I, project J x ≠ project J y := by
  classical
  obtain ⟨J, hj⟩ := eventually_retained x
  obtain ⟨K, hk⟩ := eventually_retained y
  refine ⟨J ∪ K, fun hp => h ?_⟩
  exact (hj _ Finset.subset_union_left).symm.trans <|
    (congrArg _ hp).trans (hk _ Finset.subset_union_right)

end TopologyByExample.OpenProblems.Solutions.TbeOp2872

end
end _Consolidated_026

-- Source: TbeOp2872/LongOrder.lean
section _Consolidated_027

/-!
# A transitive linear order with different cofinality and coinitiality

The lexicographic sum of copies of the rationals along the countable ordinals has countable
initial segments, and each countable subset is bounded above.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

private abbrev Long := OmegaOne ×ₗ ℚ

private lemma count_initial (b : Long) : Countable (Iio b) := by
  have := (OmegaOne.countable_Iic (ofLex b).1).to_subtype
  let f (x : Iio b) : (Iic (ofLex b).1) × ℚ :=
    (⟨(ofLex x.val).1, Prod.Lex.monotone_fst_ofLex x.prop.le⟩, (ofLex x.val).2)
  apply Function.Injective.countable (f := f)
  intro x y h
  apply Subtype.ext
  have h₂ := congrArg (fun z : (Iic (ofLex b).1) × ℚ => z.2) h
  exact ofLex.injective (Prod.ext (congrArg (fun z => z.1.val) h) h₂)

private def extendInitial {A : Type*} [LinearOrder A] (b : A) (e : Iio b ≃o Iio b) :
    A ≃o A := by
  classical
  let f := Equiv.Perm.ofSubtype e.toEquiv
  refine StrictMono.orderIsoOfRightInverse f ?_ f.symm f.apply_symm_apply
  intro x y h
  dsimp only [f]
  by_cases hx : x ∈ Iio b
  · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
    by_cases hy : y ∈ Iio b
    · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hy]
      exact e.strictMono h
    · rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
      exact (e ⟨x, hx⟩).prop.trans_le (not_lt.mp hy)
  · have hy : y ∉ Iio b := fun hy => hx (h.trans hy)
    rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hx, Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
    exact h

private lemma long_transitive (x y : Long) : ∃ e : Long ≃o Long, e x = y := by
  classical
  obtain ⟨b, hb⟩ := exists_gt (max x y)
  have hx : x ∈ Iio b := (le_max_left ..).trans_lt hb
  have hy : y ∈ Iio b := (le_max_right ..).trans_lt hb
  have := count_initial b
  have : Nonempty (Iio b) := ⟨⟨x, hx⟩⟩
  let i := (Order.iso_of_countable_dense (Iio b) ℚ).some
  let v := i ⟨y, hy⟩ - i ⟨x, hx⟩
  let e := i.trans ((OrderIso.addRight v).trans i.symm)
  refine ⟨extendInitial b e, ?_⟩
  change Equiv.Perm.ofSubtype e.toEquiv x = y
  rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
  have he : e ⟨x, hx⟩ = ⟨y, hy⟩ := by
    apply i.injective
    simp [e, v]
  exact congrArg Subtype.val he

/-- A point-transitive linear order with a countable coinitial subset in which every
countable subset is strictly bounded above. -/
theorem exists_asymmetric_order :
    ∃ (L : Type) (_ : LinearOrder L), Nonempty L ∧
      (∀ x y : L, ∃ e : L ≃o L, e x = y) ∧
      (∃ C : Set L, C.Countable ∧ ∀ x : L, ∃ c ∈ C, c ≤ x) ∧
      ∀ S : Set L, S.Countable → ∃ x : L, ∀ s ∈ S, s < x := by
  refine ⟨Long, inferInstance, inferInstance, long_transitive, ?_, ?_⟩
  · let f (q : ℚ) : Long := toLex (⊥, q)
    refine ⟨range f, countable_range _, fun x => ⟨f (ofLex x).2, mem_range_self _, ?_⟩⟩
    exact Prod.Lex.toLex_le_toLex'.mpr ⟨bot_le, fun _ => le_rfl⟩
  · intro S hS
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hS.image fun x => (ofLex x).1)
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨toLex (b, 0), fun s hs => Prod.Lex.lt_iff.mpr <|
      Or.inl ((ha (mem_image_of_mem _ hs)).trans_lt hb)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2872

end
end _Consolidated_027

-- Source: TbeOp2874/Tightness.lean
section _Consolidated_028

/-!
# Countable tightness of countably supported products of countable spaces

A countable set of points can represent every finite pattern on the coordinates in its
own support. The remaining coordinates impose no further restrictions on these points.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

private theorem finite_patterns {I X : Type*} {E : I → Type*} [∀ i, Countable (E i)]
    (e : X → ∀ i, E i) (A : Set X) (F : Finset I) :
    ∃ R ⊆ A, R.Countable ∧ ∀ a ∈ A, ∃ b ∈ R, ∀ i ∈ F, e a i = e b i := by
  classical
  let view (x : A) (i : F) := e x.val i.val
  choose rep hrep using fun y : range view ↦ y.property
  refine ⟨range (fun y ↦ (rep y).val), ?_, countable_range _, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (rep y).property
  · intro a ha
    let y : range view := ⟨view ⟨a, ha⟩, mem_range_self _⟩
    exact ⟨(rep y).val, mem_range_self y, fun i hi ↦ (congrFun (hrep y) ⟨i, hi⟩).symm⟩

/-- An induced subspace of a product of countable spaces has countable tightness if every
point differs from a fixed base point in only countably many coordinates. -/
theorem countable_tightness {I X : Type*} {E : I → Type*} [∀ i, TopologicalSpace (E i)]
    [∀ i, Countable (E i)] [TopologicalSpace X] {e : X → ∀ i, E i}
    (he : IsInducing e) (o : ∀ i, E i) (hsupp : ∀ x, {i | e x i ≠ o i}.Countable) :
    CountablyTightSpace X := by
  classical
  constructor
  intro A x hx
  choose R hRA hcR hR using finite_patterns e A
  let points (S : Set I) := ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ S}, R F
  have hpts {S : Set I} (hS : S.Countable) : (points S).Countable := by
    have h := (countable_ofPred_finite_subset hS).preimage (Finset.coe_injective (α := I))
    have hidx : {F : Finset I | (F : Set I) ⊆ S}.Countable :=
      h.mono fun F hF ↦ show (F : Set I).Finite ∧ (F : Set I) ⊆ S from
        ⟨F.finite_toSet, hF⟩
    exact hidx.biUnion fun F _ ↦ hcR F
  let step (S : Set I) := S ∪ ⋃ b ∈ points S, {i | e b i ≠ o i}
  let S : ℕ → Set I := fun n ↦ step^[n] {i | e x i ≠ o i}
  have hsucc n : S (n + 1) = step (S n) := Function.iterate_succ_apply' _ _ _
  have hmono : Monotone S :=
    monotone_nat_of_le_succ fun n ↦ (hsucc n) ▸ subset_union_left
  have hcS n : (S n).Countable := by
    induction n with
    | zero => exact hsupp x
    | succ n ih => exact (hsucc n) ▸ ih.union ((hpts ih).biUnion fun b _ ↦ hsupp b)
  let C := ⋃ n, points (S n)
  let J := ⋃ n, S n
  have hCA : C ⊆ A := by
    intro b hb
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    obtain ⟨F, _, hb⟩ := mem_iUnion₂.mp hb
    exact hRA F hb
  have outside {b : X} (hb : b ∈ C) {i : I} (hi : i ∉ J) : e b i = o i := by
    by_contra! hn
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    apply hi
    exact mem_iUnion.mpr ⟨n + 1, (hsucc n) ▸ Or.inr (mem_iUnion₂.mpr ⟨b, hb, hn⟩)⟩
  refine ⟨C, hCA, countable_iUnion fun n ↦ hpts (hcS n), ?_⟩
  rw [he.closure_eq_preimage_closure_image, mem_preimage, mem_closure_iff] at hx ⊢
  intro U hU hxU
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU (e x) hxU
  obtain ⟨_, haU, a, ha, rfl⟩ := hx ((F : Set I).pi V) (isOpen_set_pi F.finite_toSet fun i hi ↦
    (hV i hi).1) (fun i hi ↦ (hV i hi).2)
  let K := F.filter (· ∈ J)
  have hs (i : K) : ∃ n, i.val ∈ S n :=
    mem_iUnion.mp (Finset.mem_filter.mp i.property).2
  choose stage hstage using hs
  obtain ⟨n, hn⟩ := Finite.exists_le stage
  have hK : (K : Set I) ⊆ S n := fun i hi ↦ hmono (hn ⟨i, hi⟩) (hstage ⟨i, hi⟩)
  obtain ⟨b, hb, heq⟩ := hR K a ha
  have hbC : b ∈ C := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨K, hK, hb⟩⟩
  refine ⟨e b, hsub ?_, b, hbC, rfl⟩
  intro i hi
  by_cases hiJ : i ∈ J
  · rw [← heq i (Finset.mem_filter.mpr ⟨hi, hiJ⟩)]
    exact haU i hi
  · have hxi : e x i = o i := by
      by_contra! h
      exact hiJ (mem_iUnion.mpr ⟨0, h⟩)
    rw [outside hbC hiJ, ← hxi]
    exact (hV i hi).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2874

end
end _Consolidated_028
