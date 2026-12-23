/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# The first step of the iterations with a `Q`-set

Start from a model `M₀` of the generalised continuum hypothesis and add `ℵ₁` Cohen reals. The Cohen
reals escape all open sets coded in the extension `M`, with labels in the set of reals of `M₀`. If
an iteration over `M` returns to all names for relations with linked colourings, then the reals of
`M₀` are an uncountable `Q`-set in the last model.

* `CohenStart`: the properties of the two models and of the Cohen reals.
* `exists_cohenStart`: such models exist.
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
structure CohenStart (M₀ M : CTM.{u}) (d : EscapeData.{u}) : Prop where
  gch₀ : GCHIn M₀.carrier
  sub : M₀.carrier ⊆ M.carrier
  aleph1 : aleph1In M.carrier = aleph1In M₀.carrier
  gch : GCHIn M.carrier
  data : d.In M.carrier
  escapes : d.Escapes M.carrier
  join : ∃ j ∈ M.carrier, IsJoin d j
  index : d.W = aleph1In M.carrier
  points : d.L = cantorRealsIn M.carrier
  labels : d.Z = powersetIn M₀.carrier ZFSet.omega
  finite : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega

/-- The two models exist. -/
theorem exists_cohenStart : ∃ (M₀ M : CTM.{u}) (d : EscapeData.{u}), CohenStart M₀ M d := by
  obtain ⟨M₀, hGCH₀, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨G₀, hG₀, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  have hsub₀ : M₀.carrier ⊆ (M₀.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC M₀.carrier (addOne M₀) := cohenPoset_hasCCC aleph1In_mem
  have h1₀ : aleph1In (M₀.extend _ hG₀).carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ _ hccc₀ hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  exact ⟨M₀, M₀.extend _ hG₀, cohenData hG₀, hGCH₀, hsub₀, h1₀,
    ccc_small_preserves_gchIn M₀ (addOne M₀) hccc₀
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)) hGCH₀ hG₀,
    cohenData_in hG₀, cohenData_escapes hG₀, ⟨j, hsub₀ hj, hJ⟩,
    (cohenData_W hG₀).trans h1₀.symm, cohenData_L hG₀, cohenData_Z hG₀, cohenData_F hG₀⟩

namespace CohenStart

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d)
include h

/-- There are countably many neighbourhoods. -/
theorem isCountableIn_finite : IsCountableIn M.carrier d.F := by
  rw [h.finite]
  exact (b3_hasInjectionIn_finSubsetsIn omega_mem omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) isCountableIn_omega).in_larger_model h.sub

/-- There are countably many questions. -/
theorem isCountableIn_questions : IsCountableIn M.carrier d.questions :=
  isCountableIn_prod (prod_mem omega_mem omega_mem) h.data.F
    (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
      h.isCountableIn_finite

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

/-- The hypotheses on the data hold for each iteration which returns to nice names. -/
theorem ready {B : Book M} {s : Prop}
    (hB : B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) d.questions s) :
    B.Ready d d.questions s where
  data := h.data
  index := h.index
  small := by
    rw [h.labels, h.aleph1]
    exact HasInjectionIn.in_larger_model (gchIn_implies_chIn h.gch₀) h.sub
  zero_label := h.zero_label
  zero_finite := h.zero_finite
  questions := h.questions_mem
  returns := Book.Returns.values hB

/-- In the last model the reals of the first model are an uncountable `Q`-set. -/
theorem existsQSetIn {B : Book M} {s : Prop} (hr : B.Ready d d.questions s) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) : ExistsQSetIn (M.extend _ hG).carrier := by
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  refine ⟨cantorRealsIn M₀.carrier, hMN (h.sub hX₀), fun hc ↦ ?_, ?_⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (h.sub.trans hMN)
    rw [← h.aleph1, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (h.sub hX₀)) omega_mem hinj hc)
  · refine hr.isQSetIn hG h.sub h.labels h.finite hX₀ (fun _ h ↦ h) ?_
    rw [h.aleph1]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω₀) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega (gchIn_implies_chIn h.gch₀)).in_larger_model h.sub

end CohenStart

end TopologyByExample.Forcing
