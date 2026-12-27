/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StackSpace
import Mathlib.Tactic

/-!
# Bridges between a space and the members of a closed cover

Let `C c` be a finite closed cover of a compact Hausdorff space `S`. We join a copy of `S` with
copies of the sets `C c` by bridges, which are products of an interval and a zero-dimensional space
of ultrafilters. An ultrafilter is a point of an end via its limit. So the space consists of copies
of `S` and of the sets `C c`, and of a one-dimensional part.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

namespace Splits

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]

theorem isClosedEmbedding_of_injOn {f : X → Y} (hf : Continuous f) {F : Set X} (hF : IsClosed F)
    (h : InjOn f F) : IsClosedEmbedding fun x : F ↦ f x.val := by
  have := isCompact_iff_compactSpace.1 hF.isCompact
  exact (hf.comp continuous_subtypeVal).isClosedEmbedding fun x y hxy ↦
    Subtype.ext (h x.property y.property hxy)

omit [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y] in
theorem range_restrict (f : X → Y) (F : Set X) : range (fun x : F ↦ f x.val) = f '' F := by
  ext
  simp

theorem cut_of_injOn {f : X → Y} (hf : Continuous f) {F : Set X} (hF : IsClosed F)
    (h : InjOn f F) {k : ℕ} (hk : Cut k (f '' F)) : Cut k F := by
  have h1 := cut_preimage (S := univ) (isClosedEmbedding_of_injOn hf hF h)
    (by rwa [image_univ, range_restrict])
  have h2 := cut_image hF.isClosedEmbedding_subtypeVal h1
  rwa [image_univ, Subtype.range_coe] at h2

theorem cut_image_injOn {f : X → Y} (hf : Continuous f) {F : Set X} (hF : IsClosed F)
    (h : InjOn f F) {k : ℕ} (hk : Cut k F) : Cut k (f '' F) := by
  have h1 := cut_preimage (S := univ) hF.isClosedEmbedding_subtypeVal
    (by rwa [image_univ, Subtype.range_coe])
  have h2 := cut_image (isClosedEmbedding_of_injOn hf hF h) h1
  rwa [image_univ, range_restrict] at h2

theorem isPreconnected_of_injOn {f : X → Y} (hf : Continuous f) {F : Set X} (hF : IsClosed F)
    (h : InjOn f F) (hk : IsPreconnected (f '' F)) : IsPreconnected F := by
  have h1 : IsPreconnected (univ : Set F) := by
    rw [← (isClosedEmbedding_of_injOn hf hF h).isInducing.isPreconnected_image, image_univ,
      range_restrict]
    exact hk
  have h2 := h1.image _ continuous_subtypeVal.continuousOn
  rwa [image_univ, Subtype.range_coe] at h2

end Splits

namespace Bridge

variable {S ι : Type} [TopologicalSpace S] [TopologicalSpace ι] (C : ι → Set S)

/-- The products before the identifications at the ends. -/
abbrev Pre : Type := {w : ι × I × Ultrafilter S // C w.1 ∈ w.2.2}

variable {C}

/-- The limit of the ultrafilter. -/
noncomputable def rho (w : Pre C) : S := Splits.ultraLim S w.val.2.2

/-- The time of a point. -/
def tau (w : Pre C) : I := w.val.2.1

/-- The number of the bridge. -/
def arm (w : Pre C) : ι := w.val.1

variable (C) in
/-- The identification at the ends of the bridges. -/
def ends : Setoid (Pre C) where
  r x y := x = y ∨ rho x = rho y ∧ (tau x = 0 ∧ tau y = 0 ∨
    arm x = arm y ∧ tau x = 1 ∧ tau y = 1)
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3, h4⟩⟩)
      · exact .inl rfl
      · exact .inr ⟨h1.symm, .inl ⟨h3, h2⟩⟩
      · exact .inr ⟨h1.symm, .inr ⟨h2.symm, h4, h3⟩⟩
    · rintro x y z (rfl | ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3, h4⟩⟩) (rfl | ⟨h1', ⟨h2', h3'⟩ | ⟨h2', h3', h4'⟩⟩)
      · exact .inl rfl
      · exact .inr ⟨h1', .inl ⟨h2', h3'⟩⟩
      · exact .inr ⟨h1', .inr ⟨h2', h3', h4'⟩⟩
      · exact .inr ⟨h1, .inl ⟨h2, h3⟩⟩
      · exact .inr ⟨h1.trans h1', .inl ⟨h2, h3'⟩⟩
      · exact (zero_ne_one (h3.symm.trans h3')).elim
      · exact .inr ⟨h1, .inr ⟨h2, h3, h4⟩⟩
      · exact (zero_ne_one (h2'.symm.trans h4)).elim
      · exact .inr ⟨h1.trans h1', .inr ⟨h2.trans h2', h3, h4'⟩⟩

variable (C) in
/-- The space of bridges. -/
def Br : Type := Quotient (ends C)

instance : TopologicalSpace (Br C) := inferInstanceAs (TopologicalSpace (Quotient (ends C)))

/-- The quotient map. -/
def mk (w : Pre C) : Br C := Quotient.mk (ends C) w

omit [TopologicalSpace ι] in
theorem mk_eq {x y : Pre C} : mk x = mk y ↔ x = y ∨ rho x = rho y ∧
    (tau x = 0 ∧ tau y = 0 ∨ arm x = arm y ∧ tau x = 1 ∧ tau y = 1) := Quotient.eq

omit [TopologicalSpace ι] in
theorem surjective_mk : Function.Surjective (mk (C := C)) := Quotient.mk_surjective

theorem continuous_mk : Continuous (mk (C := C)) := continuous_quotient_mk'

omit [TopologicalSpace S] in
theorem continuous_tau : Continuous (tau (C := C)) := continuous_subtypeVal.snd.fst

omit [TopologicalSpace S] in
theorem continuous_arm : Continuous (arm (C := C)) := continuous_subtypeVal.fst

/-- The time of a point of the quotient. -/
def tm : Br C → I := Quotient.lift tau (by
  rintro x y (rfl | ⟨-, ⟨h1, h2⟩ | ⟨-, h1, h2⟩⟩)
  · rfl
  · exact h1.trans h2.symm
  · exact h1.trans h2.symm)

/-- The projection to `S`. -/
noncomputable def sg : Br C → S := Quotient.lift rho (by
  rintro x y (rfl | ⟨h, -⟩)
  · rfl
  · exact h)

omit [TopologicalSpace ι] in
@[simp] theorem tm_mk (w : Pre C) : tm (mk w) = tau w := rfl

omit [TopologicalSpace ι] in
@[simp] theorem sg_mk (w : Pre C) : sg (mk w) = rho w := rfl

theorem continuous_tm : Continuous (tm (C := C)) := Continuous.quotient_lift continuous_tau _

omit [TopologicalSpace ι] in
/-- The membership in the image of a saturated set. -/
theorem mk_mem_image {A : Set (Pre C)} (hA : ∀ x ∈ A, ∀ y, mk x = mk y → y ∈ A) {x : Pre C} :
    mk x ∈ mk '' A ↔ x ∈ A :=
  ⟨fun ⟨y, hy, h⟩ ↦ hA y hy x h, fun h ↦ ⟨x, h, rfl⟩⟩

theorem isOpen_image {A : Set (Pre C)} (hA : ∀ x ∈ A, ∀ y, mk x = mk y → y ∈ A)
    (hAo : IsOpen A) : IsOpen (mk '' A) := by
  refine isQuotientMap_quotient_mk'.isOpen_preimage.1 ?_
  convert hAo using 1
  ext x
  exact mk_mem_image hA

/-- The bridge belongs to the end. The copy of `S` is the end with the number `none`. -/
def Nr (o : Option ι) (w : Pre C) : Prop := ∀ c, o = some c → arm w = c

/-- The distance of a point from an end. -/
def ds (o : Option ι) (w : Pre C) : I := o.elim (tau w) fun _ ↦ σ (tau w)

omit [TopologicalSpace S] in
theorem continuous_ds (o : Option ι) : Continuous (ds (C := C) o) := by
  cases o with
  | none => exact continuous_tau
  | some c => exact continuous_symm.comp continuous_tau

/-- The end of the bridges. -/
def eo (o : Option ι) : Set (Br C) := mk '' {w | Nr o w ∧ ds o w = 0}

omit [TopologicalSpace ι] in
theorem ds_zero_saturated {o : Option ι} {x y : Pre C} (hx : Nr o x) (hx' : ds o x = 0)
    (h : mk x = mk y) : Nr o y ∧ ds o y = 0 := by
  rcases mk_eq.1 h with rfl | ⟨-, h1⟩
  · exact ⟨hx, hx'⟩
  · cases o with
    | none =>
      refine ⟨fun c hc ↦ (Option.some_ne_none c hc.symm).elim, ?_⟩
      have h2 : tau x = 0 := hx'
      exact h1.elim (fun h ↦ h.2) fun h ↦ (zero_ne_one (h2.symm.trans h.2.1)).elim
    | some c =>
      have h2 : tau x = 1 := symm_eq_zero.1 hx'
      rcases h1 with h1 | h1
      · exact (zero_ne_one (h1.1.symm.trans h2)).elim
      · refine ⟨fun c' hc ↦ h1.1.symm.trans (hx c' hc), symm_eq_zero.2 h1.2.2⟩

omit [TopologicalSpace ι] in
theorem mk_mem_eo {o : Option ι} {w : Pre C} : mk w ∈ eo o ↔ Nr o w ∧ ds o w = 0 :=
  mk_mem_image (A := {w | Nr o w ∧ ds o w = 0}) fun _ hx _ h ↦ ds_zero_saturated hx.1 hx.2 h

omit [TopologicalSpace ι] in
theorem mem_eo_none {t : Br C} : t ∈ eo none ↔ tm t = 0 := by
  obtain ⟨w, rfl⟩ := surjective_mk t
  exact mk_mem_eo.trans ⟨fun h ↦ h.2, fun h ↦ ⟨fun c hc ↦ (Option.some_ne_none c hc.symm).elim, h⟩⟩

omit [TopologicalSpace ι] in
theorem mk_mem_eo_some {c : ι} {w : Pre C} : mk w ∈ eo (some c) ↔ arm w = c ∧ tau w = 1 :=
  mk_mem_eo.trans ⟨fun h ↦ ⟨h.1 c rfl, symm_eq_zero.1 h.2⟩, fun h ↦
    ⟨fun _ hc ↦ h.1.trans (Option.some_injective _ hc), symm_eq_zero.2 h.2⟩⟩

omit [TopologicalSpace ι] in
theorem exists_eo {t : Br C} : (∃ o, t ∈ eo o) ↔ tm t = 0 ∨ tm t = 1 := by
  constructor
  · rintro ⟨o, h⟩
    cases o with
    | none => exact .inl (mem_eo_none.1 h)
    | some c =>
      obtain ⟨w, rfl⟩ := surjective_mk t
      exact .inr (mk_mem_eo_some.1 h).2
  · rintro (h | h)
    · exact ⟨none, mem_eo_none.2 h⟩
    · obtain ⟨w, rfl⟩ := surjective_mk t
      exact ⟨some (arm w), mk_mem_eo_some.2 ⟨rfl, h⟩⟩

omit [TopologicalSpace ι] in
theorem eo_unique {o o' : Option ι} {t : Br C} (h : t ∈ eo o) (h' : t ∈ eo o') : o = o' := by
  obtain ⟨w, rfl⟩ := surjective_mk t
  cases o with
  | none =>
    cases o' with
    | none => rfl
    | some c =>
      exact (zero_ne_one ((mem_eo_none.1 h).symm.trans (mk_mem_eo_some.1 h').2)).elim
  | some c =>
    cases o' with
    | none => exact (zero_ne_one ((mem_eo_none.1 h').symm.trans (mk_mem_eo_some.1 h).2)).elim
    | some c' => exact congrArg some ((mk_mem_eo_some.1 h).1.symm.trans (mk_mem_eo_some.1 h').1)

omit [TopologicalSpace ι] in
theorem injOn_sg (o : Option ι) : InjOn sg (eo (C := C) o) := by
  intro x hx y hy hxy
  obtain ⟨x, rfl⟩ := surjective_mk x
  obtain ⟨y, rfl⟩ := surjective_mk y
  refine mk_eq.2 (.inr ⟨hxy, ?_⟩)
  cases o with
  | none => exact .inl ⟨mem_eo_none.1 hx, mem_eo_none.1 hy⟩
  | some c =>
    have h1 := mk_mem_eo_some.1 hx
    have h2 := mk_mem_eo_some.1 hy
    exact .inr ⟨h1.1.trans h2.1.symm, h1.2, h2.2⟩

/-- The point of a bridge which belongs to a point of `C c`. -/
def pp (c : ι) (y : S) (hy : y ∈ C c) (t : I) : Pre C := ⟨(c, t, pure y), hy⟩

omit [TopologicalSpace S] in
theorem continuous_pp (c : ι) (y : S) (hy : y ∈ C c) : Continuous (pp (C := C) c y hy) := by
  unfold pp
  fun_prop

variable [CompactSpace S] [T2Space S]

theorem continuous_rho : Continuous (rho (C := C)) :=
  Splits.continuous_ultraLim.comp continuous_subtypeVal.snd.snd

theorem continuous_sg : Continuous (sg (C := C)) := Continuous.quotient_lift continuous_rho _

omit [TopologicalSpace ι] [CompactSpace S] in
@[simp] theorem rho_pp (c : ι) (y : S) (hy : y ∈ C c) (t : I) : rho (pp (C := C) c y hy t) = y :=
  Splits.ultraLim_pure y

omit [TopologicalSpace S] [TopologicalSpace ι] [CompactSpace S] [T2Space S] in
@[simp] theorem tau_pp (c : ι) (y : S) (hy : y ∈ C c) (t : I) : tau (pp (C := C) c y hy t) = t :=
  rfl

omit [TopologicalSpace ι] in
theorem rho_mem (hC : ∀ c, IsClosed (C c)) (w : Pre C) : rho w ∈ C (arm w) :=
  (hC _).mem_of_tendsto (f := id) (b := (w.val.2.2 : Filter S))
    (Splits.le_nhds_ultraLim _) w.property

omit [TopologicalSpace ι] in
theorem mem_of_rho {O : Set S} (hO : IsOpen O) {w : Pre C} (h : rho w ∈ O) : O ∈ w.val.2.2 :=
  Splits.le_nhds_ultraLim _ (hO.mem_nhds h)

omit [TopologicalSpace ι] in
theorem rho_mem_closure {O : Set S} {w : Pre C} (h : O ∈ w.val.2.2) : rho w ∈ closure O :=
  mem_closure_iff_ultrafilter.2 ⟨_, h, Splits.le_nhds_ultraLim _⟩

omit [TopologicalSpace S] [CompactSpace S] [T2Space S] in
theorem isClopen_mem (O : Set S) : IsClopen {w : Pre C | O ∈ w.val.2.2} :=
  IsClopen.preimage (s := {u : Ultrafilter S | O ∈ u})
    ⟨ultrafilter_isClosed_basic O, ultrafilter_isOpen_basic O⟩ continuous_subtypeVal.snd.snd

variable [DiscreteTopology ι]

omit [TopologicalSpace S] [CompactSpace S] [T2Space S] in
theorem isClopen_nr (o : Option ι) : IsClopen {w : Pre C | Nr o w} := by
  cases o with
  | none =>
    convert isClopen_univ
    exact iff_of_true (fun c hc ↦ (Option.some_ne_none c hc.symm).elim) trivial
  | some c =>
    convert (isClopen_discrete ({c} : Set ι)).preimage (continuous_arm (C := C)) using 1
    ext w
    exact ⟨fun h ↦ h c rfl, fun h _ hc ↦ h.trans (Option.some_injective _ hc)⟩

variable [Finite ι]

instance : CompactSpace (Pre C) := by
  have h : {w : ι × I × Ultrafilter S | C w.1 ∈ w.2.2} =
      ⋃ c, {w | w.1 ∈ ({c} : Set ι)} ∩ {w | w.2.2 ∈ {u : Ultrafilter S | C c ∈ u}} := by
    ext w
    simp
  have h1 : IsClosed {w : ι × I × Ultrafilter S | C w.1 ∈ w.2.2} := by
    rw [h]
    exact isClosed_iUnion_of_finite fun c ↦ ((isClosed_discrete _).preimage continuous_fst).inter
      ((ultrafilter_isClosed_basic (C c)).preimage continuous_snd.snd)
  exact isCompact_iff_compactSpace.1 h1.isCompact

instance : CompactSpace (Br C) := inferInstanceAs (CompactSpace (Quotient (ends C)))

instance : T2Space (Br C) := by
  refine t2Space_quotient (ends C) ?_
  have h1 := continuous_tau (C := C)
  have h2 := continuous_arm (C := C)
  have h3 := continuous_rho (C := C)
  refine (isClosed_eq continuous_fst continuous_snd).union
    ((isClosed_eq (h3.comp continuous_fst) (h3.comp continuous_snd)).inter
      (((isClosed_eq (h1.comp continuous_fst) continuous_const).inter
        (isClosed_eq (h1.comp continuous_snd) continuous_const)).union
      ((isClosed_eq (h2.comp continuous_fst) (h2.comp continuous_snd)).inter
        ((isClosed_eq (h1.comp continuous_fst) continuous_const).inter
          (isClosed_eq (h1.comp continuous_snd) continuous_const)))))

theorem isClosed_image {A : Set (Pre C)} (hA : IsClosed A) : IsClosed (mk '' A) :=
  (hA.isCompact.image continuous_mk).isClosed

theorem isClosed_eo (o : Option ι) : IsClosed (eo (C := C) o) :=
  isClosed_image ((isClopen_nr o).1.inter (isClosed_eq (continuous_ds o) continuous_const))

omit [TopologicalSpace ι] [CompactSpace S] [DiscreteTopology ι] [Finite ι] in
theorem image_eo_none (hCu : ⋃ c, C c = univ) : sg '' eo (C := C) none = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨c, hc⟩ := mem_iUnion.1 (hCu.ge (mem_univ y))
  exact ⟨mk (pp c y hc 0), mem_eo_none.2 rfl, rho_pp c y hc 0⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] [Finite ι] in
theorem image_eo_some (hC : ∀ c, IsClosed (C c)) (c : ι) : sg '' eo (C := C) (some c) = C c := by
  refine Subset.antisymm ?_ fun y hy ↦
    ⟨mk (pp c y hy 1), mk_mem_eo_some.2 ⟨rfl, rfl⟩, rho_pp c y hy 1⟩
  rintro _ ⟨t, ht, rfl⟩
  obtain ⟨w, rfl⟩ := surjective_mk t
  exact (mk_mem_eo_some.1 ht).1 ▸ rho_mem hC w

/-- Parts of the bridges which do not meet the ends are zero-dimensional if their times are. -/
theorem cut_one_times {N : ι → Set I} (hN : ∀ c, IsClosed (N c))
    (hN1 : ∀ c, IsTotallyDisconnected (N c)) (h0 : ∀ c, 0 ∉ N c) (h1 : ∀ c, 1 ∉ N c) :
    IsClosed (mk '' {w : Pre C | tau w ∈ N (arm w)}) ∧
      Cut 1 (mk '' {w : Pre C | tau w ∈ N (arm w)}) := by
  have h2 : IsClosed {w : Pre C | tau w ∈ N (arm w)} := by
    have h : {w : Pre C | tau w ∈ N (arm w)} =
        ⋃ c, {w | arm w ∈ ({c} : Set ι)} ∩ {w | tau w ∈ N c} := by
      ext w
      simp
    rw [h]
    exact isClosed_iUnion_of_finite fun c ↦ ((isClosed_discrete _).preimage continuous_arm).inter
      ((hN c).preimage continuous_tau)
  refine ⟨isClosed_image h2, Splits.cut_image_injOn continuous_mk h2 (fun x hx y hy h ↦ ?_)
    ((Splits.cut_one_iff h2).2 fun t ht htp x hx y hy ↦ ?_)⟩
  · refine (mk_eq.1 h).resolve_right ?_
    rintro ⟨-, ⟨h3, -⟩ | ⟨-, h3, -⟩⟩
    · exact h0 (arm x) (h3 ▸ hx)
    · exact h1 (arm x) (h3 ▸ hx)
  · have h3 : ∀ z ∈ t, arm z = arm x := fun z hz ↦
      (htp.image _ continuous_arm.continuousOn).subsingleton ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
    have h4 : tau x = tau y := hN1 (arm x) (tau '' t) (by
      rintro _ ⟨z, hz, rfl⟩
      exact h3 z hz ▸ ht hz) (htp.image _ continuous_tau.continuousOn) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    have h5 : x.val.2.2 = y.val.2.2 := (htp.image (fun w : Pre C ↦ w.val.2.2)
      continuous_subtypeVal.snd.snd.continuousOn).subsingleton ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    exact Subtype.ext (Prod.ext (h3 y hy).symm (Prod.ext h4 h5))

end Bridge

end TopologyByExample.OpenProblems.Resolved
