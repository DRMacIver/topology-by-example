/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Zorn
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.DowVanMillEDDowker.Bundle01`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DowVanMillEDDowker.CantorCube
section _Consolidated_001

/-!
# Regular open subsets of Cantor cubes have countable support

In a Cantor cube `ι → Bool`, every regular open set `U` is determined by countably many
coordinates: there is a countable `S ⊆ ι` such that whether a point lies in `U` depends only on its
coordinates in `S`. Take a maximal pairwise disjoint family of basic cylinders inside `U`; it is
countable by the countable chain condition of Cantor cubes, its union `W` is dense in `U`, and
`U = int (cl W)`. A translation `x ↦ x xor a` with `a` vanishing on the coordinates used by the
family fixes `W`, hence fixes `U`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable {ι : Type*}

/-- Pointwise exclusive or with a fixed point of a Cantor cube, as a homeomorphism. -/
def xorHomeo (a : ι → Bool) : (ι → Bool) ≃ₜ (ι → Bool) where
  toFun x i := xor (x i) (a i)
  invFun x i := xor (x i) (a i)
  left_inv x := by funext i; simp
  right_inv x := by funext i; simp
  continuous_toFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a i))).comp (continuous_apply i)
  continuous_invFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a i))).comp (continuous_apply i)

@[simp]
theorem xorHomeo_apply (a x : ι → Bool) (i : ι) : xorHomeo a x i = xor (x i) (a i) := rfl

/-- The basic cylinder of points agreeing with `z` on the finite set `F`. -/
def cyl (z : ι → Bool) (F : Finset ι) : Set (ι → Bool) := {x | ∀ i ∈ F, x i = z i}

theorem mem_cyl_self (z : ι → Bool) (F : Finset ι) : z ∈ cyl z F := fun _ _ ↦ rfl

theorem isOpen_cyl (z : ι → Bool) (F : Finset ι) : IsOpen (cyl z F) := by
  have : cyl z F = ⋂ i ∈ F, (fun x : ι → Bool ↦ x i) ⁻¹' {z i} := by
    ext x; simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)

/-- Every open neighbourhood of a point contains a basic cylinder around it. -/
theorem exists_cyl_subset {U : Set (ι → Bool)} (hU : IsOpen U) {z : ι → Bool} (hz : z ∈ U) :
    ∃ F : Finset ι, cyl z F ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hU z hz
  refine ⟨I, fun x hx ↦ hIu fun a ha ↦ ?_⟩
  rw [hx a ha]
  exact (hu a ha).2

instance (ι : Type*) : DyadicSpace (ι → Bool) :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨ι, id, continuous_id, Function.surjective_id⟩⟩⟩

/-- A set `U` is determined by the coordinates in `S`. -/
def IsSupportedOn (S : Set ι) (U : Set (ι → Bool)) : Prop :=
  ∀ x y : ι → Bool, (∀ i ∈ S, x i = y i) → x ∈ U → y ∈ U

/-- **Countable support.** Every regular open subset of a Cantor cube is determined by countably
many coordinates. -/
theorem exists_countable_support {U : Set (ι → Bool)} (hU : interior (closure U) = U) :
    ∃ S : Set ι, S.Countable ∧ IsSupportedOn S U := by
  classical
  have hUo : IsOpen U := by rw [← hU]; exact isOpen_interior
  let P : Set (Set (Set (ι → Bool))) :=
    {C | (∀ c ∈ C, (∃ z F, c = cyl z F) ∧ c ⊆ U) ∧ C.PairwiseDisjoint id}
  obtain ⟨C, hCP, hCmax⟩ := zorn_subset P fun ch hchP hch ↦ by
    refine ⟨⋃₀ ch, ⟨fun c hc ↦ ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨D, hD, hcD⟩ := mem_sUnion.1 hc
      exact (hchP hD).1 c hcD
    · exact (pairwiseDisjoint_sUnion hch.directedOn).2 fun D hD ↦ (hchP hD).2
  have hzf : ∀ c ∈ C, ∃ z F, c = cyl z F := fun c hc ↦ (hCP.1 c hc).1
  have hcU : ∀ c ∈ C, c ⊆ U := fun c hc ↦ (hCP.1 c hc).2
  have hCc : C.Countable := by
    refine CompactHausdorff.dyadic_ccc C (fun c hc ↦ ?_) hCP.2
    obtain ⟨z, F, rfl⟩ := hzf c hc
    exact ⟨isOpen_cyl z F, z, mem_cyl_self z F⟩
  choose! zz FF hzz using hzf
  let S : Set ι := ⋃ c ∈ C, ((FF c : Finset ι) : Set ι)
  have hS : S.Countable := hCc.biUnion fun c _ ↦ (FF c).countable_toSet
  let W : Set (ι → Bool) := ⋃₀ C
  have hWU : W ⊆ U := sUnion_subset hcU
  have hUW : U ⊆ closure W := by
    intro x hxU
    by_contra hxW
    obtain ⟨F, hF⟩ := exists_cyl_subset (hUo.inter isClosed_closure.isOpen_compl) ⟨hxU, hxW⟩
    have hins : insert (cyl x F) C ∈ P := by
      refine ⟨fun c hc ↦ ?_, hCP.2.insert fun c hc _ ↦ ?_⟩
      · rcases mem_insert_iff.1 hc with rfl | hc
        · exact ⟨⟨x, F, rfl⟩, hF.trans inter_subset_left⟩
        · exact ⟨⟨zz c, FF c, hzz c hc⟩, hcU c hc⟩
      · refine Disjoint.mono_left (hF.trans inter_subset_right) ?_
        exact disjoint_compl_left.mono_right ((subset_sUnion_of_mem hc).trans subset_closure)
    have hmem : cyl x F ∈ C := hCmax hins (subset_insert _ _) (mem_insert _ _)
    exact hxW (subset_closure (mem_sUnion_of_mem (mem_cyl_self x F) hmem))
  refine ⟨S, hS, fun x y hxy hxU ↦ ?_⟩
  let h := xorHomeo fun i ↦ xor (x i) (y i)
  have hhx : h x = y := by funext i; simp [h]
  have hhW : h '' W ⊆ W := by
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨c, hc, hwc⟩ := mem_sUnion.1 hw
    refine mem_sUnion_of_mem ?_ hc
    rw [hzz c hc] at hwc ⊢
    intro i hi
    have hiS : i ∈ S := mem_biUnion hc hi
    simp [h, hxy i hiS, hwc i hi]
  have hint : h '' interior (closure W) ⊆ interior (closure W) := by
    rw [h.image_interior, h.image_closure]
    exact interior_mono (closure_minimal (hhW.trans subset_closure) isClosed_closure)
  have hxW : x ∈ interior (closure W) := hUo.subset_interior_iff.2 hUW hxU
  rw [← hU, ← hhx]
  exact interior_mono (closure_mono hWU) (hint (mem_image_of_mem h hxW))

/-- Translating a set supported on `S` by two points agreeing on `S` gives the same set. -/
theorem preimage_xorHomeo_eq {S : Set ι} {U : Set (ι → Bool)} (hU : IsSupportedOn S U)
    {a b : ι → Bool} (hab : ∀ i ∈ S, a i = b i) : xorHomeo a ⁻¹' U = xorHomeo b ⁻¹' U := by
  ext x
  constructor <;> intro hx
  · exact hU _ _ (fun i hi ↦ by simp [hab i hi]) hx
  · exact hU _ _ (fun i hi ↦ by simp [hab i hi]) hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DowVanMillEDDowker.RegularOpenStone
section _Consolidated_002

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

end
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DowVanMillEDDowker.PSpaceLift
section _Consolidated_003

/-!
# Lifting a normal P-space into an extremally disconnected compactum

Let `R` be a normal Hausdorff P-space. Index a Cantor cube `Q` by the clopen subsets of `R` and
send a point `p` to its characteristic point `χ p ∈ Q`. Fix a point `f₀` of the Stone space of
the regular open algebra of `Q` lying over the zero point, and send `p` to the translate of `f₀`
by `χ p`: the regular open set `U` belongs to `lift p` iff `U` translated by `χ p` belongs to
`f₀`.

Since each regular open set of `Q` depends only on countably many coordinates and countable
intersections of clopen sets are open in a P-space, `lift` is continuous. For each clopen
`C ⊆ R`, `lift p` contains the cylinder of `C` iff `p ∈ C`, so the clopen sets of `R` are traces
of clopen sets of the Stone space. Normal P-spaces have enough clopen sets to separate disjoint
closed sets (`exists_isClopen_separating`). This is the embedding of Dow and van Mill.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable {R : Type*} [TopologicalSpace R]

/-- In a normal P-space, disjoint closed sets are separated by a clopen set. -/
theorem exists_isClopen_separating [NormalSpace R] [PSpace R] {A B : Set R} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) : ∃ C : Set R, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hC : f ⁻¹' Iic (1 / 2) = ⋂ n : ℕ, f ⁻¹' Iio (1 / 2 + 1 / (n + 1)) := by
    ext x
    simp only [mem_preimage, mem_Iic, mem_iInter, mem_Iio]
    refine ⟨fun h n ↦ h.trans_lt (lt_add_of_pos_right _ Nat.one_div_pos_of_nat), fun h ↦ ?_⟩
    by_contra hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (not_le.1 hx))
    linarith [h n]
  refine ⟨f ⁻¹' Iic (1 / 2), ⟨isClosed_Iic.preimage f.continuous, ?_⟩, fun x hx ↦ ?_, ?_⟩
  · rw [hC]
    exact isOpen_of_isGδ (IsGδ.iInter_of_isOpen fun n ↦ isOpen_Iio.preimage f.continuous)
  · simp [hf0 hx]
  · refine disjoint_left.2 fun x hx hxB ↦ ?_
    have : f x = 1 := hf1 hxB
    simp only [mem_preimage, mem_Iic, this] at hx
    norm_num at hx

variable (R) in
/-- The clopen subsets of `R`. -/
def Clop : Type _ := {C : Set R // IsClopen C}

/-- The characteristic point of `p` in the Cantor cube indexed by the clopen sets. -/
def chi (p : R) : Clop R → Bool := by
  classical exact fun C ↦ decide (p ∈ C.val)

@[simp] theorem chi_eq_true (p : R) (C : Clop R) : chi p C = true ↔ p ∈ C.val := by
  classical simp [chi]

@[simp] theorem chi_eq_false (p : R) (C : Clop R) : chi p C = false ↔ p ∉ C.val := by
  classical simp [chi]

theorem isOpen_setOf_chi_eq (C : Clop R) (b : Bool) : IsOpen {q : R | chi q C = b} := by
  cases b
  · simp only [chi_eq_false]; exact C.property.isClosed.isOpen_compl
  · simp only [chi_eq_true]; exact C.property.isOpen

/-- Translation of a regular open subset of a Cantor cube by `x ↦ x xor a`. -/
def transl {ι : Type*} (a : ι → Bool) (U : RegOpen (ι → Bool)) : RegOpen (ι → Bool) :=
  ⟨xorHomeo a ⁻¹' U.val, by
    rw [← Homeomorph.preimage_closure, ← Homeomorph.preimage_interior, U.property]⟩

section transl

variable {ι : Type*} (a : ι → Bool)

@[simp] theorem transl_val (U : RegOpen (ι → Bool)) : (transl a U).val = xorHomeo a ⁻¹' U.val :=
  rfl

theorem transl_top : transl a RegOpen.top = RegOpen.top := RegOpen.ext rfl

theorem transl_inf (U V : RegOpen (ι → Bool)) :
    transl a (U.inf V) = (transl a U).inf (transl a V) :=
  RegOpen.ext rfl

theorem transl_compl (U : RegOpen (ι → Bool)) : transl a U.compl = (transl a U).compl :=
  RegOpen.ext (by
    simp only [transl_val, RegOpen.compl_val, Homeomorph.preimage_interior, preimage_compl])

end transl

/-- The zero point of a Cantor cube. -/
def zeroPt (ι : Type*) : ι → Bool := fun _ ↦ false

/-- A point of the Stone space of the regular open algebra lying over the zero point. -/
theorem exists_over_zero (ι : Type*) : ∃ f : RegularOpenStone (ι → Bool),
    ∀ U : RegOpen (ι → Bool), zeroPt ι ∈ U.val → f.val U = true := by
  obtain ⟨f, hf⟩ := RegularOpenStone.exists_of_filter (𝓝 (zeroPt ι)) fun A hA D hD hD' ↦ by
    obtain ⟨O, hOA, hO, h0O⟩ := mem_nhds_iff.1 hA
    exact ((dense_iff_inter_open.1 hD') O hO ⟨_, h0O⟩).mono (inter_subset_inter_left _ hOA)
  exact ⟨f, fun U hU ↦ hf U (U.isOpen.mem_nhds hU)⟩

/-- The chosen point over zero. -/
def basePt (ι : Type*) : RegularOpenStone (ι → Bool) := (exists_over_zero ι).choose

theorem basePt_spec {ι : Type*} {U : RegOpen (ι → Bool)} (h : zeroPt ι ∈ U.val) :
    (basePt ι).val U = true :=
  (exists_over_zero ι).choose_spec U h

/-- The translate of the base point by `a`. -/
def translPt {ι : Type*} (a : ι → Bool) : RegularOpenStone (ι → Bool) :=
  ⟨fun U ↦ (basePt ι).val (transl a U), by
    refine ⟨?_, fun U V ↦ ?_, fun U ↦ ?_⟩
    · change (basePt ι).val (transl a RegOpen.top) = true
      rw [transl_top]; exact RegularOpenStone.map_top _
    · change (basePt ι).val (transl a (U.inf V)) =
        ((basePt ι).val (transl a U) && (basePt ι).val (transl a V))
      rw [transl_inf]; exact RegularOpenStone.map_inf _ _ _
    · change (basePt ι).val (transl a U.compl) = !(basePt ι).val (transl a U)
      rw [transl_compl]; exact RegularOpenStone.map_compl _ _⟩

/-- The lift of a point of `R` to the Stone space. -/
def lift (p : R) : RegularOpenStone (Clop R → Bool) := translPt (chi p)

theorem lift_val (p : R) (U : RegOpen (Clop R → Bool)) :
    (lift p).val U = (basePt (Clop R)).val (transl (chi p) U) := rfl

/-- The lift is continuous. -/
theorem continuous_lift [PSpace R] : Continuous (lift (R := R)) := by
  refine continuous_induced_rng.2 (continuous_pi fun U ↦ ?_)
  refine IsLocallyConstant.continuous (IsLocallyConstant.iff_exists_open _ |>.2 fun p ↦ ?_)
  obtain ⟨S, hS, hU⟩ := exists_countable_support U.property
  refine ⟨⋂ C ∈ S, {q : R | chi q C = chi p C}, ?_, mem_iInter₂.2 fun C _ ↦ rfl, fun q hq ↦ ?_⟩
  · exact isOpen_of_isGδ (IsGδ.biInter_of_isOpen hS fun C _ ↦ isOpen_setOf_chi_eq C _)
  · have hq' : ∀ C ∈ S, chi q C = chi p C := fun C hC ↦ mem_iInter₂.1 hq C hC
    change (basePt (Clop R)).val (transl (chi q) U) = (basePt (Clop R)).val (transl (chi p) U)
    exact RegularOpenStone.map_eq_of_val_eq _ (preimage_xorHomeo_eq hU hq')

/-- The set of points of a Cantor cube with a prescribed coordinate. -/
def coordSet {ι : Type*} (i : ι) (b : Bool) : Set (ι → Bool) := (fun x ↦ x i) ⁻¹' {b}

@[simp] theorem mem_coordSet {ι : Type*} {i : ι} {b : Bool} {x : ι → Bool} :
    x ∈ coordSet i b ↔ x i = b := Iff.rfl

theorem isClopen_coordSet {ι : Type*} (i : ι) (b : Bool) : IsClopen (coordSet i b) :=
  (isClopen_discrete {b}).preimage (continuous_apply i)

/-- The cylinder of points whose `C`-coordinate is `true`. -/
def cylOf (C : Clop R) : RegOpen (Clop R → Bool) :=
  ⟨coordSet C true, by
    rw [(isClopen_coordSet C true).isClosed.closure_eq,
      (isClopen_coordSet C true).isOpen.interior_eq]⟩

@[simp] theorem cylOf_val (C : Clop R) : (cylOf C).val = coordSet C true := rfl

/-- **Separation.** The lift of `p` contains the cylinder of a clopen set `C` iff `p ∈ C`. -/
theorem lift_cylOf (p : R) (C : Clop R) : (lift p).val (cylOf C) = true ↔ p ∈ C.val := by
  rw [lift_val]
  by_cases hp : p ∈ C.val
  · simp only [hp, iff_true]
    refine basePt_spec ?_
    simp [hp, zeroPt]
  · simp only [hp, iff_false, Bool.not_eq_true]
    have hc : (basePt (Clop R)).val (transl (chi p) (cylOf C)).compl = true := by
      refine basePt_spec ?_
      have hsub : coordSet C false ⊆ (transl (chi p) (cylOf C)).valᶜ := by
        intro x hx
        simp_all
      have h0 : zeroPt (Clop R) ∈ coordSet C false := rfl
      exact interior_mono hsub
        (mem_interior_iff_mem_nhds.2 ((isClopen_coordSet C false).isOpen.mem_nhds h0))
    simpa using hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DowVanMillEDDowker.Main
section _Consolidated_004

/-!
# An extremally disconnected space containing a normal P-space as a closed subspace

Let `R` be a normal Hausdorff P-space and `K` the Stone space of the regular open algebra of the
Cantor cube indexed by the clopen sets of `R`. By Gleason's theorem `K` is projective, so it
embeds in the remainder of the space of ultrafilters on `D = K × ℕ`. Composing with the lift of
`R` into `K` gives a map `e : R → Ultrafilter D` landing in the remainder. The space
`X = D ∪ e(R)` is extremally disconnected (it contains the dense open set of isolated points `D`
of an extremally disconnected space), normal (disjoint closed sets of `R` are separated by a
clopen set, whose two sides have disjoint compact images in `Ultrafilter D`), and a failure of
countable paracompactness of `R` is inherited by `X` through the continuous map `R → X`.

This is the construction of Dow and van Mill, with Efimov's embedding theorem replaced by
Gleason's projectivity theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

universe u

/-! ### Ultrafilter spaces -/

/-- The space of ultrafilters on a set is projective in the category of compact Hausdorff
spaces. -/
theorem ultrafilter_projective (α : Type u) : CompactT2.Projective (Ultrafilter α) := by
  intro Y Z _ _ _ _ _ _ f g hf hg g_sur
  let s : Z → Y := fun z ↦ (g_sur z).choose
  have hs : g ∘ s = id := funext fun z ↦ (g_sur z).choose_spec
  let t := s ∘ f ∘ pure
  refine ⟨Ultrafilter.extend t, continuous_ultrafilter_extend t, ?_⟩
  refine denseRange_pure.equalizer (hg.comp (continuous_ultrafilter_extend t)) hf ?_
  rw [Function.comp_assoc, ultrafilter_extend_extends, ← Function.comp_assoc, hs,
    Function.id_comp]

instance (α : Type u) : ExtremallyDisconnected (Ultrafilter α) :=
  CompactT2.Projective.extremallyDisconnected (ultrafilter_projective α)

theorem isOpen_singleton_pure {α : Type*} (a : α) : IsOpen ({pure a} : Set (Ultrafilter α)) := by
  have : ({pure a} : Set (Ultrafilter α)) = {u | {a} ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; exact Ultrafilter.mem_pure.2 rfl
    · intro h
      obtain ⟨x, hx, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton a) h
      rw [mem_singleton_iff.1 hx]
  rw [this]
  exact ultrafilter_isOpen_basic _

/-- A subspace containing a dense open subset of an extremally disconnected space is
extremally disconnected. -/
theorem extremallyDisconnected_of_dense_isOpen {Z : Type*} [TopologicalSpace Z]
    [ExtremallyDisconnected Z] {Y A : Set Z} (hA : IsOpen A) (hAd : Dense A) (hAY : A ⊆ Y) :
    ExtremallyDisconnected Y where
  open_closure W hW := by
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, Subtype.image_preimage_coe]
    have : closure (Y ∩ W') = closure (W' ∩ A) := by
      refine subset_antisymm (closure_minimal ?_ isClosed_closure)
        (closure_mono fun x hx ↦ ⟨hAY hx.2, hx.1⟩)
      exact inter_subset_right.trans (hAd.open_subset_closure_inter hW')
    rw [this]
    exact (ExtremallyDisconnected.open_closure _ (hW'.inter hA)).preimage continuous_subtypeVal

/-! ### The section of the remainder -/

section Remainder

variable (K : Type u)

/-- The nonprincipal ultrafilters on `K × ℕ`. -/
def remainder : Set (Ultrafilter (K × ℕ)) := {u | ∀ d, ({d}ᶜ : Set (K × ℕ)) ∈ u}

theorem pure_notMem_remainder (d : K × ℕ) : pure d ∉ remainder K := fun h ↦
  (Ultrafilter.mem_pure.1 (h d)) rfl

theorem isClosed_remainder : IsClosed (remainder K) := by
  have : remainder K = ⋂ d : K × ℕ, {u : Ultrafilter (K × ℕ) | {d}ᶜ ∈ u} := by
    ext u; simp [remainder]
  rw [this]
  exact isClosed_iInter fun d ↦ ultrafilter_isClosed_basic _

variable [TopologicalSpace K] [CompactSpace K] [T2Space K]

/-- The projection of ultrafilters on `K × ℕ` to `K`. -/
def proj : Ultrafilter (K × ℕ) → K := Ultrafilter.extend Prod.fst

theorem continuous_proj : Continuous (proj K) := continuous_ultrafilter_extend _

theorem surjOn_proj : ∀ k : K, ∃ u ∈ remainder K, proj K u = k := by
  intro k
  refine ⟨(hyperfilter ℕ).map (fun n ↦ (k, n)), fun d ↦ ?_, ?_⟩
  · rw [Ultrafilter.mem_map]
    refine mem_of_superset (compl_mem_hyperfilter_of_finite (finite_singleton d.2)) ?_
    intro n hn hd
    exact hn (by rw [mem_singleton_iff] at hd ⊢; rw [← hd])
  · rw [proj, ultrafilter_extend_eq_iff, Ultrafilter.coe_map, Ultrafilter.coe_map, map_map]
    exact tendsto_const_nhds

variable [ExtremallyDisconnected K]

theorem exists_section : ∃ s : K → Ultrafilter (K × ℕ), Continuous s ∧
    (∀ k, s k ∈ remainder K) ∧ ∀ k, proj K (s k) = k := by
  have : CompactSpace (remainder K) := isCompact_iff_compactSpace.mp
    (isClosed_remainder K).isCompact
  have hsurj : Function.Surjective fun u : remainder K ↦ proj K u.val := fun k ↦ by
    obtain ⟨u, hu, rfl⟩ := surjOn_proj K k
    exact ⟨⟨u, hu⟩, rfl⟩
  obtain ⟨h, hh, hid⟩ := CompactT2.ExtremallyDisconnected.projective (A := K) continuous_id
    ((continuous_proj K).comp continuous_subtypeVal) hsurj
  exact ⟨fun k ↦ (h k).val, continuous_subtypeVal.comp hh, fun k ↦ (h k).property,
    fun k ↦ congr_fun hid k⟩

end Remainder

/-! ### The space -/

section Space

variable (R : Type u) [TopologicalSpace R]

/-- The extremally disconnected compactum into which `R` is lifted. -/
abbrev Stone : Type u := RegularOpenStone (Clop R → Bool)

/-- The chosen section of the remainder over `Stone R`. -/
def sec : Stone R → Ultrafilter (Stone R × ℕ) := (exists_section (Stone R)).choose

theorem continuous_sec : Continuous (sec R) := (exists_section (Stone R)).choose_spec.1

theorem sec_mem_remainder (k : Stone R) : sec R k ∈ remainder (Stone R) :=
  (exists_section (Stone R)).choose_spec.2.1 k

theorem proj_sec (k : Stone R) : proj (Stone R) (sec R k) = k :=
  (exists_section (Stone R)).choose_spec.2.2 k

/-- The embedding of `R` into the remainder. -/
def emb (p : R) : Ultrafilter (Stone R × ℕ) := sec R (lift p)

theorem continuous_emb [PSpace R] : Continuous (emb R) := (continuous_sec R).comp continuous_lift

theorem emb_ne_pure (p : R) (d : Stone R × ℕ) : emb R p ≠ pure d := fun h ↦
  pure_notMem_remainder _ d (h ▸ sec_mem_remainder R _)

/-- The two sides of a clopen subset of `R` have separated images. -/
theorem exists_separating_open {C : Set R} (hC : IsClopen C) :
    ∃ O₁ O₂ : Set (Ultrafilter (Stone R × ℕ)), IsOpen O₁ ∧ IsOpen O₂ ∧ Disjoint O₁ O₂ ∧
      (∀ p ∈ C, emb R p ∈ O₁) ∧ ∀ p ∉ C, emb R p ∈ O₂ := by
  let B := RegularOpenStone.basic (cylOf (⟨C, hC⟩ : Clop R))
  have hB := RegularOpenStone.isClopen_basic (cylOf (⟨C, hC⟩ : Clop R))
  have hinj : Function.Injective (sec R) :=
    Function.LeftInverse.injective (g := proj (Stone R)) (proj_sec R)
  obtain ⟨O₁, O₂, h₁, h₂, hs₁, hs₂, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (hB.isClosed.isCompact.image (continuous_sec R))
    (hB.compl.isClosed.isCompact.image (continuous_sec R))
    ((disjoint_compl_right (a := B)).image (hinj.injOn) (subset_univ _) (subset_univ _))
  refine ⟨O₁, O₂, h₁, h₂, hd, fun p hp ↦ hs₁ ⟨lift p, ?_, rfl⟩, fun p hp ↦ hs₂ ⟨lift p, ?_, rfl⟩⟩
  · exact (lift_cylOf p ⟨C, hC⟩).2 hp
  · exact fun h ↦ hp ((lift_cylOf p ⟨C, hC⟩).1 h)

/-- The underlying set of the space: principal ultrafilters and the image of `R`. -/
def carrier : Set (Ultrafilter (Stone R × ℕ)) :=
  {u | (∃ d, u = pure d) ∨ ∃ p, u = emb R p}

/-- The extremally disconnected Dowker space. -/
abbrev EDSpace : Type u := carrier R

/-- The inclusion of `R`. -/
def iota (p : R) : EDSpace R := ⟨emb R p, Or.inr ⟨p, rfl⟩⟩

theorem continuous_iota [PSpace R] : Continuous (iota R) :=
  (continuous_emb R).subtype_mk _

theorem isOpen_of_subset_pure {S : Set (EDSpace R)} (hS : ∀ x ∈ S, ∃ d, x.val = pure d) :
    IsOpen S := by
  have : S = ⋃ x ∈ S, Subtype.val ⁻¹' {x.val} := by
    ext y
    simp only [mem_iUnion, mem_preimage, mem_singleton_iff, exists_prop]
    exact ⟨fun hy ↦ ⟨y, hy, rfl⟩, fun ⟨x, hx, hxy⟩ ↦ Subtype.ext hxy ▸ hx⟩
  rw [this]
  refine isOpen_biUnion fun x hx ↦ ?_
  obtain ⟨d, hd⟩ := hS x hx
  rw [hd]
  exact (isOpen_singleton_pure d).preimage continuous_subtypeVal

theorem eq_iota_of_not_pure (x : EDSpace R) (hx : ¬ ∃ d, x.val = pure d) :
    ∃ p, x = iota R p := by
  rcases x.property with h | ⟨p, hp⟩
  · exact absurd h hx
  · exact ⟨p, Subtype.ext hp⟩

instance : ExtremallyDisconnected (EDSpace R) := by
  refine extremallyDisconnected_of_dense_isOpen (A := range pure) ?_ denseRange_pure ?_
  · rw [← biUnion_of_singleton (range pure)]
    exact isOpen_biUnion fun u ⟨d, hd⟩ ↦ hd ▸ isOpen_singleton_pure d
  · rintro _ ⟨d, rfl⟩
    exact Or.inl ⟨d, rfl⟩

instance [NormalSpace R] [PSpace R] : NormalSpace (EDSpace R) where
  normal A B hA hB hAB := by
    obtain ⟨C, hC, hAC, hCB⟩ := exists_isClopen_separating (hA.preimage (continuous_iota R))
      (hB.preimage (continuous_iota R)) (hAB.preimage _)
    obtain ⟨O₁, O₂, h₁, h₂, hd, hs₁, hs₂⟩ := exists_separating_open R hC
    let P : Set (EDSpace R) := {x | ∃ d, x.val = pure d}
    refine ⟨(Subtype.val ⁻¹' O₁ \ B) ∪ (A ∩ P), (Subtype.val ⁻¹' O₂ \ A) ∪ (B ∩ P),
      ((h₁.preimage continuous_subtypeVal).sdiff hB).union
        (isOpen_of_subset_pure R fun x hx ↦ hx.2),
      ((h₂.preimage continuous_subtypeVal).sdiff hA).union
        (isOpen_of_subset_pure R fun x hx ↦ hx.2), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · exact Or.inr ⟨hx, hxP⟩
      · obtain ⟨p, rfl⟩ := eq_iota_of_not_pure R x hxP
        exact Or.inl ⟨hs₁ p (hAC hx), fun hxB ↦ hAB.ne_of_mem hx hxB rfl⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · exact Or.inr ⟨hx, hxP⟩
      · obtain ⟨p, rfl⟩ := eq_iota_of_not_pure R x hxP
        refine Or.inl ⟨hs₂ p fun hpC ↦ hCB.ne_of_mem hpC hx rfl, fun hxA ↦ ?_⟩
        exact hAB.ne_of_mem hxA hx rfl
    · refine disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
      rcases hx₁ with ⟨hO₁, hxB⟩ | ⟨hxA, -⟩ <;> rcases hx₂ with ⟨hO₂, hxA'⟩ | ⟨hxB', -⟩
      · exact hd.ne_of_mem hO₁ hO₂ rfl
      · exact hxB hxB'
      · exact hxA' hxA
      · exact hAB.ne_of_mem hxA hxB' rfl

theorem not_countablyParacompactSpace [T2Space R] [NormalSpace R] [PSpace R]
    (hR : ¬ CountablyParacompactSpace R) :
    ¬ CountablyParacompactSpace (EDSpace R) := by
  rw [countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty] at hR ⊢
  push Not at hR
  obtain ⟨F, hFc, hFa, hF, hG⟩ := hR
  intro hX
  let F' : ℕ → Set (EDSpace R) := fun n ↦ closure (iota R '' F n)
  have hF'e : ⋂ n, F' n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    rw [mem_iInter] at hx
    by_cases hxP : ∃ d, x.val = pure d
    · obtain ⟨y, hy, hyx⟩ := mem_closure_iff.1 (hx 0) {x} (isOpen_of_subset_pure R fun z hz ↦
        (mem_singleton_iff.1 hz) ▸ hxP) rfl
      obtain ⟨q, -, rfl⟩ := hyx
      obtain ⟨d, hd⟩ := hxP
      exact emb_ne_pure R q d ((congrArg Subtype.val (mem_singleton_iff.1 hy)).trans hd)
    · obtain ⟨q, rfl⟩ := eq_iota_of_not_pure R x hxP
      obtain ⟨N, hN⟩ : ∃ N, q ∉ F N := by
        by_contra h
        push Not at h
        have : q ∈ ⋂ n, F n := mem_iInter.2 h
        rw [hF] at this
        exact this
      obtain ⟨C, hC, hqC, hCF⟩ := exists_isClopen_separating isClosed_singleton (hFc N)
        (disjoint_singleton_left.2 hN)
      obtain ⟨O₁, O₂, h₁, -, hd, hs₁, hs₂⟩ := exists_separating_open R hC
      obtain ⟨y, hy, r, hr, rfl⟩ := mem_closure_iff.1 (hx N) _ (h₁.preimage continuous_subtypeVal)
        (hs₁ q (hqC rfl))
      exact hd.ne_of_mem hy (hs₂ r fun hrC ↦ hCF.ne_of_mem hrC hr rfl) rfl
  obtain ⟨G, hGo, hFG, hG'⟩ := hX F' (fun n ↦ isClosed_closure)
    (fun m n hmn ↦ closure_mono (image_mono (hFa hmn))) hF'e
  obtain ⟨p, hp⟩ := hG (fun n ↦ iota R ⁻¹' G n) (fun n ↦ (hGo n).preimage (continuous_iota R))
    (fun n p hp ↦ hFG n (subset_closure (mem_image_of_mem _ hp)))
  have : iota R p ∈ ⋂ n, closure (G n) := mem_iInter.2 fun n ↦
    (continuous_iota R).closure_preimage_subset _ (mem_iInter.1 hp n)
  rw [hG'] at this
  exact this

end Space

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end
end

end _Consolidated_004
