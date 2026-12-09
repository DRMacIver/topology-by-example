/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ExtremallyDisconnected

/-!
# The Stone space of the regular open algebra

For a topological space `Q`, the regular open subsets of `Q` form a complete Boolean algebra. We
do not build that algebra as a Mathlib structure; we only need its Stone space, realised here as
the set `RegularOpenStone Q` of maps `f` from regular open sets to `Bool` that preserve the top
element, binary meets and complements. It is a closed subset of a product of copies of `Bool`,
hence compact Hausdorff, and the sets `{f | f U}` form a base of clopen sets.

The main result is that this space is extremally disconnected: the closure of an open set `W` is
the basic clopen set of the regular open set `int (cl ⋃ {U | {f | f U} ⊆ W})`.

Points of the Stone space are produced from ultrafilters on `Q` containing every dense open set
(`exists_of_filter`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable (Q : Type*) [TopologicalSpace Q]

/-- The regular open subsets of `Q`: the sets equal to the interior of their closure. -/
def RegOpen : Type _ := {U : Set Q // interior (closure U) = U}

variable {Q}

namespace RegOpen

@[ext]
theorem ext {U V : RegOpen Q} (h : U.val = V.val) : U = V := Subtype.ext h

theorem isOpen (U : RegOpen Q) : IsOpen U.val := by
  rw [← U.property]; exact isOpen_interior

/-- The interior of the closure of a set is regular open. -/
theorem interior_closure_interior_closure (A : Set Q) :
    interior (closure (interior (closure A))) = interior (closure A) := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset isClosed_closure
  · exact isOpen_interior.subset_interior_iff.2 subset_closure

/-- The regularisation `int (cl A)` of a set `A`. -/
def reg (A : Set Q) : RegOpen Q := ⟨interior (closure A), interior_closure_interior_closure A⟩

/-- An open set is contained in its regularisation. -/
theorem subset_reg {A : Set Q} (hA : IsOpen A) : A ⊆ (reg A).val :=
  hA.subset_interior_iff.2 subset_closure

/-- The whole space, as a regular open set. -/
def top : RegOpen Q := ⟨univ, by simp⟩

/-- The meet of two regular open sets is their intersection. -/
def inf (U V : RegOpen Q) : RegOpen Q :=
  ⟨U.val ∩ V.val, by
    refine subset_antisymm (subset_inter ?_ ?_) ((U.isOpen.inter V.isOpen).subset_interior_iff.2
      subset_closure)
    · exact (interior_mono (closure_mono inter_subset_left)).trans U.property.le
    · exact (interior_mono (closure_mono inter_subset_right)).trans V.property.le⟩

/-- The complement of a regular open set `U` is the interior of `Uᶜ`. -/
def compl (U : RegOpen Q) : RegOpen Q :=
  ⟨interior U.valᶜ, by
    refine subset_antisymm (interior_mono ?_) (isOpen_interior.subset_interior_iff.2
      subset_closure)
    exact closure_minimal interior_subset U.isOpen.isClosed_compl⟩

/-- The empty set, as a regular open set. -/
def bot : RegOpen Q := top.compl

@[simp] theorem top_val : (top : RegOpen Q).val = univ := rfl
@[simp] theorem inf_val (U V : RegOpen Q) : (U.inf V).val = U.val ∩ V.val := rfl
@[simp] theorem compl_val (U : RegOpen Q) : U.compl.val = interior U.valᶜ := rfl
@[simp] theorem reg_val (A : Set Q) : (reg A).val = interior (closure A) := rfl
@[simp] theorem bot_val : (bot : RegOpen Q).val = ∅ := by simp [bot]

/-- A regular open set and its complement have dense open union. -/
theorem dense_union_compl (U : RegOpen Q) : Dense (U.val ∪ U.compl.val) := by
  rw [dense_iff_closure_eq, closure_union, compl_val, interior_compl, eq_univ_iff_forall]
  intro x
  by_cases hx : x ∈ closure U.val
  · exact Or.inl hx
  · exact Or.inr (subset_closure hx)

theorem disjoint_compl (U : RegOpen Q) : Disjoint U.val U.compl.val := by
  rw [compl_val]
  exact disjoint_compl_right.mono_right interior_subset

end RegOpen

/-- A map from regular open sets to `Bool` is a Boolean homomorphism if it preserves the top
element, binary meets and complements. -/
def IsBoolHom (f : RegOpen Q → Bool) : Prop :=
  f RegOpen.top = true ∧ (∀ U V, f (U.inf V) = (f U && f V)) ∧ ∀ U, f U.compl = !f U

variable (Q) in
/-- The Stone space of the regular open algebra of `Q`: Boolean homomorphisms to `Bool`, with
the topology of pointwise convergence. -/
def RegularOpenStone : Type _ := {f : RegOpen Q → Bool // IsBoolHom f}

instance : TopologicalSpace (RegularOpenStone Q) := instTopologicalSpaceSubtype

namespace RegularOpenStone

theorem isClosed_setOf_isBoolHom : IsClosed {f : RegOpen Q → Bool | IsBoolHom f} := by
  have : {f : RegOpen Q → Bool | IsBoolHom f} = {f | f RegOpen.top = true} ∩
      (⋂ U, ⋂ V, {f | f (RegOpen.inf U V) = (f U && f V)}) ∩
      ⋂ U, {f | f (RegOpen.compl U) = !f U} := by
    ext f; simp [IsBoolHom, and_assoc]
  rw [this]
  refine ((isClosed_eq (continuous_apply _) continuous_const).inter
    (isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_eq (continuous_apply _) ?_)).inter
    (isClosed_iInter fun U ↦ isClosed_eq (continuous_apply _) ?_)
  · have h1 : Continuous fun x : RegOpen Q → Bool ↦ (x U, x V) :=
      (continuous_apply U).prodMk (continuous_apply V)
    exact Continuous.comp (g := fun p : Bool × Bool ↦ p.1 && p.2)
      continuous_of_discreteTopology h1
  · exact (continuous_of_discreteTopology (f := not)).comp (continuous_apply U)

instance : CompactSpace (RegularOpenStone Q) :=
  isCompact_iff_compactSpace.mp isClosed_setOf_isBoolHom.isCompact

instance : T2Space (RegularOpenStone Q) := inferInstanceAs (T2Space (Subtype _))

/-- The basic clopen set of a regular open set `U`. -/
def basic (U : RegOpen Q) : Set (RegularOpenStone Q) := {f | f.val U = true}

theorem continuous_eval (U : RegOpen Q) : Continuous fun f : RegularOpenStone Q ↦ f.val U :=
  (continuous_apply U).comp continuous_subtypeVal

theorem isClopen_basic (U : RegOpen Q) : IsClopen (basic U) :=
  (isClopen_discrete {true}).preimage (continuous_eval U)

section hom

variable (f : RegularOpenStone Q)

@[simp] theorem map_top : f.val RegOpen.top = true := f.property.1
@[simp] theorem map_inf (U V : RegOpen Q) : f.val (U.inf V) = (f.val U && f.val V) :=
  f.property.2.1 U V
@[simp] theorem map_compl (U : RegOpen Q) : f.val U.compl = !f.val U := f.property.2.2 U
@[simp] theorem map_bot : f.val RegOpen.bot = false := by simp [RegOpen.bot]

theorem map_mono {U V : RegOpen Q} (h : U.val ⊆ V.val) (hU : f.val U = true) : f.val V = true := by
  have : U.inf V = U := RegOpen.ext (by simpa using h)
  have h2 := map_inf f U V
  rw [this, hU] at h2
  simpa using h2.symm

theorem map_eq_of_val_eq {U V : RegOpen Q} (h : U.val = V.val) : f.val U = f.val V := by
  rw [RegOpen.ext h]

theorem nonempty_of_map {U V : RegOpen Q} (hU : f.val U = true) (hV : f.val V = true) :
    (U.val ∩ V.val).Nonempty := by
  rw [← ne_empty_iff_nonempty]
  intro h
  have : U.inf V = RegOpen.bot := RegOpen.ext (by simpa using h)
  have h2 := map_inf f U V
  rw [this, hU, hV, map_bot] at h2
  exact Bool.false_ne_true h2

end hom

/-- For every point `f` and finite set `I` of regular open sets there is a regular open set `U`
with `f U` such that every `g` with `g U` agrees with `f` on `I`. -/
theorem exists_basic_agree (f : RegularOpenStone Q) (I : Finset (RegOpen Q)) :
    ∃ U : RegOpen Q, f.val U = true ∧ ∀ g : RegularOpenStone Q, g.val U = true →
      ∀ a ∈ I, g.val a = f.val a := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨RegOpen.top, map_top f, by simp⟩
  | insert a I _ ih =>
    obtain ⟨U, hfU, hU⟩ := ih
    let V : RegOpen Q := if f.val a then a else a.compl
    have hfV : f.val V = true := by
      by_cases ha : f.val a <;> simp [V, ha]
    refine ⟨U.inf V, by simp [hfU, hfV], fun g hg b hb ↦ ?_⟩
    simp only [map_inf, Bool.and_eq_true] at hg
    rcases Finset.mem_insert.1 hb with rfl | hb
    · by_cases ha : f.val b
      · simpa [V, ha] using hg.2
      · simp only [V, ha] at hg
        simpa [ha] using hg.2
    · exact hU g hg.1 b hb

/-- The basic clopen sets form a base: every open set is a union of basic sets. -/
theorem exists_basic_subset {W : Set (RegularOpenStone Q)} (hW : IsOpen W)
    {f : RegularOpenStone Q} (hf : f ∈ W) : ∃ U : RegOpen Q, f ∈ basic U ∧ basic U ⊆ W := by
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hW' f.val hf
  obtain ⟨U, hfU, hU⟩ := exists_basic_agree f I
  refine ⟨U, hfU, fun g hg ↦ hIu fun a ha ↦ ?_⟩
  rw [hU g hg a ha]
  exact (hu a ha).2

/-- The filter of supersets of dense open sets. -/
def denseOpenFilter (Q : Type*) [TopologicalSpace Q] : Filter Q where
  sets := {S | ∃ D, IsOpen D ∧ Dense D ∧ D ⊆ S}
  univ_sets := ⟨univ, isOpen_univ, dense_univ, subset_rfl⟩
  sets_of_superset := fun ⟨D, hD, hD', hDS⟩ hST ↦ ⟨D, hD, hD', hDS.trans hST⟩
  inter_sets := fun ⟨D, hD, hD', hDS⟩ ⟨E, hE, hE', hET⟩ ↦
    ⟨D ∩ E, hD.inter hE, hD'.inter_of_isOpen_left hE' hD, inter_subset_inter hDS hET⟩

/-- A filter whose members all meet every dense open set gives a point of the Stone space that
contains every regular open member of the filter. -/
theorem exists_of_filter (F : Filter Q)
    (hF : ∀ A ∈ F, ∀ D : Set Q, IsOpen D → Dense D → (A ∩ D).Nonempty) :
    ∃ f : RegularOpenStone Q, ∀ U : RegOpen Q, U.val ∈ F → f.val U = true := by
  classical
  have hne : NeBot (F ⊓ denseOpenFilter Q) := by
    refine Filter.inf_neBot_iff.2 fun A hA S ⟨D, hD, hD', hDS⟩ ↦ ?_
    exact (hF A hA D hD hD').mono (inter_subset_inter_right _ hDS)
  let u := Ultrafilter.of (F ⊓ denseOpenFilter Q)
  have hu : ∀ S ∈ denseOpenFilter Q, S ∈ u := fun S hS ↦
    Ultrafilter.of_le _ (mem_inf_of_right hS)
  let f : RegOpen Q → Bool := fun U ↦ decide (U.val ∈ u)
  have hhom : IsBoolHom f := by
    refine ⟨decide_eq_true univ_mem, fun U V ↦ ?_, fun U ↦ ?_⟩
    · have hi : U.val ∩ V.val ∈ u ↔ U.val ∈ u ∧ V.val ∈ u :=
        Filter.inter_mem_iff (f := (u : Filter Q))
      change decide (U.val ∩ V.val ∈ u) = (decide (U.val ∈ u) && decide (V.val ∈ u))
      by_cases hU : U.val ∈ u <;> by_cases hV : V.val ∈ u <;> simp [hi, hU, hV]
    · have hunion : U.val ∪ U.compl.val ∈ u :=
        hu _ ⟨_, U.isOpen.union U.compl.isOpen, U.dense_union_compl, subset_rfl⟩
      have hnot : ¬ (U.val ∈ u ∧ U.compl.val ∈ u) := by
        rintro ⟨h1, h2⟩
        have := u.inter_mem h1 h2
        rw [U.disjoint_compl.inter_eq] at this
        exact u.empty_notMem this
      rcases (Ultrafilter.union_mem_iff (f := u)).1 hunion with h | h
      · have : U.compl.val ∉ u := fun h' ↦ hnot ⟨h, h'⟩
        change decide (U.compl.val ∈ u) = !decide (U.val ∈ u)
        simp only [h, this, decide_true, decide_false, Bool.not_true]
      · have : U.val ∉ u := fun h' ↦ hnot ⟨h', h⟩
        change decide (U.compl.val ∈ u) = !decide (U.val ∈ u)
        simp only [h, this, decide_true, decide_false, Bool.not_false]
  refine ⟨⟨f, hhom⟩, fun U hU ↦ ?_⟩
  simpa [f] using Ultrafilter.of_le _ (mem_inf_of_left hU)

/-- Every nonempty regular open set lies in some point of the Stone space. -/
theorem exists_of_nonempty {U : RegOpen Q} (hU : U.val.Nonempty) :
    ∃ f : RegularOpenStone Q, f.val U = true := by
  obtain ⟨f, hf⟩ := exists_of_filter (𝓟 U.val) fun A hA D hD hD' ↦
    ((dense_iff_inter_open.1 hD') U.val U.isOpen hU).mono
      fun x (hx : x ∈ U.val ∩ D) ↦ ⟨hA hx.1, hx.2⟩
  exact ⟨f, hf U (mem_principal_self _)⟩

/-- The Stone space of the regular open algebra is extremally disconnected. -/
instance : ExtremallyDisconnected (RegularOpenStone Q) where
  open_closure W hW := by
    let A : Set Q := ⋃ (U : RegOpen Q) (_ : basic U ⊆ W), U.val
    have hA : IsOpen A := isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦ U.isOpen
    let M : RegOpen Q := RegOpen.reg A
    suffices h : closure W = basic M by rw [h]; exact (isClopen_basic M).isOpen
    refine subset_antisymm (closure_minimal (fun f hf ↦ ?_) (isClopen_basic M).isClosed)
      (fun f hfM ↦ ?_)
    · obtain ⟨U, hfU, hUW⟩ := exists_basic_subset hW hf
      have hUA : U.val ⊆ A :=
        subset_iUnion₂ (s := fun (U : RegOpen Q) (_ : basic U ⊆ W) ↦ U.val) U hUW
      exact map_mono f (hUA.trans (RegOpen.subset_reg hA)) hfU
    · by_contra hf
      obtain ⟨o, ho, hfo, hoW⟩ : ∃ o, IsOpen o ∧ f ∈ o ∧ o ∩ W = ∅ := by
        simpa [mem_closure_iff, not_nonempty_iff_eq_empty] using hf
      obtain ⟨V, hfV, hVo⟩ := exists_basic_subset ho hfo
      have hVA : Disjoint V.val A := by
        refine disjoint_iUnion₂_right.2 fun U hUW ↦ ?_
        rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
        intro hne
        obtain ⟨g, hg⟩ := exists_of_nonempty (U := V.inf U) hne
        simp only [map_inf, Bool.and_eq_true] at hg
        have : g ∈ o ∩ W := ⟨hVo hg.1, hUW hg.2⟩
        rw [hoW] at this
        exact this
      have hVM : Disjoint V.val M.val :=
        (hVA.closure_right V.isOpen).mono_right interior_subset
      exact (nonempty_of_map f hfV hfM).ne_empty hVM.inter_eq

end RegularOpenStone

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
