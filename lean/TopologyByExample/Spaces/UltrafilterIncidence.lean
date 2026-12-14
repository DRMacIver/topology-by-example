/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# A hyperconnected incidence space with finite compact sets

Choose a free ultrafilter on the label set S. Give each block aS the
translated ultrafilter. Adjoin a set I of optional extra points to every
block. A nonempty open set must belong to the ultrafilter of each block
it meets, and to all but finitely many block ultrafilters.

A set avoided by every ultrafilter is closed and discrete. Every infinite
set contains an infinite such subset. Indeed, if a block ultrafilter sees
the set, split its intersection with the block into two infinite parts.
One part is avoided by this ultrafilter and both parts are avoided by all
the others, since translates of S are almost disjoint.

Each enlarged block is closed and irreducible. Conversely any infinite
closed irreducible set contains a block, since otherwise the set would be
avoided by every ultrafilter. Hence every homeomorphism permutes the blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- Points of the ultrafilter incidence space. -/
def W := M.Y ⊕ I

/-- The original group points. -/
def coreW (x : M.Y) : M.W I := (Sum.inl x : M.Y ⊕ I)

/-- The points common to all enlarged blocks. -/
def extraW (i : I) : M.W I := (Sum.inr i : M.Y ⊕ I)

/-- A block enlarged by the common points. -/
def blockW (a : M.G) := M.coreW I '' M.B a ∪ range (M.extraW I)

/-- The group points are distinct. -/
theorem coreW_inj : Function.Injective (M.coreW I) := fun _ _ h ↦ Sum.inl.inj h

/-- The extra points are distinct. -/
theorem extraW_inj : Function.Injective (M.extraW I) := fun _ _ h ↦ Sum.inr.inj h

/-- Group points and extra points are distinct. -/
theorem coreW_ne_extraW (x : M.Y) (i : I) : M.coreW I x ≠ M.extraW I i := by
  intro h
  change (Sum.inl x : M.Y ⊕ I) = Sum.inr i at h
  cases h

/-- Every point is a group point or an extra point. -/
theorem casesW (z : M.W I) : (∃ y, z = M.coreW I y) ∨ (∃ i, z = M.extraW I i) := by
  change M.Y ⊕ I at z
  cases z with
  | inl y => exact Or.inl ⟨y, rfl⟩
  | inr i => exact Or.inr ⟨i, rfl⟩

/-- On group points the old block membership test applies. -/
@[simp] theorem coreW_mem (x : M.Y) (a : M.G) :
    M.coreW I x ∈ M.blockW I a ↔ x ∈ M.B a := by
  refine ⟨?_, fun h ↦ Or.inl (mem_image_of_mem _ h)⟩
  rintro (⟨y, hy, he⟩ | ⟨i, hi⟩)
  · exact M.coreW_inj I he ▸ hy
  exact (M.coreW_ne_extraW I x i hi.symm).elim

/-- All extra points belong to every block. -/
theorem extraW_mem (i : I) (a : M.G) : M.extraW I i ∈ M.blockW I a :=
  Or.inr (mem_range_self i)

instance : Infinite (M.W I) :=
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  Infinite.of_injective _ (M.coreW_inj I)

/-- A free ultrafilter on the labels. -/
def freeW : Ultrafilter M.S :=
  have : Infinite M.S := M.labels.infinite.to_subtype
  Ultrafilter.of cofinite

/-- Trace a set on the translate of S by a. -/
def traceW (a : M.G) (U : Set (M.W I)) : Set M.S :=
  {s | M.coreW I (M.pt (a * s.val)) ∈ U}

instance : TopologicalSpace (M.W I) where
  IsOpen U := (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ univ_mem, fun _ _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      filter_upwards [hu.1 ⟨x, hx⟩, hv.1 ⟨x, hy⟩] with a ha hb
      exact inter_mem ha hb
    rintro a x ⟨hx, hy⟩ hm
    exact inter_mem (hu.2 a x hx hm) (hv.2 a x hy hm)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      filter_upwards [(hs U hu).1 ⟨x, hx⟩] with a ha
      exact mem_of_superset ha fun _ hy ↦ subset_sUnion_of_mem hu hy
    rintro a x ⟨U, hu, hx⟩ hm
    exact mem_of_superset ((hs U hu).2 a x hx hm) fun _ hy ↦ subset_sUnion_of_mem hu hy

private theorem openW {U : Set (M.W I)} : IsOpen U ↔
    (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW := Iff.rfl

private theorem sparse {A : Set (M.W I)} (h : ∀ a, M.traceW I a Aᶜ ∈ M.freeW) :
    IsClosed A ∧ IsDiscrete A := by
  have ho {U : Set (M.W I)} (hu : U ⊆ A) : IsOpen Uᶜ := by
    have hal (a : M.G) : M.traceW I a Uᶜ ∈ M.freeW :=
      mem_of_superset (h a) fun _ hs ↦ compl_subset_compl.mpr hu hs
    exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall hal, fun a _ _ _ ↦ hal a⟩
  refine ⟨isOpen_compl_iff.mp (ho Subset.rfl), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
  ext y
  exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
    rintro rfl
    exact ⟨fun h ↦ h.2 rfl, hx⟩⟩

private theorem avoid_finite {A : Set (M.W I)} (a : M.G)
    (h : (M.traceW I a A).Finite) : M.traceW I a Aᶜ ∈ M.freeW := by
  have : Infinite M.S := M.labels.infinite.to_subtype
  exact Ultrafilter.of_le cofinite (show (M.traceW I a A)ᶜ ∈ cofinite by simpa)

private theorem coord_inj (a : M.G) :
    Function.Injective fun s : M.S ↦ M.coreW I (M.pt (a * s.val)) := by
  intro x y h
  exact Subtype.ext (mul_left_cancel (congrArg (fun z ↦ (M.old z).val) (M.coreW_inj I h)))

instance : T1Space (M.W I) where
  t1 z := (M.sparse I (A := {z}) fun a ↦ M.avoid_finite I a
    ((finite_singleton z).preimage (M.coord_inj I a).injOn)).1

private theorem memW (a : M.G) (s : M.S) :
    M.coreW I (M.pt (a * s.val)) ∈ M.blockW I a := by
  rw [M.coreW_mem]
  change a⁻¹ * (a * s.val) ∈ M.S
  simp

private theorem outsideW {a b : M.G} (hne : a ≠ b) :
    M.traceW I a (M.blockW I b)ᶜ ∈ M.freeW := by
  apply M.avoid_finite
  have hf : (M.B a ∩ M.B b).Finite := block_inter M.labels M.fc hne
  have hinj : Function.Injective fun s : M.S ↦ M.pt (a * s.val) :=
    fun _ _ h ↦ M.coord_inj I a (congrArg (M.coreW I) h)
  exact (hf.preimage hinj.injOn).subset fun s hs ↦
    ⟨(M.coreW_mem I _ a).mp (M.memW I a s), (M.coreW_mem I _ b).mp hs⟩

private theorem meetW {U V : Set (M.W I)} (a : M.G)
    (hu : M.traceW I a U ∈ M.freeW) (hv : M.traceW I a V ∈ M.freeW) :
    (M.blockW I a ∩ (U ∩ V)).Nonempty := by
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (inter_mem hu hv)
  exact ⟨_, M.memW I a s, hs⟩

/-- Two nonempty open sets share a large trace on some block. -/
theorem hyperconnectedW : PreirreducibleSpace (M.W I) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨a, ha, hb⟩ := ((((M.openW I).mp hu).1 ⟨x, hx⟩).and
      (((M.openW I).mp hv).1 ⟨y, hy⟩)).exists
    obtain ⟨z, _, hz⟩ := M.meetW I a ha hb
    exact ⟨z, trivial, hz⟩

/-- The original group points form an open set. -/
theorem coreW_open : IsOpen (range (M.coreW I)) := by
  have ht (a : M.G) : M.traceW I a (range (M.coreW I)) ∈ M.freeW :=
    mem_of_superset univ_mem fun _ _ ↦ mem_range_self _
  exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall ht, fun a _ _ _ ↦ ht a⟩

/-- Any nonempty set of all extra points fails to be open. -/
theorem not_open_extraW [Nonempty I] : ¬ IsOpen (range (M.extraW I)) := by
  intro ho
  obtain ⟨i⟩ := ‹Nonempty I›
  have h := ((M.openW I).mp ho).2 1 _ (mem_range_self i) (M.extraW_mem I i 1)
  obtain ⟨s, j, h'⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) h
  exact M.coreW_ne_extraW I _ _ h'.symm

/-- Hyperconnected spaces are connected when nonempty. -/
theorem preconnectedW : PreconnectedSpace (M.W I) :=
  have := M.hyperconnectedW I
  inferInstance

/-- Distinct points cannot be separated. -/
theorem notT2W : ¬ T2Space (M.W I) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (M.W I)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨z, _, hz, hw⟩ := (M.hyperconnectedW I).isPreirreducible_univ
    U V hu hv ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
  exact disjoint_left.mp hd hz hw

private theorem split {K : Set (M.W I)} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ ∀ a, M.traceW I a Aᶜ ∈ M.freeW := by
  by_cases h : ∀ a, M.traceW I a Kᶜ ∈ M.freeW
  · exact ⟨K, Subset.rfl, hi, h⟩
  obtain ⟨a, ha⟩ := not_forall.mp h
  have hinf : (M.traceW I a K).Infinite := fun hf ↦ ha (M.avoid_finite I a hf)
  let v := hinf.natEmbedding _
  let f (n : ℕ) := M.coreW I (M.pt (a * (v n).val.val))
  have hf : Function.Injective f := fun _ _ h ↦ v.injective
    (Subtype.ext (M.coord_inj I a h))
  have hm (n : ℕ) : f n ∈ K := (v n).property
  have hex : ∃ g : ℕ → ℕ, Function.Injective g ∧
      M.traceW I a (range (f ∘ g))ᶜ ∈ M.freeW := by
    let A := range (fun n ↦ f (2 * n))
    rcases M.freeW.mem_or_compl_mem (M.traceW I a A) with ht | ht
    · refine ⟨fun n ↦ 2 * n + 1, by intro i j h; dsimp at h; omega, mem_of_superset ht ?_⟩
      rintro s ⟨n, hn⟩ ⟨m, hm⟩
      have : 2 * m + 1 = 2 * n := hf (hm.trans hn.symm)
      omega
    exact ⟨fun n ↦ 2 * n, by intro i j h; dsimp at h; omega, ht⟩
  obtain ⟨g, hg, ht⟩ := hex
  refine ⟨range (f ∘ g), range_subset_iff.mpr fun _ ↦ hm _,
    infinite_range_of_injective (hf.comp hg), ?_⟩
  intro b
  by_cases hab : b = a
  · rwa [hab]
  refine mem_of_superset (M.outsideW I hab) ?_
  rintro s hs ⟨n, hn⟩
  exact hs (hn ▸ M.memW I a (v (g n)).val)

/-- Every infinite subset contains an infinite closed discrete set. -/
theorem compactW {K : Set (M.W I)} (hk : IsCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := M.split I hi
  obtain ⟨hc, hd⟩ := M.sparse I ht
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hc).finite hd)

/-- The space is infinite and has only finite compact subsets. -/
theorem noncompactW : ¬ CompactSpace (M.W I) :=
  fun _ ↦ infinite_univ (M.compactW I isCompact_univ)

private theorem blockW_closed (a : M.G) : IsClosed (M.blockW I a) := by
  rw [← isOpen_compl_iff, M.openW]
  refine ⟨fun _ ↦ (eventually_cofinite_ne a).mono fun _ h ↦ M.outsideW I h, ?_⟩
  intro b x hx hb
  exact M.outsideW I (by rintro rfl; exact hx hb)

private theorem blockW_inf (a : M.G) : (M.blockW I a).Infinite :=
  Set.Infinite.mono subset_union_left
    ((show (M.B a).Infinite from block_inf M.labels a).image (M.coreW_inj I).injOn)

private theorem blockW_irred (a : M.G) : IsPreirreducible (M.blockW I a) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  exact M.meetW I a (((M.openW I).mp hu).2 a x hxu hx) (((M.openW I).mp hv).2 a y hyv hy)

private theorem blockW_antichain {a b : M.G} (h : M.blockW I a ⊆ M.blockW I b) : a = b := by
  by_contra hn
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (M.outsideW I hn)
  exact hs (h (M.memW I a s))

private theorem contains_blockW {A : Set (M.W I)} (hi : A.Infinite)
    (hc : IsClosed A) (hr : IsPreirreducible A) : ∃ a, M.blockW I a ⊆ A := by
  by_contra! h
  have ht (a : M.G) : M.traceW I a Aᶜ ∈ M.freeW := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (h a)
    exact ((M.openW I).mp hc.isOpen_compl).2 a x hx' hx
  obtain ⟨x, hx, y, hy, hn⟩ := hi.nontrivial
  have hd := (M.sparse I ht).2
  obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  obtain ⟨V, hv, hV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
  have hxu : x ∈ U ∩ A := hU.symm ▸ mem_singleton x
  have hyv : y ∈ V ∩ A := hV.symm ▸ mem_singleton y
  obtain ⟨z, hz, hzu, hzv⟩ := hr U V hu hv ⟨x, hx, hxu.1⟩ ⟨y, hy, hyv.1⟩
  have he : z ∈ U ∩ A := ⟨hzu, hz⟩
  have he' : z ∈ V ∩ A := ⟨hzv, hz⟩
  rw [hU] at he
  rw [hV] at he'
  exact hn ((show z = x from he).symm.trans he')

/-- Homeomorphisms permute the enlarged blocks. -/
theorem map_blockW (e : M.W I ≃ₜ M.W I) (a : M.G) :
    ∃ b, e '' M.blockW I a = M.blockW I b := by
  have step (f : M.W I ≃ₜ M.W I) (g : M.G) : ∃ b, M.blockW I b ⊆ f '' M.blockW I g :=
    M.contains_blockW I ((M.blockW_inf I g).image f.injective.injOn)
      (f.isClosedMap _ (M.blockW_closed I g))
      ((M.blockW_irred I g).image _ f.continuous.continuousOn)
  obtain ⟨b, hb⟩ := step e a
  obtain ⟨c, hc⟩ := step e.symm b
  rw [e.image_symm] at hc
  have he := M.blockW_antichain I (a := c) (b := a) (by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hb (hc hz)
    exact e.injective hwz ▸ hw)
  subst c
  exact ⟨b, Subset.antisymm (image_subset_iff.mpr hc) hb⟩

/-- A translation carries each labelled ultrafilter to the translated block. -/
theorem contW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) :
    Continuous (X := M.W I) (Y := M.W I) (Equiv.sumCongr f.toEquiv σ) := by
  let F : M.W I → M.W I := Equiv.sumCongr f.toEquiv σ
  obtain ⟨g, hg⟩ := M.shiftY f
  have trace (a : M.G) (U : Set (M.W I)) :
      M.traceW I a (F ⁻¹' U) = M.traceW I (g * a) U := by
    ext s
    change M.coreW I (f (M.pt (a * s.val))) ∈ U ↔ M.coreW I (M.pt (g * a * s.val)) ∈ U
    rw [hg]
    change M.coreW I (M.pt (g * (a * s.val))) ∈ U ↔ _
    rw [mul_assoc]
  have maps (a : M.G) : MapsTo F (M.blockW I a) (M.blockW I (g * a)) := by
    intro x hx
    rcases M.casesW I x with ⟨y, rfl⟩ | ⟨i, rfl⟩
    · change M.coreW I (f y) ∈ M.blockW I (g * a)
      rw [M.coreW_mem, hg]
      change (g * a)⁻¹ * (g * (M.old y).val) ∈ M.S
      simpa [mul_assoc] using (show a⁻¹ * (M.old y).val ∈ M.S from (M.coreW_mem I _ _).mp hx)
    exact M.extraW_mem I (σ i) _
  apply continuous_def.mpr
  intro U hu
  change IsOpen (F ⁻¹' U)
  rw [M.openW] at hu ⊢
  constructor
  · rintro ⟨x, hx⟩
    have hinj : Function.Injective fun a ↦ g * a := fun _ _ h ↦ mul_left_cancel h
    filter_upwards [hinj.tendsto_cofinite.eventually (hu.1 ⟨F x, hx⟩)] with a ha
    rwa [trace]
  intro a x hx ha
  rw [trace]
  exact hu.2 _ (F x) hx (maps a ha)

/-- A group translation and any permutation of the extra points act together. -/
def liftW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) : M.W I ≃ₜ M.W I where
  toEquiv := Equiv.sumCongr f.toEquiv σ
  continuous_toFun := M.contW I f σ
  continuous_invFun := M.contW I f.symm σ.symm

/-- The action on group points is the given translation. -/
@[simp] theorem liftW_core (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (y : M.Y) :
    M.liftW I f σ (M.coreW I y) = M.coreW I (f y) := rfl

/-- The action on extra points is the given permutation. -/
@[simp] theorem liftW_extra (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (i : I) :
    M.liftW I f σ (M.extraW I i) = M.extraW I (σ i) := rfl

end TopologyByExample.Spaces.Incidence.Model
