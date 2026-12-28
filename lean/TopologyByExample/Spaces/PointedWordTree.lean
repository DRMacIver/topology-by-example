/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SymmetricQuotients
import TopologyByExample.Theorems.AttachedLineWeak
import TopologyByExample.Theorems.PathToArc

/-!
# Iterated attachments of a pointed space

Starting with the empty word, attach a copy of a pointed space at
each word by identifying the basepoint with that word. The other
points of the copy are its one-letter extensions. Openness is tested
on all these copies.

Each point has at most two preimages in the sum of the copies, so
symmetrizability of the base passes to the tree.

For a nonisolated basepoint in a T₁ space no point of the resulting
tree has a countable local π-base. Every nonempty open set reaches
arbitrarily high levels, while a choice of one point from each of
successively higher levels gives a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Finite words over the non-basepoint letters of a pointed space. -/
inductive PointedWordTree {X : Type*} (o : X) where
  /-- The empty word. -/
  | root
  /-- Append one non-basepoint letter. -/
  | snoc (p : PointedWordTree o) (a : {x : X // x ≠ o})

namespace PointedWordTree

variable {X : Type*} {o : X}

instance : Nonempty (PointedWordTree o) := ⟨root⟩

/-- The length of a word. -/
def depth : PointedWordTree o → ℕ
  | root => 0
  | snoc p _ => depth p + 1

open scoped Classical in
/-- The copy of the pointed space attached at p. -/
def branch (p : PointedWordTree o) (a : X) : PointedWordTree o :=
  if h : a = o then p else snoc p ⟨a, h⟩

/-- The distinguished point of a branch is its attaching point. -/
@[simp] theorem branch_base (p : PointedWordTree o) : branch p o = p := by simp [branch]

/-- Every other point of a branch is a one-letter extension. -/
theorem branch_ne (p : PointedWordTree o) {a : X} (ha : a ≠ o) :
    branch p a = snoc p ⟨a, ha⟩ := by simp [branch, ha]

/-- Reading from the root, pad each finite word by an infinite tail
of basepoint letters. -/
def digit : PointedWordTree o → ℕ → X
  | root, _ => o
  | snoc p a, n => if n = depth p then a.val else digit p n

/-- Past the last letter only the basepoint occurs. -/
theorem digit_of_depth_le (p : PointedWordTree o) {n : ℕ} (h : depth p ≤ n) :
    digit p n = o := by
  induction p with
  | root => rfl
  | snoc p a ih =>
    change depth p + 1 ≤ n at h
    rw [digit, ite_eq_right (by omega)]
    exact ih (by omega)

/-- The basepoint appears precisely beyond the end of the word. -/
theorem digit_eq_base_iff (p : PointedWordTree o) (n : ℕ) :
    digit p n = o ↔ depth p ≤ n := by
  refine ⟨?_, digit_of_depth_le p⟩
  induction p with
  | root => exact fun _ ↦ Nat.zero_le _
  | snoc p a ih =>
    rw [digit, depth]
    split
    · exact fun h ↦ (a.property h).elim
    · intro h
      have := ih h
      omega

/-- Only one coordinate varies on each branch. -/
theorem digit_branch (p : PointedWordTree o) (a : X) (n : ℕ) :
    digit (branch p a) n = if n = depth p then a else digit p n := by
  by_cases h : a = o
  · subst a
    rw [branch_base]
    split
    · exact digit_of_depth_le _ (by omega)
    · rfl
  rw [branch_ne p h, digit]

/-- Distinct letters give distinct points in a branch. -/
theorem branch_injective (p : PointedWordTree o) : Function.Injective (branch p) := by
  intro a b h
  simpa [digit_branch] using congrArg (fun z ↦ digit z (depth p)) h

instance [Nontrivial X] : Nontrivial (PointedWordTree o) :=
  (branch_injective (root : PointedWordTree o)).nontrivial

private theorem depth_le_of_digit_eq {p q : PointedWordTree o} (he : digit p = digit q) :
    depth p ≤ depth q := by
  cases p with
  | root => exact Nat.zero_le _
  | snoc p a =>
    change depth p + 1 ≤ depth q
    by_contra! h
    have hz := digit_of_depth_le q (n := depth p) (by omega)
    rw [← he, digit, ite_eq_left rfl] at hz
    exact a.property hz

/-- The sequence of letters determines the word. -/
theorem digit_injective : Function.Injective (digit (o := o)) := by
  intro p q he
  induction p generalizing q with
  | root =>
    have h := depth_le_of_digit_eq he.symm
    cases q <;> simp_all [depth]
  | snoc p a ih =>
    have h := le_antisymm (depth_le_of_digit_eq he) (depth_le_of_digit_eq he.symm)
    cases q with
    | root => simp [depth] at h
    | snoc q b =>
      have hpq : depth p = depth q := Nat.succ.inj h
      have hab : a = b := Subtype.ext (by
        simpa [digit, hpq] using congrFun he (depth q))
      have hp : p = q := by
        apply ih
        funext n
        by_cases hn : n = depth q
        · rw [digit_of_depth_le p (by omega), digit_of_depth_le q (by omega)]
        simpa only [digit, hpq, ite_eq_right hn] using congrFun he n
      rw [hp, hab]

variable [TopologicalSpace X]

instance : TopologicalSpace (PointedWordTree o) :=
  ⨆ p : PointedWordTree o, coinduced (branch p) inferInstance

/-- The topology is final for the family of branches. -/
theorem isOpen_iff {U : Set (PointedWordTree o)} :
    IsOpen U ↔ ∀ p, IsOpen (branch p ⁻¹' U) :=
  isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_coinduced)

/-- The inclusion of every attached copy is continuous. -/
theorem continuous_branch (p : PointedWordTree o) : Continuous (branch p) :=
  continuous_def.mpr fun _ h ↦ isOpen_iff.mp h p

/-- Continuity out of the tree can be tested on each copy. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : PointedWordTree o → Y} :
    Continuous f ↔ ∀ p, Continuous (f ∘ branch p) :=
  continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom)

/-- Reading all the letters is continuous into the product topology. -/
theorem continuous_digit : Continuous (digit (o := o)) := by
  refine continuous_iff.mpr fun p ↦ continuous_pi fun n ↦ ?_
  simp only [Function.comp_apply, digit_branch]
  by_cases h : n = depth p
  · simp only [ite_eq_left h]
    exact continuous_id
  · simp only [ite_eq_right h]
    exact continuous_const

/-- Reading the next letter retracts the tree onto an attached copy. -/
theorem isEmbedding_branch (p : PointedWordTree o) : IsEmbedding (branch p) :=
  IsEmbedding.of_leftInverse (f := fun q : PointedWordTree o ↦ digit q (depth p))
    (fun a ↦ by simp [digit_branch])
    ((continuous_apply _).comp continuous_digit) (continuous_branch p)

/-- Every finite-depth stage of the tree over a T₁ space is closed. -/
theorem isClosed_depth_le [T1Space X] (n : ℕ) :
    IsClosed {p : PointedWordTree o | depth p ≤ n} := by
  simp_rw [← digit_eq_base_iff]
  exact isClosed_singleton.preimage ((continuous_apply n).comp continuous_digit)

/-- The branch at the root is the closed first stage. -/
theorem isClosedEmbedding_root [T1Space X] :
    IsClosedEmbedding (branch (root : PointedWordTree o)) := by
  refine ⟨isEmbedding_branch _, ?_⟩
  have he : range (branch (root : PointedWordTree o)) = {p | depth p ≤ 1} := by
    ext p
    constructor
    · rintro ⟨a, rfl⟩
      by_cases ha : a = o
      · subst a
        rw [branch_base]
        exact Nat.zero_le _
      rw [branch_ne _ ha]
      exact Nat.le_refl 1
    · intro hp
      cases p with
      | root => exact ⟨o, branch_base _⟩
      | snoc p a =>
        cases p with
        | root => exact ⟨a.val, branch_ne _ a.property⟩
        | snoc p b => simp [depth] at hp
  rw [he]
  exact isClosed_depth_le _

/-- A word is in its own copy and at most one other copy. The quotient
from the disjoint sum is therefore finite-to-one. -/
theorem symmetrizable [Develop.Symmetrizable X] : Develop.Symmetrizable (PointedWordTree o) := by
  let q : (Σ _ : PointedWordTree o, X) → PointedWordTree o := fun z ↦ branch z.1 z.2
  have hq : IsQuotientMap q := by
    refine ⟨isCoinducing_iff.mpr fun U ↦ ?_, fun p ↦ ⟨⟨p, o⟩, branch_base p⟩⟩
    exact isOpen_sigma_iff.trans isOpen_iff.symm
  have : Develop.Symmetrizable (Σ _ : PointedWordTree o, X) :=
    Develop.Symmetrizable.sigma fun _ ↦ inferInstance
  refine Develop.Symmetrizable.of_finite_fibres hq fun p ↦ ?_
  let tail : PointedWordTree o → (Σ _ : PointedWordTree o, X)
    | root => ⟨root, o⟩
    | snoc r a => ⟨r, a⟩
  refine ((finite_singleton (tail p)).insert ⟨p, o⟩).subset ?_
  rintro ⟨r, a⟩ h
  change branch r a = p at h
  subst p
  by_cases ha : a = o
  · subst a
    rw [branch_base]
    exact Or.inl rfl
  rw [branch_ne r ha]
  exact Or.inr rfl

/-- A metrizable space gives a symmetrizable tree. -/
theorem symmetrizable_of_metrizable [MetrizableSpace X] :
    Develop.Symmetrizable (PointedWordTree o) := by
  have : Develop.Developable X := Develop.metric
  have : Develop.Semi X := Develop.semi
  have : Develop.Symmetrizable X := Develop.symm
  exact symmetrizable

/-- The tree is symmetrizable precisely when its base is. -/
theorem symmetrizable_iff :
    Develop.Symmetrizable (PointedWordTree o) ↔ Develop.Symmetrizable X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ symmetrizable⟩
  have := Develop.t1 (X := PointedWordTree o)
  have : T1Space X := (isEmbedding_branch (root : PointedWordTree o)).t1Space
  exact Develop.Symmetrizable.of_isClosedEmbedding (isClosedEmbedding_root (o := o))

/-- A Hausdorff base gives a Hausdorff tree by the continuous injection
into its countable power. -/
theorem t2Space [T2Space X] : T2Space (PointedWordTree o) :=
  T2Space.of_injective_continuous digit_injective continuous_digit

/-- The tree is path connected if each point of the base can be joined
to the basepoint. -/
theorem pathConnected [PathPreconnectedSpace X] : PathConnectedSpace (PointedWordTree o) := by
  have h (p : PointedWordTree o) : Joined root p := by
    induction p with
    | root => exact .refl _
    | snoc p a ih =>
      have hj := (PathPreconnectedSpace.joined o a.val).map (continuous_branch p)
      rw [branch_base, branch_ne p a.property] at hj
      exact ih.trans hj
  exact ⟨inferInstance, fun p q ↦ (h p).symm.trans (h q)⟩

/-- A path connected Hausdorff base gives an arc connected tree. -/
theorem arcConnected [T2Space X] [PathPreconnectedSpace X] :
    ArcConnectedSpace (PointedWordTree o) := by
  have := t2Space (o := o)
  have := pathConnected (o := o)
  have : InjectivelyPathConnectedSpace (PointedWordTree o) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  infer_instance

/-- Path components of open sets are open by the branchwise test. -/
theorem locallyPathConnected [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (PointedWordTree o) :=
  locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun p _ h ↦
    isOpen_iff.mpr fun q ↦ open_preimage_pathComponentIn (continuous_branch q) h p

/-- Local path connectedness of a Hausdorff base gives local arc connectedness. -/
theorem locallyArcConnected [T2Space X] [LocallyPathConnectedSpace X] :
    LocallyArcConnectedSpace (PointedWordTree o) := by
  have := t2Space (o := o)
  have := locallyPathConnected (o := o)
  have : LocallyInjectivelyPathConnectedSpace (PointedWordTree o) :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  infer_instance

/-- At a nonisolated basepoint, any nonempty open set reaches
arbitrarily high levels of the tree. -/
theorem exists_mem_of_depth_gt (ho : ¬ IsOpen ({o} : Set X)) {U : Set (PointedWordTree o)}
    (hu : IsOpen U) (hne : U.Nonempty) (n : ℕ) : ∃ p ∈ U, n < depth p := by
  have next (p : PointedWordTree o) (hp : p ∈ U) : ∃ q ∈ U, depth p < depth q := by
    have h : ¬ branch p ⁻¹' U ⊆ {o} := by
      intro hs
      have he := Subset.antisymm hs (singleton_subset_iff.mpr (by simpa using hp))
      exact ho (he ▸ isOpen_iff.mp hu p)
    obtain ⟨a, ha, hne⟩ := not_subset.mp h
    refine ⟨branch p a, ha, ?_⟩
    rw [branch_ne p hne, depth]
    exact Nat.lt_succ_self _
  induction n with
  | zero =>
    obtain ⟨p, hp⟩ := hne
    obtain ⟨q, hq, hgt⟩ := next p hp
    exact ⟨q, hq, lt_of_le_of_lt (Nat.zero_le _) hgt⟩
  | succ n ih =>
    obtain ⟨p, hp, hgt⟩ := ih
    obtain ⟨q, hq, hq'⟩ := next p hp
    exact ⟨q, hq, lt_of_le_of_lt hgt hq'⟩

/-- The finite-depth stages are nowhere dense at a nonisolated basepoint. -/
theorem isMeagre_univ [T1Space X] (ho : ¬ IsOpen ({o} : Set X)) :
    IsMeagre (univ : Set (PointedWordTree o)) := by
  have he : (⋃ n, {p : PointedWordTree o | depth p ≤ n}) = univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨depth p, Nat.le_refl _⟩
  rw [← he]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [(isClosed_depth_le n).isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro p hp
  obtain ⟨q, hq, hgt⟩ := exists_mem_of_depth_gt ho isOpen_interior ⟨p, hp⟩ n
  exact hgt.not_ge (interior_subset hq)

/-- Any sequence whose depths tend to infinity has closed range. -/
theorem isClosed_range_of_depth [T1Space X] {u : ℕ → PointedWordTree o}
    (hu : Tendsto (depth ∘ u) atTop atTop) : IsClosed (range u) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro p
  rw [preimage_compl, isOpen_compl_iff]
  have hf : {n | depth (u n) ≤ depth p + 1}.Finite := by
    rw [← compl_compl {n | depth (u n) ≤ depth p + 1}, ← mem_cofinite, Nat.cofinite_eq_atTop]
    exact (hu.eventually (eventually_gt_atTop (depth p + 1))).mono fun _ h ↦ h.not_ge
  refine (((hf.image u).preimage
    (branch_injective p).injOn).subset ?_).isClosed
  rintro a ⟨n, hn⟩
  refine ⟨n, ?_, hn⟩
  change depth (u n) ≤ depth p + 1
  rw [hn]
  by_cases ha : a = o
  · subst a
    rw [branch_base]
    exact Nat.le_succ _
  rw [branch_ne p ha, depth]

/-- A countable family of nonempty open sets can be defeated at any
point by selecting a closed set of points of increasing minimum depth. -/
theorem uncountable_localPiBase [T1Space X] (ho : ¬ IsOpen ({o} : Set X))
    {p : PointedWordTree o} {B : Set (Set (PointedWordTree o))}
    (hb : Sapirovskii.IsLocalPiBase p B) : ¬ B.Countable := by
  intro hc
  obtain ⟨V, hv, _⟩ := hb.2 _ isOpen_univ (mem_univ p)
  obtain ⟨U, hu⟩ := hc.exists_eq_range ⟨V, hv⟩
  have h (n : ℕ) := hb.1 (U n) (hu.symm ▸ mem_range_self n)
  choose u hm hd using fun n ↦
    exists_mem_of_depth_gt ho (h n).1 (h n).2 (max n (depth p))
  have hcl := isClosed_range_of_depth (u := u) (tendsto_atTop_mono
    (fun n ↦ (le_max_left _ _).trans (hd n).le) tendsto_id)
  have hp : p ∉ range u := by
    rintro ⟨n, hn⟩
    have hn' := (le_max_right _ _).trans_lt (hd n)
    exact hn'.ne (congrArg depth hn.symm)
  obtain ⟨W, hw, hs⟩ := hb.2 _ hcl.isOpen_compl hp
  obtain ⟨n, rfl⟩ := show W ∈ range U from hu ▸ hw
  exact hs (hm n) (mem_range_self n)

/-- The tree over a T₁ base with a nonisolated basepoint does not have
countable π-character. -/
theorem not_countablePiCharacter [T1Space X] (ho : ¬ IsOpen ({o} : Set X)) :
    ¬ CountablePiCharacter (PointedWordTree o) := by
  rintro ⟨h⟩
  obtain ⟨_, hb, hc⟩ := h root
  exact uncountable_localPiBase ho hb hc

end PointedWordTree

end TopologyByExample
