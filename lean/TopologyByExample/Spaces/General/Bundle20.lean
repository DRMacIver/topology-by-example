/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.NotNormal
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.DomainTheory.Bundle03
import all TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Bundle01
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.GroupsAndActions.Bundle03
public import TopologyByExample.Spaces.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle20`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.MisraPart04
section _Consolidated_001

/-!
# Misra's spaces and related constructions (part 4)

Consolidated module combining the following components:
- `MisraSparseTopology`: Hausdorffness and stage embeddings of the sparse Misra limit
- `MisraSparseCardinality`: Cardinality of the sparse Misra limit
- `MisraSparseCategory`: Category of the sparse Misra limit
- `MisraSparseLocalConnectedness`: Failure of local connectedness in the sparse limit
- `MisraSparseMetacompactness`: Metacompactness of the sparse limit
- `MisraSparseRegularOpen`: Regular-open refinement tools for sparse attachments
- `MisraSparseRefinements`: Clipped regular-open extensions in the sparse Misra limit
- `MisraSparseStageDisconnectedness`: Total disconnectedness of finite sparse stages

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Hausdorffness and stage embeddings of the sparse Misra limit -/

section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- The carrier of a finite sparse attachment stage. -/
abbrev Stage (e : OmegaOne → OmegaOne) (n : ℕ) := (layer e n).Carrier

variable (e : OmegaOne → OmegaOne)

/-- Each sparse bonding map is a closed embedding. -/
theorem isClosedEmbedding_step (n : ℕ) : IsClosedEmbedding (step e n) :=
  isClosedEmbedding_base (attachment e (layer e n))

/-- Each finite-stage map to the sparse limit is continuous. -/
theorem continuous_toLimit (n : ℕ) : Continuous (toLimit e n) :=
  continuous_quot_mk.comp continuous_sigmaMk

/-- Successive-stage maps agree along the bonding map. -/
theorem toLimit_step (n : ℕ) (x : Stage e n) :
    toLimit e n x = toLimit e (n + 1) (step e n x) := Quot.sound (Rel.step n x)

/-- Carry a point from one finite stage to any later stage. -/
noncomputable def advance {n m : ℕ} (h : n ≤ m) (x : Stage e n) : Stage e m :=
  Nat.leRecOn h (fun {k} ↦ step e k) x

@[simp] theorem advance_self (n : ℕ) (x : Stage e n) : advance e (le_refl n) x = x :=
  Nat.leRecOn_self x

/-- Advancing one more stage applies the bonding map. -/
theorem advance_succ {n m : ℕ} (h : n ≤ m) (x : Stage e n) :
    advance e (h.trans (Nat.le_succ m)) x = step e m (advance e h x) := Nat.leRecOn_succ h x

/-- Starting after the first bonding map gives the same later point. -/
theorem advance_succ_left {n m : ℕ} (h : n + 1 ≤ m) (x : Stage e n) :
    advance e h (step e n x) = advance e ((Nat.le_succ n).trans h) x :=
  Nat.leRecOn_succ_left x h

/-- Iterated bonding maps are continuous. -/
theorem continuous_advance {n m : ℕ} (h : n ≤ m) : Continuous (advance e h) := by
  induction m, h using Nat.le_induction with
  | base =>
    have he : advance e (le_refl n) = (id : Stage e n → Stage e n) := funext (advance_self e n)
    rw [he]
    exact continuous_id
  | succ m h ih =>
    simpa only [show advance e (h.trans (Nat.le_succ m)) = step e m ∘ advance e h from
      funext (advance_succ e h)] using (isClosedEmbedding_step e m).continuous.comp ih

/-- Advancing a point does not change its image in the limit. -/
theorem toLimit_advance {n m : ℕ} (h : n ≤ m) (x : Stage e n) :
    toLimit e m (advance e h x) = toLimit e n x := by
  induction m, h using Nat.le_induction with
  | base => simp only [advance_self e]
  | succ m h ih =>
    rw [advance_succ e h, ← toLimit_step e]
    exact ih

/-- Extend a subset through all subsequent stages by apex tails. -/
noncomputable def forward {n m : ℕ} (h : n ≤ m) (U : Set (Stage e n)) : Set (Stage e m) :=
  Nat.leRecOn h (fun {k} V ↦ (tailPatch (attachment e (layer e k)) V ⊥).set) U

@[simp] theorem forward_self (n : ℕ) (U : Set (Stage e n)) : forward e (le_refl n) U = U :=
  Nat.leRecOn_self (motive := fun k ↦ Set (Stage e k)) U

/-- The next extension is the tail patch of the current extension. -/
theorem forward_succ {n m : ℕ} (h : n ≤ m) (U : Set (Stage e n)) :
    forward e (h.trans (Nat.le_succ m)) U =
      (tailPatch (attachment e (layer e m)) (forward e h U) ⊥).set :=
  Nat.leRecOn_succ (motive := fun k ↦ Set (Stage e k)) h U

/-- Forward extensions of open sets are open. -/
theorem isOpen_forward {n m : ℕ} (h : n ≤ m) {U : Set (Stage e n)} (hU : IsOpen U) :
    IsOpen (forward e h U) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self e] using hU
  | succ m h ih =>
    rw [forward_succ e h]
    exact isOpen_tailPatch (attachment e (layer e m)) ih ⊥

/-- Forward extensions of disjoint sets remain disjoint. -/
theorem disjoint_forward {n m : ℕ} (h : n ≤ m) {U V : Set (Stage e n)}
    (hUV : Disjoint U V) : Disjoint (forward e h U) (forward e h V) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self e] using hUV
  | succ m h ih =>
    rw [forward_succ e h, forward_succ e h]
    exact disjoint_tailPatch (attachment e (layer e m)) ih ⊥ ⊥

/-- A subset at one stage determines compatible subsets at all stages. -/
noncomputable def thread (n : ℕ) (U : Set (Stage e n)) (k : ℕ) : Set (Stage e k) :=
  if h : n ≤ k then forward e h U else advance e (Nat.le_of_lt (Nat.lt_of_not_ge h)) ⁻¹' U

@[simp] theorem thread_self (n : ℕ) (U : Set (Stage e n)) : thread e n U n = U := by
  simp [thread]

/-- Successive members of a thread have exactly matching traces. -/
theorem thread_compatible (n : ℕ) (U : Set (Stage e n)) (k : ℕ) :
    step e k ⁻¹' thread e n U (k + 1) = thread e n U k := by
  by_cases h : n ≤ k
  · rw [thread, dite_eq_left (h.trans (Nat.le_succ k)), thread, dite_eq_left h, forward_succ e h]
    rfl
  · by_cases h' : n ≤ k + 1
    · have heq : n = k + 1 := by omega
      subst n
      rw [thread_self e, thread, dite_eq_right h]
      congr 1
      funext x
      exact ((advance_succ e (le_refl k) x).trans (congrArg (step e k) (advance_self e k x))).symm
    · rw [thread, dite_eq_right h', thread, dite_eq_right h]
      ext x
      exact congrArg (fun y ↦ y ∈ U) (advance_succ_left e (by omega) x) |> Iff.of_eq

/-- Every member of the thread of an open set is open. -/
theorem isOpen_thread (n : ℕ) {U : Set (Stage e n)} (hU : IsOpen U) (k : ℕ) :
    IsOpen (thread e n U k) := by
  unfold thread
  split_ifs with h
  · exact isOpen_forward e h hU
  · exact hU.preimage (continuous_advance e _)

/-- Threads of disjoint sets are pointwise disjoint. -/
theorem disjoint_thread (n : ℕ) {U V : Set (Stage e n)} (hUV : Disjoint U V) (k : ℕ) :
    Disjoint (thread e n U k) (thread e n V k) := by
  unfold thread
  split_ifs with h
  · exact disjoint_forward e h hUV
  · exact hUV.preimage _

/-- Descend a compatible thread to a subset of the limit. -/
noncomputable def limitSet (n : ℕ) (U : Set (Stage e n)) : Set (Limit e) :=
  Set.ofPred <| Quot.lift (fun p : Σ k, Stage e k ↦ p.2 ∈ thread e n U p.1) (by
    intro a b h
    cases h with
    | step k x =>
      exact congrArg (fun V : Set (Stage e k) ↦ x ∈ V) (thread_compatible e n U k).symm)

/-- The trace of a limit subset on each stage is its thread member. -/
@[simp] theorem preimage_limitSet (n : ℕ) (U : Set (Stage e n)) (k : ℕ) :
    toLimit e k ⁻¹' limitSet e n U = thread e n U k := rfl

/-- The limit extension has the original prescribed trace. -/
theorem preimage_limitSet_self (n : ℕ) (U : Set (Stage e n)) :
    toLimit e n ⁻¹' limitSet e n U = U := thread_self e n U

/-- Open stage subsets extend to open limit subsets. -/
theorem isOpen_limitSet (n : ℕ) {U : Set (Stage e n)} (hU : IsOpen U) :
    IsOpen (limitSet e n U) := by
  apply (isQuotientMap_quot_mk (r := (Rel e))).isOpen_preimage.mp
  exact isOpen_sigma_iff.2 (isOpen_thread e n hU)

/-- Disjoint stage subsets have disjoint limit extensions. -/
theorem disjoint_limitSet (n : ℕ) {U V : Set (Stage e n)} (hUV : Disjoint U V) :
    Disjoint (limitSet e n U) (limitSet e n V) := by
  apply disjoint_left.2
  intro z
  induction z using Quot.inductionOn with
  | h p => exact fun hu hv ↦ disjoint_left.1 (disjoint_thread e n hUV p.1) hu hv

instance : T2Space (Limit e) where
  t2 x y hxy := by
    induction x using Quot.inductionOn with
    | h p =>
      induction y using Quot.inductionOn with
      | h q =>
        rcases p with ⟨n, a⟩
        rcases q with ⟨m, b⟩
        let k := max n m
        let a' := advance e (le_max_left n m) a
        let b' := advance e (le_max_right n m) b
        have ha : toLimit e k a' = toLimit e n a := toLimit_advance e _ a
        have hb : toLimit e k b' = toLimit e m b := toLimit_advance e _ b
        have hab : a' ≠ b' := by
          intro h
          exact hxy (ha.symm.trans ((congrArg (toLimit e k) h).trans hb))
        obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
        refine ⟨limitSet e k U, limitSet e k V, isOpen_limitSet e k hU,
          isOpen_limitSet e k hV, ?_, ?_, disjoint_limitSet e k hUV⟩
        · change toLimit e n a ∈ limitSet e k U
          rw [← ha]
          exact (show a' ∈ toLimit e k ⁻¹' limitSet e k U from
            (preimage_limitSet_self e k U).symm ▸ haU)
        · change toLimit e m b ∈ limitSet e k V
          rw [← hb]
          exact (show b' ∈ toLimit e k ⁻¹' limitSet e k V from
            (preimage_limitSet_self e k V).symm ▸ hbV)

/-- Each finite stage has its original topology as a subspace of the limit. -/
theorem isInducing_toLimit (n : ℕ) : IsInducing (toLimit e n) := by
  constructor
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · intro hU
    exact ⟨limitSet e n U, isOpen_limitSet e n hU, preimage_limitSet_self e n U⟩
  · rintro ⟨V, hV, rfl⟩
    exact hV.preimage (continuous_toLimit e n)

/-- No two points of a finite stage are identified in the limit. -/
theorem toLimit_injective (n : ℕ) : Function.Injective (toLimit e n) := by
  intro x y h
  by_contra hxy
  let U : Set (Stage e n) := {y}ᶜ
  have hx : toLimit e n x ∈ limitSet e n U := by
    change x ∈ toLimit e n ⁻¹' limitSet e n U
    rw [preimage_limitSet_self e]
    exact hxy
  have hy : toLimit e n y ∉ limitSet e n U := by
    change y ∉ toLimit e n ⁻¹' limitSet e n U
    rw [preimage_limitSet_self e]
    exact fun h ↦ h rfl
  exact hy (h ▸ hx)

/-- Every finite stage embeds into the limit. -/
theorem isEmbedding_toLimit (n : ℕ) : IsEmbedding (toLimit e n) :=
  ⟨isInducing_toLimit e n, toLimit_injective e n⟩

/-- Each composite of finite-stage bonding maps is a closed embedding. -/
theorem isClosedEmbedding_advance {n m : ℕ} (h : n ≤ m) :
    IsClosedEmbedding (advance e h) := by
  induction m, h using Nat.le_induction with
  | base =>
    have he : advance e (le_refl n) = (id : Stage e n → Stage e n) := funext (advance_self e n)
    rw [he]
    exact IsClosedEmbedding.id
  | succ m h ih =>
    have he : advance e (h.trans (Nat.le_succ m)) = step e m ∘ advance e h :=
      funext (advance_succ e h)
    rw [he]
    exact (isClosedEmbedding_step e m).comp ih

/-- A stage's image meets a later stage in exactly its finite bonding image. -/
theorem preimage_range_toLimit_of_le {n m : ℕ} (h : n ≤ m) :
    toLimit e m ⁻¹' range (toLimit e n) = range (advance e h) := by
  ext x
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y, (toLimit_injective e m) ?_⟩
    exact (toLimit_advance e h y).trans hy
  · rintro ⟨y, rfl⟩
    exact ⟨y, (toLimit_advance e h y).symm⟩

/-- Every earlier stage lies in the image of a later stage. -/
theorem preimage_range_toLimit_of_ge {n m : ℕ} (h : m ≤ n) :
    toLimit e m ⁻¹' range (toLimit e n) = univ := by
  apply eq_univ_of_forall
  intro x
  exact ⟨advance e h x, toLimit_advance e h x⟩

/-- Every finite stage has closed image in the limit. -/
theorem isClosed_range_toLimit (n : ℕ) : IsClosed (range (toLimit e n)) := by
  apply (isQuotientMap_quot_mk (r := (Rel e))).isClosed_preimage.mp
  apply isClosed_sigma_iff.2
  intro m
  change IsClosed (toLimit e m ⁻¹' range (toLimit e n))
  rcases le_total n m with h | h
  · rw [preimage_range_toLimit_of_le e h]
    exact (isClosedEmbedding_advance e h).isClosed_range
  · rw [preimage_range_toLimit_of_ge e h]
    exact isClosed_univ

/-- Each finite stage is a closed subspace of the limit. -/
theorem isClosedEmbedding_toLimit (n : ℕ) : IsClosedEmbedding (toLimit e n) :=
  ⟨isEmbedding_toLimit e n, isClosed_range_toLimit e n⟩

/-- The closed initial E₀ obstructs countable paracompactness of the limit. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (Limit e) := by
  intro h
  let := h
  exact MisraE0.not_countablyParacompactSpace
    (isClosedEmbedding_toLimit e 0).countablyParacompactSpace

/-- The embedded initial E₀ obstructs Urysohn separation in every sparse limit. -/
theorem not_t25Space : ¬T25Space (Limit e) := by
  intro h
  let := h
  exact MisraE0.not_t25Space (isEmbedding_toLimit e 0).t25Space

end TopologyByExample.MisraSparse
end

/-! ## Cardinality of the sparse Misra limit -/

section
open Set Cardinal Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- The ordinal edge indices have cardinality at most aleph one. -/
theorem cardinality_edge_le : #Edge ≤ aleph 1 := by
  let f : Edge → OmegaOne × OmegaOne × (Option Bool × Bool)
    | (none, b, β) => (⊥, β, none, b)
    | (some (s, α), b, β) => (α, β, some s, b)
  have hf : Function.Injective f := by
    rintro ⟨u, b, β⟩ ⟨v, c, γ⟩ h
    cases u <;> cases v <;>
      simp_all only [f, Prod.mk.injEq, Option.some.injEq, reduceCtorEq,
        and_false, false_and, and_true, true_and]
    exact Prod.ext h.2.2.1 h.1
  calc
    #Edge ≤ #(OmegaOne × OmegaOne × (Option Bool × Bool)) := mk_le_of_injective hf
    _ ≤ aleph 1 * (aleph 1 * aleph0) := by
      simp only [mk_prod, lift_id, OrdinalCardinalities.omegaOne]
      exact mul_le_mul' le_rfl (mul_le_mul' le_rfl mk_le_aleph0)
    _ = aleph 1 := by
      rw [mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero]
      exact mul_eq_self (aleph0_le_aleph _)

variable (e : OmegaOne → OmegaOne)

/-- At most aleph one copies are designated at each finite stage. -/
theorem cardinality_copies_le (n : ℕ) : #(layer e n).Copies ≤ aleph 1 := by
  induction n with
  | zero =>
    exact (show #Unit ≤ aleph0 from mk_le_aleph0).trans (aleph0_le_aleph _)
  | succ n ih =>
    change #((layer e n).Copies × Edge) ≤ aleph 1
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ih cardinality_edge_le).trans_eq (mul_eq_self (aleph0_le_aleph _))

/-- Every finite sparse stage has cardinality aleph one. -/
theorem cardinality_stage (n : ℕ) : #(Stage e n) = aleph 1 := by
  induction n with
  | zero => exact MisraE0.cardinality
  | succ n ih =>
    apply le_antisymm
    · have hq := mk_le_of_surjective (Quot.exists_rep (r := MisraAttachment.Rel
        (attachment e (layer e n))))
      calc
        #(Stage e (n + 1)) ≤ #(Stage e n ⊕ (Σ _ : (layer e (n + 1)).Copies, MisraE0)) := hq
        _ = #(Stage e n) + #(layer e (n + 1)).Copies * #MisraE0 := by
          rw [mk_sum, lift_id, lift_id,
            mk_congr (Equiv.sigmaEquivProd (layer e (n + 1)).Copies MisraE0), mk_prod,
            lift_id, lift_id]
        _ ≤ aleph 1 + aleph 1 * aleph 1 := by
          rw [ih, MisraE0.cardinality]
          exact add_le_add le_rfl (mul_le_mul' (cardinality_copies_le e (n + 1)) le_rfl)
        _ = aleph 1 := by
          rw [mul_eq_self (aleph0_le_aleph _), add_eq_self (aleph0_le_aleph _)]
    · rw [← ih]
      exact mk_le_of_injective (isClosedEmbedding_step e n).injective

/-- The sparse quotient limit has cardinality aleph one. -/
theorem cardinality_limit : #(Limit e) = aleph 1 := by
  apply le_antisymm
  · calc
      #(Limit e) ≤ #(Σ n, Stage e n) := mk_le_of_surjective (Quot.exists_rep (r := Rel e))
      _ = aleph 1 := by
        rw [mk_sigma]
        simp only [cardinality_stage]
        rw [sum_const, mk_nat, mul_comm]
        simp only [lift_id]
        exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  · rw [← MisraE0.cardinality]
    exact mk_le_of_injective (toLimit_injective e 0)

/-- Countable compactness would force this Hausdorff P-space to be finite. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace (Limit e) := by
  intro h
  let := h
  let := PSpace.finite_of_countablyCompactSpace (X := Limit e)
  have hc : #(Limit e) ≤ aleph0 := mk_le_aleph0
  rw [cardinality_limit] at hc
  exact aleph0_lt_aleph_one.not_ge hc

/-- The singletons of an initial row extend to an uncountable family of disjoint open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set (Limit e)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let U : OmegaOne → Set (Limit e) := fun β ↦ limitSet e 0 {MisraE0.cell false ⊥ β}
  have hinj : Function.Injective U := by
    intro β γ h
    have he := congrArg (fun V : Set (Limit e) ↦ toLimit e 0 ⁻¹' V) h
    have hc : ({MisraE0.cell false ⊥ β} : Set (Stage e 0)) = {MisraE0.cell false ⊥ γ} := by
      simpa only [U, preimage_limitSet_self] using he
    exact (MisraE0.cell.inj (singleton_injective hc)).2.2
  have ho : ∀ β, IsOpen (U β) := fun β ↦
    isOpen_limitSet e 0 (MisraE0.isOpen_singleton_cell false ⊥ β)
  have hn : ∀ β, (U β).Nonempty := by
    intro β
    refine ⟨toLimit e 0 (MisraE0.cell false ⊥ β), ?_⟩
    change MisraE0.cell false ⊥ β ∈ toLimit e 0 ⁻¹' U β
    rw [show U β = limitSet e 0 {MisraE0.cell false ⊥ β} from rfl, preimage_limitSet_self]
    exact mem_singleton _
  intro h
  have hc : (range U).Countable := h _ (by
    rintro _ ⟨β, rfl⟩
    exact ⟨ho β, hn β⟩) (by
    rintro _ ⟨β, rfl⟩ _ ⟨γ, rfl⟩ hne
    apply disjoint_limitSet e 0
    apply disjoint_singleton.2
    intro he
    exact hne (congrArg U (MisraE0.cell.inj he).2.2))
  exact not_countable_univ (countable_of_injective_of_countable_image hinj.injOn
    (by simpa using hc))

end TopologyByExample.MisraSparse
end

/-! ## Category of the sparse Misra limit -/

section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Every nonempty open subset of E₀ contains a cell. -/
theorem exists_cell_mem {U : Set MisraE0} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ s α β, MisraE0.cell s α β ∈ U := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | cell s α β => exact ⟨s, α, β, hx⟩
  | row α =>
    obtain ⟨β, hβ, _⟩ := (hU.1 α hx false).exists_mem_inter (hU.1 α hx false)
    exact ⟨false, α, β, hβ⟩
  | apex s =>
    obtain ⟨δ, hδ⟩ := hU.2 s hx
    obtain ⟨α, hα⟩ := exists_gt δ
    obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
    exact ⟨s, α, β, hβ⟩

variable (e : OmegaOne → OmegaOne)

/-- The designated copy maps at every finite stage are continuous. -/
theorem continuous_layer_copy (n : ℕ) (i : (layer e n).Copies) :
    Continuous ((layer e n).copyMap i) := by
  cases n with
  | zero => exact continuous_id
  | succ n => exact continuous_copy (attachment e (layer e n)) i

/-- An open set containing an attached endpoint contains a fresh cell of that copy. -/
theorem exists_fresh_cell_of_endpoint (n : ℕ) (i : (layer e (n + 1)).Copies)
    {U : Set (Stage e (n + 1))} (hU : IsOpen U)
    (hx : step e n (attachment e (layer e n) i false) ∈ U) :
    ∃ s α β, (layer e (n + 1)).copyMap i (MisraE0.cell s α β) ∈ U := by
  have hV := hU.preimage (continuous_copy (attachment e (layer e n)) i)
  have ha : MisraE0.apex false ∈ copy (attachment e (layer e n)) i ⁻¹' U := by
    change copy (attachment e (layer e n)) i (MisraE0.apex false) ∈ U
    exact (copy_apex (attachment e (layer e n)) i false).symm ▸ hx
  exact exists_cell_mem hV ⟨_, ha⟩

/-- Every nonempty open stage subset meets a cell in a designated copy. -/
theorem exists_designated_cell (n : ℕ) {U : Set (Stage e n)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ i s α β, (layer e n).copyMap i (MisraE0.cell s α β) ∈ U := by
  induction n with
  | zero =>
    obtain ⟨s, α, β, h⟩ := exists_cell_mem hU hne
    exact ⟨(), s, α, β, h⟩
  | succ n ih =>
    obtain ⟨x, hx⟩ := hne
    rcases base_or_new (attachment e (layer e n)) x with ⟨y, rfl⟩ | ⟨i, y, _, rfl⟩
    · obtain ⟨i, s, α, β, hi⟩ := ih
        (hU.preimage (isClosedEmbedding_step e n).continuous) ⟨y, hx⟩
      let j : (layer e (n + 1)).Copies := (i, some (s, α), true, β)
      have hj : attachment e (layer e n) j false =
          (layer e n).copyMap i (MisraE0.cell s α β) := rfl
      obtain ⟨t, γ, δ, hh⟩ := exists_fresh_cell_of_endpoint e n j hU (hj.symm ▸ hi)
      exact ⟨j, t, γ, δ, hh⟩
    · obtain ⟨s, α, β, hh⟩ := exists_cell_mem
        (hU.preimage (continuous_copy (attachment e (layer e n)) i)) ⟨y, hx⟩
      exact ⟨i, s, α, β, hh⟩

/-- Every nonempty open subset meeting the old stage contains a genuinely new point. -/
theorem exists_new_mem (n : ℕ) (x : Stage e n) {U : Set (Stage e (n + 1))}
    (hU : IsOpen U) (hx : step e n x ∈ U) :
    ∃ z ∈ U, z ∉ range (step e n) := by
  obtain ⟨i, s, α, β, hi⟩ := exists_designated_cell e n
    (hU.preimage (isClosedEmbedding_step e n).continuous) ⟨x, hx⟩
  let j : (layer e (n + 1)).Copies := (i, some (s, α), true, β)
  have hj : attachment e (layer e n) j false =
      (layer e n).copyMap i (MisraE0.cell s α β) := rfl
  obtain ⟨t, γ, δ, hh⟩ := exists_fresh_cell_of_endpoint e n j hU (hj.symm ▸ hi)
  refine ⟨(layer e (n + 1)).copyMap j (MisraE0.cell t γ δ), hh, ?_⟩
  rintro ⟨a, ha⟩
  have he := congrArg (oldLabel (attachment e (layer e n))) ha
  change (some a : Option (Stage e n)) = none at he
  contradiction

/-- Every finite stage has empty interior in the limit. -/
theorem interior_range_toLimit (n : ℕ) : interior (range (toLimit e n)) = ∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro z hz
  obtain ⟨x, rfl⟩ := interior_subset hz
  let U : Set (Stage e (n + 1)) := toLimit e (n + 1) ⁻¹' interior (range (toLimit e n))
  have hU : IsOpen U := isOpen_interior.preimage (continuous_toLimit e (n + 1))
  have hx : step e n x ∈ U := by
    change toLimit e (n + 1) (step e n x) ∈ interior (range (toLimit e n))
    rwa [← toLimit_step e]
  obtain ⟨y, hy, hnew⟩ := exists_new_mem e n x hU hx
  apply hnew
  have hr : y ∈ toLimit e (n + 1) ⁻¹' range (toLimit e n) := by
    change toLimit e (n + 1) y ∈ range (toLimit e n)
    exact interior_subset (show toLimit e (n + 1) y ∈ interior (range (toLimit e n)) from hy)
  rw [preimage_range_toLimit_of_le e (Nat.le_succ n)] at hr
  obtain ⟨a, ha⟩ := hr
  refine ⟨a, ?_⟩
  have he : advance e (Nat.le_succ n) a = step e n a := by
    rw [advance_succ e (le_refl n), advance_self e]
  exact he.symm.trans ha

/-- Each finite stage is nowhere dense in the limit. -/
theorem isNowhereDense_range_toLimit (n : ℕ) : IsNowhereDense (range (toLimit e n)) := by
  change interior (closure (range (toLimit e n))) = ∅
  rw [(isClosed_range_toLimit e n).closure_eq]
  exact interior_range_toLimit e n

/-- The finite-stage images cover the limit. -/
theorem iUnion_range_toLimit : ⋃ n, range (toLimit e n) = (univ : Set (Limit e)) := by
  apply eq_univ_of_forall
  intro z
  induction z using Quot.inductionOn with
  | h p => exact mem_iUnion.2 ⟨p.1, p.2, rfl⟩

/-- The sparse limit is meagre, being a countable union of closed nowhere dense stages. -/
theorem isMeagre_univ : IsMeagre (univ : Set (Limit e)) := by
  rw [← iUnion_range_toLimit e]
  exact isMeagre_iUnion (fun n ↦ (isNowhereDense_range_toLimit e n).isMeagre)

end TopologyByExample.MisraSparse
end

/-! ## Failure of local connectedness in the sparse limit -/

section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

variable (e : OmegaOne → OmegaOne)

/-- Forward extension commutes with binary unions. -/
theorem forward_union {n m : ℕ} (h : n ≤ m) (U V : Set (Stage e n)) :
    forward e h (U ∪ V) = forward e h U ∪ forward e h V := by
  induction m, h using Nat.le_induction with
  | base => simp only [forward_self]
  | succ m h ih =>
    rw [forward_succ e h, forward_succ e h, forward_succ e h, ih, MisraAllPairs.tailPatch_union]
    rfl

/-- Extending through an intermediate stage gives the same final extension. -/
theorem forward_trans {n m k : ℕ} (h : n ≤ m) (h' : m ≤ k) (U : Set (Stage e n)) :
    forward e h' (forward e h U) = forward e (h.trans h') U := by
  induction k, h' using Nat.le_induction with
  | base => simp only [forward_self]
  | succ k hk ih => rw [forward_succ e hk, forward_succ e (h.trans hk), ih]

/-- Limit subsets are equal if their traces agree on all sufficiently late stages. -/
theorem eq_of_eventual_preimage_eq {A B : Set (Limit e)} (n : ℕ)
    (h : ∀ k, n ≤ k → toLimit e k ⁻¹' A = toLimit e k ⁻¹' B) : A = B := by
  ext z
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit e m x = z at hx
  let k := max n m
  let y := advance e (Nat.le_max_right n m) x
  have hy : toLimit e k y = z := (toLimit_advance e _ x).trans hx
  have he := congrArg (fun S : Set (Stage e k) ↦ y ∈ S) (h k (Nat.le_max_left n m))
  change (toLimit e k y ∈ A) = (toLimit e k y ∈ B) at he
  rw [hy] at he
  exact Iff.of_eq he

/-- Limit extension commutes with binary unions. -/
theorem limitSet_union (n : ℕ) (U V : Set (Stage e n)) :
    limitSet e n (U ∪ V) = limitSet e n U ∪ limitSet e n V := by
  apply eq_of_eventual_preimage_eq e n
  intro k h
  simp only [preimage_union, preimage_limitSet, thread, dite_eq_left h, forward_union e]

/-- Restarting a tail extension at a later trace leaves its limit subset unchanged. -/
theorem limitSet_forward {n m : ℕ} (h : n ≤ m) (U : Set (Stage e n)) :
    limitSet e m (forward e h U) = limitSet e n U := by
  apply eq_of_eventual_preimage_eq e m
  intro k hk
  simp only [preimage_limitSet, thread]
  rw [dite_eq_left hk, dite_eq_left (h.trans hk), forward_trans e]

/-- No connected open neighbourhood of an initial point fits inside its canonical tail extension. -/
theorem no_connected_open_neighbourhood (x : Stage e 0) {C : Set (Limit e)}
    (hC : IsOpen C) (hx : toLimit e 0 x ∈ C)
    (hsub : C ⊆ limitSet e 0 (univ : Set (Stage e 0))) : ¬IsPreconnected C := by
  classical
  let U : Set (Stage e 1) := forward e (Nat.zero_le 1) (univ : Set (Stage e 0))
  have hU : IsOpen U := isOpen_forward e _ isOpen_univ
  have htrace : limitSet e 1 U = limitSet e 0 (univ : Set (Stage e 0)) :=
    limitSet_forward e (Nat.zero_le 1) univ
  have hx1 : step e 0 x ∈ toLimit e 1 ⁻¹' C := by
    change toLimit e 1 (step e 0 x) ∈ C
    rwa [← toLimit_step e]
  obtain ⟨y, hyC, hynew⟩ := exists_new_mem e 0 x (hC.preimage (continuous_toLimit e 1)) hx1
  have hyx : y ≠ step e 0 x := fun h ↦ hynew ⟨x, h.symm⟩
  obtain ⟨W, hW, hyW, hxW⟩ : ∃ W : Set (Stage e 1), IsClopen W ∧ y ∈ W ∧ step e 0 x ∉ W := by
    rcases base_or_new (attachment e (layer e 0)) y with ⟨a, ha⟩ | ⟨i, z, hz, rfl⟩
    · exact False.elim (hynew ⟨a, ha.symm⟩)
    · exact exists_clopen_separator_new (attachment e (layer e 0)) i hz hyx
  let A := limitSet e 1 (U ∩ W)
  let B := limitSet e 1 (U ∩ Wᶜ)
  have hA : IsOpen A := isOpen_limitSet e 1 (hU.inter hW.isOpen)
  have hB : IsOpen B := isOpen_limitSet e 1 (hU.inter hW.isClosed.isOpen_compl)
  have hAB : Disjoint A B := disjoint_limitSet e 1 (by
    apply disjoint_left.2
    exact fun z hz hz' ↦ hz'.2 hz.2)
  have hcover : A ∪ B = limitSet e 0 (univ : Set (Stage e 0)) := by
    rw [← limitSet_union e]
    have he : (U ∩ W) ∪ (U ∩ Wᶜ) = U := by ext z; simp
    rw [he]
    exact htrace
  have hyU : y ∈ U := by
    have hm := hsub hyC
    rw [← htrace] at hm
    exact (preimage_limitSet_self e 1 U) ▸ hm
  have hxU : step e 0 x ∈ U := by
    have hm := hsub hx
    rw [toLimit_step e 0 x, ← htrace] at hm
    exact (preimage_limitSet_self e 1 U) ▸ hm
  have hya : toLimit e 1 y ∈ A := by
    change (y : Stage e 1) ∈ toLimit e 1 ⁻¹' limitSet e 1 (U ∩ W)
    exact (preimage_limitSet_self e 1 (U ∩ W)).symm ▸ ⟨hyU, hyW⟩
  have hxb : toLimit e 0 x ∈ B := by
    rw [toLimit_step e 0 x]
    change step e 0 x ∈ toLimit e 1 ⁻¹' limitSet e 1 (U ∩ Wᶜ)
    exact (preimage_limitSet_self e 1 (U ∩ Wᶜ)).symm ▸ ⟨hxU, hxW⟩
  intro hc
  have hs : C ⊆ A ∪ B := by rwa [hcover]
  rcases hc.subset_or_subset hA hB hAB hs with ha | hb
  · exact disjoint_left.1 hAB (ha hx) hxb
  · exact disjoint_left.1 hAB hya (hb hyC)

/-- The sparse Misra limit is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace (Limit e) := by
  intro h
  let := h
  let x : Stage e 0 := MisraE0.apex false
  let O := limitSet e 0 (univ : Set (Stage e 0))
  have hO : IsOpen O := isOpen_limitSet e 0 isOpen_univ
  have hx : toLimit e 0 x ∈ O := by
    change x ∈ toLimit e 0 ⁻¹' limitSet e 0 (univ : Set (Stage e 0))
    exact (preimage_limitSet_self e 0 (univ : Set (Stage e 0))).symm ▸ mem_univ x
  obtain ⟨C, hsub, hC, hxC, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h (toLimit e 0 x) O (hO.mem_nhds hx)
  exact no_connected_open_neighbourhood e x hC hxC hsub hc.isPreconnected

end TopologyByExample.MisraSparse
end

/-! ## Metacompactness of the sparse limit -/

section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

variable (e : OmegaOne → OmegaOne)

/-- Iterated tail extension preserves point finiteness. -/
theorem finite_forward_support {κ : Type*} {n m : ℕ} (h : n ≤ m)
    (U : κ → Set (Stage e n)) (hU : ∀ x, {i | x ∈ U i}.Finite) (x : Stage e m) :
    {i | x ∈ forward e h (U i)}.Finite := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self] using hU x
  | succ m h ih =>
    simp only [forward_succ e h]
    exact finite_tailPatch_support (attachment e (layer e m)) (fun i ↦ forward e h (U i)) ih ⊥ x

/-- Extending a point-finite family from a finite stage preserves point finiteness in the limit. -/
theorem finite_limitSet_support {κ : Type*} (n : ℕ) (U : κ → Set (Stage e n))
    (hU : ∀ x, {i | x ∈ U i}.Finite) (z : Limit e) : {i | z ∈ limitSet e n (U i)}.Finite := by
  induction z using Quot.inductionOn with
  | h p =>
    change {i | p.2 ∈ thread e n (U i) p.1}.Finite
    by_cases h : n ≤ p.1
    · simpa only [thread, dite_eq_left h] using finite_forward_support e h U hU p.2
    · simpa only [thread, dite_eq_right h, mem_preimage] using
        hU (advance e (Nat.le_of_lt (Nat.lt_of_not_ge h)) p.2)

/-- Indices for neighbourhood pieces born at a given stage. -/
def Birth (e : OmegaOne → OmegaOne) : ℕ → Type
  | 0 => MisraE0
  | n + 1 => (layer e (n + 1)).Copies × MisraE0

/-- The point associated with a birth index. -/
noncomputable def birthPoint : (n : ℕ) → Birth e n → Stage e n
  | 0 => id
  | n + 1 => fun p ↦ copy (attachment e (layer e n)) p.1 p.2

/-- Fixed neighbourhood pieces, omitting the apex pieces at positive birth stages. -/
noncomputable def birthPiece : (n : ℕ) → Birth e n → Set (Stage e n)
  | 0 => MisraE0.coverPart (fun _ ↦ univ)
  | n + 1 => fun p ↦ (freshPatch (attachment e (layer e n)) (fun _ _ ↦ univ) p.1 p.2).set

/-- Every birth piece is open in its stage. -/
theorem isOpen_birthPiece (n : ℕ) (i : Birth e n) : IsOpen (birthPiece e n i) := by
  cases n with
  | zero =>
    cases i with
    | apex s => exact isOpen_univ
    | row α => exact isOpen_univ.inter (MisraE0.isOpen_rowNhd α)
    | cell s α β => exact MisraE0.isOpen_singleton_cell s α β
  | succ n => exact isOpen_freshPatch (attachment e (layer e n)) _ (fun _ _ ↦ isOpen_univ) i.1 i.2

/-- Birth pieces form a point-finite indexed family at each stage. -/
theorem finite_birthPiece_support (n : ℕ) (x : Stage e n) :
    {i | x ∈ birthPiece e n i}.Finite := by
  cases n with
  | zero => exact MisraE0.finite_coverPart_support _ x
  | succ n => exact finite_freshPatch_support (attachment e (layer e n)) _ x

/-- Positive-stage birth pieces contain no point of the preceding stage. -/
theorem step_notMem_birthPiece (n : ℕ) (i : Birth e (n + 1)) (x : Stage e n) :
    step e n x ∉ birthPiece e (n + 1) i := notMem_empty x

/-- A subset avoiding the preceding stage has a limit extension avoiding all earlier stages. -/
theorem notMem_limitSet_of_old_trace_empty {n m : ℕ} (h : m ≤ n)
    {U : Set (Stage e (n + 1))} (hU : ∀ x, step e n x ∉ U) (x : Stage e m) :
    toLimit e m x ∉ limitSet e (n + 1) U := by
  intro hx
  have he : toLimit e (n + 1) (step e n (advance e h x)) = toLimit e m x :=
    (toLimit_step e n (advance e h x)).symm.trans (toLimit_advance e h x)
  have hm : step e n (advance e h x) ∈ toLimit e (n + 1) ⁻¹' limitSet e (n + 1) U := by
    change toLimit e (n + 1) (step e n (advance e h x)) ∈ limitSet e (n + 1) U
    rwa [he]
  rw [preimage_limitSet_self e] at hm
  exact hU _ hm

/-- A point represented at stage m belongs to no extension born after m. -/
theorem notMem_later_birthPiece {m n : ℕ} (h : m < n) (i : Birth e n) (x : Stage e m) :
    toLimit e m x ∉ limitSet e n (birthPiece e n i) := by
  cases n with
  | zero => omega
  | succ n =>
    exact notMem_limitSet_of_old_trace_empty e (n := n) (m := m) (by omega)
      (step_notMem_birthPiece e n i) x

/-- All extended birth families together are point finite in the limit. -/
theorem finite_all_birth_support (z : Limit e) :
    {p : Σ n, Birth e n | z ∈ limitSet e p.1 (birthPiece e p.1 p.2)}.Finite := by
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit e m x = z at hx
  have hf (n : ℕ) : {i | z ∈ limitSet e n (birthPiece e n i)}.Finite :=
    finite_limitSet_support e n (birthPiece e n) (finite_birthPiece_support e n) z
  apply ((finite_Iic m).biUnion (fun n _ ↦ (hf n).image (Sigma.mk n))).subset
  rintro ⟨n, i⟩ hi
  have hn : n ≤ m := by
    by_contra hn
    exact notMem_later_birthPiece e (Nat.lt_of_not_ge hn) i x (hx.symm ▸ hi)
  exact mem_iUnion₂.2 ⟨n, hn, ⟨i, hi, rfl⟩⟩

/-- Every limit point is the centre of a birth piece containing it. -/
theorem exists_birth_centre (z : Limit e) :
    ∃ n, ∃ i : Birth e n, toLimit e n (birthPoint e n i) = z ∧
      birthPoint e n i ∈ birthPiece e n i := by
  have hs (n : ℕ) (x : Stage e n) :
      ∃ k, ∃ i : Birth e k, toLimit e k (birthPoint e k i) = toLimit e n x ∧
        birthPoint e k i ∈ birthPiece e k i := by
    induction n with
    | zero =>
      refine ⟨0, x, rfl, ?_⟩
      cases x with
      | apex s => exact mem_univ _
      | row α =>
        refine ⟨mem_univ _, ?_⟩
        change MisraE0.row α ∈ MisraE0.rowNhd α
        simp [MisraE0.rowNhd]
      | cell s α β => exact mem_singleton _
    | succ n ih =>
      rcases base_or_new (attachment e (layer e n)) x with ⟨y, rfl⟩ | ⟨i, y, hy, rfl⟩
      · obtain ⟨k, i, hi, hmem⟩ := ih y
        exact ⟨k, i, hi.trans (toLimit_step e n y), hmem⟩
      · refine ⟨n + 1, (i, y), rfl, ?_⟩
        change copy (attachment e (layer e n)) i y ∈
          (freshPatch (attachment e (layer e n)) (fun _ _ ↦ univ) i y).set
        classical
        simpa [freshPatch, singlePatch] using mem_freshPart (fun _ ↦ univ) (fun _ ↦ mem_univ _) y hy
  induction z using Quot.inductionOn with
  | h p => exact hs p.1 p.2

/-- The fixed birth pieces yield point-finite refinements of arbitrary open covers. -/
instance : MetacompactSpace (Limit e) := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (z : Limit e) : ∃ u ∈ U, z ∈ u := mem_sUnion.1 (hU ▸ mem_univ z)
  choose u hu hzu using hcover
  let F (p : Σ n, Birth e n) : Set (Limit e) :=
    limitSet e p.1 (birthPiece e p.1 p.2) ∩ u (toLimit e p.1 (birthPoint e p.1 p.2))
  refine ⟨range F, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (isOpen_limitSet e p.1 (isOpen_birthPiece e p.1 p.2)).inter (hUo _ (hu _))
  · apply eq_univ_of_forall
    intro z
    obtain ⟨n, i, hi, hmem⟩ := exists_birth_centre e z
    refine mem_sUnion.2 ⟨F ⟨n, i⟩, mem_range_self _, ?_⟩
    change z ∈ limitSet e n (birthPiece e n i) ∩ u (toLimit e n (birthPoint e n i))
    rw [← hi]
    refine ⟨?_, hzu _⟩
    change birthPoint e n i ∈ toLimit e n ⁻¹' limitSet e n (birthPiece e n i)
    exact (preimage_limitSet_self e n (birthPiece e n i)).symm ▸ hmem
  · intro z
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_all_birth_support e z).image F).subset
    rintro _ ⟨⟨V, ⟨p, rfl⟩⟩, hz, rfl⟩
    exact ⟨p, hz.1, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u _, hu _, inter_subset_right⟩

end TopologyByExample.MisraSparse
end

/-! ## Regular-open refinement tools for sparse attachments -/

section
open Set Topology
namespace TopologyByExample.MisraAttachment

/-- A neighbourhood of an excluded endpoint meets an open set disjoint from the tail patch. -/
theorem exists_open_disjoint_tailPatch_at_endpoint {X ι : Type*} [TopologicalSpace X]
    (t : ι → Bool → X) (i : ι) (s : Bool) {U : Set X} (hx : t i s ∉ U)
    {O : Set (Space t)} (hO : IsOpen O) (hxo : base t (t i s) ∈ O) :
    ∃ W : Set (Space t), IsOpen W ∧ (O ∩ W).Nonempty ∧
      Disjoint W (tailPatch t U ⊥).set := by
  classical
  have hV := hO.preimage (continuous_copy t i)
  have ha : MisraE0.apex s ∈ copy t i ⁻¹' O := by
    simpa only [mem_preimage, copy_apex] using hxo
  obtain ⟨δ, hδ⟩ := hV.2 s ha
  obtain ⟨α, hα⟩ := exists_gt δ
  obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
  let z := MisraE0.cell s α β
  have hz : IsClopen ({z} : Set MisraE0) :=
    ⟨isClosed_singleton, MisraE0.isOpen_singleton_cell s α β⟩
  have hn : ∀ b, MisraE0.apex b ∉ ({z} : Set MisraE0) := by simp [z]
  let P := singlePatch t i {z} hn
  refine ⟨P.set, (isClopen_singlePatch t i hz hn).isOpen,
    ⟨copy t i z, hβ, ?_⟩, ?_⟩
  · simp [P, singlePatch]
  · apply Patch.disjoint
    · exact disjoint_bot_left
    · intro j
      by_cases hj : j = i
      · subst j
        change Disjoint (if i = i then {z} else ∅) (⋃ b, ⋃ (_ : t i b ∈ U), MisraE0.apexNhd b ⊥)
        simp only [ite_true, disjoint_singleton_left, mem_iUnion, not_exists]
        intro b hb
        have hsb : s ≠ b := by
          intro heq
          exact hx (heq ▸ hb)
        simp [z, MisraE0.apexNhd, hsb]
      · simp [P, singlePatch, hj]

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Each non-apex point in a designated copy is an endpoint at the next stage. -/
theorem exists_attachment_endpoint (e : OmegaOne → OmegaOne) (n : ℕ)
    (i : (layer e n).Copies) (y : MisraE0) (hy : ∀ s, y ≠ MisraE0.apex s) :
    ∃ j, attachment e (layer e n) j false = (layer e n).copyMap i y := by
  cases y with
  | apex s => exact False.elim (hy s rfl)
  | row α => exact ⟨(i, none, true, α), rfl⟩
  | cell s α β => exact ⟨(i, some (s, α), true, β), rfl⟩

variable (e : OmegaOne → OmegaOne)

/-- Tail control after a fixed stage preserves disjointness from a later open extension. -/
theorem disjoint_limitSet_of_tail_bound (n : ℕ) {V : Set (Limit e)}
    (hb : ∀ k, n ≤ k → toLimit e (k + 1) ⁻¹' V ⊆
      (tailPatch (attachment e (layer e k)) (toLimit e k ⁻¹' V) ⊥).set)
    {W : Set (Stage e n)} (hd : Disjoint W (toLimit e n ⁻¹' V)) :
    Disjoint (limitSet e n W) V := by
  have hlate {k : ℕ} (h : n ≤ k) : Disjoint (forward e h W) (toLimit e k ⁻¹' V) := by
    induction k, h using Nat.le_induction with
    | base => simpa only [forward_self] using hd
    | succ k h ih =>
      rw [forward_succ e h]
      exact (disjoint_tailPatch (attachment e (layer e k)) ih ⊥ ⊥).mono_right (hb k h)
  apply disjoint_left.2
  intro z hz hv
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit e m x = z at hx
  let k := max n m
  let y := advance e (Nat.le_max_right n m) x
  have hy : toLimit e k y = z := (toLimit_advance e _ x).trans hx
  have hyw : y ∈ forward e (Nat.le_max_left n m) W := by
    have hmem : y ∈ toLimit e k ⁻¹' limitSet e n W := by simpa only [mem_preimage, hy] using hz
    simpa only [preimage_limitSet, thread, k, dite_eq_left (Nat.le_max_left n m)] using hmem
  exact disjoint_left.1 (hlate (Nat.le_max_left n m)) hyw (by
    change toLimit e k y ∈ V
    rwa [hy])


/-- A limit point is either old at a fixed stage or is born in a later designated copy. -/
theorem old_or_later_birth (n : ℕ) (z : Limit e) :
    (∃ x : Stage e n, toLimit e n x = z) ∨
      ∃ k, n < k ∧ ∃ i : (layer e k).Copies, ∃ y : MisraE0,
        (∀ s, y ≠ MisraE0.apex s) ∧ toLimit e k ((layer e k).copyMap i y) = z := by
  obtain ⟨⟨m, x⟩, rfl⟩ := Quot.exists_rep z
  change (∃ a : Stage e n, toLimit e n a = toLimit e m x) ∨ _
  induction m with
  | zero =>
    exact Or.inl ⟨advance e (Nat.zero_le n) x, toLimit_advance e _ x⟩
  | succ m ih =>
    by_cases h : m + 1 ≤ n
    · exact Or.inl ⟨advance e h x, toLimit_advance e h x⟩
    · rcases base_or_new (attachment e (layer e m)) x with ⟨a, rfl⟩ | ⟨i, y, hy, rfl⟩
      · rcases ih a with ⟨b, hb⟩ | ⟨k, hk, i, y, hy, he⟩
        · exact Or.inl ⟨b, hb.trans (toLimit_step e m a)⟩
        · exact Or.inr ⟨k, hk, i, y, hy, he.trans (toLimit_step e m a)⟩
      · exact Or.inr ⟨m + 1, Nat.lt_of_not_ge h, i, y, hy, rfl⟩

/-- Tail-bounded extensions create no extra closure points on their starting stage. -/
theorem preimage_closure_subset_of_tail_bound (n : ℕ) {V : Set (Limit e)}
    (hb : ∀ k, n ≤ k → toLimit e (k + 1) ⁻¹' V ⊆
      (tailPatch (attachment e (layer e k)) (toLimit e k ⁻¹' V) ⊥).set) :
    toLimit e n ⁻¹' closure V ⊆ closure (toLimit e n ⁻¹' V) := by
  intro x hx
  by_contra hn
  let W : Set (Stage e n) := (closure (toLimit e n ⁻¹' V))ᶜ
  have hW : IsOpen W := isClosed_closure.isOpen_compl
  have hd : Disjoint W (toLimit e n ⁻¹' V) :=
    disjoint_left.2 (fun _ hw hv ↦ hw (subset_closure hv))
  have hdL := disjoint_limitSet_of_tail_bound e n hb hd
  have hxW : toLimit e n x ∈ limitSet e n W := by
    change x ∈ toLimit e n ⁻¹' limitSet e n W
    exact (preimage_limitSet_self e n W).symm ▸ hn
  exact disjoint_left.1 (hdL.closure_right (isOpen_limitSet e n hW)) hxW hx

/-- A regular-open initial trace makes a tail-bounded open limit extension regular open. -/
theorem isRegularOpen_of_tail_bound {V : Set (Limit e)} (hV : IsOpen V) (n : ℕ)
    (hr : IsRegularOpen (toLimit e n ⁻¹' V))
    (hb : ∀ k, n ≤ k → toLimit e (k + 1) ⁻¹' V ⊆
      (tailPatch (attachment e (layer e k)) (toLimit e k ⁻¹' V) ⊥).set) :
    IsRegularOpen V := by
  apply le_antisymm
  · intro z hz
    by_contra hzV
    rcases old_or_later_birth e n z with ⟨x, rfl⟩ | ⟨k, hk, i, y, hy, rfl⟩
    · have hsub : toLimit e n ⁻¹' interior (closure V) ⊆
          interior (closure (toLimit e n ⁻¹' V)) :=
        interior_maximal
          ((preimage_mono interior_subset).trans (preimage_closure_subset_of_tail_bound e n hb))
          (isOpen_interior.preimage (continuous_toLimit e n))
      have hx := hsub hz
      rw [hr] at hx
      exact hzV hx
    · let a := (layer e k).copyMap i y
      obtain ⟨j, hj⟩ := exists_attachment_endpoint e k i y hy
      let O := toLimit e (k + 1) ⁻¹' interior (closure V)
      have hO : IsOpen O := isOpen_interior.preimage (continuous_toLimit e (k + 1))
      have hao : base (attachment e (layer e k)) (attachment e (layer e k) j false) ∈ O := by
        change toLimit e (k + 1) (step e k (attachment e (layer e k) j false)) ∈
          interior (closure V)
        rw [← toLimit_step, hj]
        exact hz
      have han : attachment e (layer e k) j false ∉ toLimit e k ⁻¹' V := by
        rw [hj]
        exact hzV
      obtain ⟨W, hW, ⟨b, hbO, hbW⟩, hd⟩ :=
        exists_open_disjoint_tailPatch_at_endpoint (attachment e (layer e k)) j false han hO hao
      have hd' : Disjoint W (toLimit e (k + 1) ⁻¹' V) := hd.mono_right (hb k hk.le)
      have he := disjoint_limitSet_of_tail_bound e (k + 1)
        (fun l hl ↦ hb l (hk.le.trans ((Nat.le_succ k).trans hl))) hd'
      have hbL : toLimit e (k + 1) b ∈ limitSet e (k + 1) W := by
        change b ∈ toLimit e (k + 1) ⁻¹' limitSet e (k + 1) W
        exact (preimage_limitSet_self e (k + 1) W).symm ▸ hbW
      exact disjoint_left.1 (he.closure_right (isOpen_limitSet e _ hW)) hbL
        (interior_subset hbO)
  · exact hV.subset_interior_closure

end TopologyByExample.MisraSparse
end

/-! ## Clipped regular-open extensions in the sparse Misra limit -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

variable (e : OmegaOne → OmegaOne)

/-- Extend a chosen trace by tail patches clipped to a prescribed limit subset. -/
noncomputable def clippedForward (O : Set (Limit e)) {n m : ℕ} (U : Set (Stage e n))
    (h : n ≤ m) : Set (Stage e m) :=
  Nat.leRecOn h (fun {k} V ↦
    (tailPatch (attachment e (layer e k)) V ⊥).set ∩ toLimit e (k + 1) ⁻¹' O) U

@[simp] theorem clippedForward_self (O : Set (Limit e)) (n : ℕ) (U : Set (Stage e n)) :
    clippedForward e O U (le_refl n) = U := Nat.leRecOn_self _

/-- Each later clipped trace intersects a tail patch with the prescribed trace. -/
theorem clippedForward_succ (O : Set (Limit e)) {n m : ℕ} (U : Set (Stage e n)) (h : n ≤ m) :
    clippedForward e O U (h.trans (Nat.le_succ m)) =
      (tailPatch (attachment e (layer e m)) (clippedForward e O U h) ⊥).set ∩
        toLimit e (m + 1) ⁻¹' O := Nat.leRecOn_succ h _

/-- Every clipped trace stays in the prescribed subset when the starting trace does. -/
theorem clippedForward_subset (O : Set (Limit e)) {n m : ℕ} {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) (h : n ≤ m) :
    clippedForward e O U h ⊆ toLimit e m ⁻¹' O := by
  induction m, h using Nat.le_induction with
  | base => simpa only [clippedForward_self] using hU
  | succ m h _ => rw [clippedForward_succ e O U h]; exact inter_subset_right

/-- Clipping open traces preserves openness. -/
theorem isOpen_clippedForward {O : Set (Limit e)} (hO : IsOpen O) {n m : ℕ}
    {U : Set (Stage e n)} (hU : IsOpen U) (h : n ≤ m) :
    IsOpen (clippedForward e O U h) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [clippedForward_self] using hU
  | succ m h ih =>
    rw [clippedForward_succ e O U h]
    exact (isOpen_tailPatch (attachment e (layer e m)) ih ⊥).inter
      (hO.preimage (continuous_toLimit e (m + 1)))

/-- Clipping does not alter the preceding trace. -/
theorem preimage_clippedForward_succ (O : Set (Limit e)) {n m : ℕ}
    {U : Set (Stage e n)} (hU : U ⊆ toLimit e n ⁻¹' O) (h : n ≤ m) :
    step e m ⁻¹' clippedForward e O U (h.trans (Nat.le_succ m)) =
      clippedForward e O U h := by
  rw [clippedForward_succ e O U h]
  ext x
  change (x ∈ clippedForward e O U h ∧ toLimit e (m + 1) (step e m x) ∈ O) ↔ _
  rw [← toLimit_step]
  exact ⟨And.left, fun hx ↦ ⟨hx, clippedForward_subset e O hU h hx⟩⟩

/-- Use clipped traces later and inverse bonding images earlier. -/
noncomputable def clippedThread (O : Set (Limit e)) (n : ℕ) (U : Set (Stage e n))
    (k : ℕ) : Set (Stage e k) :=
  if h : n ≤ k then clippedForward e O U h
  else advance e (Nat.le_of_lt (Nat.lt_of_not_ge h)) ⁻¹' U

/-- The clipped traces agree along each bonding map. -/
theorem clippedThread_compatible (O : Set (Limit e)) (n : ℕ) {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) (k : ℕ) :
    step e k ⁻¹' clippedThread e O n U (k + 1) = clippedThread e O n U k := by
  by_cases h : n ≤ k
  · rw [clippedThread, dite_eq_left (h.trans (Nat.le_succ k)),
      clippedThread, dite_eq_left h, preimage_clippedForward_succ e O hU h]
  · by_cases h' : n ≤ k + 1
    · have heq : n = k + 1 := by omega
      subst n
      rw [clippedThread, dite_eq_left (le_refl (k + 1)), clippedForward_self,
        clippedThread, dite_eq_right h]
      congr 1
      funext x
      exact ((advance_succ e (le_refl k) x).trans
        (congrArg (step e k) (advance_self e k x))).symm
    · rw [clippedThread, dite_eq_right h', clippedThread, dite_eq_right h]
      ext x
      exact Iff.of_eq (congrArg (fun y ↦ y ∈ U) (advance_succ_left e (by omega) x))

/-- Descend the clipped traces to a subset of the limit. -/
noncomputable def clippedSet (O : Set (Limit e)) (n : ℕ) {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) : Set (Limit e) :=
  Set.ofPred <| Quot.lift (fun p : Σ k, Stage e k ↦ p.2 ∈ clippedThread e O n U p.1) (by
    intro a b h
    cases h with
    | step k x =>
      exact congrArg (fun V : Set (Stage e k) ↦ x ∈ V)
        (clippedThread_compatible e O n hU k).symm)

/-- The trace of the clipped subset is its thread member. -/
@[simp] theorem preimage_clippedSet (O : Set (Limit e)) (n k : ℕ) {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) :
    toLimit e k ⁻¹' clippedSet e O n hU = clippedThread e O n U k := rfl

/-- The starting trace is retained exactly. -/
theorem preimage_clippedSet_self (O : Set (Limit e)) (n : ℕ) {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) : toLimit e n ⁻¹' clippedSet e O n hU = U := by
  simp [clippedThread]

/-- The clipped subset refines the prescribed limit subset. -/
theorem clippedSet_subset (O : Set (Limit e)) (n : ℕ) {U : Set (Stage e n)}
    (hU : U ⊆ toLimit e n ⁻¹' O) : clippedSet e O n hU ⊆ O := by
  intro z
  induction z using Quot.inductionOn with
  | h p =>
    change p.2 ∈ clippedThread e O n U p.1 → toLimit e p.1 p.2 ∈ O
    unfold clippedThread
    split_ifs with h
    · intro hx
      exact clippedForward_subset e O hU h hx
    · intro hx
      have hy := hU hx
      change toLimit e n (advance e _ p.2) ∈ O at hy
      rwa [toLimit_advance] at hy

/-- Clipped extensions of open traces inside open subsets are open. -/
theorem isOpen_clippedSet {O : Set (Limit e)} (hO : IsOpen O) (n : ℕ)
    {U : Set (Stage e n)} (ho : IsOpen U) (hU : U ⊆ toLimit e n ⁻¹' O) :
    IsOpen (clippedSet e O n hU) := by
  apply (isQuotientMap_quot_mk (r := Rel e)).isOpen_preimage.mp
  apply isOpen_sigma_iff.2
  intro k
  change IsOpen (clippedThread e O n U k)
  unfold clippedThread
  split_ifs with h
  · exact isOpen_clippedForward e hO ho h
  · exact ho.preimage (continuous_advance e _)

/-- A regular-open starting trace yields a regular-open clipped extension. -/
theorem isRegularOpen_clippedSet {O : Set (Limit e)} (hO : IsOpen O) (n : ℕ)
    {U : Set (Stage e n)} (hr : IsRegularOpen U) (hU : U ⊆ toLimit e n ⁻¹' O) :
    IsRegularOpen (clippedSet e O n hU) := by
  apply isRegularOpen_of_tail_bound e (isOpen_clippedSet e hO n hr.isOpen hU) n
  · rw [preimage_clippedSet_self]
    exact hr
  · intro k h
    simp only [preimage_clippedSet, clippedThread]
    rw [dite_eq_left (h.trans (Nat.le_succ k)), dite_eq_left h, clippedForward_succ e O U h]
    exact inter_subset_left

/-- A genuinely new point has a clopen neighbourhood inside any prescribed open set. -/
theorem exists_clopen_refinement_new {X ι : Type*} [TopologicalSpace X]
    (t : ι → Bool → X) (i : ι) {x : MisraE0} (hx : ∀ s, x ≠ MisraE0.apex s)
    {O : Set (Space t)} (hO : IsOpen O) (hxO : copy t i x ∈ O) :
    ∃ W : Set (Space t), IsClopen W ∧ copy t i x ∈ W ∧ W ⊆ O := by
  classical
  let F : Set MisraE0 := {MisraE0.apex false, MisraE0.apex true}
  have hF : IsClosed F := ((finite_singleton (MisraE0.apex true)).insert _).isClosed
  have hxF : x ∈ Fᶜ := by simp [F, hx false, hx true]
  obtain ⟨U, hU, hxU, hsub⟩ := MisraE0.exists_isClopen_subset_of_ne_apex hx
    ((hO.preimage (continuous_copy t i)).inter hF.isOpen_compl) ⟨hxO, hxF⟩
  have ha : ∀ s, MisraE0.apex s ∉ U := by
    intro s hs
    exact (hsub hs).2 (by cases s <;> simp [F])
  refine ⟨(singlePatch t i U ha).set, isClopen_singlePatch t i hU ha, ?_, ?_⟩
  · simpa [singlePatch] using hxU
  · intro z
    induction z using Quot.inductionOn with
    | h z =>
      cases z with
      | inl a => exact False.elim
      | inr p =>
        rcases p with ⟨j, y⟩
        intro hz
        change y ∈ (singlePatch t i U ha).fresh j at hz
        by_cases hj : j = i
        · subst j
          have hy : y ∈ U := by simpa [singlePatch] using hz
          exact (hsub hy).1
        · simp [singlePatch, hj] at hz

/-- Every open neighbourhood in the sparse limit contains a regular-open neighbourhood. -/
theorem exists_regularOpen_neighbourhood {O : Set (Limit e)} (hO : IsOpen O)
    {z : Limit e} (hz : z ∈ O) :
    ∃ V : Set (Limit e), IsRegularOpen V ∧ z ∈ V ∧ V ⊆ O := by
  have hlift (n : ℕ) {U : Set (Stage e n)} (hr : IsRegularOpen U)
      (hsub : U ⊆ toLimit e n ⁻¹' O) {x : Stage e n} (hx : x ∈ U)
      (he : toLimit e n x = z) :
      ∃ V : Set (Limit e), IsRegularOpen V ∧ z ∈ V ∧ V ⊆ O := by
    refine ⟨clippedSet e O n hsub, isRegularOpen_clippedSet e hO n hr hsub, ?_,
      clippedSet_subset e O n hsub⟩
    rw [← he]
    change x ∈ toLimit e n ⁻¹' clippedSet e O n hsub
    exact (preimage_clippedSet_self e O n hsub).symm ▸ hx
  rcases old_or_later_birth e 0 z with ⟨x, rfl⟩ | ⟨k, hk, i, y, hy, rfl⟩
  · have hb := (inferInstance : SemiregularSpace MisraE0).isTopologicalBasis
    obtain ⟨U, hU, hx, hsub⟩ := hb.exists_subset_of_mem_open hz
      (hO.preimage (continuous_toLimit e 0))
    exact hlift 0 hU hsub hx rfl
  · cases k with
    | zero => omega
    | succ k =>
      obtain ⟨U, hU, hx, hsub⟩ := exists_clopen_refinement_new
        (attachment e (layer e k)) i hy (hO.preimage (continuous_toLimit e (k + 1))) hz
      exact hlift (k + 1) (TopologyByExample.IsClopen.isRegularOpen hU) hsub hx rfl

/-- The sparse limit has a base of regular-open subsets. -/
instance : SemiregularSpace (Limit e) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_⟩
  intro z O hz hO
  obtain ⟨V, hV, hzV, hsub⟩ := exists_regularOpen_neighbourhood e hO hz
  exact ⟨V, hV, hzV, hsub⟩

end TopologyByExample.MisraSparse
end

/-! ## Total disconnectedness of finite sparse stages -/

section
open Set Topology
namespace TopologyByExample.MisraAttachment

/-- Attaching copies of E₀ preserves total disconnectedness of the old space. -/
instance {X ι : Type*} [TopologicalSpace X] [TotallyDisconnectedSpace X]
    (t : ι → Bool → X) : TotallyDisconnectedSpace (Space t) := by
  constructor
  intro C _ hC
  by_cases hsub : C ⊆ range (base t)
  · exact ((isEmbedding_base t).isTotallyDisconnected_range.2 inferInstance) C hsub hC
  · obtain ⟨x, hxC, hx⟩ := not_subset.1 hsub
    rcases base_or_new t x with ⟨a, rfl⟩ | ⟨i, y, hy, rfl⟩
    · exact False.elim (hx ⟨a, rfl⟩)
    · have heq (z : Space t) (hzC : z ∈ C) : copy t i y = z := by
        by_contra hne
        obtain ⟨W, hW, hyW, hzW⟩ := exists_clopen_separator_new t i hy hne
        rcases hC.subset_or_subset hW.isOpen hW.isClosed.isOpen_compl
          disjoint_compl_right (by simp) with h | h
        · exact hzW (h hzC)
        · exact h hxC hyW
      exact fun a ha b hb ↦ (heq a ha).symm.trans (heq b hb)

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraSparse

/-- Every finite sparse stage is totally disconnected. -/
instance (e : OmegaOne → OmegaOne) (n : ℕ) : TotallyDisconnectedSpace (Stage e n) := by
  induction n with
  | zero => exact inferInstanceAs (TotallyDisconnectedSpace MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs
      (TotallyDisconnectedSpace (MisraAttachment.Space (attachment e (layer e n))))

end TopologyByExample.MisraSparse
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.MisraPart05
section _Consolidated_002

/-!
# Misra's spaces and related constructions (part 5)

Consolidated module combining the following components:
- `MisraSparseStageMaps`: Extending a continuous section from any finite sparse stage
- `MisraSparseDisconnectedness`: Total disconnectedness of the sparse Misra limit
- `MisraEnumeratedLimit`: Properties of the sparse limit with the countable-limit enumeration

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Extending a continuous section from any finite sparse stage -/

section
open Set Topology
namespace TopologyByExample.MisraSparse

variable {Y : Type*} [TopologicalSpace Y] (e : OmegaOne → OmegaOne)

/-- Extend a section from any stage through a finite number of later attachments. -/
noncomputable def futureSection {n m : ℕ} (h : n ≤ m)
    (f : MapSection Y e (layer e n)) : MapSection Y e (layer e m) :=
  Nat.leRecOn h (fun {_k} g ↦ g.next) f

@[simp] theorem futureSection_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    futureSection e (le_refl n) f = f := Nat.leRecOn_self _

/-- One additional step takes the constant extension over each new copy. -/
theorem futureSection_succ {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n)) :
    futureSection e (h.trans (Nat.le_succ m)) f = (futureSection e h f).next :=
  Nat.leRecOn_succ h _

/-- Values on old points are retained by the extended section. -/
theorem futureSection_step {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n))
    (x : Stage e m) :
    (futureSection e (h.trans (Nat.le_succ m)) f).value (step e m x) =
      (futureSection e h f).value x := by
  rw [futureSection_succ e h]
  rfl

/-- Later sections and earlier pullbacks give a function at every stage. -/
noncomputable def sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Stage e k → Y :=
  if h : n ≤ k then (futureSection e h f).value
  else f.value ∘ advance e (Nat.le_of_lt (Nat.lt_of_not_ge h))

/-- The section thread retains its starting function. -/
@[simp] theorem sectionThread_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    sectionThread e n f n = f.value := by simp [sectionThread]

/-- The stage functions agree along every bonding map. -/
theorem sectionThread_step (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ)
    (x : Stage e k) :
    sectionThread e n f (k + 1) (step e k x) = sectionThread e n f k x := by
  by_cases h : n ≤ k
  · rw [sectionThread, dite_eq_left (h.trans (Nat.le_succ k)),
      sectionThread, dite_eq_left h, futureSection_step e h]
  · by_cases h' : n ≤ k + 1
    · have he : n = k + 1 := by omega
      subst n
      rw [sectionThread_self, sectionThread, dite_eq_right h]
      change f.value (step e k x) = f.value (advance e _ x)
      congr 1
      exact ((advance_succ e (le_refl k) x).trans
        (congrArg (step e k) (advance_self e k x))).symm
    · rw [sectionThread, dite_eq_right h', sectionThread, dite_eq_right h]
      exact congrArg f.value (advance_succ_left e (by omega) x)

/-- Each stage function of a section thread is continuous. -/
theorem continuous_sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Continuous (sectionThread e n f k) := by
  unfold sectionThread
  split_ifs with h
  · exact (futureSection e h f).continuous_value
  · exact f.continuous_value.comp (continuous_advance e _)

/-- Descend a section starting at an arbitrary finite stage to the whole sparse limit. -/
noncomputable def stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) : Limit e → Y :=
  Quot.lift (fun p : Σ k, Stage e k ↦ sectionThread e n f p.1 p.2) (by
    intro a b h
    cases h with
    | step k x => exact (sectionThread_step e n f k x).symm)

/-- The descended map is continuous. -/
theorem continuous_stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) :
    Continuous (stageLimitMap e n f) := by
  apply continuous_quot_lift
  exact continuous_sigma (continuous_sectionThread e n f)

/-- The descended map has the prescribed value on its starting stage. -/
theorem stageLimitMap_toLimit_self (n : ℕ) (f : MapSection Y e (layer e n)) (x : Stage e n) :
    stageLimitMap e n f (toLimit e n x) = f.value x := by
  change sectionThread e n f n x = f.value x
  rw [sectionThread_self]

end TopologyByExample.MisraSparse
end

/-! ## Total disconnectedness of the sparse Misra limit -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- A new non-apex point is separated from the whole preceding stage by a continuous Boolean map. -/
theorem exists_new_separating_map (e : OmegaOne → OmegaOne) (he : Function.Injective e)
    (n : ℕ) (i : (layer e (n + 1)).Copies) (y : MisraE0)
    (hy : ∀ s, y ≠ MisraE0.apex s) :
    ∃ g : Limit e → Bool, Continuous g ∧
      g (toLimit e (n + 1) ((layer e (n + 1)).copyMap i y)) = true ∧
      ∀ x : Stage e n, g (toLimit e n x) = false := by
  classical
  obtain ⟨U, hU, hyU, ha, hpair⟩ := exists_invariant_neighbourhood e he y hy
  let t := attachment e (layer e n)
  let P := singlePatch t i U ha
  have hP : IsClopen P.set := isClopen_singlePatch t i hU ha
  let f : MapSection Bool e (layer e (n + 1)) := {
    value := P.set.boolIndicator
    continuous_value := (continuous_boolIndicator_iff_isClopen P.set).2 hP
    agrees := by
      intro j
      change P.set.boolIndicator (copy t j.1 (printedTargets e j.2 false)) =
        P.set.boolIndicator (copy t j.1 (printedTargets e j.2 true))
      change (if printedTargets e j.2 false ∈ P.fresh j.1 then true else false) =
        (if printedTargets e j.2 true ∈ P.fresh j.1 then true else false)
      change (if printedTargets e j.2 false ∈
          (if (j.1 : (layer e n).Copies × Edge) = i then U else ∅) then true else false) =
        (if printedTargets e j.2 true ∈
          (if (j.1 : (layer e n).Copies × Edge) = i then U else ∅) then true else false)
      by_cases hj : (j.1 : (layer e n).Copies × Edge) = i
      · simp only [hj, ite_true, hpair j.2]
      · simp only [hj, ite_false, notMem_empty] }
  refine ⟨stageLimitMap e (n + 1) f, continuous_stageLimitMap e (n + 1) f, ?_, ?_⟩
  · rw [stageLimitMap_toLimit_self]
    change P.set.boolIndicator (copy t i y) = true
    apply (P.set.mem_iff_boolIndicator _).1
    change y ∈ (if (i : (layer e n).Copies × Edge) = i then U else ∅)
    simpa only [ite_true] using hyU
  · intro x
    rw [toLimit_step e n x, stageLimitMap_toLimit_self]
    change P.set.boolIndicator (base t x) = false
    apply (P.set.notMem_iff_boolIndicator _).1
    exact notMem_empty x

/-- A preconnected subset meeting a finite stage cannot contain points born later. -/
theorem isPreconnected_subset_stage (e : OmegaOne → OmegaOne) (he : Function.Injective e)
    {C : Set (Limit e)} (hC : IsPreconnected C) (n : ℕ) (x : Stage e n)
    (hx : toLimit e n x ∈ C) : C ⊆ range (toLimit e n) := by
  intro z hz
  rcases old_or_later_birth e n z with ⟨a, rfl⟩ | ⟨k, hk, i, y, hy, rfl⟩
  · exact mem_range_self _
  · cases k with
    | zero => omega
    | succ k =>
      obtain ⟨g, hg, hnew, hold⟩ := exists_new_separating_map e he k i y hy
      have hnx : n ≤ k := by omega
      have hfalse : g (toLimit e n x) = false := by
        rw [← toLimit_advance e hnx x]
        exact hold _
      have hconst := (hC.image g hg.continuousOn).subsingleton
        ⟨toLimit e n x, hx, rfl⟩
        ⟨toLimit e (k + 1) ((layer e (k + 1)).copyMap i y), hz, rfl⟩
      rw [hfalse, hnew] at hconst
      cases hconst

/-- Sparse limits with injective enumeration parameter are totally disconnected. -/
theorem totallyDisconnectedSpace (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    TotallyDisconnectedSpace (Limit e) := by
  constructor
  intro C _ hC
  rcases C.eq_empty_or_nonempty with h | ⟨z, hz⟩
  · subst C
    exact subsingleton_empty
  · obtain ⟨⟨n, x⟩, rfl⟩ := Quot.exists_rep z
    have hsub := isPreconnected_subset_stage e he hC n x hz
    exact ((isEmbedding_toLimit e n).isTotallyDisconnected_range.2 inferInstance) C hsub hC

end TopologyByExample.MisraSparse
end

/-! ## Properties of the sparse limit with the countable-limit enumeration -/

section
open Set Cardinal Topology

namespace TopologyByExample.MisraSparse.EnumeratedLimit

instance : TotallyDisconnectedSpace EnumeratedLimit :=
  MisraSparse.totallyDisconnectedSpace limitEnumeration injective_limitEnumeration

instance : Nonempty EnumeratedLimit := ⟨toLimit limitEnumeration 0 (MisraE0.apex false)⟩

/-- The enumerated sparse limit has cardinality aleph one. -/
theorem cardinality : #EnumeratedLimit = aleph 1 := cardinality_limit limitEnumeration

/-- The enumerated sparse limit is not Urysohn. -/
theorem not_t25Space : ¬T25Space EnumeratedLimit :=
  MisraSparse.not_t25Space limitEnumeration

/-- The enumerated sparse limit is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyParacompactSpace limitEnumeration

/-- The enumerated sparse limit is not countably compact. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyCompactSpace limitEnumeration

/-- The enumerated sparse limit fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  MisraSparse.not_countableChainCondition limitEnumeration

/-- The enumerated sparse limit is meagre. -/
theorem isMeagre_univ : IsMeagre (univ : Set EnumeratedLimit) :=
  MisraSparse.isMeagre_univ limitEnumeration

/-- The enumerated sparse limit is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace EnumeratedLimit :=
  MisraSparse.not_pseudocompactSpace limitEnumeration injective_limitEnumeration

/-- The enumerated sparse limit is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace EnumeratedLimit := not_connectedSpace_enumerated

/-- The enumerated sparse limit is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace EnumeratedLimit :=
  MisraSparse.not_locallyConnectedSpace limitEnumeration

/-- Each finite stage is a closed subspace of the concrete limit. -/
theorem closed_stage (n : ℕ) : IsClosedEmbedding (toLimit limitEnumeration n) :=
  isClosedEmbedding_toLimit limitEnumeration n

/-- Every finite stage image is nowhere dense in the concrete limit. -/
theorem nowhere_dense_stage (n : ℕ) : IsNowhereDense (range (toLimit limitEnumeration n)) :=
  isNowhereDense_range_toLimit limitEnumeration n

/-- A continuous real function on the concrete limit takes every natural-number value. -/
theorem unbounded_map : ∃ g : EnumeratedLimit → ℝ, Continuous g ∧ ∀ n : ℕ, ∃ x, g x = n :=
  exists_unbounded_map limitEnumeration injective_limitEnumeration

/-- Every open neighbourhood in the concrete limit contains a regular-open neighbourhood. -/
theorem regularOpen_neighbourhood {O : Set EnumeratedLimit} (hO : IsOpen O)
    {z : EnumeratedLimit} (hz : z ∈ O) :
    ∃ V : Set EnumeratedLimit, IsRegularOpen V ∧ z ∈ V ∧ V ⊆ O :=
  exists_regularOpen_neighbourhood limitEnumeration hO hz

/-- A preconnected subset meeting a finite stage lies entirely in that stage. -/
theorem preconnected_subset_stage {C : Set EnumeratedLimit} (hC : IsPreconnected C)
    (n : ℕ) (x : Stage limitEnumeration n) (hx : toLimit limitEnumeration n x ∈ C) :
    C ⊆ range (toLimit limitEnumeration n) :=
  isPreconnected_subset_stage limitEnumeration injective_limitEnumeration hC n x hx

end TopologyByExample.MisraSparse.EnumeratedLimit
end

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.NaturalsContinuumPower
section _Consolidated_003

/-!
# The continuum power of the discrete natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample

/-- The product of continuum many copies of the discrete natural numbers. -/
abbrev NaturalsContinuumPower := unitInterval → ℕ

namespace NaturalsContinuumPower

/-- Quantize a continuous real-valued function at every coordinate. -/
noncomputable def quantize (f : C(unitInterval, ℝ)) : NaturalsContinuumPower :=
  fun i ↦ ⌊f i⌋₊

/-- Quantizations of a countable dense sequence of continuous maps are dense in the power. -/
theorem denseRange_quantized :
    DenseRange (fun n : ℕ ↦ quantize (denseSeq C(unitInterval, ℝ) n)) := by
  apply dense_iff_inter_open.2
  intro U hU ⟨x, hx⟩
  obtain ⟨I, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  let : Finite (I : Set unitInterval) := I.finite_toSet.to_subtype
  let f : C((I : Set unitInterval), ℝ) :=
    ⟨fun i ↦ (x i : ℝ) + 1 / 2, continuous_of_discreteTopology⟩
  obtain ⟨g, hg⟩ := f.exists_restrict_eq I.finite_toSet.isClosed
  let V : Set C(unitInterval, ℝ) := ⋂ i ∈ I, {h | (x i : ℝ) < h i ∧ h i < (x i : ℝ) + 1}
  have hV : IsOpen V := by
    apply isOpen_biInter_finset
    intro i _
    have he : Continuous (fun h : C(unitInterval, ℝ) ↦ h i) := continuous_eval_const i
    exact (isOpen_lt continuous_const he).inter (isOpen_lt he continuous_const)
  have hgV : g ∈ V := by
    simp only [V, mem_iInter, mem_ofPred_eq]
    intro i hi
    have he := congrArg (fun h : C((I : Set unitInterval), ℝ) ↦ h ⟨i, hi⟩) hg
    change g i = (x i : ℝ) + 1 / 2 at he
    constructor <;> linarith
  obtain ⟨n, hn⟩ := (denseRange_denseSeq C(unitInterval, ℝ)).exists_mem_open hV ⟨g, hgV⟩
  refine ⟨_, hAU ?_, ⟨n, rfl⟩⟩
  intro i hi
  have hni := mem_iInter.1 (mem_iInter.1 hn i) hi
  have he : quantize (denseSeq C(unitInterval, ℝ) n) i = x i := by
    apply (Nat.floor_eq_iff (le_trans (Nat.cast_nonneg _) hni.1.le)).2
    exact ⟨hni.1.le, hni.2⟩
  simpa only [he] using (hA i hi).2

/-- The continuum power of the naturals is separable. -/
theorem separableSpace : SeparableSpace NaturalsContinuumPower :=
  denseRange_quantized.separableSpace continuous_of_discreteTopology

/-- A point is encoded by zero at its own coordinate and reciprocal distances elsewhere. -/
noncomputable def distanceCode (a : unitInterval) : NaturalsContinuumPower :=
  fun t ↦ if a = t then 0 else ⌈1 / dist a t⌉₊ + 1

/-- Only the coordinate equal to the parameter has code zero. -/
theorem distanceCode_eq_zero_iff (a t : unitInterval) : distanceCode a t = 0 ↔ a = t := by
  classical
  simp [distanceCode]

/-- The reciprocal-distance coding is injective. -/
theorem distanceCode_injective : Function.Injective distanceCode := by
  intro a b h
  have he := congrFun h b
  apply (distanceCode_eq_zero_iff a b).mp
  simpa [distanceCode] using he

/-- Near a coordinate, a code cannot equal a fixed positive integer. -/
theorem distanceCode_ne_of_close {a t : unitInterval} {k : ℕ} (hk : 0 < k)
    (hclose : dist a t < 1 / ((k : ℝ) + 1)) : distanceCode a t ≠ k := by
  classical
  by_cases he : a = t
  · simpa [distanceCode, he] using hk.ne
  intro h
  have hd : 0 < dist a t := dist_pos.mpr he
  have hc := Nat.le_ceil (1 / dist a t)
  have hc' := congrArg (fun n : ℕ ↦ (n : ℝ)) h
  simp only [distanceCode, ite_eq_right_iff.mpr (fun h ↦ (he h).elim), Nat.cast_add,
    Nat.cast_one] at hc'
  have hbound : 1 / dist a t ≤ (k : ℝ) := by linarith
  have hm := (div_le_iff₀ hd).mp hbound
  have hn := (lt_div_iff₀ (show (0 : ℝ) < (k : ℝ) + 1 by positivity)).mp hclose
  nlinarith

private theorem isOpen_coordinate_eq (a : unitInterval) (n : ℕ) :
    IsOpen {f : NaturalsContinuumPower | f a = n} := by
  have hc : Continuous (fun f : NaturalsContinuumPower ↦ f a) := continuous_apply a
  exact (isOpen_discrete ({n} : Set ℕ)).preimage hc

/-- The reciprocal-distance image is a discrete subset of the product. -/
theorem isDiscrete_range_distanceCode : IsDiscrete (range distanceCode) := by
  classical
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  rintro _ ⟨a, rfl⟩
  refine ⟨{f | f a = 0}, isOpen_coordinate_eq a 0, ?_⟩
  ext f
  constructor
  · rintro ⟨h, ⟨b, rfl⟩⟩
    have he := (distanceCode_eq_zero_iff b a).mp h
    exact he ▸ rfl
  · rintro rfl
    exact ⟨(distanceCode_eq_zero_iff a a).mpr rfl, mem_range_self a⟩

/-- The reciprocal-distance image is closed in the product. -/
theorem isClosed_range_distanceCode : IsClosed (range distanceCode) := by
  classical
  apply isClosed_of_closure_subset
  intro p hp
  by_cases hzero : ∃ a, p a = 0
  · obtain ⟨a, ha⟩ := hzero
    refine ⟨a, ?_⟩
    funext i
    let U : Set NaturalsContinuumPower := {f | f a = 0} ∩ {f | f i = p i}
    have hU : IsOpen U :=
      (isOpen_coordinate_eq a 0).inter
        (isOpen_coordinate_eq i (p i))
    obtain ⟨f, hfU, ⟨b, rfl⟩⟩ := mem_closure_iff.1 hp U hU ⟨ha, rfl⟩
    have he := (distanceCode_eq_zero_iff b a).mp hfU.1
    have hh : distanceCode b i = p i := hfU.2
    simpa only [he] using hh
  · have hk (a : unitInterval) : 0 < p a := Nat.pos_of_ne_zero (not_exists.mp hzero a)
    let U (a : unitInterval) := Metric.ball a (1 / ((p a : ℝ) + 1))
    have hcover : (univ : Set unitInterval) ⊆ ⋃ a, U a := by
      intro a _
      exact mem_iUnion.mpr ⟨a, Metric.mem_ball_self (by positivity)⟩
    obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U
      (fun _ ↦ Metric.isOpen_ball) hcover
    let V : Set NaturalsContinuumPower := ⋂ a ∈ F, {f | f a = p a}
    have hV : IsOpen V := isOpen_biInter_finset fun a _ ↦
      isOpen_coordinate_eq a (p a)
    have hpV : p ∈ V := by simp [V]
    obtain ⟨f, hfV, ⟨a, rfl⟩⟩ := mem_closure_iff.1 hp V hV hpV
    obtain ⟨b, hb, hab⟩ := mem_iUnion₂.mp (hF (mem_univ a))
    have he := mem_iInter.1 (mem_iInter.1 hfV b) hb
    exact ((distanceCode_ne_of_close (hk b) hab) he).elim

/-- The continuum power is not normal. -/
theorem not_normalSpace : ¬NormalSpace NaturalsContinuumPower := by
  apply StoneProduct.not_normalSpace
  intro h
  have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [mk_unitInterval] at hle
  exact not_le_of_gt aleph0_lt_continuum hle

/-- The continuum power is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology NaturalsContinuumPower := by
  classical
  intro h
  let z : NaturalsContinuumPower := fun _ ↦ 0
  obtain ⟨U, hU, hB⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  have hchoose (n : ℕ) := isOpen_pi_iff.mp (hU n).2 z (hU n).1
  choose I A hA hsub using hchoose
  have hcount : (⋃ n, (I n : Set unitInterval)).Countable :=
    countable_iUnion fun n ↦ (I n).finite_toSet.countable
  have hne : (⋃ n, (I n : Set unitInterval)) ≠ Set.univ := by
    intro he
    have hc : Countable unitInterval := Set.countable_univ_iff.mp (he ▸ hcount)
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [mk_unitInterval] at hle
    exact not_le_of_gt aleph0_lt_continuum hle
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, (I n : Set unitInterval) := by
    by_contra h
    push Not at h
    exact hne (Set.eq_univ_of_forall h)
  have hV : {f : NaturalsContinuumPower | f a = 0} ∈ 𝓝 z :=
    (isOpen_coordinate_eq a 0).mem_nhds rfl
  obtain ⟨n, _, hn⟩ := hB.toHasBasis.mem_iff.mp hV
  let y : NaturalsContinuumPower := Function.update z a 1
  have hy : y ∈ U n := by
    apply hsub n
    intro i hi
    have hia : i ≠ a := by
      intro he
      exact ha (mem_iUnion.mpr ⟨n, he ▸ hi⟩)
    simpa only [y, Function.update_of_ne hia] using (hA n i hi).2
  have hbad : y a = 0 := hn hy
  simp [y] at hbad

/-- There is a closed discrete subset of cardinality continuum. -/
theorem closedDiscreteContinuum : ∃ s : Set NaturalsContinuumPower,
    IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range distanceCode, isClosed_range_distanceCode, isDiscrete_range_distanceCode, ?_⟩
  rw [← mk_unitInterval]
  exact mk_le_of_injective (f := fun a ↦ (⟨distanceCode a, mem_range_self a⟩ : range distanceCode))
    (fun a b h ↦ distanceCode_injective (congrArg Subtype.val h))

/-- The product is Hausdorff. -/
theorem t2Space : T2Space NaturalsContinuumPower := inferInstance

/-- The product is zero dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace NaturalsContinuumPower := inferInstance

/-- A nonempty open set leaves some coordinate completely unrestricted. -/
theorem exists_free_coordinate {U : Set NaturalsContinuumPower} (hU : IsOpen U)
    {x : NaturalsContinuumPower} (hx : x ∈ U) :
    ∃ a : unitInterval, ∀ n : ℕ, Function.update x a n ∈ U := by
  classical
  obtain ⟨I, A, hA, hsub⟩ := isOpen_pi_iff.mp hU x hx
  let : Infinite unitInterval := Cardinal.aleph0_le_mk_iff.mp
    (by rw [mk_unitInterval]; exact aleph0_le_continuum)
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset I
  refine ⟨a, fun n ↦ hsub ?_⟩
  intro i hi
  have hia : i ≠ a := by intro he; exact ha (he ▸ hi)
  simpa only [Function.update_of_ne hia] using (hA i hi).2

/-- The product has no isolated points. -/
theorem no_isolated_point : ¬∃ x : NaturalsContinuumPower, IsOpen ({x} : Set _) := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨a, ha⟩ := exists_free_coordinate hx (mem_singleton x)
  have h := congrFun (ha (x a + 1)) a
  simp at h

/-- The product is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace NaturalsContinuumPower := by
  classical
  intro h
  let z : NaturalsContinuumPower := fun _ ↦ 0
  obtain ⟨K, hK, hzK⟩ := exists_compact_mem_nhds z
  obtain ⟨U, hUK, hU, hzU⟩ := mem_nhds_iff.mp hzK
  obtain ⟨a, ha⟩ := exists_free_coordinate hU hzU
  have he : (fun f : NaturalsContinuumPower ↦ f a) '' K = Set.univ := by
    apply Set.eq_univ_of_forall
    intro n
    exact ⟨Function.update z a n, hUK (ha n), Function.update_self a n z⟩
  have hc := hK.image (continuous_apply a)
  rw [he] at hc
  exact Set.infinite_univ (hc.finite IsDiscrete.univ)

/-- A coordinate projection gives an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace NaturalsContinuumPower := by
  intro h
  let f : C(NaturalsContinuumPower, ℝ) :=
    ⟨fun x ↦ (x 0 : ℝ), continuous_of_discreteTopology.comp (continuous_apply 0)⟩
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have hle : (n : ℝ) ≤ b := hb ⟨fun _ ↦ n, rfl⟩
  exact hn.not_ge hle

/-- There is a convergent sequence which is not eventually constant. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace NaturalsContinuumPower := by
  classical
  intro h
  let : Infinite unitInterval := Cardinal.aleph0_le_mk_iff.mp
    (by rw [mk_unitInterval]; exact aleph0_le_continuum)
  let e : ℕ ↪ unitInterval := Infinite.natEmbedding unitInterval
  let z : NaturalsContinuumPower := fun _ ↦ 0
  let u : ℕ → NaturalsContinuumPower := fun n ↦ Function.update z (e n) 1
  have ht : Tendsto u atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    by_cases hi : ∃ k, e k = i
    · obtain ⟨k, rfl⟩ := hi
      filter_upwards [eventually_gt_atTop k] with n hn
      simp [u, Function.update_of_ne (e.injective.ne hn.ne)]
    · have hi' : ∀ n, i ≠ e n := by simpa [eq_comm] using hi
      filter_upwards [] with n
      simp [u, Function.update_of_ne (hi' n)]
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u z ht).exists
  have he := congrFun hn (e n)
  simp [u, z] at he

/-- The continuum power of the naturals has cardinality two to the continuum. -/
theorem cardinality : #NaturalsContinuumPower = 2 ^ 𝔠 := by
  change #(unitInterval → ℕ) = _
  simp only [mk_arrow, lift_uzero, mk_nat, mk_unitInterval]
  apply le_antisymm
  · calc
      ℵ₀ ^ 𝔠 ≤ 𝔠 ^ 𝔠 := power_le_power_right aleph0_le_continuum
      _ = (2 ^ ℵ₀) ^ 𝔠 := by rw [two_power_aleph0]
      _ = 2 ^ 𝔠 := by rw [← power_mul, aleph0_mul_continuum]
  · exact power_le_power_right (natCast_le_aleph0 (n := 2))

/-- Its cardinality is at most two to the continuum. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum
    NaturalsContinuumPower := by
  change #NaturalsContinuumPower ≤ 2 ^ 𝔠
  exact cardinality.le

/-- Its cardinality is not continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum NaturalsContinuumPower := by
  change ¬#NaturalsContinuumPower = 𝔠
  rw [cardinality]
  exact (cantor 𝔠).ne'

/-- Its cardinality is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum :
    ¬CardinalityLessThanContinuum NaturalsContinuumPower := by
  change ¬#NaturalsContinuumPower < 𝔠
  rw [cardinality]
  exact not_lt.mpr (cantor 𝔠).le

/-- A cylinder fixes the coordinates in a finite set. -/
def cylinder (x : NaturalsContinuumPower) (F : Finset unitInterval) :
    Set NaturalsContinuumPower := {y | ∀ i ∈ F, y i = x i}

/-- Every cylinder contains its centre. -/
theorem mem_cylinder (x : NaturalsContinuumPower) (F : Finset unitInterval) :
    x ∈ cylinder x F := fun _ _ ↦ rfl

/-- Finite coordinate cylinders are open. -/
theorem isOpen_cylinder (x : NaturalsContinuumPower) (F : Finset unitInterval) :
    IsOpen (cylinder x F) := by
  have he : cylinder x F = ⋂ i ∈ F, {y : NaturalsContinuumPower | y i = x i} := by
    ext y
    simp [cylinder]
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_coordinate_eq i (x i)

/-- An open neighbourhood contains a finite coordinate cylinder. -/
theorem exists_cylinder {U : Set NaturalsContinuumPower} (hU : IsOpen U)
    {x : NaturalsContinuumPower} (hx : x ∈ U) : ∃ F, cylinder x F ⊆ U := by
  obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp hU x hx
  refine ⟨F, fun y hy ↦ hsub ?_⟩
  intro i hi
  rw [hy i hi]
  exact (hA i hi).2

/-- Nested finite coordinate cylinders have a common extension. -/
theorem nonempty_iInter_cylinder (x : ℕ → NaturalsContinuumPower)
    (F : ℕ → Finset unitInterval) (h : Antitone (fun n ↦ cylinder (x n) (F n))) :
    (⋂ n, cylinder (x n) (F n)).Nonempty := by
  classical
  let z : NaturalsContinuumPower := fun j ↦
    if hj : ∃ n, j ∈ F n then x hj.choose j else 0
  refine ⟨z, mem_iInter.mpr fun n j hj ↦ ?_⟩
  have hex : ∃ n, j ∈ F n := ⟨n, hj⟩
  simp only [z, dite_eq_left hex]
  let m := hex.choose
  have hm : j ∈ F m := hex.choose_spec
  have hmn : x (max m n) ∈ cylinder (x m) (F m) :=
    h (le_max_left _ _) (mem_cylinder _ _)
  have hnn : x (max m n) ∈ cylinder (x n) (F n) :=
    h (le_max_right _ _) (mem_cylinder _ _)
  exact (hmn j hm).symm.trans (hnn j hj)

/-- Fusion of finite coordinate conditions proves the Baire property. -/
theorem baireSpace : BaireSpace NaturalsContinuumPower := by
  classical
  constructor
  intro U hU hd
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨x, hx⟩ := hOne
  obtain ⟨F, hF⟩ := exists_cylinder hO hx
  have step (n : ℕ) (p : NaturalsContinuumPower × Finset unitInterval) :
      ∃ q : NaturalsContinuumPower × Finset unitInterval,
        cylinder q.1 q.2 ⊆ cylinder p.1 p.2 ∩ U n := by
    obtain ⟨y, hyp, hyU⟩ := dense_iff_inter_open.mp (hd n) _
      (isOpen_cylinder p.1 p.2) ⟨p.1, mem_cylinder _ _⟩
    obtain ⟨G, hG⟩ := exists_cylinder ((isOpen_cylinder p.1 p.2).inter (hU n))
      ⟨hyp, hyU⟩
    exact ⟨(y, G), hG⟩
  choose next hnext using step
  let p : ℕ → NaturalsContinuumPower × Finset unitInterval :=
    Nat.rec (x, F) (fun n p ↦ next n p)
  have hp (n : ℕ) : cylinder (p (n + 1)).1 (p (n + 1)).2 ⊆
      cylinder (p n).1 (p n).2 ∩ U n := hnext n (p n)
  have hanti : Antitone (fun n ↦ cylinder (p n).1 (p n).2) :=
    antitone_nat_of_succ_le fun n ↦ (hp n).trans inter_subset_left
  obtain ⟨z, hz⟩ := nonempty_iInter_cylinder (fun n ↦ (p n).1) (fun n ↦ (p n).2) hanti
  refine ⟨z, hF (mem_iInter.mp hz 0), mem_iInter.mpr fun n ↦ ?_⟩
  exact (hp n (mem_iInter.mp hz (n + 1))).2

end NaturalsContinuumPower
end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.T1CoreCompactCopies
section _Consolidated_004

/-!
# A core-compact T₁ space that is not locally compact

The witness replaces each point of the Hofmann–Lawson space by countably many
copies. Basic open sets are inverse images of open sets minus finite sets.
The projection onto the original space is an open quotient map.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4888

/-- Countably many copies of each point of `X`. -/
public structure Copies (X : Type) where
  /-- The point of `X` that this is a copy of. -/
  base : X
  /-- The index of the copy. -/
  index : ℕ

variable {X : Type} [TopologicalSpace X]

/-- The basic open set `π⁻¹' U \ F`. -/
public def basic (U : Set X) (F : Set (Copies X)) : Set (Copies X) :=
  Copies.base ⁻¹' U \ F

/-- The basic open sets: `π⁻¹' U \ F` with `U` open and `F` finite. -/
public def cylinders (X : Type) [TopologicalSpace X] : Set (Set (Copies X)) :=
  {B | ∃ U : Set X, IsOpen U ∧ ∃ F : Set (Copies X), F.Finite ∧ B = basic U F}

/-- The topology on `Copies X` generated by `base⁻¹ U \ F` for `U` open and `F` finite. -/
public instance : TopologicalSpace (Copies X) := generateFrom (cylinders X)

private theorem cylinder_basis : IsTopologicalBasis (cylinders X) := by
  have hu : univ ∈ cylinders X := ⟨univ, isOpen_univ, ∅, finite_empty, by simp [basic]⟩
  rw [← insert_eq_of_mem hu]
  apply isTopologicalBasis_of_subbasis_of_inter rfl
  rintro _ ⟨U, hu, F, hf, rfl⟩ _ ⟨V, hv, G, hg, rfl⟩
  refine ⟨U ∩ V, hu.inter hv, F ∪ G, hf.union hg, ?_⟩
  ext p
  simp only [basic, mem_inter_iff, mem_sdiff, mem_preimage, mem_union]
  tauto

private theorem isOpen_basic {U : Set X} (hu : IsOpen U) {F : Set (Copies X)} (hf : F.Finite) :
    IsOpen (basic U F) :=
  cylinder_basis.isOpen ⟨U, hu, F, hf, rfl⟩

/-- `Copies X` is always `T₁`. -/
public instance : T1Space (Copies X) where
  t1 p := by
    rw [← isOpen_compl_iff, compl_eq_univ_sdiff]
    simpa only [basic, preimage_univ] using isOpen_basic isOpen_univ (finite_singleton p)

omit [TopologicalSpace X] in
private theorem image_basic (U : Set X) {F : Set (Copies X)} (hf : F.Finite) :
    Copies.base '' basic U F = U := by
  refine subset_antisymm (fun _ ⟨p, hp, he⟩ ↦ he ▸ hp.1) fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := (hf.image Copies.index).exists_notMem
  exact ⟨⟨x, n⟩, ⟨hx, fun h ↦ hn ⟨⟨x, n⟩, h, rfl⟩⟩, rfl⟩

private theorem isOpenQuotientMap_base : IsOpenQuotientMap (Copies.base : Copies X → X) where
  surjective x := ⟨⟨x, 0⟩, rfl⟩
  continuous := continuous_def.mpr fun U hU ↦ by
    simpa [basic] using isOpen_basic hU finite_empty
  isOpenMap := cylinder_basis.isOpenMap_iff.mpr <| by
    rintro _ ⟨U, hu, F, hf, rfl⟩
    rwa [image_basic U hf]

private theorem wayBelowOpen_basic {V U : Set X} (hVU : WayBelowOpen V U)
    {F : Set (Copies X)} (hF : F.Finite) : WayBelowOpen (basic V F) (basic U F) := by
  classical
  have hsub : basic V F ⊆ basic U F := fun _ hp ↦ ⟨hVU.1 hp.1, hp.2⟩
  refine ⟨hsub, ?_⟩
  intro 𝒰 hopen hcov
  -- The open sets `O` of `X` such that one member of the cover contains `π⁻¹' O` up to a finite
  -- set cover `U`.
  let 𝒜 : Set (Set X) := {O | IsOpen O ∧ ∃ W ∈ 𝒰, ∃ E : Set (Copies X),
    E.Finite ∧ basic O E ⊆ W}
  have cover : U ⊆ ⋃₀ 𝒜 := by
    intro x hx
    rw [← image_basic U hF] at hx
    obtain ⟨p, hp, rfl⟩ := hx
    obtain ⟨W, hw, hpW⟩ := hcov hp
    obtain ⟨_, ⟨O, ho, E, he, rfl⟩, hpO, hOW⟩ :=
      cylinder_basis.exists_subset_of_mem_open hpW (hopen _ hw)
    exact ⟨O, ⟨ho, W, hw, E, he, hOW⟩, hpO.1⟩
  obtain ⟨B, hBA, hB, hVB⟩ := hVU.2 𝒜 (fun _ h ↦ h.1) cover
  have : Finite B := hB.to_subtype
  choose W hw E he hEW using fun O : B ↦ (hBA O.property).2
  -- The finitely many points that the chosen members may miss are covered one at a time.
  let R := basic V F ∩ ⋃ i : B, E i
  have hR : R.Finite := (finite_iUnion he).subset inter_subset_right
  have : Finite R := hR.to_subtype
  choose extra hExtra hxExtra using fun p : R ↦ hcov (hsub p.property.1)
  refine ⟨range W ∪ range extra, union_subset ?_ ?_,
    (finite_range W).union (finite_range extra), fun p hp ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hw i
  · rintro _ ⟨i, rfl⟩
    exact hExtra i
  · by_cases hr : p ∈ R
    · exact ⟨extra ⟨p, hr⟩, Or.inr (mem_range_self _), hxExtra ⟨p, hr⟩⟩
    · obtain ⟨O, hO, hpO⟩ := hVB hp.1
      let i : B := ⟨O, hO⟩
      exact ⟨W i, Or.inl (mem_range_self _), hEW i ⟨hpO, fun h ↦ hr ⟨hp, mem_iUnion.2 ⟨i, h⟩⟩⟩⟩

/-- `Copies X` is core-compact whenever `X` is core-compact. -/
public instance [CoreCompactSpace X] : CoreCompactSpace (Copies X) where
  exists_wayBelowOpen U hU p hp := by
    obtain ⟨_, ⟨O, ho, F, hf, rfl⟩, hpO, hOU⟩ :=
      cylinder_basis.exists_subset_of_mem_open hp hU
    obtain ⟨V, hv, hx, hVO⟩ := CoreCompactSpace.exists_wayBelowOpen O ho p.base hpO.1
    exact ⟨basic V F, isOpen_basic hv hf, ⟨hx, hpO.2⟩,
      WayBelowOpen.mono Subset.rfl (wayBelowOpen_basic hVO hf) hOU⟩

/-- `Copies HofmannLawsonSpace` is not locally compact. -/
public theorem not_locallyCompactSpace_copies_hofmannLawson :
    ¬ LocallyCompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_locallyCompactSpace isOpenQuotientMap_base.locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4888

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CopiesCoherence
section _Consolidated_005

/-!
# Failure of coherence for countably many copies of the Hofmann–Lawson space

A section over a subset of a principal upper set becomes compact on adding
any one higher-index copy of the lower bound. Coherence would therefore
force every subset of a principal upper set to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CopiesCoherence

open OpenProblems.Solutions.TbeOp4888

private theorem section_tendsto {X : Type} [TopologicalSpace X] {x : X} {S : Set X}
    (hs : ∀ y ∈ S, SpecLE x y) (n : ℕ) :
    Tendsto (fun y : S ↦ (⟨y.val, 0⟩ : Copies X)) cofinite (𝓝 ⟨x, n⟩) := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (congrArg Copies.base h)
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨U, hu, F, hf, rfl⟩ hx
  refine mem_of_superset (hf.preimage hi.injOn).compl_mem_cofinite ?_
  intro y hy
  exact ⟨specLE_iff_forall_isOpen.mp (hs y.val y.property) U hu hx.1, hy⟩

/-- Coherence of the space of copies forces every subset of a principal upper set
of the original space to be compact. -/
theorem compact_of_coherent {X : Type} [TopologicalSpace X] [CoherentSpace (Copies X)]
    {x : X} {S : Set X} (hs : ∀ y ∈ S, SpecLE x y) : IsCompact S := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hc (n : ℕ) : IsCompact (insert (⟨x, n⟩ : Copies X) (range f)) := by
    apply Tendsto.isCompact_insert_range_of_cofinite
    exact section_tendsto hs n
  have hk := CoherentSpace.isCompact_inter _ _ (hc 1) (SmythPowerdomain.isSaturated_of_t1Space _)
    (hc 2) (SmythPowerdomain.isSaturated_of_t1Space _)
  have he : insert (⟨x, 1⟩ : Copies X) (range f) ∩ insert ⟨x, 2⟩ (range f) = range f := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    have : (⟨x, 1⟩ : Copies X) ≠ ⟨x, 2⟩ := by simp
    grind
  rw [he] at hk
  have hm : Copies.base '' range f = S := by
    rw [← range_comp]
    exact Subtype.range_val
  simpa only [hm] using hk.image isOpenQuotientMap_base.continuous

/-- The space of copies of Hofmann–Lawson is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨p⟩ := (inferInstance : Nonempty HofmannLawsonSpace)
  let S := {q : HofmannLawsonSpace | p.val.1 = q.val.1 ∧ q.val.2.val.val < p.val.2.val.val}
  have higher {a : ℝ} (ha : 0 ≤ a) (hp : a < p.val.2.val.val) :
      ∃ q ∈ S, a < q.val.2.val.val := by
    obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit p.val.1.val ha hp
      p.val.2.val.property.2.le
    exact ⟨⟨(p.val.1, z), he⟩, ⟨rfl, hz'⟩, hz⟩
  have hc : IsCompact S := compact_of_coherent (x := p)
    fun _ hq ↦ HofmannLawsonSpace.specLE_iff.mpr ⟨hq.1, hq.2.le⟩
  obtain ⟨q, hq, _⟩ := higher le_rfl p.val.2.val.property.1
  have ht := continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous
  obtain ⟨_, ⟨z, hz, rfl⟩, hm⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hc.image ht) ((show S.Nonempty from ⟨q, hq⟩).image _)
  obtain ⟨r, hr, hzr⟩ := higher z.val.2.val.property.1.le hz.2
  exact hzr.not_ge (hm _ (mem_image_of_mem _ hr))

/-- The projection onto the Hofmann–Lawson space is surjective. -/
theorem not_countable : ¬Countable (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_countable isOpenQuotientMap_base.surjective.countable

/-- The continuous projection has noncompact image. -/
theorem not_compactSpace : ¬CompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_compactSpace
    (isOpenQuotientMap_base.surjective.compactSpace isOpenQuotientMap_base.continuous)

/-- Baireness descends along the open quotient projection. -/
theorem not_baireSpace : ¬BaireSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_baireSpace isOpenQuotientMap_base.baireSpace

private theorem exists_outside : ∃ x : Set.Icc (0 : ℝ) 1, x.val ∉ hofmannLawsonDiagSet := by
  obtain ⟨a, ha⟩ := hlParam_surjective hlParamDefault
  let z := (BernsteinRecursion.pairs hlInterval mk_hlInterval a).2
  have hz : z ∈ Set.Icc (0 : ℝ) 1 := by
    have hmem : z ∈ hlInterval a := (BernsteinRecursion.pairs_spec hlInterval mk_hlInterval a).2.1
    simpa only [hlInterval, ha, hlParamDefault, Rat.cast_zero, Rat.cast_one] using hmem
  refine ⟨⟨z, hz⟩, ?_⟩
  rintro ⟨b, hb, _⟩
  exact disjoint_left.mp (BernsteinRecursion.disjoint_ranges hlInterval mk_hlInterval)
    (show z ∈ range (fun i ↦ (BernsteinRecursion.pairs hlInterval mk_hlInterval i).1)
      from ⟨b, hb.symm⟩) ⟨a, rfl⟩

/-- A countable neighbourhood base at a copy would force countably many
generizations of the original point. Irrational vertical fibres rule this out. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨x, hx⟩ := exists_outside
  obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  let p : HofmannLawsonSpace := ⟨(x, z), he⟩
  let S := {q : HofmannLawsonSpace | SpecLE p q}
  have ht := section_tendsto (S := S) (x := p) (fun _ hq ↦ hq) 1
  have hc := ht.countable_compl_preimage_ker
  rw [ker_nhds] at hc
  have hu : (univ : Set S).Countable := by
    apply hc.mono
    intro q _
    simp
  have : Countable S := countable_univ_iff.mp hu
  have hs := (countable_range fun q : S ↦ q.val.val.2.val.val).union
    (countable_range fun r : ℚ ↦ (r : ℝ))
  apply hz.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply hs.mono
  intro t ht
  by_cases hr : ∃ q : ℚ, (q : ℝ) = t
  · exact .inr hr
  let q : HofmannLawsonSpace := ⟨(x, ⟨⟨t, ht.1, ht.2.trans hz'⟩⟩), iff_of_false hx hr⟩
  exact .inl ⟨⟨q, HofmannLawsonSpace.specLE_iff.mpr ⟨rfl, ht.2.le⟩⟩, rfl⟩

end TopologyByExample.CopiesCoherence

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OpenProblemLiteratureSpaces
section _Consolidated_006

/-!
# Canonical spaces integrated from flagship literature and frontier open problems

This module exposes canonical space types and verified property declarations from solved open
problems in `TopologyByExample.OpenProblems.Solutions`:

1. `DowVanMillExtremallyDisconnectedDowker` (`TBE-OP-0265`): Dow–van Mill's extremally
   disconnected normal Hausdorff Dowker space built from Rudin's Dowker space.
2. `FitzpatrickZhouCdhNonPolishMetric` (`TBE-OP-1778`): Hernández-Gutiérrez–Hrušák–van Mill's
   ZFC countable dense homogeneous separable metrizable space that is not completely metrizable.
3. `T1CoreCompactNonLocallyCompact` (`TBE-OP-4888`, `TBE-OP-4882`, `TBE-OP-4884`): countably many
   copies of each point of the Hofmann–Lawson space, giving a `T₁` core-compact space that is not
   locally compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemLiteratureSpaces

/-! ### 1. Dow–van Mill extremally disconnected Dowker space (TBE-OP-0265) -/

/-- Dow–van Mill's extremally disconnected normal Hausdorff Dowker space. -/
abbrev DowVanMillExtremallyDisconnectedDowker : Type :=
  TbeOp0265.EDSpace TopologyByExample.RudinDowker.Space

/-- `DowVanMillExtremallyDisconnectedDowker` is not countably paracompact. -/
theorem dowVanMillEDDowker_not_countablyParacompact :
    ¬ CountablyParacompactSpace DowVanMillExtremallyDisconnectedDowker :=
  TbeOp0265.not_countablyParacompactSpace TopologyByExample.RudinDowker.Space
    RudinDowker.not_countablyParacompactSpace

/-! ### 2. Fitzpatrick–Zhou ZFC CDH non-Polish metric space (TBE-OP-1778) -/

/-- Hernández-Gutiérrez–Hrušák–van Mill's ZFC countable dense homogeneous separable metrizable
space that is not completely metrizable. -/
abbrev FitzpatrickZhouCdhNonPolishMetric : Type := TbeOp1778.Carrier

/-- `FitzpatrickZhouCdhNonPolishMetric` is countable dense homogeneous. -/
theorem fitzpatrickZhou_cdh : CountableDenseHomogeneousSpace FitzpatrickZhouCdhNonPolishMetric := by
  constructor
  intro D E hcD hD hcE hE
  exact TbeOp1778.match_dense hD hcD hE hcE

/-- `FitzpatrickZhouCdhNonPolishMetric` is not completely metrizable. -/
theorem fitzpatrickZhou_not_completelyMetrizable :
    ¬ IsCompletelyMetrizableSpace FitzpatrickZhouCdhNonPolishMetric := by
  intro hc
  have := TbeOp1778.uncountable_carrier
  obtain ⟨D, hd, hD⟩ := exists_countable_dense TbeOp1778.Carrier
  obtain ⟨H, hH, _, _, hdense⟩ := TbeOp1778.exists_saturated hd
  obtain ⟨x, hx, _, hnot⟩ := (hD.inter_of_Gδ (TbeOp1778.isGdelta_countable hd)
    (TbeOp1778.isGdelta_countable (hH.mono sdiff_subset)) hdense).nonempty
  exact hnot hx

/-! ### 3. T₁ core-compact non-locally-compact space (TBE-OP-4888, TBE-OP-4882, TBE-OP-4884) -/

/-- Countably many copies of each point of the Hofmann–Lawson space, yielding a `T₁` core-compact
space that is not locally compact. -/
abbrev T1CoreCompactNonLocallyCompact : Type :=
  TbeOp4888.Copies HofmannLawsonSpace

/-- `T1CoreCompactNonLocallyCompact` is not locally compact. -/
theorem t1CoreCompact_not_locallyCompact :
    ¬ LocallyCompactSpace T1CoreCompactNonLocallyCompact :=
  TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson

end TopologyByExample.OpenProblemLiteratureSpaces

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ThomasCorkscrew
section _Consolidated_007

/-!
# Thomas's corkscrew

The two-ended Jones construction applied to Thomas's plank alternately
identifies its top and right edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace OnePoint Cardinal
namespace TopologyByExample.ThomasCorkscrew
open DoubleJones ThomasPlank

/-- The top and right edges of Thomas's plank, as alternating gluing loci. -/
def gluing : DoubleJones.Data ThomasPlank where
  H := {y | y.val.2 = ∞}
  K := {y | y.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun y hh hk ↦ y.property (Prod.ext hk hh)

/-- The two-ended Thomas corkscrew. -/
abbrev Space := DoubleJones.Space gluing

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

/-- Every quadrant is a closed copy of Thomas's plank. -/
theorem closedEmbedding_chart (n : ℤ) : IsClosedEmbedding (gluing.chart n) :=
  gluing.closedEmbedding_chart n

private def column (r : WithDiscreteTopology ℝ) (k : OnePoint ℕ) : ThomasPlank :=
  ⟨((r : OnePoint (WithDiscreteTopology ℝ)), k), by simp⟩

private theorem eq_top (n : ℤ) (hn : n % 2 = 0) (r : WithDiscreteTopology ℝ) :
    gluing.chart n (column r ∞) = gluing.chart (n+1) (column r ∞) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, column,
    ↓reduceIte, DoubleJones.Space.point.injEq, and_true]
  omega

private theorem eq_right (n : ℤ) (hn : n % 2 ≠ 0) (j : ℕ) :
    gluing.chart n (mkNat ∞ j) = gluing.chart (n+1) (mkNat ∞ j) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, mkNat,
    coe_ne_infty, ↓reduceIte, DoubleJones.Space.point.injEq, and_true]
  omega

/-- The countably many functions on finite-height rows have a single common
ordinary coordinate at which all attain their value at the Fort point. -/
private theorem exists_common_column {M : Type*} [MetricSpace M] (F : ℤ → ThomasPlank → M)
    (hF : ∀ n, Continuous (F n)) :
    ∃ r : WithDiscreteTopology ℝ, ∀ n j, F n (mkNat r j) = F n (mkNat ∞ j) := by
  let g (x : OnePoint (WithDiscreteTopology ℝ)) (i : ℤ × ℕ) := F i.1 (mkNat x i.2)
  have hg : Continuous g := continuous_pi fun i ↦ (hF i.1).comp (continuous_mkNat i.2)
  have hG : IsGδ (g ⁻¹' {g ∞}) := isClosed_singleton.isGδ.preimage hg
  obtain ⟨U, ho, he⟩ := hG.eq_iInter_nat
  have hi : (∞ : OnePoint (WithDiscreteTopology ℝ)) ∈ ⋂ n, U n :=
    he ▸ (show ∞ ∈ g ⁻¹' {g ∞} from rfl)
  obtain ⟨x, hx, hall⟩ := FortSpaces.exists_ne_infty_forall_mem U
    (fun j ↦ (ho j).mem_nhds (mem_iInter.mp hi j))
  obtain ⟨r, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hx
  have hr : g r = g ∞ := (show (r : OnePoint _) ∈ g ⁻¹' {g ∞} from
    he.symm ▸ mem_iInter.mpr hall)
  exact ⟨r, fun n j ↦ congrFun hr (n, j)⟩

/-- Every continuous map to a metric space agrees at the two ideal ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Space → M} (hf : Continuous f) :
    f .neg = f .pos := by
  let F n := f ∘ gluing.chart n
  have hc n : Continuous (F n) := hf.comp (gluing.continuous_chart n)
  obtain ⟨r, hr⟩ := exists_common_column F hc
  let c n := F n (column r ∞)
  have hlim n : Tendsto (fun j : ℕ ↦ F n (mkNat ∞ j)) atTop (𝓝 (c n)) := by
    simp_rw [← hr n]
    exact (((hc n).comp (continuous_mkCoe r)).tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty
  have hstep (n : ℤ) : c n = c (n+1) := by
    by_cases hn : n % 2 = 0
    · exact congrArg f (eq_top n hn r)
    · have he (j : ℕ) : F n (mkNat ∞ j) = F (n+1) (mkNat ∞ j) := congrArg f (eq_right n hn j)
      exact tendsto_nhds_unique (hlim n) (by simpa only [he] using hlim (n+1))
  have hconst (n : ℤ) : c n = c 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (hstep _).symm.trans ih
    | pred n ih => exact (hstep _).trans (by simpa using ih)
  have hneg := (hf.tendsto _).comp (gluing.tendsto_neg (fun _ ↦ column r ∞))
  have hpos := (hf.tendsto _).comp (gluing.tendsto_pos (fun _ ↦ column r ∞))
  have he (n : ℤ) : f (gluing.chart n (column r ∞)) = c 0 := hconst n
  simp only [Function.comp_def, he] at hneg hpos
  exact (tendsto_nhds_unique hneg tendsto_const_nhds).trans
    (tendsto_nhds_unique tendsto_const_nhds hpos)

/-- The two ends cannot be functionally separated. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f.continuous)

/-- The corkscrew is scattered. -/
theorem scatteredSpace : ScatteredSpace Space := by
  let _ := ThomasPlank.scatteredSpace
  exact gluing.scatteredSpace

/-- The closed plank obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  ThomasPlank.not_countablyParacompactSpace (closedEmbedding_chart 0).countablyParacompactSpace

/-- The plank obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  ThomasPlank.not_firstCountableTopology (closedEmbedding_chart 0).isInducing.firstCountableTopology

/-- The ordinary points on the bottom row are an open discrete real subspace. -/
theorem openEmbedding_discreteReals : IsOpenEmbedding
    (gluing.chart 0 ∘ fun x : WithDiscreteTopology ℝ ↦ mkNat x 0) := by
  have hv := (isOpenEmbedding_mkNat 0).comp
    (OnePoint.isOpenEmbedding_coe (X := WithDiscreteTopology ℝ))
  refine ⟨(closedEmbedding_chart 0).isEmbedding.comp hv.isEmbedding, ?_⟩
  rw [range_comp]
  apply gluing.isOpen_chart_image hv.isOpen_range
  · exact disjoint_left.mpr fun _ ⟨_, h⟩ ↦ h ▸ coe_ne_infty 0
  · exact disjoint_left.mpr fun _ ⟨x, h⟩ ↦ h ▸ coe_ne_infty x

/-- The open discrete subspace obstructs the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding openEmbedding_discreteReals
    (fun h ↦ DiscreteReals.not_countable (countable_of_ccc_of_discreteTopology h))

/-- The cardinality of the Thomas corkscrew is the continuum. -/
theorem cardinality : CardinalityContinuum Space := by
  let e : Space ≃ (ℤ × ThomasPlank) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .neg => .inr false | .pos => .inr true | .point n y => .inl (n,y)
      invFun := fun x ↦ match x with
        | .inr false => .neg | .inr true => .pos | .inl (n,y) => .point n y
      left_inv := by rintro (_ | _ | ⟨_, _⟩) <;> rfl
      right_inv := by rintro (⟨_, _⟩ | (_ | _)) <;> rfl }
  change #Space = continuum
  rw [mk_congr e, mk_sum, mk_prod, mk_int, mk_bool,
    show #ThomasPlank = continuum from CoordinateCardinalities.thomasPlank]
  simp only [lift_uzero]
  rw [mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
    add_eq_left aleph0_le_continuum (ofNat_le_aleph0.trans aleph0_le_continuum)]

/-- One quadrant contains a closed sequence of isolated points on which a
continuous real function can be made arbitrarily large. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  classical
  let p := gluing.chart 0 ∘ diag
  have hp : Function.Injective p := (closedEmbedding_chart 0).injective.comp diag_injective
  have hc : IsClosed (range p) := by
    rw [show range p = gluing.chart 0 '' range diag from range_comp ..]
    exact (closedEmbedding_chart 0).isClosedMap _ isClosed_range_diag
  have ho (m : ℕ) : IsOpen ({p m} : Set Space) := by
    rw [show ({p m} : Set Space) = gluing.chart 0 '' {diag m} from by simp [p]]
    apply gluing.isOpen_chart_image (isOpen_singleton_diag m)
    · exact disjoint_left.mpr fun _ h ↦ h ▸ coe_ne_infty m
    · exact disjoint_left.mpr fun _ h ↦ h ▸ coe_ne_infty _
  exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton (infinite_range_of_injective hp) hc
    (by rintro _ ⟨m, rfl⟩; exact ho m)

/-- Fixing the finite coordinates of a point gives a point-finite assignment of
open neighbourhoods on the plank. It yields metacompactness after gluing. -/
theorem metacompactSpace : MetacompactSpace Space := by
  let A (x : ThomasPlank) := {y : ThomasPlank |
    (x.val.1 ≠ ∞ → y.val.1 = x.val.1) ∧ (x.val.2 ≠ ∞ → y.val.2 = x.val.2)}
  apply gluing.metacompactSpace_of_pointFinite_neighbourhoods A
  · intro x
    have h (a : OnePoint (WithDiscreteTopology ℝ)) :
        IsOpen {y : ThomasPlank | a ≠ ∞ → y.val.1 = a} := by
      cases a using OnePoint.rec with
      | infty => simp
      | coe a =>
        have ha : Continuous (fun y : ThomasPlank ↦ y.val.1) :=
          continuous_fst.comp continuous_subtypeVal
        convert (FortSpaces.isOpen_singleton_coe a).preimage ha using 1
        ext y
        exact ⟨fun h ↦ h (coe_ne_infty a), fun h _ ↦ h⟩
    have k (b : OnePoint ℕ) : IsOpen {y : ThomasPlank | b ≠ ∞ → y.val.2 = b} := by
      cases b using OnePoint.rec with
      | infty => simp
      | coe b =>
        have hb : Continuous (fun y : ThomasPlank ↦ y.val.2) :=
          continuous_snd.comp continuous_subtypeVal
        convert (FortSpaces.isOpen_singleton_coe b).preimage hb using 1
        ext y
        exact ⟨fun h ↦ h (coe_ne_infty b), fun h _ ↦ h⟩
    exact (h x.val.1).inter (k x.val.2)
  · exact fun _ ↦ ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩
  · intro y
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((show ({y.val.1, ∞} : Set _).Finite by simp).prod
      (show ({y.val.2, ∞} : Set _).Finite by simp)).subset
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨or_iff_not_imp_right.mpr (fun hn ↦ (hx.1 hn).symm),
      or_iff_not_imp_right.mpr (fun hn ↦ (hx.2 hn).symm)⟩

end TopologyByExample.ThomasCorkscrew

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.WeakPPointDeletion
section _Consolidated_008

/-!
# Removing a weak P-point which is not a P-point

The punctured remainder is locally compact and ω-bounded, but some sigma-compact
subset has noncompact closure. Clopen copies of the whole remainder supply its
basic separation and disconnectedness obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology Cardinal
namespace TopologyByExample

/-- The Stone–Čech remainder with the constructed weak non-P-point removed. -/
abbrev WeakPPointDeletion := SpecialPoints.Punctured SpecialPoints.weakNonPPoint

namespace WeakPPointDeletion

instance : Infinite WeakPPointDeletion :=
  (finite_singleton SpecialPoints.weakNonPPoint).infinite_compl.to_subtype

instance : LocallyCompactSpace WeakPPointDeletion :=
  SpecialPoints.locallyCompactSpace_punctured _

/-- Every countable subset has compact closure. -/
theorem omegaBounded (s : Set WeakPPointDeletion) (hs : s.Countable) : IsCompact (closure s) :=
  SpecialPoints.weakNonPPoint_isWeakPPoint.omegaBounded_punctured s hs

instance : CountablyCompactSpace WeakPPointDeletion :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- A sigma-compact subset has noncompact closure. -/
theorem exists_sigmaCompact_noncompact_closure :
    ∃ s : Set WeakPPointDeletion, IsSigmaCompact s ∧ ¬IsCompact (closure s) :=
  SpecialPoints.exists_isSigmaCompact_not_isCompact_closure
    SpecialPoints.weakNonPPoint_not_isPPoint

/-- The puncture is not strongly ω-bounded. -/
theorem not_stronglyOmegaBounded :
    ¬∀ s : Set WeakPPointDeletion, IsSigmaCompact s → IsCompact (closure s) := by
  obtain ⟨s, hs, hsc⟩ := exists_sigmaCompact_noncompact_closure
  exact fun h ↦ hsc (h s hs)

/-- The punctured remainder is not compact. -/
theorem not_compactSpace : ¬CompactSpace WeakPPointDeletion := by
  intro h
  let := h
  exact not_stronglyOmegaBounded fun _ _ ↦ isClosed_closure.isCompact

/-- The whole remainder occurs as a clopen subspace. -/
theorem exists_isOpenEmbedding :
    ∃ f : StoneCechRemainder → WeakPPointDeletion, IsOpenEmbedding f :=
  StoneCechRemainder.exists_isOpenEmbedding_punctured _

/-- The punctured remainder is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_scatteredSpace
    (ScatteredSpace.of_injective hf.injective hf.continuous)

/-- The punctured remainder is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_extremallyDisconnected
    (ExtremallyDisconnected.of_isOpenEmbedding hf)

/-- The punctured remainder is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_completelyNormalSpace hf.isEmbedding.isInducing.completelyNormalSpace

/-- The punctured remainder fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set WeakPPointDeletion), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact not_countableChainCondition_of_isOpenEmbedding hf
    StoneCechRemainder.not_countableChainCondition

instance : SequentiallyDiscreteSpace WeakPPointDeletion where
  eventually_eq_of_tendsto u x hu := by
    have h := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (fun n ↦ (u n).val) x.val (continuous_subtypeVal.tendsto x |>.comp hu)
    exact h.mono fun _ hn ↦ Subtype.ext hn

/-- The punctured remainder is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace WeakPPointDeletion := by
  intro h
  let := h
  let := SequentiallyDiscreteSpace.finite (X := WeakPPointDeletion)
  exact not_finite WeakPPointDeletion

/-- Deleting one point preserves the cardinality two to the continuum. -/
theorem cardinality : #WeakPPointDeletion = 2 ^ 𝔠 := by
  change #({SpecialPoints.weakNonPPoint}ᶜ : Set StoneCechRemainder) = _
  apply (mk_compl_of_infinite {SpecialPoints.weakNonPPoint} ?_).trans
    StoneCechRemainder.cardinality
  rw [mk_singleton, StoneCechRemainder.cardinality]
  exact (one_lt_aleph0.trans aleph0_lt_continuum).trans (cantor _)

/-- Its cardinality is at most two to the continuum. -/
theorem cardinality_le : #WeakPPointDeletion ≤ 2 ^ 𝔠 := cardinality.le

/-- Its cardinality is strictly larger than continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum WeakPPointDeletion := by
  unfold CardinalityContinuum
  rw [cardinality]
  exact (cantor 𝔠).ne'

/-- Its cardinality is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum : ¬CardinalityLessThanContinuum WeakPPointDeletion := by
  unfold CardinalityLessThanContinuum
  rw [cardinality]
  exact (cantor 𝔠).le.not_gt

end WeakPPointDeletion
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CoCompact
section _Consolidated_009

/-!
# Compact complements on a locally compact Hausdorff space

The compact subsets after the change of topology are precisely the old closed sets.
On an ω-bounded space the change preserves the limits of sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample

/-- A copy with the compact-complement topology. -/
def CompactComplementCopy (X : Type*) := X

namespace CompactComplementCopy
variable {X : Type*}

/-- Change the topology without changing the points. -/
def of : X ≃ CompactComplementCopy X := Equiv.refl X

variable [TopologicalSpace X] [T2Space X]

instance : TopologicalSpace (CompactComplementCopy X) where
  IsOpen U := U = ∅ ∨ IsCompact (of ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hu hv := by
    rcases hu with rfl | hu
    · exact Or.inl (empty_inter V)
    rcases hv with rfl | hv
    · exact Or.inl (inter_empty U)
    exact Or.inr (by rw [compl_inter, preimage_union]; exact hu.union hv)
  isOpen_sUnion S hS := by
    by_cases h : ⋃₀ S = ∅
    · exact Or.inl h
    obtain ⟨x, U, hU, hx⟩ := ne_empty_iff_nonempty.mp h
    refine Or.inr (((hS U hU).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hx⟩)).of_isClosed_subset
      ?_ (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU))))
    rw [preimage_compl, isClosed_compl_iff, preimage_sUnion]
    refine isOpen_biUnion fun V hV ↦ ?_
    rcases hS V hV with rfl | hv
    · simp
    exact isClosed_compl_iff.mp hv.isClosed

theorem continuous_of : Continuous (of (X := X)) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | h
  · simp
  exact isClosed_compl_iff.mp h.isClosed

theorem closed_image {K : Set X} (hK : IsCompact K) : IsClosed (of '' K) := by
  refine isOpen_compl_iff.mp (Or.inr ?_)
  simpa using hK

theorem continuousOn_symm {K : Set X} (hK : IsCompact K) :
    ContinuousOn of.symm (of '' K) := by
  refine continuousOn_iff'.mpr fun U hU ↦
    ⟨(of '' (K ∩ Uᶜ))ᶜ, (closed_image (hK.inter_right hU.isClosed_compl)).isOpen_compl, ?_⟩
  ext x
  obtain ⟨x, rfl⟩ := of.surjective x
  simp
  tauto

theorem compact_image {A : Set X} (hA : IsClosed A) : IsCompact (of '' A) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  rcases (of '' A).eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact ⟨∅, by simp [h]⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hk : IsCompact (of ⁻¹' (U i)ᶜ) :=
    (show U i = ∅ ∨ _ from ho i).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hi⟩)
  have h : IsCompact ((of '' A) ∩ (U i)ᶜ) := by
    simpa only [image_inter_preimage] using (hk.inter_left hA).image continuous_of
  obtain ⟨t, ht⟩ := h.elim_finite_subcover U ho (inter_subset_left.trans hc)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

instance : CompactSpace (CompactComplementCopy X) where
  isCompact_univ := by simpa using compact_image (isClosed_univ (X := X))

theorem compact_iff [CompactlyGeneratedSpace X] {A : Set (CompactComplementCopy X)} :
    IsCompact A ↔ IsClosed (of ⁻¹' A) := by
  refine ⟨fun h ↦ (CompactlyGeneratedSpace.isClosed_iff_of_t2 _).mpr fun K hK ↦ ?_,
    fun h ↦ by simpa using compact_image h⟩
  have hc := (h.inter_right (closed_image hK)).image_of_continuousOn
    ((continuousOn_symm hK).mono inter_subset_right)
  convert hc.isClosed using 1
  ext x
  simp [Equiv.image_eq_preimage_symm]

instance [CompactlyGeneratedSpace X] : CoherentSpace (CompactComplementCopy X) where
  isCompact_inter _ _ h _ k _ :=
    compact_iff.mpr ((compact_iff.mp h).inter (compact_iff.mp k))

instance [LocallyCompactSpace X] : LocallyCompactSpace (CompactComplementCopy X) where
  local_compact_nhds x N hN := by
    obtain ⟨x, rfl⟩ := of.surjective x
    obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hN
    have hK : IsCompact (of ⁻¹' Uᶜ) :=
      (show U = ∅ ∨ _ from ho).resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hx⟩)
    obtain ⟨L, hL, hi, hl⟩ := exists_compact_between hK
      (isClosed_singleton (x := x)).isOpen_compl (by simpa using hx)
    refine ⟨of '' (interior L)ᶜ, mem_of_superset
      ((closed_image hL).isOpen_compl.mem_nhds ?_) ?_, ?_,
      compact_image isOpen_interior.isClosed_compl⟩
    · simpa using (show x ∉ L from fun h ↦ hl h rfl)
    · rintro y hy
      obtain ⟨y, rfl⟩ := of.surjective y
      exact ⟨_, fun h ↦ hy ⟨_, interior_subset h, rfl⟩, rfl⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hU (by_contra fun h ↦ hy (hi h))

theorem sequentiallyDiscreteSpace [SequentiallyDiscreteSpace X]
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    SequentiallyDiscreteSpace (CompactComplementCopy X) where
  eventually_eq_of_tendsto u x hu := by
    let A := insert (of.symm x) (range (of.symm ∘ u))
    have hk := h A ((countable_range _).insert _)
    have hx : x ∈ of '' closure A :=
      ⟨_, subset_closure (mem_insert _ _), of.apply_symm_apply x⟩
    have hu' : Tendsto u atTop (𝓝[of '' closure A] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨hu, Eventually.of_forall fun n ↦
        ⟨_, subset_closure (mem_insert_of_mem _ (mem_range_self n)), of.apply_symm_apply (u n)⟩⟩
    exact (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuousOn_symm hk x hx).tendsto.comp hu')).mono fun _ he ↦ of.symm.injective he

theorem compact_of_closed_image {A : Set X} (hc : IsClosed (of '' A)) (ha : A ≠ univ) :
    IsCompact A := by
  have ho : (of '' A)ᶜ = ∅ ∨ IsCompact (of ⁻¹' (of '' A)ᶜᶜ) := hc.isOpen_compl
  rcases ho with h | h
  · exact (ha (by simpa using congrArg (preimage of) h)).elim
  simpa using h

theorem compactSpace_of_preservesClosed [WeaklyLocallyCompactSpace X]
    (h : ∀ A : Set X, IsClosed A → IsClosed (of '' A)) : CompactSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · infer_instance
  let x := Classical.choice hn
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  have hx : x ∈ interior K := mem_interior_iff_mem_nhds.mpr hn
  have hc := compact_of_closed_image (h _ isOpen_interior.isClosed_compl)
    (show (interior K)ᶜ ≠ univ by simpa using ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
  exact ⟨(hk.union hc).of_isClosed_subset isClosed_univ fun y _ ↦
    or_iff_not_imp_left.mpr fun hy hi ↦ hy (interior_subset hi)⟩

theorem not_kcSpace [WeaklyLocallyCompactSpace X] (h : ¬ CompactSpace X) :
    ¬KCSpace (CompactComplementCopy X) := by
  intro hk
  exact h (compactSpace_of_preservesClosed fun _ ha ↦
    KCSpace.isClosed_of_isCompact _ (compact_image ha))

theorem not_countablyTightSpace [WeaklyLocallyCompactSpace X] (hn : ¬ CompactSpace X)
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ¬CountablyTightSpace (CompactComplementCopy X) := by
  intro ht
  apply hn
  apply compactSpace_of_preservesClosed
  intro A ha
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨C, hC, hc, hx⟩ := ht.out _ _ hx
  have hk := h (of ⁻¹' C) (hc.preimage of.injective)
  have hsub : of ⁻¹' C ⊆ A := by simpa using preimage_mono (f := of) hC
  have : C ⊆ of '' closure (of ⁻¹' C) := by
    simpa using image_mono (f := of) (subset_closure (s := of ⁻¹' C))
  exact image_mono (closure_minimal hsub ha) (closure_minimal this (closed_image hk) hx)

end CompactComplementCopy

/-- The compact-complement topology of the punctured remainder. -/
abbrev CoWeakPPointDeletion := CompactComplementCopy WeakPPointDeletion

namespace CoWeakPPointDeletion

theorem compactSpace : CompactSpace CoWeakPPointDeletion := inferInstance

theorem locallyCompactSpace : LocallyCompactSpace CoWeakPPointDeletion := inferInstance

theorem coherentSpace : CoherentSpace CoWeakPPointDeletion := inferInstance

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace CoWeakPPointDeletion :=
  CompactComplementCopy.sequentiallyDiscreteSpace WeakPPointDeletion.omegaBounded

theorem not_kcSpace : ¬KCSpace CoWeakPPointDeletion :=
  CompactComplementCopy.not_kcSpace WeakPPointDeletion.not_compactSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace CoWeakPPointDeletion :=
  CompactComplementCopy.not_countablyTightSpace WeakPPointDeletion.not_compactSpace
    WeakPPointDeletion.omegaBounded

end CoWeakPPointDeletion
end TopologyByExample

end

end _Consolidated_009
