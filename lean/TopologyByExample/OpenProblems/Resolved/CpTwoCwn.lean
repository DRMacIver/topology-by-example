/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBaturov
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Two collectionwise normal pieces of Cₚ(K)

The pieces need only separate closed discrete subsets. When both are dense,
each meets any closed discrete set in at most countably many points by ccc.
If one is not dense, the other contains a nonempty open set. This patch
already meets each closed discrete set in countably many points. Countably
many translates cover the whole function space. Now apply Baturov's theorem.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpBaturov

open TkachukCpOpenProblems

private theorem weaken {X : Type} [TopologicalSpace X] [T1Space X] (h : IsCollectionwiseNormal X) :
    IsCollectionwiseHausdorff X := by
  intro D hc hd
  have fam : IsDiscreteFamily (fun d : D ↦ ({d.val} : Set X)) := by
    intro x
    have cl := isClosed_of_subset_discrete_closed (show D \ {x} ⊆ D from sdiff_subset) hd hc
    refine ⟨_, cl.isOpen_compl, fun h ↦ h.2 rfl, ?_⟩
    rintro a b ⟨_, ha, rfl⟩ ⟨_, hb, rfl⟩
    apply Subtype.ext
    have ea : a.val = x := Classical.byContradiction fun h ↦ ha ⟨a.property, h⟩
    have eb : b.val = x := Classical.byContradiction fun h ↦ hb ⟨b.property, h⟩
    exact ea.trans eb.symm
  obtain ⟨U, hu, hd⟩ := h _ _ (fun _ ↦ isClosed_singleton) fam
  exact ⟨U, fun d ↦ ⟨(hu d).1, (hu d).2 rfl⟩, hd⟩

variable {K : Type} [TopologicalSpace K]

private theorem ccc [T35Space K] :
    ∀ S : Set (Set (CpSpace K)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have h : IsDenseInducing (Subtype.val : CpSpace K → K → ℝ) := by
    refine ⟨⟨rfl⟩, ?_⟩
    refine (PointwiseFunctionSpace.denseRange_toFun (X := K) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  exact ccc_of_isDenseInducing h (ccc_pi_of_separable (Y := fun _ : K ↦ ℝ))

private theorem local_count [T35Space K] {D Y U : Set (CpSpace K)}
    (hc : IsClosed D) (hd : IsDiscrete D) (hy : IsCollectionwiseHausdorff Y)
    (ho : IsOpen U) (hu : U ⊆ closure Y) : (D ∩ U ∩ Y).Countable := by
  classical
  let E := (Subtype.val : Y → CpSpace K) ⁻¹' (D ∩ U)
  have ce : IsClosed E :=
    (isClosed_of_subset_discrete_closed inter_subset_left hd hc).preimage continuous_subtypeVal
  have de : IsDiscrete E := (hd.mono inter_subset_left).preimage continuous_subtypeVal.continuousOn
    Subtype.val_injective
  obtain ⟨W, hw, hdis⟩ := hy E ce de
  choose V hv hvw using fun d ↦ isOpen_induced_iff.mp (hw d).1
  let T (d : E) := V d ∩ U
  have op (d) : IsOpen (T d) := (hv d).inter ho
  have mem (d : E) : d.val.val ∈ T d := by
    refine ⟨?_, d.property.2⟩
    change d.val ∈ (Subtype.val : Y → CpSpace K) ⁻¹' V d
    rw [hvw]
    exact (hw d).2
  have dis : Pairwise (fun d d' ↦ Disjoint (T d) (T d')) := by
    intro a b hn
    apply disjoint_left.mpr
    intro x ha hb
    obtain ⟨y, ⟨hy₁, hy₂⟩, hY⟩ := mem_closure_iff.mp (hu ha.2) _ ((op a).inter (op b))
      ⟨ha, hb⟩
    have m : (⟨y, hY⟩ : Y) ∈ W a := by rw [← hvw]; exact hy₁.1
    apply disjoint_left.mp (hdis hn) m
    rw [← hvw]; exact hy₂.1
  have inj : Function.Injective T := by
    intro a b eq
    by_contra hn
    exact disjoint_left.mp (dis hn) (mem a) (eq ▸ mem a)
  have hr : (range T).Countable := by
    refine ccc _ (forall_mem_range.mpr fun a ↦ ⟨op a, _, mem a⟩) ?_
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    exact dis (fun e ↦ h (congrArg T e))
  have : Countable E := countable_univ_iff.mp
    ((hr.preimage inj).mono fun x _ ↦ show T x ∈ range T from mem_range_self x)
  refine (countable_range (fun a : E ↦ a.val.val)).mono ?_
  rintro x ⟨h, hY⟩
  exact ⟨⟨⟨x, hY⟩, h⟩, rfl⟩

private noncomputable def shift (z c : CpSpace K) : CpSpace K ≃ₜ CpSpace K where
  toFun x := ⟨z.val + x.val - c.val, (z.property.add x.property).sub c.property⟩
  invFun y := ⟨y.val + c.val - z.val, (y.property.add c.property).sub z.property⟩
  left_inv x := Subtype.ext (show z.val + x.val - c.val + c.val - z.val = x.val by abel)
  right_inv y := Subtype.ext (show z.val + (y.val + c.val - z.val) - c.val = y.val by abel)
  continuous_toFun :=
    ((continuous_const.add continuous_subtypeVal).sub continuous_const).subtype_mk _
  continuous_invFun :=
    ((continuous_subtypeVal.add continuous_const).sub continuous_const).subtype_mk _

private theorem translate {U : Set (CpSpace K)} (hu : IsOpen U) {z : CpSpace K} (hz : z ∈ U) :
    ∃ C : Set (CpSpace K), C.Countable ∧ ∀ x, ∃ c ∈ C, shift z c x ∈ U := by
  classical
  have hi : IsInducing (Subtype.val : CpSpace K → K → ℝ) := ⟨rfl⟩
  obtain ⟨W, hw, hw'⟩ := hi.isOpen_iff.mp hu
  obtain ⟨S, V, hv, hs⟩ := isOpen_pi_iff.mp hw z.val ((Set.ext_iff.mp hw' _).mpr hz)
  let p (x : CpSpace K) (s : S) := x.val s.val
  obtain ⟨D, hd, hr, h⟩ := exists_countable_dense_subset (range p)
  have := hd.to_subtype
  choose f hf using fun d : D ↦ hr d.property
  refine ⟨range f, countable_range _, fun x ↦ ?_⟩
  let P (s : S) := {t : S → ℝ | z.val s.val + x.val s.val - t s ∈ V s.val}
  have op : IsOpen (⋂ s, P s) :=
    isOpen_iInter_of_finite fun s ↦ (hv _ s.property).1.preimage
      (continuous_const.sub (continuous_apply (A := fun _ : S ↦ ℝ) s))
  have mem : p x ∈ ⋂ s, P s := by
    apply mem_iInter.mpr
    intro s
    change z.val s.val + x.val s.val - x.val s.val ∈ V s.val
    rw [add_sub_cancel_right]
    exact (hv _ s.property).2
  obtain ⟨t, ht, htd⟩ := mem_closure_iff.mp (h (mem_range_self x)) _ op mem
  let d : D := ⟨t, htd⟩
  refine ⟨f d, mem_range_self _, (Set.ext_iff.mp hw' _).mp (hs fun i hi ↦ ?_)⟩
  change z.val i + x.val i - p (f d) ⟨i, hi⟩ ∈ V i
  rw [hf]
  exact mem_iInter.mp ht ⟨i, hi⟩

private theorem patch [T35Space K] {D Y U : Set (CpSpace K)}
    (hc : IsClosed D) (hd : IsDiscrete D) (hy : IsCollectionwiseHausdorff Y)
    (ho : IsOpen U) (hu : U ⊆ Y) (hn : U.Nonempty) : D.Countable := by
  obtain ⟨z, hz⟩ := hn
  obtain ⟨C, hC, cover⟩ := translate ho hz
  let E (c) := (shift z c '' D) ∩ U ∩ Y
  have count (c : CpSpace K) : (E c).Countable :=
    local_count ((shift z c).isClosedMap _ hc) (hd.image (shift z c).isInducing)
      hy ho (hu.trans subset_closure)
  refine (hC.biUnion (t := fun c _ ↦ shift z c ⁻¹' E c) fun c _ ↦
    (count c).preimage (shift z c).injective).mono fun x hx ↦ ?_
  obtain ⟨c, h, h'⟩ := cover x
  exact mem_iUnion₂.mpr ⟨c, h, ⟨mem_image_of_mem _ hx, h'⟩, hu h'⟩

/-- Two collectionwise Hausdorff subspaces covering the function space
already imply countable extent. Compactness of the domain is unnecessary here. -/
public theorem extent [T35Space K] (A B : Set (CpSpace K)) (hab : A ∪ B = univ)
    (ha : IsCollectionwiseHausdorff A) (hb : IsCollectionwiseHausdorff B)
    (D : Set (CpSpace K)) (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  have other {Y Z : Set (CpSpace K)} (he : Y ∪ Z = univ)
      (h : ¬ Dense Y) (hz : IsCollectionwiseHausdorff Z) : D.Countable := by
    obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x, x ∈ closure Y from h)
    refine patch hc hd hz isClosed_closure.isOpen_compl (fun y hy ↦ ?_) ⟨x, hx⟩
    have h' : y ∈ Y ∪ Z := by rw [he]; trivial
    exact h'.resolve_left fun h ↦ hy (subset_closure h)
  by_cases hA : Dense A
  · by_cases hB : Dense B
    · have a := local_count hc hd ha isOpen_univ (fun x _ ↦ hA x)
      have b := local_count hc hd hb isOpen_univ (fun x _ ↦ hB x)
      have h := a.union b
      rwa [← inter_union_distrib_left, hab, inter_univ, inter_univ] at h
    exact other (by rwa [union_comm]) hB ha
  exact other hab hA hb

/-- Over a compact domain two collectionwise Hausdorff pieces force the
whole function space to be Lindelöf. -/
public theorem two_lindelof [T35Space K] [CompactSpace K] (A B : Set (CpSpace K))
    (hab : A ∪ B = univ) (ha : IsCollectionwiseHausdorff A) (hb : IsCollectionwiseHausdorff B) :
    LindelofSpace (CpSpace K) := by
  have : T1Space (CpSpace K) := inferInstanceAs (T1Space {f : K → ℝ // Continuous f})
  exact lindelof (Subtype.val : CpSpace K → K → ℝ) ⟨rfl⟩ (fun x ↦ x.property)
    (extent A B hab ha hb)

/-- TBE-OP-3898. Two collectionwise normal subspaces covering Cₚ(K), K
compact Hausdorff, force Cₚ(K) to be Lindelöf and hence normal. -/
public theorem op3898 : CompactCpUnionTwoCwnIsNormal := by
  intro X _ A B _ _ _ hab ha hb
  have : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})
  have := two_lindelof A B hab (weaken ha) (weaken hb)
  infer_instance

end TopologyByExample.OpenProblems.Resolved.CpBaturov
