/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube
public import TopologyByExample.Cardinals.SpacesGchCore

/-!
# `TopologyByExample.Cardinals.SparseTwin001`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.BranchCubeLindelof
section _Consolidated_001

/-!
# The labelled branch space is Lindelöf

Use induction on the cut to cover the union of all levels up to that cut.
A countable cover of the last level by basic cylinders mentions only countably
many branches. For each pair separated at the cut with equal labels, mark
one coordinate where they differ. Induction handles the initial segments
through the marked coordinates. On the remaining levels the named branches
induce the same partition as at the last level, so the cylinders still cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

variable {K I J : Type} [LinearOrder I]

/-- Reindex the finite-support points of a cardinal cube to any given index set. -/
theorem isSigmaCompact_finSupp (J : Type) : IsSigmaCompact (finSupp J) := by
  let e : (#J).out ≃ J := Cardinal.outMkEquiv
  let F : SigmaZero (#J) → J → Bool := fun x j ↦ x.val (e.symm j)
  have hF : Continuous F := continuous_pi fun j ↦
    (continuous_apply (e.symm j)).comp continuous_subtypeVal
  have hr : range F = finSupp J := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property.preimage e.symm.injective.injOn
    · intro hx
      have hf : {j | x j = true}.Finite := hx
      refine ⟨⟨x ∘ e, hf.preimage e.injective.injOn⟩, ?_⟩
      funext i
      simp [F]
  rw [← hr]
  exact isSigmaCompact_range hF

/-- A level is the continuous image of its finite-support cube. -/
theorem isSigmaCompact_level (K : Type) (a : WithTop I) : IsSigmaCompact (level K a) :=
  (isSigmaCompact_finSupp (Node K a)).image
    (continuous_pi fun x ↦ continuous_apply (proj a x))

/-- A countable family of basic cylinders refining a cover mentions only countably
many coordinates. Consequently it covers all points agreeing on those coordinates
with some point of the given Lindelöf set. -/
theorem cover_on_coordinates {ι : Type} {s : Set (J → Bool)} (hs : IsLindelof s)
    (U : ι → Set (J → Bool)) (hU : ∀ i, IsOpen (U i)) (hcov : s ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ S : Set J, S.Countable ∧
      ∀ x ∈ s, ∀ y, EqOn y x S → y ∈ ⋃ i ∈ t, U i := by
  have hcyl (x : s) : ∃ (i : ι) (F : Finset J), ∀ y, EqOn y x.val (F : Set J) → y ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
    obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp (hU i) x.val hi
    refine ⟨i, F, fun y hy ↦ hsub fun j hj ↦ ?_⟩
    rw [hy hj]
    exact (hV j hj).2
  choose i F hF using hcyl
  let C (x : s) := ⋂ j ∈ F x, {y : J → Bool | y j = x.val j}
  have hop (x : s) : IsOpen (C x) := isOpen_biInter_finset fun j _ ↦
    (isOpen_discrete ({x.val j} : Set Bool)).preimage
      (show Continuous (fun y : J → Bool ↦ y j) from continuous_apply j)
  have hsub : s ⊆ ⋃ x, C x := fun x hx ↦ mem_iUnion.mpr
    ⟨⟨x, hx⟩, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  obtain ⟨T, hT, hcover⟩ := hs.elim_countable_subcover C hop hsub
  refine ⟨i '' T, hT.image _, ⋃ x ∈ T, (F x : Set J),
    hT.biUnion (fun x _ ↦ (F x).finite_toSet.countable), ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hcover hx)
  refine mem_biUnion (mem_image_of_mem i hz) (hF z y ?_)
  intro j hj
  exact (hy (mem_biUnion hz hj)).trans (mem_iInter₂.mp hxz j hj)

/-- For countably many branches, countably many coordinates suffice to
distinguish every pair separated by the given cut. -/
private theorem separating_cuts (a : WithTop I) {S : Set (Branch K I)} (hS : S.Countable) :
    ∃ E : Set (WithTop I), E.Countable ∧ (∀ e ∈ E, e < a) ∧
      ∀ b : WithTop I, (∀ e ∈ E, e < b) →
        ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y := by
  have : Countable S := hS.to_subtype
  let P := {p : S × S // p.1.val.1 = p.2.val.1 ∧ proj a p.1.val ≠ proj a p.2.val}
  have hdiff (p : P) : ∃ i : {i : I // (i : WithTop I) < a},
      p.val.1.val.2 i ≠ p.val.2.val.2 i := by
    by_contra! h
    exact p.property.2 (Prod.ext p.property.1 (funext h))
  choose i hi using hdiff
  let cut (p : P) : WithTop I := (i p).val
  refine ⟨range cut, countable_range _, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (i p).property
  · intro b hb x hx y hy hxy
    by_contra hne
    have hfst := congrArg Prod.fst hxy
    let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), hfst, hne⟩
    exact hi p (congrFun (congrArg Prod.snd hxy) ⟨(i p).val, hb _ (mem_range_self p)⟩)

/-- If two cuts induce the same partition on the named branches, any point
from the earlier level can be matched on those branches at the later level. -/
private theorem match_on {a b : WithTop I} (hba : b ≤ a) {S : Set (Branch K I)}
    (hpart : ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y)
    {y : Branch K I → Bool} (hy : y ∈ level K b) :
    ∃ x ∈ level K a, EqOn y x S := by
  classical
  obtain ⟨f, hf, rfl⟩ := hy
  let D := proj a '' {x ∈ S | f (proj b x) = true}
  let truncate : Node K a → Node K b :=
    fun p ↦ (p.1, fun i ↦ p.2 ⟨i.val, i.property.trans_le hba⟩)
  have hD : D.Finite := by
    have him : (truncate '' D).Finite := by
      refine (show {z | f z = true}.Finite from hf).subset ?_
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      exact hx.2
    apply him.of_finite_image
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
    exact hpart x hx.1 y hy.1 h
  let g (z : Node K a) := decide (z ∈ D)
  have hg : g ∈ finSupp (Node K a) := by
    simpa only [finSupp, mem_ofPred_eq, g, decide_eq_true_eq, ofPred_mem_eq] using hD
  refine ⟨g ∘ proj a, mem_image_of_mem _ hg, ?_⟩
  intro x hx
  change f (proj b x) = decide (proj a x ∈ D)
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  constructor
  · intro h
    exact ⟨x, ⟨hx, h⟩, rfl⟩
  · rintro ⟨y, hy, heq⟩
    rw [← proj_eq_of_le hba heq]
    exact hy.2

/-- Over any well-ordered set of coordinates, the union of all levels is Lindelöf. -/
theorem lindelof (K I : Type) [LinearOrder I] [WellFoundedLT I] :
    IsLindelof (carrier K I) := by
  let A (a : WithTop I) := ⋃ b ≤ a, level K b
  suffices hall : ∀ a, IsLindelof (A a) by simpa [carrier, A] using hall ⊤
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    apply isLindelof_of_countable_subcover
    intro ι U hU hcov
    have hlast : level K a ⊆ A a := fun _ hy ↦ mem_iUnion₂.mpr ⟨a, le_rfl, hy⟩
    obtain ⟨t, ht, S, hS, htS⟩ := cover_on_coordinates
      (isSigmaCompact_level K a).isLindelof U hU (hlast.trans hcov)
    obtain ⟨E, hE, hlt, hpart⟩ := separating_cuts a hS
    have hprev : IsLindelof (⋃ e ∈ E, A e) :=
      hE.isLindelof_biUnion fun e he ↦ ih e (hlt e he)
    have hsub : (⋃ e ∈ E, A e) ⊆ A a := by
      intro y hy
      obtain ⟨e, he, hye⟩ := mem_iUnion₂.mp hy
      obtain ⟨b, hbe, hyb⟩ := mem_iUnion₂.mp hye
      exact mem_iUnion₂.mpr ⟨b, hbe.trans (hlt e he).le, hyb⟩
    obtain ⟨r, hr, hrcov⟩ := hprev.elim_countable_subcover U hU (hsub.trans hcov)
    refine ⟨t ∪ r, ht.union hr, ?_⟩
    intro y hy
    obtain ⟨b, hba, hyb⟩ := mem_iUnion₂.mp hy
    by_cases hb : ∀ e ∈ E, e < b
    · obtain ⟨x, hx, hyx⟩ := match_on hba (hpart b hb) hyb
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (htS x hx y hyx)
      exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hyi
    · push Not at hb
      obtain ⟨e, he, hbe⟩ := hb
      have hye : y ∈ A e := mem_iUnion₂.mpr ⟨b, hbe, hyb⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hrcov (mem_biUnion he hye))
      exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hyi

end TopologyByExample.Cardinals.BranchCube

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.BranchCubeSize
section _Consolidated_002

/-!
# Cardinality, spread and cellularity of the labelled branch cube

Each level is bounded in size by its node set. The points supported on individual
branches form a discrete subspace. Together these yield the exact cardinality.
The whole space is dense in the ambient cube, hence has countable cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- A finite-support binary function is determined by its finite support. -/
theorem mk_finSupp_le (J : Type) [Infinite J] : #(finSupp J) ≤ #J := by
  classical
  let S : finSupp J → Finset J := fun f ↦ f.property.toFinset
  refine le_trans ?_ (mk_finset_of_infinite J).le
  apply mk_le_of_injective (f := S)
  intro f g h
  apply Subtype.ext
  funext i
  have he : i ∈ S f ↔ i ∈ S g := by rw [h]
  apply Bool.eq_iff_iff.mpr
  exact f.property.mem_toFinset.symm.trans (he.trans g.property.mem_toFinset)

/-- A level has at most as many points as nodes, for an infinite label set. -/
theorem mk_level_le (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) (hk : ℵ₀ ≤ #K) :
    #(level K a) ≤ #(Node K a) := by
  have : Infinite K := aleph0_le_mk_iff.mp hk
  exact mk_image_le.trans (mk_finSupp_le (Node K a))

/-- Every node lies on a full branch. -/
theorem proj_surjective (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) :
    Function.Surjective (proj (K := K) a) := by
  rintro ⟨k, f⟩
  refine ⟨(k, fun i ↦ if h : (i : WithTop I) < a then f ⟨i, h⟩ else false), ?_⟩
  exact Prod.ext rfl (funext fun i ↦ dite_eq_left i.property)

/-- The label does not increase the cardinality of the branch set. -/
theorem mk_branch (K I : Type) (hk : ℵ₀ ≤ #K) (hbig : #K < 2 ^ #I) :
    #(Branch K I) = 2 ^ #I := by
  rw [Branch, mk_prod, mk_arrow, mk_bool, lift_id, lift_id, lift_id, lift_id,
    mul_eq_max hk (hk.trans hbig.le), max_eq_right hbig.le]

/-- A point supported on a single full branch. -/
noncomputable def single {K I : Type} [LinearOrder I] (x : Branch K I) : carrier K I := by
  classical
  refine ⟨fun y ↦ decide (y = x), finSupp_subset ?_⟩
  simp [finSupp]

/-- Single-branch supports distinguish all branches. -/
theorem single_injective {K I : Type} [LinearOrder I] :
    Function.Injective (single (K := K) (I := I)) := by
  intro x y h
  simpa [single] using congrFun (congrArg Subtype.val h) x

/-- Counting the levels gives an upper bound attained by the singleton supports. -/
theorem mk_carrier (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    #(carrier K I) = 2 ^ #I := by
  have hb := mk_branch K I hk hbig
  have hcuts : #(WithTop I) ≤ #K := by
    change #(Option I) ≤ #K
    rw [mk_option]
    exact (add_le_add hi (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk)
  have hlevel (a : WithTop I) : #(level K a) ≤ 2 ^ #I :=
    (mk_level_le K a hk).trans ((mk_le_of_surjective (proj_surjective K a)).trans_eq hb)
  refine le_antisymm ?_ (hb.ge.trans (mk_le_of_injective single_injective))
  exact (mk_iUnion_le (level K)).trans
    ((mul_le_mul' (hcuts.trans hbig.le) (ciSup_le' hlevel)).trans_eq
      (mul_eq_self (hk.trans hbig.le)))

/-- The branch cube has as many points as the set of binary branches. -/
theorem card_eq (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    card (carrier K I) = 2 ^ #I := by
  rw [card, mk_carrier K I hk hi hbig, max_eq_right (hk.trans hbig.le)]

/-- The points supported on individual branches are separated by coordinate cylinders,
giving a discrete family of full cardinality. -/
noncomputable def discreteWitness (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    DiscreteWitness (carrier K I) where
  idx := Branch K I
  pt := single
  openSet x := {f : carrier K I | f.val x = true}
  isOpen_openSet x :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply x : Continuous fun f : Branch K I → Bool ↦ f x).comp
        (continuous_subtypeVal : Continuous fun f : carrier K I ↦ f.val))
  mem_openSet_iff x y := by
    change (single x).val y = true ↔ x = y
    simp only [single, decide_eq_true_eq]
    exact eq_comm
  mk_idx_eq := (mk_branch K I hk hbig).trans (mk_carrier K I hk hi hbig).symm
  infinite := aleph0_le_mk_iff.mp ((hk.trans hbig.le).trans_eq (mk_carrier K I hk hi hbig).symm)

/-- Restrict a point of a cylinder to its finitely many specified coordinates. -/
theorem dense_finSupp (J : Type) : Dense (finSupp J) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨f, hf⟩
  obtain ⟨s, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
  refine ⟨fun i ↦ if i ∈ s then f i else false, hsub ?_, ?_⟩
  · intro i hi
    simpa only [ite_eq_left (show i ∈ s from hi)] using (ht i hi).2
  · refine s.finite_toSet.subset fun i hi ↦ ?_
    by_contra h
    simp [show i ∉ s from h] at hi

/-- The carrier contains the dense finite-support subspace. -/
theorem dense_carrier (K I : Type) [LinearOrder I] : Dense (carrier K I) :=
  (dense_finSupp _).mono finSupp_subset

/-- Every branch cube inherits countable cellularity from the full Cantor cube. -/
theorem cellularity_eq (K I : Type) [LinearOrder I] : cellularity (carrier K I) = ℵ₀ := by
  let B := Branch K I
  have e : (B → Bool) ≃ₜ CantorCube (#B) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (Cardinal.outMkEquiv (α := B)).symm
  rw [cellularity_dense_subtype (dense_carrier K I)]
  exact (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)

end TopologyByExample.Cardinals.BranchCube

end
end _Consolidated_002
