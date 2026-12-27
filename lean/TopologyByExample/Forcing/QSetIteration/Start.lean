/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.QSetIteration.Ground
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Preservation.GCH

/-!
# The first step of the iterations with a `Q`-set

Start from a model `M₀` of the generalised continuum hypothesis and add `ℵ₁` Cohen reals. The Cohen
reals escape all open sets coded in the extension `M`, with labels in the set of reals of `M₀`. If
an iteration over `M` returns to all names for relations with linked colourings, then the reals of
`M₀` are an uncountable `Q`-set in the last model.

* `CohenExtension`, `cohenExtension`: the properties of an extension by `ℵ₁` Cohen reals.
* `CohenStart`: the same for a model of the generalised continuum hypothesis.
* `cohenStart`, `exists_cohenStart`: the extension of a model of the generalised continuum
  hypothesis by `ℵ₁` Cohen reals has these properties, and it keeps all Souslin trees.
* `CohenStart.ready`, `CohenStart.existsQSetIn`: the consequences for iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The pairs of a pair of numbers and a neighbourhood of a label. -/
@[expose] noncomputable def EscapeData.questions (d : EscapeData.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F

/-- The model `M` is the extension of the model `M₀` by `ℵ₁` Cohen reals, which are given by `d`,
with labels in the set of reals of `M₀`. -/
structure CohenExtension (M₀ M : CTM.{u}) (d : EscapeData.{u}) : Prop where
  /-- The first model is contained in the second. -/
  sub : M₀.carrier ⊆ M.carrier
  /-- The first uncountable cardinal did not change. -/
  aleph1 : aleph1In M.carrier = aleph1In M₀.carrier
  /-- The data belong to the second model. -/
  data : d.In M.carrier
  /-- The Cohen reals escape all codes. -/
  escapes : d.Escapes M.carrier
  /-- The operation that joins two labels belongs to the second model. -/
  join : ∃ j ∈ M.carrier, IsJoin d j
  /-- There are `ℵ₁` Cohen reals. -/
  index : d.W = aleph1In M.carrier
  /-- They are points of the Cantor space. -/
  points : d.L = cantorRealsIn M.carrier
  /-- The labels are the sets of natural numbers of the first model. -/
  labels : d.Z = powersetIn M₀.carrier ZFSet.omega
  /-- The neighbourhoods of the labels are given by finite sets. -/
  finite : d.F = finSubsetsIn M₀.carrier ZFSet.omega

/-- The model `M` is the extension by `ℵ₁` Cohen reals of a model `M₀` of the generalised continuum
hypothesis. -/
structure CohenStart (M₀ M : CTM.{u}) (d : EscapeData.{u}) : Prop extends
    CohenExtension M₀ M d where
  /-- The first model satisfies the continuum hypothesis. -/
  ch : CHIn M₀.carrier
  /-- The second model satisfies the generalised continuum hypothesis. -/
  gch : GCHIn M.carrier

/-- Adding `ℵ₁` Cohen reals gives such a pair of models. -/
theorem cohenExtension {M₀ : CTM.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric (addOne M₀) G) :
    CohenExtension M₀ (M₀.extend _ hG) (cohenData hG) := by
  have hsub : M₀.carrier ⊆ (M₀.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M₀.extend _ hG).carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ _ (cohenPoset_hasCCC aleph1In_mem) hG
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG
  exact ⟨hsub, h1, cohenData_in hG, cohenData_escapes hG, ⟨j, hsub hj, hJ⟩,
    (cohenData_W hG).trans h1.symm, cohenData_L hG, cohenData_Z hG, cohenData_F hG⟩

/-- Adding `ℵ₁` Cohen reals to a model of the generalised continuum hypothesis gives such a pair
of models. -/
theorem cohenStart {M₀ : CTM.{u}} (hg : GCHIn M₀.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (addOne M₀) G) : CohenStart M₀ (M₀.extend _ hG) (cohenData hG) :=
  ⟨cohenExtension hG, gchIn_implies_chIn hg,
    ccc_small_preserves_gchIn M₀ (addOne M₀) (cohenPoset_hasCCC aleph1In_mem)
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)) hg hG⟩

/-- Each model of the generalised continuum hypothesis has such an extension, and the extension
keeps all Souslin trees. -/
theorem exists_cohenStart (M₀ : CTM.{u}) (hg : GCHIn M₀.carrier) :
    ∃ (M : CTM.{u}) (d : EscapeData.{u}), CohenStart M₀ M d ∧ ∀ T ∈ M₀.carrier,
      IsBinarySouslinTreeIn M₀.carrier T → IsBinarySouslinTreeIn M.carrier T := by
  obtain ⟨G, hG, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  exact ⟨_, _, cohenStart hg hG, fun T hT hST ↦
    cohenPoset_preserves_binarySouslinTree M₀ aleph1In_mem hG hT hST⟩

/-- Let `M₀` be an inner model of `M` with the same `ω₁` which satisfies the continuum hypothesis.
If the labels are the sets of natural numbers of `M₀`, then the reals of `M₀` are an uncountable
`Q`-set in the last model. -/
theorem Book.Ready.existsQSetIn {M₀ M : CTM.{u}} {d : EscapeData.{u}} {B : Book M} {I : ZFSet.{u}}
    {s : Prop} (hr : B.Ready d I s) (hsub : M₀.carrier ⊆ M.carrier)
    (h1 : aleph1In M.carrier = aleph1In M₀.carrier) (hCH : CHIn M₀.carrier)
    (hZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hF : d.F = finSubsetsIn M₀.carrier ZFSet.omega) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) : ExistsQSetIn (M.extend _ hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  refine ⟨cantorRealsIn M₀.carrier, hMN (hsub hX₀), fun hc ↦ ?_, ?_⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (hsub.trans hMN)
    rw [← h1, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (hsub hX₀)) omega_mem hinj hc)
  · refine hr.isQSetIn hG hsub hZ hF hX₀ (fun _ h ↦ h) ?_
    rw [h1]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem omega_mem) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH).in_larger_model hsub

namespace CohenExtension

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenExtension M₀ M d)
include h

/-- There are countably many neighbourhoods. -/
theorem isCountableIn_finite : IsCountableIn M.carrier d.F := by
  rw [h.finite]
  exact (hasInjectionIn_finSubsetsIn omega_mem omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) isCountableIn_omega).in_larger_model h.sub

/-- There are countably many pairs of an element of a countable set and a neighbourhood. -/
theorem isCountableIn_prod_finite {J : ZFSet.{u}} (hJ : J ∈ M.carrier)
    (hc : IsCountableIn M.carrier J) : IsCountableIn M.carrier (ZFSet.prod J d.F) :=
  isCountableIn_prod hJ h.data.F hc h.isCountableIn_finite

/-- There are countably many questions. -/
theorem isCountableIn_questions : IsCountableIn M.carrier d.questions :=
  h.isCountableIn_prod_finite (prod_mem omega_mem omega_mem)
    (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h)

/-- The questions belong to the model. -/
theorem questions_mem : d.questions ∈ M.carrier :=
  prod_mem (prod_mem omega_mem omega_mem) h.data.F

/-- The empty set is a label. -/
theorem zero_label : ∅ ∈ d.Z := by
  rw [h.labels]
  exact (mem_powersetIn omega_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩

/-- The empty set gives a neighbourhood. -/
theorem zero_finite : ∅ ∈ d.F := by
  rw [h.finite]
  exact empty_mem_finSubsetsIn omega_mem

/-- The neighbourhoods are given by bounded sets. -/
theorem exists_bound {O : ZFSet.{u}} (hO : O ∈ d.F) : ∃ k ∈ ZFSet.omega.{u}, O ⊆ k := by
  rw [h.finite, mem_finSubsetsIn_iff omega_mem] at hO
  obtain ⟨hOω, hOf⟩ := hO
  obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u}) (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
  refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))

/-- The numbers below `k` outside a label give a neighbourhood. -/
theorem sdiff_mem {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (y : ZFSet.{u}) :
    k \ y ∈ d.F := by
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  rw [h.finite, mem_finSubsetsIn_iff hω₀]
  refine ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
  have hi := (ZFSet.mem_sdiff.mp hi).1
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
  exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩

end CohenExtension

namespace CohenStart

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d)
include h

/-- The hypotheses on the data hold for each iteration which returns to nice names. -/
theorem ready {B : Book M} {I : ZFSet.{u}} {s : Prop} (hI : I ∈ M.carrier)
    (hB : B.Returns d (finSubsetsIn M.carrier (aleph1In M.carrier)) I s) :
    B.Ready d I s where
  data := h.data
  index := h.index
  small := by
    rw [h.labels, h.aleph1]
    exact HasInjectionIn.in_larger_model h.ch h.sub
  zero_label := h.zero_label
  zero_finite := h.zero_finite
  questions := hI
  returns := Book.Returns.values hB

/-- In the last model the reals of the first model are an uncountable `Q`-set. -/
theorem existsQSetIn {B : Book M} {I : ZFSet.{u}} {s : Prop} (hr : B.Ready d I s)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  hr.existsQSetIn h.sub h.aleph1 h.ch h.labels h.finite hG

end CohenStart

end TopologyByExample.Forcing
