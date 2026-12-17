/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Theorems.LocalPathlessCompactness
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013

/-!
# A porcupine of sine continuum networks

Each point of a spine carries a connected arm. Neighbourhoods of a spine point
can be restricted freely on its own arm but must include all other nearby arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Porcupine

/-- One copy of the pointed space over each point of the spine. -/
@[ext] structure Space (X : Type) {Y : Type} (o : Y) where
  /-- The point of attachment. -/
  base : X
  /-- The position on the attached arm. -/
  pos : Y

variable {X Y : Type} {o : Y}

/-- Inclusion of a single arm. -/
def arm (x : X) (y : Y) : Space X o := ⟨x, y⟩

/-- The embedded spine. -/
def spine (x : X) : Space X o := arm x o

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (Space X o) where
  IsOpen U := (∀ x, IsOpen (arm x ⁻¹' U)) ∧
    ∀ x, spine x ∈ U → ∀ᶠ i in 𝓝 x, i ≠ x → ∀ y, arm i y ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨fun x ↦ (h.1 x).inter (k.1 x), fun x hx ↦
    ((h.2 x hx.1).and (k.2 x hx.2)).mono fun _ hi e y ↦ ⟨hi.1 e y, hi.2 e y⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro x
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 x
    · intro x hx
      obtain ⟨s, hs, hx⟩ := mem_sUnion.mp hx
      exact ((h s hs).2 x hx).mono fun i hi e y ↦ mem_sUnion.mpr ⟨s, hs, hi e y⟩

/-- Openness is tested on each arm and along the spine. -/
theorem op {U : Set (Space X o)} : IsOpen U ↔ (∀ x, IsOpen (arm x ⁻¹' U)) ∧
    ∀ x, spine x ∈ U → ∀ᶠ i in 𝓝 x, i ≠ x → ∀ y, arm i y ∈ U := Iff.rfl

/-- Each arm is continuously parametrised. -/
theorem ca (x : X) : Continuous (arm x : Y → Space X o) :=
  continuous_def.mpr fun _ h ↦ (op.mp h).1 x

private theorem cs : Continuous (spine : X → Space X o) := by
  apply continuous_def.mpr
  intro U h
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  filter_upwards [(op.mp h).2 x hx] with i hi
  by_cases he : i = x
  · exact he.symm ▸ hx
  exact hi he o

/-- Projection onto the base is continuous. -/
theorem cb : Continuous (Space.base : Space X o → X) := by
  apply continuous_def.mpr
  intro U h
  exact op.mpr ⟨fun _ ↦ h.preimage continuous_const, fun x hx ↦
    (eventually_mem_nhds_iff.mpr (h.mem_nhds hx)).mono
      fun i hi _ _ ↦ show i ∈ U from mem_of_mem_nhds hi⟩


/-- Open sets in a single arm away from the spine are open. -/
theorem open_arm (x : X) {V : Set Y} (hv : IsOpen V) (hn : o ∉ V) :
    IsOpen (arm x '' V : Set (Space X o)) := by
  refine op.mpr ⟨fun i ↦ ?_, ?_⟩
  · by_cases h : x = i
    · subst i
      rwa [preimage_image_eq _ (show Function.Injective (arm x : Y → Space X o) from
        fun _ _ he ↦ congrArg Space.pos he)]
    rw [show arm i ⁻¹' (arm x '' V : Set (Space X o)) = ∅ by
      exact eq_empty_iff_forall_notMem.mpr fun _ ⟨_, _, e⟩ ↦ h (congrArg Space.base e)]
    exact isOpen_empty
  · rintro i ⟨y, hy, he⟩
    exact (hn ((show y = o from congrArg Space.pos he) ▸ hy)).elim

section
variable [T1Space X] [T1Space Y]

private theorem nbhd {x : X} {y : Y} {U : Set (Space X o)} :
    U ∈ 𝓝 (arm x y) ↔ arm x ⁻¹' U ∈ 𝓝 y ∧
      (y = o → ∀ᶠ i in 𝓝 x, i ≠ x → ∀ z, arm i z ∈ U) := by
  constructor
  · intro h
    refine ⟨(ca x).continuousAt.preimage_mem_nhds h, ?_⟩
    rintro rfl
    obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp h
    exact ((op.mp ho).2 _ hm).mono fun _ hi e z ↦ hv (hi e z)
  rintro ⟨h, h'⟩
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp h
  by_cases he : y = o
  · subst y
    obtain ⟨A, ha, hao, hx⟩ := mem_nhds_iff.mp (h' rfl)
    let W : Set (Space X o) := {p | p.base ∈ A ∧ (p.base = x → p.pos ∈ V)}
    refine mem_nhds_iff.mpr ⟨W, ?_, op.mpr ⟨fun i ↦ ?_, fun i hi ↦ ?_⟩, hx, fun _ ↦ hm⟩
    · rintro ⟨i, z⟩ ⟨hi, hz⟩
      by_cases hix : i = x
      · subst i
        exact hv (hz rfl)
      exact ha hi hix z
    · by_cases hix : i = x
      · simpa [W, hix, arm, hx] using ho
      have heq : arm i ⁻¹' W = {z : Y | i ∈ A} := by ext; simp [W, arm, hix]
      rw [heq]
      exact isOpen_const
    · have hA := hao.mem_nhds (show i ∈ A from hi.1)
      by_cases hix : i = x
      · subst i
        filter_upwards [hA] with k hk
        exact fun he _ ↦ ⟨hk, fun h ↦ (he h).elim⟩
      filter_upwards [hA, isOpen_compl_singleton.mem_nhds hix] with k hk hn
      exact fun _ _ ↦ ⟨hk, fun h ↦ (hn h).elim⟩
  · refine mem_nhds_iff.mpr ⟨arm x '' (V \ {o}), ?_,
      open_arm x (ho.sdiff isClosed_singleton) (fun h ↦ h.2 rfl), _, ⟨hm, he⟩, rfl⟩
    exact image_subset_iff.mpr fun _ h ↦ hv h.1

instance [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (Space X o) := by
  refine ⟨fun ⟨x, y⟩ ↦ ?_⟩
  change (𝓝 (arm x y : Space X o)).IsCountablyGenerated
  by_cases he : y = o
  · subst y
    have hn : 𝓝 (spine x : Space X o) = map (arm x) (𝓝 o) ⊔
        (comap Space.base (𝓝 x) ⊓ 𝓟 {p | p.base ≠ x}) := by
      ext U
      change U ∈ 𝓝 (arm x o : Space X o) ↔ _
      rw [nbhd, mem_sup, mem_map, mem_inf_principal, mem_comap]
      refine and_congr_right fun _ ↦ ⟨fun h ↦ ?_, ?_⟩
      · exact ⟨_, h rfl, fun p hp he ↦ hp he p.pos⟩
      · rintro ⟨V, hv, hs⟩ _
        filter_upwards [hv] with i hi
        exact fun hi' z ↦ hs (show arm i z ∈ Space.base ⁻¹' V from hi) hi'
    change (𝓝 (spine x : Space X o)).IsCountablyGenerated
    rw [hn]
    infer_instance
  · have hn : 𝓝 (arm x y : Space X o) = map (arm x) (𝓝 y) := by
      ext U
      rw [nbhd, mem_map]
      simp [he]
    rw [hn]
    infer_instance

instance : T1Space (Space X o) where
  t1 p := by
    obtain ⟨x, y⟩ := p
    refine isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ ?_, fun i _ ↦ ?_⟩)
    · by_cases hi : i = x
      · subst i
        simp only [preimage, arm, mem_compl_iff, mem_singleton_iff, Space.mk.injEq, true_and]
        exact isOpen_compl_singleton
      simp [arm, preimage, hi]
    · by_cases hi : i = x
      · subst i
        exact Eventually.of_forall fun j hj z h ↦ hj (congrArg Space.base h)
      filter_upwards [isOpen_compl_singleton.mem_nhds hi] with j hj
      exact fun _ z h ↦ hj (congrArg Space.base h)

private def expand (S T : Set (Space X o)) (A : Set X) (U : X → Set Y) : Set (Space X o) :=
  {p | ((arm p.base ⁻¹' S).Nonempty ∧ p.pos ∈ U p.base) ∨
    (p.base ∈ A ∧ ¬(arm p.base ⁻¹' T).Nonempty)}

private theorem expand_nhds {S T : Set (Space X o)} (h : Disjoint S (closure T))
    {A : Set X} (ha : IsOpen A) (hs : spine ⁻¹' S ⊆ A)
    {U : X → Set Y} (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, arm x ⁻¹' S ⊆ U x) :
    expand S T A U ∈ 𝓝ˢ S := by
  apply mem_nhdsSet_iff_forall.mpr
  rintro ⟨x, y⟩ hy
  apply nbhd.mpr
  constructor
  · exact mem_of_superset ((ho x).mem_nhds (hu x hy)) fun z hz ↦ Or.inl ⟨⟨y, hy⟩, hz⟩
  rintro rfl
  have hmiss : spine x ∈ (closure T)ᶜ := fun ht ↦ disjoint_left.mp h hy ht
  filter_upwards [(op.mp isClosed_closure.isOpen_compl).2 x hmiss,
    ha.mem_nhds (hs hy)] with i hi hi'
  exact fun he z ↦ Or.inr ⟨hi', fun ⟨t, ht⟩ ↦ hi he t (subset_closure ht)⟩

instance [CompletelyNormalSpace X] [CompletelyNormalSpace Y] :
    CompletelyNormalSpace (Space X o) := by
  constructor
  intro S T h k
  have sep {Z : Type} [TopologicalSpace Z] [CompletelyNormalSpace Z]
      {f : Z → Space X o} (hf : Continuous f) : SeparatedNhds (f ⁻¹' S) (f ⁻¹' T) :=
    separatedNhds_iff_disjoint.mpr (completely_normal
      ((h.preimage f).mono_left (hf.closure_preimage_subset S))
      ((k.preimage f).mono_right (hf.closure_preimage_subset T)))
  obtain ⟨A, B, ha, hb, hA, hB, hab⟩ := sep cs
  choose U V hu hv hU hV hd using fun x ↦ sep (ca x)
  apply Filter.disjoint_iff.mpr
  refine ⟨_, expand_nhds k ha hA hu hU, _, expand_nhds h.symm hb hB hv hV,
    disjoint_left.mpr ?_⟩
  intro p hp hq
  rcases hp with ⟨hs, hs'⟩ | ⟨ha', ht⟩ <;> rcases hq with ⟨ht', hv'⟩ | ⟨hb', hs''⟩
  · exact disjoint_left.mp (hd _) hs' hv'
  · exact hs'' hs
  · exact ht ht'
  · exact disjoint_left.mp hab ha' hb'

end

instance [Nonempty X] : Nonempty (Space X o) := ⟨spine (Classical.arbitrary X)⟩

instance [Nontrivial X] : Nontrivial (Space X o) :=
  Function.Injective.nontrivial (f := spine) fun _ _ e ↦ congrArg Space.base e

instance [PreconnectedSpace X] [PreconnectedSpace Y] : PreconnectedSpace (Space X o) := by
  constructor
  rcases isEmpty_or_nonempty X with hx | hx
  · rw [show (univ : Set (Space X o)) = ∅ from
      eq_empty_iff_forall_notMem.mpr fun p _ ↦ isEmptyElim p.base]
    exact isPreconnected_empty
  let x := Classical.arbitrary X
  suffices connectedComponent (spine x : Space X o) = univ by
    rw [← this]
    exact isPreconnected_connectedComponent
  apply eq_univ_of_forall
  intro p
  have h := (isPreconnected_range (cs (o := o) (X := X))).union'
    (show (range spine ∩ range (arm p.base : Y → Space X o)).Nonempty from
      ⟨spine p.base, mem_range_self _, mem_range_self o⟩) (isPreconnected_range (ca p.base))
  exact h.subset_connectedComponent (Or.inl (mem_range_self x)) (Or.inr ⟨p.pos, rfl⟩)

instance [LocallyConnectedSpace X] [LocallyConnectedSpace Y] [PreconnectedSpace Y] :
    LocallyConnectedSpace (Space X o) := by
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U hu p _ ↦
    op.mpr ⟨fun i ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, fun x h ↦ ?_⟩
  · have hU : y ∈ arm i ⁻¹' U := connectedComponentIn_subset U p (a := arm i y) hy
    refine mem_of_superset (connectedComponentIn_mem_nhds (((op.mp hu).1 i).mem_nhds hU)) ?_
    rw [connectedComponentIn_eq (show arm i y ∈ connectedComponentIn U p from hy)]
    exact image_subset_iff.mp
      ((isPreconnected_connectedComponentIn.image _
        (ca i).continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_connectedComponentIn hU))
        (image_subset_iff.mpr (connectedComponentIn_subset _ _)))
  · have hU : x ∈ spine ⁻¹' U := connectedComponentIn_subset U p (a := spine x) h
    filter_upwards [(op.mp hu).2 x hU,
      connectedComponentIn_mem_nhds ((hu.preimage cs).mem_nhds hU)] with i hi hi' he y
    have him : spine i ∈ connectedComponentIn U p := by
      rw [connectedComponentIn_eq h]
      exact
        (isPreconnected_connectedComponentIn.image _ cs.continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_connectedComponentIn hU))
        (image_subset_iff.mpr (connectedComponentIn_subset _ _)) (mem_image_of_mem _ hi')
    rw [connectedComponentIn_eq him]
    exact (isPreconnected_range (ca i)).subset_connectedComponentIn
      ⟨o, rfl⟩ (range_subset_iff.mpr (hi he)) (mem_range_self y)

private theorem retract_arm [T1Space X] (x : X) :
    ∃ f : Space X o → Y, Continuous f ∧ ∀ y, f (arm x y) = y := by
  classical
  let f : Space X o → Y := fun p ↦ if p.base = x then p.pos else o
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    refine op.mpr ⟨fun i ↦ ?_, fun i hi ↦ ?_⟩
    · rw [← preimage_comp]
      apply hu.preimage
      by_cases he : i = x
      · simp only [he, Function.comp_def, arm, ↓reduceIte, f]
        exact continuous_id
      simpa [Function.comp_def, f, arm, he] using (continuous_const (y := o) (X := Y))
    · have ho : o ∈ U := by simpa [spine, f, arm] using hi
      by_cases he : i = x
      · subst i
        exact Eventually.of_forall fun j hj w ↦ by simp [f, arm, hj, ho]
      filter_upwards [isOpen_compl_singleton.mem_nhds he] with j hj _ w
      simp [f, arm, show j ≠ x from hj, ho]
  exact ⟨f, hf, fun y ↦ by simp [f, arm]⟩

instance [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] [PathConnectedSpace Y] :
    LocallyPathConnectedSpace (Space X o) := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun p U hu ↦
    op.mpr ⟨fun i ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, fun x h ↦ ?_⟩
  · have hU : y ∈ arm i ⁻¹' U := pathComponentIn_subset (F := U) (x := p) (a := arm i y) hy
    refine mem_of_superset (pathComponentIn_mem_nhds (((op.mp hu).1 i).mem_nhds hU)) ?_
    intro z hz
    exact (show JoinedIn U p (arm i y) from hy).trans
      (((show JoinedIn (arm i ⁻¹' U) y z from hz).map (ca i).continuousOn).mono
        (image_preimage_subset _ _))
  · have hU : x ∈ spine ⁻¹' U := pathComponentIn_subset (F := U) (x := p) (a := spine x) h
    filter_upwards [(op.mp hu).2 x hU,
      pathComponentIn_mem_nhds ((hu.preimage cs).mem_nhds hU)] with i hi hi' he y
    have hxi : JoinedIn U (spine x) (spine i) :=
      ((show JoinedIn (spine ⁻¹' U) x i from hi').map cs.continuousOn).mono
        (image_preimage_subset _ _)
    have hiy : JoinedIn U (spine i) (arm i y) :=
      ((joinedIn_univ.mpr (PathConnectedSpace.joined o y)).map (ca i).continuousOn).mono
        (image_subset_iff.mpr fun z _ ↦ hi he z)
    exact (show JoinedIn U p (spine x) from h).trans (hxi.trans hiy)

instance [T1Space X] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (Space X o) := by
  constructor
  intro A _ hA
  have hs := (hA.image _ cb.continuousOn).subsingleton
  rintro ⟨x,y⟩ hy ⟨i,z⟩ hz
  have he : x = i := hs (mem_image_of_mem _ hy) (mem_image_of_mem _ hz)
  subst i
  obtain ⟨f,hf,h⟩ := retract_arm (o := o) x
  have he := (hA.image _ hf.continuousOn).subsingleton (mem_image_of_mem _ hy)
    (mem_image_of_mem _ hz)
  exact congrArg (arm x) ((h y).symm.trans (he.trans (h z)))

instance [T1Space X] [TotallyPathDisconnectedSpace X] [TotallyPathDisconnectedSpace Y] :
    TotallyPathDisconnectedSpace (Space X o) := by
  classical
  constructor
  rintro ⟨x, y⟩ ⟨i, z⟩ h
  have e : x = i := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map cb)
  subst i
  obtain ⟨f,hf,hf'⟩ := retract_arm (o := o) x
  have e' := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map hf)
  exact congrArg (arm x) ((hf' y).symm.trans (e'.trans (hf' z)))

/-- Compact boxes containing the spine over their base are compact. -/
theorem compact_box {K : Set X} {L : Set Y} (hk : IsCompact K) (hl : IsCompact L)
    (ho : o ∈ L) : IsCompact {p : Space X o | p.base ∈ K ∧ p.pos ∈ L} := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U hu h
  let A (s : Finset ι) := ⋃ i ∈ s, U i
  let V (s : Finset ι) := interior {x | ∀ y ∈ L, arm x y ∈ A s}
  have hv : K ⊆ ⋃ s, V s := by
    intro x hx
    obtain ⟨s, hs⟩ := (hl.image (ca (o := o) x)).elim_finite_subcover U hu (by
      rintro _ ⟨y, hy, rfl⟩
      exact h ⟨hx, hy⟩)
    have ha : IsOpen (A s) := isOpen_biUnion fun i _ ↦ hu i
    refine mem_iUnion.mpr ⟨s, mem_interior_iff_mem_nhds.mpr ?_⟩
    filter_upwards [(op.mp ha).2 x (hs (mem_image_of_mem _ ho))] with i hi y hy
    by_cases e : i = x
    · subst i
      exact hs (mem_image_of_mem _ hy)
    exact hi e y
  obtain ⟨S, hs⟩ := hk.elim_finite_subcover V (fun _ ↦ isOpen_interior) hv
  refine ⟨S.biUnion id, fun p hp ↦ ?_⟩
  obtain ⟨s, hS, hV⟩ := mem_iUnion₂.mp (hs hp.1)
  obtain ⟨i, hi, him⟩ := mem_iUnion₂.mp (interior_subset hV p.pos hp.2)
  exact mem_biUnion (Finset.mem_biUnion.mpr ⟨s, hS, hi⟩) him

instance [SigmaCompactSpace X] [SigmaCompactSpace Y] : SigmaCompactSpace (Space X o) := by
  refine ⟨fun n ↦ {p | p.base ∈ compactCovering X n ∧ p.pos ∈ insert o (compactCovering Y n)},
    fun n ↦ compact_box (isCompact_compactCovering X n)
      ((isCompact_compactCovering Y n).insert o) (mem_insert _ _), eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨i, hi⟩ := exists_mem_compactCovering p.base
  obtain ⟨j, hj⟩ := exists_mem_compactCovering p.pos
  exact mem_iUnion.mpr ⟨max i j, compactCovering_subset _ (le_max_left _ _) hi,
    Or.inr (compactCovering_subset _ (le_max_right _ _) hj)⟩

/-- Meagreness on every arm suffices. -/
theorem meagre (hm : IsMeagre (univ : Set Y)) : IsMeagre (univ : Set (Space X o)) := by
  obtain ⟨S, hs, hc, hu⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp (hu (mem_univ o))
  let K (B) : Set (Space X o) := Space.pos ⁻¹' closure (A ∪ B)
  have hk (B) (hb : B ∈ S) : IsMeagre (K B) := by
    have h1 : IsClosed (K B) := by
      exact isOpen_compl_iff.mp (op.mpr ⟨fun _ ↦ isClosed_closure.isOpen_compl,
        fun _ h ↦ (h (subset_closure (Or.inl hxa))).elim⟩)
    apply IsNowhereDense.isMeagre
    rw [h1.isNowhereDense_iff]
    apply eq_empty_iff_forall_notMem.mpr
    intro p hp
    have hsub : arm p.base ⁻¹' interior (K B) ⊆ interior (closure (A ∪ B)) :=
      interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage (ca p.base))
    rw [show interior (closure (A ∪ B)) = ∅ from (hs A ha).union (hs B hb)] at hsub
    exact hsub (show p.pos ∈ arm p.base ⁻¹' interior (K B) from hp)
  refine (isMeagre_biUnion hc hk).mono fun p _ ↦ ?_
  obtain ⟨B, hb, hp⟩ := mem_sUnion.mp (hu (mem_univ p.pos))
  exact mem_biUnion hb (show p ∈ K B from subset_closure (Or.inr hp))

/-- No countable deletion can meet every arm. -/
theorem not_dispersion [Uncountable X] [Nontrivial Y] [PreconnectedSpace Y] :
    ¬HasCountableDispersionSet (Space X o) := by
  rintro ⟨D, hc, hd⟩
  have hcount := hc.image Space.base
  obtain ⟨i, hi⟩ := nonempty_compl.mpr
    (fun h ↦ not_countable_univ (α := X) (h ▸ hcount))
  have hs : range (arm i : Y → Space X o) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ h
    exact hi ⟨_, h, rfl⟩
  obtain ⟨y, hy⟩ := exists_ne o
  exact hy (congrArg Space.pos (hd _ hs (isPreconnected_range (ca i))
    (mem_range_self y) (mem_range_self o)))

/-- The punctured arms are disjoint open sets. -/
theorem not_ccc [Uncountable X] [T1Space Y] [Nontrivial Y] :
    ¬∀ S : Set (Set (Space X o)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  obtain ⟨y, hy⟩ := exists_ne o
  intro h
  let L (i : X) := (arm i '' {o}ᶜ : Set (Space X o))
  have hd : ∀ {i j : X}, i ≠ j → Disjoint (L i) (L j) := by
    rintro i j hn
    exact disjoint_left.mpr fun _ ⟨_, _, e⟩ ⟨_, _, f⟩ ↦ hn (congrArg Space.base (e.trans f.symm))
  have hc : (range L).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨open_arm i isOpen_compl_singleton (fun he ↦ he rfl), _, y, hy, rfl⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact hd (fun he ↦ hn (congrArg L he))
  have hinj : Function.Injective L := by
    intro i j he
    by_contra hn
    have hm : arm i y ∈ L i := ⟨y, hy, rfl⟩
    exact disjoint_left.mp (hd hn) hm (he ▸ hm)
  have : Countable (range L) := hc.to_subtype
  exact not_countable (α := X) (Function.Injective.countable
    (show Function.Injective (Set.rangeFactorization L) from
      fun _ _ h ↦ hinj (congrArg Subtype.val h)))

local notation "G" => SineContinuumNetwork.Space

/-- Attach each copy at the same point of the network. -/
def origin : G := Classical.arbitrary G

/-- A sine continuum network carrying a copy of itself at each point. -/
abbrev Network := Space G origin

instance : Uncountable G := by
  constructor
  intro h
  have := totallyDisconnectedSpace_of_countable_metrizable G
  obtain ⟨x, y, hne⟩ := exists_pair_ne G
  exact hne (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

/-- This porcupine is meagre. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Network) := by
  have hn : ¬HasIsolatedPoint G := by
    rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := exists_ne x
    have h : ({x} : Set G) = univ :=
      IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    exact hy (show y ∈ ({x} : Set G) by rw [h]; trivial)
  have : NowhereLocallyCompactSpace G :=
    nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated hn
  have : KCSpace G := kcSpace_of_t2Space
  exact not_not_intro (meagre meagre_of_sigmaCompact_kc_nowhere)

end TopologyByExample.Porcupine
