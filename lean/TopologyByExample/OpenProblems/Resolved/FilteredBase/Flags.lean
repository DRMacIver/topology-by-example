/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import all TopologyByExample.OpenProblems.Resolved.MobiSeparable

/-!
# Open-bicompact presentations of spaces with a σ-point-finite subbasis

A finite set with the topology of positive membership tests can be encoded
by a sequence of finite subsets together with a finite set of marks. We
first forget which of the labels are marked, retaining the union of all
labels, and then forget the sequence. These two maps are open and have
compact Hausdorff fibres. As in `MobiSeparable`, taking countable powers
and full preimages gives the presentation for spaces whose open subbasis
is a countable union of point-finite families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin MobiSeparable

variable {J : Type}

/-- Finite subsets with the topology of positive membership tests. -/
private abbrev Pos (J : Type) := {s : J → Prop // {j | s j}.Finite}

/-- A discrete copy of the finite subsets. -/
private structure Mark (J : Type) where
  val : Set J
  finite : val.Finite

private instance : TopologicalSpace (Mark J) := ⊥

private instance : DiscreteTopology (Mark J) := ⟨rfl⟩

private theorem mark_ext {a b : Mark J} (h : a.val = b.val) : a = b := by
  cases a
  cases b
  congr

private theorem finite_submarks {A : Set J} (hA : A.Finite) :
    {a : Mark J | a.val ⊆ A}.Finite :=
  hA.powerset.preimage (fun _ _ _ _ h => mark_ext h)

/-- The sequence of marks has finite union. -/
private abbrev Stream (J : Type) := {s : ℕ → Mark J // (⋃ n, (s n).val).Finite}

private abbrev labels (s : Stream J) := ⋃ n, (s.val n).val

private abbrev Source (J : Type) := Mark J × Stream J

private structure Flags (J : Type) where
  supp : Pos J
  data : Stream J
  sub : ∀ j ∈ labels data, supp.val j

private theorem flags_ext {a b : Flags J} (h : a.supp = b.supp) (k : a.data = b.data) :
    a = b := by
  cases a
  cases b
  congr

private def forget (x : Source J) : Flags J where
  supp := ⟨fun j => j ∈ x.1.val ∪ labels x.2, x.1.finite.union x.2.property⟩
  data := x.2
  sub _ hj := Or.inr hj

private instance : TopologicalSpace (Flags J) := coinduced forget inferInstance

private theorem continuous_forget : Continuous (forget (J := J)) := continuous_coinduced_rng

private theorem continuous_data : Continuous (Flags.data (J := J)) :=
  continuous_coinduced_dom.mpr continuous_snd

private def markAll (A : Pos J) : Mark J := ⟨{j | A.val j}, A.property⟩

private theorem forget_all (A : Pos J) (s : Stream J) (h : ∀ j ∈ labels s, A.val j) :
    forget (markAll A, s) = ⟨A, s, h⟩ := by
  refine flags_ext (Subtype.ext (funext fun j => propext ?_)) rfl
  exact or_iff_left_of_imp (h j)

private theorem surjective_forget : Surjective (forget (J := J)) :=
  fun y => ⟨_, forget_all y.supp y.data y.sub⟩

private theorem compact_forget (y : Flags J) : IsCompact (forget ⁻¹' {y}) := by
  apply Set.Finite.isCompact
  refine ((finite_submarks y.supp.property).prod (finite_singleton y.data)).subset ?_
  rintro ⟨a, s⟩ (rfl : forget (a, s) = y)
  exact ⟨fun _ hj => Or.inl hj, rfl⟩

private theorem open_label (j : J) : IsOpen {s : Stream J | j ∈ labels s} := by
  have eq : {s : Stream J | j ∈ labels s} =
      ⋃ n, (fun s : Stream J => s.val n) ⁻¹' {a : Mark J | j ∈ a.val} := by
    ext s
    simp [labels]
  rw [eq]
  exact isOpen_iUnion fun n => (isOpen_discrete _).preimage
    ((continuous_apply n).comp continuous_subtypeVal)

/-- Forgetting the marks is open since any label already in the stream
is still present in all sufficiently close streams. -/
private theorem open_forget : IsOpenMap (forget (J := J)) := by
  intro O hO
  refine isOpen_coinduced.mpr (isOpen_iff_forall_mem_open.mpr ?_)
  rintro ⟨a, s⟩ ⟨⟨b, t⟩, ht, h⟩
  obtain rfl : t = s := congrArg Flags.data h
  let G := ⋂ j ∈ labels t, {u : Stream J | j ∈ labels u}
  have hG : IsOpen G := t.property.isOpen_biInter fun j _ => open_label j
  let V := G ∩ (fun u => (b, u)) ⁻¹' O
  have hV : IsOpen V := hG.inter (hO.preimage (continuous_const.prodMk continuous_id))
  refine ⟨{a} ×ˢ V, ?_, (isOpen_discrete _).prod hV, rfl,
    mem_iInter₂.mpr (fun _ hj => hj), ht⟩
  rintro ⟨c, u⟩ ⟨(rfl : c = a), hu, ho⟩
  have hu' : labels t ⊆ labels u := fun j hj => mem_iInter₂.mp hu j hj
  refine ⟨(b, u), ho, flags_ext (Subtype.ext (funext fun j => ?_)) rfl⟩
  have he : (j ∈ b.val ∪ labels t) = (j ∈ c.val ∪ labels t) :=
    congrFun (congrArg (fun x => x.supp.val) h) j
  change (j ∈ b.val ∪ labels u) = (j ∈ c.val ∪ labels u)
  by_cases hj : j ∈ labels t
  · simp [hu' hj]
  · simpa [hj] using congrArg (fun p => p ∨ j ∈ labels u) he

private theorem continuous_supp : Continuous (Flags.supp (J := J)) := by
  refine continuous_coinduced_dom.mpr ((continuous_pi fun j =>
    continuous_Prop.mpr ?_).subtype_mk _)
  exact ((isOpen_discrete {a : Mark J | j ∈ a.val}).preimage continuous_fst).union
    ((open_label j).preimage continuous_snd)

private theorem surjective_supp : Surjective (Flags.supp (J := J)) := by
  intro A
  let s : Stream J := ⟨fun _ => markAll A,
    (markAll A).finite.subset (iUnion_subset fun _ => Subset.rfl)⟩
  refine ⟨⟨A, s, fun j hj => ?_⟩, rfl⟩
  exact (mem_iUnion.mp hj).choose_spec

private theorem sep_supp : FibreSep (Flags.supp (J := J)) := by
  intro x y hxy he
  have h : x.data ≠ y.data := fun h => hxy (flags_ext he h)
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation h
  exact ⟨_, _, hU.preimage continuous_data, hV.preimage continuous_data, hx, hy, hd.preimage _⟩

/-- A fixed support permits a compact product of streams. -/
private theorem compact_supp (A : Pos J) : IsCompact (Flags.supp ⁻¹' {A}) := by
  let K := {s : Stream J | ∀ j ∈ labels s, A.val j}
  have hK : IsCompact K := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    convert isCompact_univ_pi (fun _ : ℕ => (finite_submarks A.property).isCompact) using 1
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩ n _ j hj
      exact hs j (mem_iUnion.mpr ⟨n, hj⟩)
    · intro ht
      have h : (⋃ n, (t n).val) ⊆ {j | A.val j} :=
        iUnion_subset fun n => ht n (mem_univ n)
      exact ⟨⟨t, A.property.subset h⟩, fun _ hj => h hj, rfl⟩
  convert hK.image (continuous_forget.comp
    ((continuous_const (y := markAll A)).prodMk continuous_id))
    using 1
  ext y
  constructor
  · intro hy
    obtain rfl : y.supp = A := hy
    exact ⟨y.data, y.sub, forget_all y.supp y.data y.sub⟩
  · rintro ⟨s, hs, rfl⟩
    exact congrArg Flags.supp (forget_all A s hs)

private theorem open_contains (A : Pos J) : IsOpen {T : Pos J | ∀ j, A.val j → T.val j} := by
  have h : {T : Pos J | ∀ j, A.val j → T.val j} =
      ⋂ j ∈ {j | A.val j}, (fun T : Pos J => T.val j) ⁻¹' {True} := by
    ext T
    simp
  rw [h]
  exact A.property.isOpen_biInter fun j _ =>
    isOpen_singleton_true.preimage ((continuous_apply j).comp continuous_subtypeVal)

/-- Enlarge the support at an arbitrarily late coordinate of the stream. -/
private theorem open_supp : IsOpenMap (Flags.supp (J := J)) := by
  intro O hO
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨⟨a, s⟩, rfl⟩ := surjective_forget y
  refine ⟨_, ?_, open_contains (forget (a, s)).supp, fun _ => id⟩
  intro T hT
  let u (m n : ℕ) := if m = n then markAll T else s.val n
  have hu (m : ℕ) : (⋃ n, (u m n).val) ⊆ {j | T.val j} := by
    refine iUnion_subset fun n => ?_
    unfold u
    split
    · exact Subset.rfl
    · exact fun j hj => hT j (Or.inr (mem_iUnion.mpr ⟨n, hj⟩))
  let v (m : ℕ) : Stream J := ⟨u m, T.property.subset (hu m)⟩
  have ht : Tendsto v atTop (𝓝 s) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun n =>
      tendsto_const_nhds.congr' ?_)
    filter_upwards [eventually_gt_atTop n] with m hm
    exact (ite_eq_right hm.ne').symm
  have he : ∀ᶠ m in atTop, forget (a, v m) ∈ O := (continuous_forget.tendsto (a, s)).comp
    (tendsto_const_nhds.prodMk_nhds ht) (hO.mem_nhds hy)
  obtain ⟨m, hm⟩ := he.exists
  refine ⟨forget (a, v m), hm, Subtype.ext (funext fun j => propext ⟨?_, ?_⟩)⟩
  · rintro (hj | hj)
    · exact hT j (Or.inl hj)
    · exact hu m hj
  · intro hj
    exact Or.inr (mem_iUnion.mpr ⟨m, by simpa [v, u, markAll] using hj⟩)

/-- Encode each point by the subbasic neighbourhoods to which it belongs,
grouped into point-finite families. -/
private theorem exists_code {Z : Type} [tZ : TopologicalSpace Z] [T1Space Z]
    (U : ℕ → Set (Set Z)) (hU : tZ = generateFrom (⋃ n, U n))
    (hf : ∀ n z, {W ∈ U n | z ∈ W}.Finite) :
    ∃ e : Z → ℕ → Pos (Set Z), IsEmbedding e := by
  let e (z : Z) (n : ℕ) : Pos (Set Z) := ⟨fun W => W ∈ U n ∧ z ∈ W, hf n z⟩
  have hc : Continuous e := by
    refine continuous_pi fun n => (continuous_pi fun W => continuous_Prop.mpr ?_).subtype_mk _
    change IsOpen {z | W ∈ U n ∧ z ∈ W}
    by_cases h : W ∈ U n
    · have hW : IsOpen W := TopologicalSpace.le_def.mp hU.le W
        (isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, h⟩))
      simpa [h] using hW
    · simp [h]
  have hi : IsInducing e := by
    refine ⟨le_antisymm (continuous_iff_le_induced.mp hc) ?_⟩
    refine (le_generateFrom fun W hW => ?_).trans_eq hU.symm
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    have ht : Continuous (fun f : ℕ → Pos (Set Z) => (f n).val W) :=
      (continuous_apply W).comp (continuous_subtypeVal.comp (continuous_apply n))
    refine isOpen_induced_iff.mpr ⟨_, isOpen_singleton_true.preimage ht, ?_⟩
    ext
    simp [e, hn]
  exact ⟨e, hi, hi.injective⟩

private theorem t1_of_sep {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y]
    {f : X → Y} (hc : Continuous f) (hf : FibreSep f) : T1Space X := by
  refine t1Space_iff_exists_open.mpr fun a b hab => ?_
  by_cases h : f a = f b
  · obtain ⟨U, V, hU, _, ha, hb, hd⟩ := hf a b hab h
    exact ⟨U, hU, ha, fun h => Set.disjoint_left.mp hd h hb⟩
  exact ⟨_, isClosed_singleton.isOpen_compl.preimage hc, h, fun k => k rfl⟩

private theorem postcompose {X Y Z : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] {f : X → Y}
    (hf : IsOpenBicompactMap f) (e : Y ≃ₜ Z) : IsOpenBicompactMap (e ∘ f) := by
  refine ⟨e.continuous.comp hf.1, e.isOpenMap.comp hf.2.1,
    e.surjective.comp hf.2.2.1, fun z => ?_⟩
  have h : (e ∘ f) ⁻¹' {z} = f ⁻¹' {e.symm z} := by
    ext
    exact e.toEquiv.eq_symm_apply.symm
  rw [h]
  exact hf.2.2.2 _

/-- Any subspace of a countable power of the space of finite subsets with
the topology of positive membership tests has a two-step presentation. -/
public theorem from_positive (S : Set (ℕ → {s : J → Prop // {j | s j}.Finite})) :
    ∃ (M N : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace N)
        (p : M → N) (q : N → S), MetrizableSpace M ∧ (T1Space S → T1Space N) ∧
      (T2Space S → T2Space N) ∧ IsOpenBicompactMap p ∧ IsOpenBicompactMap q := by
  let Q := Pi.map fun _ : ℕ => Flags.supp (J := J)
  have hQ := bicompact_restrict (f := Q) (.piMap fun _ => continuous_supp)
    (.piMap (fun _ => open_supp) (.of_forall fun _ => surjective_supp))
    (Surjective.piMap fun _ => surjective_supp) (isCompact_pi compact_supp)
    (fibreSep_pi sep_supp) S
  have hP := bicompact_restrict (f := Pi.map fun _ : ℕ => forget)
    (.piMap fun _ => continuous_forget)
    (.piMap (fun _ => open_forget) (.of_forall fun _ => surjective_forget))
    (Surjective.piMap fun _ => surjective_forget) (isCompact_pi compact_forget)
    (fun a b hab _ => t2_separation hab) (Q ⁻¹' S)
  have hs := fibreSep_restrict (f := Q) (fibreSep_pi sep_supp) S
  have : MetrizableSpace (Stream J) := IsEmbedding.subtypeVal.metrizableSpace
  exact ⟨_, _, _, _, _, _, inferInstance, fun _ => t1_of_sep hQ.1 hs,
    fun _ => t2_of_fibreSep hQ.1 hs, hP, hQ⟩

/-- A T₁ space with a σ-point-finite open subbasis is a second generation
open-bicompact image of a metric space. For a Hausdorff target, the
intermediate space can also be taken Hausdorff. -/
public theorem from_point_finite {Z : Type} [tZ : TopologicalSpace Z] [T1Space Z]
    (U : ℕ → Set (Set Z)) (hU : tZ = generateFrom (⋃ n, U n))
    (hf : ∀ n z, {W ∈ U n | z ∈ W}.Finite) :
    ∃ (M N : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace N)
        (p : M → N) (q : N → Z), MetrizableSpace M ∧ T1Space N ∧
      (T2Space Z → T2Space N) ∧ IsOpenBicompactMap p ∧ IsOpenBicompactMap q := by
  obtain ⟨e, he⟩ := exists_code U hU hf
  obtain ⟨M, N, _, _, p, q, hM, h1, h2, hp, hq⟩ := from_positive (range e)
  exact ⟨M, N, _, _, p, _, hM, h1 he.toHomeomorph.symm.isEmbedding.t1Space,
    fun _ => h2 he.toHomeomorph.symm.isEmbedding.t2Space, hp,
    postcompose hq he.toHomeomorph.symm⟩

end TopologyByExample.OpenProblems.Resolved.FilteredBase
