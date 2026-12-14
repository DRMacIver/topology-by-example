/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Theorems.BlockTransversal
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# A noncompact refinement of the incidence topology

An open set must cut each block in an empty or cofinite subset. We drop the
extra requirement in the incidence topology that the complement of a nonempty
open set be covered by finitely many blocks and finitely many points.

Those covered sets are precisely the compact subsets of the new space. Thus
every new homeomorphism is also a homeomorphism in the old topology. All left
translations still act, and a closed discrete transversal of all blocks except
the identity block isolates the identity in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model)

/-- The same underlying points, with only the block conditions on open sets. -/
def Y := M.X

/-- Forget the refinement. -/
abbrev old : M.Y → M.X := fun x ↦ x

/-- View a group element as a point of the refinement. -/
abbrev pt (a : M.G) : M.Y := (⟨a⟩ : M.X)

instance : Countable M.Y := inferInstanceAs (Countable M.X)

/-- A block viewed as a subset of the refinement. -/
abbrev B (i : M.G) : Set M.Y := block M.S i

instance : TopologicalSpace M.Y where
  IsOpen U := ∀ i : M.G, ∀ x ∈ U, x ∈ M.B i → (M.B i \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    rintro i x ⟨hx, hy⟩ h
    rw [sdiff_inter]
    exact (hu i x hx h).union (hv i x hy h)
  isOpen_sUnion s hs := by
    rintro i x ⟨U, hu, hx⟩ h
    exact (hs U hu i x hx h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

private theorem open_iff {U : Set M.Y} :
    IsOpen U ↔ ∀ i : M.G, ∀ x ∈ U, x ∈ M.B i → (M.B i \ U).Finite := Iff.rfl

instance : T1Space M.Y where
  t1 x := by
    rw [← isOpen_compl_iff, M.open_iff]
    intro i y _ _
    rw [sdiff_compl]
    exact (finite_singleton _).subset inter_subset_right

/-- Left multiplication preserves openness on blocks. -/
theorem cont (a : M.G) :
    Continuous (X := M.Y) (Y := M.Y) (fun x : M.Y ↦ M.pt (a * (M.old x).val) : M.Y → M.Y) := by
  rw [continuous_def]
  intro U hu
  rw [M.open_iff] at hu ⊢
  let f : M.Y → M.Y := fun x ↦ M.pt (a * (M.old x).val)
  have hf : Function.Injective f :=
    fun _ _ he ↦ Point.ext (mul_left_cancel (congrArg (fun x ↦ (M.old x).val) he))
  have maps (i : M.G) : MapsTo f (M.B i) (M.B (a * i)) := by
    intro x hx
    change (a * i)⁻¹ * (a * (M.old x).val) ∈ M.S
    simpa [mul_assoc] using (show i⁻¹ * (M.old x).val ∈ M.S from hx)
  intro i x hx hi
  exact ((hu (a * i) (f x) hx (maps i hi)).preimage hf.injOn).subset
    fun y hy ↦ ⟨maps i hy.1, hy.2⟩

/-- Left multiplication acts on the refinement. -/
def leftY (a : M.G) : M.Y ≃ₜ M.Y where
  toFun x := M.pt (a * (M.old x).val)
  invFun x := M.pt (a⁻¹ * (M.old x).val)
  left_inv _ := Point.ext (inv_mul_cancel_left _ _)
  right_inv _ := Point.ext (mul_inv_cancel_left _ _)
  continuous_toFun := M.cont _
  continuous_invFun := M.cont _

private theorem closed {T : Set M.Y} (ht : ∀ i, (M.B i ∩ T).Finite) : IsClosed T := by
  rw [← isOpen_compl_iff, M.open_iff]
  intro i _ _ _
  rw [sdiff_compl]
  exact ht i

private theorem finite_trace {A T : Set M.Y} (ha : IsCompact A)
    (ht : ∀ i, (M.B i ∩ T).Finite) : (A ∩ T).Finite := by
  apply (ha.inter_right (M.closed ht)).finite
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  refine ⟨(T \ {y})ᶜ, (M.closed (fun i ↦ (ht i).subset (inter_subset_inter_right _
    sdiff_subset))).isOpen_compl, ?_⟩
  ext x
  exact ⟨fun hx ↦ by_contra fun hn ↦ hx.1 ⟨hx.2.2, hn⟩, by
    rintro rfl
    exact ⟨fun h ↦ h.2 rfl, hy⟩⟩

/-- The refinement is noncompact because the transversal is infinite, closed and discrete. -/
theorem noncompactY : ¬CompactSpace M.Y := by
  intro h
  obtain ⟨T, ht, _, _, hi⟩ := exists_blockTransversal M.labels M.fc
  have hf := M.finite_trace isCompact_univ (T := T) ht
  exact hi (hf.subset fun _ hx ↦ ⟨trivial, hx⟩)

/-- An infinite cofinite block prevents Hausdorff separation. -/
theorem notT2Y : ¬T2Space M.Y := by
  intro h
  have hi : (M.B 1).Infinite := block_inf M.labels 1
  obtain ⟨a, ha, b, hb, hab⟩ := hi.nontrivial
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := t2_separation hab
  apply hi
  apply (((M.open_iff.mp hu) 1 a hau ha).union ((M.open_iff.mp hv) 1 b hbv hb)).subset
  intro x hx
  by_cases h : x ∈ U
  · exact Or.inr ⟨hx, fun h' ↦ disjoint_left.mp hd h h'⟩
  exact Or.inl ⟨hx, h⟩

private theorem compact_iff {A : Set M.Y} : IsCompact A ↔ Small (S := M.S) A := by
  classical
  constructor
  · intro ha
    obtain ⟨e, he⟩ := Countable.exists_injective_nat M.G
    by_contra h
    have step (n : ℕ) : ∃ x ∈ A, ∀ i, e i ≤ n → x ∉ M.B i := by
      have hi : (A \ ⋃ i ∈ e ⁻¹' Iic n, M.B i).Infinite :=
        fun hf ↦ h ⟨_, (finite_Iic n).preimage he.injOn, hf⟩
      obtain ⟨x, hx, hnot⟩ := hi.nonempty
      exact ⟨x, hx, fun i hle hi ↦ hnot (mem_iUnion₂.mpr ⟨i, hle, hi⟩)⟩
    choose p hp havoid using step
    have ht (i : M.G) : (M.B i ∩ range p).Finite := by
      apply ((finite_Iio (e i)).image p).subset
      rintro _ ⟨hx, n, rfl⟩
      exact ⟨n, lt_of_not_ge fun hn ↦ havoid n i hn hx, rfl⟩
    have hf : (range p).Finite := (M.finite_trace ha ht).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨hp n, mem_range_self n⟩)
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let j (x : M.Y) := (M.old x).val * d⁻¹
    obtain ⟨n, hn⟩ := (hf.image (e ∘ j)).bddAbove
    exact havoid n _ (hn (mem_image_of_mem (e ∘ j) (mem_range_self n))) (by
      change ((M.old (p n)).val * d⁻¹)⁻¹ * (M.old (p n)).val ∈ M.S
      simpa [mul_assoc] using hd)
  rintro ⟨I, hi, hf⟩
  have hu : IsCompact (⋃ i ∈ I, A ∩ M.B i) := by
    refine hi.isCompact_biUnion fun i _ ↦ isCompact_of_finite_subcover fun U ho hcov ↦ ?_
    by_cases h : (A ∩ M.B i).Nonempty
    · obtain ⟨x, hax, hx⟩ := h
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov ⟨hax, hx⟩)
      have hc : IsCompact ((A ∩ M.B i) \ U j) :=
        Set.Finite.isCompact (((M.open_iff.mp (ho j)) i x hj hx).subset fun _ h ↦ ⟨h.1.2, h.2⟩)
      obtain ⟨s, hs⟩ := hc.elim_finite_subcover U ho (sdiff_subset.trans hcov)
      refine ⟨insert j s, fun y hy ↦ ?_⟩
      by_cases h : y ∈ U j
      · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
      obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
      exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hk'⟩
    exact ⟨∅, fun _ hy ↦ (h ⟨_, hy⟩).elim⟩
  have hfin : (A \ ⋃ i ∈ I, M.B i).Finite := hf
  convert hfin.isCompact.union hu using 1
  rw [← inter_iUnion₂]
  exact (sdiff_union_inter _ _).symm

private abbrev newPoint : M.X → M.Y := fun x ↦ x

private theorem original_open {U : Set M.X} : IsOpen U ↔ IsOpen (M.old ⁻¹' U) ∧
    (U.Nonempty → IsCompact (M.old ⁻¹' Uᶜ)) := by
  rw [Incidence.isOpen_iff, M.open_iff, M.compact_iff, and_comm]
  exact Iff.rfl

private theorem original_cont (f : M.Y ≃ₜ M.Y) : Continuous (M.old ∘ f ∘ M.newPoint) := by
  rw [continuous_def]
  intro U hu
  obtain ⟨ho, hk⟩ := M.original_open.mp hu
  apply M.original_open.mpr
  exact ⟨ho.preimage f.continuous, fun h ↦
    f.isCompact_preimage.mpr (hk ⟨_, h.choose_spec⟩)⟩

/-- All refined homeomorphisms are translations. -/
theorem shiftY (f : M.Y ≃ₜ M.Y) : ∃ g : M.G, ∀ x, f x = M.pt (g * (M.old x).val) := by
  let e : M.X ≃ₜ M.X :=
    { toFun := M.old ∘ f ∘ M.newPoint
      invFun := M.old ∘ f.symm ∘ M.newPoint
      left_inv := fun x ↦ congrArg M.old (f.symm_apply_apply (M.newPoint x))
      right_inv := fun x ↦ congrArg M.old (f.apply_symm_apply (M.newPoint x))
      continuous_toFun := M.original_cont f
      continuous_invFun := M.original_cont f.symm }
  let a := (e ⟨1⟩).val
  have he : (e.trans (left M.S a⁻¹)) ⟨1⟩ = ⟨1⟩ := Point.ext (inv_mul_cancel a)
  refine ⟨a, fun x ↦ ?_⟩
  have hx : a⁻¹ * (M.old (f x)).val = (M.old x).val :=
    congrArg Point.val (M.sharp _ he (M.old x))
  rw [← hx, mul_inv_cancel_left]
  rfl

/-- Translation gives sharp transitivity. -/
theorem sharpY : UniquelyHomogeneousSpace M.Y where
  out x y := by
    let a := (M.old y).val * (M.old x).val⁻¹
    have ha : a * (M.old x).val = (M.old y).val := inv_mul_cancel_right _ _
    refine ⟨M.leftY a, Point.ext ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := M.shiftY f
    have he : b * (M.old x).val = (M.old y).val :=
      congrArg (fun y ↦ (M.old y).val) ((hb x).symm.trans hf)
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

/-- Testing the identity block against the complement of a transversal
isolates the identity translation in the compact-open topology. -/
theorem discreteY : @DiscreteTopology (M.Y ≃ₜ M.Y) (compactOpenHomeoTopology M.Y) := by
  obtain ⟨T, ht, hd, hmeet, _⟩ := exists_blockTransversal M.labels M.fc
  let E : Set M.Y := T
  have ho : IsOpen Eᶜ := (M.closed (T := E) ht).isOpen_compl
  have hk : IsCompact (M.B 1) := M.compact_iff.mpr (block_small 1)
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have disc : DiscreteTopology (M.Y ≃ₜ M.Y) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hs : {f} = {g : M.Y ≃ₜ M.Y | MapsTo g (M.B 1) (f.symm ⁻¹' Eᶜ)} := by
      ext g
      constructor
      · rintro rfl y hy
        change g.symm (g y) ∉ E
        rw [Homeomorph.symm_apply_apply]
        exact fun he ↦ disjoint_left.mp hd hy he
      intro hg
      obtain ⟨a, ha⟩ := M.shiftY (g.trans f.symm)
      have h1 : a = 1 := by
        by_contra hn
        obtain ⟨y, hy, hyT⟩ := hmeet a hn
        let z := M.pt (a⁻¹ * y.val)
        have hz : z ∈ M.B 1 := by
          change (1 : M.G)⁻¹ * (a⁻¹ * y.val) ∈ M.S
          simpa using (show a⁻¹ * y.val ∈ M.S from hy)
        have he : f.symm (g z) = M.newPoint y :=
          (ha z).trans (Point.ext (mul_inv_cancel_left _ _))
        exact (show f.symm (g z) ∉ E from hg hz) (he.symm ▸ (show M.newPoint y ∈ E from hyT))
      apply Homeomorph.ext
      intro z
      apply f.symm_apply_eq.mp
      rw [h1] at ha
      exact (ha z).trans (Point.ext (one_mul _))
    rw [hs]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
      (ho.preimage f.symm.continuous)).preimage continuous_induced_dom
  exact disc

/-- The compact-open topology makes the homeomorphism group a topological group. -/
theorem cogY : CompactOpenHomeoGroup M.Y := by
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have : DiscreteTopology (M.Y ≃ₜ M.Y) := M.discreteY
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.Incidence.Model
