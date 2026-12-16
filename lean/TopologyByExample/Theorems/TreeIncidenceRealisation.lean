/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Nat
public import TopologyByExample.Spaces.IncidenceEmbed
import all TopologyByExample.Spaces.SparseTwin037
public import TopologyByExample.Spaces.TreeIncidence
public import TopologyByExample.Theorems.BooleanAxes
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IncidenceAxesRigidity
public import TopologyByExample.Theorems.IncidenceRealisation
public import TopologyByExample.Theorems.OmegaIncidenceFactor
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SplitHomeomorphisms

/-!
# `TopologyByExample.Theorems.TreeIncidenceRealisation`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.TreeTranslations
section _Consolidated_001

/-!
# Continuous families of translations in the tree topology

Suppose a compact Hausdorff parameter space gives a family of translations,
locally constant in each coordinate, with supports contained in a fixed
finite union of branches. On the ambient product the action is continuous
coordinatewise. For a proper closed set F, project the inverse image of F
over a closed neighbourhood of the parameter. The projection is still closed
in the product and its supports are still limited to finitely many branches.

Along any branch, translation in the successive coordinates therefore extends
jointly continuously to the identity at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model) {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]

private def act (g : Z → GroupOf M) (p : Z × E M) : E M :=
  fun i ↦ ⟨(g p.1).val i * (p.2 i).val⟩

private theorem parametric (g : Z → GroupOf M) (hg : Limited (range g))
    (hl : ∀ i z, ∀ᶠ w in 𝓝 z, (g w).val i = (g z).val i) :
    Continuous (fun p : Z × GroupOf M ↦ g p.1 * p.2) := by
  have ha : Continuous (act M g) := by
    apply continuous_pi
    intro i
    rw [continuous_iff_continuousAt]
    intro p
    have hc : Continuous (fun w : Z × E M ↦
        left (M i).S ((g p.1).val i) (w.2 i)) :=
      (left _ _).continuous.comp ((continuous_apply i).comp continuous_snd)
    apply hc.continuousAt.congr
    filter_upwards [continuousAt_fst.eventually (hl i p.1)] with w hw
    change (⟨(g p.1).val i * (w.2 i).val⟩ : (M i).X) =
      ⟨(g w.1).val i * (w.2 i).val⟩
    rw [hw]
  apply continuous_def.mpr
  intro U hu
  apply isOpen_prod_iff.mpr
  intro z x hx
  change g z * x ∈ U at hx
  obtain ⟨hs, hc⟩ := hu ⟨_, hx⟩
  have hmem : (z, embed M x) ∈ act M g ⁻¹' (embed M '' Uᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    change embed M y = embed M (g z * x) at he
    exact hy ((embed_injective M he).symm ▸ hx)
  obtain ⟨P, V, hp, _, hz, hv, hsub⟩ :=
    isOpen_prod_iff.mp (hc.isOpen_compl.preimage ha) _ _ hmem
  obtain ⟨C, hcz, hcc, hcp⟩ := exists_mem_nhds_isClosed_subset (hp.mem_nhds hz)
  let B := {y : GroupOf M | ∃ t ∈ C, g t * y ∉ U}
  have hb : Limited B := by
    obtain ⟨S, hS, hs⟩ := hs
    obtain ⟨T, hT, ht⟩ := hg
    refine ⟨S ∪ T, hS.union hT, ?_⟩
    rintro y ⟨t, _, hy⟩ i hi
    have he : (g t).val i * y.val i = 1 := hs _ hy i (fun h ↦ hi (.inl h))
    rwa [ht _ (mem_range_self t) i (fun h ↦ hi (.inr h)), one_mul] at he
  have hB : IsClosed B := by
    apply closed_of_limited M hb
    have he : embed M '' B =
        Prod.snd '' ((Prod.fst ⁻¹' C) ∩ act M g ⁻¹' (embed M '' Uᶜ)) := by
      ext y
      constructor
      · rintro ⟨b, ⟨t, ht, hh⟩, rfl⟩
        exact ⟨(t, embed M b), ⟨ht, _, hh, rfl⟩, rfl⟩
      rintro ⟨⟨t, y⟩, ⟨ht, b, hb, he⟩, rfl⟩
      have heq : embed M ((g t)⁻¹ * b) = y := by
        funext i
        apply Point.ext
        have hi : b.val i = (g t).val i * (y i).val := congrArg Point.val (congrFun he i)
        change ((g t).val i)⁻¹ * b.val i = (y i).val
        rw [hi, inv_mul_cancel_left]
      exact ⟨_, ⟨t, ht, by rwa [mul_inv_cancel_left]⟩, heq⟩
    rw [he]
    exact isClosedMap_snd_of_compactSpace _ ((hcc.preimage continuous_fst).inter (hc.preimage ha))
  refine ⟨interior C, Bᶜ, isOpen_interior, hB.isOpen_compl, mem_interior_iff_mem_nhds.mpr hcz,
    ?_, ?_⟩
  · rintro ⟨t, ht, hh⟩
    exact hsub (show (t, embed M x) ∈ P ×ˢ V from ⟨hcp ht, hv⟩) ⟨_, hh, rfl⟩
  rintro ⟨t, y⟩ ⟨ht, hy⟩
  exact by_contra fun hn ↦ hy ⟨t, interior_subset ht, hn⟩

/-- Translation by any fixed element is continuous. -/
theorem cont (a : GroupOf M) : Continuous (fun x ↦ a * x) := by
  have h : Limited (range fun _ : Unit ↦ a) := by
    simpa only [range_const] using limited_singleton a
  exact (parametric M _ h (fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl)).comp
    (continuous_const (y := ()) |>.prodMk continuous_id)

/-- Left translations for the topology supported on paths. -/
def translate (a : GroupOf M) : GroupOf M ≃ₜ GroupOf M where
  toFun x := a * x
  invFun x := a⁻¹ * x
  left_inv := inv_mul_cancel_left a
  right_inv := mul_inv_cancel_left a
  continuous_toFun := cont M a
  continuous_invFun := cont M a⁻¹

/-- A translation in one successive coordinate on a branch tends to the
identity, jointly with its argument. -/
theorem path_continuous (a : ∀ i, (M i).G) (p : Tree.Path) :
    Continuous (fun t : OnePoint ℕ × GroupOf M ↦
      (t.1.elim (Homeomorph.refl _) (fun n ↦
        translate M (put (Tree.node p n) (a (Tree.node p n))))) t.2) := by
  let g := fun z : OnePoint ℕ ↦ z.elim (1 : GroupOf M)
    (fun n ↦ put (Tree.node p n) (a (Tree.node p n)))
  have hg : Limited (range g) := by
    refine ⟨range (Tree.node p), Tree.small_path p, ?_⟩
    rintro _ ⟨z, rfl⟩ i hi
    cases z with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hi ⟨n, he.symm⟩) _
  apply (parametric M g hg ?_).congr
  · rintro ⟨z, x⟩
    cases z with
    | infty => exact one_mul x
    | coe n => rfl
  intro i z
  cases z with
  | coe n =>
    have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      simpa using (OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ)))
    filter_upwards [ho.mem_nhds (mem_singleton _)] with w hw
    rw [mem_singleton_iff.mp hw]
  | infty =>
    let S := (Tree.node p) ⁻¹' {i}
    have hs : S.Finite := (finite_singleton i).preimage (Tree.inj p).injOn
    have ho : IsOpen (((↑) '' S : Set (OnePoint ℕ))ᶜ) := (hs.image _).isClosed.isOpen_compl
    filter_upwards [ho.mem_nhds OnePoint.infty_notMem_image_coe] with w hw
    cases w with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hw ⟨n, he.symm, rfl⟩) _

end TopologyByExample.Spaces.Incidence.BoundedAxes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SiblingComposition
section _Consolidated_002

/-!
# Sibling pairs obstruct continuity of composition

A family of homeomorphisms indexed by tree nodes tends to the identity
along every path. If composition were continuous, sufficiently late nodes
on each path could be composed in pairs without sending a point of a
given compact set K to a fixed point x outside K. But some such pair
consists of siblings, whose composition does precisely that.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter TopologyByExample.Spaces

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X] [T1Space X]

/-- Joint continuity along each path forces convergence in the compact-open
topology. A sibling collision then contradicts continuity of composition. -/
theorem notCog_of_siblings (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e := Homeomorph.refl X
  let B := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g K {x}ᶜ}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hk isClosed_singleton.isOpen_compl).preimage
      continuous_induced_dom
  have he : e.trans e ∈ B := by
    change MapsTo (fun y : X ↦ y) K {x}ᶜ
    exact fun y hy hxy ↦ hn ((show y = x from hxy) ▸ hy)
  have hm : (fun z : (X ≃ₜ X) × (X ≃ₜ X) ↦ z.1.trans z.2) ⁻¹' B ∈ 𝓝 (e, e) :=
    h.continuous_comp.continuousAt (ho.mem_nhds he)
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hm
  have tail (p : Incidence.Tree.Path) : ∀ᶠ n in atTop, f (Incidence.Tree.node p n) ∈ U ∩ V := by
    let F (a : OnePoint ℕ) := a.elim e (fun n ↦ f (Incidence.Tree.node p n))
    have cont : Continuous F := continuous_induced_rng.mpr
      (ContinuousMap.continuous_of_continuous_uncurry _ (hc p))
    have ht := OnePoint.tendsto_coe_infty (X := ℕ)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
    exact ((cont.tendsto OnePoint.infty).comp ht) (inter_mem hu hv)
  choose N hN using fun p ↦ eventually_atTop.mp (tail p)
  obtain ⟨p, q, n, hp, hq, hb⟩ := Incidence.Tree.collision N
  let g := (f (Incidence.Tree.node p n)).trans (f (Incidence.Tree.node q n))
  have hg : MapsTo g K {x}ᶜ := hsub
    (show (f (Incidence.Tree.node p n), f (Incidence.Tree.node q n)) ∈ U ×ˢ V from
      ⟨(hN p n hp).1, (hN q n hq).2⟩)
  exact hg (hbad _ _ hb) (g.apply_symm_apply x)

/-- The same obstruction persists on taking a product with any nonempty
T₁ space, by fixing the first coordinate. -/
theorem notCog_of_siblings_prod (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] :
    ¬ CompactOpenHomeoGroup (Y × X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine notCog_of_siblings (y, x) ({y} ×ˢ K) (isCompact_singleton.prod hk)
    (fun h ↦ hn h.2) (fun n ↦ (Homeomorph.refl Y).prodCongr (f n)) ?_
    (fun i j h ↦ ⟨rfl, hbad i j h⟩)
  intro p
  have h : Continuous (fun a : OnePoint ℕ × (Y × X) ↦ (a.2.1,
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2.2)) :=
    continuous_snd.fst.prodMk ((hc p).comp (continuous_fst.prodMk continuous_snd.snd))
  apply h.congr
  rintro ⟨a, z⟩
  cases a using OnePoint.rec <;> rfl

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.AxisRestriction
section _Consolidated_003

/-!
# Recovering the axis blocks from proper closed subsets

Assume each proper closed set inherits its topology from the ambient product
and is closed there. A closed irreducible subset of the product is stable under
replacing one coordinate of a point by the corresponding coordinate of another
point. In an infinite such set, some coordinate takes infinitely many values.
The resulting line slice contains a whole incidence block.

Thus, if the blocks themselves are closed, they are precisely the minimal
infinite closed irreducible sets. The rigidity theorem for labelled axes now
determines every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model)

private theorem embed_line (x : GroupOf M) (i : ℕ) :
    embed M ∘ lineMap x i =
      Function.update (embed M x) i ∘ left (M i).S (x.val i) := by
  funext a j
  by_cases h : j = i
  · subst j
    simp only [Function.comp_apply, Function.update_self]
    apply Point.ext
    change x.val i * (put (M := M) i a.val).val i = x.val i * a.val
    rw [put_same]
  · simp only [Function.comp_apply, Function.update_of_ne h]
    exact Point.ext (line_coord (mem_range_self _) h)

/-- The image of an incidence block on a coordinate line is closed in the product. -/
public theorem closed_block_image (B : Set (GroupOf M)) (hb : B ∈ blocks M) :
    IsClosed (embed M '' B) := by
  obtain ⟨x, i, a, rfl⟩ := hb
  rw [← image_comp, embed_line, image_comp]
  exact (isClosedEmbedding_update (embed M x) i).isClosedMap _
    ((left (M i).S (x.val i)).isClosedMap _ (block_closed (M i).labels (M i).fc a))

private theorem replace_coord {A : Set (E M)} (hc : IsClosed A) (hr : IsPreirreducible A)
    {x y : E M} (hx : x ∈ A) (hy : y ∈ A) (i : ℕ) :
    Function.update x i (y i) ∈ A := by
  let u (p : E M × E M) := Function.update p.1 i (p.2 i)
  have hu : Continuous u := continuous_fst.update i ((continuous_apply i).comp continuous_snd)
  by_contra hn
  obtain ⟨V, W, hv, hw, hxv, hyw, hs⟩ :=
    isOpen_prod_iff.mp (hc.isOpen_compl.preimage hu) x y hn
  obtain ⟨z, hz, hvz, hwz⟩ := hr V W hv hw ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩
  exact hs (show (z, z) ∈ V ×ˢ W from ⟨hvz, hwz⟩) (by simpa [u] using hz)

private theorem infinite_coord {A : Set (E M)} (hi : A.Infinite) (hr : IsPreirreducible A) :
    ∃ i, ((fun x : E M ↦ x i) '' A).Infinite := by
  obtain ⟨x, hx, y, hy, hne⟩ := hi.nontrivial
  by_contra! hf
  apply hne
  funext i
  have hp := hr.image _ (continuous_apply i).continuousOn
  exact (hf i).isDiscrete.subsingleton_of_isPreirreducible hp
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

private theorem coordinate_block (N : Model) {A : Set N.X}
    (hc : IsClosed A) (hi : A.Infinite) : ∃ a, block N.S a ⊆ A := by
  by_cases hu : A = univ
  · exact ⟨1, hu.symm ▸ subset_univ _⟩
  have hs : Small A := by
    simpa using (Incidence.isOpen_iff.mp hc.isOpen_compl).1 (nonempty_compl.mpr hu)
  have hex : ∃ a, (A ∩ block N.S a).Infinite := by
    by_contra! hf
    exact hi (by simpa using hs.finite_of_inter (B := A) hf)
  obtain ⟨a, ha⟩ := hex
  exact ⟨a, whole hc ha⟩

private theorem contains_block {A : Set (GroupOf M)} (hi : A.Infinite)
    (hc : IsClosed (embed M '' A)) (hr : IsPreirreducible (embed M '' A)) :
    ∃ B ∈ blocks M, B ⊆ A := by
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨i, hproj⟩ := infinite_coord M (hi.image (embed_injective M).injOn) hr
  let f := left (M i).S (x.val i)
  let S := (embed M ∘ lineMap x i) ⁻¹' (embed M '' A)
  have hs : IsClosed S := by
    apply hc.preimage
    rw [embed_line]
    exact (isClosedEmbedding_update _ _).continuous.comp f.continuous
  have hiS : S.Infinite := by
    intro hf
    apply hproj
    apply (hf.image f).subset
    rintro _ ⟨y, hy, rfl⟩
    refine ⟨f.symm (y i), ?_, f.apply_symm_apply _⟩
    change (embed M ∘ lineMap x i) _ ∈ embed M '' A
    rw [embed_line, Function.comp_apply]
    change Function.update (embed M x) i (f (f.symm (y i))) ∈ embed M '' A
    rw [f.apply_symm_apply]
    exact replace_coord M hc hr (mem_image_of_mem _ hx) hy i
  obtain ⟨a, ha⟩ := coordinate_block (M i) hs hiS
  refine ⟨_, ⟨x, i, a, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (embed_injective M).mem_set_image.mp (ha hz)

variable [t : TopologicalSpace (GroupOf M)]
  (closed_image : ∀ A : Set (GroupOf M), IsClosed A → A ≠ univ → IsClosed (embed M '' A))

include closed_image in
private theorem line_continuous (x : GroupOf M) (i : ℕ) : Continuous (lineMap x i) := by
  apply continuous_iff_isClosed.mpr
  intro A hc
  by_cases ha : A = univ
  · simp [ha]
  have he : lineMap x i ⁻¹' A = (embed M ∘ lineMap x i) ⁻¹' (embed M '' A) := by
    rw [preimage_comp, preimage_image_eq _ (embed_injective M)]
  rw [he, embed_line]
  exact (closed_image _ hc ha).preimage
    ((isClosedEmbedding_update (embed M x) i).continuous.comp
      (left (M i).S (x.val i)).continuous)

omit t in
private theorem block_proper {B : Set (GroupOf M)} (hb : B ∈ blocks M) : B ≠ univ := by
  obtain ⟨x, i, a, rfl⟩ := hb
  intro he
  have hsub : block (M i).S a = univ := by
    apply eq_univ_of_forall
    intro z
    apply (lineMap_inj x i).mem_set_image.mp
    rw [he]
    trivial
  exact not_small (M i).labels (M i).fc (hsub ▸ block_small a)

include closed_image in
private theorem whole_block {A B : Set (GroupOf M)} (hc : IsClosed A) (hb : B ∈ blocks M)
    (hi : (A ∩ B).Infinite) : B ⊆ A := by
  obtain ⟨x, i, a, rfl⟩ := hb
  apply image_subset_iff.mpr
  apply whole (hc.preimage (line_continuous M closed_image x i))
  intro hf
  apply hi
  apply (hf.image (lineMap x i)).subset
  rintro _ ⟨hz, z, ha, rfl⟩
  exact ⟨z, ⟨hz, ha⟩, rfl⟩

include closed_image in
private theorem block_preirreducible {B : Set (GroupOf M)} (hb : B ∈ blocks M) :
    IsPreirreducible B := by
  have fin (U : Set (GroupOf M)) (hu : IsOpen U) (hne : (B ∩ U).Nonempty) :
      (Uᶜ ∩ B).Finite := by
    by_contra hi
    obtain ⟨x, hx, hx'⟩ := hne
    exact whole_block M closed_image hu.isClosed_compl hb hi hx hx'
  intro U V hu hv hx hy
  obtain ⟨z, hz, hn⟩ := ((block_infinite hb).sdiff
    ((fin U hu hx).union (fin V hv hy))).nonempty
  exact ⟨z, hz, by_contra fun h ↦ hn (Or.inl ⟨h, hz⟩),
    by_contra fun h ↦ hn (Or.inr ⟨h, hz⟩)⟩

variable (closed_subset : ∀ A : Set (GroupOf M), IsClosed A → A ≠ univ →
    ∀ B, B ⊆ A → IsClosed (embed M '' B) → IsClosed B)
  (closed_block : ∀ B ∈ blocks M, IsClosed B)

include closed_image closed_subset in
private theorem continuous_on_closed {A : Set (GroupOf M)} (hc : IsClosed A) (hn : A ≠ univ) :
    ContinuousOn (embed M) A := by
  apply continuousOn_iff'.mpr
  intro U hu
  have hcl : IsClosed (A \ embed M ⁻¹' U) := by
    apply closed_subset A hc hn _ sdiff_subset
    rw [image_sdiff_preimage]
    exact (closed_image _ hc hn).sdiff hu
  refine ⟨_, hcl.isOpen_compl, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_compl_iff, mem_sdiff]
  tauto

include closed_image closed_subset closed_block in
private theorem image_block (e : GroupOf M ≃ₜ GroupOf M) (B : Set (GroupOf M))
    (hb : B ∈ blocks M) : e '' B ∈ blocks M := by
  have hc := e.isClosedMap _ (closed_block B hb)
  have hn : e '' B ≠ univ := by
    intro he
    apply block_proper M hb
    rw [← preimage_image_eq B e.injective, he, preimage_univ]
  have hir := (block_preirreducible M closed_image hb).image e e.continuous.continuousOn
  obtain ⟨C, hC, hsub⟩ := contains_block M ((block_infinite hb).image e.injective.injOn)
    (closed_image _ hc hn) (hir.image _ (continuous_on_closed M closed_image closed_subset hc hn))
  have heq : e '' B = C := by
    refine Subset.antisymm (image_subset_iff.mpr ?_) hsub
    apply whole_block M closed_image ((closed_block _ hC).preimage e.continuous) hb
    intro hf
    apply block_infinite hC
    apply (hf.image e).subset
    intro z hz
    obtain ⟨y, hy, rfl⟩ := hsub hz
    exact ⟨y, ⟨hz, hy⟩, rfl⟩
  exact heq.symm ▸ hC

/-- When distinct axes carry nonhomeomorphic incidence spaces, the homeomorphisms
of any topology satisfying these closed-set conditions are left translations. -/
public theorem translations
    (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (closed_image : ∀ A, IsClosed A → A ≠ univ → IsClosed (embed M '' A))
    (closed_subset : ∀ A, IsClosed A → A ≠ univ →
      ∀ B, B ⊆ A → IsClosed (embed M '' B) → IsClosed B)
    (closed_block : ∀ B ∈ blocks M, IsClosed B)
    (e : GroupOf M ≃ₜ GroupOf M) : ∃ g, ∀ x, e x = g * x := by
  apply Axes.translations M distinct e.toEquiv
  intro B
  refine ⟨image_block M closed_image closed_subset closed_block e B, fun hb ↦ ?_⟩
  have hh := image_block M closed_image closed_subset closed_block e.symm (e '' B) hb
  rwa [e.image_symm, preimage_image_eq B e.injective] at hh

end TopologyByExample.Spaces.Incidence.BoundedAxes

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SiblingCompact
section _Consolidated_004

/-!
# Compact sets from pairs of siblings

Choose one nonidentity element at each vertex. The inverse products attached
to pairs of siblings meet any proper closed set in finitely many points,
since both coordinates have to be among its supporting branches. Thus these
products form a compact set missing the identity.

Each block varies on just one coordinate, so the rigidity criterion for
restricted products applies to this topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model)

/-- The inverse products supported by sibling pairs. -/
def bad (a : ∀ i, (M i).G) : Set (GroupOf M) :=
  (fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹) '' Tree.Bad

private theorem both_coords (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) {i j : ℕ}
    (h : (i, j) ∈ Tree.Bad) :
    let x : GroupOf M := (put i (a i))⁻¹ * (put j (a j))⁻¹
    x.val i ≠ 1 ∧ x.val j ≠ 1 := by
  have hij := Tree.distinct h
  constructor
  · change ((put (M := M) i (a i)).val i)⁻¹ * ((put (M := M) j (a j)).val i)⁻¹ ≠ 1
    simp [put_other hij, ha i]
  · change ((put (M := M) i (a i)).val j)⁻¹ * ((put (M := M) j (a j)).val j)⁻¹ ≠ 1
    simp [put_other hij.symm, ha j]

/-- Each proper closed set meets the inverse products in a finite set. -/
theorem bad_compact (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    IsCompact (bad M a) := by
  apply compact_of_inter M
  intro B hb hn
  obtain ⟨S, hS, hs⟩ := (proper_closed M hb hn).1
  let f := fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹
  apply Set.Finite.isCompact
  apply (hS.pairs.image f).subset
  rintro x ⟨⟨⟨i, j⟩, h, rfl⟩, hx⟩
  obtain ⟨hi, hj⟩ := both_coords M a ha h
  refine ⟨(i, j), ⟨h, ?_, ?_⟩, rfl⟩
  · exact by_contra fun hi' ↦ hi (hs _ hx i hi')
  · exact by_contra fun hj' ↦ hj (hs _ hx j hj')

/-- The two coordinates are distinct, so cancellation is impossible. -/
theorem one_not_bad (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    1 ∉ bad M a := by
  rintro ⟨⟨i, j⟩, h, he⟩
  exact (both_coords M a ha h).1 (congrArg (fun x : GroupOf M ↦ x.val i) he)

/-- Each incidence block is supported on finitely many coordinates. -/
theorem closed_block (B : Set (GroupOf M)) (hb : B ∈ blocks M) : IsClosed B := by
  refine closed_of_limited M ?_ (closed_block_image M B hb)
  obtain ⟨x, i, a, rfl⟩ := hb
  refine ⟨_, Tree.small_finite (x.property.insert i), ?_⟩
  rintro y ⟨u, _, rfl⟩ j hj
  rw [line_coord (mem_range_self u) (fun he ↦ hj (.inl he))]
  exact by_contra fun he ↦ hj (.inr he)

/-- Distinct axis types force every homeomorphism to be a left translation. -/
theorem shift (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (e : GroupOf M ≃ₜ GroupOf M) : ∃ g, ∀ x, e x = g * x :=
  translations M distinct (fun _ hc hn ↦ (proper_closed M hc hn).2)
    (fun _ hc hn _ hs ↦ closed_of_limited M ((proper_closed M hc hn).1.mono hs))
    (closed_block M) e

end TopologyByExample.Spaces.Incidence.BoundedAxes

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.SharpTranslationGroups
section _Consolidated_005

/-!
# Actions by left translations

If all homeomorphisms are left translations, evaluation at the identity recovers
the translating element. When every left translation is also a homeomorphism,
the given group acts sharply transitively and determines the algebraic properties
of the full homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {G : Type} [Group G] [TopologicalSpace G]
  (L : G → G ≃ₜ G) (hl : ∀ g x, L g x = g * x)
  (ht : ∀ f : G ≃ₜ G, ∃ g, ∀ x, f x = g * x)

include hl ht in
/-- Exactly one translation sends a given point to another. -/
theorem sharp_of_translations : UniquelyHomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), fun f hf ↦ ?_⟩
    obtain ⟨a, ha⟩ := ht f
    have he : a = y * x⁻¹ := mul_right_cancel
      (((ha x).symm.trans hf).trans (inv_mul_cancel_right y x).symm)
    exact Homeomorph.ext fun z ↦ by rw [ha, hl, he]

include ht in
/-- Evaluation at the identity embeds the homeomorphisms into the group. -/
theorem countable_of_translations [Countable G] : CountableHomeomorphismGroup G := by
  refine ⟨Function.Injective.countable (f := fun e : G ≃ₜ G ↦ e 1) ?_⟩
  intro f g he
  obtain ⟨a, ha⟩ := ht f
  obtain ⟨b, hb⟩ := ht g
  have hab : a = b := mul_right_cancel ((ha 1).symm.trans (he.trans (hb 1)))
  exact Homeomorph.ext fun z ↦ by rw [ha, hb, hab]

include ht in
/-- Commuting group elements induce commuting translations. -/
theorem comm_of_translations (h : ∀ a b : G, a * b = b * a) :
    AbelianHomeomorphismGroup G where
  out f g := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨b, hb⟩ := ht g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [ha, hb, ha, hb, ← mul_assoc, h b a, mul_assoc]

include hl in
/-- A noncommuting pair remains noncommuting when acting by translations. -/
theorem noncomm_of_translations (h : ∃ a b : G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup G := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (L b) (L a)) 1
  exact hab (by simpa only [Homeomorph.trans_apply, hl, mul_one] using he)

omit [TopologicalSpace G] in
private theorem iterate_translation {a : G} {f : G → G} (hf : ∀ x, f x = a * x)
    (n : ℕ) (x : G) : f^[n] x = a ^ n * x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', hf, ih, pow_succ', mul_assoc]

include ht in
/-- The order of a translating element gives a period of the homeomorphism. -/
theorem torsion_of_translations (h : ∀ a : G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup G where
  out f := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨n, hn, he⟩ := h a
    exact ⟨n, hn, funext fun x ↦ by rw [iterate_translation ha, he, one_mul, id_eq]⟩

include hl in
/-- A translation by an element of infinite order never has a positive period. -/
theorem aperiodic_of_translations (h : ∃ a : G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup G := by
  obtain ⟨a, ha⟩ := h
  intro hp
  obtain ⟨n, hn, he⟩ := hp.out (L a)
  have hx := iterate_translation (hl a) n 1
  rw [he, id_eq, mul_one] at hx
  exact ha n hn hx.symm

include hl in
/-- A translation of a Boolean group interchanges the two points it connects. -/
theorem bi_of_translations (h : ∀ a : G, a⁻¹ = a) : BihomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), ?_⟩
    rw [hl, ← h (y * x⁻¹)]
    simp [mul_assoc]

include ht in
/-- Interchanging the identity and a point forces that point to be its own inverse. -/
theorem nonbool_of_translations (h : ∃ a : G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace G := by
  obtain ⟨a, ha⟩ := h
  intro hb
  obtain ⟨f, h1, h2⟩ := hb.out 1 a
  obtain ⟨b, hf⟩ := ht f
  rw [hf, mul_one] at h1
  rw [hf, h1] at h2
  exact ha (mul_right_cancel ((inv_mul_cancel a).trans h2.symm))

end TopologyByExample.HomeoGroups

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.FanLabels
section _Consolidated_006

/-!
# A distinguished coordinate and countably many Boolean coordinates

Keep a prescribed model in direction zero. For every other direction there
are two candidate Boolean labels, distinguished by the first bit. At most one
of them gives a space homeomorphic to the prescribed model. The remaining bits
record the direction.

The resulting restricted product is countable. All new factors have exponent
two, so the original group determines commutativity, periodicity and whether
every element is its own inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.Incidence.FanLabels

open Axes

variable (M : Model)

/-- Encode a direction and one freely chosen bit. -/
def code (i : ℕ) (b : Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => decide (i = n)

/-- At most one choice of the bit can collide with the prescribed model. -/
theorem choice (i : ℕ) :
    ∃ b, ¬ Nonempty (M.X ≃ₜ (Axes.family (code i b)).X) := by
  by_cases h : Nonempty (M.X ≃ₜ (Axes.family (code i false)).X)
  · refine ⟨true, ?_⟩
    rintro ⟨e⟩
    obtain ⟨f⟩ := h
    have he := congrFun (Axes.family_distinct _ _ (f.symm.trans e)) 0
    simp [code] at he
  exact ⟨false, h⟩

/-- The prescribed model followed by distinct Boolean models. -/
def models : ℕ → Model
  | 0 => M
  | i + 1 => Axes.family (code i (choice M i).choose)

/-- The first direction carries the prescribed model. -/
theorem zero : models M 0 = M := rfl

/-- A homeomorphism between two direction spaces forces equality of directions. -/
theorem distinct (i j : ℕ) (e : (models M i).X ≃ₜ (models M j).X) : i = j := by
  cases i with
  | zero =>
    cases j with
    | zero => rfl
    | succ j => exact ((choice M j).choose_spec ⟨e⟩).elim
  | succ i =>
    cases j with
    | zero => exact ((choice M i).choose_spec ⟨e.symm⟩).elim
    | succ j =>
      have he := congrFun (family_distinct (code i (choice M i).choose)
        (code j (choice M j).choose) e) (i + 1)
      simp [code] at he
      exact congrArg Nat.succ he.symm

/-- All coordinates except zero have exponent two. -/
theorem inv (i : ℕ) (hi : i ≠ 0) (a : (models M i).G) : a⁻¹ = a := by
  cases i with
  | zero => exact (hi rfl).elim
  | succ i => exact neg_two a

/-- Every tuple is a finite word in a countable alphabet of coordinate insertions. -/
instance : Countable (GroupOf (models M)) := by
  let letter (p : Σ i, (models M i).G) := put (M := models M) p.1 p.2
  let eval (l : List (Σ i, (models M i).G)) := (l.map letter).prod
  have onto : Function.Surjective eval := by
    intro x
    refine induction_put (M := models M) (P := fun y ↦ ∃ l, eval l = y)
      ⟨[], rfl⟩ ?_ x
    rintro y ⟨l, rfl⟩ i a
    exact ⟨l ++ [⟨i, a⟩], by simp [eval, letter]⟩
  exact onto.countable

/-- The restricted product of commutative factors is commutative. -/
theorem comm (h : ∀ a b : M.G, a * b = b * a) :
    ∀ a b : GroupOf (models M), a * b = b * a := by
  intro a b
  apply Subtype.ext
  funext i
  change a.val i * b.val i = b.val i * a.val i
  by_cases hi : i = 0
  · subst i
    exact h _ _
  rw [← inv M i hi (a.val i * b.val i), mul_inv_rev, inv M i hi, inv M i hi]

private def first : M.G →* GroupOf (models M) where
  toFun := put (M := models M) 0
  map_one' := put_one 0
  map_mul' := fun a b ↦ put_mul (M := models M) 0 a b

private theorem first_injective : Function.Injective (first M) :=
  fun _ _ he ↦ put_inj (M := models M) 0 he

/-- Insert a noncommuting pair at coordinate zero. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) :
    ∃ a b : GroupOf (models M), a * b ≠ b * a := by
  obtain ⟨a, b, hab⟩ := h
  refine ⟨first M a, first M b, fun he ↦ hab (first_injective M ?_)⟩
  rwa [map_mul, map_mul]

/-- Twice a period of coordinate zero is a period of the whole tuple. -/
theorem torsion (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    ∀ a : GroupOf (models M), ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  intro a
  obtain ⟨n, hn, ha⟩ := h (a.val 0)
  refine ⟨n * 2, Nat.mul_pos hn (by decide), Subtype.ext ?_⟩
  funext i
  rw [Subgroup.coe_pow, Pi.pow_apply]
  change a.val i ^ (n * 2) = 1
  by_cases hi : i = 0
  · subst i
    have he : a.val 0 ^ n = 1 := ha
    rw [pow_mul, he, one_pow]
  have he : a.val i * a.val i = 1 := by simpa only [inv M i hi] using inv_mul_cancel (a.val i)
  rw [Nat.mul_comm, pow_mul, sq, he, one_pow]

/-- An element of infinite order at coordinate zero remains of infinite order. -/
theorem aperiodic (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ∃ a : GroupOf (models M), ∀ n : ℕ, 0 < n → a ^ n ≠ 1 := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun n hn he ↦ ha n hn (first_injective M ?_)⟩
  rwa [map_pow, map_one]

/-- Inversion fixes a tuple when it fixes every coordinate. -/
theorem boolean (h : ∀ a : M.G, a⁻¹ = a) :
    ∀ a : GroupOf (models M), a⁻¹ = a := by
  intro a
  apply Subtype.ext
  funext i
  by_cases hi : i = 0
  · subst i
    exact h (a.val 0)
  exact inv M i hi (a.val i)

/-- A noninvolutory element at coordinate zero remains noninvolutory. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) :
    ∃ a : GroupOf (models M), a⁻¹ ≠ a := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun he ↦ ha (first_injective M ?_)⟩
  rwa [map_inv]

end TopologyByExample.Spaces.Incidence.FanLabels

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.TreeIncidenceRealisation
section _Consolidated_007

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Take finitely supported tuples on a binary tree. Each coordinate has its
own incidence labels, so every homeomorphism acts by translation. A proper
closed set is closed in the ambient product and supported on finitely many
paths. This ensures compactness and makes translations along any path
converge to the identity in the compact-open topology.

Choose a nonidentity translation at each node. The inverse products on pairs
of siblings form a compact set K missing the identity element. Every pair of
neighbourhoods of the identity homeomorphism contains a pair of sibling
translations. Their composition sends a point of K to the identity element.
This contradicts continuity of composition, even on taking a product with
a second space.

The uncountable versions take a product with a compact Boolean incidence factor,
which splits every homeomorphism. For a nonseparable factor there is no
countable dense set and countable dense homogeneity holds vacuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open HomeoGroups Axes

/-- The space of finitely supported tuples on the binary tree, labelled by the pairwise
nonhomeomorphic models built from `M`. -/
abbrev FanSpace (M : Model) := GroupOf (FanLabels.models M)

/-- The homeomorphism group of a tree incidence space does not have continuous operations in the
compact-open topology, even after taking a product with any nonempty T₁ space. -/
theorem not_compactOpenHomeoGroup_tree (M : ℕ → Model) :
    ¬ CompactOpenHomeoGroup (GroupOf M) ∧
    ∀ (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y],
      ¬ CompactOpenHomeoGroup (Y × GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  let f := fun i ↦ translate M (put i (a i))
  have hb (i j : ℕ) (h : (i, j) ∈ Spaces.Incidence.Tree.Bad) :
      ((f i).trans (f j)).symm 1 ∈ bad M a := by
    refine ⟨(i, j), h, ?_⟩
    change _ = (put (M := M) i (a i))⁻¹ * ((put j (a j))⁻¹ * 1)
    rw [mul_one]
  have hk := bad_compact M a ha
  have hn := one_not_bad M a ha
  exact ⟨notCog_of_siblings 1 _ hk hn f (path_continuous M a) hb,
    fun Y _ _ _ ↦ notCog_of_siblings_prod 1 _ hk hn f (path_continuous M a) hb Y⟩

/-- Every homeomorphism of a fan space is a left translation. -/
theorem fanSpace_shift (M : Model) (f : FanSpace M ≃ₜ FanSpace M) :
    ∃ g, ∀ x, f x = g * x :=
  shift _ (FanLabels.distinct M) f

/-- A fan space is uniquely homogeneous. -/
instance fanSpace_uniquelyHomogeneous (M : Model) : UniquelyHomogeneousSpace (FanSpace M) :=
  sharp_of_translations (translate _) (fun _ _ ↦ rfl) (fanSpace_shift M)

/-- There is a compact, uniquely homogeneous, non-Hausdorff T₁ space sharing with the fan space
of `M` commutativity and torsion of the homeomorphism group and bihomogeneity, whose
homeomorphism group fails to have continuous operations in the compact-open topology, is
countable exactly when `small`, and which is countable dense homogeneous exactly when `cdh`. -/
def CompactTreeProfile (M : Model) (small cdh : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    CompactSpace Z ∧ ¬ T2Space Z ∧ T1Space Z ∧
    (CountableHomeomorphismGroup Z ↔ small) ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup (FanSpace M)) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup (FanSpace M)) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace (FanSpace M)) ∧
    ¬ CompactOpenHomeoGroup Z ∧ (CountableDenseHomogeneousSpace Z ↔ cdh)

/-- The fan space itself realises the profile with a countable homeomorphism group. -/
theorem compactTreeProfile_countable (M : Model) : CompactTreeProfile M True False := by
  have ht := notT2 (FanLabels.models M)
  exact ⟨FanSpace M, inferInstance, inferInstance, inferInstance, ht, inferInstance,
    iff_true_intro (countable_of_translations (fanSpace_shift M)), Iff.rfl, Iff.rfl, Iff.rfl,
    (not_compactOpenHomeoGroup_tree _).1, iff_false_intro (not_cdh_of_separable_of_not_t2 ht)⟩

/-- A split product of an uncountable compact factor with the fan space realises the profile
with an uncountable homeomorphism group, with countable dense homogeneity equivalent to
nonseparability of the factor. -/
theorem compactTreeProfile_of_splits (M : Model) {X : Type} [TopologicalSpace X] [Uncountable X]
    [CompactSpace X] [T1Space X] [UniquelyHomogeneousSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [BihomogeneousSpace X] (h : SplitsProduct X (FanSpace M)) :
    CompactTreeProfile M False (¬ SeparableSpace X) := by
  have := h.sharp
  have ht : ¬ T2Space (X × FanSpace M) := not_t2Space_prod_of_right (notT2 (FanLabels.models M))
  refine ⟨X × FanSpace M, inferInstance, h.sharp, inferInstance, ht, inferInstance,
    iff_false_intro not_countableHomeomorphismGroup_prod, h.abelian_iff, h.torsion_iff,
    h.bihomogeneous_iff, (not_compactOpenHomeoGroup_tree _).2 X, ?_,
    cdh_prod_of_not_separable_left⟩
  intro hd hs
  exact not_cdh_of_separable_of_not_t2 ht hd

/-- A product with the separable compact Boolean factor realises the profile with an
uncountable homeomorphism group and without countable dense homogeneity. -/
theorem compactTreeProfile_separable (M : Model) : CompactTreeProfile M False False := by
  have he : (¬ SeparableSpace BooleanFactor.X) = False :=
    propext (iff_false_intro (fun h ↦ h inferInstance))
  have h := compactTreeProfile_of_splits M (BooleanFactor.split (FanSpace M))
  rwa [he] at h

/-- A product with the nonseparable chain factor realises the profile with an uncountable
homeomorphism group and with countable dense homogeneity. -/
theorem compactTreeProfile_nonseparable (M : Model) : CompactTreeProfile M False True := by
  have he : (¬ SeparableSpace OmegaFactor.X) = True :=
    propext (iff_true_intro (AxisChain.notSeparable Axes.Omega.chain))
  exact he ▸ compactTreeProfile_of_splits M (OmegaFactor.split (FanSpace M))

/-- The homeomorphism group of the mixed fan space is not abelian. -/
theorem fanSpace_mixed_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace mixed) :=
  noncomm_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm mixed mixed_noncomm)

/-- The homeomorphism group of the mixed fan space is not torsion. -/
theorem fanSpace_mixed_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace mixed) :=
  aperiodic_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic mixed mixed_order)

/-- The homeomorphism group of the periodic fan space is not abelian. -/
theorem fanSpace_periodic_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace periodic) :=
  noncomm_of_translations (translate (FanLabels.models periodic)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm periodic periodic_noncomm)

/-- The homeomorphism group of the periodic fan space is torsion. -/
theorem fanSpace_periodic_torsion : TorsionHomeomorphismGroup (FanSpace periodic) :=
  torsion_of_translations (fanSpace_shift periodic)
    (FanLabels.torsion periodic periodic_order)

/-- The homeomorphism group of the cyclic fan space is abelian. -/
theorem fanSpace_cyclic_abelian : AbelianHomeomorphismGroup (FanSpace cyclic) :=
  comm_of_translations (fanSpace_shift cyclic)
    (FanLabels.comm cyclic cyclic_comm)

/-- The homeomorphism group of the cyclic fan space is not torsion. -/
theorem fanSpace_cyclic_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace cyclic) :=
  aperiodic_of_translations (translate (FanLabels.models cyclic)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic cyclic cyclic_order)

/-- The homeomorphism group of the ternary fan space is abelian. -/
theorem fanSpace_ternary_abelian : AbelianHomeomorphismGroup (FanSpace ternary) :=
  comm_of_translations (fanSpace_shift ternary)
    (FanLabels.comm ternary ternary_comm)

/-- The homeomorphism group of the ternary fan space is torsion. -/
theorem fanSpace_ternary_torsion : TorsionHomeomorphismGroup (FanSpace ternary) :=
  torsion_of_translations (fanSpace_shift ternary)
    (FanLabels.torsion ternary ternary_torsion)

/-- The ternary fan space is not bihomogeneous. -/
theorem fanSpace_ternary_not_bihomogeneous : ¬ BihomogeneousSpace (FanSpace ternary) :=
  nonbool_of_translations (fanSpace_shift ternary) (FanLabels.nonbool ternary ternary_nonbool)

/-- The homeomorphism group of the Boolean fan space is abelian. -/
theorem fanSpace_boolean_abelian : AbelianHomeomorphismGroup (FanSpace boolean) :=
  comm_of_translations (fanSpace_shift boolean)
    (FanLabels.comm boolean (mul_comm (G := V 2)))

/-- The homeomorphism group of the Boolean fan space is torsion. -/
theorem fanSpace_boolean_torsion : TorsionHomeomorphismGroup (FanSpace boolean) :=
  torsion_of_translations (fanSpace_shift boolean)
    (FanLabels.torsion boolean boolean_torsion)

/-- The Boolean fan space is bihomogeneous. -/
theorem fanSpace_boolean_bihomogeneous : BihomogeneousSpace (FanSpace boolean) :=
  bi_of_translations (translate (FanLabels.models boolean)) (fun _ _ ↦ rfl)
    (FanLabels.boolean boolean boolean_inv)

end TopologyByExample.Spaces.Incidence.BoundedAxes

end
end _Consolidated_007
