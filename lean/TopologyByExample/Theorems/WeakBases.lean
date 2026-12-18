/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import all TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Weak bases and convergence

A weak base restricts to an open subspace. In a space with unique sequential
limits, every set converging cofinitely to a point also converges along its
weak base. This gives a diagonal selection and a countability obstruction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample

open RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings pull back weak bases. -/
theorem weak_of_openEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : Weak Y) :
    Weak X := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  refine ⟨fun x n ↦ f ⁻¹' B (f x) n, fun x n ↦ hr _ _,
    fun x _ _ e ↦ preimage_mono (ha _ e), fun U ↦ ?_⟩
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := (ho _).mp (hf.isOpenMap _ hu) _ (mem_image_of_mem _ hx)
    exact ⟨n, fun _ hy ↦ hf.injective.mem_set_image.mp (hn hy)⟩
  intro hu
  rw [hf.isOpen_iff_image_isOpen, ho]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := hu x hx
  obtain ⟨m, hm⟩ := (ho _).mp hf.isOpen_range _ (mem_range_self x)
  refine ⟨max n m, fun y hy ↦ ?_⟩
  obtain ⟨z, rfl⟩ := hm (ha _ (le_max_right n m) hy)
  exact mem_image_of_mem _ (hn (ha _ (le_max_left n m) hy))

/-- The two summands supply independent weak bases. -/
theorem weak_sum_iff : Weak (X ⊕ Y) ↔ Weak X ∧ Weak Y := by
  constructor
  · intro h
    exact ⟨weak_of_openEmbedding .inl h, weak_of_openEmbedding .inr h⟩
  rintro ⟨hx, hy⟩
  obtain ⟨B, hb, ab, ob⟩ := hx.out
  obtain ⟨C, hc, ac, oc⟩ := hy.out
  let D : X ⊕ Y → ℕ → Set (X ⊕ Y) := Sum.elim
    (fun x n ↦ Sum.inl '' B x n) (fun y n ↦ Sum.inr '' C y n)
  refine ⟨D, ?_, ?_, fun U ↦ ?_⟩
  · rintro (x | y) n
    · exact mem_image_of_mem _ (hb x n)
    exact mem_image_of_mem _ (hc y n)
  · rintro (x | y) i j hij
    · exact image_mono (ab x hij)
    exact image_mono (ac y hij)
  rw [isOpen_sum_iff, ob, oc]
  simp only [Sum.forall, D, Sum.elim_inl, Sum.elim_inr, image_subset_iff, mem_preimage]

/-- Weak basic sets absorb all but finitely many members of a cofinitely convergent set. -/
theorem finite_sdiff_weakBase [UniqueSequentialLimitsSpace X]
    {B : X → ℕ → Set X} (hr : ∀ x n, x ∈ B x n) (ha : ∀ x, Antitone (B x))
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U)
    {x : X} {S : Set X} (hs : Alpha.Converges x S) (n : ℕ) : (S \ B x n).Finite := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  let A := S \ B x n
  have hA : IsOpen Aᶜ := by
    rw [ho]
    intro y hy
    by_contra! he
    have ex (k : ℕ) : ∃ z ∈ B y k, z ∈ A := by
      by_contra! h
      exact he k fun z hz ↦ h z hz
    choose u hu hmem using ex
    have hty : Tendsto u atTop (𝓝 y) := by
      apply tendsto_nhds.mpr
      intro V hv hV
      obtain ⟨k, hk⟩ := (ho V).mp hv y hV
      exact (eventually_ge_atTop k).mono fun j hj ↦ hk (ha y hj (hu j))
    have htx : Tendsto u atTop (𝓝 x) := by
      apply tendsto_nhds.mpr
      intro V hv hV
      have hf := (hs V (hv.mem_nhds hV)).subset
        (sdiff_subset_sdiff_left (show A ⊆ S from sdiff_subset))
      have hny : y ∈ (A \ V)ᶜ := fun h ↦ hy h.1
      exact (hty.eventually (hf.isClosed.isOpen_compl.mem_nhds hny)).mono
        fun i hi ↦ by by_contra hn; exact hi ⟨hmem i, hn⟩
    obtain rfl := UniqueSequentialLimitsSpace.eq_of_tendsto hty htx
    exact (hmem n).2 (hu n)
  have hxa : x ∈ Aᶜ := fun h ↦ h.2 (hr x n)
  exact (hs _ (hA.mem_nhds hxa)).subset fun z hz ↦ ⟨hz.1, fun h ↦ h hz⟩

/-- Weak first countability with unique sequential limits suffices for α₁. -/
theorem alpha_one_of_weak_us [Weak X] [UniqueSequentialLimitsSpace X] : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  constructor
  intro x s hs _
  let A := ⋃ n, s n ∩ B x n
  have hsub : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite :=
    (finite_sdiff_weakBase hr ha ho (hs n).2.2 n).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, h⟩)⟩
  refine ⟨A, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    ((hs 0).2.1.sdiff (hfin 0)).mono (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩),
    ?_, hfin⟩
  intro V hv
  obtain ⟨U, hU, hu, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨N, hn⟩ := (ho U).mp hu x hx
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hU (hn (ha x h hzu)))), hzn, hzv⟩

/-- Countably many weak basic sets exclude every point other than the limit. -/
theorem countable_of_weak_converges [Weak X] [UniqueSequentialLimitsSpace X]
    {x : X} {S : Set X} (hs : Alpha.Converges x S) : S.Countable := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  have hc := countable_iUnion fun n ↦ (finite_sdiff_weakBase hr ha ho hs n).countable
  refine (hc.insert x).mono fun y hy ↦ ?_
  by_cases he : x = y
  · exact Or.inl he.symm
  obtain ⟨n, hn⟩ := (ho _).mp isClosed_singleton.isOpen_compl x
    (show x ∈ ({y} : Set X)ᶜ from he)
  exact Or.inr (mem_iUnion.mpr ⟨n, hy, fun h ↦ hn h rfl⟩)

open FranklinCompact in
/-- The continuum many almost disjoint points converge cofinitely to infinity. -/
theorem franklin_not_weak : ¬ Weak FranklinCompact.Space := by
  intro h
  have : KCSpace FranklinCompact.Space := kcSpace_of_t2Space
  have : UniqueSequentialLimitsSpace FranklinCompact.Space := uniqueSequentialLimitsSpace_of_kcSpace
  let g := (OnePoint.some : Psi → FranklinCompact.Space) ∘ Psi.mad
  have hs : Alpha.Converges OnePoint.infty (range g) := by
    intro U hu
    obtain ⟨V, hV, hv, ha⟩ := mem_nhds_iff.mp hu
    have hf := finite_inter_range_mad_of_isCompact ((OnePoint.isOpen_def.mp hv).1 ha)
    refine (hf.image g).subset ?_
    rintro _ ⟨⟨a, rfl⟩, hh⟩
    exact ⟨a, fun e ↦ hh (hV e), rfl⟩
  have hi : Function.Injective g := fun _ _ e ↦ Psi.mad.inj (OnePoint.coe_injective e)
  have hc := Cardinal.le_aleph0_iff_set_countable.mpr (countable_of_weak_converges hs)
  rw [Cardinal.mk_range_eq _ hi, mk_madFamily] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

end TopologyByExample
